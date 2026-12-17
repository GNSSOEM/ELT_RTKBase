#!/bin/bash
NEW_VERSION=199

RTKBASE_USER=rtkbase
RTKBASE_PATH=/usr/local/${RTKBASE_USER}
RTKBASE_GIT=${RTKBASE_PATH}/rtkbase
RTKBASE_UPDATE=${RTKBASE_PATH}/update
RTKBASE_TOOLS=${RTKBASE_GIT}/tools
RTKBASE_WEB=${RTKBASE_GIT}/web_app
RTKBASE_UNIT=${RTKBASE_GIT}/unit
RTKBASE_RECV=${RTKBASE_GIT}/receiver_cfg
WEB_IMAGES=${RTKBASE_WEB}/static/images
WEB_LIB=${RTKBASE_WEB}/static/lib
BASEDIR=`realpath $(dirname $(readlink -f "$0"))`
BASENAME=`basename $(readlink -f "$0")`
ORIGDIR=`pwd`
#echo BASEDIR=${BASEDIR} BASENAME=${BASENAME}
RECVPORT=/dev/serial0
RTKBASE_INSTALL=rtkbase_install.sh
SET_BASE_POS=UnicoreSetBasePos.sh
UNICORE_CONFIGURE=UnicoreConfigure.sh
TAILSCALE_GET_HREF=tailscale_get_href.sh
SYSTEM_UPGRADE=system_upgrade.sh
EXEC_UPDATE=exec_update.sh
WIFI_MANAGER=wifi_manager.py
BOOTSTRAP_SELECT_CSS=bootstrap-select-1.13.18.min.css
BOOTSTRAP_SELECT_JS=bootstrap-select-1.13.18.min.js
CONBOBOX_CSS=combobox.css
CONBOBOX_JS=combobox.js
SETTINGS_NOW=${RTKBASE_GIT}/settings.conf
SETTINGS_SAVE=${RTKBASE_GIT}/settings.save
SETTINGS_DEFAULT=${RTKBASE_GIT}/settings.conf.default
WIFI_CONF=${RTKBASE_GIT}/wifi_manager.conf
WIFI_CONF_DEFAULT=wifi_manager.conf.default
NMEACONF=NmeaConf
RTCM3LED=Rtcm3Led
RTCM3_TAIL=RTCM3_OUT.txt
SBF_TAIL=SBF_OUT.txt
UBX_TAIL=UBX_OUT.txt
CONF980=UM980_${RTCM3_TAIL}
CONF982=UM982_${RTCM3_TAIL}
CONFBYNAV=Bynav_${RTCM3_TAIL}
CONFX5RTCM3=X5_${RTCM3_TAIL}
CONF415RTCM3=415_${RTCM3_TAIL}
CONFH415RTCM3=H_415_${RTCM3_TAIL}
CONF415SBF=415_${SBF_TAIL}
CONFX5SBF=X5_${SBF_TAIL}
CONFTSBF=T_${SBF_TAIL}
CONFH1RTCM3=H1_${RTCM3_TAIL}
CONFH1SBF=H1_${SBF_TAIL}
CONFHRTCM3=H_${RTCM3_TAIL}
CONFHSBF=H_${SBF_TAIL}
CONFG5RTCM3=G5_${RTCM3_TAIL}
CONFG5SBF=G5_${SBF_TAIL}
TESTSEPTENTRIO=Septentrio_TEST.txt
CONFX20P=X20P_${RTCM3_TAIL}
CFGX20P=X20P_${UBX_TAIL}
CONFF9P=F9P_${RTCM3_TAIL}
CFGF9P=F9P_${UBX_TAIL}
SERVER_PATCH=server_py.patch
SERVICE_CONTROLLER_PATCH=servicecontroller_py.patch
GNSS_RPROXY_PATCH=gnss_rproxy_server_py.patch
RTKBASE_CONFIG_MANAGER_PATCH=RTKBaseConfigManager_py.patch
RTKCONTROLLER_PATCH=RtkController_py.patch
NETWORK_INFOS_PATCH=network_infos_py.patch
LOGMANAGER_PATCH=LogManager_py.patch
UBX_PY_PATCH=ubx_py.patch
STATUS_PATCH=status_js.patch
SETTING_PATCH=settings_js.patch
BASE_PATCH=base_html.patch
RUNCAST_PATCH=run_cast_sh.patch
SETTING_JS_PATCH=settings_js.patch
SETTING_HTML_PATCH=settings_html.patch
SETTINGS_CONF_PATCH=settings_conf_default.patch
PPP_CONF_PATCH=ppp_conf.patch
OPIZERO_TEMP_PATCH=opizero_temp_offset.patch
OPIZERO_TEMP=${RTKBASE_TOOLS}/opizero_temp_offset.sh
STR2STR_RTCM_SVR_PATCH=str2str_rtcm_svr.patch
STR2STR_TCP_PATCH=str2str_tcp.patch
STR2STR_NTRIP_A_PATCH=str2str_ntrip_A.patch
STR2STR_FILE_PATCH=str2str_file.patch
RAW2NMEA_SH_PATCH=raw2nmea_sh.patch
CONVBIN_SH_PATCH=convbin_sh.patch 
UNINSTALL_SH_PATCH=uninstall_sh.patch
ARCHIVE_AND_CLEAN_PATCH=archive_and_clean_sh.patch
CHECK_TIMESYNC_PATCH=check_timesync_sh.patch
GNSS_RULES_PATCH=91-gnss_rules.patch
CREATE_ARCHIVE=create_archive.sh
SYSCONGIG=rtkbase_system_configure.sh
SYSCONGIG_OLD=RtkbaseSystemConfigure.sh
SYSSERVICE=rtkbase_system_configure.service
SYSSERVICE_OLD=RtkbaseSystemConfigure.service
START=rtkbase_start.sh
START_SERVICE=rtkbase_start.service
NETWORK_EVENT=rtkbase_network_event.sh
CHECK_INTERNET=rtkbase_check_internet.sh
CHECK_INTERNET_SERVICE=rtkbase_check_internet.service
CHECK_SATELITES=rtkbase_check_satelites.sh
CHECK_SATELITES_SERVICE=rtkbase_check_satelites.service
SEPTENTRIO_NAT=rtkbase_septentrio_NAT.sh
SEPTENTRIO_NAT_SERVICE=rtkbase_septentrio_NAT.service
MODEM_WEB_PROXY_SERVICE=rtkbase_modem_web_proxy.service
CHECK_SEPTENRIO_NET=check_septentrio_net.sh
DHCP_CONF=rtkbase_DHCP.conf
DHCP_SERVICE=rtkbase_DHCP.service
TUNE_POWER=tune_power.sh
CONFIG=config.txt
CONFIG_ORIG=config.original
CONFIG_ORIG2=config.original2
RTKLIB=rtklib
LOCAL_BIN=/usr/local/bin/
SERVICE_PATH=/etc/systemd/system
NETWORK_DISPATHER_PATH=/usr/lib/NetworkManager/dispatcher.d
PI=pi
BANNER=/etc/ssh/sshd_config.d/rename_user.conf
FAVICON=favicon.ico
VERSION_FILE=version.txt
NTRIP_C=str2str_ntrip_C.service
NTRIP_D=str2str_ntrip_D.service
NTRIP_E=str2str_ntrip_E.service
ELT0x33_RULES=99-ELT0x33.rules
START_ELT0x33=startELT0x33.sh
ONOFF_ELT0x33=onoffELT0x33.sh
NTRIP_LED=ntrip_led.sh
PBC=PBC.sh
SEPTENTRIO_LINK=70-usb-net-septentrio.link
MOBILE_LINK=70-usb-net-mobile.link
SEPTENTRIO_MODEM=77-mm-septentio-port-types.rules
CYPRESS_MODEM=77-mm-cypress-port-types.rules
AUTOCONNECT_CONF=autoconnect-retries-forever.conf
GLOBAL_DNS_CONF=global-dns.conf
LINK_RULES=/usr/lib/systemd/network
MODEM_RULES=/lib/udev/rules.d
NETWORK_CONF=/usr/lib/NetworkManager/conf.d
UDEV_RULES=/etc/udev/rules.d
REBOOT_SH=reboot.sh
RESET_RECEIVER=reset_receiver.sh
ONLINE_UPDATE=NO

lastcode=N
exitcode=0

ExitCodeCheck(){
  lastcode=$1
  if [[ $lastcode -gt $exitcode ]]; then
     exitcode=${lastcode}
     #echo exitcode=${exitcode}
  fi
}

configure_cmdline(){
  CMDLINE=$1/cmdline.txt
  #echo \$1=${1} CMDLINE=${CMDLINE}

  if [[ -f ${CMDLINE} ]]
  then
     DONT_EDIT=`grep "^DO NOT EDIT THIS FILE" ${CMDLINE}`
     #echo DONT_EDIT_${CMDLINE}=${DONT_EDIT}
     if [[ "${DONT_EDIT}" == "" ]]
     then
        HAVE_CONSOLE_LOGIN=`grep "console=serial0" ${CMDLINE}`
        #echo HAVE_CONSOLE_LOGIN=${HAVE_CONSOLE_LOGIN}

        if [[ ${HAVE_CONSOLE_LOGIN} != "" ]]
        then
           sed -i s/console=serial[0-9],[0-9]*\ //  "${CMDLINE}"
           ExitCodeCheck $?
           #cat ${CMDLINE}
           #echo
           echo Changed ${CMDLINE}
           NEEDREBOOT=Y
        fi
     fi
  fi
}

configure_config(){
  HAVE_PI4=`cat /proc/cpuinfo | grep Model | grep "Pi 4"`
  BOOTCONFIG=$1/config.txt
  if ischroot; then
     HAVE_PI4="CHROOT"
  fi
  #echo \$1=${1} BOOTCONFIG=${BOOTCONFIG} HAVE_PI4=${HAVE_PI4}
  if [[ "${HAVE_PI4}" != "" ]] && [[ -f ${BOOTCONFIG} ]]; then
     DONT_EDIT=`grep "^DO NOT EDIT THIS FILE" ${BOOTCONFIG}`
     #echo DONT_EDIT_${BOOTCONFIG}=${DONT_EDIT}
     if [[ "${DONT_EDIT}" == "" ]]; then
        HAVE_UART=`grep "^enable_uart=" ${BOOTCONFIG}`
        #echo HAVE_UART=${HAVE_UART}
        ENABLED_UART=`grep "^enable_uart=1" ${BOOTCONFIG}`
        #echo ENABLED_UART=${ENABLED_UART}
        HAVE_MINI_BT=`grep "^dtoverlay=miniuart-bt" ${BOOTCONFIG}`
        #echo HAVE_MINI_BT=${HAVE_MINI_BT}
        HAVE_PPS_GPIO=`grep "^dtoverlay=pps-gpio,gpiopin=18" ${BOOTCONFIG}`
        #echo HAVE_PPS_GPIO=${HAVE_PPS_GPIO}
        HAVE_CORE_FREQ=`grep "^core_freq=250" ${BOOTCONFIG}`
        #echo HAVE_CORE_FREQ=${HAVE_CORE_FREQ}

        START_LINE=0
        while : ; do
           PI4_SECTION=`tail -n+${START_LINE} ${BOOTCONFIG} | awk '/^\[pi4\]/ {print NR+1; exit 0; }'`
           #echo before START_LINE=${START_LINE} PI4_SECTION=${PI4_SECTION}
           if [[ ${PI4_SECTION} != "" ]]; then
              if [[ ${START_LINE} != 0 ]]; then
                 let "PI4_SECTION=${PI4_SECTION}+${START_LINE}-1"
                 #echo after PI4_SECTION=${PI4_SECTION} START_LINE=${START_LINE}
              fi
              NEXT_SECTION=`tail -n+${PI4_SECTION} ${BOOTCONFIG} | awk '/^\[/ {print NR; exit 0; }'`
              #echo NEXT_SECTION=${NEXT_SECTION}
              if [[ ${NEXT_SECTION} == "" ]]; then
                 #echo tail -n+${PI4_SECTION} ${BOOTCONFIG}
                 #tail -n+${PI4_SECTION} ${BOOTCONFIG}
                 HAVE_OTG=`tail -n+${PI4_SECTION} ${BOOTCONFIG} | grep "^otg_mode=1"`
                 break
              else
                 let "NEXT_SECTION=${NEXT_SECTION}-1"
                 #echo tail -n+${PI4_SECTION} ${BOOTCONFIG} \| head -n+${NEXT_SECTION}
                 #tail -n+${PI4_SECTION} ${BOOTCONFIG} | head -n+${NEXT_SECTION}
                 HAVE_OTG=`tail -n+${PI4_SECTION} ${BOOTCONFIG} | head -n+${NEXT_SECTION} | grep "^otg_mode=1"`
              fi
              if [[ ${HAVE_OTG} != "" ]]; then
                 break
              fi
              let "START_LINE=${PI4_SECTION}+${NEXT_SECTION}"
           else
              break
           fi

        done
        #echo after loop HAVE_OTG=${HAVE_OTG}

        if [[ ${HAVE_UART} == "" ]] || [[ ${HAVE_MINI_BT} == "" ]] || [[ ${HAVE_CORE_FREQ} == "" ]]
        then
           echo [all] >> ${BOOTCONFIG}
           echo >> ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        fi

        if [[ ${HAVE_UART} == "" ]]
        then
           echo enable_uart=1 >> ${BOOTCONFIG}
           echo Uart0 added to ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        elif [[ ${ENABLED_UART} == "" ]]
        then
           sed -i s/^enable_uart=.*/enable_uart=1/  "${BOOTCONFIG}"
           ExitCodeCheck $?
           echo Uart0 enabled at ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        fi

        if [[ ${HAVE_MINI_BT} == "" ]]
        then
           echo dtoverlay=miniuart-bt >> ${BOOTCONFIG}
           echo Bluetooth change to miniUART into ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        fi

        if [[ ${HAVE_PPS_GPIO} == "" ]]; then
           echo dtoverlay=pps-gpio,gpiopin=18 >> ${BOOTCONFIG}
           echo Add PPS on GPIO 18 into ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           [[ "${ADD_GPIO_REBOOT}" == "YES" ]] && NEEDREBOOT=Y
        fi

        if [[ ${HAVE_CORE_FREQ} == "" ]]
        then
           echo core_freq=250 >> ${BOOTCONFIG}
           echo Core freq added to ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        fi

        if [[ ${HAVE_OTG} == "" ]]
        then
           echo [pi4] >> ${BOOTCONFIG}
           echo otg_mode=1 >> ${BOOTCONFIG}
           echo Otg mode added to ${BOOTCONFIG}
           CONFIG_CHANGED=Y
           NEEDREBOOT=Y
        fi
     fi
  fi
}

