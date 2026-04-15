# Retail Network

A scalable retail-store network platform built for:
- independent retail nodes
- centralized valuation and pricing intelligence
- future cross-store marketplace flows
- future ML and RL optimization

## Current hosting strategy
Phase 1 uses internal hosting with Docker Compose.

## Future hosting strategy
The repository is structured so the same services can later move to:
- Kubernetes
- managed Postgres
- managed Redis
- cloud messaging
- object storage
- CI/CD deployment pipelines

## Core design rules
- every entity is store-aware
- every important action should become an event
- supervised valuation comes before RL
- RL is for pricing, markdown, routing, and policy optimization later
- contracts live in shared schemas, not scattered across services

## Initial MVP
- one store node
- one valuation service
- one API gateway
- one local Postgres
- one local Redis
- one local NATS
- one shared contract layer

## Quick start

### 1. Bootstrap the repo
From the parent directory:
```bash
chmod +x bootstrap_repo.sh
./bootstrap_repo.sh retail-network
cd retail-network
