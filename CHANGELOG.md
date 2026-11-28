# Changelog

## 1.0.1 — 2026-11-28

Fixes in the Pascal parser. / Correções no parser de Pascal.

* Records declared with upper-case keywords (`RECORD ... END`, `PACKED RECORD`, `RECORD HELPER`) were read as plain type
  aliases: no members and no member documentation. / Records com palavras-chave em maiúsculas eram lidos como simples
  aliases, sem membros nem a documentação deles.
* `object` types now list their fields, methods and ancestor. / Os tipos `object` passam a ter campos, métodos e ancestral.
* The fields of the variant part of a record (`case ... of`) are listed, and their types are no longer taken as ancestors.
  / Os campos da parte variante de um record (`case ... of`) passam a ser listados, e os seus tipos já não são tomados
  como ancestrais.

## 1.0.0 — 2026-10-23

First release. / Primeira versão.

* Documentation generator for Object Pascal (Delphi, Free Pascal, Lazarus) based on Doxygen 1.19: units, classes, records,
  interfaces, helpers, generics, routines, properties, enumerations, forms (`.dfm`, `.fmx`), Delphi and Lazarus projects.
* Output: HTML (search, tree view, source browser, graphs through Graphviz `dot`), LaTeX/PDF, XML, SQLite, tag files, CHM files.
* All **221 options** of the Doxyfile are implemented; page texts in 12 languages.
* Command line tool (Win32, Win64, Linux64) and a VCL GUI (Win32, Win64) to edit the options and run it.
* Documentation in English and Portuguese with the reference of every option (`docs/`).
* Windows executables are not code-signed yet. / Os executáveis Windows ainda não têm assinatura de código.

License: GPL-2.0; see `LICENSE` and `THIRD_PARTY_NOTICES.md`.
