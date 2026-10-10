#!/usr/bin/env bash
# Diagnose why LAN game clients can't reach the dev server.
# Read-only: lists listeners and firewall rules. Uses pkexec (graphical
# password prompt) so it works from non-interactive shells.
# Output is also written to ${OUT:-/tmp/bezgelor-net-check.txt}.

OUT=${OUT:-/tmp/bezgelor-net-check.txt}

{
  echo "== listeners =="
  ss -ltn | grep -E ':(4000|6600|23115|24000) ' || echo "(no game ports listening)"

  echo
  echo "== nft ruleset =="
  pkexec nft list ruleset 2>&1 || echo "(nft failed)"

  echo
  echo "== iptables (legacy/nft compat) =="
  pkexec iptables -S 2>&1 || echo "(iptables unavailable)"

  echo
  echo "== firewall services =="
  for s in nftables iptables ufw firewalld; do
    printf '%-10s %s\n' "$s" "$(systemctl is-active "$s" 2>/dev/null)"
  done
} 2>&1 | tee "$OUT"

echo
echo "Saved to $OUT"
