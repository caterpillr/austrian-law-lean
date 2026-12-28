import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Umschreibung23

/-!
# Ausländische Führerscheine: Klassen und Gleichwertigkeit (§§ 8 und 9 FSG-DV)

Wie ein alter EWR-Führerschein umgeschrieben wird und was mit dem ausländischen Dokument geschieht. Welche Drittstaaten gleichwertig sind, rechnet `FSG.Umschreibung23.gleichartig`.

**Befund:** § 8 Abs 4 befristet C und D ab dem 60. Geburtstag auf zwei Jahre; das FSG kennt seit dem 1. September 2026 keine Altersregel mehr (§ 17a Abs 2, `fsgdv_altscheine`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 8 (`NOR40146662`), § 9 (`NOR40268439`) FSG-DV, Gesetzesnummer `10012724`. § 8 gerechnet ab dem 19. Jänner 2013, § 9 Abs 2 ab dem 1. März 2025, davor `offen`.

§ 8 Abs 1 (Satz 3): „Ist in einem ausländischen EWR-Führerschein der Zahlencode 72, 74, 75, 76 oder 77 eingetragen, so ist anlässlich der Umschreibung dieses Führerscheines die Klasse A1, C1, D1, C1E oder D1E einzutragen.“

§ 8 Abs 4 (Satz 3): „Lenkberechtigungen der Klassen C(C1), CE(C1E), D(D1) und DE(D1E) sind jedoch auf fünf Jahre, ab dem vollendeten 60. Lebensjahr nur mehr auf zwei Jahre, gerechnet ab dem Datum der Erteilung, zu befristen.“

§ 9 Abs 2 (Satz 1): „Der umgeschriebene Führerschein ist von der Behörde einzubehalten und der Ausstellungsbehörde zu übermitteln.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH zur Norm „FSG-DV 1997 §8“ (1 Treffer, nicht zum Inhalt), „FSG-DV 1997 §9“ (2 Treffer), LVwG „FSG-DV 1997 §8“ (0), „FSG-DV 1997 §9“ (68 Treffer, die ersten 20 ohne Text gesichtet).

* VwGH 10. 6. 2015, ECLI:AT:VWGH:2015:RA2015110019.L02 (allgemeine Aussage im Rechtssatz, nicht der tragende Grund: Gestritten wurde über die Theorieprüfung und einen Feststellungsbescheid): »Dies trifft für in Bosnien-Herzegowina erteilte Lenkberechtigungen für die Klasse B gemäß § 9 Abs. 1 Z. 2 FSG-DV 1997 zu.«
* VwGH 28. 6. 2001, ECLI:AT:VWGH:2001:2001110026.X01 (zu einer früheren Fassung des § 23 FSG): Statt der allgemeinen Erteilungsvoraussetzungen (§ 3 und §§ 6 bis 12 FSG) sind nur Verkehrszuverlässigkeit und gesundheitliche Eignung zu prüfen. Die Voraussetzungen des § 23 Abs 3 FSG (Mindestalter, Z 1 bis 5) gelten zusätzlich.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 8 Abs 4 Satz 3 nennt für C und D ab 60 zwei Jahre; § 17a Abs 2 FSG nennt seit dem 1. September 2026 keine Altersgrenze. § 8 Abs 4 betrifft nur Neuausstellungen für Führerscheine, die vor dem FSG ausgestellt wurden.

## Annahmen

* Ob ein Führerschein „nicht der Richtlinie 2006/126/EG“ entspricht, ist eine Eingabe.
* § 8 Abs 1 Satz 2 („Beschränkt sich der Berechtigungsumfang des ausländischen Führerscheines auf die Lenkberechtigung für die Klasse B1, so ist die Lenkberechtigung mit Zahlencode 73 einzuschränken.“) kann für sich stehen. Für Führerscheine nach der Richtlinie ist `offen`, ob er gilt.

## Nicht modelliert

* @nicht-modelliert 10012724/p8/abs2: aufgehoben.
* @nicht-modelliert 10012724/p8/abs3: aufgehoben.
* @nicht-modelliert 10012724/p8/abs4/satz2: Verweis auf die Fristberechnung des § 15 Abs 3 Satz 2 FSG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 und 9 FSG-DV (EWR-Codes, Altführerscheine, Gleichwertigkeit, Einbehalten) | `fsgdv_auslandscodes`, `fsgdv_altscheine`, `fsgdv_einbehalten`, `fsgdv_altscheine_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.Auslandsklassen8

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 8 Abs 1 Satz 3: die Klasse zu den Codes 72 und 74 bis 77 eines ausländischen EWR-Führerscheins. `none`: der Satz nennt den Code nicht, oder die Umschreibung liegt vor dem 19. Jänner 2013.

* @key 10012724/p8/abs1/satz3 -/
def klasseZuCode (tag : Datum) (code : Nat) : Option Klasse :=
  if Datum.lt tag ⟨2013, 1, 19⟩ then none else match code with
  | 72 => some .A1
  | 74 => some .C1
  | 75 => some .D1
  | 76 => some .C1E
  | 77 => some .D1E
  | _ => none

/-- § 8 Abs 1 Satz 1: Bei einem Führerschein, der nicht der Richtlinie entspricht, gilt der Umfang, den der Ausstellungsstaat bei einer Umschreibung erteilt hätte.
`none`: der Führerschein entspricht der Richtlinie, § 8 Abs 1 Satz 1 betrifft ihn nicht.

* @key 10012724/p8/abs1/satz1 -/
def umfangNichtRl (entsprichtRichtlinie : Bool) (umschreibungImAusstellungsstaat : List Klasse) : Option (List Klasse) :=
  if entsprichtRichtlinie then none else some umschreibungImAusstellungsstaat

/-- § 8 Abs 1 Satz 2: Kommt Code 73 dazu, weil der ausländische Führerschein nur B1 umfasst? Für Führerscheine nach der Richtlinie ist offen, ob der Satz gilt.

* @key 10012724/p8/abs1/satz2 -/
def code73BeiB1 (entsprichtRichtlinie nurB1 : Bool) : Wertung := if !nurB1 then .nein else if entsprichtRichtlinie then .offen else .ja

/-- § 8 Abs 4 Satz 1: Wer vor dem FSG auf Grund einer EWR-Berechtigung einen österreichischen Führerschein ohne alle Klassen bekam und in Österreich wohnt, kann die fehlenden beantragen, solange die ausländische Berechtigung gilt.

* @key 10012724/p8/abs4/satz1 -/
def neuerFuehrerscheinMoeglich (tag : Datum) (vorFsgAusgestellt wohnsitzAT klassenFehlen auslaendischeGiltNoch : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2013, 1, 19⟩ tag (ofBool (vorFsgAusgestellt && wohnsitzAT && klassenFehlen && auslaendischeGiltNoch))

/-- § 8 Abs 4 Satz 3: Befristung ab Erteilung in Jahren für C, CE, D, DE (auch C1, D1): fünf, ab dem vollendeten 60. Lebensjahr zwei. `none`: andere Klasse, oder Erteilung vor dem 19. Jänner 2013.

* @key 10012724/p8/abs4/satz3 -/
def befristungJahre (k : Klasse) (geburt erteilt : Datum) : Option Nat :=
  if Datum.lt erteilt ⟨2013, 1, 19⟩ then none
  else if k ∈ [Klasse.C, .C1, .CE, .C1E, .D, .D1, .DE, .D1E] then some (if Datum.vollendetAmAnfang geburt erteilt 60 then 2 else 5) else none

/-- § 8 Abs 4 Satz 4: Beide alten Führerscheine sind abzuliefern, der ausländische nur, wenn er der Person überlassen wurde.

* @key 10012724/p8/abs4/satz4 -/
def abzuliefern (oesterreichisch nationalUeberlassen : Bool) : Nat := (if oesterreichisch then 1 else 0) + (if nationalUeberlassen then 1 else 0)

/-- § 9 Abs 1: Gleichwertigkeit, gerechnet in `FSG.Umschreibung23.gleichartig` (Listen, Stichtag 1. März 2025).

* @key 10012724/p9/abs1/satz1
* @key 10012724/p9/abs1/z1
* @key 10012724/p9/abs1/z2 -/
def gleichwertig (s : FSG.Umschreibung23.Staat) (klasseB : Bool) (tag : Datum) : Wertung := FSG.Umschreibung23.gleichartig s klasseB tag

/-- Was mit dem ausländischen Führerschein geschieht. -/
inductive Dokument where
  /-- einbehalten und an die Ausstellungsbehörde übermitteln. -/
  | uebermitteln
  /-- einbehalten, von der Übermittlung darf abgesehen werden. -/
  | uebermittlungErlassbar
  /-- Vermerk „gilt nicht in Österreich“ bei den umgeschriebenen Klassen, zurück an die Person. -/
  | vermerkUndZurueck
  /-- aufbewahren, bei Wiederausreise oder Aufgabe des Wohnsitzes auf Antrag im Tausch zurück. -/
  | aufbewahren
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Sind alle eingetragenen Klassen umgeschrieben, wird übermittelt (in besonders berücksichtigungswürdigen Fällen erlassbar); sonst Vermerk und Rückgabe, geht das nicht, Aufbewahrung.
`none` vor dem 1. März 2025, oder wenn offen ist, ob ein solcher Fall vorliegt.

* @key 10012724/p9/abs2/satz1
* @key 10012724/p9/abs2/satz2
* @key 10012724/p9/abs2/satz3
* @key 10012724/p9/abs2/satz4 -/
def dokumentNachUmschreibung (tag : Datum) (alleKlassenUmgeschrieben : Bool) (beruecksichtigungswuerdig : Wertung) (vermerkMoeglich : Bool) : Option Dokument :=
  if Datum.lt tag ⟨2025, 3, 1⟩ then none
  else if !alleKlassenUmgeschrieben then some (if vermerkMoeglich then .vermerkUndZurueck else .aufbewahren)
  else match beruecksichtigungswuerdig with
    | .ja => some .uebermittlungErlassbar
    | .nein => some .uebermitteln
    | .offen => none

/-- § 8 Abs 1: Codes und Umfang. -/
theorem fsgdv_auslandscodes :
    klasseZuCode ⟨2026, 1, 1⟩ 72 = some .A1 ∧ klasseZuCode ⟨2026, 1, 1⟩ 74 = some .C1 ∧ klasseZuCode ⟨2026, 1, 1⟩ 75 = some .D1 ∧ klasseZuCode ⟨2026, 1, 1⟩ 76 = some .C1E ∧
    klasseZuCode ⟨2013, 1, 19⟩ 77 = some .D1E ∧ klasseZuCode ⟨2013, 1, 18⟩ 72 = none ∧
    klasseZuCode ⟨2026, 1, 1⟩ 73 = none ∧ umfangNichtRl true [.B] = none ∧ umfangNichtRl false [.A, .B] = some [.A, .B] ∧
    code73BeiB1 false true = .ja ∧ code73BeiB1 true true = .offen ∧ code73BeiB1 false false = .nein ∧ code73BeiB1 true false = .nein := by
  decide

/-- § 8 Abs 4: Voraussetzungen, Befristung an der Grenze des 60. Lebensjahrs und Ablieferung. -/
theorem fsgdv_altscheine :
    neuerFuehrerscheinMoeglich ⟨2026, 1, 1⟩ true true true true = .ja ∧ neuerFuehrerscheinMoeglich ⟨2026, 1, 1⟩ false true true true = .nein ∧
    neuerFuehrerscheinMoeglich ⟨2026, 1, 1⟩ true false true true = .nein ∧ neuerFuehrerscheinMoeglich ⟨2026, 1, 1⟩ true true false true = .nein ∧
    neuerFuehrerscheinMoeglich ⟨2026, 1, 1⟩ true true true false = .nein ∧ neuerFuehrerscheinMoeglich ⟨2013, 1, 18⟩ true true true true = .offen ∧
    befristungJahre .C ⟨1966, 8, 31⟩ ⟨2026, 8, 31⟩ = some 2 ∧ befristungJahre .C ⟨1966, 9, 1⟩ ⟨2026, 8, 31⟩ = some 5 ∧ befristungJahre .B ⟨1960, 1, 1⟩ ⟨2026, 1, 1⟩ = none ∧
    befristungJahre .C ⟨1940, 1, 1⟩ ⟨2013, 1, 19⟩ = some 2 ∧ befristungJahre .C ⟨1940, 1, 1⟩ ⟨2013, 1, 18⟩ = none ∧
    abzuliefern true true = 2 ∧ abzuliefern true false = 1 := by
  decide +kernel

/-- § 9: Gleichwertigkeit und Verbleib des Dokuments. -/
theorem fsgdv_einbehalten :
    gleichwertig .schweiz false ⟨2026, 1, 1⟩ = .ja ∧ gleichwertig .usa false ⟨2026, 1, 1⟩ = .nein ∧ gleichwertig .usa true ⟨2026, 1, 1⟩ = .ja ∧
    gleichwertig .schweiz false ⟨2025, 2, 28⟩ = .offen ∧
    dokumentNachUmschreibung ⟨2025, 3, 1⟩ true .nein true = some .uebermitteln ∧
    dokumentNachUmschreibung ⟨2025, 3, 1⟩ true .ja true = some .uebermittlungErlassbar ∧
    dokumentNachUmschreibung ⟨2025, 3, 1⟩ true .offen true = none ∧
    dokumentNachUmschreibung ⟨2025, 3, 1⟩ false .offen true = some .vermerkUndZurueck ∧
    dokumentNachUmschreibung ⟨2025, 3, 1⟩ false .nein false = some .aufbewahren ∧ dokumentNachUmschreibung ⟨2025, 2, 28⟩ true .nein true = none := by
  decide

/-- Stichtag am ersten Tag, D1E in der Befristung und keine Ablieferung ohne Führerschein. -/
theorem fsgdv_altscheine_grenzen :
    neuerFuehrerscheinMoeglich ⟨2013, 1, 19⟩ true true true true = .ja ∧ befristungJahre .D1E ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ = some 5 ∧
    abzuliefern false false = 0 ∧ abzuliefern false true = 1 := by
  decide +kernel

end AustrianLawLean.FSGDV.Auslandsklassen8
