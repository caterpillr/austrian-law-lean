import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: Anliegerpflichten, Anschlüsse, Räumung (§§ 25, 25a, 26)

Fassung: RIS, Landesrecht Steiermark, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068. Geltende Dokumente: § 25 `LST40000931`,
§ 25a `LST40000932`, § 26 `LST40000933` (gültig ab 5. 7. 2008, LGBl. Nr. 60/2008).
Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 25 Abs 7:** „Das Einackern der Straßengräben sowie die Abdämmung oder Verschlammung der Fahrbahn oder der Straßengräben ist untersagt.“
* **§ 25 Abs 8:** „Die an der Straße liegenden Äcker dürfen in einer Entfernung von 4 m von der Straßengrenze (§ 24 Abs. 1) nur gleichlaufend mit der Straße gepflügt und geeggt werden. Muß infolge der örtlichen Verhältnisse im Winkel zur Straße gepflügt werden, so ist dafür zu sorgen, daß zwischen der Straßengrenze und dem Bruchfeld ein zum Wenden des Gespannes und des Pfluges genügender Raum freigehalten wird, Ausnahmen hievon kann die Straßenverwaltung bewilligen.“
* **§ 25a Abs 1:** „Die Zustimmung ist zu erteilen, wenn hiedurch für die Leistungsfähigkeit der Landesstraße bzw. der Verkehrsflächen der Gemeinde keine Nachteile zu erwarten sind und dies den Rücksichten auf die künftige Verkehrsentwicklung und den in § 16 enthaltenen Grundsätzen nicht widerspricht.“
* **§ 26 Abs 3:** „die nicht Schutz- oder Bannwälder im Sinne der forstgesetzlichen Vorschriften sind“
* **§ 26 Abs 3:** „Die Entfernung von der Straßengrenze ist höchstens mit 6 m und bei Straßen, die vorwiegend dem lokalen Verkehrsbedürfnisse dienen, mit höchstens 3 m festzusetzen.“
* **§ 26 Abs 4:** „Lebende Zäune und Hecken sollen mindestens 2 m von der Straßengrenze (§ 24 Abs. 1) entfernt sein und die Straße nicht mehr als 1 m überragen; sie sollen so beschaffen sein, daß der Luftzug dadurch nicht behindert wird und der Schnee durchfallen kann. Lebende Zäune und Hecken, die diesen Anforderungen nicht genügen, sind auf Verlangen der Straßenverwaltung entsprechend zu ändern oder zu versetzen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStVwG Stmk 1964`): § 25 1 Treffer, § 25a 0, § 26 3 Treffer. OGH, VfGH und Entscheidungstexte nicht abgefragt.
* VwGH 2001/06/0051, ECLI:AT:VWGH:2004:2001060051.X01: § 26 Abs 3 und 4 sehen »konkrete Handlungsverpflichtungen der anrainenden Grundstückseigentümer« vor, anders als das Verbot in Abs 2 Satz 2, das keinen Entfernungsauftrag trägt.
* Die übrigen Treffer betreffen die Ableitung von Flüssigkeiten (frühere Rechtslage), die Auswechslung von Aufträgen und eine Zufahrt nach dem Baugesetz; sie ändern keine Funktion.

## Geltungsbeginn

Die Funktionen mit Stichtag sagen `none` vor dem 5. 7. 2008: §§ 25, 25a und 26 hatten frühere Fassungen (§ 25 ab 16. 7. 1964 und
20. 8. 2002, § 25a ab 20. 8. 2002, § 26 ab 16. 7. 1964), nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„sollen“ mit Rechtsfolge (§ 26 Abs 4):** Satz 1 ist als „sollen“ formuliert; Satz 2 gibt der Straßenverwaltung für nicht genügende Zäune ein Verlangen auf Änderung oder Versetzung. Das Modell rechnet nur dieses Verlangen, keine Verwaltungsübertretung aus dem bloßen „sollen“. Der VwGH nennt Abs 3 und 4 ‚Handlungsverpflichtungen‘ (2001/06/0051); die Strafbarkeit nach
  § 56 rechnet `StmkStrG/Strafen.lean` für den ganzen § 26.

## Befunde

* **Die Räumung ist nach der Straßenart gedeckelt (`raeumung_lokal_strenger`):** höchstens 6 m, bei vorwiegend dem lokalen Verkehr dienenden Straßen höchstens 3 m. Schutz- und Bannwälder sind ausgenommen (`schutzwald_ausgenommen`).
* **Ein Zaun kann ohne Verstoß gegen den Abstand zu ändern sein (`hecke_hoch_genug_weit`):** Höhe und Beschaffenheit zählen für sich.

## Nicht modelliert

* § 27 Abs 1: Über Notwendigkeit und Umfang der Maßnahmen nach § 26 entscheidet die Landesregierung bzw. die Gemeinde; die Funktionen
  zu § 26 prüfen nur die im § 26 genannten Grenzen.
* @nicht-modelliert 20000068/p25/abs1: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25/abs3: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25/abs4: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25/abs5: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25/abs6: entfallen
* @nicht-modelliert 20000068/p25/abs7: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p25a/abs1/satz3: Kostentragung; der Satz nennt stets den Erhalter der angeschlossenen Straße, ohne Fallunterscheidung (Verhältnis zu Abs 3 nicht geprüft)
* @nicht-modelliert 20000068/p25a/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit): Entscheidung bei verweigerter Zustimmung und Beseitigung
* @nicht-modelliert 20000068/p25a/abs2a: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit): Anpassung bestehender Zufahrten
* @nicht-modelliert 20000068/p25a/abs3: Kostentragung, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p26/abs1: Benützungsrecht der Straßenverwaltung, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 20000068/p26/abs2: in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit): Duldung und Ableitungsverbote
* @nicht-modelliert 20000068/p26/abs5: Rücksichtnahmegebot ohne bestimmte Rechtsfolge
* § 25 Abs 1 bis 5 (Einfriedung von Gruben, Verrichtungen, Sprengungen, Lagerung, Grabenüberbrückung), Abs 7 (Verbot des Einackerns,
  der Abdämmung und der Verschlammung), § 26 Abs 1, 2 und 5 (Duldungs- und Benützungsrechte), die Ableitungsverbote des Abs 2.
* § 27 (Entscheidung über die Maßnahmen nach § 26, Entschädigung und Schadenersatz des Grundeigentümers).
* § 25a Abs 2, 2a, 3 (Entscheidung der Behörde, Anpassung, Kosten); ob die Zustimmung ohne die Voraussetzungen erteilt werden darf, sagt Abs 1 nicht.
-/

-- Modultabelle: §§ 25, 25a, 26 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Pflügen, Anschlüsse, Waldräumung, Hecken) | `raeumung_lokal_strenger`, `hecke_hoch_genug_weit`, `anschluss_nur_ohne_nachteil`

namespace AustrianLawLean.StmkStrG.Anrainer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt die modellierte Fassung (5. 7. 2008, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2008, 7, 5⟩
/-- Ab diesem Tag gilt die modellierte Fassung (5. 7. 2008, siehe `## Geltungsbeginn`). -/
def giltAb25 : Datum := ⟨2008, 7, 5⟩

