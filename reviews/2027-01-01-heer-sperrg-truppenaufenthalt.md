Prüfung durch einen unabhängigen Agenten (Sonnet), Schritt 1 ohne Modell

# SperrG 2002 und TrAufG: Befunde

S = `AustrianLawLean/SperrG/Sperrgebiet.lean`, T = `AustrianLawLean/TrAufG/Aufenthalt.lean`, F = `AustrianLawLean/Fragen/Bundesheer.lean`.

## Klasse 1 (falsches Ergebnis oder falsches Recht)

- **1** · S `uebertretung` (Z. 273) · § 5 Abs 1: „unbefugt ein Sperrgebiet betritt oder befährt“, „fotografiert oder filmt oder zeichnerisch darstellt“. Das Modell hat keine Tatsache, dass betreten oder fotografiert wurde, und macht aus jedem `.verboten` ein `ja`. Beispiel: Ein Rechnungshof-Organ betritt befugt und fotografiert nicht; `uebertretung (betretenErgebnis …) (fotografierenErgebnis …) false` ergibt `ja`, weil das Fotografierverbot für die Person gilt.

## Klasse 2 (Lesart oder Ausnahme nicht markiert, Eingabe fehlt)

- **2** · S `erklaerungZulaessig` · § 1 Abs 1: „Ein Gebiet, das dem Bundesheer zur Verfügung steht“. Keine Eingabe und keine ausgewiesene Annahme; ein nicht verfügbares Übungsgelände mit Erfordernis `.ja` ergibt `ja`.
- **2** · S `z2GiltAm` · § 1 Abs 2 spricht vom „Zeitraum, für den ein Gebiet … zum Sperrgebiet erklärt wird“, § 2 Abs 2 von der „Geltungsdauer dieser Erklärung“. Nur das Ende ist Eingabe, der Beginn fehlt: Anschlag 1. März, Übung ab 5. März, das Modell sagt am 2. März `ja`.
- **2** · S `Gestattung` · § 3 Abs 4: „Diese Gestattung kann … befristet … werden“. Es gibt nur `befristetBis`; vor dem Beginn einer befristeten Gestattung antwortet das Modell `gestattet`, ohne die Annahme zu nennen.
- **2** · T `gestattenErgebnis` · § 2 Abs 1: „im Einvernehmen mit dem Bundesminister für Europa, Integration und Äußeres ermächtigt“. Das Einvernehmen ist weder Eingabe noch Annahme (auch nicht im Kopf oder in F); `ja` entsteht ohne es.
- **2** · F `frage_sperrg_rechnungshof_fotografieren` · § 4 Abs 2 Z 1: „für österreichische Staatsbürger in Wahrnehmung militärischer Angelegenheiten“. Der Satz setzt keine Staatsbürgerschaft und `.nein` ein; die Frage sagt das nicht. Ein österreichisches Organ, das Militärisches prüft, könnte darunter fallen. Antwort „nein“ braucht diese Annahme.
- **2** · T `ausgeschlossen`, Kopf · § 4: Das PfP-Truppenstatut „bleibt unberührt“. Ob es ein „Übereinkommen gemäß § 4“ (§ 3 Abs 1) ist oder daneben gilt, ist eine offene Lesart und nicht genannt; wer `.nein` setzt, weil keine Vereinbarung geschlossen wurde, erhält `ja` auch für eine Truppe unter dem Statut.
- **2** · T Kopf „Nicht modelliert“ · § 3 Abs 2: „nur insoweit anwendbar, als sie auch für Fahrzeuge des Bundesheeres gelten“. Das ist eine Rechtsfolge und mit einer Eingabe modellierbar; der Ausschlussgrund trägt nicht.

## Klasse 3 (Prosa oder Satz weiter als das Gezeigte)

