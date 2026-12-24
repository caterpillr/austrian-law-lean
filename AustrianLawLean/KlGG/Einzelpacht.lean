import AustrianLawLean.KlGG.Kuendigung

/-!
# Kleingartengesetz: Einzelpacht, Räumungsklagen nach § 1118 ABGB, Verpachtungspflicht (§§ 8, 10, 13, 18, 19)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, CC BY 4.0.
Keine Rechtsauskunft. Siehe README.

**§ 18 KlGG** (NOR12146563): „Auf unmittelbar zwischen dem Grundeigentümer und dem Kleingärtner abgeschlossene Pachtverträge
(Einzelpachtverträge) sind die Bestimmungen des § 5, § 6 Abs. 2 lit. a bis c und f, § 11 Abs. 5, § 12, § 13, § 14, § 15
sowie § 16 sinngemäß anzuwenden.“

**§ 8 KlGG** (NOR12146553): „Die Bestimmungen des § 7 Abs. 5 finden auf Rechtsstreitigkeiten wegen Aufhebung der Generalpacht und
Räumung des Pachtgegenstandes sinngemäß Anwendung, wenn der Klageanspruch darauf gegründet ist, daß der Generalpächter nach
erfolgter Einmahnung mit der Bezahlung des Pachtzinses dergestalt säumig war, daß er mit Ablauf des Termins den rückständigen
Pachtzins nicht vollständig entrichtet hatte (§ 1118 ABGB.).“

**§ 13 KlGG** (NOR12146558): „Die Bestimmungen des § 12 Abs. 6 finden sinngemäß Anwendung auf Rechtsstreitigkeiten wegen
Aufhebung der Unterpacht und Räumung des Pachtgegenstandes, wenn der Klageanspruch darauf gegründet ist, daß der Unterpächter
nach erfolgter Einmahnung mit der Bezahlung des Pachtzinses dergestalt säumig war, daß er mit Ablauf des Termins den
rückständigen Pachtzins nicht vollständig entrichtet hatte (§ 1118 ABGB.).“

**§ 10 KlGG** (NOR12159414): „Die Generalpächter (§ 4) haben die von ihnen gepachteten Grundstücke (Grundstücksteile) an einzelne
natürliche Personen beziehungsweise an Ehegatten oder Lebensgefährten gemeinsam in Unterpacht weiterzugeben, soweit diese
Grundstücke (Grundstücksteile) nicht für Gemeinschaftseinrichtungen verwendet werden.“

**§ 19 Abs 2 und 3 KlGG** (NOR12146564): Abs 2: „Die den Kleingärtnern nach diesem Bundesgesetze zustehenden Rechte können durch
Satzungen und Gartenordnungen der Kleingärtnervereine oder der Verbände der Kleingärtnervereine weder aufgehoben noch
beschränkt werden.“ Abs 3: „Die Kleingärtnervereine und die Verbände der Kleingärtnervereine sind verpflichtet, die in ihrem
Eigentume stehenden Grundstücke (Grundstücksteile) als Kleingärten zu verpachten, soweit diese Grundstücke
(Grundstücksteile) nicht für Gemeinschaftseinrichtungen verwendet werden.“

## Geltungsbeginn

§§ 8, 18 und 19 gelten seit 10. Jänner 1959 (§ 18 nennt seit 22. März 1990 „§ 11 Abs. 5“ statt „§ 11 Abs. 6“, ohne andere
Wirkung), § 13 in der Fassung seit 1. Mai 1983, § 10 seit 1. September 1999 (vorher ohne Lebensgefährten). Die Funktionen
haben keinen Stichtag; was sie rechnen, hängt von diesen Änderungen nicht ab.

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG §18‘ 3 Treffer, ‚KlGG §13‘ 1, 24. 12. 2026), Wortlaut gelesen: **RS0007830** (4 Ob 501/91,
zu § 3 Abs 2 und § 18: Mitbesitz des Ehegatten, nicht Gegenstand dieses Moduls), **RS0075141** und **RS0075143**
(`KlGG/Kuendigung.lean`), **RS0042345** (5 Ob 133/62): »Die Rechtsmittelbeschränkung im § 13 Abs 2 KlGG bezieht sich nur auf
die Kündigung von Unterpachtverträgen« (Abs 2 ist seit 1. Mai 1983 aufgehoben). Zum Rückstand des Einzelpächters wurde kein
Rechtssatz gefunden.

## Befunde

