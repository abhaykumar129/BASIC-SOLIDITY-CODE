

// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

// contract SafeMathTester{

//     uint8 public binumber = 255; //unchecked

//     function add(){
//         binumber  = bignumber+1;

//     }
// }


Contract SafeMathTester{
uint8 public bignumber = 255; //checked

function add(){
    unchecked {bignumber =bignumber+1;}
}


}