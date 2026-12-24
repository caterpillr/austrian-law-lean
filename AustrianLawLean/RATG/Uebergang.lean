import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen zum RATG: ab welchem Ereignis welches Recht gilt

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): Art. 4 (`NOR40024210`), Art. 5 (`NOR40016674`), Art. 10 § 2 (`NOR40047128`), Art. 10 § 2 (`NOR40073647`), Art. 11 § 13 (`NOR40114651`), Art. 11 § 15 (`NOR40115353`), Art. 12 (`NOR40229301`), Art. 16 (`NOR40095127`), Art. 16 (`NOR40058258`), Art. 17 § 16 (`NOR40095128`), Art. 17 § 17 (`NOR40095129`), Art. 96 (`NOR40022114`).

Zitate:
* Art 4 Z 2 (BGBl. I Nr. 132/2001): „Die Art. I Z 1 bis 14 und 16 bis 23 (§§ 1, 10, 11, 12, 14, 23, 23a und 25 sowie TP 1, TP 2, TP 3 A, TP 3 B, TP 3 C, TP 3, TP 4, TP 5, TP 6, TP 7, TP 8 und TP 9 Rechtsanwaltstarifgesetz) sind auf Leistungen der Rechtsanwälte anzuwenden, die nach dem 31. Dezember 2001 bewirkt werden.“
* Art 4 Z 3: „Der Art. I Z 15 (TP 3 D Rechtsanwaltstarifgesetz) ist auf Verfahren anzuwenden, bei denen der Scheidungsantrag nach dem 31. Dezember 2001 bei Gericht eingebracht wird.“
* Art 5 Z 8 (BGBl. I Nr. 71/1999): „Art. II Z 1 bis 7 und 9 (§§ 9 Abs. 3, 10 und 16 sowie TP 1, TP 2, TP 3 B, TP 3 C und Anm. 5 zu TP 3 Rechtsanwaltstarifgesetz) sind auf Leistungen der Rechtsanwälte anzuwenden, die nach dem 31. Mai 1999 bewirkt werden.“
* Art 5 Z 9: „Art. II Z 8 (TP 3D Rechtsanwaltstarifgesetz) ist auf Verfahren anzuwenden, bei denen der Scheidungsantrag nach dem 31. Mai 1999 bei Gericht eingebracht wurde.“
* Art 10 § 2 Abs 4 (BGBl. I Nr. 113/2003): „§§ 3, 4, 5 Abs. 1, 7, 8, 10 Z 2 und 3, 11, 12, 16, 22 und 23 sowie Tarifpost 1, Tarifpost 2 und Tarifpost 3 einschließlich der Anmerkungen zu Tarifpost 3 des Rechtsanwaltstarifgesetzes in der Fassung dieses Bundesgesetzes sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist.“
* Art 10 § 2 (BGBl. I Nr. 8/2006): „Die Artikel 4 und 5 sind auf Eingaben anzuwenden, die nach dem 31. Dezember 2006 bei Gericht eingebracht werden.“
* Art 11 § 13 (BGBl. I Nr. 141/2009): „Tarifpost 4 Abschnitt I Z 4 lit. d RATG (Art. 9) ist auf Verfahren über Kostenbeschwerden anzuwenden, in denen die Kostenbeschwerde nach dem 31. Dezember 2009 bei Gericht eingebracht wurde.“
* Art 16 Abs 1 (BGBl. I Nr. 128/2004): „Dieses Bundesgesetz tritt, sofern nicht anderes angeordnet ist, mit 1. Jänner 2005 in Kraft.“
* Art 16 Abs 5: „Art. XII Z 2 (§ 23 Abs. 6 RATG) und Art. XIV (§ 44 DSt) treten mit 1. Dezember 2004 in Kraft.“
* Art 17 § 16 (BGBl. I Nr. 111/2007): „§ 11 RATG (Art. XII) ist auf alle Kostenbestimmungsverfahren beziehungsweise alle Kostenrekursverfahren anzuwenden, in denen der Antrag auf Kostenbestimmung beziehungsweise der Kostenrekurs nach dem 31. Dezember 2007 bei Gericht eingebracht worden ist.“
* Art 17 § 17: „Tarifpost 2 Abschnitt I Z 1 lit. c und Tarifpost 3 A Abschnitt III RATG (Art. XII) sind auf Anwaltsleistungen anzuwenden, die nach dem 31. Dezember 2007 erbracht worden sind.“
* Art 96 Z 26 (BGBl. I Nr. 98/2001): „Art. 76 (RATG) sowie die §§ 521 und 521a ZPO in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn die angefochtene Entscheidung nach diesem Zeitpunkt ergangen ist.“

