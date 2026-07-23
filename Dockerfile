# --- Stage 1: Build Stage ---
FROM rust:latest AS builder

# Create a working directory
WORKDIR /usr/src/app

# Copy Cargo files and source code
COPY Cargo.toml Cargo.lock ./
COPY src ./src

# Build the application in release mode
RUN cargo build --release

# --- Stage 2: Runtime Stage ---
FROM debian:bookworm-slim

# Set working directory inside the lightweight container
WORKDIR /usr/local/bin

# Copy the compiled binary from the builder stage
COPY --from=builder /usr/src/app/target/release/exam_qualifier_app .

# Configure container execution for interactive terminal (CLI app)
ENTRYPOINT ["./exam_qualifier_app"]