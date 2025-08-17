// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

// import {SimpleStorage, SimpleStorage2} from "./SimpleStorage.sol";
import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory {
    SimpleStorage[] public listOfSimpleStorageContracts;
    

    function createSimpleStorageContract() public {
        SimpleStorage simpleStorageContractVariable = new SimpleStorage();
        // SimpleStorage simpleStorage = new SimpleStorage();
        listOfSimpleStorageContracts.push(simpleStorageContractVariable);
    }

    function sfStore(uint256 _simpleStorageIndex,uint256 _newSimpleStorageNumber) public {
        // Address
        // ABI
        // SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).store(_simpleStorageNumber);
        // ye aisa hota hai SimpleStorage(address)
        // SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
        // mySimpleStorage .store[_newSimpleStorageNumber]

        listOfSimpleStorageContracts[_simpleStorageIndex].store(_newSimpleStorageNumber);
       //or // SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).store(_simpleStorageNumber);
        // ye aisa hota hai SimpleStorage(address)
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns (uint256) {
        
        // or return SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).retrieve();
        
       
        return listOfSimpleStorageContracts[_simpleStorageIndex].retrieve();
    //    or
        // SimpleStorage mySimpleStorage =listOfSimpleStorageContracts[_simpleStorageIndex];
        // return mySimpleStorage.retrive();
    }
}
