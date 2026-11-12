"""Extract the user's scan square without changing any of its original pixels."""
from pathlib import Path
import argparse
from PIL import Image, ImageChops

parser = argparse.ArgumentParser()
parser.add_argument("source", type=Path)
args = parser.parse_args()
source = Image.open(args.source).convert("RGB")
if source.size != (1210, 1210):
    raise SystemExit("Unexpected source dimensions; review the crop first")
code = source.crop((353, 189, 857, 693))
result = Image.new("RGBA", (536, 536), (0, 0, 0, 0))
result.paste(code, (16, 16))
target = Path(__file__).resolve().parents[1] / "stable-src-1.1.9/assets/about/nixer-donation.png"
result.save(target)
saved = Image.open(target)
assert saved.mode == "RGBA" and saved.getpixel((0, 0))[3] == 0
assert ImageChops.difference(saved.crop((16, 16, 520, 520)).convert("RGB"), code).getbbox() is None
assert saved.getchannel("A").getextrema() == (0, 255)
print(f"Saved {target}: transparent margin, original scan pixels unchanged")
