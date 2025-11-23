# WAT

Boilerplate and starting point for you to integrate [OctoDNS](https://github.com/octodns/octodns) with different providers.

It includes an example that uses a self-hosted [https://www.powerdns.com/](PowerDNS) via docker
[EugenMayer/octadns-powerdns-boilerplate](https://github.com/EugenMayer/octadns-powerdns-boilerplate) and configured
via the octodns powerdns provider.



# Usage

You can use whatever you like as a provider. Jsut create your configs in './config' and your records in './records'

# Quick start 

If you like to start locally, having a docker based PowerDNS server that you then configure with OctaDNS - see [README.dev.md](README.dev.md).
In 2 minutes you have a running stack and can experiment with both, PowerDNS and OctaDNS.

# Migration

When you have existing DNS servers, which are supported by OctaDNS, but you did not deploy your entries using OctaDNS,
e.g. either manually or via different tools - but you now want to migrate to octa - there are tools for that.

See [README.migration.md](README.migration.md) for more
