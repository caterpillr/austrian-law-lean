import AustrianLawLean.TirGVBG.Vorrueckung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Erfahrungsanstieg im Entlohnungsschema Gesundheit und Sozialbetreuung (§§ 122 bis 125)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
18. Dezember 2026. Fassung: § 122 `LTI40053717` (seit 1. Jänner 2026), § 123 `LTI40041625` (seit 1. Jänner 2020), § 124 `LTI40053091`, § 125 `LTI40041627`, § 159 `LTI40053729`. Frühere Fassung (nur zum Vergleich gelesen): § 122 `LTI40050811` (bis Ende 2025), deren
Abs 4 ein „ununterbrochen“ gedauertes Dienstverhältnis verlangte.

Der 3. Unterabschnitt des 8. Abschnitts gilt für Gesundheits- und Sozialbetreuungsberufe an Krankenanstalten und in
Altenwohn- und Pflegeheimen (`TirGVBG.Vorrueckung.achterAbschnitt`, §§ 115 und 121). Für alle anderen gelten die §§ 43 bis
45 (`TirGVBG.Vorrueckung`).

**§ 122 G-VBG:** Abs 2 „Das Entlohnungsschema Gesundheit und Sozialbetreuung umfasst 19 Entlohnungsklassen. Die
Entlohnungsklasse 1 reicht bis zu einem Stellenwert von 24,0 Punkten. Jede weitere Entlohnungsklasse umfasst in Bezug auf
den Stellenwert eine Spanne von jeweils drei weiteren Punkten.“ Abs 4 „Hat das Dienstverhältnis mindestens zehn Jahre
gedauert, so ist dem Vertragsbediensteten, ausgehend von seiner Einstufung, mit Wirksamkeit des nächstfolgenden
Monatsersten eine Aufzahlung auf die jeweils geltende gleiche Entlohnungsstufe der nächsthöheren Entlohnungsklasse zu
gewähren.“ Und: „gebührt diese Aufzahlung in der Höhe des Differenzbetrages zwischen der jeweils geltenden
Entlohnungsstufe und der jeweils geltenden gleichen Entlohnungsstufe der nächst niedrigeren Entlohnungsklasse.“

**§ 123 G-VBG:** Abs 1 „bis zum Ablauf des 14. Jahres nach jeweils zwei Jahren“, „bis zum Ablauf des 26. Jahres nach
jeweils weiteren drei Jahren“, „mit dem Ablauf des 30. Jahres“ und „mit dem Ablauf des 35. Jahres letztmals“. „In jeder
Entlohnungsklasse ist ein Erfahrungsanstieg über weitere 13 Entlohnungsstufen möglich.“ Abs 3 „Die Vorrückung findet an
jenem 1. Jänner oder 1. Juli (Vorrückungstermin) statt, der auf die Vollendung des im Abs. 1 jeweils genannten Zeitraumes
folgt.“

**§ 124 G-VBG:** Abs 5 „nicht innerhalb von drei Monaten nach dem Tag der im Abs. 4 genannten Belehrung mit“,
„spätestens bis zum Ablauf eines Jahres nach dem Tag der Belehrung zu erbringen.“

**§ 125 G-VBG:** lit a „bis zum Ausmaß der gesetzlichen Leistungspflicht“, lit c „die Zeit, in der der
Vertragsbedienstete ein Kind (Wahl-, Pflege- oder Stiefkind) innerhalb seiner ersten beiden Lebensjahre tatsächlich und
überwiegend erzogen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 29. Dezember 2026 in den Rechtssätzen der Justiz zur Norm ‚G-VBG Tir 2012‘ für §§ 122 und 123 (§ 122 auch beim
Landesverwaltungsgericht): keine Treffer. §§ 124 und 125 nicht eigens abgefragt.

## Geltungsbeginn

