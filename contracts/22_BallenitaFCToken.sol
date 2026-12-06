// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;


import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";


contract BallenitaFCToken is ERC20, Ownable {

    uint256 public precioToken = 0.001 ether;

    mapping(address => uint256) public donadores;

    event CompraTokens(address indexed invocador, uint256 bft, uint256 ethEnviado);
    
    constructor() ERC20("Ballenita Fan Token", "BFT") Ownable(msg.sender) {           
        _mint(owner(), 1000 * 10 ** decimals()); //forma correcta
    }

    function totalSupplyBFT() public view returns(uint256) {
        return totalSupply() / (10 ** decimals());
    }

    function balanceOfBFT(address _address) public view returns(uint256) {
        return balanceOf(_address) / (10 ** decimals());
    }

    function mintear(address _to, uint256 _cantidad) public onlyOwner {
        _mint(_to, _cantidad);
    }

    function mintearBFT(address _to, uint256 _cantidad) public onlyOwner {
        _mint(_to, _cantidad * 10 ** decimals());
    }

    function esSocio(address _cuenta) external view returns(bool)  {
        return balanceOf(_cuenta) > 0;
    }

    function comprarTokens() public payable {
        require(msg.value >= precioToken, "La cantidad enviada es insuficiente"); //Por ejemplo: 0.00000000001
        uint256 cantidadBFT = msg.value / precioToken;

        donadores[msg.sender] += msg.value;
        emit CompraTokens(msg.sender, cantidadBFT, msg.value);

        _mint(msg.sender, cantidadBFT * 10 ** decimals());
    }

    function retirar() public onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }
    
        
}