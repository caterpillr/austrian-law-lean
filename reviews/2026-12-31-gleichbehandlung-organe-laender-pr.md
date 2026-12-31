# Review: Gleichbehandlungsorgane Burgenland, Tirol, Kärnten (31. 12. 2026)

**Zum Umfang dieses Beitrags:** Die Teile zu Burgenland und Kärnten, die dieser Bericht behandelt, sind nicht enthalten (sie werden in einem eigenen Beitrag geführt). Enthalten ist Tirol: `AustrianLawLean/TirGlBG/Kommissionen.lean` und `AustrianLawLean/Fragen/GleichbehandlungsorganeTirol.lean`.


Geprüft: `BgldGlBG/Organe.lean`, `TirGlBG/Kommissionen.lean`, `KtnLGlBG/Organe.lean`, `Fragen/GleichbehandlungsorganeLaender.lean`
gegen die zitierten RIS-Texte aus `.ris-cache/` und LGBl. Nr. 89/2026 (Tirol, `gazette.py`; für Burgenland und Kärnten seit
1. 11. 2026 kein Eintrag). Nicht gebaut.

## Ergebnis ohne Beanstandung

* Die sieben Fragen: Antworten (Ja/Nein, Land) stimmen mit dem Text, ebenso die Grenztage (5/6 Dienstnehmerinnen, 50 v. H.,
  drei Monate Antwortfrist, 4./5. 1. 2027 nach § 67).
* Tir. GlBG in der Fassung LGBl. Nr. 89/2026: §§ 77 und 78 sind die neuen Dokumente, die Fristen sind unverändert.
  §§ 39, 57, 58 und 75 hat die Novelle nicht geändert.
* Kommissionssitze (§ 48 Bgld. GADG), Senat I (§ 54 K-LGlBG), Ruhenszeiten, Berichtstermine: keine Abweichung gefunden.
* Die geprüften „…“-Zitate stehen so im Text.

## Funde

### 1 (falsches Ergebnis): `offen`, obwohl „nein“ feststeht
`BgldGlBG/Organe.lean`, `vorrangFrauenBgld`. Bei `verzichtbar = false` ist das Ergebnis immer `.offen`, auch bei
`gleichGeeignet = .nein`, `ausgewogenheitErreicht = .ja` oder `gruendeUeberwiegen = .ja`. § 18 Abs 5 und 6 verlangen diese
Voraussetzungen in jedem Fall; offen ist nur, ob Abs 3 den Vorrang zusätzlich ausschließt (AGENTS 3.2: feststehend schlägt offen).
**Vorschlag:** `let r := und gleichGeeignet (…)`; bei unverzichtbarem Geschlecht `if r = .nein then .nein else .offen`; Beispiel dazu.

### 2 (falsche Aussage): „Abs 3 sagt nichts über Abs 5 und 6“
`BgldGlBG/Organe.lean`, Docstring `vorrangFrauenBgld`. § 18 Abs 5 Satz 3: „Verwendungen gemäß § 18 Abs. 3 sind dabei nicht zu
berücksichtigen.“ Abs 6 wendet diesen Satz ebenfalls an. Ob „dabei“ nur den Vergleich der Anteile oder den Vorrang selbst meint,
ist eine Lesartfrage; geschwiegen wird aber nicht.
**Vorschlag:** Satz 3 nennen, `.offen` mit dieser Lesartfrage begründen (auch im Modulkopf unter „Lesarten“).

### 2 (falsches Ergebnis im Übergang): Zusammensetzung der Kommission
`BgldGlBG/Organe.lean`, `mitgliederBgld`. Ab 1. 10. 2026 liefert die Funktion die neuen Sitze (Beispiel `⟨2026, 10, 1⟩`). Nach
§ 67 Abs 3 Satz 2 bleiben aber die nach § 21 Bgld. L-GBG bestellten Mitglieder bis zur Neubestellung im Amt; die Frist dafür
läuft heute noch. Der Modulkopf sagt das, Docstring und Ergebnis („Die Mitglieder der Kommission, wenn sie am `stichtag`
befasst wird“) nicht.
**Vorschlag:** Parameter `neuBestellt : Bool` (ohne Neubestellung `none`) oder Docstring auf die nach § 48 neu bestellte
Kommission beschränken, wie bei Tirol und Kärnten.

### 3: § 79 Abs 15 K-LGlBG zu weit
`KtnLGlBG/Organe.lean`, `vorrangKtn`. § 41 entfällt bei alter Ausschreibung nur „für die Aufnahme in ein Dienstverhältnis oder ein
Ausbildungsverhältnis“. Die Funktion deckt auch die Bestellung nach Abs 2 ab und gibt dort mit `ausschreibungVor2022 = true`
ebenfalls `none`.
**Vorschlag:** Parameter für Aufnahme oder Bestellung, oder im Docstring festhalten, dass das Flag nur bei Aufnahmen gesetzt wird.

### 3: Lesart bei den Rechtskundigen nicht genannt
`TirGlBG/Kommissionen.lean`, `mindestRechtskundigeTir`. § 58 Abs 4 „Mindestens ein Mitglied und Ersatzmitglied“ kann auch ein
Mitglied und ein Ersatzmitglied meinen (zusammen zwei). Das Modell lässt eine Person genügen; die Lesart im Kopf erörtert das
Zusammenzählen nur für die Frauen.
**Vorschlag:** Lesart auf § 39 Abs 6 und § 58 Abs 4 erweitern, mit Beispiel.

### 4: Kleineres
* `TirGlBG/Kommissionen.lean`, `@nicht-modelliert …/p78…/abs1/litb` „Aufgabe ohne Frist oder Rechtsfolge“: lit b gibt seit
  LGBl. Nr. 89/2026 die Befugnis, mit Zustimmung am Zivil- oder Verwaltungsverfahren teilzunehmen. Grund anpassen oder modellieren.
* `TirGlBG/Kommissionen.lean` und `KtnLGlBG/Organe.lean`: kein Abschnitt `## Befunde` (AGENTS 2, Mindestumfang).
* `unterrepraesentiert_weniger_als_haelfte_ktn`: „Nie sind beide Geschlechter unterrepräsentiert“ folgt schon aus dem Typ
  `Option Geschlecht`, der Satz beweist nur die Schranke. Docstring kürzen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: feststehendes Nein geht auch bei unverzichtbarem Geschlecht vor; Beispiel. |
| 2 | Behoben: § 18 Abs 5 Satz 3 im Doc-Kommentar genannt. |
| 3 | Doc-Kommentar beschränkt `mitgliederBgld` auf die neu bestellte Kommission. |
| 4 | Doc-Kommentar: § 79 Abs 15 betrifft nur die Aufnahme. |
| 5 | Lesart im Kopf ergänzt. |
| 6 | Begründung berichtigt. |
| 7 | Abschnitte „Befunde“ ergänzt. |
| 8 | Aussage aus dem Doc-Kommentar gestrichen. |
