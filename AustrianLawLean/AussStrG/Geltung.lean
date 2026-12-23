import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Zeitliches Regime des AußStrG (§§ 199, 202, 203, 207c bis 207q)

Ob eine Bestimmung der §§ 0 bis 35 an einem Tag in der gelesenen Fassung gilt, entscheidet allein `Geltung.stand`; die anderen Module geben ohne die gelesene Fassung kein Ergebnis. Maßgeblicher Tag ist der in § 203 bzw. § 207h genannte Anknüpfungstag, sonst der Tag der Verfahrenshandlung. Spätere Pakete erweitern `fassungAb` und die Übergangsregeln.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 199 (`NOR40079150`), § 202 (`NOR40046830`), § 203 (`NOR40046831`), § 207c (`NOR40105098`), § 207d (`NOR40105200`), § 207g (`NOR40120171`), § 207h (`NOR40124993`), § 207m (`NOR40192644`), § 207o (`NOR40204952`), § 207q (`NOR40254144`).

Zitate:


* § 199 AußStrG: „(1) Dieses Bundesgesetz tritt am 1. Jänner 2005 in Kraft. Es ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor dem In-Kraft-Treten anhängig geworden sind. (2) § 122 Abs. 3 und 4, § 123 Abs. 1 Z 6 und 7, § 124 Abs. 1, § 126 Abs. 1, 3 und 4, § 127 und § 130 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2006 treten mit 1. Juli 2007 in Kraft. Sie sind – soweit im Folgenden nicht anderes bestimmt wird – auch auf Verfahren anzuwenden, die vor dem In-Kraft-Treten dieses Bundesgesetzes anhängig geworden sind.“
* § 202 AußStrG: „Dieses Bundesgesetz ist auf vor dem In-Kraft-Treten dieses Bundesgesetzes anhängig gewordene Streitigkeiten in Angelegenheiten, die statt im streitigen Verfahren nunmehr im Verfahren außer Streitsachen durchzusetzen wären, nicht anzuwenden.“
* § 203 AußStrG: „(1) Die Bestimmungen über die Vertretung im Rekursverfahren und im Revisionsrekursverfahren (§ 6) sind nur dann anzuwenden, wenn das Datum der angefochtenen Entscheidung nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Vertretung im Rechtsmittelverfahren weiter anzuwenden. (2) Die Bestimmungen über die Anfechtbarkeit der Entscheidung über die Verfahrenshilfe (§ 7 Abs. 1) sind nur dann anzuwenden, wenn das Datum der Entscheidung über den Antrag nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Anfechtbarkeit solcher Entscheidungen weiter anzuwenden. (3) Die Bestimmungen über die Zurücknahme des Antrags (§ 11) sind nur dann anzuwenden, wenn der Antrag nach dem 31. Dezember 2004 bei Gericht eingelangt ist. Auf alle bereits vorher eingelangten Anträge sind die bisher in Geltung gestandenen Vorschriften über die Zurücknahme eines Antrags weiter anzuwenden. (4) Die Bestimmungen über die Bekanntmachung von Edikten (§ 24 Abs. 3) sind nur dann anzuwenden, wenn das Datum der bekannt zu machenden Entscheidung nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Edikte sind die bisher in Geltung gestandenen Vorschriften über die Bekanntmachung weiter anzuwenden. (5) Die Bestimmungen über die Unterbrechung und das Ruhen (§§ 25 bis 28) sind nur dann anzuwenden, wenn der den Stillstand auslösende Umstand nach dem 31. Dezember 2004 eingetreten ist. Auf alle vorher eingetretenen Umstände sind die bisher in Geltung gestandenen Vorschriften weiter anzuwenden. (6) Die Bestimmungen über die Beschlusswirkungen und die vorläufige Vollstreckbarkeit (§§ 43 und 44) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt. Für alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Beschlusswirkungen und Vollstreckbarkeit weiter anzuwenden. (7) Die Bestimmungen über den Rekurs und den Revisionsrekurs mit Ausnahme des § 52 (§§ 45 bis 51 und 53 bis 71) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Rechtsmittel weiter anzuwenden. § 52 ist bereits ab In-Kraft-Treten dieses Bundesgesetzes anzuwenden. (8) Die Bestimmungen über das Abänderungsverfahren (§§ 72 bis 77) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz, deren Abänderung beantragt wird, nach dem 31. Dezember 2004 liegt. (9) Die Bestimmungen über den Kostenersatz sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig wurde. Auf alle vorher anhängig gewordenen Verfahren sind die bisher in Geltung gestandenen Vorschriften über den Kostenersatz weiter anzuwenden. (10) Die Bestimmungen über Vollstreckung und Zwangsmittel (§§ 79 und 80) sind nur dann anzuwenden, wenn das Vollstreckungsverfahren oder die Durchsetzung der Verfügung nach dem 31. Dezember 2004 eingeleitet wurde. Auf alle anderen Verfahren zur Durchsetzung von außerstreitigen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Vollziehung weiter anzuwenden.“
* § 207c AußStrG: „§§ 4, 5, 35 und 83 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2009 treten mit 1. April 2009 in Kraft.“
* § 207d AußStrG: „§§ 7, 10a und § 35 in der Fassung des 2. Gewaltschutzgesetzes, BGBl. I Nr. 40/2009, treten mit 1. Juni 2009 in Kraft.“
* § 207g AußStrG: „Die §§ 25 Abs. 1 und 154 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
* § 207h AußStrG: „Die §§ 10 und 46 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Juli 2011 in Kraft. Die §§ 23 und 47 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Mai 2011 in Kraft. § 10 in der Fassung des genannten Bundesgesetzes ist auf Schriftsätze anzuwenden, die nach dem 30. Juni 2011 bei Gericht einlangen. § 46 in der Fassung des Budgetbegleitgesetzes 2011 ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. Juni 2011 liegt. § 47 in der Fassung des Budgetbegleitgesetzes 2011 ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. April 2011 liegt.“
* § 207m AußStrG: „(1) Die §§ 4, 6 Abs. 2, 13, 19, 20, 82, 102 Abs. 3, 116a bis 131c, 131e, 131g, 132, 132a, 133 bis 141, 145a und 154 samt Überschriften sowie die Überschrift des 10. Abschnittes in der Fassung des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), treten, soweit im Folgenden nichts anderes bestimmt ist, mit 1. Juli 2018 in Kraft und sind auf Verfahren anzuwenden, die nach dem 30. Juni 2018 anhängig sind oder anhängig werden. (2) Die §§ 6 Abs. 3, 88, 90, 102 Abs. 3, 105, 106, 106a, 107a, 110, 133 Abs. 3, 135 Abs. 1 und 140 in der Fassung des Art. 6 Z 3 2. ErwSchG treten mit dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft. (3) Ein im Zeitpunkt des Inkrafttretens des 2. ErwSchG anhängiges Verfahren über die Bestellung eines Sachwalters ist nach den §§ 116a bis 126 in der Fassung des 2. ErwSchG in erster Instanz fortzusetzen; ein in höherer Instanz anhängiges Verfahren ist – wenn noch Entscheidungsgrundlagen fehlen – dem Erstgericht zu überweisen und von diesem so fortzusetzen, als ob das Rechtsmittelgericht die Entscheidung aufgehoben und das Verfahren an die erste Instanz zurückverwiesen hätte. Es liegt im Ermessen des Gerichts, ob es den Erwachsenenschutzverein (§ 1 ErwSchVG) mit einer Abklärung im Sinn des § 117a beauftragt. Ist ein einstweiliger Sachwalter bestellt, so ist er mit Inkrafttreten des 2. ErwSchG einstweiliger Erwachsenenvertreter. (4) Für im Zeitpunkt des Inkrafttretens des 2. ErwSchG anhängige Verfahren auf Änderung, Übertragung oder Beendigung der Sachwalterschaft gilt Abs. 3 sinngemäß.“
* § 207o AußStrG: „§§ 5, 120, 126, 128, 135, 137, 156, 157, 167, 176, 178 und 181 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, treten mit 1. August 2018 in Kraft.“
* § 207q AußStrG: „§ 18 Abs. 2 und 3, § 30 Abs. 2, § 31 Abs. 6, § 78 Abs. 4, § 95 Abs. 2, § 107 Abs. 1 Z 2a, § 118 Abs. 4, § 120a, § 121 Abs. 6 und § 131 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft.“

