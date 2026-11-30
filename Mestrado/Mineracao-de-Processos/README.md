# Mineração de Processos Aplicada a Casos de Sépsis Hospitalar

Este repositório contém os artefatos desenvolvidos para o trabalho final da disciplina de **Mineração de Processos** do Mestrado. O estudo de caso utiliza o dataset público *Sepsis Cases - Event Log*.

## Sobre o Projeto
O objetivo foi analisar a trajetória clínica e logística de pacientes com suspeita ou diagnóstico de sépsis em um hospital acadêmico holandês, identificando gargalos, variantes de processo e o nível de conformidade com as diretrizes clínicas da *Surviving Sepsis Campaign*.

**Autores:** Luiz Eduardo Albano Giovanetti e Luiz Fernando Puttow Southier.

## Arquivos neste diretório
- `ProcessMiningSepsis.pdf`: Artigo completo descrevendo a metodologia, os resultados e as propostas de melhoria.
- `Mineração de Processos Aplicada a Casos de Sépsis Hospitalar.pdf`: Slides utilizados para a apresentação do trabalho.
- `Link do DataSet.txt` *(se estiver na pasta de reconhecimento de padrões, pode ignorar)*: Contém o link para a base de dados original.

## Sobre o Dataset Utilizado
O log de eventos utilizado é o **Sepsis Cases Event Log**, de domínio público.
- **Autor Original:** Felix Mannhardt (Eindhoven University of Technology)
- **DOI:** doi:10.4121/uuid:915d2bfb-7e84-49ad-a286-dc35f063a460
- **Descrição:** O dataset contém cerca de 1.050 casos e 15.000 eventos, com 39 atributos diferentes (resultados de exames, checklists, grupos responsáveis), registrados pelo sistema ERP de um hospital. Os dados foram anonimizados e os timestamps randomizados.

## Ferramentas e Técnicas Utilizadas
- **Software:** Fluxicon Disco (versão acadêmica).
- **Técnicas de Mineração:** Descoberta de Processos, Verificação de Conformidade e Análise de Causa Raiz (gargalos e variantes).
