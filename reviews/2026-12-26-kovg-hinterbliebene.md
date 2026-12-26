# Semantisches Review vom 26. Dezember 2026: KOVG Hinterbliebene und Leistungsbeginn (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/KOVG/Witwenrente.lean`, `Waisenrente.lean`, `Elternrente.lean`, `Sterbefall.lean`, `Leistungsbeginn.lean`,
`AustrianLawLean/Fragen/KriegsopferHinterbliebene.lean` und die Änderung in `KOVG/Leistungsbetrag.lean`.

## Prüfumfang

* Zuerst Normtext, Fragen und Grenztage ohne das Modell, dann Vergleich.
* Als ‚ohne Wirkung‘ geführte Stellen nachgelesen: § 67 (Rundung, ändert Ergebnisse: 1.3), § 111 (eingetragene Partner, ändert
  Ergebnisse: 1.1), § 62 (3.1).
* Rechtsprechung: die Abfragen ‚KOVG §54‘ und ‚KOVG §41‘ (VwGH) wiederholt.
* Einzelne Gegenbeispiele mit `#eval` in einer Testdatei außerhalb des Repositorys nachgerechnet; kein Bau des ganzen Projekts.

## Gesamturteil

Noch nicht fertig: Die eingetragene Partnerschaft und die Rundung des § 67 fehlen, § 113j bleibt bei den Hinterbliebenenbeträgen
unbeachtet, und drei Funktionen geben gegen den Wortlaut ein sicheres Ergebnis (§ 37 Abs 2 Z 2 bei Geschiedenen, § 54 Abs 1,
§ 48 Abs 2).

**Funde: Klasse 1: 6, Klasse 2: 2, Klasse 3: 5, Klasse 4: 3.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `KOVG/Witwenrente.lean`, `Stellung`; `Fragen`, `frage_lebensgefaehrtin`; Köpfe von `Witwenrente`, `Sterbefall`, `Waisenrente`, `Elternrente` | § 111 Abs 2 (`NOR40170123`): Die für Ehegatten und Witwen/Witwer maßgebenden Bestimmungen, darunter §§ 13, 34 bis 38, 41, 44, 46b und 47 bis 48a, sind auf eingetragene Partner sinngemäß anzuwenden. Das fehlt ganz. Die Frage nach dem Zusammenleben ‚ohne verheiratet zu sein‘ wird mit ‚Nein. Witwe ist nur, wer … in aufrechter Ehe lebte‘ beantwortet; für eingetragene Partner ist das falsch. VwGH 91/09/0178 erging vor dem EPG. | § 111 Abs 2 im Kopf zitieren; `Stellung` und die Ehe-Eingaben ausdrücklich auf eingetragene Partner erstrecken (Heirat, Wiederverehelichung, Verehelichung der Waise, § 48a); Frage auf ‚weder verheiratet noch eingetragene Partner‘ ändern. |
| 1.2 | `KOVG/Witwenrente.lean`, `anspruch`, `Ehe` | Die Ehedauer des § 37 Abs 2 Z 2 wird immer bis `tod` gerechnet. Bei `.geschieden` endet die Ehe aber mit der Auflösung. Heirat 1. 3. 2025 nach dem Ereignis, Scheidung im Mai 2025, Tod 1. 6. 2026, Unterhalt aufrecht: `some .ja` (nachgerechnet), obwohl die Ehe nicht ein Jahr gedauert hat. | Eingabe ‚Ende der Ehe‘ (Tod oder Auflösung) und die Dauer dorthin rechnen; Gegenbeispiel als Satz. |
| 1.3 | `KOVG/Sterbefall.lean`, `sterbegeldOhne113k`, Annahme (1); `Witwenrente.zulageCent`, Annahme (3); `Elternrente.grundbetrag`, `renteCent` | § 67 (`NOR40019716`): „Die den Versorgungsberechtigten nach diesem Bundesgesetz gebührenden in Geld bestehenden Versorgungsleistungen sind auf Beträge von vollen 10 Cent zu runden“. Die Köpfe sagen dagegen, das Gesetz nenne keine Rundung. Das volle Sterbegeld ist 936,00 statt 936,03 €, das halbe 468,00 statt 468,015 €, der Mindestbetrag der Elternrente 5,10 statt 5,09 € (`mindestbetrag_grenze`). Sterbegeld gehört nach § 6 Abs 2 zur Versorgung. | Rundung nach § 67 auf die ausgezahlten Beträge anwenden (Sterbegeld, Sterbevierteljahr, § 35a, § 42 Abs 3, § 46), halbe Cent entfallen; Annahmen streichen. |
| 1.4 | `KOVG/Leistungsbeginn.lean`, `rueckersatz` | § 54 Abs 1 Satz 2 hebt bei einer Handlung nach § 69 Abs 1 Z 1 AVG nur die Dreijahresgrenze auf. Satz 3 (kein Verschulden und guter Glaube: keine Verpflichtung) gilt ohne Ausnahme, etwa wenn ein Dritter die Leistung erschlichen hat. `rueckersatz … (handlung := true) (gutglaeubig := true)` gibt `some .ja`. | `gutglaeubig` zuerst prüfen; Beispiel mit beiden `true`. |
| 1.5 | `KOVG/Sterbefall.lean`, `vierteljahrBerechtigt`, `heim_sechs_monate` | § 48 Abs 2 Satz 2 verlangt für den Heimfall keine Gemeinschaft vor der Aufnahme. Das Modell verlangt `gemeinschaftVorHeim` und gibt sonst `false` (auch der Satz). VwGH 0792/70 (dauernde Heimaufnahme hebt die Gemeinschaft auf) stützt, dass der Satz sie ersetzt, sagt aber nicht, dass sie vorher bestanden haben muss. | Ohne frühere Gemeinschaft `offen` (Lesart mit Gegenlesart) oder dem Wortlaut folgen. |
| 1.6 | `KOVG/Witwenrente.lean` (`zusatzrente`, `zulageCent`), `Waisenrente.lean` (`renteCent`, `erhoehungCent`), `Elternrente.lean` (`renteCent`); Köpfe | § 113j Abs 1 Z 1 bis 3 gilt für alle Versorgungsberechtigten: Seit 1. 2. 2017 sind zuerkannte Renten ein Leistungsbetrag, der mit dem Richtsatzfaktor angepasst wird; einkommensabhängige Renten werden nicht neu bemessen. Die Funktionen rechnen für jeden Stichtag aus heutigem Einkommen und den Beträgen des § 63; das stimmt höchstens für eine Erstzuerkennung (Z 6). Die drei Köpfe nennen § 113j nicht, nur `Leistungsbeginn` berücksichtigt ihn. | Eingabe ‚erstmalige Zuerkennung‘ (sonst `none`), oder Namen, Köpfe und Fragen ausdrücklich darauf beschränken. |

