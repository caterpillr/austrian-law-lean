import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Disziplinarstrafen, einstweilige Maßnahme, Kosten und Verwaltungsstrafe (§§ 63, 64, 80, 82 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer 20007942), geltende Fassung am 31. Dezember 2026: § 63
(`NOR40150276`, seit 1. Jänner 2014), § 64 (`NOR40141881`), § 80 (`NOR40259237`, seit 1. Jänner 2024), § 82 (`NOR40271102`,
seit 1. September 2025). Gelesen: §§ 61 bis 87 im Wortlaut (Gesamtfassung); frühere Fassungen des § 80 (`NOR40141897`) und des
§ 82 (`NOR40141899`) im Vergleich.

Zitate (wörtlich, Auszug):
* § 63 Abs 6: „widrigenfalls der angefochtene Beschluss außer Kraft tritt“
* § 64 Abs 1 Z 2: „die Geldstrafe bis zum Dreißigfachen der Kammerumlage für selbständige Mitglieder“
* § 64 Abs 7: „höchstens für die Dauer von drei Jahren verhängt werden“
* § 64 Abs 9: „nur zu verhängen, wenn der bzw. dem Beschuldigten ein Disziplinarvergehen gemäß § 61 Abs. 2 zur Last gelegt
  wird“
* § 82 Abs 1: „mit einer Geldstrafe bis zu 2.500,-- Euro zu bestrafen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 64 gilt seit 15. August 2012; für Disziplinarsachen mit Verweisungsbeschluss vor diesem Tag gelten die Straf- und
Verfahrensbestimmungen des Tierärztegesetzes BGBl. Nr. 16/1975 (§ 84 Abs 3, Eingabe `verweisungVorher`, dann `none`, `geltendesRecht`). § 63 in
dieser Fassung gilt seit 1. Jänner 2014, § 80 seit 1. Jänner 2024 (früher nannte Abs 3 die Aufhebung durch ein
Verwaltungsgericht nicht), § 82 seit 1. September 2025 (früher „Verschwiegenheitspflicht“, gleiche Höchststrafe).

## Rechtsprechung

Abfragen wie in `AustrianLawLean.TAeKG.Mitgliedschaft` (1. Jänner 2027): keine Entscheidung zu §§ 63, 64, 80 oder 82 gefunden.

## Befunde

* **Streichung nur für die schweren Fälle:** Die Streichung aus der Tierärzteliste kommt nur bei einem Vergehen nach § 61 Abs 2
  in Betracht (Berufsausübung trotz befristeter Untersagung, oder gerichtliche Verurteilung wegen Vorsatz zu mehr als sechs
  Monaten oder zumindest 360 Tagessätzen); eine andere Pflichtverletzung genügt nicht (`streichung_nur_abs2`).
* **Bedingte Nachsicht nicht für den Verweis:** Nur Geldstrafe, befristete Untersagung und Streichung können bedingt verhängt
  werden (`bedingt_nie_verweis`).
* **Beschwerde gegen die einstweilige Maßnahme:** Beschließt die Disziplinarkommission binnen zwei Wochen weder Erhebungen noch
  die Einleitung, tritt der Beschluss außer Kraft (`massnahmeFaellt`).

## Annahmen (Lesarten)

(1) Die zweiwöchige Frist des § 63 Abs 6 endet nach § 33 Abs 2 AVG (über § 72 Abs 1 Z 1 TÄKG) am nächsten Werktag, wenn sie auf
einen freien Tag fällt. (2) § 64 Abs 9 ist abschließend: Vergehen nur nach § 61 Abs 1, ohne Abs 2, genügen nicht. (3) Die
Bewährungsfrist zählt in Monaten. (4) Die Verlängerung nach Abs 4 rechnet die neue Gesamtdauer.

## Nicht modelliert

