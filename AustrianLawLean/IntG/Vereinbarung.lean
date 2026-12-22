import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NAG.Titel
import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Integrationsvereinbarung: Module 1 und 2, Frist, Ausnahmen, Nachweise und Kostenbeteiligung (§§ 7 bis 12, 14 IntG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Integrationsgesetz (IntG, BGBl. I Nr. 68/2017,
Gesetzesnummer 20009891): § 7 (`NOR40244538`), § 9 (`NOR40223172`), § 10 (`NOR40214333`), § 11 (`NOR40244540`),
§ 12 (`NOR40244541`), § 14 (`NOR40244542`), § 27 (`NOR40214346`). ABGB § 21 (`NOR40192976`). Übergang: NAG § 81
(`NOR40278009`, Fassung vom 22. Dezember 2026). Alle Zitate im RIS gelesen.

Zitate:
* **§ 7 Abs 2 IntG:** „Die Integrationsvereinbarung besteht aus zwei aufeinander aufbauenden Modulen: 1. das Modul 1 dient dem
  Erwerb von Kenntnissen der deutschen Sprache zur vertieften elementaren Sprachverwendung auf dem Sprachniveau A2 […] und der
  Vermittlung der grundlegenden Werte der Rechts- und Gesellschaftsordnung; 2. das Modul 2 dient dem Erwerb von Kenntnissen der
  deutschen Sprache zur selbständigen Sprachverwendung auf dem Sprachniveau B1 […] und der vertieften Vermittlung der
  grundlegenden Werte der Rechts- und Gesellschaftsordnung.“
* **§ 9 Abs 1 IntG:** „Drittstaatsangehörige (§ 2 Abs. 1 Z 6 NAG) sind mit erstmaliger Erteilung eines Aufenthaltstitels gemäß
  § 8 Abs. 1 Z 1, 2, 4, 5, 6, 8, 9 oder 10 NAG zur Erfüllung des Moduls 1 der Integrationsvereinbarung verpflichtet.“
* **§ 9 Abs 2 IntG:** „Der Erfüllungspflicht gemäß Abs. 1 haben Drittstaatsangehörige binnen zwei Jahren ab erstmaliger Erteilung
  des Aufenthaltstitels gemäß § 8 Abs. 1 Z 1, 2, 4, 5, 6, 8, 9 oder 10 NAG nachzukommen. Unter Bedachtnahme auf die persönlichen
  Lebensumstände des Drittstaatsangehörigen kann der Zeitraum der Erfüllungspflicht auf Antrag mit Bescheid verlängert werden.
  Diese Verlängerung darf die Dauer von jeweils zwölf Monaten nicht überschreiten; sie hemmt den Lauf der Fristen nach § 14.“
* **§ 9 Abs 2a IntG:** „Fällt das Ende der Erfüllungspflicht gemäß Abs. 1 in die Zeit von 22. März 2020 bis 30. Juni 2020,
  verlängert sich der Zeitraum der Erfüllungspflicht nach Abs. 2 bis zum 31. Oktober 2020; diese Verlängerung hemmt den Lauf
  der Fristen nach § 14.“
* **§ 9 Abs 3 IntG:** „Für die Dauer von fünf Jahren ab Ablauf der Gültigkeit des zuletzt erteilten Aufenthaltstitels gemäß § 8
  Abs. 1 Z 1, 2, 4, 5, 6, 8, 9 oder 10 NAG werden bereits konsumierte Zeiten der Erfüllungspflicht auf den Zeitraum der
  Erfüllungspflicht gemäß Abs. 2 angerechnet.“
* **§ 9 Abs 4 IntG:** „Das Modul 1 der Integrationsvereinbarung ist erfüllt, wenn der Drittstaatsangehörige 1. einen Nachweis des
  Österreichischen Integrationsfonds über die erfolgreiche Absolvierung der Integrationsprüfung gemäß § 11 vorlegt, […] 3. über
  einen Schulabschluss verfügt, der der allgemeinen Universitätsreife im Sinne des § 64 Abs. 1 Universitätsgesetz 2002 […] oder
  einem Abschluss einer berufsbildenden mittleren Schule entspricht, 4. einen Aufenthaltstitel „Rot-Weiß-Rot – Karte“ gemäß
  § 41 Abs. 1 oder 2 NAG besitzt oder 5. als Inhaber eines Aufenthaltstitels „Niederlassungsbewilligung – Künstler“ gemäß § 43a NAG
  eine künstlerische Tätigkeit in einer der unter § 2 Abs. 1 Z 1 bis 3 Kunstförderungsgesetz […] genannten Kunstsparte ausübt;
  bei Zweifeln über das Vorliegen einer solchen Tätigkeit ist eine diesbezügliche Stellungnahme des zuständigen Bundesministers
  einzuholen. Die Erfüllung des Moduls 2 (§ 10) beinhaltet das Modul 1.“
* **§ 9 Abs 5 IntG:** „Ausgenommen von der Erfüllungspflicht gemäß Abs. 1 sind Drittstaatsangehörige, 1. die zum Ende des Zeitraums
  der Erfüllungspflicht (Abs. 2) unmündig sein werden; 2. denen auf Grund ihres physischen oder psychischen Gesundheitszustands
  die Erfüllung nicht zugemutet werden kann; der Drittstaatsangehörige hat dies durch ein amtsärztliches Gutachten nachzuweisen;
  3. wenn sie schriftlich erklären, dass ihr Aufenthalt die Dauer von 24 Monaten innerhalb von drei Jahren nicht überschreiten
  soll; […]“
* **§ 9 Abs 6 und 7 IntG:** „(6) Die Behörde kann von Amts wegen mit Bescheid feststellen, dass der Drittstaatsangehörige trotz
  Vorliegen eines Nachweises gemäß Abs. 4 Z 1 das Modul 1 der Integrationsvereinbarung mangels erforderlicher Kenntnisse gemäß
  § 7 Abs. 2 Z 1 nicht erfüllt hat. (7) Der Nachweis über die Erfüllung des Moduls 1 gemäß Abs. 4 Z 1 oder Abs. 4 iVm. § 10 Abs. 2
  Z 1 darf zum Zeitpunkt der Vorlage im Rahmen eines Verlängerungsverfahrens (§ 24 NAG) nicht älter als zwei Jahre sein.“
* **§ 10 Abs 1 IntG:** „Drittstaatsangehörige (§ 2 Abs. 1 Z 6 NAG) müssen mit der Stellung eines Antrags auf Erteilung eines
  Aufenthaltstitels gemäß § 45 NAG das Modul 2 der Integrationsvereinbarung erfüllt haben.“
* **§ 10 Abs 2 IntG:** „Das Modul 2 der Integrationsvereinbarung ist erfüllt, wenn der Drittstaatsangehörige 1. einen Nachweis des
  Österreichischen Integrationsfonds über die erfolgreiche Absolvierung der Integrationsprüfung gemäß § 12 vorlegt, […]
  3. minderjährig ist und im Rahmen der allgemeinen Schulpflicht eine Primarschule (§ 3 Abs. 3 Schulorganisationsgesetz […])
  besucht oder im vorangegangenen Semester besucht hat, 4. minderjährig ist und im Rahmen der allgemeinen Schulpflicht eine
  Sekundarschule (§ 3 Abs. 4 SchOG) besucht und die positive Beurteilung im Unterrichtsgegenstand „Deutsch“ durch das zuletzt
  ausgestellte Jahreszeugnis oder die zuletzt ausgestellte Schulnachricht nachweist, 5. einen mindestens fünfjährigen Besuch einer
  Pflichtschule in Österreich nachweist und das Unterrichtsfach „Deutsch“ positiv abgeschlossen hat oder das Unterrichtsfach
  „Deutsch“ auf dem Niveau der 9. Schulstufe positiv abgeschlossen hat oder eine positive Beurteilung im Prüfungsgebiet „Deutsch –
  Kommunikation und Gesellschaft“ im Rahmen der Pflichtschulabschluss-Prüfung gemäß Pflichtschulabschluss-Prüfungs-Gesetz […]
  nachweist, 6. einen positiven Abschluss im Unterrichtsfach „Deutsch“ nach zumindest vierjährigem Unterricht in der deutschen
  Sprache an einer ausländischen Sekundarschule nachweist, 7. über eine Lehrabschlussprüfung gemäß dem Berufsausbildungsgesetz […]
  oder eine Facharbeiterprüfung gemäß den Land- und forstwirtschaftlichen Berufsausbildungsgesetzen der Länder verfügt oder
  8. mindestens zwei Jahre an einer postsekundären Bildungseinrichtung inskribiert war, ein Studienfach mit Unterrichtssprache
  Deutsch belegt hat und in diesem einen entsprechenden Studienerfolg im Umfang von mindestens 32 ECTS-Anrechnungspunkten
  (16 Semesterstunden) nachweist bzw. über einen entsprechenden postsekundären Studienabschluss verfügt.“
* **§ 10 Abs 4 IntG:** „Die Behörde kann von Amts wegen mit Bescheid feststellen, dass der Drittstaatsangehörige trotz Vorliegen eines Nachweises gemäß
  Abs. 2 Z 1 das Modul 2 der Integrationsvereinbarung mangels erforderlicher Kenntnisse gemäß § 7 Abs. 2 Z 2 nicht erfüllt hat.“
* **§ 10 Abs 3 IntG:** „Abs. 1 gilt nicht für Drittstaatsangehörige, 1. die zum Zeitpunkt der Antragstellung minderjährig sind und
  noch nicht der allgemeinen Schulpflicht unterliegen; 2. denen auf Grund ihres physisch oder psychisch dauerhaft schlechten
  Gesundheitszustands die Erfüllung nicht zugemutet werden kann; der Drittstaatsangehörige hat dies durch ein amtsärztliches
  Gutachten nachzuweisen.“
* **§ 11 Abs 2 IntG (§ 12 Abs 2 gleichlautend für Modul 2):** „Die Prüfung umfasst Sprach- und Werteinhalte. […] Der Prüfungserfolg
  ist mit „Bestanden“ oder „Nicht bestanden“ zu beurteilen. Zur erfolgreichen Absolvierung der Prüfung muss sowohl das Wissen über
  Sprach- sowie über Werteinhalte nachgewiesen werden. Wiederholungen von nicht bestandenen Prüfungen sind zulässig. Die
  Wiederholung von einzelnen Prüfungsinhalten ist nicht zulässig.“
* **§ 14 Abs 1 und 2 IntG:** „(1) Familienangehörigen nach § 47 Abs. 2 NAG und Familienangehörigen von rechtmäßig niedergelassenen
  Drittstaatsangehörigen in den Fällen des § 46 Abs. 1, 3 und 4 NAG ersetzt der Bund unter den Voraussetzungen des Abs. 2 50 v.H.
  der Kosten eines Integrationskurses gemäß § 13. (2) Eine Kostenbeteiligung des Bundes gemäß Abs. 1 setzt voraus, dass der
  Familienangehörige 1. an mindestens 75 v.H. der Kurseinheiten teilgenommen und 2. die Integrationsprüfung zur Erfüllung des
  Moduls 1 spätestens binnen 18 Monaten, nachdem er erfüllungspflichtig geworden ist, erfolgreich mit einem Nachweis gemäß § 9
  Abs. 4 Z 1 abgeschlossen hat.“ Abs 3: Der Höchstsatz, den der Bund ersetzt, wird durch Verordnung festgelegt.
* **§ 21 Abs 2 ABGB:** „Minderjährige sind Personen, die das achtzehnte Lebensjahr noch nicht vollendet haben; haben sie das
  vierzehnte Lebensjahr noch nicht vollendet, so sind sie unmündig.“

* **§ 81 Abs 36 NAG:** „Das Modul 1 der Integrationsvereinbarung gemäß § 9 IntG gilt als erfüllt, wenn Drittstaatsangehörige das Modul 1 der Integrationsvereinbarung gemäß § 14a in der Fassung vor dem Bundesgesetz BGBl. I Nr. 68/2017 vor dem Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 68/2017 erfüllt haben oder von der Erfüllung ausgenommen waren.“
* **§ 81 Abs 38 NAG:** „Eine Erfüllung des Moduls 1 der Integrationsvereinbarung gemäß Abs. 37 gilt als Erfüllung des Moduls 1 der Integrationsvereinbarung gemäß § 9 Abs. 4 IntG. Eine Nichterfüllung des Moduls 1 der Integrationsvereinbarung gemäß Abs. 37 gilt als Nichterfüllung des Moduls 1 der Integrationsvereinbarung gemäß § 9 IntG.“ (Abs 37: Wer am Stichtag des Inkrafttretens zum Modul 1 alt verpflichtet war und es noch nicht erfüllt hatte, erfüllt es 36 Monate lang noch nach den alten Bedingungen.)
* **§ 81 Abs 43 NAG (Auszug):** „[…] sind mit erstmaliger Verlängerung der nunmehr als Niederlassungsbewilligung weitergeltenden Aufenthaltsbewilligung zur Erfüllung des Moduls 1 der Integrationsvereinbarung verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 beim VwGH (`ris.py judikatur "IntG §9"` und `"IntG §10"`, mit `--text`; die Rechtssätze im RIS gelesen):

* **VwGH Ra 2026/01/0063** (6. 8. 2026, Stammrechtssatz Ra 2020/01/0375), `ECLI:AT:VWGH:2026:RA2026010063.L01`: »Nach dem Wortlaut des § 9 Abs. 2 zweiter Satz IntG kann (unter Bedachtnahme auf die persönlichen Lebensumstände des Drittstaatsangehörigen) der Zeitraum der Erfüllungspflicht „auf Antrag mit Bescheid“ verlängert werden. Für eine „konkludente Verlängerung“ (gemeint: ohne Bescheid) besteht nach diesem eindeutigen Wortlaut kein Raum.«
  Und (Stammrechtssatz Ro 2018/09/0005, Norm auch AVG § 33 Abs 4) `ECLI:AT:VWGH:2026:RA2026010063.L02`: »Eine einmal abgelaufene Frist kann rechtens nicht verlängert werden (vgl. VwGH 10.10.2014, 2013/02/0182).«
  Im Modell: `Verlaengerung.wirksameMonate` (nur mit Bescheid, nur vor Ablauf), `ohne_bescheid_keine_wirkung`,
  `nach_ablauf_keine_wirkung`.
* **VwGH Ra 2020/21/0185** (16. 8. 2022) und gleichlautend **Ra 2024/22/0102** (4. 11. 2024, `ECLI:AT:VWGH:2024:RA2024220102.L01`): Seit 1. Oktober 2017
  `ECLI:AT:VWGH:2022:RA2020210185.L04`: Die Module können »nicht mehr nur durch Vorlage eines allgemein anerkannten Nachweises über ausreichende Deutschkenntnisse in einem bestimmten Umfang erfüllt werden«; stattdessen sieht
  § 9 Abs 4 Z 1 bzw. § 10 Abs 2 Z 1 die Vorlage eines Nachweises des ÖIF über die erfolgreiche Integrationsprüfung vor.
  `ECLI:AT:VWGH:2022:RA2020210185.L04`: Die Prüfung umfasst »sowohl Sprach- als auch Werteinhalte«. Im Modell: `Pruefung.bestanden`, `sprachzertifikat_allein_besteht_nicht`.
* **VwGH Ra 2021/21/0252** (30. 11. 2023, `ECLI:AT:VWGH:2023:RA2021210252.L01`): Das Modul 1 ist nach § 9 Abs 4 Z 3 auch dann erfüllt, wenn
  der Fremde einen Schulabschluss hat, welcher der allgemeinen Universitätsreife oder einem Abschluss einer berufsbildenden mittleren
  Schule entspricht; das Verwaltungsgericht muss dazu konkrete Feststellungen treffen. Im Modell: `Modul1Nachweis.schulabschluss`
  ist eine Wertung (Rechtsfrage „entspricht“), nie ein stilles Ja.
* **VwGH Ra 2020/19/0447** (18. 1. 2022, `ECLI:AT:VWGH:2022:RA2020190447.L02`) und **Ra 2023/22/0145** (20. 2. 2024,
  `ECLI:AT:VWGH:2024:RA2023220145.L01`): Die Pflichtschulabschluss-Prüfung mit positiver Beurteilung im Prüfungsgebiet „Deutsch –
  Kommunikation und Gesellschaft“ trägt § 10 Abs 2 Z 5, und die Erfüllung des Moduls 2 beinhaltet nach § 9 Abs 4 letzter Satz das
  Modul 1. Im Modell: `pflichtschulabschluss_traegt_modul2_und_modul1`.
* **VwGH Ra 2020/22/0027** (26. 2. 2021), zu § 9 Abs 5 Z 2:
  `ECLI:AT:VWGH:2021:RA2020220027.L01`: verlangt sei »(ebenso wie die vergleichbare Regelung […] in § 21a Abs. 4 Z 2 NAG 2005, aber anders als § 10 Abs. 3 Z 2 IntG 2017) keinen dauerhaft schlechten Gesundheitszustand«.
  `ECLI:AT:VWGH:2021:RA2020220027.L01`: Die Anforderungen an die Ausnahmetatbestände seien »deutlich voneinander abzugrenzen«. Im Modell:
  `Gesundheit.modul1` ohne, `Gesundheit.modul2` mit Dauerhaftigkeit (`modul2_ausnahme_impliziert_modul1_ausnahme`, `modul1_ausnahme_nicht_umgekehrt`).
* **VwGH Ra 2024/22/0124** (21. 10. 2025) und **Ra 2019/22/0046** (9. 11. 2022, `ECLI:AT:VWGH:2022:RA2019220046.L02`), zu § 10 Abs 3 Z 2:
  `ECLI:AT:VWGH:2025:RA2024220124.L01`: Die Unzumutbarkeit ist »auf Basis eines entsprechenden amtsärztlichen Gutachtens« zu beurteilen; nach diesem Rechtssatz und
  `.L02` trifft den Drittstaatsangehörigen die Beweislast, und er hat das Gutachten selbst einzuholen und vorzulegen.
  Im Modell: `ohne_gutachten_keine_ausnahme` (für § 10 Abs 3 Z 2 so entschieden; für § 9 Abs 5 Z 2 mit gleichem Wortlaut „Anwendung“,
  kein eigener Rechtssatz).
* **VwGH Ro 2021/01/0001** (26. 1. 2023, `ECLI:AT:VWGH:2023:RO2021010001.J01`): Die Aufzählung in § 10 Abs 2 ist taxativ („ist erfüllt,
  wenn“). Im Modell: `modul2Erfuellt` kennt genau die Wege der Z 1 und 3 bis 8.

Zu § 14 (Kostenbeteiligung) und zu §§ 7, 11, 12: `ris.py judikatur "IntG §14" --gericht Vwgh` und `--gericht Justiz` ergaben je 0 Treffer
(13. 12. 2026); zu § 11 und § 12 findet sich Rechtsprechung nur in den oben genannten Rechtssätzen zu § 9 und § 10. Die Strafbestimmung
des § 23 (Dauerdelikt, Verjährung) steht in `IntG.Strafen`.

## Befunde

* **Ein Sprachzertifikat reicht nicht:** Wer die Prüfung nur in Sprache besteht, hat die Integrationsprüfung nicht bestanden
  (`sprachzertifikat_allein_besteht_nicht`, ausgewiesen); ohne ÖIF-Nachweis und ohne einen der anderen Wege ist das Modul 1 nicht erfüllt
  (`modul1_ohne_nachweis_nicht_erfuellt`).
* **Frist:** Zwei Jahre ab erstmaliger Erteilung (24 Monate). Zwei Punkte sind offen und als solche gerechnet: ob das Fristende an einem
  freien Tag auf den nächsten Werktag rückt, und ob ein Bescheid über mehr als zwölf Monate Verlängerung nur mit zwölf oder wie erlassen wirkt
  (`abgelaufen`, `frist_offen_dazwischen`). Ohne Bescheid oder nach Ablauf wirkt eine „Verlängerung“ nicht (`ohne_bescheid_keine_wirkung`,
  `nach_ablauf_keine_wirkung`).
* **Alte Erfüllung gilt weiter (`modul1_alt_erfuellt`):** Wer das Modul 1 nach § 14a NAG alt erfüllt hat oder davon
  ausgenommen war (§ 81 Abs 36 bis 38 NAG), dem rechnet das Modell das Modul 1 als erfüllt.
* **Modul 2 beinhaltet Modul 1:** Wer eine Möglichkeit des Moduls 2 erfüllt, erfüllt auch das Modul 1
  (`modul2_beinhaltet_modul1`); das gilt auch für die Pflichtschulabschluss-Prüfung mit positivem Deutsch
  (`pflichtschulabschluss_traegt_modul2_und_modul1`).
* **Gesundheit, zwei Maßstäbe:** Für Modul 1 genügt ein Gutachten über die Unzumutbarkeit, für Modul 2 muss der Gesundheitszustand
  zusätzlich dauerhaft schlecht sein: jede Ausnahme für Modul 2 ist auch eine für Modul 1, aber nicht umgekehrt
  (`modul2_ausnahme_impliziert_modul1_ausnahme`, `modul1_ausnahme_nicht_umgekehrt`); ohne Gutachten gibt es keine (`ohne_gutachten_keine_ausnahme`).
* **Verzug mit dem Modul 1** ist dreiwertig: Steht aus den Tatsachen fest, dass die Frist läuft, der Titel nicht erfasst ist oder das
  Modul erfüllt ist, ist die Antwort „nein“, auch wenn eine Wertung (Gesundheit, Schulabschluss) noch offen ist
  (`kein_verzug_vor_fristende`, `kein_verzug_ohne_pflichttitel`, `kein_verzug_mit_nachweis`); sonst hängt sie an den Wertungen (`verzug_beispiele`).
* **Schwellen beidseitig:** 5 Jahre Pflichtschule, 4 Jahre ausländische Sekundarschule mit Deutschunterricht, 2 Jahre Inskription
  und 32 ECTS (`modul2_schwellen`), 75 % der Kurseinheiten und 18 Monate (`kostenbeteiligung_grenzen`).
* **Kostenersatz:** Ohne Höchstsatz 50 % der Kosten, ganzzahlig in Cent abgerundet (Lesart), nie mehr als die Hälfte und nie weniger als die Hälfte
  minus einen halben Cent (`erstattung_halb`).

## Spannungen

Keine eigene festgestellt; der Unterschied der beiden Gesundheitsausnahmen (§ 9 Abs 5 Z 2 gegen § 10 Abs 3 Z 2) steht in der Rechtsprechung
selbst (Ra 2020/22/0027).

## Nicht modelliert

* Der Inhalt der Prüfungen und Kurse (Verordnung nach § 11 Abs 3 und § 12 Abs 3), die Beurteilung der Kenntnisse im Einzelnen und die
  Zertifizierung der Kursträger (§ 16b).
* § 81 Abs 43 NAG (Aufenthaltsbewilligungen, die nach Abs 42 Z 1, 2 und 4 bis 6 als Niederlassungstitel weitergelten): Die
  Pflicht beginnt erst mit der erstmaligen Verlängerung. Das Modell kennt nur `erstTitel` und `erteilung`: Wer als
  `erteilung` den Tag der ursprünglichen Aufenthaltsbewilligung eingibt, bekommt ein falsches Ergebnis; einzugeben ist der
  Titel und der Tag der ersten Verlängerung.
* § 81 Abs 37 NAG, soweit er nicht die Erfüllung betrifft (die Bedingungen der alten Fassung innerhalb der 36 Monate).
* Ob jemand „erstmals“ einen Titel erhalten hat und welcher Titel der erstmals erteilte war (Tatsache als `erstTitel`/`erteilung`); die
  Verschiebung eines Fristendes an einem freien Tag ist nicht entschieden: `fristEnde` ist das rechnerische Ende, und zwischen diesem und dem
  verschobenen Ende (§ 33 Abs 2 AVG) ist die Antwort `offen` (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Ob Art 5 EuFrÜb
  statt § 33 Abs 2 AVG gilt, wird nicht unterschieden (beide verschieben über Wochenenden gleich; Unterschiede nur am 24. Dezember und Karfreitag).
* § 9 Abs 1 zweiter Satz (die Pflicht „ist dem Drittstaatsangehörigen nachweislich zur Kenntnis zu bringen“): Der Text nennt an der Stelle keine
  Folge des Unterbleibens; nicht geprüft.
* § 28 Abs 3, 4 und 6 (Weitergeltung alter Zertifizierungen und der alten Regeln für die damals zertifizierten Einrichtungen). Die Nachweise des
  § 28 Abs 5 sind die Eingabe `altNachweis`; die in § 9 Abs 4 und § 10 Abs 2 aufgehobene Z 2 kommt sonst nicht vor.
* § 9 Abs 4 Z 4 verlangt die „Rot-Weiß-Rot – Karte“ „gemäß § 41 Abs. 1 oder 2 NAG“; das Modell setzt sie mit dem Titel der Z 1 des § 8 Abs 1 NAG gleich
  (`Titel.rwrKarte`) und unterscheidet nicht, nach welchem Absatz des § 41 NAG sie erteilt wurde (Lesart).
* Der Höchstsatz der Kostenbeteiligung (§ 14 Abs 3, Verordnung): als Parameter (Betrag in Cent, Lesart „Höchstsatz“ als Betragsgrenze).
* Die Rechtsfolgen der Nichterfüllung außerhalb des Verwaltungsstrafrechts (Versagung eines Titels nach NAG, Rückkehrentscheidung
  nach § 52 Abs 4 Z 5 FPG, wenn das Modul 1 aus ausschließlich von der Person zu vertretenden Gründen nicht rechtzeitig
  erfüllt wurde; Zusammenhang mit § 21a NAG).
* Das Verfahren der Verlängerung (Antrag, Persönliche Lebensumstände) und die Kosten der Prüfung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 9 bis 12, 14 Integrationsgesetz, VwGH Ra 2026/01/0063, Ra 2020/21/0185, Ra 2020/22/0027, Ra 2020/19/0447 | `frist_offen_dazwischen`, `verzug_beispiele`, `ohne_bescheid_keine_wirkung`, `modul2_beinhaltet_modul1`, `modul2_ausnahme_impliziert_modul1_ausnahme`, `kein_verzug_vor_fristende`, `kostenbeteiligung_grenzen`

namespace AustrianLawLean.IntG.Vereinbarung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.NAG.Titel (Titel)
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)

/-! ## Pflicht und Frist (§ 9 Abs 1 bis 3) -/

/-- § 9 Abs 1: Aufenthaltstitel, mit deren erstmaliger Erteilung die Pflicht zum Modul 1 beginnt: § 8 Abs 1 Z 1, 2, 4, 5, 6, 8, 9
    und 10 NAG (nicht: Blaue Karte EU, Daueraufenthalt, Forscher, Aufenthaltsbewilligung, Artikel 50 EUV). -/
def modul1Titel : Titel → Bool
  | .rwrKarte => true
  | .rwrKartePlus => true
  | .niederlassungsbewilligung => true
  | .nbAusgenommenErwerb => true
  | .nbAngehoeriger => true
  | .familienangehoeriger => true
  | .nbKuenstler => true
  | .nbSonderfaelle => true
  | _ => false

/-- § 9 Abs 2 Satz 1: „binnen zwei Jahren“, 24 Monate. -/
def grundfristMonate : Nat := 24

/-- § 9 Abs 2 Satz 3: „Diese Verlängerung darf die Dauer von jeweils zwölf Monaten nicht überschreiten.“ -/
def hoechstVerlaengerungMonate : Nat := 12

/-- Eine beantragte Verlängerung des Zeitraums der Erfüllungspflicht (§ 9 Abs 2 Satz 2 und 3). -/
structure Verlaengerung where
  /-- Die im Bescheid gewährten Monate. -/
  monate : Nat
  /-- Ein Bescheid ist ergangen („auf Antrag mit Bescheid“). -/
  bescheid : Bool
  /-- Der Bescheid ist vor Ablauf der Frist ergangen. -/
  vorAblauf : Bool

/-- § 9 Abs 2: Wirksame Monate einer Verlängerung nach der engen Lesart: Ein Bescheid über mehr als zwölf Monate wirkt nur mit zwölf Monaten
    (das Gesetz sagt nur, die Verlängerung „darf“ zwölf Monate nicht überschreiten; die andere Lesart ist `erlasseneMonate`, und zwischen beiden ist
    die Antwort `offen`, siehe `abgelaufen`). Ohne Bescheid (VwGH Ra 2026/01/0063, `…L01`) oder nach Ablauf der Frist (`…L02`) wirkt sie nicht. -/
def Verlaengerung.wirksameMonate (v : Verlaengerung) : Nat :=
  if v.bescheid && v.vorAblauf then min v.monate hoechstVerlaengerungMonate else 0

/-- Die andere Lesart: Der rechtzeitig erlassene Bescheid wirkt so, wie er lautet, auch über zwölf Monate. -/
def Verlaengerung.erlasseneMonate (v : Verlaengerung) : Nat :=
  if v.bescheid && v.vorAblauf then v.monate else 0

/-- § 9 Abs 2 Satz 1 bis 3 und Abs 3: Monate des Zeitraums der Erfüllungspflicht: 24 Monate, vermindert um die nach Abs 3
    angerechneten (bereits konsumierten) Monate, vermehrt um die wirksamen Verlängerungen. Lesart: Die Verlängerungen werden
    einfach addiert (jede höchstens zwölf Monate); die Anrechnung kann die Grundfrist nicht unter null drücken. -/
def fristMonate (angerechnet : Nat) (vs : List Verlaengerung) : Nat :=
  (grundfristMonate - angerechnet) + (vs.map Verlaengerung.wirksameMonate).sum

/-- § 9 Abs 2a: War das Ende der Erfüllungspflicht in der Zeit vom 22. 3. 2020 bis 30. 6. 2020 (beide Tage eingeschlossen), verlängert
    sich der Zeitraum bis zum 31. 10. 2020; sonst bleibt das Ende. Nur noch für Altfälle von Bedeutung. -/
def corona2aEnde (ende : Datum) : Datum :=
  if Datum.le ⟨2020, 3, 22⟩ ende && Datum.le ende ⟨2020, 6, 30⟩ then ⟨2020, 10, 31⟩ else ende

/-- § 9 Abs 2: Rechnerisch letzter Tag der Frist, gerechnet ab dem Tag der erstmaligen Erteilung (`erteilung`), enge Lesart der Verlängerungen.
    Lesart: „binnen zwei Jahren ab“ endet mit dem Tag, der durch seine Zahl dem Tag der Erteilung entspricht (Klemmregel für den 29. Februar,
    `Datum.plusMonate`). Die Verschiebung eines Endes an einem freien Tag rechnet `abgelaufen`. -/
def fristEnde (erteilung : Datum) (angerechnet : Nat) (vs : List Verlaengerung) : Datum :=
  corona2aEnde (Datum.plusMonate erteilung (fristMonate angerechnet vs))

/-- Das rechnerische Ende, wenn die Bescheide so wirken, wie sie lauten (`erlasseneMonate`). -/
def fristEndeErlassen (erteilung : Datum) (angerechnet : Nat) (vs : List Verlaengerung) : Datum :=
  corona2aEnde (Datum.plusMonate erteilung ((grundfristMonate - angerechnet) + (vs.map Verlaengerung.erlasseneMonate).sum))

/-- Ist die Frist am `stichtag` abgelaufen? `frueh` ist das Ende nach der engen, `spaet` nach der weiten Lesart. `nein` bis einschließlich `frueh`,
    `ja` nach dem auf den nächsten Werktag verschobenen `spaet` (§ 33 Abs 2 AVG), dazwischen `offen` (Verschiebung bzw. Länge der Verlängerung
    nicht entschieden). -/
def abgelaufen (frueh spaet stichtag : Datum) : Wertung :=
  nicht ((Ende.aus frueh.toTag (fristendeAvg33 spaet).toTag).rechtzeitig stichtag.toTag)

/-- § 9 Abs 3: Gilt die Anrechnung für einen neuen Titel? Nur „für die Dauer von fünf Jahren ab Ablauf der Gültigkeit des zuletzt
    erteilten Aufenthaltstitels“; Lesart: einschließlich des Tages, der fünf Jahre nach dem Ablauf liegt. Ob ein Ende an einem freien Tag
    weiterrückt, ist offen. -/
def anrechnungGilt (ablaufLetzterTitel neueErteilung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre ablaufLetzterTitel 5) neueErteilung

/-- § 9 Abs 7: Ist der Nachweis bei der Vorlage im Verlängerungsverfahren noch nicht „älter als zwei Jahre“? Lesart: Er darf
    genau zwei Jahre alt sein (Tag mit gleicher Zahl); ob ein Ende an einem freien Tag weiterrückt, ist offen. -/
def nachweisFrisch (ausgestellt vorlage : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre ausgestellt 2) vorlage

/-- **Enge Lesart, ausgewiesen (entfaltet die Definition, `min`):** Nach der engen Lesart wirken höchstens zwölf Monate. -/
theorem verlaengerung_hoechstens_zwoelf (v : Verlaengerung) : v.wirksameMonate ≤ 12 := by
  unfold Verlaengerung.wirksameMonate hoechstVerlaengerungMonate
  split <;> omega

/-- **Satz (ohne Bescheid keine Verlängerung, VwGH Ra 2026/01/0063 `…L01`):** Eine „konkludente Verlängerung“ hat keine Wirkung. -/
theorem ohne_bescheid_keine_wirkung (v : Verlaengerung) (h : v.bescheid = false) : v.wirksameMonate = 0 := by
  simp [Verlaengerung.wirksameMonate, h]

/-- **Satz (abgelaufene Frist, VwGH Ra 2026/01/0063 `…L02`):** Ein Bescheid, der erst nach Ablauf der Frist ergeht, verlängert sie nicht. -/
theorem nach_ablauf_keine_wirkung (v : Verlaengerung) (h : v.vorAblauf = false) : v.wirksameMonate = 0 := by
  simp [Verlaengerung.wirksameMonate, h]

/-- **Satz (Schranke der Frist in der engen Lesart, § 9 Abs 2 und 3):** Für jede Anrechnung und jede Liste von Verlängerungen ist die Frist nie länger als
    24 Monate plus zwölf Monate je Verlängerung. -/
theorem fristMonate_schranke (a : Nat) (vs : List Verlaengerung) :
    fristMonate a vs ≤ 24 + 12 * vs.length := by
  unfold fristMonate grundfristMonate
  induction vs with
  | nil => simp
  | cons v vs ih =>
    have := verlaengerung_hoechstens_zwoelf v
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- **Satz (Anrechnung verkürzt nur, § 9 Abs 3):** Je mehr Monate angerechnet werden, desto kürzer ist die Frist; die Anrechnung
    verlängert sie nie. -/
theorem anrechnung_verkuerzt (a b : Nat) (h : a ≤ b) (vs : List Verlaengerung) : fristMonate b vs ≤ fristMonate a vs := by
  unfold fristMonate grundfristMonate
  omega

/-- Beispiel: Titel erteilt am 15. 3. 2025, keine Verlängerung: Fristende Montag, 15. 3. 2027. An diesem Tag noch nicht abgelaufen, am
    16. 3. 2027 abgelaufen. -/
theorem frist_grenze_beidseitig :
    fristEnde ⟨2025, 3, 15⟩ 0 [] = ⟨2027, 3, 15⟩ ∧
    abgelaufen ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = .nein ∧
    abgelaufen ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ = .ja := by
  decide +kernel

/-- **Ende an einem freien Tag und lange Verlängerung:** Der 1. 3. 2026 ist ein Sonntag: am 1. 3. nicht abgelaufen, am Montag, 2. 3., offen, am
    3. 3. abgelaufen. Bei einem Bescheid über 18 Monate (Titel vom 15. 3. 2025) enden die Lesarten am 15. 3. 2028 und am 15. 9. 2028; dazwischen offen. -/
theorem frist_offen_dazwischen :
    abgelaufen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .nein ∧
    abgelaufen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    abgelaufen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ = .ja ∧
    fristEndeErlassen ⟨2025, 3, 15⟩ 0 [⟨18, true, true⟩] = ⟨2028, 9, 15⟩ ∧
    abgelaufen (fristEnde ⟨2025, 3, 15⟩ 0 [⟨18, true, true⟩]) (fristEndeErlassen ⟨2025, 3, 15⟩ 0 [⟨18, true, true⟩]) ⟨2028, 3, 16⟩ = .offen := by
  decide +kernel

/-- Beispiel: Eine Verlängerung um zwölf Monate mit Bescheid vor Ablauf: Fristende 15. 3. 2028; ein Bescheid über 18 Monate zählt
    in der engen Lesart nur mit zwölf; ein Bescheid nach Ablauf oder ohne Bescheid ändert nichts. Titel vom 29. 2. 2024: Ende am 28. 2. 2026
    (Klemmregel). -/
theorem frist_verlaengerung_beispiele :
    fristEnde ⟨2025, 3, 15⟩ 0 [⟨12, true, true⟩] = ⟨2028, 3, 15⟩ ∧
    fristEnde ⟨2025, 3, 15⟩ 0 [⟨18, true, true⟩] = ⟨2028, 3, 15⟩ ∧
    fristEnde ⟨2025, 3, 15⟩ 0 [⟨12, true, false⟩] = ⟨2027, 3, 15⟩ ∧
    fristEnde ⟨2025, 3, 15⟩ 0 [⟨12, false, true⟩] = ⟨2027, 3, 15⟩ ∧
    fristEnde ⟨2024, 2, 29⟩ 0 [] = ⟨2026, 2, 28⟩ := by
  decide

/-- Beispiel zu § 9 Abs 3: Wurden schon 10 Monate konsumiert, bleiben 14 Monate. Ablauf des letzten Titels am 1. 3. 2021: Ein
    neuer Titel am 1. 3. 2026 (Sonntag) liegt innerhalb der fünf Jahre, am 2. 3. 2026 ist es offen, am 3. 3. 2026 liegt er außerhalb. -/
theorem anrechnung_beispiele :
    fristMonate 10 [] = 14 ∧ fristMonate 30 [] = 0 ∧
    anrechnungGilt ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ anrechnungGilt ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    anrechnungGilt ⟨2021, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-- Beispiel zu § 9 Abs 2a (Altfall): Ein Fristende am 21. 3. 2020 oder am 1. 7. 2020 bleibt; am 22. 3. 2020, am 30. 6. 2020 und
    dazwischen verlängert es sich auf den 31. 10. 2020. -/
theorem corona_grenzen :
    corona2aEnde ⟨2020, 3, 21⟩ = ⟨2020, 3, 21⟩ ∧ corona2aEnde ⟨2020, 3, 22⟩ = ⟨2020, 10, 31⟩ ∧
    corona2aEnde ⟨2020, 5, 5⟩ = ⟨2020, 10, 31⟩ ∧ corona2aEnde ⟨2020, 6, 30⟩ = ⟨2020, 10, 31⟩ ∧
    corona2aEnde ⟨2020, 7, 1⟩ = ⟨2020, 7, 1⟩ := by
  decide

/-- Beispiel zu § 9 Abs 7: Ein am 1. 3. 2024 ausgestellter Nachweis darf am 1. 3. 2026 (Sonntag) noch vorgelegt werden, am 2. 3. 2026 ist es
    offen, am 3. 3. 2026 ist er zu alt. -/
theorem nachweis_alter_grenze :
    nachweisFrisch ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ nachweisFrisch ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩ = .offen ∧
    nachweisFrisch ⟨2024, 3, 1⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-! ## Integrationsprüfung (§ 11 Abs 2, § 12 Abs 2) -/

/-- Eine Integrationsprüfung des ÖIF (Modul 1 oder 2): Sprach- und Werteinhalt. -/
structure Pruefung where
  /-- Das Wissen über Spracheinhalte ist nachgewiesen. -/
  sprache : Bool
  /-- Das Wissen über Werteinhalte ist nachgewiesen. -/
  werte : Bool

/-- § 11 Abs 2 Satz 4 (§ 12 Abs 2 Satz 4): „Zur erfolgreichen Absolvierung der Prüfung muss sowohl das Wissen über Sprach- sowie
    über Werteinhalte nachgewiesen werden.“ Nur dann „Bestanden“. -/
def Pruefung.bestanden (p : Pruefung) : Bool := p.sprache && p.werte

/-- § 11 Abs 2 Satz 5 und 6 (§ 12 Abs 2): Ist eine Wiederholung zulässig? „Wiederholungen von nicht bestandenen Prüfungen sind
    zulässig. Die Wiederholung von einzelnen Prüfungsinhalten ist nicht zulässig.“ Eine bestandene Prüfung zu wiederholen
    regelt der Wortlaut nicht (`offen`, nicht „nein“). -/
def wiederholungZulaessig (bisher : Pruefung) (nurEinzelnerInhalt : Bool) : Wertung :=
  if nurEinzelnerInhalt then .nein else if bisher.bestanden then .offen else .ja

/-- **Satz (ausgewiesen; Sprachzertifikat allein genügt nicht, VwGH Ra 2020/21/0185 `…L04`, Ra 2024/22/0102 `…L01`):** Ohne Wissen über die Werte
    ist die Prüfung nicht bestanden, einerlei wie gut die Sprache ist. Die Umkehrung (bestanden heißt beides) steht in `bestanden_gdw`. -/
theorem sprachzertifikat_allein_besteht_nicht (p : Pruefung) (h : p.werte = false) : p.bestanden = false := by
  simp [Pruefung.bestanden, h]

/-- **Satz (bestanden heißt beides):** Bestanden gibt es genau mit Sprache und Werten. -/
theorem bestanden_gdw (p : Pruefung) : p.bestanden = true ↔ p.sprache = true ∧ p.werte = true := by
  simp [Pruefung.bestanden]

/-- Beispiele zu § 11 Abs 2: Wiederholung nach „nicht bestanden“ ja, eines einzelnen Inhalts nein, nach „bestanden“ offen. -/
theorem wiederholung_beispiele :
    wiederholungZulaessig ⟨true, false⟩ false = .ja ∧ wiederholungZulaessig ⟨true, false⟩ true = .nein ∧
    wiederholungZulaessig ⟨true, true⟩ false = .offen := by
  decide

/-! ## Erfüllung des Moduls 1 (§ 9 Abs 4 und 6) -/

/-- Tatsachen und Wertungen zur Erfüllung des Moduls 1 (§ 9 Abs 4). Alle Felder sind Pflichtfelder. -/
structure Modul1Nachweis where
  /-- Z 1: Der Nachweis des ÖIF über die erfolgreiche Integrationsprüfung (§ 11) liegt vor (`Pruefung.bestanden`). -/
  oeifNachweis : Bool
  /-- Abs 6: Die Behörde hat mit Bescheid festgestellt, dass das Modul trotz Nachweis mangels Kenntnissen nicht erfüllt ist. -/
  bescheidNichtErfuellt : Bool
  /-- Z 3: Der Schulabschluss „entspricht“ der allgemeinen Universitätsreife oder einer berufsbildenden mittleren Schule (Rechtsfrage,
      Wertung; VwGH Ra 2021/21/0252). -/
  schulabschluss : Wertung
  /-- Z 4 und 5: Der Aufenthaltstitel, den die Person besitzt. -/
  titel : Titel
  /-- Z 5: Die Person übt eine künstlerische Tätigkeit in einer Kunstsparte nach § 2 Abs 1 Z 1 bis 3 Kunstförderungsgesetz aus
      (bei Zweifeln Stellungnahme des Bundesministers: Wertung). -/
  kuenstlerSparte : Wertung
  /-- § 28 Abs 5: Ein Nachweis nach der früheren Z 2, ausgestellt im Zertifizierungszeitraum des Kursträgers („behalten ihre Gültigkeit“). -/
  altNachweis : Bool
  /-- Letzter Satz: Das Modul 2 ist erfüllt. -/
  modul2 : Wertung
  /-- § 81 Abs 36 bis 38 NAG: Modul 1 der Integrationsvereinbarung nach § 14a NAG alt erfüllt (auch nach Abs 37 binnen
      36 Monaten) oder davon ausgenommen (Abs 36). -/
  altNagErfuellt : Bool

/-- § 9 Abs 4: Ist das Modul 1 erfüllt? Z 1 (Nachweis, außer die Behörde hat nach Abs 6 das Gegenteil festgestellt), Z 3, Z 4
    („Rot-Weiß-Rot – Karte“, nicht die „Karte plus“), Z 5 (Künstler mit Tätigkeit), das erfüllte Modul 2 oder die
    Übergangsfälle des § 81 Abs 36 bis 38 NAG. Ein feststehendes
    „ja“ schlägt ein offenes Merkmal, ein feststehendes „nein“ aller Wege macht das Ergebnis „nein“, sonst „offen“. -/
def modul1Erfuellt (n : Modul1Nachweis) : Wertung :=
  oder (oder (ofBool ((n.oeifNachweis && !n.bescheidNichtErfuellt) || n.altNachweis || n.altNagErfuellt)) n.schulabschluss)
    (oder (ofBool (n.titel == .rwrKarte)) (oder (und (ofBool (n.titel == .nbKuenstler)) n.kuenstlerSparte) n.modul2))

/-- Muster: Eine Person ohne irgendeinen Nachweis (Niederlassungsbewilligung, alles verneint). -/
def nachweisKein : Modul1Nachweis :=
  { oeifNachweis := false, bescheidNichtErfuellt := false, schulabschluss := .nein, titel := .niederlassungsbewilligung,
    kuenstlerSparte := .nein, altNachweis := false, modul2 := .nein, altNagErfuellt := false }

/-- **Satz (kein Nachweis, kein Modul 1):** Ohne ÖIF-Nachweis, Schulabschluss, Karte, Künstlertätigkeit oder Modul 2 ist das Modul 1
    nicht erfüllt; jeder dieser Wege erfüllt es für sich (Beispiele). Auch ohne Altnachweis nach § 28 Abs 5. -/
theorem modul1_ohne_nachweis_nicht_erfuellt :
    modul1Erfuellt nachweisKein = .nein ∧
    modul1Erfuellt { nachweisKein with oeifNachweis := true } = .ja ∧
    modul1Erfuellt { nachweisKein with altNachweis := true } = .ja ∧
    modul1Erfuellt { nachweisKein with oeifNachweis := true, bescheidNichtErfuellt := true } = .nein ∧
    modul1Erfuellt { nachweisKein with schulabschluss := .ja } = .ja ∧
    modul1Erfuellt { nachweisKein with titel := .rwrKarte } = .ja ∧
    modul1Erfuellt { nachweisKein with titel := .rwrKartePlus } = .nein ∧
    modul1Erfuellt { nachweisKein with titel := .nbKuenstler } = .nein ∧
    modul1Erfuellt { nachweisKein with titel := .nbKuenstler, kuenstlerSparte := .ja } = .ja ∧
    modul1Erfuellt { nachweisKein with schulabschluss := .offen } = .offen := by
  decide

/-- **Satz (Übergang, § 81 Abs 36 bis 38 NAG):** Wer das Modul 1 nach dem alten § 14a NAG erfüllt hat oder davon
    ausgenommen war, hat das Modul 1, wie die übrigen Angaben auch lauten. -/
theorem modul1_alt_erfuellt (n : Modul1Nachweis) (h : n.altNagErfuellt = true) : modul1Erfuellt n = .ja := by
  unfold modul1Erfuellt
  rw [h]
  simp only [Bool.or_true, ofBool]
  cases n.schulabschluss <;> cases (ofBool (n.titel == .rwrKarte)) <;>
    cases (und (ofBool (n.titel == .nbKuenstler)) n.kuenstlerSparte) <;> cases n.modul2 <;> rfl

/-- **Satz (Modul 2 beinhaltet Modul 1, § 9 Abs 4 letzter Satz):** Ist das Modul 2 erfüllt, ist es auch das Modul 1, für jede
    Belegung der übrigen Felder (auch gegen einen Bescheid nach Abs 6, der nur den Nachweis nach Z 1 betrifft). -/
theorem modul2_beinhaltet_modul1 (n : Modul1Nachweis) (h : n.modul2 = .ja) : modul1Erfuellt n = .ja := by
  unfold modul1Erfuellt
  rw [h]
  cases (ofBool ((n.oeifNachweis && !n.bescheidNichtErfuellt) || n.altNachweis || n.altNagErfuellt)) <;> cases n.schulabschluss <;>
    cases (ofBool (n.titel == .rwrKarte)) <;> cases (und (ofBool (n.titel == .nbKuenstler)) n.kuenstlerSparte) <;>
    rfl

/-! ## Erfüllung des Moduls 2 (§ 10 Abs 2) -/

/-- Tatsachen zu den Möglichkeiten des Moduls 2 nach § 10 Abs 2 Z 3 bis 8 (Z 1 ist der ÖIF-Nachweis). Pflichtfelder. -/
structure Modul2Nachweis where
  /-- Z 1: Der Nachweis des ÖIF über die erfolgreiche Integrationsprüfung (§ 12) liegt vor. -/
  oeifNachweis : Bool
  /-- Abs 4: Die Behörde hat mit Bescheid festgestellt, dass das Modul 2 trotz Nachweis nach Z 1 mangels Kenntnissen nicht erfüllt ist. -/
  bescheidNichtErfuellt : Bool
  /-- Z 3: Besuch einer Primarschule im Rahmen der Schulpflicht, im laufenden oder im vorangegangenen Semester. -/
  primarschuleBesucht : Bool
  /-- Z 4: Besuch einer Sekundarschule im Rahmen der Schulpflicht und positive Beurteilung in „Deutsch“ im letzten Jahreszeugnis oder
      in der letzten Schulnachricht. -/
  sekundarschuleDeutschPositiv : Bool
  /-- Z 5: Jahre des Pflichtschulbesuchs in Österreich. -/
  pflichtschuljahreOesterreich : Nat
  /-- Z 5: Das Unterrichtsfach „Deutsch“ ist positiv abgeschlossen. -/
  deutschPositiv : Bool
  /-- Z 5: „Deutsch“ auf dem Niveau der 9. Schulstufe ist positiv abgeschlossen. -/
  deutschNeunteSchulstufe : Bool
  /-- Z 5: Positive Beurteilung im Prüfungsgebiet „Deutsch – Kommunikation und Gesellschaft“ der Pflichtschulabschluss-Prüfung. -/
  pflichtschulabschlussDeutsch : Bool
  /-- Z 6: Jahre des Unterrichts in deutscher Sprache an einer ausländischen Sekundarschule. -/
  auslandJahreDeutschsprachig : Nat
  /-- Z 6: Positiver Abschluss im Unterrichtsfach „Deutsch“ dort. -/
  auslandDeutschPositiv : Bool
  /-- Z 7: Lehrabschlussprüfung oder Facharbeiterprüfung. -/
  lehrabschluss : Bool
  /-- Z 8: Jahre der Inskription an einer postsekundären Bildungseinrichtung. -/
  postsekundaerJahre : Nat
  /-- Z 8: Ein Studienfach mit Unterrichtssprache Deutsch wurde belegt. -/
  studienfachDeutsch : Bool
  /-- Z 8: Studienerfolg in ECTS-Anrechnungspunkten in diesem Fach. -/
  ects : Nat
  /-- Z 8: Ein „entsprechender“ postsekundärer Studienabschluss liegt vor (Rechtsfrage, Wertung). -/
  postsekundaererAbschluss : Wertung
  /-- § 28 Abs 5: Ein Nachweis nach der früheren Z 2, ausgestellt im Zertifizierungszeitraum des Kursträgers. -/
  altNachweis : Bool

/-- § 10 Abs 2: Ist die Person am `stichtag` (Antrag) minderjährig (§ 21 Abs 2 ABGB: das 18. Lebensjahr nicht vollendet)? -/
def minderjaehrig (geburt stichtag : Datum) : Bool := !Datum.vollendetAmAnfang geburt stichtag 18

/-- § 10 Abs 2: Ist das Modul 2 erfüllt? Z 1, 3 bis 7 und die Alternative (zwei Jahre, deutsches Fach, 32 ECTS) der Z 8 sind
    Tatsachen; der „entsprechende“ Studienabschluss (Z 8) ist eine Wertung. Lesart zu Z 5: Das „und“ bindet nur die erste Alternative
    (fünf Jahre Pflichtschule *und* positives Deutsch), die beiden anderen Alternativen („oder“) stehen für sich. Die Aufzählung ist
    taxativ (VwGH Ro 2021/01/0001). Ein Bescheid nach Abs 4 nimmt nur dem Nachweis der Z 1 die Wirkung. -/
def modul2Erfuellt (n : Modul2Nachweis) (geburt stichtag : Datum) : Wertung :=
  let mj := minderjaehrig geburt stichtag
  let z5 := (5 ≤ n.pflichtschuljahreOesterreich && n.deutschPositiv) || n.deutschNeunteSchulstufe || n.pflichtschulabschlussDeutsch
  let z6 := 4 ≤ n.auslandJahreDeutschsprachig && n.auslandDeutschPositiv
  let z8 := 2 ≤ n.postsekundaerJahre && n.studienfachDeutsch && 32 ≤ n.ects
  oder (ofBool ((n.oeifNachweis && !n.bescheidNichtErfuellt) || (mj && n.primarschuleBesucht) || (mj && n.sekundarschuleDeutschPositiv) || z5 || z6 ||
      n.lehrabschluss || z8 || n.altNachweis)) n.postsekundaererAbschluss

/-- Muster: Eine Person ohne irgendeinen Weg zum Modul 2 (Erwachsene, alles verneint, Schwellen auf null). -/
def modul2Kein : Modul2Nachweis :=
  { oeifNachweis := false, bescheidNichtErfuellt := false, primarschuleBesucht := false, sekundarschuleDeutschPositiv := false,
    pflichtschuljahreOesterreich := 0, deutschPositiv := false, deutschNeunteSchulstufe := false,
    pflichtschulabschlussDeutsch := false, auslandJahreDeutschsprachig := 0, auslandDeutschPositiv := false,
    lehrabschluss := false, postsekundaerJahre := 0, studienfachDeutsch := false, ects := 0,
    postsekundaererAbschluss := .nein, altNachweis := false }

/-- **Satz (Schwellen des Moduls 2 beidseitig, § 10 Abs 2 Z 5, 6, 8):** Fünf Jahre Pflichtschule mit positivem Deutsch genügen, vier
    nicht; vier Jahre Deutschunterricht im Ausland mit positivem Abschluss genügen, drei nicht; zwei Jahre Inskription mit
    32 ECTS im deutschen Fach genügen, ein Jahr oder 31 ECTS nicht. Kinder mit Primarschulbesuch erfüllen Z 3 nur, solange sie minderjährig
    sind (am Tag vor dem 18. Geburtstag ja, am 18. Geburtstag nein). Mit Nachweis des ÖIF ja, mit einem Bescheid nach § 10 Abs 4 nein; ist der „entsprechende“ Studienabschluss offen und kein anderer Weg erfüllt, ist das Ergebnis offen. -/
theorem modul2_schwellen :
    let g : Datum := ⟨2000, 6, 1⟩
    let st : Datum := ⟨2026, 12, 13⟩
    modul2Erfuellt { modul2Kein with pflichtschuljahreOesterreich := 5, deutschPositiv := true } g st = .ja ∧
    modul2Erfuellt { modul2Kein with pflichtschuljahreOesterreich := 4, deutschPositiv := true } g st = .nein ∧
    modul2Erfuellt { modul2Kein with pflichtschuljahreOesterreich := 5 } g st = .nein ∧
    modul2Erfuellt { modul2Kein with auslandJahreDeutschsprachig := 4, auslandDeutschPositiv := true } g st = .ja ∧
    modul2Erfuellt { modul2Kein with auslandJahreDeutschsprachig := 3, auslandDeutschPositiv := true } g st = .nein ∧
    modul2Erfuellt { modul2Kein with postsekundaerJahre := 2, studienfachDeutsch := true, ects := 32 } g st = .ja ∧
    modul2Erfuellt { modul2Kein with postsekundaerJahre := 2, studienfachDeutsch := true, ects := 31 } g st = .nein ∧
    modul2Erfuellt { modul2Kein with postsekundaerJahre := 1, studienfachDeutsch := true, ects := 32 } g st = .nein ∧
    modul2Erfuellt { modul2Kein with primarschuleBesucht := true } ⟨2008, 6, 1⟩ ⟨2026, 5, 31⟩ = .ja ∧
    modul2Erfuellt { modul2Kein with primarschuleBesucht := true } ⟨2008, 6, 1⟩ ⟨2026, 6, 1⟩ = .nein ∧
    modul2Erfuellt { modul2Kein with oeifNachweis := true } g st = .ja ∧
    modul2Erfuellt { modul2Kein with oeifNachweis := true, bescheidNichtErfuellt := true } g st = .nein ∧
    modul2Erfuellt { modul2Kein with postsekundaererAbschluss := .offen } g st = .offen ∧
    modul2Erfuellt { modul2Kein with postsekundaerJahre := 1, studienfachDeutsch := true, ects := 32, postsekundaererAbschluss := .offen } g st = .offen := by
  decide

/-- **Lesart zu Z 5 sichtbar:** Wer nur „Deutsch“ auf dem Niveau der 9. Schulstufe positiv abgeschlossen hat, erfüllt im Modell das Modul 2.
    Bände das „und“ die fünf Pflichtschuljahre an alle drei Alternativen, wäre es bei null Jahren nicht erfüllt. Ein Nachweis nach § 28 Abs 5 genügt ebenfalls. -/
theorem z5_lesart_unterschied :
    modul2Erfuellt { modul2Kein with deutschNeunteSchulstufe := true } ⟨2000, 6, 1⟩ ⟨2026, 12, 13⟩ = .ja ∧
    decide (5 ≤ modul2Kein.pflichtschuljahreOesterreich) = false ∧
    modul2Erfuellt { modul2Kein with altNachweis := true } ⟨2000, 6, 1⟩ ⟨2026, 12, 13⟩ = .ja := by
  decide

/-- **Satz (Pflichtschulabschluss trägt Modul 2 und Modul 1, VwGH Ra 2020/19/0447 `…L02`, Ra 2023/22/0145 `…L01`):** Hat jemand die
    positive Beurteilung im Prüfungsgebiet „Deutsch – Kommunikation und Gesellschaft“ der Pflichtschulabschluss-Prüfung, ist das
    Modul 2 erfüllt, und damit (§ 9 Abs 4 letzter Satz) auch das Modul 1. -/
theorem pflichtschulabschluss_traegt_modul2_und_modul1 (n : Modul2Nachweis) (g st : Datum)
    (h : n.pflichtschulabschlussDeutsch = true) (m1 : Modul1Nachweis)
    (hm : m1.modul2 = modul2Erfuellt n g st) :
    modul2Erfuellt n g st = .ja ∧ modul1Erfuellt m1 = .ja := by
  have h2 : modul2Erfuellt n g st = .ja := by
    unfold modul2Erfuellt
    simp [h, ofBool, oder]
  exact ⟨h2, modul2_beinhaltet_modul1 m1 (hm.trans h2)⟩

/-! ## Ausnahmen (§ 9 Abs 5, § 10 Abs 3) -/

/-- Die Gesundheitsausnahme (§ 9 Abs 5 Z 2, § 10 Abs 3 Z 2). -/
structure Gesundheit where
  /-- Ein amtsärztliches Gutachten ist vorgelegt (der Drittstaatsangehörige „hat dies […] nachzuweisen“). -/
  gutachten : Bool
  /-- Die Erfüllung kann „nicht zugemutet werden“ (Wertung). -/
  unzumutbar : Wertung
  /-- Der Gesundheitszustand ist „dauerhaft“ schlecht (Wertung; nur für § 10 Abs 3 Z 2 verlangt). -/
  dauerhaft : Wertung

/-- § 9 Abs 5 Z 2 (Modul 1): Gutachten und Unzumutbarkeit; Dauerhaftigkeit wird nicht verlangt (VwGH Ra 2020/22/0027). -/
def Gesundheit.modul1 (g : Gesundheit) : Wertung := und (ofBool g.gutachten) g.unzumutbar

/-- § 10 Abs 3 Z 2 (Modul 2): Gutachten, Unzumutbarkeit *und* dauerhaft schlechter Gesundheitszustand. -/
def Gesundheit.modul2 (g : Gesundheit) : Wertung := und (ofBool g.gutachten) (und g.unzumutbar g.dauerhaft)

/-- **Satz (Gutachten nötig, VwGH Ra 2024/22/0124 `…L01`, `…L02`, Ra 2019/22/0046 `…L02`):** Ohne vorgelegtes amtsärztliches Gutachten
    gibt es keine Gesundheitsausnahme (`nein`), wie die Wertungen auch lauten. Die Rechtssätze betreffen § 10 Abs 3 Z 2 (`Gesundheit.modul2`); für
    § 9 Abs 5 Z 2 (`Gesundheit.modul1`) mit gleichem Wortlaut („hat dies durch ein amtsärztliches Gutachten nachzuweisen“) ist es eine Anwendung ohne eigenen Rechtssatz. -/
theorem ohne_gutachten_keine_ausnahme (g : Gesundheit) (h : g.gutachten = false) :
    g.modul1 = .nein ∧ g.modul2 = .nein := by
  simp [Gesundheit.modul1, Gesundheit.modul2, h, ofBool, und]

/-- **Satz (Modul 2 ist strenger, VwGH Ra 2020/22/0027):** Jede Gesundheitsausnahme für Modul 2 ist auch eine für Modul 1. -/
theorem modul2_ausnahme_impliziert_modul1_ausnahme (g : Gesundheit) (h : g.modul2 = .ja) : g.modul1 = .ja := by
  obtain ⟨gu, uz, da⟩ := g
  cases gu <;> cases uz <;> cases da <;> revert h <;> decide

/-- **Satz (nicht umgekehrt, VwGH Ra 2020/22/0027):** Ein Gutachten über Unzumutbarkeit ohne Dauerhaftigkeit befreit vom Modul 1, nicht
    vom Modul 2; ist die Dauerhaftigkeit offen, ist die Ausnahme für Modul 2 offen, nicht `ja`. -/
theorem modul1_ausnahme_nicht_umgekehrt :
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .nein } : Gesundheit).modul1 = .ja ∧
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .nein } : Gesundheit).modul2 = .nein ∧
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .offen } : Gesundheit).modul2 = .offen ∧
    ({ gutachten := true, unzumutbar := .ja, dauerhaft := .ja } : Gesundheit).modul2 = .ja := by
  decide

