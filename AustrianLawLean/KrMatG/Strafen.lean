import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Kriegsmaterialgesetz: Strafen (§ 7 gerichtlich, § 8 Verwaltungsübertretungen)

Quelle: Kriegsmaterialgesetz (KMG), BGBl. Nr. 540/1977, Gesetzesnummer 10000609, Gesamtfassung im RIS, Stand 2026-12-31.
Dokumentnummern: § 7 NOR40217686, § 8 NOR40138774.
Fassungen: § 7 Abs 1 und 2a in der Fassung BGBl. I Nr. 161/2013 (ab 2014-01-01, § 10 Abs 2e), § 7 Abs 3 in der Fassung BGBl. I Nr. 104/2019
(ab 2020-07-01, § 10 Abs 2g), § 8 Abs 1 in der Fassung BGBl. I Nr. 50/2012 (ab 2012-09-01, NOR40138774). Das Modul nimmt für § 7 den Stichtag
2020-07-01 (`fassungsstichtag`, strenger als nötig, weil die Zollregel des Abs 3 erst dann gilt) und für § 8 den Stichtag 2012-09-01
(`vwFassungsstichtag`). Davor gibt `inFassung` bzw. `inVwFassung` `none` zurück (nicht modelliert, kein ‚straflos‘).

Annahmen:
* Die Tat ist vorsätzlich oder fahrlässig; das ist eine Tatsachen-Eingabe. Fahrlässigkeit reicht nach § 7 Abs 2a nur für Z 1, 3, 4 und
  Abs 2 (nicht für Z 2, das Erschleichen).
* ‚gewerbsmäßig oder durch Täuschung über Tatsachen unter Benützung einer falschen oder verfälschten Urkunde‘ (§ 7 Abs 1 Satz 2, NOR40217686) ist eine Tatsachen-Eingabe.
* Eine strengere Strafe nach anderen Bestimmungen („sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“) ist eine Tatsachen-Eingabe.
  Das Modul sagt dann nur, dass dieses Gesetz verdrängt wird, nicht, welche Strafe gilt.

Lesarten:
* § 7 Abs 2 („Ebenso ist zu bestrafen“): das Modul übernimmt nur die Strafdrohung des Abs 1 Satz 1 (bis drei Jahre), nicht die
  Qualifikation des Satzes 2, die nach dem Wortlaut bei Abs 1 steht. Ob die Qualifikation auch für Abs 2 gilt, ist offen: liegt ein
  Qualifikationsmerkmal vor, ist das Ergebnis `offen`.
* Die Verdrängung durch eine strengere Strafe (Satz 1 und Abs 2a) wendet das Modul auch auf die Qualifikation des Satzes 2 an, die die Klausel
  nicht wiederholt (Lesart; Beispiel: `z1`, gewerbsmäßig, strengere Strafe ergibt `verdraengt`). Anders liest `SanktG.Strafbarkeit` den § 16a Abs 2.
* § 7 Abs 3 (Zoll) hängt daran, dass das Material ‚trotz Fehlens der erforderlichen Bewilligung‘ abgefertigt wird. Das Modul wendet ihn vorsätzlich auf Z 1 und Abs 2 an.
  Für Z 2 bis 4 (auch „Abs. 1“) und für die Fahrlässigkeit (Abs 2a ist in Abs 3 nicht genannt) ist das Ergebnis `offen`.
* § 8 Abs 1 Satz 2: die fahrlässige Verwaltungsübertretung ist nur mit Geld bedroht, die vorsätzliche mit Geld oder Freiheitsstrafe.
* § 8 Abs 2 (Versuch strafbar) ist nicht modelliert; das Modul kennt nur vollendete Handlungen.

## Rechtsprechung

Keine Rechtsprechungssätze. Im RIS gesucht (31. 12. 2026): OGH zur Norm § 7 und § 8 ohne Treffer; VwGH zur Norm § 8 ohne Treffer, zu § 7 nur
96/11/0356 und 97/01/1039, deren Rechtssätze zu § 7 KMG nichts sagen. Volltexttreffer („Kriegsmaterial“) nur teilweise gesichtet, VfGH-Suche
nicht durchgeführt. Materialien nicht gelesen.

