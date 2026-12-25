import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KOVG.Minderung

/-!
# Opfer nach dem Opferfürsorgegesetz: Anerkennung nach § 1 Abs 1 lit d und e sowie Abs 2 lit b und c OFG 1947

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 1 (`NOR40067003`, seit 1. 7. 2005; Abs 1 lit d und e, Abs 2 lit b und c in dieser Fassung). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 1 Abs 1 Eingangssatz OFG:** „Als Opfer des Kampfes um ein freies, demokratisches Österreich im Sinne dieses
  Bundesgesetzes sind Personen anzusehen, die um ein unabhängiges, demokratisches und seiner geschichtlichen Aufgabe
  bewußtes Österreich, insbesondere gegen Ideen und Ziele des Nationalsozialismus, mit der Waffe in der Hand gekämpft
  oder sich rückhaltlos in Wort oder Tat eingesetzt haben und hiefür in der Zeit vom 6. März 1933 bis zum 9. Mai 1945 […]“
* **§ 1 Abs 1 lit d OFG:** „an Gesundheitsschädigungen infolge einer der in lit. c angeführten Ursachen leiden oder gelitten
  haben, wenn durch die Gesundheitsschädigung die Erwerbsfähigkeit nach den Bestimmungen des Kriegsopferversorgungsgesetzes
  1957, BGBl. Nr. 152, auf die Dauer von wenigstens sechs Monaten um mindestens 50 vH gemindert ist oder gemindert war“.
* **§ 1 Abs 1 lit e OFG:** „nachweisbar aus politischen Gründen mindestens ein Jahr, sofern die Haft mit besonders schweren
  körperlichen oder seelischen Leiden verbunden war, mindestens sechs Monate, in Haft waren oder eine
  Freiheitsbeschränkung im Sinne des § 1 Abs. 2 lit. i von mindestens einem Jahr erlitten haben.“
* **§ 1 Abs 2 OFG** (Eingangssatz, Auszug): „Als Opfer der politischen Verfolgung […] sind Personen anzusehen, die in der
  Zeit vom 6. März 1933 bis zum 9. Mai 1945 aus politischen Gründen […] in erheblichem Ausmaß zu Schaden gekommen sind.
  Als solche Schädigungen in erheblichem Ausmaße sind anzusehen: a) der Verlust des Lebens, b) der Verlust der Freiheit
  durch mindestens drei Monate, c) eine Gesundheitsschädigung, durch die die Erwerbsfähigkeit nach den Bestimmungen des
  Kriegsopferversorgungsgesetzes 1957 um mindestens 50 v. H. gemindert ist […]“

## Rechtsprechung

* **VwGH 2013/09/0136** (ECLI:AT:VWGH:2014:2013090136.X01, 24. 1. 2014), Rechtssatz zu § 1 Abs 2 OFG: Die Anerkennung als Opfer der politischen Verfolgung setzt drei Tatsachen voraus, einen Verfolgungsgrund, eine Maßnahme einer Behörde oder einen Eingriff der NSDAP und eine hiedurch eingetretene Schädigung in erheblichem Ausmaße, »zwischen diesen drei zwingend
  notwendigen Voraussetzungen« muss ein Kausalzusammenhang bestehen. Das Modell trennt Grund (`verfolgung`) und Kausalität
  (`kausal`) so, wie der Satz es verlangt; die Maßnahme einer Behörde ist im Grund enthalten.
* **VwGH 2009/09/0062** (ECLI:AT:VWGH:2010:2009090062.X01, 25. 3. 2010), Rechtssatz zu § 1 Abs 2 lit c OFG: Kausalität,
  wenn die Verfolgung typischerweise den Erfolg nach sich zieht („adäquate Kausalität“). Dieser Satz geht über den Wortlaut
  hinaus und ist Auslegung; die Kausalität bleibt im Modell eine Wertung (`kausal`), weil der Maßstab nicht im Gesetz steht.
  Der Satz VwGH 2009/09/0062 (X02) zur „wesentlichen Bedingung“ nach § 1 Abs 2 lit c ist ebenfalls Auslegung.

