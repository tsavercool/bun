FROM alpine:latest

# Create reference to the GitLab repository URL
ARG GITLAB_REPO_URL
ARG LBL_IMAGE_TIER
LABEL org.opencontainers.image.source=$GITLAB_REPO_URL
LABEL org.devexp.image.tier=$LBL_IMAGE_TIER

# Install basic utilities and Node.js
RUN apk add --no-cache \
    bash \
    curl

RUN curl -fsSL https://bun.sh/install | bash
RUN echo 'export BUN_INSTALL="$HOME/.bun"' >> $HOME/.bashrc
RUN echo 'export PATH="$BUN_INSTALL/bin:$PATH"' >> $HOME/.bashrc
RUN source $HOME/.bashrc

# Set working directory
WORKDIR /app

# Copy application files
COPY ./src /app

# Install dependencies
RUN bun install

# Set default command to run app.js
CMD ["bun", "app.js"]
