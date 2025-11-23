# Setup

Start a local powerdns dev-stack

See https://EugenMayer/docker-boilerplate-powerdns under Testing or just run:


```bash
git clone -b https://github.com/EugenMayer/docker-dns-lb-boilerplate dns
cd dns
cp .env.example .env
docker compose up -d
```

This starts the default dev server with 

auth:
- auth-webapi on 38081 with password `auth_secret` (any user)
- dns port: 3083

recursor:
- recorsor-webapi on 48082 with password `recursor_secret` (any user)
- dns port: 4053

dnsdist:
- dnsdis-webapi on 58083 with password `auth_secret` (any user)
- dns port: 5083

Now you can deploy your dns records

```bash
make init
source venv/bin/activate

make apply-dev
# or
octodns-sync --config-file=./examples/config/dev.yaml --doit
```

And finally you can now query your DNS server for public and private records. As by https://EugenMayer/docker-boilerplate-powerdns
the dnsdist server is bound to 5053 in the dev/default example, o

```bash
# this will be routed from dnsdist, to the pdns-recursoer and from there, to 1.1.1 as in the default setup
dig @localhost -p 5053 google.com
# this will be routed from dnsdist, to the pdns-auth and resolved there
dig @localhost -p 5053 test.local
# this will be routed from dnsdist, to the pdns-auth and resolved there
dig @localhost -p 5053 foo.sub1.test.local
```

To understand the examples have a look at

- [examples/config/dev.yaml](examples/config/dev.yaml) for how we configure octaDNS to find our sources and our PDNS-auth api
- [examples/records/test.local.yaml](examples/records/test.local.yaml) for the records we will create in our auth server
- [dnsdist config to route test.local to auth](https://github.com/EugenMayer/docker-boilerplate-powerdns/blob/main/examples/custom.d/dnsdist/02_private_domain.conf#L5)
