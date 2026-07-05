# ============================================
# SEP STUDIO - n8n Dockerfile
# ============================================

# FROM n8nio/n8n:latest
FROM n8nio/n8n:slim


ENV N8N_PORT=5678
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=false
ENV EXECUTIONS_DATA_PRUNE=true
ENV EXECUTIONS_DATA_MAX_AGE=168
ENV N8N_RUNNER_PYTHON_ENABLED=false

RUN mkdir -p /home/node/.n8n

EXPOSE 5678

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -f http://localhost:5678/healthz || exit 1

CMD ["n8n", "start"]
