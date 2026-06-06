# 🚀 Release v2.0.0 — DOIZZP Optimizer: Limpeza, Reparo e Otimização Windows

## 📌 Visão geral

A versão **2.0.0** do **DOIZZP Optimizer** transforma o antigo script de limpeza em uma ferramenta mais completa para manutenção rápida do Windows.

Agora o projeto não é apenas um limpador de arquivos temporários. Ele também atua como um utilitário de **otimização, verificação de integridade do sistema e reparo básico de rede**, mantendo a proposta original de ser simples, direto e executável em apenas um clique.

Esta versão foi pensada para usuários que querem limpar caches acumulados, corrigir problemas comuns de conexão, verificar arquivos corrompidos do Windows e manter o sistema mais organizado sem depender de programas externos.

---

## ✨ Destaques da versão

- Nova abertura personalizada com arte ASCII **DOIZZP**.
- Identidade visual com referência ao **Gengar** e **Hello Kitty**.
- Mantida a base completa de limpeza da versão anterior.
- Adicionado comando de verificação de integridade do Windows.
- Adicionados comandos de renovação e reparo de rede.
- Melhor organização visual no terminal.
- Relatório de execução salvo automaticamente.
- Execução permanente dos arquivos removidos, sem enviar para a Lixeira.
- Script continua usando apenas recursos nativos do Windows.

---

## 🆕 Novidades

### 🎨 Nova tela inicial personalizada

A versão 2.0 agora inicia com uma arte ASCII exclusiva com o nome:

```txt
DOIZZP
```

A abertura também traz uma identidade própria com elementos inspirados em **Gengar** e **Hello Kitty**, deixando o script com uma apresentação mais marcante e personalizada.

---

### 🛠️ Verificação de integridade do Windows

Foi adicionado o comando:

```bat
sfc /scannow
```

Esse recurso executa o **System File Checker**, ferramenta nativa do Windows responsável por verificar e tentar reparar arquivos protegidos do sistema que possam estar corrompidos ou ausentes.

Esse comando pode ajudar em situações como:

- Travamentos estranhos do Windows.
- Erros em arquivos do sistema.
- Falhas após atualizações.
- Problemas com recursos nativos do Windows.
- Instabilidade geral do sistema.

---

### 🌐 Reparo e renovação de rede

A versão 2.0 adiciona uma sequência de comandos para renovação e reparo básico da conexão:

```bat
ipconfig /release
ipconfig /renew
ipconfig /flushdns
netsh winsock reset
```

Esses comandos podem ajudar em problemas como:

- Internet instável.
- DNS travado.
- Sites que não carregam corretamente.
- Problemas após troca de rede.
- Falhas de resolução de domínio.
- Conexão limitada.
- Erros relacionados ao Winsock.

> Após o `netsh winsock reset`, é recomendado reiniciar o computador para aplicar completamente as alterações.

---

## 🧹 Limpezas mantidas da versão anterior

A base de limpeza foi preservada e continua removendo caches e arquivos temporários de diversos locais do sistema.

Entre os principais itens limpos estão:

- `%TEMP%`
- `%TMP%`
- `%LOCALAPPDATA%\Temp`
- `C:\Windows\Temp`
- Arquivos recentes do Windows
- Cache do Windows Explorer
- Cache de ícones
- Cache de miniaturas
- Prefetch
- Cache DNS
- Cache do Windows Update
- Delivery Optimization
- DirectX Shader Cache
- Caches NVIDIA
- Caches AMD
- Cache de navegadores Chromium
- Cache do Firefox
- Cache do Discord
- Cache do Steam
- Cache do Visual Studio Code
- Cache local do FiveM

---

## 🎮 Melhorias para gamers e FiveM

A versão 2.0 continua trazendo limpeza dedicada para arquivos temporários e caches usados em ambientes de jogos, especialmente para quem joga **FiveM**.

O script remove caches locais que podem estar relacionados a:

- Texturas bugadas.
- Cache antigo de servidor.
- NUI travada.
- Arquivos temporários acumulados.
- Dados antigos baixados por servidores.
- Problemas visuais causados por cache corrompido.

> No primeiro acesso a alguns servidores após a limpeza, o FiveM pode baixar novamente arquivos necessários.

---

