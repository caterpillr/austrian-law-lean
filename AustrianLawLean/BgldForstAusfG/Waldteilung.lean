import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Waldteilung (§§ 1 und 2)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: §§ 1 und 2 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `ohne_beides_nichtGestattet`, `mindestmass_grenze_flaeche`, `ausnahme_bewilligen`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`, Gesamttext in Kraft am 2. Jänner 2027 (Abruf 1. Jänner 2027,
Zwischenspeicher `state/topics/wald-weide-2/Bgld-10000196.txt`). § 1 (`LBG40027097`) und § 2 (`LBG40027098`), beide seit 29. Oktober 2024
(Fassung LGBl. Nr. 68/2024, laut RIS-Index). Ältere Fassungen sind nicht gelesen.

## Annahmen (Lesarten)

* **Z 1 und Z 2 des § 1** stehen nebeneinander, ohne „und“ und ohne „oder“. Lesart A: beide müssen vorliegen. Lesart B: eine
  genügt. Das Modell entscheidet nicht: Liegen beide vor, ist die Teilung `gestattet`; liegt nur eine vor, ist das Ergebnis `offen`.
  Für Lesart A spricht die Aufzählung nach „nur gestattet, wenn“; für Lesart B, dass sonst jede Teilung, die Wald trifft, eine
  Rodungsbewilligung brauchte. Das Bundesrecht dazu (§§ 15 und 15a ForstG) steht in `ForstG/Teilung.lean`.
* **§ 2 ist abschließend** (Lesart: „hat … zu bewilligen, wenn“ mit Z 1 bis 7, ohne „insbesondere“, und § 1 sagt „nur gestattet, wenn“).
  Liegen weder Z 1 noch Z 2 des § 1 vor und ist jede Ziffer verneint, ist die Teilung `nichtGestattet`, aber nur, wenn
  feststeht, dass § 15 Liegenschaftsteilungsgesetz nicht zutrifft.
* **§ 15 Abs 2 ForstG** nimmt Teilungen, auf die § 15 Liegenschaftsteilungsgesetz zutrifft, vom Teilungsverbot des Bundes
  aus (Grundstücke, die zur Herstellung, Umlegung, Erweiterung oder Erhaltung einer Straßen-, Weg- oder Eisenbahnanlage oder
  einer Gewässer- oder Lawinenschutzanlage verwendet worden sind, durch eine solche Anlage abgeschnittene Grundstücksreste
  und aufgelassene Straßenkörper, Wege, Eisenbahngrundstücke oder frei gewordene Gewässerbetten). Der burgenländische Text
  wiederholt das nicht. Wie er sich dazu verhält, ist nicht entschieden: Trifft § 15 zu oder ist das ungeklärt, ist das
  Ergebnis `offen`, wenn sonst `nichtGestattet` oder `ausnahmeZuBewilligen` herauskäme.
* **Eingaben ohne Sinn:** Eine Liste ohne Grundstück mit Waldfläche oder mit einem Grundstück ohne Fläche ist unvollständig;
  das Ergebnis ist `offen`.
* § 2 befreit nur von § 1 Z 2. Liegt nur Z 1 vor und ist eine Ziffer erfüllt, ist die Ausnahme zu bewilligen. Liegt auch Z 1 nicht vor,
  hängt das Ergebnis an der Lesart (`offen`).
* Die Liste der Teilstücke enthält nur die Grundstücke **mit** Waldfläche (Lesart: die Mindestmaße betreffen die Grundstücke, auf
  denen Wald ist).
* Die Waldfläche je Grundstück und die durchschnittliche Breite sind Eingaben in m² und m (ganze Zahlen). Die Grenzen sind
  eingeschlossen: genau 1 ha und genau 50 m erfüllen § 1 Z 2.
* Fristen: in diesem Modul gibt es keine.

## Rechtsprechung

Keine Entscheidung gefunden: Suche im RIS nach dem Titel (Vwgh, Lvwg, Vfgh) und nach den Normen ‚ForstausführungsG Bgld § 1‘ und
‚§ 2‘ in den Rechtssätzen der Justiz (Abruf 1. Jänner 2027, je 0 Treffer). Die Entscheidungstexte sind nicht durchsucht.

## Befunde

* Trifft die Teilung Wald ohne Rodungsbewilligung, erfüllt ein Teilstück das Mindestmaß nicht und greift keine Ziffer des § 2, ist sie
  unter beiden Lesarten des § 1 nicht gestattet (`ohne_beides_nichtGestattet`).
* Ob die Rodungsbewilligung neben dem Mindestmaß nötig ist, lässt der Wortlaut offen (`nur_mindestmass_offen`).
* Das Mindestmaß nach § 1 Z 2 ist 1 ha und 50 m durchschnittliche Breite. Ein Stück von 1 ha und 49 m Breite erfüllt es nicht.

## Nicht modelliert

* § 2 Z 2 (zweckmäßigere Bewirtschaftung nach der Vereinigung), Z 5 (Anlagen im öffentlichen Interesse), Z 6 (öffentliches Interesse
  wie Agrarstruktur oder Siedlungswesen): Wertungen, als Eingaben offen gelassen.
* § 1 Z 1 „unbefristet“ und „rechtskräftig“: Tatsachen, als Eingabe übernommen; die Prüfung der Bewilligung selbst ist nicht modelliert.
* § 2 Z 3 Satz 2 (Bedingungen und Auflagen) und die Vermessungs- und Grundbuchvorschriften der Z 7 (VermG, GBG).
* § 15 Abs 3 ForstG (Ausnahme durch Bescheid in besonders begründeten Fällen): Die Ausnahmen des § 2 sind das Landesrecht dazu.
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

/-- Die Fälle des § 2 Z 1 bis 7. Jede Ziffer ist eine Wertung; die Voreinstellung ist `offen`.
    Die Nummern entsprechen § 2 Z 1 bis 7 in dieser Reihenfolge. -/
structure Ausnahmefaelle where
  /-- Z 1: die Fläche wird mit angrenzenden, zur Gänze bewaldeten Grundstücken vereinigt. -/
  vereinigungGanzWald : Wertung := .offen
  /-- Z 2: Vereinigung mit teilweise bewaldeten Grundstücken und zweckmäßigere Bewirtschaftung. -/
  vereinigungTeilweise : Wertung := .offen
  /-- Z 3: Windschutzanlage, gemeinsam mit einer im selben Eigentum befindlichen angrenzenden landwirtschaftlichen Grundfläche, ohne Beeinträchtigung der Schutzwirkung. -/
  windschutz : Wertung := .offen
  /-- Z 4: Abschreibung geringwertiger Trennstücke nach § 13 Liegenschaftsteilungsgesetz. -/
  geringwertigesTrennstueck : Wertung := .offen
  /-- Z 5: Anlagen im öffentlichen Interesse könnten ohne Teilung nicht oder nur mit unverhältnismäßigem Aufwand errichtet werden. -/
  anlagenOeffentlichesInteresse : Wertung := .offen
  /-- Z 6: an der Teilung besteht ein öffentliches Interesse, das die Nachteile für den Wald überwiegt. -/
  oeffentlichesInteresse : Wertung := .offen
  /-- Z 7: Vereinigung nach Z 1 oder 2 ist vermessungs- oder grundbuchsrechtlich nicht möglich; zusammenhängende Bewirtschaftung bleibt möglich. -/
  vereinigungNichtMoeglich : Wertung := .offen

/-- § 2: „Die Behörde hat Ausnahmen von § 1 Z 2 zu bewilligen, wenn …“. `ja`, wenn eine Ziffer erfüllt ist; `nein`, wenn alle sieben
    verneint sind (Lesart: abschließende Aufzählung).
    @key p2/z1-7 -/
def ausnahmeZuBewilligen (f : Ausnahmefaelle) : Wertung :=
  oder (oder (oder (oder (oder (oder f.vereinigungGanzWald f.vereinigungTeilweise) f.windschutz)
    f.geringwertigesTrennstueck) f.anlagenOeffentlichesInteresse) f.oeffentlichesInteresse) f.vereinigungNichtMoeglich

/-- Ergebnis der Prüfung nach § 1 und § 2. -/
inductive Ergebnis where
  /-- Z 1 und Z 2 des § 1 liegen vor. -/
  | gestattet
  /-- Weder Z 1 noch Z 2 liegt vor, und keine Ziffer des § 2 greift. -/
  | nichtGestattet
  /-- Z 1 liegt vor, das Mindestmaß nach Z 2 nicht, aber eine Ausnahme nach § 2 ist zu bewilligen. Unter Lesart B wäre die Teilung auch ohne sie gestattet. -/
  | ausnahmeZuBewilligen
  /-- Nicht entschieden: es hängt an der Lesart des § 1 oder an einer offenen Ziffer des § 2. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Prüfung nach §§ 1 und 2 ohne den Blick auf § 15 Abs 2 ForstG, für nicht leere Listen.
    Rückgabe wie bei `pruefen`. -/
def pruefenOhne (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) (f : Ausnahmefaelle) : Ergebnis :=
  match rodungOk, teilstuecke.all (fun t => mindestmassErfuellt t.1 t.2) with
  | true, true => .gestattet
  | false, true => .offen
  | true, false => match ausnahmeZuBewilligen f with
    | ja => .ausnahmeZuBewilligen
    | _ => .offen
  | false, false => match ausnahmeZuBewilligen f with
    | nein => .nichtGestattet
    | _ => .offen

/-- Die Prüfung. `rodungOk` (§ 1 Z 1): die Waldflächen sind durch die Teilung nicht betroffen, oder für die betroffenen liegt eine
    rechtskräftige unbefristete Rodungsbewilligung vor. `teilstuecke`: je Grundstück mit Waldfläche (m², m). `f`: die Ziffern des § 2.
    `liegTeilG15`: Trifft § 15 Liegenschaftsteilungsgesetz auf die Teilung zu (§ 15 Abs 2 ForstG)?
    @key p1/t1
    @key p1/z1
    @key p1/z2
    @key p2 -/
def pruefen (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) (f : Ausnahmefaelle) (liegTeilG15 : Wertung) : Ergebnis :=
  if teilstuecke.isEmpty || teilstuecke.any (fun t => t.1 == 0) then .offen else
  match liegTeilG15, pruefenOhne rodungOk teilstuecke f with
  | nein, e => e
  | _, .gestattet => .gestattet
  | _, _ => .offen

/-- Dieselbe Prüfung am Tag `d`. Vor dem Geltungsbeginn der abgebildeten Fassung gibt es keine Antwort (`none`). -/
def pruefenAm (stichtag : AustrianLawLean.Grundlagen.Datum) (rodungOk : Bool) (teilstuecke : List (Nat × Nat)) (f : Ausnahmefaelle)
    (liegTeilG15 : Wertung) : Option Ergebnis :=
  if AustrianLawLean.Grundlagen.Datum.le fassungAb stichtag then some (pruefen rodungOk teilstuecke f liegTeilG15) else none

/-! ## Sätze und Beispiele -/

/-- Grenze der Fläche: 9 999 m² erfüllen das Mindestmaß nicht, 10 000 m² schon. -/
theorem mindestmass_grenze_flaeche :
    mindestmassErfuellt 9999 50 = false ∧ mindestmassErfuellt 10000 50 = true := by decide

/-- Grenze der Breite: 49 m erfüllen es nicht, 50 m schon (bei genau 1 ha). -/
theorem mindestmass_grenze_breite :
    mindestmassErfuellt 10000 49 = false ∧ mindestmassErfuellt 10000 50 = true := by decide

/-- Alle sieben Ziffern des § 2 verneint (Beispieldaten). -/
def beispielKeineAusnahme : Ausnahmefaelle :=
  { vereinigungGanzWald := nein, vereinigungTeilweise := nein, windschutz := nein, geringwertigesTrennstueck := nein,
      anlagenOeffentlichesInteresse := nein, oeffentlichesInteresse := nein, vereinigungNichtMoeglich := nein }

/-- Beispiel: 1,5 ha und 60 m Breite, Z 1 liegt vor: gestattet. -/
theorem gestattet_beides :
    pruefen true [(15000, 60)] {} nein = .gestattet := by decide

/-- Liegt weder Z 1 noch Z 2 vor, entscheidet nur § 2: verneint man alle Ziffern, ist die Teilung nicht gestattet. -/
theorem ohne_beides_nichtGestattet (t : List (Nat × Nat)) (h : t.all (fun x => mindestmassErfuellt x.1 x.2) = false)
    (hg : (t.isEmpty || t.any (fun x => x.1 == 0)) = false) :
    pruefen false t beispielKeineAusnahme nein = .nichtGestattet := by
  have e : pruefenOhne false t beispielKeineAusnahme = .nichtGestattet := by
    simp only [pruefenOhne, h]; rfl
  simp [pruefen, hg, e]

/-- Anwendung: ein Teilstück von 0,8 ha, ohne Rodungsbewilligung, keine Ziffer des § 2. -/
example : pruefen false [(8000, 60)] beispielKeineAusnahme nein = .nichtGestattet :=
  ohne_beides_nichtGestattet _ (by decide) (by decide)

/-- Nur eine Ziffer des § 1 erfüllt: offen, in beiden Richtungen. -/
theorem nur_mindestmass_offen :
    pruefen false [(15000, 60)] beispielKeineAusnahme nein = .offen ∧ pruefen true [(8000, 60)] beispielKeineAusnahme nein = .offen := by decide

/-- Beispiel: ein zu kleines Teilstück (0,8 ha) mit einer erfüllten Ziffer ist zu bewilligen. -/
theorem ausnahme_bewilligen :
    pruefen true [(8000, 60)] { oeffentlichesInteresse := ja } nein = .ausnahmeZuBewilligen := by decide

/-- Fehlt auch Z 1, macht die Ausnahme die Teilung nicht sicher zulässig, und sicher unzulässig ist sie nicht. -/
theorem ausnahme_ohne_rodung_offen :
    pruefen false [(8000, 60)] { oeffentlichesInteresse := ja } nein = .offen := by decide

/-- Ohne Angaben zu § 2 bleibt es offen. -/
theorem offen_ohne_angaben :
    pruefen false [(8000, 60)] {} nein = .offen := by decide

/-- Alle Ziffern verneint ergibt `nein`, keine Angaben ergibt `offen`. -/
theorem ausnahme_alle_verneint :
    ausnahmeZuBewilligen beispielKeineAusnahme = nein ∧ ausnahmeZuBewilligen {} = offen := by decide

/-- Vor dem Geltungsbeginn gibt es keine Antwort. -/
theorem bgldforstausfg_waldteilung_vor_fassung_keine_antwort :
    pruefenAm ⟨2024, 10, 28⟩ true [(15000, 60)] {} nein = none := by decide

/-- Nach dem Geltungsbeginn wird gerechnet. -/
theorem ab_fassung_antwort :
    pruefenAm ⟨2027, 1, 2⟩ true [(15000, 60)] {} nein = some .gestattet := by decide

/-- Trifft § 15 Liegenschaftsteilungsgesetz zu oder ist das ungeklärt, gibt es kein „nicht gestattet“ und auch keine
    Bewilligungspflicht; eine nach §§ 1 gestattete Teilung bleibt gestattet. -/
theorem bgldforstausfg_liegteilg_kein_verbot :
    pruefen false [(8000, 60)] beispielKeineAusnahme ja = .offen ∧ pruefen false [(8000, 60)] beispielKeineAusnahme offen = .offen ∧
    pruefen true [(8000, 60)] { oeffentlichesInteresse := ja } ja = .offen ∧
    pruefen true [(15000, 60)] {} ja = .gestattet := by decide

/-- Eine Teilung ohne ein Grundstück mit Waldfläche ist keine vollständige Angabe. -/
theorem bgldforstausfg_leere_teilstuecke_offen :
    pruefen true [] {} nein = .offen ∧ pruefen true [(0, 60)] {} nein = .offen := by decide

end AustrianLawLean.BgldForstAusfG.Waldteilung
