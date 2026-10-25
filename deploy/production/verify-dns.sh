#!/usr/bin/env bash
# Checks the DNS records of the Bezgelor site against what the server and Resend say they should be
# (docs/deploy/production-go-live.md, step 3). Read-only: it queries the public DNS and changes nothing.
#
#   deploy/production/verify-dns.sh --ipv4 203.0.113.7 [--ipv6 2001:db8::7] [--domain bezgelor.com]
#                                   [--dkim NAME] [--return-path NAME]
#
# Options:
#   --ipv4 ADDR        the server's public IPv4 address (required): the apex and www A records must be it
#   --ipv6 ADDR        the server's IPv6 address, if the site has AAAA records. Without it, any AAAA
#                      record is reported, because a stale AAAA (one that points elsewhere) breaks the
#                      certificate issue and the site
#   --domain NAME      the domain (default bezgelor.com)
#   --dkim NAME        the DKIM record name Resend shows (for example resend._domainkey.bezgelor.com):
#                      it must exist and be a TXT record. The value is Resend's; compare it by eye
#   --return-path NAME the return-path (SPF) name Resend shows (for example send.bezgelor.com): it must
#                      have a TXT record (SPF) and an MX record
#   --resolver ADDR    query this resolver instead of the system's (for example 1.1.1.1, to skip caches)
#
# Needs dig (the dnsutils or bind-utils package). Exit status 0 when every check passes.
set -uo pipefail

DOMAIN=bezgelor.com
IPV4=""
IPV6=""
DKIM=""
RETURN_PATH=""
RESOLVER=""
failures=0

usage() {
  sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    --ipv4) IPV4="${2:?}"; shift 2 ;;
    --ipv6) IPV6="${2:?}"; shift 2 ;;
    --domain) DOMAIN="${2:?}"; shift 2 ;;
    --dkim) DKIM="${2:?}"; shift 2 ;;
    --return-path) RETURN_PATH="${2:?}"; shift 2 ;;
    --resolver) RESOLVER="${2:?}"; shift 2 ;;
    -h | --help) usage ;;
    *) echo "verify-dns: unknown option $1" >&2; usage ;;
  esac
done

[ -n "$IPV4" ] || { echo "verify-dns: --ipv4 is required" >&2; usage; }
command -v dig >/dev/null 2>&1 || { echo "verify-dns: dig is not installed (apt-get install dnsutils)" >&2; exit 1; }
[[ "$IPV4" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] || { echo "verify-dns: --ipv4 is not an IPv4 address: $IPV4" >&2; exit 2; }

query() { # type name -> the answer, one record per line
  if [ -n "$RESOLVER" ]; then
    dig +short +time=5 +tries=2 @"$RESOLVER" "$2" "$1" 2>/dev/null
  else
    dig +short +time=5 +tries=2 "$2" "$1" 2>/dev/null
  fi
}

pass() { printf 'ok    %s\n' "$*"; }
bad() {
  printf 'FAIL  %s\n' "$*"
  failures=$((failures + 1))
}

# A name must have exactly the given address as its only A record.
check_a() { # name
  local got
  got="$(query A "$1" | sort | tr '\n' ' ' | sed 's/ $//')"
  if [ "$got" = "$IPV4" ]; then
    pass "$1 A $IPV4"
  elif [ -z "$got" ]; then
    bad "$1 has no A record (want $IPV4)"
  else
    bad "$1 A is '$got' (want $IPV4; remove the other address)"
  fi
}

check_a "$DOMAIN"

# www: an A record to the server, or a CNAME to the apex (both serve the redirect).
www_a="$(query A "www.$DOMAIN" | tr '\n' ' ' | sed 's/ $//')"
www_cname="$(query CNAME "www.$DOMAIN" | sed 's/\.$//')"
if [ "$www_a" = "$IPV4" ]; then
  pass "www.$DOMAIN A $IPV4"
elif [ "$www_cname" = "$DOMAIN" ]; then
  pass "www.$DOMAIN CNAME $DOMAIN"
else
  bad "www.$DOMAIN is neither A $IPV4 nor a CNAME to $DOMAIN (A: '${www_a:-none}', CNAME: '${www_cname:-none}')"
fi

# AAAA: with --ipv6, it must be that address; without, any AAAA is a stale record to remove or to match.
aaaa="$(query AAAA "$DOMAIN" | sort | tr '\n' ' ' | sed 's/ $//')"
if [ -n "$IPV6" ]; then
  if [ "$aaaa" = "$IPV6" ]; then pass "$DOMAIN AAAA $IPV6"; else bad "$DOMAIN AAAA is '${aaaa:-none}' (want $IPV6)"; fi
elif [ -n "$aaaa" ]; then
  bad "$DOMAIN still has AAAA '$aaaa': set it to the server's IPv6 address, or delete it"
else
  pass "$DOMAIN has no AAAA record (IPv4 only)"
fi

if [ -n "$DKIM" ]; then
  txt="$(query TXT "$DKIM" | tr -d '"' | tr -d '\n')"
  if [ -n "$txt" ]; then pass "$DKIM TXT present (compare the value with Resend's dashboard)"; else bad "$DKIM has no TXT record"; fi
fi

if [ -n "$RETURN_PATH" ]; then
  spf="$(query TXT "$RETURN_PATH" | tr -d '"' | tr -d '\n')"
  mx="$(query MX "$RETURN_PATH")"
  if [ -n "$spf" ]; then pass "$RETURN_PATH TXT present (compare the value with Resend's dashboard)"; else bad "$RETURN_PATH has no TXT record"; fi
  if [ -n "$mx" ]; then pass "$RETURN_PATH MX present"; else bad "$RETURN_PATH has no MX record"; fi
fi

echo
if [ "$failures" -eq 0 ]; then
  echo "dns: all checks passed"
else
  echo "dns: $failures check(s) FAILED (DNS changes can take up to the record's TTL to reach every resolver)"
  exit 1
fi
