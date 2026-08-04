# Mobile 03 — Estilização e Organização de Widgets

Repositório criado para registrar a terceira aula da disciplina de Desenvolvimento Mobile.

Nesta atividade, foi desenvolvido um aplicativo Flutter com foco na organização de múltiplos widgets e na personalização visual da interface.

O projeto reforça o uso de estruturas verticais e horizontais, espaçamentos, cores personalizadas e diferentes estilos de texto.

---

## Tecnologias utilizadas

- Flutter
- Dart
- Material Design
- Git
- GitHub
- Visual Studio Code

---

## Conceitos praticados

- Estrutura básica de uma aplicação Flutter
- Inicialização com `runApp()`
- Criação de componente com `StatelessWidget`
- Utilização do `MaterialApp`
- Estruturação da tela com `Scaffold`
- Criação de barra superior com `AppBar`
- Alteração da cor de fundo da tela
- Centralização de conteúdo com `Center`
- Organização vertical com `Column`
- Organização horizontal com `Row`
- Espaçamentos com `SizedBox`
- Alinhamento com `mainAxisAlignment`
- Exibição de textos com `Text`
- Estilização com `TextStyle`
- Definição de tamanho da fonte
- Alteração do peso da fonte
- Utilização de cores com `Color.fromARGB`
- Remoção da faixa de depuração

---

## Interface desenvolvida

O aplicativo apresenta:

- Fundo da tela em tom cinza
- Barra superior preta
- Título branco no `AppBar`
- Textos centralizados verticalmente
- Diferentes tamanhos de fonte
- Cores personalizadas
- Espaçamentos entre os elementos
- Uma linha horizontal com as palavras:
  - Jogos
  - Música
  - Série
- Mensagem final referente ao ano de 2026

---

## Widgets estudados

### `MaterialApp`

É o widget principal responsável por configurar a aplicação com os recursos do Material Design.

```dart
MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Scaffold(),
)
```

---

### `Scaffold`

Fornece a estrutura visual principal da tela.

No projeto, também foi utilizado para definir a cor de fundo:

```dart
Scaffold(
  backgroundColor: const Color.fromARGB(
    255,
    203,
    203,
    201,
  ),
)
```

---

### `AppBar`

Cria a barra superior da aplicação.

```dart
AppBar(
  backgroundColor: Colors.black,
  title: Text(
    'Adicionando novos widgets',
    style: TextStyle(
      fontSize: 20,
      color: Colors.white,
    ),
  ),
)
```

---

### `Center`

Centraliza seu widget filho dentro da área disponível.

```dart
Center(
  child: Column(),
)
```

---

### `Column`

Organiza os widgets verticalmente, um abaixo do outro.

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('Olá, Pessoal!'),
    Text('Estudando Flutter'),
    Text('Bora Codar'),
  ],
)
```

No projeto, o conteúdo foi centralizado no eixo vertical:

```dart
mainAxisAlignment: MainAxisAlignment.center
```

---

### `Row`

Organiza widgets horizontalmente, lado a lado.

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('Jogos'),
    Text('Música'),
    Text('Série'),
  ],
)
```

---

### `SizedBox`

Cria espaços entre os elementos da interface.

Espaçamento vertical:

```dart
SizedBox(height: 15)
```

Espaçamento horizontal:

```dart
SizedBox(width: 20)
```

---

### `Text`

Exibe textos na interface.

```dart
Text(
  'Estudando Flutter',
  style: TextStyle(
    fontSize: 35,
    color: const Color.fromARGB(
      255,
      7,
      161,
      38,
    ),
  ),
)
```

---

### `TextStyle`

Permite personalizar a aparência de um texto.

Entre as propriedades utilizadas estão:

```dart
TextStyle(
  fontSize: 20,
  color: Colors.blue,
  fontWeight: FontWeight.w100,
)
```

---

## Utilização de cores ARGB

O projeto utiliza o construtor:

```dart
Color.fromARGB()
```

Sua estrutura é:

```dart
Color.fromARGB(
  alpha,
  red,
  green,
  blue,
)
```

Exemplo:

```dart
const Color.fromARGB(
  255,
  21,
  48,
  183,
)
```

O primeiro valor representa a opacidade, enquanto os demais representam as intensidades de vermelho, verde e azul.

