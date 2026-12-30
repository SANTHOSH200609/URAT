#!/bin/bash
verilator --binary -j 0 -Wall urat_design.v urat_test.v --top urat_receiver_tb --timing --CFLAGS "-std=c++20" --trace

cd obj_dir || {echo "error :notfound";exit 1;}

make -f Vuart_receiver_tb.mk Vuart_receiver_tb || { echo "error:complation failed"; exit 1; }

./Vurat_receiver_tb || {echo "simulation failed";exit 1;}

gktwave urat_receiver_tbb.vcd