replace_config(){
  BOOTCONFIG=$1/${CONFIG}
  NEWCONFIG=${BASEDIR}/${CONFIG}
  #echo \$1=${1} BOOTCONFIG=${BOOTCONFIG} NEWCONFIG=${NEWCONFIG}
  if [[ -f ${BOOTCONFIG} ]]
  then
     DONT_EDIT=`grep "^DO NOT EDIT THIS FILE" ${BOOTCONFIG}`
     #echo DONT_EDIT_${BOOTCONFIG}=${DONT_EDIT}
     if [[ "${DONT_EDIT}" == "" ]]
     then
        #echo diff -q ${NEWCONFIG} ${BOOTCONFIG}
        IS_DIFF=`diff -q ${NEWCONFIG} ${BOOTCONFIG}`
        #echo IS_DIFF=${IS_DIFF}
        if [[ "${IS_DIFF}" != "" ]]
        then
           BOOTCONFIG_OLD=${BOOTCONFIG}.old
           #echo cp ${BOOTCONFIG} ${BOOTCONFIG_OLD}
           cp ${BOOTCONFIG} ${BOOTCONFIG_OLD}
           ExitCodeCheck $?
           #echo diff -q ${BASEDIR}/${CONFIG_ORIG} ${BOOTCONFIG}
           IS_ORIG=`diff -q ${BASEDIR}/${CONFIG_ORIG} ${BOOTCONFIG}`
           #echo diff -q ${BASEDIR}/${CONFIG_ORIG2} ${BOOTCONFIG}
           IS_ORIG2=`diff -q ${BASEDIR}/${CONFIG_ORIG2} ${BOOTCONFIG}`
           #echo IS_ORIG=${IS_ORIG} IS_ORIG2=${IS_ORIG2}
           if [[ "${IS_ORIG}" == "" ]] || [[ "${IS_ORIG2}" == "" ]]; then
              #echo mv ${NEWCONFIG} ${BOOTCONFIG}
              mv ${NEWCONFIG} ${BOOTCONFIG}
              ExitCodeCheck $?
              NEEDREBOOT=Y
              echo ${BOOTCONFIG} replaced. Old version in the ${BOOTCONFIG_OLD}
           else
              configure_config $1
              if [[ "${CONFIG_CHANGED}" == "Y" ]]; then
                 echo ${BOOTCONFIG} changed. Old version in the ${BOOTCONFIG_OLD}
              fi
           fi
        else
           echo ${BOOTCONFIG} is already replaced
        fi
     fi
  fi
}

do_configure_config(){
  BOOTCONFIG=$1/${CONFIG}
  #echo \$1=${1} BOOTCONFIG=${BOOTCONFIG}
  if [[ -f ${BOOTCONFIG} ]]; then
     DONT_EDIT=`grep "^DO NOT EDIT THIS FILE" ${BOOTCONFIG}`
     #echo DONT_EDIT_${BOOTCONFIG}=${DONT_EDIT}
     if [[ "${DONT_EDIT}" == "" ]]; then
        BOOTCONFIG_OLD=${BOOTCONFIG}.old
        #echo cp ${BOOTCONFIG} ${BOOTCONFIG_OLD}
        cp ${BOOTCONFIG} ${BOOTCONFIG_OLD}
        ExitCodeCheck $?
        configure_config $1
        if [[ "${CONFIG_CHANGED}" == "Y" ]]; then
           echo ${BOOTCONFIG} changed. Old version in the ${BOOTCONFIG_OLD}
        fi
     fi
  fi
}

delete_all_extracted(){
  if [[ "${FILES_EXTRACT}" != "" ]]
  then
     #echo rm -rf ${FILES_EXTRACT}
     rm -rf ${FILES_EXTRACT}
  fi
}

check_version(){
  echo '################################'
  echo 'CHECK VERSION'
  echo '################################'
  #echo BASEDIR=${BASEDIR} RTKBASE_PATH=${RTKBASE_PATH}
  if [ -f ${RTKBASE_PATH}/${VERSION_FILE} ]; then
     UPDATE=Y
     OLD_VERSION=`cat ${RTKBASE_PATH}/${VERSION_FILE}`
     ExitCodeCheck $?
     #echo NEW_VERSION=${NEW_VERSION} OLD_VERSION=${OLD_VERSION}
     if [ "${NEW_VERSION}" -lt "${OLD_VERSION}" ]
     then
        echo Already installed version'('${OLD_VERSION}')' is newer, than install.sh version'('${NEW_VERSION}')'. Exiting
        delete_all_extracted
        exit 0
     else
        echo Update from version ${OLD_VERSION} to version ${NEW_VERSION}
        if [ -f ${SETTINGS_NOW} ]
        then
           #echo sudo -u "${RTKBASE_USER}" cp ${SETTINGS_NOW} ${SETTINGS_SAVE}
           sudo -u "${RTKBASE_USER}" cp ${SETTINGS_NOW} ${SETTINGS_SAVE}
           ExitCodeCheck $?
        fi
     fi
  else
     echo Install version ${NEW_VERSION}
     OLD_VERSION=${NEW_VERSION}
     UPDATE=N
  fi
  if [[ -d ${RTKBASE_PATH} ]]; then
     echo ${NEW_VERSION} >${RTKBASE_PATH}/${VERSION_FILE}
  fi
}

add_pps_module(){
  MODULES=/etc/modules
  #echo MODULES=${MODULES}
  if [[ -f ${MODULES} ]]; then
     HAVE_PPS_GPIO=`grep "^pps-gpio" ${MODULES}`
     #echo HAVE_PPS_GPIO=${HAVE_PPS_GPIO}
     if [[ ${HAVE_PPS_GPIO} == "" ]]; then
        echo pps-gpio >> ${MODULES}
        echo Add pps-gpio into ${MODULES}
        [[ "${ADD_GPIO_REBOOT}" == "YES" ]] && NEEDREBOOT=Y
     fi
  fi
}

set_permanenet_journals(){
  JOURLAND_CONF=/etc/systemd/journald.conf
  JOURLAND_CONF2=/usr/lib/systemd/journald.conf.d/40-rpi-volatile-storage.conf
  if [[ -f ${JOURLAND_CONF} ]]; then
     if ! grep -q "^Storage=persistent" ${JOURLAND_CONF}; then
        #echo sed -i "s/^Storage=volatile/\#Storage=volatile/" ${JOURLAND_CONF}
        sed -i "s/^\#*Storage=.*/Storage=persistent/" ${JOURLAND_CONF}
        echo Set permanent journals to ${JOURLAND_CONF}
        NEEDREBOOT=Y
     fi
  fi
  if [[ -f ${JOURLAND_CONF2} ]]; then
     if ! grep -q "^\#Storage=volatile" ${JOURLAND_CONF2}; then
        #echo sed -i "s/^\#*Storage=.*/\#Storage=volatile/" ${JOURLAND_CONF2}
        sed -i "s/^\#*Storage=.*/\#Storage=volatile/" ${JOURLAND_CONF2}
        echo Set permanent journals to ${JOURLAND_CONF2}
        NEEDREBOOT=Y
     fi
  fi
}

is_ELT07x5(){
   if ! ischroot; then
      [[ -c /dev/gpiochip0 ]] && CHIP=0
      [[ -c /dev/gpiochip512 ]] && CHIP=512
      if [[ -n ${CHIP} ]]; then
         if gpioget -v | grep gpioget | grep -q v1; then
            #echo gpio4=\$\(gpioget gpiochip${CHIP} 4\)
            gpio4=$(gpioget gpiochip${CHIP} 4)
         else
            #echo gpio4=\$\(gpioget -c gpiochip${CHIP} --numeric 4\)
            gpio4=$(gpioget -c gpiochip${CHIP} --numeric 4)
         fi
         #echo gpio4=${gpio4}
         [[ "${gpio4}" == "0" ]] && return 0
      fi
   fi
   return 1
}

check_boot_configiration(){
   echo '################################'
   if have_full; then
      echo 'CHECK BOOT CONFIGURATION'
   else
      echo 'REPLACE BOOT CONFIGURATION'
   fi
   echo '################################'

   ADD_GPIO_REBOOT=NO
   is_ELT07x5 && ADD_GPIO_REBOOT=YES
   #echo ADD_GPIO_REBOOT=${ADD_GPIO_REBOOT}

   configure_cmdline /boot
   configure_cmdline /boot/firmware

   if have_full; then
      do_configure_config /boot
      do_configure_config /boot/firmware
   else
      replace_config /boot
      replace_config /boot/firmware
   fi
   add_pps_module
   set_permanenet_journals
   #hciuart_enabled=$(systemctl is-enabled hciuart.service)
   #[[ "${hciuart_enabled}" != "disabled" ]] && [[ "${hciuart_enabled}" != "masked" ]] && systemctl disable hciuart
}

is_packet_not_installed(){
   instaled=`dpkg-query -l ${1} 2>/dev/null | grep ${1}|awk -F ' ' '{print $1}'`
   #echo 1=${1} instaled=${instaled}
   if [[ ${instaled} == "ii" ]]; then
      return 1
   fi
}

NEED_INSTALL=
install_packet_if_not_installed(){
   is_packet_not_installed ${1} && NEED_INSTALL="${NEED_INSTALL} ${1}"
   #echo NEED_INSTALL=${NEED_INSTALL} \$\1=${1}
}

check_platform(){
   platform=$(uname -m)
   if [[ ! ${platform} =~ 'aarch64' ]] && [[ ! ${platform} =~ 'armv7l' ]]; then
      if [[ ! ${platform} =~ 'x86_64' ]] && [[ ! ${platform} =~ 'amd64' ]]; then
         echo ELT_RTKBase cannot be installed on ${platform} architecture
         exit 1
      else
        echo WARNING: ELT_RTKBase is not tested on ${platform} architecture, continuing anyway
      fi
   fi
}

restart_as_root(){
   WHOAMI=`whoami`
   if [[ ${WHOAMI} != "root" ]]
   then
      #echo sudo ${0} ${1}
      sudo ${0} ${1}
      #echo exit after sudo
      exit $?
   fi
   #echo i am ${WHOAMI}$
}

do_reboot(){
   #echo NEEDREBOOT=${NEEDREBOOT}
   if [[ ${NEEDREBOOT} == "Y" ]]; then
      if [[ "${1}" != "END" ]]; then
         echo Please try again ${0} after reboot
      fi
      delete_all_extracted
      echo Rebooting now!!!!
      reboot now
      exit
   fi

}

info_reboot(){
   #echo NEEDREBOOT=${NEEDREBOOT}
   if [[ ${NEEDREBOOT} == "Y" ]]
   then
      echo Please REBOOT, because start configuration changed!
   fi
}

