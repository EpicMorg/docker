FROM docker.io/zabbix/zabbix-server-pgsql:8.0-ubuntu-latest
ENV DEBIAN_FRONTEND=noninteractive
# UTF-8 out of the box (Cyrillic in logs / CLIs): upstream leaves LANG unset (POSIX);
# LC_ALL stays unset so `docker run -e LANG=...` can override it
ENV LANG=C.UTF-8
LABEL org.opencontainers.image.vendor="EpicMorg DevTeam, developer@epicm.org"
LABEL org.opencontainers.image.authors="STAM, kasthack, Aleks-Z"
LABEL org.opencontainers.image.source="https://github.com/EpicMorg/docker"
LABEL org.opencontainers.image.title="EpicMorg Zabbix server (PostgreSQL)"
LABEL org.opencontainers.image.description="Official Zabbix 3.0-8.0 images (Ubuntu) + admin tools, extra CA certs, locales"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.documentation="https://github.com/EpicMorg/docker"
LABEL org.opencontainers.image.url="https://github.com/EpicMorg/docker"
LABEL donate.crypto.TON="EQDvHXRK-K1ZieJhgTD9JZQk7xCnWzRbctYnUkWq1lZq1bUg"
LABEL donate.crypto.ETH="0x26a8443a694f08cdfec966aa6fd72c45068753ec"
LABEL donate.crypto.BTC="bc1querz8ug9asjmsuy6yn4a94a2athgprnu7e5zq2"
LABEL donate.crypto.LTC="ltc1qtwwacq8f0n76fer2y83wxu540hddnmf8cdrlvg"
LABEL donate.crypto.NVC="4SbMynYETyhmKdggu8f38ULU6yQKiJPuo6"
LABEL donate.crypto.DOGE="DHyfE1CZzWtyaQiaMmv6g4KvXVQRUgrYE6"
LABEL donate.crypto.PPC="pQWArPzYoLppNe7ew3QPfto1k1eq66BYUB"
LABEL donate.crypto.RVN="R9t2LKeLhDSZBKNgUzSDZAossA3UqNvbV3"
LABEL donate.crypto.ZEC="t1KRMMmwMSZth8vJcd2ZHtPEFKTQ74yVixE"
LABEL donate.crypto.XMR="884PqZ1gDjWW7fKxtbaeRoBeSh9EGZbkqUyLriWmuKbwLZrAJdYUs4wQxoVfEJoW7LBhdQMP9cFhZQpJr6xvg7esHLdCbb1"

USER root

##################################################################
#                  editing sources list
##################################################################
COPY sources.list /etc/apt/sources.list
COPY ubuntu.sources /etc/apt/sources.list.d/ubuntu.sources
COPY locale.gen /etc/locale.gen

##################################################################
#        locales postinst workaround (Ubuntu 26.04, uutils)
##################################################################
# The base image ships /etc/default/locale as a plain file. locales' postinst
# then moves it to /etc/locale.conf and runs `ln -sfr` back in the same layer;
# with uutils coreutils on the overlay-backed buildah agents that ln fails with
# "Already exists" and dpkg aborts. Do the transition here in two separate
# layers so the postinst finds the symlink already in place (no-op elsewhere).
RUN if [ -f /etc/default/locale ] && [ ! -L /etc/default/locale ] && [ ! -e /etc/locale.conf ]; then \
      cat /etc/default/locale > /etc/locale.conf && rm -f /etc/default/locale; \
    fi
RUN if [ -e /etc/locale.conf ] && [ ! -e /etc/default/locale ] && [ ! -L /etc/default/locale ]; then \
      ln -s ../locale.conf /etc/default/locale; \
    fi

##################################################################
#                   installing utils
##################################################################
RUN apt-get update -y && \
    apt-get install -y --allow-unauthenticated --no-install-recommends --no-install-suggests \
        acl \
        apt-transport-https \
        apt-utils \
        aptitude  \
        ca-certificates \
        console-cyrillic \
        curl \
        dos2unix \
        fontconfig \
        gnupg \
        htop \
        iftop \
        iotop \
        iperf \
        iperf3 \
        iputils-ping \
        jq \
        locales \
        logrotate \
        lsb-release \
        lsof \
        lynx \
        mc \
        nano \
        nmap \
        openssl \
#        pev \
        php-cli \
        php-curl \
        procps \
        smbclient \
        sudo \
        telnet \
        tmux \
        util-linux \
        uuid-runtime \
        wget

RUN echo "zabbix ALL=(ALL) NOPASSWD: /usr/bin/nmap" > /etc/sudoers.d/zabbix

##################################################################
#                   govc (VMware vSphere CLI)
##################################################################
# for VMware externalscripts (e.g. ESXi SMART via `govc host.esxcli`, parsed with jq);
# not packaged for Ubuntu. curl, not aria2c: these images are upstream Ubuntu, curl is already
# there; the sha256 pin is from the release checksums.txt
ARG GOVC_VERSION=0.56.2
ARG GOVC_SHA256=12889f30e42e868487041f6628e9789606c80e13a194fb37c099abffc92d5a59
RUN set -eu; \
    t="$(mktemp -d)"; \
    curl -fsSL --retry 5 --retry-all-errors -o "$t/govc.tar.gz" \
      "https://github.com/vmware/govmomi/releases/download/v${GOVC_VERSION}/govc_Linux_x86_64.tar.gz"; \
    echo "${GOVC_SHA256}  $t/govc.tar.gz" | sha256sum -c -; \
    tar -xzf "$t/govc.tar.gz" -C /usr/local/bin govc; \
    chown root:root /usr/local/bin/govc; \
    chmod 0755 /usr/local/bin/govc; \
    rm -rf "$t"; \
    govc version | grep -q "${GOVC_VERSION}" || { echo "FATAL: govc is not ${GOVC_VERSION}" >&2; govc version >&2; exit 1; }; \
    jq --version

##################################################################
#                   locales
##################################################################
# locales' postinst does not regenerate an already generated set: build our locale.gen explicitly
RUN locale-gen

##################################################################
#                   Assertions
##################################################################
RUN set -eu; \
    for l in C.utf8 en_US.utf8 en_GB.utf8 ru_RU.utf8 ru_RU.cp1251 ru_RU.koi8r ru_UA.utf8 uk_UA.utf8 de_DE.utf8 fr_FR.utf8; do \
      locale -a | sed 's/-//g' | grep -qix "$l" || { echo "FATAL: locale $l not generated" >&2; locale -a >&2; exit 1; }; \
    done; \
    [ "$(locale charmap)" = UTF-8 ] || { echo "FATAL: charmap is $(locale charmap), not UTF-8" >&2; exit 1; }; \
    [ "$(printf 'Привет' | wc -m)" = 6 ] || { echo "FATAL: multibyte text is not counted as characters" >&2; exit 1; }

COPY usr/local/share/ca-certificates /usr/local/share/ca-certificates
RUN update-ca-certificates --fresh

USER zabbix
