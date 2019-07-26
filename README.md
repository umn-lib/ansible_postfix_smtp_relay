# Postfix SMTP Relayhost
VMs required to send outbound email from addresses `@umn.edu` may find it
necessary to relay mail through OIT's SMTP relay rather than directly deliver
it, to avoid being categorized as spam.

This role supplies a minimal configuration to the Postfix MTA, enabling an
unauthenticated mail relay.

## Requirements
### Host Registration
Usage of the OIT SMTP relay requires prior host registration and a preliminary
security scan. This role will not produce a functionally relaying mail host
unless the host's IP has been allowed for unauthenticated SMTP.

- [OIT info on mail relaying](https://it.umn.edu/setting-mail-relay)
- [Register a host for relaying](https://myaccount.umn.edu/dirtools/relay)

## Dependencies
None

## Role Variables
See [`defaults/main.yml`](defaults/main.yml)

## Example Playbook
```yaml
---
- hosts: servers
  roles:
    - {role: postfix_smtp_relay, tags: postfix}
```

## License
U of MN

## Author Information
Michael Berkowski - University Libraries
