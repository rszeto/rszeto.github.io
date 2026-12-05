FROM python:2.7.18

# Install Bibble dependencies
RUN pip install \
    pybtex==0.21 \
    jinja2==2.10.3

WORKDIR /app

COPY Makefile Makefile
COPY _pub _pub
COPY bibble/ bibble/

# Compile bibliography when run
ENTRYPOINT ["/bin/bash", "-c", "make all"]
