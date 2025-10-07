# Технологический радар компании «Будущее 2.0»

## Формат

Четыре кольца:

- **Adopt** — технологии, используемые сейчас и рекомендованные к широкому применению;
- **Trial** — технологии, которые внедряются в пилотных проектах;
- **Assess** — технологии для изучения и оценки потенциала;
- **Hold** — устаревшие решения, от которых планируется отказаться.

---

## 🟢 Adopt

| Технология | Категория | Бизнес-сценарии, которые поддерживает |
|-------------|------------|--------------------------------------|
| **Cloud Infrastructure (AWS/Azure/GCP)** | Platform | Масштабирование аналитики, снижение затрат на оборудование |
| **Lakehouse (Delta/Iceberg/Parquet + Object Storage)** | Data Platform | Быстрая отчётность, независимость доменов |
| **Data Mesh** | Методология | Интеграция новых бизнесов, автономное развитие направлений |
| **Power BI / Looker / QuickSight** | BI / Self-service | Портал самообслуживания, визуализация метрик |
| **Airflow / Cloud Composer** | Оркестрация | Надёжность пайплайнов, прозрачность процессов |
| **IAM / RBAC / ABAC / KMS** | Security | Безопасность медицинских и финансовых данных |
| **Python / Java / Go** | Dev Languages | Совместимость с текущими сервисами (ИИ, финтех) |
| **Containerization (Docker, Kubernetes)** | Infra | Масштабируемость сервисов, DevOps-подход |

---

## 🟡 Trial

| Технология | Категория | Бизнес-эффект |
|-------------|------------|----------------|
| **Data Contracts (JSON Schema, OpenAPI)** | Data Governance | Снижение ошибок при интеграции доменов |
| **Feature Store (Feast, SageMaker Feature Store)** | AI/ML | Повторное использование фичей, ускорение ИИ |
| **Event Streaming (Kafka, Pub/Sub)** | Integration | Реактивные сценарии, потоковые метрики |
| **Data Catalog (Amundsen, DataHub, Glue Catalog)** | Governance | Прозрачность происхождения данных, ускорение поиска |
| **Data Quality & Lineage Tools (Great Expectations, Monte Carlo)** | Observability | Повышение доверия к данным |
| **Terraform / IaC** | DevOps | Реплицируемость инфраструктуры, снижение ручного труда |

---

## 🟠 Assess

| Технология | Категория | Потенциал |
|-------------|------------|-----------|
| **Serverless Analytics (Athena, BigQuery, Synapse)** | Data Platform | Ускорение ad-hoc аналитики |
| **GraphQL Federation** | Integration | Унификация API между доменами |
| **ML Ops (Kubeflow Pipelines, MLflow)** | AI/ML | Полный цикл управления моделями |
| **Data Virtualization (Denodo, Dremio)** | Access Layer | Единый слой доступа без копирования данных |
| **Data Privacy Enhancement (PII masking, tokenization)** | Security | Дополнительный уровень защиты PHI |

---

## 🔴 Hold

| Технология | Категория | Причина вывода |
|-------------|------------|----------------|
| **SQL Server 2008 DWH** | Legacy Storage | Устаревшая, не масштабируется, узкое горлышко |
| **PowerBuilder UI** | Legacy Frontend | Монолит, сложно поддерживать |
| **Apache Camel ESB** | Integration | Трудно расширять, нет поддержки событийной модели |
| **On-prem servers** | Infra | Высокие затраты и низкая гибкость |
