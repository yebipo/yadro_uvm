import "DPI-C" context function byte c_compare_data(int inp1, int inp2, byte valid);

class data_comparator_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(data_comparator_scoreboard)

    uvm_analysis_imp #(data_comparator_item, data_comparator_scoreboard) item_collected_export;
    logic expected_outp_q[$];
    logic expected_valid_q[$];

    int match_count = 0;
    int error_count = 0;

    function new(string name = "data_comparator_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        item_collected_export = new("item_collected_export", this);
    endfunction

    virtual function void write(data_comparator_item item);
        logic exp_out;
        exp_out = c_compare_data(item.inp1_i, item.inp2_i, item.valid_i);

        expected_outp_q.push_back(exp_out);
        expected_valid_q.push_back(item.valid_i);

        if (expected_outp_q.size() > 6) begin
            logic sample_outp  = item.outp_o;
            logic sample_valid = item.valid_o;
            logic exp_o        = expected_outp_q.pop_front();
            logic exp_v        = expected_valid_q.pop_front();

            if (sample_valid !== exp_v || (exp_v && (sample_outp !== exp_o))) begin
                `uvm_error("SCB", $sformatf("ОШИБКА! Ожидали valid=%b outp=%b, Получили valid=%b outp=%b", exp_v, exp_o, sample_valid, sample_outp))
                error_count++;
            end else begin
                match_count++;
            end
        end
    endfunction

    virtual function void report_phase(uvm_phase phase);
        `uvm_info("SCB_REPORT", "---------------------------------", UVM_LOW)
        `uvm_info("SCB_REPORT", $sformatf("Успешных сравнений: %0d", match_count), UVM_LOW)
        `uvm_info("SCB_REPORT", $sformatf("Ошибок: %0d", error_count), UVM_LOW)
        if (error_count > 0 || (match_count == 0)) begin
            `uvm_error("SCB_REPORT", "ТЕСТ ПРОВАЛЕН (ИЛИ НЕТ ДАННЫХ)!")
        end
    endfunction
endclass