Das Entlohnungsschema gilt für Dienstverhältnisse, die nach dem 31. Dezember 2019 begründet wurden, und für Übergeführte
(§ 115 lit b, §§ 158 und 159); eine Optionserklärung wirkte nach § 158 Abs 5 frühestens mit 1. Jänner 2020. `stufeAm`
und `fristenGewahrt` geben für Tage davor `none`; `stichtag`, `terminStufe` und `dienstzeitAb` rechnen nur Daten. § 122 Abs 4 verlangt erst seit 1. Jänner 2026 nicht mehr, dass das Dienstverhältnis
ununterbrochen gedauert hat; `aufzahlungAb` rechnet deshalb nur Aufzahlungen ab 2026. Die Fristen des § 124 Abs 5 sind
Fristen aus dem Dienstvertrag, keine vor Behörden oder Gerichten; die COVID-19-Sonderregeln für 2020 sind nicht
anzuwenden.

## Befunde

* **Die Stufenfolge endet genau bei 14 Stufen (`dreizehn_vorrueckungen`):** Sieben Schritte zu zwei Jahren, vier zu drei
  Jahren und die beiden letzten nach 30 und 35 Jahren ergeben die 13 weiteren Stufen, die Abs 1 letzter Satz nennt.
* **Die Aufzahlung nach zehn Jahren rechnet Vordienstzeiten mit (`aufzahlung_ab_vordienst`):** Wer mit acht angerechneten
  Jahren anfängt, erhält sie nach gut zwei Jahren im Dienst.

## Nicht modelliert

* Die Beträge des Entlohnungsschemas (Anlage 6): Entgelte sind Eingaben in Cent.
* @nicht-modelliert 20000488/p122/abs1: Einstufung als Begriff; die Klasse ist Eingabe, die Stufe rechnet `stufeAm`.
* @nicht-modelliert 20000488/p122/abs2: Aufbau des Schemas und Punktespannen der Klassen.
* @nicht-modelliert 20000488/p122/abs3: Beginn mit Stufe 1; in `stufeAm` enthalten.
* @nicht-modelliert 20000488/p122/abs4/satz4: Bei einer Verwendungsänderung ist die Aufzahlung „entsprechend anzupassen“: Sie
  wird mit der neuen Klasse neu gerechnet (`aufzahlungCent`).
* Nach § 159 Übergeführte: Für sie gilt statt § 122 Abs 4 und § 123 Abs 2 der bisherige Vorrückungsstichtag (§ 159
  Abs 2); `stichtag` und `aufzahlungAb` sind für sie nicht gedacht.
* @nicht-modelliert 20000488/p122/abs5: Für Wechsel nach § 45a zählen die nach § 44 berücksichtigten Zeiten: Sie sind in
  die Eingabe `vordienstMonate` von `aufzahlungAb` einzurechnen.
* @nicht-modelliert 20000488/p124/abs1: Ob eine Zeit zweckdienliche und bedeutsame Berufserfahrung darstellt, ist eine
  Wertung; die anrechenbaren Monate sind Eingabe.
* @nicht-modelliert 20000488/p124/abs2: Höhere Einstufung „kann“, ohne Höchstzahl der Stufen.
* @nicht-modelliert 20000488/p124/abs3: Verbot der doppelten Berücksichtigung: Die Eingaben sind bereinigt.
* @nicht-modelliert 20000488/p124/abs4: Belehrung und Mitteilung; der Tag der Belehrung ist Eingabe.
* Welche Karenzurlaubszeiten nach § 86 Abs 2 bis 5 zählen: Eingaben sind nur die nicht zählenden Monate, `nichtWirksam` für die
  Vorrückung (wie in `TirGVBG.Vorrueckung`) und `nichtZaehlend` für die zehn Jahre des § 122 Abs 4.
-/

-- Modultabelle: §§ 122 bis 125 G-VBG 2012 Tirol: Erfahrungsanstieg und Aufzahlung im Entlohnungsschema Gesundheit und Sozialbetreuung | `dreizehn_vorrueckungen`, `stichtag_vor_und_nach_anstellung`

namespace AustrianLawLean.TirGVBG.Erfahrungsanstieg

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TirGVBG.Vorrueckung (termin wirksamerStichtag vorrueckungsstichtag)

/-! ## Vorrückung (§ 123) -/

