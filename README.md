# Copa

App de palpites da Copa. Originalmente escrito em **Ionic/Angular**, foi convertido para **Flutter** seguindo o [guia oficial de arquitetura de app do Flutter](https://docs.flutter.dev/app-architecture/guide) (MVVM + Repository).

O código Ionic original foi preservado em `legacy_ionic/` para referência.

## Firebase

O app usa o projeto Firebase `copa-app-9057a` para autenticação (email/senha) e Cloud Firestore.

Para Web as credenciais já estão embutidas em `lib/config/firebase_options.dart` — os valores são os mesmos que já existiam no `legacy_ionic/src/app/app.module.ts` e, por serem chaves Web públicas, é seguro mantê-las em repositório (a segurança é feita via Firebase Security Rules).

Para gerar os arquivos nativos para Android (`google-services.json`) e iOS (`GoogleService-Info.plist`), rode:

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=copa-app-9057a
```

Isso vai sobrescrever `lib/config/firebase_options.dart` com os AppIDs reais das plataformas nativas.

## Estrutura

```
lib/
├── main.dart                          # bootstrap + providers
├── config/                            # firebase_options, theme
├── routing/                           # go_router
├── domain/models/                     # entidades
├── data/
│   ├── services/                      # wrappers Firebase/HTTP
│   └── repositories/                  # API usada pelas ViewModels
└── ui/
    ├── core/ui/                       # widgets compartilhados
    └── <feature>/{view,view_model}/   # signin, signup, dashboard, profile,
                                       # palpite, resultado, aposta, campeonato
```

## Rodando

Instale o Flutter (>= 3.41) e verifique com `flutter doctor`.

```bash
flutter pub get
flutter run -d chrome          # Web
flutter run -d <device-id>     # Android/iOS (depois do flutterfire configure)
```

## Testes e análise estática

```bash
flutter analyze
flutter test
```

## Coleções Firestore utilizadas

- `users/<uid>`: perfil do usuário (name, nickname, slug, email, position, total, round)
- `rounds/*`: rodadas do campeonato (round, name, closed, next, prev)
- `hunches/<slug>/<round>/<matchId>`: palpites do usuário por partida
- `resultados/<round>/<round>/<matchId>`: resultados oficiais por partida
- `campeonato/*`: ranking agregado

As partidas são buscadas em `https://www.sofascore.com/u-tournament/16/season/<seasonId>/matches/round/<round>`.