## ⚠️ Avisos importantes

Esta versão executa comandos mais avançados do que a versão anterior.

Antes de rodar o script, recomenda-se:

- Fechar navegadores.
- Fechar Discord.
- Fechar Steam.
- Fechar FiveM.
- Fechar jogos e launchers.
- Salvar arquivos abertos.
- Executar como administrador.

Durante a etapa de rede, sua conexão pode cair temporariamente por causa do comando:

```bat
ipconfig /release
```

Ela deve retornar após:

```bat
ipconfig /renew
```

Após o comando:

```bat
netsh winsock reset
```

é recomendado reiniciar o computador.

---

## 🔐 Segurança

O script continua seguindo a mesma filosofia da versão anterior:

> Limpar cache, preservar dados importantes.

Ele **não apaga propositalmente**:

- Documentos pessoais.
- Downloads.
- Área de Trabalho.
- Imagens.
- Vídeos.
- Músicas.
- Senhas salvas.
- Favoritos do navegador.
- Programas instalados.
- Saves de jogos.

A exclusão continua sendo feita de forma direta e permanente, sem envio para a Lixeira.

---

## 📋 Relatório de execução

Ao final da execução, o script gera um relatório automático na Área de Trabalho.

O relatório registra:

- Data e horário da execução.
- Usuário atual.
- Pastas processadas.
- Caminhos ignorados.
- Possíveis erros de permissão.
- Arquivos que não puderam ser removidos por estarem em uso.
- Saídas dos comandos de manutenção.

---

## 🧩 Upgrade da versão anterior

Para atualizar da versão anterior para a **v2.0.0**, basta substituir o arquivo antigo pelo novo:

```txt
DOIZZP_Optimizer_2_0_Limpeza_Reparo_Rede.bat
```

Não é necessário instalar dependências adicionais.

---

## ⚙️ Como usar

1. Baixe o arquivo `.bat` da release.
2. Feche programas abertos.
3. Clique com o botão direito no arquivo.
4. Selecione **Executar como administrador**.
5. Aguarde a conclusão.
6. Reinicie o PC após a finalização, principalmente por causa do reset de Winsock.

---

## ✅ Recomendações de uso

Uso recomendado:

- Após grande acúmulo de arquivos temporários.
- Após bugs de cache em jogos.
- Após problemas de DNS.
- Após instabilidade de conexão.
- Após atualizações grandes do Windows.
- Como manutenção semanal ou quinzenal.

Evite executar várias vezes no mesmo dia sem necessidade, pois muitos caches serão recriados automaticamente pelo sistema.

---

## 🧠 Changelog técnico

### Adicionado

- Arte ASCII inicial personalizada.
- Identidade visual DOIZZP.
- Referência visual a Gengar e Hello Kitty.
- `sfc /scannow`.
- `ipconfig /release`.
- `ipconfig /renew`.
- `ipconfig /flushdns`.
- `netsh winsock reset`.
- Avisos sobre queda temporária de rede.
- Recomendação de reinicialização após reset de Winsock.

### Mantido

- Limpeza de temporários do usuário.
- Limpeza de temporários do Windows.
- Limpeza de Prefetch.
- Limpeza de recentes.
- Limpeza de cache do Explorer.
- Limpeza de navegadores.
- Limpeza de caches de GPU.
- Limpeza de FiveM.
- Limpeza de Windows Update.
- Geração de relatório.
- Autoelevação para administrador.

### Melhorado

- Apresentação visual no terminal.
- Organização geral do fluxo.
- Clareza dos avisos.
- Proposta do projeto como ferramenta de manutenção completa.

---

## 📦 Arquivo principal

```txt
DOIZZP_Optimizer_2_0_Limpeza_Reparo_Rede.bat
```

---

## ⭐ Nota final

A versão **2.0.0** marca uma evolução importante do projeto.

O script deixa de ser apenas uma limpeza rápida e passa a ser uma ferramenta prática de manutenção para Windows, combinando:

- Limpeza.
- Otimização.
- Verificação de integridade.
- Reparo de rede.
- Relatório de execução.

Tudo isso mantendo a proposta de ser simples, direto e sem dependências externas.

---

**DOIZZP Optimizer v2.0.0**  
Limpeza, reparo e otimização Windows em um clique.
