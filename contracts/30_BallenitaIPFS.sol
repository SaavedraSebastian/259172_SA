// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BallenitaIPFS is ERC721, Ownable {

    uint256 private _nextTokenId;

    struct Poster {
        uint256 id;
        string nombre;
        uint256 level; //normal, plateado, dorado
        uint256 rareza; //comun, escaso, muy escaso
        string uriIPFS;
    }

    mapping(uint256 => Poster) private posters;


    constructor() ERC721("Galeria de Ballenita FC", "BART") Ownable(msg.sender) {

    }

    function agregarPoster(address _to, string memory _nombre, uint256 _level, uint256 _rareza, string memory _uriIPFS) public onlyOwner {
        uint256 tokenId = ++_nextTokenId;

        posters[tokenId] = Poster(tokenId, _nombre, _level, _rareza, _uriIPFS);

        _safeMint(_to, tokenId);        
    }

    function verPoster(uint256 _tokenId) public view returns (uint256 id, string memory nombre, uint256 level, uint256 rareza, string memory uriIPFS) {
        
        require(_ownerOf(_tokenId) != address(0), "El NFT no existe");
        
        Poster memory poster = posters[_tokenId];

        return(poster.id, poster.nombre, poster.level, poster.rareza, poster.uriIPFS);
    }

    function verPosterDe(address propietario) public view returns (Poster[] memory) {
        uint256 cantidad = balanceOf(propietario);

        Poster[] memory resultado = new Poster[](cantidad);

        uint256 contador = 0;

        for(uint256 i = 1; i <= _nextTokenId; i++) {
            if(_ownerOf(i) == propietario) {
                resultado[contador] = posters[i];
                contador++;
            }
        }

        return resultado;

    }

    function cambiarRareza(uint256 _id, uint256 _rareza) public onlyOwner {
        //validacion de que el token existe
        require(_ownerOf(_id) != address(0), "El NFT no existe");

        //validacion para que la rareza sea > 0
        require(_rareza > 0, "Rareza no validad");
        posters[_id].rareza = _rareza;

    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_ownerOf(tokenId) != address(0), "El NFT no existe");
        return posters[tokenId].uriIPFS;
}
}