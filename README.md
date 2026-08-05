# 📊 Dashboard de Performance E-commerce (Olist)

Este projeto consiste em um dashboard analítico executivo desenvolvido no **Power BI**, alimentado por um banco de dados relacional **SQLite**, com foco no acompanhamento de KPIs comerciais, performance geográfica e tendências temporais de vendas.

---

## 🖼️ Visão Geral do Dashboard

![Dashboard E-commerce](dashboard_print.png)

---

## 🎯 Objetivos & Visão de Negócio
- **KPIs Globais:** Acompanhamento de Faturamento Total (`R$ 4,44 Mi`), Volume de Pedidos (`99 Mil`), Ticket Médio (`R$ 45,02`) e Custo de Frete (`R$ 1,99 Mi`).
- **Análise Temporal:** Evolução mensal de faturamento para identificação de sazonalidade e picos de vendas.
- **Curva por Categoria:** Mapeamento do Top Categorias mais representativas no faturamento.
- **Distribuição Geográfica:** Análise de faturamento concentrado por Estado (UF).

---

## 🛠️ Tecnologias Utilizadas
- **SQL / SQLite:** Modelagem relacional (Star Schema), limpeza de dados e criação de tabelas fato e dimensões.
- **Power BI / DAX:** Criação de medidas calculadas, tratamento de escala e design executivo (Dark Mode).

---

## 💡 Observação Técnica de Dados
> **Nota de Análise:** A queda identificada no gráfico de **Faturamento Mensal** no último período (Setembro/2018) refere-se ao truncamento histórico da própria base pública da Olist (Kaggle), onde o registro de dados do mês foi interrompido antes do seu fechamento, não representando uma queda real de faturamento na operação.
