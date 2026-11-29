// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BallenitaNFT is ERC721, Ownable {

    uint256 private _nextTokenId;

    struct Poster {
        uint256 id;
        string nombre;
        uint256 level; //normal, plateado, dorado
        uint256 rareza; //comun, escaso, muy escaso
    }

    mapping(uint256 => Poster) private posters;

    constructor() ERC721("Galeria de Ballenita FC", "BART") Ownable(msg.sender) {

    }

    function mint(address _to, string memory _nombre, uint256 _level, uint256 _rareza) public onlyOwner {
        uint256 tokenId = _nextTokenId ++;

        posters[tokenId] = Poster(tokenId, _nombre, _level, _rareza);

        _safeMint(_to, tokenId);
    }


}