## Befunde

* **Die Haftschwelle hängt an den Leiden (`haft_zwoelf_genuegt`, `haft_unter_zwoelf_ohne_leiden`, am Beispiel
  `haft_ohne_schwere_12`):** Nach § 1 Abs 1 lit e entscheidet bei zwölf Monaten Haft im Zeitraum allein die Wertung
  `kampf`, ohne weitere Voraussetzung. Unter zwölf Monaten (und ohne Freiheitsbeschränkung von zwölf Monaten) genügt
  die Haft nur, wenn sie mit besonders schweren Leiden verbunden war: Sind diese verneint, ist das Ergebnis „nein“.
* **Offen bleibt offen (`schwere_leiden_offen`):** Sind die schweren Leiden nicht geklärt, ist das Ergebnis bei sechs
  Monaten Haft „offen“, nicht „ja“ und nicht „nein“.
* **Der Zeitraum ist eine harte Grenze (`zeitraum_zwingend`):** Außerhalb des 6. März 1933 bis 9. Mai 1945 gibt es keine
  Anerkennung nach diesen Buchstaben, auch wenn die übrigen Tatsachen erfüllt sind. Die Grenzen sind die Tage selbst
  (`zeitraum_grenzen`).
* **Die Monatsschwellen sind Monate ganz (`lit_d_sechs_monate`):** § 1 Abs 1 lit d sagt „wenigstens sechs Monaten“; das
  Modell zählt ganze Monate, in denen die MdE mindestens 50 vH betrug (Lesart: Zeiten innerhalb eines Monats werden nicht
  anteilig gezählt).

* **Kampf und Verfolgung sind getrennte Gründe (`verfolgung_ohne_kampf`):** Wer nur nach Abs 2 verfolgt war (etwa aus
  Gründen der Abstammung) und nicht nach Abs 1 gekämpft hat, ist auch nach zwölf Monaten Haft kein Opfer nach Abs 1
  lit e; anerkannt ist er nach Abs 2 lit b.

**Annahmen:** (1) Die Monatszahlen sind ganze Monate; (2) die MdE nach § 1 Abs 2 lit c ist der Wert nach dem
KOVG-Maßstab (§ 7 und § 9 Abs 1 KOVG, siehe `KOVG/Minderung.lean`); (3) Wer die Grundsätze einer Wertung nicht entschieden
hat, gibt `offen` an, nicht `ja`. (4) Lesart zu § 1 Abs 1 lit e: Das „hiefür“ des Eingangssatzes (der Schaden ist für den
Kampf oder Einsatz erlitten) und das „nachweisbar aus politischen Gründen“ der lit e sind in der Wertung `kampf`
enthalten; lit e fragt die Kausalität `kausal` nicht eigens ab. Bei lit d steht die Kausalität der Gesundheitsschädigung
(„infolge einer der in lit. c angeführten Ursachen“) daneben in `kausal`.

## Nicht modelliert

* In diesem Modul nicht: § 1 Abs 1 lit a bis c, Abs 2 lit d bis j, die Hinterbliebenen (Abs 3) und die Staatsbürgerschaft
  (Abs 4 lit a und b): siehe `AustrianLawLean.OFG.Tatbestaende`. Abs 2 lit a (Verlust des Lebens) ist dort nur als
  Voraussetzung der Hinterbliebenen genannt.
* Die Nachsicht nach § 1 Abs 6 und die Ausweise nach § 4 (siehe `OFG/Leistungen.lean`, dort nur die Auswahl der Ausweise).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 OFG, VwGH 2013/09/0136, 2009/09/0062 | `haft_ohne_schwere_12`, `schwere_leiden_offen`, `zeitraum_zwingend`, `verfolgung_ohne_kampf`

namespace AustrianLawLean.OFG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

/-- Erster Tag des Zeitraums nach § 1 Abs 1 und Abs 2 OFG: 6. März 1933. -/
def zeitraumVon : Grundlagen.Datum := ⟨1933, 3, 6⟩