## Rechtsprechung

Keine abgefragt: Die Bestimmungen nennen Stichtage und Ereignisse ausdrücklich.

## Spannungen

Keine.

## Befunde

* **Befund:** Die Übergangsbestimmungen knüpfen an verschiedene Ereignisse an: Leistung, Anhängigkeit der Sache, Einbringung des Antrags, Erlassung der angefochtenen Entscheidung (`ratgUebergang_stichtage`). Jede nennt nur bestimmte Bestimmungen, etwa § 11 oder TP 4 Abschnitt I Z 4 lit d; für die übrigen sagt sie nichts (`ratgUebergang_ausserhalb`).

## Annahmen

* BGBl. I Nr. 98/2001 wurde am 7. August 2001 kundgemacht; das RATG in dieser Fassung gilt seit dem 8. August 2001.
* Der Gegenstand je Regel ist die Liste der Bestimmungen, die die Übergangsbestimmung nennt; außerhalb davon gibt `neuesRecht` keine
  Antwort. Art 96 nennt nur Art 76 (RATG), dessen Ziel laut Anmerkung § 11 und die Anlage 1 sind; Art 16 Abs 1 (BGBl. I Nr. 128/2004)
  steht im RIS zu § 23; Art 10 § 2 (BGBl. I Nr. 8/2006) nennt die Art 4 und 5 jener Novelle, im RIS zu § 23a.

## Nicht modelliert

* Art 10 § 2 Abs 1 (BGBl. I Nr. 113/2003): sonst gilt das Gesetz auch für anhängige Verfahren; im Modell nur als Regel für die in Abs 4 nicht genannten Bestimmungen.
* @nicht-modelliert 10002143/art4/z1: Inkrafttreten ohne eigene Regel neben Z 2.
* @nicht-modelliert 10002143/art4/z3/satz2: Verweisung auf andere Rechtsvorschriften.
* @nicht-modelliert 10002143/art5/t1/satz1: Verweisung auf andere Rechtsvorschriften.
* @nicht-modelliert 10002143/art5/z9/satz2: Verweisung auf andere Rechtsvorschriften.
* @nicht-modelliert 10002143/art10p2@NOR40047128/abs1/satz2: Aufhebungsvermerk zu anderen Rechtsvorschriften.
* @nicht-modelliert 10002143/art11p15/t1: sprachliche Gleichbehandlung, keine Regel.
* @nicht-modelliert 10002143/art12/t1: Notifikationshinweis, keine Regel.
* @nicht-modelliert 10002143/art16@NOR40095127/t1/satz1: Umsetzungshinweis, keine Regel.
* @nicht-modelliert 10002143/art16@NOR40095127/z1: Umsetzungshinweis, keine Regel.
* @nicht-modelliert 10002143/art16@NOR40095127/z2/satz1: Umsetzungshinweis, keine Regel.
* @nicht-modelliert 10002143/art16@NOR40095127/z2/satz2: Umsetzungshinweis, keine Regel.
* @nicht-modelliert 10002143/art16@NOR40058258/abs1/satz2: andere Rechtsvorschriften.
* @nicht-modelliert 10002143/art16@NOR40058258/abs5/satz2: § 44 DSt, andere Rechtsvorschrift.
* @nicht-modelliert 10002143/art16@NOR40058258/abs6: Vollziehungsklausel.
* @nicht-modelliert 10002143/art96/z1/satz2: andere Rechtsvorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen zum RATG | `ratgUebergang_stichtage`, `ratgUebergang_ausserhalb`

namespace AustrianLawLean.RATG.Uebergang

open AustrianLawLean.Grundlagen

/-- Woran eine Übergangsbestimmung anknüpft. -/
inductive Ereignis where
  | leistung
  | anhaengigkeit
  | einbringung
  | angefochteneEntscheidung
  | inkrafttreten
  deriving DecidableEq, Repr