/-- § 10 Abs 3 Z 1: Gilt die Pflicht zum Modul 2 für die Person nicht, weil sie am `stichtag` (Antragstellung) minderjährig ist und „noch
    nicht der allgemeinen Schulpflicht“ unterliegt? Lesart: „noch nicht“ heißt, der Stichtag liegt vor dem Beginn der Schulpflicht
    (`SchPflG.Schulpflicht.beginn`); wer die Schulpflicht schon hinter sich hat, ist nicht „noch nicht“ schulpflichtig. -/
def modul2AusnahmeNochNichtSchulpflichtig (geburt stichtag : Datum) : Bool :=
  minderjaehrig geburt stichtag && Datum.lt stichtag (SchPflG.Schulpflicht.beginn geburt)

/-- § 9 Abs 5 Z 1: Wird die Person zum Ende des Zeitraums der Erfüllungspflicht `ende` noch unmündig sein? (§ 21 Abs 2 ABGB: das
    14. Lebensjahr nicht vollendet.) -/
def unmuendigAmEnde (geburt ende : Datum) : Bool := !Datum.vollendetAmAnfang geburt ende 14

/-- Beispiel zu § 10 Abs 3 Z 1: Ein Kind, geboren am 1. 6. 2022, ist am 13. 12. 2026 minderjährig und noch nicht schulpflichtig
    (Schulpflicht ab 1. 9. 2028); ein Kind, geboren am 1. 6. 2018, ist es nicht mehr (die Schulpflicht hat am 1. 9. 2024 begonnen), und
    ein 17-Jähriger, geboren am 1. 6. 2009, auch nicht (die Schulpflicht ist vorbei). Der Übergang liegt am Schulpflichtbeginn: für das Kind vom 1. 6. 2022
    (Schulpflicht ab 1. 9. 2028) am 31. 8. 2028 noch ja, am 1. 9. 2028 nicht mehr. -/
