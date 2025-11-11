# Estrutura de Pastas do Projeto Flutter: `projeto_perguntas`

Abaixo está o que cada pasta e arquivo representa dentro do projeto.

---

### `.dart_tool/`
Criada automaticamente pelo Flutter e ferramentas como `build_runner`.  
Armazena arquivos temporários, cache e configurações internas do Dart.

**Não deve ser enviada para o GitHub.**  
Ela é reconstruída sempre que o projeto é compilado.

---

### `.idea/`
Configurações internas da IDE (Android Studio/IntelliJ).  
Não influencia a lógica do projeto, apenas preferências da máquina.

Recomendado ignorar no Git.

---

### `android/`
Projeto nativo Android.  
Contém:
- Manifesto do aplicativo
- Configurações Gradle
- Arquivos específicos do Android
- Ícone do app para Android

É usado quando o app roda em dispositivos Android.

---

### `build/`
Pasta gerada automaticamente durante a compilação.  
Guarda arquivos temporários e o resultado do build.

**Não deve ir para o GitHub**, pois é recriada sempre.

---

### `ios/`
Projeto nativo para iOS (iPhone/iPad).  
Contém:
- Configurações do Xcode
- Permissões do app no iOS
- Recursos específicos da plataforma

---

### `lib/`
Onde fica o **código Dart do aplicativo**.

Inclui:
- `main.dart` (ponto de entrada do app)
- Widgets
- Telas e lógicas do aplicativo
- Outras estruturas da aplicação

Essa é a pasta onde você programa.

---

### `linux/`, `macos/`, `windows/`
Projetos nativos para execução do app no **desktop**.  
Só são usados se o suporte a desktop estiver habilitado.

---

### `test/`
Contém testes automatizados (unitários ou de widget).  
Por padrão possui um teste exemplo.

---

### `web/`
Arquivos necessários para executar o app em um navegador (Flutter Web).  
Contém HTML, JS e configurações web.

---

### `.gitignore`
Lista as pastas e arquivos que **não devem ser enviados ao GitHub**, como:
- `.dart_tool/`
- `build/`
- `.idea/`

Mantém o repositório limpo e leve.

---

### `.metadata`
Armazena informações internas de versão e controle do Flutter relacionadas ao projeto.

---

### `analysis_options.yaml`
Opcional.  
Define **regras de estilo, formatação e warnings** para o código Dart.

Se não existir, o Flutter usa configurações padrão.

---

### `projeto_perguntas.iml`
Arquivo interno de configuração do projeto para o IntelliJ/Android Studio.  
Não altera a lógica do aplicativo.

---

### `pubspec.yaml`
Arquivo de configuração central do projeto.  
Nele você define:
- Nome e versão do app
- Dependências (`flutter pub add`)
- Imagens, fontes e assets
- Informações gerais do projeto

---

### `pubspec.lock`
Gerado automaticamente.  
Registra as versões exatas das dependências instaladas, garantindo compatibilidade no time/projeto.

---

## Resumo Rápido

| Pasta / Arquivo | Função |
|---|---|
| `lib/` | Onde fica o código do app |
| `android/` e `ios/` | Projetos nativos por plataforma |
| `build/` | Resultado de builds (não deve ser commitado) |
| `pubspec.yaml` | Gerencia dependências e recursos do app |
| `.dart_tool/` e `.idea/` | Pastas internas (ignorar no Git) |

