# 🚀 Challenge Vision - Gestão Inteligente de Projetos

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white" alt="iOS">
</div>

## 📋 Sobre o Projeto

O **Challenge Vision** é uma aplicação mobile desenvolvida em Flutter para gestão inteligente de projetos. A aplicação permite que usuários criem, organizem e acompanhem seus projetos de forma intuitiva, com recursos avançados de categorização, filtros e sincronização em nuvem.

### 🎯 Objetivo Principal
Facilitar a gestão de projetos através de uma interface moderna e funcionalidades inteligentes, permitindo que usuários organizem suas ideias e projetos de forma eficiente.

## 🛠️ Tecnologias Utilizadas

### **Frontend (Mobile)**
- **Flutter 3.29.2** - Framework de desenvolvimento mobile multiplataforma
- **Dart** - Linguagem de programação
- **Material Design** - Design system do Google

### **Backend & Serviços**
- **Firebase Authentication** - Autenticação de usuários
- **Cloud Firestore** - Banco de dados NoSQL em nuvem
- **Firebase Core** - Serviços base do Firebase

### **Armazenamento Local**
- **Hive** - Banco de dados local NoSQL para Flutter
- **Hive Flutter** - Integração do Hive com Flutter

### **Outras Dependências**
- **fl_chart** - Gráficos e visualizações
- **share_plus** - Compartilhamento de conteúdo
- **json_annotation** - Anotações para serialização JSON
- **build_runner** - Geração de código

## 📱 Funcionalidades

### 🔐 **Autenticação**
- Login com email e senha
- Registro de novos usuários
- Recuperação de senha
- Tela de splash com animação da logo

### 📊 **Gestão de Projetos**
- **Criação de Projetos**: Nome, categoria, descrição, status
- **Categorias**: Inovação, Pesquisa, Desenvolvimento, Melhoria
- **Status**: Pendente, Em Andamento, Finalizado, Cancelado
- **Sistema de Rating**: Avaliação de 1 a 5 estrelas
- **Favoritos**: Marcar projetos como favoritos

### 🔍 **Filtros e Busca**
- Busca por nome do projeto
- Filtro por categoria
- Filtro por status
- Filtro por favoritos
- Ordenação por data

### 🎨 **Interface**
- Design moderno e responsivo
- Animações suaves e elegantes
- Tema escuro/claro
- Interface intuitiva

### ☁️ **Sincronização**
- Sincronização automática com Firebase
- Armazenamento local com Hive
- Backup em nuvem
- Funcionamento offline

## 🏗️ Arquitetura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada da aplicação
├── models/                      # Modelos de dados
│   ├── project.dart            # Modelo do projeto
│   └── project.g.dart          # Código gerado pelo build_runner
├── services/                    # Serviços da aplicação
│   ├── auth_service.dart       # Serviço de autenticação
│   ├── firebase_service.dart   # Serviço do Firebase
│   ├── project_storage_service.dart # Serviço de armazenamento
│   ├── ai_knowledge_service.dart    # Serviço de IA
│   ├── ai_prompt_service.dart       # Serviço de prompts
│   ├── cloud_sync_service.dart      # Sincronização em nuvem
│   └── conversation_history_service.dart # Histórico de conversas
├── screens/                     # Telas da aplicação
│   ├── home_screen.dart        # Tela principal
│   ├── login_screen.dart       # Tela de login
│   ├── add_project_screen.dart # Adicionar projeto
│   ├── edit_project_screen.dart # Editar projeto
│   ├── project_details_screen.dart # Detalhes do projeto
│   ├── project_customization_screen.dart # Customização de projetos
│   ├── challenge_bot_screen.dart # Tela do bot de desafios
│   └── splash_screen.dart      # Tela de splash
├── widgets/                     # Componentes reutilizáveis
│   ├── project_card.dart       # Card de projeto
│   ├── project_carousel.dart   # Carrossel de projetos
│   ├── project_search_bar.dart # Barra de busca
│   ├── draggable_chatbot_button.dart # Botão do chatbot
│   ├── profile_drawer.dart     # Menu lateral
│   └── ...                     # Outros widgets
└── config/                      # Configurações
    └── ai_config.dart          # Configurações de IA
