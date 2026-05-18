class data_comparator_sequence extends uvm_sequence #(data_comparator_item);
    `uvm_object_utils(data_comparator_sequence)

    function new(string name = "data_comparator_sequence");
        super.new(name);
    endfunction

    virtual task body();
        repeat(100) begin
            req = data_comparator_item::type_id::create("req");
            start_item(req);
            if (!req.randomize()) begin
                `uvm_error("SEQ", "Randomization failed!")
            end
            finish_item(req);
        end
        `uvm_info("SEQ", "Отправлено 100 транзакций", UVM_LOW)
    endtask
endclass
