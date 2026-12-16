# 2026-12-16 11:31:25 by RouterOS 7.22
# software id = EX2J-C71K
#
# model = RB941-2nD
# serial number = HHE0AA4HZSX
/interface bridge
add name=bridge-LAN
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/ip firewall layer7-protocol
add name=itb regexp="^.+itb.ac.id.*\$"
/interface bridge port
add bridge=bridge-LAN interface=ether1
add bridge=bridge-LAN interface=ether2
/ip address
add address=172.16.10.1 interface=ether1 network=172.16.10.1
/ip dhcp-client
add interface=bridge-LAN name=client1
/ip dns
set allow-remote-requests=yes
/ip firewall address-list
add address=202.124.205.29 list=ipb
/ip firewall filter
add action=drop chain=input dst-address=172.168.10.1 protocol=icmp \
    src-address=172.168.10.2
add action=drop chain=forward content=kompas.com dst-port=80,443 protocol=tcp \
    src-address=172.16.10.2
add action=drop chain=forward dst-address-list=ipb dst-port=80,443 protocol=\
    tcp
add action=drop chain=forward dst-port=80,443 layer7-protocol=itb protocol=\
    tcp
add action=accept chain=forward content=indonesia.go.id dst-port=80,443 \
    protocol=tcp
/ip firewall nat
# in/out-interface matcher not possible when interface (ether1) is slave - use master instead (bridge-LAN)
add action=masquerade chain=srcnat out-interface=ether1
/ip route
add disabled=no dst-address=0.0.0.0/0 gateway=192.168.1.254 routing-table=\
    main
/system clock
set time-zone-name=Asia/Jakarta
