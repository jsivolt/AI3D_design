import warnings

import pytest

warnings.filterwarnings("ignore")

from ai_cad.exporters.enclosure_export import generate_enclosure
from ai_cad.params import load_config
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


@pytest.fixture(scope="session")
def cfg():
    return load_config(ROOT / "configs" / "enclosure.yaml")


@pytest.fixture(scope="session")
def enc_dir(tmp_path_factory, cfg):
    d = tmp_path_factory.mktemp("enclosure")
    generate_enclosure(cfg, d)
    return d
