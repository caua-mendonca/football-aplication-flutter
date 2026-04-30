# Football Movies App - Arquitetura

## Visão Geral

A aplicação Football Movies segue os princípios de **Clean Architecture** com uma clara separação de responsabilidades entre camadas. Isso permite fácil testabilidade, manutenção e escalabilidade.

## Diagrama de Arquitetura

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER                           │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────────┐ │
│  │ Pages        │ │ Widgets      │ │ Riverpod Providers       │ │
│  │ - SplashPage │ │ - MovieCard  │ │ - authProvider           │ │
│  │ - LoginPage  │ │ - ErrorWidget│ │ - moviesProvider         │ │
│  │ - HomePage   │ │ - LoadingW.  │ │ - favoritesProvider      │ │
│  │ - DetailPage │ └──────────────┘ └──────────────────────────┘ │
│  └──────────────┘                                                │
│                     ↓                                            │
│            StateNotifier / Consumer                             │
└─────────────────────────────────────────────────────────────────┘
                        ↓ (Riverpod)
┌─────────────────────────────────────────────────────────────────┐
│                    DOMAIN LAYER                                 │
│  ┌──────────────────┐ ┌──────────────────┐ ┌────────────────┐  │
│  │ Entities         │ │ Repository Ifaces│ │ Exceptions     │  │
│  │ - User           │ │ - AuthRepo       │ │ - AppException │  │
│  │ - Movie          │ │ - MoviesRepo     │ │ - NetworkExc.  │  │
│  │ - Favorite       │ │ - FavoritesRepo  │ │ - FirebaseExc. │  │
│  └──────────────────┘ └──────────────────┘ └────────────────┘  │
│                                                                  │
│            (Define interfaces, não implementação)               │
└─────────────────────────────────────────────────────────────────┘
                        ↓ (Dependency Injection)
┌─────────────────────────────────────────────────────────────────┐
│                    DATA LAYER                                   │
│  ┌──────────────────┐ ┌──────────────────┐ ┌────────────────┐  │
│  │ Datasources      │ │ Repositories     │ │ Models         │  │
│  │ - FirebaseAuthDS │ │ - AuthRepoImpl    │ │ - MovieModel   │  │
│  │ - TmdbDatasource │ │ - MoviesRepoImpl  │ │ (JSON Seri.)   │  │
│  │ - Firestore DS   │ │ - FavoritesRI    │ │ (Freezed)      │  │
│  └──────────────────┘ └──────────────────┘ └────────────────┘  │
│                                                                  │
│    (Implementa interfaces do Domain, acessa APIs/Firebase)      │
└─────────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────────┐
│                    CORE LAYER                                   │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────────────────┐ │
│  │ Network      │ │ Constants    │ │ Exceptions               │ │
│  │ - ApiClient  │ │ - API URLs   │ │ - Custom exceptions      │ │
│  │ (Dio)        │ │ - API Key    │ │                          │ │
│  │ - Interceptors│ │ - Timeouts  │ │                          │ │
│  └──────────────┘ └──────────────┘ └──────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────────┐
│               EXTERNAL SERVICES                                 │
│  ┌──────────────┐          ┌──────────────┐                    │
│  │  Firebase    │          │   TMDB API   │                    │
│  │ - Auth       │          │ - Search     │                    │
│  │ - Firestore  │          │ - Details    │                    │
│  └──────────────┘          └──────────────┘                    │
└─────────────────────────────────────────────────────────────────┘
```

## Camadas Detalhadas

### 1. PRESENTATION LAYER

**Responsabilidade**: Renderizar UI e gerenciar interação com usuário.

**Componentes**:

- **Pages**: Telas completas da aplicação
  - `SplashPage`: Verifica estado de autenticação
  - `LoginPage`: Formulário de login
  - `RegisterPage`: Formulário de registro
  - `HomePage`: Lista de filmes com busca
  - `MovieDetailPage`: Detalhes completos do filme
  - `FavoritesPage`: Lista de filmes favoritados

- **Widgets**: Componentes reutilizáveis
  - `MovieCard`: Card para exibição de filme
  - `LoadingWidget`: Indicador de carregamento
  - `ErrorWidget`: Exibição de erro com retry
  - `EmptyWidget`: Estado vazio

- **Providers (Riverpod)**: Gerenciam estado reativo
  - `authNotifierProvider`: Ações de autenticação
  - `moviesProvider`: Filmes populares/filtrados
  - `searchMoviesProvider`: Busca de filmes
  - `favoritesNotifierProvider`: Ações de favoritos
  - `isFavoriteProvider`: Verificar se é favorito

**Fluxo**:
```
User Interaction → Consumer Widget → Riverpod Provider → Repository
                          ↑                    ↓
                    UI Update ← AsyncValue.when()
