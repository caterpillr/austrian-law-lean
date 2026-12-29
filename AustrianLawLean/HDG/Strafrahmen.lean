import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heeresdisziplinargesetz 2014: Geldbuße (§ 47 Abs 1 HDG) und Ausgangsverbot (§ 48 Abs 1 und 2 HDG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766. Fassung des § 47 Abs 1 (`NOR40235230`) seit 1. August 2021 (§ 89 Abs 6 HDG: § 47 Abs 3a, § 52 Abs 4
und § 77 Abs 1 in der Fassung BGBl. I Nr. 126/2021); die Vorfassung vom 22. Jänner 2014 bis 31. Juli 2021 (`NOR40160870`) ist hier
nicht gelesen. § 48 (`NOR40160871`) steht seit dem 22. Jänner 2014 unverändert im RIS.

## Geltungsbeginn

Für § 47 Abs 1 gilt die modellierte Fassung für Entscheidungen ab dem 1. August 2021 (`geltungsbeginn`); eine frühere
Entscheidung antwortet `offen`. Lesart: maßgeblich ist die Fassung am Tag der Entscheidung (§ 47 Abs 3 nennt den Zeitpunkt der
Verkündung oder Unterfertigung als Bezugspunkt; die Übergangsregel § 89 Abs 6 nennt nur das Inkrafttreten).
§ 48 hat keinen Geltungsbeginn zu prüfen.

## Zitate

* **§ 47 Abs 1 HDG 2014:** „Die Geldbuße ist höchstens mit 15 vH der Bemessungsgrundlage festzusetzen.“
* **§ 47 Abs 2 HDG 2014 (Bemessungsgrundlage):** „Die Bemessungsgrundlage umfasst 1. das Monatsgeld, 2. die Dienstgradzulage und 3. die
  Grundvergütung, die nach dem Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31, jeweils im Monat der Erlassung der
  Disziplinarverfügung oder des Disziplinarerkenntnisses gebühren.“
* **§ 48 Abs 1 HDG 2014:** „Das Ausgangsverbot besteht im vollen oder teilweisen Entzug des Ausganges. Es ist mindestens für einen Tag,
  höchstens für 14 Tage zu verhängen.“
* **§ 48 Abs 2 HDG 2014:** „Überwiegen mildernde Umstände, so ist der Ausgang nur teilweise zu entziehen. Ein solcher Entzug besteht in
  der Verpflichtung, eine bestimmte Anzahl ganzer Stunden, höchstens jedoch sechs Stunden, vor dem Zapfenstreich in der Unterkunft
  einzutreffen.“

## Rechtsprechung

Aus der Nachtabfrage des Themas (`state/topics/heer-1/Bund-20008766-cases.txt`, Entscheidungen zum HDG 2014) kommt keine Entscheidung
zur Höhe der Geldbuße (§ 47) oder zur Dauer des Ausgangsverbotes (§ 48). Eine gezielte Abfrage nach § 47 und § 48 ist offen (RIS-WANT).

## Befunde

* Die Geldbuße ist eine Obergrenze: Der Höchstsatz gilt für die **Bemessungsgrundlage**, die der Aufrufer als Eingabe übergibt
  (`geldbusseZulaessig`). Der Umrechnungsschritt ist exakt in ganzen Cent (`100 · Betrag ≤ 15 · Bemessungsgrundlage`), ohne
  Rundung: das Gesetz rundet nicht.
* Das Ausgangsverbot hat eine feste Spanne (ein bis vierzehn Tage). Außerhalb der Spanne antwortet das Modell `nein`; das ist
  sicher, weil die Spanne im Wortlaut steht.
* Der teilweise Entzug nach § 48 Abs 2 setzt „überwiegen mildernde Umstände“ voraus. Ohne diese Voraussetzung ist die Frage
  nicht geregelt und bleibt `offen`.

## Nicht modelliert

* **§ 47 Abs 2 und 3 HDG:** Die Zusammensetzung der Bemessungsgrundlage (Teilmonate: dreißigfacher Tagesbezug; Präsenzdienst ohne
  Bezüge; Rückgriff auf den letzten vorangehenden Monat) ist Eingabe, nicht gerechnet.
* **§ 47 Abs 3a HDG:** die erhöhte Grundvergütung nach § 5 Abs 1 Z 2 HGG 2001 gehört zur Bemessungsgrundlage; Eingabe.
* **§ 47 Abs 4 HDG:** vorläufiger Einbehalt der Bezüge zur Sicherung der Geldbuße. Keine Rechtsfolge im Modell.
* **§ 48 Abs 3 HDG:** Verschärfung des vollen Entzuges (Unterkunftsbereich, Dienstleistung bis zwei Stunden täglich). Nicht
  modelliert.
* **§ 48 Abs 4 und 5 HDG:** Ausgehverbote während der Vollstreckung, Anwesenheitskontrolle, Wegfall des Zapfenstreich-Rechtes,
  Aufschub bei unbilliger Härte.
* **§ 49 HDG (Unfähigkeit zur Beförderung und Degradierung)** und **§ 50 HDG (Ersatzgeldstrafe)** sind nicht modelliert.
* **Vorfassung des § 47 Abs 1 vor dem 1. August 2021:** nicht gelesen; `offen`.

## Fassung und Rechnung

Ganze Cent. Der Betrag einer Geldbuße ist eine Zahl in Cent, ebenso die Bemessungsgrundlage. Eine Einheit im Bezug ist ein Monat
(Eingabe).
-/

-- Modultabelle: § 47 Abs 1, § 48 Abs 1 und 2 HDG 2014 (Geldbuße, Ausgangsverbot) | `geldbusse_ja_im_hoechstrahmen`, `geldbusse_vor_fassung_offen`

namespace AustrianLawLean.HDG.Strafrahmen

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung des § 47 Abs 1 HDG 2014 (BGBl. I Nr. 126/2021): 1. August 2021. -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Die Geldbuße überschreitet 15 vH der Bemessungsgrundlage nicht (§ 47 Abs 1). Beide Größen in Cent; exakt, ohne Rundung. -/
def imHoechstrahmen (bemessungsgrundlage betrag : Nat) : Bool :=
  decide (100 * betrag ≤ 15 * bemessungsgrundlage)

/-- Geldbuße nach § 47 Abs 1 HDG 2014: `ja`, wenn sie im Höchstrahmen liegt; `nein`, wenn nicht (die Bemessungsgrundlage ist
    Eingabe und als richtig vorausgesetzt); `offen` vor dem 1. August 2021 (Entscheidung am Tag der Verkündung oder Unterfertigung). -/
def geldbusseZulaessig (entscheidung : Datum) (bemessungsgrundlage betrag : Nat) : Grundlagen.Wertung.Wertung :=
  if Datum.le geltungsbeginn entscheidung then Grundlagen.Wertung.Wertung.ofBool (imHoechstrahmen bemessungsgrundlage betrag)
  else .offen

/-- Ausgangsverbot nach § 48 Abs 1 HDG 2014: mindestens ein Tag, höchstens vierzehn Tage. -/
def ausgangsverbotTage (tage : Nat) : Grundlagen.Wertung.Wertung :=
  if 1 ≤ tage ∧ tage ≤ 14 then .ja else .nein

/-- Teilweiser Entzug des Ausganges nach § 48 Abs 2 HDG 2014 (nur bei überwiegenden mildernden Umständen): eine bestimmte Anzahl
    ganzer Stunden, höchstens sechs. Lesart: null Stunden ist kein teilweiser Entzug. Ohne mildernde Umstände `offen`. -/
def teilweiserEntzug (mildernd : Grundlagen.Wertung.Wertung) (stunden : Nat) : Grundlagen.Wertung.Wertung :=
  match mildernd with
  | .ja => if 1 ≤ stunden ∧ stunden ≤ 6 then .ja else .nein
  | .nein => .nein
  | .offen => .offen

/-! ## Beispiele -/

/-- Beispiel: Bemessungsgrundlage 1.000 Euro (100.000 Cent), Geldbuße 150 Euro: genau 15 vH. -/
example : geldbusseZulaessig ⟨2022, 1, 10⟩ 100000 15000 = .ja := by decide

/-- Beispiel: Geldbuße 150,01 Euro bei 1.000 Euro: über dem Höchstrahmen. -/
example : geldbusseZulaessig ⟨2022, 1, 10⟩ 100000 15001 = .nein := by decide

/-- Beispiel ohne Rundung: bei einer Bemessungsgrundlage von 1.001 Cent liegt die Grenze bei 150,15 Cent; 150 Cent sind zulässig,
    151 Cent nicht. -/
example : geldbusseZulaessig ⟨2022, 1, 10⟩ 1001 150 = .ja := by decide

example : geldbusseZulaessig ⟨2022, 1, 10⟩ 1001 151 = .nein := by decide

/-- Beispiel vor dem Geltungsbeginn: eine Entscheidung am 31. Juli 2021 antwortet `offen`, auch bei einer zu hohen Geldbuße. -/
example : geldbusseZulaessig ⟨2021, 7, 31⟩ 100000 15001 = .offen := by decide

/-- Beispiel Ausgangsverbot: ein Tag ist zulässig, vierzehn Tage ebenso, fünfzehn Tage nicht, kein Tag nicht. -/
example : ausgangsverbotTage 1 = .ja ∧ ausgangsverbotTage 14 = .ja ∧ ausgangsverbotTage 15 = .nein ∧ ausgangsverbotTage 0 = .nein := by
  decide

/-- Beispiel teilweiser Entzug: sechs Stunden mit mildernden Umständen zulässig, sieben Stunden nicht; ohne mildernde Umstände `offen`. -/
example : teilweiserEntzug .ja 6 = .ja ∧ teilweiserEntzug .ja 7 = .nein ∧ teilweiserEntzug .offen 3 = .offen := by decide

/-! ## Sätze -/

/-- **Satz (nicht-trivial):** Ab dem Geltungsbeginn ist eine Geldbuße, die höchstens 15 vH der Bemessungsgrundlage beträgt, `ja`.
    Die Voraussetzung der Entscheidung in der Fassung wird als Eingabe übergeben. -/
theorem geldbusse_ja_im_hoechstrahmen (e : Datum) (bg betrag : Nat)
    (he : Datum.le geltungsbeginn e = true) (hb : 100 * betrag ≤ 15 * bg) :
    geldbusseZulaessig e bg betrag = .ja := by
  unfold geldbusseZulaessig imHoechstrahmen
  simp [he, hb, Grundlagen.Wertung.Wertung.ofBool]

/-- **Satz:** Vor dem Geltungsbeginn antwortet das Modell nie `ja` oder `nein` für die Geldbuße (die Vorfassung ist nicht gelesen). -/
theorem geldbusse_vor_fassung_offen (e : Datum) (bg betrag : Nat) (he : Datum.le geltungsbeginn e = false) :
    geldbusseZulaessig e bg betrag = .offen := by
  unfold geldbusseZulaessig
  simp [he]

end AustrianLawLean.HDG.Strafrahmen
