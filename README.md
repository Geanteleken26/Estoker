# 📦 Gerenciador de Estoque e Reservas

Um aplicativo mobile moderno desenvolvido em **Flutter** para gerenciamento de estoque de produtos e controle de reservas de clientes com persistência de dados local em **SQLite**.

---

## 🚀 Funcionalidades

- **📦 Gestão de Produtos**:
  - Cadastro de novos produtos (nome, preço por kg/unidade, quantidade).
  - Listagem de estoque com cálculo automático do valor total acumulado.
  - Exclusão de produtos do banco de dados.

- **🛒 Controle de Reservas**:
  - Realização de reservas vinculadas ao produto e nome do cliente.
  - Atualização automática e imediata do estoque disponível.
  - Opção flexível para validação ou permissão de limite de estoque.

- **📋 Listagem de Clientes e Reservas**:
  - Visualização centralizada das reservas ativas com nome do cliente e quantidade reservada.

- **📱 Interface Adaptativa (Responsiva)**:
  - Adaptação automática de layout para orientação **Vertical (Portrait)** usando `ListView` e **Horizontal (Landscape)** usando `GridView`.

---

## 🛠️ Arquitetura e Tecnologias

O projeto segue boas práticas de engenharia de software e Clean Code:

- **Linguagem**: [Dart](https://dart.dev/)
- **Framework**: [Flutter](https://flutter.dev/) (Material 3)
- **Gerenciamento de Estado**: `Provider` + `ChangeNotifier`
- **Persistência de Dados**: `sqflite` (SQLite) com padrão Singleton e migração automática de schema (`onUpgrade` v2)
- **Arquitetura**: Padrão em Camadas (Models, Repositories, Controllers, DAOs e Views)
- **Segurança**: Proteção contra SQL Injection utilizando binding de parâmetros nativo (`whereArgs`)
- **UI Modular**: Componentização de widgets reutilizáveis (`MyCard`, `CardReserva`, `ReservaDialog`)

---

## 📁 Estrutura de Pastas

```text
lib/
├── DataBase/             # Conexão SQLite e DAOs (DatabaseHelper, DbClient)
├── controlador/          # Controllers do Provider (ProductController, ReserveController)
├── interface/            # Telas da aplicação (home_page, interface_reserve)
│   ├── interfaceModel/   # Widgets genéricos de UI (my_card, botton_actions)
│   └── reserve_dialog.dart # Diálogo reutilizável de reserva
├── models/               # Modelos de dados (Product, ClientModel)
├── repositorio/          # Abstração de acesso a dados (ProductRepository)
└── validacao/            # Validadores reutilizáveis (FormValidators)

test/
└── unit/                 # Testes de unidade automatizados
```

---

## 🧪 Testes Automatizados

O aplicativo conta com testes de unidade cobrindo as regras de negócio dos modelos, validadores de formulário e serialização do banco.

Para rodar os testes:

```bash
flutter test
```

---

## ⚙️ Como Executar o Projeto

### Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.
- Dispositivo Android (ou Emulador) configurado.

### Passos:
1. **Clonar o repositório**:
   ```bash
   git clone https://github.com/seu-usuario/gerenciador.git
   cd gerenciador
   ```

2. **Instalar as dependências**:
   ```bash
   flutter pub get
   ```

3. **Executar o aplicativo**:
   ```bash
   flutter run
   ```

---

## 📱 Como Gerar o APK de Produção

Para compilar e gerar o arquivo `.apk` pronto para instalar no Android:

```bash
flutter build apk --release
```

O arquivo gerado estará disponível no caminho:
`build/app/outputs/flutter-apk/app-release.apk`