```

---

### 2. DOMAIN LAYER

**Responsabilidade**: Define interfaces e representações de domínio. Não possui dependências externas.

**Componentes**:

- **Entities**: Representações puras do domínio
  ```dart
  class User {
    final String uid;
    final String email;
    final String? displayName;
  }
  
  class Movie {
    final int id;
    final String title;
    final String? overview;
    // ...
  }
  ```

- **Repository Interfaces**: Definem contratos
  ```dart
  abstract class AuthRepository {
    Future<User> login({required String email, required String password});
    Future<User> signUp({...});
    Future<void> logout();
    Stream<User?> get authStateChanges;
  }
  ```

- **Custom Exceptions**: Tratamento de erros específicos do domínio
  ```dart
  abstract class AppException implements Exception {}
  class NetworkException extends AppException {}
  class FirebaseException extends AppException {}
  ```

**Princípio**: A camada Domain não sabe como os dados são obtidos, apenas define o "contrato".

---

### 3. DATA LAYER

**Responsabilidade**: Implementar repositórios e acessar dados de fisicamente.

**Componentes**:

- **DataSources**: Acessam APIs/Firebase
  ```dart
  class FirebaseAuthDatasource implements AuthRepository {
    Future<User> login({required String email, required String password}) {
      // Integração com Firebase Auth
    }
  }
  
  class TmdbDatasource {
    Future<List<MovieModel>> searchMovies({required String query}) {
      // Chamada HTTP para TMDB
    }
  }
  ```

- **Repositories (Implementação)**: Implementam interfaces do Domain
  ```dart
  class MoviesRepositoryImpl implements MoviesRepository {
    final TmdbDatasource tmdbDatasource;
    
    @override
    Future<List<Movie>> searchMovies({required String query}) async {
      final models = await tmdbDatasource.searchMovies(query: query);
      return models.map((m) => m.toEntity()).toList();
    }
  }
  ```

- **Models**: DTOs com serialização JSON/Freezed
  ```dart
  @freezed
  class MovieModel with _$MovieModel {
    const factory MovieModel({
      required int id,
      required String title,
      @JsonKey(name: 'poster_path') String? posterPath,
    }) = _MovieModel;
    
    factory MovieModel.fromJson(Map<String, dynamic> json) => 
      _$MovieModelFromJson(json);
    
    Movie toEntity() => Movie(id: id, title: title, ...);
  }
  ```

**Fluxo de Transformação**:
```
API Response (JSON) 
    ↓
MovieModel.fromJson()
    ↓
Model (com dados do API)
    ↓
model.toEntity()
    ↓
Movie Entity (sem dependências externas)
    ↓
Apresentação GUI
```

---

### 4. CORE LAYER

**Responsabilidade**: Funcionalidades compartilhadas e configurações globais.

**Componentes**:

- **ApiClient**: Cliente HTTP centralizado
  ```dart
  class ApiClient {
    final Dio _dio;
    
    Future<Map<String, dynamic>> get(String path, {Map<String, dynamic>? query}) {
      // Adiciona API key automaticamente
      // Trata erros consistentemente
      // Logging de requisições
    }
  }
  ```

- **Exceptions**: Exceções da aplicação
  ```dart
  class NetworkException extends AppException {}
  class TimeoutException extends AppException {}
  class ParseException extends AppException {}
  ```

- **Constants**: Config da aplicação
  ```dart
  class AppConstants {
    static const String tmdbBaseUrl = '...';
    static const String tmdbApiKey = '...';
    static const Duration apiTimeout = Duration(seconds: 30);
  }
  ```

---

## Fluxo de Dados Completo

**Exemplo: Usuário busca um filme**

```
1. HomePageState → textField onChanged → ref.read(searchQueryProvider)
                                              ↓
2. searchQueryProvider → Widget rebuilds → ref.watch(moviesProvider)
                                              ↓