/-- Zulässigkeit der Bewirtschaftung beim Pflügen. -/
inductive Pflug where
  /-- Zulässig. -/
  | zulaessig
  /-- Untersagt. -/
  | unzulaessig
  /-- Im Winkel ausnahmsweise nur mit genügendem Wenderaum; der Wenderaum ist eine Wertung. -/
  | offen
  /-- Jenseits der 4 m und ohne erzwungenen Winkel: § 25 Abs 8 sagt dazu nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 25 Abs 8**: Innerhalb von 400 cm von der Straßengrenze nur gleichlaufend; die Straßenverwaltung kann Ausnahmen bewilligen.
    Muss infolge der örtlichen Verhältnisse im Winkel gepflügt werden (`oertlicheNotwendigkeit`), ist ein genügender Wenderaum
    freizuhalten (`wenderaum`). Die 4 m nennt nur Satz 1; ob die Freihaltepflicht des Satzes 2
    auch jenseits davon gilt, ist offen. „in einer Entfernung von 4 m“ schließt 400 cm ein (**Lesart**). `none` für eine Zeit vor dem
    Geltungsbeginn der Fassung.
    @key 20000068/p25/abs8 -/
def pfluegen (tag : Datum) (abstandCm : Nat) (gleichlaufend ausnahmeBewilligt oertlicheNotwendigkeit : Bool) (wenderaum : Wertung) :
    Option Pflug :=
  if tag.lt giltAb25 then none
  else some <|
    if gleichlaufend || ausnahmeBewilligt then .zulaessig
    else if !oertlicheNotwendigkeit then (if 400 < abstandCm then .nichtErfasst else .unzulaessig)
    else match wenderaum with
      | .ja => .zulaessig
      | .nein => if 400 < abstandCm then .offen else .unzulaessig
      | .offen => .offen

/-- Die Straße, an die angeschlossen wird (§ 25a Abs 1). -/
inductive AnStrasse where
  /-- Landesstraße. -/
  | landesstrasse
  /-- Verkehrsfläche einer Gemeinde. -/
  | gemeindeflaeche
  deriving DecidableEq, Repr