- **3** · S Z. 10, T Z. 10, F Z. 8 · „in Kraft seit 1. Jänner 2027“ ist falsch: Es ist der am 1. Jänner 2027 geltende Wortlaut; die Stichtage derselben Module sind 2001 bis 2019.
- **3** · S Z. 11 und 52 · „Jede Funktion mit einem Datum gibt `offen` vor dem Stichtag“: `anschlagLaeuft`, `vollziehungDarf`, `aussenwirkungDarf` sind `Bool` ohne Stichtag (`stichtagPar7` wird nicht gelesen).
- **3** · S Z. 27 · „Versuch“ steht unter „Modelliert“; § 5 Abs 2 „Der Versuch ist strafbar.“ kommt in keiner Funktion vor.
- **3** · S Z. 35 und 37 · § 1 Abs 5 („alle Geschlechter gleichermaßen“) wird als Bescheid-Feststellung geführt; ein „§ 5a“ hat das SperrG nicht (er gehört zum TrAufG).
- **3** · T Z. 34–35 · Die „Ziffern 5 bis 7 (Waffen, Strafgerichtsbarkeit, Disziplin)“ sollen Eingabe für § 3 sein. Für § 3 zählen Z 4 („Meldegesetzes 1991“) und Z 5 (WaffG, KMG, AußWG); Z 6 und 7 haben damit nichts zu tun.
- **3** · S `sperrg_ausnahme_braucht_staatsbuergerschaft` · Der Docstring behauptet auch „Ein Staatsbürger in militärischer Angelegenheit ist ausgenommen“ und „beide Bedingungen“; bewiesen ist nur der Nicht-Staatsbürger. Kein Beispiel erreicht die Ausnahme Z 1 oder `Verbot.offen`; `gegenstandVerfaellt` und `geraetVerfaellt` haben gar keines.
- **3** · F `frage_sperrg_befristung_foto` · Die Antwort nennt die Übertretung nach § 5 Abs 1 Z 3; der Satz zeigt nur `.verboten`. Am 1. April liegt zudem Z 2 („unbefugt“) nahe.
- **3** · S `sperrg_betreten_ohne_sperrgebiet` („nie verboten“), T `trauf_nur_aufgezaehlte_gesetze` · Bewiesen nur für den 1. Jänner 2027; der zweite Name sagt „nur aufgezählte“, der Satz zeigt für andere Gesetze bloß `offen`.

## Klasse 4 (nur Wortlaut)

- **4** · T Z. 105 · „ist ermächtigt“ steht so nicht in § 2 Abs 1 („ist der Bundesminister … ermächtigt“).
- **4** · S Z. 70 · „gilt nicht für“ ist kein zusammenhängender Wortlaut (§ 3 Abs 2: „gilt nicht“, dann „1. für“).
- **4** · S Z. 72 · „gilt als kundgemacht am Tag des Anschlags“; der Text sagt „mit Ablauf des Tages“. Z. 35 („§ 1 Abs 1 Satz 1“ nicht modelliert) und Z. 39 („§ 2 Abs 1 Z 1“, gibt es nicht) sind falsche Fundstellen.
- **4** · S `strafart`/`geraetVerfaellt` · Derselbe Name `erschwerend` für „Überwiegen erschwerende Umstände“ (Abs 1) und „Liegen erschwerende Umstände vor“ (Abs 3); das sind verschiedene Schwellen.
- **4** · S `bescheidZustaendig` · `false` ergibt `offen`, obwohl § 6a Abs 1 ein bestimmtes Militärkommando nennt; offen ist nur der Fall ohne überwiegende Lage. `Verbot.offen`: Docstring nennt den Stichtag-Fall nicht.

## Antworten aus Schritt 1 neben dem Modell

| Fall | Schritt 1 (nur Gesetz) | Modell |
|---|---|---|
| Ausländischer Tourist betritt | Nein, außer Gestattung (§ 3 Abs 1, 4) | `verboten` |
| Rechnungshof betritt und fotografiert | Betreten ja; Fotografieren nein, außer § 4 Abs 2 Z 1 oder Abs 3 | `ausgenommen` / `verboten` |
| Foto am 1. April, Gestattung bis 31. März | Nein (§ 4 Abs 1, § 5 Abs 1) | `verboten` |
| Z-2-Zeitraum über die Verfügbarkeit hinaus | Unzulässig (§ 1 Abs 2) | `nein` |
| Z 1 lit c ohne Gefahr | Keine Erklärung möglich | `nein` |
| Unzulässiges Kriegsmaterial | Nicht zu gestatten (§ 2 Abs 2) | `nein` |
| WaffG ohne Übereinkommen nach § 4 Z 5 | Nicht anwendbar (§ 3 Abs 1 Z 7) | `ausgeschlossen = ja` |
| WaffG mit solchem Übereinkommen | Anwendbar | `ausgeschlossen = nein` |
| WaffG, Übereinkommen unbekannt (Frage) | Grundsätzlich nein, abhängig vom Übereinkommen | `offen` |

