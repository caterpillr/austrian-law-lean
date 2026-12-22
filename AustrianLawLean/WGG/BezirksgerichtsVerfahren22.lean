import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WEG.VerfahrenGebuehren
import AustrianLawLean.WGG.EndabrechnungEinwendungen

/-!
# Verfahren vor dem Bezirksgericht (§ 22 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 22 (`NOR40244832`).

Zitate:
* **§ 22 WGG:**
  * § 22 Abs 1 Satz 1: „Über die Anträge in den im folgenden genannten Angelegenheiten entscheidet das für Zivilrechtssachen zuständige Bezirksgericht, in dessen Sprengel die Baulichkeit gelegen ist:“
  * § 22 Abs 1 Z 1: „Durchführung von Erhaltungs- und Verbesserungsarbeiten (§§ 14a bis 14c);“
  * § 22 Abs 1 Z 2: „Durchsetzung des Anspruchs auf Wiederherstellung (§ 7 Mietrechtsgesetz);“
  * § 22 Abs 1 Z 2a: „Festsetzung des Preises (§§ 15b und 15c);“
  * § 22 Abs 1 Z 3: „Duldung von Eingriffen in das Miet- oder sonstige Nutzungsverhältnis zur Durchführung von Erhaltungs-, Verbesserungs- und Änderungsarbeiten einschließlich des Anspruches auf angemessene Entschädigung (§ 8 Abs. 2 und 3 Mietrechtsgesetz);“
  * § 22 Abs 1 Z 4: „Veränderung (Verbesserung) der zum entgeltlichen Gebrauch überlassenen Wohnung oder des Geschäftsraumes (§ 9 Mietrechtsgesetz) sowie Ersatz von Aufwendungen auf eine Wohnung (§ 20 Abs. 5);“
  * § 22 Abs 1 Z 5: „Wohnungstausch (§ 13 Mietrechtsgesetz);“
  * § 22 Abs 1 Z 6: „Angemessenheit des vereinbarten oder begehrten Preises (§ 15) und Entgelts (§ 13 Abs. 4 bis 6 und § 14);“
  * § 22 Abs 1 Z 6a: „Geltendmachung offenkundiger Unangemessenheit des Fixpreises (§ 15a und § 15d);“
  * § 22 Abs 1 Z 6b: „Festsetzung oder Neufestsetzung des Nutzwertes (§ 16 Abs. 4 und 5);“
  * § 22 Abs 1 Z 6c: „Geltendmachung der offenkundigen Unangemessenheit von Zinssatzvereinbarungen (§ 14 Abs. 1 Z 2);“
  * § 22 Abs 1 Z 7: „Verteilung der Kosten für den Betrieb (§ 14 Abs. 1 und § 16);;“
  * § 22 Abs 1 Z 8: „Erhöhungen nach § 14 Abs. 2 bis 4 und § 14c;“
  * § 22 Abs 1 Z 9: „Legung der Abrechnungen (§§ 19 bis 19c);“
  * § 22 Abs 1 Z 10: „Anteil an den Betriebskosten und laufenden Abgaben, Anteil an den Auslagen für die Verwaltung, Anteil an den angemessenen Aufwendungen für die Hausbetreuung, Anteil an den besonderen Aufwendungen (§ 14 Abs. 1 und § 16; §§ 21, 23 und 24 Mietrechtsgesetz);;“
  * § 22 Abs 1 Z 11: „Richtigkeit des Erhaltungs- und Verbesserungsbeitrages und Rückzahlung (§ 14d);“
  * § 22 Abs 1 Z 11a: „Feststellung des Deckungsbetrages (§ 14 Abs. 3a);“
  * § 22 Abs 1 Z 12: „Höhe des nach § 17 zurückzuzahlenden Betrages;“
  * § 22 Abs 1 Z 12a: „Feststellung des nach den §§ 15g Abs. 4 und 15i Abs. 4 zulässigerweise begehrten oder geleisteten Betrages;“
  * § 22 Abs 1 Z 13: „Rückzahlung von Leistungen und Entgelten – ausgenommen Beträge nach § 14 Abs. 1, § 14 Abs. 9 Z 2 oder § 17 – die auf ungültigen und verbotenen Vereinbarungen im Sinne des § 27 des Mietrechtsgesetzes beruhen.“
  * § 22 Abs 1 Z 13a: „Legung der Endabrechnung über die Herstellungskosten (§ 18 Abs. 3).“
  * § 22 Abs 1 Z 14: „Höhe des rückforderbaren Kautionsbetrages (§ 16b Mietrechtsgesetz)“
  * § 22 Abs 2 Satz 1: „Bei Anträgen nach Abs. 1 Z 6 und 6a, womit Einwendungen gegen die Höhe der dem Entgelt (Preis) zugrunde gelegten gesamten Herstellungskosten oder gegen die Höhe des Fixpreises geltend gemacht werden, gilt § 18 Abs. 3.“
  * § 22 Abs 2 Satz 2: „Bei einem Antrag nach Abs. 1 Z 6, womit die Überprüfung der Zulässigkeit des Entgelts oder Preises mit der Behauptung begehrt wird, die Berechnung verstoße gegen § 13, weil die Baukostenverrechnung nicht vollständig oder nicht richtig sei oder Leistungen enthalte, die nicht oder nicht vollständig erbracht worden seien, gilt folgendes:“
  * § 22 Abs 2 Z 1: „der belangten Bauvereinigung ist die Vorlage der Endabrechnung über die gesamten Baukosten aufzutragen; der Vorlage ist ein Verzeichnis aller Vertragspartner im Sinne des § 13 Abs. 1 der Bauvereinigung in diesem Zeitpunkt anzuschließen;“
  * § 22 Abs 2 Z 2: „nach Vorlage der Unterlagen nach Z. 1 ist dem Antragsteller aufzutragen, binnen sechs Monaten die behaupteten Berechnungsfehler kurz und vollständig anzugeben; gleichzeitig ist den von der Bauvereinigung genannten sowie dem Gericht sonst bekanntgewordenen übrigen Vertragspartnern im Sinne des § 13 Abs. 1 mitzuteilen, daß sie berechtigt sind, in gleicher Weise behauptete Berechnungsfehler binnen sechs Monaten anzugeben;“
  * § 22 Abs 2 Z 3: „sodann hat das Gericht nach Durchführung einer mündlichen Verhandlung durch gesondert anfechtbaren Beschluß die Tatsachen, über welche auf Grund der Einwendungen nach Z. 2 Beweis zu erheben ist, genau zu bezeichnen;“
  * § 22 Abs 2 Z 4: „nach Rechtskraft des Beschlusses nach Z. 3 ist ein zur Deckung der zur Durchführung eines Sachverständigenbeweises erforderlicher Kostenvorschuß zur Hälfte der Bauvereinigung und zur Hälfte den Parteien aufzuerlegen, die Einwendungen nach Z. 2 erhoben haben.“
  * § 22 Abs 2a Satz 1: „Im Falle einer Baukostenverrechnung über einen Generalunternehmer kann die Überprüfung der Zulässigkeit des Entgelts oder Preises mit der Behauptung begehrt werden, die Berechnung verstoße gegen § 13, weil die Baukostenverrechnung Leistungen enthalte, die nicht oder nicht vollständig erbracht worden seien. Abs. 2 Z 1 bis 4 sind mit der Maßgabe anzuwenden, dass“
  * § 22 Abs 2a Z 1: „neben der Vorlage der Endabrechnung der gesamten Baukosten das dem Generalunternehmervertrag zugrunde liegende Leistungsverzeichnis anzuschließen ist und“
  * § 22 Abs 2a Z 2: „nach Vorlage der Unterlagen nach Z 1 dem Antragsteller aufzutragen ist, binnen sechs Monaten die behauptete Minderleistung kurz und vollständig anzugeben.“
  * § 22 Abs 3: „Gilt der Verteilungsschlüssel für die Kosten für den Betrieb (§ 14 Abs. 1 und § 16) gemäß § 32 Abs. 1 zweiter Satz WEG 2002 auch für die Miteigentümer der Liegenschaft, so stehen jedem dieser Miteigentümer in den im Abs. 1 Z 7 angeführten Angelegenheiten die in Abs. 4 und 5 eingeräumten Rechte und Pflichten in gleicher Weise wie einem Mieter oder Nutzungsberechtigten zu.“
  * § 22 Abs 4 Satz 1: „Im Übrigen gelten in den in Abs. 1 angeführten Verfahren die allgemeinen Bestimmungen über das gerichtliche Verfahren in Rechtsangelegenheiten außer Streitsachen mit den in § 37 Abs. 2, Abs. 2a, Abs. 3 Z 1, 6, 8 bis 17, 19 und 20 und Abs. 4 sowie in den §§ 38 bis 40 MRG genannten und den folgenden Besonderheiten:“
  * § 22 Abs 4 Z 1: „In einem Verfahren, das von einem oder mehreren Mietern oder sonstigen Nutzungsberechtigten einer Baulichkeit gegen die Bauvereinigung eingeleitet wird, ist der verfahrenseinleitende Antrag auch jenen anderen Mietern oder sonstigen Nutzungsberechtigten zuzustellen, deren Interessen durch eine stattgebende Entscheidung darüber unmittelbar berührt werden könnten; diesen Mietern oder sonstigen Nutzungsberechtigten ist Gelegenheit zur Teilnahme am Verfahren zu geben, wofür es genügt, wenn sie zu einem Zeitpunkt, zu dem dies noch zulässig ist, Sachvorbringen erstatten können.“
  * § 22 Abs 4 Z 2: „In einem Verfahren, das von der Bauvereinigung gegen Mieter oder sonstige Nutzungsberechtigte einer Baulichkeit eingeleitet wird, kommt Parteistellung auch jenen anderen Mietern oder sonstigen Nutzungsberechtigten der Baulichkeit zu, deren Interessen durch eine stattgebende Entscheidung über den Antrag unmittelbar berührt werden könnten.“
  * § 22 Abs 4 Z 3 Satz 1: „Die Zustellung an die anderen, in ihren Interessen unmittelbar berührten Mieter oder sonstigen Nutzungsberechtigten der Baulichkeit nach Z 1 kann durch Anschlag an einer für alle Hausbewohner deutlich sichtbaren Stelle des Hauses (bei mehreren Stiegenhäusern an einer entsprechenden Mehrzahl solcher Stellen) vorgenommen werden.“
  * § 22 Abs 4 Z 3 Satz 2: „Der Anschlag darf frühestens nach 30 Tagen abgenommen werden.“
  * § 22 Abs 4 Z 3 Satz 3: „Die Zustellung des verfahrenseinleitenden Antrags gilt mit Ablauf dieser Frist als vollzogen, spätere Zustellungen hingegen schon mit dem Anschlag.“
  * § 22 Abs 4 Z 3 Satz 4: „Die Gültigkeit der Zustellung wird dadurch, dass der Anschlag noch vor Ablauf dieser Frist abgerissen oder beschädigt wurde, nicht berührt.“
  * § 22 Abs 4 Z 4: „Kommt in einem Verfahren nach Z 2 mehr als sechs Mietern oder sonstigen Nutzungsberechtigten Parteistellung zu, so kann die Zustellung an diese Mieter oder sonstigen Nutzungsberechtigten durch Anschlag nach Z 3 und damit verbundene individuelle Zustellung an einen dieser Mieter oder sonstigen Nutzungsberechtigten, der vom Gericht zu bestimmen ist, vorgenommen werden.“
  * § 22 Abs 4 Z 5: „Zustellungen an die Bauvereinigung können auch zu Handen der von der Bauvereinigung zur Verwaltung der Liegenschaft bestellten gemeinnützigen Bau- oder Verwaltungsvereinigung vorgenommen werden.“
  * § 22 Abs 4 Z 6: „In den in Z 1 angeführten Verfahren erstreckt sich die Rechtskraft von antragsstattgebenden Sachbeschlüssen über Feststellungsbegehren auf alle Mieter und sonstigen Nutzungsberechtigten, denen der verfahrenseinleitende Antrag nach Z 1 zugestellt wurde.“

