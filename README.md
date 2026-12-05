## 📌\. Sobre o Projeto

A escolha de um curso superior é uma decisão vocacional complexa e multicritério. Em abordagens de programação imperativa tradicionais, a recomendação exigiria diversas estruturas condicionais aninhadas (`if/else`), resultando em alto acoplamento entre o código da interface e as regras de negócio.

Este projeto resolve essa limitação por meio de uma **arquitetura híbrida e declarativa**:

* O **Prolog** atua como o motor de inferência especialista, armazenando a base de conhecimento sobre cursos e deduzindo as recomendações através de regras de lógica de primeira ordem.
* O **Python** atua como a camada hospedeira e de interface, capturando o perfil de interesses do aluno e enviando as consultas para o Prolog via biblioteca **PySwip**.

---

## 🎯\. Objetivo

* **Objetivo Geral:** Demonstrar a viabilidade prática da integração entre a linguagem imperativa (Python) e o paradigma declarativo em Prolog por meio de uma ponte de integração nativa em memória.
* **Objetivo Específico:** Auxiliar estudantes no processo de orientação vocacional, reduzindo a indecisão ao inferir automaticamente os cursos cujos requisitos acadêmicos combinam integralmente com o perfil de preferências do aluno.

---

## ⚡\. Funcionalidades

* **Coleta e Formatação do Perfil:** Captura a lista de interesses do estudante em Python e a formata dinamicamente via interpolação de strings para a sintaxe de listas do Prolog (`[termo1, termo2, ...]`).
* **Integração Nativa em Memória:** Conecta-se ao SWI-Prolog utilizando a Foreign Function Interface (FFI) via `ctypes` da biblioteca PySwip, executando a biblioteca `libswipl` no mesmo espaço de memória do processo Python.
* **Inferência Lógica Recursiva:** Avalia se o aluno atende aos requisitos do curso por meio do predicado recursivo `atende_requisitos/2`.
* **Dedução de Cursos e Áreas:** Executa a regra principal `recomendar_curso/3` para inferir todas as correspondências válidas.
* **Tratamento de Resultados:** Converte o retorno do Prolog em dicionários nativos Python e exibe os cursos recomendados e suas respectivas áreas (ou informa quando nenhum curso atendeu integralmente ao perfil).

---

## 🛠️\. Tecnologias Utilizadas

* **SWI-Prolog (v8.4+)**: Ambiente livre para programação em lógica, responsável pela execução do motor de inferência, unificação e *backtracking*.
* **Python 3**: Linguagem de programação para captura de dados, manipulação de strings e interface com o usuário.
* **PySwip (v0.2.10+)**: Biblioteca de integração que faz a ponte FFI entre Python e a biblioteca dinâmica compartilhada `libswipl` do SWI-Prolog.

---

## 📂\. Estrutura do Projeto

```
.
├── cursos.pl        # Base de Conhecimento em Prolog (Fatos e Regras Lógicas de Inferência)
├── app.py           # Aplicação Principal em Python (Interface PySwip e Execução)
└── README.md        # Documentação Completa do Repositóri
```

## 🧠\. Conceitos Aplicados

O projeto coloca em prática os principais fundamentos da **Lógica Aplicada à Computação** e da **Programação Declarativa**:

1. **Lógica de Predicados e Cláusulas de Horn:** A base de conhecimento é formada por proposições declarativas estritamente verdadeiras.
2. **Fatos (`area/2` e `curso/3`):** Afirmações que definem os dados do domínio (ex.: `curso(sistemas_de_informacao, exatas, [logica, programacao, tecnologia]).`).
3. **Regras e Recursão (`atende_requisitos/2`):** Processamento de listas em Prolog utilizando a decomposição em Cabeça e Cauda (`[Req|Resto]`), com um caso base de parada `atende_requisitos([], _).` e uma chamada recursiva combinada ao predicado `member/2`.
4. **Unificação:** Processo pelo qual o motor do SWI-Prolog associa dinamicamente as variáveis da consulta (`Curso`, `Area`, `Requisitos`) aos termos da base de dados.
5. **Backtracking (Retrocesso Automático):** Mecanismo de busca exaustiva que permite ao Prolog testar alternativas quando uma regra falha, garantindo que todas as soluções válidas sejam encontradas.
6. **Baixo Acoplamento:** Separação entre a inteligência do sistema (regras lógicas) e a camada de apresentação (Python).


## 👥 \. Autoria

Trabalho prático desenvolvido para disciplina de **Lógica Aplicada à Computação (LAC)**.
