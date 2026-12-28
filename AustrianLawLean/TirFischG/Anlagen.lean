import AustrianLawLean.TirFischG.Pacht

/-!
# Tiroler Fischereigesetz 2020: Fischzuchten, Angelteiche, Netzgehege, Aufzuchtgewässer (§§ 34 bis 37)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 34 (`LTI40050114`), § 35 (`LTI40045341`), § 36
(`LTI40045342`), § 37 (`LTI40045343`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 34 Abs 1:** Zuchten zur Produktion „in einer Menge von mehr als 100 kg jährlich“ bedürfen der Bewilligung; „Der Betrieb
  sonstiger Fisch- bzw. Krebszuchten ist der Bezirksverwaltungsbehörde anzuzeigen.“
* **§ 34 Abs 6:** „Die Bewilligung erlischt, wenn der Betrieb nicht innerhalb von drei Jahren nach dem Eintritt der Rechtskraft
  der Bewilligung aufgenommen oder länger als drei Jahre unterbrochen wird.“
* **§ 34 Abs 10:** Der angezeigte Betrieb darf erst aufgenommen werden, wenn die Behörde schriftlich zugestimmt hat oder „wenn
  sie den Betrieb nicht innerhalb von acht Wochen nach dem Einlangen der Anzeige mit Bescheid untersagt hat“.
* **§ 34 Abs 11:** „In Fisch- bzw. Krebszuchtbetrieben darf die Angelfischerei nicht ausgeübt werden.“
* **§ 35 Abs 4:** „In einem Angelteich darf der Fischfang nur von Personen ausgeübt werden, die das 14. Lebensjahr vollendet
  haben. Minderjährige bis zum vollendetem 14. Lebensjahr und Personen, die aufgrund einer physischen oder psychischen
  Einschränkung den Fischfang nicht selbstständig ausüben können, dürfen den Fischfang mit einer Begleitperson, die das 14.
  Lebensjahr vollendet hat, ausüben.“
* **§ 37 Abs 6:** Die beabsichtigte Maßnahme ist „zumindest zwei Wochen vorher schriftlich mitzuteilen“.

## Geltungsbeginn

1. Jänner 2021 (§ 66 Abs 1). § 34 lautete bis 31. Dezember 2023 anders, aber nur beim Eigentumsnachweis (Abs 2, abgerufen zum
1. Juni 2023); Unterlagen sind nicht modelliert. Alte Fischzuchten, Angelteiche, Netzgehege und Aufzuchtgewässer gelten nach
§ 65 Abs 8 bis 11 als bewilligt; das ist nicht modelliert (`bewilligungErloschen` gibt für Rechtskraft vor 2021 `none`).
Die Funktionen ohne Datum beschreiben nur das geltende Recht.

## Rechtsprechung

Zu §§ 34 bis 37 ist in den Rechtssätzen keine Entscheidung gefunden (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG, Justiz zu
‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Genau 100 kg sind nur anzuzeigen (`hundert_kg_nur_anzeige`).**
* **Ein Beauftragter ohne Fischerkarte genügt am Angelteich nicht (`beauftragter_ohne_karte_nicht`).**
* **Ohne Untersagung nach acht Wochen darf die angezeigte Zucht beginnen (`zucht_durch_schweigen`);** Widerrufsgründe nach
  Abs 7 gelten sinngemäß (`zuchtWiderruf`).

## Annahmen und Lesarten

* **Fischerkarte des Betreibers (§ 35 Abs 3):** Ob der Relativsatz nur den Beauftragten meint, ist offen.
* **Alter (§ 35 Abs 4):** Das 14. Lebensjahr ist am 14. Geburtstag vollendet (§ 903 Satz 1 ABGB).
* **Drei Jahre (§ 34 Abs 6):** Am dritten Jahrestag selbst ist es noch nicht erloschen. Fällt er auf einen arbeitsfreien Tag, ist
  bis zum nächsten Werktag offen, ob die Aufnahme noch rechtzeitig ist (§ 33 Abs 2 AVG; Gegenlesart: keine Verschiebung).
* **Acht Wochen:** Ob § 33 Abs 2 AVG verschiebt, ist offen (wie bei `fiktion`).

## Nicht modelliert

* § 34 Abs 2, 4, 5, 8, 9; § 35 Abs 2 (Aufzeichnungen); § 36 Abs 2 (Unterlagen und Angaben) und Abs 5; § 37 Abs 3; § 26 (Verständigung der Anlagenbetreiber).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 34 bis 37 (Fischzucht, Angelteich, Netzgehege, Aufzuchtgewässer) | `zucht_durch_schweigen`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 34: Fisch- und Krebszuchten -/

inductive Zulassung where
  | bewilligung | anzeige
  deriving DecidableEq, Repr

/-- § 34 Abs 1: `produktion` ist die für Besatz oder Speise bestimmte Jahresmenge in kg. -/
def zuchtZulassung (produktionKg : Nat) : Zulassung := if 100 < produktionKg then .bewilligung else .anzeige

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem hundert_kg_nur_anzeige : zuchtZulassung 100 = .anzeige ∧ zuchtZulassung 101 = .bewilligung := by decide

/-- § 34 Abs 2 und 3: Ohne schriftliches Ansuchen keine Bewilligung; mit Ansuchen ist sie zu erteilen, wenn lit a bis d
vorliegen. Fehlt die Zustimmungserklärung des Grundeigentümers (nötig, wenn er nicht selbst ansucht), sagt Abs 2 keine Folge:
`offen`. `grundZustimmung` ist auch `true`, wenn der Werber Grundeigentümer ist. -/
def zuchtBewilligung (antrag grundZustimmung : Bool) (anlagen wasser keineBeeintraechtigung : Wertung) (karteBetreiber : Bool) :
    Wertung :=
  if antrag && karteBetreiber then
    (if grundZustimmung then ja else offen).und (anlagen.und (wasser.und keineBeeintraechtigung))
  else nein

example : zuchtBewilligung true true ja ja ja true = ja := by decide
example : zuchtBewilligung false true ja ja ja true = nein := by decide
example : zuchtBewilligung true false ja ja ja true = offen := by decide
example : zuchtBewilligung true true ja ja ja false = nein := by decide
example : zuchtBewilligung true true ja offen ja true = offen := by decide
example : zuchtBewilligung true true nein offen ja true = nein := by decide

/-- Eine Unterbrechung des Betriebs; `ende = none`, solange sie andauert. -/
structure Unterbrechung where
  beginn : Datum
  ende : Option Datum

/-- § 34 Abs 6: Die Bewilligung ist am `tag` erloschen: nicht binnen drei Jahren ab Rechtskraft aufgenommen oder länger als
drei Jahre unterbrochen (auch wenn später wieder aufgenommen wurde). `aufnahme` ist der Tag der Aufnahme. Zwischen dem dritten
Jahrestag und dem nächsten Werktag `offen` (`fristGewahrt`). `none` bei Rechtskraft vor 2021 (§ 65 Abs 8). -/
def bewilligungErloschen (rechtskraft : Datum) (aufnahme : Option Datum) (unterbrechung : Option Unterbrechung)
    (tag : Datum) : Option Wertung :=
  if vorInkrafttreten rechtskraft then none
  else
    let nichtAufgenommen := (fristGewahrt (rechtskraft.plusJahre 3) (aufnahme.getD tag)).nicht
    let unterbrochen := match unterbrechung with
      | some u =>
        let bis := match u.ende with
          | some e => if Datum.lt e tag then e else tag
          | none => tag
        (fristGewahrt (u.beginn.plusJahre 3) bis).nicht
      | none => nein
    some (nichtAufgenommen.oder unterbrochen)

/-- Der 2. Mai 2026 ist ein Samstag. -/
example : bewilligungErloschen ⟨2023, 5, 2⟩ none none ⟨2026, 5, 2⟩ = some nein := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ none none ⟨2026, 5, 4⟩ = some offen := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ none none ⟨2026, 5, 5⟩ = some ja := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2026, 5, 2⟩) none ⟨2027, 1, 1⟩ = some nein := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2026, 5, 5⟩) none ⟨2027, 1, 1⟩ = some ja := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2024, 1, 1⟩) (some ⟨⟨2024, 1, 1⟩, none⟩) ⟨2027, 1, 1⟩ = some nein := by
  decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2024, 1, 1⟩) (some ⟨⟨2024, 1, 1⟩, none⟩) ⟨2027, 1, 5⟩ = some ja := by
  decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2024, 1, 1⟩) (some ⟨⟨2024, 1, 1⟩, some ⟨2028, 1, 1⟩⟩) ⟨2029, 1, 1⟩ =
    some ja := by decide +kernel
