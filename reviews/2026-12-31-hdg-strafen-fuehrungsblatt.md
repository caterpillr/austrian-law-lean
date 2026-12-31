# Review: HDG 2014, Strafen, Rechtsmittel und Führungsblatt (Branch hdg-strafen-fuehrungsblatt)

**Funde: K1: 4 · K2: 4 · K3: 6 · K4: 5.** Vor dem Merge zu beheben: alle K1 und K2.

Grundlage: Gesamttext 20008766, geltend am 30. 12. 2026; einzelne Paragraphen zusätzlich mit Stichtag 1. 1. 2027 aus dem RIS; die gecachten Vorfassungen; VwGH-Rechtssätze zu § 6 und § 38. Zuerst blind aus dem Gesetzestext beantwortet, dann mit dem Diff verglichen. Nur gelesen, nichts gebaut, Gate nicht gelaufen. Ein Prüfblatt zum Paket lag nicht vor. Inoffiziell, keine Rechtsauskunft.

Während der Prüfung änderten sich `Disziplinarstrafen.lean` und `Rechtsmittel.lean` im Arbeitsbaum (§§ 29, 31, 35, 52 Abs 3, 54, 57). Die Funde beziehen sich auf den vorgelegten Diff; sie wurden durch diese Änderungen nicht erledigt. Schon behoben ist dort die fehlende Erwähnung des Dienstweges (§ 31) und von § 35 Abs 2.

## K1: falsches Rechtsergebnis

**K1-1. Die Fassung ab 1. Jänner 2027 (Wehrdienstreformgesetz, BGBl. I Nr. 127/2026) fehlt.** Alle Module und `Fragen/HeerDisziplin2.lean`.
§ 89 Abs 10 ändert §§ 23 Z 2, 46, 51, 54 Abs 3, 65 Abs 3, 72 Abs 2, 80 Abs 2, 83 Abs 1 und 90 Abs 4 und hebt § 80 Abs 2 Z 2 lit c und § 83 Abs 3 auf. § 46 neu: „Soldaten, die den Grundwehrdienst oder den Wehrdienst als Zeitsoldat … leisten“. § 90 Abs 4: Für Pflichtverletzungen vor dem 1. Jänner 2027 gilt die alte Fassung von §§ 46, 51, 54 Abs 3, 80 Abs 2, 83 Abs 1 und 3.
Folgen: `zusatzfolge .zeitsoldat = .vorzeitigeEntlassung` ist für eine Tat im Einsatz ab 2027 falsch (lit c aufgehoben). `geldstrafe52` gilt laut Docstring für Soldaten außerhalb des Grundwehrdienstes; ein Zeitsoldat fällt für Taten ab 2027 unter § 46, eine Geldstrafe ist dort nicht vorgesehen (Eingabe 100000/20000, Tat 2027: `ja`). Im Ausbildungsdienst gelten neu neun Monate statt sechs (§ 83 Abs 1; auch der neue Kommentar im Arbeitsbaum und der Docstring von `Lage` in `Strafrahmen.lean` nennen sechs), § 54 Abs 3 betrifft statt Zeitsoldaten den Ausbildungsdienst ab dem zehnten Monat. Die in den Köpfen genannten Dokumente zu §§ 23, 51 (und im Arbeitsbaum § 54) enden am 31. 12. 2026; `stand/` führt neue Fassungen als `bekannt`.
Vorschlag: neue Fassungen lesen, Tag der Pflichtverletzung als Eingabe (§ 90 Abs 4), Änderungstest in `Aenderungen.lean`, Köpfe nachziehen.

