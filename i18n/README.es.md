# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · **🇪🇸 Español** · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · [🇫🇷 Français](README.fr.md) · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

Una **status line para [Claude Code](https://claude.com/claude-code)** sencilla pero con mucha información: un solo script de bash, sin más dependencias que `jq`. Muestra en una línea el modelo, la carpeta actual, la rama de git, cuánto contexto llevas usado y cuánto has consumido de los límites de tu suscripción.

Si trabajas a diario con Claude Code, ves cuánto contexto y cuánto límite te queda antes de quedarte sin él, sin salir de la sesión.

Autor: [Jindřich Fáborský](https://www.faborsky.com)

## Qué hace

- Modelo y nivel de razonamiento (`·xhigh`) con un color según el nivel, carpeta actual (acortada a las tres últimas carpetas) y rama de git con `±` si hay cambios sin commit.
- `Context:` barra de diez segmentos con el uso de la ventana de contexto, que cambia de color al 50, 70 y 90 %.
- `Cache:` minutos que faltan para que caduque la caché del prompt de la conversación (una hora tras la última respuesta en una suscripción). Después, el siguiente mensaje vuelve a procesar todo el contexto y consume mucho más de tus límites. Requiere Claude Code 2.1.251+.
- `Limits:` consumo de la ventana de 5 horas y del tope semanal de tu suscripción Pro/Max, cada uno con el tiempo que falta para el reinicio (`↻2:14`, `↻3d 4h`). Se oculta con una API key de Console.
- Robusta: si falta `jq` o la entrada no es válida, no se rompe. No depende del idioma del sistema y funciona en macOS, Linux y Windows (Git Bash).

## Inicio rápido

Guarda el script y actívalo en `~/.claude/settings.json`:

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

La documentación completa (requisitos, Windows, personalización, cómo se calcula el contexto) está en inglés: **[README.md](../README.md)**.

## Licencia

MIT · [LICENSE](../LICENSE)

## Autor

[Jindřich Fáborský](https://www.faborsky.com), marketer y formador de Praga. Enseño a los marketers a crear sus propias herramientas con IA.
