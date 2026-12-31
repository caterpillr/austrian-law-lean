# Review vor dem PR: SchFG, Anlagen, Treppelwege, Untersuchung, Tauglichkeit (29. Dezember 2026)

Geprüft: `SchFG/Anlagen.lean`, `SchFG/Treppelwege.lean`, `SchFG/Tauglichkeit.lean`, `SchFG/Untersuchung.lean`,
`Fragen/SchifffahrtAnlagen.lean` (§§ 36, 47, 51 bis 53, 55, 56, 73, 91 bis 93, 105, 109, 131, 133, 137, 147, 152 SchFG), nach
`.agents/skills/semantische-pruefung/SKILL.md`. Die Fragen wurden zuerst blind beantwortet. Kein RIS-Abruf, kein Build; die
Aussagen über Ergebnisse sind gelesen, nicht nachgerechnet.

## Blinder Durchgang

| Frage | eigene Antwort | Modell | Vergleich |
|---|---|---|---|
| Radfahren am Treppelweg | nur, soweit eine Verordnung es gestattet | offen | gleich |
| Rettung | ja, § 36 Abs 1 Z 3 | ja | gleich |
| Sportanlage, Baubeginn | nein, wenn keine Baubeginnfrist im Bescheid steht und die Anlage nicht auch gewerblich ist | nein | Fund 3.2 |
| Steg seit vier Jahren zerstört | erloschen (§ 55 Abs 1 Z 6) | erloschen | gleich |
| 20 Tonnen | kein Eichschein; ab mehr als 20 000 kg | ebenso | gleich |
| Umzug | ja, unverzüglich (§ 105 Abs 1) | ja | gleich |
| Befähigungsausweis verlängern | Eignungsnachweis, dazu Antrag und Rückgabe; unbeschadet § 156 | „Ja“ | Fund 3.1 |
| zweite Prüfung | kein Anspruch (§ 133 Abs 3) | kein Anspruch | gleich |

Grenztage (Befristung, Baufrist, drei Jahre, Verlängerungsansuchen, zwei Monate, vier Wochen, sechs Monate, fünf Jahre,
Anbringung der Tafeln) stimmen mit der eigenen Rechnung oder stehen begründet auf `offen`.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde.

## Klasse 2 (Widerspruch Text und Prosa)

### 2.1 `SchFG/Anlagen.lean`, Docstring von `schfg_benuetzung_grenzen` (Zeile 263)

Wortlaut: „eine private Anlage ist nicht erfasst.“ Der Satz prüft `gewerblich := false`. „Private Schifffahrtsanlage“ ist nach
§ 46 Abs 1 SchFG die **nicht öffentliche** Anlage; § 52 Abs 1 stellt darauf nicht ab, sondern auf den gewerblichen Zweck.
Gegenbeispiel: Eine private (nicht öffentliche) Werftlände eines Unternehmens ist gewerblich und gesperrt, wie das Modell mit
`gewerblich := true` richtig rechnet. Vorschlag: „eine Anlage, die weder der gewerbsmäßigen Schifffahrt noch anderen
gewerblichen Zwecken dient, ist nicht erfasst.“

## Klasse 3 (zu weit, fehlende Voraussetzungen)

### 3.1 `Fragen/SchifffahrtAnlagen.lean`, `frage_ausweis_verlaengern` (Zeile 61 bis 63)

Die Frage lautet, ob der Eignungsnachweis **reicht**; die Antwort ist „Ja (§ 152 Abs 1)“. § 152 Abs 1 verlangt auch einen
Antrag und gilt „unbeschadet der Übergangsvorschriften des § 156“; Abs 2 verlangt die Rückgabe des alten Ausweises. Alte
Patente nach § 156 Abs 6 gelten als Ausweise gemäß dem 2. Hauptstück (dort § 137 mit medizinischer Tauglichkeit) und höchstens
bis 17. Jänner 2032; auch ein Unions-Schiffsführerzeugnis wird im Alltag „Patent“ genannt. Vorschlag: „Ja, für die Ausweise des
3. Hauptstücks (etwa Schiffsführerpatent 10 m oder 20 m): auf Antrag mit diesem Nachweis, gegen Rückgabe des alten Ausweises
(§ 152). Für Unionsbefähigungszeugnisse gilt § 137 (medizinische Tauglichkeit); für alte Ausweise bleibt § 156 unberührt.“

### 3.2 `SchFG/Anlagen.lean` und `frage_sportanlage_baubeginn`: Baubeginnfrist bei Sportanlagen

