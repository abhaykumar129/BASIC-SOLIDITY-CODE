

// Get funds from users
// withdraw funds 
// Set a minimum funding value in USD


// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;


interface AggregaterV3Interface {

    function decimals() external view returns (uint8);

    function description() external view returns (string memory);
    
    function version() external view returns (uint256);

    function getRoundData(uint256 _roundId)
    external view 
    returns(
        uint80 roundId,
        int256 answer,
        uint256 startedAt,
        uint256 updatedAt,
        uint80 answeredInRound
    );

    }


contract FundMe{

    // uint256 public myValue  = 1;
    
    uint256 public minimumUsd = 5;


    function fund() public payable {
        // Allow users to send $
        // have minimum $ sent 
        // 1.How  do we send ETH TO this contract?

        // myValue = myValue+2;

    // require(msg.value > 1e18,"didn't send enough ETH"); // This will stop the transaction if no minimum amount is sent
        // 1e18 = 1 ETH =1000000000000000000 =1*10**18


        require(msg.value >=minimumUsd,"didn't send enough ETH"); 


        // What id revert
        // Undo any actions that have been done,and send the remaning gas back
    }
  
    // function withdraw() public {}


    function getPrice() public {
        // Address
        // ABI
        
    }

    function getConversionRate() public {}

    function getVersion() public view returns (uint256){
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }
}