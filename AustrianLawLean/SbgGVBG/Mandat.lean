import AustrianLawLean.Grundlagen.Datum

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Freie Zeit und Freistellung für politische Funktionen (§§ 57 bis 60)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 57 Gem-VBG (LSB40003625, in Kraft seit 1. Jänner 2002).** Wer sich „um das Amt des Bundespräsidenten oder um ein Mandat im
Nationalrat, im Europäischen Parlament oder in einem Landtag oder um das Amt eines Bürgermeisters, der unmittelbar durch die
Wahlberechtigten gewählt wird, bewerben“, bekommt „ab der Einbringung des Wahlvorschlages bei der zuständigen Wahlbehörde bis zur
Bekanntgabe des amtlichen Wahlergebnisses die erforderliche freie Zeit, bei Dienstfreistellung unter anteiliger Kürzung der Bezüge“.

**§ 58 Gem-VBG (LSB40016329, in Kraft seit 1. August 2014).** Abs 3: Außerdienststellung von Mitgliedern des Nationalrats, Bundesrats
oder eines Landtags, wenn sie dies beantragen oder einen gleichwertigen Arbeitsplatz ablehnen; im zweiten Fall „mit Wirksamkeit von dem
auf den Ablauf von zwei Monaten folgenden Monatsersten, beginnend vom Tag der Angelobung“.

**§ 59 Gem-VBG (LSB40021906, in Kraft seit 19. Dezember 2018).** Außerdienststellung unter Entfall der Bezüge für die genannten
Funktionen (Landesregierung, Bürgermeister der Stadt Salzburg, Bundespräsident, Bundesregierung, Europäisches Parlament u. a.).

**§ 60 Gem-VBG (LSB40031461, in Kraft seit 16. Juli 2026).** Abs 1: Für Bürgermeister und Gemeinderäte der Stadt Salzburg „gelten
die Bestimmungen des § 58 Abs 1 und 2 sinngemäß.“ Abs 2: Sonstige Mitglieder einer Gemeindevertretung erhalten freie Zeit höchstens
für erste Gemeinderäte „in Gemeinden bis 8.000 Einwohner 56 Stunden“ und „in Gemeinden über 8.000 Einwohner 70 Stunden“, für zweite
Gemeinderäte „in Gemeinden über 5.000 Einwohner 42 Stunden“ und „in Gemeinden über 8.000 Einwohner 56 Stunden“.

Die freie Zeit nach Abs 2 gibt es nach dem Text nur „bei Vertragsbediensteten, die im Zeitpunkt der Übernahme der Funktion
vollbeschäftigt sind“.

## Geltungsbeginn

§ 57 seit 2002, § 58 in dieser Fassung seit 1. August 2014, § 59 seit 19. Dezember 2018, § 60 in dieser Fassung seit 16. Juli 2026.
Die früheren Fassungen sind nicht gelesen; `hoechststunden` gibt davor `none`.

## Lesarten

* **Zweite Gemeinderäte über 8.000 Einwohner:** Die Zeilen „über 5.000“ (42 Stunden) und „über 8.000“ (56 Stunden) treffen beide
  zu; das Modell nimmt die engere Zeile (56), denn sonst wäre sie ohne Anwendung.
* **Lücke bei zweiten Gemeinderäten bis 5.000 Einwohner:** Der Text nennt dort keine Stunden; `none`, nicht 0.
* **§ 60 Abs 2:** Die Grenze gilt für die freie Zeit; darüber hinaus gibt es Dienstfreistellung unter Kürzung der Bezüge (Abs 3).
  Wie die Überschrift „bei ersten Gemeinderäten“ zu Mitgliedern der Gemeindevertretung steht, die nicht Gemeinderäte sind, sagt
  das Gesetz nicht.

## Rechtsprechung

Zu „Gem-VBG“ fand die Suche am 28. Dezember 2026 keinen Treffer (Justiz, VwGH, LVwG).

## Befunde

* Für zweite Gemeinderäte in Gemeinden bis 5.000 Einwohner nennt § 60 Abs 2 kein Höchstmaß, für erste 56 Stunden
  (`zweite_luecke`).

## Nicht modelliert

* § 58 Abs 1, 2 und 4 bis 6 (beantragtes Ausmaß, Arbeitsplatzzuweisung), § 60 Abs 3 bis 5 (Verordnung der Landesregierung, die
  das Ausmaß nach Gemeindegröße festlegen kann), die Kürzung der Bezüge nach § 57, die Frage, was „erforderlich“ ist.
-/

-- Modultabelle: §§ 57, 58, 60 Gem-VBG (Salzburg): freie Zeit für politische Funktionen | `zweite_luecke`

namespace AustrianLawLean.SbgGVBG.Mandat

open AustrianLawLean.Grundlagen

/-- § 57: Ämter und Mandate, deren Bewerbung freie Zeit gibt. -/
inductive Kandidatur where
  | bundespraesident | nationalrat | europaparlament | landtag | direktBuergermeister | gemeindevertretung | bundesrat
  deriving DecidableEq, Repr

/-- § 57: Steht für diese Kandidatur freie Zeit zu? -/
def freieZeitKandidatur : Kandidatur → Bool
  | .bundespraesident | .nationalrat | .europaparlament | .landtag | .direktBuergermeister => true
  | .gemeindevertretung | .bundesrat => false

