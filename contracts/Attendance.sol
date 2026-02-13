// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Attendance {
    struct Student {
        string name;
        uint256 age;
        bool present;
    }

    Student[] public students;

    // Events for tracking updates
    event StudentAdded(uint256 index, string name, uint256 age);
    event AttendanceUpdated(uint256 index, bool status);

    // Function to add a new student
    function addStudent(string memory _name, uint256 _age) public {
        students.push(Student({
            name: _name,
            age: _age,
            present: false
        }));

        emit StudentAdded(students.length - 1, _name, _age);
    }

    // Function to toggle attendance status
    function updateAttendance(uint256 _index, bool _status) public {
        require(_index < students.length, "Student does not exist");
        
        students[_index].present = _status;
        
        emit AttendanceUpdated(_index, _status);
    }

    // Helper to get total student count
    function getStudentCount() public view returns (uint256) {
        return students.length;
    }
}