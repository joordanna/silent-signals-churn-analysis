-- Significado do Churn
-- 0/ No -> NÃO DESISTIU
--1/ Yes -> Desistiu


-- Visão geral do churn 
--  entendendo a distribuição geral de clientes que permaneceram e que cancelaram o serviço
SELECT 
    Churn,
    COUNT(*) AS TotalClientes
FROM customers
GROUP BY Churn;

-- Taxa geral de churn
-- calculo do percentual total de clientes que desistiram do serviço
SELECT 
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(5,2)) AS TaxaChurn
FROM customers;

-- Gasto mensal médio por churn
-- Analise se valores mensais mais altos estão associados à desistência
SELECT 
    Churn,
    AVG(MonthlyCharges) AS MediaMensal
FROM customers
GROUP BY Churn;

-- Valor mensal por tipo de contrato e churn
-- identificando padrões de churn associados ao tipo de contrato e custo mensal
SELECT 
    Contract,
    Churn,
    AVG(MonthlyCharges) AS MediaMensal
FROM customers
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

-- Segurança, Suporte Técnico e Churn
-- avaliando se a ausência de serviços de proteção e suporte está ligada à desistência
SELECT 
    OnlineSecurity,
    TechSupport,
    Churn,
    COUNT(*) AS TotalClientes
FROM customers
GROUP BY OnlineSecurity, TechSupport, Churn
ORDER BY TotalClientes DESC;