```

## 🚀 Como Executar o Projeto

### **Pré-requisitos**
- Flutter SDK 3.29.2 ou superior
- Dart SDK
- Android Studio ou VS Code
- Conta no Firebase
- Dispositivo Android/iOS ou emulador

### **1. Clone o Repositório**
```bash
git clone https://github.com/seu-usuario/challenge-vision.git
cd challenge-vision
```

### **2. Instale as Dependências**
```bash
flutter pub get
```

### **3. Configure o Firebase**

#### **3.1. Crie um Projeto no Firebase**
1. Acesse [Firebase Console](https://console.firebase.google.com/)
2. Clique em "Adicionar projeto"
3. Siga as instruções para criar o projeto

#### **3.2. Configure a Autenticação**
1. No Firebase Console, vá para "Authentication"
2. Clique em "Começar"
3. Na aba "Sign-in method", habilite "Email/Password"

#### **3.3. Configure o Firestore**
1. No Firebase Console, vá para "Firestore Database"
2. Clique em "Criar banco de dados"
3. Escolha "Começar no modo de teste"

#### **3.4. Configure os Arquivos de Configuração**

**Android (`android/app/google-services.json`):**
1. No Firebase Console, vá para "Configurações do projeto"
2. Na seção "Seus apps", clique no ícone Android
3. Digite o nome do pacote: `com.example.sprint_3`
4. Baixe o arquivo `google-services.json`
5. Coloque o arquivo em `android/app/`

**iOS (`ios/Runner/GoogleService-Info.plist`):**
1. No Firebase Console, vá para "Configurações do projeto"
2. Na seção "Seus apps", clique no ícone iOS
3. Digite o ID do pacote: `com.example.sprint_3`
4. Baixe o arquivo `GoogleService-Info.plist`
5. Coloque o arquivo em `ios/Runner/`

### **4. Execute o Projeto**

#### **Android:**
```bash
flutter run
```

#### **iOS:**
```bash
flutter run -d ios
```

#### **Para Demonstração na Banca (iOS):**
Para apresentar o projeto na banca usando iOS gratuito por 7 dias:

1. **Instale o Xcode** (disponível na Mac App Store)
2. **Configure uma conta Apple ID gratuita:**
   - Abra o Xcode
   - Vá em Preferences > Accounts
   - Adicione sua Apple ID
3. **Execute no simulador iOS:**
   ```bash
   flutter run -d ios
   ```
4. **Ou conecte um dispositivo iOS físico** e execute:
   ```bash
   flutter run -d [device-id]
   ```

## 📊 APIs e Serviços Externos

### **Firebase Services**
- **Authentication API**: Gerenciamento de usuários
- **Firestore API**: Banco de dados em tempo real
- **Firebase Hosting**: Hospedagem (futuro)

### **Integrações Futuras**
- **OpenAI API**: Para funcionalidades de IA
- **Google Analytics**: Análise de uso
- **Push Notifications**: Notificações em tempo real

## 🎨 Design e UX

### **Paleta de Cores**
- **Primária**: Azul (#4facfe)
- **Secundária**: Roxo (#667eea)
- **Fundo**: Preto/Branco
- **Acentos**: Verde, Laranja, Vermelho

### **Tipografia**
- **Títulos**: Roboto Bold
- **Corpo**: Roboto Regular
- **Tamanhos**: 12px - 32px

### **Animações**
- Transições suaves entre telas
- Animações de entrada dos elementos
- Efeitos de hover e toque
- Tela de splash animada

## 📈 Roadmap Futuro

### **Versão 2.0**
- [ ] Integração com IA para sugestões de projetos
- [ ] Colaboração em tempo real
- [ ] Relatórios e analytics
- [ ] Exportação de dados

### **Versão 3.0**
- [ ] Integração com ferramentas de desenvolvimento
- [ ] API pública
- [ ] Web app
- [ ] Integração com calendários

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👥 Equipe de Desenvolvimento

- **Desenvolvedor Principal**: [Seu Nome]
- **Designer UX/UI**: [Nome do Designer]
- **Analista de Sistemas**: [Nome do Analista]

## 📞 Contato

- **Email**: seu.email@exemplo.com
- **LinkedIn**: [Seu LinkedIn]
- **GitHub**: [Seu GitHub]

## 🙏 Agradecimentos

- Flutter Team pelo framework incrível
- Firebase pela infraestrutura robusta
- Comunidade Flutter pelo suporte
- Professores e orientadores pelo conhecimento compartilhado

---

<div align="center">
  <p>Desenvolvido com ❤️ usando Flutter</p>
  <p>© 2024 Challenge Vision. Todos os direitos reservados.</p>
</div>