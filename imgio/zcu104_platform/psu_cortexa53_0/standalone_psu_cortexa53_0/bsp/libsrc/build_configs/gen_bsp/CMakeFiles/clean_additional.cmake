# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xfpga_config.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilfpga.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilfpga_pcap.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilfpga_pcap_common.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilmailbox.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilmailbox_hwconfig.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilmailbox_ipips.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xilmailbox_ipips_control.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_aes.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_aes_hw.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_aesalginfo.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_config.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_cryptochk.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_rsa.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_rsa_core.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_rsa_hw.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_rsaalginfo.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_sha.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_sha3alginfo.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_sha_hw.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_sss.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_utils.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\include\\xsecure_ver.h"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\lib\\libxilfpga.a"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\lib\\libxilmailbox.a"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\lib\\libxilsecure.a"
  "D:\\Lab\\Project\\FPGA_accel\\workspace\\hm_workspace\\zcu104_platform\\psu_cortexa53_0\\standalone_psu_cortexa53_0\\bsp\\lib\\libxilsecure_plat.a"
  )
endif()
