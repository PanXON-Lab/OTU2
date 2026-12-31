
open_project ./build/OTU2_project/OTU2_project.xpr

# 综合
synth_design -top OTU_ports -part xcku5p-ffvb676-1-i

# 实现
opt_design
place_design
route_design

# 生成比特流
write_bitstream -force ./build/my_fpga_project/top.bit

# 保存实现后的工程
save_project