* § 63 Abs 1 bis 5 (Voraussetzungen, Gehör, Zustellung; nur die Wertung des Abs 1 wird nicht gerechnet), § 64 Abs 3 Satz 2
  (Strafbemessung), Abs 5 Satz 2 (Zeiten ohne Berufsausübung: Eingabe `ausgeschlosseneTage`), Abs 6 (Veröffentlichung) und
  Abs 8 (Umfang der Untersagung); § 80 Abs 2, 5 und 6 (Höhe und Einbringung); § 82 Abs 2 ist nur als Versuch modelliert.
* COVID-19: Ob die zweiwöchige Frist des § 63 Abs 6 im Frühjahr 2020 verlängert war, ist nicht geprüft: Für Fristen, die
  zwischen 22. März und 30. April 2020 berühren, gibt `massnahmeFrist` `none`.
* VStG § 31 (Verfolgungsverjährung des § 82).
-/

-- Modultabelle: §§ 63, 64, 80 und 82 TÄKG (einstweilige Maßnahme, Disziplinarstrafen, Kosten, Verwaltungsstrafe) | `streichung_nur_abs2`, `bedingt_nie_verweis`, `taekg_geldstrafe_grenze`

namespace AustrianLawLean.TAeKG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Die Disziplinarstrafen des § 64 Abs 1.
@key 20007942/p64/abs1 -/
inductive Art where
  | verweis | geldstrafe | untersagung | streichung
  deriving DecidableEq, Repr

/-- § 61 Abs 2 Z 2: Verurteilung eines Gerichts wegen vorsätzlicher Straftaten zu Freiheitsstrafe von mehr als sechs Monaten
    oder Geldstrafe von zumindest 360 Tagessätzen. -/
def schwereVerurteilung (vorsaetzlich : Bool) (freiheitsMonate tagessaetze : Nat) : Bool :=
  vorsaetzlich && (decide (6 < freiheitsMonate) || decide (360 ≤ tagessaetze))

/-- § 61 Abs 2: die zwei genannten Fälle.
@key 20007942/p61/abs2
@nicht-modelliert 20007942/p61/abs1: Beeinträchtigung des Ansehens und Verletzung der Berufspflichten; Wertung.
@nicht-modelliert 20007942/p61/abs3: Geltung für vorübergehende Dienstleister.
@nicht-modelliert 20007942/p61/abs4: Ausnahme für die dienstliche Tätigkeit im öffentlichen Dienst.
@nicht-modelliert 20007942/p61/abs5: Gerichtlicher oder Verwaltungsstraftatbestand schließt die Verfolgung nicht aus.
@nicht-modelliert 20007942/p61/abs6: Keine zweite disziplinäre Bestrafung durch einen anderen Träger.
@nicht-modelliert 20007942/p61/abs7: Fahrlässigkeit genügt.
@nicht-modelliert 20007942/p61/abs8: Keine Verfolgung bei geringer Schuld ohne bedeutende Folgen. -/
def abs2Fall (ausuebungTrotzUntersagung : Bool) (verurteilungSchwer : Bool) : Bool :=
  ausuebungTrotzUntersagung || verurteilungSchwer

/-- § 64 Abs 9: Die Streichung darf nur bei einem Vergehen nach § 61 Abs 2 verhängt werden; `nein` sicher, `ja` nur als
    notwendige Voraussetzung (die übrigen Bedingungen der Bemessung sind Wertung). Rückgabe: ob Abs 9 nicht entgegensteht.
@key 20007942/p64/abs9 -/
def streichungNichtAusgeschlossen (ausuebungTrotzUntersagung vorsaetzlich : Bool) (freiheitsMonate tagessaetze : Nat) : Bool :=
  abs2Fall ausuebungTrotzUntersagung (schwereVerurteilung vorsaetzlich freiheitsMonate tagessaetze)