3. moviesProvider → verifica searchQuery → ref.watch(searchMoviesProvider)
                                              ↓
4. FutureProvider → moviesRepository.searchMovies()
                                              ↓
5. MoviesRepositoryImpl → tmdbDatasource.searchMovies()
                                              ↓
6. TmdbDatasource → apiClient.get('/search/multi', {query: ...})
                                              ↓
7. ApiClient/Dio → HTTP GET para TMDB API
                                              ↓
8. TMDB responds → JSON response
                                              ↓
9. MovieModel.fromJson() → Parse JSON
                                              ↓
10. toEntity() → Movie entities puras
                                              ↓
11. FutureProvider returns List<Movie>
                                              ↓
12. HomePage Consumer → AsyncValue.when() → GridView atualiza
                                              ↓
13. User vê filmes na tela
```

---

## State Management (Riverpod)

### Tipos de Providers Usados

1. **FutureProvider**: Para operações async
   ```dart
   final moviesProvider = FutureProvider((ref) async {
     return await ref.watch(repositoryProvider).getMovies();
   });
   ```

2. **StreamProvider**: Para streams (real-time)
   ```dart
   final authStateProvider = StreamProvider((ref) {
     return ref.watch(authDatasource).authStateChanges;
   });
   ```

3. **StateProvider**: Para estado simples
   ```dart
   final searchQueryProvider = StateProvider((ref) => '');
   ```

4. **StateNotifierProvider**: Para lógica com múltiplas ações
   ```dart
   final authNotifierProvider = StateNotifierProvider((ref) {
     return AuthNotifier(ref.watch(authDatasource));
   });
   ```

### Consumindo Providers

Em Widgets:
```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(moviesProvider);
    return state.when(
      loading: () => LoadingWidget(),
      error: (err, st) => ErrorWidget(message: err.toString()),
      data: (movies) => ListView(children: [
        for (var m in movies) MovieCard(movie: m),
      ]),
    );
  }
}
```

---

## Controle de Erro

A aplicação trata erros em múltiplas camadas:

```dart
// CORE LAYER - Exceções customizadas
try {
  // Operação HTTP
} catch (e) {
  if (e.type == TimeoutException) {
    throw TimeoutException('Requisição expirou');
  }
}

// DATA LAYER - Converte para domínio
try {
  final data = await datasource.get();
} catch (e as AppException) {
  throw NetworkException('Erro: ${e.message}');
}

// PRESENTATION LAYER - UI feedback
data.whenError((error, stackTrace) {
  ScaffoldMessenger.show(SnackBar(
    content: Text(error.message),
  ));
})
```

---

## Dependency Injection

Todos os Providers gerenciam dependências automaticamente:

```dart
// Firebase Auth Datasource
final firebaseAuthProvider = Provider((ref) => FirebaseAuth.instance);
final authDatasourceProvider = Provider((ref) => 
  FirebaseAuthDatasource(firebaseAuth: ref.watch(firebaseAuthProvider))
);

// Movies Repository
final apiClientProvider = Provider((ref) => ApiClient());
final tmdbDatasourceProvider = Provider((ref) => 
  TmdbDatasource(ref.watch(apiClientProvider))
);
final moviesRepositoryProvider = Provider((ref) => 
  MoviesRepositoryImpl(ref.watch(tmdbDatasourceProvider))
);
```

Riverpod gerencia ciclo de vida automaticamente.

---

## Benefícios da Arquitetura

✅ **Testabilidade**: Cada camada pode ser testada independentemente  
✅ **Manutenibilidade**: Responsabilidades bem definidas  
✅ **Escalabilidade**: Fácil adicionar novas features  
✅ **Reusabilidade**: Componentes desacoplados  
✅ **Independência**: Domain não depende de framework  

---

## Padrões de Design Utilizados

- **Repository Pattern**: Abstração do acesso a dados
- **Dependency Injection**: Injetar dependências via Riverpod
- **MODEL → ENTITY**: Separar dados externos de domínio
- **Layered Architecture**: Separação clara de responsabilidades
- **State Management**: Riverpod para reatividade
- **Provider Pattern**: Riverpod Providers

---

## Referências Externas

- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Riverpod](https://riverpod.dev/)
- [GoRouter](https://pub.dev/packages/go_router)