**§ 39 WGG** (`NOR40268886`), Übergang zu § 22 (Altbauten):
* § 39 Abs 8 Z 3: „§ 22 gilt nicht für Anträge, die auf eine Überprüfung der Endabrechnung der gesamten Baukosten oder des Saldos, der zum 31. Dezember 1978 auszuweisen ist, gerichtet sind; diesbezügliche Einwendungen können nicht nach den Bestimmungen dieses Bundesgesetzes, sondern nur auf Grund der bisherigen gesetzlichen Bestimmungen oder vertraglicher Vereinbarungen erhoben werden;“
* § 39 Abs 11 Satz 1: „Die Bestimmungen des Abs. 8 finden auch auf Baulichkeiten Anwendung, mit deren Bau vor dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes begonnen wurde und für die nach dem 31. Dezember 1979 eine baubehördliche Benützungsbewilligung erteilt wird, sofern sie mit anderen Baulichkeiten eine wirtschaftliche Einheit bilden, für die im Zeitpunkt des Inkrafttretens der Bestimmungen dieses Bundesgesetzes bereits eine baubehördliche Benützungsbewilligung vorliegt.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §22“ (87 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0070366** (`ECLI:AT:OGH0002:1983:RS0070366`, 5Ob44/83; 5Ob50/83; 5Ob61/83; 5Ob46/84; 5Ob5/84; 5Ob80/84; 5Ob115/86; 5Ob121/86; 5Ob167/86; 5Ob160/86; 5Ob29/87; 5Ob91/87; 5Ob2/88; 5Ob149/92; 5Ob104/93 (5Ob105/93-5Ob107/93); 5Ob1153/95; 5Ob2002/96i; 5Ob198/00d; 5Ob161/20t; 5Ob120/22s; 5Ob130/23p; 5Ob212/24y; 5Ob3/26s; 2026-04-14): »Die Verfahrensbeteiligung ist danach auszurichten, ob durch die Entscheidung über den Antrag die Interessen der anderen Hauptmieter nicht bloß in wirtschaftlicher Hinsicht abstrakt beeinträchtigt werden könnten. Der Begriff bloßer Möglichkeit, dass Interessen berührt werden könnten, bedeutet einen weiteren Beteiligtenkreis, der allein dadurch eingeschränkt wird, dass nur die "unmittelbare" Berührung der Interessen die Verständigung gebietet (§ 37 Abs 3 Z 2 MRG) oder Parteistellung verschafft (§ 37 Abs 3 Z 3 MRG).« (zu § 37 Abs 3 MRG, hier Analogie: `BezirksgerichtsVerfahren22.unmittelbarBeruehrbar22`.)
* OGH **RS0118030** (`ECLI:AT:OGH0002:2003:RS0118030`, 5Ob6/03y; 5Ob67/11f; 5Ob237/17i; 5Ob148/18b; 5Ob50/19t; 5Ob165/23k; 5Ob134/24b; 5Ob166/24h; 5Ob93/25z; 5Ob79/26t; 2026-10-01): »"Angemessenheit" des vereinbarten oder begehrten Nutzungsentgelts bedeutet Zulässigkeit beziehungsweise rechtmäßige Höhe des Entgelts. Es geht um die Feststellung, ob das vereinbarte oder begehrte Entgelt den gesetzlichen Vorschriften über seine Höhe und Zusammensetzung entspricht.« (`angemessenZiffer6`.)
* OGH **RS0131218** (`ECLI:AT:OGH0002:2017:RS0131218`, 5Ob181/16b; 5Ob27/22i; 5Ob199/25p; 2026-01-29): »Einwendungen, die auf Vereinbarungen gestützt sind, sind grundsätzlich auf dem streitigen Rechtsweg geltend zu machen. Der Einwand, der Mieter habe selbst die Erhaltungspflicht übernommen, kann daher im Verfahren nach § 22 Abs 1 Z 1 lit b WGG iVm § 37 Abs 1 Z 2 MRG iVm § 6 MRG nicht angebracht werden.« (`einwandAusVereinbarung22`.)
* OGH **RS0083541** (`ECLI:AT:OGH0002:1992:RS0083541`, 5Ob112/92; 5Ob285/08k; 5Ob208/24k; 2025-08-05): »Vorlage der Abrechnung und Gewährung der Einsicht in die Belege stellen eine Einheit dar, weil nur anhand der Belege die Voraussetzungen geschaffen sind, begründete, das heißt hinlänglich konkretisierte, an den maßgebenden gesetzlichen Bestimmungen gemessene Einwendungen erheben zu können. Es kommt dabei nicht darauf an, ob im Einzelfall bestimmte Mieter (Nutzungsberechtigte) auch ohne Belegeinsicht in der Lage wären, begründete Einwendungen zu erheben.« (`abrechnungGelegt22`.)

Nicht übernommen:
* OGH **RS0070471**, **RS0070485**: Rekursrecht und Neuerungsverbot des § 37 MRG; das Rechtsmittelverfahren ist nicht Gegenstand dieses Moduls.
* OGH **RS0123011**: Kostenvorbehalt nach Aufhebung; Kostenentscheidung nach § 37 Abs 3 MRG, nicht in § 22 geregelt.
* OGH **RS0109789**, **RS0007110**: wann ein Anspruch vermögensrechtlich ist; keine Aussage zu einer Voraussetzung des § 22.
* OGH **RS0070534**: Beiziehung bei § 37 Abs 1 Z 6 MRG (entspricht Z 4); im Modell ist die Möglichkeit der Berührung Eingabe.

## Spannungen

**Wortlautfragen:**
* Abs 1 Z 7 und Z 10 stehen im RIS mit doppeltem Strichpunkt; inhaltlich ohne Folge.
* Abs 2 Z 2 und Z 2a nennen die Frist von sechs Monaten, aber nicht ihren Beginn; das Modell rechnet ab Zustellung der Aufforderung.
* Abs 4 Z 3 Satz 3 nennt ‚mit Ablauf dieser Frist‘; der Tag des Vollzugs wird wie in `MRG.Verfahren` gerechnet.
* Ob ‚verfahrenseinleitend‘ nur den ersten Antrag meint, sagt der Text nicht.
* § 39 Abs 8 Z 3 sagt nur, dass § 22 nicht gilt und Einwendungen nach den früheren Vorschriften oder Verträgen zu erheben sind; wer dann entscheidet, ist nicht gerechnet.

## Befunde

* **Zustellung bei mehreren Parteien (`anschlag22_faelle`, `zustellung22_und_rechtskraft`):** Die Verbindung von Anschlag und Einzelzustellung an einen (Z 4) erst ab sieben Parteien.
* **Rechtskraft (`zustellung22_und_rechtskraft`):** erstreckt nur auf Zugestellte.
* **Verweise (`verfristet22_wie_18`):** § 18 Abs 3 gilt nur für Z 6 und 6a.

**Annahmen:** Beträge in Cent; Fristenden nach Verfahrens- oder Zivilrechtsregel (offen bei Divergenz); der Anschlag wird wie in `WEG.VerfahrenGebuehren` und `MRG.Verfahren` gerechnet (gleicher Wortlaut). Ob Interessen berührt werden könnten, ist Wertung. Altbau (§ 39 Abs 8 Satz 1 oder Abs 11), Antragsgegenstand, ein laufendes Verfahren nach Abs 2 und der Bedarf eines Sachverständigenbeweises sind Eingaben.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 214 Mutanten, 198 gültig, 196 getötet, 2 überlebt, 16 ungültig. Überlebt sind gleichwertige Mutationen: vertauschte Argumente einer Und-Verknüpfung (`teilnahmeGewaehrt22`) und die Verneinung des unerheblichen Umstands (`zustellungTrotzBeschaedigung22`). Für `angabeRechtzeitig22` ohne gültigen Mutanten und für `beschaedigung22_ohne_einfluss` je ein eigener Mutant, getötet.

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 23 gültig, 23 getötet.

**Übergangsrecht (Annahmen):**
* § 22 Abs 3: Abrechnungsperiode nach dem 31. Dezember 1997 (Art 4 Abs 1b).
* § 22 Abs 4 Z 2: Verfahren nach dem 28. Februar 1997 anhängig (Art 4 Abs 1c).
* § 22 Abs 1: Das Verfahren ist nicht zum jeweiligen Stichtag anhängig gewesen (Art 4 Abs 1r: Z 1, 3, 4, 6, 6c, 7, 8, 10, 11a am
  31. Dezember 2015, Z 11 am 30. Juni 2016; Art 32 Z 14 zu Entscheidungen zweiter Instanz nach dem 31. Dezember 1997; Art 10 § 2);
  ältere anhängige Verfahren sind nicht gerechnet.

## Nicht modelliert

* Die in Abs 4 genannten Bestimmungen der §§ 37 bis 40 MRG selbst; welche Stellen genannt sind, liefert `genanntInAbs4`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 WGG, OGH RS0070366, RS0118030, RS0131218, RS0083541 | `zustaendigkeit22_und_katalog`, `altbau22_abs8z3`, `kostenpruefung22_voraussetzungen`, `angabe22_grenzen`, `schritte22`, `vorschuss22_haelften`, `anschlag22_faelle`, `mrgListe22_grenzen`, `beteiligung22_faelle`

namespace AustrianLawLean.WGG.BezirksgerichtsVerfahren22

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)
open AustrianLawLean.WGG.EndabrechnungEinwendungen (Jahreslesart verfristet)

