# harness

an agent harness written in ocaml

## project goals

a personal project to learn the basics of ocaml and agent harness architecture

## setup

assumes debian

### ocaml

instructions from https://ocaml.org/docs/installing-ocaml

1. install opam: `sudo apt install opam`

2. init opam: `opam init -y`

3. init opam env: `eval $(opam env)`

4. install platform tools: `opam install dune ocaml-lsp-server odoc ocamlformat utop`

5. init opam env again: `eval $(opam env)`

6. confirm that utop works: `utop` (`#quit;;` to exit)

## usage

1. `dune exec ./bin/main.exe`

2. do agent stuff

3. ctrl+d to exit
