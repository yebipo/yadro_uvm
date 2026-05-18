class data_comparator_agent extends uvm_agent;
    `uvm_component_utils(data_comparator_agent)

    data_comparator_driver    driver;
    data_comparator_monitor   monitor;
    uvm_sequencer #(data_comparator_item) sequencer;
    uvm_analysis_port #(data_comparator_item) agent_ap;

    function new(string name = "data_comparator_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent_ap = new("agent_ap", this);
        monitor = data_comparator_monitor::type_id::create("monitor", this);
        if (get_is_active() == UVM_ACTIVE) begin
            driver = data_comparator_driver::type_id::create("driver", this);
            sequencer = uvm_sequencer#(data_comparator_item)::type_id::create("sequencer", this);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        monitor.item_collected_port.connect(agent_ap);
        if (get_is_active() == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction
endclass
