
/* 
Create coverage for: 
 
Burst length 
1 beat 
2-4 beats 
5-8 beats 
9-16 beats 
17+ beats 
   
Size 
1 byte 
2 bytes 
4 bytes 
8 bytes 
   
Burst type 
FIXED 
INCR 
WRAP 
 
Then cross burst length, size and burst type.*/ 
 
 
 
class axi_tx; 
   
  typedef enum {FIXED,INCR,WRAP}burst_t; 
    
bit [7:0] AWLEN; 
bit [2:0] AWSIZE; 
burst_t AWBURST; 
   
  covergroup cg_axi_tx; 
     
   
  cp_len :coverpoint AWLEN { 
    bins one = {0};         //beats = awlen+1; 
    bins lower  = {[1:3]}; 
    bins low = {[4:7]}; 
    bins mid = {[8:15]}; 
    bins higher = {[16:$]}; 
  } 
   
  cp_size : coverpoint AWSIZE { 
    bins byt1 = {0};   //bytes = 2^awsize 
    bins byt2 = {1}; 
    bins byt4 = {2}; 
    bins byt8 = {3}; 
  } 
   
  cp_bur :coverpoint AWBURST; 
   
  cr_lensizebur: cross cp_len,cp_size,cp_bur;
     
endgroup

endclass 
