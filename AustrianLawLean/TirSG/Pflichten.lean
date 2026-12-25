import AustrianLawLean.TirSG.Sammlung

/-!
# Tiroler Sammlungsgesetz 1977: Ausnahmen, Zuständigkeit, Inhalt der Bewilligung, Widerruf, Strafen und Altbewilligungen
(§§ 3 bis 5, 7, 10, 11 TirSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Sammlungsgesetz 1977, LGBl. Nr. 40/1977,
Gesetzesnummer `20000164`: § 3 (`LTI40004791`), § 4 (`LTI40004792`), § 5 (`LTI40034077`, seit 1. 9. 2012), § 7 (`LTI40004795`),
§ 10 (`LTI40039684`, seit 31. 3. 2017), § 11 (`LTI40004799`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 3** (`LTI40004791`): „Einer Sammlungsbewilligung bedürfen nicht: a) Sammlungen, die vom Bund, vom Land oder von einer Gemeinde
  veranstaltet werden; b) Sammlungen, die von Angehörigen einer Schule innerhalb des Schulgebäudes veranstaltet werden; c) Sammlungen,
  die von einer gesetzlich anerkannten Kirche oder Religionsgesellschaft unter ihren Angehörigen für kirchliche, gemeinnützige oder
  mildtätige Zwecke veranstaltet werden; d) Sammlungen, die mit Sammelbüchsen (Opferstöcken) durchgeführt werden, die bei Kapellen oder
  Bildstöcken angebracht sind;“ (e bis i: schriftliche Aufforderungen und Aufrufe, gemeinsame Interessen, geschlossene Veranstaltungen,
  Betriebe, Hausbewohner.)
* **§ 4 Abs 5** (`LTI40004792`): „In der Sammlungsbewilligung ist insbesondere festzusetzen: a) der Geltungsbereich in örtlicher und
  zeitlicher Hinsicht; b) die Art der Durchführung der Sammlung und des Ausweises der sammelnden Personen sowie die Kennzeichnung der
  Sammellisten und der Sammelbüchsen; c) die Verwendung des Sammlungsergebnisses und dessen Aufteilung, falls es für mehrere Zwecke
  bestimmt ist; d) die Art und das Ausmaß der Entlohnung des Inhabers der Sammlungsbewilligung und der die Sammlung durchführenden
  Personen, falls eine solche vorgesehen ist.“
* **§ 5 Abs 1** (`LTI40034077`): „Die Entscheidung über Ansuchen um Erteilung einer Sammlungsbewilligung obliegt: a) der Gemeinde bei
  Sammlungen, die sich auf das Gebiet einer Gemeinde beschränken und deren Ergebnis innerhalb derselben Gemeinde verwendet werden soll
  oder für Zwecke bestimmt ist, die dieser Gemeinde zugute kommen; b) der Bezirksverwaltungsbehörde bei Sammlungen, die sich auf das
  Gebiet eines politischen Bezirkes beschränken, soweit nicht nach lit. a die Gemeinde zuständig ist; c) der Landesregierung in allen
  übrigen Fällen.“
* **§ 7 Abs 2** (`LTI40004795`): „Die Bewilligungsbehörde kann die erteilte Sammlungsbewilligung widerrufen und den Widerruf auf Kosten
  des Inhabers der Sammlungsbewilligung öffentlich kundmachen, wenn bei der Durchführung der Sammlung gegen Bestimmungen dieses
  Gesetzes oder des Bewilligungsbescheides verstoßen wurde.“
* **§ 10 Abs 3 und 4** (`LTI40039684`): „Der Versuch ist strafbar. (4) Bei Vorliegen von erschwerenden Umständen, im Falle des Abs. 1
  lit. a auch ohne Vorliegen solcher Umstände, kann der Verfall des Sammlungsergebnisses ausgesprochen werden. Kann keine bestimmte
  Person verfolgt oder bestraft werden, so kann auf den Verfall selbständig erkannt werden.“
* **§ 11** (`LTI40004799`): „Auf Sammlungen, die im Zeitpunkt des Inkrafttretens dieses Gesetzes bereits bewilligt sind, finden nur
  die Bestimmungen der §§ 6, 7 und 9 Anwendung.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet vor dem Geltungsbeginn der verwendeten Fassung nicht (`none`): §§ 3, 4, 7 seit 1. 10. 1977,
§ 5 seit 1. 9. 2012, § 10 seit 31. 3. 2017 (RIS-Metadaten). Frühere Fassungen sind nicht modelliert. § 11 betrifft Sammlungen, die
am 1. 10. 1977 schon bewilligt waren (§ 12).

## Rechtsprechung

Zu den hier modellierten Bestimmungen ist im RIS keine Entscheidung zum Tiroler Gesetz verzeichnet (Suchwort ‚Sammlungsgesetz‘,
Rechtssätze und Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten, 25. Dezember 2026).