/-! ## § 22 Abs 1: Angelegenheiten und Zuständigkeit -/

/-- Die Ziffern des § 22 Abs 1.

    @key p22/abs1/z1 p22/abs1/z2 p22/abs1/z2a p22/abs1/z3 p22/abs1/z4 p22/abs1/z5 p22/abs1/z6 p22/abs1/z6a p22/abs1/z6b p22/abs1/z6c
    @key p22/abs1/z7 p22/abs1/z8 p22/abs1/z9 p22/abs1/z10 p22/abs1/z11 p22/abs1/z11a p22/abs1/z12 p22/abs1/z12a p22/abs1/z13 p22/abs1/z13a p22/abs1/z14 -/
inductive Angelegenheit22 where
  | z1 | z2 | z2a | z3 | z4 | z5 | z6 | z6a | z6b | z6c | z7 | z8 | z9 | z10 | z11 | z11a | z12 | z12a | z13 | z13a | z14
  deriving DecidableEq, Repr

/-- Die in der Ziffer genannten Bestimmungen (ohne Zusatz: des WGG; ‚MRG‘: des Mietrechtsgesetzes). -/
def bestimmungen22 : Angelegenheit22 → List String
  | .z1 => ["14a bis 14c"]
  | .z2 => ["7 MRG"]
  | .z2a => ["15b", "15c"]
  | .z3 => ["8 Abs 2 und 3 MRG"]
  | .z4 => ["9 MRG", "20 Abs 5"]
  | .z5 => ["13 MRG"]
  | .z6 => ["15", "13 Abs 4 bis 6", "14"]
  | .z6a => ["15a", "15d"]
  | .z6b => ["16 Abs 4 und 5"]
  | .z6c => ["14 Abs 1 Z 2"]
  | .z7 => ["14 Abs 1", "16"]
  | .z8 => ["14 Abs 2 bis 4", "14c"]
  | .z9 => ["19 bis 19c"]
  | .z10 => ["14 Abs 1", "16", "21 MRG", "23 MRG", "24 MRG"]
  | .z11 => ["14d"]
  | .z11a => ["14 Abs 3a"]
  | .z12 => ["17"]
  | .z12a => ["15g Abs 4", "15i Abs 4"]
  | .z13 => ["27 MRG"]
  | .z13a => ["18 Abs 3"]
  | .z14 => ["16b MRG"]

