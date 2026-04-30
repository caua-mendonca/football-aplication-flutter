# ⚽ Football Movies App

<p align="center">
  <img src="screenshots/banner.png" alt="Football Movies App" width="600"/>
</p>

<p align="center">
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.24-02569B?logo=flutter" alt="Flutter"/></a>
  <a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.5-0175C2?logo=dart" alt="Dart"/></a>
  <a href="https://firebase.google.com"><img src="https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-FFCA28?logo=firebase" alt="Firebase"/></a>
  <a href="https://www.themoviedb.org"><img src="https://img.shields.io/badge/TMDB-API-01D277?logo=themoviedb" alt="TMDB"/></a>
  <img src="https://img.shields.io/badge/License-MIT-green" alt="License"/>
</p>

> Descubra e favorite filmes e séries sobre futebol. Autenticação real com Firebase, dados da TMDB API e favoritos sincronizados na nuvem.

---

## 🌐 Demo

| Plataforma | Link |
|------------|------|
| 🌍 Web | [football-movies-app.web.app](https://football-movies-app.web.app) |
| 📱 APK Android | [Baixar APK](https://github.com/caua-mendonca/football-aplication-flutter/releases/latest) |

---

## 📸 Screenshots

<p align="center">
  <img src="screenshots/01_login.png" width="200" alt="Login"/>
  <img src="screenshots/02_register.png" width="200" alt="Cadastro"/>
  <img src="screenshots/03_home.png" width="200" alt="Home"/>
  <img src="screenshots/04_detail.png" width="200" alt="Detalhes"/>
  <img src="screenshots/05_favorites.png" width="200" alt="Favoritos"/>
</p>

| Login | Cadastro | Home | Detalhes | Favoritos |
|-------|----------|------|----------|-----------|
| Autenticação com Firebase | Criação de conta | Grid de filmes + busca | Informações completas | Sincronizado com Firestore |

---

## ✨ Funcionalidades

- **Autenticação completa** — cadastro, login e logout com Firebase Auth
- **Catálogo de filmes** — busca e listagem via TMDB API
- **Filtros** — por avaliação (⭐ 7.0+, 8.0+) e ano (2023, 2024)
- **Detalhes do filme** — poster, sinopse, rating, data de lançamento
- **Favoritos** — adicionar/remover, sincronizados por usuário no Firestore
- **Perfil do usuário** — menu com nome, email e opção de sair da conta
- **Multiplataforma** — Android, Web e Desktop

---

## 🛠 Tecnologias

### Core
| Tecnologia | Versão | Uso |
|------------|--------|-----|
| [Flutter](https://flutter.dev) | 3.24+ | Framework UI multiplataforma |
| [Dart](https://dart.dev) | 3.5+ | Linguagem de programação |

### State Management & Navegação
| Pacote | Versão | Uso |
|--------|--------|-----|
| [flutter_riverpod](https://riverpod.dev) | 2.4+ | State management e DI |
| [go_router](https://pub.dev/packages/go_router) | 12.0+ | Roteamento declarativo |

### Backend & APIs
| Serviço | Uso |
|---------|-----|
| [Firebase Authentication](https://firebase.google.com/products/auth) | Login/Cadastro com email e senha |
| [Cloud Firestore](https://firebase.google.com/products/firestore) | Armazenamento de favoritos na nuvem |
| [TMDB API](https://www.themoviedb.org/documentation/api) | Base de dados de filmes e séries |

### UI & Utilitários
| Pacote | Uso |
|--------|-----|
| [cached_network_image](https://pub.dev/packages/cached_network_image) | Cache de imagens |
| [google_fonts](https://pub.dev/packages/google_fonts) | Tipografia |
| [share_plus](https://pub.dev/packages/share_plus) | Compartilhamento |
| [freezed](https://pub.dev/packages/freezed) | Modelos imutáveis |
| [dio](https://pub.dev/packages/dio) | Cliente HTTP |

---

## 🏗 Arquitetura

O projeto segue **Clean Architecture** com separação em 4 camadas:

```
┌──────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                        │
│   Pages · Widgets · Riverpod Providers (StateNotifier)       │
└──────────────────────┬───────────────────────────────────────┘
                       │ ref.watch / ref.read
┌──────────────────────▼───────────────────────────────────────┐
│                    DOMAIN LAYER                              │
│   Entities (User, Movie, Favorite) · Repository Interfaces   │
└──────────────────────┬───────────────────────────────────────┘
                       │ implements
┌──────────────────────▼───────────────────────────────────────┐
│                    DATA LAYER                                │
│   DataSources (Firebase, TMDB) · Models (Freezed/JSON)       │
└──────────────────────┬───────────────────────────────────────┘
                       │
┌──────────────────────▼───────────────────────────────────────┐
│                 EXTERNAL SERVICES                            │
│          Firebase Auth / Firestore · TMDB REST API           │
└──────────────────────────────────────────────────────────────┘
```

```
lib/
├── main.dart
├── config/                    # Firebase e tema
├── core/
│   ├── constants/             # URLs, chaves de API
│   ├── exceptions/            # Exceções customizadas
│   └── network/               # Cliente HTTP (Dio)
├── features/
│   ├── auth/                  # Autenticação
│   │   ├── data/              #   datasources, repositories
│   │   ├── domain/            #   entities, interfaces
│   │   └── presentation/      #   pages, providers
│   ├── movies/                # Filmes (mesma estrutura)
│   └── favorites/             # Favoritos (mesma estrutura)
└── shared/
    └── widgets/               # Widgets reutilizáveis
```

> Diagrama completo e detalhado: [ARCHITECTURE.md](ARCHITECTURE.md)

---

## 🚀 Como Rodar

### Pré-requisitos

- [Flutter SDK 3.5+](https://docs.flutter.dev/get-started/install)
- [Git](https://git-scm.com)
- Conta no [Firebase](https://firebase.google.com) (gratuita)
- Chave de API do [TMDB](https://www.themoviedb.org/settings/api) (gratuita)

### 1. Clonar o repositório

```bash
git clone https://github.com/caua-mendonca/football-aplication-flutter.git
cd football-aplication-flutter
```

### 2. Instalar dependências

```bash
flutter pub get
```

### 3. Configurar Firebase

1. Acesse o [Firebase Console](https://console.firebase.google.com/) e abra o projeto
2. Em **Authentication → Sign-in method**, ative **Email/Senha**
3. Em **Firestore Database**, crie o banco em modo de teste
4. Baixe `google-services.json` e coloque em `android/app/`
5. Atualize `lib/config/firebase_options.dart` com as credenciais do seu projeto

### 4. Configurar TMDB API

Abra `lib/core/constants/app_constants.dart` e insira sua chave:

```dart
static const String tmdbApiKey = 'SUA_CHAVE_AQUI';
```

### 5. Executar

```bash
# Listar dispositivos disponíveis
flutter devices

# Rodar no Chrome (Web)
flutter run -d chrome

# Rodar no Android (emulador ou device)
flutter run -d android

# Rodar no Windows
flutter run -d windows
```

---

## 📦 Build

### APK Android (Release)

```bash
flutter build apk --release
# Arquivo gerado: build/app/outputs/flutter-apk/app-release.apk
```

### Web

```bash
flutter build web --release
# Arquivos gerados em: build/web/
```

### Deploy Web no Firebase Hosting

```bash
# Instalar Firebase CLI (uma vez)
npm install -g firebase-tools

# Login no Firebase
firebase login

# Inicializar hosting no projeto (uma vez)
firebase init hosting
# → Diretório público: build/web
# → Configure as single-page app: Yes

# Build e deploy
flutter build web --release
firebase deploy --only hosting
```

---

## 🧪 Geração de Código

O projeto usa `freezed` e `json_serializable` para geração de código:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 🔥 Estrutura do Firebase

### Authentication
- Provedor: **Email/Senha**

### Firestore
```
users/
  {uid}/
    favorites/
      {movieId}/
        id: int
        title: string
        posterPath: string
        addedAt: timestamp
```

---

## 🐛 Troubleshooting

| Problema | Solução |
|----------|---------|
| `configuration-not-found` | Ativar Email/Senha em Firebase Authentication → Sign-in method |
| TMDB retorna `401` | Verificar a API key em `app_constants.dart` |
| Erro de build Android | `flutter clean && flutter pub get && flutter build apk` |
| Imagens não carregam | Verificar conexão com a internet e validade da API key |

---

## 📁 Arquivos de Referência

| Arquivo | Descrição |
|---------|-----------|
| [ARCHITECTURE.md](ARCHITECTURE.md) | Diagrama completo da arquitetura |
| [BUILDING.md](BUILDING.md) | Instruções de build detalhadas |
| [COMO_TESTAR.md](COMO_TESTAR.md) | Guia de testes manuais |

---

## 👤 Autor

**Cauã Mendonça**
- GitHub: [@caua-mendonca](https://github.com/caua-mendonca)
- Email: cauamendooncaa55@gmail.com

---

## 📄 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).

---

<p align="center">Desenvolvido com Flutter + Firebase</p>
