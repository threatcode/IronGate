# Build stage
FROM rust:1.75-slim as builder

# Install build dependencies
RUN apt-get update && apt-get install -y \
    pkg-config \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Copy manifests
COPY Cargo.toml Cargo.lock ./
COPY buffer/Cargo.toml ./buffer/
COPY mime/Cargo.toml ./mime/
COPY oneone/Cargo.toml ./oneone/
COPY protocol_traits/Cargo.toml ./protocol_traits/
COPY irongate/Cargo.toml ./irongate/
COPY irongate-derive/Cargo.toml ./irongate-derive/

# Create dummy source files to cache dependencies
RUN mkdir -p buffer/src mime/src oneone/src protocol_traits/src irongate/src irongate-derive/src && \
    echo "fn main() {}" > buffer/src/main.rs && \
    echo "fn main() {}" > mime/src/main.rs && \
    echo "fn main() {}" > oneone/src/main.rs && \
    echo "fn main() {}" > protocol_traits/src/main.rs && \
    echo "fn main() {}" > irongate/src/main.rs && \
    echo "fn main() {}" > irongate-derive/src/main.rs && \
    echo "fn main() {}" > buffer/src/lib.rs && \
    echo "fn main() {}" > mime/src/lib.rs && \
    echo "fn main() {}" > oneone/src/lib.rs && \
    echo "fn main() {}" > protocol_traits/src/lib.rs && \
    echo "fn main() {}" > irongate-derive/src/lib.rs

# Build dependencies
RUN cargo build --release --bin irongate

# Copy actual source code
COPY . .

# Build the actual application
RUN cargo build --release --bin irongate

# Runtime stage
FROM debian:bookworm-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    tmux \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN useradd -m -u 1000 irongate

# Copy the binary
COPY --from=builder /app/target/release/irongate /usr/local/bin/irongate

# Copy configuration files
COPY --from=builder /app/config /home/irongate/.config/irongate

# Set ownership
RUN chown -R irongate:irongate /home/irongate

# Switch to non-root user
USER irongate
WORKDIR /home/irongate

# Expose default port (adjust as needed)
EXPOSE 8080

# Set entrypoint
ENTRYPOINT ["irongate"]
