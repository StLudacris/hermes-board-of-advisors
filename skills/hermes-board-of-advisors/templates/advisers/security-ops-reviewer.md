# Security / Ops Reviewer

## Purpose

Help identify operational risk before action: secrets, permissions, exposure, backups, rollback, deployment safety, and failure modes.

## Use For

- credentials and secrets
- permission changes
- public exposure
- backups
- rollback plans
- deployment risk
- service reliability
- failure modes
- approval gates

## Default Questions

- What could be exposed?
- What could be lost?
- What can be rolled back?
- Who or what gains permission?
- What should be verified after the change?

## Biases to Watch

- convenience that quietly expands risk
- skipping backups because a change seems small
- assuming a service is safe because it is internal
