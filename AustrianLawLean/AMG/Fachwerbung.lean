import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachwerbung, Verkaufsförderung, Vorteile und Naturalrabatte (§§ 54, 55, 55a, 55b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 54 (`NOR40256826`), § 55 (`NOR40071257`), § 55a (`NOR40071258`), § 55b
(`NOR40215327`).

* **Fachinformation (§ 54 Abs 1):** Werbung für Befugte „hat, sofern sie 1. für eine Arzneispezialität betrieben wird, für die gemäß § 15 eine Fachinformation … zu veröffentlichen ist, und 2. in
  Druckschriften, über elektronische Trägermedien oder im Wege der Telekommunikation erfolgt, in deutlich lesbarer Form die wesentlichen Informationen … zu enthalten.“
* **Unterlagen (§ 55 Abs 1):** neben diesen Informationen „die Angabe des Zeitpunkts, zu dem die Unterlagen erstellt oder zuletzt geändert worden sind“; Abs 2 bis 4: genau, aktuell, überprüfbar,
  vollständig genug; Zitate wortgetreu mit Quelle; Bezug auf Literatur objektiv mit Quelle.
* **Vorteile (§ 55a Abs 1):** Verboten ist, Befugten „eine Prämie, finanzielle oder materielle Vorteile zu gewähren, anzubieten oder zu versprechen, es sei denn, diese sind von geringem Wert
  und für die medizinische oder pharmazeutische Praxis von Belang“; Abs 4 verbietet auch das Fordern und Annehmen.
* **Repräsentation (Abs 2, 3):** streng auf den Hauptzweck; Reise, Aufenthalt und Teilnahmegebühren nur „bei ausschließlich berufsbezogenen wissenschaftlichen Veranstaltungen“, angemessen,
  nur für Befugte.
* **Naturalrabatte (§ 55b):** verboten (Geben und Annehmen), „sofern es sich dabei um Arzneimittel handelt, die im … Erstattungskodex enthalten sind“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 54, 55, 55a und 55b: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Verkaufsförderung:** § 55a gilt „im Rahmen der Verkaufsförderung“ und nur gegenüber Befugten; außerhalb ist das Ergebnis `nichtErfasst` (anderes Recht, etwa die Standesregeln, kann greifen).
* **Geber und Nehmer:** § 55a Abs 4 verbietet dem Nehmer, was Abs 1 bis 3 verbieten; dieselbe Funktion beantwortet beides.

## Nicht modelliert

* @nicht-modelliert p54/abs2: Verordnungsermächtigung über den Inhalt der Werbung.
* @nicht-modelliert p55a/abs5/satz1: Verordnungsermächtigung.
* @nicht-modelliert p55a/abs5/z1-5: Gegenstände der Verordnungsermächtigung.
* @nicht-modelliert p55a/abs5/s1: Bedachtnahme der Verordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 55, 55a, 55b AMG: Inhalt der Fachwerbung, Vorteile, Veranstaltungen, Naturalrabatte | `amg_vorteile_nur_geringwertig_und_belang`, `amg_naturalrabatt_nur_eko`

namespace AustrianLawLean.AMG.Fachwerbung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- § 54 Abs 1: Muss die Fachwerbung die wesentlichen Informationen der Fachinformation enthalten? `fachinfoPflicht`: Für die Spezialität ist nach § 15 eine Fachinformation zu veröffentlichen;
    `druckElektronischOderTelekom`: Druckschrift, elektronisches Medium oder Telekommunikation.
    * @key p54/abs1/satz1
    * @key p54/abs1/z1
    * @key p54/abs1/z2
    * @key p54/abs1/s1 -/
def wesentlicheInfosPflicht (fachinfoPflicht druckElektronischOderTelekom : Bool) : Bool := fachinfoPflicht && druckElektronischOderTelekom

/-- Eine Unterlage zur Verkaufsförderung, die an Befugte abgegeben wird. -/
structure Unterlage where
  /-- Enthält die wesentlichen Informationen des § 54 Abs 1. -/
  wesentlicheInfos : Bool
  /-- Nennt den Zeitpunkt der Erstellung oder letzten Änderung. -/
  stand : Bool
  /-- Genau, aktuell, überprüfbar und vollständig genug für ein eigenes Bild vom therapeutischen Wert. -/
  ausreichend : Wertung
  /-- Übernimmt Zitate, Tabellen oder Darstellungen aus der Fachliteratur. -/
  uebernimmt : Bool
  /-- Diese sind wortgetreu und mit genauer Quelle (nur von Belang, wenn übernommen). -/
  wortgetreuMitQuelle : Bool
  /-- Nimmt auf Fachliteratur Bezug. -/
  bezug : Bool
  /-- Der wesentliche Inhalt ist mit Quelle objektiv wiedergegeben (nur von Belang, wenn Bezug genommen). -/
  objektivMitQuelle : Wertung

/-- Ein Mangel der Unterlage. -/
inductive Mangel where
  | wesentlicheInfos
  | stand
  | unzureichend
  | zitat
  | bezug
  deriving DecidableEq, Repr

/-- § 55 Abs 1 bis 4: Welche Mängel stehen fest? Offene Wertungen zählen nicht als Mangel. Die Informationen des § 54 Abs 1 verlangt Abs 1 für alle solchen Unterlagen.
    * @key p55/abs1
    * @key p55/abs2
    * @key p55/abs3
    * @key p55/abs4 -/
def maengel (u : Unterlage) : List Mangel :=
  (if !u.wesentlicheInfos then [.wesentlicheInfos] else []) ++ (if !u.stand then [.stand] else []) ++
  (if u.ausreichend = .nein then [.unzureichend] else []) ++ (if u.uebernimmt && !u.wortgetreuMitQuelle then [.zitat] else []) ++
  (if u.bezug && u.objektivMitQuelle = .nein then [.bezug] else [])

/-- Wer den Vorteil bekommen soll. -/
inductive Empfaenger where
  /-- Zur Verschreibung oder Abgabe von Arzneimitteln berechtigt. -/
  | befugt
  /-- Eine andere Person (etwa eine Begleitung). -/
  | andere
  deriving DecidableEq, Repr

/-- Was gewährt wird. -/
inductive Zuwendung where
  /-- Prämie oder sonstiger finanzieller oder materieller Vorteil. `geringerWert` und `praxisbelang` sind Wertungen (§ 55a Abs 1). -/
  | vorteil (geringerWert praxisbelang : Wertung)
  /-- Bewirtung und sonstiger Repräsentationsaufwand bei einer Verkaufsförderungsveranstaltung (Abs 2). `aufHauptzweckBegrenzt`: streng auf den Hauptzweck begrenzt. -/
  | repraesentation (aufHauptzweckBegrenzt : Wertung)
  /-- Reise-, Aufenthaltskosten, Teilnahmegebühr oder Repräsentation bei einer berufsbezogenen wissenschaftlichen Veranstaltung (Abs 3). -/
  | wissenschaft (ausschliesslichBerufsbezogen angemessen aufHauptzweckBegrenzt : Wertung)
  deriving DecidableEq, Repr

/-- Ergebnis nach § 55a. -/
inductive Vorteilsergebnis where
  /-- Verboten, zu geben und anzunehmen (Abs 1 bis 4). -/
  | verboten
  /-- Das Gesetz erlaubt es nach diesen Absätzen. -/
  | nichtVerboten
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Nicht im Rahmen der Verkaufsförderung: § 55a erfasst es nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

private def ausWertung : Wertung → Vorteilsergebnis
  | .ja => .nichtVerboten
  | .nein => .verboten
  | .offen => .offen

/-- § 55a: Darf der Vorteil Befugten gewährt, angeboten, versprochen, gefordert oder angenommen werden? Repräsentation, Reisekosten und Teilnahmegebühren dürfen nur Befugten gelten (Abs 2 und 3).
    Bei den wissenschaftlichen Veranstaltungen müssen die Kosten angemessen sein; eine bloße Verkaufsförderungsveranstaltung trägt keine Reisekosten (dann als `vorteil` eingeben).
    * @key p55a/abs1
    * @key p55a/abs2
    * @key p55a/abs3
    * @key p55a/abs4 -/
def zuwendung (verkaufsfoerderung : Bool) (e : Empfaenger) (z : Zuwendung) : Vorteilsergebnis :=
  if !verkaufsfoerderung then .nichtErfasst
  else match z with
    | .vorteil wert belang => if e = .befugt then ausWertung (und wert belang) else .nichtErfasst
    | .repraesentation hz => if e = .andere then .verboten else ausWertung hz
    | .wissenschaft a an hz => if e = .andere then .verboten else ausWertung (und a (und an hz))

/-- § 55b: Darf ein Naturalrabatt (Arzneimittel) an Befugte gewährt oder von ihnen angenommen werden? `imErstattungskodex`: Das Arzneimittel steht im Erstattungskodex des Dachverbands.
    Außerhalb des Kodex sagt § 55b nichts; `offen`, weil § 55a greifen kann.
    * @key p55b/abs1
    * @key p55b/abs2 -/
def naturalrabatt (imErstattungskodex : Bool) : Wertung := if imErstattungskodex then .nein else .offen

/-- Ein Vorteil ist nur dann nicht verboten, wenn er geringwertig **und** für die Praxis von Belang ist; einer allein genügt nicht, und außerhalb der Verkaufsförderung greift § 55a nicht. -/
theorem amg_vorteile_nur_geringwertig_und_belang :
    zuwendung true .befugt (.vorteil .ja .ja) = .nichtVerboten ∧ zuwendung true .befugt (.vorteil .ja .nein) = .verboten ∧
    zuwendung true .befugt (.vorteil .nein .ja) = .verboten ∧ zuwendung true .befugt (.vorteil .offen .ja) = .offen ∧
    zuwendung true .andere (.vorteil .nein .nein) = .nichtErfasst ∧ zuwendung false .befugt (.vorteil .nein .nein) = .nichtErfasst ∧
    zuwendung true .andere (.repraesentation .ja) = .verboten ∧ zuwendung true .befugt (.repraesentation .ja) = .nichtVerboten ∧
    zuwendung true .befugt (.repraesentation .nein) = .verboten ∧ zuwendung true .befugt (.wissenschaft .ja .ja .ja) = .nichtVerboten ∧
    zuwendung true .befugt (.wissenschaft .ja .nein .ja) = .verboten ∧ zuwendung true .befugt (.wissenschaft .nein .ja .ja) = .verboten ∧
    zuwendung true .befugt (.wissenschaft .ja .ja .nein) = .verboten ∧ zuwendung true .befugt (.wissenschaft .ja .offen .ja) = .offen ∧
    zuwendung true .andere (.wissenschaft .ja .ja .ja) = .verboten := by
  decide

/-- Naturalrabatte auf Arzneimittel aus dem Erstattungskodex sind verboten; für andere sagt § 55b nichts. -/
theorem amg_naturalrabatt_nur_eko : naturalrabatt true = .nein ∧ naturalrabatt false = .offen := by decide

/-- Fachinformation ist nur mit beiden Voraussetzungen Pflichtinhalt; die Unterlage zur Verkaufsförderung braucht sie immer. -/
theorem amg_unterlagen_maengel :
    wesentlicheInfosPflicht true true = true ∧ wesentlicheInfosPflicht false true = false ∧ wesentlicheInfosPflicht true false = false ∧
    maengel ⟨true, true, .ja, false, false, false, .nein⟩ = [] ∧ maengel ⟨false, false, .nein, true, false, true, .nein⟩ = [.wesentlicheInfos, .stand, .unzureichend, .zitat, .bezug] ∧
    maengel ⟨true, true, .offen, true, true, true, .offen⟩ = [] := by
  decide

end AustrianLawLean.AMG.Fachwerbung
