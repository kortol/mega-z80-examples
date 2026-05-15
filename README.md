# Examples

このディレクトリには性格の異なるサンプルが混在しています。

## Active Samples

- `hello/`
  - 最小の CP/M 向けサンプル
- `hello-msx/`
  - MSX 向けの小さな動作サンプル
- `bbcbasic-z80/`
  - 上流 [`jblang/bbcbasic-z80`](https://github.com/jblang/bbcbasic-z80) 由来の実ファイル検証用

## Regression / Compatibility Inputs

- `p1-c/`
- `p1-d/`
- `z80test/`
- `cpm2-asm/`

これらはテストや互換確認の入力として使う前提で、必ずしも「整った配布サンプル」ではありません。

## Imported Reference Corpora

- `Z80-Optimized-Routines/`
- `z80float/`
- `cpm2-plm/`

外部由来の資料やコード群です。現役の product sample というより、調査・比較・将来検証のための参照資産です。

## Rule

- `src/` や原本入力は追跡する
- `build/`, `dist/`, `.rel`, `.bin`, `.map`, `.sym` などの生成物は原則追跡しない

## Upstream Sync

- `bbcbasic-z80/` は upstream source を置くディレクトリとして扱う
- 再同期するときは `tools/sync-bbcbasic-z80.ps1` を実行する
- `bbcbasic-z80/README.md` は upstream 由来なので、ローカル運用メモはこの README 側へ書く
