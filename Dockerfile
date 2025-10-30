FROM ocaml/opam:ubuntu-20.04-ocaml-4.10

RUN sudo apt-get update \
    && sudo apt-get install -y bc sudo wget \
    && sudo apt-get clean

COPY bootstrap.sh bootstrap.sh
RUN /bin/bash bootstrap.sh

WORKDIR /home/opam/MicSE-Public