/-- Ohne Berufsausübung trotz Untersagung und ohne schwere Verurteilung scheidet die Streichung aus. -/
theorem streichung_nur_abs2 (vorsaetzlich : Bool) (m t : Nat) (h : schwereVerurteilung vorsaetzlich m t = false) :
    streichungNichtAusgeschlossen false vorsaetzlich m t = false := by
  simp [streichungNichtAusgeschlossen, abs2Fall, h]

/-- § 64 Abs 1 Z 2: Geldstrafe höchstens das Dreißigfache der Kammerumlage für selbständige Mitglieder (Cent). -/
def geldstrafeZulaessig (betrag umlage : Nat) : Bool := decide (betrag ≤ 30 * umlage)

/-- Die Grenze ist genau: das Dreißigfache ist zulässig, ein Cent mehr nicht. -/
theorem taekg_geldstrafe_grenze (umlage : Nat) :
    geldstrafeZulaessig (30 * umlage) umlage = true ∧ geldstrafeZulaessig (30 * umlage + 1) umlage = false := by
  simp [geldstrafeZulaessig]

/-- § 64 Abs 7: Die befristete Untersagung dauert höchstens drei Jahre (in Monaten).
@key 20007942/p64/abs7
@nicht-modelliert 20007942/p64/abs8: Umfang der Untersagung (Inland, ausgenommen Dienstpflichten im öffentlichen Dienst). -/
def untersagungsdauerZulaessig (monate : Nat) : Bool := decide (0 < monate ∧ monate ≤ 36)

/-- § 64 Abs 2: bedingte Nachsicht: nur für Geldstrafe, befristete Untersagung oder Streichung; Prognose (Androhung genügt) und
    Generalprävention als Wertungen; Vorleben: keine oder keine andere Strafe als ein Verweis, oder getilgt.
@key 20007942/p64/abs2 -/
def bedingtZulaessig (art : Art) (androhungGenuegt keinGeneralpraeventivesBeduerfnis : Wertung)
    (vorlebenUnbedenklich : Bool) (probemonate : Nat) : Wertung :=
  if art = .verweis || !vorlebenUnbedenklich || probemonate < 12 || 36 < probemonate then .nein
  else Wertung.und androhungGenuegt keinGeneralpraeventivesBeduerfnis

/-- Ein Verweis kann nie bedingt verhängt werden. -/
theorem bedingt_nie_verweis (a g : Wertung) (v : Bool) (p : Nat) : bedingtZulaessig .verweis a g v p = .nein := by
  simp [bedingtZulaessig]

/-- § 64 Abs 4: Bei neuem Vergehen in der Bewährungsfrist wird widerrufen oder die Frist auf höchstens fünf Jahre verlängert.
@key 20007942/p64/abs4 -/
def verlaengerungZulaessig (neueGesamtmonate : Nat) : Bool := decide (neueGesamtmonate ≤ 60)

/-- § 64 Abs 5: Ohne Widerruf gilt die Strafe mit Ablauf der Bewährungsfrist als nachgesehen (also ab dem Tag danach); Zeiten
    ohne Berufsausübung (`ausgeschlosseneTage`) werden nicht eingerechnet.
@key 20007942/p64/abs5
@nicht-modelliert 20007942/p64/abs3: Nur eine Strafe für mehrere Vergehen (außer Abs 6) und Bemessung.
@nicht-modelliert 20007942/p64/abs6: Veröffentlichung des Erkenntnisses. -/
def nachgesehen (widerrufen : Bool) (beginn heute : Datum) (ausgeschlosseneTage probemonate : Nat) : Bool :=
  !widerrufen && Datum.lt ((beginn.plusMonate probemonate).plusTage ausgeschlosseneTage) heute

/-! ## Geltung und Übergang (§ 84 Abs 3) -/

/-- Das neue Disziplinarrecht am Tag `stichtag`: `none` vor dem 15. August 2012 und in Disziplinarsachen, in denen der
    Verweisungsbeschluss vorher gefasst war (§ 84 Abs 3: Straf- und Verfahrensbestimmungen des Tierärztegesetzes 1975).
