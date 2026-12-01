"""Generate Google Play listing graphics from Lokalnie branding.

Outputs (no alpha on the feature graphic; store icon is fully opaque):
  docs/play_assets/icon_512.png
  docs/play_assets/feature_graphic_1024x500.png

Source: assets/branding/app_icon.png, color #D32F2F (WidzewColors.red).
"""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
SOURCE_ICON = ROOT / "assets" / "branding" / "app_icon.png"
RED = (211, 47, 47)  # #D32F2F
WHITE = (255, 255, 255)
SUBTITLE = (255, 236, 236)
FONT_BOLD = Path(r"C:\Windows\Fonts\segoeuib.ttf")
FONT_REGULAR = Path(r"C:\Windows\Fonts\segoeui.ttf")


def flatten_on_red(src: Image.Image) -> Image.Image:
    canvas = Image.new("RGBA", src.size, RED + (255,))
    if src.mode != "RGBA":
        src = src.convert("RGBA")
    canvas.alpha_composite(src)
    return canvas.convert("RGB")


def make_icon() -> Path:
    src = Image.open(SOURCE_ICON)
    rgb = flatten_on_red(src).resize((512, 512), Image.Resampling.LANCZOS)
    path = OUT / "icon_512.png"
    rgb.save(path, format="PNG", optimize=True)
    return path


def make_feature_graphic() -> Path:
    banner = Image.new("RGB", (1024, 500), RED)
    pin = flatten_on_red(Image.open(SOURCE_ICON)).resize(
        (420, 420), Image.Resampling.LANCZOS
    )
    banner.paste(pin, (28, 40))

    draw = ImageDraw.Draw(banner)
    title_font = ImageFont.truetype(str(FONT_BOLD), 92)
    tag_font = ImageFont.truetype(str(FONT_REGULAR), 34)
    line_font = ImageFont.truetype(str(FONT_REGULAR), 28)

    text_x = 470
    draw.text((text_x, 118), "Lokalnie", font=title_font, fill=WHITE)
    title_box = draw.textbbox((text_x, 118), "Lokalnie", font=title_font)
    subtitle_y = title_box[3] + 14
    draw.text(
        (text_x, subtitle_y + 28),
        "Ogłoszenia sąsiedzkie",
        font=tag_font,
        fill=WHITE,
    )
    draw.text(
        (text_x, subtitle_y + 78),
        "Tablica ogłoszeń z Twojej okolicy",
        font=line_font,
        fill=SUBTITLE,
    )

    path = OUT / "feature_graphic_1024x500.png"
    banner.save(path, format="PNG", optimize=True)
    return path


def main() -> None:
    if not SOURCE_ICON.is_file():
        raise SystemExit(f"Brak ikony źródłowej: {SOURCE_ICON}")
    icon = make_icon()
    graphic = make_feature_graphic()
    for path in (icon, graphic):
        with Image.open(path) as im:
            print(f"{path.name}: {im.size[0]}x{im.size[1]} {im.mode}")


if __name__ == "__main__":
    main()
