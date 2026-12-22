# Review vor dem PR: Befristungen im Verkehrsrecht (SeilbG, GütbefG, SchFG)

Zwei unabhängige Gegenprüfungen (Gesetz gegen Modell nach dem SKILL; nur die Lean-Aussagen) und eine Nachrechnung der
zwölf Fragen allein aus den Gesetzestexten. Die Nachrechnung stimmt in elf Fragen überein; bei der verlängerten
Einstellungsfrist antwortete sie mit einer der beiden Lesarten, das Modell sagt dort „offen“ (beide Lesarten sind im
Modul genannt). Keine Befunde der Klasse 1.

## Gesetz gegen Modell

### Klasse 1 (Ungleichungen, Rundung)

Keine Befunde. 36/12 Monate, sechs Monate (§ 28 Abs 3), drei Monate (§ 27 Z 2), 40/30 Jahre, 120/60 Monate, 60 Monate Beobachtungszeitraum, 6/12/24 Monate und längstens fünf Jahre stimmen im Rahmen der ausgewiesenen Monatslesart; die Beispiele und Fragen rechnen richtig.

### Klasse 2 (Widerspruch zu Text oder Prosa)

1. `SeilbG/Konzession.lean`, `entscheidungSpaetVerlaengert`: Für `antrag = .zuFrueh` kommt fest `.nichtNachSatz2` heraus (`antrag ≠ .rechtzeitig`). Der Befund sagt selbst, dass der Text die Folge eines zu frühen Antrags nicht nennt. Ein solcher Antrag liegt zudem „spätestens ein Jahr vor Ablauf“; ob er „rechtzeitig eingebracht“ im Sinn des § 28 Abs 3 ist, ist offen. Vorschlag: `.zuFrueh` ergibt `.offen` (wenn die Entscheidung später als sechs Monate vor Ablauf fällt), mit Beispiel.

### Klasse 3 (überzogen, Ausnahme übergangen)

2. `GuetbefG/Gueltigkeitsdauer.lean`, `lizenzStand`, `abgabe_vor_befristung`, Befund „Abgabepflicht vor Befristung“: § 7a Abs 5 beginnt mit „Abgesehen von dem in § 3 Abs. 2a geregelten Fall“. Kopfzitat, Befund und Docstring von `abgabegrund` lassen das weg; die Ausnahme steht nur unter „Nicht modelliert“. So behauptet der Befund die Abgabepflicht unbedingt. Vorschlag: Ausnahme im Befund und im Docstring nennen (`abgabegrund` = Grund liegt vor und kein Fall des § 3 Abs 2a) oder als Eingabe führen.

### Klasse 4 (Unschärfen)

3. `SeilbG/Konzession.lean`, Konstruktoren `VerlaengerungsAntrag.rechtzeitig` und `.verspaetet`: „§ 28 Abs 1 Satz 1“ bzw. „Satz 2“. Satz 1 ist „Eine Verlängerung der Konzession ist zulässig“; Frist und Verspätung stehen beide in Satz 2.
4. `Fragen/Verkehrsrecht.lean`, `frage_seilbahn_einstellung_verlaengert`: „Es hängt davon ab, ob die Verlängerung die Dreimonatsfrist oder die Einstellungsfrist betraf“ klingt nach einer Tatfrage zum Bescheid. Offen ist nach dem Modul die Auslegung von „dieser Frist“. Zudem setzt die Frage „die Einstellungsfrist endete im Monat 10“, was der zweiten Lesart (neues Ende 14) widerspricht; besser „ursprünglich bis Monat 10“.
5. `Fragen/Verkehrsrecht.lean`, `frage_seilbahn_generalrevision`: Die Frage ist sprachlich verunglückt („Ist … die erste Generalrevision 40 Jahre nach … die Grundfrist“). Besser: „Beträgt die Grundfrist für die erste Generalrevision 40 Jahre ab der erstmaligen Betriebsbewilligung, wenn die Seilbahn kein Schlepplift ist?“
6. `GuetbefG/Gueltigkeitsdauer.lean`, `nachweisFaellig` und Befund „nach 120, 240, … Monaten“: Bei alten Konzessionen kann ein so errechneter Termin vor dem Inkrafttreten der Regel liegen. Die Fassungsgeschichte des § 5 Abs 1a ist nicht geprüft. Unter „Nicht modelliert“ oder „Annahmen“ sagen, dass Übergang und frühere Fassungen nicht berücksichtigt sind.
7. Fristen und Lesarten: Alle drei Module rechnen in ganzen Monaten ohne die Bausteine aus `Grundlagen/Fristende` (Kernlogik-Regel „Fristen nie von Hand rechnen“) und verdrahten die Grenzlesarten fest (Jahrestag in `imBefristungszeitraum`, 60. Monat in `schritt`/`nummerOhneNeubeginn`), ohne Satz zum Unterschied der Lesarten. Als Annahme ausgewiesen; nur festgehalten.
8. Kopf von `SeilbG/Konzession` (§ 122 Abs 4 Z 2) und `GuetbefG/Gueltigkeitsdauer` (§ 28 Abs 8): Die tragenden Inkrafttretensbestimmungen haben keine Dokumentnummer (laut gespeichertem Text `NOR40209267` und `NOR40270542`) und keinen Eintrag in `stand/`.

