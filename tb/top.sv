`include "uvm_macros.svh"
import uvm_pkg::*;

`include "data_comparator_if.sv"
`include "data_comparator_item.sv"
`include "data_comparator_sequence.sv"
`include "data_comparator_driver.sv"
`include "data_comparator_monitor.sv"
`include "data_comparator_scoreboard.sv"
`include "data_comparator_agent.sv"
`include "data_comparator_env.sv"
`include "base_test.sv"

module top;
    logic clk;
    logic rst_n;

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 1'b0;
        #25 rst_n = 1'b1;
    end

    data_comparator_if vif(clk);

    assign vif.rstn = rst_n;

    data_comparator dut (
        .clk     (clk),
        .rstn    (vif.rstn),
        .inp1_i  (vif.inp1_i),
        .inp2_i  (vif.inp2_i),
        .valid_i (vif.valid_i),
        .outp_o  (vif.outp_o),
        .valid_o (vif.valid_o)
    );

    initial begin
        uvm_config_db#(virtual data_comparator_if)::set(null, "*", "vif", vif);
        run_test();
    end
endmodule
