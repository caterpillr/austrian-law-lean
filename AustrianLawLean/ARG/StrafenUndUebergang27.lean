import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Strafen und Übergangsrecht (§§ 27 bis 34 ARG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Arbeitsruhegesetz (ARG, Gesetzesnummer `10008541`): § 27 (`NOR40243262`), § 28 (`NOR12100016`), § 29 (`NOR12100017`), § 30 (`NOR12100018`), § 31 (`NOR12113615`), § 32 (`NOR40042433`), § 32a
(`NOR12113682`), § 32b (`NOR40269391`), § 33 (`NOR40206218`), § 33a (`NOR40269392`), § 34 (`NOR40243265`); die Fassung von § 27 gilt seit 1. Juni 2022. Frühere Fassung von § 27 (18.
Februar 2016 bis 31. Mai 2022), historisch: § 27 (`NOR40177212`).

Zitate:
* **§ 27 ARG:**
  * § 27 Abs 1: „Arbeitgeber, die den §§ 3, 4, 5 Abs. 1 und 2, §§ 6, 6a, 7, 8 und 9 Abs. 1 bis 3 und 5 oder den §§ 10 bis 22b, 22c zweiter Satz, 22f sowie 24 bis 25a zuwiderhandeln, sind, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 72 Euro bis 2 180 Euro, im Wiederholungsfall von 145 Euro bis 2 180 Euro zu bestrafen.“
  * § 27 Abs 2: „Ebenso sind Arbeitgeberinnen bzw. Arbeitgeber zu bestrafen, die die wöchentliche Ruhezeit gemäß Art. 8 Abs. 6 bis 8a der Verordnung (EG) Nr. 561/2006 nicht gewähren oder die Aufzeichnungspflichten gemäß Art. 12 dieser Verordnung verletzen.“
  * § 27 Abs 2a: „Ebenso sind Arbeitgeberinnen und Arbeitgeber zu bestrafen, die in Bezug auf wöchentliche Ruhezeiten den Bestimmungen der EU-Teilabschnitte FTL oder Q einschließlich österreichischer Durchführungsvorschriften zuwiderhandeln.“
  * § 27 Abs 2b: „Abweichend von Abs. 1 sind Arbeitgeber, sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde im Wiederholungsfall mit einer Geldstrafe von 218 Euro bis 3 600 Euro zu bestrafen, wenn die wöchentliche Ruhezeit weniger als 24 Stunden betragen hat, soweit nicht eine kürzere Ruhezeit zulässig ist.“
  * § 27 Abs 2c: „Sind Übertretungen gemäß Abs. 2 nach Anhang III der Richtlinie 2006/22/EG als 1. leichte Übertretungen eingestuft oder in diesem Anhang nicht erwähnt, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro; 2. schwerwiegende Übertretungen eingestuft, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 200 Euro bis 2 180 Euro, im Wiederholungsfall von 250 Euro bis 3 600 Euro; 3. sehr schwerwiegende Übertretungen eingestuft, sind die Arbeitgeberinnen und Arbeitgeber mit einer Geldstrafe von 300 Euro bis 2 180 Euro, im Wiederholungsfall von 350 Euro bis 3 600 Euro, zu bestrafen.“
  * § 27 Abs 3: „Besteht bei einer Bezirksverwaltungsbehörde der Verdacht einer Zuwiderhandlung durch ein Organ einer Gebietskörperschaft, so hat die Behörde, wenn es sich um ein Organ des Bundes oder eines Landes handelt, eine Anzeige an das oberste Organ, welchem das der Zuwiderhandlung verdächtigte Organ untersteht, in allen anderen Fällen aber eine Anzeige an die Aufsichtsbehörde zu erstatten.“
  * § 27 Abs 4: „Im Falle des § 22a Abs. 1 zweiter Satz genügt abweichend von § 44a Z 2 des Verwaltungsstrafgesetzes 1991 (VStG), BGBl. Nr. 52, als Angabe der verletzten Verwaltungsvorschrift die Angabe des entsprechenden Gebotes oder Verbotes der Verordnung (EG) Nr. 561/2006.“
  * § 27 Abs 5: „Wurden Verwaltungsübertretungen nach den Abs. 1 und 2 nicht im Inland begangen, gelten sie an jenem Ort begangen, an dem sie festgestellt wurden.“
* **§ 28 ARG:**
  * § 28 Abs 1: „Bei Inkrafttreten dieses Bundesgesetzes bestehende für die Arbeitnehmer günstigere Regelungen in Kollektivverträgen, Arbeits-(Dienst-)Ordnungen, Betriebsvereinbarungen oder Arbeitsverträgen werden durch dieses Bundesgesetz nicht berührt.“
  * § 28 Abs 2 Satz 1: „Bei Inkrafttreten dieses Bundesgesetzes bestehende Bestimmungen in Kollektivverträgen in Angelegenheiten, die durch Kollektivvertrag abweichend geregelt werden können, gelten als solche abweichende Regelungen.“
  * § 28 Abs 2 Satz 2: „Bestehende kollektivvertragliche Ansprüche können auf Ansprüche gemäß § 19 Abs. 2 Z 3, § 20 Abs. 2 Z 3, § 21 Abs. 2 Z 3 und § 22 Abs. 2 Z 3 nur insoweit angerechnet werden, als dadurch die Belastung der Arbeit während der wöchentlichen Ruhezeit nicht aber Mehrarbeit oder andere Arbeitserschwernisse abgegolten werden.“
  * § 28 Abs 3: „Bestehende kollektivvertragliche Ansprüche können auf Ansprüche gemäß § 9 Abs. 5 nur insoweit angerechnet werden, als dadurch die Belastung der Feiertagsarbeit nicht aber Mehrarbeit oder andere Arbeitserschwernisse abgegolten werden.“
* **§ 33a ARG:**
  * § 33a Abs 26: „§ 21 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 127/2017 tritt mit 1. Jänner 2018 in Kraft; gleichzeitig tritt § 21 Abs. 2 Z 3 außer Kraft.“
  * § 33a Abs 28 Satz 1: „Bestimmungen in Normen der kollektiven Rechtsgestaltung, die nur für Arbeitnehmer, die den evangelischen Kirchen AB und HB, der Altkatholischen Kirche oder der Evangelisch-methodistischen Kirche angehören, Sonderregelungen für den Karfreitag vorsehen, sind unwirksam und künftig unzulässig.“
  * § 33a Abs 28 Satz 2: „Dies gilt auch für Arbeitnehmer gemäß § 1 Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Verordnung zum Gesetz, die Einstufung nach Anhang III der
Richtlinie 2006/22/EG und die Verjährung nach § 31 VStG (`VStG.Verjaehrung`) sind nicht Teil dieses Moduls.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. VwGH, Norm ‚ARG §27‘: 55 Treffer, die ersten 20 gelesen; ‚ARG §28‘: 0 Treffer. VfGH, Norm ‚ArbeitsruheG §27‘:
2 Treffer (beide gelesen), ‚ARG §27‘: 0. Justiz, Norm ‚ARG §28‘ bis ‚§34‘: je 0 Treffer. VwGH, Suchworte ‚Arbeitsruhegesetz
Wiederholungsfall‘: 0 Treffer.

* VwGH 8. Oktober 1992, 90/19/0491, `ECLI:AT:VWGH:1992:1990190491.X01`: »Für die Auffassung, ein Verstoß gegen die wöchentliche Ruhezeit sei nicht rechtswidrig, wenn nur in der folgenden Arbeitswoche Ersatzruhe gewährt werde, findet sich im ARG kein Anhaltspunkt«.
* VwGH 9. Juli 1992, 91/19/0270, `ECLI:AT:VWGH:1992:1991190270.X01`: »Die Zuwiderhandlung besteht in der Beschäftigung des jeweiligen Arbeitnehmers unter Verletzung einer Arbeitszeitvorschrift«.
  Normadressat ist der Arbeitgeber (zur Vertretung Berufene, verantwortliche Beauftragte, Bevollmächtigte), nicht der Arbeitnehmer.
* VwGH 27. April 1995, 95/11/0012, `ECLI:AT:VWGH:1995:1995110012.X02`: »Ein aktives Tun ist zur Strafbarkeit nicht erforderlich.«
* VwGH 24. Februar 1998, 97/11/0188, `ECLI:AT:VWGH:1998:1997110188.X07`: Überschreitung der Wochenarbeitszeit und Nichtgewährung der Wochenruhe sind zwei Delikte.
* VwGH 23. April 1996, 95/11/0411, `ECLI:AT:VWGH:1996:1995110411.X01`: Das Fehlen eines Kontrollsystems fällt dem Arbeitgeber nur zur Last, wenn Verstöße geschehen sind und
  das System sie hätte verhindern können.
* VwGH 14. Jänner 1993, 92/18/0503, `ECLI:AT:VWGH:1993:1992180503.X01`: Die Sorge um das Unternehmen ist bei Verstößen gegen Arbeitnehmerschutz kein Milderungsgrund.
* VwGH 16. Juni 2014, 2012/11/0159, `ECLI:AT:VWGH:2014:2012110159.X01`: Zur Umschreibung der Tat im Straferkenntnis (Sonntage, Samstage nach 15 Uhr).
* VwGH 29. März 2011, 2009/11/0067, `ECLI:AT:VWGH:2011:2009110067.X01`: Verfolgungshandlung; die Judikatur zum AZG gilt auch für das ARG.
* VfGH 11. Oktober 1993, B 239/92, `ECLI:AT:VFGH:1993:B239.1992`: Strafen wegen Samstagarbeit nach 13 Uhr im Großhandel verletzen nicht den Gleichheitssatz.
* VfGH 27. November 1987, B 1231/86, `ECLI:AT:VFGH:1987:B1231.1986`: Gegen § 27 Abs 1 mit § 7 bestehen keine Bedenken.
* VwGH 8. Oktober 1987, 87/08/0087, `ECLI:AT:VWGH:1987:1987080087.X01`: »Als Ort der Begehung der Straftat nach § 27 Abs 1 ArbeitsruheG ist im Falle der Anordnung
  vorschriftswidriger Arbeiten der Ort anzusehen, an welchem oder von welchem aus die Anordnung gegeben wurde«. Das betrifft Taten im Inland;
  für Taten im Ausland gilt heute § 27 Abs 5.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 27 Abs 2b spricht nur von der wöchentlichen Ruhezeit unter 24 Stunden, nicht von der verletzten Vorschrift. Das Modell wendet ihn nur bei
  Vorschriften an, die die Wochenruhe selbst betreffen (§§ 3, 4, 5 Abs 1 und 2, 10 bis 22b, 22f); bei Ersatzruhe, Rufbereitschaft, Feiertagen,
  Vermerken, Aushang und Aufzeichnungen bleibt es beim Rahmen des Abs 1. Ein anderes Modell des erhöhten Rahmens gibt es im Projekt nicht:
  `OeZG.Offenhaltezeiten.strafrahmenArg27` rechnet nur den Rahmen des Abs 1.
* § 27 Abs 2 und 2a sagen ‚ebenso‘ sind Arbeitgeber zu bestrafen, nennen aber keinen Betrag. Das Modell nimmt für Abs 2a den Rahmen des Abs 1;
  für Abs 2 gilt der Rahmen des Abs 2c.
* § 28 Abs 2 nennt § 20 Abs 2 Z 3 (§ 20 ist seit 1. November 2010 weggefallen) und § 21 Abs 2 Z 3 (seit 1. Jänner 2018 außer Kraft). Diese
  Verweise gehen ins Leere.
* § 33a Abs 29 verlangt eine Wahl ‚binnen drei Monaten nach Inkrafttreten dieses Bundesgesetzes‘, gemeint ist offenbar die Novelle BGBl. I
  Nr. 22/2019; das Modell rechnet die Frist nicht (sie ist 2019 abgelaufen).

## Befunde

* **Höhe der Strafe (`arg_strafe_rahmen`):** 72 bis 2 180 Euro, im Wiederholungsfall ab 145 Euro. Blieb die wöchentliche Ruhe unter 24
  Stunden und war das nicht zulässig, sind es im Wiederholungsfall 218 bis 3 600 Euro, aber nur bei Vorschriften zur Wochenruhe selbst.
* **Nicht jeder Paragraph ist strafbar (`arg_strafe_wer`):** Die §§ 22d, 22e und der erste Satz des § 22c stehen nicht in § 27 Abs 1.
* **Lenker-Verstöße (`arg_strafe_vo561`):** Nach der Einstufung der EU-Richtlinie, bei sehr schweren bis 3 600 Euro im Wiederholungsfall.
* **Karfreitag (`arg_karfreitag_sonderregel`):** Kollektive Sonderregeln nur für bestimmte Kirchen sind unwirksam.
* **Verweise ins Leere (`arg_anrechnung_verweise_leer`):** Die Anrechnung nach § 28 Abs 2 trifft heute nur noch §§ 19 und 22.

**Annahmen:** Beträge in Cent. Die Wiederholung und eine strengere Strafe nach anderen Vorschriften sind Eingaben. Die Subsidiarität wird auf die
Strafen nach Abs 2 und 2a erstreckt (Lesart zu ‚ebenso‘). Vor dem ältesten gelesenen Stand keine Antwort.

## Nicht modelliert

* @nicht-modelliert p29/t1: Übergang von 1984, Frist abgelaufen.
* @nicht-modelliert p30/abs1: Übergang für 1984 anhängige Verfahren und frühere Taten.
* @nicht-modelliert p30/abs2: Übergang für 1984 anhängige Verfahren und frühere Taten.
* @nicht-modelliert p31/abs1/satz1: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z1: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z2: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z3: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z4: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z5: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z6: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z7: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z8: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z9: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z10: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z11: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z12: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z13: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z14: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z15: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z16: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs1/z17: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs2/satz1: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs2/z1: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs2/z2: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs2/z3: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p31/abs3: Aufhebung alter Vorschriften, ohne Rechengröße.
* @nicht-modelliert p32/abs1/satz1: Weitergeltung bis spätestens 18 Monate nach 1984, abgelaufen.
* @nicht-modelliert p32/abs1/satz2: Weitergeltung bis spätestens 18 Monate nach 1984, abgelaufen.
* @nicht-modelliert p32/abs2: Überleitung von Verordnungen des Landeshauptmanns; ob solche noch bestehen, ist nicht geprüft.
* @nicht-modelliert p32a/t1: Dynamische Verweisung auf andere Bundesgesetze.
* @nicht-modelliert p32b/t1/satz1: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z1: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z2: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z3: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z4: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z5: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z6: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z7: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z8: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p32b/z9: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert p28/abs1: Günstigkeitsvergleich bestehender Regelungen im Einzelfall.
* @nicht-modelliert p28/abs2/satz1: Überleitung von Kollektivvertragsbestimmungen von 1984, ohne Rechengröße.
* @nicht-modelliert p33/abs1: Inkrafttreten 1984; kein Ergebnis hängt an einem Tag vor 2000.
* @nicht-modelliert p33/abs2/satz1: Inkrafttreten 1984; kein Ergebnis hängt an einem Tag vor 2000.
* @nicht-modelliert p33/abs2/satz2: Inkrafttreten 1984; kein Ergebnis hängt an einem Tag vor 2000.
* @nicht-modelliert p33a/abs1: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs3/satz1: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs3/satz2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs4: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs5: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs7: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs8: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs9: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs10/satz1: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs10/satz2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs11: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs13: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs14/satz2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs15: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs17: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs18: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs19: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs20: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs21/satz1: Inkrafttreten zu § 22c und zur Vollziehung; der Fahrtenschreiber-Stichtag wird nicht gerechnet.
* @nicht-modelliert p33a/abs21/satz2: Inkrafttreten zu § 22c und zur Vollziehung; der Fahrtenschreiber-Stichtag wird nicht gerechnet.
* @nicht-modelliert p33a/abs24/satz2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs25/satz1: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs25/satz2: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs27: Inkrafttretens- oder Außerkrafttretensbestimmung, deren Stichtag in keine Rechenregel dieses Pakets eingeht.
* @nicht-modelliert p33a/abs29/satz1: Wahlrecht zum Urlaubsantritt, Frist 2019 abgelaufen.
* @nicht-modelliert p33a/abs29/satz2: Wahlrecht zum Urlaubsantritt, Frist 2019 abgelaufen.
* @nicht-modelliert p33a/abs31/satz2: Anmerkung des RIS zu einer Novelle.
* @nicht-modelliert p33a/abs31/satz3: Anmerkung des RIS zu einer Novelle.
* @nicht-modelliert p34/abs1/satz1: Vollziehungsklausel.
* @nicht-modelliert p34/abs1/z1: Vollziehungsklausel.
* @nicht-modelliert p34/abs1/z2: Vollziehungsklausel.
* @nicht-modelliert p34/abs1/z3: Vollziehungsklausel.
* @nicht-modelliert p34/abs1/z4: Vollziehungsklausel.
* @nicht-modelliert p34/abs2: Vollziehungsklausel.
* Die Stichtage des § 33a Abs 6, Abs 12, Abs 14 Satz 1, Abs 23, Abs 24 Satz 1 und Abs 31 Satz 1 werden in den Modulen zu den §§ 19 und 22a bis
  22d gerechnet (`ARG.KollektivvertragRuhezeit19`, `ARG.LenkerWochenruhe22a`).
* Die Höhe der Strafe im Einzelfall (Ermessen), Strafbemessung und Verjährung nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 bis 34 ARG, VwGH 90/19/0491, 91/19/0270, 95/11/0012, 97/11/0188 | `arg_strafe_rahmen`, `arg_strafe_wer`, `arg_strafe_vo561`, `arg_karfreitag_sonderregel`, `arg_anrechnung_verweise_leer`

set_option autoImplicit false

namespace AustrianLawLean.ARG.StrafenUndUebergang27

open Grundlagen (Datum)

/-! ## § 27: Strafen -/

/-- Verletzte Vorschrift im Sinn des § 27 Abs 1. -/
inductive Pflicht where
  | p3
  | p4
  | p5Abs1oder2
  | p5Uebrige
  | p6
  | p6a
  | p7
  | p8
  | p9Abs1bis3oder5
  | p9Abs4
  | p10bis22b
  | p22cSatz1
  | p22cSatz2
  | p22d
  | p22e
  | p22f
  | p24bis25a
  | andere
  deriving DecidableEq, Repr

/-- § 27 Abs 1: Nennt die Strafnorm diese Vorschrift?
    @key p27/abs1 -/
def Pflicht.erfasst : Pflicht → Bool
  | .p5Uebrige | .p9Abs4 | .p22cSatz1 | .p22d | .p22e | .andere => false
  | _ => true

/-- § 27 Abs 2b: Betrifft die Vorschrift die Wochenruhe selbst? Die §§ 3, 4 und 5 Abs 1 und 2 (Wochenend-, Wochen- und Schichtruhe), 10 bis
    22b (Ausnahmen und Regelungen zur Wochenruhe) und 22f (Samstag). Nicht: Ersatzruhe, Rufbereitschaft, Feiertage, Vermerke, Aushang,
    Aufzeichnungen. -/
def Pflicht.betrifftWochenruhe : Pflicht → Bool
  | .p3 | .p4 | .p5Abs1oder2 | .p10bis22b | .p22f => true
  | _ => false

/-- Einstufung eines Verstoßes gegen Abs 2 nach Anhang III der Richtlinie 2006/22/EG. -/
inductive Einstufung where
  | leicht
  | nichtErwaehnt
  | schwerwiegend
  | sehrSchwerwiegend
  deriving DecidableEq, Repr

/-- Der angelastete Verstoß. `ruhe`: Dauer der wöchentlichen Ruhe in Minuten und ob eine so kurze Ruhe zulässig war (Abs 2b), sonst `none`. -/
inductive Verstoss where
  | abs1 (pflicht : Pflicht) (ruhe : Option (Nat × Bool))
  | abs2 (einstufung : Einstufung)
  | abs2a
  deriving DecidableEq, Repr

/-- Tag, ab dem die älteste gelesene Fassung des § 27 gilt (§ 33a Abs 22).
    @key p33a/abs22 -/
def gelesenAb : Datum := ⟨2016, 2, 18⟩

/-- Tag, ab dem § 27 Abs 2 die Art 8 Abs 6 bis 8a und Art 12 der Verordnung nennt (§ 33a Abs 30).
    @key p33a/abs30/satz1
    @key p33a/abs30/satz2 -/
def abs2NeuAb : Datum := ⟨2022, 6, 1⟩

/-- § 27 Abs 2c: Rahmen je Einstufung.
    @key p27/abs2c/satz1
    @key p27/abs2c/z1
    @key p27/abs2c/z2
    @key p27/abs2c/z3
    @key p27/abs2c/s1 -/
def rahmenAbs2c (e : Einstufung) (wiederholung : Bool) : Nat × Nat :=
  match e with
  | .leicht | .nichtErwaehnt => if wiederholung then (14500, 181500) else (7200, 181500)
  | .schwerwiegend => if wiederholung then (25000, 360000) else (20000, 218000)
  | .sehrSchwerwiegend => if wiederholung then (35000, 360000) else (30000, 218000)

/-- § 27 Abs 2b: Wiederholung, wöchentliche Ruhe unter 24 Stunden und keine zulässige kürzere Ruhe: 218 bis 3 600 Euro.
    @key p27/abs2b -/
def abs2bGreift (wiederholung : Bool) (ruhe : Option (Nat × Bool)) : Bool :=
  wiederholung && (match ruhe with | some (m, kuerzerZulaessig) => decide (m < 24 * 60) && !kuerzerZulaessig | none => false)

/-- § 27 Abs 1 bis 2c: Strafrahmen in Cent. Abs 2b greift nur bei Vorschriften, die die Wochenruhe selbst betreffen. `none`: § 27 erfasst den
    Fall nicht (andere Vorschrift strenger, Pflicht nicht genannt, Zeit vor der gelesenen Fassung). Für Abs 2 gilt das vor dem 1. Juni 2022:
    Die Vorfassung (engerer Tatbestand, Art 8 Abs 6 bis 7 und Art 12 Satz 2 der Verordnung) wurde gelesen, wird aber nicht gerechnet.
    @key p27/abs2
    @key p27/abs2a -/
def strafrahmen27 (tag : Datum) (v : Verstoss) (wiederholung strengereStrafe : Bool) : Option (Nat × Nat) :=
  if strengereStrafe || Datum.lt tag gelesenAb then none
  else match v with
    | .abs1 p ruhe =>
      if p.erfasst then
        some (if p.betrifftWochenruhe && abs2bGreift wiederholung ruhe then (21800, 360000) else OeZG.Offenhaltezeiten.strafrahmenArg27 wiederholung)
      else none
    | .abs2 e => if Datum.lt tag abs2NeuAb then none else some (rahmenAbs2c e wiederholung)
    | .abs2a => some (OeZG.Offenhaltezeiten.strafrahmenArg27 wiederholung)

/-- Verdächtiges Organ nach § 27 Abs 3. -/
inductive Organ where
  | bundOderLand
  | sonstigeGebietskoerperschaft
  | keinOrgan
  deriving DecidableEq, Repr

/-- Wohin die Anzeige geht. -/
inductive Anzeigestelle where
  | oberstesOrgan
  | aufsichtsbehoerde
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Anzeige bei Verdacht gegen ein Organ einer Gebietskörperschaft: beim Bund und bei Ländern an das oberste Organ, sonst an die
    Aufsichtsbehörde. Ohne Organ sagt der Absatz nichts.
    @key p27/abs3 -/
def anzeigeAn : Organ → Option Anzeigestelle
  | .bundOderLand => some .oberstesOrgan
  | .sonstigeGebietskoerperschaft => some .aufsichtsbehoerde
  | .keinOrgan => none

/-- § 27 Abs 4: Im Fall des § 22a Abs 1 Satz 2 genügt als verletzte Vorschrift die Angabe des Gebots der Verordnung (`some true`).
    @key p27/abs4 -/
def angabeAusreichend (fall22aSatz2 gebotDerVerordnungGenannt : Bool) : Option Bool :=
  if fall22aSatz2 && gebotDerVerordnungGenannt then some true else none

/-- § 27 Abs 5: Verstöße nach Abs 1 und 2, die nicht im Inland begangen wurden, gelten dort begangen, wo sie festgestellt wurden
    (`some true`). Abs 2a wird nicht genannt.
    @key p27/abs5 -/
def tatortIstFeststellungsort (v : Verstoss) (imInland : Bool) : Option Bool :=
  match v, imInland with
  | .abs1 _ _, false => some true
  | .abs2 _, false => some true
  | _, _ => none

/-! ## § 28: Anrechnung alter Kollektivvertragsansprüche -/

/-- Die Abgeltungen des § 28 Abs 2. -/
inductive Abgeltung where
  | p19
  | p20
  | p21
  | p22
  deriving DecidableEq, Repr

/-- § 20 samt Überschrift entfiel (§ 33a Abs 16).
    @key p33a/abs16 -/
def p20Weg : Datum := ⟨2010, 11, 1⟩

/-- § 21 Abs 2 Z 3 trat außer Kraft (§ 33a Abs 26). -/
def p21z3Weg : Datum := ⟨2018, 1, 1⟩

/-- § 28 Abs 2 Satz 2: Wie viel eines beim Inkrafttreten (1. Juli 1984) bestehenden Kollektivvertragsanspruchs (`anspruchCent`) wird auf die
    Abgeltung der Ersatzruhe angerechnet? Höchstens der Teil, der die Arbeit in der Wochenruhe abgilt (`fuerRuhearbeitCent`), nicht Mehrarbeit
    oder andere Erschwernisse. `none`: Anspruch war nicht bestehend, die Abgeltungsnorm ist weggefallen, oder vor 2000.
    @key p28/abs2/satz2 -/
def anrechenbarAufAbgeltung (tag : Datum) (norm : Abgeltung) (bestandBeiInkrafttreten : Bool) (anspruchCent fuerRuhearbeitCent : Nat) :
    Option Nat :=
  if !bestandBeiInkrafttreten || decide (tag.jahr < 2000) then none
  else if norm = .p20 && !Datum.lt tag p20Weg then none
  else if norm = .p21 && !Datum.lt tag p21z3Weg then none
  else some (min anspruchCent fuerRuhearbeitCent)

/-- § 28 Abs 3: Auf Ansprüche nach § 9 Abs 5 (Feiertagsarbeit) wird nur der Teil eines damals bestehenden Anspruchs angerechnet, der die
    Belastung der Feiertagsarbeit abgilt.
    @key p28/abs3 -/
def anrechenbarAufFeiertagsentgelt (bestandBeiInkrafttreten : Bool) (anspruchCent fuerFeiertagsarbeitCent : Nat) : Option Nat :=
  if bestandBeiInkrafttreten then some (min anspruchCent fuerFeiertagsarbeitCent) else none

/-! ## § 33a Abs 28: Karfreitag -/

/-- Tag, ab dem Abs 28 gilt (BGBl. I Nr. 22/2019; Inkrafttreten wie bei § 7a, siehe `FeiertagsruheG/Feiertage`). -/
def karfreitagAb : Datum := ⟨2019, 3, 22⟩

/-- § 33a Abs 28: Sonderregeln für den Karfreitag, die kollektivrechtlich nur für Angehörige der genannten Kirchen gelten, sind unwirksam
    (`some true`), auch für die vom Gesetz Ausgenommenen. Für andere Regeln sagt der Absatz nichts.
    @key p33a/abs28/satz1
    @key p33a/abs28/satz2 -/
def karfreitagSonderregelUnwirksam (tag : Datum) (kollektiveNorm nurFuerGenannteKirchen : Bool) : Option Bool :=
  if !Datum.lt tag karfreitagAb && kollektiveNorm && nurFuerGenannteKirchen then some true else none

/-! ## Sätze -/

/-- Rahmen nach Abs 1 und 2b, an der 24-Stunden-Grenze. -/
theorem arg_strafe_rahmen :
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) false false = some (7200, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) true false = some (14500, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p4 (some (24 * 60 - 1, false))) true false = some (21800, 360000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p4 (some (24 * 60, false))) true false = some (14500, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p4 (some (24 * 60 - 1, true))) true false = some (14500, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p4 (some (0, false))) false false = some (7200, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) false true = none ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p24bis25a (some (600, false))) true false = some (14500, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 (some (600, false))) true false = some (21800, 360000) ∧
    strafrahmen27 ⟨2016, 2, 17⟩ (.abs1 .p3 none) false false = none ∧
    strafrahmen27 ⟨2016, 2, 18⟩ (.abs1 .p3 none) false false = some (7200, 218000) := by
  decide +kernel