/-- Letzter Tag des Zeitraums nach § 1 Abs 1 und Abs 2 OFG: 9. Mai 1945. -/
def zeitraumBis : Grundlagen.Datum := ⟨1945, 5, 9⟩

/-- § 1 Abs 1 und Abs 2 OFG, Eingangssatz: Das Ereignis liegt im Zeitraum vom 6. März 1933 bis zum 9. Mai 1945. -/
def inZeitraum (d : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le zeitraumVon d && Grundlagen.Datum.le d zeitraumBis

/-- Tatsachen für die Anerkennung. Alle Felder sind Pflichtfelder, ohne Voreinstellung. -/
structure Tatsachen where
  /-- Datum des Ereignisses (Haft, Verletzung, Maßnahme), für den Zeitraum des § 1 Abs 1 und Abs 2. -/
  ereignis : Grundlagen.Datum
  /-- § 1 Abs 1 Eingangssatz: Kampf mit der Waffe oder rückhaltloser Einsatz in Wort oder Tat für ein freies Österreich,
  und der Schaden „hiefür“ erlitten (bei lit e: „nachweisbar aus politischen Gründen“ in Haft). Wertung, weil der Grund
  nicht über Zahlen festgelegt ist. Gilt nur für lit d und e. -/
  kampf : Wertung
  /-- § 1 Abs 2 Eingangssatz: Verfolgungsgrund (politische Gründe, NS-Militärjustiz, Abstammung, Religion, Nationalität
  und die übrigen genannten Gründe) und Maßnahme eines Gerichtes, einer Verwaltungsbehörde oder Eingriff der NSDAP.
  Wertung. Gilt nur für Abs 2 lit b und c. -/
  verfolgung : Wertung
  /-- § 1 Abs 1 lit c und d, Abs 2 Kausalität: Gesundheitsschädigung oder Schaden infolge dieses Grundes. Wertung nach
  dem Maßstab in den Rechtssätzen (siehe Rechtsprechung). -/
  kausal : Wertung
  /-- § 1 Abs 2 lit c: festgestellte Minderung der Erwerbsfähigkeit in vH nach dem KOVG-Maßstab (§ 9 Abs 1 KOVG, Stufen).
  Zwischenwerte zwischen den Stufen sind nach `KOVG.Minderung.mitumfasst` nicht geregelt. -/
  mdeProzent : Nat
  /-- § 1 Abs 1 lit d: Monate, in denen die Erwerbsfähigkeit um mindestens 50 vH gemindert war. -/
  monateMde50 : Nat
  /-- § 1 Abs 1 lit e: Monate der Haft aus politischen Gründen. -/
  haftMonate : Nat
  /-- § 1 Abs 1 lit e (zweiter Halbsatz): Monate einer Freiheitsbeschränkung im Sinne des § 1 Abs 2 lit i. -/
  freiheitsbeschraenkungMonate : Nat
  /-- § 1 Abs 1 lit e: Haft mit besonders schweren körperlichen oder seelischen Leiden. Wertung, weil „besonders schwer“
  unbestimmt ist. -/
  schwereLeiden : Wertung
  /-- § 1 Abs 2 lit b: Monate des Freiheitsverlusts durch die Verfolgungsmaßnahme. -/
  freiheitsverlustMonate : Nat

/-- § 1 Abs 1 lit d OFG: Gesundheitsschädigung, MdE mindestens 50 vH über mindestens sechs Monate. -/
def lit1d (t : Tatsachen) : Wertung :=
  if !inZeitraum t.ereignis then .nein
  else if decide (t.monateMde50 < 6) then .nein
  else und t.kampf t.kausal

/-- § 1 Abs 1 lit e OFG: Haft oder Freiheitsbeschränkung. Mindestens zwölf Monate genügen; sechs bis elf Monate nur mit
schweren Leiden; darunter nicht. -/
def lit1e (t : Tatsachen) : Wertung :=
  if !inZeitraum t.ereignis then .nein
  else if decide (12 ≤ t.haftMonate) || decide (12 ≤ t.freiheitsbeschraenkungMonate) then t.kampf
  else if decide (6 ≤ t.haftMonate) then und t.schwereLeiden t.kampf
  else .nein

/-- § 1 Abs 2 lit b OFG: Freiheitsverlust durch mindestens drei Monate. -/
def abs2b (t : Tatsachen) : Wertung :=
  if !inZeitraum t.ereignis then .nein
  else if decide (t.freiheitsverlustMonate < 3) then .nein
  else und t.verfolgung t.kausal

/-- § 1 Abs 2 lit c OFG: Gesundheitsschädigung, MdE mindestens 50 vH. Die Stufe kommt aus `KOVG.Minderung.mitumfasst`
(Lesart, siehe Dateikopf). Ist der Wert keine Stufe, ist die Minderung nicht geregelt: dann `offen`, nie `nein`. -/
def abs2c (t : Tatsachen) : Wertung :=
  if !inZeitraum t.ereignis then .nein
  else match AustrianLawLean.KOVG.Minderung.mitumfasst t.mdeProzent with
    | none => .offen
    | some s => if decide (s < 50) then .nein else und t.verfolgung t.kausal

/-- Anerkennung als Opfer nach den betrachteten Buchstaben (ein Tatbestand genügt): lit d, lit e, Abs 2 lit b, Abs 2 lit c. -/
def anerkannt (t : Tatsachen) : Wertung :=
  oder (lit1d t)
    (oder (lit1e t) (oder (abs2b t) (abs2c t)))

/-! ## Beispiele, Grenzen und Nicht-Leerheit -/

/-- Ein Beispiel, das die Tatbestände erfüllt: Ereignis 1940, Grund nach Abs 1 und Abs 2 und Kausalität festgestellt. -/
def beispielGesund : Tatsachen :=
  { ereignis := ⟨1940, 6, 1⟩, kampf := .ja, verfolgung := .ja, kausal := .ja, mdeProzent := 60, monateMde50 := 6,
    haftMonate := 0, freiheitsbeschraenkungMonate := 0, schwereLeiden := .nein, freiheitsverlustMonate := 0 }

theorem beispiel_anerkannt : anerkannt beispielGesund = .ja := by decide

/-- Zeitraum: der letzte Tag (9. Mai 1945) gilt noch, der erste Tag danach nicht; der Tag davor (5. März 1933) nicht. -/
theorem zeitraum_grenzen :
    inZeitraum ⟨1933, 3, 5⟩ = false ∧ inZeitraum ⟨1933, 3, 6⟩ = true ∧
    inZeitraum ⟨1945, 5, 9⟩ = true ∧ inZeitraum ⟨1945, 5, 10⟩ = false := by decide

/-- § 1 Abs 2 lit b OFG: Ein Freiheitsverlust von zehn Monaten aus politischen Gründen als Verfolgungsmaßnahme ist ein Opfer
der politischen Verfolgung (Lesart: die Haft ist Freiheitsverlust). Die Kampf-Schwelle des lit e ist nicht erreicht. -/
theorem haft_verfolgung_anerkannt :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, schwereLeiden := .nein } = .nein ∧
    abs2b { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsverlustMonate := 10 } = .ja ∧
    anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 10, freiheitsverlustMonate := 10, schwereLeiden := .nein, mdeProzent := 0, monateMde50 := 0 } = .ja := by
  decide

