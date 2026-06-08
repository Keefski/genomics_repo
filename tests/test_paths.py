from analysis.paths import DATA, RAW, ROOT


def test_paths_are_under_root():
    assert RAW.parent == DATA
    assert DATA.parent == ROOT
    assert (ROOT / "pyproject.toml").exists()
