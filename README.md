# 🧹 Limpeza Premium Windows — Cache & Temp Cleaner

<p align="center">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-blue?style=for-the-badge&logo=windows" />
  <img src="https://img.shields.io/badge/Batch-Script-red?style=for-the-badge&logo=gnubash" />
  <img src="https://img.shields.io/badge/Admin-Required-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Recycle%20Bin-Bypassed-black?style=for-the-badge" />
</p>

## 🚀 Sobre o projeto

**Limpeza Premium Windows** é um script `.bat` criado para realizar uma limpeza completa, rápida e prática em computadores Windows, removendo arquivos temporários, caches acumulados, registros recentes, cache de navegadores, cache de GPU, cache do Windows Update, arquivos do FiveM e outros diretórios que costumam pesar o sistema com o tempo.

O objetivo é entregar uma solução simples de **um clique**, focada em usuários que querem recuperar espaço, reduzir acúmulo de lixo digital e manter o sistema mais organizado sem depender de programas externos.

> O script remove os arquivos diretamente, sem enviar para a Lixeira.

---

## ⚠️ Aviso importante

Este projeto foi desenvolvido para limpar **arquivos temporários e caches seguros**, mas qualquer ferramenta de limpeza deve ser usada com responsabilidade.

Antes de executar:

- Feche navegadores, jogos, Steam, Discord, FiveM e programas abertos.
- Execute como administrador.
- Leia o código antes de rodar, especialmente se você pretende modificar o script.
- Arquivos em uso pelo Windows ou por algum programa podem não ser removidos, e isso é normal.
- Alguns caches serão recriados automaticamente pelo sistema após o uso.

Este script **não apaga documentos pessoais**, fotos, vídeos, downloads, área de trabalho ou arquivos importantes do usuário.

---

## ✨ Principais recursos

- Limpeza automática de temporários do usuário.
- Limpeza de temporários do Windows.
- Remoção de arquivos recentes do Explorer.
- Limpeza de Prefetch.
- Limpeza de cache DNS.
- Limpeza de cache do Windows Update.
- Limpeza de Delivery Optimization.
- Limpeza de cache de ícones e thumbnails.
- Limpeza de cache de navegadores baseados em Chromium.
- Limpeza de cache do Firefox.
- Limpeza de cache de GPU e DirectX.
- Limpeza de cache NVIDIA e AMD.
- Limpeza de caches comuns de Discord, Steam e VS Code.
- Limpeza de cache local do FiveM.
- Execução do DISM para limpeza de componentes antigos do Windows.
- Autoelevação para administrador.
- Relatório automático gerado na Área de Trabalho.
- Exclusão permanente, sem enviar arquivos para a Lixeira.

---

## 🧠 Filosofia do projeto

A ideia deste script não é sair apagando qualquer pasta agressivamente.

Muitos scripts de limpeza disponíveis na internet cometem o erro de apagar diretórios inteiros como `AppData`, `LocalAppData`, perfis de navegador ou dados de programas sem separar cache de configuração.

Este projeto segue uma abordagem mais segura:

> Limpar o que é cache.  
> Preservar o que é configuração.  
> Ignorar o que está em uso.  
> Não destruir dados do usuário.

---

## 🗂️ O que o script limpa

### Temporários do usuário

```txt
%TEMP%
%TMP%
%LOCALAPPDATA%\Temp
```

Essas pastas acumulam arquivos temporários criados por instaladores, navegadores, jogos, launchers e programas diversos.

---

### Temporários do Windows

```txt
C:\Windows\Temp
```

Diretório usado pelo próprio Windows e por serviços do sistema para armazenar arquivos temporários.

---

### Arquivos recentes do Windows

```txt
%APPDATA%\Microsoft\Windows\Recent
%APPDATA%\Microsoft\Windows\Recent\AutomaticDestinations
%APPDATA%\Microsoft\Windows\Recent\CustomDestinations
```

Remove atalhos e histórico de arquivos recentes exibidos pelo Windows Explorer.

---

### Prefetch

```txt
C:\Windows\Prefetch
```

Remove arquivos de otimização de inicialização de programas.

> Observação: após limpar o Prefetch, alguns programas podem abrir um pouco mais devagar na primeira execução. O Windows recria esses arquivos automaticamente.

---

### Cache do Windows Explorer

```txt
%LOCALAPPDATA%\Microsoft\Windows\Caches
%LOCALAPPDATA%\Microsoft\Windows\INetCache
%LOCALAPPDATA%\Microsoft\Windows\WebCache
%LOCALAPPDATA%\Microsoft\Windows\Explorer
```

Inclui cache de miniaturas, ícones e arquivos auxiliares do Explorer.

O script reinicia o `explorer.exe` automaticamente para liberar arquivos travados antes de apagar `thumbcache` e `iconcache`.

---

### Cache DNS

```bat
ipconfig /flushdns
```