## Klasse 2: Irreführend oder überzogen

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `Fragen`, `frage_ruhen` | ‚Wird … nicht mehr gezahlt? Ja‘ übergeht § 61 Abs 1 Satz 2: Die ruhende Grundrente kann bedürftigen unterhaltsberechtigten Angehörigen ausgefolgt werden. | In der Antwort nennen. |
| 2.2 | `KOVG/Leistungsbeginn.lean`, Kopf ‚Rechtsprechung‘ | Zu § 54 fehlt jede Entscheidung, obwohl VwGH 92/09/0117 sagt, dass die Verletzung der Anzeigepflicht nach § 53 bereits ein Verschulden ist. Die Eingabe `gutglaeubig` legt das nicht offen. | Rechtssatz nennen, Docstring ergänzen oder die Anzeigepflichtverletzung als eigene Eingabe. |

## Klasse 3: Fehlende Voraussetzung oder Prüfung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | Kopf der Module | § 62 (Ablehnung oder Einstellung bei Weigerung, ohne Nachzahlung) und § 109 (Sonderzahlungen) sind nicht als ‚Nicht modelliert‘ genannt; ebenso § 64a (Zusammentreffen, etwa Witwenzusatzrente als Einkommen der Elternrente). | Dort nennen. |
| 3.2 | `Elternrente.renteCent` | `ohneEinkommen = false` mit `einkommen = 0` ergibt 597,70 € statt des Richtsatzes (§ 46 Abs 4: ‚über kein Einkommen verfügen‘). | `ohneEinkommen` aus `einkommen = 0` ableiten. |
| 3.3 | `Sterbefall.diaetCent` | § 46b Abs 1 verlangt eine verordnete Diätverpflegung; dafür gibt es keine Eingabe. | Eingabe ergänzen. |
| 3.4 | `Leistungsbeginn.wirksamAb` | Z 4 und Z 5 ohne Stichtag, obwohl § 113j Abs 1 Z 3 Neubemessungen ausschließt und der Kopf vor 1. 7. 2005 `none` verspricht (auch `untergrenze`). | Stichtag ergänzen oder die Ausnahme im Kopf nennen. |
| 3.5 | `Leistungsbeginn.auszahlungstag` | Zählt der Samstag nicht, ist im Modell auch der Karfreitag kein Werktag (April 2024: 28. 3. oder 30. 3., nie 29. 3.). § 66 Abs 2 nennt den Karfreitag als Fälligkeitstag, nicht als Nicht-Werktag. | Als Lesart nennen. |

