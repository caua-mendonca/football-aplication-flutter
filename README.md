# Football Movies App 🎬⚽

Um aplicativo Flutter que permite aos usuários descobrir e favoritar filmes e séries sobre futebol usando a API do The Movie Database (TMDB), com autenticação e armazenamento de favoritos através do Firebase.

## Características

✨ **Autenticação com Firebase**
- Cadastro de novos usuários com email e senha
- Login seguro
- Gerenciamento de estado de autenticação em tempo real

🎬 **Integração com TMDB API**
- Busca de filmes e séries sobre futebol
- Exibição de títulos populares
- Detalhes completos do filme (sinopse, rating, data de lançamento, etc.)

❤️ **Sistema de Favoritos**
- Adicione e remova filmes dos favoritos
- Sincronização com Firestore
- Lista de favoritos por usuário

🎨 **Interface Intuitiva**
- Design moderno com tema verde (inspirado em Spotify)
- Grid de filmes responsivo
- Detalhes com imagens de alta qualidade

## Tecnologias Utilizadas

### Frontend
- **Flutter 3.24.0** - Framework mobile multiplataforma
- **Dart 3.5.0+** - Linguagem de programação
- **Riverpod 2.4.0+** - State management e dependency injection
- **GoRouter 12.0+** - Roteamento declarativo

### Backend & APIs
- **Firebase Authentication** - Autenticação de usuários
- **Cloud Firestore** - Banco de dados para favoritos
- **The Movie Database API (TMDB)** - Base de dados de filmes

### UI & Widgets
- **Google Fonts** - Fontes modernas
- **Cached Network Image** - Cache de imagens de rede
- **Share Plus** - Compartilhamento de filmes
- **Material3** - Design system moderno

### Utilities
- **Freezed** - Geração de código para modelos imutáveis
- **JSON Serializable** - Serialização JSON automática
- **Logger** - Logging e debugging
- **Intl** - Internacionalização e formatação

## Requisitos

- **Flutter 3.5.0+**
- **Dart 3.5.0+**
- **Android SDK** (para compilar APK)
- **Conta Firebase** (para autenticação e Firestore)
- **Chave API TMDB** (gratuita em https://www.themoviedb.org/settings/api)

## Instalação e Configuração

### 1. Clonar o Repositório

```bash
git clone https://github.com/seu-usuario/football_movies_app.git
cd football_movies_app
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Configurar Firebase

1. Acesse [Firebase Console](https://console.firebase.google.com/)
2. Crie um novo projeto
3. Habilite **Authentication** (Email/Password)
4. Habilite **Cloud Firestore** (modo Blaze)
5. Baixe `google-services.json` para Android e coloque em `android/app/`
6. Atualize as credenciais em `lib/config/firebase_options.dart`

### 4. Configurar TMDB API

1. Acesse https://www.themoviedb.org/settings/api
2. Gere uma API key
3. Atualize em `lib/core/constants/app_constants.dart`:

```dart
static const String tmdbApiKey = 'SUA_CHAVE_API_AQUI';
```

### 5. Gerar Código (Build Runner)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Como Usar

### Rodando no Emulador

```bash
# Listar dispositivos disponíveis
flutter devices

# Rodar no emulador padrão
flutter run

# Rodar em um dispositivo específico
flutter run -d emulator-5554
```

### Compilando APK Release

```bash
# Build APK release otimizado
flutter build apk --release

# APK está em: build/app/outputs/flutter-apk/app-release.apk

### Rodar no CHROME

flutter run -d chrome


```

## Estrutura do Projeto

```
lib/
├── main.dart                      # Ponto de entrada
├── config/                        # Configuração
│   ├── firebase_config.dart
│   ├── firebase_options.dart
│   ├── theme.dart                 # Tema da aplicação
│   └── routes.dart                # Roteamento
├── core/                          # Camada core
│   ├── network/
│   │   └── api_client.dart        # Cliente HTTP (Dio)
│   ├── exceptions/
│   │   └── app_exceptions.dart    # Exceções customizadas
│   └── constants/
│       └── app_constants.dart     # Constantes da app
├── features/                      # Features (domínios)
│   ├── auth/
│   │   ├── data/                  # Data layer
│   │   │   ├── datasources/
│   │   │   └── repositories/
│   │   ├── domain/                # Domain layer
│   │   │   ├── entities/
│   │   │   └── repositories/
│   │   └── presentation/          # Presentation layer
│   │       ├── providers/
│   │       ├── pages/
│   │       └── widgets/
│   ├── movies/                    # Estrutura similar
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── favorites/                 # Estrutura similar
│       ├── data/
│       ├── domain/
│       └── presentation/
└── shared/                        # Componentes compartilhados
    ├── widgets/
    ├── services/
    └── utils/
```

## Fluxo de Dados

```
User Input (UI)
       ↓
Riverpod Provider
       ↓
Repository (Business Logic)
       ↓
DataSource (API/Firebase)
       ↓
External Service (TMDB / Firebase)
       ↓
Model → Entity
       ↓
UI Update (Consumer Widget)
```

## Arquitetura

A aplicação segue a **Clean Architecture** com separação de responsabilidades:

- **Presentation**: UI, páginas, widgets, e state management (Riverpod)
- **Domain**: Entidades, interfaces de repositórios e lógica de negócio
- **Data**: Implementação de repositórios, datasources e modelos

Para detalhes completos, veja [ARCHITECTURE.md](ARCHITECTURE.md).

## Troubleshooting

### Firebase não conecta
- Verifique credenciais em `firebase_options.dart`
- Confirme que arquivo `google-services.json` está no diretório correto
- Verifique regras de firestore (modo Blaze)

### API TMDB retorna 401
- Verifique que a chave API está correta em `app_constants.dart`
- Confirm que a chave não expirou
- Teste a chave em: https://www.themoviedb.org/settings/api/request

### Erro ao compilar APK
```bash
flutter clean
flutter pub run build_runner build --delete-conflicting-outputs
flutter build apk --release
```

## Licença

Este projeto está licenciado sob a MIT License.

---

**Desenvolvido com ❤️ em Flutter**
