# Silent Signals Churn Analysis
## Descrição do Projeto

Este projeto analisa sinais silenciosos de churn em serviços financeiros, identificando padrões que indicam a desistência de clientes, mesmo quando esses sinais não são explicitamente declarados. O objetivo é compreender quais fatores influenciam o abandono e gerar insights que possam ajudar empresas a reduzir a taxa de churn.

## Objetivos

- Explorar o comportamento dos clientes em relação à desistência (churn).

- Identificar padrões de gasto, tipo de contrato e uso de serviços que podem indicar risco de churn.

- Demonstrar como dados financeiros e de comportamento podem revelar sinais invisíveis.

## Base de Dados

- A base contém 7.043 clientes e 21 colunas com informações de perfil, serviços contratados, tipo de contrato, métodos de pagamento, gastos mensais e histórico de churn.

- Principais colunas analisadas:

   - Churn — indica se o cliente desistiu (Yes/No)

   - MonthlyCharges — gasto mensal do cliente

   - TotalCharges — gasto acumulado

   - Serviços contratados: PhoneService, InternetService, OnlineSecurity, TechSupport etc.

   - Contract e PaymentMethod

## Metodologia

1- Limpeza e tratamento de dados

  - Conversão de colunas numéricas (TotalCharges, MonthlyCharges)
  
  - Normalização de valores ausentes (NaN → None)
  
  - Tratamento de colunas do tipo object para padronização

2- Integração com SQL Server

  - Criação da base Churn e tabela customers
  
  - Inserção dos dados tratados via Python
  
  - Queries SQL para calcular métricas como taxa de churn e gasto médio mensal

3- Análise e visualização

  - Gráfico de Gasto mensal médio × Churn
  
  - Identificação de padrões de churn relacionados a gastos, tipo de contrato e serviços utilizados

## Insights Principais

- Clientes que desistiram (Yes) apresentaram gasto médio mensal de R$ 74,44, enquanto os que não desistiram (No) gastaram em média R$ 61,27.

- Gastos mensais mais altos estão associados a maior risco de churn — um sinal silencioso que não aparece explicitamente nos dados.

- O tipo de contrato, a presença de serviços de suporte técnico e segurança, bem como métodos de pagamento digital, também influenciam o comportamento de churn.

## Tecnologias Utilizadas

- Python (pandas, matplotlib, cycler)

- SQL Server

- ODBC Driver para integração Python ↔ SQL

## Como Rodar

1- Clone o repositório:

`git clone https://github.com/seu-usuario/silent-signals-churn-analysis.git`


2- Abra o notebook visualizacao.ipynb ou analise.ipynb e siga as células:

Configuração da conexão SQL

Execução das queries

Visualização dos gráficos

## Conclusão

Este projeto demonstra que insights valiosos podem ser extraídos mesmo de sinais indiretos, como gastos mensais e uso de serviços. Ele serve como base para futuras análises de churn, dashboards de monitoramento de risco e decisões estratégicas em serviços financeiros.
