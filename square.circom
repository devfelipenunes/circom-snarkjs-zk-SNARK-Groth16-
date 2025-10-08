// square.circom - Circom v0.5.x

template Square() {
    signal input x;      // privado
    signal output out;   // público

    out <= x * x;        // operador de atribuição no v0.5
}

// criar o circuito principal
component main = Square();

