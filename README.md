# A2 - Network traffic of my Mac, with and without Tor

Assignment 2 for *Network and Service Security* (30390), Universidad de Zaragoza.

I captured about 3 hours of the network traffic of my own Mac and analysed it with TShark.
The goal was to see what someone watching the Wi-Fi can learn, with and without Tor Browser.

## Files

- `A2_Hadrien_Marle.pdf`: my report (method, results, answers, limits).
- `capture/a2-pcap-mac.sh`: the script I used to capture the traffic (macOS, tcpdump).

## How I captured

```
sudo bash capture/a2-pcap-mac.sh
```

The script only records the traffic of my own Mac (filter on my MAC address, without
broadcast or multicast, no promiscuous mode). No other device on the network is captured.

## About the data

The capture files (`.pcap`) are not in this repository because they contain personal
information (addresses, service names, times). I keep them on my computer and can show
them if needed.