/-- Abs 2b nur bei Vorschriften zur Wochenruhe selbst. -/
theorem arg_strafe_wochenruhe_selbst :
    Pflicht.betrifftWochenruhe .p3 = true ∧ Pflicht.betrifftWochenruhe .p4 = true ∧ Pflicht.betrifftWochenruhe .p5Abs1oder2 = true ∧
    Pflicht.betrifftWochenruhe .p10bis22b = true ∧ Pflicht.betrifftWochenruhe .p22f = true ∧
    Pflicht.betrifftWochenruhe .p5Uebrige = false ∧ Pflicht.betrifftWochenruhe .p6 = false ∧ Pflicht.betrifftWochenruhe .p6a = false ∧
    Pflicht.betrifftWochenruhe .p7 = false ∧ Pflicht.betrifftWochenruhe .p8 = false ∧
    Pflicht.betrifftWochenruhe .p9Abs1bis3oder5 = false ∧ Pflicht.betrifftWochenruhe .p22cSatz2 = false ∧
    Pflicht.betrifftWochenruhe .p24bis25a = false ∧ Pflicht.betrifftWochenruhe .andere = false := by
  decide

/-- Welche Vorschriften § 27 Abs 1 erfasst. -/
theorem arg_strafe_wer :
    Pflicht.erfasst .p3 = true ∧ Pflicht.erfasst .p4 = true ∧ Pflicht.erfasst .p5Abs1oder2 = true ∧ Pflicht.erfasst .p5Uebrige = false ∧
    Pflicht.erfasst .p6 = true ∧ Pflicht.erfasst .p6a = true ∧ Pflicht.erfasst .p7 = true ∧ Pflicht.erfasst .p8 = true ∧
    Pflicht.erfasst .p9Abs1bis3oder5 = true ∧ Pflicht.erfasst .p9Abs4 = false ∧ Pflicht.erfasst .p10bis22b = true ∧
    Pflicht.erfasst .p22cSatz1 = false ∧ Pflicht.erfasst .p22cSatz2 = true ∧ Pflicht.erfasst .p22d = false ∧
    Pflicht.erfasst .p22e = false ∧ Pflicht.erfasst .p22f = true ∧ Pflicht.erfasst .p24bis25a = true ∧ Pflicht.erfasst .andere = false ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p22d none) false false = none := by
  decide +kernel

