# Claude Code statusline

[🇬🇧 English](../README.md) · [🇨🇿 Čeština](../README.cs.md) · [🇪🇸 Español](README.es.md) · [🇧🇷 Português](README.pt-BR.md) · [🇩🇪 Deutsch](README.de.md) · **🇫🇷 Français** · [🇨🇳 简体中文](README.zh-CN.md) · [🇯🇵 日本語](README.ja.md) · [🇸🇪 Svenska](README.sv.md) · [🇳🇴 Norsk](README.nb.md) · [🇩🇰 Dansk](README.da.md)

Une **status line pour [Claude Code](https://claude.com/claude-code)** simple mais dense en informations : un seul script bash, aucune dépendance à part `jq`. Elle affiche sur une ligne le modèle, le dossier courant, la branche git, le remplissage de la fenêtre de contexte et la consommation des limites de ton abonnement.

Si tu travailles tous les jours dans Claude Code, tu vois combien de contexte et de limite il te reste avant d'arriver au bout, sans quitter la session.

Auteur: [Jindřich Fáborský](https://www.faborsky.com)

## Ce qu'il fait

- Modèle et niveau de raisonnement (`·xhigh`) dans une couleur qui suit le niveau, dossier courant (raccourci aux trois derniers dossiers) et branche git avec `±` quand il y a des modifications non commitées.
- `Context:` barre à dix segments pour le remplissage de la fenêtre de contexte, qui change de couleur à 50, 70 et 90 %.
- `Cache:` minutes restantes avant l'expiration du cache de prompt de la conversation (une heure après la dernière réponse sur un abonnement). Ensuite, le message suivant retraite tout le contexte et consomme bien plus de tes limites. Nécessite Claude Code 2.1.251+.
- `Limits:` consommation de la fenêtre de 5 heures et du plafond hebdomadaire de l'abonnement Pro/Max, chacun avec le temps restant avant la réinitialisation (`↻2:14`, `↻3d 4h`). Masqué avec une clé API Console.
- Robuste : si `jq` manque ou si l'entrée est invalide, rien ne plante. Indépendant de la langue du système, fonctionne sur macOS, Linux et Windows (Git Bash).

## Démarrage rapide

Enregistre le script et active-le dans `~/.claude/settings.json` :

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

La documentation complète (prérequis, Windows, personnalisation, calcul du contexte) est en anglais : **[README.md](../README.md)**.

## Licence

MIT · [LICENSE](../LICENSE)

## Auteur

[Jindřich Fáborský](https://www.faborsky.com), marketeur et formateur à Prague. J'apprends aux marketeurs à créer leurs propres outils avec l'IA.
