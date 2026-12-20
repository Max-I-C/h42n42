FROM ocaml/opam:ubuntu-22.04-ocaml-5.2

# System libraries needed by the OCaml packages
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
      libgmp-dev libsqlite3-dev libssl-dev libgdbm-dev m4 pkg-config zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*
USER opam

WORKDIR /home/opam/app

# OCaml dependencies (before COPY, so they stay cached when the code changes)
RUN opam install -y eliom.11.1.1 ocsipersist-sqlite.2.0.0 ocsipersist-sqlite-config.2.0.0
RUN opam install -y dune ocsigen-ppx-rpc lwt_ppx \
      "js_of_ocaml-compiler>=5" "js_of_ocaml-ppx>=5" "js_of_ocaml-ppx_deriving_json>=5"

# Code + build
COPY --chown=opam:opam . .
RUN opam exec -- make all

EXPOSE 8080
CMD ["opam", "exec", "--", "ocsigenserver", "-c", "h42n42.conf.in"]
