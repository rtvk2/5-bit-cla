// testbench for cla5
// a new pair is applied on every falling clock edge; the sum of that pair shows up at the output
// two rising edges later (input register, then output register), so the output is compared with
// the pair applied two falling edges earlier.
// first 8 pairs are the ones used for the waveform in the report, then all 1024 pairs.
`timescale 1ns / 1ps

module cla5_tb;
    reg        clk;
    reg  [4:0] a, b;
    wire [4:0] s;
    wire       cout;

    cla5 uut (.clk(clk), .a(a), .b(b), .s(s), .cout(cout));

    // 100 MHz clock
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // vvp cla_sim +short  stops after the first pairs and writes cla5_short.vcd (for the waveform figure)
    reg brief;
    initial begin
        brief = $test$plusargs("short");
        if (brief) $dumpfile("cla5_short.vcd");
        else       $dumpfile("cla5.vcd");
        $dumpvars(0, cla5_tb);
    end

    integer k;
    integer errors;
    reg [10:0] v;
    reg [5:0]  e0, e1;      // expected results of the last two pairs
    reg [4:0]  xa, xb;

    initial begin
        k = 0; errors = 0;
        a = 0; b = 0; e0 = 0; e1 = 0;
    end

    always @(negedge clk) begin
        // 1. check what is at the output now
        if (k >= 3 && {cout, s} !== e1) begin
            errors = errors + 1;
            if (errors <= 10) $display("%0t ns: pair %0d  got %b  expected %b", $time, k-2, {cout, s}, e1);
        end
        // 2. pick the next pair
        case (k)
            0: begin xa = 5'd0;  xb = 5'd0;  end
            1: begin xa = 5'd1;  xb = 5'd1;  end
            2: begin xa = 5'd15; xb = 5'd1;  end
            3: begin xa = 5'd31; xb = 5'd1;  end
            4: begin xa = 5'd16; xb = 5'd16; end
            5: begin xa = 5'd21; xb = 5'd10; end
            6: begin xa = 5'd31; xb = 5'd31; end
            7: begin xa = 5'd0;  xb = 5'd0;  end
            default: begin
                v  = k - 8;
                xa = v[4:0];
                xb = v[9:5];
            end
        endcase
        // 3. apply it and remember the expected sum
        a  <= xa;
        b  <= xb;
        e1 <= e0;
        e0 <= xa + xb;
        k  <= k + 1;
        if (k == 1040 || (brief && k == 13)) begin
            if (errors != 0) $display("FAIL: %0d wrong results", errors);
            else if (brief)  $display("short run: the first pairs gave the right results");
            else             $display("PASS: all 1024 input pairs gave the right sum and carry out");
            $finish;
        end
    end
endmodule
