"""Optional regeneration after editing icon.svg. Requires PyQt5."""
from PyQt5.QtGui import QImage, QPainter
from PyQt5.QtSvg import QSvgRenderer
icon = QSvgRenderer('icon.svg')
assert icon.isValid()
for size in (86,108,128,172):
    image = QImage(size,size,QImage.Format_ARGB32_Premultiplied)
    image.fill(0)
    painter=QPainter(image)
    icon.render(painter)
    painter.end()
    assert image.save(f'icon-{size}.png')
