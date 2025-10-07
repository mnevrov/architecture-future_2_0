# Data Flow Diagram (DFD) — междоменные потоки

## Level 0 — Общая схема взаимодействия доменов

```mermaid
flowchart LR
  subgraph Platform[Общая платформа данных<br/> - Lakehouse + Catalog + IAM + Semantic Layer]
  end

  Clinic[Clinic Operations]
  PHI[PHI & Imaging]
  AI[AI/ML]
  Fintech[Fintech/Bank]
  Finance[Corporate Finance]
  HR[HR]
  Inv[Inventory]
  Cust[Customer & Identity]
  Pharma[Partner Pharma]
  MedTech[Partner MedTech]
  BI[Self-service Portal / BI]

  Clinic <--> Platform
  Fintech <--> Platform
  Finance <--> Platform
  HR <--> Platform
  Inv <--> Platform
  Cust <--> Platform
  Pharma <--> Platform
  MedTech <--> Platform
  PHI <-->|обезличенные данные| Platform
  AI <--> Platform
  Platform --> BI
```

### Level 1 — Ключевые бизнес-сценарии

#### Быстрая управленческая отчётность

```mermaid
  flowchart LR
  FinCore[Fintech Core] --> Platform
  Platform --> FinGold[Fintech Gold Models]
  FinGold --> API[(Fintech Domain API)]
  NewApp[Новый финтех-продукт] --> API
```

Результат: отчётность формируется за минуты, а не часы.

#### Независимое развитие финтех-сервисов

```mermaid
flowchart LR
  FinCore[Fintech Core] --> Platform
  Platform --> FinGold[Fintech Gold Models]
  FinGold --> API[(Fintech Domain API)]
  NewApp[Новый финтех-продукт] --> API
```

Результат: финтех может выпускать новые продукты без изменений в центральном DWH.

#### Использование ИИ для анализа медданных (без нарушения PHI)

```mermaid
flowchart LR
  PHIStore[PHI Store] -->|де-идентиф. данные| AITrain[AI Training]
  AITrain --> ModelReg[Model Registry]
  ModelReg --> AIServe[Online Inference]
  ClinicOps[Clinic Ops] --> AIServe
  AIServe -->|метки/сигналы| ClinicOps
  AIServe -->|скоринги| Fintech
```

Результат: ИИ использует обезличенные данные, а результаты возвращаются в операционные домены.

#### Интеграция нового финтех-партнёра

```mermaid
flowchart TB
  Partner[Финтех-партнёр] -->|API/Events| Platform
  Platform --> FinGold[Fintech Gold]
  FinGold --> BI
```

Результат: новый партнёр подключается через стандартизированный ingest и контракты, без ручных доработок.

#### Партнёр-фарма: агрегаты по программам

```mermaid
flowchart LR
  PharmaExt[Pharma Partner] --> Platform
  ClinicOps[Clinic Ops] --> Platform
  Platform --> PharmaMart[program_uplift - агрегация]
  PharmaMart --> Portal[Self-service / внешняя отчётность]
```

####

```mermaid
flowchart LR
  MedDevice[Мед-оборудование] -->|telemetry| Platform
  Platform --> OpsMart[uptime_kpi]
  OpsMart --> ClinicOps
  OpsMart --> BI
```
