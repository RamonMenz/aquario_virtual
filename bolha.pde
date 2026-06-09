class Bolha {

    PVector pos;
    float velocidadeY;
    float raio;

    Bolha() {
        pos = new PVector(random(width), random(height, height + 200));
        velocidadeY = random(-2, -0.5);
        raio = random(3, 10);
    }

    void atualizar() {
        pos.y += velocidadeY;
        // Leve oscilação no eixo X para parecer mais natural
        pos.x += random(-0.5, 0.5);

        // Se a bolha sair por cima, reseta lá embaixo
        if (pos.y < -10) {
            pos.y = height + random(10, 50);
            pos.x = random(width);
        }
    }

    void desenhar() {
        stroke(255, 150);
        fill(255, 50);
        ellipse(pos.x, pos.y, raio * 2, raio * 2);
    }

}
