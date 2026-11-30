<div align="center">

# 🗺️ Bauru's Tour

### *Qual área vamos explorar hoje?*

Um guia desktop para descobrir a **história, a cultura e os pontos turísticos** de Bauru-SP.

![C#](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=csharp&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![Windows Forms](https://img.shields.io/badge/Windows%20Forms-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![JSON](https://img.shields.io/badge/JSON-000000?style=for-the-badge&logo=json&logoColor=white)
![Status](https://img.shields.io/badge/status-conclu%C3%ADdo-2EA44F?style=for-the-badge)

</div>

---

## 📑 Sumário

- [Sobre o projeto](#-sobre-o-projeto)
- [Para quem é](#-para-quem-é)
- [Funcionalidades](#-funcionalidades)
- [Telas](#️-telas)
- [Como usar o app](#-como-usar-o-app)
- [Categorias e pontos turísticos](#-categorias-e-pontos-turísticos)
- [Arquitetura](#️-arquitetura)
- [Estrutura de pastas](#-estrutura-de-pastas)
- [Tecnologias](#️-tecnologias)
- [Como executar](#-como-executar)
- [Decisões de projeto](#-decisões-de-projeto)
- [Dúvidas frequentes](#-dúvidas-frequentes)
- [Roadmap](#-roadmap)
- [Como contribuir](#-como-contribuir)
- [Licença](#-licença)
- [Autores](#-autores)

---

## 📖 Sobre o projeto

**Bauru's Tour** é um aplicativo desktop que reúne, em um só lugar, os principais pontos turísticos de Bauru: parques, museus, teatro, centros culturais e muito mais.

A ideia é simples: o usuário digita o que quer conhecer, busca, e recebe uma lista de lugares com foto, descrição, endereço e link direto para o mapa. Os lugares preferidos podem ser salvos nos **favoritos** e continuam lá na próxima vez que o app for aberto.

O projeto nasceu como trabalho da faculdade e também como uma forma de aprender **arquitetura de software** na prática, separando tela, regras e dados em camadas bem definidas.

## 🎯 Para quem é

| Público | Como o app ajuda |
|---|---|
| 🧳 **Turistas** | Descobrir o que visitar e como chegar |
| 🏠 **Moradores de Bauru** | Redescobrir a história e a cultura da própria cidade |
| 🎓 **Estudantes (14+)** | Conhecer o patrimônio local de forma leve e visual |

---

## ✨ Funcionalidades

- [x] 🏁 **Tela inicial** com o convite *"Começar minha jornada"*
- [x] 🔎 **Tela de busca** com campo de pesquisa e botão **Buscar**
- [x] 📦 **Base de dados** em JSON com **21 pontos turísticos** divididos em **4 categorias**
- [x] 🧱 **Camadas de Models e Data** funcionando
- [x] 🧠 **Camada de Services** com busca por **nome** e por **categoria**
- [x] 📋 **Lista de resultados** em cards exibida ao clicar em *Buscar*
- [x] 🎨 **Filtro rápido por categoria** (chips de categoria)
- [x] ❤️ **Favoritos**: salve seus pontos preferidos, que continuam salvos ao fechar o app
- [x] 🖼️ **Tela de detalhes** com descrição e endereço do ponto
- [x] 📸 **Foto de capa** em cada ponto e **galeria de fotos** na tela de detalhes
- [x] 📍 Botão **"Abrir no Maps"** usando o link de cada local
- [x] 🎲 Botão **"Me surpreenda!"** para sugerir um lugar aleatório
- [x] ⭐ **Avaliação por estrelas** na tela de detalhes
- [x] 🧭 Botões **"Como chegar"** e **"Compartilhar"**, com **mapa** embutido na tela de detalhes
- [x] 🏷️ Etiquetas de **categoria**, **entrada gratuita** e **aberto agora**
- [x] 🖥️ **Layout redesenhado**: tema claro, menu lateral (Início, Mapa, Favoritos, Créditos) e tela cheia

---

## 🖼️ Telas

<div align="center">

| Tela inicial | Tela de busca |
|:---:|:---:|
| ![Tela inicial](docs/00_tela_inicial.png) | ![Tela de busca](docs/01_tela_de_busca.png) |

| Detalhes e galeria | Favoritos |
|:---:|:---:|
| ![Tela de detalhes](docs/07_lugar_favoritado.png) | ![Favoritos](docs/11_meus_favoritos.png) |

</div>

---

## 🧭 Como usar o app

1. **Abra o app** e clique em **"Começar minha jornada"**.
2. Na tela de busca, **digite o nome** de um local (ex.: *"museu"*) ou **escolha uma categoria** nos chips para filtrar.
3. Clique em **Buscar** para ver os resultados em cards, cada um com foto de capa.
4. Clique em um card para abrir a **tela de detalhes**: descrição, endereço e galeria de fotos.
5. Use o botão **❤️** para salvar o ponto nos **Favoritos**. Eles ficam gravados mesmo depois de fechar o app.
6. Clique em **"Abrir no Maps"** para ver o caminho até o local no navegador.
7. Use o **menu lateral** para navegar entre **Início, Mapa, Favoritos e Créditos**.

> ⌨️ **Atalhos:** **F11** alterna a tela cheia e **Esc** sai da tela cheia ou fecha o app.

---

## 🗂️ Categorias e pontos turísticos

O arquivo `pontos.json` reúne **21 pontos** distribuídos em **4 categorias**.

| Categoria | Exemplos de pontos |
|---|---|
| 🌳 **Natureza** | Parque Vitória Régia, Jardim Botânico, Horto Florestal, Bosque da Comunidade |
| 🍽️ **Gastronomia** | Flipper, Coisa Boa do Chef Moa |
| 🎭 **Lazer e Cultura** | *(preencher)* |
| 🛍️ **Compras** | *(preencher)* |

---|---|:---:|
| 🌳 Parques e natureza | *(preencher)* | — |
| 🏛️ Museus e história | *(preencher)* | — |
| 🎭 Teatro e cultura | *(preencher)* | — |
| 🏙️ Outros / Centros culturais | *(preencher)* | — |
| | **Total** | **21** |

---

## 🏗️ Arquitetura

O projeto segue a ideia de **separar responsabilidades**: cada camada faz uma coisa só e conversa apenas com a vizinha.

```
┌─────────────────────────────┐
│   Interface (Windows Forms) │   ← o que o usuário vê e clica
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│   Services                  │   ← regras: buscar por nome, filtrar por categoria, favoritos
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│   Data                      │   ← leitura do arquivo JSON
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│   Models                    │   ← o formato de um Ponto Turístico
└─────────────────────────────┘
```

### 📐 Modelo de dados

Cada ponto turístico no `pontos.json` possui:

| Campo | Descrição |
|---|---|
| `Id` | Identificador único do ponto |
| `Nome` | Nome do local |
| `Descricao` | Texto explicando a história e o que o lugar oferece |
| `Imagem` | Foto do local |
| `Categoria` | Grupo ao qual o ponto pertence |
| `Endereco` | Endereço para visita |
| `LinkMaps` | Link direto para o local no mapa |

Exemplo de um registro:

```json
{
  "Id": 1,
  "Nome": "Nome do ponto turístico",
  "Descricao": "Breve texto sobre a história e o que o lugar oferece.",
  "Imagem": "Imagens/nome-do-ponto.jpg",
  "Categoria": "Natureza",
  "Endereco": "Rua Exemplo, 123 - Bauru/SP",
  "LinkMaps": "https://maps.google.com/..."
}
```

---

## 📁 Estrutura de pastas

<!-- TODO: ajustar os nomes conforme o repositório real -->

```
Bauru-s-Tour/
├── Models/        # Classe PontoTuristico
├── Data/          # Leitura do pontos.json e dos favoritos
├── Services/      # Busca por nome/categoria e gerenciamento de favoritos
├── Forms/         # Telas (inicial, busca, detalhes, favoritos, sobre)
├── Imagens/       # Fotos dos pontos turísticos
├── docs/          # Prints usados neste README
├── pontos.json    # Base de dados dos pontos turísticos
└── README.md
```

---

## 🛠️ Tecnologias

- **C#** com **.NET**
- **Windows Forms** para a interface desktop
- **JSON** para armazenar os dados (sem banco de dados, de propósito: simples e portátil)
- **Git e GitHub** para versionamento
- **Asana** para organizar e planejar as tarefas

---

## 🚀 Como executar

**Pré-requisitos:**

| Item | Versão |
|---|---|
| Sistema operacional | Windows 10 ou superior |
| [.NET SDK](https://dotnet.microsoft.com/download) | Versão usada no projeto (veja o `.csproj`) |
| IDE | Visual Studio 2022 ou superior, com a carga de trabalho **"Desenvolvimento para desktop com .NET"** |
| Conexão com a internet | Necessária apenas para o botão **"Abrir no Maps"** |

```bash
# 1. Clone o repositório
git clone https://github.com/viniciuscury147-spec/Bauru-s-Tour.git

# 2. Entre na pasta
cd Bauru-s-Tour

# 3. Abra a solução no Visual Studio e pressione F5
```

Ou, pela linha de comando:

```bash
dotnet run
```

> 💡 Dica: **F11** alterna a tela cheia e **Esc** sai dela ou fecha o app.

---

## 🧠 Decisões de projeto

- **JSON em vez de banco de dados:** o volume de dados é pequeno (21 pontos), então um arquivo simples deixa o projeto leve, fácil de editar e portátil.
- **Arquitetura em camadas:** separar Interface, Services, Data e Models facilita a manutenção e permite trocar uma parte (ex.: a fonte de dados) sem mexer nas outras.
- **Favoritos persistentes:** a lista de favoritos é gravada em arquivo, para que continue disponível após fechar o app.
- **Tela cheia e tema claro:** escolha de design para deixar a experiência mais imersiva e visual.

---

## ❓ Dúvidas frequentes

**O app funciona no Mac ou no Linux?**
Não. Windows Forms é uma tecnologia exclusiva do Windows. Uma versão web ou mobile está nas ideias para o futuro.

**Preciso de internet para usar?**
Só para abrir o local no Maps. Busca, detalhes, fotos e favoritos funcionam offline.

**Como adiciono um novo ponto turístico?**
Inclua um novo registro no `pontos.json` seguindo o [modelo de dados](#-modelo-de-dados), com um `Id` único, e coloque a foto na pasta de imagens.

**Onde ficam salvos os favoritos?**
Em um arquivo local, lido novamente sempre que o app é aberto.

**Como saio da tela cheia ou fecho o app?**
**F11** alterna a tela cheia e **Esc** sai dela ou fecha o app.

---

## 🧭 Roadmap

```
✅ Definir tema, público e dados
✅ Criar modelos e leitura do JSON
✅ Desenhar tela inicial e tela de busca
✅ Exibir lista de resultados na busca
✅ Implementar busca por nome e categoria
✅ Favoritos com persistência
✅ Tela de detalhes com galeria de fotos
✅ Integração com o link do mapa
✅ Redesenho da interface
```

### 🔮 Ideias para o futuro

- Mais pontos turísticos e novas categorias
- Roteiros prontos (ex.: "um dia em Bauru")
- Mapa interativo com todos os pontos na aba **Mapa**
- Versão para celular ou web

---

## 🤝 Como contribuir

Sugestões e melhorias são bem-vindas!

1. Faça um **fork** do projeto
2. Crie uma branch: `git checkout -b minha-melhoria`
3. Faça o commit: `git commit -m "Descrição da melhoria"`
4. Envie para o seu fork: `git push origin minha-melhoria`
5. Abra um **Pull Request**

Encontrou um erro ou tem uma ideia? Abra uma **Issue** no repositório.

---

## 📄 Licença

<!-- TODO: escolher uma licença (ex.: MIT) e adicionar o arquivo LICENSE -->

Este projeto foi desenvolvido para fins **acadêmicos e educacionais**. Defina aqui a licença de uso (por exemplo, [MIT](https://opensource.org/licenses/MIT)) e adicione o arquivo `LICENSE` na raiz do repositório.

> 📷 As fotos e descrições dos pontos turísticos são usadas apenas com finalidade educativa. Os direitos pertencem aos respectivos autores e fontes.

---

## 👨‍💻 Autores

Feito com 💜 por:

<div align="center">

| 👤 **Vinicius Cury** | 👤 **Matheus Faria** | 👤 **Luis Otávio Pavanato** | 👤 **Gustavo Fontanez** |
|:---:|:---:|:---:|:---:|
| [![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/viniciuscury147-spec) | [![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/louplin) | [![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/luispavanato) | [![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/gustavohfontanez2007-lgtm) |
| [![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/vinicius-cury-258896324/) | [![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/matheusqfaria/) | [![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/luis-ot%C3%A1vio-capoani-pavanato-613b1a378) | [![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gustavo-fontanez-177512403) |

</div>

---

<div align="center">

*Bauru's Tour: conheça a cidade, um ponto de cada vez.* 🗺️

</div>
