FROM debian:trixie@sha256:a6a49c76a9f57125e5351d1fabd20e68b6ee5a0d4a2346dc95e793f240f081c9

# environment settings

# renovatebot: datasource=github-releases depName=Radarr/Radarr
ARG BUILDAPP="v7.0.3.10918"

ARG DEBIAN_FRONTEND="noninteractive"
ENV XDG_CONFIG_HOME="/config/xdg"

ENV USER='radarr'
ENV UID='911'
RUN groupadd -g $UID $USER 
RUN useradd -d /config -m -g $USER $USER 
RUN \
 echo "**** install jq ****" && \
 apt-get update && \
 apt-get install -y \
	curl jq rsync sqlite-utils sqlite3 libicu-dev xmlstarlet libmediainfo-dev mediainfo && \
 apt-get -y upgrade 
RUN echo "**** install radarr ****" && \
 radarr_url=$(curl -s "https://api.github.com/repos/Radarr/Radarr/releases/tags/${BUILDAPP}" \
	|jq -r '.assets[].browser_download_url' |grep linux-core-x64.tar.gz) && \
 mkdir -p \
	/opt/radarr && \
 curl -o \
 /opt/radar.tar.gz -L \
	"${radarr_url}" && \
 tar ixzf \
 /opt/radar.tar.gz -C \
 /opt/radarr --strip-components=1 

RUN echo "*** chown ***" && \
  chown radarr:radarr /config && \
  chown radarr:radarr -R /opt/radarr

RUN echo "**** clean up ****" && \
 rm -rf \
	/tmp/* \
	/var/lib/apt/lists/* \
	/var/tmp/*

# add local files
COPY entrypoint.sh /
RUN chmod 755 /entrypoint.sh

# ports and volumes
EXPOSE 7878
VOLUME /config

USER $USER
CMD ["./entrypoint.sh"]
