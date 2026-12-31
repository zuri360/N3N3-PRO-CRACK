while true
do
badvpn-udpgw --listen-addr 127.0.0.1:7300 --max-clients 1000 --max-connections-for-client 128 --client-socket-sndbuf 524288 --udp-mtu 9000
sleep 1
done
