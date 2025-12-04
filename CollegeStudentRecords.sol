// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CollegeStudentRecords {

    address public admin;   // College admin (HOD / Faculty)

    constructor() {
        admin = msg.sender;   // Whoever deploys becomes the admin
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can perform this action");
        _;
    }

    // Student structure
    struct Student {
        string name;
        uint256 rollNo;
        string department;
        uint256 attendance;
        bool exists;
    }

    mapping(uint256 => Student) private students;   // Key = Roll number

    // Add a new student (Only admin)
    function addStudent(
        string memory _name,
        uint256 _rollNo,
        string memory _department
    ) public onlyAdmin {
        require(!students[_rollNo].exists, "Student already exists");

        students[_rollNo] = Student({
            name: _name,
            rollNo: _rollNo,
            department: _department,
            attendance: 0,
            exists: true
        });
    }

    // Update attendance (Only admin)
    function updateAttendance(uint256 _rollNo, uint256 _attendance)
        public
        onlyAdmin
    {
        require(students[_rollNo].exists, "Student does not exist");
        students[_rollNo].attendance = _attendance;
    }

    // View student details (Anyone can check)
    function viewStudent(uint256 _rollNo)
        public
        view
        returns (string memory, uint256, string memory, uint256)
    {
        require(students[_rollNo].exists, "Student not found");

        Student memory s = students[_rollNo];
        return (s.name, s.rollNo, s.department, s.attendance);
    }

    // Change admin (HOD change / new admin)
    function changeAdmin(address newAdmin) public onlyAdmin {
        admin = newAdmin;
    }
}
