class Comida {

    PVector pos;
    float velocidadeY = 2;

    Comida(float x, float y) {
        pos = new PVector(x, y);
    }

    void atualizar() {
        pos.y += velocidadeY;
    }

    void desenhar() {
        noStroke();
        fill(139, 69, 19);
        rect(pos.x, pos.y, 6, 6, 2);
    }

}
