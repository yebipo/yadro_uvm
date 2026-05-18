class data_comparator_item extends uvm_sequence_item;
    rand logic [9:0] inp1_i;
    rand logic [9:0] inp2_i;
    rand logic       valid_i;
    logic            outp_o;
    logic            valid_o;
    rand logic       force_match;

    `uvm_object_utils_begin(data_comparator_item)
        `uvm_field_int(inp1_i, UVM_ALL_ON)
        `uvm_field_int(inp2_i, UVM_ALL_ON)
        `uvm_field_int(valid_i, UVM_ALL_ON)
        `uvm_field_int(outp_o, UVM_ALL_ON)
        `uvm_field_int(valid_o, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "data_comparator_item");
        super.new(name);
    endfunction

    constraint valid_c {
        valid_i dist {1 := 80, 0 := 20};
    }

    constraint match_c {
        force_match dist {1 := 30, 0 := 70};
        if (force_match == 1) {
            inp1_i == inp2_i;
        }
    }
endclass