1. **Der Einzelpächter fällt beim Zinsrückstand unter die Ein-Monats-Frist des § 12:** § 18 nennt § 6 Abs 2 lit d
   (Rückstand länger als drei Monate) nicht, wohl aber § 12. Das Modell liest § 12 Abs 2 lit a als den anzuwendenden
   Rückstandsgrund (**Lesart**: sinngemäße Anwendung); ein Rückstand von zwei Monaten genügt dann schon
   (`einzelpacht_rueckstand_frueher`).
2. Von den Generalpachtgründen gelten beim Einzelpachtvertrag nur lit a, b, c und f (`einzelpacht_gruende`).

## Nicht modelliert

* @nicht-modelliert 10011324/p19/abs2: Satzungen und Gartenordnungen können Rechte der Kleingärtner weder aufheben noch beschränken:
  eine Unwirksamkeit ohne Zahl oder Frist.
* @nicht-modelliert 10011324/p19/abs1: Begriff der Kleingärtnervereine (Statutenzweck).
* Was „sinngemäß“ im Einzelnen ändert (etwa bei den Terminen: § 6 Abs 1 nennt § 18 nicht) und ob § 6 Abs 2 auch auf
  befristete Einzelpachtverträge angewendet wird (Abs 3 nennt § 18 nicht).
* § 12 Abs 5 überträgt § 6 Abs 4 und § 7 Abs 1 und 4 (nur gerichtliche Kündigung, Zug um Zug) auf die Unterpacht und damit
  über § 18 auf die Einzelpacht; hier nicht gerechnet.
* Die Rechtsfolgen der Verfahrensregeln (Unterbrechung, Kostenersatz) in §§ 8 und 13.
-/

-- Modultabelle: §§ 8, 10, 13, 18, 19 KlGG: Einzelpacht, Räumungsklagen nach § 1118 ABGB, Verpachtungspflicht | `einzelpacht_gruende`, `einzelpacht_rueckstand_frueher`

namespace AustrianLawLean.KlGG.Einzelpacht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Kuendigung

/-! ## § 18: was beim Einzelpachtvertrag anzuwenden ist -/

/-- Die Bestimmungen, für die das Gesetz über den Einzelpachtvertrag etwas sagen kann. -/
inductive Bestimmung where
  | pachtzins5
  | kuendigung6Abs1
  | grund6Abs2 (g : GeneralpachtGrund)
  | abloese11Abs5
  | unterpachtzins11
  | abrechnung11a
  | kuendigung12
  | raeumung13
  | uebertragung14
  | tod15
  | aufwendungen16
  | aufwendungen9
  deriving DecidableEq, Repr

/-- § 18: sinngemäß anzuwenden sind § 5, § 6 Abs 2 lit a bis c und f, § 11 Abs 5 und §§ 12 bis 16. Was nicht genannt ist,
    ist nach § 18 nicht anzuwenden (die Aufzählung ist abschließend gelesen).
    @key 10011324/p18/t1 -/
def beiEinzelpachtAnwendbar : Bestimmung → Bool
  | .pachtzins5 => true
  | .grund6Abs2 g => g == .a || g == .b || g == .c || g == .f
  | .abloese11Abs5 => true
  | .kuendigung12 => true
  | .raeumung13 => true
  | .uebertragung14 => true
  | .tod15 => true
  | .aufwendungen16 => true
  | _ => false

/-- Von den sechs Gründen des § 6 Abs 2 gelten beim Einzelpachtvertrag genau lit a, b, c und f. -/
theorem einzelpacht_gruende (g : GeneralpachtGrund) :
    beiEinzelpachtAnwendbar (.grund6Abs2 g) = true ↔
      g ≠ .d ∧ g ≠ .e := by
  cases g <;> decide

/-- § 9 (Ersatz an den Generalpächter) gilt nicht, § 16 (Ersatz an den Unterpächter) schon; § 11 nur in Abs 5. -/
theorem einzelpacht_auswahl :
    beiEinzelpachtAnwendbar .aufwendungen9 = false ∧ beiEinzelpachtAnwendbar .aufwendungen16 = true ∧
    beiEinzelpachtAnwendbar .unterpachtzins11 = false ∧ beiEinzelpachtAnwendbar .abloese11Abs5 = true ∧
    beiEinzelpachtAnwendbar .abrechnung11a = false ∧ beiEinzelpachtAnwendbar .kuendigung6Abs1 = false ∧
    beiEinzelpachtAnwendbar .pachtzins5 = true := by
  decide