## Befunde

* `tir_bescheid_ohne_entlohnung_ohne_lit_d`: Die Festsetzung zur Entlohnung (lit d) und die Aufteilung (lit c) fehlen nur, wo eine
  Entlohnung vorgesehen ist bzw. mehrere Zwecke bestehen (`tir_ein_zweck_keine_aufteilung`); die Aufzählung ist mit ‚insbesondere‘ nicht abschließend.
* `tir_verfall_lit_a_ohne_erschwerung`: Bei der Sammlung ohne Bewilligung (lit a) ist der Verfall auch ohne erschwerende Umstände
  möglich, bei anderen Verstößen nur mit ihnen; stets eine Ermessensentscheidung.

## Nicht modelliert

* § 3 lit e außer der Aufzählung der Medien (Versand, Plakat, Presse, Film, Fernsehen, Rundfunk; Internet siehe `TirSG.Sammlung`).
* § 4 Abs 3 (Auflagen, soweit erforderlich), § 5 Abs 2 (Verständigungen), § 7 Abs 1 und 3 (Einsicht und Nachweis auf Verlangen, die
  Weigerung ist in § 10 Abs 1 lit f und g erfasst), § 8, § 9.
* § 10 Abs 4 Satz 2 (selbständiger Verfall; ob Satz 1 dafür gilt, ist nicht gesagt), Abs 5 (Widmung), § 12.
* Der Vorrang gerichtlich strafbarer Handlungen nach § 22 Abs 1 VStG ist für § 10 Abs 1 nicht modelliert; § 10 Abs 2
  gilt nach seinem Wortlaut unbeschadet einer strafgerichtlichen Ahndung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3 bis 5, 7, 10, 11 Tir. Sammlungsgesetz (Ausnahmen, Zuständigkeit, Bewilligungsinhalt, Widerruf, Strafen, Altbewilligungen) | `tir_verfall_lit_a_ohne_erschwerung`, `tir_bescheid_ohne_entlohnung_ohne_lit_d`

namespace AustrianLawLean.TirSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.TirSG.Sammlung (Sammlung verbotRegel)

/-! ## Ausnahmen (§ 3) -/

inductive Ausnahme where
  /-- lit a: Bund, Land oder Gemeinde -/
  | gebietskoerperschaft (veranstaltet : Bool)
  /-- lit b: Angehörige einer Schule innerhalb des Schulgebäudes -/
  | schule (angehoerige imSchulgebaeude : Bool)
  /-- lit c: anerkannte Kirche oder Religionsgesellschaft unter Angehörigen, für kirchliche, gemeinnützige oder mildtätige Zwecke -/
  | kirche (anerkannt unterAngehoerigen zweckPasst : Bool)
  /-- lit d: Opferstöcke bei Kapellen oder Bildstöcken -/
  | opferstock (beiKapelleOderBildstock : Bool)
  /-- lit e: Versand schriftlicher Aufforderungen oder Aufrufe auf Plakaten, in Presse, Film, Fernsehen, Rundfunk -/
  | medium (versandOderMedium : Bool)
  /-- lit f: gemeinsame Interessen, untereinander -/
  | interessen (zusammengeschlossen untereinander : Bool)
  /-- lit g: geschlossene Veranstaltung, untereinander -/
  | veranstaltung (geschlossen untereinander : Bool)
  /-- lit h: Betrieb, Anstalt, Dienststelle, untereinander -/
  | betrieb (angehoerige untereinander : Bool)
  /-- lit i: Hausbewohner in eigenen Angelegenheiten, untereinander -/
  | haus (bewohner eigeneAngelegenheiten untereinander : Bool)

def ausnahmeRegel : Ausnahme → Bool
  | .gebietskoerperschaft v => v
  | .schule a g => a && g
  | .kirche a u z => a && u && z
  | .opferstock k => k
  | .medium m => m
  | .interessen z u => z && u
  | .veranstaltung g u => g && u
  | .betrieb a u => a && u
  | .haus b e u => b && e && u

/-- § 3 am Stichtag `stichtag` (seit 1. 10. 1977). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Bool := abGeltung ⟨1977, 10, 1⟩ stichtag (ausnahmeRegel a)

/-- Schüler sammeln außerhalb des Schulgebäudes nicht ausnahmsfrei. -/
theorem tir_schule_nur_im_gebaeude (a : Bool) : ausnahmeRegel (.schule a false) = false := by
  cases a <;> rfl

/-- Die Ausnahme erspart die Bewilligung, aber nicht den Verstoß gegen § 6: In Dienststellen und Schulen bleibt das Aufsuchen
    verboten. -/
