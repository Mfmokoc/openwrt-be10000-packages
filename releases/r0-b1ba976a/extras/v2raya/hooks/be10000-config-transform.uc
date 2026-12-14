import { readfile, writefile } from 'fs';

let cfg = json(readfile(ARGV[0]));

if (type(cfg) != "object" ||
    type(cfg.dns) != "object" ||
    type(cfg.inbounds) != "array")
    die("Unexpected configuration structure");

let fixed = 0;

for (let inbound in cfg.inbounds) {
    if (type(inbound.sniffing) != "object")
        continue;

    let excluded = inbound.sniffing.domainsExcluded;

    if (type(excluded) == "array" &&
        length(excluded) == 1 &&
        excluded[0] == "") {
        inbound.sniffing.domainsExcluded = [];
        fixed++;
    }
}

cfg.dns = {
    hosts: {
        "dns.quad9.net": "9.9.9.9",
        "courier.push.apple.com": "1-courier.push.apple.com"
    },
    servers: [
        {
            address: "192.168.1.1",
            port: 53,
            domains: [
                "domain:lan",
                "domain:ygg",
                "domain:at",
                "domain:mesh",
                "domain:emc",
                "domain:coin",
                "domain:lib",
                "domain:bazar",
                "domain:bbs",
                "domain:chan",
                "domain:cyb",
                "domain:dyn",
                "domain:geek",
                "domain:gopher",
                "domain:indy",
                "domain:libre",
                "domain:neo",
                "domain:null",
                "domain:o",
                "domain:oss",
                "domain:oz",
                "domain:parody",
                "domain:pirate"
            ],
            skipFallback: true
        },
        "https://dns.quad9.net/dns-query"
    ],
    queryStrategy: "UseIP",
    disableFallbackIfMatch: true,
    disableCache: false,
    tag: "dns"
};

let output = sprintf("%J", cfg) + "\n";

if (writefile(ARGV[1], output) != length(output))
    die("Configuration write failed");

print("SNIFFING_FIXED=", fixed, "\n");
print("QUAD9_DNS=CONFIGURED\n");
