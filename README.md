# ColdOrbit MedTrack

## Desenvolvido por:

RM: 558810     -    Karine Nascimento Honório da Silva

RM: 558539     -    Lucas Almeida Bel Correa

RM: 555377     -    Lucas Rodrigues Alves

---

## Explicação em linhas gerais

O **ColdOrbit MedTrack** é uma solução desenvolvida em **Flutter** para o gerenciamento e visualização de medicamentos, vacinas e insumos médicos sensíveis à temperatura durante rotas de transporte.

O projeto tem como foco acompanhar lotes em deslocamento, exibindo informações como medicamento transportado, código do lote, temperatura registrada, origem, destino, status da rota e condição geral da carga.

A conexão com o escopo espacial está no uso conceitual de rastreamento, localização geográfica, monitoramento remoto e logística em regiões de difícil acesso. A proposta simula como tecnologias relacionadas a sistemas de informação podem ajudar no gerenciamento, controle e eficácia no envio e recebimento de insumos médicos sensíveis em rotas críticas ou regiões com menor infraestrutura.

---

## Objetivo do projeto

O objetivo do aplicativo é simular uma plataforma mobile de apoio à **cadeia de frio médica**, permitindo que operadores acompanhem remessas sensíveis à temperatura, consultem detalhes dos lotes, visualizem alertas e gerenciem informações básicas do responsável pelo monitoramento.

A aplicação não utiliza banco de dados externo, API ou Firebase. Os dados utilizados são **mockados**, ou seja, foram criados diretamente no projeto para simular o funcionamento do sistema.

---

## Tecnologias utilizadas

- Flutter
- Dart
- Material Design
- Navigator com rotas nomeadas
- StatefulWidget e StatelessWidget
- Componentização de widgets
- Dados mockados por meio de repositories
- Tema claro e tema escuro configurados no projeto

---

## Fluxo de navegação

O fluxo principal do aplicativo funciona da seguinte forma:

```text
Splash → Introdução → Dashboard
                     ├── Remessas → Detalhes da Remessa
                     ├── Alertas
                     └── Perfil
```

A navegação é controlada pelo arquivo:

```text
lib/navigation/app_navigation.dart
```

As rotas do aplicativo são centralizadas no arquivo:

```text
lib/navigation/app_routes.dart
```

---

## Telas do aplicativo

### 1. Splash Screen

Arquivo:

```text
lib/ui/screens/splash_screen.dart
```

A tela de splash é a primeira tela exibida ao abrir o aplicativo. Ela apresenta o nome do projeto, a identidade visual inicial e uma indicação de carregamento.

Após alguns segundos, a aplicação redireciona automaticamente o usuário para a tela de introdução.

**Print da tela Splash:**

![Tela Splash](flutter-prints/splash.png)

---

### 2. Tela de Introdução

Arquivo:

```text
lib/ui/screens/intro_screen.dart
```

A tela de introdução apresenta o conceito do aplicativo por meio de páginas explicativas. Ela utiliza um `PageView` para permitir a navegação entre conteúdos introdutórios.

As páginas explicam:

- O rastreamento com dados satelitais;
- O monitoramento de rotas críticas;
- O controle remoto de cargas médicas sensíveis.

A tela possui botões de navegação para avançar e voltar. Ao chegar na última página, o botão finaliza a introdução e leva o usuário para o Dashboard.

**Prints da tela de Introdução:**

![Tela de Introdução 1](flutter-prints/intro-1.png)

![Tela de Introdução 2](flutter-prints/intro-2.png)

![Tela de Introdução 3](flutter-prints/intro-3.png)

---

### 3. Dashboard

Arquivo:

```text
lib/ui/screens/dashboard_screen.dart
```

O Dashboard é a tela principal do aplicativo após a introdução. Ele apresenta uma visão geral da cadeia de frio e centraliza o acesso às principais funcionalidades.

Nesta tela são exibidos indicadores como:

- Quantidade de remessas ativas;
- Quantidade de remessas em estado crítico;
- Quantidade de alertas abertos;
- Faixa de temperatura monitorada.

Também existem cards de acesso rápido para as telas de:

- Remessas;
- Alertas;
- Perfil.

**Print da tela Dashboard:**

![Tela Dashboard](flutter-prints/dashboard.png)

---

### 4. Tela de Remessas

Arquivo:

```text
lib/ui/screens/remessas_screen.dart
```

A tela de remessas exibe uma lista de lotes médicos monitorados. Cada remessa contém informações resumidas sobre o produto transportado, rota e condição de temperatura.

A tela permite filtrar as remessas pelos seguintes status:

- Todas;
- Ideal;
- Atenção;
- Crítico.

Ao selecionar uma remessa, o usuário é direcionado para a tela de detalhes daquela carga.

Os dados apresentados nesta tela vêm do repository:

```text
lib/repository/remessas_repository.dart
```