theorem tir_ausnahme_befreit_nicht_von_paragraph6 (a : Ausnahme) (h : ausnahmeRegel a = true) (bew angek : Bool) :
    verbotRegel ⟨true, ausnahmeRegel a, bew, false, angek⟩ = .ja ∧
    verbotRegel ⟨true, ausnahmeRegel a, bew, true, angek⟩ = .nein := by
  rw [h]; cases bew <;> cases angek <;> exact ⟨rfl, rfl⟩

example : ausnahmeRegel (.gebietskoerperschaft true) = true ∧ ausnahmeRegel (.kirche true false true) = false ∧
    ausnahmeRegel (.kirche true true true) = true ∧ ausnahmeRegel (.opferstock false) = false ∧
    ausnahmeRegel (.medium true) = true ∧ ausnahmeRegel (.interessen true false) = false ∧
    ausnahmeRegel (.veranstaltung true true) = true ∧ ausnahmeRegel (.betrieb true true) = true ∧
    ausnahmeRegel (.haus true false true) = false ∧ ausnahmeRegel (.haus true true true) = true ∧
    ausnahme ⟨1977, 9, 30⟩ (.medium true) = none ∧ ausnahme ⟨1977, 10, 1⟩ (.medium true) = some true := by decide

/-! ## Inhalt der Bewilligung (§ 4 Abs 5) -/

inductive Angabe where
  | geltungsbereich
  | durchfuehrungUndAusweise
  | verwendung
  | entlohnung
  deriving DecidableEq, Repr

structure Bescheid where
  geltungsbereich : Bool
  durchfuehrungUndAusweise : Bool
  verwendung : Bool
  /-- eine Entlohnung ist vorgesehen -/
  entlohnungVorgesehen : Bool
  entlohnung : Bool
  /-- mehrere Zwecke: die Aufteilung ist anzugeben -/
  mehrereZwecke : Bool
  aufteilung : Bool

/-- Fehlende Pflichtangaben. -/
def fehlendeAngaben (b : Bescheid) : List Angabe :=
  (if b.geltungsbereich then [] else [.geltungsbereich]) ++
  (if b.durchfuehrungUndAusweise then [] else [.durchfuehrungUndAusweise]) ++
  (if b.verwendung && (!b.mehrereZwecke || b.aufteilung) then [] else [.verwendung]) ++
  (if !b.entlohnungVorgesehen || b.entlohnung then [] else [.entlohnung])

/-- Bei nur einem Zweck fehlt mit angegebener Verwendung auch ohne Aufteilung nichts zu lit c. -/
theorem tir_ein_zweck_keine_aufteilung (b : Bescheid) (h : b.mehrereZwecke = false) (hv : b.verwendung = true) :
    Angabe.verwendung ∉ fehlendeAngaben b := by
  obtain ⟨g, d, v, e, el, m, a⟩ := b
  subst h hv
  cases g <;> cases d <;> cases e <;> cases el <;> cases a <;> simp [fehlendeAngaben]

/-- Befund `tir_bescheid_ohne_entlohnung_ohne_lit_d`: Ohne vorgesehene Entlohnung fehlt lit d nie. -/
theorem tir_bescheid_ohne_entlohnung_ohne_lit_d (b : Bescheid) (h : b.entlohnungVorgesehen = false) :
    Angabe.entlohnung ∉ fehlendeAngaben b := by
  obtain ⟨g, d, v, e, el, m, a⟩ := b
  subst h
  cases g <;> cases d <;> cases v <;> cases m <;> cases a <;> simp [fehlendeAngaben]

example : fehlendeAngaben ⟨true, true, true, false, false, false, false⟩ = [] ∧
    fehlendeAngaben ⟨false, false, true, true, false, true, false⟩ =
      [.geltungsbereich, .durchfuehrungUndAusweise, .verwendung, .entlohnung] := by decide

/-! ## Zuständigkeit (§ 5 Abs 1) -/

inductive Behoerde where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- § 5 Abs 1: `einBezirk` schließt eine einzige Gemeinde ein. -/
def behoerdeRegel (eineGemeinde einBezirk verwendetInGemeinde kommtGemeindeZugute : Bool) : Behoerde :=
  if eineGemeinde && (verwendetInGemeinde || kommtGemeindeZugute) then .gemeinde
  else if einBezirk || eineGemeinde then .bezirksverwaltungsbehoerde
  else .landesregierung

/-- § 5 am Stichtag `stichtag` (Fassung seit 1. 9. 2012). -/
def behoerde (stichtag : Datum) (g b v z : Bool) : Option Behoerde := abGeltung ⟨2012, 9, 1⟩ stichtag (behoerdeRegel g b v z)