Limpa o cache DNS local do Windows, podendo ajudar em alguns problemas de resolução de domínio, sites que não carregam corretamente ou DNS antigo preso no sistema.

---

### Windows Update e Delivery Optimization

```txt
C:\Windows\SoftwareDistribution\Download
C:\ProgramData\Microsoft\Windows\DeliveryOptimization\Cache
```

Remove arquivos baixados e temporários usados pelo Windows Update e pelo serviço de otimização de entrega.

O script para temporariamente alguns serviços relacionados, limpa os caches e depois tenta iniciá-los novamente.

---

### Cache de GPU, DirectX, NVIDIA e AMD

```txt
%LOCALAPPDATA%\D3DSCache
%LOCALAPPDATA%\NVIDIA\DXCache
%LOCALAPPDATA%\NVIDIA\GLCache
%APPDATA%\NVIDIA\ComputeCache
C:\ProgramData\NVIDIA Corporation\NV_Cache
%LOCALAPPDATA%\AMD\DxCache
%LOCALAPPDATA%\AMD\GLCache
%LOCALAPPDATA%\AMD\VkCache
```

Esses caches podem acumular bastante espaço, principalmente em computadores usados para jogos, edição, FiveM, GTA V, emuladores e softwares gráficos.

> Após a limpeza, alguns jogos podem recompilar shaders na primeira abertura.

---

### Navegadores

O script limpa cache técnico dos navegadores sem apagar senhas, favoritos ou histórico manualmente.

Compatível com:

- Google Chrome
- Microsoft Edge
- Brave Browser
- Opera
- Opera GX
- Mozilla Firefox

Pastas limpas nos perfis Chromium:

```txt
Cache
Code Cache
GPUCache
ShaderCache
GrShaderCache
Service Worker\CacheStorage
```

Pastas limpas no Firefox:

```txt
cache2
startupCache
thumbnails
```

---

### Aplicativos comuns

O script também limpa caches de aplicativos populares:

#### Discord

```txt
%APPDATA%\discord\Cache
%APPDATA%\discord\Code Cache
%APPDATA%\discord\GPUCache
```

Também inclui versões:

- Discord Canary
- Discord PTB

#### Steam

```txt
%LOCALAPPDATA%\Steam\htmlcache
```

#### Visual Studio Code

```txt
%APPDATA%\Code\Cache
%APPDATA%\Code\Code Cache
%APPDATA%\Code\GPUCache
```

---

### FiveM

Limpeza de caches locais do FiveM:

```txt
%LOCALAPPDATA%\FiveM\FiveM.app\data\cache
%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache
%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache-priv
%LOCALAPPDATA%\FiveM\FiveM.app\data\nui-storage
%LOCALAPPDATA%\FiveM\FiveM.app\data\game-storage
```

Essa limpeza pode ajudar em problemas como:

- Texturas bugadas.
- Cache antigo de servidor.
- NUI travada.
- Arquivos antigos carregando incorretamente.
- Dados temporários pesando o cliente.

> No primeiro acesso ao servidor após a limpeza, o FiveM pode baixar novamente alguns arquivos.

---

### DISM — limpeza de componentes antigos

O script executa:

```bat
Dism.exe /Online /Cleanup-Image /StartComponentCleanup /Quiet
```

Esse comando usa a ferramenta nativa do Windows para remover componentes antigos e superseded updates do sistema.

---

## 🛡️ O que o script NÃO faz

Este script **não**:

- Apaga arquivos da pasta Downloads.
- Apaga Área de Trabalho.
- Apaga Documentos, Imagens, Vídeos ou Músicas.
- Apaga senhas salvas do navegador.
- Apaga favoritos do navegador.
- Apaga saves de jogos propositalmente.
- Apaga programas instalados.
- Altera registro do Windows.
- Desativa serviços permanentemente.
- Instala dependências externas.
- Baixa arquivos da internet.

---

## 🔐 Permissões necessárias

O script precisa ser executado como **Administrador** porque algumas pastas e serviços do Windows exigem permissão elevada.

Caso seja aberto sem administrador, ele tenta solicitar a elevação automaticamente usando PowerShell:

```bat
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
```

---

## 📋 Relatório de limpeza

Ao finalizar, o script gera automaticamente um relatório na Área de Trabalho do usuário.

Exemplo de nome:

```txt
relatorio_limpeza_windows_12345.txt
```

Esse relatório registra:

- Data e horário da execução.
- Usuário atual.
- Pastas processadas.
- Caminhos ignorados por não existirem.
- Possíveis erros de permissão ou arquivos em uso.

---

## 📦 Estrutura recomendada do repositório

```txt
Limpeza-Premium-Windows/
├── Limpeza_Premium_Windows_DOIZZP.bat
├── README.md
├── LICENSE
└── screenshots/
    └── preview.png
```

---

