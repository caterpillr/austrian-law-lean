import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen zum RATG: ab welchem Ereignis welches Recht gilt

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): Art. 4 (`NOR40024210`), Art. 5 (`NOR40016674`), Art. 10 § 2 (`NOR40047128`), Art. 10 § 2 (`NOR40073647`), Art. 11 § 13 (`NOR40114651`), Art. 11 § 15 (`NOR40115353`), Art. 12 (`NOR40229301`), Art. 16 (`NOR40095127`), Art. 16 (`NOR40058258`), Art. 17 § 16 (`NOR40095128`), Art. 17 § 17 (`NOR40095129`), Art. 96 (`NOR40022114`).

Zitate:
* Art 4 Z 2 (BGBl. I Nr. 132/2001): „auf Leistungen der Rechtsanwälte anzuwenden, die nach dem 31. Dezember 2001 bewirkt werden.“
* Art 5 Z 8 (BGBl. I Nr. 71/1999): „auf Leistungen der Rechtsanwälte anzuwenden, die nach dem 31. Mai 1999 bewirkt werden.“
* Art 10 § 2 Abs 4 (BGBl. I Nr. 113/2003): „sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist.“
* Art 11 § 13 (BGBl. I Nr. 141/2009): „in denen die Kostenbeschwerde nach dem 31. Dezember 2009 bei Gericht eingebracht wurde.“
* Art 16 Abs 5 (BGBl. I Nr. 128/2004): „Art. XII Z 2 (§ 23 Abs. 6 RATG) und Art. XIV (§ 44 DSt) treten mit 1. Dezember 2004 in Kraft.“
* Art 17 § 16 (BGBl. I Nr. 111/2007): „der Antrag auf Kostenbestimmung beziehungsweise der Kostenrekurs nach dem 31. Dezember 2007 bei Gericht eingebracht worden ist.“
* Art 17 § 17: „auf Anwaltsleistungen anzuwenden, die nach dem 31. Dezember 2007 erbracht worden sind.“
* Art 96 Z 26 (BGBl. I Nr. 98/2001): „wenn die angefochtene Entscheidung nach diesem Zeitpunkt ergangen ist.“

## Rechtsprechung

Keine abgefragt: Die Bestimmungen nennen Stichtage und Ereignisse ausdrücklich.

## Spannungen

Keine.

## Befunde

* **Befund:** Die Übergangsbestimmungen knüpfen an verschiedene Ereignisse an: Leistung, Anhängigkeit der Sache, Einbringung des Antrags, Erlassung der angefochtenen Entscheidung (`ratgUebergang_stichtage`).

## Annahmen

* BGBl. I Nr. 98/2001 wurde am 7. August 2001 kundgemacht; das RATG in dieser Fassung gilt seit dem 8. August 2001.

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

-- Modultabelle: Übergangsbestimmungen zum RATG | `ratgUebergang_stichtage`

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

/-- Der erste Tag, an dem das neue Recht gilt, und das Ereignis, auf das er sich bezieht.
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

/-- Gilt für das Ereignis am Tag `tag` das neue Recht? -/
def neuesRecht (r : Regel) (tag : Datum) : Bool := Datum.le (grenze r).1 tag

/-- Die Grenztage je Regel und das Ereignis. -/
theorem ratgUebergang_stichtage :
    neuesRecht .art10of2003 ⟨2004, 12, 31⟩ = false ∧ neuesRecht .art10of2003 ⟨2005, 1, 1⟩ = true ∧
      neuesRecht .art17Par16 ⟨2007, 12, 31⟩ = false ∧ neuesRecht .art17Par16 ⟨2008, 1, 1⟩ = true ∧
      neuesRecht .art11Par13 ⟨2009, 12, 31⟩ = false ∧ neuesRecht .art11Par13 ⟨2010, 1, 1⟩ = true ∧
      neuesRecht .art96of2001 ⟨2001, 8, 7⟩ = false ∧ neuesRecht .art96of2001 ⟨2001, 8, 8⟩ = true ∧
      (grenze .art17Par16).2 = .einbringung ∧ (grenze .art10of2003).2 = .anhaengigkeit := by decide

/-- Jede Regel: am ersten Tag neues Recht, am Vortag nicht, und das Ereignis, an das sie anknüpft. -/
theorem ratgUebergang_alle :
    (neuesRecht .art96of2001 ⟨2001, 8, 8⟩, neuesRecht .art96of2001 ⟨2001, 8, 7⟩, (grenze .art96of2001).2) = (true, false, .angefochteneEntscheidung) ∧
      (neuesRecht .art5of1999Leistungen ⟨1999, 6, 1⟩, neuesRecht .art5of1999Leistungen ⟨1999, 5, 31⟩, (grenze .art5of1999Leistungen).2) = (true, false, .leistung) ∧
      (neuesRecht .art5of1999Scheidung ⟨1999, 6, 1⟩, neuesRecht .art5of1999Scheidung ⟨1999, 5, 31⟩, (grenze .art5of1999Scheidung).2) = (true, false, .einbringung) ∧
      (neuesRecht .art4of2001Leistungen ⟨2002, 1, 1⟩, neuesRecht .art4of2001Leistungen ⟨2001, 12, 31⟩, (grenze .art4of2001Leistungen).2) = (true, false, .leistung) ∧
      (neuesRecht .art4of2001Scheidung ⟨2002, 1, 1⟩, neuesRecht .art4of2001Scheidung ⟨2001, 12, 31⟩, (grenze .art4of2001Scheidung).2) = (true, false, .einbringung) ∧
      (neuesRecht .art16of2004 ⟨2005, 1, 1⟩, neuesRecht .art16of2004 ⟨2004, 12, 31⟩, (grenze .art16of2004).2) = (true, false, .inkrafttreten) ∧
      (neuesRecht .art16Abs5Par23Abs6 ⟨2004, 12, 1⟩, neuesRecht .art16Abs5Par23Abs6 ⟨2004, 11, 30⟩, (grenze .art16Abs5Par23Abs6).2) = (true, false, .inkrafttreten) ∧
      (neuesRecht .art10of2003 ⟨2005, 1, 1⟩, neuesRecht .art10of2003 ⟨2004, 12, 31⟩, (grenze .art10of2003).2) = (true, false, .anhaengigkeit) ∧
      (neuesRecht .art10of2006 ⟨2007, 1, 1⟩, neuesRecht .art10of2006 ⟨2006, 12, 31⟩, (grenze .art10of2006).2) = (true, false, .einbringung) ∧
      (neuesRecht .art17Par16 ⟨2008, 1, 1⟩, neuesRecht .art17Par16 ⟨2007, 12, 31⟩, (grenze .art17Par16).2) = (true, false, .einbringung) ∧
      (neuesRecht .art17Par17 ⟨2008, 1, 1⟩, neuesRecht .art17Par17 ⟨2007, 12, 31⟩, (grenze .art17Par17).2) = (true, false, .leistung) ∧
      (neuesRecht .art11Par13 ⟨2010, 1, 1⟩, neuesRecht .art11Par13 ⟨2009, 12, 31⟩, (grenze .art11Par13).2) = (true, false, .einbringung) := by decide

end AustrianLawLean.RATG.Uebergang