install_additional_utilies(){
   echo '################################'
   echo 'INSTALL ADDITIONAL UTILITIES'
   echo '################################'

   NEED_INSTALL=
   install_packet_if_not_installed lsb-release
   install_packet_if_not_installed avahi-utils
   install_packet_if_not_installed avahi-daemon
   install_packet_if_not_installed uuid
   install_packet_if_not_installed uhubctl
   install_packet_if_not_installed gpiod
   install_packet_if_not_installed chrony
   install_packet_if_not_installed gpsd
   install_packet_if_not_installed git
   install_packet_if_not_installed build-essential
   install_packet_if_not_installed pps-tools
   install_packet_if_not_installed python3-pip
   install_packet_if_not_installed python3-venv
   install_packet_if_not_installed python3-dev
   install_packet_if_not_installed python3-setuptools
   install_packet_if_not_installed python3-wheel
   install_packet_if_not_installed python3-serial
   install_packet_if_not_installed libsystemd-dev
   install_packet_if_not_installed bc
   install_packet_if_not_installed dos2unix
   install_packet_if_not_installed socat
   install_packet_if_not_installed zip
   install_packet_if_not_installed unzip
   install_packet_if_not_installed pkg-config
   install_packet_if_not_installed psmisc
   install_packet_if_not_installed proj-bin
   install_packet_if_not_installed nftables
   install_packet_if_not_installed libxml2-dev
   install_packet_if_not_installed libxslt1-dev
   install_packet_if_not_installed git-man
   install_packet_if_not_installed javascript-common
   install_packet_if_not_installed liberror-perl
   install_packet_if_not_installed libexpat1-dev
   install_packet_if_not_installed libjs-jquery
   install_packet_if_not_installed libjs-sphinxdoc
   install_packet_if_not_installed libjs-underscore
   install_packet_if_not_installed libpython3-dev
   install_packet_if_not_installed zlib1g-dev
   install_packet_if_not_installed libssl-dev
   install_packet_if_not_installed openssl
   install_packet_if_not_installed iso-codes
   install_packet_if_not_installed jq
   if lsb_release -c | grep -q 'bullseye'; then
      install_packet_if_not_installed cpufrequtils
      install_packet_if_not_installed raspi-utils
      install_packet_if_not_installed libpython3.8-dev
      install_packet_if_not_installed python3.8-dev
      install_packet_if_not_installed ntpdate
   elif lsb_release -c | grep -q 'bookworm'; then
      install_packet_if_not_installed cpufrequtils
      install_packet_if_not_installed raspi-utils-core
      install_packet_if_not_installed libpython3.11-dev
      install_packet_if_not_installed python3.11-dev
      install_packet_if_not_installed libssl3
      install_packet_if_not_installed ntpdate
   elif lsb_release -c | grep -q 'trixie'; then
      install_packet_if_not_installed linux-cpupower
      install_packet_if_not_installed raspi-utils-core
      install_packet_if_not_installed libpython3.13-dev
      install_packet_if_not_installed python3.13-dev
      install_packet_if_not_installed libssl3t64
      install_packet_if_not_installed ntpsec-ntpdate
   fi

   if [[ $platform =~ 'aarch64' ]] || [[ $platform =~ 'x86_64' ]]; then
      # More dependencies needed for aarch64 as there is no prebuilt wheel on piwheels.org
      install_packet_if_not_installed libssl-dev
      install_packet_if_not_installed libffi-dev
   fi
   #echo NEED_INSTALL=${NEED_INSTALL}
   if [[ "${NEED_INSTALL}" != "" ]]; then
      for pkg in ${NEED_INSTALL}; do
          #echo apt-get install -q -y ${pkg}
          apt-get install -q -y ${pkg}
          ExitCodeCheck $?
          if [[ "${lastcode}" != "0" ]]; then
             echo "WARNING: package ${pkg} is not available on this distribution, skipping"
          fi
      done
      NEED_INSTALL=
   fi
   sync
   ExitCodeCheck $?
}

install_tailscale(){
   if ! type tailscale >/dev/null 2>&1; then
      echo '################################'
      echo 'INSTALL TAILSCALE'
      echo '################################'
      #echo curl -fsSL https://tailscale.com/install.sh \| sh
      curl -fsSL https://tailscale.com/install.sh | sh
      ExitCodeCheck $?
      if type tailscale >/dev/null 2>&1; then
         #echo mkdir -p /etc/bash_completion.d
         mkdir -p /etc/bash_completion.d
         ExitCodeCheck $?
         #echo tailscale completion bash \> /etc/bash_completion.d/tailscale
         tailscale completion bash > /etc/bash_completion.d/tailscale
         ExitCodeCheck $?
         #echo source \<\(tailscale completion bash\)
         #source <(tailscale completion bash)
         #ExitCodeCheck $?
      fi
   fi
   #tailscale status
}

delete_pi_user(){
   FOUND=`sed 's/:.*//' /etc/passwd | grep "${PI}"`
   if [[ -n "${FOUND}" ]]; then
      PIDIR=`getent passwd "${PI}" | awk -F : '{print $6}'`
      if [[ -n "${PIDIR}" ]]; then
         PIUSED=`ls -A -I .profile -I .bashrc -I .bash_logout ${PIDIR}`
         if [[ -n "${PIUSED}" ]]; then
            NO_DELETE_PI=YES
         fi;
      fi
      echo '################################'
      if [[ -z "${NO_DELETE_PI}" ]]; then
         echo 'DELETE PI USER'
      else
         echo "DON'T DELETE PI USER"
      fi
      echo '################################'
      #echo PIDIR=${PIDIR} NO_DELETE_PI=${NO_DELETE_PI} PIUSED=${PIUSED}
      if [[ -z "${NO_DELETE_PI}" ]]; then
         userdel -r "${PI}"
      fi
   fi
   if [[ -f "${BANNER}" ]]
   then
      rm -r "${BANNER}"
      if ! ischroot && systemctl is-active --quiet sshd; then
         systemctl restart sshd
      fi
   fi
}

change_hostname(){
   echo '################################'
   echo 'CHANGE HOSTNAME IF STANDART'
   echo '################################'
   STANDART_HOST=raspberrypi
   #STANDART_HOST=rtkbase
   RTKBASE_HOST=${RTKBASE_USER}
   #RTKBASE_HOST=raspberrypi
   CHANGE_HOST_RTKBASE=Y
   CHANGE_HOST_NOW=N

   NOW_HOST=`hostname`
   #echo NOW_HOST=$NOW_HOST
   if [[ $NOW_HOST != $STANDART_HOST ]]
   then
      CHANGE_HOST_RTKBASE=N
   fi

   HOSTNAME=/etc/hostname
   NOW_HOSTNAME=`cat $HOSTNAME`
   #echo NOW_HOSTNAME=$NOW_HOSTNAME
   if [[ $NOW_HOSTNAME != $STANDART_HOST ]]
   then
      CHANGE_HOST_RTKBASE=N
   fi
   if [[ $NOW_HOSTNAME != $NOW_HOST ]]
   then
       CHANGE_HOST_NOW=Y
   fi

   HOSTS=/etc/hosts
   NOW_HOSTS=`grep "127.0.1.1" $HOSTS | tail -n-1 | awk -F ' ' '{print $2}'`
   #echo NOW_HOSTS=$NOW_HOSTS
   if [[ $NOW_HOSTS != $STANDART_HOST ]]
   then
      CHANGE_HOST_RTKBASE=N
   fi
   if [[ $NOW_HOSTS != $NOW_HOST ]]
   then
       CHANGE_HOST_NOW=Y
   fi

   #echo 1=${1}
   RESTART_AVAHI=N
   if [[ $CHANGE_HOST_RTKBASE = Y ]]
   then
      echo Set \"$RTKBASE_HOST\" as host
      hostname $RTKBASE_HOST
      echo $RTKBASE_HOST >$HOSTNAME
      sed -i s/127\.0\.1\.1.*/127\.0\.1\.1\ $RTKBASE_HOST/ "$HOSTS"
      ExitCodeCheck $?
      RESTART_AVAHI=Y
   elif [[ $CHANGE_HOST_NOW = Y ]]
   then
      if [[ "${1}" != "0" ]]
      then
         echo Set \"$NOW_HOST\" as host
         echo $NOW_HOST >$HOSTNAME
         sed -i s/127\.0\.1\.1.*/127\.0\.1\.1\ $NOW_HOST/ "$HOSTS"
         ExitCodeCheck $?
         RESTART_AVAHI=Y
      else
         echo WARNING!!! hostname=$NOW_HOST /etc/hostname=$NOW_HOSTNAME /etc/hosts resolve $NOW_HOSTS
      fi
   fi
   if ! ischroot
   then
      if [[ $RESTART_AVAHI = Y ]]
      then
         systemctl is-active --quiet avahi-daemon && sudo systemctl restart avahi-daemon
      fi
   fi
}

unpack_files(){
   if [[ "${FILES_EXTRACT}" != "" ]]
   then
      echo '################################'
      echo 'UNPACK FILES'
      echo '################################'

      # Find __ARCHIVE__ marker, read archive content and decompress it
      ARCHIVE=$(awk '/^__ARCHIVE__/ {print NR + 1; exit 0; }' "${0}")
      # Check if there is some content after __ARCHIVE__ marker (more than 100 lines)
      [[ $(sed -n '/^__ARCHIVE__/,$p' "${0}" | wc -l) -lt 100 ]] && echo "ELT_RTKBase isn't bundled inside ${0}" && exit 1
      #echo tail -n+${ARCHIVE} "${0}" \| tar xpJv --no-same-owner --no-same-permissions  --wildcards -C ${BASEDIR} ${FILES_EXTRACT}
      tail -n+${ARCHIVE} "${0}" | tar xpJv --no-same-owner --no-same-permissions  --wildcards -C ${BASEDIR} ${FILES_EXTRACT} >/dev/null
      ExitCodeCheck $?
   fi
}

stop_rtkbase_services(){
  if ! ischroot; then
     echo '################################'
     echo 'STOP RTKBASE SERVICES'
     echo '################################'
     #echo systemctl daemon-reload
     systemctl daemon-reload
     serviceList="str2str_ntrip_A.service \
                  str2str_ntrip_B.service \
                  str2str_ntrip_C.service \
                  str2str_ntrip_D.service \
                  str2str_ntrip_E.service \
                  str2str_local_ntrip_caster \
                  str2str_rtcm_svr.service \
                  str2str_rtcm_client.service \
                  str2str_rtcm_udp_svr.service \
                  str2str_rtcm_udp_client.service \
                  str2str_rtcm_serial.service \
                  str2str_file.service \
                  rtkbase_raw2nmea.service \
                  str2str_tcp.service \
                  rtkbase_archive.service \
                  rtkbase_archive.timer \
                  modem_check.service \
                  modem_check.timer \
                  rtkbase_gnss_web_proxy.service \
                  ${MODEM_WEB_PROXY_SERVICE} \
                  ${START_SERVICE} \
                  ${CHECK_INTERNET_SERVICE} \
                  ${CHECK_SATELITES_SERVICE} \
                  ${SEPTENTRIO_NAT_SERVICE} \
                  ${DHCP_SERVICE} \
                  ${SYSSERVICE}"
     if [[ "${ONLINE_UPDATE}" != "UPDATE" ]]; then
        serviceList="${serviceList} rtkbase_web.service"
     fi
     #echo serviceList=${serviceList}
     serviceStartList=
     for service_name in ${serviceList}; do
         service_active=$(systemctl is-active "${service_name}")
         if [ "${service_active}" != "inactive" ]; then
            #echo ${service_name} is ${service_active}
            serviceStartList="${service_name} ${serviceStartList}"
            #echo systemctl stop "${service_name}"
            systemctl stop "${service_name}"
            if [ "${service_name}" = "str2str_tcp.service" ]; then
               need_sleep=Y
            fi
         fi
     done
     #echo serviceStartList=${serviceStartList}
     if [ "${need_sleep}" = "Y" ]; then
        #echo sleep 2
        sleep 2
     fi
     killall NmeaConf 2>/dev/null
     killall ntripserver 2>/dev/null
     killall convbin 2>/dev/null
     killall rtkrcv 2>/dev/null
     killall str2str 2>/dev/null
  fi
}

add_rtkbase_user(){
   echo '################################'
   echo 'ADD RTKBASE USER'
   echo '################################'

   HAVEUSER=`cat /etc/passwd | grep -w "${RTKBASE_USER}"`
   #echo HAVEUSER=${HAVEUSER}
   if [[ ${HAVEUSER} == "" ]]
   then
      HAVE_DEB12=`lsb_release -c | grep "bookworm\|trixie"`
      if [[ "${HAVE_DEB12}" != "" ]]; then
         UID990="--firstuid 800 --lastuid 999"
      else
         UID990=
      fi
      #echo adduser --gecos "RTKBase user" ${UID990} --disabled-password --home ${RTKBASE_PATH} --shell /usr/sbin/nologin ${RTKBASE_USER}
      adduser --gecos "RTKBase user" ${UID990} --disabled-password --home ${RTKBASE_PATH} --shell /usr/sbin/nologin ${RTKBASE_USER}
      ExitCodeCheck $?
      # --gecos instead --comment for raspbian 11
   fi

   HAVEUSER=`cat /etc/passwd | grep ${RTKBASE_USER}`
   #echo HAVEUSER=${HAVEUSER}
   if [[ ${HAVEUSER} == "" ]]
   then
      echo Failed to create ${RTKBASE_USER} user
      delete_all_extracted
      exit 1
   fi

   getent group plugdev >/dev/null || groupadd plugdev
   getent group dialout >/dev/null || groupadd dialout
   getent group gpio >/dev/null || groupadd gpio
   usermod -a -G plugdev,dialout,gpio ${RTKBASE_USER}
   ExitCodeCheck $?

   RTKBASE_SUDOER=/etc/sudoers.d/${RTKBASE_USER}
   #echo RTKBASE_SUDOER=${RTKBASE_SUDOER}
   if [[ ! -f "${RTKBASE_SUDOER}" ]]
   then
      #echo echo "rtkbase ALL=NOPASSWD: ALL" \> ${RTKBASE_SUDOER}
      echo "rtkbase ALL=NOPASSWD: ALL" > ${RTKBASE_SUDOER}
   fi

   if [[ ! -d "${RTKBASE_PATH}" ]]
   then
      #echo mkdir ${RTKBASE_PATH}
      mkdir ${RTKBASE_PATH}
      ExitCodeCheck $?
   fi

   #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_PATH}
   chown ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_PATH}
   ExitCodeCheck $?
   #echo chmod 755 ${RTKBASE_PATH}
   chmod 755 ${RTKBASE_PATH}
   ExitCodeCheck $?

   if [[ ! -d "${RTKBASE_UPDATE}" ]]
   then
      #echo mkdir ${RTKBASE_UPDATE}
      mkdir ${RTKBASE_UPDATE}
      ExitCodeCheck $?
   fi

   if [[ -d "${RTKBASE_GIT}" ]]
   then
      #echo chown -R ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_GIT}
      chown -R ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_GIT}
      ExitCodeCheck $?
   fi

   echo ${NEW_VERSION} >${RTKBASE_PATH}/${VERSION_FILE}
}