inductive Regel where
  | art96of2001
  | art5of1999Leistungen
  | art5of1999Scheidung
  | art4of2001Leistungen
  | art4of2001Scheidung
  | art16of2004
  | art16Abs5Par23Abs6
  | art10of2003
  | art10of2006
  | art17Par16
  | art17Par17
  | art11Par13
  deriving DecidableEq, Repr

/-- Der erste Tag, an dem das neue Recht gilt, und das Ereignis, auf das er sich bezieht (Gegenstand: `gegenstand`).
@key 10002143/art4/z2
@key 10002143/art4/z3/satz1
@key 10002143/art5/z8
@key 10002143/art5/z9/satz1
@key 10002143/art10p2@NOR40047128/abs1/satz1
@key 10002143/art10p2@NOR40047128/abs4/satz1
@key 10002143/art10p2@NOR40047128/abs4/satz2
@key 10002143/art10p2@NOR40073647/t1
@key 10002143/art11p13/t1
@key 10002143/art16@NOR40058258/abs1/satz1
@key 10002143/art16@NOR40058258/abs5/satz1
@key 10002143/art17p16/t1
@key 10002143/art17p17/t1
@key 10002143/art96/z1/satz1
@key 10002143/art96/z26/satz1
@key 10002143/art96/z26/satz2 -/
def grenze : Regel → Datum × Ereignis
  | .art96of2001 => (⟨2001, 8, 8⟩, .angefochteneEntscheidung)
  | .art5of1999Leistungen => (⟨1999, 6, 1⟩, .leistung)
  | .art5of1999Scheidung => (⟨1999, 6, 1⟩, .einbringung)
  | .art4of2001Leistungen => (⟨2002, 1, 1⟩, .leistung)
  | .art4of2001Scheidung => (⟨2002, 1, 1⟩, .einbringung)
  | .art16of2004 => (⟨2005, 1, 1⟩, .inkrafttreten)
  | .art16Abs5Par23Abs6 => (⟨2004, 12, 1⟩, .inkrafttreten)
  | .art10of2003 => (⟨2005, 1, 1⟩, .anhaengigkeit)
  | .art10of2006 => (⟨2007, 1, 1⟩, .einbringung)
  | .art17Par16 => (⟨2008, 1, 1⟩, .einbringung)
  | .art17Par17 => (⟨2008, 1, 1⟩, .leistung)
  | .art11Par13 => (⟨2010, 1, 1⟩, .einbringung)

/-- Die Bestimmungen des RATG, auf die eine Übergangsregel sich beziehen kann. `tp2LitC` ist TP 2 Abschnitt I Z 1 lit c, `tp3AIII`
    TP 3 A Abschnitt III, `tp4LitD` TP 4 Abschnitt I Z 4 lit d. -/
inductive Bestimmung where
  | p1 | p3 | p4 | p5Abs1 | p7 | p8 | p9Abs3 | p10 | p10Z2und3 | p11 | p12 | p14 | p16 | p22 | p23 | p23Abs6 | p23a | p25
  | tp1 | tp2 | tp2LitC | tp3 | tp3A | tp3AIII | tp3B | tp3C | tp3D | tp3Anm5 | tp3Anmerkungen | tp4 | tp4LitD | tp5 | tp6 | tp7
  | tp8 | tp9
  deriving DecidableEq, Repr

/-- Der Gegenstand der Übergangsregel: die Bestimmungen, die sie nennt.

