FROM ubuntu:26.10
LABEL org.opencontainers.image.authors="Kok How, Teh <funcoolgeeek@gmail.com>"
ARG DEBIAN_FRONTEND=noninteractive
RUN apt update -y --fix-missing
RUN apt install -y --no-install-recommends software-properties-common apt-transport-https python3 curl sudo gnupg mysql-client postgresql-client dnsutils wget git unzip
RUN SUDO_FORCE_REMOVE=yes apt purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false '*-dev'
RUN rm -rf /var/lib/apt/lists/*
RUN curl -sL -o /tmp/awscliv2.zip https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip
RUN unzip /tmp/awscliv2.zip -d /tmp
RUN /tmp/aws/install
ADD postgres_backup.sh /usr/local/bin/postgres_backup.sh
ENTRYPOINT ["postgres_backup.sh"]
CMD ["/bin/bash"]
