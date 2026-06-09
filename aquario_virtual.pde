ArrayList<Peixe> peixes;
ArrayList<Bolha> bolhas;
ArrayList<Comida> comidas;

void setup() {
    size(800, 600);

    peixes = new ArrayList<Peixe>();
    bolhas = new ArrayList<Bolha>();
    comidas = new ArrayList<Comida>();

    for (int i = 0; i < 15; i++)
        peixes.add(new Peixe(random(width), random(height)));

    for (int i = 0; i < 30; i++)
        bolhas.add(new Bolha());
}

void draw() {
    background(15, 75, 130);

    for (Peixe p : peixes) {
        p.atualizar(comidas);
        p.desenhar();
    }

    for (Bolha b : bolhas) {
        b.atualizar();
        b.desenhar();
    }

    for (int i = comidas.size() - 1; i >= 0; i--) {
        Comida c = comidas.get(i);
        c.atualizar();
        c.desenhar();

        // Remove a comida se sair da tela
        if (c.pos.y > height)
            comidas.remove(i); 
    }
}

void mousePressed() {
    // Controle pelo mouse: Adiciona comida onde o usuário clica
    comidas.add(new Comida(mouseX, mouseY));
}

void keyPressed() {
    // Controle por teclado: 'R' ou 'r' para resetar o aquário
    if (key == 'r' || key == 'R')
        setup();
}
