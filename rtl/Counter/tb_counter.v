// File: counter_tb.v
`timescale 1ns / 1ps // Định nghĩa đơn vị thời gian là 1 nano giây

module counter_tb;
    reg clk;
    reg rst;
    wire [3:0] out;

    // 1. Gọi mạch counter vào để kiểm tra (UUT - Unit Under Test)
    counter uut (
        .clk(clk), 
        .rst(rst), 
        .out(out)
    );

    // 2. Tạo xung nhịp clock ảo lặp đi lặp lại sau mỗi 5ns
    always #5 clk = ~clk;

    // 3. Tiến hành cấp tín hiệu chạy thử
    initial begin
        // Kích hoạt xuất file dạng sóng để GTKWave đọc
        $dumpfile("counter_waveform.vcd"); 
        $dumpvars(0, counter_tb);

        // Trạng thái ban đầu
        clk = 0;
        rst = 1;      // Bật reset mạch ban đầu
        #15 rst = 0;  // Sau 15ns thì tắt reset để mạch bắt đầu đếm
        
        #150 $finish; // Cho mạch chạy thêm 150ns rồi dừng hẳn
    end

endmodule