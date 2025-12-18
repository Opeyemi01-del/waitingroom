// SPDX-License-Identifier: MIT
pragma solidity  ^0.8.0;

contract HospitalRecords {

struct patient {
   string name;
   string condition;
}
 //creatign an array for patient//
patient[] public waitingRoom;

//to add anew patient//
function checkIn(string memory _name, string memory _condition)  public {
    patient memory newPatient = patient(_name, _condition); 

    waitingRoom.push(newPatient);
}
//to remove the last patient//
function dischargeLastPatient() public {
    waitingRoom.pop();
} 
// to get the total number of patient//
function getWaitingList() public view returns  (uint256) {
     return waitingRoom.length;
}
}

