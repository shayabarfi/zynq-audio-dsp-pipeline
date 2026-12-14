module booth_multiplier #(parameter N = 32)(
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] P
);
    integer i;
    reg signed [N:0] B_ext;
    reg signed [2*N-1:0] partial;
    reg signed [2*N-1:0] A_shifted;
    reg signed [2*N-1:0] sum;
    reg [2:0] group;

    always @(*) begin
        B_ext = {B[N-1], B}; 
        B_ext = {B_ext, 1'b0};
        sum = 0;

        for (i = 0; i < N/2 ; i = i + 1) begin
            group = B_ext[2*i +: 3];
            case (group)
                3'b000, 3'b111: partial = 0;
                3'b001, 3'b010: partial = A;
                3'b011: partial = A <<< 1;
                3'b100: partial = -(A <<< 1);
                3'b101, 3'b110: partial = -A;
                default: partial = 0;
            endcase
            A_shifted = partial <<< (2 * i);
            sum = sum + A_shifted;
        end
        P = sum;
    end
endmodule