# Screenshots da Aplicação

## Telas do App Football Movies

### Autenticação

#### 1. Splash Screen (01_splash)
- Tela de carregamento inicial
- Verifica estado de autenticação
- Redireciona para login ou home

#### 2. Login (02_login)
- Entrada de email e senha
- Validação de formulário
- Link para criar nova conta
- Integração com Firebase Auth

#### 3. Registro (03_register)
- Cadastro de novo usuário
- Nome, email e confirmação de senha
- Validação de segurança (mín. 6 caracteres)
- Redirecionamento para home após sucesso

### Filmes

#### 4. Home - Lista de Filmes (04_home)
- Grid de filmes populares
- Barra de busca
- Botões de navegação (Home, Favoritos, Logout)
- Carregamento de 20 filmes por página

#### 5. Busca de Filmes (05_search)
- Busca em tempo real (query: "futebol", "soccer", etc)
- Filmes filtrados por termo
- Cache de resultados
- Opção para limpar busca

#### 6. Detalhes do Filme (06_detail)
- Poster do filme em tamanho grande
- Imagem de fundo (backdrop)
- Título, data de lançamento, rating
- Sinopse completa
- Botão para adicionar/remover de favoritos
- Botão de compartilhar
- Informações de popularidade

### Favoritos

#### 7. Lista de Favoritos (07_favorites)
- Grid de filmes favoritados pelo usuário
- Sincronização com Firestore
- Botão para remover do favorito (coração preenchido)
- Redirecionamento para detalhes ao clicar

---

## Como Adicionar Screenshots

1. Execute a aplicação no emulador/device:
   ```bash
   flutter run
   ```

2. Navegue pelas telas
3. Tire screenshots usando:
   - **Emulador**: Ferramentas do Android Studio ou `adb shell screencap`
   - **Device físico**: Pressione Botão de Ligar + Volume Baixo

4. Salve os screenshots em formato PNG nesta pasta
5. Renomeie conforme padrão: `0X_nome.png`

---

## Requisitos para Screenshots

- Resolução: 1080 x 2160 (9:18) para realismo
- Formato: PNG
- Tamanho máximo: 2MB cada
- Temas: Dark (compatível com tema da app)

---

**Nota**: Screenshots devem ser representativos de dado real da TMDB API.
