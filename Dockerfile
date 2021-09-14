FROM starefossen/github-pages:latest

# Install Python
RUN apk add --update --no-cache python \
    && python -m ensurepip \
    && pip install --no-cache --upgrade pip setuptools

# Install Bibble dependencies
RUN pip install \
    pybtex==0.21 \
    jinja2==2.10.3

# Install make
RUN apk add --update --no-cache make
