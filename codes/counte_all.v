module counte_all #(
    parameter WIDTH = 5
)(
    input wire clk,
    input wire inc,
    output reg [WIDTH-1:0] counter,
    input wire rst_counter
);

    always @(posedge clk or posedge rst_counter) begin
        if (rst_counter)
            counter <= 0;
        else if (inc)
            counter <= counter + 1;
    end
endmodule
