"""Query published OSV records by ecosystem, package and exact version."""
import argparse
import json
from urllib.request import Request, urlopen

def lookup(ecosystem, name, version):
    data = json.dumps({"version": version, "package": {"ecosystem": ecosystem, "name": name}}).encode()
    request = Request("https://api.osv.dev/v1/query", data=data, headers={"Content-Type": "application/json"})
    with urlopen(request, timeout=45) as response:
        records = json.load(response).get("vulns", [])
    return dict(ecosystem=ecosystem, package=name, version=version, source=request.full_url,
                advisories=[dict(id=row["id"], modified=row["modified"]) for row in records if not row.get("withdrawn")])

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ("ecosystem", "name", "version"):
        parser.add_argument(key)
    parser.add_argument("--fail-on-findings", action="store_true")
    args = parser.parse_args()
    report = lookup(args.ecosystem, args.name, args.version)
    print(json.dumps(report, indent=2))
    raise SystemExit(int(args.fail_on_findings and bool(report["advisories"])))