/-- Wessen Zustimmung nötig ist. -/
inductive Zustimmender where
  /-- Das Land (Landesstraßenverwaltung). -/
  | land
  /-- Die Gemeinde (Gemeindestraßenverwaltung). -/
  | gemeinde
  deriving DecidableEq, Repr

/-- **§ 25a Abs 1 Satz 1**: Wessen Zustimmung braucht ein Anschluss oder eine Zufahrt, die angelegt oder abgeändert wird
    (`anlegtOderAendert`)? `none`, wenn weder angelegt noch abgeändert wird: Dafür verlangt der Satz keine Zustimmung.
    @key 20000068/p25a/abs1/satz1 -/
def zustimmungVon (strasse : AnStrasse) (anlegtOderAendert : Bool) : Option Zustimmender :=
  if !anlegtOderAendert then none
  else match strasse with
    | .landesstrasse => some .land
    | .gemeindeflaeche => some .gemeinde

example : zustimmungVon .landesstrasse true = some .land ∧ zustimmungVon .gemeindeflaeche true = some .gemeinde ∧
    zustimmungVon .landesstrasse false = none := by decide

/-- **§ 25a Abs 1 Satz 2**: Die Zustimmung zu einem Anschluss ist zu erteilen, wenn keine Nachteile für die Leistungsfähigkeit zu
    erwarten sind **und** die Rücksichten auf die künftige Verkehrsentwicklung und § 16 nicht verletzt werden. `ja`: zu erteilen;
    `nein`: keine Pflicht (ob sie dann erteilt werden darf, sagt der Satz nicht).
    @key 20000068/p25a/abs1/satz2 -/
def anschlussZustimmungZuErteilen (nachteilLeistungsfaehigkeit widerspruchVerkehrsentwicklung widerspruchGrundsaetze : Wertung) : Wertung :=
  Wertung.und nachteilLeistungsfaehigkeit.nicht (Wertung.und widerspruchVerkehrsentwicklung.nicht widerspruchGrundsaetze.nicht)

/-- **§ 26 Abs 3 Satz 2**: Höchste Entfernung in Zentimetern, mit der die Räumung von Waldungen und Gebüschen festgesetzt werden
    darf: 6 m, bei vorwiegend dem lokalen Verkehr dienenden Straßen 3 m.
    @key 20000068/p26/abs3/satz2 -/
def raeumungHoechstCm (lokalerVerkehr : Bool) : Nat := if lokalerVerkehr then 300 else 600

/-- **§ 26 Abs 3**: Hält eine Entfernung die gesetzlichen Grenzen ein? Nicht bei Schutz- oder Bannwäldern (Satz 1), sonst höchstens
    bis zum Deckel (Satz 2). Ob die Räumung verlangt und erforderlich ist, entscheidet nach § 27 Abs 1 die Landesregierung bzw. die
    Gemeinde; das prüft die Funktion nicht.
    @key 20000068/p26/abs3/satz1 -/
def raeumungDeckelEingehalten (schutzOderBannwald lokalerVerkehr : Bool) (entfernungCm : Nat) : Bool :=
  !schutzOderBannwald && entfernungCm ≤ raeumungHoechstCm lokalerVerkehr

/-- Ein lebender Zaun oder eine Hecke an der Straße. -/
structure Hecke where
  /-- Abstand von der Straßengrenze in Zentimetern. -/
  abstandCm : Nat
  /-- Überragung der Straße in Zentimetern. -/
  ueberragtCm : Nat
  /-- Lässt der Zaun Luftzug und Schnee durch? -/
  durchlaessig : Bool
  deriving DecidableEq, Repr

/-- **§ 26 Abs 4**: Die Anforderungen: mindestens 200 cm Abstand, die Straße um höchstens 100 cm überragen, durchlässig. Alle drei
    sind nötig.
    @key 20000068/p26/abs4/satz1 -/
def heckeGenuegt (h : Hecke) : Bool := 200 ≤ h.abstandCm && h.ueberragtCm ≤ 100 && h.durchlaessig

/-- **§ 26 Abs 4 Satz 2**: Auf Verlangen der Straßenverwaltung zu ändern oder zu versetzen ist ein Zaun, der nicht genügt. Über
    Notwendigkeit und Umfang entscheidet nach § 27 Abs 1 die Landesregierung bzw. die Gemeinde.
    @key 20000068/p26/abs4/satz2 -/
def heckeZuAendern (h : Hecke) (verlangen : Bool) : Bool := verlangen && !heckeGenuegt h

/-- **Bei lokalen Straßen ist die Räumung enger gedeckelt.** -/
theorem raeumung_lokal_strenger (s : Bool) (e : Nat) (h : raeumungDeckelEingehalten s true e = true) : raeumungDeckelEingehalten s false e = true := by
  simp [raeumungDeckelEingehalten, raeumungHoechstCm] at h ⊢; exact ⟨h.1, by omega⟩

