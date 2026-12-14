/-!
# Anspruch auf Impfschadenentschädigung (§ 1, § 1a, § 1b ImpfSchG)

Fassung: RIS, Impfschadengesetz (Gesetzesnummer 10010356), Abfrage vom 14. Dezember 2026.
Stammfassung 1973 (§ 0, `NOR11010575`); § 1 (`NOR40241673`), § 1a (`NOR12131775`), § 1b (`NOR12131776`).

Zitate (wörtlich, Auszüge):
* **§ 1 ImpfSchG:** „Der Bund hat für Schäden, die durch eine Schutzimpfung auf Grund 1. des Bundesgesetzes
  über die Impfpflicht gegen COVID-19 (COVID-19-Impfpflichtgesetz – COVID-19-IG), BGBl. I Nr. 4/2022, oder
  2. des bis zum 31. Dezember 1980 geltenden Bundesgesetzes über Schutzimpfungen gegen Pocken (Blattern),
  BGBl. Nr. 156/1948, oder 3. einer behördlichen Anordnung gemäß § 17 Abs. 3 und 4 des Epidemiegesetzes 1950,
  BGBl. Nr. 186, oder 4. [...] oder 5. des § 5 des Bundesgesetzes über die sanitätspolizeiliche
  Grenzkontrolle, BGBl. Nr. 15/1975, verursacht worden sind, nach Maßgabe dieses Bundesgesetzes Entschädigung
  zu leisten.“
* **§ 1a ImpfSchG:** „Der Bund hat ferner für Schäden, die durch eine Schutzimpfung auf Grund der
  Bestimmungen des Impfgesetzes vom 8. April 1874, deutsches RGBl., S. 31, in der Fassung der Kundmachung
  GBlÖ. 1939, Nr. 936, ab 27. April 1945 im Bundesgebiet verursacht worden sind, nach Maßgabe dieses
  Bundesgesetzes Entschädigung zu leisten.“
* **§ 1b Abs 1 und 3 ImpfSchG** (Auszug): Entschädigung für Schäden durch eine Impfung, „die nach einer
  gemäß Abs. 2 erlassenen Verordnung zur Abwehr einer Gefahr für den allgemeinen Gesundheitszustand der
  Bevölkerung im Interesse der Volksgesundheit empfohlen ist“; „jedenfalls für Schäden [...], die durch im
  jeweils ausgestellten Mutter-Kind-Paß genannte Impfungen verursacht worden sind.“
* § 2a ImpfSchG (Dauerfolgen, Pauschale) ist im Modul `ImpfSchG/Leistungen.lean` zitiert.

Rechtsprechung: Abfrage `ris.py judikatur` (Justiz, Vwgh, Vfgh) zu „Impfschadengesetz“, „Impfschaden“ und
„ImpfSchG §2a“: keine Treffer. Keine Rechtsprechung im Modell.

Keine Rechtsauskunft. Siehe README.

## Befunde

* `entschaedigt`: Die Entschädigung dem Grunde nach hängt an einer benannten Grundlage und an
  einem Datum, wo das Gesetz eines verlangt. Das Pockengesetz 1948 gilt nur für Impfungen bis zum
  31. Dezember 1980 (`pocken_grenze`); der Impfgesetz 1874 greift erst ab dem 27. April 1945
  (`impfgesetz_grenze`). COVID-19, Epidemiegesetz, Grenzkontrolle und Mutter-Kind-Paß haben keine
  Zeitgrenze im Wortlaut.
* `ohne_schaden_keine`: Ohne Schaden durch die Impfung gibt es nichts, auch bei gültiger Grundlage.

## Nicht modelliert

* Die einzelnen Impfungen der Verordnung nach § 1b Abs 2 (nicht im Modell); `empfehlungVerordnung` ist ein
  Tatbestand, keine Liste.
* Das Verfahren, die Anspruchsberechtigten und die Verweisungen auf das Heeresversorgungsgesetz
  (§ 2 Abs 1 lit c und d, § 8a) sind nicht modelliert.
* § 1 Z 4 (Pockenausnahmen 1977 bis 1980, BGBl. Nr. 167/1977 und 563/1978) ist nicht als Grundlage
  modelliert; ein solcher Fall fiele in `keine` und wäre damit ausgeschlossen.