/-- § 1 Abs 2 lit c OFG, Stufen: 35 vH (Stufe 40) reicht nicht, 40 vH nicht, 45 vH (Stufe 50) reicht; 49 vH ist keine Stufe
und daher nicht geregelt (`offen`), 50 vH reicht. -/
theorem abs2c_grenze :
    abs2c { beispielGesund with mdeProzent := 35 } = .nein ∧ abs2c { beispielGesund with mdeProzent := 40 } = .nein ∧
    abs2c { beispielGesund with mdeProzent := 45 } = .ja ∧ abs2c { beispielGesund with mdeProzent := 49 } = .offen ∧
    abs2c { beispielGesund with mdeProzent := 50 } = .ja := by decide

/-- § 1 Abs 2 lit b OFG: zwei Monate Freiheitsverlust reichen nicht, drei reichen. -/
theorem abs2b_grenze :
    abs2b { beispielGesund with freiheitsverlustMonate := 2 } = .nein ∧
    abs2b { beispielGesund with freiheitsverlustMonate := 3 } = .ja := by decide

/-- Haft mit schweren Leiden: fünf Monate reichen nicht, sechs reichen. -/
theorem haft_mit_schweren_6 :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 5, schwereLeiden := .ja } = .nein ∧
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 6, schwereLeiden := .ja } = .ja := by decide