/-- Verstöße gegen die Verordnung (EG) Nr. 561/2006 nach Schwere; davor und die Flugregeln. -/
theorem arg_strafe_vo561 :
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .leicht) false false = some (7200, 181500) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .nichtErwaehnt) true false = some (14500, 181500) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .schwerwiegend) false false = some (20000, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .schwerwiegend) true false = some (25000, 360000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .sehrSchwerwiegend) false false = some (30000, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .sehrSchwerwiegend) true false = some (35000, 360000) ∧
    strafrahmen27 ⟨2022, 5, 31⟩ (.abs2 .leicht) false false = none ∧
    strafrahmen27 ⟨2022, 6, 1⟩ (.abs2 .leicht) false false = some (7200, 181500) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ .abs2a true false = some (14500, 218000) ∧
    strafrahmen27 ⟨2026, 9, 6⟩ (.abs2 .leicht) false true = none := by
  decide +kernel

/-- Anzeige, Angabe der Vorschrift und Tatort. -/
theorem arg_strafe_verfahren :
    anzeigeAn .bundOderLand = some .oberstesOrgan ∧ anzeigeAn .sonstigeGebietskoerperschaft = some .aufsichtsbehoerde ∧
    anzeigeAn .keinOrgan = none ∧
    angabeAusreichend true true = some true ∧ angabeAusreichend false true = none ∧ angabeAusreichend true false = none ∧
    tatortIstFeststellungsort (.abs1 .p3 none) false = some true ∧ tatortIstFeststellungsort (.abs2 .leicht) false = some true ∧
    tatortIstFeststellungsort .abs2a false = none ∧ tatortIstFeststellungsort (.abs1 .p3 none) true = none := by
  decide