@key 20007942/p84/abs3
@nicht-modelliert 20007942/p84/abs1: Übergang der Disziplinarkommission bis 31. Dezember 2013.
@nicht-modelliert 20007942/p84/abs2: Funktionsperiode der Disziplinaranwältin. -/
def geltendesRecht {α : Type} (stichtag : Datum) (verweisungVorher : Bool) (ergebnis : α) : Option α :=
  if Datum.le ⟨2012, 8, 15⟩ stichtag && !verweisungVorher then some ergebnis else none

/-- § 64 Abs 1 Z 2 und Abs 7 am Tag `stichtag` (mit Übergang). -/
def geldstrafeZulaessigAm (stichtag : Datum) (verweisungVorher : Bool) (betrag umlage : Nat) : Option Bool :=
  geltendesRecht stichtag verweisungVorher (geldstrafeZulaessig betrag umlage)

/-- § 64 Abs 7 am Tag `stichtag` (mit Übergang). -/
def untersagungsdauerZulaessigAm (stichtag : Datum) (verweisungVorher : Bool) (monate : Nat) : Option Bool :=
  geltendesRecht stichtag verweisungVorher (untersagungsdauerZulaessig monate)

example : geldstrafeZulaessigAm ⟨2027, 1, 4⟩ false 100 10 = some true := by decide +kernel
example : geldstrafeZulaessigAm ⟨2012, 8, 14⟩ false 100 10 = none := by decide +kernel
example : geldstrafeZulaessigAm ⟨2027, 1, 4⟩ true 100 10 = none := by decide +kernel
example : untersagungsdauerZulaessigAm ⟨2012, 8, 15⟩ false 36 = some true := by decide +kernel

/-! ## Einstweilige Maßnahme (§ 63 Abs 6) -/

/-- § 63 Abs 3 und 6: Das Fassungsdatum des § 63 (1. Jänner 2014). -/
def fassung63 : Datum := ⟨2014, 1, 1⟩

/-- § 63 Abs 6: letzter Tag der zwei Wochen ab Einlangen der Beschwerde; `none` vor der Fassung oder wenn die Frist die
    Wochen vom 22. März bis 30. April 2020 berührt.
@key 20007942/p63/abs6
@nicht-modelliert 20007942/p63/abs1: Voraussetzungen der Untersagung bis zum rechtskräftigen Abschluss (Wertung).
@nicht-modelliert 20007942/p63/abs2: Gehör, bei Gefahr im Verzug nachträglich.
@nicht-modelliert 20007942/p63/abs4: Zustellung des Beschlusses.
@nicht-modelliert 20007942/p63/abs5: Keine aufschiebende Wirkung der Beschwerde. -/
def massnahmeFrist (einlangen : Datum) : Option Datum :=
  let ende := fristendeAvg33 (einlangen.plusTage 14)
  if !Datum.le fassung63 einlangen then none
  else if Datum.le einlangen ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then none
  else some ende

/-- § 63 Abs 6: Der angefochtene Beschluss tritt außer Kraft, wenn bis zum Fristende weder Erhebungen noch die Einleitung
    beschlossen sind; vor Ablauf `offen`. `beschlossen` ist der Tag des Beschlusses. -/
def massnahmeFaellt (einlangen : Datum) (beschlossen : Option Datum) (heute : Datum) : Option Wertung :=
  (massnahmeFrist einlangen).map (fun ende =>
    match beschlossen with
    | some b => if Datum.le b ende then .nein else .ja
    | none => if Datum.lt ende heute then .ja else .offen)

/-- § 63 Abs 3: Die Maßnahme tritt mit der rechtskräftigen Beendigung des Verfahrens jedenfalls außer Kraft; vorher ist sie
    aufzuheben, wenn die Voraussetzungen nicht mehr vorliegen.
@key 20007942/p63/abs3 -/
def massnahmeEndet (rechtskraeftigBeendet : Bool) (voraussetzungenWeg : Wertung) : Wertung :=
  if rechtskraeftigBeendet then .ja else voraussetzungenWeg

