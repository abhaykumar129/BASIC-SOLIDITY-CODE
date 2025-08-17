// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {SimpleStorage,SimpleStorage3} from "./SimpleStorage.sol";


contract StorageFactory {
    // unit256 public favoriteNumber
    //  type visibility name
    SimpleStorage public simpleStorage;

    function createSimplestorageContract() public {
        // How does StorageFactory know what SimpleStorage looks like?
        simpleStorage = new SimpleStorage();
            
    }
}