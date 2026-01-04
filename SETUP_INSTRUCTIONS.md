# 🚀 Instruções de Configuração - App Delivery

## Pré-requisitos

- Flutter 3.0+ instalado
- Dart 3.0+
- Android Studio / Xcode (para emulador)
- Git

## Instalação

### 1. Instalar Dependências
```bash
cd App-de-Delivery
flutter pub get
```

### 2. Configurar Variáveis de Ambiente
Edite `lib/core/config/env.dart`:
```dart
class Env {
  static const String baseUrl = 'https://seu-api.com'; // Seu backend
  static const String apiKey = 'sua-chave-api';
  static const String fcmSenderId = '123456789';
}
```

### 3. Firebase (Opcional - Notificações)
```bash
flutter pub add firebase_core firebase_messaging
flutterfire configure
```

### 4. Executar o Aplicativo
```bash
flutter run
```

### 5. Build Production
```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## Estrutura de Pastas

```
lib/
├── core/                 # Camada de Infraestrutura
│   ├── config/          # Configurações
│   ├── network/         # HTTP Cliente (Dio)
│   ├── storage/         # Armazenamento Local
│   ├── utils/           # Utilidades
│   └── errors/          # Exceções e Falhas
│
├── features/            # Funcionalidades
│   ├── auth/            # Autenticação
│   ├── products/        # Produtos
│   ├── cart/            # Carrinho
│   ├── orders/          # Pedidos
│   └── notifications/   # Notificações
│
└── main.dart           # Entrada do App
```

## Dependências Principais

| Pacote | Versão | Uso |
|--------|--------|-----|
| flutter_riverpod | 2.4.0 | Gerenciamento de Estado |
| go_router | 12.0.0 | Navegação |
| dio | 5.3.1 | HTTP Client |
| flutter_secure_storage | 9.0.0 | Armazenamento Seguro |
| firebase_messaging | 14.6.0 | Push Notifications |
| intl | 0.19.0 | Internacionalização |
| cached_network_image | 3.3.0 | Cache de Imagens |

## Arquitetura (Clean Architecture)

Cada feature segue o padrão de 3 camadas:

### Domain (Lógica de Negócio)
```
entities/        # Modelos de negócio puros
repositories/    # Contratos abstratos
usecases/        # Casos de uso
```

### Data (Persistência e Rede)
```
datasources/     # APIs e Storage
models/          # Modelos serializáveis
repositories/    # Implementação concreta
```

### Presentation (UI)
```
pages/           # Telas
widgets/         # Componentes
providers/       # Estado (Riverpod)
```

## Padrões de Código

### Use Cases (Lógica de Negócio)
```dart
class MinhaUseCase {
  Future<Either<Failure, Sucesso>> call(Parametros params) async {
    // Validar
    // Executar
    // Tratar erros
  }
}
```

### Providers (Estado com Riverpod)
```dart
final meuProvider = StateNotifierProvider<MeuNotifier, MeuState>(
  (ref) => MeuNotifier(),
);

class MeuNotifier extends StateNotifier<MeuState> {
  MeuNotifier() : super(const MeuState.initial());
  
  Future<void> meuMetodo() async {
    // Lógica
  }
}
```

### Widgets (UI)
```dart
class MeuWidget extends ConsumerWidget {
  const MeuWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(meuProvider);
    return // UI
  }
}
```

## Tratamento de Erros

O projeto usa o padrão **Result** para tratamento de erros:

```dart
// Use Case
Future<Either<Failure, Success>> minhaAcao() async {
  try {
    final resultado = await repository.fazer();
    return Right(resultado);
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));
  }
}

// Widget
final resultado = ref.watch(meuProvider);
resultado.when(
  (failure) => Text('Erro: ${failure.message}'),
  (sucesso) => Text('Sucesso: $sucesso'),
);
```

## Autenticação

### Login
1. Usuário insere email e senha
2. `LoginUseCase` valida e chama repository
3. Repository faz POST para `/auth/login`
4. Token é salvo em **Secure Storage**
5. User é redirecionado para `/products`

### Tokens
- **Access Token**: Enviado em cada request (Authorization: Bearer TOKEN)
- **Refresh Token**: Usado para renovar access token
- **Token Expiry**: Verificado antes de cada request

## Dados Locais vs Remotos

| Feature | Armazenamento | Razão |
|---------|---------------|-------|
| **Cart** | Local (JSON) | Persistência sem sincronização |
| **Orders** | Remoto (API) | Sincronização em tempo real |
| **Products** | Remoto (API) | Dados do servidor |
| **Auth** | Seguro (Token) | Dados sensíveis |

## Testing

### Unit Tests (Use Cases e Repositories)
```bash
flutter test test/features/auth/domain/usecases/login_usecase_test.dart
```

### Widget Tests
```bash
flutter test test/features/auth/presentation/pages/login_page_test.dart
```

### Integration Tests
```bash
flutter test integration_test/app_test.dart
```

## Logs e Debug

O projeto usa o pacote `logger` para logging estruturado:

```dart
import 'package:logger/logger.dart';

final logger = Logger();

logger.d('Debug'); // Debug
logger.i('Info');  // Info
logger.w('Warn');  // Warning
logger.e('Error'); // Error
```

Logs de HTTP são automáticos via `LoggingInterceptor`.

## Deploy

### Play Store (Android)
```bash
flutter build appbundle
```

### App Store (iOS)
```bash
flutter build ipa
```

### Web
```bash
flutter build web --release
```

## Troubleshooting

### Erro: "flutter: command not found"
```bash
export PATH="$PATH:$HOME/flutter/bin"
```

### Erro: "Dio request cancelled"
- Verifique `lib/core/config/env.dart` - URL correta?
- Verifique conexão de rede
- Verifique firewall

### Erro: "Token inválido"
- Verifique se token não expirou
- Limpe Secure Storage: `flutter run --dart-define=CLEAR_STORAGE=true`

### Build falha
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

## Contato

Para dúvidas ou problemas, consulte a documentação:
- `README.md` - Visão geral
- `QUICK_START.md` - Início rápido
- `PROJECT_STATUS.md` - Status detalhado
- `FILES_MANIFEST.md` - Lista de arquivos

---

**Projeto criado com ❤️ seguindo Clean Architecture**
