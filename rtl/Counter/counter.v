// File: counter.v
module counter(
    input clk,          // Xung nhịp đồng hồ
    input rst,          // Tín hiệu reset hệ thống
    output reg [3:0] out // Đầu ra mạch đếm 4-bit (từ 0 đến 15)
);

    // Mạch đồng bộ kích hoạt theo cạnh lên của xung clk hoặc rst
    always @(posedge clk or posedge rst) begin
        if (rst) 
            out <= 4'b0000;    // Nếu reset thì đưa mạch đếm về 0
        else 
            out <= out + 1;    // Nếu không thì tăng mạch đếm lên 1 đơn vị
    end

endmodule