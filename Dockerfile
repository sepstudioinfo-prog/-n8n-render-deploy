# ============================================
# SEP STUDIO - n8n Dockerfile
# ============================================

FROM n8nio/n8n:latest

# Set environment variables for proper binding
ENV N8N_PORT=5678 \
    N8N_HOST=0.0.0.0 \
    N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=false \
    N8N_RUNNER_PYTHON_ENABLED=false \
    N8N_LOG_LEVEL=warning \
    N8N_METRICS=false

# Create n8n directory
RUN mkdir -p /home/node/.n8n && chown -R node:node /home/node/.n8n

# Expose the n8n port
EXPOSE 5678

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -f http://localhost:5678/healthz || exit 1

# Switch to non-root user
USER node

# Start n8n
CMD ["n8n", "start"]