* Art 96 Z 26: die Änderungen durch Art 76 (RATG) jener Novelle, laut Anmerkung zu § 11 und Anlage 1.
* Art 5 Z 8: §§ 9 Abs 3, 10 und 16, TP 1, TP 2, TP 3 B, TP 3 C, Anm 5 zu TP 3; Z 9: TP 3 D.
* Art 4 Z 2: §§ 1, 10, 11, 12, 14, 23, 23a und 25, TP 1 bis TP 9 (ohne TP 3 D); Z 3: TP 3 D.
* Art 16 Abs 1 (BGBl. I Nr. 128/2004): § 23; Abs 5: § 23 Abs 6.
* Art 10 § 2 Abs 4 (BGBl. I Nr. 113/2003): §§ 3, 4, 5 Abs 1, 7, 8, 10 Z 2 und 3, 11, 12, 16, 22 und 23, TP 1 bis TP 3 samt Anmerkungen.
* Art 10 § 2 (BGBl. I Nr. 8/2006): Art 4 und 5 jener Novelle (§ 23a).
* Art 17 § 16: § 11; § 17: TP 2 I Z 1 lit c und TP 3 A III.
* Art 11 § 13: TP 4 I Z 4 lit d. -/
def gegenstand : Regel → List Bestimmung
  | .art96of2001 => [.p11, .tp1, .tp2, .tp2LitC, .tp3, .tp3A, .tp3AIII, .tp3B, .tp3C, .tp3D, .tp3Anm5, .tp3Anmerkungen, .tp4, .tp4LitD,
      .tp5, .tp6, .tp7, .tp8, .tp9]
  | .art5of1999Leistungen => [.p9Abs3, .p10, .p10Z2und3, .p16, .tp1, .tp2, .tp2LitC, .tp3B, .tp3C, .tp3Anm5]
  | .art5of1999Scheidung => [.tp3D]
  | .art4of2001Leistungen => [.p1, .p10, .p10Z2und3, .p11, .p12, .p14, .p23, .p23Abs6, .p23a, .p25, .tp1, .tp2, .tp2LitC, .tp3, .tp3A,
      .tp3AIII, .tp3B, .tp3C, .tp4, .tp4LitD, .tp5, .tp6, .tp7, .tp8, .tp9]
  | .art4of2001Scheidung => [.tp3D]
  | .art16of2004 => [.p23]
  | .art16Abs5Par23Abs6 => [.p23Abs6]
  | .art10of2003 => [.p3, .p4, .p5Abs1, .p7, .p8, .p10Z2und3, .p11, .p12, .p16, .p22, .p23, .p23Abs6, .tp1, .tp2, .tp2LitC, .tp3,
      .tp3A, .tp3AIII, .tp3B, .tp3C, .tp3D, .tp3Anm5, .tp3Anmerkungen]
  | .art10of2006 => [.p23a]
  | .art17Par16 => [.p11]
  | .art17Par17 => [.tp2LitC, .tp3AIII]
  | .art11Par13 => [.tp4LitD]

/-- Gilt für die Bestimmung bei einem Ereignis am Tag `tag` das neue Recht? `none`: Die Regel nennt die Bestimmung nicht. -/
def neuesRecht (r : Regel) (b : Bestimmung) (tag : Datum) : Option Bool :=
  if (gegenstand r).contains b then some (Datum.le (grenze r).1 tag) else none

/-- Jede Regel: am ersten Tag neues Recht, am Vortag nicht, und das Ereignis, an das sie anknüpft. -/
theorem ratgUebergang_stichtage :
    (neuesRecht .art96of2001 .p11 ⟨2001, 8, 8⟩, neuesRecht .art96of2001 .p11 ⟨2001, 8, 7⟩, (grenze .art96of2001).2) = (some true, some false, .angefochteneEntscheidung) ∧
      (neuesRecht .art5of1999Leistungen .p10 ⟨1999, 6, 1⟩, neuesRecht .art5of1999Leistungen .p10 ⟨1999, 5, 31⟩, (grenze .art5of1999Leistungen).2) = (some true, some false, .leistung) ∧
      (neuesRecht .art5of1999Scheidung .tp3D ⟨1999, 6, 1⟩, neuesRecht .art5of1999Scheidung .tp3D ⟨1999, 5, 31⟩, (grenze .art5of1999Scheidung).2) = (some true, some false, .einbringung) ∧
      (neuesRecht .art4of2001Leistungen .p14 ⟨2002, 1, 1⟩, neuesRecht .art4of2001Leistungen .p14 ⟨2001, 12, 31⟩, (grenze .art4of2001Leistungen).2) = (some true, some false, .leistung) ∧
      (neuesRecht .art4of2001Scheidung .tp3D ⟨2002, 1, 1⟩, neuesRecht .art4of2001Scheidung .tp3D ⟨2001, 12, 31⟩, (grenze .art4of2001Scheidung).2) = (some true, some false, .einbringung) ∧
      (neuesRecht .art16of2004 .p23 ⟨2005, 1, 1⟩, neuesRecht .art16of2004 .p23 ⟨2004, 12, 31⟩, (grenze .art16of2004).2) = (some true, some false, .inkrafttreten) ∧
      (neuesRecht .art16Abs5Par23Abs6 .p23Abs6 ⟨2004, 12, 1⟩, neuesRecht .art16Abs5Par23Abs6 .p23Abs6 ⟨2004, 11, 30⟩, (grenze .art16Abs5Par23Abs6).2) = (some true, some false, .inkrafttreten) ∧
      (neuesRecht .art10of2003 .p4 ⟨2005, 1, 1⟩, neuesRecht .art10of2003 .p4 ⟨2004, 12, 31⟩, (grenze .art10of2003).2) = (some true, some false, .anhaengigkeit) ∧
      (neuesRecht .art10of2006 .p23a ⟨2007, 1, 1⟩, neuesRecht .art10of2006 .p23a ⟨2006, 12, 31⟩, (grenze .art10of2006).2) = (some true, some false, .einbringung) ∧
      (neuesRecht .art17Par16 .p11 ⟨2008, 1, 1⟩, neuesRecht .art17Par16 .p11 ⟨2007, 12, 31⟩, (grenze .art17Par16).2) = (some true, some false, .einbringung) ∧
      (neuesRecht .art17Par17 .tp3AIII ⟨2008, 1, 1⟩, neuesRecht .art17Par17 .tp3AIII ⟨2007, 12, 31⟩, (grenze .art17Par17).2) = (some true, some false, .leistung) ∧
      (neuesRecht .art11Par13 .tp4LitD ⟨2010, 1, 1⟩, neuesRecht .art11Par13 .tp4LitD ⟨2009, 12, 31⟩, (grenze .art11Par13).2) = (some true, some false, .einbringung) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Außerhalb ihres Gegenstands sagt keine Regel etwas. -/