/-- § 123 Abs 1: die Jahre ab dem Vorrückungsstichtag, nach deren Ablauf die Stufe `stufe` (1 bis 14) erreicht ist: alle
    zwei Jahre bis zum 14. Jahr (Stufen 2 bis 8), dann alle drei Jahre bis zum 26. Jahr (9 bis 12), dann nach 30 und 35
    Jahren (13 und 14). Die Zuordnung der Schritte zu Stufennummern ist eine **Lesart** (Beginn mit Stufe 1, § 122 Abs 3).
    @key 20000488/p123/abs1 -/
def jahreBis (stufe : Nat) : Nat :=
  if stufe ≤ 8 then 2 * (stufe - 1)
  else if stufe ≤ 12 then 14 + 3 * (stufe - 8)
  else if stufe == 13 then 30
  else 35

/-- § 123 Abs 3: der Vorrückungstermin in die Stufe `stufe`. Die Regel über den 31. März und den 30. September hat denselben
    Wortlaut wie in § 43 Abs 2 (`TirGVBG.Vorrueckung.termin`).
    @key 20000488/p123/abs3/satz1
    @key 20000488/p123/abs3/satz2 -/
def terminStufe (stichtag : Datum) (stufe : Nat) : Datum := termin (stichtag.plusJahre (jahreBis stufe))

/-- § 123: die am Tag `tag` erreichte Entlohnungsstufe (1 bis 14). `nichtWirksam` sind die Monate Karenzurlaub, die nach
    § 86 nicht zählen und den Stichtag verschieben (**Lesart**). Vor 2020 gab es das Schema nicht: `none`.
    @key 20000488/p123/abs2/satz1 -/
