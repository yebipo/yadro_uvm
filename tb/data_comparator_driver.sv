class data_comparator_driver extends uvm_driver #(data_comparator_item);
    `uvm_component_utils(data_comparator_driver)

    virtual data_comparator_if vif;

    function new(string name = "data_comparator_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual data_comparator_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("DRV", "Could not get vif")
            end
    endfunction

    virtual task run_phase(uvm_phase phase);
        vif.inp1_i  <= '0;
        vif.inp2_i  <= '0;
        vif.valid_i <= '0;

        @(posedge vif.rstn);

        forever begin
            seq_item_port.get_next_item(req);
            @(posedge vif.clk);
            vif.inp1_i  <= req.inp1_i;
            vif.inp2_i  <= req.inp2_i;
            vif.valid_i <= req.valid_i;
            seq_item_port.item_done();
        end
    endtask
endclass
