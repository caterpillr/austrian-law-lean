# Review: Tiroler Rettungsdienstgesetz 2009 (TRDG), neu

Reviewer: frischer Claude-Subagent (Gemini nicht verfügbar, Kontingent erschöpft), nach `.agents/skills/semantische-pruefung/SKILL.md`.
Geprüft: `AustrianLawLean/TRDG/Einsatz.lean`, `Kosten.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/Rettungsdienst.lean` gegen die Normtexte § 2, § 11, § 15, § 17, § 18.

Ergebnis: Zitate und Dokumentnummern stimmen; Zahlen, Richtungen und Grenzen stimmen (800000/365 = 2191 Cent, 184 Resttage, 403 287 Cent, 500 000 Cent).
Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 8.

## Erledigung

* F1/F2 (`litA`/`litB`/`litC`, fehlende Voraussetzungen, Verwechslungsfähigkeit): im Kopf von `Strafen.lean` unter „Nicht modelliert“ ausgewiesen.
* F3 (Strafrahmen nicht am Ergebnis): `strafeZulaessig` heißt jetzt `strafeImRahmen`, Docstring sagt, dass nur die Höhe geprüft wird, `strafe_grenze` als ausgewiesen gekennzeichnet; Verschulden/VStG unter „Nicht modelliert“.
* F4 (Aliquotierung): Lesart im Kopf benannt (Aufnahmetag zählt mit, Tage statt Monate). Ein Lean-Beispiel der Gegenlesart steht noch aus (offen).
* F5/F6/F7 (Sammelwertung der Gefahr, fehlende `…W`-Sicht, kein `Exakt`-Satz): in `Einsatz.lean` unter „Nicht modelliert“ benannt; Nachzug offen.
* F8/F9: Beispiele `⟨.nein, .offen⟩` (Strafen) und ohne ärztliche Beurteilung (Einsatz) ergänzt; ein Monotoniesatz im Versuch fehlt noch.
* F10: `aliquot_unter_voll` heißt `aliquot_hoechstens_voll`. F11: § 18 Abs 1 und 3 und Randwerte unter „Nicht modelliert“. F12: Docstring-Hinweis zum Grundbetrag ist in Kopf und Frage vorhanden; Umbenennung von `beitragGanzCent` unterblieben.
* F13: Antwort von `mutter_dialyse` angepasst, Annahme zu Verschulden in `mutwilliger_notruf`.
* F14: doppeltes „Suchbegriffe“ und der Hinweis auf die „Übergabe“ entfernt; „zuletzt geändert durch LGBl. Nr. 35/2025“ und das Fehlen von § 17 Abs 2 sind noch gegen die Fassungsgeschichte im RIS zu prüfen.