theorem ausnahme_noch_nicht_schulpflichtig_beispiele :
    modul2AusnahmeNochNichtSchulpflichtig ⟨2022, 6, 1⟩ ⟨2026, 12, 13⟩ = true ∧
    modul2AusnahmeNochNichtSchulpflichtig ⟨2018, 6, 1⟩ ⟨2026, 12, 13⟩ = false ∧
    modul2AusnahmeNochNichtSchulpflichtig ⟨2009, 6, 1⟩ ⟨2026, 12, 13⟩ = false ∧
    modul2AusnahmeNochNichtSchulpflichtig ⟨2022, 6, 1⟩ ⟨2028, 8, 31⟩ = true ∧
    modul2AusnahmeNochNichtSchulpflichtig ⟨2022, 6, 1⟩ ⟨2028, 9, 1⟩ = false := by
  decide

/-- Beispiel zu § 9 Abs 5 Z 1 (Grenze am 14. Geburtstag): Wer am 2. 3. 2012 geboren ist, wird zum Fristende am 1. 3. 2026 noch unmündig sein; wer am 1. 3. 2012
    geboren ist, hat am 1. 3. 2026 das 14. Lebensjahr vollendet. -/
theorem unmuendig_grenze_beidseitig :
    unmuendigAmEnde ⟨2012, 3, 2⟩ ⟨2026, 3, 1⟩ = true ∧ unmuendigAmEnde ⟨2012, 3, 1⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-! ## Verzug mit dem Modul 1 -/

