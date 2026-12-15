# Meu Gerenciador Financeiro

Sistema de controle financeiro pessoal executado via terminal (CLI), desenvolvido em **Dart** como entrega do **Desafio 3** da trilha de programação.

## Integrantes e Trilha
* **Integrante:** Arthur Araújo
* **Trilha:** Trilha de Desenvolvimento Dart / Programação (Desafio 3 — Meu Gerenciador Financeiro)

---

## Sobre o Projeto
O **Meu Gerenciador Financeiro** permite registrar receitas e despesas em memória, listar e filtrar movimentações por tipo ou categoria, remover lançamentos pelo identificador único e consultar um resumo financeiro completo com carregamento assíncrono e agrupamento de gastos por categoria.

### Funcionalidades
* **Registro de Receitas e Despesas:** Cadastro com geração automática de ID único, descrição, valor positivo/finito, tipo (`receita` ou `despesa`) e categoria.
* **Listagem Completa:** Exibição de todas as movimentações registradas formatadas em reais (`R$`) com duas casas decimais.
* **Filtros Dinâmicos:** Consulta filtrada por tipo de movimentação ou por categoria (insensível a maiúsculas/minúsculas).
* **Remoção por ID:** Exclusão de movimentações a partir do identificador único com atualização imediata do saldo.
* **Resumo Financeiro Assíncrono:** Simulação de carregamento com `Future.delayed`, exibindo total de receitas, total de despesas, saldo atual (podendo ser negativo) e distribuição dos gastos por categoria via `Map<String, double>`.
* **Tratamento de Erros e Validações:** Uso de blocos `try/catch` para impedir encerramentos inesperados diante de entradas vazias, valores não numéricos/negativos ou IDs inexistentes.

---

## Estrutura do Projeto

```text
gerenciador_financeiro/
├── bin/
│   ├── gerenciador_financeiro.dart   # Ponto de entrada e loop principal do menu
│   └── interface.dart                # Funções de leitura, formatação e exibição no terminal
├── lib/
│   ├── movimentacao.dart             # Modelo da classe Movimentacao
│   └── gerenciador.dart              # Regras de negócio, filtros, cálculos e resumo assíncrono
├── pubspec.yaml
└── README.md

Para executar:
git clone <URL_DO_SEU_REPOSITORIO>
cd gerenciador_financeiro
Baixe as dependências (se necessário) e execute o sistema:
dart pub get
dart run

Como a IA ajudou: Foi utilizada como apoio na organização modular entre bin/ e lib/, na estruturação das funções de interação via terminal (interface.dart) e na revisão das validações de entrada e tratamento de exceções (try/catch). Além disso: Ajustamos a ordem de validação na etapa de cadastro para validar descrição e categoria vazias antes da leitura do valor numérico, adaptamos os imports de pacote (package:gerenciador_financeiro/...) e estruturamos os dados fictícios iniciais para demonstração.Ai os fluxos foram testados manualmente 