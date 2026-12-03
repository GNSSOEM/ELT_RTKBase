#!/bin/bash
#Tar command to create a release, excluding unuseful folders and files.

ARCHIVE_NAME='ELT_RTKBase.tar.xz'
BUNDLE_NAME='../install.sh'
TAR_ARG='-cJf'

tar --exclude-vcs \
    $TAR_ARG $ARCHIVE_NAME \
    NmeaConf UM980_RTCM3_OUT.txt UM982_RTCM3_OUT.txt \
    run_cast_sh.patch UnicoreSetBasePos.sh \
    uninstall.sh rtkbase_install.sh UnicoreConfigure.sh \
    rtkbase_system_configure.sh rtkbase_system_configure.service \
    server_py.patch settings_conf_default.patch \
    status_js.patch tune_power.sh config.txt rtklib/*.patch \
    settings_js.patch base_html.patch RTKBaseConfigManager_py.patch \
    Bynav_RTCM3_OUT.txt Septentrio_TEST.txt rtklib/aarch64/* \
    X5_RTCM3_OUT.txt settings_html.patch 415_SBF_OUT.txt 415_RTCM3_OUT.txt \
    ppp_conf.patch config.original tailscale_get_href.sh \
    system_upgrade.sh exec_update.sh rtkbase_network_event.sh \
    rtkbase_check_internet.sh rtkbase_check_internet.service \
    rtkbase_septentrio_NAT.sh rtkbase_septentrio_NAT.service \
    rtkbase_DHCP.conf rtkbase_DHCP.service str2str_ntrip_C.service \
    str2str_ntrip_D.service str2str_ntrip_E.service favicon.ico \
    99-ELT0x33.rules startELT0x33.sh onoffELT0x33.sh \
    str2str_rtcm_svr.patch str2str_tcp.patch ntrip_led.sh \
    str2str_ntrip_A.patch  Rtcm3Led rtkbase_check_satelites.sh \
    rtkbase_check_satelites.service PBC.sh reboot.sh \
    70-usb-net-septentrio.link 77-mm-septentio-port-types.rules \
    reset_receiver.sh autoconnect-retries-forever.conf \
    70-usb-net-mobile.link gnss_rproxy_server_py.patch \
    rtkbase_modem_web_proxy.service opizero_temp_offset.patch \
    X20P_RTCM3_OUT.txt config.original2 ubx_py.patch \
    X20P_UBX_OUT.txt F9P_RTCM3_OUT.txt F9P_UBX_OUT.txt \
    RtkController_py.patch X5_SBF_OUT.txt T_SBF_OUT.txt \
    H1_RTCM3_OUT.txt H1_SBF_OUT.txt H_RTCM3_OUT.txt H_SBF_OUT.txt \
    raw2nmea_sh.patch network_infos_py.patch 77-mm-cypress-port-types.rules \
    LogManager_py.patch global-dns.conf servicecontroller_py.patch \
    convbin_sh.patch rtkbase_start.service rtkbase_start.sh \
    check_septentrio_net.sh uninstall_sh.patch archive_and_clean_sh.patch \
    create_archive.sh wifi_manager.py bootstrap-select-1.13.18.min.css \
    bootstrap-select-1.13.18.min.js combobox.js combobox.css \
    check_timesync_sh.patch str2str_file.patch 91-gnss_rules.patch \
    G5_RTCM3_OUT.txt G5_SBF_OUT.txt wifi_manager.conf.default \
    H_415_RTCM3_OUT.txt

rm -f $BUNDLE_NAME
cat install_script.sh $ARCHIVE_NAME > $BUNDLE_NAME
chmod +x $BUNDLE_NAME
rm -f $ARCHIVE_NAME
echo '========================================================'
echo 'Bundled script ' $BUNDLE_NAME ' created inside' $(pwd)
echo '========================================================'