/-- Ein Fall zur Frage, ob jemand mit dem Modul 1 säumig ist. -/
structure Modul1Fall where
  /-- Der erstmals erteilte Titel nach § 8 Abs 1 NAG, mit dem die Pflicht begann. -/
  erstTitel : Titel
  /-- Tag der erstmaligen Erteilung. -/
  erteilung : Datum
  /-- Nach § 9 Abs 3 angerechnete Monate (0, wenn keine). -/
  angerechnet : Nat
  /-- Die gewährten Verlängerungen. -/
  verlaengerungen : List Verlaengerung
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Die Nachweise. -/
  nachweis : Modul1Nachweis
  /-- Die Gesundheitsausnahme. -/
  gesundheit : Gesundheit
  /-- Die schriftliche Erklärung nach § 9 Abs 5 Z 3 (Aufenthalt höchstens 24 Monate in drei Jahren) liegt vor. -/
  kurzerAufenthaltErklaert : Bool

/-- Rechnerisch letzter Tag der Frist des Falls, enge Lesart (§ 9 Abs 2, 2a, 3). -/
def Modul1Fall.ende (f : Modul1Fall) : Datum := fristEnde f.erteilung f.angerechnet f.verlaengerungen

/-- Spätestes Ende nach den offenen Lesarten: Bescheide, wie sie lauten, und Verschiebung auf den nächsten Werktag. -/
def Modul1Fall.spaetestesEnde (f : Modul1Fall) : Datum :=
  fristendeAvg33 (fristEndeErlassen f.erteilung f.angerechnet f.verlaengerungen)

