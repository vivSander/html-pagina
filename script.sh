#!/bin/bash

echo "=== Hello from GHCR Container ==="
echo "Container is running successfully!"
echo "Built with GitHub Actions ✓"
echo "Pagina: http://localhost:8080 (stoppen met Ctrl+C)"

exec httpd -f -p 8080 -h /app/www
