# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · **🇧🇷 Português** · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

Uma **status line para o [Claude Code](https://claude.com/claude-code)** simples, mas cheia de informação: um único script bash, sem dependências além do `jq`. Mostra numa linha o modelo, a pasta atual, a branch do git, o uso da janela de contexto e o consumo dos limites da sua assinatura.

Se você usa o Claude Code todo dia, vê quanto contexto e quanto limite ainda restam antes de esbarrar neles, sem sair da sessão.

Autor: [Jindřich Fáborský](https://www.faborsky.com)

## O que ele faz

- Modelo e nível de raciocínio (`·xhigh`) com uma cor de acordo com o nível, pasta atual (encurtada para as três últimas pastas) e branch do git com `±` quando há alterações sem commit.
- `Context:` barra de dez segmentos com o uso da janela de contexto, que muda de cor em 50, 70 e 90%.
- `Cache:` minutos até o cache de prompt da conversa expirar (uma hora após a última resposta numa assinatura). Depois disso, a próxima mensagem reprocessa todo o contexto e consome bem mais dos seus limites. Requer Claude Code 2.1.251+.
- `Limits:` consumo da janela de 5 horas e do teto semanal da assinatura Pro/Max, cada um com o tempo que falta para o reset (`↻2:14`, `↻3d 4h`). Some quando você usa uma API key do Console.
- Resistente: se o `jq` faltar ou a entrada for inválida, não quebra. Não depende do idioma do sistema e roda em macOS, Linux e Windows (Git Bash).

## Início rápido

Salve o script e ative-o em `~/.claude/settings.json`:

```bash
curl -o ~/.claude/statusline.sh https://raw.githubusercontent.com/faborsky/claude-code-statusline/main/statusline.sh
chmod +x ~/.claude/statusline.sh
```

```json
{
  "statusLine": {
    "type": "command",
    "command": "~/.claude/statusline.sh",
    "refreshInterval": 60
  }
}
```

A documentação completa (requisitos, Windows, personalização, como o contexto é calculado) está em inglês: **[README.md](../README.md)**.

## Licença

MIT · [LICENSE](../LICENSE)

## Autor

[Jindřich Fáborský](https://www.faborsky.com), profissional de marketing e educador de Praga. Ensino profissionais de marketing a criar suas próprias ferramentas com IA.