/-- Ist die Frist des Falls am `stichtag` abgelaufen (`abgelaufen`)? -/
def Modul1Fall.fristWeg (f : Modul1Fall) (stichtag : Datum) : Wertung :=
  abgelaufen f.ende (fristEndeErlassen f.erteilung f.angerechnet f.verlaengerungen) stichtag

/-- § 9 Abs 5 Z 1 für den Fall: unmündig zum Fristende; `offen`, wenn der 14. Geburtstag zwischen die möglichen Enden fällt. -/
def Modul1Fall.unmuendig (f : Modul1Fall) : Wertung :=
  if unmuendigAmEnde f.geburt f.ende == unmuendigAmEnde f.geburt f.spaetestesEnde then ofBool (unmuendigAmEnde f.geburt f.ende) else .offen

/-- § 9 Abs 5: Ist die Person von der Erfüllungspflicht ausgenommen? Z 1 (unmündig am Fristende) und Z 3 (Erklärung) sind Tatsachen,
    Z 2 (Gesundheit) ist eine Wertung. -/
def Modul1Fall.ausgenommen (f : Modul1Fall) : Wertung :=
  oder f.unmuendig (oder f.gesundheit.modul1 (ofBool f.kurzerAufenthaltErklaert))

/-- § 9 Abs 1, 2, 4, 5: Ist die Person am `stichtag` mit dem Modul 1 säumig? Der Titel muss erfasst, die Frist abgelaufen, die Person
    nicht ausgenommen und das Modul nicht erfüllt sein. Ein feststehendes „nein“ (Frist läuft, Titel nicht erfasst, Modul erfüllt)
    schlägt offene Wertungen.  Bei einer Erteilung vor dem 1. 10. 2017 (§ 27: erst dann traten die §§ 7 bis 16 in Kraft) ist der
    Verzug höchstens `offen`, weil früheres Recht maßgeblich sein kann (`verzug_vor_2017_offen`). -/
