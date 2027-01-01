import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Waldteilung (§§ 1 und 2)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: §§ 1 und 2 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `gestattet_ohne_rodung`, `mindestmass_grenze_flaeche`, `ausnahme_bewilligen`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`, Gesamttext in Kraft am 2. Jänner 2027 (Abruf 1. Jänner 2027,
Zwischenspeicher `state/topics/wald-weide-2/Bgld-10000196.txt`). § 1 (`LBG40027097`) und § 2 (`LBG40027098`), beide seit 29. Oktober 2024
(Fassung LGBl. Nr. 68/2024, laut RIS-Index). Ältere Fassungen sind nicht gelesen.

## Annahmen (Lesarten)

* Die Liste der Teilstücke nach § 1 Z 2 enthält nur die Grundstücke **mit** Waldfläche (Lesart: die Mindestmaße betreffen die
  Grundstücke, auf denen Wald ist). Ein Grundstück ohne Wald hat nichts zu erfüllen.
* Die Waldfläche je Grundstück und die durchschnittliche Breite sind Eingaben in m² und m (ganze Zahlen). Die Grenzen sind
  eingeschlossen: genau 1 ha und genau 50 m erfüllen § 1 Z 2.
* § 2 sagt „wenn“ und nicht „nur wenn“: eine erfüllte Ziffer ergibt die Pflicht zur Bewilligung (`ja`), eine nicht erfüllte
  Ziffer heißt nichts (`offen`). Ob die Aufzählung abschließend ist, sagt der Text nicht (Lesart, offen). Die Wertungen der Ziffern 2, 5 und 6 (zweckmäßiger, öffentliches Interesse) bleiben Eingaben.
* § 2 gilt nur für § 1 Z 2. Eine fehlende unbefristete Rodungsbewilligung (§ 1 Z 1) heilt keine Ausnahme: dann ist das Ergebnis
  `nichtGestattet`.
* Fristen: in diesem Modul gibt es keine.

## Rechtsprechung

Zur Waldteilung nach dem Burgenländischen Forstausführungsgesetz ist keine Entscheidung in der Suche gefunden (Vwgh, Lvwg, Vfgh,
Stichwort „Burgenländisches Forstausführungsgesetz“). Die Suche nach den Normen (§ 1, § 2) ist noch nicht gemacht; die Kärntner
Rechtsprechung zur ähnlichen Regel steht in `KrntLFG/Teilung.lean` und gilt nicht für das Burgenland.

## Befunde

* Eine Teilung, bei der Wald betroffen ist und keine unbefristete, rechtskräftige Rodungsbewilligung vorliegt, ist nach § 1 Z 1 nicht gestattet;
  die Ausnahme des § 2 hilft nicht (`nichtGestattet`).
* Das Mindestmaß nach § 1 Z 2 ist 1 ha und 50 m durchschnittliche Breite. Ein Stück von 1 ha und 49 m Breite erfüllt es nicht.

## Nicht modelliert

* § 2 Abs 2 Z 2 (zweckmäßigere Bewirtschaftung nach der Vereinigung), Z 5 (Anlagen im öffentlichen Interesse), Z 6 (öffentliches Interesse
  wie Agrarstruktur oder Siedlungswesen): Wertungen, als Eingaben offen gelassen.
* § 1 Z 1 „unbefristet“ und „rechtskräftig“: Tatsachen, als Eingabe übernommen; die Prüfung der Bewilligung selbst ist nicht modelliert.
* Die Vermessungs- und Grundbuchvorschriften der Ziffer 7 (VermG, GBG) sind nicht gelesen.
* Die Fassungen vor dem 29. Oktober 2024 sind nicht gelesen; `pruefenAm` gibt dafür `none`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldForstAusfG.Waldteilung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Geltungsbeginn der Fassung, die dieses Modul abbildet (Tag nach der Kundmachung, laut RIS-Index). -/
def fassungAb : AustrianLawLean.Grundlagen.Datum := ⟨2024, 10, 29⟩

/-- § 1 Z 2: die Waldfläche eines Grundstücks nach der Teilung ist mindestens 1 ha (10 000 m²). -/
def mindestflaecheM2 : Nat := 10000

/-- § 1 Z 2: die durchschnittliche Mindestbreite ist 50 m. -/
def mindestbreiteM : Nat := 50

/-- § 1 Z 2 für ein Grundstück mit Waldfläche (Fläche in m², durchschnittliche Breite in m); Grenzen eingeschlossen.
    @key p1/z2 -/
def mindestmassErfuellt (flaecheM2 breiteM : Nat) : Bool :=
  decide (mindestflaecheM2 ≤ flaecheM2) && decide (mindestbreiteM ≤ breiteM)

/-- § 1 Z 1 und Z 2 zusammen: ein Grundstück mit Wald darf nur geteilt werden, wenn die betroffenen Waldflächen nicht betroffen sind
    oder eine rechtskräftige unbefristete Rodungsbewilligung vorliegt (`rodungOk`), und jedes Teilstück mit Waldfläche das Mindestmaß erfüllt.
    @key p1/z1
    @key p1/z2 -/
def gestattet (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) : Bool :=
  rodungOk && teilstuecke.all (fun t => mindestmassErfuellt t.1 t.2)

/-- Die Fälle des § 2 Abs 2 Z 1 bis 7. Jede Ziffer ist eine Wertung; die Voreinstellung ist `offen`.
    Die Nummern entsprechen § 2 Abs 2 Z 1 bis 7 in dieser Reihenfolge. -/
structure Ausnahmefaelle where
  /-- Z 1: die Fläche wird mit angrenzenden, zur Gänze bewaldeten Grundstücken vereinigt. -/
  vereinigungGanzWald : Wertung := .offen
  /-- Z 2: Vereinigung mit teilweise bewaldeten Grundstücken und zweckmäßigere Bewirtschaftung. -/
  vereinigungTeilweise : Wertung := .offen
  /-- Z 3: Windschutzanlage, gemeinsam mit einer landwirtschaftlichen Grundfläche, ohne Beeinträchtigung der Schutzwirkung. -/
  windschutz : Wertung := .offen
  /-- Z 4: Abschreibung geringwertiger Trennstücke nach § 13 Liegenschaftsteilungsgesetz. -/
  geringwertigesTrennstueck : Wertung := .offen
  /-- Z 5: Anlagen im öffentlichen Interesse könnten ohne Teilung nicht oder nur mit unverhältnismäßigem Aufwand errichtet werden. -/
  anlagenOeffentlichesInteresse : Wertung := .offen
  /-- Z 6: an der Teilung besteht ein öffentliches Interesse, das die Nachteile für den Wald überwiegt. -/
  oeffentlichesInteresse : Wertung := .offen
  /-- Z 7: Vereinigung nach Z 1 oder 2 ist vermessungs- oder grundbuchsrechtlich nicht möglich; zusammenhängende Bewirtschaftung bleibt möglich. -/
  vereinigungNichtMoeglich : Wertung := .offen

/-- § 2 Abs 2: „… zu bewilligen, wenn …“. Eine erfüllte Ziffer ergibt `ja` (Pflicht zur Bewilligung); ohne erfüllte Ziffer bleibt es
    `offen`, denn die Aufzählung ist nicht abschließend und Schweigen ist kein „nein“.
    @key p2/z1-7 -/
def ausnahmeZuBewilligen (f : Ausnahmefaelle) : Wertung :=
  match oder (oder (oder (oder (oder (oder f.vereinigungGanzWald f.vereinigungTeilweise) f.windschutz)
      f.geringwertigesTrennstueck) f.anlagenOeffentlichesInteresse) f.oeffentlichesInteresse) f.vereinigungNichtMoeglich with
  | ja => ja
  | _ => offen

/-- Ergebnis der Prüfung nach § 1 und § 2. -/
inductive Ergebnis where
  /-- Die Teilung ist nach § 1 gestattet. -/
  | gestattet
  /-- Die Teilung ist nach § 1 Z 1 nicht gestattet; eine Ausnahme nach § 2 gibt es dafür nicht. -/
  | nichtGestattet
  /-- Das Mindestmaß nach § 1 Z 2 ist nicht erfüllt, aber eine Ausnahme nach § 2 Abs 2 ist zu bewilligen. -/
  | ausnahmeZuBewilligen
  /-- Nicht entschieden: eine Ausnahme nach § 2 ist nicht festgestellt und nicht ausgeschlossen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Prüfung. `rodungOk`: Wald betroffen ist nicht oder eine rechtskräftige unbefristete Rodungsbewilligung liegt vor (§ 1 Z 1).
    `teilstuecke`: je Grundstück mit Waldfläche (m², m). `f`: die Fälle des § 2 Abs 2.
    @key p1
    @key p2 -/
def pruefen (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) (f : Ausnahmefaelle) : Ergebnis :=
  if !rodungOk then .nichtGestattet
  else if teilstuecke.all (fun t => mindestmassErfuellt t.1 t.2) then .gestattet
  else match ausnahmeZuBewilligen f with
    | ja => .ausnahmeZuBewilligen
    | _ => .offen

/-- Dieselbe Prüfung am Tag `d`. Vor dem Geltungsbeginn der abgebildeten Fassung gibt es keine Antwort (`none`). -/
def pruefenAm (stichtag : AustrianLawLean.Grundlagen.Datum) (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) (f : Ausnahmefaelle) :
    Option Ergebnis :=
  if AustrianLawLean.Grundlagen.Datum.le fassungAb stichtag then some (pruefen rodungOk teilstuecke f) else none

/-! ## Sätze und Beispiele -/

/-- Grenze der Fläche: 9 999 m² erfüllen das Mindestmaß nicht, 10 000 m² schon. -/
theorem mindestmass_grenze_flaeche :
    mindestmassErfuellt 9999 50 = false ∧ mindestmassErfuellt 10000 50 = true := by decide

/-- Grenze der Breite: 49 m erfüllen es nicht, 50 m schon (bei genau 1 ha). -/
theorem mindestmass_grenze_breite :
    mindestmassErfuellt 10000 49 = false ∧ mindestmassErfuellt 10000 50 = true := by decide

/-- Beispiel: ein Waldstück von 1,5 ha und 60 m Breite, ohne Rodung betroffen, ist gestattet. -/
theorem gestattet_ohne_rodung :
    pruefen true [(15000, 60)] {} = .gestattet := by decide

/-- Beispiel: eine Teilung mit Wald, ohne Rodungsbewilligung, ist nicht gestattet, auch mit einer Ausnahmeziffer. -/
theorem nichtGestattet_ohne_rodung :
    pruefen false [(15000, 60)] { windschutz := ja } = .nichtGestattet := by decide

/-- Beispiel: ein zu schmales Teilstück (0,8 ha) mit einer erfüllten Ausnahmeziffer ist zu bewilligen. -/
theorem ausnahme_bewilligen :
    pruefen true [(8000, 60)] { oeffentlichesInteresse := ja } = .ausnahmeZuBewilligen := by decide

/-- Beispiel: ohne erfüllte Ausnahmeziffer bleibt ein zu schmales Teilstück offen, nicht „nein“. -/
theorem offen_ohne_ausnahme :
    pruefen true [(8000, 60)] {} = .offen := by decide

/-- Vor dem Geltungsbeginn gibt es keine Antwort. -/
theorem bgldforstausfg_waldteilung_vor_fassung_keine_antwort :
    pruefenAm ⟨2024, 10, 28⟩ true [(15000, 60)] {} = none := by decide

/-- Nach dem Geltungsbeginn wird gerechnet. -/
theorem ab_fassung_antwort :
    pruefenAm ⟨2027, 1, 2⟩ true [(15000, 60)] {} = some .gestattet := by decide

end AustrianLawLean.BgldForstAusfG.Waldteilung
