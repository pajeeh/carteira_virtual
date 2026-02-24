# 🏦 Freelance OS - Carteira Virtual

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/sqlite-%2307405e.svg?style=for-the-badge&logo=sqlite&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)

> **Status do Projeto:** Em desenvolvimento 🚀

O **Freelance OS** é uma aplicação desktop nativa desenvolvida para auxiliar desenvolvedores independentes na gestão financeira de seus contratos. Focada em performance e estética "Tech/Dark", a ferramenta oferece um controle preciso de ganhos com persistência de dados local segura.

---

## ✨ Funcionalidades

- **Gestão de Saldo:** Visualização em tempo real do saldo total disponível.
- **Histórico de Contratos:** Registro detalhado de transações, incluindo nome do serviço, valor e data.
- **Persistência SQLite:** Armazenamento local robusto utilizando SQLite com integração FFI para Windows.
- **Formatação Brasileira:** Valores exibidos automaticamente no padrão `pt_BR` (R$ 1.000,00).
- **Interface Premium:** Design moderno com gradientes, sombras suaves e tipografia otimizada para leitura.

---

## 🛠️ Tecnologias e Arquitetura

O projeto foi construído seguindo princípios de **Clean Code** e **Modularização**:

- **Flutter Desktop:** Compilação nativa para Windows garantindo alta performance.
- **Padrão Controller/Repository:** Separação clara entre a lógica de negócio e o acesso aos dados.
- **Encapsulamento:** Uso rigoroso de variáveis privadas e getters para proteção de estado.
- **Componentização:** UI dividida em widgets independentes para facilitar a manutenção.

---

## 🚀 Como Executar

### Pré-requisitos
Devido ao uso do SQLite nativo, este projeto requer:
1. **Visual Studio 2022** com a carga de trabalho "Desenvolvimento para desktop com C++" instalada.
2. **Flutter SDK** (versão 3.22 ou superior).

### Instalação
1. Clone o repositório:
   ```bash
   git clone [https://github.com/SeuUsuario/carteira_virtual.git](https://github.com/SeuUsuario/carteira_virtual.git)
