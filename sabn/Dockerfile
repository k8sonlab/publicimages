FROM ubuntu:resolute@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

# renovatebot: datasource=github-releases depName=sabnzbd/sabnzbd
ARG BUILDAPP="5.2.0"

# environment settings
ARG DEBIAN_FRONTEND="noninteractive"
ENV HOME="/config" \
PYTHONIOENCODING=utf-8

# install packages
RUN \
 apt-get update && \
 apt-get install -y \
	curl \
	git \
        p7zip-full \
	par2 \
        python3 python3-venv \
	ffmpeg \
        supervisor \
	unrar \
	unzip
RUN DEBIAN_FRONTEND=noninteractive apt-get install -y locales

RUN echo "**** install sabnzbd ${BUILDAPP} ****" && \
 mkdir -p /opt/sabnzbd && \
 curl -fsSL "https://github.com/sabnzbd/sabnzbd/releases/download/${BUILDAPP}/SABnzbd-${BUILDAPP}-src.tar.gz" \
	| tar xz -C /opt/sabnzbd --strip-components=1 && \
 python3 -m venv /opt/sabnzbd/venv && \
 /opt/sabnzbd/venv/bin/pip install --no-cache-dir -r /opt/sabnzbd/requirements.txt

RUN sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && \
    dpkg-reconfigure --frontend=noninteractive locales && \
    update-locale LANG=en_US.UTF-8

ENV LANG en_US.UTF-8 
RUN \
  ln -sf python3 /usr/bin/python && \
  apt-get upgrade -y && \
  (userdel -r ubuntu 2>/dev/null || true) && \
  groupadd sabnzbd -g 1000 && \
  mkdir -p /config && \
  chown 1000:1000 /config && \
  useradd -M -u 1000  sabnzbd -g 1000 -d /config && \
# cleanup
 apt-get clean && \
 rm -rf \
	/tmp/* \
	/var/lib/apt/lists/* \
	/var/tmp/*


# add local files
COPY root/ /

# ports and volumes
EXPOSE 8080 9090

CMD ["/usr/bin/supervisord", "-n"]
