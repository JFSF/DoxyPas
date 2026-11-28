# Local patches to DelphiAST

Upstream: https://github.com/RomanYankovsky/DelphiAST, commit 3840253 (2026-01-25), MPL-2.0 (see LICENSE).
Files under `Source\` keep their original license headers. Every change below must also be reported upstream
when it is not DoxyPas-specific.

| # | File | Change | Why |
|---|---|---|---|
| 1 | `Source/DelphiAST.pas` (`SetCurrentCompoundNodesEndPosition`) | Removed `Temp.FileName := Lexer.FileName;` | The end position is taken after the lexer looked ahead, so a `{$I}` include right after a declaration changed the *start* file of the node. DoxyPas maps node positions to source files and needs the file where the node begins. |
| 2 | `Source/SimpleParser/*.rsj` | Not vendored | Resource file not needed to build. |
| 3 | `Source/SimpleParser/SimpleParser.Lexer.pas` (`IsIdentifierChar`-like function near line 1910) | `TCharacter.IsX(AChar)` replaced by the `TCharHelper` form `AChar.IsX` | Delphi 13 marks the class form deprecated (W1000); same behavior. |
| 4 | `Source/DelphiAST.pas` (`ObjectType`) | New override that pushes a `ntType` node with `type="object"` and moves the members under their visibility nodes | The type declaration path calls `ObjectType` directly, bypassing `StructuredType`, so an `object` type had no type node and its members were lost. |
| 5 | `Source/SimpleParser/SimpleParser.pas` (`ObjectType`) | `ObjectMemberList` replaced by `ClassMemberList` | The object-specific member rules are not mapped by the builder; the class ones are, and accept the same syntax. |
| 6 | `Source/DelphiAST.pas` (`FieldDeclaration`, `AddFieldNodes`) | Fields of a variant part (`case ... of 0: (A: Integer)`) become `ntField` nodes like the other fields; the grouping code of `ClassField` moved to `AddFieldNodes` | The variant fields were loose `ntName`/`ntType` nodes that no consumer could read. |