/-- Eine Gemeindesammlung, deren Erlös anderswo hingeht und der Gemeinde nicht zugutekommt, ist Sache des Bezirks. -/
theorem tir_gemeindesammlung_fuer_andere_bezirk (b : Bool) : behoerdeRegel true b false false = .bezirksverwaltungsbehoerde := by
  cases b <;> rfl

example : behoerde ⟨2012, 9, 1⟩ true true true false = some .gemeinde ∧ behoerde ⟨2012, 8, 31⟩ true true true false = none ∧
    behoerdeRegel true true false true = .gemeinde ∧ behoerdeRegel false true true true = .bezirksverwaltungsbehoerde ∧
    behoerdeRegel false false true true = .landesregierung := by decide

/-! ## Widerruf (§ 7 Abs 2) -/

inductive Widerruf where
  /-- Die Behörde kann widerrufen (Ermessen). -/
  | ermessen
  /-- Kein Grund nach § 7 Abs 2; andere Bestimmungen sind damit nicht geprüft. -/
  | keinGrund
  deriving DecidableEq, Repr

def widerrufRegel (verstossBeiDurchfuehrung : Bool) : Widerruf :=
  if verstossBeiDurchfuehrung then .ermessen else .keinGrund

/-- § 7 Abs 2 am Stichtag `stichtag`. -/
def widerruf (stichtag : Datum) (v : Bool) : Option Widerruf := abGeltung ⟨1977, 10, 1⟩ stichtag (widerrufRegel v)

example : widerruf ⟨2027, 1, 4⟩ true = some .ermessen ∧ widerruf ⟨2027, 1, 4⟩ false = some .keinGrund ∧
    widerruf ⟨1977, 9, 30⟩ true = none := by decide

/-! ## Strafen (§ 10) -/

/-- Die Verstöße der Abs 1 (lit a bis g) und 2 (lit a bis c). -/
inductive Verstoss where
  | ohneBewilligung
  | ankuendigung
  | warenhinweis
  | auflagen
  | aufsuchen
  | einsichtVerweigert
  | nachweisVerweigert
  | falscheAngabenGegenueberBehoerde
  | irrefuehrendeAngaben
  | stoerungDurchIrrefuehrung
  deriving DecidableEq, Repr

structure Ahndung where
  geldstrafeMaxCent : Nat
  verfallImErmessen : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1, 3 und 4: Geldstrafe bis 730 Euro (Versuch wie Tat); Verfall im Ermessen bei erschwerenden Umständen, bei lit a
    auch ohne sie. -/
def strafRegel (v : Verstoss) (_versuch erschwerend : Bool) : Ahndung :=
  ⟨73000, erschwerend || v == .ohneBewilligung⟩

/-- § 10 Abs 3: Der Versuch ändert den Rahmen nicht (ausgewiesen). -/
theorem tir_versuch_wie_tat (v : Verstoss) (e : Bool) : strafRegel v true e = strafRegel v false e := rfl

/-- § 10 am Stichtag `stichtag` (Fassung seit 31. 3. 2017). -/
def strafe (stichtag : Datum) (v : Verstoss) (versuch erschwerend : Bool) : Option Ahndung :=
  abGeltung ⟨2017, 3, 31⟩ stichtag (strafRegel v versuch erschwerend)

/-- Befund `tir_verfall_lit_a_ohne_erschwerung`: Ohne erschwerende Umstände kommt der Verfall genau bei der Sammlung ohne
    Bewilligung in Betracht. -/
theorem tir_verfall_lit_a_ohne_erschwerung (v : Verstoss) (u : Bool) :
    (strafRegel v u false).verfallImErmessen = true ↔ v = .ohneBewilligung := by
  cases v <;> simp [strafRegel]

example : strafe ⟨2017, 3, 31⟩ .auflagen false true = some ⟨73000, true⟩ ∧ strafe ⟨2017, 3, 30⟩ .auflagen false true = none ∧
    strafe ⟨2027, 1, 4⟩ .warenhinweis true false = some ⟨73000, false⟩ := by
  decide

/-! ## Altbewilligungen (§ 11) -/

def paragraphAnwendbar (beimInkrafttretenBewilligt : Bool) (paragraph : Nat) : Bool :=
  !beimInkrafttretenBewilligt || paragraph == 6 || paragraph == 7 || paragraph == 9

/-- Für Altbewilligungen gelten §§ 6, 7 und 9, nicht die Strafen (§ 10). -/
theorem tir_altbewilligung_nur_6_7_9 :
    paragraphAnwendbar true 6 = true ∧ paragraphAnwendbar true 7 = true ∧ paragraphAnwendbar true 9 = true ∧
    paragraphAnwendbar true 10 = false ∧ paragraphAnwendbar true 4 = false ∧ paragraphAnwendbar false 10 = true := by
  decide

end AustrianLawLean.TirSG.Pflichten