## Lean-Aussagen


Nur gelesen (Aussagen, Docstrings, Definitionen, Köpfe), nicht gebaut. Klasse 1 schwer falsch, 2 inhaltlich, 3 Beleg/Darstellung, 4 Prosa/Kleinigkeit.

### Klasse 1 und 2
Keine Funde. Keine leeren oder unerfüllbaren Hypothesen; keine ungelesenen Parameter; jeder Ausgang der
Entscheidungsfunktionen wird durch ein Beispiel erreicht; die Grenzen sind beidseitig geprüft.

### Klasse 3
1. `GuetbefG/Gueltigkeitsdauer.lean`: `abgabe_vor_befristung` entfaltet nur `if abgabegrund then .abzugeben`, steht aber
   unausgewiesen als Befund und als Schlüsselsatz in der `-- Modultabelle`-Zeile. `altlizenz_behaelt_datum` ist fast ebenso
   eine Entfaltung des Zweigs `vorNovelle _ (some bis)`. Abhilfe: im Docstring als „ausgewiesen“ kennzeichnen, in der
   Modultabelle durch `fahrerbescheinigung_grenze` o. ä. ersetzen oder die Entfaltung offen nennen.
2. `SeilbG/Konzession.lean`, `entscheidung_spaet_verlaengert_grenze`: zwei `decide`-Punkte (ablauf 100, entscheid 94/95). Der Befund
   „Verlängerung um ein Jahr“ formuliert allgemein („Wird ... nicht spätestens sechs Monate vor Ablauf entschieden“); ein
   Allsatz dazu fehlt. Abhilfe: Satz über alle `ablauf entscheid` (`ablauf < entscheid + 6`, `.rechtzeitig`, `.nein`).
3. `SchFG/Befaehigung.lean`, Befund zum Neubeginn: „Liest man nein, ist jeder Anlass nach den ersten fünf Jahren wieder einer mit
   sechs Monaten“ ist ein Allsatz, bewiesen ist nur das Beispiel [0, 70] 75 (`aussetzung_neubeginn_unterschied`). Die Definition
   `nummerOhneNeubeginn` gibt das her; Satz ergänzen oder „zum Beispiel“ schreiben.

### Klasse 4
4. `entscheidungSpaet_monoton` und `aussetzung_monoton` haben kein konkretes `example`, das sie anwendet; ebenso der Hilfssatz
   `schritt_im_zeitraum` (auch ohne Docstring).
5. `SchFG`, `example` zu `aussetzung_werte`: Der Typ `12 = 6 ∨ 12 = 12 ∨ 12 = 24` ist für sich trivial und zeigt nichts über die
   Aussetzung; besser die Hypothese sichtbar machen.
6. `Fragen/Verkehrsrecht.lean`, `frage_seilbahn_generalrevision`: Die Frage ist sprachlich verunglückt („Ist ... die erste
   Generalrevision 40 Jahre nach ... die Grundfrist“). Vorschlag: „Wann ist nach der Grundregel des § 49a Abs 2 SeilbG die erste
   Generalrevision fällig, wenn es kein Schlepplift ist?“ (Antwort ohnehin als Grundfrist, nicht als Fälligkeit nach SeilGV).

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| Gesetz 1 (zu früher Antrag, § 28 Abs 3) | `entscheidungSpaetVerlaengert` gibt dort `offen`, außer Satz 2 scheidet ohnehin aus; Beispiele ergänzt. |
| Gesetz 2 (§ 3 Abs 2a) | Ausnahme im Befund und bei `abgabegrund` genannt. |
| Gesetz 3 (Satzzählung § 28 Abs 1) | Docstring berichtigt. |
| Gesetz 4 und 5 (Fragen) | Beide Fragen neu formuliert, die Antwort nennt ‚diese Frist‘ als offene Auslegung. |
| Gesetz 6 (alte Konzessionen) | Unter „Nicht modelliert“: Übergang und frühere Fassungen sind nicht geprüft. |
| Gesetz 7 (Monate statt Kalender) | Unverändert: Die Module rechnen nur in ganzen Monaten, ohne Tagesfristen; die Grenzlesarten stehen unter „Annahmen“. |
| Gesetz 8 (§ 122 SeilbG, § 28 GütbefG ohne Dokumentnummer) | Unverändert: Beide sind nur als Inkrafttreten genannt, ihr Text ist gelesen; kein eigener Eintrag in `stand/`. |
| Aussagen 1 (Entfaltungen als Befund) | Gekennzeichnet; neuer Satz `nachweis_faellig_bis_gdw`, er steht statt `abgabe_vor_befristung` in der Modultabelle. |
| Aussagen 2 (Verlängerung nur an zwei Punkten) | Neuer Satz `entscheidung_spaet_verlaengert_gdw` für alle Monate. |
| Aussagen 3 (ohne Neubeginn immer sechs Monate) | Neuer Satz `aussetzung_ohne_neubeginn_spaet`. |
| Aussagen 4 und 5 (Beispiele) | Beispiele und ein Docstring ergänzt. |
| Aussagen 6 (Frage Generalrevision) | Neu formuliert. |