/-- Worauf ein Antrag gerichtet ist, soweit § 39 Abs 8 Z 3 danach unterscheidet. -/
inductive Antragsgegenstand22 where
  | endabrechnungBaukosten
  | saldoZum31121978
  | anderer
  deriving DecidableEq, Repr

/-- § 39 Abs 8 Z 3: Bei einem Altbau (`altbau`: das Ergebnis von `WGG.UebergangAltbau.altbau`) gilt § 22 nicht für Anträge auf
    Überprüfung der Endabrechnung der gesamten Baukosten oder des Saldos zum 31. Dezember 1978; Einwendungen dagegen nur nach den früheren
    Vorschriften oder Vereinbarungen (nicht gerechnet).

    @key p39/abs8/z3 -/
def ausgeschlossen39Abs8Z3 (altbau : Wertung) (g : Antragsgegenstand22) : Wertung :=
  Wertung.und altbau (Wertung.ofBool (g != .anderer))

/-- § 22 Abs 1 Einleitungssatz: Über Anträge in den genannten Angelegenheiten entscheidet das für Zivilrechtssachen zuständige Bezirksgericht
    des Sprengels der Baulichkeit. ‚Ausschließlich‘ steht nicht im Text; für nicht genannte Sachen sagt er nichts (none). Nein: nach § 22
    nicht, weil er nach § 39 Abs 8 Z 3 nicht gilt; wer dann entscheidet, sagt das Modell nicht.

    @key p22/abs1/satz1 -/
def bezirksgerichtEntscheidet22 (a : Option Angelegenheit22) (altbau : Wertung) (g : Antragsgegenstand22) : Wertung :=
  match ausgeschlossen39Abs8Z3 altbau g with
  | .ja => .nein
  | .offen => .offen
  | .nein =>
    match a with
    | some _ => .ja
    | none => .offen

/-- Leistungen, nach denen § 22 Abs 1 Z 13 unterscheidet. -/
inductive Leistung22 where
  | nach14Abs1
  | nach14Abs9Z2
  | nach17
  | sonstige
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Z 13: Rückzahlung von Leistungen und Entgelten auf ungültigen und verbotenen Vereinbarungen im Sinne des § 27 MRG; ausgenommen
    Beträge nach § 14 Abs 1, § 14 Abs 9 Z 2 oder § 17 (nein: nicht unter Z 13). -/
def unterZiffer13 (l : Leistung22) (aufVerbotenerVereinbarung : Bool) : Wertung :=
  match l with
  | .sonstige => if aufVerbotenerVereinbarung then .ja else .offen
  | .nach14Abs1 | .nach14Abs9Z2 | .nach17 => .nein

/-- § 22 Abs 1 Z 9 mit RS0083541: Vorlage der Abrechnung und Einsicht in die Belege bilden eine Einheit. -/
def abrechnungGelegt22 (vorgelegt belegeinsicht : Bool) : Bool := vorgelegt && belegeinsicht

/-- § 22 Abs 1 Z 6 mit RS0118030: Angemessenheit heißt Zulässigkeit. Gerechnet ist nur die Höhe: ohne den zulässigen Betrag unbekannt.
    Grenze: Der Rechtssatz nennt Höhe und Zusammensetzung; ob die Zusammensetzung den Vorschriften entspricht, prüft die Funktion nicht.
    `some true` heißt nur, dass der Betrag den zulässigen nicht übersteigt. -/
def angemessenZiffer6 (begehrtCent : Nat) (zulaessigCent : Option Nat) : Option Bool :=
  zulaessigCent.map (fun z => decide (begehrtCent ≤ z))

/-- Ein auf eine Vereinbarung gestützter Einwand, soweit RS0131218 ihn unterscheidet. -/
inductive Einwand22 where
  /-- Der Mieter habe selbst die Erhaltungspflicht übernommen. -/
  | erhaltungspflichtUebernommen
  | andereVereinbarung
  deriving DecidableEq, Repr

/-- RS0131218 (zu Z 1): Der Einwand, der Mieter habe selbst die Erhaltungspflicht übernommen, kann im Verfahren nach Z 1 nicht angebracht
    werden. Für andere Vereinbarungen sagt der Rechtssatz nur ‚grundsätzlich‘ streitiger Rechtsweg (offen). -/
def einwandAusVereinbarung22 (a : Angelegenheit22) (e : Einwand22) : Wertung :=
  if a == .z1 && e == .erhaltungspflichtUebernommen then .nein else .offen

/-! ## § 22 Abs 2 und 2a: Kostenprüfung -/

/-- § 22 Abs 2 Satz 1: Bei Anträgen nach Z 6 und 6a mit Einwendungen gegen die gesamten Herstellungskosten oder den Fixpreis gilt § 18 Abs 3:
    gerichtliche Einwendungsfrist (`WGG.EndabrechnungEinwendungen.verfristet`). Sonst sagt der Satz nichts. Gilt § 22 nach § 39 Abs 8 Z 3
    nicht, gibt die Funktion wie `WGG.EndabrechnungEinwendungen.verfristet` dafür nichts an (offen).

    @key p22/abs2/satz1 -/
def verfristet22 (a : Angelegenheit22) (gegenKostenOderFixpreis : Bool) (altbau : Wertung) (g : Antragsgegenstand22) (k : Fristkalender)
    (legung tag : Datum) (pruefFaehig : Wertung) (l : Option Jahreslesart) : Wertung :=
  if ausgeschlossen39Abs8Z3 altbau g ≠ .nein then .offen
  else if (a == .z6 || a == .z6a) && gegenKostenOderFixpreis then verfristet k legung tag pruefFaehig l else .offen