example : bewilligungErloschen ⟨2023, 5, 2⟩ (some ⟨2024, 1, 1⟩) (some ⟨⟨2024, 1, 1⟩, some ⟨2025, 1, 1⟩⟩) ⟨2029, 1, 1⟩ =
    some nein := by decide +kernel
example : bewilligungErloschen ⟨2019, 5, 2⟩ none none ⟨2026, 1, 1⟩ = none := by decide +kernel

/-- § 34 Abs 7 lit a bis c: Widerrufsgründe. -/
def zuchtWiderruf (voraussetzungenWeg : Wertung) (keinNeuerBetreiber einstellungAngezeigt : Bool) : Wertung :=
  voraussetzungenWeg.oder (if keinNeuerBetreiber || einstellungAngezeigt then ja else nein)

example : zuchtWiderruf nein false false = nein := by decide
example : zuchtWiderruf nein true false = ja := by decide
example : zuchtWiderruf offen false true = ja := by decide
example : zuchtWiderruf offen false false = offen := by decide

/-- § 34 Abs 10: Aufnahme des angezeigten Betriebs: schriftliche Zustimmung oder keine Untersagung binnen acht Wochen. -/
def zuchtAufnehmbar (anzeige : Datum) (zustimmung : Bool) (untersagung : Option Datum) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten anzeige then none
  else some (if zustimmung then ja else fiktion (anzeige.plusTage 56) untersagung tag)

