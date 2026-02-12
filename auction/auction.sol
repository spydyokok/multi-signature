// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;


error notapply();
contract auction {
 
address public immutable owner;
  uint256 maxbid = 0 ;
 uint256 maxbididx = 0 ;

 
 string public nameofmaxbidder  ;

 struct bid {
    uint256 amount ;
    address add;
    string name;
    bool status;
 }
 bid[] public bids;

 constructor(){
    owner = msg.sender;
}

bool auctiontype = false ;

 function startauction () public onlyowner {
   auctiontype = true;
  
 }

 function stopauction () public onlyowner {
    auctiontype = false;
    
 }


 function pay(string memory name ) payable public {
require(msg.value >= 0.00000001 ether);

 address add = msg.sender; 
 uint256 amount = msg.value;
 bool status = true;



for(uint256 i=0 ; i<bids.length ; i++){
    if(bids[i].amount > maxbid){
        maxbid = bids[i].amount;  
        maxbididx = i ;     
    }   
    }
     bids.push(bid(amount,add,name,status)); 
  
   if(status == true){
    for(uint256 i = 0 ; i < bids.length; i++){
        if(bids[i].add == msg.sender){
            bids[i].amount = msg.value;
        }

    }
     
   }
    if(bids[maxbididx].amount == maxbid){
        nameofmaxbidder = bids[maxbididx].name;

    }



}











 modifier onlyowner () {
    require(msg.sender == owner);
    _;

 }
 }
 








