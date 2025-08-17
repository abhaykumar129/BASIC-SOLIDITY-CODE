// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";


// Why is this a library and not abstract?
// Why not an interface?

library PriceConverter {


    function getPrice() internal view returns(uint256) {
        // address   0x694AA1769357215DE4FAC081bf1f309aDC325306
        // ABI
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
 
        (,int price,,,) = priceFeed.latestRoundData();

        // price of ETH
        // 2000.00000000
        return uint256(price*1e10);
    }
    
    function getConversionRate(uint256 ethAmount) internal view returns (uint256){
       
        uint256 ethPrice = getPrice();
        uint256 ethAmountInUsd = (ethPrice * ethAmount)/1e18; // 2.000*1e10 = 2,000
        return ethAmountInUsd;
    }

    function getVersion() public view returns (uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        return priceFeed.version();
    }
    
}