/-- Welche Behauptung die Überprüfung nach § 13 trägt. -/
inductive Behauptung22 where
  /-- Die Baukostenverrechnung sei nicht vollständig oder nicht richtig. -/
  | unvollstaendigOderUnrichtig
  /-- Leistungen seien nicht oder nicht vollständig erbracht. -/
  | nichtErbrachteLeistungen
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Satz 2: Das besondere Verfahren gilt für einen Antrag nach Z 6, der die Zulässigkeit von Entgelt oder Preis mit der Behauptung
    überprüft, die Berechnung verstoße gegen § 13, ‚weil‘ die Baukostenverrechnung nicht vollständig oder richtig sei oder nicht erbrachte
    Leistungen enthalte (ohne diese Begründung: `none`, offen). Nein: § 22 gilt nach § 39 Abs 8 Z 3 nicht.

    @key p22/abs2/satz2 -/
def verfahrenNach22Abs2 (a : Angelegenheit22) (behauptung : Option Behauptung22) (altbau : Wertung) (g : Antragsgegenstand22) : Wertung :=
  match ausgeschlossen39Abs8Z3 altbau g with
  | .ja => .nein
  | .offen => .offen
  | .nein => if a == .z6 && behauptung.isSome then .ja else .offen

/-- § 22 Abs 2a Satz 1: Bei Verrechnung über einen Generalunternehmer kann die Überprüfung mit der Behauptung nicht erbrachter Leistungen
    begehrt werden; über die andere Behauptung sagt der Satz nichts.

    @key p22/abs2a/satz1 -/
def behauptungGeneralunternehmer22a : Behauptung22 → Wertung
  | .nichtErbrachteLeistungen => .ja
  | .unvollstaendigOderUnrichtig => .offen

/-- Die vorzulegenden Unterlagen. -/
inductive Unterlage22 where
  | endabrechnung
  | vertragspartnerVerzeichnis
  | leistungsverzeichnis
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Z 1 und Abs 2a Z 1: Endabrechnung und Verzeichnis aller Vertragspartner, beim Generalunternehmer dazu das Leistungsverzeichnis.

    @key p22/abs2/z1 p22/abs2a/z1 -/
def unterlagen22 (generalunternehmer : Bool) : List Unterlage22 :=
  [.endabrechnung, .vertragspartnerVerzeichnis] ++ (if generalunternehmer then [.leistungsverzeichnis] else [])

/-- Stand des Verfahrens nach Abs 2. -/
structure Stand22 where
  /-- Es läuft ein Verfahren nach Abs 2 Satz 2 oder Abs 2a. -/
  kostenpruefung : Bool
  /-- Ein Sachverständigenbeweis ist durchzuführen. -/
  sachverstaendigenbeweisErforderlich : Bool
  vorgelegt : List Unterlage22
  aufforderungZugestellt : Option Datum
  beschlussErlassen : Bool
  beschlussRechtskraeftig : Bool

/-- Der nächste Verfahrensschritt. -/
inductive Schritt22 where
  | vorlageAuftragen
  | fehlerAngabeAuftragen
  | fristLaeuft
  | verhandlungUndBeschluss
  | rechtskraftAbwarten
  | kostenvorschuss
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Z 2 und Abs 2a Z 2: letzter Tag der sechs Monate ab Zustellung der Aufforderung; Verfahrens- oder Zivilrechtsregel bleibt offen.

    @key p22/abs2/z2 p22/abs2a/z2 -/
def angabeEnde22 (k : Fristkalender) (aufforderung : Datum) : Ende := endeZpoOderZivil k (Datum.plusMonate aufforderung 6)

/-- § 22 Abs 2 Z 2: Ist eine Angabe (auch eines anderen Vertragspartners) rechtzeitig? -/
def angabeRechtzeitig22 (k : Fristkalender) (aufforderung angabe : Datum) : Wertung :=
  (angabeEnde22 k aufforderung).rechtzeitig (Datum.toTag angabe)

/-- § 22 Abs 2 Z 1 bis 4: die Schritte in ihrer Reihenfolge: Vorlage, Aufforderung zur Fehlerangabe, nach Ablauf der sechs Monate
    Verhandlung und Beschluss, nach dessen Rechtskraft der Kostenvorschuss für den Sachverständigenbeweis. None: kein Verfahren nach Abs 2
    Satz 2 oder Abs 2a, oder nach Rechtskraft ist kein Sachverständigenbeweis durchzuführen (dazu sagt der Text nichts).

    @key p22/abs2/z3 -/
def naechsterSchritt22 (k : Fristkalender) (generalunternehmer : Bool) (s : Stand22) (heute : Datum) : Option Schritt22 :=
  if !s.kostenpruefung then none
  else if !((unterlagen22 generalunternehmer).all (fun u => s.vorgelegt.contains u)) then some .vorlageAuftragen
  else match s.aufforderungZugestellt with
    | none => some .fehlerAngabeAuftragen
    | some a =>
      if (angabeEnde22 k a).spaet < Datum.toTag heute then
        if !s.beschlussErlassen then some .verhandlungUndBeschluss
        else if !s.beschlussRechtskraeftig then some .rechtskraftAbwarten
        else if s.sachverstaendigenbeweisErforderlich then some .kostenvorschuss
        else none
      else some .fristLaeuft

/-- § 22 Abs 2 Z 4: der Kostenvorschuss für den Sachverständigenbeweis: je die Hälfte Bauvereinigung und Einwender; wie ein ungerader Betrag in
    Cent geteilt wird, sagt der Text nicht (none).

    @key p22/abs2/z4 -/
def vorschussHaelften22 (betragCent : Nat) : Option (Nat × Nat) :=
  if betragCent % 2 = 0 then some (betragCent / 2, betragCent / 2) else none

/-! ## § 22 Abs 3: Miteigentümer -/

/-- § 22 Abs 3: Gilt der Verteilungsschlüssel für die Betriebskosten nach § 32 Abs 1 zweiter Satz WEG 2002 auch für die Miteigentümer, haben sie
    in den Angelegenheiten der Z 7 die Rechte und Pflichten nach Abs 4 wie ein Mieter.

    Annahme (Übergangsrecht): Abrechnungsperiode beginnt nach dem 31. Dezember 1997 (Art 4 Abs 1b).

    @key p22/abs3 -/
def miteigentuemerWieMieter22 (schluesselGiltFuerMiteigentuemer : Bool) (a : Angelegenheit22) : Wertung :=
  if schluesselGiltFuerMiteigentuemer && a == .z7 then .ja else .offen

/-! ## § 22 Abs 4: Verfahren -/

/-- Bestimmungen des MRG zum Verfahren. -/
inductive MrgStelle22 where
  | abs2
  | abs2a
  | abs3 (z : Nat)
  | abs4
  | paragraf (nr : Nat)
  | sonstige
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Einleitungssatz: die in ‚§ 37 Abs. 2, Abs. 2a, Abs. 3 Z 1, 6, 8 bis 17, 19 und 20 und Abs. 4 sowie in den §§ 38 bis 40 MRG‘
    genannten Besonderheiten; für nicht genannte Stellen sagt der Satz nichts.

    @key p22/abs4/satz1 -/
def genanntInAbs4 : MrgStelle22 → Bool
  | .abs2 | .abs2a | .abs4 => true
  | .abs3 z => z == 1 || z == 6 || (8 ≤ z && z ≤ 17) || z == 19 || z == 20
  | .paragraf n => 38 ≤ n && n ≤ 40
  | .sonstige => false

/-- Ob die Entscheidung die Interessen eines anderen Mieters unmittelbar berühren könnte: die bloße Möglichkeit genügt; nur abstrakt
    wirtschaftliche Beeinträchtigung ist nach RS0070366 (zu § 37 MRG; hier Analogie, Lesart-Eingabe) keine.

    @key p22/abs4/z1 -/
