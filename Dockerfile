FROM python:3.10.3-slim-bullseye as builder
# FROM python:3.10.3-slim-bullseye 

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get -y update
RUN apt-get install -y --fix-missing \
    build-essential \
    cmake \
    gfortran \
    git \
    wget \
    curl \
    graphicsmagick \
    libgraphicsmagick1-dev \
    libatlas-base-dev \
    libavcodec-dev \
    libavformat-dev \
    libgtk2.0-dev \
    libjpeg-dev \
    liblapack-dev \
    libswscale-dev \
    pkg-config \
    python3-dev \
    ffmpeg libsm6 libxext6 \
    python3-numpy \
    libtbb2 \
    libtbb-dev \
    libpng-dev \
    libtiff-dev \
    libpq-dev \
    unzip \
    yasm \
    software-properties-common \
    zip \
    && apt-get clean && rm -rf /tmp/* /var/tmp/*
RUN cd ~ && \
    mkdir -p dlib && \
    git clone -b 'v19.24' -c advice.detachedHead=false --depth=1 --single-branch https://github.com/davisking/dlib.git dlib/ && \
    cd  dlib/ && \
    pip3 install build && \
    python3 -m build --wheel && \
    # python3 setup.py install --yes USE_AVX_INSTRUCTIONS && \
    # pip3 install dist/dlib-19.24.0-cp310-cp310-linux_aarch64.whl && \
    pip3 install dist/dlib-19.24.0-cp310-cp310-linux_x86_64.whl && \
    cd .. && rm -rf dlib

WORKDIR /code
COPY ./requirements.txt /code/requirements.txt
RUN pip3 install --no-cache-dir --upgrade -r /code/requirements.txt
COPY ./ /code/app

RUN find /usr/local/lib/python3.10 -name __pycache__ -exec rm -r {} + \
    && find /usr/local/lib/python3.10 -name "*.pyc" -exec rm -f {} + \
    && rm -rf /root/.cache

FROM python:3.10.3-slim-bullseye

# Set timezone
ENV TZ=Asia/Jakarta
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone
RUN apt-get -y update
RUN apt-get install -y --fix-missing \
    wkhtmltopdf \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libpng16-16 \
    libjpeg62 \
    libwebp6 \
    libatlas-base-dev \
    && apt-get clean && rm -rf /tmp/* /var/tmp/*

 

COPY --from=builder /code /code
COPY --from=builder /usr/local/lib/python3.10/site-packages /usr/local/lib/python3.10/site-packages
COPY --from=builder /usr/local/bin /usr/local/bin

WORKDIR /code/app
RUN chmod 755 /code/app/static/upload
EXPOSE 8888
ENTRYPOINT ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8888", "--workers", "4"]

