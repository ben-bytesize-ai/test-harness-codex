import sys
from pathlib import Path

sys.path.append(str(Path(__file__).resolve().parents[1]))

from app.main import health


def test_health() -> None:
    assert health() == {"status": "ok"}
