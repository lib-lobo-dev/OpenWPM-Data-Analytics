FROM docker.io/mambaorg/micromamba:2.0.5

# Install Python and Node.js dependencies.
COPY --chown=$MAMBA_USER:$MAMBA_USER \
    environment.yaml /tmp/environment.yaml

RUN micromamba install --yes --name base \
    --file /tmp/environment.yaml && \
    micromamba clean --all --yes

# Activate the Micromamba environment during build steps.
ARG MAMBA_DOCKERFILE_ACTIVATE=1

WORKDIR /app

# Install Node.js dependencies.
COPY --chown=$MAMBA_USER:$MAMBA_USER \
    node/package.json node/package-lock.json /app/node/

RUN cd /app/node && npm ci

# Copy application source.
COPY --chown=$MAMBA_USER:$MAMBA_USER . /app