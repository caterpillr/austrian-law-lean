# Review vor dem PR: StRegG Aufnahme, Auskunft, Löschung (25. Dezember 2026)

Reviewer: ein KI-Modell, unabhängig vom Autor, nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/StRegG/Aufnahme.lean`, `Auskunft.lean`, `Loeschung.lean`, die Änderung in `Mitteilungen.lean` und
`AustrianLawLean/Fragen/StrafregisterAuskunft.lean`.

* Zuerst Gesetzestext, Fragen und Signaturen gelesen und Antworten und Grenztage notiert, dann die Definitionen verglichen; das erste
  Review erst danach gelesen.
* Inkrafttreten: § 14 StRegG gelesen; § 13b in den Fassungen vom 1. Juni 2011 (vorhanden) und 1. Juni 2010 (keine), § 12 und § 2 in
  früheren Fassungen stichprobenweise. Die Stichtage in den Funktionen passen dazu.
* Als ‚ohne Wirkung‘ eingeordnet und neu gelesen: §§ 4, 11a, 13a. Die Einordnung trägt. Die §§ 14a und 14b stehen nicht in der Tabelle
  des Prüfblatts.
* Rechtsprechung: „StRegG §11“ (Vwgh mit Volltext: 2 Treffer; Justiz, Vfgh: 0); ohne Norm nur mit einem Suchwort
  ‚Strafregisterbescheinigung‘ (Vwgh, 5 Treffer, zum StRegG nur Ro 2018/01/0001) und mit drei Wörtern (0 Treffer). VwGH 2011/01/0186
  und 85/01/0166 tragen, was `Aufnahme.lean` ihnen zuschreibt. Nichts Widersprechendes gefunden.
* Lean: nur zwei Gegenproben gegen die gebauten Module (1.1 bestätigt). Die Bibliothek nicht gebaut.
* Die im ersten Review genannten Korrekturen sind im Code; offen blieb nur der Docstring zu seinem Fund 1.2 (hier 2.2).

**Funde: Klasse 1: 1, Klasse 2: 2, Klasse 3: 3, Klasse 4: 8.**

## Klasse 1: Falsches Ergebnis

**1.1 § 11 Abs 1: Todestag nach dem Stichtag sperrt eine lebende Person**
`Auskunft.lean`, `gesperrt`. Im Zweig `some t` wird `vollendetNachAblauf geburt t 90` ohne Bezug zum Stichtag geprüft.
`gesperrt ⟨2020, 1, 1⟩ ⟨1935, 1, 1⟩ (some ⟨2030, 1, 1⟩) = .ja`, obwohl die Person am Stichtag lebt und 85 ist. Das trifft die
rückblickende Frage, ob eine frühere Auskunft eine Verurteilung enthalten durfte.
Vorschlag: liegt `t` nach dem Stichtag, wie `none` rechnen; dazu ein Beispiel.

## Klasse 2: Unehrlicher Ergebnistyp, Widerspruch

**2.1 § 10a Abs 2: Fristende ohne offene Verschiebung entschieden**
`Auskunft.lean`, `keineAntwortMitzuteilen`, Abschnitt „Lesarten“. Die Begründung „kein Beteiligter am Ende zu handeln hat“ trifft nicht
zu: Der Text wartet auf eine Reaktion des Herkunftsstaates, am Ende hängt also eine Handlung. Im eigenen Beispiel ist der 1. Mai 2026
ein Feiertag (Freitag) und der 2. Mai ein Samstag; `keineAntwortMitzuteilen ⟨2026, 5, 2⟩ ⟨2026, 3, 1⟩ none = some true`. Verschiebt sich
das Ende (§ 903 Abs 3 ABGB, Art 5 EuFrÜb), liefe die Frist bis Montag, 4. Mai, und auch eine Antwort an diesem Tag wäre rechtzeitig
(das Modell sagt dann `some true`).
Vorschlag: zwischen rechnerischem und verschobenem Ende `none` (Rahmen als Eingabe, Bausteine aus `Grundlagen/Fristende.lean`), oder die
Frage als offene Lesart führen; das Fristende nicht allein mit `Datum.plusMonate` rechnen.

**2.2 Docstring von `auskunft9_ohne_sonderdaten` widerspricht `umfasst9`**
`Auskunft.lean`. Der Docstring sagt, § 9 Abs 1 umfasse „weder … noch die Kennzeichnung: Wer diese braucht, muss nach § 9a oder § 9d
berechtigt sein“. `umfasst9 .gekennzeichnet1a = true` und `.gekennzeichnet1b = true`; der Satz selbst nennt nur Z 7, 7a und 8.
Vorschlag: die Worte zur Kennzeichnung streichen.

## Klasse 3: Fehlende Voraussetzung

**3.1 § 2 Abs 1a und 1b: eine Verurteilung kann nur eine Art haben**
`Aufnahme.lean`, `Tat`, `kennzeichnung1a`, `kennzeichnung1b`. Die Kennzeichnungen stehen nebeneinander; eine Verurteilung kann ein
Sexualdelikt und eine terroristische Straftat zugleich betreffen. Mit `.terrorOderVoelkerstrafrecht` liefert `kennzeichnung1a` dann
`some false`, obwohl auch nach Abs 1a zu kennzeichnen ist.
Vorschlag: zwei Tatsachen (`sexualdelikt`, `terrorOderVoelkerstrafrecht : Bool`) statt eines Aufzählungstyps.

**3.2 § 2 Abs 1 Z 8: „vergleichbar“ fehlt**
`Aufnahme.lean`, `verbotAufnahme`. Aufgenommen werden Verbote nach „vergleichbarer Bestimmungen“ anderer Mitgliedstaaten oder des
Vereinigten Königreichs. Die Funktion gibt für jedes rechtskräftige Verbot aus der EU `some true`; die Vergleichbarkeit ist weder Eingabe
noch ausgewiesene Annahme. Die Antwort zu `frage_auslandsurteil_ohne_bezug` lässt sie ebenfalls weg.
Vorschlag: Eingabe `vergleichbar : Wertung` (für ausländische Verbote), Antwort um ‚vergleichbar‘ ergänzen.

**3.3 § 11 Abs 1 gilt auch für die Einträge nach Z 7, 7a und 8**
`Auskunft.lean`, `inhalt`. Gesperrt sind die Verurteilungen „und die sich darauf beziehenden Entschließungen, Entscheidungen und
Verfügungen“. Der Docstring verlangt die Filterung nach § 11 nur für `verurteilungen`; `z7`, `z7a`, `z8` gehen ungefiltert ein.
Vorschlag: im Docstring alle vier Zahlen als die nach § 11 noch aufzunehmenden bezeichnen; auch beim Docstring von `gesperrt` nennen.

## Klasse 4: Text

* 4.1 `frage_auslandsurteil_ohne_bezug`: „oder bei Abkommenstaaten aufgenommen“ ist schief. Z 3 erfasst Verurteilungen, die nach den drei
  Abkommen mitzuteilen sind, nicht Personen oder Staaten.
* 4.2 Kopf von `Auskunft.lean`: Zu § 11 seien nur die „oben und in `StRegG.Loeschung`“ genannten zwei Entscheidungen gefunden. Die zweite
  (VwGH 88/04/0226) steht an keiner der beiden Stellen; `Loeschung.lean` nennt VwGH 2006/05/0076.
* 4.3 `inland_immer` heißt ein Satz in `Aufnahme` und einer in `Auskunft`; Satznamen sollen eindeutig sein.
* 4.4 `tilgg_modell_uebersieht_verbot` übergibt `TilgG.Auskunft.bescheinigung` eine leere Liste; „keine Verurteilung“ folgt daraus ohne
  jedes Verbot. Der Satz zeigt nicht, dass jenes Modell etwas übersieht (es hat kein Feld dafür).
* 4.5 Docstrings sagen mehr als die Sätze: `benachrichtigungen_leer_gdw` beweist nur den leeren Fall (beide Gerichte nur im Beispiel),
  `vor_1945_nur_lebenslang_oder_tod` sagt nichts zu lit b und c. `frage_loeschung_zweiter_jahrestag` beweist den in der Antwort genannten
  16. März 2027 nicht.
* 4.6 `frage_neunzig_gesperrt`: „wäre … neunzig Jahre alt geworden und lebt“; besser „ist am 10. März 2026 neunzig geworden“.
* 4.7 `Dauer.hoechstensEinJahr`: 365 Tage allein sind nie mehr als ein Jahr, 367 und mehr immer; das Modell sagt bis 372 `offen`.
  Ehrlich, aber unnötig. `beginnTilgungsfrist` gibt für „offen“ und „nichts“ dasselbe `none`.
* 4.8 `kennzeichnung1b`, `imAnhang`, `aufforderungGenuegt`, `inhalt`, `alsNachgesehen` haben keinen Stichtag und antworten für jede Zeit,
  obwohl die Regeln erst seit einem Tag gelten; im Kopf nennen.

## Fragen und Grenztage

Die neun Antworten (Ja, Nein, Offen) stimmen für den 25. Dezember 2026 mit dem eigenen ersten Durchgang überein. Kein „Nein“ allein aus
dem Schweigen: die Aufnahmetatbestände in § 2 Abs 1 und die Zuständigkeit in § 10 Abs 2a sind abschließend formuliert. Die Sätze sind
nicht leer; Einschränkungen oben (4.4, 4.5).

## Erledigung

| Nr. | Was geschehen ist |
|---|---|
| 1.1 | `gesperrt` behandelt einen Todestag nach dem Stichtag wie bei Lebenden; Beispiel ergänzt. |
| 2.1 | `keineAntwortMitzuteilen` gibt zwischen rechnerischem und verschobenem Fristende `none`. |
| 2.2, 3.3 | Doc-Kommentare berichtigt. |
| 3.1 | `Tat` trägt Sexualdelikt und Terrorstraftat als zwei Tatsachen. |
| 3.2 | `verbotAufnahme` hat die Eingabe `vergleichbar`; Antwort ergänzt. |
| 4.1 bis 4.6, 4.8 | Antworten, Köpfe, Satznamen und Doc-Kommentare berichtigt; der 16. März 2027 ist mitbewiesen. |
| 4.7 | Unverändert: `offen` zwischen 365 und 372 Tagen ist vorsichtig, nicht falsch. |

