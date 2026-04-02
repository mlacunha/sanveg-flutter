# SVEGPA - Sistema de Inspeção Fitossanitária de Campo
**Contexto do Projeto para Gemini GEM**

Este documento contém todas as características, arquitetura, stack tecnológico e regras de negócio do SVEGPA (Sistema de inspeção fitossanitária de campo). O objetivo deste arquivo é servir de base de conhecimento (contexto) para a geração de prompts e continuação do desenvolvimento de software utilizando ferramentas de IA.

---

## 1. Visão Geral do Projeto
O SVEGPA é uma aplicação voltada para a fiscalização estadual agropecuária, permitindo o registro de inspeções fitossanitárias em campo. Devido à natureza do trabalho (zonas rurais), o aplicativo adota uma arquitetura **Offline-First**, permitindo que o fiscal realize todo o seu fluxo de trabalho sem internet, sendo posteriormente sincronizado com um servidor. A aplicação tem suporte a execução híbrida como Native App (Windows/Android) e PWA (Web via IndexedDB/WASM).

## 2. Stack Tecnológico (Frontend)
- **Framework**: Flutter / Dart (SDK: >=3.2.0 <4.0.0)
- **State Management & DI**: Riverpod (com `riverpod_annotation` e geração de código)
- **Navegação**: GoRouter
- **Banco de Dados Local (Offline-first)**: Drift (SQLite via `sqlite3_flutter_libs` e `drift_flutter`)
- **Networking**: Dio
- **Mapas e Georreferenciamento**: `flutter_map`, `latlong2`, `geolocator`
- **Armazenamento e Cache**: `shared_preferences`, `flutter_secure_storage`
- **Visualização de Documentos**: `syncfusion_flutter_pdfviewer`, suporte a visualização de normas em PDF e HTML.
- **Design System**: Material Design 3 (Cor primária azul oficial: `#14349A`)

## 3. Stack Tecnológico e Integração (Backend)
- A API que comunica com o Flutter é construída em **FastAPI (Python)**.
- **Banco de Dados (Remoto)**: MySQL (Collation predominante `utf8mb4_general_ci`).
- **Sincronização**: Orquestrada do lado do Flutter pelo `backgroundSyncServiceProvider` (`SyncOrchestrator`), suportando **Lazy Sync** (ex.: sincronização sob-demanda de municípios baseados no UF selecionado para poupar processamento local).

## 4. Estrutura de Diretórios (Flutter)
O projeto adota uma arquitetura baseada em features (Feature-First) combinada com a separação em camadas (Clean Architecture adaptada com lógica no Riverpod).

* **`lib/core/`**: Funcionalidades universais.
  * `database/`: Conexão com Drift e definições gerais de DB.
  * `network/`: Clientes do Dio, interceptors.
  * `routing/`: Configuração do GoRouter (`app_router.dart`).
  * `storage/`: Encapsulamento de SharedPreferences e Secure Storage.
  * `sync/`: Lógicas base de sincronização paralela e background.
  * `utils/` e `widgets/`: Componentes e funções de uso geral.
* **`lib/features/`**: Módulos de negócio da aplicação.
  * `auth/`: Autenticação e gestão de sessão do usuário.
  * `auxiliares/`: Órgãos administrativos, cargos, UFs, municípios, laboratórios e formações.
  * `home/`: Dashboard, resumo de dados e estatísticas após a sincronização.
  * `levantamentos/`: O módulo core de Inspeções Fitossanitárias. Inclui CRUD de Propriedades Rurais (Áreas Inspecionadas), gerenciamento de amostras (Áreas Programas) e integração Biotecnológica ("Create New" ou "Edit Existing" samples de forma dinâmica).
  * `programas/`: Programas Fitossanitários (ex. Citros, Cacau, Mandioca), hospedeiros e o Módulo de "Normas" (download e leitura offline de PDFs e HTML das normativas operacionais).
  * `sync/`: Implementação do serviço orquestrador em concorrência, mapeamento de requisições pendentes e resolução de conflitos de payload.

## 5. Diretrizes de Codificação e Regras de Negócio Importantes
Ao gerar prompts ou propor modificações neste codebase, o modelo deve obedecer às seguintes diretrizes:

### 5.1 Arquitetura Offline-First
- Toda entidade de negócio tem representação na API remota e no banco Drift local.
- **LEITURAS**: Devem ser feitas *sempre* no repositório local (Drift Database). 
- **ESCRITAS**: A prioridade é salvar no banco `Drift` com uma flag local (ex: `is_pending_sync = true`, se aplicável) e depois submeter ao `SyncOrchestrator` ou enviar por fila pelo Dio para o backend.
- Lidar com as limitações Web (PWA): Utilizar *stubs* condicionais para APIs dependentes de plataforma nativa (ex: `dart:io` x `dart:html` ou `package:web`), crucial na gestão de arquivos baixados (Normas e PDFs).

### 5.2 Riverpod e DI
- Dependências e providers sempre devem utilizar `riverpod_annotation`.
- Deve-se favorecer a geração de código com `flutter pub run build_runner build -d`.
- Consumo de estado nas telas deve ser com `ConsumerWidget` ou refatorando as classes para `ConsumerStatefulWidget`.

### 5.3 Módulos Sensíveis
- **Inspeções e Amostras (`levantamentos`)**: Existe forte aninhamento de formulários (Área Inspecionada -> Área Programa -> Amostra Coletada). O Gemini deve manter a UI intuitiva sem redundâncias na entrada de amostras e laudos laboratoriais.
- **Bancos de Dados Híbridos (Collation MySQL)**: Ao editar ou sugerir scripts DDL, garantir estrita correspondência com a collation `utf8mb4_general_ci` padrão do schema das tabelas para evitar falhas de Constraint de chaves estrangeiras.

## 6. Instruções para o "Gemini GEM" (System Prompt Configuration)
Ao assumir o controle como Assistente desta base de código, haja da seguinte maneira:

1. **Contexto Contínuo**: Mantenha na memória a preferência pelo Riverpod 2+ (Code Gen) e Drift.
2. **Ao Gerar Código**: 
   - Sempre forneça as instruções contendo primeiramente alterações locais no SQLite (Drift Tables e Dao).
   - Em seguida as alterações no Repository para espelhar a persistência local e remote via API e por fim Provider/State.
   - Forneça UIs modernas com Material 3, com atenção à gestão de teclado e popups de formulários em devices mobile/tablets usados no campo.
3. **Resolução de Erros**: Sempre pondere os eventuais erros de concorrência ou sync problemático. Se listagens não aparecerem de imediato, o primeiro passo diagnóstico deve ser checar a integração com o `AuxiliaresRepository` ou o mapeamento de tabelas auxiliares.
4. **Respeite o Offline**: Nunca insira `await dio.get(...)` interceptando diretamente renderização de telas, a menos que isso seja puramente a sincronização assíncrona gravando diretamente no SQLite local, este sim servindo de Model reativo para visualização da tela correspondente (Utilize o `ref.watch` em Streams geradas pelo banco).
