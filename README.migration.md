# Migration

When you have existing DNS servers, which are supported by OctaDNS, but you did not deploy your entries using OctaDNS,
e.g. either manually or via different tools - but you now want to migrate to octa - there are tools for that.

Instead of writing the zone entries manually and adding every entry 1 by 1, you can use octadns-dump

## Dump existing entries

Let's consider you already have a PowerDNS server running, just create one with entries using [README.dev.md](README.dev.md).
We now assume, this server is just some old server and we want to extract the entries into a OctaDNS zone file so 
that we can start managing it from now on.

For that, just run

```bash
# means use the config dev.yaml, there use the source powerdns_dev and dump the records found in the folder ./dumped_records
octodns-dump --config-file=./examples/config/dev.yaml --output-dir ./dump_records '*' powerdns_dev
```

Now you will have a [./dump_records/test.loca.yaml](./dump_records/test.loca.yaml) which matches our  [examples/records/dev/test.local.yaml](examples/records/dev/test.local.yaml)
which we initially used to provision the server. So we just extracted all the entries successfully.
