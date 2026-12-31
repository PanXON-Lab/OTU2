# 工程名称和目录
set proj_name "OTU2_project"
set proj_dir  "./build/${proj_name}"

# 按实际开发板和器件修改
set part "xcku5p-ffvb676-1-i"

# 如已有工程，可选择先删除
# file delete -force $proj_dir

create_project $proj_name $proj_dir -part $part -force

# 添加 RTL 文件
add_files -fileset sources_1 [glob ./rtl/*.v]
add_files -fileset sources_1 [glob ./rtl/*.vhd]

# 添加约束文件
add_files -fileset constrs_1 [glob ./constraints/*.xdc]

# 设置顶层模块
set_property top OTU_ports [current_fileset]

source ./ip/all_ip.tcl

# 可选：设置仿真顶层
# set_property top tb_top [get_filesets sim_1]
# update_compile_order -fileset sim_1

# 保存工程
save_project
