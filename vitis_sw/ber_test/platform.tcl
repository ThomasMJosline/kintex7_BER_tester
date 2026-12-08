# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\thoma\workspace\ber_test\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\thoma\workspace\ber_test\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {ber_test}\
-hw {D:\Thomas\gtx_ip\base_gtx_comma_align\ber_test_bd\ber_test_bd\design_1_wrapper.xsa}\
-proc {microblaze_0} -os {standalone} -out {C:/Users/thoma/workspace}

platform write
platform generate -domains 
platform active {ber_test}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate -domains 
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform generate
platform clean
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform clean
platform clean
platform generate
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform clean
platform clean
platform active {ber_test}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform generate
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate
platform clean
platform clean
platform generate
platform active {ber_test}
platform config -updatehw {D:/Thomas/gtx_ip/base_gtx_comma_align/ber_test_bd/ber_test_bd/design_1_wrapper.xsa}
platform generate -domains 
platform clean
platform generate