def Modul1Fall.verzug (f : Modul1Fall) (stichtag : Datum) : Wertung :=
  und (ofBool (modul1Titel f.erstTitel))
    (und (f.fristWeg stichtag) (und (nicht f.ausgenommen) (und (nicht (modul1Erfuellt f.nachweis))
      (if Datum.lt f.erteilung ⟨2017, 10, 1⟩ then .offen else .ja))))

/-- Muster: Eine Erwachsene (geboren am 1. 6. 1990), Niederlassungsbewilligung erteilt am 1. 3. 2024, ohne Nachweis, ohne Gutachten,
    ohne Erklärung, ohne Verlängerung. -/
def fallMuster : Modul1Fall :=
  { erstTitel := .niederlassungsbewilligung, erteilung := ⟨2024, 3, 1⟩, angerechnet := 0, verlaengerungen := [],
    geburt := ⟨1990, 6, 1⟩, nachweis := nachweisKein,
    gesundheit := { gutachten := false, unzumutbar := .nein, dauerhaft := .nein }, kurzerAufenthaltErklaert := false }

/-- **Satz (Erteilung vor dem 1. 10. 2017):** Für die Muster-Erwachsene mit Erteilung am 30. 9. 2017 ist der Verzug `offen`,
    mit Erteilung am 1. 10. 2017 `ja`. -/
