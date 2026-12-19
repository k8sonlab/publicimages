FROM debian:trixie@sha256:a6a49c76a9f57125e5351d1fabd20e68b6ee5a0d4a2346dc95e793f240f081c9

# environment settings
ARG DEBIAN_FRONTEND="noninteractive"
ENV XDG_CONFIG_HOME="/config/xdg"

# renovatebot: datasource=github-releases depName=Sonarr/Sonarr
ARG BUILDAPP="v4.0.20.3014"
ENV USER='sonarr'
ENV UID='911'
RUN groupadd -g $UID $USER 
RUN useradd -d /config -m -g $USER $USER 
RUN \
 echo "**** install jq ****" && \
 apt-get update && \
 apt-get install -y \
	jq curl rsync sqlite-utils libicu-dev xmlstarlet libmediainfo-dev mediainfo && \
 apt-get -y upgrade 
RUN echo "**** install sonarr ****" && \
 APPURL=$(curl -s "https://api.github.com/repos/Sonarr/Sonarr/releases/tags/${BUILDAPP}" \
  |jq -r '.assets[].browser_download_url' |grep linux-x64.tar.gz) && \
 mkdir -p /opt/sonarr && \ 
 curl -o \
 /opt/sonarr.tar.gz -L \
	"${APPURL}" && \
 tar ixzf \
 /opt/sonarr.tar.gz -C \
 /opt/sonarr --strip-components=1 

RUN echo "*** chown ***" && \
  chown sonarr:sonarr /config && \
  chown sonarr:sonarr -R /opt/sonarr

RUN echo "**** clean up ****" && \
 rm -rf \
	/tmp/* \
	/var/lib/apt/lists/* \
	/var/tmp/*

# add local files
COPY entrypoint.sh /
RUN chmod 755 /entrypoint.sh

# ports and volumes
EXPOSE 8989
VOLUME /config

USER $USER
CMD ["./entrypoint.sh"]
