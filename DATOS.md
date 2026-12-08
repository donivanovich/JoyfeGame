# Datos del despliegue

 Red testnet: Sepolia
 EOA del despliegue (owner): 0x9144b2ada8bd67b74930660f7a358bf977e42606
 EOA: Pruebas 1, sin alias (bloqueado): 0x4516ae86404E0D8e87cbc0F70b2017df8Ad6F0c0
 EOA: Pruebas 2, neo: 0xF2E2EA90C03E13dE4Fd71527062f6a54481B20Ac

 | Contrato       | Address | Verificado (enlace) |
 | -------------- | ------- | ------------------- |
 | JoyfeToken     | 0xCa6Cc9F8c45e990E5652dac226154Cff3663Fb51   | [Token](https://eth-sepolia.blockscout.com/address/0xCa6Cc9F8c45e990E5652dac226154Cff3663Fb51)         | 0x7eb9dc3e7948f1189b73c9fa377c207dfa77d8239a1306481716dc5c69fb0997
 | JoyfeWhitelist | 0x3939a177AC01a913EAFa4981ae31387195529369   | [Whitelist](https://eth-sepolia.blockscout.com/address/0x3939a177AC01a913EAFa4981ae31387195529369)         | 0x46c9414cc563eab64a3a31ece14c9b68e0253512cd04ba7c044eb6b62f48bf20
 | JoyfeGame      | 0x5A3ad8cc6faf7f718915ABb41aa78AeAb11C3d54   | [Game](https://eth-sepolia.blockscout.com/address/0x5A3ad8cc6faf7f718915ABb41aa78AeAb11C3d54)         | 0x5a31e6d77234fcfd367813fb1a54ab3c6392cb8b93f294c1ce39aa3223c809ad

 | Requisito | Prueba realizada                   | TX hash |
 | --------- | ---------------------------------- | ------- |
 | F-1       | Mint desde cuenta no autorizada neo  | 0xeacce35fd295bff933f5fd285ad03e48365ab7293de6b2735a88aecf2e7dba5f   |
 | F-2 (1)   | Whitelist        | 0xa9f8458ca85dae23e3ca30553eab1a5715fa20ed7a15957f2d6f78a4b74d3797   |
 | F-2 (2)   | Ban        | 0x8c5d68ff30eb5fd5a20b0ab57690ef4d8e63b6e4dd2342b613f4d2500b9261d2   |
 | F-2 (3)   | Comprobar si esta en Whitelist        | sin hash   |
 | F-2 (4)   | Comprobar si esta baneado        | sin hash   |
 | F-3 (1)   | Asociar JoyfeWhitelist a JoyfeGame         | 0x7a029636c9204a3fb60019efa9cc3ee3e319a676354afeebf47e19e079dfd562   |
 | F-3 (2)   | Whitelist desde JoyfeGame         | 0x63986306ab722e3fa4af68fe5bf59e91cbfa8c81508d68727bd5e2bcb6426dce   |
 | F-3 (3)   | Ban desde Joyfe Game        | 0x648cab9196c2abd912e01a3d9eb588cb244ae5b5724937a9acc5365ee504669b   |
 | F-3 (4)   | Verificar baneado de jugador desde joyfeGame        | sin hash   |
 | F-3 (5)   | Verificacion de direccion de JoyfeGame en JoyfeWhitelist        | sin hash   |
 | F-4 (1)   | Registro del jugador "neo"         | 0xc8cee431dd65c27037a12cf82cc589171f83242a664109b1f465a2e670ce6f66   |
 | F-4 (2)   | Verificar creacion de neo         | sin hash   |
 | F-4 (3)   | Intento de registro de un baneado         | 0xfee4fc7aaade8ba81e2437e9fa49e5f3de707ed6f63ca09e78def0abdcd5f2d4   |
 | F-5 (1)   | Asociar JoyfeToken con JoyfeGame         | 0x72df66c21a0f10dce6b40a8d2750ad847c8c37397d9e16fed3b377df312c31b4   |
 | F-5 (2)   | Comprar JOY         | 0xc33eeb3cea7cd433db047c0724f956732dee9a88c27b50bab0dba8ab754040c5   |
 | F-5 (3)   | Ver saldo de neo         | sin hash   |
 | F-6 (1)   | Crear un nuevo item         | 0x0ac52bb73951fa252606e16fd94f930cdac262e2520ed40fe72a13e156dd5b34   |
 | F-6 (2)   | Verificar creacion de item         | sin hash   |
 | F-6 (3)   | Desactivar un item         | 0xeb259455a44c428a3c5c0f8f0b3a685cc09c50ec3072bd093eea564698aba50a   |
 | F-6 (4)   | Consultar si el item esta desactivado         | sin hash   |
 | F-6 (5)   | Activar un item         | 0x71e9c200192a1b1e12d373b442572d6a7b8b64b61711b930841d96d80a75a3dd   |
 | F-6 (6)   | Consultar si esta activado         | sin hash   |
 | F-7 (1)   | Hacer Approve a JoyfeGame         | 0x3fa6feae27c12821286df519f94227e37ba722172b289eabd8b3359e21fa0ae4   |
 | F-7 (2)   | Comprar item         | 0xd9ba9055321402822143811ac3f3fdc520664a4cb520afb43fc4449c0474835f   |
 | F-7 (3)   | Comprobar stock desde de comprar         | sin hash   |
 | F-8 (1)   | Obtener perfil de neo         | sin hash   |
 | F-8 (2)   | Obtener inventario de neo         | sin hash   |
 | F-9       | Trasferencia de 0.001 Eth a JoyfeGame | 0xcfcb155b05d5143c513b1c13becda5fc4b1da05ff331147db513aadb803febc2   |
 | F-10      | Approve para ganar xp y comprar items para subir de nivel | 0x43fd9483a602d9cfcae554a43560edb1c6df24c14c0c3d6847bb17d0c3a7dc3d   |
 | F-10 (1)  | Estado actual de neo con 25XP | sin hash   |
 | F-10 (2)  | Compra de uno de los tres items para subir de nivel | 0xaee939ff087cca50abeb90b8f2471748dbd2a52adc689ad827bdea397d20300b   |
 | F-10 (2)  | Compra dos | 0xff0fd76c2a6f159323601e98d8bdb14874d56c10f2fd73686cf4fceaa85b93d0   |
 | F-10 (2)  | Compra tres | 0xd18c662b35c335b363a0dcafbc5097714257a4e77fcf5055cb5375fd71385b50   |
 | F-10 (3)  | Neo a nivel 2 | sin hash   |
