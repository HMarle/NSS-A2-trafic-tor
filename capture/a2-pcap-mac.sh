#!/bin/bash
# a2-pcap-mac.sh - macOS: capture the traffic of THIS Mac only, 3 hours, in .pcap
# Usage:  sudo bash a2-pcap-mac.sh            (3 h)
#         sudo HOURS=2 bash a2-pcap-mac.sh    (other duration)
#         sudo NOFILTER=1 bash a2-pcap-mac.sh (no filter: also keeps broadcast/multicast
#                                              of other devices on the network)
# Output: ./a2-data/capture-<date>/home-HHMM.pcap  (one file per hour, UTC)
set -euo pipefail

HOURS=${HOURS:-3}
HERE=$(cd "$(dirname "$0")" && pwd)
IF=${IF:-$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')}
[ -n "$IF" ] || { echo "No active network interface. Connect first."; exit 1; }
[ "$(id -u)" = 0 ] || { echo "Run with sudo."; exit 1; }

MAC=$(ifconfig "$IF" | awk '/ether/{print $2; exit}')
OUT="$HERE/a2-data/capture-$(date -u +%Y%m%d-%H%M)"
mkdir -p "$OUT"

echo "interface $IF | MAC $MAC | $HOURS h | output $OUT"
echo "Keep the Mac plugged in. Ctrl+C stops the capture early."

# keep the Mac awake during the capture
caffeinate -ims -t $((HOURS * 3600 + 120)) &
CAF=$!
trap 'kill $CAF 2>/dev/null || true' EXIT

if [ "${NOFILTER:-0}" = 1 ]; then FILTER=""; else FILTER="ether host $MAC and not ether multicast"; fi

# -p: no promiscuous mode | filter: only frames to/from this Mac, no broadcast/multicast
# -G 3600 -W N: one file per hour, exits by itself after N files
tcpdump -i "$IF" -p -n -s 0 -G 3600 -W "$HOURS" \
  -w "$OUT/home-%H%M.pcap" \
  $FILTER

echo "Done. Files:"
ls -lh "$OUT"
