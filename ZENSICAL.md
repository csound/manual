# Building the manual with Zensical

[Zensical](https://zensical.org/) is a static site generator compatible with
MkDocs configuration and Markdown extensions. The manual can be built with it
from the existing `mkdocs.yml` configuration. Zensical-specific overrides live
in `zensical.yml`, which inherits `mkdocs.yml`; `mkdocs.yml` remains unchanged.

`zensical.yml` selects Zensical's `classic` theme variant, which matches the
Material for MkDocs layout and colors used by the MkDocs build.

## Dependencies

Only [uv](https://docs.astral.sh/uv/) is needed on the system. The Zensical
build dependencies (`zensical` and `pyyaml`, the latter used by
`make_indexall.py` to read `mkdocs.yml`) are declared as inline script metadata
at the top of `build_zensical.py`. `uv` resolves them in its own isolated,
cached environment without modifying the system Python environment or creating
files in the repository.

If `uv` is not installed, see the [uv installation
instructions](https://docs.astral.sh/uv/getting-started/installation/).

## Build

Zensical does not run the MkDocs hook defined in `post-process.py`. That hook
regenerates the appendices, opcode indices and reference pages (several of
which are ignored by Git) before a build. `build_zensical.py` runs the
generators and then invokes Zensical from the repository root via uv:

```sh
python build_zensical.py build
```

The script automatically re-runs itself in an isolated `uv` environment using
the dependencies declared in its metadata, so no packages are installed into
the invoking Python environment.

The generated site is written to `site/`. Additional arguments are forwarded
to Zensical, for example:

```sh
python build_zensical.py build --strict --clean
```

### Output layout

By default Zensical uses directory URLs, so a page such as `docs/guide.md` is
written to `site/guide/index.html`. To write flat HTML files instead (for
example `site/guide.html`, with links adjusted accordingly), set
`USE_DIRECTORY_URLS=false`:

```sh
USE_DIRECTORY_URLS=false python build_zensical.py build
```

This environment override is defined in `zensical.yml` and applies to the
Zensical build.

For a local-file build that can be opened directly through `file://`, enable
the offline plugin using the same `OFFLINE` environment variable as with
MkDocs:

```sh
OFFLINE=true python build_zensical.py build
```

The offline plugin forces flat HTML output regardless of
`USE_DIRECTORY_URLS`, and inlines the search index so search works without a
web server. It does not bundle external resources such as Google Fonts or
MathJax, so a network connection is still required for those.

## Serve locally

To build and serve the site at `http://localhost:8000/`:

```sh
python build_zensical.py serve
```

Arguments are forwarded to `zensical serve`. For example, to use a different
address:

```sh
python build_zensical.py serve --dev-addr 0.0.0.0:8080
```

The generator scripts run once before the server starts. If a source change
affects the generated files, for example when adding or editing an opcode,
restart the command to regenerate them.
