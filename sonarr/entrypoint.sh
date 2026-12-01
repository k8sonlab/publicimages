#!/usr/bin/env bash

#RADARRPATH=/opt/sonarr
#[[ -d $RADARRPATH ]] || mkdir $RADARRPATH
#[[ -e $RADARRPATH/Radarr.exe ]] ||  tar ixzf /opt/radar.tar.gz -C $RADARRPATH --strip-components=1 &&

#chmod 755 $RADARRPATH/*.exe
#chown abc.abc -R /opt /config

#UMASK_SET=${UMASK_SET:-022}


#umask "$UMASK_SET"

echo "sonarr path $RADARRPATH"
cd $RADARRPATH || exit
echo "execute sonarr"
/opt/sonarr/Sonarr -nobrowser -data=/config
