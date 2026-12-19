import Lake

open Lake DSL

package struvera

require mathlib from git "https://github.com/leanprover-community/mathlib4" @ "v4.37.0"

lean_lib Struvera where
  srcDir := "formal"
  globs := #[`Certification.+, `Struvera.Certification.+]
