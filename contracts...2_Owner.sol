// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./vendor/openzeppelin-4.9.6/contracts/token/ERC20/ERC20.sol";

contract Crowdsale is ERC20 {
    address public owner;
    uint256 public rate; // Rate of token per Ether
    uint256 public totalRaised;
    bool public isFinalized;

    event TokensPurchased(address indexed purchaser, uint256 amount);
    event TokensRefunded(address indexed holder, uint256 amount, uint256 weiReturned);
    event CrowdsaleFinalized();

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the contract owner");
        _;
    }

    constructor(uint256 _rate) ERC20("Crowdsale Token", "SALE") {
        require(_rate > 0, "Rate must be greater than zero");
        owner = msg.sender;
        rate = _rate;
    }

    function buyTokens() public payable {
        require(!isFinalized, "Crowdsale is finalized");
        require(msg.value > 0, "Must send ETH to purchase tokens");

        uint256 tokens = msg.value * rate;
        totalRaised += msg.value;
        _mint(msg.sender, tokens);

        emit TokensPurchased(msg.sender, tokens);
    }

    function balances(address holder) public view returns (uint256) {
        return balanceOf(holder);
    }

    /// @notice Before finalization a holder can return tokens for whole wei at the purchase rate.
    function refund(uint256 tokenAmount) external {
        require(!isFinalized, "Crowdsale is finalized");
        require(tokenAmount > 0 && tokenAmount % rate == 0, "Invalid refund amount");
        uint256 weiReturned = tokenAmount / rate;
        _burn(msg.sender, tokenAmount);
        totalRaised -= weiReturned;
        emit TokensRefunded(msg.sender, tokenAmount, weiReturned);
        (bool sent, ) = payable(msg.sender).call{value: weiReturned}("");
        require(sent, "Refund failed");
    }

    function finalizeCrowdsale() public onlyOwner {
        require(!isFinalized, "Crowdsale already finalized");
        isFinalized = true;
        emit CrowdsaleFinalized();
    }

    function withdrawFunds() public onlyOwner {
        require(isFinalized, "Crowdsale not yet finalized");
        (bool sent, ) = payable(owner).call{value: address(this).balance}("");
        require(sent, "Withdrawal failed");
    }
}
