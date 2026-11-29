// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

interface IPC2Contrato {
    function esUnSocio(address cuenta) external view returns (bool);

    function obtenerDonacion(address cuenta) external view returns (uint256);
    function balanceBFT(address cuenta) external  view returns(uint256) ;
}

contract ConsultaSocios {
    IPC2Contrato public tokenDesplegado;

    constructor(address direcciontokendesplegado) {
        tokenDesplegado = IPC2Contrato(direcciontokendesplegado);
    }

    function consultarSiEsSocio(address cuenta) external  view returns (bool) {
        return tokenDesplegado.esUnSocio(cuenta);
    }

    function consultarDonacion(address cuenta) public view returns (uint256) {

        return tokenDesplegado.obtenerDonacion(cuenta);
    }
}