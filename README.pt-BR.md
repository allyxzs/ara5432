# 🍎 ARA 5432 · Cronista · Lanches Saudáveis Infantis

[![CI](https://github.com/allyxzs/ara5432/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5432/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5432/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5432/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5432/)

## Sobre
Agent local-first e trilíngue para **Lanches Saudáveis Infantis** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🍎 Metas de lanches saudáveis infantis
- 🍎 Kit de lanches saudáveis infantis
- 🍎 Calendário de lanches saudáveis infantis
- 🍎 Favoritos de lanches saudáveis infantis

## Print
![ARA 5432 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5432 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5432.cr` with specs in `spec/ara5432_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
