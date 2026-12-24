# Changelog

## 2026
* `oct` — next (unreleased)
  * READMEs: the digest of a tag can differ between docker.io / quay.io / ghcr.io (same image, other layer compression) - they said it was always the same.
  * `enodia` 2.4.0; `:2` and `:latest` move from 2.3.2 to 2.4.0.
  * `enodia` 2.3.2 (CVE severities in `/metrics` for Ubuntu and the RHEL family); `:2` and `:latest` move from 2.3.1 to 2.3.2.
  * `enodia` 2.3.1 (Keycloak probe: `client-credentials`); `:2` and `:latest` move from 2.3.0 to 2.3.1.
  * CI: `Manual - Build leaves` (`manual.leaf.yml`) - builds and publishes only the given leaf dirs.
  * `enodia` 2.3.0; `:2` and `:latest` move from 2.2.1 to 2.3.0; README: the new optional `--state` file needs a writable directory mount.
  * `zabbix-mcp-server`: **new** `8.0`, `latest`, `trunk` - Zabbix's official MCP server (Zabbix API for AI agents) + our CAs and locales; short tool list, no nmap / sudo / PHP. README: write tools and plain HTTP are upstream's defaults, how to make it read-only. Suggested by the private project's fork.
  * CI: `_build-leaf` input `wide-uids` (more subuids for rootless buildah), on for `teamcity-server` - JetBrains' 2020.2 - 2020.2.4 images hold files of uid 3175151 and did not unpack; `Apps - TeamCity Server` by hand takes an `include` regex.
  * `teamcity-server`: every release JetBrains publishes as an image, 9.1.7 - 2026.3.1 (132 releases + `latest`; were 13). JDK 8 for 9.1.7-2019.2, 11 for 2020.1-2022.10, 17 / 21 as before. The cron (Tue/Thu/Sat) builds `latest` + the newest patch of each line (`leaves.py --newest-per-line`), all releases are built after Chain 30 or by hand.
  * `zabbix` 8.0 `server-pgsql` / `server-mysql` / `proxy-mysql` / `proxy-sqlite3`: `govc` 0.56.2 (VMware vSphere CLI, sha256-pinned, fatal version check) in `/usr/local/bin` for VMware external scripts; `jq` was already there. About +50 MB per image. Suggested by the private project's fork.
  * `redis` 6.2-8.10: `REDIS_RDB_POLICY` kept only the last point on 7.x+ (after an `include` every `save` line replaces the previous one, so `3600#1 300#100 60#10000` became `60 10000`); 7.x+ now gets one `save` line with all points, 6.2 keeps one line per point. Smoke test asserts the full policy; README: the base config's `save` lines are dropped, and `dir`/`logfile`/`pidfile`/`unixsocket`/`daemonize` must be commented out of a distro base config.
  * `java/jdk*` (8-27), `github|gitlab/runner/{atlassian,android}-sdk`, `vscode-server/android`: Maven from Maven Central with the Apache CDN (`dlcdn.apache.org`) as a second aria2c source - Central answered 429 to parallel CI jobs; the runners and vscode-server now check `MAVEN_SHA256` too.
  * `debian` trixie / sid / `astra` 1.7 / 1.8 `develop`: zlib from two mirrors (`zlib.net`, GitHub release) with a pinned sha256 - zlib.net answered 415 to a GitHub-hosted runner.
  * `debian` sid `develop`: `yasm` is gone from sid, `nasm` instead.
  * `apache2` php5.3-8.5 (and everything built on it: nextcloud, testrail, swarm, ...): `mod_removeip` off by default - the Debian package enables itself on install and rewrote every client address to 127.0.0.1, so `remoteip` behind a reverse proxy never saw real IPs (Nextcloud brute-force throttling treated all clients as one). `APACHE_REMOVEIP=true` turns it on at start; fatal assertion that it is off in the image.
  * Dependabot off: `.github/dependabot.yml` removed, security updates and alerts disabled (ansible pins are owned by `bin/python/ansible-versions-sync.py`; its security PRs only failed).
  * `torrserver`: pinned to `MatriX.150` (+ sha256 check) instead of `releases/latest` - upstream `Silo.*` is a rewrite (YAML config via `-c`, no `--port`/`--path`/`--version`, new data layout) and broke the build.
  * `debian` trixie / `astra` 1.7 / 1.8 `develop`: ncurses 5.9 from two mirrors (`ftp.gnu.org`, then `invisible-island.net`, which answers 403 to GitHub-hosted runners and 502 at times) with a pinned sha256.
  * `pg-upgrade-tool` README: new cluster must match the old one (checksums / encoding / locale via `pg_controldata`, `-k`; 18 has checksums on by default), alternative init via `epicmorg/postgres` with the same `POSTGRES_INITDB_ARGS`, one mount for `--link` / `--clone` (EXDEV), `-w /tmp`, stop the old container with `docker compose stop -t 120` (reported by a user upgrade 14 -> 17).
  * `zabbix` 8.0 LTS: new line (all ten components, `FROM zabbix/<component>:8.0-ubuntu-latest`, same additions as 7.4).
  * atlassian: new releases (jira 9.12.42 / 10.3.27 / 11.3.13, confluence 9.2.27 / 10.2.20 / 11.0.1, bitbucket 9.4.27 / 10.2.9 / 10.5.2, crowd 7.2.6, fisheye-crucible 4.9.16, bamboo 10.2.26 / 12.1.13, mesh 3.4.21 / 4.2.6 / 4.6.1); new bamboo 13 line on jdk25 (13.0.1, latest; Java 25 only per Atlassian supported platforms); `atlassian-versions-update.py` gets an `EXCLUDE` list so crowd 1.4.8 (WAR only) is not re-added, and `latest` never steps back (the `current` feed listed only LTS lines: bitbucket 10.2.9 / mesh 3.4.21 instead of 10.5.2 / 4.6.1).
  * `java/jdk*`, `github|gitlab/runner/{atlassian,android}-sdk`, `vscode-server/android`: Maven from Maven Central (`repo1.maven.org`) instead of `archive.apache.org`, which rate-limits / hangs CI downloads (`atlassian-sdk` failed in Chain 40); same archive, pinned SHA256 unchanged.
  * `swarm` 2026.4: build 3100196 -> 3128998 -> 3138518 (Perforce re-released 2026.4 twice and removed the old `.deb` each time; `.deb` and `swarm.tgz` checksums updated).
  * `github/runner/php*`, `gitlab/runner/php*`: mirror `PECL_GEARMAN_VERSION` (ENV parity failed after the gearman addition; synced with `bin/python/php-env-mirror-sync.py`).
  * `redis` 6.2-8.10: `HEALTHCHECK` was unhealthy forever with `REDIS_PASSWORD_FILE` (the entrypoint reads the file for redis-server only, the check used the empty `REDIS_PASSWORD` -> `NOAUTH`; `depends_on: service_healthy` never started), also with an ACL file, `--requirepass` or TLS-only; now `redis-healthcheck` (password file or variable, TLS when the TLS port is the only one, `NOAUTH` / `WRONGPASS` = alive); fatal smoke checks for all five cases (reported by the private project's port)
  * `nginx` 1.25-1.31 (`main`): ships its own `nginx.conf` again - `COPY etc` was commented out in the August rework, so the images had the stock `make install` config (`worker_processes 1`, workers as nobody, a hardcoded server, **no includes**): vhosts mounted into `sites-enabled` and modules in `modules-enabled` were silently ignored. Config: `include modules-enabled/*.conf`, `conf.d/*.conf`, `sites-enabled/*`, `user www-data`, `ssl_protocols TLSv1.2 TLSv1.3` (was TLSv1-1.2, no 1.3), `ssl_prefer_server_ciphers off`, `types_hash_max_size 2048`; `sites-enabled/default.conf` on by default (80, `/var/www/html`, as before); `modules-available/` generated at build time (one `load_module` per module, `10-` ndk / stream / mail, `50-` the rest; none on by default); unused `init.d`, `default`, `ufw`, `logrotate.d`, the misspelled empty `modules-avalible` and `snakeoil.conf` (no certificate in the image) removed; fatal checks: every module loads, the includes and the default site are in `nginx -T`, TLS 1.2 / 1.3, `nginx -v` = `NGINX_VERSION_FULL`. `nginx` `<ver>-php*`: inherit `nginx.conf` and snippets from `main` (their own copies removed), only the PHP default site is theirs; fatal check that the includes are there
  * `nextcloud`: **new** `35` / `35-patched` (35.0.2) - 35 came out but only `latest` followed it, so the major could not be pinned; `nextcloud-sync.py` now fails when the newest Docker Hub major has no `pure/<N>` leaf or a tag has no `patched/<N>`
  * `nginx` `<ver>-php*` combos and `apache2:php*`: apt packages `fping`, `netcat-openbsd` and `gearman-job-server` (the `gearmand` binary only, no supervisor program) - needed by apps moved from Debian / sury images
  * `nginx` 1.30-php* / 1.31-php*: `NGINX_VERSION_FULL` was stale (1.30.4 / 1.31.3 while the binary copied from `main` is 1.30.6 / 1.31.8) - only the ENV and the build's `OK:` line were wrong; all 105 combos now fail the build when `nginx -v` differs from `NGINX_VERSION_FULL` (reported by the private project's port)
  * `nextcloud` (all `pure` tags, `patched` inherit it): `nc-force-jobs` - runs the background jobs whose `last_run` is older than N days with `occ background-job:execute --force-execute`, one at a time (`-n` list only, `-d DAYS`, `-c CLASS-REGEX`; as root it switches to `www-data`; Nextcloud 26+) - for a backlog after a daily / missed cron or a maintenance window the cron never hit; build smoke test lists the jobs and runs the Cleanup ones; README: cron every 5 minutes, `maintenance_window_start`, the tool
  * `php` 5.3-8.5 and `teamcity-agent:php*`: PECL `gearman` (on, as sury's `php-gearman`) - 1.1.2 on 5.3-5.6, 2.1.3 on 7.0, 2.1.4 on 7.1, 2.2.1 on 7.2-8.5 (newest release whose PECL php range covers the line); built on Debian's `libgearman-dev` (libgearman links no OpenSSL); fatal checks: loaded, no unresolved deps, no libssl, `GearmanClient` exists
  * base `light` (trixie, sid, astra 1.7 / 1.8) and everything built on it: `ENV LANG=C.UTF-8` - containers ran in the POSIX locale, Cyrillic and other non-ASCII text broke in CLIs and logs; `LC_ALL` stays unset, images that set their own `LANG` (postgres, rabbitmq, teamcity, erlang, atlassian) keep it; `uk_UA`, `de_DE`, `fr_FR` UTF-8 locales generated as well (+3 MB locale archive); fatal assertions: locales present, charmap UTF-8, Cyrillic counted as characters
  * `jdk`: Gradle 9.5.1 → 9.8.2 (17+) and 8.14.5 → 8.14.6 (8 / 11 / 16), sha256 from services.gradle.org
  * `rabbitmq` 3.9-4.4: the build-time smoke test sets `RABBITMQ_DIST_PORT` (AMQP port + 20000) - the Erlang distribution port stayed at 25672 whatever port the test picked, so two builds on one host network (buildah `--network=host`) failed with `dist_port_already_used`
  * `jdk`: Kotlin 2.4.21 (compiler + native prebuilt); every download is sha256-checked - the JDK archive on all tags (Temurin from api.adoptium.net, Zulu 6 / 7 from api.azul.com), Maven (sha256 of the archive verified against Apache's .sha512), Gradle and Kotlin (their published .sha256); Maven 3.9.16 is already the newest 3.9 (4.0 is still a release candidate)
  * `python` (all versions but `dev`, which builds cpython `main`): the python.org tarball is sha256-checked (python.org API; 2.6.9 / 3.0.1, whose API md5 is stale, verified by their GPG signatures), on 2.6 / 2.7 / 3.2 / 3.3 also the pip and setuptools archives (PyPI digests)
  * `python`: 3.10.22, 3.11.18, 3.12.16, 3.13.18, 3.14.10; `3.15` is the final `3.15.2` (it built `3.15.0rc1` while its ENV said `3.15.0`); **new** `3.16` (`3.16.0a1`, python.org tarball) - `dev` stays on cpython `main` and no longer pushes the `3.16` tag; fatal check that the interpreter reports exactly `PYTHON_FULL_VERSION` (a git build may add `+...`); README statuses per the release cycle (3.10 end-of-life, 3.11 EOL 2027-10, 3.13 security, 3.15 bugfix)
  * `jdk`: Temurin 8u504-b01, 11.0.32.1+1, 17.0.21+9, 21.0.13+9, 25.0.5+8, 26.0.2.1+1; **new** `jdk:27` (Temurin 27.0.1.0.2+1); the archive of every updated tag is checked against the sha256 from api.adoptium.net; Zulu 6 / 7 already at their last CA builds
  * `python` 3.9-3.16 (dev): setuptools pinned to `80.9.0` (as the README always listed) instead of the newest - setuptools 82+ removed `pkg_resources` (images shipped 82.0.1 / 84.2.1), vendor tooling such as Dell `dellemc.unity` fails to import it; fatal check that `import pkg_resources` works; pip still the newest
  * `ansible` 2.11-2.21 and `teamcity-agent:ansible-*`: `setuptools==80.9.0` in the runtime venv (a Python 3.12+ venv has no setuptools at all, so `pkg_resources` was missing); fatal `import pkg_resources` check, also in `ansible-versions-sync.py`
  * `enodia` 2.2.1 (probe fixes: mysql / mariadb handshake, postgresql default database, `${VAR}` verbatim, cve update); `:2` and `:latest` move from 2.2.0 to 2.2.1; the release archive is now checked against the sha256 from the release's `checksums.txt`
  * `zabbix` (all versions and components): `ENV LANG=C.UTF-8` (upstream images run in POSIX), `uk_UA` / `de_DE` / `fr_FR` UTF-8 locales, `locale-gen` run explicitly (locales' postinst does not rebuild an existing set), fatal locale / UTF-8 assertions
  * `python` (all lines): fatal assertion that the interpreter prints Cyrillic through a pipe with the image's default environment (2.x-3.6 depend on the base's `LANG=C.UTF-8`)
  * CI build job: one registry auth file for the whole job (`REGISTRY_AUTH_FILE` in `$RUNNER_TEMP`) used by every `buildah login` (now also quay.io) and by buildah-wrapper's build / push; the job prints who buildah is logged in as per registry - docker.io base pulls ran as anonymous despite successful logins (`unauthenticated pull rate limit` on webtlo / zabbix); `advanced.zabbix` releases build at most 20 leaves at once (~90 parallel pulls of `zabbix/*` from Docker Hub)
  * `webtlo` (all tags): base pulled from `ghcr.io/keepers-team/webtlo` instead of `docker.io/berkut174/webtlo` - the project publishes the same image there (same digests); the 21 parallel builds hit Docker Hub's pull rate limit (`toomanyrequests`) and all failed on 2026-10-24
  * `crowd` 1.3, 1.3.2, 1.3.3, 1.4: build - their tarballs ship no `apache-tomcat/bin/setenv.sh` (catalina.sh sources it when present), the template now writes the one 1.4.x ships before setting `JVM_*` / `crowd.home` in it; `crowd` 1.4.8 removed - Atlassian has only a WAR for it, no standalone tarball (never published)
  * OCI labels: the `Dockerfile.<variant>` files (`Dockerfile.jdk11` & co. of jira / confluence / bitbucket / crowd / fisheye-crucible / atlassian-sdk, qbittorrent `Dockerfile.libtorrent1`, steam `Dockerfile.debug`, ~1450 files) still had `LABEL maintainer` and no own title / description - regenerated / synced; `oci-labels-sync.py` and its PR check now cover every `Dockerfile*` of a leaf
  * CI: workflows `atlassian.fisheye.02-04` / `atlassian.crucible.02-04` removed - `fisheye/2+` and `crucible/2+` are symlinks to `fisheye-crucible/*`, a sparse checkout of a symlink brings no leaves, so they ran an empty matrix (green, nothing built); FishEye / Crucible 2+ are published by `atlassian.fisheye-crucible.02-04` as `epicmorg/fisheye-crucible`; README badges point there
  * `bitbucket-mesh` (all tags): git is `epicmorg/git:<line>` pinned per Mesh release (table `mesh_git` in `bin/ansible/roles/atlassian.mesh/vars/main.yml`: 1.0.0 → 2.36 … 3.4.16+ / 4.2.2+ → 2.54, the newest line the release's mesh-core jar accepts) instead of Debian's git plus a from-source build of git in 129 of 133 images (gcc in the final image, tarball via curl without sha256); `mesh-git.sh` now only asserts at build time that the release accepts the pinned git
  * OCI labels ([#139](https://github.com/EpicMorg/docker/issues/139), ADR-008): every image sets its own `org.opencontainers.image.title` / `description` - about 2950 images had none and showed the Debian base's ("EpicMorg Debian"), zabbix / webtlo / vscode-server / sentry carried a copy of the base labels; legacy `LABEL maintainer` dropped everywhere incl. base light (vendor + authors stay; sethforprivacy / Guahos moved to `authors`); Atlassian templates carry them (`EpicMorg Jira`, ...); `bin/python/oci-labels-sync.py` (`--check` in workflow `docs.oci-labels.yml`), ansible generator writes them
  * CI helpers `leaves.py` and `registry-descriptions.py` moved from `.github/scripts` to `bin/python` next to the other repository tools; workflows (paths, sparse checkouts) follow
  * root `Makefile` rewritten ([#139](https://github.com/EpicMorg/docker/issues/139)): the ~4800 lines of hand-kept per-leaf targets (81 of them pointing at folders that no longer exist) are gone - `make base | base-sid | base-astra | gcc | runtimes | apps | advanced | atlassian | games | images` and `make build P=<folder>` run `bin/python/cascade.py` over the tree in CI chain order (`DRY=1`, `NO_DEPLOY=1`, `CASCADE_ARGS=`); utility targets (`pip`, `chmod`, `clean`, `ansible.gen.*`, docker-compose) kept, `experimental-sentry` no longer calls the missing `sync` / `patch`; `bin/python/atlassian-makefile-sync.py` removed (nothing left to generate)
  * Atlassian releases: `jira` 9.12.40, 10.3.26, 11.3.12 (`latest`); `confluence` 9.2.26, 10.2.19; `bitbucket` 9.4.26, 10.2.8, 10.5.1 (`latest`); `crowd` 6.3.7, 7.0.3, 7.1.7, 7.2.4 (`latest`); `fisheye-crucible` 4.9.15 (`latest`); `bamboo` 10.2.24, 12.1.12 (`latest`)
  * **new** `confluence` 11 (`11.0.0`, `latest`) on `epicmorg/jdk:25` - Java 25 is the only JDK Atlassian supports for 11.0; workflow `atlassian.confluence.11.yml`
  * downloads with a pinned sha256 also try byte-identical mirrors (aria2c alternatives for the same file, sha256 still decides): `php` tarball (and nextcloud's php-src for imap) from `github.com/php/web-php-distributions`, OpenLDAP (`openldap`, php ldap, mongo, testrail auth) from `mirror.eu.oneandone.net`, ncurses (mysql / mariadb) from `mirrors.kernel.org/gnu` and `invisible-island.net`, MySQL from `downloads.mysql.com/archives` (where a release moves once superseded); php's `fetch` takes extra URIs; generators (mongo, nextcloud, testrail template) carry them
  * `git` (all lines): the source tarball also from `cdn.kernel.org` and `mirrors.mit.edu` (aria2c alternatives for the same file, sha256 unchanged) - `mirrors.edge.kernel.org` timed out on CI runners (2.7, 2.48 failed)
  * `bitbucket` (all tags): git is `epicmorg/git:<line>` pinned per Bitbucket major.minor(.patch) to the newest line Atlassian's "Supported platforms" page lists for it (e.g. 5.16 → 2.19, 7.21.0–8 → 2.35, 7.21.9+ → 2.39, 8.9.21+ → 2.47, 8.19.21+ / 9.4.9+ / 10.x → 2.50; known-bad 2.48, 2.51–2.53 skipped) instead of the base's newest git; table `bitbucket_git` in `bin/ansible/roles/atlassian.bitbucket/vars/main.yml`, a minor missing there fails the generation
  * `nextcloud` (all tags, same names): moved onto our base - `epicmorg/apache2:php<X.Y>` (the official image's PHP line per tag, php-fpm instead of mod_php) with Nextcloud, `/entrypoint.sh`, `/cron.sh`, the crontab and the image's php.ini / Apache settings taken from `nextcloud:<major>`; drop-in: same volume, user, ENV, hooks, CMD / STOPSIGNAL; php-fpm keeps the container environment (`config/*.config.php`), pool up to 150; `smbclient` / `inotify` / `imap` on the line's OpenSSL (static UW c-client 2007f); moved to `linux/ecosystem/apps/nextcloud`, workflow `apps.nextcloud.yml` (also after the apps chain); generator `bin/python/nextcloud-sync.py`
  * `php` 7.2-8.5: phpredis `auth(false)` / `auth(null)` no longer segfaults (NULL password in AUTH; Nextcloud 14-21 pass `getenv()` = false without `REDIS_HOST_PASSWORD`) - returns false
  * `nextcloud`: PECL `inotify` / `smbclient` / `imap` from pinned, sha256-checked tarballs (aria2c) instead of `pecl install <name>` - pecl.php.net answered "No releases available" and old PEARs cannot read its channel, so 14-31 failed
  * `nginx` security releases: `1.30.6`, `1.31.8` (CVE-2026-90439, CVE-2026-15176, CVE-2026-93479, CVE-2026-95101, CVE-2026-97629, CVE-2026-97205); 1.25-1.29 are already at their final patch
  * downloads go through `aria2c` with the shared `aria2.conf` (retries, timeouts) and a random user agent everywhere: the generated families (git, git-lfs, mongo, mysql, mariadb, redis, erlang, openldap, freeradius, vault, rabbitmq, php PECL / PEAR files), the atlassian / testrail ansible templates and their images (`ARG WGET_ARGS` dropped), perforce, swarm, qbittorrent, monero, postgres, cassandra, steamcmd, the amxx-sdk / atlassian-sdk / docker agents and runners, vscode-server, the apt keyrings and rustup in the base images (unpinned keys and scripts with `--check-certificate=true`); plain `wget -q` without retries lost git builds to a kernel.org hiccup
  * `php` (all lines): `ldap` (with SASL) and `ssh2` built but off, on the line's own OpenSSL (own Cyrus SASL, OpenLDAP client, libssh2 per OpenSSL branch); `php-env-mirror-sync.py` also mirrors `EMG_PHP_*`
  * `php` (all lines): extensions the Debian / sury packages have - `yaml`, `mailparse`, `memcache`, `gnupg` on; `opentelemetry` (8.0+), `xmlrpc`, `pspell`, `enchant` (8.0+) built but off (`php-enmod`); consumers' mirrored ENV synced
  * `rabbitmq`: the Erlang cookie is created / chowned for `rabbitmq` before the node starts and the HEALTHCHECK runs the CLI as `rabbitmq` - an early root CLI call left a root-owned cookie (node died with eacces)
  * `mysql`: the ended Innovation lines `8.1`–`8.3`, `9.0`–`9.6` at their final patch; every Debian runtime library listed explicitly; `openldap`: first start as root on an empty `/data`; `mariadb`: runtime libraries (RocksDB snappy & co.) listed explicitly
  * **new** `epicmorg/vault:<major.minor>` — HashiCorp Vault `1.13`–`2.2` (`1` = 1.21, `2` / `latest` = 2.2; Community Edition release binaries, signature-checked SHA256SUMS) on trixie; entrypoint is a drop-in for `hashicorp/vault`; job `vault` in the apps chain; generator `bin/python/vault-versions-sync.py`
  * **new** `epicmorg/freeradius:<major.minor>` — FreeRADIUS `3.0` and `3.2` (`3`, `latest`) from source on trixie (GPG-verified tarballs), SQL / LDAP / REST / Redis / Perl / Python 3 / EAP modules on Debian's OpenSSL; drop-in for `freeradius/freeradius-server` (`/etc/freeradius`, `/etc/raddb`, `freeradius -f`); job `freeradius` in the apps chain; generator `bin/python/freeradius-versions-sync.py`
  * `amxx-sdk` agents / runners and `vscode-server:amxx` (1.9, 1.10): the base package comes from the alliedmodders/amxmodx GitHub releases, pinned with sha256 (1.9.0.5303, 1.10.0.5487); amxmodx.org/amxxdrop (was down for maintenance, serves the same files) is an aria2c alternative; vscode-server no longer takes the unpinned `latest` from amxxdrop
  * **new** `epicmorg/mariadb:<line>` — MariaDB `5.5`, `10.0`–`10.6`, `10.11` (`10`), `11.4`, `11.8` (`11`), `12.3` (`12`, `lts`), `13.0` (`13`, `latest`) from the project's bintar tarballs (GPG-verified) on trixie; libaio / ncurses ABI 5 baked, Galera left out; entrypoint is a drop-in for `library/mariadb` (`MARIADB_*` + `MYSQL_*`) with the `bitnami/mariadb` variables and automatic system-table upgrades; job `mariadb` in the apps chain; generator `bin/python/mariadb-versions-sync.py`
  * **new** `epicmorg/mysql:<line>` — MySQL `5.6`, `5.7`, `8.0`, `8.4` (`8`), `9.7` (`9`, `lts`) and Innovation `26.10` (`latest`) from Oracle's generic tarballs (GPG-verified) on trixie; libaio and ncurses ABI 5 baked and wired with `patchelf --force-rpath`; entrypoint is a drop-in for `library/mysql` and takes the `bitnami/mysql` variables (root user, charset, replication, upgrade); job `mysql` in the apps chain; generator `bin/python/mysql-versions-sync.py`
  * php consumers (`teamcity-agent`, `github-runner`, `gitlab-runner` `php*`): mirrored ENV follows the php images again (`PHP_FULL_VERSION` 8.2–8.5, `PEAR_VERSION`, `PHP_PATCHES`) - the ENV-parity check failed after the php security / PEAR updates; new `bin/python/php-env-mirror-sync.py`
  * **new** `epicmorg/erlang:<otp>` — Erlang/OTP `24`–`29` from source on trixie (JIT; crypto/ssl on the baked OpenSSL 3.5, 1.1.1 for OTP 24), `/emg-export` for `COPY --from`; job `erlang` in the runtimes chain; generator `bin/python/erlang-versions-sync.py`
  * **new** `epicmorg/rabbitmq:<major.minor>` — RabbitMQ `3.9`–`4.4` (generic-unix tarballs, GPG-verified) on `epicmorg/erlang` (OTP per line from RabbitMQ's compatibility matrix), management + prometheus on, `-management` tag aliases; entrypoint is a drop-in for `library/rabbitmq` and `bitnami/rabbitmq`; job `rabbitmq` in the apps chain; generator `bin/python/rabbitmq-versions-sync.py`
  * `mongo`: the build-time smoke test picks random free ports, the first-start temporary `mongod` uses the configured `--port`; 7.0.45, 8.0.34
  * **new** `epicmorg/openldap:<major.minor>` — OpenLDAP `2.4`–`2.7` from source on trixie: TLS on the baked OpenSSL 3.5, Cyrus SASL 2.1.28 built against it (+ GSSAPI from Debian's MIT krb5), all overlays / proxy backends / argon2 / pw-sha2 / pw-pbkdf2 as modules, 2.4 with bdb/hdb for old databases; entrypoint is a drop-in for `bitnami/openldap` (same `LDAP_*` variables, `/bitnami/openldap`, ports 1389/1636, uid 1001); `2` / `latest` = LTS `2.6`; generator `bin/python/openldap-versions-sync.py`; job `openldap` in the runtimes chain
  * `php` 5.5-8.1: PEAR upgraded to `1.10.18` from local, sha256-checked files before any `pecl` call (the bundled PEAR cannot read pecl.php.net's chunked REST responses, so `pecl install` failed); 5.3/5.4 already build their extensions from the pecl tarballs
  * `swarm` **2026.4** (build 3100196, now `latest`); `2026.3` follows Perforce's re-release as build 3099467 (the old deb is gone from their apt pool)
  * `php` security releases of 2026-10-21: `8.5.12`, `8.4.27`, `8.3.36`, `8.2.35`; EOL `7.4.33`, `8.0.30`, `8.1.34` get the official php-src fix for CVE-2026-109618 / CVE-2026-109619 as a patch on the release tarball (same tags, listed in the php README, `PHP_PATCHES` / `org.epicmorg.php.patches`)
  * `redis`: the build-time smoke test picks random free ports (parallel builds on host-network builders collided on fixed ones)
  * **new** `epicmorg/mongo:<major.minor>` — MongoDB `1.2`–`9.0` from MongoDB's own binaries on trixie; TLS for `3.x` on OpenSSL 1.0.2g built from Ubuntu 16.04's source package, for `4.x`/`5.0` on baked OpenSSL 1.1.1 + curl + openldap / cyrus-sasl built against it (wired with `patchelf --force-rpath`), Debian OpenSSL 3 for `6.0`+; `mongosh` / database tools; entrypoint is a drop-in for `library/mongo` and takes the common `bitnami/mongodb` variables; generator `bin/python/mongo-versions-sync.py`
  * `teamcity-server` moved from `linux/advanced` to `linux/ecosystem/apps/teamcity/server` and onto our rails: `FROM epicmorg/jdk:<11|17|21>` (trixie; the JDK major JetBrains ships per release) + the TeamCity distribution and start-up scripts `COPY --from jetbrains/teamcity-server:<release>`; same paths, volumes, ports and `tcuser`; generator `bin/python/teamcity-server-sync.py`; own workflow `apps.teamcity-server.yml` (cron Tue/Thu/Sat + after the runtimes chain)
  * **new** `epicmorg/redis:<major.minor>` — every maintained Redis line `6.2`–`8.10` (newest patch, redis.io source, sha256) on trixie: TLS on the baked OpenSSL 3.5, jemalloc, `/emg-export`; entrypoint is a drop-in for `bitnami/redis` (same `REDIS_*` / `ALLOW_EMPTY_PASSWORD` variables, `/bitnami/redis/data`, mounted-etc config, uid 1001); floating `<major>` and `latest`; generator `bin/python/redis-versions-sync.py`
  * **new** `epicmorg/swarm:2026.3` — Helix Swarm (P4 Code Review) from Perforce's filehost tarball on `apache2:php8.4` (php-fpm, Swarm's own P4PHP, LibreOffice previews); drop-in for `perforce/helix-swarm` (same variables and data volume), first-start configuration (user, admin protections, ticket group, config.php, server-side extension) in our entrypoint
  * `readme-sync`: a repository with one version folder keeps its root README in the parent folder when one is there
  * **new** `epicmorg/ansible:<major.minor>` — every ansible-core line `2.11`–`2.21` (newest patch of each), each on the newest Python it supports (`epicmorg/python` 3.9–3.14), with `ansible-lint` and collections picked per line; `/emg-export` for `COPY --from`; floating `latest` — and `epicmorg/teamcity-agent:ansible-<major.minor>` (floating `ansible`); generator `bin/python/ansible-versions-sync.py`
  * our base images are pulled from `ghcr.io/epicmorg/*` instead of Docker Hub (CI hit Docker Hub's pull rate limit); publishing still goes to docker.io + quay.io + ghcr.io
  * `nginx` (main + php): Debian runtime libraries of nginx / modules / libgd / libraqm listed explicitly; nginx+php healthcheck `--start-period=10s`
  * `jira` / `bitbucket`: the distribution archive no longer stays in the image layer
  * `atlassian-sdk`: uses the maven bundled in each SDK, no archive layer, no `atlas-update` (it replaced the pinned SDK)
  * `teamcity-agent:minimal`: a fresh agent takes its default config from `conf_dist`; agents / runners / vscode-server: `BUILDAH_ISOLATION=oci`
  * CI: low ports allowed for build-time `nginx -t`; `buildah login` to docker.io and ghcr.io; `ansible` job in the runtimes chain
* `oct` — `v20261006`
  * **new** `epicmorg/p4d` (r16.2–r26.1): Helix server with a graceful `p4 admin stop` on `docker stop`, `p4d-checkpoint` (docker exec) and `p4d-upgrade` (offline `p4d -xu`) helpers; perforce `base` / `p4p` / `p4d` gained r25.1, r25.2, r26.1; `p4p` got its own db volume (`-R`) and proxy monitoring
  * `apache2:php5.3`–`php5.6` and `nginx:<1.25–1.31>-php5.3`–`php5.6`
  * `testrail` 3.1–5.4 (PHP 5.5 / 5.6 / 7.0 by each release's own requirement; OpenLDAP 2.4 for the PHP 5 auth variants) — 97 TestRail versions in total
  * `qbittorrent` 5.2.0–5.2.4, `webtlo` 4.1.1–4.6.0
  * `gcc` sources from `gcc.gnu.org` (ftp.gnu.org unreachable)
  * tools moved to `bin/python/` (+ `cascade.py`, a folder-based build runner)
  * **new** `epicmorg/git` — every git release branch `1.8`–`2.56` built from source (kernel.org, sha256): baked `curl` 8.21 + `openssl` 3.5, `RPATH`, man pages, `/emg-export` for `COPY --from`; floating `latest` = newest branch
  * **new** `epicmorg/git-lfs` — every git-lfs branch `1.0`–`3.8` (upstream binaries, sha256-pinned, man pages); `0.x` skipped; floating `latest`
  * `debian:trixie` (and children): `git` + `git-lfs` = latest `epicmorg/git(-lfs)` instead of the Ubuntu git-core PPA / packagecloud; `epicmorg-git` placeholder package + apt pin keep Debian's `git` out; `man-db` + git man pages
  * `trixie-develop-light`: expat headers, `gettext`, `asciidoc` / `xmlto` / `docbook` (doc + i18n build deps)
  * `bitbucket`, `trixie` / `astra 1.8` main: dropped `git-mediawiki` (stale in the PPA, broke installs with git ≥ 2.51)
  * fixed `monero` (`monerod` 0.18.5.1, data in the declared volume), `p2pool` 4.18.1 (argv), `torrserver` (port / path expansion), `p4p` (entrypoint was never shipped — the image could not start)
  * READMEs for every image (tag tables generated by `bin/python/readme-sync.py`), Docker Hub / Quay descriptions published by CI
  * CI: clear error on empty registry secrets; `git` / `git-lfs` jobs in the runtimes chain
* `oct` — `v20261004`: **huge refactor** ([#139](https://github.com/EpicMorg/docker/issues/139), [#141](https://github.com/EpicMorg/docker/pull/141))
  * **base**
    * `debian:trixie` is the reference base: `trixie-light` / `trixie` (=main) / `trixie-develop` / `trixie-develop-light`
    * `light` is a doctored `slim` (renamed from `slim`), squashed into a single layer
    * `trixie-develop`: prebuilt `openssl` (1.0.2 / 1.1.1 / 3.5 LTS), `icu`, `curl`, `libpq`, `libxml2`, `zlib`, `zstd` etc. under `/usr/local/share/epicmorg`
    * `debian:sid` reworked (scouting ground, not a reference)
    * `astralinux` `1.7` / `1.8` reworked on the `trixie` pattern; tags kept, added `-develop-light`
    * debian `6`–`12` frozen in the museum: vanilla, 3 tags each (`light` / main / `develop`), weekly rebuild only
    * `bullseye` sources moved to `archive.debian.org`
  * **runtimes** — back in the global pool `epicmorg/<runtime>:<version>`, built `FROM trixie`
    * `gcc` `4`–`16`
    * `python` built from source (incl. museum `2.x` / `3.0`–`3.x`)
    * `jdk`, `nodejs`, `dotnet`, `go`
    * **new** `php` `5.3`–`8.5`: `php-fpm` + `supervisor` (no `mod_php`), NTS, `ionCube`, `phpBolt`, `p4php`, `phpenmod` / `phpdismod` / `php-ext-install`
    * **new** `nginx` `1.25`–`1.31` (all modules pinned, `lua-resty`) + `nginx` × `php` bundles
    * `apache2` with `php-fpm` over a unix socket
    * dependencies baked with a real `RPATH`; fatal build-time asserts (no unresolved libs, one SONAME per library, exactly one `libssl`)
    * per-distro tags `epicmorg/debian:<codename>-<runtime><version>` are no longer published
  * **apps**
    * `teamcity-agent`, `github-runner`, `gitlab-runner`: runtimes via `COPY --from` (php, jdk, node); `docker` / `buildah` / `podman` from the trixie repos, Debian `mono`; added `php85` agent
    * `atlassian` images generated by `bin/ansible`: `jira`, `confluence`, `bitbucket`, `bitbucket-mesh`, `crowd`, `bamboo`, `fisheye-crucible`; JDK per Atlassian docs; `JAVA_HOME` fix in entrypoints
    * `testrail` (+ `ad` / `ldap` auth variants, own `openldap`)
    * `teamcity-server`, `zabbix`, `mattermost` `12`, `nextcloud`, `vscode-server` (all 10 variants fixed), `cassandra`, `postgres` / `patroni`, `enodia` `2.1.0`
    * `maven` downloads from `archive.apache.org`
    * `steam:runtime-sdk-debug` split from `steam:runtime-sdk`
  * **registries & ci**
    * every image mirrored to `docker.io` + `quay.io` + `ghcr.io` (GHCR packages are public)
    * static OCI labels in Dockerfiles, no `latest` on base repos
    * one weekly build chain on GitHub Actions: base → `gcc` → runtimes → apps
    * games parked until Q4 (with `windows`)
  * **docs**: `README` (tags, digest pinning, migrations announced ~1 month ahead), `SUPPORT.md` / `SUPPORT.ru.md`

## 2025
* `sep`-`dec`
  * fixed and reworked `mattermost` images!
  * added new `qbittorrent` images
  * fixed `debian:sid`
  * updated `python` images
    * added `python` version `3.14`
  * updated `node` images
    * added `node` version `25`
  * updated `jdk` images
    * added `jdk` version `25`
  * updated `7-Zip` to `7z2501`
  * added new `atlassian-sdk` images
    * added `8.2.9` version
    * added `9.1.1` version
  * updated `bitbucket` images
  * updated `confluence` images
  * updated `jira` images
  * updated `develop` deps:
    * `openssl`
    * `libatomic`
    * `libxml`
    * `libxslt`
    * etc
  * fixed `astra` version `1.7`
* `aug`:
  * fixed:
    * `python` base images by [@MamonovEvgeniy](https://github.com/MamonovEvgeniy)
    * `vscode` latest image
    * `steamcmd` build pipeline
* `jul`
  * updated:
    * `python`, `node`, `cmake`, 
    * `openssl`, `flutter`, `go`, 
    * `nginx`, `steamcmd`, `KTC`, 
    * `gradle`, `maven`, `jdk`,
    * `testrail`
  * fixed buildah builds
  * fixed `opentracker`, `mattermost`  builds
  * reverted to `dockerhub` as main `mirror`
* `may`-`jun`
  * buildah squash to service images
* `apr`
  * added `cassandra` by ecosystem.
  * restored `astralinux`, reworked, added `1.8` version.
  * fixed `nginx` iamges, added new `1.28` version.
  * added `fisheye` images to `gha`.
  * added `crucible` images to `gha`.
  * added `GitHub Actions` to `Bitbucket` images.
  * added new `telegram` `bot` with `quotes`.
  * updated `cassandra`
  * added support for `Java` base images of custom CA certs
  * added support for `Python` base images of custom CA certs
  * updated `Runssian CA` cert
  * added `EpicMorg CA Root` cert
  * added `github runner` basic images
  * updated `opentracker`
  * updated `retracker`
  * updated `torrserver`
  * udpated `vk2discord`
  * updated `electron-release-server`
  * updated `php` images with `ioncube` module.git a
  * changed default docker regitstry hub to `own`. only for ci builds.
  * updated `nodejs` 
  * updated `jdk` 
  * added new `openssl` version `3.5.0` `lts`
  * added various versions of `cmake`
  * updated `go`
  * added more flutter compablity
  * added `qbittorrent`
  * added `nextcloud` version `31`
  * updated `python`
  * updated `gitlab-runner`
  
* `mar`
  * updated `teamcity-server` iamge
  * added new `atlassian images`: `conflunece` 4 - 9, updated `jira` and `bitbucket`, added new `crowd` iamges.
  * added new base images: `android-sdk` and `amxx-sdk`
  * cleaned up `teamcity-agent` and `gitlab-runner` images
  * updated `kaniko-wrapper` to `2.0.0.1`
  * installed `buildah-wrapper` `0.0.0.2`
  * Makefiles switched to `buildah` build runtime
  * `GHA` switched to `buildah` build runtime
  * updated `nodejs`, `jdk` base images

* `feb`
  * added `zabbix` images with `7.2` version
  * added `OpenSSL` version `3.4.x` and `1.0.2u`.
  * updated `OpenSSL` versions.
  * created `python` base images.
  * updated `nextcloud` images.
  * fixed `sid` and `trixie` images.

* `jan`
  * updated `atlassian` images
  * updated some deps in images:
    * `cmake`, 
    * `openssl`, 
    * `jdk`,
    * `nodejs`
    * etc
  * fixed building of `debian` `12`, `13`, `sid`:
    * temprorary deprecated `boringssl` due compile issues. 
      * also, current maintainer do not like google's `rolling` update politics.

## 2024
* `dec`
  * reworked `dhparam` regeneration in base images
  * fixed `perforce` images
  * new baseline:
  * `qbittorrent`, `perforce`, `Atlassian Jira`, `Atlassian Bitbucket`, `TeamCity Agents`
  * updated `Atlassian Images`:
	* fixed old and added new versions of `Jira`
	* fixed old and added new versions of `Bitbucket`
  * updated `TeamCity Server` images
  * temprary backported legacy `php` images and converted to new `baseline`:
    * full migration to static `php` images planned at `2025y`.
  * updated `nodejs` current and lts images.
  * updated `testrail` images.
  * reworked cleanup when building images
  * Added **DONATION** and **WELCOME** messages to EpicMorg base images:
    * To disable Welcome  message switch `EMG_WELCOME_MESSAGE`  to `false`
    * To disable Donation message switch `EMG_DONATION_MESSAGE` to `false`

* `sep`, `oct`, `nov`
  * fixed some bugs in `Makefile`
  * fixed `Dockerfile` bugs
  * added `Nextcloud` version `30` in `tag`.
		
* `aug`
  * `sentry` and `redash` was set to `experimental` status bacause `ci` is not stable yet.
  * reworked `teamcity:server` image.
  * reworked `vscode` image.
  * updated `monerod` and `p2pool` images to latest versions.
  * updated `nodejs` and `jdk` images to latest versions.
  * added extended `nodejs` and `jdk` base images support.
  * added `dotnet` base images support.
  * added `13-trixie` and `sid` - `Debian` base images support.
  * fixed `Makefile`+ gha
  * added support of `zabbix` version `7.0` + gha
  * dropped `Astra CE\SE` due potencial license issues. Sorry.
  * dropped `kaniko` local script instead of `pip` verion.
  * added `Support Document for Docker Image Concepts in Project` document.
  * backported new `CVE-fixed` versions of `atlassian` images.
  * `WIP`: reworking by new concept of base images and creating new `nginx 1.27.0` with static build.
* `july`
  * Start migration from `Odrey's` repos due to author's rot.
	* [@oerdnj](https://github.com/oerdnj) go to hell, [xenophobe](https://github.com/oerdnj/deb.sury.org/issues/2155)! :fu:
	```
	You say that "I do understand the difference between a government and its people." and contradict yourself ("you are part of the problem") by equating people and the government.

	You are a coward and a xenophobe, who by your actions do NOTHING affect the resolution of the conflict, but only incite hatred and xenophobia.

	The IT community outside of government should not play geopolitics. If you have your own views, do it in your own backyard.

	It is YOU who are part of the problem.
	
	Disrespect for you.
	```
  * updated support of `kaniko` to `v1.23.2-debug` version.
  * fixed build scripts for CI.
  * `BREAKING CHANGE:` reworked `slim`, `main` and `develop` images of `bookworm`:
	* added new default path for sub-folders with custom tools such as `gosu`, `dumb-init` and etc.
	* pattern: `/usr/local/share/epicmorg/<program-name>/<version>/<..some data and files..>`
	* Some child images could install to this folder custom compilled products. Example: `nginx`, `php`, etc.
	* All directories that contains binaryes (`<bin\sbin>`) will be added to `$PATH`.
		* example:
			```
			/usr/local/share/epicmorg/
			|-- 7z
			|   `-- 7z2501
			|       |-- History.txt
			|       |-- License.txt
			|       |-- MANUAL
			|       |-- bin
			|       `-- readme.txt
			|-- dumb-init
			|   `-- 1.2.5
			|       `-- bin
			|-- gosu
			|   `-- 1.17
			|       `-- bin
			|-- lazycli
			|   `-- 0.1.15
			|       `-- bin
			|-- lazydocker
			|   `-- 0.23.3
			|       |-- LICENSE
			|       |-- README.md
			|       `-- bin
			|-- lazygit
			|   `-- 0.42.0
			|       |-- LICENSE
			|       |-- README.md
			|       `-- bin
			|-- lazynpm
			|   `-- 0.1.4
			|       |-- LICENSE
			|       |-- README.md
			|       `-- bin
			`-- p4
				`-- r23.2
					`-- bin
			```

* `jun`
  * added support of `kaniko` build system:
	* defaut build scripts now builds with `kaniko` via `make build` and `make deploy`.
	* classic build via `docker-compose` was saved as `make build-compose` and `make deploy-compose`.
	* added new argument - `dry` or `dry-run`. kind of old `make build`. it only build image locally and cleanup.
  * impoverd `nodejs 0-22` base images. 
    * deprecated installation via package manager.
    * installation from archive.
  	* added `pnpm` to `nodejs 4-22` images
  * updated `nextcloud` to `29` version.
  * added `astra-linux` base images with `jdk6-22`, `python3.10-13`
  * reworked `gitlab` images.
  * reworked `teamcity-agent` images.
  * impoverd `php` base images, added `nodejs` lts support via special tag.
  * reworked all imajes contaned any `jdk`.
    * deprecated installation via package manager.
    * installation from archive.
	* added ALL `jdk` versions.
	* added support for ALL base images.
  * reworked downloading of some zips. kind of `jdk`, `maven`, etc.
  * `jdk6` and `jdk7` was replaced from `deb` to `zip` installation.
  * updated `7zz`, `lazygit`, `kotlin-compiller`, `maven`, `gradle` versions.
  * added suport of `kotlin native prebuild` libs.
  * added suport of `lazycli`, `lazynpm`, `lazydocker`. Thanks to [@jesseduffield](https://github.com/jesseduffield).
* `mar-apr-may`
  * impoverd `postgres 10-16` images.
  * added `timescaledb` supprot to `postgres 11-16` images.
  * `postgres` images migrated from `bullseye` to `bookworm` image.
  * updated `qbittorrent` iamges. added `testing` (rolling) release image.
* `feb`
  * added `astralinux` `1.7` `se` base images - `slim`, `main` and `develop`.
  * updated images: fixes of sources.list, java install logic, updated `python 3.12` iamges
  * added `bitbucket`, `nodejs21`,`nextcloud 28`, `python 3.13` images
  * added `pnpm` to `nodejs 12-21` images
  * fixed `java` images,
  * added `maven`, `gradle`, `kotlin` to compatible `java 8+` images.
  * updated `GOSU` to `1.17`
  * updated `7z` to `7z2501`
  * updated `LazyGIT` to `0.40.2`
  * updated `p4` to `23.2` in base images
  * updated `perforce` iamges - `p4` and `p4p` to `r23.1` and `r23.2`
  * updated `qbittorrent` iamges
  * updated `nodejs` iamges
* `jan`
  * new versions of images
  * CVE-2023-22527 - RCE (Remote Code Execution) Vulnerability In Confluence Data Center and Confluence Server
## 2023
* `sep-oct-nov-dec`
  * `nextcloud` upgrade
  * `nginx` fixed and migrated to `openssl3` + `debion12` base and build stages.
  * new, fully `static`, binary in `qbittorrent` images.
* `aug`
  * added `ninjam` server
  * EOL of `freegpt` by closing project by maintaner - [Em1tSan/freegpt-webui-ru](https://github.com/Em1tSan/freegpt-webui-ru).
* `july`
  * `android-sdk` images of `teqmcity agents` and `gitlab runners` updated
    * `grade` fixed inside containers
    * added `jdk17` support
  * added `freegpt` webui by [Em1tSan/freegpt-webui-ru](https://github.com/Em1tSan/freegpt-webui-ru)
  * updated `atlassian` images
    * added `jira` version `9` images
    * reworked `jira 5-8` iamges
  * updated `nginx` image to `1.25.1`
  * updated `testrail` images
  * added reworked `php5.5` iamge
  * added reworked `php7.0` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * added reworked `php7.1` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * updated reworked `php7.2` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * updated reworked `php7.3` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * updated reworked `php7.4` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * updated reworked `php8.0` + `apache2` images with `cassandra` and `bolt` support
  * updated reworked `php8.1` + `apache2` images with `cassandra`, `ioncube` and `bolt` support
  * added reworked `php8.2` + `apache2` images with `bolt` support
  * added reworked `php8.3` + `apache2` images
* `may-june`
  * `base` images improved
  * `nginx` images updated
    * `nginx-quic` iamges soft-deprecated
  * added `donation` info in `LABEL` sections of containers
  * `nextcloud` images updated
  * added `bolt` encryption to `php`, `apache2` and `testrail` images
  * updated `zabbix` images
    * added new tag `trunk` with `ubuntu-trunk` sync
  * added new `nodejs` images
  * updated `teamcity` `agent` images
  * updated `gitlab` `runner` images
* `apr`
	* `apache2` image fixed
	* added `torrust-index` image
* `feb-mar`
	* added new `sentry` advanced image
* `jan`
	* added new `jira` releases
	* added new `bitbucket` releases
	* added new `confluence` releases
	* added *first* `crowd` release (version `5.1.1`)
	* fixed `git` binary sources
-------------------------------------------------------------------
## 2022
* `dec`
  * `Happy New Year` //Mainteiner's mental holidays
* `nov`
	* added `php8.1`, `apache2 + php8.1` and `teamcity agent + php8.1` images
	* build and `ci` fixes
	* added `gitlab-runner` images
	* updated `nextcloud`, `nginx` and `postgres` images
	* added `nginx` with `http3` and `quic` support
	* fixed `GitHub Actions` and `Makefile`
	* updated `base` images
	* added `node19`, `node4`, `node6`, `node8`
	* added `amxX 1.10`
	* added `dotnet7`
* `oct`
	* just fixes
* `sep`
	* added `debian 6` and `debian 7` iamges. to build them - add `GRUB_CMDLINE_LINUX_DEFAULT="quiet vsyscall=emulate"` if you have newest kernel!
	* added `p2pool` and `monerod` servers.
	* added new versions of `jira`
	* added new versions of `confluence`
	* added new versions of `bitbucket`
* `aug`:
	* added basic support of perforce images. `p4p` already added. versions: `r16.2`, `r17.1`, `r17.2`, `r18.1`, `r18.2`, `r19.1`, `r19.2`, `r20.1`, `r20.2`, `r21.1`, `r21.2`, `r22.1`.
	* added `torrust-tracker`
	* improved `testrail` images: added support of latest versions with `cassandra`
	* added `cassandra` but `3.11` version only
* `july`:
	* splited `zabbix` versions from `3.0` to `6.4` and `latest`.
* `june`:
	* new `python` base images. supported `2.7`, `3.6`, `3.7`, `3.8`, `3.9`, `3.10`, `3.11`
	* added some soft to `debian` base images.
* `april, may` - :x: `BREAKING CHANGES` :x:
	* deprecating `epicmorg/prod`, `epicmorg/edge`, `epicmorg/develop` images.
	* legacy images are replaced by new base images. see `epicmorg/debian` section.
	* added `nodejs18`
	* updated `jira8`, `bitbucket`, `vscode`
	* updated `apache2`, `zabbix`, `nextcloud`
	* added `retracker` by [vvampirius/retracker](https://github.com/vvampirius/retracker).
* `february, march`
	* new `nextcloud` images, updated `atlassian` images.
	* new `nodejs` iamges.
* `january`
	* fixed `apache2`
	* added `php8` support
	* extended `testrail` releases with `active directory` and `ldap` auth support
-------------------------------------------------------------------
### 2021
* `december`
	* added `git-lfs`, `lazygit`, bumped versions of nginx, jira, conflunce and bitbucket.
	* added another git addons
	* added `gh` - `github-cli` support
* `october-november`
	* added `nginx:quic` image. UNSTABLE.
	* added `redash:latest` image in to `advanced` pack.
	* improved `Makefile`s.
	* fixed `nextcloud` images.
		* splited `nextcloud` images to `pure` and `patched` (`zipstreamer`) tags.
	* added `torrserver` by @Aleks-Z :v:
	* added `advanced` image of `vcsode server`. original image by [linuxserver/docker-code-server](https://github.com/linuxserver/docker-code-server).
* `september`
	* added [ArekSredzki/electron-release-server](https://github.com/ArekSredzki/electron-release-server/) support
	* fully reworked `teamcity-agent` images.
	* added `java 16` support to base images.
	* moved images to `advanced` and `ecosystem` folders.
	* migrated from `country code` to `httpredir` (more stable) official `debian` mirror.
	* `nginx 1.21.3`.
* `august`
	* splited `tc-agents` with `nodejs`
	* fixed `PostgreSQL` images
	* added `PostgreSQL 13` and  `PostgreSQL 14`. `latest` tag symlinked to `14`.
* `july`
	* nothing
* `june`
	* migrated to `docker-compose` build-system.
	* added older versions of `nginx`.
* `may`
	* @kasthack was wrote docker-template generator for atlassian products
		* was regenerated and updated *all* `jira` images with `5`, `6`, `7` and `8` versions.
		*  was regenerated and updated *all* `fisheye-crucible` images with `2`, `3` and `4` versions.
		* all actual download links was get from [EpicMorg/atlassian-json](https://github.com/EpicMorg/atlassian-json) repo.
	* asap will be updated and added all additional `atlassian` images.
* `april`
	* updated `nextcloud` images
	* `[BREAKING CHANGES]` reorganized space - `linux` and `win32` folders
	* `[BREAKING CHANGES]` images `balancer` and `websites` was renamed to `nginx` and `apache2`.
		* support of old repos will be unlin `jan/2022`. please usen new instead.
	* updated `atlassian` images
	* fixed scripts by `find . -name '*.sh' -type f | xargs chmod +x` by [sof](https://stackoverflow.com/questions/13377606/chmod-recursively).
	* added suport of `win32` images. just experemental.
* `march`
	* `apache2`, `nginx`, `php` - fixed php versions, fixed dependency hell. code updated.
	* `nginx` 1.19.8
	* `testrail` v7+ migrated to `php 7.4`
	* updated `atlassian` images, `nextcloud`
* `february`
	* hm.. nothing
* `january`
	* splitted `php` from `websites` images. all versions - `7.2-7.4`.
	* updated `ioncube loader` for `php7.4`. enabled by degault.
	* added support of `p4php` module. for all versions. enabled by degault.
	* updated `atlassian` images.
	* deprecated `syspass` iamge. sorry.
	* updated `nginx`. and reworked `php` image, now it based in splitted php-image. yay.
	* updated `teamcity agent` image.
-------------------------------------------------------------------
## 2020
* `december`
	* added mattermost
	* fixed some images
* `november`
	* fixes and updated images
	* migrated to github actions
* `October`
	* fixes and updated images
* `September`
	* fixes
	* updated `base images`, `apache2`, `testrail`, `TeamCity Agnet`, `nginx`, `bitbucket`, `jira`, `confluence`
* `August`
	* added `testrail` based on `websites:php7.2` image. always `latest` version
	* added `balancer:rtmp-hls` image, based on `balancer:latest` and [TareqAlqutami/rtmp-hls-server](https://github.com/TareqAlqutami/rtmp-hls-server) configs. `TareqAlqutami`, thank you for it.
* `May-july 2020`
	* Upgraded `TeamCity Agnet`
	* upgraded `nginx`
	* Fixed `Nextcloud`
	* Fixed `qBittorrent`
	* Added `websites:php7.3`
	* Updated `atlassian` versions
	* Added `testrail` (beta release)
	* Fixed bugs
* `March-Apr 2020`
	* Added new atlassian versions
	* Fixed bugs
	* Upgraded nginx
* `February 2020`
	* **Big rework of repositories on github**. Containers was Splited to another sub-repositories. Now current repo will be contain only fresh and latest versions of images. All older versions will be appeared in sub-repos. More fater building, less bad load to CI.
	* `fixed` all `*.sh` chmods. (sorry)
	* fixed `balancer` final container with `edge`.
	* `websites` migrated to `edge`. why not?
	* added `jdk6` and `jdk7` base images
	* addded `PostgresSQL 9-12`
* `January 2020` (01/13/2020 - 01/30/2020)
    * separated `base` images to `prod`, `prod:jdk8`, `prod:jdk11`, `devel`, `devel:jdk8`, `devel:jdk11` 
	* teamcity -  `devel:jdk11`
	* updated current atlassian contaners: 
		* `bitbucket` all current versions (`6.2`-`latest`) - `prod:jdk11`,
		* `confluence` before `7.1` - `prod:jdk8`, after - `7.1` - `prod:jdk11`,
		* `jira` before `8.2` - `prod:jdk8`, after - `8.2` - `prod:jdk11`
	* updated `Atlassian` stack:
		* added `Jira 8.x`: `8.0.3`, `8.1.2`, `8.1.3`, `8.2.5`, `8.2.6`, `8.3.5`, `8.4.3` , `8.6.0` , `8.6.1`
		* added `Jira 7.0.x`: `7.0.0`, `7.0.2`, `7.0.5`, `7.0.10`, `7.0.11`
		* added `Jira 7.1.x`: `7.1.0`, `7.1.1`, `7.1.2`, `7.1.4`, `7.1.6`, `7.1.7`, `7.1.8`, `7.1.9`, `7.1.10`
		* added `Jira 7.2.x`: `7.2.0`, `7.2.1`, `7.2.2`, `7.2.3`, `7.2.4`, `7.2.6`, `7.2.7`, `7.2.8`, `7.2.9`, `7.2.10`, `7.2.11`, `7.2.12`, `7.2.13`, `7.2.14`, `7.2.15`
		* added `Jira 7.3.x`: `7.3.0`, `7.3.1`, `7.3.2`, `7.3.3`, `7.3.4`, `7.3.5`, `7.3.6`, `7.3.7`, `7.3.8`, `7. 3.9`
		* added `Jira 7.4.x`: `7.4.0`, `7.4.1`, `7.4.2`, `7.4.3`, `7.4.4`, `7.4.5`, `7.4.6`
		* added `Jira 7.5.x`: `7.5.0`, `7.5.1`, `7.5.2`, `7.5.3`, `7.5.4`
		* added `Jira 7.6.x`: `7.6.0`, `7.6.1`, `7.6.2`, `7.6.3`, `7.6.4`, `7.6.6`, `7.6.7`, `7.6.8`, `7.6.9`, `7.6.10`, `7.6.11`, `7.6.12`, `7.6.13`, `7.6.14`, `7.6.15`, `7.6.16`, `7.6.17`
		* added `Jira 7.7.x`: `7.7.0`, `7.7.1`, `7.7.2`, `7.7.4`
		* added `Jira 7.8.x`: `7.8.0`, `7.8.1`, `7.8.2`, `7.8.4`
		* added `Jira 7.9.x`: `7.9.0`, `7.9.2`
		* added `Bitbucket 6.0.x`: `6.0.0`, `6.0.1`, `6.0.2`, `6.0.3`, `6.0.4`, `6.0.5`, `6.0.6`, `6.0.7`, `6.0.9`, `6.0.10`, `6.0.11`
		* added `Bitbucket 6.1.x`: `6.1.0`, `6.1.1`, `6.1.2`, `6.1.3`, `6.1.4`, `6.1.5`, `6.1.6`, `6.1.7`, `6.1.8`, `6.1.9`
		* added `Bitbucket 6.2.x`: `6.2.2`, `6.2.3`, `6.2.4`, `6.2.5`, `6.2.6`, `6.2.7`
		* added `Bitbucket 6.3.x`: `6.3.3`, `6.3.4`, `6.3.5`, `6.3.6`
		* added `Bitbucket 6.4.x`: `6.4.2`, `6.4.3`, `6.4.4`
		* added `Bitbucket 6.5.x`: `6.5.3`
		* added `Bitbucket 6.6.x`: `6.6.3`
		* added `Bitbucket 6.7.x`: `6.7.3`
		* added `Bitbucket 6.8.x`: `6.8.2`
		* added `Bitbucket 6.9.x`: `6.9.0`, `6.9.1`
		* added `Bitbucket 6.10.x`: `6.10.0`
		* added `Confluence 6.0.x`: `6.0.1`, `6.0.2`, `6.0.3`, `6.0.4`, `6.0.5`, `6.0.6`, `6.0.7`
		* added `Confluence 6.1.x`: `6.1.0`, `6.1.1`, `6.1.2`, `6.1.3`, `6.1.4`
		* added `Confluence 6.2.x`: `6.2.0`, `6.2.1`, `6.2.3`, `6.2.4`
		* added `Confluence 6.3.x`: `6.3.1`, `6.3.2`, `6.3.3`, `6.3.4`
		* added `Confluence 6.4.x`: `6.4.0`, `6.4.1`, `6.4.2`, `6.4.3`
		* added `Confluence 6.5.x`: `6.5.0`, `6.5.1`, `6.5.2`, `6.5.3`
		* added `Confluence 6.6.x`: `6.6.0`, `6.6.1`, `6.6.2`, `6.6.3`, `6.6.4`, `6.6.5`, `6.6.6`, `6.6.7`, `6.6.8`, `6.6.9`, `6.6.10`, `6.6.11`, `6.6.12`, `6.6.13`, `6.6.14`, `6.6.15`, `6.6.17`
		* added `Confluence 6.7.x`: `6.7.0`, `6.7.1`, `6.7.2`, `6.7.3`
		* added `Confluence 6.8.x`: `6.8.0`, `6.8.1`, `6.8.2`, `6.8.3`, `6.8.5`
		* added `Confluence 6.10.x`: `6.10.3`
		* added `Confluence 6.13.x`: `6.10.5`, `6.10.6`, `6.10.7`, `6.10.8`, `6.10.9`, `6.10.10`, 
		* added `Confluence 6.13.x`: `6.15.10`
		* added `Confluence 7.0.x`: `7.0.5`
		* added `Confluence 7.2.x`: `7.2.1`
	* `Atlassian` stack separated to 2 branches:
		* jdk8-based (default for all images)
		* jdk11-based for new images (by  special `-jdk11` tag)
	* optimized final containers which uses `devel` base
	* updated REAMDE.md
	* separated `nextcloud` to `latest`, `16`, `17`, `18` tags
	* `TeamCity Agent`:
		* switched back  to `jdk8`
 		* added to `TeamCity Agent` `atlassian adk` support
		* updated docker binary
		* moved back `valve` and `steam-runtime` in to image from `devel`
	* added `edge` image. 
		* switched `qbittorrent` images to `edge`
		* switched final `balancer` image to `edge`
	* reduced containers size by switching to `debian-slim` base-image.
-------------------------------------------------------------------
## 2019
* 12/13/2019
    * updated `teamcity agent`. added `php 7.3` support
    * fixed `nginx` image.
    * removed `7.12.2` and `8.0.1` of Jira.
* 12/02/2019
    * updated `atlassian` stack.
* 11/28/2019
    * updated `atlassian` stack.
* 11/14/2019
    * updated `atlassian` stack.
* 10/22/2019
    * updated `atlassian` stack.
    * fixed `staytus` Dockerfile.
* 10/02/2019
    * added custom fork of `staytus` dockerfile. original code [here](https://github.com/adamcooke/staytus).
* 10/01/2019
    * added `nmap` and `telnet` to `zabbix-*`. sorry.
    * added `nmap` and `telnet` to base image.
* 09/27/2019
    * updated confluence `latest` tag to `7.0.1`.
* 09/26/2019
    * Atlassian images fully migrated to new base.
    * All images will be CI with TravisCI. Not only `latest` and `lts`. Yay!
* 09/25/2019
    * added `Travis CI` like a builds validator. Only for stable `latest` releases.
    * `jira`, `bitbucket`, `confluence` mgrated to new base images.
    * nginx updated to `1.17.4`.
* 09/22-24/2019
    * added our base images - `epicmorg/prod` for our production containers and `epicmorg/devel` for `TeamCity Agent` and temp images for builds.
    * our custom teamcity contaner migrated to `epicmorg/devel` base image.
    * fully reworked `nginx:latest` contaner + added php support (`nginx:php`). now it building by us. and old custom contaner moved to `nginx:legacy` tag.
    * `jira` updated.
    * `bitbucket` updated.
    * `confluence` updated. `latest` tag is still using 6.15.x version. not 7.x. it is temprorary.
    * added `Travis CI` like a builds validator. Only for stable `latest` releases.
* 09/01-22/2019
    * added custom build of `TeamCity Agent`. additionally added support on SourceSDK out of the box.
    * fixed `nextcloud` image.
* 08/16/2019
    * zabbix, added  anget, java gw
* 08/15/2019
    * zabbix, fixed version. web and server.
* 08/05/2019
    * `bitbucket` updated.
    * `jira` updated.
* 07/16/2019
    * `confluence` updated.
* 07/14/2019
    * `jira` updated.
* 07/05/2019
    * `jira` updated.
    * `bitbucket` updated.
    * `confluence` updated.
* 06/03/2019
    * `jira` updated.
    * `bitbucket` updated.
* 05/21/2019
    * `jira` updated.
    * fixed missed `locale.gen`
* 05/14/2019
    * added another versions of `bitbucket` between `6.2` and `6.3`.
    * bugs fixed
* 05/17/2019
    * added another versions of `confluence` between `6.9` and `6.15`.
    * bugs fixed
* 05/13/2019
    * added another versions of `jira` between `7.10` and `8.1`.
* 04/17/2019
    * bitbucket `6.2.0` + adoptopenjdk8
    * jira `8.1.0` + adoptopenjdk8
    * confluence `6.15.2` + adoptopenjdk8
* 04/10/2019
    * fixed some scripts. added php7.2 tag for `websites`.
    * added zabbix containers. why not.
* 04/08/2019
    * added fixed (for us) `nextcloud` script. its a `nextcloud:latest` fork.
* 04/01/2019
    * added missing files to some of scripts
    * deleted very old versions on confluence, now only 6.x
    * confluence `6.15.1`
    * bitbucket `6.1.2`
* 03/07/2019
    * atlassian scripts fixed
    * java switched from `openjdk` to `oracle` for `jira` and `confluence` containers
* 03/06/2019
    * bitbucket `6.1.0`
    * jira `8.0.2`
    * confluence `6.14.2`
    * migrated from `alpine` to `debian` contaiers:
        * jira
        * confluence
        * bitbucket
* 03/04/2019
    * nginx-full -> nginx-extras `1.15.9`
    * bitbucket `6.0.1`
    * jira `8.0.1` (bugs!)
    * various script fixes
* 02/19/2019
    * jira `8.0.0`
* 02/14/2019
    * bitbucket `5.16.0` -> `6.0.0`
    * confluence `6.14.0` -> `6.14.1`
* 02/12/2019
    * added curl binary to `balancer` and `websites` containers.
    * added support for ioncube for php7.3 (enabled by default) in `websites` container.
* 02/11/2019 - updated *balancer* and *websites* images.
    * moved from `ubuntu:bionic` to `debian:buster` images. anyone can safely update.
    * php `7.2` -> `7.3`
    * apache `2.4.34` -> `2.4.38`
    * nginx `1.15.8` -> `nginx-full` `1.15.8` (`nginx-extras` is still broken)
    * default preinstalled packages to `balancer` and `websites` containers: `ca-certificates`, `apt-transport-https`, `mc`, `iputils-ping` and some other.
    * added support for additional locales to `balancer` and `websites` containers (default is `en_US.UTF-8`).
    * apt sources switched to `Yandex-Mirror`.
-------------------------------------------------------------------
## 2018
* 01/01/1970 - see commit history. sorry.
