# Infrastructure Monitoring Bootstrap

This repository demonstrates a minimal, practical approach to bootstrapping
infrastructure monitoring and system visibility.

The goal is not to provide a full production-ready observability platform,
but to show how monitoring can be introduced quickly, clearly, and without
unnecessary complexity.

## What this demonstrates
- Practical observability fundamentals
- System health signals commonly used in production environments
- Simple, reproducible infrastructure setup

## Components
- Prometheus – metrics collection and alerting foundation
- Grafana – visualization layer
- Shell-based health script – exposes basic host-level signals

## Why this approach
In many real-world environments, monitoring starts small and evolves over time.
This setup reflects that reality: clear signals first, complexity later.

## Usage
docker compose up -d

Grafana: http://localhost:3000
Prometheus: http://localhost:9090
