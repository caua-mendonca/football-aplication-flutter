# BUILDING AND DEPLOYING

## Pré-requisitos para Build

1. **Flutter instalado** (3.24.0+)
2. **Android SDK** (compilação)
3. **Firebase configurado** (credenciais)
4. **TMDB API Key** (chave ativa)

## Configuração Antes do Build

### 1. Firebase Configuration

1. **Criar projeto Firebase**:
   - Acesse [Firebase Console](https://console.firebase.google.com/)
   - Click "Criar projeto"
   - Nome: "football-movies-app"
   - Ativar Google Analytics (opcional)

2. **Habilitar Authentication**:
   - Na console: Authentication → Começar
   - Email/Password → Habilitar
   - Google → Habilitar

3. **Habilitar Firestore**:
   - Firestore Database → Criar banco de dados
   - Modo: **Blaze** (essencial para uso real)
   - Localização: Próxima à sua região

4. **Obter credenciais Android**:
   - Projeto → Configurações → Apps → Android
   - Nome do pacote: `com.football.movies` (ou ajuste em `android/app/build.gradle`)
   - Baixar `google-services.json`
   - Colar em `android/app/google-services.json`

5. **Atualizar `firebase_options.dart`**:
   ```dart
   static const FirebaseOptions android = FirebaseOptions(
     apiKey: 'COPIA_DO_API_KEY',
     appId: 'COPIA_DO_APP_ID',
     // ... (outros campos)
   );
   ```

### 2. TMDB API Key

1. Acesse https://www.themoviedb.org/settings/api
2. Copie sua **API Key (v3 auth)**
3. Atualize em `lib/core/constants/app_constants.dart`:
   ```dart
   static const String tmdbApiKey = 'SEU_TMDB_API_KEY';
   ```

## Build para Android

### APK Release (Instalável em qualquer device)

```bash
# Limpar builds anteriores
flutter clean

# Regenerar código
flutter pub run build_runner build --delete-conflicting-outputs

# Build APK release
flutter build apk --release

# APK gerado em:
# build/app/outputs/flutter-apk/app-release.apk
```

**Tamanho esperado**: ~60-80 MB

### Instalação em Device

```bash
# Via USB (device conectado)
flutter install -d device-name

# Ou manualmente
adb install build/app/outputs/flutter-apk/app-release.apk
```

### App Bundle (Para Google Play Store - futuro)

```bash
flutter build appbundle --release

# Gerado em:
# build/app/outputs/bundle/release/app-release.aab
```

## Troubleshooting

### Erro: "No matching cloud tag exists"

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Erro: "Connection timeout" ao compilar

```bash
# Aumentar timeout dart pub
dart pub get --verbose
```

### Firebase não funciona em device

1. Verifique `google-services.json` está correto
2. Confirme que credenciais no `firebase_options.dart` correspondem
3. Teste em emulador primeiro

### APK muito grande (>150MB)

Debug symbols. Remover com:
```bash
flutter build apk --release --split-debug-info=build/app/outputs/symbols
```

## Deployment para GitHub Releases

1. **Criar Release no GitHub**:
   ```bash
   git tag -a v1.0.0 -m "v1.0.0 - Initial Release"
   git push origin v1.0.0
   ```

2. **Upload APK**:
   - Ir para GitHub → Releases → Create Release
   - Tag: v1.0.0
   - Título: "Football Movies App v1.0.0"
   - Descrição: Feature list
   - Upload do APK

## Otimizações

### Production Build Flags
```bash
flutter build apk --release \
  --dart-define=DEFINE_FLUTTER_LOCAL_NOTAZIATIONS=false \
  --obfuscate \
  --split-debug-info=build/app/outputs/symbols
```

### Reduzir tamanho APK
```bash
# Ativar shrinking de recursos
# Em: android/app/build.gradle
release {
  shrinkResources true
  minifyEnabled true
  proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
}
```

## Versioning

Atualize em `pubspec.yaml`:
```yaml
version: 1.0.0+1  # major.minor.patch+buildNumber
```

## Publishing Checklist

- [ ] Todas as credenciais configuradas
- [ ] Build local funciona
- [ ] Teste em emulador Android
- [ ] Teste em device físico (se possível)
- [ ] README.md atualizado
- [ ] ARCHITECTURE.md revisado
- [ ] Screenshots adicionadas
- [ ] .gitignore configurado
- [ ] Sem arquivos de credenciais no git
- [ ] Tag de versão criada
- [ ] Release no GitHub com APK
- [ ] Link de download no README

---

**Próximos passos**: 
1. Publicar na Google Play Store (requer conta de desenvolvedor)
2. Implementar testes automatizados
3. Adicionar analytics
4. CI/CD com GitHub Actions
