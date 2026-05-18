class data_comparator_monitor extends uvm_monitor;
    `uvm_component_utils(data_comparator_monitor)

    virtual data_comparator_if vif;
    uvm_analysis_port #(data_comparator_item) item_collected_port;

    function new(string name = "data_comparator_monitor", uvm_component parent = null);
        super.new(name, parent);
        item_collected_port = new("item_collected_port", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual data_comparator_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("MON", "Could not get vif")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        data_comparator_item item;
        forever begin
            @(posedge vif.clk);
            if (vif.rstn) begin
                item = data_comparator_item::type_id::create("item");
                item.inp1_i  = vif.inp1_i;
                item.inp2_i  = vif.inp2_i;
                item.valid_i = vif.valid_i;
                item.outp_o  = vif.outp_o;
                item.valid_o = vif.valid_o;
                item_collected_port.write(item);
            end
        end
    endtask
endclass
