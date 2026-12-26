`timescale 1ns/1ns
module tb_controller;
    reg clk = 0;
    reg reset, enable, input_a, input_b;
    wire q;
    integer passed = 0, failed = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .q(q));

    always #5 clk = ~clk;

    task report(input [8*4:1] id, input expected);
        begin
            if (q === expected) begin
                passed = passed + 1;
                $display("%0s expected=%b observed=%b PASS", id, expected, q);
            end else begin
                failed = failed + 1;
                $display("%0s expected=%b observed=%b FAIL", id, expected, q);
            end
        end
    endtask

    // Drive on the falling edge, sample just after the next rising edge.
    task check(input [8*4:1] id, input r, input e, input a, input b, input expected);
        begin
            @(negedge clk);
            reset = r; enable = e; input_a = a; input_b = b;
            @(posedge clk); #1;
            report(id, expected);
        end
    endtask

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_controller);
        $display("Practice vectors (synthetic)");
        check("T01", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        check("T02", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        check("T03", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        check("T04", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        check("T05", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        check("T06", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        check("T07", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        check("T08", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        check("T09", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        check("T10", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        check("T11", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        check("T12", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        check("T13", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        check("T14", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        check("T15", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        check("T16", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);

        $display("Validation cases (synthetic)");
        check("V01", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);  // normal
        check("V02", 1'b0, 1'b1, 1'b1, 1'bx, 1'bx);  // missing input_b
        check("V03", 1'bx, 1'bx, 1'bx, 1'bx, 1'bx);  // empty input
        check("V04", 1'bz, 1'b1, 1'b1, 1'b1, 1'bx);  // constraint violation: reset not 0/1

        // V05: reset is synchronous, so q must not change before the clock edge
        check("SET", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        @(negedge clk); reset = 1; #1;
        report("V05a", 1'b1);
        @(posedge clk); #1;
        report("V05b", 1'b0);

        $display("TOTAL passed=%0d failed=%0d", passed, failed);
        $finish;
    end
endmodule
