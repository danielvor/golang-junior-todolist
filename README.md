# Gerenciador de Tarefas - Go (Nível Júnior) 🚀

Um aplicativo simples e minimalista de listas de afazeres (To-Do List) construído do zero. Este projeto é ideal para entender os fundamentos da linguagem **Go** e desenvolver aplicações web completas (Fullstack) sem depender de frameworks externos.

## 🛠️ Tecnologias Utilizadas

### Backend (Go / Golang)
* Construído **exclusivamente com a biblioteca padrão** de Go (`net/http`, `encoding/json`, `sync`, etc).
* Foco no domínio dos fundamentos da linguagem, evitando frameworks como Gin ou Echo em um primeiro passo.
* Implementação de uma API REST completa (CRUD), rotas, manipulação de concorrência com Mutex e armazenamento de estado em memória.

### Frontend
* **HTML5:** Estrutura clara e semântica.
* **CSS3:** Estilização moderna através de variáveis e layout em *Dark Theme/Glassmorphism* usando recursos como `backdrop-filter`.
* **JavaScript (Vanilla):** Comunicação total baseada na `Fetch API` para requisições assíncronas ao backend manipulando a interface diretamente, tudo livre de frameworks pesados como React ou Vue.

## 🚀 Como Executar Localmente

### Pré-requisitos
* [Go 1.20+](https://go.dev/doc/install) instalado e devidamente adicionado ao PATH do seu sistema operacional.

### Passo a Passo

1. **Abra um terminal (prompt de comando ou powershell)** na pasta raiz do projeto.
2. **Execute o servidor localmente** usando o comando:
   ```bash
   go run main.go
   ```
3. O terminal mostrará que o servidor está no ar:
   ```text
   Servidor rodando em http://localhost:8080
   ```
4. **No seu navegador**, acesse: [http://localhost:8080](http://localhost:8080)

## 🏗️ O que você pode fazer no App?
* **Adicionar:** Inserir novas tarefas na sua lista diária.
* **Visualizar:** Mostrar todas as tarefas atuais através dos dados buscados no backend.
* **Concluir:** Clicar e dar "ok" (check) em uma tarefa pronta. O status é salvo online.
* **Apagar:** Retirar tarefas da listagem definitivamente.

## 🧠 Principais Conceitos Abordados no Código
* Arquitetura de Software Client-Server.
* Construção e Arquitetura de um servidor HTTP Nativo utilizando `http.HandleFunc`.
* Serialização e Deserialização de formatos JSON.
* Solução para Data Races com bloqueio de leitura/escrita via `sync.Mutex`.
* Servindo arquivos estáticos (HTML/CSS/JS) com a classe nativa `http.FileServer`.
* Consumo assíncrono de APIs com Promessas e o formato `async/await` no JS.

---
*Projeto construído como exercício prático de fundamentos Go e Web Dev Vanilla.*