/-- Zinsrückstand beim Einzelpachtvertrag: § 12 Abs 2 lit a (länger als ein Monat), nicht § 6 Abs 2 lit d (§ 18 nennt ihn nicht).
    Beginn der Frist nach beiden Lesarten (ab Mahnung oder ab Fälligkeit, `KlGG.Kuendigung.rueckstandUeberFristW`). -/
def einzelpachtRueckstand (r : Fristende.Regel) (k : Fristende.Fristkalender) (faelligkeit mahnung stichtag : Datum) : Wertung :=
  rueckstandUeberFristW r k faelligkeit mahnung stichtag 1

/-- Fällig am 1. März, Mahnung am 10. März 2027: Zum 20. Mai liegt der Einzelpächter schon länger als einen Monat zurück, ein Generalpächter
    noch nicht länger als drei Monate. -/
theorem einzelpacht_rueckstand_frueher :
    einzelpachtRueckstand .zivilrecht Kuendigung.beispielKalender ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 5, 20⟩ = .ja ∧
    einzelpachtRueckstand .zivilrecht Kuendigung.beispielKalender ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 2, 5⟩ = .offen ∧
    generalpaechterRueckstandUeberFrist .zivilrecht Kuendigung.beispielKalender ⟨2027, 3, 10⟩ ⟨2027, 5, 20⟩ = .nein ∧
    beiEinzelpachtAnwendbar (.grund6Abs2 .d) = false := by
  decide +kernel

/-! ## §§ 8 und 13: Räumungsklage wegen Zahlungsverzugs nach § 1118 ABGB -/

/-- §§ 8 und 13: Auf eine Klage auf Aufhebung und Räumung, die auf den Zahlungsverzug nach Mahnung gegründet ist (§ 1118 ABGB),
    gilt § 7 Abs 5 bzw. § 12 Abs 6 sinngemäß (`KlGG.Kuendigung.aufhebungNachAbs5Abs6`: `ja` heißt, die Klage wird wegen der
    Nachzahlung abgewehrt). Auf andere Klagen sagen die Paragraphen nichts (`none`).
    @key 10011324/p8/t1, 10011324/p13/abs1 -/
def raeumungsklage (gestuetztAufMahnverzug bezahltVorSchluss : Bool) (grobesVerschulden : Wertung) : Option Wertung :=
  if gestuetztAufMahnverzug then some (aufhebungNachAbs5Abs6 true bezahltVorSchluss grobesVerschulden) else none

/-- Gezahlt vor Schluss der Verhandlung und ohne grobes Verschulden: abgewehrt; bei anderem Klagegrund nicht geregelt. -/
theorem klgg_raeumung_beispiele :
    raeumungsklage true true .nein = some .ja ∧ raeumungsklage true false .nein = some .offen ∧
    raeumungsklage true true .ja = some .offen ∧ raeumungsklage false true .nein = none := by
  decide

/-- Ohne den Mahnverzug als Klagegrund hilft auch die Nachzahlung nichts Geregeltes: nie ein Ergebnis. -/
theorem raeumung_nur_bei_mahnverzug (b : Bool) (g : Wertung) : raeumungsklage false b g = none := rfl

/-! ## §§ 10 und 19 Abs 3: Weitergabe- und Verpachtungspflicht -/

/-- § 10 (Generalpächter: in Unterpacht weiterzugeben) und § 19 Abs 3 (Vereine und Verbände: eigene Grundstücke zu
    verpachten): „soweit“ die Fläche nicht für Gemeinschaftseinrichtungen verwendet wird. Flächen in Quadratmetern; eine
    Gemeinschaftsfläche größer als die Gesamtfläche ist unmöglich (`none`).
    @key 10011324/p10/t1, 10011324/p19/abs3 -/
def pflichtFlaeche (gesamtM2 gemeinschaftM2 : Nat) : Option Nat :=
  if gemeinschaftM2 ≤ gesamtM2 then some (gesamtM2 - gemeinschaftM2) else none

/-- Die Pflichtfläche und die Gemeinschaftsfläche ergeben zusammen die Gesamtfläche. -/
theorem pflichtFlaeche_ergaenzt (g m p : Nat) (h : pflichtFlaeche g m = some p) : p + m = g := by
  unfold pflichtFlaeche at h
  split at h
  · injection h with h; omega
  · simp at h

theorem pflichtFlaeche_beispiele :
    pflichtFlaeche 10000 800 = some 9200 ∧ pflichtFlaeche 800 800 = some 0 ∧ pflichtFlaeche 800 801 = none := by
  decide

end AustrianLawLean.KlGG.Einzelpacht
