FROM debian:trixie-slim

RUN useradd --uid 10001 --create-home --user-group app

WORKDIR /home/app

COPY --chown=app:app . .

USER app

# Replace this command with the project-specific entrypoint.
CMD ["bash"]
