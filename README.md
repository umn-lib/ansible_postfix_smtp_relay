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

## Troubleshooting
Verify you are relaying mail in `/var/log/maillog`, look for
`relay=smtp.umn.edu[(ip addr)]:587` as a successful relay.

```
$ sudo tail -f /var/log/maillog

postfix/qmgr[55641]: A14DF1461F: from=<thesender@umn.edu>, size=1303, nrcpt=1 (queue active)
Jul 26 13:12:08 vm-hostname postfix/smtp[98106]: 9C94B1461D: to=<therecipient@umn.edu>, relay=smtp.umn.edu[134.84.159.56]:587, delay=0.02, delays=0/0/0.01/0.01, dsn=2.0.0, status=sent (250 2.0.0 Ok: queued as A1544716)
```

An unauthorized attempt will reply with `Access denied`. You must register this host for relaying with the link above.

```
postfix/smtp[60403]: 01038381D3: to=<therecipient@umn.edu>, relay=smtp.umn.edu[134.84.159.56]:587, delay=0.07, delays=0.02/0.02/0.01/0.02, dsn=5.7.1, status=bounced (host smtp.umn.edu[134.84.159.56] said: 554 5.7.1 <therecipient@umn.edu>: Recipient address rejected: Access denied (in reply to RCPT TO command))
```

## License
U of MN

## Author Information
Michael Berkowski - University Libraries