@nicht-modelliert p199/abs2: Inkrafttreten der Verlassenschaftsbestimmungen 2007 (Paket 8).
@nicht-modelliert p203/abs6: Übergangsrecht der Beschlüsse, Rechtsmittel, Kosten und Vollstreckung (Paket 8).
@nicht-modelliert p203/abs7: Übergangsrecht der Beschlüsse, Rechtsmittel, Kosten und Vollstreckung (Paket 8).
@nicht-modelliert p203/abs8: Übergangsrecht der Beschlüsse, Rechtsmittel, Kosten und Vollstreckung (Paket 8).
@nicht-modelliert p203/abs9: Übergangsrecht der Beschlüsse, Rechtsmittel, Kosten und Vollstreckung (Paket 8).
@nicht-modelliert p203/abs10: Übergangsrecht der Beschlüsse, Rechtsmittel, Kosten und Vollstreckung (Paket 8).
@nicht-modelliert p207h/t1/satz4: § 46 (Rekursfrist, Paket 2).
@nicht-modelliert p207h/t1/satz5: § 47 (Paket 2).
@nicht-modelliert p207m/abs2: Inkrafttreten anderer Bestimmungen (Pakete 3 bis 6).
@nicht-modelliert p207m/abs3: Übergang laufender Sachwalterschaftsverfahren (Paket 5).
@nicht-modelliert p207m/abs4: Übergang laufender Änderungsverfahren (Paket 5).