**K1-2. § 65 und § 67 werden auf Erkenntnisse der Bundesdisziplinarbehörde angewandt.** `beschwerdeRechtzeitig`, `aufhebungErkenntnisFristgerecht`, `aufhebungStrafbemessungFristgerecht`.
Beide stehen im 1. Abschnitt „Kommandantenverfahren“ (§ 59 ff); das Senatsverfahren beginnt mit § 68 und hat keine eigene Beschwerdefrist (dort gilt das VwGVG mit vier Wochen, § 7 Abs 4, hier nicht nachgelesen). Keine Funktion hat eine Eingabe zum Verfahren. Beispiel: Erkenntnis eines Senats, zugestellt 4. 1. 2027, Beschwerde 25. 1. 2027: `beschwerdeRechtzeitig … false = .nein`. § 67 nennt Disziplinarkommandanten; für ein Senatserkenntnis antwortet das Modell trotzdem `ja`.
Vorschlag: Verfahren als Eingabe, im Senatsverfahren `offen` (oder nach VwGVG mit Fundstelle).

**K1-3. Ein Verzicht nach einem schon erhobenen Einspruch lässt die Verfügung wieder stehen.** `einspruchRechtzeitig`, `einspruch_nach_verzicht_nein`.
§ 66 Abs 1: „Der rechtzeitige Einspruch setzt die Disziplinarverfügung außer Kraft“; Abs 1a: „Ein Einspruch ist nicht mehr zulässig“. Einspruch am 5. 1., Verzicht am 6. 1.: `einspruchRechtzeitig ⟨2027,1,4⟩ ⟨2027,1,4⟩ ⟨2027,1,5⟩ false true = .nein`, also `einspruchsfolge = .bleibt`. Der Satz sagt ausdrücklich „gleich wann er eingebracht wird“.
Vorschlag: Tag des Verzichts als `Option Datum`; `nein` nur, wenn der Verzicht vor dem Einspruch liegt, am selben Tag `offen`.

**K1-4. Entlassung im Einsatz.** `entlassungZulaessig`.
§ 80 Abs 1 nennt die Strafen für alle Soldaten bei Pflichtverletzungen im Einsatz; die Entlassung ist nicht darunter. `entlassungZulaessig true .ja = .ja` hat keine Eingabe zur Lage.
Vorschlag: `Lage` als Eingabe, `.einsatz` gibt `nein` (dort nur Unfähigkeit zur Beförderung bzw. Degradierung mit den Zusatzfolgen).

## K2: irreführende Aussage oder nicht benannte Lesart

**K2-1. `haftDauerImRahmen 30 = false`.** § 80 Abs 3: „mindestens für einen Tag, höchstens für 14 Tage … Als Tag gilt dabei ein Zeitraum von 24 Stunden.“ Dass nur ganze Tage verhängt werden dürfen, steht dort nicht; 30 Stunden liegen im Rahmen. Vorschlag: Eingabe in ganzen Tagen oder `offen` für Bruchteile, Lesart benennen.

**K2-2. Zwei Kostenfragen antworten zu weit.** `frage_kosten_senat`: Die Frage „höchstens 500 Euro zusätzlich?“ wird mit „Ja“ beantwortet, derselbe Absatz sagt, die Verteidigerkosten kämen dazu. Die Antwort ist „Nein: der Kostenbeitrag ist höchstens 500 Euro, Verteidiger und Vertrauensperson kommen dazu“ (§ 38 Abs 3). Außerdem fehlt in der Frage der Tattag (vor 1. 9. 2024 gäbe das Modell selbst `none`). `frage_kosten_kommandant`: „nur im Senatsverfahren oder vor dem Bundesverwaltungsgericht“; § 38 Abs 1 meint das Gericht nur „gegen ein Erkenntnis der Bundesdisziplinarbehörde“. Vorschlag: beide Antworten so umformulieren.

