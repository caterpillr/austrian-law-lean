import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Straßengesetz 1991: Pflanzabstände, Wald und Anschlüsse (§§ 19, 20)

Fassung: RIS, Landesrecht Oberösterreich, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000313. Geltende Dokumente: § 19 `LOO40024697`,
§ 20 `LOO40024698` (beide gültig ab 1. 2. 2024, LGBl. Nr. 13/2024).
Zitate (RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000313):
* **§ 19 Abs 1:** „Einzelne Bäume, Baumreihen und Sträucher dürfen neben öffentlichen Straßen mit Ausnahme von Verkehrsflächen nach § 8 Abs. 2 Z 3 im Ortsgebiet (§ 2 Abs. 1 Z 15 Straßenverkehrsordnung 1960) nur in einem Abstand von einem Meter, außerhalb des Ortsgebietes nur in einem Abstand von drei Metern zum Straßenrand gepflanzt werden. Eine Unterschreitung dieser Abstände ist mit Zustimmung der Straßenverwaltung zulässig, wenn dadurch die gefahrlose Benützbarkeit der Straße nicht beeinträchtigt wird. Die Behörde kann mit Bescheid über Antrag der Straßenverwaltung dem Eigentümer die Beseitigung von entgegen dieser Vorschrift vorgenommenen Neupflanzungen auftragen.“
* **§ 19 Abs 2:** „Wenn dies für die Benützbarkeit der Straße erforderlich ist, kann die Behörde über Antrag der Straßenverwaltung anordnen, daß der an eine Verkehrsfläche des Landes angrenzende Wald bis zu einer Breite von vier Metern, gemessen vom Straßenrand, gegen angemessene Entschädigung - unbeschadet der nach anderen gesetzlichen Vorschriften hiefür erforderlichen Bewilligungen - zu schlägern, auszulichten oder nach einer bestimmten Betriebsweise zu bewirtschaften ist.“
* **§ 20 Abs 1:** „Innerhalb des Ortsgebiets dürfen Anschlüsse von Verkehrsflächen der Gemeinde sowie Anschlüsse von nichtöffentlichen Straßen einschließlich Grundstückszufahrten an Verkehrsflächen des Landes nur mit Zustimmung der Straßenverwaltung des Landes hergestellt werden. Die Zustimmung ist zu erteilen, wenn durch die Anschlüsse für die Benützbarkeit der Straße keine Beeinträchtigungen zu erwarten sind. Die Zustimmung kann erforderlichenfalls durch nähere Rahmenbedingungen vertraglich geregelt werden und darf für nichtöffentliche Straßen (einschließlich Grundstückszufahrten) auch befristet oder auf jederzeitigen Widerruf erteilt werden, wenn ein sonstiger, zumutbarer Anschluss zum öffentlichen Wegenetz gewährleistet ist.“
* **§ 20 Abs 2:** „Außerhalb des Ortsgebiets darf die Zustimmung der Straßenverwaltung des Landes nach Abs. 1 zusätzlich zur dort genannten Voraussetzung nur erteilt werden, wenn überdies die Aufschließung in wirtschaftlich vertretbarer Weise nur über die Verkehrsfläche des Landes möglich ist und für die Leistungsfähigkeit der Verkehrsfläche des Landes keine Nachteile zu erwarten sind. Diese Zustimmung ist zu widerrufen, wenn nachträglich ein sonstiger, zumutbarer Anschluss gewährleistet wird.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG OÖ 1991`): § 19 3 Treffer, § 20 6 Treffer, alle gesehen. OGH, VfGH und Entscheidungstexte nicht abgefragt.
* VwGH 2001/10/0134, ECLI:AT:VWGH:2004:2001100134.X02: § 19 Abs 1 »betrifft lediglich die Pflanzung einzelner Bäume, Baumreihen und Sträucher (also nicht Wald iSd Forstgesetzes 1975)«. So trennt auch das Modell `pflanzen` (Abs 1) von `waldAnordnung` (Abs 2).
* VwGH 2011/06/0091, ECLI:AT:VWGH:2011:2011060091.X01: »Im gesamten § 20 OÖ LStG 1991 ist von einem Antrag nicht die Rede«; `anschlussZustimmung` verlangt keinen Antrag als Eingabe.
* Die übrigen Treffer betreffen Vollstreckung, Waldeigenschaft und die Parteistellung nach § 31 und ändern keine Funktion.

## Geltungsbeginn

Die Funktionen mit Stichtag (`…Am`) sagen für die Zeit vor dem 1. 2. 2024 `none`: §§ 19 und 20 hatten frühere Fassungen (§ 19 ab 1. 8. 1991,
24. 7. 1997 und 15. 11. 1997; § 20 ab 1. 8. 1991 und 1. 7. 2008), deren Wortlaut nicht gelesen ist. Die Übergangsbestimmungen (§ 40, Art II der
Novelle LGBl. Nr. 82/1997) nennen §§ 19 und 20 nicht.

## Befunde

* **Zustimmung allein hilft beim Pflanzen nicht (`zustimmung_heilt_beeintraechtigung_nicht`):** Unter dem Mindestabstand braucht es die Zustimmung der Straßenverwaltung **und** dass die gefahrlose Benützbarkeit nicht beeinträchtigt wird.
* **Außerorts entscheidet schon ein anderer vertretbarer Weg (`ausserorts_anderer_weg`):** Ist die Aufschließung anders wirtschaftlich vertretbar möglich, darf die Zustimmung nicht erteilt werden.

## Nicht modelliert

* @nicht-modelliert 10000313/p20/abs4: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit): Bescheid bei verweigerter Zustimmung und Beseitigung
* @nicht-modelliert 10000313/p20/abs5: Kostentragung, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 10000313/p19/abs1/satz4-5: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* @nicht-modelliert 10000313/p20/abs1/satz4-5: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* § 18 Abs 1: Lebende Zäune und Hecken brauchen innerhalb von 8 m vom Straßenrand die Zustimmung der Straßenverwaltung (soweit der
  Bebauungsplan nichts anderes festlegt); `pflanzen` prüft nur § 19, für § 18 siehe `OoeStrG/Bauabstand.lean`.
* § 20 Abs 4 (Entscheidung der Behörde mit Auflagen und Befristungen, Beseitigungsauftrag) und Abs 5 (Kosten).
* § 40a Abs 3 Z 5: Zustimmungen der Bundesstraßenverwaltung nach dem Bundesstraßengesetz 1971 gelten an übertragenen Straßen als Zustimmung nach § 20;
  bestehende Zustimmungen sind keine Eingabe.
* § 19: Messpunkt am Straßenrand (§ 2) und das Ermessen der Behörde.

-/

-- Modultabelle: §§ 19, 20 Oö. Straßengesetz 1991 (Pflanzabstände neben Straßen, Wald an Landesverkehrsflächen, Anschlüsse an Landesstraßen) | `zustimmung_heilt_beeintraechtigung_nicht`, `ausserorts_anderer_weg`

namespace AustrianLawLean.OoeStrG.Anrainer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung


/-- Ab diesem Tag gilt die modellierte Fassung (1. 2. 2024, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2024, 2, 1⟩

/-- Die Art der Verkehrsfläche, soweit § 19 Abs 1 sie unterscheidet. -/
inductive Flaeche where
  /-- Radfahr-, Fußgänger- oder Wanderweg (§ 8 Abs 2 Z 3): von den Pflanzabständen ausgenommen. -/
  | radFussWander
  /-- Jede andere öffentliche Straße. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Mindestabstand einzelner Bäume, Baumreihen und Sträucher zum Straßenrand in Zentimetern (§ 19 Abs 1 Satz 1): im Ortsgebiet
    1 m, außerhalb 3 m; `none`, wo der Satz die Verkehrsfläche ausnimmt.
    @key 10000313/p19/abs1/satz1 -/
def pflanzAbstandCm : Flaeche → Bool → Option Nat
  | .radFussWander, _ => none
  | .sonstige, true => some 100
  | .sonstige, false => some 300

/-- Ergebnis der Pflanzprüfung. -/
inductive Pflanzung where
  /-- § 19 Abs 1 nennt für die Verkehrsfläche keinen Abstand. -/
  | nichtErfasst
  /-- Der Abstand ist eingehalten, oder die Unterschreitung ist mit Zustimmung zulässig. -/
  | zulaessig
  /-- Der Abstand ist unterschritten und nicht nach Satz 2 erlaubt. -/
  | unzulaessig
  /-- Es hängt an der Beeinträchtigung der gefahrlosen Benützbarkeit (offen). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 19 Abs 1 Satz 1 und 2**: Unter dem Abstand darf nur mit Zustimmung der Straßenverwaltung und nur dann gepflanzt werden, wenn
    die gefahrlose Benützbarkeit nicht beeinträchtigt wird; beides muss vorliegen. Ohne Zustimmung steht „unzulässig“ fest.
    „nur in einem Abstand von“ liest das Modell als Mindestabstand (genau 1 m bzw 3 m genügt).
    @key 10000313/p19/abs1/satz2 -/
def pflanzen (flaeche : Flaeche) (ortsgebiet : Bool) (abstandCm : Nat) (zustimmung : Bool) (beeintraechtigt : Wertung) : Pflanzung :=
  match pflanzAbstandCm flaeche ortsgebiet with
  | none => .nichtErfasst
  | some mindest =>
    if mindest ≤ abstandCm then .zulaessig
    else if !zustimmung then .unzulaessig
    else match beeintraechtigt with
      | .nein => .zulaessig
      | .ja => .unzulaessig
      | .offen => .offen

/-- **§ 19 Abs 1 Satz 3**: Die Beseitigung kann die Behörde nur auf Antrag der Straßenverwaltung und nur für **Neupflanzungen**
    auftragen, die entgegen der Vorschrift vorgenommen wurden („kann“: die Befugnis besteht, Ermessen).
    @key 10000313/p19/abs1/satz3 -/
def beseitigungMoeglich (antrag neupflanzung : Bool) (ergebnis : Pflanzung) : Bool :=
  antrag && neupflanzung && ergebnis == .unzulaessig

/-- Die größte Breite der Waldfläche, für die die Anordnung nach § 19 Abs 2 ergehen kann (vier Meter, „bis zu“).
    @key 10000313/p19/abs2 -/
def waldBreiteHoechstCm : Nat := 400

/-- **§ 19 Abs 2**: Anordnung möglich, wenn sie für die Benützbarkeit erforderlich ist, ein Antrag der Straßenverwaltung vorliegt, der
    Wald an eine Verkehrsfläche des Landes grenzt und die Breite höchstens 4 m beträgt; die Entschädigung ist Teil der Anordnung.
    @key 10000313/p19/abs2 -/
def waldAnordnung (verkehrsflaecheLand antrag : Bool) (breiteCm : Nat) (erforderlich : Wertung) : Wertung :=
  if !(verkehrsflaecheLand && antrag && decide (breiteCm ≤ waldBreiteHoechstCm)) then .nein else erforderlich

/-- Ergebnis zur Zustimmung für einen Anschluss an eine Verkehrsfläche des Landes. -/
inductive Anschluss where
  /-- „Die Zustimmung ist zu erteilen“. -/
  | zuErteilen
  /-- Außerhalb des Ortsgebiets fehlt eine notwendige Voraussetzung (§ 20 Abs 2: „nur erteilt werden, wenn“). -/
  | darfNichtErteiltWerden
  /-- Die Pflicht zur Erteilung besteht nicht; ob die Zustimmung trotzdem erteilt werden darf, sagt § 20 Abs 1 nicht. -/
  | keinePflicht
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art der Verkehrsfläche, an die angeschlossen wird (§ 20 Abs 1 bis 3). -/
inductive Strassenart where
  /-- Verkehrsfläche des Landes (Abs 1 und 2). -/
  | landesstrasse
  /-- Verkehrsfläche der Gemeinde (Abs 3: Abs 1 sinngemäß). -/
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Was angeschlossen wird. -/
inductive Anschliessend where
  /-- Eine Verkehrsfläche der Gemeinde. -/
  | gemeindeflaeche
  /-- Eine nichtöffentliche Straße einschließlich Grundstückszufahrt. -/
  | nichtoeffentlich
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1 Satz 1 und Abs 3**: Braucht der Anschluss die Zustimmung der Straßenverwaltung? An eine Verkehrsfläche des Landes ja
    (**Lesart** außerhalb des Ortsgebiets: Satz 1 nennt das Ortsgebiet, Abs 2 setzt die Zustimmung außerhalb voraus); an eine
    Gemeindefläche für nichtöffentliche Straßen ja (Abs 3). `none` für den Anschluss einer Gemeindefläche an eine Gemeindefläche:
    dazu sagt § 20 nichts.
    @key 10000313/p20/abs1/satz1 -/
def zustimmungErforderlich : Strassenart → Anschliessend → Option Bool
  | .landesstrasse, _ => some true
  | .gemeindestrasse, .nichtoeffentlich => some true
  | .gemeindestrasse, .gemeindeflaeche => none

/-- **§ 20 Abs 1 und 2**: Innerhalb des Ortsgebiets ist die Zustimmung zu erteilen, wenn keine Beeinträchtigungen für die
    Benützbarkeit zu erwarten sind. Außerhalb darf sie zusätzlich nur erteilt werden, wenn die Aufschließung in wirtschaftlich
    vertretbarer Weise nur über die Verkehrsfläche des Landes möglich ist und für deren Leistungsfähigkeit keine Nachteile zu erwarten
    sind; dort wertet das Modell die Voraussetzungen des Abs 2 zuerst (feststehend schlägt offen). Weil Abs 2 „zusätzlich zur dort genannten
    Voraussetzung“ verlangt, ist außerhalb auch bei feststehender Beeinträchtigung „darf nicht erteilt werden“ das Ergebnis.
    Für Anschlüsse nichtöffentlicher Straßen an Verkehrsflächen der Gemeinde (`strasse = gemeindestrasse`) gilt Abs 1 sinngemäß, innerhalb
    und außerhalb des Ortsgebiets (Abs 3); Abs 2 ist nicht verwiesen. Sind außerhalb alle Voraussetzungen erfüllt, ist das Ergebnis `offen`: Die Pflicht „ist zu
    erteilen“ steht in Abs 1 nur für das Ortsgebiet, Abs 2 sagt nur, wann erteilt werden darf.
    @key 10000313/p20/abs3
    @key 10000313/p20/abs1/satz2
    @key 10000313/p20/abs2/satz1 -/
def anschlussZustimmung (strasse : Strassenart) (ortsgebiet : Bool) (beeintraechtigung nurUeberLandesflaeche leistungsNachteil : Wertung) :
    Anschluss :=
  let nurAbs1 := ortsgebiet || strasse == .gemeindestrasse
  let bedingung : Wertung := Wertung.und nurUeberLandesflaeche leistungsNachteil.nicht
  if !nurAbs1 && (bedingung == .nein || beeintraechtigung == .ja) then .darfNichtErteiltWerden
  else match beeintraechtigung, (if nurAbs1 then Wertung.ja else bedingung) with
    | .ja, _ => .keinePflicht
    | .nein, .ja => if nurAbs1 then .zuErteilen else .offen
    | _, _ => .offen

/-- **§ 20 Abs 1 Satz 3**: Befristet oder auf Widerruf darf die Zustimmung nur für nichtöffentliche Straßen (einschließlich
    Grundstückszufahrten) erteilt werden, wenn ein sonstiger zumutbarer Anschluss gewährleistet ist.
    @key 10000313/p20/abs1/satz3 -/
def befristungZulaessig (nichtoeffentlich sonstigerAnschluss : Bool) : Bool := nichtoeffentlich && sonstigerAnschluss

/-- **§ 20 Abs 2 Satz 2**: Die Zustimmung außerhalb des Ortsgebiets ist zu widerrufen, wenn nachträglich ein sonstiger zumutbarer
    Anschluss gewährleistet wird. Nur für Verkehrsflächen des Landes: Abs 3 verweist nicht auf Abs 2.
    @key 10000313/p20/abs2/satz2 -/
def zuWiderrufen (strasse : Strassenart) (ortsgebiet nachtraeglicherAnschluss : Bool) : Bool :=
  strasse == .landesstrasse && !ortsgebiet && nachtraeglicherAnschluss

/-- **Ein Antrag fehlt: kein Auftrag zur Beseitigung**, auch bei einer unzulässigen Neupflanzung. -/
theorem ohne_antrag_keine_beseitigung (n : Bool) (e : Pflanzung) : beseitigungMoeglich false n e = false := by
  simp [beseitigungMoeglich]

/-- **Zustimmung allein genügt nicht**: Unter dem Mindestabstand bleibt es bei festgestellter Beeinträchtigung unzulässig. -/
theorem zustimmung_heilt_beeintraechtigung_nicht (o : Bool) (a : Nat) (h : a < (if o then 100 else 300)) :
    pflanzen .sonstige o a true .ja = .unzulaessig := by
  cases o <;> simp_all [pflanzen, pflanzAbstandCm] <;> omega

/-- **Außerhalb des Ortsgebiets ist der Abstand dreimal so groß**: Ein Abstand zwischen 1 m und unter 3 m reicht nur im Ortsgebiet. -/
theorem abstand_nur_im_ortsgebiet (a : Nat) (h1 : 100 ≤ a) (h2 : a < 300) (w : Wertung) :
    pflanzen .sonstige true a false w = .zulaessig ∧ pflanzen .sonstige false a false w = .unzulaessig := by
  constructor
  · simp [pflanzen, pflanzAbstandCm, h1]
  · simp [pflanzen, pflanzAbstandCm]; omega

/-- Radfahr-, Fußgänger- und Wanderwege sind von den Pflanzabständen ausgenommen. -/
theorem radweg_nicht_erfasst (o z : Bool) (a : Nat) (w : Wertung) : pflanzen .radFussWander o a z w = .nichtErfasst := by
  cases o <;> rfl

/-- **Außerorts ist die Zustimmung nie zu erteilen, wenn ein anderer vertretbarer Weg besteht**, gleich wie die Beeinträchtigung
    beurteilt wird. -/
theorem ausserorts_anderer_weg (b l : Wertung) : anschlussZustimmung .landesstrasse false b .nein l = .darfNichtErteiltWerden := by
  cases b <;> cases l <;> rfl

example : pflanzen .sonstige true 100 false .offen = .zulaessig ∧ pflanzen .sonstige true 99 false .nein = .unzulaessig ∧
    pflanzen .sonstige false 300 false .ja = .zulaessig ∧ pflanzen .sonstige false 299 true .nein = .zulaessig ∧
    pflanzen .sonstige false 299 true .offen = .offen ∧ pflanzen .radFussWander true 0 false .ja = .nichtErfasst := by decide
example : beseitigungMoeglich true true .unzulaessig = true ∧ beseitigungMoeglich true false .unzulaessig = false ∧
    beseitigungMoeglich true true .zulaessig = false := by decide
example : waldAnordnung true true 400 .ja = .ja ∧ waldAnordnung true true 401 .ja = .nein ∧
    waldAnordnung false true 300 .ja = .nein ∧ waldAnordnung true false 300 .ja = .nein ∧
    waldAnordnung true true 300 .offen = .offen := by decide
example : anschlussZustimmung .landesstrasse true .nein .offen .offen = .zuErteilen ∧
    anschlussZustimmung .landesstrasse true .ja .ja .nein = .keinePflicht ∧
    anschlussZustimmung .landesstrasse true .offen .ja .nein = .offen ∧ anschlussZustimmung .landesstrasse false .nein .ja .nein = .offen ∧
    anschlussZustimmung .landesstrasse false .nein .ja .ja = .darfNichtErteiltWerden ∧
    anschlussZustimmung .landesstrasse false .nein .offen .nein = .offen ∧
    anschlussZustimmung .landesstrasse false .ja .ja .nein = .darfNichtErteiltWerden ∧
    anschlussZustimmung .gemeindestrasse false .nein .nein .ja = .zuErteilen ∧
    anschlussZustimmung .gemeindestrasse false .ja .nein .ja = .keinePflicht := by decide
example : befristungZulaessig true true = true ∧ befristungZulaessig false true = false ∧ befristungZulaessig true false = false ∧
    zuWiderrufen .landesstrasse false true = true ∧ zuWiderrufen .landesstrasse true true = false ∧
    zuWiderrufen .landesstrasse false false = false ∧ zuWiderrufen .gemeindestrasse false true = false := by decide
example : zustimmungErforderlich .landesstrasse .gemeindeflaeche = some true ∧
    zustimmungErforderlich .landesstrasse .nichtoeffentlich = some true ∧
    zustimmungErforderlich .gemeindestrasse .nichtoeffentlich = some true ∧
    zustimmungErforderlich .gemeindestrasse .gemeindeflaeche = none := by decide

/-- `pflanzen` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def pflanzenAm (tag : Datum) (flaeche : Flaeche) (ortsgebiet : Bool) (abstandCm : Nat) (zustimmung : Bool) (beeintraechtigt : Wertung) : Option Pflanzung :=
  if tag.lt giltAb then none else some (pflanzen flaeche ortsgebiet abstandCm zustimmung beeintraechtigt)

/-- `anschlussZustimmung` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def anschlussZustimmungAm (tag : Datum) (strasse : Strassenart) (ortsgebiet : Bool) (beeintraechtigung nurUeberLandesflaeche leistungsNachteil : Wertung) :
    Option Anschluss :=
  if tag.lt giltAb then none else some (anschlussZustimmung strasse ortsgebiet beeintraechtigung nurUeberLandesflaeche leistungsNachteil)

/-- `waldAnordnung` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def waldAnordnungAm (tag : Datum) (verkehrsflaecheLand antrag : Bool) (breiteCm : Nat) (erforderlich : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (waldAnordnung verkehrsflaecheLand antrag breiteCm erforderlich)

example : pflanzenAm ⟨2024, 1, 31⟩ .sonstige true 100 false .nein = none ∧
    pflanzenAm ⟨2024, 2, 1⟩ .sonstige true 100 false .nein = some .zulaessig ∧
    anschlussZustimmungAm ⟨2024, 1, 31⟩ .landesstrasse true .nein .ja .nein = none ∧
    anschlussZustimmungAm ⟨2024, 2, 1⟩ .landesstrasse true .nein .ja .nein = some .zuErteilen ∧
    waldAnordnungAm ⟨2024, 2, 1⟩ true true 400 .ja = some .ja ∧ waldAnordnungAm ⟨2024, 1, 31⟩ true true 400 .ja = none := by decide
example : pflanzen .sonstige false 299 true .ja = .unzulaessig := zustimmung_heilt_beeintraechtigung_nicht false 299 (by decide)
example : pflanzen .sonstige true 150 false .offen = .zulaessig ∧ pflanzen .sonstige false 150 false .offen = .unzulaessig :=
  abstand_nur_im_ortsgebiet 150 (by decide) (by decide) .offen

end AustrianLawLean.OoeStrG.Anrainer
