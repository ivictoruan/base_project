# Base Project Flutter

Este projeto serve como uma base robusta e escalável para novas aplicações Flutter, incorporando uma arquitetura limpa e padrões de design modernos.

## Arquitetura e Padrões de Design

A arquitetura deste projeto foi desenhada para ser modular, escalável e de fácil manutenção. Abaixo estão os principais conceitos e padrões utilizados.

### 1. Arquitetura Orientada a Features (Feature-Driven)

O código-fonte está organizado em torno de funcionalidades de negócio, o que torna o projeto mais fácil de entender e escalar. A estrutura principal dentro de `lib/src/` é dividida em:

-   `core/`: Contém toda a lógica, componentes e serviços compartilhados que podem ser utilizados por qualquer feature da aplicação.
    -   `theme/`: Definição do tema global da aplicação (cores, fontes, etc.).
    -   `app_provider.dart`: Ponto central para injeção de dependências e gerenciamento de estado global.
-   `features/`: Cada subdiretório representa uma funcionalidade específica da aplicação (ex: `auth`, `home`, `profile`). Cada feature é o mais autônoma possível, contendo suas próprias telas, controllers e repositórios.

### 2. Gerenciamento de Estado e Injeção de Dependência com Provider

-   **Gerenciamento de Estado:** Utilizamos o pacote [provider](https://pub.dev/packages/provider) para o gerenciamento de estado. Classes que gerenciam a lógica de negócio e o estado da UI (geralmente chamadas de `Controllers` ou `ViewModels`) herdam de `ChangeNotifier`.
-   **Injeção de Dependência (ID):** O `provider` também é utilizado como uma solução simples e eficaz de Injeção de Dependência. As dependências, como `Repositories` e `Controllers`, são instanciadas e disponibilizadas para a árvore de widgets através do `MultiProvider` no arquivo `lib/src/core/app_provider.dart`.

### 3. Separação de Responsabilidades

Seguimos um padrão que separa claramente as responsabilidades em diferentes camadas dentro de cada feature:

-   **Presentation (UI):** Composta pelos Widgets (telas e componentes). É responsável apenas por exibir o estado atual da aplicação e capturar as interações do usuário.
-   **Logic (Controller):** A classe que herda de `ChangeNotifier`. Ela orquestra as interações do usuário, gerencia o estado da tela e se comunica com a camada de dados (Repository).
-   **Data (Repository):** Responsável por abstrair a origem dos dados (API, banco de dados local, etc.). O Controller depende de um Repository para buscar ou enviar dados, sem precisar saber dos detalhes de implementação.

## Estrutura de Diretórios

```
lib/
├── main.dart               # Ponto de entrada da aplicação, inicializa o AppProvider
└── src/
    ├── app_widget.dart       # Widget raiz (MaterialApp, configuração de tema e rotas)
    |
    ├── core/                 # Código compartilhado por toda a aplicação
    │   ├── app_provider.dart # Configuração dos providers globais (DI)
    │   └── theme/            # Tema da aplicação (cores, fontes, etc.)
    |
    └── features/             # Módulos da aplicação
        └── auth/             # Exemplo de uma feature de autenticação
            ├── auth_page.dart
            ├── auth_controller.dart
            └── auth_repository.dart
```

## Como Começar

1.  **Instale as dependências:**
    ```shell
    flutter pub get
    ```

2.  **Execute a aplicação:**
    ```shell
    flutter run
    ```
