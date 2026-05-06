module adc_model (
    input wire adc_clk,         // Sampling clock
    input real analog_in,       // Analog input (modeled as a real number)
    output reg [7:0] adc_data   // 8-bit digital output
);
    always @(posedge adc_clk) begin
        // Convert real input to 8-bit digital output
        adc_data <= $rtoi(analog_in * 255.0);  
    end
endmodule