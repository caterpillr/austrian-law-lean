import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Nutzung und Wiederbewaldung von Windschutzanlagen (§§ 9 und 10)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: §§ 9 und 10 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `etappe_grenze`, `zweiter_teil_grenze`, `bgldforstausfg_anmeldung_grenze`, `wiederbewaldung_grenze`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`, Gesamttext in Kraft am 2. Jänner 2027 (Zwischenspeicher
`state/topics/wald-weide-2/Bgld-10000196.txt`). § 9 (`LBG40027103`), seit 29. Oktober 2024 (Fassung LGBl. Nr. 68/2024, laut RIS-Index);
§ 10 (`LBG12003102`), seit 17. September 1987, laut RIS-Index unverändert. Ältere Fassungen sind nicht gelesen.

## Annahmen (Lesarten)

* § 9 Abs 2 „mehr als 20 m Breite“: die Grenze 20 m ist ausgeschlossen (20 m sind nicht mehr als 20 m).
* § 9 Abs 2 „Höhe von 3 m erreicht“: die Höhe wird in cm gemessen, 300 cm erreichen es.
* § 9 Abs 5 „spätestens sechs Wochen vor ihrem geplanten Beginn“: sechs Wochen sind 42 Tage (Lesart). Die Frist ist eine
  Rückwärtsfrist; das Modell verschiebt sie nicht. Ob ein Samstag, Sonntag oder Feiertag am Ende sie verschiebt, sagt der
  Text nicht; das ist offen (§ 903 ABGB oder Verschiebung nach einer anderen Regel, nicht entschieden).
* § 10 „innerhalb des der Fällung folgenden Kalenderjahres“: das Ende ist der 31. Dezember des Folgejahres. Eine Verschiebung
  dieses Tages ist nicht modelliert (wie oben).
* § 9 Abs 4 (bei mehreren Windschutzanlagen nur „jede zweite“) ist nicht modelliert: bei ungerader Zahl lässt der Wortlaut offen,
  welche Anlagen gemeint sind.

## Rechtsprechung

Nicht abgefragt (in der Suche nach dem Gesetz keine Entscheidung zu Windschutzanlagen gefunden; die Normen selbst sind noch
nicht gesucht).

## Befunde

* Eine Windschutzanlage von 21 m Breite ist in Etappen zu schlägern; bei 20 m gilt das nicht (`etappe_grenze`).
* Der zweite Teil darf erst geschlägert werden, wenn der erste Teil 3 m hoch ist; bei 299 cm noch nicht (`zweiter_teil_grenze`).
* Die Anmeldung der Fällung ist spätestens 42 Tage vor dem Beginn einzubringen (`bgldforstausfg_anmeldung_grenze`; ohne Verschiebung). Fällt die Frist in das Frühjahr 2020, gibt es keine Antwort (`anmeldung_fruehjahr_2020`).

## Nicht modelliert

* § 9 Abs 1 und 3 (Einzelstammentnahmen, Auflichtung, Verjüngung): der Text nennt keine Zahl oder Frist, die zu rechnen wäre;
  Schutzfunktion als Wertung.
* § 9 Abs 4 „jede zweite Windschutzanlage“: siehe Annahmen.
* Kahlhiebe sind nach § 9 Abs 2 Satz 1 grundsätzlich zulässig; das Modell kennt nur die Etappenpflicht ab 21 m und die Höhe des zweiten Teils.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldForstAusfG.Windschutz

/-- Geltungsbeginn der Fassung, die dieses Modul abbildet (Tag nach der Kundmachung, laut RIS-Index). -/
def fassungAb : AustrianLawLean.Grundlagen.Datum := ⟨2024, 10, 29⟩

/-- § 9 Abs 2 Satz 1: Windschutzanlagen von mehr als 20 m Breite sind in Etappen zu schlägern.
    @key p9/abs2/satz1 -/
def etappenPflicht (breiteM : Nat) : Bool := decide (20 < breiteM)

/-- § 9 Abs 2 Satz 3: die Schlägerung des verbleibenden Teiles erst, wenn der Bewuchs des ersten Teiles 3 m (300 cm) erreicht hat.
    @key p9/abs2/satz3 -/
def zweiterTeilFrei (hoeheCm : Nat) : Bool := decide (300 ≤ hoeheCm)

/-- Die Anmeldung (§ 9 Abs 5) ist rechtzeitig, wenn sie spätestens 42 Tage vor dem geplanten Beginn eingeht (`anmeldung + 42 Tage ≤ beginn`),
    ohne Verschiebung gerechnet. Die Fassung des Absatzes 5 ist nicht gesondert gelesen; die Funktion gilt unabhängig von `fassungAb`. Liegt der Beginn so, dass die Anmeldungsfrist ganz oder teilweise in die Zeit vom 22. März bis
    30. April 2020 fällt, gibt es keine Antwort (`none`; Hemmung durch die COVID-19-Gesetzgebung nicht modelliert).
    @key p9/abs5 -/
def anmeldungRechtzeitig (anmeldung beginn : AustrianLawLean.Grundlagen.Datum) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2020, 3, 22⟩ beginn && AustrianLawLean.Grundlagen.Datum.le beginn ⟨2020, 6, 11⟩ then none
  else some (AustrianLawLean.Grundlagen.Datum.le (AustrianLawLean.Grundlagen.Datum.plusTage anmeldung 42) beginn)

/-- Das Ende der Wiederbewaldung: der 31. Dezember des der Fällung folgenden Kalenderjahres (§ 10), ohne Verschiebung gerechnet.
    @key p10 -/
def wiederbewaldungFrist (faelltJahr : Nat) : AustrianLawLean.Grundlagen.Datum := ⟨faelltJahr + 1, 12, 31⟩

/-- § 10: die Wiederbewaldung ist rechtzeitig, wenn sie bis zu diesem Tag abgeschlossen ist.
    @key p10 -/
def wiederbewaldungRechtzeitig (faelltJahr : Nat) (fertig : AustrianLawLean.Grundlagen.Datum) : Bool :=
  AustrianLawLean.Grundlagen.Datum.le fertig (wiederbewaldungFrist faelltJahr)

/-- Nutzungsregeln (§ 9 Abs 2) am Tag `d`; vor dem Geltungsbeginn gibt es keine Antwort (`none`).
    Liefert `(etappenpflichtig, zweiterTeilFrei)`: ob die Anlage in Etappen zu schlägern ist und ob der zweite Teil schon frei ist. Satz 2 (der verbleibende Teil muss die Wirkung noch gewährleisten) ist nicht als Bedingung gerechnet.
    @key p9/abs2/satz2
    @nicht-modelliert p9/abs1: Einzelstammentnahmen oder Kahlhiebe als Nutzungsform; keine Zahl und keine Frist, die zu rechnen wäre.
    @nicht-modelliert p9/abs3: Einzelstammentnahmen zur Auflichtung, Schadholz und Verjüngung; die Grenze ist die Schutzfunktion (Wertung, Eingabe).
    @nicht-modelliert p9/abs4: „jede zweite Windschutzanlage“ bei mehreren Anlagen; bei ungerader Zahl lässt der Wortlaut offen, welche Anlagen gemeint sind. -/
def nutzungspruefungAm (stichtag : AustrianLawLean.Grundlagen.Datum) (breiteM hoeheCm : Nat) : Option (Bool × Bool) :=
  if AustrianLawLean.Grundlagen.Datum.le fassungAb stichtag then some (etappenPflicht breiteM, zweiterTeilFrei hoeheCm) else none

/-! ## Sätze und Beispiele -/

/-- Grenze der Etappenpflicht: 20 m nicht, 21 m schon. -/
theorem etappe_grenze : etappenPflicht 20 = false ∧ etappenPflicht 21 = true := by decide

/-- Grenze des zweiten Teils: 299 cm nicht, 300 cm schon. -/
theorem zweiter_teil_grenze : zweiterTeilFrei 299 = false ∧ zweiterTeilFrei 300 = true := by decide

/-- Beispiel: eine Fällung am 12. Februar 2027 braucht die Anmeldung spätestens am 1. Jänner 2027 (42 Tage). -/
theorem bgldforstausfg_anmeldung_grenze :
    anmeldungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = some true ∧ anmeldungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 12⟩ = some false := by
  decide +kernel

/-- Beispiel: Fällung im April 2020; die Frist lag in der Zeit der Hemmung, also keine Antwort. -/
theorem anmeldung_fruehjahr_2020 :
    anmeldungRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 4, 15⟩ = none := by
  decide +kernel

/-- Beispiel: eine Fällung im Jahr 2026 ist bis 31. Dezember 2027 wiederzubewalden, nicht bis 1. Jänner 2028. -/
theorem wiederbewaldung_grenze :
    wiederbewaldungRechtzeitig 2026 ⟨2027, 12, 31⟩ = true ∧ wiederbewaldungRechtzeitig 2026 ⟨2028, 1, 1⟩ = false := by
  decide +kernel

/-- Vor dem Geltungsbeginn gibt es keine Antwort. -/
theorem nutzung_vor_fassung :
    nutzungspruefungAm ⟨2024, 10, 28⟩ 21 300 = none := by decide

/-- Nach dem Geltungsbeginn: 21 m breit und 3 m hoch, der zweite Teil ist frei. -/
theorem nutzung_ab_fassung :
    nutzungspruefungAm ⟨2027, 1, 2⟩ 21 300 = some (true, true) := by decide

end AustrianLawLean.BgldForstAusfG.Windschutz
