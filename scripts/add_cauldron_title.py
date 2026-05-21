"""Adds 'CAULDRON CRUSH' title to cauldroncrush-launch.jpg, in the game's spooky green style.

Two-line layout matching the in-app screen:
  CAULDRON  (top)
   CRUSH    (slightly below, offset right)
Pale green fill (#B4E84F-ish) + dark outline + slight tilt + soft outer glow.
"""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = Path(__file__).parent.parent
SRC = ROOT / "public" / "screens" / "cauldroncrush-launch.jpg"
OUT = ROOT / "public" / "screens" / "cauldroncrush-launch.jpg"
FONT = ROOT / "scripts" / "fonts" / "Creepster.ttf"

# Style — sampled from cauldroncrush-app.jpg title
TEXT_FILL = (180, 232, 79)         # pale game-green
OUTLINE = (28, 22, 10)              # near-black warm outline
GLOW = (60, 120, 30, 180)           # outer glow in green/dark
TILT_TOP = -5                       # CAULDRON tilt (degrees)
TILT_BOT = -3                       # CRUSH tilt

def render_word(text: str, font: ImageFont.FreeTypeFont, tilt: float) -> Image.Image:
    # measure
    tmp = Image.new("RGBA", (10, 10))
    d = ImageDraw.Draw(tmp)
    bbox = d.textbbox((0, 0), text, font=font, stroke_width=8)
    w = bbox[2] - bbox[0]
    h = bbox[3] - bbox[1]
    pad = 40  # for glow + outline bleed
    canvas = Image.new("RGBA", (w + pad * 2, h + pad * 2), (0, 0, 0, 0))
    draw = ImageDraw.Draw(canvas)
    # outer glow layer
    glow_layer = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow_layer)
    gd.text((pad - bbox[0], pad - bbox[1]), text, font=font, fill=GLOW,
            stroke_width=12, stroke_fill=GLOW)
    glow_layer = glow_layer.filter(ImageFilter.GaussianBlur(8))
    canvas = Image.alpha_composite(canvas, glow_layer)
    draw = ImageDraw.Draw(canvas)
    # main fill + outline
    draw.text((pad - bbox[0], pad - bbox[1]), text, font=font, fill=TEXT_FILL,
              stroke_width=8, stroke_fill=OUTLINE)
    if tilt:
        canvas = canvas.rotate(tilt, resample=Image.BICUBIC, expand=True)
    return canvas


def main() -> None:
    base = Image.open(SRC).convert("RGBA")
    W, H = base.size

    # Size text relative to image width — keep within frame including outline/glow
    font_top = ImageFont.truetype(str(FONT), int(W * 0.20))    # CAULDRON
    font_bot = ImageFont.truetype(str(FONT), int(W * 0.24))    # CRUSH (slightly larger)

    top_layer = render_word("CAULDRON", font_top, TILT_TOP)
    bot_layer = render_word("CRUSH", font_bot, TILT_BOT)

    # Both words centered horizontally; bot a touch right to mimic in-app stagger
    top_x = (W - top_layer.width) // 2
    top_y = int(H * 0.62)

    bot_x = (W - bot_layer.width) // 2 + int(W * 0.04)
    bot_y = top_y + int(top_layer.height * 0.70)

    composite = Image.new("RGBA", base.size, (0, 0, 0, 0))
    composite.paste(top_layer, (top_x, top_y), top_layer)
    composite.paste(bot_layer, (bot_x, bot_y), bot_layer)

    result = Image.alpha_composite(base, composite).convert("RGB")
    result.save(OUT, "JPEG", quality=88, optimize=True)
    print(f"Saved: {OUT} ({OUT.stat().st_size // 1024} KB)")


if __name__ == "__main__":
    main()
