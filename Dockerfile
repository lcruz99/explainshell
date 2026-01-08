FROM python:2.7

RUN sed -i s/deb.debian.org/archive.debian.org/g /etc/apt/sources.list \
  && sed -i s/security.debian.org/archive.debian.org/g /etc/apt/sources.list \
  && sed -i '/stretch-updates/d' /etc/apt/sources.list

RUN apt-get update -o Acquire::Check-Valid-Until=false \
  && apt-get install man-db -y \
  && apt-get clean

ADD ./requirements.txt /tmp/requirements.txt

RUN pip install --upgrade pip \
  && python --version \
  && pip install -r /tmp/requirements.txt \
  && rm -rf ~/.cache/pip/*

ADD ./ /opt/webapp/
WORKDIR /opt/webapp
EXPOSE 5000

CMD ["make", "serve"]
