module dut (input [3:0]a,
        input [3:0]b,
        input m, //0 for addition , 1 for subtraction
        output reg cout,
        output reg [3:0]sum
        );
//intermediate carry wires 


 
wire [3:1]cint;
wire [3:0]x; 
xor(x[0],b[0],m);
xor(x[1],b[1],m);
xor(x[2],b[2],m);
xor(x[3],b[3],m);

        fa FA0(a[0],x[0],m,sum[0],cint[1]);
        fa FA1(a[1],x[1],cint[1],sum[1],cint[2]); 
        fa FA2(a[2],x[2],cint[2],sum[2],cint[3]); 
        fa FA3(a[3],x[3],cint[3],sum[3],cout);


endmodule