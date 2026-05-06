module dac_model (
    input wire dac_clk,        // Update clock
    input wire [7:0] dac_data, // 8-bit digital input
    output real analog_out     // Analog output (real number)
);
    always @(posedge dac_clk) begin
        // Convert 8-bit digital to analog real output
        analog_out <= dac_data / 255.0;  
    end
endmodule