def stufeAm (nichtWirksam : Nat) (stichtag tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2020, 1, 1⟩ then none
  else some (1 + ((List.range' 2 13).filter fun k =>
    Datum.le (terminStufe (wirksamerStichtag stichtag nichtWirksam) k) tag).length)

/-! ## Vorrückungsstichtag (§ 123 Abs 2, § 125) -/

/-- § 123 Abs 2: der Vorrückungsstichtag. Zum Tag der Anstellung wird die für die Modellstelle geforderte Erfahrungszeit
    `erfahrung` (Monate) hinzugerechnet und die berücksichtigten Zeiten `angerechnet` (Monate) werden abgezogen; übersteigen
    diese die Erfahrungszeit, liegt der Stichtag vor der Anstellung. Teile von Monaten sind nicht gerechnet. Ein Monatsende,
    das es im Zielmonat nicht gibt, fällt auf den Monatsletzten (**Lesart**). Nicht für nach § 159 Übergeführte und nach § 45a
    Gewechselte: Für sie gilt der bisherige Vorrückungsstichtag.
    @key 20000488/p123/abs2/satz2 -/
def stichtag (anstellung : Datum) (erfahrung angerechnet : Nat) : Option Datum :=
  if angerechnet ≤ erfahrung then some (anstellung.plusMonate (erfahrung - angerechnet))
  else vorrueckungsstichtag anstellung (2 * (angerechnet - erfahrung))

/-- § 125: die bei der Einstufung „jedenfalls“ zu berücksichtigenden Monate: Präsenz- oder Zivildienst bis zum Ausmaß der
    gesetzlichen Leistungspflicht, Entwicklungshilfe, soweit sie davon befreit hat, und Zeiten der Kindererziehung innerhalb
    der ersten beiden Lebensjahre (`erziehung`: je Kind ein Eintrag, höchstens 24 Monate je Kind). Dass sich die Zeiten nicht überschneiden
    (§ 124 Abs 3), ist vorausgesetzt.
    @key 20000488/p125/t1
    @key 20000488/p125/lita
    @key 20000488/p125/litb
    @key 20000488/p125/litc -/
def sonstigeMonate (dienst pflicht entwicklungshilfe befreit : Nat) (erziehung : List Nat) : Nat :=
  min dienst pflicht + min entwicklungshilfe befreit + (erziehung.map fun m => min m 24).sum

/-- § 124 Abs 5: ob die Fristen für eine Vordienstzeit oder sonstige Zeit gewahrt sind: Mitteilung binnen drei Monaten und
    Nachweis bis zum Ablauf eines Jahres nach dem Tag der Belehrung. `ja` heißt nur: die Fristen sind gewahrt. Ein Fristende
    an einem freien Tag verschiebt sich nach der Regel des Zivilrechts (**Lesart**). Belehrungen vor 2020: `none`.
    @key 20000488/p124/abs5/satz1
    @key 20000488/p124/abs5/satz2
    @key 20000488/p124/abs5/satz3 -/
def fristenGewahrt (belehrung mitteilung nachweis : Datum) : Option Wertung :=
  if Datum.lt belehrung ⟨2020, 1, 1⟩ then none else
  let m := Regel.zivilrecht.ende argKalender (belehrung.plusMonate 3).toTag
  let n := Regel.zivilrecht.ende argKalender (belehrung.plusJahre 1).toTag
  some (Wertung.und (m.rechtzeitig mitteilung.toTag) (n.rechtzeitig nachweis.toTag))

/-! ## Aufzahlung nach zehn Jahren (§ 122 Abs 4) -/

/-- § 122 Abs 4 Satz 2: der Tag, ab dem die Dienstzeit von zehn Jahren zählt: die Anstellung, vorverlegt um die nach den
    §§ 124 und 125 berücksichtigten Monate. -/
def dienstzeitAb (anstellung : Datum) (vordienstMonate : Nat) : Option Datum :=
  vorrueckungsstichtag anstellung (2 * vordienstMonate)

/-- Der Monatserste nach Vollendung des Zeitraums, dessen letzter Tag der Vortag von `jahrestag` ist: fällt der Jahrestag auf
    einen Ersten, ist es dieser Tag selbst, sonst der Erste des folgenden Monats (**Lesart** zur Zählung). -/
def naechsterMonatserste (jahrestag : Datum) : Datum :=
  if jahrestag.tag == 1 then jahrestag
  else
    let n := jahrestag.plusMonate 1
    ⟨n.jahr, n.monat, 1⟩

/-- Der spätere der beiden Tage. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- § 122 Abs 4 Satz 1 und 2: ab wann die Aufzahlung gebührt. Liegt dieser Tag vor 2026, ist er nicht gerechnet (`none`):
    Davor verlangte Abs 4 ein ununterbrochenes Dienstverhältnis (`LTI40050811`), und vor 2020 gab es das Schema nicht.
    Sind die zehn Jahre schon mit den angerechneten Zeiten voll, gebührt sie nicht vor der Anstellung, sondern ab dem
    nächsten Monatsersten (bei Anstellung an einem Ersten: sofort; **Lesart**). Für nach § 159 Übergeführte nicht gedacht.
    `nichtZaehlend` sind die vor Vollendung der zehn Jahre liegenden Monate Karenzurlaub, die für von der Dauer des Dienstverhältnisses abhängende Rechte nicht zählen
    (§ 86 Abs 1, `LTI40045380`: „Die Zeit eines Karenzurlaubes ist, soweit im Folgenden nichts anderes bestimmt wird, für Rechte, die von der Dauer
    des Dienstverhältnisses abhängen, nicht zu berücksichtigen.“; Abs 2 bis 5 nehmen Zeiten aus). Sie schieben den Jahrestag
    hinaus. Es ist eine eigene Zahl, nicht die Eingabe `nichtWirksam` von `stufeAm`.
    @key 20000488/p122/abs4/satz1
    @key 20000488/p122/abs4/satz2 -/
def aufzahlungAb (anstellung : Datum) (vordienstMonate nichtZaehlend : Nat) : Option Datum :=
  (dienstzeitAb anstellung vordienstMonate).bind fun beginn =>
    let t := spaeter (naechsterMonatserste ((beginn.plusJahre 10).plusMonate nichtZaehlend)) (naechsterMonatserste anstellung)
    if Datum.lt t ⟨2026, 1, 1⟩ then none else some t

/-- § 122 Abs 4 Satz 1 und 3: die Höhe der Aufzahlung in Cent. `naechste` ist das Entgelt der gleichen Stufe in der
    nächsthöheren Klasse; ist die Klasse die höchste des Einreihungsplans, gibt es keine (`none`), und es zählt der Abstand
    zur nächstniedrigeren (`darunter`). Die Entgelte nennt Anlage 6.
    @key 20000488/p122/abs4/satz3 -/
def aufzahlungCent (eigen : Nat) (naechste : Option Nat) (darunter : Nat) : Nat :=
  match naechste with
  | some n => n - eigen
  | none => eigen - darunter

/-! ## Sätze -/

/-- § 123 Abs 1: Von Stufe 1 aus sind es 13 weitere Stufen, die letzte nach 35 Jahren. -/
theorem dreizehn_vorrueckungen :
    (List.range' 2 13).map jahreBis = [2, 4, 6, 8, 10, 12, 14, 17, 20, 23, 26, 30, 35] := by decide

/-- § 123 Abs 1 lit a: Bis zur Stufe 8 braucht jeder Schritt zwei Jahre. -/
theorem zwei_jahre_je_stufe (k : Nat) (h1 : 1 ≤ k) (h2 : k ≤ 7) : jahreBis (k + 1) = jahreBis k + 2 := by
  have a : k + 1 ≤ 8 := by omega
  have b : k ≤ 8 := by omega
  simp [jahreBis, a, b]
  omega

/-- § 123 Abs 1 lit b: Von der Stufe 8 bis zur Stufe 12 braucht jeder Schritt drei Jahre. -/
theorem drei_jahre_je_stufe (k : Nat) (h1 : 8 ≤ k) (h2 : k ≤ 11) : jahreBis (k + 1) = jahreBis k + 3 := by
  have : k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> decide

example : jahreBis 3 = jahreBis 2 + 2 := zwei_jahre_je_stufe 2 (by decide) (by decide)
example : jahreBis 10 = jahreBis 9 + 3 := drei_jahre_je_stufe 9 (by decide) (by decide)

/-- § 123: Die Stufe liegt immer zwischen 1 und 14. -/
theorem erfahrungsstufe_grenzen (n : Nat) (s t : Datum) (k : Nat) (h : stufeAm n s t = some k) : 1 ≤ k ∧ k ≤ 14 := by
  unfold stufeAm at h
  split at h
  · cases h
  · have := List.length_filter_le (fun k => Datum.le (terminStufe (wirksamerStichtag s n) k) t) (List.range' 2 13)
    simp at this
    injection h with h
    omega

/-- § 123 Abs 2 an Beispielen: ohne berücksichtigte Zeiten liegt der Stichtag um die Erfahrungszeit nach der Anstellung,
    bei gleich viel auf ihr, bei mehr davor. -/
theorem stichtag_vor_und_nach_anstellung :
    stichtag ⟨2026, 3, 15⟩ 24 0 = some ⟨2028, 3, 15⟩ ∧ stichtag ⟨2026, 3, 15⟩ 24 24 = some ⟨2026, 3, 15⟩ ∧
      stichtag ⟨2026, 3, 15⟩ 24 30 = some ⟨2025, 9, 15⟩ := by decide +kernel

/-- § 123 Abs 2 und 3: Anstellung am 1. März 2026 ohne Vordienstzeiten bei 24 Monaten Erfahrungszeit: Stichtag 1. März
    2028, die Stufe 2 schon ab 1. Jänner 2030 (die zwei Jahre enden vor dem 31. März, Abs 3 Satz 2). -/
theorem stufe_zwei_beispiel :
    stichtag ⟨2026, 3, 1⟩ 24 0 = some ⟨2028, 3, 1⟩ ∧ terminStufe ⟨2028, 3, 1⟩ 2 = ⟨2030, 1, 1⟩ := by decide +kernel

/-- § 123 Abs 3: Stichtag 1. April 2028 wirkt erst am 1. Juli, 31. März schon am 1. Jänner (wie § 43 Abs 2). -/
theorem termin_grenze_maerz :
    terminStufe ⟨2028, 3, 31⟩ 2 = ⟨2030, 1, 1⟩ ∧ terminStufe ⟨2028, 4, 1⟩ 2 = ⟨2030, 7, 1⟩ := by decide +kernel

/-- § 123: Die Stufe 2 gilt ab dem Vorrückungstermin, am Tag davor noch die Stufe 1; vor 2020 nichts. -/
theorem stufe_am_termin :
    stufeAm 0 ⟨2028, 3, 31⟩ ⟨2029, 12, 31⟩ = some 1 ∧ stufeAm 0 ⟨2028, 3, 31⟩ ⟨2030, 1, 1⟩ = some 2 ∧
      stufeAm 0 ⟨2018, 1, 1⟩ ⟨2019, 12, 31⟩ = none := by decide +kernel

/-- § 122 Abs 4: Mit acht angerechneten Jahren gebührt die Aufzahlung nach gut zwei Jahren. -/
theorem aufzahlung_ab_vordienst :
    aufzahlungAb ⟨2026, 3, 15⟩ 96 0 = some ⟨2028, 4, 1⟩ ∧ aufzahlungAb ⟨2026, 3, 1⟩ 96 0 = some ⟨2028, 3, 1⟩ := by
  decide +kernel

/-- § 122 Abs 4: Mit zwölf oder zwanzig angerechneten Jahren nicht vor der Anstellung. -/
theorem aufzahlung_nicht_vor_anstellung :
    aufzahlungAb ⟨2026, 3, 15⟩ 144 0 = some ⟨2026, 4, 1⟩ ∧ aufzahlungAb ⟨2040, 1, 1⟩ 240 0 = some ⟨2040, 1, 1⟩ ∧
      aufzahlungAb ⟨2026, 3, 1⟩ 120 0 = some ⟨2026, 3, 1⟩ := by decide +kernel

/-- § 122 Abs 4: die Grenze der Fassung. Zehn Jahre mit Beginn am 1. Jänner 2016 führen auf den 1. Jänner 2026 (gerechnet),
    mit Beginn am 1. Dezember 2015 auf den 1. Dezember 2025 (nicht gerechnet). -/
theorem aufzahlung_vor_2026 :
    aufzahlungAb ⟨2016, 1, 1⟩ 0 0 = some ⟨2026, 1, 1⟩ ∧ aufzahlungAb ⟨2015, 12, 1⟩ 0 0 = none := by decide +kernel

/-- § 86 Abs 1: Zwölf nicht zählende Monate Karenzurlaub schieben die Aufzahlung um ein Jahr hinaus. -/
theorem aufzahlung_karenz_schiebt_hinaus :
    aufzahlungAb ⟨2026, 3, 15⟩ 96 0 = some ⟨2028, 4, 1⟩ ∧ aufzahlungAb ⟨2026, 3, 15⟩ 96 12 = some ⟨2029, 4, 1⟩ := by
  decide +kernel

/-- § 122 Abs 4 Satz 3: In der höchsten Klasse zählt der Abstand nach unten, sonst der nach oben. -/
theorem aufzahlung_hoechste_klasse :
    aufzahlungCent 300000 (some 320000) 280000 = 20000 ∧ aufzahlungCent 300000 none 285000 = 15000 := by decide

/-- § 125: Der Präsenzdienst zählt nur bis zur gesetzlichen Pflicht, die Erziehung höchstens 24 Monate. -/
theorem sonstige_grenzen : sonstigeMonate 12 6 0 0 [40] = 30 ∧ sonstigeMonate 6 6 0 0 [] = 6 ∧
    sonstigeMonate 0 0 0 0 [30, 24] = 48 := by decide

/-- § 124 Abs 5: Mitteilung am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem fristen_grenze :
    fristenGewahrt ⟨2026, 1, 14⟩ ⟨2026, 4, 14⟩ ⟨2027, 1, 14⟩ = some Wertung.ja ∧
      fristenGewahrt ⟨2026, 1, 14⟩ ⟨2026, 4, 15⟩ ⟨2027, 1, 14⟩ = some Wertung.nein ∧
      fristenGewahrt ⟨2026, 1, 14⟩ ⟨2026, 4, 14⟩ ⟨2027, 1, 15⟩ = some Wertung.nein := by decide +kernel

end AustrianLawLean.TirGVBG.Erfahrungsanstieg