theorem verzug_vor_2017_offen :
    { fallMuster with erteilung := ⟨2017, 9, 30⟩ }.verzug ⟨2026, 3, 3⟩ = .offen ∧
    { fallMuster with erteilung := ⟨2017, 10, 1⟩ }.verzug ⟨2026, 3, 3⟩ = .ja := by
  decide +kernel

/-- **Satz (kein Verzug vor Fristende, § 9 Abs 2):** Läuft die Frist am Stichtag noch, ist die Person nicht säumig (`nein`), wie die
    Wertungen auch ausgehen. -/
theorem kein_verzug_vor_fristende (f : Modul1Fall) (st : Datum) (h : f.fristWeg st = .nein) :
    f.verzug st = .nein := by
  unfold Modul1Fall.verzug
  rw [h]
  cases modul1Titel f.erstTitel <;> rfl

/-- **Satz (kein Verzug ohne erfassten Titel, § 9 Abs 1):** Wer keinen der Titel der Z 1, 2, 4, 5, 6, 8, 9, 10 erstmals erhielt, ist nie
    säumig. -/
theorem kein_verzug_ohne_pflichttitel (f : Modul1Fall) (st : Datum) (h : modul1Titel f.erstTitel = false) :
    f.verzug st = .nein := by
  simp [Modul1Fall.verzug, h, ofBool, und]

