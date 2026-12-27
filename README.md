# 🧴 ARA 5229 · Curator · Plastics & Reuse

[![CI](https://github.com/allyxzs/ara5229/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5229/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5229/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5229/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5229/)

## About
A local-first, trilingual circular agent for **Plastics & Reuse** in the **Curator** role. Explore traditions, etiquette and budget ideas.

- 🧴 Getting started with Plastics & Reuse
- 🧴 Plastics & Reuse routine
- 🧴 Common Plastics & Reuse mistakes
- 🧴 Plastics & Reuse review

## Screenshot
![ARA 5229 screenshot](docs/screenshot.png)

## Demo
![ARA 5229 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official rules and services.

## Development
Crystal is the primary language: the tested core lives in `src/ara5229.cr` with specs in `spec/ara5229_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
