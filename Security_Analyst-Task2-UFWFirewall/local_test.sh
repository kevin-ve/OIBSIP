#!/bin/bash
# local_test.sh
# Tests whether UFW blocks web traffic on port 80 WITHOUT needing a phone,
# a hotspot or a second computer.
#
# Idea: we create a virtual "visitor" inside your own PC (a network namespace)
# and join it to your PC with a virtual cable (a veth pair). The visitor then
# tries to open a web page on port 80. Traffic from the visitor arrives on the
# virtual cable like traffic from any outside device, so UFW checks it.
#
# Run it twice and take a screenshot each time:
#   1) with the firewall OFF:   sudo ufw disable   then   sudo ./local_test.sh
#   2) with the firewall ON:    sudo ./ufw_configuration.sh   then   sudo ./local_test.sh

# ---------- 1. Must run as root ----------
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script with sudo."
    exit 1
fi

HOST_IP="10.10.10.1"      # address of your PC on the virtual cable
VISITOR_IP="10.10.10.2"   # address of the virtual visitor
SERVER_PID=""

# ---------- 2. Clean up automatically when the script ends ----------
cleanup() {
    if [ -n "$SERVER_PID" ]; then
        kill "$SERVER_PID" 2>/dev/null
    fi
    ip netns del visitor 2>/dev/null
    ip link del veth-host 2>/dev/null
}
trap cleanup EXIT

# Remove leftovers from an earlier run
ip netns del visitor 2>/dev/null
ip link del veth-host 2>/dev/null

# ---------- 3. Show the firewall state ----------
echo "Firewall state:"
ufw status | head -1
echo

# ---------- 4. Build the virtual visitor and cable ----------
echo "[1/3] Creating the virtual visitor and cable..."
ip netns add visitor
ip link add veth-host type veth peer name veth-visitor
ip link set veth-visitor netns visitor
ip addr add "$HOST_IP/24" dev veth-host
ip link set veth-host up
ip netns exec visitor ip addr add "$VISITOR_IP/24" dev veth-visitor
ip netns exec visitor ip link set veth-visitor up
ip netns exec visitor ip link set lo up

# ---------- 5. Start a tiny web server on port 80 ----------
echo "[2/3] Starting a test web server on port 80..."
mkdir -p /tmp/ufw_test_site
echo "UFW test page" > /tmp/ufw_test_site/index.html
cd /tmp/ufw_test_site || exit 1
python3 -m http.server 80 --bind 0.0.0.0 > /dev/null 2>&1 &
SERVER_PID=$!
sleep 1

# ---------- 6. The visitor tries to load the page ----------
echo "[3/3] The visitor tries to open http://$HOST_IP (waits up to 5 seconds)..."
if ip netns exec visitor curl -s -m 5 -o /dev/null "http://$HOST_IP"; then
    echo
    echo "RESULT: the page LOADED. Port 80 is open."
else
    echo
    echo "RESULT: the request FAILED or TIMED OUT. Port 80 is blocked."
fi

# ---------- 7. Show recent firewall log lines for port 80 ----------
echo
echo "Recent UFW log lines for port 80 (empty if the firewall is off):"
journalctl -k --since "2 minutes ago" 2>/dev/null | grep "UFW BLOCK" | grep "DPT=80" | tail -3
echo
echo "Done. The virtual visitor and server are removed automatically."