doPatch(){
  patch -f ${1} ${2}
  ExitCodeCheck $?
}

install_rtklib() {
    echo '################################'
    echo 'INSTALLING RTKLIB'
    echo '################################'
    #echo mv ${BASEDIR}/${NMEACONF} ${LOCAL_BIN}
    mv ${BASEDIR}/${NMEACONF} ${LOCAL_BIN}
    ExitCodeCheck $?
    #echo chmod 711 ${LOCAL_BIN}/${NMEACONF}
    chmod 711 ${LOCAL_BIN}/${NMEACONF}
    ExitCodeCheck $?

    platform=$(uname -m)
    RTKLIB_DIR=${BASEDIR}/${RTKLIB}/${platform}
    if [[ -d ${RTKLIB_DIR} ]] && lsb_release -c | grep -q 'bookworm\|trixie'; then
       echo RtkLib copyed from ${RTKLIB_DIR}
       #echo chmod 711 ${RTKLIB_DIR}/*
       chmod 711 ${RTKLIB_DIR}/*
       ExitCodeCheck $?
       #echo mv ${RTKLIB_DIR}/* ${LOCAL_BIN}
       mv ${RTKLIB_DIR}/* ${LOCAL_BIN}
       ExitCodeCheck $?
    else
       echo RtkLib will be compiled from original and patches
       echo Get Rtklib 2.4.3 b34L release and unpack it
       sudo -u "${RTKBASE_USER}" wget -qO - https://github.com/rtklibexplorer/RTKLIB/archive/refs/tags/b34L.tar.gz | tar -xvz >/dev/null
       ExitCodeCheck $?
       #Install Rtklib app
       RTKLIB_CURDIR=`pwd`
       RTKLIB_GIT=${RTKLIB_CURDIR}/RTKLIB-b34L
       RTKLIB_PATCH=${BASEDIR}/${RTKLIB}
       doPatch ${RTKLIB_GIT}/src/stream.c ${RTKLIB_PATCH}/stream.patch
       doPatch ${RTKLIB_GIT}/src/streamsvr.c ${RTKLIB_PATCH}/streamsvr.patch
       doPatch ${RTKLIB_GIT}/src/rinex.c ${RTKLIB_PATCH}/rinex.patch
       doPatch ${RTKLIB_GIT}/src/rtkpos.c ${RTKLIB_PATCH}/rtkpos.patch
       doPatch ${RTKLIB_GIT}/src/ppp.c ${RTKLIB_PATCH}/ppp.patch
       doPatch ${RTKLIB_GIT}/src/rcv/septentrio.c ${RTKLIB_PATCH}/septentrio.patch
       doPatch ${RTKLIB_GIT}/src/rcv/unicore.c ${RTKLIB_PATCH}/unicore.patch
       doPatch ${RTKLIB_GIT}/app/consapp/str2str/str2str.c ${RTKLIB_PATCH}/str2str.patch
       doPatch ${RTKLIB_GIT}/app/consapp/str2str/gcc/makefile ${RTKLIB_PATCH}/str2str_makefile.patch
       doPatch ${RTKLIB_GIT}/app/consapp/convbin/gcc/makefile ${RTKLIB_PATCH}/convbin_makefile.patch
       doPatch ${RTKLIB_GIT}/app/consapp/rtkrcv/gcc/makefile ${RTKLIB_PATCH}/rtkrcv_makefile.patch
       #TODO add correct CTARGET in makefile?
       echo Compile and install Rtklib
       make -s --directory=${RTKLIB_GIT}/app/consapp/str2str/gcc
       ExitCodeCheck $?
       make -s --directory=${RTKLIB_GIT}/app/consapp/str2str/gcc install
       ExitCodeCheck $?
       make -s --directory=${RTKLIB_GIT}/app/consapp/rtkrcv/gcc
       ExitCodeCheck $?
       make -s --directory=${RTKLIB_GIT}/app/consapp/rtkrcv/gcc install
       ExitCodeCheck $?
       make -s --directory=${RTKLIB_GIT}/app/consapp/convbin/gcc
       ExitCodeCheck $?
       make -s --directory=${RTKLIB_GIT}/app/consapp/convbin/gcc install
       ExitCodeCheck $?
       #deleting RTKLIB
       rm -rf ${RTKLIB_GIT}

       echo Get ntripserver release and unpack it
       sudo -u "${RTKBASE_USER}" wget -qO - https://github.com/GNSSOEM/ntripserver/archive/refs/heads/main.tar.gz | tar -xvz >/dev/null
       ExitCodeCheck $?
       #Install ntripserver app
       NTRIPSERVER_CURDIR=`pwd`
       NTRIPSERVER_GIT=${NTRIPSERVER_CURDIR}/ntripserver-main
       echo Compile and install ntripserver
       make -s --directory=${NTRIPSERVER_GIT} install
       ExitCodeCheck $?
       #deleting ntripserver
       rm -rf ${NTRIPSERVER_GIT}
    fi
    #ls -la /usr/local/bin/
    #echo rm -rf ${BASEDIR}/${RTKLIB}
    rm -rf ${BASEDIR}/${RTKLIB}
    ExitCodeCheck $?
}

copy_rtkbase_install_file(){
  echo '################################'
  echo 'COPY RTKBASE INSTALL FILE'
  echo '################################'

  CACHE_PIP=${RTKBASE_PATH}/.cache/pip
  #echo CACHE_PIP=${CACHE_PIP}
  if [[ ! -d ${CACHE_PIP} ]]
  then
     #echo mkdir -p ${CACHE_PIP}
     mkdir -p ${CACHE_PIP}
     ExitCodeCheck $?
  fi
  #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${CACHE_PIP}
  chown ${RTKBASE_USER}:${RTKBASE_USER} ${CACHE_PIP}
  ExitCodeCheck $?

  #echo BASEDIR=${BASEDIR} RTKBASE_PATH=${RTKBASE_PATH}
  if [[ "${BASEDIR}" != "${RTKBASE_PATH}" ]]
  then
     #echo mv ${BASEDIR}/${RTKBASE_INSTALL} ${RTKBASE_PATH}/
     mv ${BASEDIR}/${RTKBASE_INSTALL} ${RTKBASE_PATH}/
     ExitCodeCheck $?
  fi
  #echo chmod +x ${RTKBASE_PATH}/${RTKBASE_INSTALL}
  chmod +x ${RTKBASE_PATH}/${RTKBASE_INSTALL}
  ExitCodeCheck $?
}

copy_script(){
   #echo BASEDIR=${BASEDIR} 2=${2}
   if [[ "${BASEDIR}" != "${2}" ]]; then
      #echo mv ${BASEDIR}/${1} ${2}/
      mv ${BASEDIR}/${1} ${2}/
      ExitCodeCheck $?
   fi
   #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${2}/${1}
   chown ${RTKBASE_USER}:${RTKBASE_USER} ${2}/${1}
   ExitCodeCheck $?
   #echo chmod +x ${2}/${1}
   chmod +x ${2}/${1}
   ExitCodeCheck $?
}

copy_root(){
   #echo BASEDIR=${BASEDIR} 2=${2}
   if [[ "${BASEDIR}" != "${2}" ]]; then
      #echo mv ${BASEDIR}/${1} ${2}/
      mv ${BASEDIR}/${1} ${2}/
      ExitCodeCheck $?
   fi
}

copy_root_script(){
   #echo BASEDIR=${BASEDIR} 2=${2}
   if [[ "${BASEDIR}" != "${2}" ]]; then
      #echo mv ${BASEDIR}/${1} ${2}/
      mv ${BASEDIR}/${1} ${2}/
      ExitCodeCheck $?
   fi
   #echo chmod +x ${2}/${1}
   chmod +x ${2}/${1}
   ExitCodeCheck $?
}

install_rtkbase_system_configure(){
  echo '################################'
  echo 'INSTALL RTKBASE SYSTEM CONFIGURE'
  echo '################################'

  if [[ -f ${RTKBASE_PATH}/${SYSCONGIG_OLD} ]]; then
     #echo rm ${RTKBASE_PATH}/${SYSCONGIG_OLD}
     rm ${RTKBASE_PATH}/${SYSCONGIG_OLD}
     ExitCodeCheck $?
  fi

  if ! ischroot; then
     if systemctl is-enabled --quiet ${SYSSERVICE_OLD} 2>/dev/null; then
        #echo systemctl disable ${SYSSERVICE_OLD}
        systemctl disable ${SYSSERVICE_OLD}
        ExitCodeCheck $?
     fi
  fi
  if [[ -f ${SERVICE_PATH}/${SYSSERVICE_OLD} ]]; then
     #echo rm ${SERVICE_PATH}/${SYSSERVICE_OLD}
     rm ${SERVICE_PATH}/${SYSSERVICE_OLD}
     ExitCodeCheck $?
  fi

  copy_root_script "${START}"                   "${RTKBASE_PATH}"
  copy_root        "${START_SERVICE}"           "${SERVICE_PATH}"
  copy_root_script "${SYSCONGIG}"               "${RTKBASE_PATH}"
  copy_root        "${SYSSERVICE}"              "${SERVICE_PATH}"
  copy_root_script "${NETWORK_EVENT}"           "${NETWORK_DISPATHER_PATH}"
  copy_root_script "${CHECK_INTERNET}"          "${RTKBASE_PATH}"
  copy_root        "${CHECK_INTERNET_SERVICE}"  "${SERVICE_PATH}"
  copy_root_script "${CHECK_SATELITES}"         "${RTKBASE_PATH}"
  copy_root        "${CHECK_SATELITES_SERVICE}" "${SERVICE_PATH}"
  copy_root_script "${DHCP_CONF}"               "${RTKBASE_PATH}"
  copy_root        "${DHCP_SERVICE}"            "${SERVICE_PATH}"
  copy_root_script "${CHECK_SEPTENRIO_NET}"     "${RTKBASE_PATH}"

  if ! ischroot; then
     #echo systemctl daemon-reload
     systemctl daemon-reload
  fi

  #echo systemctl enable ${SYSSERVICE}
  systemctl enable ${START_SERVICE}
  ExitCodeCheck $?

  #echo systemctl enable ${SYSSERVICE}
  systemctl enable ${SYSSERVICE}
  ExitCodeCheck $?

  #echo systemctl enable ${CHECK_INTERNET_SERVICE}
  systemctl enable ${CHECK_INTERNET_SERVICE}
  ExitCodeCheck $?

  #echo systemctl enable ${CHECK_SATELITES_SERVICE}
  systemctl enable ${CHECK_SATELITES_SERVICE}
  ExitCodeCheck $?
}

install_tune_power(){
  echo '################################'
  echo 'INSTALL POWER TUNE'
  echo '################################'

  #echo BASEDIR=${BASEDIR} RTKBASE_PATH=${RTKBASE_PATH}
  if [[ "${BASEDIR}" != "${RTKBASE_PATH}" ]]
  then
     #echo mv ${BASEDIR}/${TUNE_POWER} ${RTKBASE_PATH}/
     mv ${BASEDIR}/${TUNE_POWER} ${RTKBASE_PATH}/
     ExitCodeCheck $?
  fi
  #echo chmod +x ${RTKBASE_PATH}/${TUNE_POWER}
  chmod +x ${RTKBASE_PATH}/${TUNE_POWER}
  ExitCodeCheck $?
}

patch_one(){
   #echo patch -f ${1} ${BASEDIR}/${2}
   patch -f ${1} ${BASEDIR}/${2}
   ExitCodeCheck $?
   if [[ -n "${3}" ]]; then
      chmod ${3} ${1}
      ExitCodeCheck $?
   fi
   rm -f ${BASEDIR}/${2}
   ExitCodeCheck $?
}

patch_rtkbase(){
   echo '################################'
   echo 'PATCH RTKBASE'
   echo '################################'

   #echo mv ${BASEDIR}/${NTRIP_C} ${RTKBASE_UNIT}
   mv ${BASEDIR}/${NTRIP_C} ${RTKBASE_UNIT}
   ExitCodeCheck $?
   #echo mv ${BASEDIR}/${NTRIP_D} ${RTKBASE_UNIT}
   mv ${BASEDIR}/${NTRIP_D} ${RTKBASE_UNIT}
   ExitCodeCheck $?
   #echo mv ${BASEDIR}/${NTRIP_E} ${RTKBASE_UNIT}
   mv ${BASEDIR}/${NTRIP_E} ${RTKBASE_UNIT}
   ExitCodeCheck $?

   for file in ${RTKBASE_UNIT}/str2str*; do
      #echo sudo -u "${RTKBASE_USER}" sed -i s/^LogRateLimitBurst=.*/LogRateLimitBurst=100/ "${file}"
      sudo -u "${RTKBASE_USER}" sed -i s/^LogRateLimitBurst=.*/LogRateLimitBurst=100/ "${file}"
      ExitCodeCheck $?
      #echo sudo -u "${RTKBASE_USER}" sed -i s/^Type=simple.*/Type=forking/ "${file}"
      sudo -u "${RTKBASE_USER}" sed -i s/^Type=simple.*/Type=forking/ "${file}"
      ExitCodeCheck $?
   done

   patch_one ${RTKBASE_UNIT}/str2str_tcp.service      ${STR2STR_TCP_PATCH}
   patch_one ${RTKBASE_UNIT}/str2str_ntrip_A.service  ${STR2STR_NTRIP_A_PATCH}
   patch_one ${RTKBASE_UNIT}/str2str_rtcm_svr.service ${STR2STR_RTCM_SVR_PATCH}
   patch_one ${RTKBASE_UNIT}/str2str_file.service     ${STR2STR_FILE_PATCH}
   patch_one ${RTKBASE_WEB}/server.py                 ${SERVER_PATCH}
   patch_one ${RTKBASE_WEB}/ServiceController.py      ${SERVICE_CONTROLLER_PATCH}
   patch_one ${RTKBASE_WEB}/gnss_rproxy_server.py     ${GNSS_RPROXY_PATCH}
   patch_one ${RTKBASE_WEB}/RTKBaseConfigManager.py   ${RTKBASE_CONFIG_MANAGER_PATCH}
   patch_one ${RTKBASE_WEB}/RtkController.py          ${RTKCONTROLLER_PATCH}
   patch_one ${RTKBASE_WEB}/network_infos.py          ${NETWORK_INFOS_PATCH}
   patch_one ${RTKBASE_WEB}/LogManager.py             ${LOGMANAGER_PATCH}
   patch_one ${RTKBASE_WEB}/static/status.js          ${STATUS_PATCH}
   patch_one ${RTKBASE_WEB}/static/settings.js        ${SETTING_PATCH}
   patch_one ${RTKBASE_WEB}/templates/settings.html   ${SETTING_HTML_PATCH}
   patch_one ${RTKBASE_WEB}/templates/base.html       ${BASE_PATCH}
   patch_one ${RTKBASE_WEB}/rtklib_configs/rtkbase_ppp-static_default.conf ${PPP_CONF_PATCH}
   patch_one ${RTKBASE_TOOLS}/gps/ubx.py              ${UBX_PY_PATCH}
   patch_one ${RTKBASE_TOOLS}/raw2nmea/raw2nmea.sh    ${RAW2NMEA_SH_PATCH}
   patch_one ${RTKBASE_TOOLS}/convbin.sh              ${CONVBIN_SH_PATCH}             755
   patch_one ${RTKBASE_TOOLS}/uninstall.sh            ${UNINSTALL_SH_PATCH}           755
   patch_one ${UDEV_RULES}/91-gnss.rules              ${GNSS_RULES_PATCH}
   patch_one ${OPIZERO_TEMP}                          ${OPIZERO_TEMP_PATCH}           755
   patch_one ${SETTINGS_DEFAULT}                      ${SETTINGS_CONF_PATCH}
   patch_one ${RTKBASE_GIT}/run_cast.sh               ${RUNCAST_PATCH}                755
   patch_one ${RTKBASE_GIT}/archive_and_clean.sh      ${ARCHIVE_AND_CLEAN_PATCH}      755
   patch_one ${RTKBASE_GIT}/check_timesync.sh         ${CHECK_TIMESYNC_PATCH}         755
   sync
   ExitCodeCheck $?
}