**Prints da tela de Remessas:**

![Tela de Remessas](flutter-prints/remessas.png)

![Filtro da Tela de Remessas](flutter-prints/remessas-filtro.png)

---

### 5. Tela de Detalhes da Remessa

Arquivo:

```text
lib/ui/screens/remessas_detail_screen.dart
```

A tela de detalhes apresenta informações completas da remessa selecionada na tela anterior.

Ela exibe dados como:

- Código da remessa;
- Produto transportado;
- Tipo do produto;
- Origem;
- Destino;
- Responsável;
- Previsão de entrega;
- Faixa ideal de temperatura;
- Temperatura atual;
- Status da carga.

A remessa selecionada é enviada para a tela de detalhes por meio dos `arguments` da navegação.

**Print da tela de Detalhes da Remessa:**

![Tela de Detalhes da Remessa](flutter-prints/remessas-detalhe.png)

---

### 6. Tela de Alertas

Arquivo:

```text
lib/ui/screens/alerts_screen.dart
```

A tela de alertas lista ocorrências relacionadas às remessas monitoradas, principalmente situações envolvendo temperatura fora do padrão ou próximas dos limites definidos.

A tela permite:

- Filtrar alertas por severidade;
- Visualizar alertas baixos, médios e altos;
- Mostrar ou ocultar alertas resolvidos;
- Marcar um alerta como resolvido;
- Reabrir um alerta resolvido.

Os dados apresentados nesta tela vêm do repository:

```text
lib/repository/alerts_repository.dart
```

**Prints da tela de Alertas:**

![Tela de Alertas](flutter-prints/alertas.png)

![Filtro da Tela de Alertas](flutter-prints/alerta-filtro.png)

![Controle de Alertas Resolvidos](flutter-prints/alerta-toggle.png)

---

### 7. Tela de Perfil

Arquivo:

```text
lib/ui/screens/profile_screen.dart
```

A tela de perfil apresenta informações do responsável pelo monitoramento da cadeia de frio.

Ela contém campos como:

- Nome completo;
- Idade;
- E-mail;
- Telefone;
- Cargo.

A tela também possui modo de edição, validação de formulário e opções de preferências, como:

- Notificações push;
- Alertas críticos por e-mail.

O campo de Cargo utiliza um dropdown responsivo, ajustado para ocupar a largura disponível e evitar overflow quando cargos com nomes longos são exibidos.

Essa tela complementa o projeto ao representar o operador responsável por acompanhar as remessas e responder aos alertas da aplicação.

**Prints da tela de Perfil:**

![Tela de Perfil](flutter-prints/perfil.png)

![Tela de Perfil em Edição](flutter-prints/perfil-alterar.png)

---

### 8. Tela de Erro de Rota

Arquivo:

```text
lib/ui/screens/route_error_screen.dart
```

Essa tela é utilizada quando ocorre algum problema de navegação, como uma rota inexistente ou a tentativa de abrir os detalhes de uma remessa sem enviar os dados necessários.

Ela ajuda a evitar falhas visuais no aplicativo e melhora o tratamento de erros de navegação.

---

## Estrutura do projeto

A estrutura principal do projeto está organizada dentro da pasta `lib`.

```text
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   └── app_strings.dart
│   └── theme/
│       └── app_theme.dart
├── model/
│   ├── cold_alert.dart
│   ├── remessa.dart
│   └── temperature_status.dart
├── navigation/
│   ├── app_navigation.dart
│   └── app_routes.dart
├── repository/
│   ├── alerts_repository.dart
│   └── remessas_repository.dart
└── ui/
    ├── components/
    │   ├── alert_card.dart
    │   ├── cold_orbit_app_bar.dart
    │   ├── cold_orbit_button.dart
    │   ├── dashboard_action_card.dart
    │   ├── intro_page.dart
    │   ├── metric_card.dart
    │   ├── remessa_card.dart
    │   ├── remessa_status_card.dart
    │   └── status_badge.dart
    └── screens/
        ├── alerts_screen.dart
        ├── dashboard_screen.dart
        ├── intro_screen.dart
        ├── profile_screen.dart
        ├── remessas_detail_screen.dart
        ├── remessas_screen.dart
        ├── route_error_screen.dart
        └── splash_screen.dart
```

---

## Descrição das principais pastas

### `lib/main.dart`

Arquivo principal da aplicação. Nele é iniciado o app `ColdOrbitMedTrackApp`.

Também são configurados:

- Título da aplicação;
- Tema claro;
- Tema escuro;
- Rota inicial;
- Sistema de navegação por rotas nomeadas.

---

### `lib/core/constants`

Pasta responsável por armazenar constantes reutilizadas em várias partes do projeto.

Contém:

- `app_colors.dart`: paleta de cores do aplicativo;
- `app_strings.dart`: textos fixos utilizados no app.

---

### `lib/core/theme`