## Erledigung

| Klasse | Fund | Was geschehen ist |
| --- | --- | --- |
| 1 | `uebertretung` macht aus jedem Verbot eine Übertretung | Eingaben `betretenGetan` und `fotoGetan` eingeführt; ohne Handlung keine Übertretung; Beispiel Rechnungshof betritt befugt, fotografiert nicht = nein |
| 2 | `erklaerungZulaessig` ohne Verfügbarkeit | Eingabe `verfuegbar` (§ 1 Abs 1 Satz 1), Satz `sperrg_nicht_verfuegbar_nie_erklaerbar` |
| 2 | `z2GiltAm` ohne Beginn des Zeitraums | Eingabe `von`; Beispiel vor dem Beginn = nein |
| 2 | befristete Gestattung vor ihrem Beginn | Lesart in Docstring und Kopf: Gestattung gilt ab der Zustimmung, keine Beginnangabe modelliert |
| 2 | `gestattenErgebnis` ohne Einvernehmen | Eingabe `einvernehmen`; Einvernehmen nein = nein, offen = offen |
| 2 | Frage Rechnungshof ohne Staatsbürgerschaft | Frage nennt „kein österreichischer Staatsbürger“ |
| 2 | Truppenstatut des PfP | Lesart im Kopf: nicht als Übereinkommen nach § 4 gezählt, Eingabe bleibt beim Anwender; **offen geblieben** als Auslegungsfrage |
| 2 | § 3 Abs 2 Kraftfahrrecht als Nicht modelliert | modelliert: `kfzVorschriftAnwendbar` |
| 3 | „in Kraft seit 1. Jänner 2027“ | Wortlaut „am 1. Jänner 2027 geltend“ in Kopf und Fragen |
| 3 | Stichtag bei Bool-Funktionen | Kopf unterscheidet datierte und undatierte Funktionen; ungenutzter `stichtagPar7` entfernt |
| 3 | Versuch unter „Modelliert“ | `versuchStrafbar` (§ 5 Abs 2) modelliert, mit Beispiel |
| 3 | § 1 Abs 5 und § 5a falsch zitiert | Kopf korrigiert: § 1 Abs 4 Datenverarbeitung, § 1 Abs 5 Sprachregel; § 5a gehört zum TrAufG |
| 3 | Z 5 bis 7 als Eingaben | Kopf: für § 3 Abs 1 bedeutsam Z 4 und Z 5 |
| 3 | Theorem „Staatsbürger ausgenommen“ nur negativ | Umbenannt; positive Beispiele (ja: ausgenommen, offen: offen) |
| 3 | Frage zur Befristung ohne Übertretung | Satz um `uebertretung … true = ja` erweitert |
| 3 | `nur aufgezählte` | Umbenannt in `trauf_nicht_genannt_offen` (Modultabelle angepasst) |
| 4 | „ist ermächtigt“ | Wortlaut „ist … ermächtigt“ |
| 4 | „gilt nicht für“ | Wortlaut des Abs 2 zitiert |
| 4 | „gilt als kundgemacht am Tag des Anschlags“ | „mit Ablauf des Tages“ |
| 4 | falsche Fundstellen (§ 1 Abs 1 Satz 1, § 2 Abs 1 Z 1) | Kopf korrigiert |
| 4 | gleicher Name `erschwerend` für zwei Schwellen | `erschwerendGeraet` in `geraetVerfaellt` |
| 4 | `bescheidZustaendig` ohne Erklärung von false | Docstring: nicht dieses Kommando, Zuständigkeit des anderen offen |
