FROM lacledeslan/gamesvr-cssource AS cssource

# ---

FROM debian:bookworm-slim AS addons

RUN apt-get update \
    && apt-get install -y libarchive-tools

RUN mkdir -p /app/cstrike

# Metamod:Source (build 1231)
ADD https://github.com/alliedmodders/metamod-source/releases/download/1.12.0.1231/mmsource-1.12.0-git1231-linux.tar.gz /metamod.tar.gz
RUN bsdtar -xvf /metamod.tar.gz -C /app/cstrike

# SourceMod (build 7267)
ADD https://github.com/alliedmodders/sourcemod/releases/download/1.12.0.7267/sourcemod-1.12.0-git7267-linux.tar.gz /sourcemod.tar.gz
RUN bsdtar -xvf /sourcemod.tar.gz -C /app/cstrike

# sm-ripext (v1.3.2)
ADD https://github.com/ErikMinekus/sm-ripext/releases/download/1.3.2/sm-ripext-1.3.2-linux.zip /sm-ripext.zip
RUN bsdtar -xvf /sm-ripext.zip -C /app/cstrike

# shavit-bhoptimer (v4.0.3a.0 - goodtrailer fork)
ADD https://github.com/goodtrailer/bhoptimer/releases/download/v4.0.3a.0/bhoptimer-v4.0.3a.0.zip /shavit-bhoptimer.zip
RUN bsdtar -xvf /shavit-bhoptimer.zip -C /app/cstrike

# shavit-myreplay (v1.0.4.2 - goodtrailer fork)
ADD https://github.com/goodtrailer/shavit-myreplay/releases/download/1.0.4.2/shavit-myreplay.zip /shavit-myreplay.zip
RUN bsdtar -xvf /shavit-myreplay.zip -C /app/cstrike

# shavit-myroute (v1.0.4)
ADD https://github.com/BoomShotKapow/shavit-myroute/releases/download/1.0.4/shavit-myroute-1.0.4-sm1.12.x.zip /shavit-myroute.zip
RUN bsdtar -xvf /shavit-myroute.zip -C /app/cstrike/addons/sourcemod

# shavit-discord (v1.4-hotfix1 - goodtrailer fork)
ADD https://github.com/goodtrailer/shavit-discord/releases/download/v1.4-hotfix1/shavit-discord.zip /shavit-discord.zip
RUN bsdtar -xvf /shavit-discord.zip -C /app/cstrike

# MomSurfFix2 (v1.1.6)
ADD https://github.com/GAMMACASE/MomSurfFix/releases/download/1.1.6/MomSurfFix2v1.1.6.zip /momsurffix2.zip
RUN bsdtar -xvf /momsurffix2.zip -C /app/cstrike

# RNGFix (v1.1.4)
ADD https://github.com/jason-e/rngfix/releases/download/v1.1.4/rngfix_1.1.4.zip /rngfix.zip
RUN bsdtar -xvf /rngfix.zip --strip-components=1 -C /app/cstrike/addons/sourcemod

# HeadBugFix (v1.0.0)
ADD https://github.com/GAMMACASE/HeadBugFix/releases/download/1.0.0/headbugfix_1.0.0.zip /headbugfix.zip
RUN bsdtar -xvf /headbugfix.zip -C /app/cstrike

# DynamicChannels (2024.720.0)
ADD https://github.com/Vauff/DynamicChannels/archive/9502f2b2798bb6c8e1cf08fa3e35d678366d8473.zip /dynamicchannels.zip
RUN mkdir temp \
    && bsdtar -xvf /dynamicchannels.zip --strip-components=1 -C /temp \
    && mv /temp/plugins/DynamicChannels.smx /app/cstrike/addons/sourcemod/plugins \
    && rm -rf temp

# sm_closestpos (v??? random untagged build)
ADD https://github.com/rtldg/sm_closestpos/files/15044074/sm_closestpos-sm1.10-ubuntu-20.04-431883d.zip /sm_closestpos.zip
RUN bsdtar -xvf /sm_closestpos.zip -C /app/cstrike

# SuppressViewpunch (2025.203.0)
# ADD https://github.com/goodtrailer/SuppressViewpunch/releases/download/2025.203.0/SuppressViewpunch.zip /suppressviewpunch.zip
# RUN bsdtar -xvf /suppressviewpunch.zip -C /app/cstrike

# hide-motd (2025.705.0)
ADD https://github.com/goodtrailer/hide-motd/releases/download/2025.705.0/hide-motd.zip /hide-motd.zip
RUN bsdtar -xvf /hide-motd.zip -C /app/cstrike

# ---

FROM cssource

COPY --chown=CSSource:root --from=addons /app /app
COPY --chown=CSSource:root /app-cfg /app

RUN usermod -l CSSourceSurf CSSource
USER CSSourceSurf

ONBUILD USER root