**K2-3. Die Grundlage der Ersatzgeldstrafe ist nicht die der Geldbuße.** `ersatzgeldstrafe`, Befund 1.
§ 50 Abs 4 verweist nur auf „§ 47 Abs. 2 und 3“, nicht auf Abs 3a (erhöhte Grundvergütung), der bei der Geldbuße mitzählt. Docstring: „`grundlage` ist die Bemessungsgrundlage für die Geldbuße“. Wer bei 1.000 Euro nach Abs 2 und 1.000 Euro Erhöhung die 2.000 Euro eingibt, erhält für drei Tage 500 statt 250 Euro. Befund 1 vergleicht Prozentsätze verschiedener Grundlagen, und der Halbsatz „die sie nach § 47 Abs 1 nicht überschreiten dürfte“ ist unverständlich (§ 47 Abs 1 gilt nur für die Geldbuße). Vorschlag: „nach § 47 Abs 2 und 3, ohne Abs 3a“; Halbsatz streichen.

**K2-4. Nach dem Einsatz gibt es doch Ersatz für Haft und Arrest.** `ersatzSatz`, `haft_nur_einsatz`.
§ 82 Abs 4: Ist die im Einsatz verhängte Haft bis zu dessen Ende nicht vollstreckt, „tritt an die Stelle … die jeweilige Ersatzgeldstrafe nach § 80“. Nach dem Einsatz ist die `Lage` laut `Strafrahmen` nicht mehr `einsatz`; `ersatzSatz .grundwehr (.haft 3) = none`, richtig 60 vH. Vorschlag: `Lage` hier als „Strafe im Einsatz verhängt“ definieren und § 82 Abs 4 nennen.

## K3: Lücken

**K3-1. Disziplinarverfügung vor der Rechtskraft.** `aufhebungVerfuegungFristgerecht` nimmt nur den Tag der Rechtskraft und gibt davor `offen`. § 67 Abs 1: „unabhängig von deren Rechtskraft … aufzuheben“. Vorschlag: `Option Datum` wie in Abs 3, ohne Rechtskraft `ja`.

**K3-2. Teilweiser Entzug an mehreren Tagen gibt `none`.** § 50 Abs 4 Z 1: „10 vH, zuzüglich 0,7 vH für jede Stunde“, gebaut wie Z 2, die das Modell mit einem Sockel rechnet. Zwei Tage zu drei Stunden: 14,2 vH. Das ist der Normalfall eines teilweisen Ausgangsverbots (§ 48 Abs 2). Vorschlag: Stunden summieren oder die Gegenlesart konkret nennen.

**K3-3. `zusatzfolge` ohne § 80 Abs 2 Z 2 lit d.** Für noch Wehrpflichtige beginnt der Einsatzpräsenzdienst; der Schlüssel `p80/abs2/z2` behauptet die ganze Ziffer. Die Funktion hat auch keine `Lage`, außerhalb eines Einsatzes gilt § 54 Abs 2 und 3.

**K3-4. Reihung der Strafen uneinheitlich.** `strengerAlsGeldbusse`: Beförderungssperre und Degradierung sind „strenger“ mit der Reihung der §§ 46, 51, 58; das Ausgangsverbot steht in § 46 ebenfalls nach der Geldbuße und bleibt `offen`. Haft und Arrest sind nach § 80 Abs 5 an besondere Schwere gebunden. Entweder die Reihung überall anwenden oder begründen, warum nicht.

**K3-5. Bestellter Verteidiger im Senatsverfahren.** `verteidigerkosten`: § 38 Abs 3 nennt den „von der Disziplinarbehörde bestellten“ Verteidiger, § 71 Z 1 lässt im Senatsverfahren den Bundesminister bestellen. Die Eingabe `vonBehoerdeBestellt = false` gäbe `beschuldigter`. Nach dem Zweck trägt wohl der Bund; als Lesart benennen.

**K3-6. `unterbrechung` mit `abgesehen = .ja`.** Bei schwereren Taten kommt `ja` (unterbrechen), obwohl nach § 5 Abs 1 von der Verfolgung abzusehen ist. Vorschlag: `offen` oder eigener Ausgang.

## K4: Prosa