## ⚙️ Como usar

### 1. Baixe o arquivo

Baixe o arquivo:

```txt
Limpeza_Premium_Windows_DOIZZP.bat
```

### 2. Feche programas abertos

Para melhor resultado, feche:

- Navegadores.
- Discord.
- Steam.
- FiveM.
- Jogos.
- Launchers.
- Editores de código.
- Programas pesados.

### 3. Execute como administrador

Clique com o botão direito no arquivo `.bat` e selecione:

```txt
Executar como administrador
```

### 4. Aguarde a finalização

O processo será exibido no terminal.

No final, o script informará onde salvou o relatório.

---

## 🧪 Recomendação de uso

Uso recomendado:

- 1 vez por semana para usuários comuns.
- 2 vezes por semana para quem joga bastante.
- Após atualizações grandes do Windows.
- Após problemas com cache em jogos.
- Após bugs visuais ou NUI no FiveM.
- Após acúmulo grande de arquivos temporários.

Evite rodar várias vezes no mesmo dia sem necessidade, porque muitos caches serão recriados automaticamente.

---

## 🧩 Personalização

Você pode editar o script e adicionar novos diretórios usando a função:

```bat
call :CleanFolder "CAMINHO_DA_PASTA" "NOME AMIGAVEL"
```

Exemplo:

```bat
call :CleanFolder "%LOCALAPPDATA%\MeuPrograma\Cache" "MeuPrograma Cache"
```

Para apagar arquivos por padrão específico:

```bat
call :DeletePattern "CAMINHO\*.tmp" "Arquivos TMP personalizados"
```

---

## 🧯 Segurança técnica

O script usa comandos nativos do Windows:

- `del /f /q /a`
- `rd /s /q`
- `ipconfig /flushdns`
- `net stop`
- `net start`
- `taskkill`
- `DISM`

A exclusão é direta e permanente. Isso significa que os arquivos removidos não passam pela Lixeira.

Arquivos protegidos, bloqueados ou em uso são ignorados ou registrados no relatório.

---

## ❓ Perguntas frequentes

### Isso aumenta FPS?

Indiretamente, pode ajudar em alguns casos.

O script não faz overclock, não altera driver e não promete ganho mágico de FPS. Porém, ao limpar cache corrompido, shaders antigos, arquivos temporários e excesso de lixo digital, pode melhorar estabilidade, reduzir travamentos e resolver bugs causados por cache antigo.

---

### Posso usar no Windows 11?

Sim. O script foi pensado para Windows 10 e Windows 11.

---

### Posso usar no Windows 7 ou 8?

Não é o foco do projeto. Alguns caminhos ou comandos podem não funcionar corretamente em versões antigas do Windows.

---

### Ele apaga senhas do navegador?

Não. O script limpa apenas cache técnico dos navegadores. Ele não remove propositalmente senhas, favoritos, histórico ou cookies.

---

### Ele apaga arquivos do FiveM?

Ele apaga apenas caches locais do FiveM. O jogo pode baixar novamente arquivos necessários ao entrar em servidores.

---

### Preciso reiniciar o PC depois?

Não é obrigatório, mas é recomendado reiniciar após uma limpeza grande, principalmente se o script limpou caches do Windows Update, GPU ou Explorer.

---

## 🤝 Contribuições

Contribuições são bem-vindas.

Você pode ajudar com:

- Novos diretórios seguros de cache.
- Melhorias na estrutura do script.
- Tradução para outros idiomas.
- Melhor tratamento de logs.
- Versão PowerShell.
- Interface gráfica simples.
- Modo silencioso.
- Modo gamer.
- Modo FiveM.

Antes de abrir um Pull Request, confira se a alteração não apaga dados sensíveis do usuário.

---

## 🧠 Roadmap

Ideias para versões futuras:

- [ ] Criar versão PowerShell.
- [ ] Criar interface visual.
- [ ] Criar modo de limpeza rápida.
- [ ] Criar modo de limpeza profunda.
- [ ] Criar opção específica para FiveM.
- [ ] Criar opção específica para jogos.
- [ ] Criar sistema de backup opcional.
- [ ] Criar contador aproximado de espaço liberado.
- [ ] Criar versão multilíngue.
- [ ] Criar instalador `.exe`.

---

## 🧾 Licença

Este projeto pode ser distribuído sob a licença MIT.

Você pode usar, modificar e compartilhar livremente, desde que mantenha os créditos do projeto original.

---

## ⭐ Apoie o projeto

Se este script te ajudou, deixe uma estrela no repositório.

Isso ajuda outras pessoas a encontrarem uma ferramenta simples, direta e útil para manter o Windows mais limpo.

---

## 👨‍💻 Créditos

Projeto criado com foco em praticidade, performance e segurança para usuários Windows, gamers e comunidade FiveM.

Desenvolvido por **DOIZZP / POOLSHEV**.
