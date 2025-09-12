# Gerenciador de Projetos (Flutter + SQLite)

Este aplicativo permite cadastrar, listar, editar e excluir projetos, com filtro por status ("Em andamento", "Concluído"). Os dados são salvos localmente usando SQLite.

## Funcionalidades
- Adicionar novo projeto
- Editar projeto existente
- Excluir projeto
- Listar projetos
- Filtrar por status

## Como executar
1. Instale o Flutter: https://docs.flutter.dev/get-started/install
2. No terminal, navegue até a pasta do projeto e execute:

```powershell
flutter pub get
flutter run
```

## Estrutura principal
- `lib/models/projeto.dart`: Modelo de dados do projeto
- `lib/data/projeto_database.dart`: Helper SQLite (CRUD)
- `lib/screens/projeto_list_screen.dart`: Tela principal (listagem/filtro)
- `lib/screens/projeto_form_screen.dart`: Tela de cadastro/edição
- `lib/main.dart`: Ponto de entrada do app

## Observações
- O filtro por status está disponível na tela principal.
- Para editar, toque em um projeto na lista.
- Para excluir, use o ícone de lixeira.

---
Desenvolvido com Flutter e sqflite.
