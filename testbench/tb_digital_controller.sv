`timescale 1ns/1ps
module tb_digital_controller;
  logic reset, enable, input_a, input_b, output_y;
  integer passed=0, failed=0, rejected=0;

  digital_controller dut(.reset(reset), .enable(enable),
    .input_a(input_a), .input_b(input_b), .output_y(output_y));

  task automatic test_case(input string id, input integer r,en,a,b,expected);
    begin
      reset=r[0]; enable=en[0]; input_a=a[0]; input_b=b[0]; #10;
      if (output_y === expected[0]) begin
        $display("PASS,%s,expected=%0d,observed=%0d",id,expected,output_y);
        passed=passed+1;
      end else begin
        $display("FAIL,%s,expected=%0d,observed=%0d",id,expected,output_y);
        failed=failed+1;
      end
    end
  endtask

  // Reject invalid values before they reach the 1-bit DUT ports.
  task automatic invalid_case(input string id,input integer a,b);
    begin
      if ((a<0 || a>1) || (b<0 || b>1)) begin
        $display("REJECTED,%s,input outside binary domain",id);
        rejected=rejected+1;
      end else begin
        $display("VALIDATION_ERROR,%s,expected invalid input",id);
        failed=failed+1;
      end
    end
  endtask

  initial begin
    // Waveform generation for EPWave / GTKWave.
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_digital_controller);
    $display("STATUS,CASE,DETAIL");

    // All 16 supplied practice-data cases
    test_case("T01",0,0,0,0,0); test_case("T02",0,0,0,1,0);
    test_case("T03",0,0,1,0,0); test_case("T04",0,0,1,1,0);
    test_case("T05",0,1,0,0,0); test_case("T06",0,1,0,1,0);
    test_case("T07",0,1,1,0,0); test_case("T08",0,1,1,1,1);
    test_case("T09",1,0,0,0,0); test_case("T10",1,0,0,1,0);
    test_case("T11",1,0,1,0,0); test_case("T12",1,0,1,1,0);
    test_case("T13",1,1,0,0,0); test_case("T14",1,1,0,1,0);
    test_case("T15",1,1,1,0,0); test_case("T16",1,1,1,1,0);

    // Three required validation scenarios
    test_case("VAL_NORMAL",0,1,1,1,1);
    invalid_case("VAL_MISSING_INPUT",1,-1);
    invalid_case("VAL_CONSTRAINT_VIOLATION",2,1);

    $display("SUMMARY,passed=%0d,failed=%0d,rejected=%0d",
             passed,failed,rejected);
    $finish;
  end
endmodule