def unmittelbarBeruehrbar22 (moeglich : Wertung) (nurAbstraktWirtschaftlich analogie70366 : Bool) : Wertung :=
  if nurAbstraktWirtschaftlich then (if analogie70366 then .nein else .offen) else moeglich

/-- § 22 Abs 4 Z 1: Muss der verfahrenseinleitende Antrag auch an andere Mieter zugestellt werden? Nur im Verfahren von Mietern gegen die
    Bauvereinigung; sonst sagt Z 1 nichts.

    @key p22/abs4/z1 -/
def zustellungAnAndere22 (vonMieternGegenBv : Bool) (beruehrbar : Wertung) : Wertung :=
  if vonMieternGegenBv then (match beruehrbar with | .ja => .ja | _ => .offen) else .offen

/-- § 22 Abs 4 Z 1 Halbsatz 2: Gelegenheit zur Teilnahme (‚diesen‘ Mietern, deren Interessen unmittelbar berührt werden könnten): es
    genügt, dass Sachvorbringen noch zulässig erstattet werden kann (wie `WEG.VerfahrenGebuehren.beiziehung52`). Steht die Berührbarkeit
    nicht fest, offen.

    @key p22/abs4/z1 -/
def teilnahmeGewaehrt22 (vonMieternGegenBv : Bool) (beruehrbar : Wertung) (sachvorbringenMoeglich nochZulaessig : Bool) : Wertung :=
  if vonMieternGegenBv then
    (match beruehrbar with
    | .ja => AustrianLawLean.WEG.VerfahrenGebuehren.beiziehung52 sachvorbringenMoeglich nochZulaessig
    | _ => .offen)
  else .offen

/-- § 22 Abs 4 Z 2: Parteistellung anderer Mieter im Verfahren der Bauvereinigung gegen Mieter.

    Annahme (Übergangsrecht): Verfahren nach dem 28. Februar 1997 anhängig gemacht (Art 4 Abs 1c).

    @key p22/abs4/z2 -/
def parteistellungAndere22 (vonBvGegenMieter : Bool) (beruehrbar : Wertung) : Wertung :=
  if vonBvGegenMieter then (match beruehrbar with | .ja => .ja | _ => .offen) else .offen

/-- § 22 Abs 4 Z 3 Satz 1: Anschlag an einer für alle Hausbewohner deutlich sichtbaren Stelle, bei mehreren Stiegenhäusern an entsprechend
    vielen. -/
def anschlagOrtErfuellt22 (deutlichSichtbar : Wertung) (stiegenhaeuser anschlagStellen : Nat) : Wertung :=
  Wertung.und deutlichSichtbar (Wertung.ofBool (decide (1 ≤ anschlagStellen) && decide (stiegenhaeuser ≤ anschlagStellen)))

/-- § 22 Abs 4 Z 3 Satz 1: Anschlag statt Zustellung an die anderen Mieter nach Z 1 (Ermächtigung).

    @key p22/abs4/z3/satz1 -/
def anschlagZustellung22 (andereNachZ1 : Bool) (ort : Wertung) : Wertung :=
  if andereNachZ1 then (match ort with | .ja => .ja | _ => .offen) else .offen

/-- § 22 Abs 4 Z 3 Satz 2: Abnahme des Anschlags frühestens nach 30 Tagen (`WEG.VerfahrenGebuehren.abnahmeZulaessig52`, gleicher Wortlaut);
    ohne Anschlag nach Z 1 sagt der Satz nichts.

    @key p22/abs4/z3/satz2 -/
def abnahmeAnschlag22 (andereNachZ1 : Bool) (anschlag heute : Datum) : Wertung :=
  if andereNachZ1 then AustrianLawLean.WEG.VerfahrenGebuehren.abnahmeZulaessig52 anschlag heute else .offen

/-- § 22 Abs 4 Z 3 Satz 3: Tag des Vollzugs der Zustellung durch Anschlag: beim verfahrenseinleitenden Antrag mit Ablauf der 30 Tage, sonst mit
    dem Anschlag (`MRG.Verfahren.zustellungVollzogen`); ohne Anschlag nach Z 1 keiner.

    @key p22/abs4/z3/satz3 -/
def vollzugAnschlag22 (andereNachZ1 verfahrenseinleitend : Bool) (anschlag : Datum) : Option Datum :=
  if andereNachZ1 then some (AustrianLawLean.MRG.Verfahren.zustellungVollzogen verfahrenseinleitend anschlag) else none

/-- § 22 Abs 4 Z 3 Satz 4: Vorzeitiges Abreißen oder Beschädigen lässt die Gültigkeit unberührt; ob die Zustellung sonst gültig ist, ist
    Eingabe.

    @key p22/abs4/z3/satz4 -/
def zustellungTrotzBeschaedigung22 (angebracht vorzeitigBeschaedigt : Bool) (sonstGueltig : Wertung) : Wertung :=
  AustrianLawLean.WEG.VerfahrenGebuehren.zustellungGueltig52 ⟨angebracht, vorzeitigBeschaedigt⟩ sonstGueltig

/-- § 22 Abs 4 Z 4: Bei Parteistellung von mehr als sechs im Verfahren nach Z 2: Anschlag und individuelle Zustellung an einen vom Gericht
    bestimmten Mieter (Ermächtigung, Grenze `MRG.Verfahren.anschlagMitEinzelzustellung`).

    @key p22/abs4/z4 -/
def anschlagMitEinzel22 (verfahrenNachZ2 : Bool) (parteien : Nat) : Wertung :=
  if verfahrenNachZ2 && AustrianLawLean.MRG.Verfahren.anschlagMitEinzelzustellung parteien then .ja else .offen

/-- § 22 Abs 4 Z 5: Zustellung an die Bauvereinigung auch zu Handen der von ihr bestellten gemeinnützigen Bau- oder Verwaltungsvereinigung.

    @key p22/abs4/z5 -/
def zuHandenZulaessig22 (vonBvBestellt gemeinnuetzig : Bool) : Wertung := if vonBvBestellt && gemeinnuetzig then .ja else .offen

/-- § 22 Abs 4 Z 6: Erstreckung der Rechtskraft antragsstattgebender Sachbeschlüsse über Feststellungsbegehren auf die Mieter, denen der Antrag
    nach Z 1 zugestellt wurde. Sonst sagt Z 6 nichts.

    @key p22/abs4/z6 -/
def rechtskraftErstreckt22 (verfahrenNachZ1 antragStattgegeben feststellungsbegehren zugestelltNachZ1 : Bool) : Wertung :=
  if verfahrenNachZ1 && antragStattgegeben && feststellungsbegehren && zugestelltNachZ1 then .ja else .offen

/-! ## Sätze -/