## Klasse 4: Prosa

| Nr. | Datei | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `KOVG/Sterbefall.lean`, dritter Befund | ‚Wer beim Tod nicht anspruchsberechtigt, aber unterhaltsberechtigt … war, rückt … nach‘ ist unverständlich und nicht das, was `reihenfolge_beispiele` zeigt. | ‚Berechtigt ist die erste Gruppe mit einer Person, die unterhaltspflichtig, unterhaltsberechtigt oder im Haushalt war.‘ |
| 4.2 | `KOVG/Elternrente.lean`, zweiter Befund | ‚Die Grundrente‘ ist im KOVG ein anderer Begriff (§ 11). | ‚Die Elternrente nach Abs 1‘. |
| 4.3 | `Fragen`, `frage_waise_studium` | ‚längstens bis 27‘ steht nicht im Satz der Frage (nur in `alter_grenzen`). | Fall mit 27 aufnehmen. |

## Ohne Fund

Die Beträge 2026 (§§ 42, 46), die Grenztage zu §§ 39, 41, 45, 51 Abs 2, 52 Abs 3 und 5, 38 Abs 2 Z 3, 61 Abs 4, die
Reihenfolge des § 48a, der Wegfall von Anrechnung und Sterbegeld nach § 113k und die geprüften Zuschreibungen (VwGH 91/09/0178,
1437/70, 89/09/0115, 92/09/0092) stimmen mit dem eigenen Ergebnis überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | §§ 111 Abs 2 gelesen und zitiert; `Witwenrente.Stellung.eingetragenerPartner`, Satz `partner_wie_witwe`; Doc-Kommentare zu § 38, § 41 und §§ 46b bis 48a nennen eingetragene Partner; Frage neu gefasst. |
| 1.2 | `Stellung.geschieden` trägt den Tag der Auflösung, die Ehedauer läuft nur bis dahin (`eheEnde`), Beispiel ergänzt. |
| 1.3 | § 67 als `Witwenrente.runden10`; Sterbegeld, Sterbevierteljahr, Zulage, Zusatzrente, Erhöhung und Elternrente gerundet (936,00 €, 468,00 €, Mindestbetrag 5,10 €). |
| 1.4 | `Leistungsbeginn.rueckersatz` prüft den guten Glauben zuerst; Beispiel ergänzt; VwGH 92/09/0117 angeführt. |
| 1.5 | `Sterbefall.vierteljahrBerechtigt` verlangt keine frühere Gemeinschaft mehr (Wortlaut); VwGH 0792/70 im Doc-Kommentar. |
| 1.6 | Die betroffenen Betragsfunktionen haben den Parameter `erstfestsetzung` und geben seit 1. 2. 2017 sonst `none` (§ 113j Abs 1 Z 1 bis 3). |
| 2.1 | Frage zum Ruhen nennt die Ausfolgung der Grundrente. |
| 2.2 | VwGH 92/09/0117 im Kopf, Frage und Doc-Kommentar nennen die Anzeigepflicht. |
| 3.1 | §§ 62, 64a und 109 unter „Nicht modelliert“. |
| 3.2 | Feld `ohneEinkommen` entfernt; `einkommen = 0` führt zum Richtsatz. |
| 3.3 | `diaetCent` verlangt die verordnete Diät. |
| 3.4 | `wirksamAb` und `untergrenze` kennen den Stichtag; Z 4 und 5 seit 2017 `none`. |
| 3.5 | Lesart zum Karfreitag als Annahme im Kopf. |
| 4.1 bis 4.3 | Befunde und Frage umformuliert. |