/-- Anzeige am Montag, 2. März 2026: Ende Montag, 27. April. -/
theorem zucht_durch_schweigen :
    zuchtAufnehmbar ⟨2026, 3, 2⟩ false none ⟨2026, 4, 27⟩ = some nein ∧
    zuchtAufnehmbar ⟨2026, 3, 2⟩ false none ⟨2026, 4, 28⟩ = some ja := by decide +kernel

example : zuchtAufnehmbar ⟨2026, 3, 2⟩ true none ⟨2026, 3, 3⟩ = some ja := by decide +kernel
example : zuchtAufnehmbar ⟨2020, 3, 2⟩ true none ⟨2020, 3, 3⟩ = none := by decide +kernel

/-! ## § 35: Angelteiche -/

/-- Wer im Angelteich fischen will. -/
structure Teichfischer where
  geburt : Datum
  /-- kann wegen einer Einschränkung nicht selbständig fischen. -/
  eingeschraenkt : Bool
  /-- Geburtsdatum der Begleitperson, wenn eine dabei ist. -/
  begleitung : Option Datum

/-- § 35 Abs 3 Satz 1: Während der Betriebszeit muss der Betreiber oder ein Beauftragter mit gültiger Fischerkarte anwesend
sein. Ob der Kartenzusatz auch den Betreiber selbst trifft, ist eine offene Lesart. -/
def aufsichtAnwesend (anwesend istBeauftragter karte : Bool) : Wertung :=
  if !anwesend then nein
  else if karte then ja
  else if istBeauftragter then nein
  else offen

/-- § 35 Abs 4: ob die Person selbst fischen darf; `none` vor 2021. -/
def teichfischenErlaubt (p : Teichfischer) (tag : Datum) : Option Bool :=
  if vorInkrafttreten tag then none
  else
    let vierzehn (g : Datum) := Datum.vollendetAmAnfang g tag 14
    let selbst := vierzehn p.geburt && !p.eingeschraenkt
    let begleitet := match p.begleitung with
      | some g => vierzehn g
      | none => false
    some (selbst || begleitet)

def musterKind : Teichfischer := { geburt := ⟨2012, 6, 2⟩, eingeschraenkt := false, begleitung := none }

example : teichfischenErlaubt musterKind ⟨2026, 6, 1⟩ = some false := by decide +kernel
example : teichfischenErlaubt musterKind ⟨2026, 6, 2⟩ = some true := by decide +kernel
example : teichfischenErlaubt { musterKind with begleitung := some ⟨2012, 6, 1⟩ } ⟨2026, 6, 1⟩ = some true := by
  decide +kernel
example : teichfischenErlaubt { musterKind with begleitung := some ⟨2012, 6, 2⟩ } ⟨2026, 6, 1⟩ = some false := by
  decide +kernel