## Befunde

Die Strafrahmen sind Lesarten der Wortlaute, keine Aussage über Urteile. Beim Verbringen ohne Bewilligung (Z 1, Abs 2) tritt die Strafbarkeit nach § 7 Abs 3 bei ordnungsgemäßer Gestellung erst mit der Abfertigung ein.

## Nicht modelliert

§ 7 Abs 1 Z 4 nur als Tatbild (die Informationspflicht selbst nicht); § 8 Abs 1 Z 1 bis 6 nur als eine Eingabe `handlung`; § 8 Abs 2 (Versuch).

## Geltungsbeginn

KMG § 10 Abs 2e: § 7 Abs 1 und 2a in der Fassung BGBl. I Nr. 161/2013 gelten ab 2014-01-01; § 10 Abs 2g: § 7 Abs 3 in der Fassung BGBl. I
Nr. 104/2019 ab 2020-07-01; § 10 Abs 2d: § 8 Abs 1 ab 2012-09-01. Vor dem jeweiligen Stichtag geben `inFassung` und `inVwFassung` `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 und 8 KMG (Strafrahmen gerichtlich und verwaltungsrechtlich, Subsidiarität) | `beispielGewerbsmaessig`, `beispielVerwaltungsgeld`

namespace AustrianLawLean.KrMatG.Strafen

open AustrianLawLean.Grundlagen

/-- Fassungsstichtag dieses Moduls (siehe Dateikopf). -/
def fassungsstichtag : Datum := ⟨2020, 7, 1⟩

/-- Fassungsstichtag für § 8 KMG (siehe Dateikopf). -/
def vwFassungsstichtag : Datum := ⟨2012, 9, 1⟩

/-- Die Tatbestandsgruppe des § 7 KMG. Abs 1 Z 1 bis 4 und Abs 2 (Verstoß gegen unmittelbar anwendbares EU-Recht). -/
inductive Tatbild where
  /-- Z 1: ohne erforderliche Bewilligung ein-, aus-, durchführen oder vermitteln. -/
  | z1
  /-- Z 2: Bewilligung durch unrichtige Angaben erschleichen. -/
  | z2
  /-- Z 3: unrichtige Angaben hindern Ausfuhrbeschränkung, Bedingung, Einschränkung oder Widerruf. -/
  | z3
  /-- Z 4: Informationspflicht nach § 4 Abs 4 nicht erfüllt. -/
  | z4
  /-- Abs 2: Ein-, Ausfuhr oder Vermittlung entgegen unmittelbar anwendbarem EU-Recht. -/
  | euRecht
  deriving DecidableEq, BEq, Repr

/-- Strafrahmen nach § 7 KMG und die Fälle ohne Strafe nach diesem Paragraphen. -/
inductive Rahmen where
  /-- Freiheitsstrafe bis zu drei Jahren (§ 7 Abs 1 Satz 1, Abs 2). -/
  | freiheitBisDreiJahre
  /-- Freiheitsstrafe von sechs Monaten bis zu fünf Jahren (§ 7 Abs 1 Satz 2: gewerbsmäßig oder mit Urkundenfälschung). -/
  | freiheitSechsMonateBisFuenfJahre
  /-- Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe bis zu 360 Tagessätzen (§ 7 Abs 2a, fahrlässig). -/
  | freiheitBisZweiJahreOderGeld360
  /-- Diese Tat ist in § 7 nicht erfasst (fahrlässig Z 2, Z 2 fehlt in Abs 2a) oder noch nicht strafbar (Zoll, Abs 3). Das heißt nicht
  straflos; ob eine andere Norm greift, sagt dieses Modul nicht. -/
  | nichtInDiesemParagraphen
  /-- Eine strengere Strafe nach einer anderen Bestimmung geht vor. -/
  | verdraengt
  /-- Der Wortlaut entscheidet nicht (Abs 2 mit Qualifikationsmerkmal; Abs 3 außerhalb von vorsätzlicher Z 1 und Abs 2). -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Tat nach § 7 KMG mit den Tatsachen, von denen der Strafrahmen abhängt. Alle Felder sind Pflichtfelder. -/
structure Tat where
  tatbild : Tatbild
  vorsaetzlich : Bool
  /-- gewerbsmäßig oder durch Täuschung unter Benützung einer falschen oder verfälschten Urkunde, falscher oder verfälschter Daten. -/
  gewerbsmaessigOderUrkunde : Bool
  /-- Nach anderen Bestimmungen droht eine strengere Strafe. -/
  anderesStrenger : Bool
  /-- § 7 Abs 3: Das Kriegsmaterial ist zur Grenzzollstelle verbracht, gestellt und erklärt, aber noch nicht in einem Zollverfahren abgefertigt. -/
  zollNichtAbgefertigt : Bool
  deriving DecidableEq, Repr

/-- Der Strafrahmen einer Tat nach § 7 KMG (siehe Dateikopf zur Lesart von Abs 2). -/
def Tat.rahmen (t : Tat) : Rahmen :=
  if t.anderesStrenger then .verdraengt
  else if !t.vorsaetzlich && decide (t.tatbild = Tatbild.z2) then .nichtInDiesemParagraphen
  else if t.zollNichtAbgefertigt then
    if t.vorsaetzlich && (decide (t.tatbild = Tatbild.z1) || decide (t.tatbild = Tatbild.euRecht)) then .nichtInDiesemParagraphen
    else .offen
  else if t.vorsaetzlich then
    if t.gewerbsmaessigOderUrkunde then
      if decide (t.tatbild = Tatbild.euRecht) then .offen else .freiheitSechsMonateBisFuenfJahre
    else .freiheitBisDreiJahre
  else .freiheitBisZweiJahreOderGeld360

/-- Der Strafrahmen ab dem Fassungsstichtag von § 7 (2020-07-01); davor `none`. -/
def inFassung (tatzeit : Datum) (t : Tat) : Option Rahmen :=
  Fassungsstichtag.abStichtag fassungsstichtag tatzeit t.rahmen

/-- Verwaltungsübertretung nach § 8 KMG, Tatsachen. -/
structure VwTat where
  /-- Eine der Handlungen des § 8 Abs 1 Z 1 bis 6 liegt vor (Verstoß gegen Auflagen, Übergabe, Aufzeichnung, Meldung, Behördenpflicht, unrichtige Angaben). -/
  handlung : Bool
  /-- Das Verhalten erfüllt einen gerichtlich strafbaren Tatbestand (dann geht § 8 zurück, Abs 1 Schlussteil). -/
  gerichtlichStrafbar : Bool
  vorsaetzlich : Bool
  deriving DecidableEq, Repr

/-- Ergebnis nach § 8 KMG. -/
inductive VwRahmen where
  /-- Geldstrafe bis 40 000 Euro oder Freiheitsstrafe bis sechs Wochen (vorsätzlich). -/
  | geld40000OderSechsWochen
  /-- Geldstrafe bis 25 000 Euro (fahrlässig). -/
  | geld25000Fahrlaessig
  /-- Das Verhalten erfüllt den gerichtlichen Tatbestand; § 8 greift nicht. -/
  | gerichtlichStrafbar
  /-- Keine der Handlungen liegt vor. -/
  | tatbestandNicht
  deriving DecidableEq, Repr

/-- Der Verwaltungsstrafrahmen einer Verwaltungsübertretung nach § 8 Abs 1 KMG. -/
def VwTat.rahmen (t : VwTat) : VwRahmen :=
  if !t.handlung then .tatbestandNicht
  else if t.gerichtlichStrafbar then .gerichtlichStrafbar
  else if t.vorsaetzlich then .geld40000OderSechsWochen
  else .geld25000Fahrlaessig

/-- Höchstbetrag der Geldstrafe in Euro-Cent (§ 8 Abs 1), `none`, wo keine Geldstrafe in diesem Paragraphen steht. -/
def VwRahmen.hoechstbetragCent : VwRahmen → Option Nat
  | .geld40000OderSechsWochen => some 4000000
  | .geld25000Fahrlaessig => some 2500000
  | .gerichtlichStrafbar => none
  | .tatbestandNicht => none

/-- Der Verwaltungsstrafrahmen ab dem Fassungsstichtag von § 8 (2012-09-01); davor `none`. -/
def inVwFassung (tatzeit : Datum) (t : VwTat) : Option VwRahmen :=
  Fassungsstichtag.abStichtag vwFassungsstichtag tatzeit t.rahmen

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Vorsätzliche Ausfuhr ohne Bewilligung, gewerbsmäßig. -/
def beispielGewerbsmaessig : Tat :=
  ⟨.z1, true, true, false, false⟩

/-- Fahrlässige Verletzung der Informationspflicht. -/
def beispielFahrlaessig : Tat :=
  ⟨.z4, false, false, false, false⟩

/-- Verwaltungsübertretung: Auflage verletzt, kein gerichtlicher Tatbestand, vorsätzlich. -/
def beispielVerwaltungsgeld : VwTat :=
  ⟨true, false, true⟩

example : beispielGewerbsmaessig.rahmen = .freiheitSechsMonateBisFuenfJahre := by decide
example : beispielFahrlaessig.rahmen = .freiheitBisZweiJahreOderGeld360 := by decide
example : (Tat.mk .z2 false false false false).rahmen = .nichtInDiesemParagraphen := by decide
example : (Tat.mk .euRecht true true false false).rahmen = .offen := by decide
example : (Tat.mk .euRecht true false false false).rahmen = .freiheitBisDreiJahre := by decide
example : (Tat.mk .z3 true false false true).rahmen = .offen := by decide
example : (Tat.mk .z1 false false false true).rahmen = .offen := by decide
example : (Tat.mk .z1 true true true false).rahmen = .verdraengt := by decide
example : (Tat.mk .z1 true false false true).rahmen = .nichtInDiesemParagraphen := by decide
example : beispielVerwaltungsgeld.rahmen.hoechstbetragCent = some 4000000 := by decide
example : (VwTat.mk true false false).rahmen = .geld25000Fahrlaessig := by decide
example : (VwTat.mk false true true).rahmen = .tatbestandNicht := by decide
example : inFassung ⟨2020, 6, 30⟩ beispielGewerbsmaessig = none := by decide
example : inVwFassung ⟨2012, 8, 31⟩ (VwTat.mk true false true) = none := by decide

/-! ### Sätze

Die Sätze entfalten die Definitionen (ausgewiesen). -/

/-- Fahrlässig begangene Taten nach § 7 KMG erreichen nie den Rahmen der Qualifikation (sechs Monate bis fünf Jahre). -/
theorem fahrlaessig_nie_qualifiziert (t : Tat) (h : t.vorsaetzlich = false) :
    t.rahmen ≠ .freiheitSechsMonateBisFuenfJahre := by
  obtain ⟨tb, v, g, a, z⟩ := t
  simp only at h
  subst h
  cases tb <;> cases g <;> cases a <;> cases z <;> decide

/-- Das Erschleichen (Z 2) fahrlässig begangen ist nicht in § 7 erfasst. -/
theorem z2_fahrlaessig_nicht_erfasst (t : Tat) (h : t.vorsaetzlich = false) (h2 : t.tatbild = .z2)
    (h3 : t.anderesStrenger = false) : t.rahmen = .nichtInDiesemParagraphen := by
  unfold Tat.rahmen
  simp [h, h2, h3]

/-- Eine Verwaltungsübertretung nach § 8 ist nur mit Geld bedroht, wenn sie fahrlässig begangen wird. -/
theorem vw_fahrlaessig_nur_geld (t : VwTat) (h1 : t.handlung = true) (h2 : t.gerichtlichStrafbar = false)
    (h3 : t.vorsaetzlich = false) : t.rahmen.hoechstbetragCent = some 2500000 := by
  unfold VwTat.rahmen
  simp [h1, h2, h3, VwRahmen.hoechstbetragCent]

/-- Ein gerichtlich strafbares Verhalten verdrängt § 8 (Abs 1 Schlussteil). -/
theorem vw_gerichtlich_verdraengt (t : VwTat) (h1 : t.handlung = true) (h2 : t.gerichtlichStrafbar = true) :
    t.rahmen = .gerichtlichStrafbar := by
  unfold VwTat.rahmen
  simp [h1, h2]

end AustrianLawLean.KrMatG.Strafen
