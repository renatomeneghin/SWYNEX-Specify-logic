module SpecificLogic_tb;

    // Module Inputs
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    // Module outputs
    wire output_y;

    // CSV reading list
    integer file;
    integer scan_count;
    integer expected_output;
    integer case_num;

    integer total_tests = 0;
    integer passed_tests = 0;

    integer csv_reset;
    integer csv_enable;
    integer csv_a;
    integer csv_b;

    reg [127:0] case_id;
    reg [1023:0] header;

    // Module Instantiacion
    SpecificLogic dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        // Open CSV
        file = $fopen("practice-data.csv", "r");

        if (file == 0) begin
            $display("Error opening CSV file!");
            $finish;
        end

        // Ignore headings
        scan_count = $fgets(header, file);

        $display("--------------------------------");
        $display("     SPECIFIC LOGIC TEST");
        $display("--------------------------------");

	while (!$feof(file)) begin

	    scan_count = $fscanf(file,
		"T%2d,%d,%d,%d,%d,%d\n",
		case_num,
		csv_reset,
		csv_enable,
		csv_a,
		csv_b,
		expected_output
	    );

	    if (scan_count == 6) begin

		reset   = csv_reset;
		enable  = csv_enable;
		input_a = csv_a;
		input_b = csv_b;

		#10;

		total_tests = total_tests + 1;

		$display(
		    "T%02d | R=%b E=%b A=%b B=%b | Expected=%b Observed=%b",
		    case_num,
		    reset,
		    enable,
		    input_a,
		    input_b,
		    expected_output,
		    output_y
		);
	    end
	end
end
endmodule
