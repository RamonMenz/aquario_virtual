class Peixe {

    PVector pos;
    PVector vel;
    float tamanho;
    color cor;

    Peixe(float x, float y) {
        pos = new PVector(x, y);
        vel = PVector.random2D();
        vel.mult(random(1, 3));
        tamanho = random(0.5, 1.5);
        cor = color(random(100, 255), random(100, 255), random(100, 255));
    }

    void atualizar(ArrayList<Comida> comidas) {
        // Interação de estado: Se houver comida, nada até ela. Se não, nada aleatoriamente.
        if (comidas.size() > 0) {
            PVector alvo = comidas.get(0).pos.copy();
            PVector direcao = PVector.sub(alvo, pos);

            // Checa colisão com a comida para comê-la
            if (direcao.mag() < 20 * tamanho) {
                comidas.remove(0);
            } else {
                direcao.normalize();
                direcao.mult(0.5); // Força de atração
                vel.add(direcao);
                vel.limit(4); // Velocidade máxima ao ir atrás de comida
            }
        } else {
            // Nado suave aleatório
            vel.rotate(random(-0.1, 0.1));
            vel.limit(2);
        }

        pos.add(vel);

        // Faz o peixe reaparecer do outro lado (Wrap-around)
        if (pos.x > width + 50)
            pos.x = -50;
        if (pos.x < -50)
            pos.x = width + 50;
        if (pos.y > height + 50)
            pos.y = -50;
        if (pos.y < -50)
            pos.y = height + 50;
    }

    void desenhar() {
        // O uso do pushMatrix() e popMatrix() garante que as transformações
        // afetem APENAS este peixe específico.
        pushMatrix();

        // 1. Translação: Move a origem (0,0) para a posição atual do peixe
        translate(pos.x, pos.y);

        // 2. Rotação: Gira o peixe para a direção em que ele está nadando
        float angulo = vel.heading();
        rotate(angulo);

        // 3. Escala: Aplica o tamanho individual do peixe
        scale(tamanho);

        // Desenha as primitivas geométricas do peixe (considerando a origem em 0,0)
        noStroke();

        // Cauda
        fill(cor);
        triangle(-15, 0, -30, -15, -30, 15);

        // Corpo
        ellipse(0, 0, 40, 20);

        // Olho
        fill(255);
        ellipse(10, -4, 6, 6);
        fill(0);
        ellipse(11, -4, 3, 3);

        // Barbatana
        fill(255, 100); // Branco transparente
        arc(0, -10, 15, 15, PI, TWO_PI);

        popMatrix();
    }

}
