// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory {
    SimpleStorage[] public listOfSimpleStorageContracts;

    // address[] public listOfSimpleStorageAddresses;z

    function createSimpleStorageContract() public {
        SimpleStorage newSimpleStorageContract = new SimpleStorage();
        listOfSimpleStorageContracts.push(newSimpleStorageContract);
    }




    function sfStore(uint256 _simpleStorageIndex, uint256 _newSimpleStorageNumber) public {
        // address
        // ABI -APPLICATION Binary Interface
        // SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
        // mySimpleStorage.store(_newSimpleStorageNumber);
        // short code
        listOfSimpleStorageContracts[_simpleStorageIndex].store(_newSimpleStorageNumber);

        //  SimpleStorage mySimpleStorage = SimpleStorage(listOfSimpleStorageContracts[_simpleStorageIndex]);
        // SimpleStorage(address)  above line return

        
    }


    // function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){
    //     SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
    //     return mySimpleStorage.retrive();
    // }
    // short code
     function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){
        
        return listOfSimpleStorageContracts[_simpleStorageIndex].retrive();
}
}