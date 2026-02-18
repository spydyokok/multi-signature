// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;


error cantdo();
error alreadyex();
contract multisignature {




address[] private wall;


uint256 public noofconfirm = 0 ;
mapping(address => bool) public isOwner;
mapping (address => bool) private whovoted;
address public immutable  owner;
bool appr ;
uint256 yo ;
address public to ;
uint256 public val ;




uint256 length ;
uint256 required = (length / 2) + 1 ; 

constructor (address[] memory _owners) {
    for(uint256 i = 0 ; i < _owners.length ; i++){
        //   address owneradd = _owners[i];
        //   wall.push(owneradd);
        //   isOwner[owneradd] = true ;
            wall.push(_owners[i]);
          isOwner[_owners[i]] = true;    
          length = wall.length;
    }
     

    
}



function deposit ( ) public payable {}


function purpose (address _to, uint256 _val ) public {
to = _to ;
val =_val;
}


function approvetx(address)public onlyOwner {
    
 require(whovoted[msg.sender] == false);
 if(whovoted[msg.sender] == true ){revert alreadyex();}
    for(uint256 i =0 ; i< wall.length; i++){
           whovoted[msg.sender] = true ;        
    }
          noofconfirm ++;  

}


function executetx () public  onlyOwner {
    require(noofconfirm == required);
    require(appr == false , "already execute");
         appr  = true;
         address who = to;
         uint256 amount = val;
    require(isOwner[msg.sender], "Not owner");

 (bool callSuccess, ) = payable(who).call{value: amount }("");
    require(callSuccess, "call failded");
    return;

}



modifier onlyOwner() {
    require(isOwner[msg.sender] == true , "Not owner");
    _;
}



}




