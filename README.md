# pbx

The PBX of the GSM bench: the Asterisk configuration templates, taken out of `operator`
(`configs/`) on 2026-12-06 (earlier history: `HISTORY-operator.txt`).
## Command

    pbx            # renders the templates and starts Asterisk and osmo-sip-connector (after osmocom)
    pbx stop | status

Optional step of the bench: `osmocom  interface  dspcon  qosmocon  mobile  [grgsm] [pbx] [configs]`.
The start is done by the launcher of the operator repository (its modules asterisk, sip-connector).

| file | what |
|---|---|
| `configs/pjsip.conf` | the SIP side: osmo-sip-connector, the phones of the node, the interop trunks |
| `configs/extensions.conf` | the dialplan: GSM <-> SIP, the 600 echo test, the directory, the outside |
| `configs/rtp.conf`, `configs/modules.conf` | RTP ports, the modules loaded |
| `configs/manager-osmo.conf` | the AMI account of the mobile bridge (`/etc/asterisk/manager.d/osmo.conf`) |
| `configs/dongle.conf`, `configs/bluetooth-chan-mobile.conf` | chan_dongle (USB modem), chan_mobile (Bluetooth) |

They carry markers (`__SIP_HOST_PORT__`, `__RTP_START__`...): `operator/generate_configs.sh`
renders them into `/etc/asterisk` with the Osmocom configurations, and the module
`operator/operateur/run_modules/19-asterisk.sh` starts Asterisk. Asterisk itself is Ubuntu's
package (`apt install asterisk`).

Expected at `/opt/GSM/pbx` (`PBX_ROOT`; else the clone next to `operator`).

    make check    # no file is empty, the markers are known ones
    make deb      # dist/osmo-banc-pbx_*.deb (Ubuntu 24.04)
