1. Como funciona el proyecto
   JoyfeGame es un juego de rol de blockchain basado en la compra de objetos si tienen JOY (se consiguen intercambiando ETH) con un approve previo al contrato JoyfeGame para subir de nivel, se puede dar añadir jugadores a la lista blanca y banearlos, crear jugadores autorizados con un alias y consultar su estado, tambien puedes dar de alta nuevos objetos consultando su stock, precio y nombre
2. Codigo
 - JoyfeGame: Es donde sucede todo el juego de rol y donde tambien se consulta la Whitelist, gestiona el registro, jugadores, tienda, compras, inventario y XP de cada jugador
 - JoyfeToken: Es donde se maneja el cambio de ETH a JOY, 0.01ETH = 10 JOY, un JOY es un token ERC-20, pero JoyfeGame es el unico autorizado para crear tokens
 - JoyfeWhitelist: Es donde se maneja quien puede o no jugar y realizar transacciones, permite autorizar, bloquear y consultar direcciones y estados
   Los tres se comunican mediante direcciones de contratos y llamadas a sus funciones, JoyfeGame actua como contrato principal y utiliza a JoyfeWhitelist (para consultar quien puede jugar y quien esta baneado) y JoyfeToken (para administrar los JOY y utlizar los tokens para cobrar las compras)
3. Como se ha resuelto la retirada automatica
   Cuando la cuenta de JoyfeGame (0x5A3ad8cc6faf7f718915ABb41aa78AeAb11C3d54) tiene en Balance 0.001ETH o mas internamente se envia su balance a la cuenta owner (0x9144b2ada8bd67b74930660f7a358bf977e42606) todo el Balance cuando se recibe ETH mediante receive o al comprar tokens mediante buyTokens
4. Funcionalidad libre
   Mi funcionalidad es un sistema de niveles, cuando un jugador compra un objeto del juego gana 25XP, cuando consigue 100XP (compra 4 objetos) sube a nivel 2, todos los jugadores empiezan con 0XP y en el nivel 1, al alcanzar el nivel 2 la XP se quitan los 100XP y se reestablece en 0XP