rtkbase_install(){
   #echo ${RTKBASE_PATH}/${RTKBASE_INSTALL} -u ${RTKBASE_USER} -j -d
   ${RTKBASE_PATH}/${RTKBASE_INSTALL} -u ${RTKBASE_USER} -j -d 2>&1
   ExitCodeCheck $?
   if [ $lastcode != 0 ]
   then
      echo BUG: ${RTKBASE_INSTALL} -j -d finished with exitcode = $lastcode
      #ls -la ${RTKBASE_PATH}/${RTKBASE_INSTALL}
   fi

   patch_rtkbase

   #echo ${RTKBASE_PATH}/${RTKBASE_INSTALL} -u ${RTKBASE_USER} -t -g
   ${RTKBASE_PATH}/${RTKBASE_INSTALL} -u ${RTKBASE_USER} -t -g -z 2>&1
   ExitCodeCheck $?
   if [ $lastcode != 0 ]
   then
      echo BUG: ${RTKBASE_INSTALL} -t -g -z finished with exitcode = $lastcode
      #ls -la ${RTKBASE_PATH}/${RTKBASE_INSTALL}
   fi

   #echo rm -f ${RTKBASE_PATH}/${RTKBASE_INSTALL}
   rm -f ${RTKBASE_PATH}/${RTKBASE_INSTALL}
   #echo chown -R ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_GIT}
   #chown -R ${RTKBASE_USER}:${RTKBASE_USER} ${RTKBASE_GIT}
   #ExitCodeCheck $?
}

restart_rtkbase_if_started(){
   if [[ "${ONLINE_UPDATE}" != "UPDATE" ]]; then
      if ! ischroot; then
         if systemctl is-active --quiet rtkbase_web.service; then
            #echo systemctl daemon-reload
            systemctl daemon-reload
            ExitCodeCheck $?
            #echo sudo systemctl restart rtkbase_web.service
            sudo systemctl restart rtkbase_web.service
            ExitCodeCheck $?
         fi
      fi
   fi
}

rename_net_device(){
   OLD_DEVICE_ETH="${1}"
   NEW_DEVICE_ETH="${2}"
   if systemctl is-enabled --quiet NetworkManager.service 2>/dev/null; then
      UUID=`nmcli --fields UUID,DEVICE con show | grep "${OLD_DEVICE_ETH}" | awk -F ' ' '{print $1}'`
      if [[ "${UUID}" != "" ]]; then
         #echo nmcli connection delete uuid "${UUID}"
         nmcli connection delete uuid "${UUID}"
         ExitCodeCheck $?
      fi
   fi
   #echo ip link set ${OLD_DEVICE_ETH} down
   ip link set ${OLD_DEVICE_ETH} down
   ExitCodeCheck $?
   #echo ip link set ${OLD_DEVICE_ETH} name ${NEW_DEVICE_ETH}
   ip link set ${OLD_DEVICE_ETH} name ${NEW_DEVICE_ETH}
   ExitCodeCheck $?
   #echo ip link set ${NEW_DEVICE_ETH} up
   ip link set ${NEW_DEVICE_ETH} up
   ExitCodeCheck $?
   if systemctl is-enabled --quiet NetworkManager.service 2>/dev/null; then
      #echo nmcli device up ${NEW_DEVICE_ETH}
      nmcli device up ${NEW_DEVICE_ETH}
      ExitCodeCheck $?
   fi
   #echo exitcode=$exitcode
}

configure_for_septentrio(){
   if [[ ! -f ${LINK_RULES}/${SEPTENTRIO_LINK} ]]; then
      NEW_MOSAIC_ETH=septentrio
      OLD_MOSAIC_ETH=$(ip route | grep 192.168.3.0 | awk -F ' ' '{print $3}')
      HAVE_MOSAIC=`find -P /dev/serial/by-id -name "*Septentrio*" 2>/dev/null`
      HAVE_USBETH=$(lsusb -t | grep "If 0, Class=Communications, Driver=rndis_host, 480M")
      #echo OLD_MOSAIC_ETH=${OLD_MOSAIC_ETH} NEW_MOSAIC_ETH=${NEW_MOSAIC_ETH} HAVE_MOSAI=${HAVE_MOSAIC}
      if [[ "${HAVE_MOSAIC}" != "" ]] && [[ "${HAVE_USBETH}" != "" ]] && [[ "${OLD_MOSAIC_ETH}" != "" ]] && [[ "${OLD_MOSAIC_ETH}" != "${NEW_MOSAIC_ETH}" ]]; then
         echo '################################'
         echo 'CONFIGURE USB-ETH FOR SEPTENTRIO'
         echo '################################'
         rename_net_device "${OLD_MOSAIC_ETH}" "${NEW_MOSAIC_ETH}"
      fi
   fi
}

configure_for_mobile(){
   if [[ ! -f ${LINK_RULES}/${MOBILE_LINK} ]]; then
      NEW_MOBILE_ETH=mobile
      for productpath in $(find /sys/bus/usb/devices/usb*/ -name product); do
          product=`cat "${productpath}"`
          if [[ "${product}" == "Mobile" ]]; then
             syspath=$(dirname "${productpath}")
             netpath=`find "${syspath}" -name net -type d | head -n 1`
             ethpath=`find "${netpath}" -name eth* -type d | head -n 1`
             OLD_MOBILE_ETH=$(basename "${ethpath}")
             #echo ethpath="${ethpath}" OLD_MOBILE_ETH=${OLD_MOBILE_ETH}
             break
          fi
      done
      #echo OLD_MOBILE_ETH=${OLD_MOBILE_ETH} NEW_MOBILE_ETH=${NEW_MOBILE_ETH}
      if [[ "${OLD_MOBILE_ETH}" != "" ]] && [[ "${OLD_MOBILE_ETH}" != "${NEW_MOBILE_ETH}" ]]; then
         echo '################################'
         echo 'CONFIGURE USB-ETH FOR MOBILE'
         echo '################################'
         rename_net_device "${OLD_MOBILE_ETH}" "${NEW_MOBILE_ETH}"
      fi
   fi
}

copy_file(){
   #echo BASEDIR=${BASEDIR} 2=${2}
   if [[ "${BASEDIR}" != "${2}" ]]; then
      #echo mv ${BASEDIR}/${1} ${2}/
      mv ${BASEDIR}/${1} ${2}/
      ExitCodeCheck $?
   fi
   #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${2}/${1}
   chown ${RTKBASE_USER}:${RTKBASE_USER} ${2}/${1}
   ExitCodeCheck $?
}

