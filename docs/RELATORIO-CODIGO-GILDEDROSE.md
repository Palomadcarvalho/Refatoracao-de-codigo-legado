\# Relatório de Análise – SonarQube



Este documento sintetiza os achados do SonarQube e organiza os problemas detectados por categorias, arquivos, severidade e esforço estimado de correção.



---



\## \*\*Resumo Geral da Qualidade\*\*



\### \*\*Security\*\*

\- \*\*Rating:\*\* E  

\- \*\*Problemas abertos:\*\* 1  

\- Pelo menos um problema com impacto alto na segurança.



\### \*\*Reliability\*\*

\- \*\*Rating:\*\* C  

\- \*\*Problemas abertos:\*\* 1  

\- Há pelo menos um problema com impacto médio na confiabilidade.



\### \*\*Maintainability\*\*

\- \*\*Rating:\*\* A  

\- \*\*Problemas abertos:\*\* 8  

\- Nível baixo de dívida técnica considerando o tamanho da base de código.



\### \*\*Outras métricas\*\*

\- \*\*Accepted issues:\*\* 0  

\- \*\*Coverage:\*\* 0% (48 linhas a cobrir)  

\- \*\*Duplicações:\*\* 0% em 112 linhas  

\- \*\*Security Hotspots:\*\* 0 (Rating A)



---



\## \*\*Atividade por Arquivo\*\*



---



\## `src/gilded\_rose.js`



\### Maintainability Issues



\#### 1. Unexpected class with only a constructor  

\- \*\*Severidade:\*\* Low  

\- \*\*Linha:\*\* 1  

\- \*\*Esforço estimado:\*\* 5min  



\#### 2. Função com complexidade cognitiva excessiva  

\- \*\*Descrição:\*\* Reduzir complexidade de 69 para 15  

\- \*\*Severidade:\*\* High  

\- \*\*Linha:\*\* 13  

\- \*\*Esforço estimado:\*\* 59min  



\#### 3. Uso inadequado de `for`; preferível `for…of`  

\- \*\*Severidade:\*\* Low  

\- \*\*Linha:\*\* 14  

\- \*\*Esforço estimado:\*\* 5min  



\#### 4. `If` é o único comando dentro de um `else`  

\- \*\*Severidade:\*\* Medium  

\- \*\*Linha:\*\* 22  

\- \*\*Esforço estimado:\*\* 5min  



\#### 5. Condição negada inesperada  

\- \*\*Severidade:\*\* Low  

\- \*\*Linha:\*\* 42  

\- \*\*Esforço estimado:\*\* 2min  



\#### 6. Condição negada inesperada  

\- \*\*Severidade:\*\* Low  

\- \*\*Linha:\*\* 43  

\- \*\*Esforço estimado:\*\* 2min  



\#### 7. `If` único em bloco `else`  

\- \*\*Severidade:\*\* Medium  

\- \*\*Linha:\*\* 53  

\- \*\*Esforço estimado:\*\* 5min  



\### Reliability Issue



\#### 8. Subexpressões idênticas em operação "-"  

\- \*\*Severidade:\*\* Medium  

\- \*\*Linha:\*\* 50  

\- \*\*Esforço estimado:\*\* 2min  



---



\## `test/texttest\_fixture.js`



\### Maintainability Issue



\#### 1. Uso de `.forEach(...)` onde `for…of` é recomendado  

\- \*\*Severidade:\*\* Low  

\- \*\*Esforço estimado:\*\* —  



---



\## \*\*Resumo de Esforço Total Estimado\*\*

\- \*\*Maintainability:\*\* ~83 minutos  

\- \*\*Reliability:\*\* 2 minutos  

\- \*\*Total:\*\* ~85 minutos



---



\## \*\*Conclusão\*\*



O projeto apresenta poucos problemas críticos, mas possui pontos claros que podem ser corrigidos rapidamente para melhorar manutenibilidade e confiabilidade. A principal intervenção necessária está relacionada à função excessivamente complexa em `gilded\_rose.js`, que representa a maior parte do esforço estimado.