/-- **Schutz- und Bannwälder sind von der Räumung ausgenommen.** -/
theorem schutzwald_ausgenommen (l : Bool) (e : Nat) : raeumungDeckelEingehalten true l e = false := by
  simp [raeumungDeckelEingehalten]

/-- **Ein zu hoher Zaun ist auch mit Abstand zu ändern.** -/
theorem hecke_hoch_genug_weit (a u : Nat) (hu : 100 < u) : heckeZuAendern ⟨a, u, true⟩ true = true := by
  simp [heckeZuAendern, heckeGenuegt, Nat.not_le.mpr hu]

/-- **Ein Anschluss mit absehbarem Nachteil ist nie Pflicht.** -/
theorem anschluss_nur_ohne_nachteil (v g : Wertung) : anschlussZustimmungZuErteilen .ja v g = .nein := by
  cases v <;> cases g <;> rfl

/-- `anschlussZustimmungZuErteilen` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def anschlussAm (tag : Datum) (nachteilLeistungsfaehigkeit widerspruchVerkehrsentwicklung widerspruchGrundsaetze : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (anschlussZustimmungZuErteilen nachteilLeistungsfaehigkeit widerspruchVerkehrsentwicklung widerspruchGrundsaetze)

/-- `raeumungDeckelEingehalten` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def raeumungDeckelEingehaltenAm (tag : Datum) (schutzOderBannwald lokalerVerkehr : Bool) (entfernungCm : Nat) : Option Bool :=
  if tag.lt giltAb then none else some (raeumungDeckelEingehalten schutzOderBannwald lokalerVerkehr entfernungCm)

/-- `heckeZuAendern` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def heckeZuAendernAm (tag : Datum) (h : Hecke) (verlangen : Bool) : Option Bool :=
  if tag.lt giltAb then none else some (heckeZuAendern h verlangen)

example : pfluegen ⟨2008, 7, 4⟩ 300 false false false .ja = none ∧ pfluegen ⟨2025, 1, 1⟩ 400 false false false .ja = some .unzulaessig ∧
    pfluegen ⟨2025, 1, 1⟩ 401 false false false .nein = some .nichtErfasst ∧
    pfluegen ⟨2025, 1, 1⟩ 401 false false true .nein = some .offen ∧ pfluegen ⟨2025, 1, 1⟩ 100 true false false .nein = some .zulaessig ∧
    pfluegen ⟨2025, 1, 1⟩ 100 false true false .nein = some .zulaessig ∧ pfluegen ⟨2025, 1, 1⟩ 100 false false true .ja = some .zulaessig ∧
    pfluegen ⟨2025, 1, 1⟩ 100 false false true .nein = some .unzulaessig ∧ pfluegen ⟨2025, 1, 1⟩ 100 false false true .offen = some .offen := by decide
example : anschlussZustimmungZuErteilen .nein .nein .nein = .ja ∧ anschlussZustimmungZuErteilen .nein .ja .nein = .nein ∧
    anschlussZustimmungZuErteilen .nein .nein .ja = .nein ∧ anschlussZustimmungZuErteilen .offen .nein .nein = .offen := by decide
example : raeumungDeckelEingehalten false false 600 = true ∧ raeumungDeckelEingehalten false false 601 = false ∧
    raeumungDeckelEingehalten false true 300 = true ∧ raeumungDeckelEingehalten false true 301 = false ∧ raeumungDeckelEingehalten true false 100 = false := by decide
example : raeumungDeckelEingehalten false false 300 = true := raeumung_lokal_strenger false 300 (by decide)
example : heckeGenuegt ⟨200, 100, true⟩ = true ∧ heckeGenuegt ⟨199, 100, true⟩ = false ∧ heckeGenuegt ⟨200, 101, true⟩ = false ∧
    heckeGenuegt ⟨200, 100, false⟩ = false ∧ heckeZuAendern ⟨199, 0, true⟩ false = false := by decide
example : heckeZuAendern ⟨300, 150, true⟩ true = true := hecke_hoch_genug_weit 300 150 (by decide)
example : anschlussAm ⟨2008, 7, 4⟩ .nein .nein .nein = none ∧ anschlussAm ⟨2008, 7, 5⟩ .nein .nein .nein = some .ja ∧
    raeumungDeckelEingehaltenAm ⟨2025, 1, 1⟩ false true 300 = some true ∧ heckeZuAendernAm ⟨2025, 1, 1⟩ ⟨100, 0, true⟩ true = some true := by decide

end AustrianLawLean.StmkStrG.Anrainer
