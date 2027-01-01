import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenland: Burgenländisches Forstausführungsgesetz: Nutzung und Wiederbewaldung von Windschutzanlagen (§§ 9 und 10)

Keine Rechtsauskunft. Siehe README.

-- Modultabelle: §§ 9 und 10 Burgenländisches Forstausführungsgesetz (Gesetzesnummer `10000196`) | `etappe_grenze`, `zweiter_teil_grenze`, `bgldforstausfg_anmeldung_grenze`, `wiederbewaldung_wochenende`

## Fassung und Geltungsbeginn

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000196`, Gesamttext in Kraft am 2. Jänner 2027 (Zwischenspeicher
`state/topics/wald-weide-2/Bgld-10000196.txt`). § 9 (`LBG40027103`), seit 29. Oktober 2024 (Fassung LGBl. Nr. 68/2024, laut RIS-Index);
§ 10 (`LBG12003102`), seit 17. September 1987, laut RIS-Index unverändert. Ältere Fassungen sind nicht gelesen.

## Annahmen (Lesarten)

* § 9 Abs 2 „mehr als 20 m Breite“: die Grenze 20 m ist ausgeschlossen (20 m sind nicht mehr als 20 m). Die Breite ist in ganzen Metern
  einzugeben; eine Anlage von 20,5 m ist breiter als 20 m und als 21 einzugeben.
* § 9 Abs 2 „Höhe von 3 m erreicht“: die Höhe wird in cm gemessen, 300 cm erreichen es.
* § 9 Abs 5 „spätestens sechs Wochen vor ihrem geplanten Beginn“: sechs Wochen sind 42 Tage (Lesart). Die Frist ist eine
  Rückwärtsfrist gegenüber der Behörde. Fällt der 42. Tag vor dem Beginn auf einen freien Tag (§ 33 Abs 2 AVG), ordnet der Text keine
  Verschiebung an: zwischen dem vorangehenden Werktag und diesem Tag ist die Antwort `offen`, nie rückt er nach vorne.
* § 9 Abs 5 wird nur für Anmeldungen ab dem 29. Oktober 2024 beantwortet (frühere Fassung nicht gelesen). Die Hemmung im Frühjahr
  2020 (COVID-19-VwBG) kommt damit nicht vor.
* § 10 „innerhalb des der Fällung folgenden Kalenderjahres“: rechnerisches Ende ist der 31. Dezember des Folgejahres. Ob er auf den
  nächsten Werktag rückt, sagt der Text nicht: bis zum 31. Dezember `ja`, nach dem nach § 33 Abs 2 AVG verschobenen Tag `nein`,
  dazwischen `offen`. § 10 gilt unverändert seit 17. September 1987; Fällungen vor 1988 beantwortet das Modell nicht.
* § 9 Abs 4 (bei mehreren Windschutzanlagen nur „jede zweite“) ist nicht modelliert: bei ungerader Zahl lässt der Wortlaut offen,
  welche Anlagen gemeint sind.

## Rechtsprechung

Keine Entscheidung gefunden: Suche im RIS nach dem Titel (Vwgh, Lvwg, Vfgh) und nach ‚ForstausführungsG Bgld § 9‘ in den Rechtssätzen
der Justiz (Abruf 1. Jänner 2027, 0 Treffer). Nach § 10 nicht eigens gesucht.

## Befunde

* Eine Windschutzanlage von 21 m Breite ist in Etappen zu schlägern; bei 20 m gilt das nicht (`etappe_grenze`).
* Der zweite Teil darf erst geschlägert werden, wenn der erste Teil 3 m hoch ist; bei 299 cm noch nicht (`zweiter_teil_grenze`).
* Die Anmeldung der Fällung ist spätestens 42 Tage vor dem Beginn einzubringen; fällt dieser Tag auf einen freien Tag, ist die Zeit
  nach dem vorangehenden Werktag bis zum 42. Tag `offen` (`anmeldung_sonntag`).
* Fällt der 31. Dezember auf einen Sonntag, ist offen, ob die Wiederbewaldung noch am nächsten Werktag rechtzeitig ist
  (`wiederbewaldung_wochenende`).

## Nicht modelliert

* § 9 Abs 1 und 3 (Einzelstammentnahmen, Auflichtung, Verjüngung): der Text nennt keine Zahl oder Frist, die zu rechnen wäre;
  Schutzfunktion als Wertung.
* § 9 Abs 4 „jede zweite Windschutzanlage“: siehe Annahmen.
* Kahlhiebe sind nach § 9 Abs 2 Satz 1 grundsätzlich zulässig; das Modell kennt nur die Etappenpflicht bei mehr als 20 m und die Höhe des zweiten Teils.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldForstAusfG.Windschutz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Geltungsbeginn der Fassung, die dieses Modul abbildet (Tag nach der Kundmachung, laut RIS-Index). -/
def fassungAb : AustrianLawLean.Grundlagen.Datum := ⟨2024, 10, 29⟩

/-- § 9 Abs 2 Satz 1: Windschutzanlagen von mehr als 20 m Breite sind in Etappen zu schlägern.
    @key p9/abs2/satz1 -/
def etappenPflicht (breiteM : Nat) : Bool := decide (20 < breiteM)

/-- § 9 Abs 2 Satz 3: die Schlägerung des verbleibenden Teiles „erst“, wenn der Bewuchs des ersten Teiles 3 m (300 cm) erreicht hat.
    Eine notwendige Bedingung: ist die Höhe erreicht, steht nur dieser Satz nicht entgegen.
    @key p9/abs2/satz3 -/
def hoeheErreicht (hoeheCm : Nat) : Bool := decide (300 ≤ hoeheCm)

/-- § 9 Abs 5: die Anmeldung ist rechtzeitig, wenn sie spätestens 42 Tage vor dem geplanten Beginn einlangt. `none`, wenn Anmeldung oder
    Beginn älter sind als die gelesene Fassung (damit auch keine Tage vor 2000, für die `Datum.toTag` nicht zählt). Ist eine mit der Post geschickte Anmeldung verspätet eingelangt, ist sie `offen`
    (§ 33 Abs 3 AVG, Postlauf; der Tag der Aufgabe ist nicht Eingabe).
    @key p9/abs5 -/
def anmeldungRechtzeitig (anmeldung beginn : Datum) (perPost : Bool) : Option Wertung :=
  if Datum.le fassungAb anmeldung && Datum.le fassungAb beginn then
    let w := (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 42)).rechtzeitig anmeldung.toTag
    some (if perPost && w == .nein then .offen else w)
  else none

/-- § 10: die Wiederbewaldung ist im Kalenderjahr nach der Fällung durchzuführen, rechnerisch bis 31. Dezember. Ob ein freier Tag das
    Ende verschiebt, ist offen. `none` für Fällungen vor 1988.
    @key p10 -/
def wiederbewaldungRechtzeitig (faelltJahr : Nat) (fertig : Datum) : Option Wertung :=
  if 1988 ≤ faelltJahr then
    some (if fertig.jahr < faelltJahr then .offen else rechtzeitigMitOderOhneVerschiebung ⟨faelltJahr + 1, 12, 31⟩ fertig)
  else none

/-- Die Regeln des § 9 Abs 2 für eine Anlage. -/
structure Nutzungsregeln where
  /-- Satz 2: ist in Etappen zu schlägern? -/
  etappenpflichtig : Bool
  /-- Satz 3: hat der erste Teil die nötige Höhe? `none`, wenn es keine Etappenpflicht und damit keine Höhe zu erreichen gibt. -/
  hoeheFuerZweitenTeil : Option Bool
  deriving DecidableEq, Repr

/-- Nutzungsregeln (§ 9 Abs 2) am Tag `stichtag`; vor dem Geltungsbeginn gibt es keine Antwort (`none`). Dass der verbleibende Teil die
    Windschutzwirkung noch gewährleisten muss (Satz 2), ist nicht gerechnet.
    @key p9/abs2/satz2
    @nicht-modelliert p9/abs1: Einzelstammentnahmen oder Kahlhiebe als Nutzungsform; keine Zahl und keine Frist, die zu rechnen wäre.
    @nicht-modelliert p9/abs3: Einzelstammentnahmen zur Auflichtung, Schadholz und Verjüngung; die Grenze ist die Schutzfunktion (Wertung).
    @nicht-modelliert p9/abs4: „jede zweite Windschutzanlage“ bei mehreren Anlagen; bei ungerader Zahl lässt der Wortlaut offen, welche Anlagen gemeint sind. -/
def nutzungspruefungAm (stichtag : Datum) (breiteM hoeheCm : Nat) : Option Nutzungsregeln :=
  if Datum.le fassungAb stichtag then
    some ⟨etappenPflicht breiteM, if etappenPflicht breiteM then some (hoeheErreicht hoeheCm) else none⟩
  else none

/-! ## Sätze und Beispiele -/

/-- Grenze der Etappenpflicht: 20 m nicht, 21 m schon. -/
theorem etappe_grenze : etappenPflicht 20 = false ∧ etappenPflicht 21 = true := by decide

/-- Grenze der Höhe: 299 cm nicht, 300 cm schon. -/
theorem zweiter_teil_grenze : hoeheErreicht 299 = false ∧ hoeheErreicht 300 = true := by decide

/-- Beginn 12. Februar 2027: der 42. Tag davor ist Freitag, der 1. Jänner 2027, ein Feiertag. Bis 31. Dezember 2026 ist die Anmeldung
    rechtzeitig, am 1. Jänner offen, ab 2. Jänner verspätet. -/
theorem bgldforstausfg_anmeldung_grenze :
    anmeldungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 12⟩ false = some .ja ∧ anmeldungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ false = some .offen ∧
    anmeldungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 12⟩ false = some .nein := by
  decide +kernel

/-- Beginn 14. März 2027: der 42. Tag davor ist Sonntag, der 31. Jänner 2027. -/
theorem anmeldung_sonntag :
    anmeldungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 3, 14⟩ false = some .ja ∧ anmeldungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 3, 14⟩ false = some .offen ∧
    anmeldungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 14⟩ false = some .nein := by
  decide +kernel

/-- Per Post verspätet eingelangt: offen. -/
theorem anmeldung_post :
    anmeldungRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 2, 12⟩ true = some .offen := by
  decide +kernel

/-- Vor dem 29. Oktober 2024 gibt es keine Antwort, ab diesem Tag schon. -/
theorem anmeldung_vor_fassung :
    anmeldungRechtzeitig ⟨2024, 10, 28⟩ ⟨2025, 3, 3⟩ false = none ∧ anmeldungRechtzeitig ⟨2024, 10, 29⟩ ⟨2025, 3, 3⟩ false = some .ja := by
  decide +kernel

/-- Fällung 2026: Ende Freitag, 31. Dezember 2027. -/
theorem wiederbewaldung_grenze :
    wiederbewaldungRechtzeitig 2026 ⟨2027, 12, 31⟩ = some .ja ∧ wiederbewaldungRechtzeitig 2026 ⟨2028, 1, 1⟩ = some .nein := by
  decide +kernel

/-- Fällung 2027: der 31. Dezember 2028 ist ein Sonntag, der 1. Jänner 2029 ein Feiertag. -/
theorem wiederbewaldung_wochenende :
    wiederbewaldungRechtzeitig 2027 ⟨2028, 12, 31⟩ = some .ja ∧ wiederbewaldungRechtzeitig 2027 ⟨2029, 1, 2⟩ = some .offen ∧
    wiederbewaldungRechtzeitig 2027 ⟨2029, 1, 3⟩ = some .nein := by
  decide +kernel

/-- Fällungen vor 1988 beantwortet das Modell nicht. -/
theorem wiederbewaldung_alt :
    wiederbewaldungRechtzeitig 1987 ⟨1988, 12, 31⟩ = none ∧ wiederbewaldungRechtzeitig 1988 ⟨1989, 12, 31⟩ = some .ja := by
  decide +kernel

/-- Vor dem Geltungsbeginn gibt es keine Antwort. -/
theorem nutzung_vor_fassung :
    nutzungspruefungAm ⟨2024, 10, 28⟩ 21 300 = none := by decide

/-- 21 m breit: Etappenpflicht, und mit 3 m ist die Höhe erreicht. 15 m breit: keine Etappen, keine Höhe zu prüfen. -/
theorem nutzung_ab_fassung :
    nutzungspruefungAm ⟨2027, 1, 2⟩ 21 300 = some ⟨true, some true⟩ ∧ nutzungspruefungAm ⟨2027, 1, 2⟩ 15 100 = some ⟨false, none⟩ := by decide

/-- Eine Wiederbewaldung vor dem Jahr der Fällung ist keine gültige Angabe. -/
theorem bgldforstausfg_wiederbewaldung_vor_faellung_offen :
    wiederbewaldungRechtzeitig 2027 ⟨2026, 5, 1⟩ = some .offen := by decide

/-! ## Grenzfälle -/

example : wiederbewaldungRechtzeitig 2027 ⟨2027, 6, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.BgldForstAusfG.Windschutz