/-- Anrechnung alter Ansprüche; bei den weggefallenen Normen kein Anwendungsfall mehr. -/
theorem arg_anrechnung_verweise_leer :
    anrechenbarAufAbgeltung ⟨2026, 9, 6⟩ .p19 true 10000 6000 = some 6000 ∧
    anrechenbarAufAbgeltung ⟨2026, 9, 6⟩ .p22 true 5000 6000 = some 5000 ∧
    anrechenbarAufAbgeltung ⟨2026, 9, 6⟩ .p19 false 10000 6000 = none ∧
    anrechenbarAufAbgeltung ⟨2026, 9, 6⟩ .p20 true 10000 6000 = none ∧
    anrechenbarAufAbgeltung ⟨2026, 9, 6⟩ .p21 true 10000 6000 = none ∧
    anrechenbarAufAbgeltung ⟨2010, 10, 31⟩ .p20 true 10000 6000 = some 6000 ∧
    anrechenbarAufAbgeltung ⟨2010, 11, 1⟩ .p20 true 10000 6000 = none ∧
    anrechenbarAufAbgeltung ⟨2017, 12, 31⟩ .p21 true 10000 6000 = some 6000 ∧
    anrechenbarAufAbgeltung ⟨2018, 1, 1⟩ .p21 true 10000 6000 = none ∧
    anrechenbarAufAbgeltung ⟨1999, 12, 31⟩ .p19 true 10000 6000 = none ∧
    anrechenbarAufFeiertagsentgelt true 10000 6000 = some 6000 ∧ anrechenbarAufFeiertagsentgelt true 4000 6000 = some 4000 ∧
    anrechenbarAufFeiertagsentgelt false 10000 6000 = none := by
  decide +kernel

/-- Karfreitag: unwirksam ab 22. März 2019, nur für kollektive Sonderregeln der genannten Kirchen. -/
theorem arg_karfreitag_sonderregel :
    karfreitagSonderregelUnwirksam ⟨2026, 4, 3⟩ true true = some true ∧
    karfreitagSonderregelUnwirksam ⟨2019, 3, 22⟩ true true = some true ∧
    karfreitagSonderregelUnwirksam ⟨2019, 3, 21⟩ true true = none ∧
    karfreitagSonderregelUnwirksam ⟨2026, 4, 3⟩ false true = none ∧
    karfreitagSonderregelUnwirksam ⟨2026, 4, 3⟩ true false = none := by
  decide +kernel

/-- Die Anrechnung wird ab 2000 gerechnet. -/
theorem arg_anrechnung_ab_2000 : anrechenbarAufAbgeltung ⟨2000, 1, 1⟩ .p19 true 10000 6000 = some 6000 := by
  decide +kernel

end AustrianLawLean.ARG.StrafenUndUebergang27
