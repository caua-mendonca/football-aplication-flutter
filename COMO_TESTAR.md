# 🚀 Como Testar a Aplicação Football Movies

## ✅ Status Atual

- ✅ Flutter SDK configurado (3.24.0)
- ✅ Todas as dependências instaladas (114 packages)
- ✅ Firebase configurado com credenciais reais
- ✅ TMDB API Key adicionada (935a16d9565ef1681bf6be7472d050bb)
- ✅ Clean Architecture implementada
- ✅ Código gerado pelo build_runner
- ✅ Git versionado (3 commits)

---

## 🧪 Opções de Teste

### **Opção 1️⃣: Test na Web (MAIS RÁPIDO) ⭐**

```bash
cd c:\Users\devca\Documents\Fluter-Aplication
flutter run -d chrome
```

**Vantagens:**
- ✅ Testa rapidamente
- ✅ Sem necessidade de emulador
- ✅ Debug fácil no DevTools

**O que testar:**
1. Tela de splash (deve aparecer e redirecionar)
2. Tela de login (Firebase Auth)
3. Criar conta nova
4. Login com email/senha
5. Busca de filmes (TMDB API)
6.Favoritos (Firestore)

---

### **Opção 2️⃣: Android Emulator**

#### Pré-requisitos:
```bash
# Verificar emuladores disponíveis
flutter emulators

# Listar e iniciar emulador (se tiver Android Studio)
flutter emulators --launch <nome_do_emulador>
```

#### Executar no emulador:
```bash
cd c:\Users\devca\Documents\Fluter-Aplication
flutter run
```

---

### **Opção 3️⃣: Android Device (Dispositivo Real)**

#### Passos:
1. Conecte seu celular Android via USB
2. Ative "Modo de Desenvolvedor" nas configurações do celular
3. Autorize a conexão USB  
4. Rode:

```bash
cd c:\Users\devca\Documents\Fluter-Aplication
flutter run
```

---

### **Opção 4️⃣: Windows Desktop**

```bash
cd c:\Users\devca\Documents\Fluter-Aplication
flutter run -d windows
```

**Requisitos:**
- Visual Studio Build Tools ou MSVC instalado
- CMake

---

## 🔍 Checklist de Testes

### **Teste 1: Autenticação (Firebase Auth)**
```
[ ] Splash screen aparece e redireciona
[ ] Tela de login vazia ao iniciar
[ ] Link "Criar conta" funciona
[ ] Registro com email/senha funcionando
[ ] Login após registro funciona
[ ] Logout funciona
[ ] Volta ao login após logout
```

### **Teste 2: Busca de Filmes (TMDB API)**
```
[ ] HomePage mostra filmes populares
[ ] Search box funciona
[ ] Digitando "futebol" retorna resultados
[ ] Cards dos filmes exibem poster corretamente
[ ] Rating exibido corretamente
```

### **Teste 3: Detalhes do Filme**
```
[ ] Clicar em filme abre detalhes
[ ] Backdrop image aparece
[ ] Sinopse exibida corretamente
[ ] Rating e data de lançamento aparecem
[ ] Botão "Adicionar aos Favoritos" funciona
[ ] Botão de compartilhar funciona
```

### **Teste 4: Favoritos (Firestore)**
```
[ ] Clicar em ❤️ adiciona aos favoritos
[ ] Ícone muda de cor (confirmação)
[ ] Ir para aba "Favoritos" 
[ ] Filme aparecer na lista de favoritos
[ ] Pode remover dos favoritos
[ ] Dados persistem após logout/login
```

### **Teste 5: Navegação**
```
[ ] Menu bottom navigation funciona
[ ] HomeTab mostra filmes
[ ] FavoritesTab mostra favoritos
[ ] ProfileTab mostra info do usuário
[ ] GoRouter navegando corretamente
```

---

## 📊 Logs e Debug

### **Ver logs em tempo real:**
```bash
flutter logs
```

### **Android Logs (via adb):**
```bash
adb logcat | grep covid.football
```

### **Ver erros de Firebase:**
- Abra: [Firebase Console](https://console.firebase.google.com/)
- Vá em: Firestore Database > Logs

### **Ver erros de TMDB:**
- Verifique no `flutter logs` por "TMDB" ou "api_error"

---

## 🏗️ Build para Produção

### **APK Release (Android)**
```bash
flutter build apk --release
# Saída: build/app/outputs/apk/release/app-release.apk
```

### **App Bundle (Google Play)**
```bash
flutter build appbundle --release
# Saída: build/app/outputs/bundle/release/app-release.aab
```

### **Windows Installer**
```bash
flutter build windows --release
# Saída: build/windows/runner/Release/football_movies_app.exe
```

---

## 🐛 Resolução de Problemas

### **"Cannot run with sound null safety"**
```bash
flutter run --no-sound-null-safety
```

### **"No devices"**
```bash
flutter emulators --launch <nome>
# ou conecte um dispositivo Android
```

### **"Build gradle failed"**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

### **"Firebase initialization failed"**
- Verifique `google-services.json` está em `android/app/`
- Verifique credenciais em `firebase_options.dart`

### **"TMDB API key invalid"**
- Verifique a chave em `lib/core/constants/app_constants.dart`
- Confirme em https://www.themoviedb.org/settings/api

### **"Firestore connection error"**
- Verifique regras de segurança em Firebase Console
- Confirme que usuário está autenticado

---

## 🎥 Capturando Screenshots

### **Flutter Screenshots:**
```bash
flutter screenshot --out build/screenshot.png
```

### **Captura manualmente:**
1. Abra a app
2. Naveg até a tela desejada
3. Print Screen (Windows)
4. Colhe em: `screenshots/`

---

## 📱 Próximas Etapas

1. ✅ Testes iniciais (opção 1️⃣ ou 2️⃣)
2. ⏳ Validar todos os checklist
3. ⏳ Capturar 5-6 screenshots
4. ⏳ Build APK release
5. ⏳ Criar GitHub release com APK

---

## 💾 Recursos

| Recurso | Link |
|---------|------|
| Firebase Console | https://console.firebase.google.com/ |
| TMDB API Docs | https://developer.themoviedb.org/ |
| Flutter Debugging | https://flutter.dev/docs/testing/debugging |
| Riverpod Docs | https://riverpod.dev/ |

