# Aquário Virtual Interativo - Simulação de Sistema Dinâmico

Este projeto consiste em um ecossistema marinho simulado em duas dimensões (2D), operando como um sistema dinâmico e interativo. Ele foi desenvolvido como parte das atividades da disciplina de **Computação Gráfica**, cumprindo todos os requisitos práticos de renderização, transformações geométricas lineares afins, animação contínua e interatividade em tempo real.

## 🌊 Sobre o Projeto

A aplicação renderiza uma cena gráfica funcional que mimetiza o comportamento de um aquário. Nela, múltiplos peixes nadam de forma autônoma e orgânica através de vetores de força física, enquanto bolhas de ar emergem continuamente em direção à superfície. 

O ecossistema é interativo: ao clicar na tela, o usuário joga partículas de alimento na água. Esse evento altera instantaneamente o estado comportamental dos peixes, que abandonam seu padrão de nado aleatório e iniciam um algoritmo de busca e atração vetorial em direção à comida.

### Requisitos de Computação Gráfica Atendidos:
* **Múltiplos Objetos Gráficos:** Gerenciamento dinâmico e assíncrono de listas de peixes, bolhas e alimentos através de Programação Orientada a Objetos (POO).
* **Transformações Geométricas Dinâmicas:** Aplicação isolada de **Translação** (posicionamento), **Rotação** (orientação baseada no vetor velocidade) e **Escala** (heterogeneidade de tamanhos) usando a pilha de matrizes do pipeline gráfico (`pushMatrix()` e `popMatrix()`).
* **Animação Contínua:** Movimentação fluida a 60 FPS modelada matematicamente por vetores bidimensionais (`PVector`) e algoritmo de continuidade espacial (*Wrap-Around*).
* **Interatividade:** Controle duplo via mouse (inserção de parâmetros/alimentos em tempo real) e teclado (reinicialização completa do sistema dinâmico).

---

## 🛠️ Tecnologias Utilizadas

* **Processing IDE (Versão 3.5.4)**
* **Linguagem:** Java (Modo Básico do Processing)
* **Biblioteca Nativa:** `processing.core` (manipulação de matrizes e renderização de primitivas 2D)

---

## 🚀 Instruções de Execução

Para executar a aplicação gráfica, certifique-se de cumprir os pré-requisitos e siga um dos métodos abaixo.

### Pré-requisitos
* Ter o **Processing IDE** instalado em sua máquina. Caso não possua, o download gratuito e universal pode ser feito em: [processing.org/download](https://processing.org/download).

### Execução Direta via Código-Fonte (Recomendado)
1. Baixe e extraia a pasta compactada deste projeto.
2. Certifique-se de que a pasta se chama exatamente `aquario_virtual` e que o arquivo principal de código interno possui o nome `aquario_virtual.pde` *(o Processing exige que a pasta e o arquivo principal tenham nomes idênticos)*.
3. Dê um duplo clique no arquivo `aquario_virtual.pde` para abri-lo na IDE do Processing.
4. Clique no botão **Run** (ícone de "Play" no canto superior esquerdo da IDE) ou utilize o atalho de teclado:
   * **Windows/Linux:** `Ctrl + R`
   * **macOS:** `Cmd + R`
5. A janela gráfica de 800x600 pixels da simulação será inicializada imediatamente.

---

## 🎮 Guia de Comandos (Interface Homem-Máquina)

Uma vez que a simulação estiver em execução, você pode interagir e alterar os parâmetros do sistema em tempo real através dos seguintes comandos:

| Entrada | Ação no Sistema Dinâmico |
| :--- | :--- |
| **Clique com Botão Esquerdo do Mouse** | Insere uma partícula de "comida" na coordenada exata do clique (`mouseX`, `mouseY`). Altera o estado de comportamento dos peixes próximos de "nado aleatório" para "busca ativa". |
| **Tecla 'R' ou 'r' (Teclado)** | Reinicia completamente o aquário. Limpa todos os alimentos restantes na tela e gera uma nova população de peixes com posições, tamanhos (escalas) e cores totalmente aleatórias. |