## Rechtsprechung

Zum Übergangsrecht der §§ 199 und 203 (Justiz, § 203: 11 Treffer, alle abgefragt):
* § 203, OGH **RS0120055** (`ECLI:AT:OGH0002:2005:RS0120055`, 7Ob90/05v; 6Ob134/24k; 2024-08-27): »In Verfahren, in denen einander Anträge zweier oder mehrerer Parteien gegenüberstehen können, müssen sich die Parteien im Revisionsrekursverfahren anwaltlich vertreten lassen, wenn das Datum der angefochtenen Entscheidung nach dem 31.12.2004 liegt.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Geltung.stand`: beim Revisionsrekurs zählt das Datum der angefochtenen Entscheidung.
* § 203, OGH **RS0121471** (`ECLI:AT:OGH0002:2006:RS0121471`, 1Ob202/06x; 9Ob113/06t; 6Ob290/07a; 2018-03-22): »Die Übergangsbestimmung des § 205 AußStrG betrifft trotz ihrer uneingeschränkten Formulierung nur die besonderen Regeln der §§ 143 bis 185 AußStrG zum Verlassenschaftsverfahren im III. Hauptstück des Gesetzes; demnach bleiben die Übergangsbestimmungen zum I. Hauptstück des Gesetzes unberührt und sind gemäß § 203 Abs 7 AußStrG die neuen Regeln über den Rekurs und den Revisionsrekurs anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. 12. 2004 liegt; dies bezieht sich auch auf die Anfechtbarkeitsregeln (so schon: 6 Ob 76/06d, 6 Ob 55/06s und 8 Ob 6/06z).« Einordnung: nicht modelliert: § 205 betrifft das Verlassenschaftsverfahren (Paket 8).

## Annahmen

* Für §§, deren heutige Fassung nach 2005 begann, ist der Zeitraum davor `fruehereFassung`: Die Vorfassungen sind nicht gelesen, auch für Absätze, die die Novelle nicht geändert hat (§ 207q ändert bei § 18 nur Abs 2 und 3, bei § 30 Abs 2, bei § 31 Abs 6): Dann kein Ergebnis.
* Bei § 18 ist der Anfang 14. Juli 2023 (§ 207q); das RIS führt das heutige Dokument ab 20. Juli 2023, die Fassung davor lautet gleich.
* Wo § 203 einen anderen Tag nennt als den Tag der Verfahrenshandlung, ist er Eingabe der jeweiligen Funktion.

## Nicht modelliert

* **Übergangsbestimmungen späterer Pakete:** § 203 Abs 6 bis 10, §§ 204, 205 bis 207b, 207e, 207f, 207i bis 207n, 207p, 207r, 207s, 208 (Paket 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 199, 202, 203, 207c bis 207q AußStrG (Geltungsbeginn, Übergangsrecht, ein gemeinsames Zeitregime für die späteren Pakete) | `stand_grenzen`, `nurGeltend_vor_inkrafttreten`

namespace AustrianLawLean.AussStrG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Welches Recht am Anknüpfungstag gilt. -/
inductive Stand where
  /-- Die hier gelesene, geltende Fassung der Bestimmung. -/
  | geltendeFassung
  /-- Das AußStrG gilt, die Bestimmung aber in einer früheren, nicht gelesenen Fassung. -/
  | fruehereFassung
  /-- Vor dem 1. Jänner 2005: das AußStrG 1854, nicht modelliert. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens des AußStrG (§ 199 Abs 1 Satz 1).
    * @key 20003047/p199/abs1/satz1 -/
def inkrafttreten : Datum := ⟨2005, 1, 1⟩

/-- Ab wann die gelesene Fassung der Bestimmung gilt (§ 199, §§ 207c bis 207q; Beginn laut RIS-Dokument). Bei § 18 ist der Tag der des § 207q für Abs 2 und 3
    (14. Juli 2023); das RIS führt das heute geltende Dokument ab 20. Juli 2023, der Text des Dokuments davor stimmt überein. § 10a: `fassungAb10a`.
    * @key 20003047/p207c/t1
    * @key 20003047/p207d/t1
    * @key 20003047/p207g/t1
    * @key 20003047/p207h/t1/satz1-2
    * @key 20003047/p207m/abs1
    * @key 20003047/p207o/t1
    * @key 20003047/p207q/t1 -/
def fassungAb (paragraph : Nat) : Datum :=
  match paragraph with
  | 4 | 6 | 13 | 19 | 20 => ⟨2018, 7, 1⟩
  | 5 => ⟨2018, 8, 1⟩
  | 7 | 35 => ⟨2009, 6, 1⟩
  | 10 => ⟨2011, 7, 1⟩
  | 18 | 30 | 31 => ⟨2023, 7, 14⟩
  | 23 => ⟨2011, 5, 1⟩
  | 25 => ⟨2010, 8, 1⟩
  | _ => inkrafttreten

/-- Ab wann § 10a gilt (§ 207d).
    * @key 20003047/p207d/t1 -/
def fassungAb10a : Datum := ⟨2009, 6, 1⟩

/-- **Die eine Funktion, die über das zeitliche Regime entscheidet.** `tag` ist der Anknüpfungstag der Bestimmung. Regel (§ 199 Abs 1 Satz 2): Das Gesetz gilt auch
    für Verfahren, die vorher anhängig waren; maßgeblich ist dann der Tag der Verfahrenshandlung. Abweichend nach § 203: § 6 das Datum der angefochtenen Entscheidung
    (Abs 1), § 7 Abs 1 das Datum der Entscheidung über den Antrag (Abs 2), § 11 das Einlangen des Antrags (Abs 3), § 24 Abs 3 das Datum der bekannt zu machenden
    Entscheidung (Abs 4), §§ 25 bis 28 der Eintritt des Umstands, der den Stillstand auslöst (Abs 5); § 10 der Eingang des Schriftsatzes (§ 207h).
    * @key 20003047/p199/abs1/satz2
    * @key 20003047/p203/abs1
    * @key 20003047/p203/abs2
    * @key 20003047/p203/abs3
    * @key 20003047/p203/abs4
    * @key 20003047/p203/abs5
    * @key 20003047/p207h/t1/satz3 -/
def stand (paragraph : Nat) (tag : Datum) : Stand :=
  if tag.lt inkrafttreten then .altesRecht
  else if tag.lt (fassungAb paragraph) then .fruehereFassung
  else .geltendeFassung

/-- Ein Ergebnis nur, wenn am Anknüpfungstag die gelesene Fassung gilt; sonst kein Ergebnis (`none`). -/
def nurGeltend {α : Type} (paragraph : Nat) (tag : Datum) (ergebnis : α) : Option α :=
  if stand paragraph tag = .geltendeFassung then some ergebnis else none

/-- **§ 202:** Ist das AußStrG auf eine Angelegenheit anzuwenden, die vor seinem Inkrafttreten als Streitigkeit anhängig geworden ist und nun im
    Außerstreitverfahren durchzusetzen wäre? Dann nicht (`ausgeschlossen`); für andere Fälle regelt § 202 nichts.
    * @key 20003047/p202/t1 -/
def aufAlteStreitsacheAnwendbar (nunAusserstreitsache : Bool) (anhaengigSeit : Datum) : Ausgang :=
  if nunAusserstreitsache && anhaengigSeit.lt inkrafttreten then .ausgeschlossen else .nichtGeregelt

/-- Am 31. Dezember 2004 noch altes Recht, am 1. Jänner 2005 die gelesene Fassung, soweit die Bestimmung seither unverändert ist. -/
theorem stand_inkrafttreten :
    stand 8 ⟨2004, 12, 31⟩ = .altesRecht ∧ stand 8 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 6 ⟨2005, 1, 1⟩ = .fruehereFassung := by decide

/-- Jede spätere Fassung beginnt an ihrem Tag, nicht einen Tag davor. -/
theorem stand_grenzen :
    stand 4 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 4 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 6 ⟨2018, 7, 1⟩ = .geltendeFassung ∧ stand 13 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 19 ⟨2018, 6, 30⟩ = .fruehereFassung ∧
    stand 20 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 20 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 5 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 5 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 7 ⟨2009, 5, 31⟩ = .fruehereFassung ∧ stand 35 ⟨2009, 6, 1⟩ = .geltendeFassung ∧
    stand 10 ⟨2011, 6, 30⟩ = .fruehereFassung ∧ stand 10 ⟨2011, 7, 1⟩ = .geltendeFassung ∧
    stand 18 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 18 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 30 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 31 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 23 ⟨2011, 4, 30⟩ = .fruehereFassung ∧ stand 23 ⟨2011, 5, 1⟩ = .geltendeFassung ∧
    stand 25 ⟨2010, 7, 31⟩ = .fruehereFassung ∧ stand 25 ⟨2010, 8, 1⟩ = .geltendeFassung ∧
    fassungAb10a = ⟨2009, 6, 1⟩ := by decide

/-- Vor dem Inkrafttreten gibt es für keine Bestimmung ein Ergebnis. -/
theorem nurGeltend_vor_inkrafttreten {α : Type} (p : Nat) (e : α) : nurGeltend p ⟨2004, 12, 31⟩ e = none := by
  have h : stand p ⟨2004, 12, 31⟩ = .altesRecht := by
    have : (⟨2004, 12, 31⟩ : Datum).lt inkrafttreten = true := by decide
    simp [stand, this]
  simp [nurGeltend, h]

theorem nurGeltend_beispiele :
    nurGeltend 6 ⟨2026, 3, 1⟩ (1 : Nat) = some 1 ∧ nurGeltend 6 ⟨2018, 6, 30⟩ (1 : Nat) = none := by decide

theorem alteStreitsache_beispiele :
    aufAlteStreitsacheAnwendbar true ⟨2004, 12, 31⟩ = .ausgeschlossen ∧ aufAlteStreitsacheAnwendbar true ⟨2005, 1, 1⟩ = .nichtGeregelt ∧
    aufAlteStreitsacheAnwendbar false ⟨2004, 12, 31⟩ = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Geltung