/-- Alle Ziffern mit ihren Bestimmungen. -/
theorem bestimmungen22_alle :
    bestimmungen22 .z1 = ["14a bis 14c"] ∧ bestimmungen22 .z2a = ["15b", "15c"] ∧ bestimmungen22 .z6a = ["15a", "15d"] ∧
    bestimmungen22 .z9 = ["19 bis 19c"] ∧ bestimmungen22 .z12a = ["15g Abs 4", "15i Abs 4"] ∧ bestimmungen22 .z13a = ["18 Abs 3"] ∧
    (bestimmungen22 .z10).length = 5 ∧ bestimmungen22 .z2 = ["7 MRG"] ∧ bestimmungen22 .z3 = ["8 Abs 2 und 3 MRG"] ∧
    bestimmungen22 .z4 = ["9 MRG", "20 Abs 5"] ∧ bestimmungen22 .z5 = ["13 MRG"] ∧ bestimmungen22 .z6 = ["15", "13 Abs 4 bis 6", "14"] ∧
    bestimmungen22 .z6b = ["16 Abs 4 und 5"] ∧ bestimmungen22 .z6c = ["14 Abs 1 Z 2"] ∧ bestimmungen22 .z7 = ["14 Abs 1", "16"] ∧
    bestimmungen22 .z8 = ["14 Abs 2 bis 4", "14c"] ∧ bestimmungen22 .z11 = ["14d"] ∧ bestimmungen22 .z11a = ["14 Abs 3a"] ∧
    bestimmungen22 .z12 = ["17"] ∧ bestimmungen22 .z13 = ["27 MRG"] ∧ bestimmungen22 .z14 = ["16b MRG"] := by decide

/-- Gericht nur für die genannten Sachen; Z 13 mit seinen Ausnahmen; Abrechnung mit Belegen; Angemessenheit an der Grenze; Einwand aus
    Vereinbarung nur in Z 1 ausgeschlossen. -/
theorem zustaendigkeit22_und_katalog :
    bezirksgerichtEntscheidet22 (some .z6) .nein .endabrechnungBaukosten = .ja ∧ bezirksgerichtEntscheidet22 none .nein .anderer = .offen ∧
    unterZiffer13 .sonstige true = .ja ∧ unterZiffer13 .sonstige false = .offen ∧ unterZiffer13 .nach14Abs1 true = .nein ∧
    unterZiffer13 .nach14Abs9Z2 true = .nein ∧ unterZiffer13 .nach17 true = .nein ∧
    abrechnungGelegt22 true true = true ∧ abrechnungGelegt22 true false = false ∧ abrechnungGelegt22 false true = false ∧
    angemessenZiffer6 500 (some 500) = some true ∧ angemessenZiffer6 501 (some 500) = some false ∧ angemessenZiffer6 1 none = none ∧
    einwandAusVereinbarung22 .z1 .erhaltungspflichtUebernommen = .nein ∧ einwandAusVereinbarung22 .z1 .andereVereinbarung = .offen ∧
    einwandAusVereinbarung22 .z7 .erhaltungspflichtUebernommen = .offen := by decide

/-- § 39 Abs 8 Z 3: nur beim Altbau und nur für die beiden Antragsgegenstände. -/
theorem altbau22_abs8z3 :
    ausgeschlossen39Abs8Z3 .ja .endabrechnungBaukosten = .ja ∧ ausgeschlossen39Abs8Z3 .ja .saldoZum31121978 = .ja ∧
    ausgeschlossen39Abs8Z3 .ja .anderer = .nein ∧ ausgeschlossen39Abs8Z3 .nein .endabrechnungBaukosten = .nein ∧
    ausgeschlossen39Abs8Z3 .offen .endabrechnungBaukosten = .offen ∧
    bezirksgerichtEntscheidet22 (some .z6) .ja .endabrechnungBaukosten = .nein ∧
    bezirksgerichtEntscheidet22 none .ja .saldoZum31121978 = .nein ∧ bezirksgerichtEntscheidet22 (some .z6) .ja .anderer = .ja ∧
    bezirksgerichtEntscheidet22 (some .z6) .offen .endabrechnungBaukosten = .offen ∧
    bezirksgerichtEntscheidet22 (some .z6) .offen .anderer = .ja ∧
    verfahrenNach22Abs2 .z6 (some .unvollstaendigOderUnrichtig) .ja .endabrechnungBaukosten = .nein ∧
    verfahrenNach22Abs2 .z6 (some .unvollstaendigOderUnrichtig) .offen .endabrechnungBaukosten = .offen := by decide

/-- § 18 Abs 3 nur für Z 6 und 6a mit Einwendungen gegen die Kosten; dann wie `WGG.EndabrechnungEinwendungen.verfristet`. -/
theorem verfristet22_wie_18 (k : Fristkalender) (legung tag : Datum) (w : Wertung) (l : Option Jahreslesart) :
    verfristet22 .z6 true .nein .endabrechnungBaukosten k legung tag w l = verfristet k legung tag w l ∧
    verfristet22 .z6a true .ja .anderer k legung tag w l = verfristet k legung tag w l ∧
    verfristet22 .z6 false .nein .anderer k legung tag w l = .offen ∧
    verfristet22 .z7 true .nein .anderer k legung tag w l = .offen ∧
    verfristet22 .z6 true .ja .endabrechnungBaukosten k legung tag w l = .offen ∧
    verfristet22 .z6 true .offen .endabrechnungBaukosten k legung tag w l = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Voraussetzung der Kostenprüfung und die Behauptungen beim Generalunternehmer. -/
theorem kostenpruefung22_voraussetzungen :
    verfahrenNach22Abs2 .z6 (some .unvollstaendigOderUnrichtig) .nein .endabrechnungBaukosten = .ja ∧
    verfahrenNach22Abs2 .z6 (some .nichtErbrachteLeistungen) .nein .anderer = .ja ∧
    verfahrenNach22Abs2 .z6 none .nein .anderer = .offen ∧
    verfahrenNach22Abs2 .z6a (some .nichtErbrachteLeistungen) .nein .anderer = .offen ∧
    behauptungGeneralunternehmer22a .nichtErbrachteLeistungen = .ja ∧
    behauptungGeneralunternehmer22a .unvollstaendigOderUnrichtig = .offen ∧
    unterlagen22 false = [.endabrechnung, .vertragspartnerVerzeichnis] ∧
    unterlagen22 true = [.endabrechnung, .vertragspartnerVerzeichnis, .leistungsverzeichnis] := by decide

/-- Sechs Monate: Ende am Samstag, 6. Juni 2026, rückt auf Montag, den 8.; Ende am Feiertag Christi Himmelfahrt (14. Mai 2026) rückt auf den 15.;
    sonst am Kalendertag. -/
theorem angabe22_grenzen :
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 12, 6⟩ ⟨2026, 6, 8⟩ = .ja ∧
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 12, 6⟩ ⟨2026, 6, 9⟩ = .nein ∧
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 11, 14⟩ ⟨2026, 5, 15⟩ = .ja ∧
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 11, 14⟩ ⟨2026, 5, 16⟩ = .nein ∧
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 10, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    angabeRechtzeitig22 (argKalender .offen) ⟨2025, 10, 1⟩ ⟨2026, 4, 2⟩ = .nein := by decide +kernel

/-- Beispiel: alle Unterlagen vorgelegt. -/
def musterStand22 : Stand22 := ⟨true, true, [.endabrechnung, .vertragspartnerVerzeichnis], some ⟨2025, 10, 1⟩, false, false⟩

/-- Die Schritte nacheinander: fehlende Unterlage, fehlende Aufforderung, laufende Frist (letzter Tag noch), Beschluss, Rechtskraft,
    Vorschuss; beim Generalunternehmer fehlt ohne Leistungsverzeichnis die Vorlage. -/
