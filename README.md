# 🎯 Gilded Rose - AI Quality Audit

## 📚 Visão Geral do Projeto

Este projeto faz parte do **Desafio Gilded Rose** para a disciplina de Teste e Qualidade de Software. O objetivo é auditar código gerado/refatorado por Inteligência Artificial, aplicando técnicas avançadas de validação de qualidade.

### 🎓 Contexto Acadêmico
- **Disciplina:** Teste e Qualidade de Software
- **Semestre:** 6º
- **Professor:** Cleiton
- **Data:** Dezembro 2025

## 📁 Estrutura do Projeto

```
Refatoracao-de-codigo-legado/
│
├── src/
│   ├── js-jest/                 # Código ORIGINAL
│   └── js-refactored/           # Código REFATORADO (IA)
│       ├── package.json
│       ├── stryker.conf.json
│       ├── .eslintrc.json
│       └── audit.ps1            # Script de Auditoria
│
├── docs/
│   ├── ANALISE-TEST-SMELLS.md
│   ├── DOCUMENTACAO-PROMPTS.md
│   ├── LOG-AVALIACAO-PARES.md
│   └── ROTEIRO-VIDEO.md
│
├── GUIA-AUDITORIA-QUALIDADE.md  # GUIA PRINCIPAL
└── README.md
```

## 🚀 Quick Start

```powershell
# 1. Navegar para o projeto
cd "src\js-refactored"

# 2. Instalar dependências
npm install

# 3. Executar auditoria automatizada
.\audit.ps1
```

## 📊 Ferramentas de Auditoria

### Comandos Principais

```powershell
npm test                    # Testes unitários
npm run test:coverage       # Cobertura de código
npm run test:mutation       # Teste de mutação (Stryker)
npm run lint                # Análise estática (ESLint)
npm run audit:all           # Auditoria completa
```

## 📖 Documentação

- **[GUIA-AUDITORIA-QUALIDADE.md](GUIA-AUDITORIA-QUALIDADE.md)** - Guia completo
- **[docs/ROTEIRO-VIDEO.md](docs/ROTEIRO-VIDEO.md)** - Como criar o vídeo
- **[docs/ANALISE-TEST-SMELLS.md](docs/ANALISE-TEST-SMELLS.md)** - Análise de qualidade
- **[docs/DOCUMENTACAO-PROMPTS.md](docs/DOCUMENTACAO-PROMPTS.md)** - Prompts utilizados

## 🎯 Objetivos

1. ✅ Engenharia de Prompt para LLMs
2. ✅ Auditoria de Código e Test Smells
3. ✅ Métricas Avançadas (Mutação, Cobertura)
4. ✅ Pensamento Crítico sobre IA
5. ✅ Comunicação Técnica

## 👥 Grupo

**Integrantes:** [PREENCHER]  
**Stack:** JavaScript + [LLM]  
**Link do Vídeo:** [PREENCHER]

---

## Visão Geral Original

Este projeto integra o desafio AI Quality Audit, uma atividade cujo objetivo é testar, analisar e auditar código gerado por modelos de linguagem. A proposta consiste em orientar uma IA para criar testes, refatorar o código legado Gilded Rose e depois realizar uma auditoria técnica rigorosa para validar a qualidade do resultado utilizando ferramentas e métricas profissionais.



## Objetivo do Trabalho

O trabalho simula um cenário de 2025 em que profissionais de QA atuam como Auditores de Qualidade, avaliando criticamente a produção de IAs generativas.  

Este repositório reúne o código analisado, a refatoração criada, os testes produzidos e todos os relatórios das ferramentas de cobertura, mutação e análise estática.



## O Que Foi Feito



### 1. Engenharia de Prompt e Interação com IA

Foram elaborados prompts específicos para:

- Criar uma suíte de testes com alta cobertura.

- Refatorar o código original alinhado a princípios de Clean Code.

- Criar cenários de BDD.

- Explorar diferentes técnicas de prompting para verificar impacto no resultado.



Todos os prompts utilizados foram registrados para fins de auditoria e apresentação.



### 2. Auditoria de Qualidade



#### Cobertura de Código

Ferramentas como Istanbul ou JaCoCo foram usadas para verificar a cobertura de todos os caminhos lógicos do código refatorado.



#### Teste de Mutação

Ferramentas como Stryker ou Pitest foram utilizadas para avaliar a robustez dos testes criados pela IA, verificando a proporção de mutantes eliminados.



#### Análise Estática (SonarQube)

O relatório inclui:

- 1 ocorrência de segurança (Rating E)

- 1 ocorrência de confiabilidade (Rating C)

- 8 ocorrências de manutenibilidade (Rating A)

- Cobertura zero

- Zero duplicações



Também foram identificados smells de código, condições negadas desnecessárias, estruturas complexas excessivas e oportunidades de refatoração.



#### Análise Crítica

Foi elaborado um parecer sobre:

- Pontos de falha da IA

- Fragilidade dos testes

- Trechos que requereram intervenção manual

- Aderência do comportamento original após a refatoração  



### 3. Entrega em Vídeo

O vídeo produzido pelo grupo apresenta:

- A combinação selecionada (linguagem + modelo de IA)

- Todos os prompts utilizados

- Execução e visualização das ferramentas de análise

- A avaliação crítica final dos resultados obtidos



---



## Estrutura do Repositório



A estrutura real do projeto conforme diretórios fornecidos:



Refatoracao-de-codigo-legado

├───docs

└───src

├───js-jest

│ ├───src

│ └───test

└───js-refactored





Descrição dos diretórios:



- **docs/**  

&nbsp; Contém relatórios, documentação, prompts e registros de auditoria.



- **src/js-jest/**  

&nbsp; Projeto configurado com Jest para testes:

&nbsp; - **src/** — código analisado

&nbsp; - **test/** — testes gerados pela IA e testes complementares



- **src/js-refactored/**  

&nbsp; Contém a versão refatorada do Gilded Rose gerada e ajustada após o processo de auditoria.



---



## Veredito do Projeto

A IA demonstrou capacidade de gerar código e testes rapidamente, porém não garantiu qualidade plena.  

Foram identificadas limitações nos testes (especialmente através do teste de mutação), além de trechos de código complexos que exigiram intervenção humana.



A análise estática confirmou problemas de manutenibilidade e confiabilidade, reforçando a necessidade do papel humano como auditor para validar, corrigir e direcionar a IA.



---



## Entrega Final

O vídeo reúne:

- Geração e refatoração via IA

- Evidências das métricas

- Relatórios analisados

- Comentários críticos sobre a qualidade do que foi produzido







