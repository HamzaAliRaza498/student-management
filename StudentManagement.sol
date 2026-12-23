// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {

    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    mapping(uint => Student) private students;
    mapping(uint => bool) private exists;

    function addStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(!exists[_id], "Student already exists");
        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;
    }

    function updateStudent(uint _id, string memory _name, uint _age, string memory _department) public {
        require(exists[_id], "Student does not exist");
        students[_id] = Student(_id, _name, _age, _department);
    }

    function getStudent(uint _id) public view returns (Student memory) {
        require(exists[_id], "Student does not exist");
        return students[_id];
    }
}