theorem schritte22 :
    naechsterSchritt22 (argKalender .offen) false { musterStand22 with vorgelegt := [.endabrechnung] } ⟨2026, 5, 1⟩
      = some .vorlageAuftragen ∧
    naechsterSchritt22 (argKalender .offen) true musterStand22 ⟨2026, 5, 1⟩ = some .vorlageAuftragen ∧
    naechsterSchritt22 (argKalender .offen) false { musterStand22 with aufforderungZugestellt := none } ⟨2026, 5, 1⟩
      = some .fehlerAngabeAuftragen ∧
    naechsterSchritt22 (argKalender .offen) false musterStand22 ⟨2026, 4, 1⟩ = some .fristLaeuft ∧
    naechsterSchritt22 (argKalender .offen) false musterStand22 ⟨2026, 4, 2⟩ = some .verhandlungUndBeschluss ∧
    naechsterSchritt22 (argKalender .offen) false { musterStand22 with beschlussErlassen := true } ⟨2026, 4, 2⟩
      = some .rechtskraftAbwarten ∧
    naechsterSchritt22 (argKalender .offen) false { musterStand22 with beschlussErlassen := true, beschlussRechtskraeftig := true }
      ⟨2026, 4, 2⟩ = some .kostenvorschuss ∧
    naechsterSchritt22 (argKalender .offen) false
      { musterStand22 with beschlussErlassen := true, beschlussRechtskraeftig := true, sachverstaendigenbeweisErforderlich := false }
      ⟨2026, 4, 2⟩ = none := by decide +kernel

/-- Ohne Verfahren nach Abs 2 Satz 2 oder Abs 2a gibt es keinen Schritt. -/
theorem schritt22_ohne_verfahren (k : Fristkalender) (gu : Bool) (s : Stand22) (heute : Datum) (h : s.kostenpruefung = false) :
    naechsterSchritt22 k gu s heute = none := by
  simp [naechsterSchritt22, h]

/-- Hälftig; ein ungerader Cent bleibt offen. -/
theorem vorschuss22_haelften :
    vorschussHaelften22 100000 = some (50000, 50000) ∧ vorschussHaelften22 100001 = none ∧ vorschussHaelften22 0 = some (0, 0) := by decide

/-- Miteigentümer nur in Z 7 und nur bei gemeinsamem Schlüssel. -/
theorem miteigentuemer22 :
    miteigentuemerWieMieter22 true .z7 = .ja ∧ miteigentuemerWieMieter22 true .z8 = .offen ∧ miteigentuemerWieMieter22 false .z7 = .offen := by
  decide

/-- Die Liste des MRG: Grenzen der Bereiche; Z 2 bis 5 und 7 sind durch eigene Regeln ersetzt und nicht genannt. -/
theorem mrgListe22_grenzen :
    genanntInAbs4 .abs2 = true ∧ genanntInAbs4 .abs2a = true ∧ genanntInAbs4 .abs4 = true ∧ genanntInAbs4 (.abs3 1) = true ∧
    genanntInAbs4 (.abs3 2) = false ∧ genanntInAbs4 (.abs3 5) = false ∧ genanntInAbs4 (.abs3 6) = true ∧
    genanntInAbs4 (.abs3 7) = false ∧ genanntInAbs4 (.abs3 8) = true ∧ genanntInAbs4 (.abs3 17) = true ∧
    genanntInAbs4 (.abs3 18) = false ∧ genanntInAbs4 (.abs3 19) = true ∧ genanntInAbs4 (.abs3 20) = true ∧
    genanntInAbs4 (.abs3 21) = false ∧ genanntInAbs4 (.paragraf 37) = false ∧ genanntInAbs4 (.paragraf 38) = true ∧
    genanntInAbs4 (.paragraf 40) = true ∧ genanntInAbs4 (.paragraf 41) = false ∧ genanntInAbs4 .sonstige = false := by decide

/-- Beiziehung und Parteistellung: die Richtung des Verfahrens und die Möglichkeit der Berührung; die abstrakt wirtschaftliche Berührung
    mit beiden Lesarten. -/
theorem beteiligung22_faelle :
    unmittelbarBeruehrbar22 .ja false true = .ja ∧ unmittelbarBeruehrbar22 .ja true true = .nein ∧
    unmittelbarBeruehrbar22 .ja true false = .offen ∧ unmittelbarBeruehrbar22 .offen false false = .offen ∧
    zustellungAnAndere22 true .ja = .ja ∧ zustellungAnAndere22 false .ja = .offen ∧ zustellungAnAndere22 true .nein = .offen ∧
    parteistellungAndere22 true .ja = .ja ∧ parteistellungAndere22 false .ja = .offen ∧ parteistellungAndere22 true .offen = .offen ∧
    teilnahmeGewaehrt22 true .ja true true = .ja ∧ teilnahmeGewaehrt22 true .ja true false = .offen ∧
    teilnahmeGewaehrt22 true .ja false true = .offen ∧ teilnahmeGewaehrt22 false .ja true true = .offen ∧
    teilnahmeGewaehrt22 true .offen true true = .offen := by decide

/-- Ohne feststehende Berührbarkeit nie ja und nie nein. -/
theorem teilnahme22_ohne_beruehrbarkeit (v m z : Bool) (b : Wertung) (h : b ≠ .ja) : teilnahmeGewaehrt22 v b m z = .offen := by
  cases b <;> simp_all [teilnahmeGewaehrt22]

/-- Anschlag: Sichtbarkeit und je Stiegenhaus eine Stelle; nur nach Z 1; mindestens 30 Tage; Vollzug. -/
theorem anschlag22_faelle :
    anschlagOrtErfuellt22 .ja 2 2 = .ja ∧ anschlagOrtErfuellt22 .ja 2 1 = .nein ∧ anschlagOrtErfuellt22 .ja 0 0 = .nein ∧
    anschlagOrtErfuellt22 .offen 1 1 = .offen ∧ anschlagZustellung22 true .ja = .ja ∧ anschlagZustellung22 false .ja = .offen ∧
    anschlagZustellung22 true .nein = .offen ∧ abnahmeAnschlag22 true ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .nein ∧
    abnahmeAnschlag22 true ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧ abnahmeAnschlag22 false ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .offen ∧
    vollzugAnschlag22 true true ⟨2026, 3, 1⟩ = some ⟨2026, 3, 31⟩ ∧ vollzugAnschlag22 true false ⟨2026, 3, 1⟩ = some ⟨2026, 3, 1⟩ ∧
    vollzugAnschlag22 false true ⟨2026, 3, 1⟩ = none ∧ zustellungTrotzBeschaedigung22 true true .ja = .ja ∧
    zustellungTrotzBeschaedigung22 false true .ja = .offen := by decide +kernel

/-- Das Beschädigen ändert nichts am Ergebnis. -/
theorem beschaedigung22_ohne_einfluss (a b : Bool) (s : Wertung) :
    zustellungTrotzBeschaedigung22 a b s = zustellungTrotzBeschaedigung22 a false s := rfl

/-- Einzelzustellung erst ab sieben; Zustellung zu Handen; Rechtskraft nur bei allen vier Merkmalen. -/
theorem zustellung22_und_rechtskraft :
    anschlagMitEinzel22 true 7 = .ja ∧ anschlagMitEinzel22 true 6 = .offen ∧ anschlagMitEinzel22 false 7 = .offen ∧
    zuHandenZulaessig22 true true = .ja ∧ zuHandenZulaessig22 true false = .offen ∧ zuHandenZulaessig22 false true = .offen ∧
    rechtskraftErstreckt22 true true true true = .ja ∧ rechtskraftErstreckt22 false true true true = .offen ∧
    rechtskraftErstreckt22 true false true true = .offen ∧ rechtskraftErstreckt22 true true false true = .offen ∧
    rechtskraftErstreckt22 true true true false = .offen := by decide

end AustrianLawLean.WGG.BezirksgerichtsVerfahren22