`erloschen` setzt `beginn := .nein` für jede Sportanlage, auch wenn `fristBaubeginn` versäumt ist. § 55 Abs 1 Z 5 knüpft an die
„im Bewilligungsverfahren bestimmte“ Frist; § 51 Abs 3 sagt nur, was die Behörde festzusetzen hat. Was gilt, wenn ein
rechtskräftiger Bescheid (oder eine alte Bewilligung nach § 73 Abs 1) dennoch eine Baubeginnfrist enthält, sagt der Text nicht.
Die Antwort „Nein“ und der Befund entscheiden diese Lesart, ohne sie zu nennen. Vorschlag: im Kopf als Annahme führen
(„Ein Bescheid setzt für Sportanlagen keine Baubeginnfrist; eine dennoch gesetzte rechnet das Modell nicht“) und in der Antwort
ergänzen: „Das Gesetz sieht für sie nur eine Frist für die Fertigstellung vor. Dient der Steg auch gewerblichen Zwecken, ist er
keine Sportanlage.“

### 3.3 `SchFG/Tauglichkeit.lean`, `widerrufBestellung` (Zeile 132 bis 137): Reichweite von § 131 Abs 5

Abs 5: „bei Wegfall eines der in Abs. 4 genannten **Anforderungskriterien**“. Abs 4 nennt „Anforderungskriterien“ neben
Vertrauenswürdigkeit und EWR-Staatsangehörigkeit. Ob der Wegfall der beiden anderen auch zum Widerruf verpflichtet, ist eine
Lesart; das Modell antwortet fest mit `ja`, und der Docstring sagt „Kriterien“ statt „Anforderungskriterien“. Vorschlag: im
Docstring und unter „Annahmen und Lesarten“ als Lesart nennen (alle drei Erfordernisse des Abs 4 gelten als
Anforderungskriterien; Gegenlesart: nur die des dritten Halbsatzes).

## Klasse 4 (kleine Unschärfen)

* `SchFG/Zulassung.lean`, „Nicht modelliert“ (Zeile 60 und 61): nennt „die Änderungsanzeigen (§ 105)“ und „die Untersuchung
  (§§ 107 bis 112)“. § 105 und § 109 Abs 2, 3, 5 und 6 stehen jetzt in `SchFG/Untersuchung.lean`. Vorschlag: auf das Modul
  verweisen, nur §§ 107, 108 und 110 bis 112 als nicht modelliert führen.
* `SchFG/Anlagen.lean`, „Geltungsbeginn“ (Zeile 31): nennt die Funktion `mahnabstand`; sie heißt `mahnabstand28`
  (`mahnabstand` ist der Satz).
* `SchFG/Anlagen.lean`, „Nicht modelliert“ (Zeile 80): § 51 Abs 1 zweiter Halbsatz (Teilfristen für wesentliche
  Anlagenteile) fehlt, obwohl `fristUndAnzeige` `p51/abs1` beansprucht. Vorschlag: „Teilfristen (§ 51 Abs 1) und ihre
  Versäumung rechnet das Modell nicht.“

## Drei Zeilen „keine Wirkung“ im Prüfblatt

* §§ 49, 50: hält. Die Befristung ist Eingabe; § 49 Abs 9 (Übergang der Bewilligung mit dem Eigentum) ändert, wer
  Bewilligungsinhaber ist, was die Eingaben ohnehin voraussetzen.
* § 54: hält. Ermessen bei der Vorschreibung; die Nichteinhaltung ist Eingabe zu § 55 Abs 2 Z 1.
* §§ 98, 115: hält. Alte Eichscheine und Zulassungen gelten weiter; gerechnet werden Pflicht und Änderungsanzeige.

## Gegen die vorhandenen Module

Kein Widerspruch in den Ergebnissen zu `SchFG/Zulassung.lean` (§ 106 Abs 2 Z 3 und § 109 Abs 5), `SchFG/Schiffsfuehrer.lean`
(§ 156) und `SchFG/Strafen.lean` (§ 114); nur die veraltete Liste in `Zulassung.lean` (Klasse 4).

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Docstring spricht von gewerblicher Nutzung. |
| 3.1 | Antwort nennt Antrag, Rückgabe, § 137 und § 156. |
| 3.2, 3.3 | Als Lesarten benannt. |
| Klasse 4 | Verweis auf das Modul zur Untersuchung, Funktionsname und Teilfristen berichtigt. |
