// Get funds from users
// withdraw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {PriceConverter} from "./PriceConverter.sol";

error NotOwner();

contract FundMe {
    using PriceConverter for uint256;

    // uint256 public myValue  = 1;

    uint256 public constant MININUM_USD = 5e18;

    address[] public funders;

    mapping(address funder => uint256 amountFunded) public addressToAmountFunded;

    address public immutable i_owner;

    constructor() {
        i_owner = msg.sender;
    }

    function fund() public payable {
        // Allow users to send $
        // have minimum $ sent
        // 1.How  do we send ETH TO this contract?

        // myValue = myValue+2;

        // require(msg.value > 1e18,"didn't send enough ETH"); // This will stop the transaction if no minimum amount is sent
        // 1e18 = 1 ETH =1000000000000000000 =1*10**18

        //    mesg.value.getConversionRate()
        require(msg.value.getConversionRate() >= MININUM_USD,"didn't send enough ETH");

        funders.push(msg.sender);
        addressToAmountFunded[msg.sender] =addressToAmountFunded[msg.sender] +msg.value;

        // or// addressToAmountFunded[msg.sender] +=msg.value;

        // What id revert
        // Undo any actions that have been done,and send the remaning gas back
    }

    

    modifier onlyOwner() {
        // require(msg.sender ==i_owner,"Sender is not Owner");
        // require(msg.sender ==i_owner,NotOwner());
        // use other method insted of require bcz lot og gas

        if (msg.sender != i_owner) {
            revert NotOwner();
        }
        // this _; means withdraw excute
        _;
    }

    function withdraw() public onlyOwner {
        // require(msg.sender ==owner,"Must be  Owner");

        for (uint256 funderIndex = 0;funderIndex < funders.length;funderIndex++) 
        {
            address funder = funders[funderIndex];

            addressToAmountFunded[funder] = 0;
        }

        // reset the array
        // startoff  at the length of zero
        funders = new address[](0);

        // actually withdraw the funds

        // transfer

        // msg.sender = address
        // payble(msg.sender) = payble address

        // if this will fail return error

        // code
        // payable (msg.sender).transfer(address(this).balance);

        // send
        // if it is fail then return boolean that is why we given require statement
        // if require statment is there then will error will be revert

        //code
        // bool sendSuccess = payable (msg.sender).send(address(this).balance);
        // require(sendSuccess, "send Failed");

        // call
        // call is going to be pne of the first lower level commands that we actually
        // solidity code ,beacuse this call function is actually incredibly powerpul
        // and we can use it to call virtually any function in all Ethereum without
        // having ABI
        // and call is going to look very similer to send

        // .blance("") jo ese likha isme different contarct  ke function ko call kr sakte hai
        // this represtant whole contract

        // call function return two variable callSuccess and datReturned
        // (bool callSuccess,bytes memory dataReturned) = payable (msg.sender).call{value:address(this).balance("")};
        (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");

        require(callSuccess, " Call Failed ");
        // true,        failed

        revert();
    }

    // WHAT Happened if someone send this contract ETH without calling the fund function

    // receive()
    // fallback()

    // Explainer from: https://solidity-by-example.org/fallback/
    // Ether is sent to contract
    //      is msg.data empty?
    //          /   \
    //         yes  no
    //         /     \
    //    receive()?  fallback()
    //     /   \
    //   yes   no
    //  /        \
    //receive()  fallback()

    fallback() external payable {
        fund();
    }

    receive() external payable {
        fund();
    }
}