/-- § 57: Zeitfenster von der Einbringung des Wahlvorschlags bis zur Bekanntgabe des Ergebnisses (beide Tage eingeschlossen). -/
def imWahlfenster (einbringung bekanntgabe tag : Datum) : Bool := Datum.le einbringung tag && Datum.le tag bekanntgabe

example : freieZeitKandidatur .landtag = true := by decide
example : freieZeitKandidatur .gemeindevertretung = false := by decide
example : imWahlfenster ⟨2027, 1, 5⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 5⟩ = true := by decide +kernel
example : imWahlfenster ⟨2027, 1, 5⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true := by decide +kernel
example : imWahlfenster ⟨2027, 1, 5⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false := by decide +kernel
example : imWahlfenster ⟨2027, 1, 5⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 4⟩ = false := by decide +kernel

/-- § 58 Abs 3 Z 2: Tag, ab dem die Außerdienststellung wirkt, wenn ein gleichwertiger Arbeitsplatz abgelehnt wird: der
Monatserste nach Ablauf von zwei Monaten ab der Angelobung. -/
def ausserDienstAb (angelobung : Datum) : Datum :=
  let ende := Datum.plusMonate angelobung 2
  Datum.plusMonate ⟨ende.jahr, ende.monat, 1⟩ 1

example : ausserDienstAb ⟨2027, 1, 10⟩ = ⟨2027, 4, 1⟩ := by decide +kernel
/-- Angelobung am 1. Jänner: Die zwei Monate enden nach der hier gerechneten Zählung (wie § 902 ABGB, Lesart) mit dem 1. März, die
Wirkung beginnt am nächsten Monatsersten. -/
example : ausserDienstAb ⟨2027, 1, 1⟩ = ⟨2027, 4, 1⟩ := by decide +kernel
example : ausserDienstAb ⟨2027, 11, 20⟩ = ⟨2028, 2, 1⟩ := by decide +kernel

/-- § 60 Abs 2: Rang der Mitglieder einer Gemeindevertretung, die § 60 Abs 1 nicht erfasst. -/
inductive Rang where
  | erste | zweite
  deriving DecidableEq, Repr

/-- § 60 Abs 2: Höchstmaß der freien Zeit in Stunden je Kalenderjahr. `vollbeschaeftigt`: im Zeitpunkt
der Übernahme der Funktion; sonst gibt es keine freie Zeit (0), nur Dienstplanerleichterungen und Dienstfreistellung. `none` vor
dem 16. Juli 2026 und wo der Text nichts nennt. -/
def hoechststunden (stichtag : Datum) (rang : Rang) (einwohner : Nat) (vollbeschaeftigt : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 7, 16⟩ then none
  else if !vollbeschaeftigt then some 0
  else match rang with
    | .erste => some (if einwohner ≤ 8000 then 56 else 70)
    | .zweite => if 8000 < einwohner then some 56 else if 5000 < einwohner then some 42 else none

example : hoechststunden ⟨2027, 1, 1⟩ .erste 8000 true = some 56 := by decide +kernel
example : hoechststunden ⟨2027, 1, 1⟩ .erste 8001 true = some 70 := by decide +kernel
example : hoechststunden ⟨2027, 1, 1⟩ .zweite 5000 true = none := by decide +kernel
example : hoechststunden ⟨2027, 1, 1⟩ .zweite 5001 true = some 42 := by decide +kernel
example : hoechststunden ⟨2027, 1, 1⟩ .zweite 8000 true = some 42 := by decide +kernel
example : hoechststunden ⟨2027, 1, 1⟩ .zweite 8001 true = some 56 := by decide +kernel
example : hoechststunden ⟨2026, 7, 15⟩ .erste 100 true = none := by decide +kernel

example : hoechststunden ⟨2027, 1, 1⟩ .erste 100 false = some 0 := by decide +kernel

/-- Gegenlesart zu den zwei Zeilen für zweite Gemeinderäte: die weitere Zeile (42 Stunden) auch über 8.000 Einwohner. -/
def zweiteWeiteLesart (einwohner : Nat) : Option Nat := if 5000 < einwohner then some 42 else none

/-- Die Lesarten gehen über 8.000 Einwohner auseinander. -/
theorem zweite_lesarten :
    hoechststunden ⟨2027, 1, 1⟩ .zweite 8001 true ≠ zweiteWeiteLesart 8001 ∧
    hoechststunden ⟨2027, 1, 1⟩ .zweite 8000 true = zweiteWeiteLesart 8000 := by decide +kernel

theorem zweite_luecke (n : Nat) (h : n ≤ 5000) : hoechststunden ⟨2027, 1, 1⟩ .zweite n true = none := by
  unfold hoechststunden
  have : Datum.lt ⟨2027, 1, 1⟩ ⟨2026, 7, 16⟩ = false := by decide +kernel
  simp only [this]
  have h1 : ¬ 8000 < n := by omega
  have h2 : ¬ 5000 < n := by omega
  simp [h1, h2]

example : hoechststunden ⟨2027, 1, 1⟩ .zweite 3000 true = none := zweite_luecke 3000 (by decide)

end AustrianLawLean.SbgGVBG.Mandat