theorem ratgUebergang_ausserhalb :
    neuesRecht .art96of2001 .p4 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art5of1999Leistungen .tp3A ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art5of1999Scheidung .tp3C ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art4of2001Leistungen .p4 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art4of2001Scheidung .tp3C ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art16of2004 .p23Abs6 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art16Abs5Par23Abs6 .p23 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art10of2003 .tp4 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art10of2006 .p23 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art17Par16 .tp2 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art17Par17 .tp2 ⟨2026, 1, 1⟩ = none ∧
      neuesRecht .art11Par13 .tp4 ⟨2026, 1, 1⟩ = none := by decide

/-- Der Gegenstand je Regel, aus dem Wortlaut. -/
theorem ratgUebergang_gegenstand :
    gegenstand .art17Par17 = [.tp2LitC, .tp3AIII] ∧ gegenstand .art11Par13 = [.tp4LitD] ∧ gegenstand .art17Par16 = [.p11] ∧
      gegenstand .art10of2006 = [.p23a] ∧ gegenstand .art16of2004 = [.p23] ∧ gegenstand .art16Abs5Par23Abs6 = [.p23Abs6] ∧
      gegenstand .art5of1999Scheidung = [.tp3D] ∧ gegenstand .art4of2001Scheidung = [.tp3D] ∧
      gegenstand .art10of2003 = [.p3, .p4, .p5Abs1, .p7, .p8, .p10Z2und3, .p11, .p12, .p16, .p22, .p23, .p23Abs6, .tp1,
        .tp2, .tp2LitC, .tp3, .tp3A, .tp3AIII, .tp3B, .tp3C, .tp3D, .tp3Anm5, .tp3Anmerkungen] ∧
      gegenstand .art4of2001Leistungen = [.p1, .p10, .p10Z2und3, .p11, .p12, .p14, .p23, .p23Abs6, .p23a, .p25, .tp1, .tp2,
        .tp2LitC, .tp3, .tp3A, .tp3AIII, .tp3B, .tp3C, .tp4, .tp4LitD, .tp5, .tp6, .tp7, .tp8, .tp9] ∧
      gegenstand .art96of2001 = [.p11, .tp1, .tp2, .tp2LitC, .tp3, .tp3A, .tp3AIII, .tp3B, .tp3C, .tp3D, .tp3Anm5,
        .tp3Anmerkungen, .tp4, .tp4LitD, .tp5, .tp6, .tp7, .tp8, .tp9] ∧
      gegenstand .art5of1999Leistungen = [.p9Abs3, .p10, .p10Z2und3, .p16, .tp1, .tp2, .tp2LitC, .tp3B, .tp3C, .tp3Anm5] := by decide

end AustrianLawLean.RATG.Uebergang
