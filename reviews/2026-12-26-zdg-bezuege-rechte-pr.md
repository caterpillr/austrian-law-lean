# Semantisches Review vom 26. Dezember 2026: ZDG Bezüge, Pflichten und Vertrauensperson (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/ZDG/Bezuege.lean`, `AustrianLawLean/ZDG/Pflichten.lean`, `AustrianLawLean/ZDG/Vertretung.lean`,
`AustrianLawLean/Fragen/ZivildienstBezuege.lean`; nachgeprüft die Erledigung von `reviews/2026-12-25-zdg-bezuege-rechte.md` und die später
ergänzten Stichtage.

## Prüfumfang

* Zuerst Normtext, Fragen und Grenztage, dann Vergleich mit dem Modell.
* Als „nicht relevant“ geführte Stellen nachgelesen: § 24a, § 33, § 37a (kein Ergebnis betroffen); dazu § 42 und, wegen des Verweises in § 32
  Abs 2, § 54 HGG 2001 (`NOR40262484`, ändert ein Ergebnis: 1.1).
* Rechtsprechung: die Abfrage ‚ZDG §31‘ (VwGH) wiederholt, 8 Treffer wie zuvor.
* Kein `lake build`, kein `#eval`: Die Gegenbeispiele sind von Hand nachgerechnet, die Wochentage nachgeprüft.
* Die Funde des früheren Reviews sind im Code umgesetzt; offen geblieben sind die Eindeutigkeit der Satznamen (4.1) und der Allsatz zu 3.3 (4.2).

## Gesamturteil

Noch nicht fertig: Der Auszahlungstag übergeht § 54 Abs 1 HGG 2001, die beiden Fristen über das Frühjahr 2020 geben ein sicheres `nein`, das
Zivildienstgeld für einen vollen Monat ist über die Tagesfunktion falsch, und die Rangfolge übergeht „bleibt dies bis zum Erlöschen“.

**Funde: Klasse 1: 3, Klasse 2: 4, Klasse 3: 2, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `ZDG/Bezuege.lean`, `auszahlungSpaetestens` und das Beispiel dazu | § 32 Abs 2 Satz 2: „§ 54 Abs. 1 bis 5 HGG 2001 ist anzuwenden.“ § 54 Abs 1 Satz 1: Fällt der Auszahlungstag auf Samstag, Sonntag oder Feiertag, ist am unmittelbar vorangehenden Werktag auszuzahlen. Die Funktion gibt immer den Monatsersten: Dezember 2026 ergibt 1. 1. 2027 (Feiertag, richtig 31. 12. 2026), August 2024 ergibt den Sonntag, 1. 9. 2024 (richtig 30. 8.), Oktober 2026 den Sonntag, 1. 11. 2026 (richtig 30. 10.). | Den Tag auf den vorangehenden Werktag zurückschieben (Samstag, Sonntag, gesetzlicher Feiertag); § 54 im Kopf zitieren; Beispiele anpassen. Wer den Satz ‚Dies gilt nicht für … unbar‘ auch auf Satz 1 bezieht, muss beide Tage als Lesarten führen. |
| 1.2 | `ZDG/Bezuege.lean`, `anspruchRechtzeitig`; `ZDG/Pflichten.lean`, `beschwerdeRechtzeitig` | Die Hemmung bzw. Nichteinrechnung vom 22. 3. bis 30. 4. 2020 fehlt. Dienstende 30. 9. 2019, geltend 15. 4. 2020: `nein` (Fristende 30. 3. 2020); nach § 2 1. COVID-19-JuBG läge das Ende im Mai. Kenntnis 1. 4. 2019, Beschwerde 15. 4. 2020: `some .nein`. Ob JuBG (Klage bei Gericht) oder § 2 COVID-19-VwBG (verfahrenseinleitender Antrag) auf diese Fristen passt, ist offen, ein sicheres `nein` also nicht. | Berührt die Frist den Zeitraum, bis zum verlängerten Ende `offen`, danach wie bisher (Tage wie `AHG.Haftung.covidTage`, Muster `Grundlagen.GrundverkehrFrist`), für die Jahres- und die Zweijahresgrenze; je ein Beispiel. |
| 1.3 | `ZDG/Bezuege.lean`, `zivildienstgeldAnteil` | § 28 Abs 5 gibt die Dreißigstel nur für „Bruchteile eines Monats“. Die Funktion kennt die Monatslänge nicht: ein voller Februar (`74000 28 0`) ergibt 690,67 Euro statt 740, ein voller Jänner (`74000 31 0`) 764,67 Euro. | Parameter `monatsLaenge`; ist der ganze Monat geleistet und nichts ausgenommen, der Monatsbetrag (sonst Dreißigstel, höchstens der Monatsbetrag); Beispiele Februar und Jänner. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `ZDG/Vertretung.lean`, `rangfolge`; `frage_wahl` | § 37d Abs 1: Wer Vertrauensperson ist, „bleibt dies bis zum Erlöschen nach Abs. 3“. Die Funktion bestimmt die Ältesten aus der heutigen Liste: Kommt später ein älterer Zivildienstleistender dazu, verdrängt er im Modell die amtierende Person. Ebenso gibt sie `none`, sobald die Zahl unter fünf sinkt, obwohl Abs 3 das nicht als Erlöschensgrund nennt. | Als erstmalige Bestellung (ohne Amtsinhaber) benennen und so in Docstring, Kopf und Frage sagen, oder Eingabe `amtierend`, die bleibt; Folge des Sinkens unter fünf als offen ausweisen. |
| 2.2 | `ZDG/Bezuege.lean`, `familienunterhaltAnspruch`, `entschaedigungAnspruch` | § 34 Abs 1 und § 34b Abs 1 geben den Anspruch nur, „wie er einem Wehrpflichtigen“ nach dem HGG 2001 zusteht (dort weitere Voraussetzungen: Angehörige, Wohnkosten, Einkommen). `some true` sagt ohne sie ‚Anspruch‘; `familienunterhaltAnspruch .ordentlich = some true` auch für jemanden ohne Angehörige. | Ergebnis `Wertung`: außerhalb der Dienstart `nein`, sonst `offen`; oder in Namen und Docstring ‚dem Grunde nach (Dienstart)‘ und die HGG-Voraussetzungen als nicht geprüft nennen. |
| 2.3 | `ZDG/Bezuege.lean`, `ersatzAbgegolten` | „Der Ersatz gilt … als abgegolten“ steht in § 31 Abs 1 und betrifft die Reisen des Abs 1. Für `.vertrauensperson` (Abs 8: Fahrtkostenvergütung und Reisezulage) ergibt `true false .vertrauensperson` ein sicheres `some true`; die Netzkarte deckt jedenfalls keine Tages- und Nächtigungsgebühr. | Für `.vertrauensperson` `none`; Beispiel. |
| 2.4 | `ZDG/Vertretung.lean`, `reiseZulaessig` | § 37c Abs 4 erlaubt die Reise nur „zum Ort seines funktionsbedingt notwendigen Einschreitens (Abs. 1, 2 und 6)“. Die dritte Voraussetzung fehlt; zwei erfüllte ergeben `ja`. | Dritte Eingabe `funktionsbedingtNotwendig : Wertung`. |

