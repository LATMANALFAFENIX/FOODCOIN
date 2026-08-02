@echo off
if [%]== goto uso
set STRING="%*"
set TMPFILE="%TMP%\hash-%RANDOM%.tmp"
echo | set /p=%STRING% > %TMPFILE%
certutil -hashfile %TMPFILE% SHA256 | findstr /v "hash"
del %TMPFILE%
goto :eof
:uso
echo Uso: %0 [Escribe aqui el texto a procesar]
pause

const { createHash } = require('node:crypto');

// Clase para definir cada bloque de la red FoodCoin
class Block {
    constructor(index, timestamp, data, previousHash = '') {
        this.index = index;
        this.timestamp = timestamp;
        this.data = data; // Aquí registramos la distribución de alimentos
        this.previousHash = previousHash;
        this.hash = this.calculateHash();
    }

    // Genera un hash único basado en el contenido del bloque
    calculateHash() {
        return createHash('sha256')
            .update(this.index + this.previousHash + this.timestamp + JSON.stringify(this.data))
            .digest('hex');
    }
}

// Clase para gestionar la cadena FoodCoin
class Blockchain {
    constructor() {
        this.chain = [thiscreateGenesisBlock()];
    }

    // Crea el primer bloque de la red
    createGenesisBlock() {
        return new Block(0, "01/01/2026", "Bloque Génesis de FoodCoin", "0");
    }

    getLatestBlock() {
        return this.chain[thischainlength - ];
    }

    // Añade un nuevo bloque y lo vincula con el anterior
    addBlock(newBlock) {
        newBlock.previousHash = this.getLatestBlock().hash;
        newBlock.hash = newBlock.calculateHash();
        this.chain.push(newBlock);
    }

    // Verifica la integridad de la red FoodCoin
    isChainValid() {
        for (let i = 1; i < this.chain.length; i++) {
            const currentBlock = this.chain[i];
            const previousBlock = this.chain[i - ];

            if (currentBlock.hash !== currentBlock.calculateHash()) return false;
            if (currentBlock.previousHash !== previousBlock.hash) return false;
        }
        return true;
    }
}

// Ejemplo de uso para tu misión social
let foodCoin = new Blockchain();
foodCoin.addBlock(new Block(1, "02/08/2026", { kilos: 100, item: "Arroz", destino: "Comunidad A" }));
console.log(JSON.stringify(foodCoin, null, 4));
