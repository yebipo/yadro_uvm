class base_test extends uvm_test;
    `uvm_component_utils(base_test)

    data_comparator_env env;

    function new(string name = "base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = data_comparator_env::type_id::create("env", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        data_comparator_sequence seq;
        phase.raise_objection(this);
        `uvm_info("TEST", "Запуск генерации транзакций...", UVM_LOW)
        seq = data_comparator_sequence::type_id::create("seq");
        seq.start(env.agent.sequencer);
        `uvm_info("TEST", "Генерация завершена. Снимаем возражение.", UVM_LOW)
        phase.drop_objection(this);
    endtask
endclass