/-! ## Kosten (§ 80) -/

/-- Wer die Verfahrenskosten trägt. -/
inductive Kostentraeger where
  | beschuldigte | kammer
  deriving DecidableEq, Repr

/-- Ausgang des Disziplinarverfahrens für die Kosten. -/
inductive Ausgang where
  | schuldspruch | freispruch | aufgehoben
  deriving DecidableEq, Repr

/-- § 80 Abs 1 und 3: Bei Schuldspruch trägt die beschuldigte Person die Kosten, außer sie sind uneinbringlich; bei Freispruch,
    Aufhebung durch ein Landesverwaltungsgericht oder Höchstgericht und bei Uneinbringlichkeit die Kammer. `none`, wenn die
    Entscheidung vor dem 1. Jänner 2024 fiel und aufgehoben wurde (alte Fassung nannte das nicht).
@key 20007942/p80/abs1
@key 20007942/p80/abs3
@nicht-modelliert 20007942/p80/abs2: Pauschalbetrag nach freiem Ermessen.
@nicht-modelliert 20007942/p80/abs5: Erhebungskosten im Pauschalbetrag.
@nicht-modelliert 20007942/p80/abs6: Zufluss der Geldstrafen und Einbringung nach dem VVG. -/
def verfahrenskosten (tag : Datum) (a : Ausgang) (uneinbringlich : Bool) : Option Kostentraeger :=
  if a = .aufgehoben && Datum.lt tag ⟨2024, 1, 1⟩ then none
  else if uneinbringlich then some .kammer
  else match a with
    | .schuldspruch => some .beschuldigte
    | _ => some .kammer

/-- § 80 Abs 4: Die Verteidigerkosten trägt in allen Fällen die beschuldigte Person.
@key 20007942/p80/abs4 -/
def verteidigerkosten (_a : Ausgang) : Kostentraeger := .beschuldigte

/-- Auch bei Freispruch trägt die beschuldigte Person ihre Verteidigerkosten (Abs 4), die Verfahrenskosten nicht (Abs 3). -/
theorem freispruch_verteidiger (tag : Datum) :
    verfahrenskosten tag .freispruch false = some .kammer ∧ verteidigerkosten .freispruch = .beschuldigte := by
  constructor
  · simp [verfahrenskosten]
  · rfl

/-! ## Verwaltungsstrafe (§ 82) -/

/-- § 82 Abs 1 und 2: Höchststrafe in Cent für die Verletzung der Geheimhaltungspflicht (§§ 7, 81), auch für den Versuch; `none`,
    wenn die Tat in die Zuständigkeit der Gerichte fällt (dann keine Verwaltungsübertretung) oder offen ist, ob sie das tut.
@key 20007942/p82/abs1
@key 20007942/p82/abs2 -/
def hoechststrafe (verletzt versucht : Bool) (gerichtlichStrafbar : Wertung) : Option Nat :=
  if !(verletzt || versucht) then some 0
  else match gerichtlichStrafbar with
    | .nein => some 250000
    | _ => none

/-! ## Beispiele -/

example : schwereVerurteilung true 6 0 = false := by decide
example : schwereVerurteilung true 7 0 = true := by decide
example : schwereVerurteilung true 0 359 = false := by decide
example : schwereVerurteilung true 0 360 = true := by decide
example : schwereVerurteilung false 24 900 = false := by decide
example : streichungNichtAusgeschlossen true false 0 0 = true := by decide
example : streichungNichtAusgeschlossen false true 7 0 = true := by decide
/-- Beispiel zu `streichung_nur_abs2`. -/
example : streichungNichtAusgeschlossen false true 6 359 = false := streichung_nur_abs2 _ _ _ (by decide)
/-- Beispiel zu `taekg_geldstrafe_grenze`: Umlage 500 Euro, Höchststrafe 15.000 Euro. -/
example : geldstrafeZulaessig (30 * 50000) 50000 = true ∧ geldstrafeZulaessig (30 * 50000 + 1) 50000 = false :=
  taekg_geldstrafe_grenze 50000