configure_for_unicore(){
   echo '################################'
   echo 'CONFIGURE FOR UNICORE'
   echo '################################'

   copy_script "${SET_BASE_POS}" "${RTKBASE_GIT}"
   copy_script "${RTCM3LED}" "${RTKBASE_PATH}"
   copy_script "${UNICORE_CONFIGURE}" "${RTKBASE_TOOLS}"
   copy_script "${TAILSCALE_GET_HREF}" "${RTKBASE_TOOLS}"
   copy_script "${SYSTEM_UPGRADE}" "${RTKBASE_TOOLS}"
   copy_script "${EXEC_UPDATE}" "${RTKBASE_TOOLS}"
   copy_script "${ONOFF_ELT0x33}" "${RTKBASE_TOOLS}"
   copy_script "${REBOOT_SH}" "${RTKBASE_TOOLS}"
   copy_script "${RESET_RECEIVER}" "${RTKBASE_TOOLS}"
   copy_script "${NTRIP_LED}" "${RTKBASE_TOOLS}"
   copy_script "${CREATE_ARCHIVE}" "${RTKBASE_TOOLS}"

   copy_file "${CONF980}" "${RTKBASE_RECV}"
   copy_file "${CONF982}" "${RTKBASE_RECV}"
   copy_file "${CONFBYNAV}" "${RTKBASE_RECV}"
   copy_file "${CONFX5RTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONF415RTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONFH415RTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONF415SBF}" "${RTKBASE_RECV}"
   copy_file "${CONFX5SBF}" "${RTKBASE_RECV}"
   copy_file "${CONFTSBF}" "${RTKBASE_RECV}"
   copy_file "${CONFH1RTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONFH1SBF}" "${RTKBASE_RECV}"
   copy_file "${CONFHRTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONFHSBF}" "${RTKBASE_RECV}"
   copy_file "${CONFG5RTCM3}" "${RTKBASE_RECV}"
   copy_file "${CONFG5SBF}" "${RTKBASE_RECV}"
   copy_file "${TESTSEPTENTRIO}" "${RTKBASE_RECV}"
   copy_file "${CONFX20P}" "${RTKBASE_RECV}"
   copy_file "${CFGX20P}" "${RTKBASE_RECV}"
   copy_file "${CONFF9P}" "${RTKBASE_RECV}"
   copy_file "${CFGF9P}" "${RTKBASE_RECV}"

   copy_file "${WIFI_CONF_DEFAULT}" "${RTKBASE_GIT}"

   copy_file "${FAVICON}" "${WEB_IMAGES}"
   copy_root "${WIFI_MANAGER}" "${RTKBASE_WEB}"
   copy_root "${BOOTSTRAP_SELECT_CSS}" "${WEB_LIB}"
   copy_root "${BOOTSTRAP_SELECT_JS}" "${WEB_LIB}"
   copy_root "${CONBOBOX_CSS}" "${WEB_LIB}"
   copy_root "${CONBOBOX_JS}" "${WEB_LIB}"

   copy_root_script "${SEPTENTRIO_NAT}" "${RTKBASE_GIT}"
   copy_root_script "${START_ELT0x33}" "${RTKBASE_PATH}"
   copy_root_script "${PBC}" "${RTKBASE_PATH}"

   copy_root "${SEPTENTRIO_NAT_SERVICE}" "${SERVICE_PATH}"
   copy_root "${MODEM_WEB_PROXY_SERVICE}" "${SERVICE_PATH}"
   copy_root "${ELT0x33_RULES}" "${UDEV_RULES}"
   copy_root "${SEPTENTRIO_LINK}" "${LINK_RULES}"
   copy_root "${MOBILE_LINK}" "${LINK_RULES}"
   copy_root "${SEPTENTRIO_MODEM}" "${MODEM_RULES}"
   copy_root "${CYPRESS_MODEM}" "${MODEM_RULES}"

   #echo mkdir -p ${NETWORK_CONF}
   mkdir -p ${NETWORK_CONF}
   ExitCodeCheck $?
   copy_root "${AUTOCONNECT_CONF}" "${NETWORK_CONF}"
   copy_root "${GLOBAL_DNS_CONF}" "${NETWORK_CONF}"

   NETWORK_MANAGER_VERSION=$(NetworkManager --version)
   NETWORK_MANAGER_VERSION=${NETWORK_MANAGER_VERSION//./}
   #echo NETWORK_MANAGER_VERSION=${NETWORK_MANAGER_VERSION}
   if [[ "${NETWORK_MANAGER_VERSION}" < 1520 ]]; then
      #echo sed -i '/^resolve-mode=/d' "${NETWORK_CONF}/${GLOBAL_DNS_CONF}"
      sed -i '/^resolve-mode=/d' "${NETWORK_CONF}/${GLOBAL_DNS_CONF}"
      ExitCodeCheck $?
   fi

   if ! ischroot; then
      #echo udevadm control --reload && udevadm trigger
      udevadm control --reload && udevadm trigger
      if systemctl is-enabled --quiet NetworkManager.service 2>/dev/null; then
         #echo nmcli general reload
         nmcli general reload
         ExitCodeCheck $?
      fi
   fi

   restart_rtkbase_if_started
}

configure_settings(){
   if [ -f ${SETTINGS_SAVE} ]; then
      echo '################################'
      echo 'RESTORE SETTINGS'
      echo '################################'
   else
      echo '################################'
      echo 'CONFIGURE SETTINGS'
      echo '################################'
   fi

   rtcm_msg="1005(10),1033(10),1077,1087,1097,1107,1117,1127,1137,1230(30)"
   rtcm_msg_onocoy="1005(30),1033(30),1077,1087,1097,1107,1117,1127,1137,1230(30)"
   rtcm_msg_rtkgo="1005(10),1077,1087,1097,1107,1117,1127,1137,1230(30)"

   sed="sudo -u ${RTKBASE_USER} sed -i"
   #echo sed=${sed}

   POINTED_VERSION=`echo ${NEW_VERSION} | sed 's/^\(.\)\(.\)\(.\)/\1.\2.\3/'`
   #echo POINTED_VERSION=${POINTED_VERSION}
   ${sed} s/^elt_version=.*/elt_version=${POINTED_VERSION}/ "${SETTINGS_DEFAULT}"

   if [ -f ${SETTINGS_SAVE} ]; then
      #echo sudo -u "${RTKBASE_USER}" mv ${SETTINGS_SAVE} ${SETTINGS_NOW}
      sudo -u "${RTKBASE_USER}" mv ${SETTINGS_SAVE} ${SETTINGS_NOW}
      ExitCodeCheck $?

      if [[ ${OLD_VERSION} < 172 ]]; then
         source <( grep -v '^#' "${SETTINGS_NOW}" | grep 'rtcm_msg_a=' )
         #echo rtcm_msg_a=${rtcm_msg_a}
         if [[ "${rtcm_msg_a}" == "${rtcm_msg}" ]]; then
            echo correct \"rtcm_msg_a\" field for version below 172
            ${sed} s/^rtcm_msg_a=.*/rtcm_msg_a=\'${rtcm_msg_onocoy}\'/ "${SETTINGS_NOW}"
         fi
      fi

      source <( grep -v '^#' "${SETTINGS_DEFAULT}" | grep 'version=' )
      #echo version=${version} VERSION_FILE=${VERSION_FILE}
      ${sed} s/^version=.*/version=${version}/ "${SETTINGS_NOW}"

      #echo if grep -q \"^elt_version=\" \"${SETTINGS_NOW}\"\; then
      if grep -q "^elt_version=" "${SETTINGS_NOW}"; then
         #echo ${sed} \"s/^elt_version=.*/elt_version=${NEW_VERSION}/\" \"${SETTINGS_NOW}\"
         ${sed} "s/^elt_version=.*/elt_version=${POINTED_VERSION}/" "${SETTINGS_NOW}"
      else
         echo insert elt_version into ${SETTINGS_NOW}
         #echo ${sed} "\"/^version=/a # ELT Version\\nelt_version=${NEW_VERSION}\"" \"${SETTINGS_NOW}\"
         ${sed} "/^version=/a # ELT Version\nelt_version=${POINTED_VERSION}" "${SETTINGS_NOW}"
      fi

      #echo if ! grep -q \"^cast2=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^cast2=" "${SETTINGS_NOW}"; then
         echo insert cast2 into ${SETTINGS_NOW}
         #echo ${sed} "\"/^cast=/a cast2=/usr/local/bin/ntripserver\"" \"${SETTINGS_NOW}\"
         ${sed} "/^cast=/a cast2=/usr/local/bin/ntripserver" "${SETTINGS_NOW}"
      fi

      #echo if ! grep -q \"^svr_mode_a=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^svr_mode_a=" "${SETTINGS_NOW}"; then
         echo insert svr_mode_a and svr_login_a into ${SETTINGS_NOW}
         #echo ${sed} "\"/^svr_port_a=/a #ntrip A caster mode]\\nsvr_mode_a=\'0\'\\n#ntrip A caster login\\nsvr_login_a=\'\'\"" \"${SETTINGS_NOW}\"
         ${sed} "/^svr_port_a=/a #ntrip A caster mode\nsvr_mode_a=\'0\'\n#ntrip A caster login\nsvr_login_a=\'\'" "${SETTINGS_NOW}"
         source <( grep -v '^#' "${SETTINGS_NOW}" | grep 'svr_addr_a=' )
         #echo svr_addr_a=${svr_addr_a}
         if [[ "${svr_addr_a}" == "servers.onocoy.com" ]]; then
            source <( grep -v '^#' "${SETTINGS_NOW}" | grep 'mnt_name_a=' )
            echo replace svr_login_a as mnt_name_a for ${mnt_name_a}
            ${sed} s/^svr_login_a=.*/svr_login_a=${mnt_name_a}/ "${SETTINGS_NOW}"
            ${sed} s/^mnt_name_a=.*/mnt_name_a=/ "${SETTINGS_NOW}"
         fi
      fi

      #echo if ! grep -q \"^svr_mode_b=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^svr_mode_b=" "${SETTINGS_NOW}"; then
         echo insert svr_mode_b and svr_login_b into ${SETTINGS_NOW}
         #echo ${sed} "\"/^svr_port_b=/a #ntrip B caster mode]\\nsvr_mode_b=\'0\'\\n#ntrip B caster login\\nsvr_login_b=\'\'\"" \"${SETTINGS_NOW}\"
         ${sed} "/^svr_port_b=/a #ntrip B caster mode\nsvr_mode_b=\'0\'\n#ntrip B caster login\nsvr_login_b=\'\'" "${SETTINGS_NOW}"
         source <( grep -v '^#' "${SETTINGS_NOW}" | grep 'svr_addr_b=' )
         #echo svr_addr_b=${svr_addr_b}
         if [[ "${svr_addr_b}" == "servers.onocoy.com" ]]; then
            source <( grep -v '^#' "${SETTINGS_NOW}" | grep 'mnt_name_b=' )
            echo replace svr_login_b as mnt_name_b for ${mnt_name_b}
            ${sed} s/^svr_login_b=.*/svr_login_b=${mnt_name_b}/ "${SETTINGS_NOW}"
            ${sed} s/^mnt_name_b=.*/mnt_name_b=/ "${SETTINGS_NOW}"
         fi
      fi

      #echo if ! grep -q \"^\[ntrip_E\]=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^\[ntrip_E\]" "${SETTINGS_NOW}"; then
         echo insert [ntrip_E] into ${SETTINGS_NOW}
         ${sed} "/^ntrip_b_receiver_options=/a \ \n[ntrip_E]\n\n# NTRIP E caster options\n\n#ntrip E caster url\nsvr_addr_e=\'crtk\.net\'\n#ntrip E caster port\nsvr_port_e=\'2101\'\n#ntrip E caster mode\nsvr_mode_e=\'2\'\n#ntrip E caster login\nsvr_login_e=\'centipede\'\n#ntrip E caster password\nsvr_pwd_e=\'centipede\'\n#Mount name\nmnt_name_e=\'\'\nrtcm_msg_e=\'${rtcm_msg}\'\n#Receiver dependent options\nntrip_e_receiver_options=\'\'" "${SETTINGS_NOW}"
      fi

      #echo if ! grep -q \"^\[ntrip_D\]=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^\[ntrip_D\]" "${SETTINGS_NOW}"; then
         echo insert [ntrip_D] into ${SETTINGS_NOW}
         ${sed} "/^ntrip_b_receiver_options=/a \ \n[ntrip_D]\n\n# NTRIP D caster options\n\n#ntrip D caster url\nsvr_addr_d=\'caster\.emlid\.com\'\n#ntrip D caster port\nsvr_port_d=\'2101\'\n#ntrip D caster mode\nsvr_mode_d=\'0\'\n#ntrip D caster login\nsvr_login_d=\'\'\n#ntrip D caster password\nsvr_pwd_d=\'\'\n#Mount name\nmnt_name_d=\'\'\nrtcm_msg_d=\'${rtcm_msg}\'\n#Receiver dependent options\nntrip_d_receiver_options=\'\'" "${SETTINGS_NOW}"
      fi

      #echo if ! grep -q \"^\[ntrip_C\]=\" \"${SETTINGS_NOW}\"\; then
      if ! grep -q "^\[ntrip_C\]" "${SETTINGS_NOW}"; then
         echo insert [ntrip_C] into ${SETTINGS_NOW}
         ${sed} "/^ntrip_b_receiver_options=/a \ \n[ntrip_C]\n\n# NTRIP C caster options\n\n#ntrip C caster url\nsvr_addr_c=\'rtk2go\.com\'\n#ntrip C caster port\nsvr_port_c=\'2101\'\n#ntrip C caster mode\nsvr_mode_c=\'0\'\n#ntrip C caster login\nsvr_login_c=\'\'\n#ntrip C caster password\nsvr_pwd_c=\'\'\n#Mount name\nmnt_name_c=\'\'\nrtcm_msg_c=\'${rtcm_msg_rtkgo}\'\n#Receiver dependent options\nntrip_c_receiver_options=\'\'" "${SETTINGS_NOW}"
      fi

      #echo if ! grep -q "^mobile_modem_web_ip=" "${SETTINGS_NOW}"; then
      if ! grep -q "^mobile_modem_web_ip=" "${SETTINGS_NOW}"; then
         echo insert mobile_modem_web_ip and mobile_modem_web_proxy_port into ${SETTINGS_NOW}
         #echo ${sed} "/^gnss_rcv_web_proxy_port=/a #ip address of the integrated modem web service (ie on E3372-325)\nmobile_modem_web_ip=192.168.8.1\n#port number for the Flask proxy app used to display the modem web service\nmobile_modem_web_proxy_port=7070" "${SETTINGS_NOW}"
         ${sed} "/^gnss_rcv_web_proxy_port=/a #ip address of the integrated modem web service (ie on E3372-325)\nmobile_modem_web_ip=192.168.8.1\n#port number for the Flask proxy app used to display the modem web service\nmobile_modem_web_proxy_port=7070" "${SETTINGS_NOW}"
         ExitCodeCheck $?
      fi

      #echo if ! grep -q "^receiver_inactivity_timeout=" "${SETTINGS_NOW}"; then
      if ! grep -q "^receiver_inactivity_timeout=" "${SETTINGS_NOW}"; then
         echo insert receiver_inactivity_timeout into ${SETTINGS_NOW}
         #echo ${sed} "/^receiver_carrier=/a #gnss receiver inactivity timeout in seconds\nreceiver_inactivity_timeout=\'60\'" "${SETTINGS_NOW}"
         ${sed} "/^receiver_carrier=/a #gnss receiver inactivity timeout in seconds\nreceiver_inactivity_timeout=\'60\'" "${SETTINGS_NOW}"
         ExitCodeCheck $?
      fi

      #echo if ! grep -q "^receiver_serial_number=" "${SETTINGS_NOW}"; then
      if ! grep -q "^receiver_serial_number=" "${SETTINGS_NOW}"; then
         echo insert receiver_serial_number into ${SETTINGS_NOW}
         #echo ${sed} "/^receiver_carrier=/a #gnss receiver inactivity timeout in seconds\nreceiver_inactivity_timeout=\'60\'" "${SETTINGS_NOW}"
         ${sed} "/^receiver_carrier=/a #gnss receiver serial number\nreceiver_serial_number=\'\'" "${SETTINGS_NOW}"
         ExitCodeCheck $?
         NEED_DETECT=Y
      fi

      #echo if ! grep -q "^marker_name=" "${SETTINGS_NOW}"; then
      if ! grep -q "^marker_name=" "${SETTINGS_NOW}"; then
         echo insert marker_name \& marker number into ${SETTINGS_NOW}
         #echo ${sed} "/^min_free_space=/a #Marker name for RINEX\nmarker_name=\'\'\n#Marker number for RINEX\nmarker_number=\'\'" "${SETTINGS_NOW}"
         ${sed} "/^min_free_space=/a #Marker name for RINEX\nmarker_name=\'\'\n#Marker number for RINEX\nmarker_number=\'\'" "${SETTINGS_NOW}"
         ExitCodeCheck $?
      fi

      #echo if ! grep -q "^rinex_filename=" "${SETTINGS_NOW}"; then
      if ! grep -q "^rinex_filename=" "${SETTINGS_NOW}"; then
         echo insert rinex_filename \& rinex_mode into ${SETTINGS_NOW}
         #echo ${sed} "/^marker_number=/a #RINEX filename mode\nrinex_filename=\'0\'\n#RINEX mode for automatic convertation\nrinex_mode=\''" "${SETTINGS_NOW}"
         ${sed} "/^marker_number=/a #RINEX filename mode\nrinex_filename=\'0\'\n#RINEX mode for automatic convertation\nrinex_mode=\'\'" "${SETTINGS_NOW}"
         ExitCodeCheck $?
      fi

      #echo if ! grep -q "^rinex_filename=" "${SETTINGS_NOW}"; then
      if ! grep -q "^rinex_observer=" "${SETTINGS_NOW}"; then
         echo insert observer name \& agency into ${SETTINGS_NOW}
         #echo ${sed} "/^marker_number=/a #RINEX filename mode\nrinex_filename=\'0\'\n#RINEX mode for automatic convertation\nrinex_mode=\''" "${SETTINGS_NOW}"
         ${sed} "/^rinex_filename/a #observer name and agency\nrinex_observer=\'ELTRtkBase\,ELTRtkBase\'" "${SETTINGS_NOW}"
         ExitCodeCheck $?
      fi


   else
      #echo cp ${SETTINGS_DEFAULT} ${SETTINGS_NOW}
      cp ${SETTINGS_DEFAULT} ${SETTINGS_NOW}
      ExitCodeCheck $?

      #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${SETTINGS_NOW}
      chown ${RTKBASE_USER}:${RTKBASE_USER} ${SETTINGS_NOW}
      ExitCodeCheck $?
   fi

   if [ ! -f ${WIFI_CONF} ]; then
      #echo cp ${RTKBASE_GIT}/${WIFI_CONF_DEFAULT} ${WIFI_CONF}
      cp ${RTKBASE_GIT}/${WIFI_CONF_DEFAULT} ${WIFI_CONF}
      ExitCodeCheck $?
   fi

   HAVE_PI4=`cat /proc/cpuinfo | grep Model | grep "Pi 4"`
   #echo HAVE_PI4=${HAVE_PI4}
   if [[ -n "${HAVE_PI4}" ]]; then
      if ! grep -q "^unavailable_channels = 149, 153, 157, 161, 165" ${WIFI_CONF}; then
         if grep -q "^\#*unavailable_channels =" ${WIFI_CONF}; then
            #echo sed -i "s/^\#*unavailable_channels =.*/unavailable_channels = 149, 153, 157, 161, 165/" ${WIFI_CONF}
            sed -i "s/^\#*unavailable_channels =.*/unavailable_channels = 149, 153, 157, 161, 165/" ${WIFI_CONF}
            echo Set unavailable_channels to ${WIFI_CONF}
         else
            echo "unavailable_channels = 149, 153, 157, 161, 165" >> ${WIFI_CONF}
            echo Add unavailable_channels to ${WIFI_CONF}
         fi
      fi
   fi
   if ! grep -q "^ap_default_ip" ${WIFI_CONF}; then
      cat <<"EOF" >>${WIFI_CONF}

# Out-of-the-box settings of the access point, before the operator saves it once.
# They pre-fill the form of a not-yet-created point, and a first Save with the key field
# left untouched uses the default key. A fleet order can put its own address plan and key
# here - one place to change, one set of values for the documentation. Once the point is
# saved, its profile is the truth and these are not consulted again.
ap_default_ip = 192.168.1.1
ap_default_prefix = 24
ap_default_password = 12345678

# Extra journal detail for the Wi-Fi zone (DEBUG lines): the watchdog's periodic
# "alive" heartbeat, channel-follow decisions during a connection attempt, and similar.
# The operation trail itself (connections, the point rising and falling, losses and
# recoveries) is always in the journal regardless of this switch. Applied when the web
# service starts - edit, then restart the service.
debug = false
EOF
      echo Add ap_default_ip to ${WIFI_CONF}
   fi
   #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${WIFI_CONF}
   chown ${RTKBASE_USER}:${RTKBASE_USER} ${WIFI_CONF}
   ExitCodeCheck $?
}

configure_gnss(){
   UP_TIME=`cat /proc/uptime | sed "s/\..*$//"`
   LIMIT_TIME=40
   LEFT_TIME=`expr ${LIMIT_TIME} - ${UP_TIME}`
   #echo UP_TIME=${UP_TIME} LIMIT_TIME=${LIMIT_TIME} LEFT_TIME=${LEFT_TIME}
   if [[ ${LEFT_TIME} -gt 0 ]]; then
      #echo sleep ${LEFT_TIME}
      sleep ${LEFT_TIME}
   fi

   rtkbase_path=${RTKBASE_GIT}
   #echo source "${OPIZERO_TEMP}"
   source "${OPIZERO_TEMP}"
   ExitCodeCheck $?

   HAVE_TTYUSB=`find /dev/ttyUSB* 2>/dev/null`
   HAVE_TTYACM=`find /dev/ttyACM* 2>/dev/null`
   HAVE_TTYAMA=`find /dev/ttyAMA* 2>/dev/null`
   #echo HAVE_TTYUSB=${HAVE_TTYUSB} HAVE_TTYACM=${HAVE_TTYACM} HAVE_TTYAMA=${HAVE_TTYAMA} RECVPORT=${RECVPORT}
   if [[ "${HAVE_TTYUSB}" == "" ]] && [[ "${HAVE_TTYACM}" == "" ]] && [[ "${HAVE_TTYAMA}" == "" ]] && [[ ! -c "${RECVPORT}" ]]; then
      NO_START_MAIN_SERVICE=YES
      echo 'No any ports for GNSS receiver. We can'\''t detect and configure.'
      ExitCodeCheck 1
   else
      if [[ "${UPDATE}" != "Y" ]] || ! have_full || [[ "${NEED_DETECT}" == "Y" ]]; then
         for i in `seq 1 3`; do
            #echo ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -e -s
            ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -e -s 2>&1
            ExitCodeCheck $?
            if [[ $lastcode == 0 ]]; then
               break;
            fi
         done
         if [[ $lastcode != 0 ]]; then
            NO_START_MAIN_SERVICE=YES
         fi
      fi

      if [[ ${OLD_VERSION} < 193 ]] || ! have_full; then
         source <( grep '^com_port=' "${SETTINGS_NOW}" ) #import settings
         if [[ "${com_port}" == "" ]]; then
            NO_START_MAIN_SERVICE=YES
            echo 'GNSS receiver is not specified. We can'\''t configure.'
            if [[ "${ONLINE_UPDATE}" != "UPDATE" ]]; then
               ExitCodeCheck 1
            fi
         else
            for i in `seq 1 3`; do
               #echo ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -c -s
               ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -c -s 2>&1
               ExitCodeCheck $?
               if [[ $lastcode == 0 ]]; then
                  GNSS_CONFIGURED=YES
                  break;
               fi
            done
            if [[ $lastcode != 0 ]]; then
               NO_START_MAIN_SERVICE=YES
            fi
         fi
      fi
   fi

   restart_rtkbase_if_started
}

delete_from_service_list(){
  serviceStartList=${serviceStartList// $1 / }
  serviceStartList=${serviceStartList/#$1 /}
  serviceStartList=${serviceStartList/% $1/}
}

start_rtkbase_services(){
  echo '################################'
  echo 'STARTING SERVICES'
  echo '################################'

  #echo sync
  sync
  ExitCodeCheck $?
  if ! ischroot; then
     #echo systemctl daemon-reload
     systemctl daemon-reload
     ExitCodeCheck $?
  fi

  #echo systemctl start --job-mode=ignore-dependencies "${START_SERVICE}"
  systemctl start --job-mode=ignore-dependencies "${START_SERVICE}"
  ExitCodeCheck $?
  delete_from_service_list ${START_SERVICE}

  #echo systemctl enable --now rtkbase_web.service
  systemctl enable --now rtkbase_web.service
  ExitCodeCheck $?
  delete_from_service_list rtkbase_web.service

  #echo systemctl enable --now rtkbase_archive.timer
  systemctl enable --now rtkbase_archive.timer
  ExitCodeCheck $?
  delete_from_service_list rtkbase_archive.timer

  if grep -qE "^modem_at_port='/[[:alnum:]]+.*'" "${SETTINGS_NOW}"; then
     #echo systemctl enable --now modem_check.timer
     systemctl enable --now modem_check.timer
     ExitCodeCheck $?
  fi
  delete_from_service_list modem_check.timer

  source <( grep '^datadir=' "${SETTINGS_NOW}" ) #import settings
  if [[ ! -d "${datadir}" ]]; then
     #echo mkdir -p "${datadir}"
     mkdir -p "${datadir}"
     ExitCodeCheck $?
  fi
  #echo chown ${RTKBASE_USER}:${RTKBASE_USER} ${datadir}
  chown ${RTKBASE_USER}:${RTKBASE_USER} ${datadir}
  ExitCodeCheck $?
  #echo chmod 2775 ${datadir}
  chmod 2775 ${datadir}
  ExitCodeCheck $?

  #echo systemctl enable --now "${SEPTENTRIO_NAT_SERVICE}"
  systemctl enable --now "${SEPTENTRIO_NAT_SERVICE}"
  ExitCodeCheck $?
  delete_from_service_list ${SEPTENTRIO_NAT_SERVICE}

  source <( grep '^receiver=' "${SETTINGS_NOW}" ) #import settings
  ExitCodeCheck $?
  #echo receiver=${receiver}

  DHCP_enabled=$(systemctl is-enabled "${DHCP_SERVICE}")
  [[ "${DHCP_enabled}" != "disabled" ]] && [[ "${DHCP_enabled}" != "masked" ]] && systemctl disable "${DHCP_SERVICE}"

  GNSS_WEB_PROXY=rtkbase_gnss_web_proxy.service
  RAW2NMEA_SERVICE=rtkbase_raw2nmea.service
  if [[ "${receiver}" =~ Septentrio ]]; then
     if [[ ! "${receiver}" =~ G5 ]]; then
        #echo systemctl start "${DHCP_SERVICE}"
        systemctl start "${DHCP_SERVICE}"
        ExitCodeCheck $?

        #echo systemctl enable --now "${GNSS_WEB_PROXY}"
        systemctl enable --now "${GNSS_WEB_PROXY}"
        ExitCodeCheck $?
     fi

     CHRONY_CONFIG=/etc/chrony/chrony.conf
     if is_ELT07x5; then
        NEED_RESTART_CHRONY=Y
        NEED_RESTART_GPSD=Y
        GPSD_CONFIG=/etc/default/gpsd
        #echo source \<\( grep '^nmea_port=' "${SETTINGS_NOW}" \)
        source <( grep '^nmea_port=' "${SETTINGS_NOW}" )
        ExitCodeCheck $?
        #echo sed -i \"s/^DEVICES=.*/DEVICES=\"tcp:\/\/localhost:${nmea_port} \/dev\/pps0\"/\" ${GPSD_CONFIG}
        sed -i "s/^DEVICES=.*/DEVICES=\"tcp:\/\/localhost:${nmea_port} \/dev\/pps0\"/" ${GPSD_CONFIG}
        ExitCodeCheck $?
        #echo sed -i \'s/^refclock SHM .*/refclock SHM 0 refid GNSS precision 1e-1 offset 0 delay 0.2 noselect/\' ${CHRONY_CONFIG}
        sed -i 's/^refclock SHM .*/refclock SHM 0 refid GNSS precision 1e-1 offset 0 delay 0.2 noselect/' ${CHRONY_CONFIG}
        ExitCodeCheck $?
        #echo sed -i \'s/^.\\?refclock PPS .*/refclock PPS /dev/pps0 refid PPS lock GNSS\' ${CHRONY_CONFIG}
        sed -i 's/^.\?refclock PPS .*/refclock PPS \/dev\/pps0 refid PPS lock GNSS/' ${CHRONY_CONFIG}
        ExitCodeCheck $?
        #echo systemctl enable --now "${RAW2NMEA_SERVICE}"
        systemctl enable --now "${RAW2NMEA_SERVICE}"
        ExitCodeCheck $?
     fi

     HAVE_SEPTENTRIO_ETH=$(nmcli --get-values DEVICE connection show --active | grep -w "septentrio")
     #echo HAVE_SEPTENTRIO_ETH=${HAVE_SEPTENTRIO_ETH}
     if [[ -n "${HAVE_SEPTENTRIO_ETH}" ]]; then
        SEPTENTRIO_IP="192.168.3.1"
        #echo if ! grep -q "${SEPTENTRIO_IP}" "${CHRONY_CONFIG}"\; then
        if ! grep -q "${SEPTENTRIO_IP}" "${CHRONY_CONFIG}"; then
           echo add server ${SEPTENTRIO_IP} into ${CHRONY_CONFIG}
           echo server ${SEPTENTRIO_IP} iburst >>${CHRONY_CONFIG}
           ExitCodeCheck $?
           NEED_RESTART_CHRONY=Y
        fi
     fi

  fi

  delete_from_service_list ${DHCP_SERVICE}
  delete_from_service_list ${GNSS_WEB_PROXY}
  delete_from_service_list ${RAW2NMEA_SERVICE}


  if [[ "${ONLINE_UPDATE}" == "UPDATE" ]]; then
     if ! [[ "${serviceStartList}" =~ "str2str_tcp.service" ]]; then
        NO_START_MAIN_SERVICE=YES
     fi
  fi
  if [[ "${NO_START_MAIN_SERVICE}" != "YES" ]]; then
     main_service_key="--now"
  fi
  #echo ONLINE_UPDATE=${ONLINE_UPDATE} NO_START_MAIN_SERVICE=${NO_START_MAIN_SERVICE} main_service_key=${main_service_key} serviceStartList=${serviceStartList}

  #echo systemctl enable ${main_service_key} str2str_tcp.service
  systemctl enable ${main_service_key} str2str_tcp.service
  ExitCodeCheck $?
  delete_from_service_list str2str_tcp.service
  if [[ "${lastcode}" != "0" ]] ; then
     if [[ "${GNSS_CONFIGURED}" != "YES" ]] ; then
        #echo ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -c -s
        ${RTKBASE_TOOLS}/${UNICORE_CONFIGURE} -u ${RTKBASE_USER} -c -s 2>&1
        ExitCodeCheck $?
        #echo lastcode=$lastcode
     fi
     if [[ "${lastcode}" == "0" ]] ; then
        #echo systemctl enable --now str2str_tcp.service
        systemctl enable --now str2str_tcp.service
        ExitCodeCheck $?
        #echo lastcode=$lastcode
     fi
  fi

  if [[ -n "${NEED_RESTART_GPSD}"  ]] ; then
     #echo systemctl restart gpsd.service
     systemctl restart gpsd.service
     ExitCodeCheck $?
  fi
  if [[ -n "${NEED_RESTART_CHRONY}"  ]] ; then
     #echo systemctl restart chrony.service
     systemctl restart chrony.service
     ExitCodeCheck $?
  fi
  delete_from_service_list gpsd.service
  delete_from_service_list chrony.service
  delete_from_service_list ${MODEM_WEB_PROXY_SERVICE}

  #echo systemctl start "${CHECK_INTERNET_SERVICE}"
  systemctl start "${CHECK_INTERNET_SERVICE}"
  ExitCodeCheck $?
  delete_from_service_list ${CHECK_INTERNET_SERVICE}

  HAVE_ELT0x33=`find -P /dev/serial/by-id -name "*ELT0x33*" 2>/dev/null`
  if [[ "${HAVE_ELT0x33}" != "" ]]; then
     #echo systemctl start "${CHECK_SATELITES_SERVICE}"
     systemctl start "${CHECK_SATELITES_SERVICE}"
     ExitCodeCheck $?
     delete_from_service_list ${CHECK_SATELITES_SERVICE}
  fi

  if [[ -n "${serviceStartList}" ]]; then
     #echo serviceStartList=${serviceStartList}
     for service_name in ${serviceStartList}; do
         service_active=$(systemctl is-active "${service_name}")
         if [[ "${service_active}" != "active" ]] && [[ "${service_active}" != "activating" ]]; then
            #echo ${service_name} is ${service_active}
            #echo systemctl start "${service_name}"
            systemctl start "${service_name}"
         fi
     done
  fi
}

delete_garbage(){
   if [[ "${FILES_DELETE}" != "" ]]
   then
      echo '################################'
      echo 'DELETE GARBAGE'
      echo '################################'

      #echo rm -f ${FILES_DELETE}
      rm -f ${FILES_DELETE}
      #echo \[ $exitcode = 0 \] \&\& have_receiver \&\& echo rm -f ${BASENAME}
   fi
   [ $exitcode = 0 ] && have_receiver && rm -f ${BASENAME}
}

info_open(){
   NOW_HOST=`hostname`
   if [ $exitcode = 0 ]
   then
      echo You can open your browser to http://${NOW_HOST}.local into local network
   else
      echo exitcode = $exitcode Check bugs in this output
   fi
}

info_bug(){
   if [ $exitcode != 0 ]
   then
      echo exitcode = $exitcode Check bugs in this output
   fi
}

HAVE_RECEIVER=0
HAVE_PHASE1=0
HAVE_FULL=0
HAVE_RPI=0
CAN_REBOOT=0

have_receiver(){
   return ${HAVE_RECEIVER}
}
have_phase1(){
   return ${HAVE_PHASE1}
}
have_full(){
   return ${HAVE_FULL}
}
have_rpi(){
   return ${HAVE_RPI}
}
can_reboot(){
   return ${CAN_REBOOT}
}

BASE_EXTRACT="${NMEACONF} ${CONF980} ${CONF982} ${CONFBYNAV} ${UNICORE_CONFIGURE} \
              ${RUNCAST_PATCH} ${SET_BASE_POS} ${SETTINGS_CONF_PATCH} \
              ${RTKBASE_INSTALL} ${SYSCONGIG} ${SYSSERVICE} ${RTKBASE_CONFIG_MANAGER_PATCH} \
              ${SERVER_PATCH} ${STATUS_PATCH} ${TUNE_POWER} ${CONFIG} \
              ${RTKLIB}/* ${SETTING_JS_PATCH} ${BASE_PATCH} ${TESTSEPTENTRIO} \
              ${CONFX5RTCM3} ${SETTING_HTML_PATCH} ${CONF415RTCM3} ${CONF415SBF} \
              ${PPP_CONF_PATCH} ${CONFIG_ORIG} ${TAILSCALE_GET_HREF} \
              ${SYSTEM_UPGRADE} ${EXEC_UPDATE} ${NETWORK_EVENT} \
              ${CHECK_INTERNET} ${CHECK_INTERNET_SERVICE} \
              ${SEPTENTRIO_NAT} ${SEPTENTRIO_NAT_SERVICE} \
              ${DHCP_CONF} ${DHCP_SERVICE} ${NTRIP_C} ${NTRIP_D} ${NTRIP_E} \
              ${FAVICON} ${OPIZERO_TEMP_PATCH} \
              ${ELT0x33_RULES} ${START_ELT0x33} ${ONOFF_ELT0x33} \
              ${STR2STR_RTCM_SVR_PATCH} ${STR2STR_TCP_PATCH} ${NTRIP_LED} \
              ${STR2STR_NTRIP_A_PATCH} ${RTCM3LED} ${CHECK_SATELITES} \
              ${CHECK_SATELITES_SERVICE} ${PBC} ${SEPTENTRIO_LINK} \
              ${SEPTENTRIO_MODEM} ${REBOOT_SH} ${RESET_RECEIVER} \
              ${AUTOCONNECT_CONF} ${MOBILE_LINK} ${GNSS_RPROXY_PATCH} \
              ${MODEM_WEB_PROXY_SERVICE} ${CONFX20P} ${CONFIG_ORIG2} ${UBX_PY_PATCH} \
              ${CFGX20P} ${CONFF9P} ${CFGF9P} ${RTKCONTROLLER_PATCH} ${CONFX5SBF} \
              ${CONFTSBF} ${CONFH1RTCM3} ${CONFH1SBF} ${CONFHRTCM3} ${CONFHSBF} \
              ${RAW2NMEA_SH_PATCH} ${NETWORK_INFOS_PATCH} ${CYPRESS_MODEM} \
              ${LOGMANAGER_PATCH} ${GLOBAL_DNS_CONF} ${SERVICE_CONTROLLER_PATCH} \
              ${CONVBIN_SH_PATCH} ${START} ${START_SERVICE} ${CHECK_SEPTENRIO_NET} \
              ${UNINSTALL_SH_PATCH} ${ARCHIVE_AND_CLEAN_PATCH} ${CREATE_ARCHIVE} \
              ${WIFI_MANAGER} ${BOOTSTRAP_SELECT_CSS} ${BOOTSTRAP_SELECT_JS} \
              ${CONBOBOX_CSS} ${CONBOBOX_JS} ${CHECK_TIMESYNC_PATCH} ${STR2STR_FILE_PATCH} \
              ${GNSS_RULES_PATCH} ${CONFG5RTCM3} ${CONFG5SBF} ${WIFI_CONF_DEFAULT} \
              ${CONFH415RTCM3}"

FILES_EXTRACT="${BASE_EXTRACT} uninstall.sh"
FILES_DELETE="${CONFIG} ${CONFIG_ORIG} ${CONFIG_ORIG2}"

check_phases(){
   if [[ ${1} == "-1" ]]
   then
      HAVE_RECEIVER=1
      HAVE_PHASE1=0
      HAVE_FULL=1
      FILES_EXTRACT="${BASE_EXTRACT}"
   elif [[ ${1} == "-2" ]]
   then
      HAVE_RECEIVER=0
      HAVE_PHASE1=1
      HAVE_FULL=1
      FILES_EXTRACT=
      FILES_DELETE=
   elif [[ ${1} == "-u" ]]
   then
      FILES_EXTRACT="${BASE_EXTRACT}"
   elif [[ ${1} == "-U" ]]
   then
      FILES_EXTRACT="${BASE_EXTRACT}"
      ONLINE_UPDATE=UPDATE
      CAN_REBOOT=1
   elif [[ ${1} == "-s" ]]
   then
      exit 0
   elif [[ ${1} == "-w" ]]
   then
      HAVE_RPI=1
   elif [[ ${1} != "" ]]
   then
      echo Invalid argument \"${1}\"
      exit 1
   fi

   #echo HAVE_RECEIVER=${HAVE_RECEIVER} HAVE_PHASE1=${HAVE_PHASE1} HAVE_FULL=${HAVE_FULL}
   #echo FILES_EXTRACT=${FILES_EXTRACT}
   #echo FILES_DELETE=${FILES_DELETE}
}

have_rpi && check_platform
restart_as_root ${1}
check_phases ${1}
have_phase1 && export LANG=C
unpack_files
have_phase1 && check_version
have_rpi && have_phase1 && check_boot_configiration
have_rpi && have_full && can_reboot && do_reboot
have_phase1 && install_tailscale
have_phase1 && install_additional_utilies
have_rpi && have_receiver && delete_pi_user
have_receiver && change_hostname ${HAVE_FULL}
stop_rtkbase_services
have_phase1 && add_rtkbase_user
have_phase1 && install_rtkbase_system_configure
have_phase1 && install_tune_power
#echo cd ${RTKBASE_PATH}
cd ${RTKBASE_PATH}
have_phase1 && install_rtklib
have_phase1 && copy_rtkbase_install_file
have_phase1 && rtkbase_install
! ischroot && configure_for_septentrio
! ischroot && configure_for_mobile
have_phase1 && configure_for_unicore
have_phase1 && configure_settings
have_receiver && configure_gnss
have_receiver && start_rtkbase_services
#echo cd ${BASEDIR}
cd ${BASEDIR}
delete_garbage
cd ${ORIGDIR}
info_reboot
have_receiver && info_open
have_receiver || info_bug
sync
ExitCodeCheck $?
#echo exit $exitcode
exit $exitcode

__ARCHIVE__
