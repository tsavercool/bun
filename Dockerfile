FROM alpine:latest

# Create reference to the GitLab repository URL
ARG GITLAB_REPO_URL
ARG LBL_IMAGE_TIER
LABEL org.opencontainers.image.source=$GITLAB_REPO_URL
LABEL org.devexp.image.tier=$LBL_IMAGE_TIER

# Setup environment
ENV BUN_INSTALL="/usr/local"
ENV PATH="$BUN_INSTALL/bin:$PATH"

# Install basic utilities and Node.js
RUN apk add --no-cache \
    curl \
    unzip \
    ca-certificates \
    bash \
    libstdc++ \
    libgcc

RUN curl -fsSL https://bun.sh/install | bash

RUN addgroup -g 1001 -S bun && \
    adduser -S -D -H -u 1001 -h /app -s /sbin/nologin -G bun -g bun bun

# Set working directory
WORKDIR /app

# Change ownership of the working directory
RUN chown -R bun:bun /app

# Switch to non-root user
USER bun

# Copy application files
COPY ./src /app

# Install dependencies
RUN bun install

# Set default command to run app.js
CMD ["bun", "app.js"]