Contém o arquivo responsável pela configuração visual do aplicativo.

Arquivo:

```text
lib/core/theme/app_theme.dart
```

Nele estão definidos o tema claro e o tema escuro da aplicação, utilizando `ThemeData`, `ColorScheme` e Material 3.

---

### `lib/model`

Pasta responsável pelos modelos de dados do projeto.

Contém:

- `remessa.dart`: representa uma remessa de medicamento, vacina ou insumo médico;
- `cold_alert.dart`: representa um alerta relacionado à cadeia de frio;
- `temperature_status.dart`: define os possíveis status de temperatura: ideal, atenção e crítico.

---

### `lib/navigation`

Pasta responsável pelo controle das rotas do aplicativo.

Contém:

- `app_routes.dart`: concentra os nomes das rotas;
- `app_navigation.dart`: define qual tela será aberta para cada rota.

Essa separação deixa a navegação mais organizada e evita que os nomes das rotas fiquem espalhados pelo código.

---

### `lib/repository`

Pasta responsável por simular a camada de dados do aplicativo.

Contém:

- `remessas_repository.dart`: fornece a lista mockada de remessas;
- `alerts_repository.dart`: fornece a lista mockada de alertas e permite alterar o status de resolvido.

Como o projeto não utiliza banco de dados ou API externa, os repositories funcionam como fonte de dados local simulada.

---

### `lib/ui/components`

Pasta com widgets reutilizáveis utilizados pelas telas.

Exemplos de componentes:

- Cards de remessa;
- Cards de alerta;
- Cards de métricas;
- AppBar customizada;
- Badge de status;
- Card de ação do Dashboard;
- Componente visual da introdução.

Essa separação evita repetição de código e facilita a manutenção da interface.

---

### `lib/ui/screens`

Pasta com as telas principais do aplicativo.

Cada arquivo representa uma tela completa da aplicação:

- Splash;
- Introdução;
- Dashboard;
- Remessas;
- Detalhes da remessa;
- Alertas;
- Perfil;
- Erro de rota.

---

## Dados mockados

O projeto utiliza **dados mockados** para simular o funcionamento da aplicação.

As remessas são simuladas em:

```text
lib/repository/remessas_repository.dart
```

Os alertas são simulados em:

```text
lib/repository/alerts_repository.dart
```

Esses dados representam medicamentos, vacinas e insumos médicos em transporte, com informações como origem, destino, temperatura atual, responsável e previsão de entrega.

Essa abordagem foi utilizada porque o objetivo do projeto é demonstrar o funcionamento do aplicativo, a navegação entre telas, a organização visual e a manipulação de estados sem necessidade de integração com serviços externos.

---

## Funcionalidades implementadas

- Tela de Splash com carregamento inicial;
- Tela de introdução com múltiplas páginas;
- Navegação entre telas utilizando Navigator e rotas nomeadas;
- Dashboard com indicadores principais;
- Listagem de remessas médicas;
- Filtro de remessas por status de temperatura;
- Tela de detalhes da remessa;
- Listagem de alertas;
- Filtro de alertas por severidade;
- Controle para mostrar ou ocultar alertas resolvidos;
- Ação para marcar alertas como resolvidos ou reabrir alertas;
- Tela de perfil do responsável;
- Formulário com validação;
- Preferências com `SwitchListTile`;
- Componentização de elementos visuais;
- Tema claro e tema escuro configurados.

---

## Relação com o tema da Global Solution

O ColdOrbit MedTrack se relaciona com o tema proposto ao apresentar uma solução de monitoramento remoto para cargas médicas sensíveis.

A proposta simula o uso de tecnologias de rastreamento, localização e sistemas de informação para acompanhar o transporte de insumos importantes em regiões críticas. O conceito pode ser aplicado em cenários de difícil acesso, onde o controle da temperatura e da rota é essencial para garantir que medicamentos, vacinas e outros materiais cheguem em boas condições ao destino.

O uso conceitual de tecnologias espaciais aparece na ideia de rastreamento, geolocalização e acompanhamento remoto das rotas.

---

## Como executar o projeto

Para executar o projeto, é necessário ter o Flutter instalado e configurado na máquina.

No terminal, acesse a pasta do projeto e execute:

```bash
flutter pub get
```

Depois, execute o aplicativo:

```bash
flutter run
```

Caso queira rodar em um dispositivo específico, utilize:

```bash
flutter devices
```

Em seguida:

```bash
flutter run -d nome_do_dispositivo
```

---

## Observações finais

O ColdOrbit MedTrack é um protótipo funcional desenvolvido em Flutter com foco em navegação, organização de telas, componentes reutilizáveis e simulação de dados.

A aplicação demonstra como um sistema mobile pode apoiar o acompanhamento de remessas médicas sensíveis à temperatura, ajudando operadores a visualizar informações importantes, identificar situações críticas e consultar detalhes de cada lote transportado.