1. `frage_ersatz_drei_tage`: Die Frage sagt nicht „voller“ Entzug; die Annahme steht erst in der Antwort. In die Frage ziehen.
2. Köpfe von `Disziplinarstrafen` und `Rechtsmittel`: „Die Funktionen nehmen den Tag … und antworten davor mit `offen`“ gilt für viele Funktionen nicht (etwa `entlassungZulaessig`, `strengereStrafeZulaessig`, `umlaufbeschluss`).
3. `geldbusse52`, `geldstrafe52`, `bemessungsgrundlage52`: Für 2014 bis Juli 2019 ist keine Fassung des § 52 genannt; der Kopf vergleicht nur die Fassung 2019 bis 2021.
4. Kopf `Fuehrungsblatt`: „Die Funktionen zu Abs 1 und 5 nehmen den Tag der Entscheidung“, `leichteOffizialtat` nimmt keinen.
5. `antragNachTodMoeglich .beschuldigter = .offen` in einer Funktion über die Zeit nach seinem Tod; im Docstring erwähnen oder den Fall streichen.

## Ohne Befund

Fristgrenzen der §§ 65 und 66 (25./26. 3., 30./31. 3., 11./12. 1., 18./19. 1., 7. 1. 2027), § 67 Abs 1 bis 3, § 72 Abs 5 (14. Tag `offen`), § 5 Abs 4 (28./30./31. 8. 2027) und § 8 Abs 2 (2./3. 3.) stimmen mit der Blindrechnung. Der Kostendeckel 360 bzw. 500 Euro stimmt mit beiden Fassungen überein. Der Rechtssatz Ra 2024/09/0033 (L02) steht wörtlich so im RIS.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1-1 | Behoben: neue Fassungen gelesen; `geldbusse52`, `geldstrafe52`, `zusatzfolge` nehmen den Tag der Pflichtverletzung; `aenderung_wdrg_zeitsoldat`; Köpfe und `Lage` nachgezogen. Änderungssatz steht im Modul, nicht in `Aenderungen.lean`. |
| K1-2 | Behoben: `senat` als Eingabe in `beschwerdeRechtzeitig` und den Aufhebungsfristen nach § 67 Abs 2 und 3, dort `offen`. |
| K1-3 | Behoben: `verzichtetAm : Option Datum`; Verzicht nach dem Einspruch ohne Wirkung, am selben Tag `offen`. |
| K1-4 | Behoben: `entlassungZulaessig` nimmt `einsatz`, dort `nein`. |
| K2-1 | Behoben: `haftDauerImRahmen` ist eine `Wertung`, Bruchteile `offen`. |
| K2-2 | Behoben: beide Fragen neu gefasst, Antwort zu den Verteidigerkosten im Satz. |
| K2-3 | Behoben: Grundlage nach § 47 Abs 2 und 3 ohne Abs 3a; Befund neu gefasst. |
| K2-4 | Behoben: Bedeutung von `lage = .einsatz` und § 82 Abs 4 genannt. |
| K3-1 | Behoben: Rechtskraft als `Option Datum`, ohne Rechtskraft `ja`. |
| K3-2 | Behoben: Stunden aller Tage zusammengezählt, als Lesart genannt. |
| K3-3 | Behoben: `zusatzfolge` mit Lage (§ 54 Abs 2 und 3), `einsatzpraesenzdienstBeginnt` für lit d. |
| K3-4 | Behoben: Reihung der §§ 46, 51, 58, 80 einheitlich, als Lesart genannt. |
| K3-5 | Behoben: als Lesart im Docstring. |
| K3-6 | Behoben: `unterbrechung` mit `abgesehen = .ja` gibt `offen`. |
| K4-1 bis 5 | Behoben (Frage ‚voll‘, Köpfe, § 52 Vorfassung gelesen, Docstring `antragNachTodMoeglich`). |

Die Nachbesserungen selbst hat kein zweiter Prüfer gesehen.