/-- **Satz (kein Verzug mit Nachweis, § 9 Abs 4):** Ist das Modul 1 erfüllt (`ja`), ist die Person nicht säumig, wie die Ausnahmen auch
    ausgehen. -/
theorem kein_verzug_mit_nachweis (f : Modul1Fall) (st : Datum) (h : modul1Erfuellt f.nachweis = .ja) :
    f.verzug st = .nein := by
  unfold Modul1Fall.verzug
  rw [h]
  cases modul1Titel f.erstTitel <;> cases f.fristWeg st <;> cases f.ausgenommen <;> rfl

/-- **Satz (Verzug, Beispiele):** Die Frist des Musters endet rechnerisch am Sonntag, 1. 3. 2026: am 1. 3. nicht säumig, am 2. 3. offen (Verschiebung
    nicht entschieden), am 3. 3. säumig. Mit ÖIF-Nachweis, mit Erklärung nach § 9 Abs 5 Z 3, mit Gutachten (Gesundheit `ja`), mit zwölf Monaten
    Verlängerung oder als zum Fristende unmündiges Kind (geboren am 1. 6. 2012) ist es am 3. 3. 2026 nicht säumig; ist die Unzumutbarkeit
    nicht entschieden, ist der Verzug `offen`. -/
theorem verzug_beispiele :
    fallMuster.verzug ⟨2026, 3, 1⟩ = .nein ∧ fallMuster.verzug ⟨2026, 3, 2⟩ = .offen ∧ fallMuster.verzug ⟨2026, 3, 3⟩ = .ja ∧
    { fallMuster with nachweis := { nachweisKein with oeifNachweis := true } }.verzug ⟨2026, 3, 3⟩ = .nein ∧
    { fallMuster with kurzerAufenthaltErklaert := true }.verzug ⟨2026, 3, 3⟩ = .nein ∧
    { fallMuster with gesundheit := { gutachten := true, unzumutbar := .ja, dauerhaft := .nein } }.verzug ⟨2026, 3, 3⟩ = .nein ∧
    { fallMuster with gesundheit := { gutachten := true, unzumutbar := .offen, dauerhaft := .nein } }.verzug ⟨2026, 3, 3⟩ = .offen ∧
    { fallMuster with verlaengerungen := [⟨12, true, true⟩] }.verzug ⟨2026, 3, 3⟩ = .nein ∧
    { fallMuster with geburt := ⟨2012, 6, 1⟩ }.verzug ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel

/-! ## Kostenbeteiligung (§ 14) -/

/-- § 14 Abs 2 Z 1: Hat die Person an „mindestens 75 v.H. der Kurseinheiten“ teilgenommen? Ganzzahlig: `75 * gesamt ≤ 100 * besucht`;
    ein Kurs ohne Einheiten zählt nicht. -/
def teilnahmeAusreichend (besucht gesamt : Nat) : Bool := 0 < gesamt && 75 * gesamt ≤ 100 * besucht

/-- § 14 Abs 2 Z 2 mit § 9 Abs 2: Letzter Tag der Frist von 18 Monaten ab dem Tag, an dem die Person erfüllungspflichtig wurde. Lesart:
    Die Hemmung nach § 9 Abs 2 Satz 4 verlängert sie um die Monate der wirksamen Verlängerungen (`hemmungMonate`). -/
def kostenFristEnde (erfuellungspflichtig : Datum) (hemmungMonate : Nat) : Datum :=
  Datum.plusMonate erfuellungspflichtig (18 + hemmungMonate)

/-- § 14 Abs 1 und 2: Besteht der Anspruch auf Kostenbeteiligung? `kreis`: die Person gehört zu den Familienangehörigen nach § 47 Abs 2 NAG
    oder § 46 Abs 1, 3 und 4 NAG; `pruefung`: Tag des Nachweises nach § 9 Abs 4 Z 1 (`none`, wenn keiner). Fällt das Ende der 18 Monate auf einen
    freien Tag, ist eine Prüfung bis zum nächsten Werktag `offen`. -/
def kostenbeteiligung (kreis : Bool) (besucht gesamt : Nat) (pruefung : Option Datum) (erfuellungspflichtig : Datum)
    (hemmungMonate : Nat) : Wertung :=
  und (ofBool (kreis && teilnahmeAusreichend besucht gesamt))
    (match pruefung with
     | some d => rechtzeitigMitOderOhneVerschiebung (kostenFristEnde erfuellungspflichtig hemmungMonate) d
     | none => .nein)

/-- § 14 Abs 1 und 3: Betrag in Cent, den der Bund ersetzt: 50 v.H. der Kosten, ganzzahlig abgerundet (Lesart: das Gesetz sagt zur Rundung
    nichts), höchstens der durch Verordnung festgelegte Höchstsatz (Lesart: Betragsgrenze in Cent; `none` heißt „keiner angesetzt“). -/
def bundeserstattung (kosten : Nat) (hoechstsatz : Option Nat) : Nat :=
  match hoechstsatz with
  | some h => min (kosten / 2) h
  | none => kosten / 2

/-- **Satz (50 v.H., § 14 Abs 1):** Ohne Höchstsatz ersetzt der Bund nie mehr als die Hälfte der Kosten und nie weniger als die Hälfte
    minus einen halben Cent. -/
theorem erstattung_halb (k : Nat) : 2 * bundeserstattung k none ≤ k ∧ k ≤ 2 * bundeserstattung k none + 1 := by
  simp [bundeserstattung]
  omega

/-- **Satz (Höchstsatz, § 14 Abs 3):** Mit Höchstsatz ersetzt der Bund nie mehr als diesen und nie mehr als ohne ihn. -/
theorem erstattung_hoechstsatz (k h : Nat) :
    bundeserstattung k (some h) ≤ h ∧ bundeserstattung k (some h) ≤ bundeserstattung k none := by
  simp only [bundeserstattung]
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- **Satz (Grenzen der Kostenbeteiligung beidseitig, § 14 Abs 2):** 75 von 100 Einheiten genügen, 74 nicht; 3 von 4 genügen, 2 nicht.
    Die Prüfung am letzten Tag der Frist (erfüllungspflichtig seit 1. 3. 2025: 1. 9. 2026) zählt, am Tag danach nicht; eine Hemmung um
    zwölf Monate verschiebt das Ende auf den 1. 9. 2027. Fällt das Ende auf einen Sonntag (28. 2. 2027), ist eine Prüfung am Montag
    danach `offen`. Außerhalb des Kreises der Familienangehörigen oder ohne Prüfung gibt es nichts. -/
theorem kostenbeteiligung_grenzen :
    teilnahmeAusreichend 75 100 = true ∧ teilnahmeAusreichend 74 100 = false ∧
    teilnahmeAusreichend 3 4 = true ∧ teilnahmeAusreichend 2 4 = false ∧ teilnahmeAusreichend 0 0 = false ∧
    kostenbeteiligung true 75 100 (some ⟨2026, 9, 1⟩) ⟨2025, 3, 1⟩ 0 = .ja ∧
    kostenbeteiligung true 75 100 (some ⟨2026, 9, 2⟩) ⟨2025, 3, 1⟩ 0 = .nein ∧
    kostenbeteiligung true 75 100 (some ⟨2026, 9, 2⟩) ⟨2025, 3, 1⟩ 12 = .ja ∧
    kostenbeteiligung true 75 100 (some ⟨2027, 9, 1⟩) ⟨2025, 3, 1⟩ 12 = .ja ∧
    kostenbeteiligung true 75 100 (some ⟨2027, 9, 2⟩) ⟨2025, 3, 1⟩ 12 = .nein ∧
    kostenbeteiligung false 100 100 (some ⟨2025, 6, 1⟩) ⟨2025, 3, 1⟩ 0 = .nein ∧
    kostenbeteiligung true 100 100 none ⟨2025, 3, 1⟩ 0 = .nein ∧
    kostenbeteiligung true 74 100 (some ⟨2025, 6, 1⟩) ⟨2025, 3, 1⟩ 0 = .nein ∧
    kostenbeteiligung true 80 100 (some ⟨2027, 3, 1⟩) ⟨2025, 8, 28⟩ 0 = .offen := by
  decide +kernel

/-- Rechenbeispiele zu § 14: Kosten 40 000 Cent: 20 000 Cent; 10 001 Cent: 5 000 Cent (abgerundet); mit Höchstsatz 15 000 Cent
    für die Kosten von 40 000 Cent: 15 000 Cent; ein Höchstsatz über der Hälfte ändert nichts. -/
theorem erstattung_beispiele :
    bundeserstattung 40000 none = 20000 ∧ bundeserstattung 10001 none = 5000 ∧
    bundeserstattung 40000 (some 15000) = 15000 ∧ bundeserstattung 40000 (some 30000) = 20000 := by
  decide

end AustrianLawLean.IntG.Vereinbarung
