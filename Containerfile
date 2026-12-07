FROM docker.io/library/debian:trixie

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    devscripts \
    debhelper \
    dh-make \
    fakeroot \
    git \
    lintian \
    equivs \
    ca-certificates \
    \
    lsb-release \
    cmake \
    autotools-dev doxygen bison flex libltdl-dev libfl-dev \
    \
 && rm -rf /var/lib/apt/lists/*

RUN apt-get update && apt-get install -y --no-install-recommends \
    pkgconf \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /work
CMD ["/bin/bash"]
