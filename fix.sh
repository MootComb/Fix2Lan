mkdir -p /etc/systemd/system/systemd-networkd-wait-online.service.d

cat > /etc/systemd/system/systemd-networkd-wait-online.service.d/any-online.conf <<'EOF'
[Service]
ExecStart=
ExecStart=/usr/lib/systemd/systemd-networkd-wait-online --any --timeout=30
EOF

systemctl daemon-reload
systemctl restart systemd-networkd-wait-online.service
systemctl status systemd-networkd-wait-online.service