example : teichfischenErlaubt ⟨⟨1970, 1, 1⟩, true, none⟩ ⟨2026, 6, 1⟩ = some false := by decide +kernel
example : teichfischenErlaubt ⟨⟨1970, 1, 1⟩, true, some ⟨1990, 1, 1⟩⟩ ⟨2026, 6, 1⟩ = some true := by decide +kernel
example : teichfischenErlaubt musterKind ⟨2020, 6, 1⟩ = none := by decide +kernel

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem beauftragter_ohne_karte_nicht (a : Bool) : aufsichtAnwesend a true false = nein := by cases a <;> rfl

example : aufsichtAnwesend true false false = offen ∧ aufsichtAnwesend true false true = ja := by decide
example : aufsichtAnwesend false false true = nein := by decide

/-! ## §§ 36, 37: Netzgehege und Aufzuchtgewässer -/

/-- § 36 Abs 2 und 3: Ohne schriftliches Ansuchen des Ausübungsberechtigten keine Bewilligung; mit Ansuchen ist sie zu erteilen,
wenn lit a bis c vorliegen. Fehlt die Zustimmungserklärung des Fischereiberechtigten, sagt Abs 2 keine Folge: `offen`. -/
def netzgehegeBewilligung (antrag zustimmungFischereiberechtigter : Bool)
    (ausbruchsicher artenVertraeglich oekologieUnbedenklich : Wertung) : Wertung :=
  if antrag then
    (if zustimmungFischereiberechtigter then ja else offen).und (ausbruchsicher.und (artenVertraeglich.und oekologieUnbedenklich))
  else nein

example : netzgehegeBewilligung true true ja ja ja = ja := by decide
example : netzgehegeBewilligung false true ja ja ja = nein := by decide
example : netzgehegeBewilligung true false ja ja ja = offen := by decide
example : netzgehegeBewilligung true true ja nein offen = nein := by decide
example : netzgehegeBewilligung true true ja offen ja = offen := by decide

/-- § 37 Abs 1 und 2: Festlegung auf Antrag, wenn geeignet; Aufhebung auf Antrag oder wenn nicht mehr geeignet. -/
def aufzuchtFestlegen (antrag : Bool) (geeignet : Wertung) : Wertung := if antrag then geeignet else nein

def aufzuchtAufheben (antragAufhebung : Bool) (nochGeeignet : Wertung) : Wertung :=
  if antragAufhebung then ja else nochGeeignet.nicht

example : aufzuchtFestlegen true ja = ja ∧ aufzuchtFestlegen false ja = nein := by decide
example : aufzuchtAufheben true ja = ja := by decide
example : aufzuchtAufheben false ja = nein := by decide
example : aufzuchtAufheben false nein = ja := by decide

/-- § 34 Abs 11, § 36 Abs 4, § 37 Abs 4: Angelfischerei in Zuchten, Netzgehegen und Aufzuchtgewässern. -/
inductive Anlage where
  | zucht | netzgehege | aufzuchtgewaesser | angelteich | sonstiges
  deriving DecidableEq, Repr

/-- `ausnahme` ist eine Bewilligung nach § 37 Abs 5; sie wirkt nur im Aufzuchtgewässer. Ob sonst gefischt werden darf, sagt
dieser Abschnitt nicht (`offen`). -/
def angelfischereiInAnlage (a : Anlage) (ausnahme : Bool) : Wertung :=
  match a with
  | .zucht | .netzgehege => nein
  | .aufzuchtgewaesser => if ausnahme then offen else nein
  | .angelteich | .sonstiges => offen

example : angelfischereiInAnlage .zucht true = nein := by decide
example : angelfischereiInAnlage .netzgehege true = nein := by decide
example : angelfischereiInAnlage .aufzuchtgewaesser false = nein := by decide
example : angelfischereiInAnlage .aufzuchtgewaesser true = offen := by decide
example : angelfischereiInAnlage .angelteich false = offen := by decide

/-- § 37 Abs 6 Satz 2: Mitteilung zumindest zwei Wochen vorher. -/
def massnahmeRechtzeitigMitgeteilt (mitteilung durchfuehrung : Datum) : Bool :=
  Datum.le (mitteilung.plusTage 14) durchfuehrung

example : massnahmeRechtzeitigMitgeteilt ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true := by decide +kernel
example : massnahmeRechtzeitigMitgeteilt ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = false := by decide +kernel

end AustrianLawLean.TirFischG