---

## Código principal

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: const Color.fromARGB(
          255,
          203,
          203,
          201,
        ),

        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            'Adicionando novos widgets',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
        ),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Olá, Pessoal!',
                style: TextStyle(
                  fontSize: 40,
                  color: const Color.fromARGB(
                    255,
                    21,
                    48,
                    183,
                  ),
                ),
              ),

              SizedBox(height: 10),

              Text(
                'Estudando Flutter',
                style: TextStyle(
                  fontSize: 35,
                  color: const Color.fromARGB(
                    255,
                    7,
                    161,
                    38,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Text(
                'Bora Codar',
                style: TextStyle(
                  fontSize: 30,
                  color: const Color.fromARGB(
                    255,
                    216,
                    138,
                    19,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Jogos',
                    style: TextStyle(
                      fontWeight: FontWeight.w100,
                      fontSize: 20,
                      color: const Color.fromARGB(
                        255,
                        72,
                        39,
                        151,
                      ),
                    ),
                  ),

                  SizedBox(width: 20),

                  Text(
                    'Música',
                    style: TextStyle(
                      fontSize: 21,
                      color: const Color.fromARGB(
                        255,
                        168,
                        8,
                        144,
                      ),
                    ),
                  ),

                  SizedBox(width: 20),

                  Text(
                    'Série',
                    style: TextStyle(
                      fontSize: 22,
                      color: const Color.fromARGB(
                        255,
                        220,
                        110,
                        14,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              Text(
                '2026 - Vamos nessa!',
                style: TextStyle(
                  fontSize: 25,
                  color: const Color.fromARGB(
                    255,
                    100,
                    98,
                    95,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Estrutura do projeto

```text
mobile03/
├── android/
├── ios/
├── lib/
│   └── main.dart
├── linux/
├── macos/
├── test/
├── web/
├── windows/
├── .gitignore
├── analysis_options.yaml
├── pubspec.lock
├── pubspec.yaml
└── README.md
```

---

## Como executar

Clone o repositório:

```bash
git clone https://github.com/Luanlhp777/mobile03.git
```

Entre na pasta:

```bash
cd mobile03
```

Instale as dependências:

```bash
flutter pub get
```

Verifique os dispositivos disponíveis:

```bash
flutter devices
```

Execute o projeto:

```bash
flutter run
```

### Executar no Chrome

```bash
flutter run -d chrome
```

### Executar no Windows

```bash
flutter run -d windows
```

---

## Comandos úteis

Verificar o ambiente Flutter:

```bash
flutter doctor
```

Analisar o projeto:

```bash
flutter analyze
```

Formatar o código:

```bash
dart format .
```

Encerrar a aplicação:

```text
Ctrl + C
```

---

## Objetivos da aula

- Reforçar a organização de widgets
- Trabalhar com múltiplos elementos na tela
- Utilizar `Column` e `Row`
- Aplicar espaçamentos verticais e horizontais
- Personalizar a cor de fundo
- Trabalhar com cores ARGB
- Alterar tamanhos e pesos de fonte
- Melhorar a composição visual da interface

---

## Evolução em relação às aulas anteriores

Na primeira aula, o foco foi a criação da estrutura básica do aplicativo.

Na segunda aula, foram introduzidos os widgets `Column`, `Row` e `SizedBox`.

Nesta terceira aula, esses conceitos foram reforçados com:

- maior quantidade de elementos
- diferentes estilos de texto
- múltiplas cores personalizadas
- alteração da cor de fundo
- variação no tamanho das fontes
- aplicação de peso de fonte
- combinação de organização vertical e horizontal

---

## Próximos estudos

Com o avanço da disciplina, poderão ser abordados:

- `Container`
- `Padding`
- `Margin`
- `Expanded`
- `Flexible`
- `ListView`
- imagens
- ícones
- botões
- campos de formulário
- navegação entre telas
- gerenciamento de estado

---

## Autor

**Luan Araujo**

Estudante de Desenvolvimento de Sistemas

- GitHub: https://github.com/Luanlhp777
- Site de estudos: https://luanlhp777.github.io/meu-site-estudos/

---

Projeto acadêmico desenvolvido para prática de Flutter, Dart, widgets e estilização de interfaces.