* Die Frage, ob § 1a („ab 27. April 1945 im Bundesgebiet verursacht“) auf das Datum der Impfung oder das der
  Schädigung abstellt: das Modell nimmt das Datum der Impfung (Lesart).
* Das Merkmal „im Bundesgebiet“ (§ 1a) ist nicht modelliert; das Modell unterstellt eine Impfung im Inland
  (Lesart). Eine Impfung im Ausland wäre im Modell zu Unrecht erfasst.
* Die Schadenskausalität (ob die Impfung den Schaden verursacht hat) ist ein Tatsachenfeld, keine
  Beweiswürdigung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ImpfSchG.Anspruch

/-- Grundlage der Schutzimpfung (§ 1 Z 1, 2, 3, 5, § 1a, § 1b; Z 4 fehlt, siehe Dateikopf). `keine` steht
für eine Impfung ohne modellierte Grundlage. -/
inductive Grundlage where
  | covid19Impfpflicht
  | pockenGesetz1948
  | epidemiegesetzAnordnung
  | grenzkontrolle
  | impfgesetz1874
  | empfehlungVerordnung
  | mutterKindPass
  | keine
  deriving DecidableEq, Repr

/-- Tatsachen eines Antrags. Alle Felder sind Pflichtfelder. -/
structure Fall where
  grundlage : Grundlage
  /-- Datum der Schutzimpfung (JJJJMMTT); Lesart, siehe Dateikopf. -/
  impfDatum : Nat
  /-- Der Schaden ist durch die Impfung verursacht (Tatsachenfrage). -/
  schadenDurchImpfung : Bool

/-- Zeitgrenzen des Wortlauts: Pockengesetz nur bis zum 31. Dezember 1980, Impfgesetz 1874 ab 27. April 1945. -/
def zeitlichPasst (f : Fall) : Bool :=
  match f.grundlage with
  | .pockenGesetz1948 => decide (f.impfDatum ≤ 19801231)
  | .impfgesetz1874 => decide (19450427 ≤ f.impfDatum)
  | .keine => false
  | _ => true

/-- Entschädigung dem Grunde nach (§ 1, § 1a, § 1b). -/
def entschaedigt (f : Fall) : Bool :=
  f.grundlage != .keine && zeitlichPasst f && f.schadenDurchImpfung

/-- Beispielfall. -/
def fall (g : Grundlage) (d : Nat) (schaden : Bool) : Fall :=
  ⟨g, d, schaden⟩

/-! ## Grenzen und Beispiele -/

/-- Pockengesetz: 31. Dezember 1980 noch erfasst, 1. Jänner 1981 nicht mehr. -/
theorem pocken_grenze :
    entschaedigt (fall .pockenGesetz1948 19801231 true) = true ∧
    entschaedigt (fall .pockenGesetz1948 19810101 true) = false := by
  decide

/-- Impfgesetz 1874: 26. April 1945 nicht erfasst, 27. April 1945 erfasst. -/
theorem impfgesetz_grenze :
    entschaedigt (fall .impfgesetz1874 19450426 true) = false ∧
    entschaedigt (fall .impfgesetz1874 19450427 true) = true := by
  decide

/-- Ohne Grundlage keine Entschädigung, auch mit Schaden. -/
theorem ohne_grundlage_keine (f : Fall) (h : f.grundlage = .keine) :
    entschaedigt f = false := by
  simp [entschaedigt, h]

/-- Ohne Schaden durch die Impfung keine Entschädigung. -/
theorem ohne_schaden_keine (f : Fall) (h : f.schadenDurchImpfung = false) :
    entschaedigt f = false := by
  simp [entschaedigt, h]

/-- Beispiel (nicht leer): COVID-19-Impfpflicht, 2022, Schaden durch die Impfung. Keine Zeitgrenze. -/
example : entschaedigt (fall .covid19Impfpflicht 20220315 true) = true := by
  decide

/-- Beispiel: Mutter-Kind-Paß-Impfung, Schaden, auch sehr spät: ebenfalls keine Zeitgrenze. -/
example : entschaedigt (fall .mutterKindPass 20300101 true) = true := by
  decide

/-- Beispiel: Impfung nach der Empfehlung einer Verordnung, aber kein Schaden durch sie. -/
example : entschaedigt (fall .empfehlungVerordnung 20200101 false) = false := by
  decide

end AustrianLawLean.ImpfSchG.Anspruch
