// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Workshop-EasyBank.sol (cont.)
contract EasyBank {
    mapping(address => uint256) public balances;

    // สร้างฟังก์ชัน getBalance แบบ public และคืนค่ายอดเงินคงเหลือของบัญชีที่เรียก smart
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }

    // สร้างฟังก์ชัน deposit เพื่อให้สามารถรับเงินได้ โดยจะไปเพิ่มยอดเงินในบัญชี ของ address ที่เรียกมา
    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    // สร้างฟังก์ชัน withdraw ที่รับจำนวนที่ต้องการถอนเข้ามา  แล้วทำการลดค่ายอดเงินในบัญชีจากนั้นโอนเงินกลับไปที่ smart contract
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }
}

// Workshop-ComplicatedBank.sol
contract ComplicatedBank {
    // ตัวแปรเจ้าของ (ผู้จัดการธนาคาร)
    address public owner;

    // balances เป็น mapping address/uint256
    mapping(address => uint256) public balances;

    // accounts เป็น array ของ address
    address[] public accounts;

    // rate เป็น เลข 3
    uint256 public rate = 3;

    // สร้าง constructor  สำหรับเก็บค่า address ที่ deploy sc นี้ (เปรียบเสมือนเป็นผู้จัดการแบงค์ที่จะสามารถดูข้อมูลของระบบได้) ลงในตัวแปร state variable ‘owner’
    constructor() {
        owner = msg.sender;
    }

    //modifier
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    // สร้างฟังก์ชัน getSystemBalance ให้คืนค่ายอดเงินทั้งหมดที่มีใน smart contract โดยบัญชีที่จะสามารถดูยอดเงินนี้ได้จะต้องเป็นคนที่ deploy sc นี้ (ผู้จัดการ) เท่านั้น
    function getSystemBalance() public view onlyOwner returns (uint256) {
        return address(this).balance;
    }

    // สร้างฟังก์ชัน calculateInterest(รับพารามิเตอร์ address ของคนที่ต้องการคำนวณ)  เพื่อคืนค่าผลการคำนวณดอกเบี้ยโดยใช้สูตร  ดอกเบี้ย = เงินต้น * เรท / 100
    function calculateInterest(address account) public view returns (uint256) {
        return (balances[account] * rate) / 100;
    }
}

     