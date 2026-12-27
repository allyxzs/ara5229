# 🧴 ARA 5229 · Curador · Plásticos y Reutilización

[![CI](https://github.com/allyxzs/ara5229/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5229/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5229/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5229/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5229/)

## Acerca de
Agente local-first y trilingüe para **Plásticos y Reutilización** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🧴 Primeros pasos en plásticos y reutilización
- 🧴 Rutina de plásticos y reutilización
- 🧴 Errores comunes en plásticos y reutilización
- 🧴 Revisión de plásticos y reutilización

## Captura
![ARA 5229 screenshot](docs/screenshot.png)

## Demostración
![ARA 5229 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir normas y servicios oficiales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5229.cr` with specs in `spec/ara5229_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