/-- Freiheitsbeschränkung nach lit e: elf Monate reichen nicht, zwölf reichen. -/
theorem freiheitsbeschraenkung_12 :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsbeschraenkungMonate := 11, schwereLeiden := .nein } = .nein ∧
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, freiheitsbeschraenkungMonate := 12, schwereLeiden := .nein } = .ja := by
  decide

/-- Haftschwelle: elf Monate ohne schwere Leiden reichen nicht, zwölf reichen. -/
theorem haft_ohne_schwere_12 :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 11, schwereLeiden := .nein } = .nein ∧
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 12, schwereLeiden := .nein } = .ja := by
  decide

/-- § 1 Abs 1 lit e, für alle Tatsachen: Bei mindestens zwölf Monaten Haft im Zeitraum entscheidet allein der Grund nach
Abs 1 (`kampf`). -/
theorem haft_zwoelf_genuegt (t : Tatsachen) (hz : inZeitraum t.ereignis = true) (hh : 12 ≤ t.haftMonate) :
    lit1e t = t.kampf := by
  simp [lit1e, hz, hh]

/-- § 1 Abs 1 lit e, für alle Tatsachen: Unter zwölf Monaten Haft und Freiheitsbeschränkung reicht die Haft ohne
besonders schwere Leiden nie. -/
theorem haft_unter_zwoelf_ohne_leiden (t : Tatsachen) (hh : t.haftMonate < 12)
    (hf : t.freiheitsbeschraenkungMonate < 12) (hl : t.schwereLeiden = .nein) : lit1e t = .nein := by
  unfold lit1e
  have h1 : ¬ 12 ≤ t.haftMonate := by omega
  have h2 : ¬ 12 ≤ t.freiheitsbeschraenkungMonate := by omega
  simp only [h1, h2, decide_false, Bool.or_false, Bool.false_eq_true, ↓reduceIte, hl]
  split <;> (try split) <;> rfl

/-- Sechs Monate Haft mit ungeklärten schweren Leiden: das Ergebnis ist offen, nicht ja. -/
theorem schwere_leiden_offen :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, haftMonate := 6, schwereLeiden := .offen } = .offen := by
  decide

/-- Die Monatsschwelle für lit d: fünf Monate reichen nicht, sechs schon. -/
theorem lit_d_sechs_monate :
    lit1d { beispielGesund with monateMde50 := 5 } = .nein ∧ lit1d { beispielGesund with monateMde50 := 6 } = .ja := by
  decide

/-- Kampf und Verfolgung getrennt: Eine Person, die nur nach § 1 Abs 2 verfolgt war (`kampf := .nein`), ist nach zwölf
Monaten Haft kein Opfer nach § 1 Abs 1 lit e, aber nach § 1 Abs 2 lit b anerkannt. -/
theorem verfolgung_ohne_kampf :
    lit1e { beispielGesund with ereignis := ⟨1944, 1, 1⟩, kampf := .nein, haftMonate := 12 } = .nein ∧
    anerkannt { beispielGesund with ereignis := ⟨1944, 1, 1⟩, kampf := .nein, haftMonate := 12, freiheitsverlustMonate := 12, mdeProzent := 0, monateMde50 := 0 } = .ja := by
  decide

/-- Feststehend außerhalb des Zeitraums: keine Anerkennung nach den betrachteten Buchstaben, egal wie die Wertungen stehen. -/
theorem zeitraum_zwingend (t : Tatsachen) (h : inZeitraum t.ereignis = false) : anerkannt t = .nein := by
  simp [anerkannt, lit1d, lit1e, abs2b, abs2c, h, oder]

end AustrianLawLean.OFG.Anspruch
