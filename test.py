"""Run with the directory containing your unmodified launcher files."""
from pathlib import Path
import os
import shlex
import shutil
import subprocess
import sys
import tempfile

src = Path(__file__).resolve().parent
with tempfile.TemporaryDirectory() as td:
    root = Path(td)
    stock = root / "stock"
    stock.mkdir()
    for name in ("CallbackLauncher.qml", "HomeApplications.js"):
        shutil.copyfile(Path(sys.argv[1]) / name, stock / name)
    (root / ".local/share").mkdir(parents=True)
    env = dict(os.environ, HOME=td, PATH=td + ":" + os.environ["PATH"])
    mocks = {
        "id": "echo 100000",
        "sleep": "exit 0",
        "systemctl": "exit 0",
        "dconf": """case "$1:$2" in
    read:*/home_view) cat "$HOME/view";;
    read:*/loaded) test ! -f "$HOME/ok" || echo "'v2:15'";;
    write:*/home_view) echo "$3" > "$HOME/view";;
    reset:*/loaded) :;;
    *) exit 1;;
esac"""
    }
    if not shutil.which("sha256sum"):
        mocks["sha256sum"] = 'exec shasum -a 256 "$@"'
    for name, body in mocks.items():
        path = root / name
        path.write_text("#!/bin/sh\n" + body + "\n")
        path.chmod(0o755)

    view = root / "view"
    original = f"'{stock}/CallbackLauncher.qml'"
    view.write_text(original)
    script = root / "helper"
    script.write_text((src / "callback-home").read_text()
                      .replace("/usr/share/feature-commodore/launcher", shlex.quote(str(stock)))
                      .replace("/usr/share/callback-home", shlex.quote(str(src))))

    def run(action, expected, success=True):
        result = subprocess.run(["/bin/sh", script, action], env=env, capture_output=True)
        assert (result.returncode == 0) == success, (result.stdout, result.stderr)
        assert view.read_text().strip() == expected, action

    dest = root / ".local/share/callback-home-v2"
    enhanced = f"'{dest}/Home.qml'"
    run("check", original)
    if len(sys.argv) == 3:
        previous = root / ".local/share/callback-home-v1"
        previous.mkdir()
        for name in ("Home.qml", "HomeApplications.js"):
            shutil.copyfile(Path(sys.argv[2]) / name, previous / name)
        prior = f"'{previous}/Home.qml'"
        view.write_text(prior)
        run("auto", prior, False)
        (root / "ok").touch()
        run("auto", enhanced)
        run("off", original)
        (root / "ok").unlink()
        (previous / "Home.qml").write_text("user changes")
        view.write_text(prior)
        run("auto", prior, False)
        view.write_text(original)
        print("Migration, rollback to v1 and customized v1 checks passed.")
    run("auto", original, False)  # A missing load signal rolls back.
    (root / "ok").touch()
    run("auto", enhanced)
    generated = (dest / "Home.qml").read_text()
    assert "readonly property real contentY: 0" in generated
    assert "alias contentY: view.contentY" not in generated
    assert "interactive: count * rowHeight > height" in generated
    run("on", enhanced)
    launcher = stock / "CallbackLauncher.qml"
    moved = stock / "Moved.qml"
    launcher.rename(moved)
    run("off", enhanced, False)
    launcher.write_bytes(b'')
    run("off", enhanced, False)
    moved.replace(launcher)
    run("off", original)
    view.write_text("'/unrelated/view'")
    run("auto", "'/unrelated/view'", False)
    run("off", "'/unrelated/view'")
    view.write_text(original)
    (dest / "Home.qml").write_text("user changes")
    run("on", original, False)
    assert (dest / "Home.qml").read_text() == "user changes"
    (stock / "CallbackLauncher.qml").write_text("new version")
    run("check", original, False)
    print("Activation, rollback, restore and compatibility checks passed.")
