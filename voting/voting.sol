// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;


error alreadyvoted();
error cantstart();
error votingoff();

contract Voting {

    struct list {
        uint256 id;
        string name;
         uint256 votes;
    }
 
 bool whovoted = false;
 bool votingtype = false;

  
address public immutable owner;

 list[] public candidates;

 mapping(address => bool) public hasvoted;

 constructor () {
    addcandidate(0,"spydy");
    addcandidate(1,"arun");
    addcandidate(2, "abhi");
    owner = msg.sender;
 }

 function addcandidate (uint256 id , string memory name) public {
    candidates.push(list(id,name,0));  
 }


function vote (uint256 _index) public{
   require(votingtype == true);
  if(whovoted == true && votingtype == false ){revert alreadyvoted();}
  if(hasvoted[msg.sender] == true){revert alreadyvoted();}
  else{ candidates[_index].votes ++ ;}
  hasvoted[msg.sender] = true;

}


 function candidatecounter () public view returns (uint256){
   return candidates.length;
 }

function startvoting () public  {
if(msg.sender == owner){votingtype = true;}
}


function winner () public view returns(string memory name){
   
uint256 maxvotes = 0;
uint256 winneridx = 0;

for(uint256 i=0 ; i<candidates.length ; i++){
 if(candidates[i].votes > maxvotes){
       maxvotes = candidates[i].votes;
       winneridx = i ;
   }
}
return candidates[winneridx].name;
}
}