## Klasse 3: Fehlende Prüfung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `ZDG/Vertretung.lean`, `zuteilungZulaessig`, `reiseZulaessig`; `ZDG/Bezuege.lean`, `aushilfeMoeglich`, `auszahlungBis` | Keine Stichtage, obwohl die übrigen fallbezogenen Funktionen welche haben. Der Kopf von `Vertretung` nennt § 37c Abs 2 und 4 ‚in der Fassung seit 1. September 2025‘. | Stichtag ergänzen oder die Ausnahme im Kopf nennen. |
| 3.2 | `ZDG/Bezuege.lean` | Kein Satz und kein Beispiel zum Ende der Frist des § 31 Abs 4 an einem Monatsende (Beginn 31. 1. oder 1. 3.) und zu `ersatzAbgegolten` für `.vertrauensperson`. | Beispiele ergänzen. |

## Klasse 4: Text

| Nr. | Stelle | Fund |
|---|---|---|
| 4.1 | `frage_guter_glaube`, `frage_wahl` | Beide Satznamen gibt es auch in `Fragen/Heeresgebuehren.lean` bzw. `Fragen/MtdBerufsausuebung.lean` (eigene Namensräume); `AGENTS.md` verlangt eindeutige Namen. Umbenennen in `frage_zdg_…`. |
| 4.2 | Befund ‚Nach zwei Jahren hilft auch späte Kenntnis nicht‘ (`beschwerde_zwei_jahre`) | Allaussage, der Satz prüft Einzelwerte: ‚zum Beispiel‘ ergänzen. |
| 4.3 | `frage_wahl`, Docstring | ‚die nächstälteste vertritt sie‘ gilt bis 19; ab 20 sind es zwei Stellvertreter (§ 37b Abs 1). ‚ordentlicher Zivildienst‘ fehlt. |
| 4.4 | `anteilsBetrag`, Docstring | ‚das Gesetz nennt hier keine Rundung‘: § 32 Abs 2 verweist auf § 54 Abs 3 HGG 2001 (nötigenfalls kaufmännisch auf ganze Cent). |

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | `auszahlungSpaetestens` zieht nach § 54 Abs 1 HGG 2001 auf den vorangehenden Werktag vor; weil Satz 3 (unbar) zwei Lesarten hat, nennt es beide Tage. |
| 1.2 | `anspruchRechtzeitig` und `beschwerdeRechtzeitig` bleiben bis zum um das Frühjahr 2020 verlängerten Ende `offen`; Beispiele ergänzt. |
| 1.3 | `zivildienstgeldAnteil` nimmt die Monatslänge: voller Monat ist der Monatsbetrag, sonst Dreißigstel, gedeckelt. |
| 2.1 | `rangfolge` als erstmalige Bestellung benannt, Fortbestand unter Nicht modelliert, Frage angepasst. |
| 2.2 | `familienunterhaltAnspruch` und `entschaedigungAnspruch` geben `offen` statt ja, wo nur die Dienstart feststeht. |
| 2.3 | `ersatzAbgegolten` gibt für die Vertrauensperson `none`. |
| 2.4 | `reiseZulaessig` verlangt auch das funktionsbedingt notwendige Einschreiten. |
| 3.1 | Stichtag bei `zuteilungZulaessig`, `reiseZulaessig`, `aushilfeMoeglich`, `auszahlungBis`. |
| 3.2 | Beispiele für den Beginn am Monatsende und die Vertrauensperson ergänzt. |
| 4.1 | Fragen in `frage_zdg_guter_glaube` und `frage_zdg_wahl` umbenannt. |
| 4.2, 4.3 | Befund als Beispiel gekennzeichnet, Frage zur Vertretung ergänzt. |
| 4.4 | Docstring berichtigt, `auszahlungsBetrag` rundet nach § 54 Abs 3 HGG 2001. |

Nachprüfung der Korrekturen (dritter Agent): Fristenden am 21. März 2020 bei `anspruchRechtzeitig` und `beschwerdeRechtzeitig` nachgebessert.
