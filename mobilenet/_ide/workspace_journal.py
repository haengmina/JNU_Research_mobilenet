# 2026-02-14T16:03:56.696841500
import vitis

client = vitis.create_client()
client.set_workspace(path="mobilenet")

platform = client.create_platform_component(name = "mobilenetplatform",hw_design = "$COMPONENT_LOCATION/../mobilenet_zcu104/mobilenet_wrapper.xsa",os = "standalone",cpu = "psu_cortexa53_0",domain_name = "standalone_psu_cortexa53_0")

comp = client.create_app_component(name="mobilenet_app",platform = "$COMPONENT_LOCATION/../mobilenetplatform/export/mobilenetplatform/mobilenetplatform.xpfm",domain = "standalone_psu_cortexa53_0")

comp = client.get_component(name="mobilenet_app")
status = comp.import_files(from_loc="", files=["D:\Lab\scratchpad_mobilenet\mobilenet\vitis_src\mobilenet_bm.cpp", "D:\Lab\scratchpad_mobilenet\mobilenet\vitis_src\ref_kernels.c", "D:\Lab\scratchpad_mobilenet\mobilenet\vitis_src\ref_kernels.h"])

platform = client.get_component(name="mobilenetplatform")
status = platform.build()

status = platform.build()

status = platform.build()

comp = client.get_component(name="mobilenet_app")
comp.build()

domain = platform.get_domain(name="standalone_psu_cortexa53_0")

status = domain.set_lib(lib_name="xilfpga", path="D:\Programs\Vitis\2024.2\data\embeddedsw\lib\sw_services\xilfpga_v6_7")

status = domain.set_lib(lib_name="xilffs", path="D:\Programs\Vitis\2024.2\data\embeddedsw\lib\sw_services\xilffs_v5_3")

status = platform.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

status = platform.build()

status = comp.clean()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = domain.set_config(option = "lib", param = "XILFFS_use_lfn", value = "1", lib_name="xilffs")

status = platform.build()

status = platform.build()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = comp.clean()

status = platform.build()

comp.build()

vitis.dispose()