example : untersagungsdauerZulaessig 36 = true := by decide
example : untersagungsdauerZulaessig 37 = false := by decide
example : untersagungsdauerZulaessig 0 = false := by decide
example : bedingtZulaessig .geldstrafe .ja .ja true 12 = .ja := by decide
example : bedingtZulaessig .untersagung .ja .offen true 36 = .offen := by decide
example : bedingtZulaessig .streichung .nein .offen true 24 = .nein := by decide
example : bedingtZulaessig .geldstrafe .ja .ja false 24 = .nein := by decide
example : bedingtZulaessig .geldstrafe .ja .ja true 11 = .nein := by decide
example : bedingtZulaessig .geldstrafe .ja .ja true 37 = .nein := by decide
/-- Beispiel zu `bedingt_nie_verweis`. -/
example : bedingtZulaessig .verweis .ja .ja true 12 = .nein := bedingt_nie_verweis _ _ _ _
example : verlaengerungZulaessig 60 = true := by decide
example : verlaengerungZulaessig 61 = false := by decide
example : nachgesehen false ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ 0 24 = true := by decide +kernel
example : nachgesehen false ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ 0 24 = false := by decide +kernel
example : nachgesehen false ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ 10 24 = false := by decide +kernel
example : nachgesehen true ⟨2025, 3, 1⟩ ⟨2029, 3, 2⟩ 0 24 = false := by decide +kernel
/-- Beispiel: Beschwerde am 1. März 2027 (Montag): Frist bis 15. März. -/
example : massnahmeFrist ⟨2027, 3, 1⟩ = some ⟨2027, 3, 15⟩ := by decide +kernel
/-- Beispiel: Das Ende fällt auf Samstag, 3. April 2027; es endet am Montag, 5. April. -/
example : massnahmeFrist ⟨2027, 3, 20⟩ = some ⟨2027, 4, 5⟩ := by decide +kernel
example : massnahmeFrist ⟨2013, 12, 31⟩ = none := by decide +kernel
example : massnahmeFrist ⟨2020, 3, 10⟩ = none := by decide +kernel
example : massnahmeFaellt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 4, 1⟩ = some .nein := by decide +kernel
example : massnahmeFaellt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) ⟨2027, 4, 1⟩ = some .ja := by decide +kernel
example : massnahmeFaellt ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ = some .offen := by decide +kernel
example : massnahmeFaellt ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = some .ja := by decide +kernel
example : massnahmeEndet true .nein = .ja := by decide
example : massnahmeEndet false .offen = .offen := by decide
example : verfahrenskosten ⟨2027, 1, 5⟩ .schuldspruch false = some .beschuldigte := by decide +kernel
example : verfahrenskosten ⟨2027, 1, 5⟩ .schuldspruch true = some .kammer := by decide +kernel
example : verfahrenskosten ⟨2027, 1, 5⟩ .aufgehoben false = some .kammer := by decide +kernel
example : verfahrenskosten ⟨2023, 12, 31⟩ .aufgehoben false = none := by decide +kernel
example : verfahrenskosten ⟨2024, 1, 1⟩ .aufgehoben false = some .kammer := by decide +kernel
example : verfahrenskosten ⟨2023, 1, 1⟩ .freispruch false = some .kammer := by decide +kernel
example : verteidigerkosten .schuldspruch = .beschuldigte := by decide
example : hoechststrafe true false .nein = some 250000 := by decide
example : hoechststrafe false true .nein = some 250000 := by decide
example : hoechststrafe true false .ja = none := by decide
example : hoechststrafe true false .offen = none := by decide
example : hoechststrafe false false .nein = some 0 := by decide

end AustrianLawLean.TAeKG.Strafen
