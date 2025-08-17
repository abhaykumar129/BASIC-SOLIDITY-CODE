// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {

uint256   myFavoriteNumber;  

// uint256[] listOfFavoriteNumbers;

struct Person{

    uint256 favoriteNumber;
    string name;
}

// // array
// uint256[] public listOfFavoriteNumbers;

// dynamic array
Person[] public listOfPeople; // []

// chelesa->232
mapping (string => uint256) public nameToFavNum;

// statc array
// Person[3] public listOfPeople;
function store(uint256 _favoriteNumber) public {
    myFavoriteNumber = _favoriteNumber;
    
}


// View ,pure
function retrive() public view returns(uint256){
    
    return myFavoriteNumber;
}


function addPerson(string memory _name,uint256 _favoriteNumber) public {
    // Person memory newPerson = Person(_favoriteNumber,_name);
    // listOfPeople.push(newPerson);

    listOfPeople.push(Person(_favoriteNumber,_name));
    nameToFavNum[_name] = _favoriteNumber;
}

}





contract StorageFactory {
    // unit256 public favoriteNumber
    //  type visibility name
    SimpleStorage public simpleStorage;

    function createSimplestorageContract() public {
        // How does StorageFactory know what SimpleStorage looks like?
        simpleStorage = new SimpleStorage();
            
    }
}