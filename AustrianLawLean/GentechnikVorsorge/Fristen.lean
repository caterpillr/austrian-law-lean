import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gentechnik-Vorsorge: gemeinsame Fristen der Landesgesetze (Anzeige, Antrag, Frist zur Geltendmachung)

Keine Rechtsauskunft. Siehe README.

Die Landesgesetze über die Gentechnik-Vorsorge haben denselben Bauplan: Wer GVO ausbringen will, zeigt es drei
Monate vorher an (Kärnten § 4 Abs 1) oder beantragt es drei Monate vorher (Burgenland § 4 Abs 2), und wer einen
Schaden durch rechtswidriges Ausbringen geltend macht, muss das binnen zwei Monaten tun (Kärnten § 12 Abs 3,
Burgenland § 11 Abs 3). Diese Bausteine stehen hier einmal; die Landesmodule `KGtVG.Vorsorge` und
`BgldGtVG.Vorsorge` nutzen sie.

Wortlaut (RIS, geltende Fassungen am 31. Dezember 2026):
* **Kärnten § 4 Abs 1 Satz 2:** „Der Eigentümer der Grundstücke oder sonst Nutzungsberechtigte hat die Anzeige drei
  Monate vor der beabsichtigten Nutzung schriftlich bei der Landesregierung einzubringen.“
* **Burgenland § 4 Abs 2:** „Der Antrag gemäß Abs. 1 ist spätestens drei Monate vor der beabsichtigten Nutzung
  schriftlich einzubringen.“
* **Kärnten § 12 Abs 3** und **Burgenland § 11 Abs 3:** Der Anspruch erlischt, wenn er nicht innerhalb von zwei Monaten,
  nachdem die oder der Berechtigte vom Schaden Kenntnis erhalten hat oder bei gehöriger Sorgfalt hätte erhalten können,
  geltend gemacht wird, sofern sie oder er nicht nachweisen kann, durch ein unvorhergesehenes oder unabwendbares
  Ereignis ohne Verschulden an der rechtzeitigen Geltendmachung gehindert gewesen zu sein.

## Zählweise (Lesart)

Die Gesetze sagen nicht, wie ein Monat zurück oder vor gezählt wird, wenn der Tag im Zielmonat fehlt (31. Mai
minus drei Monate). Das Modell nimmt die Klemmregel von `DatumZurueck.monateZurueck` (letzter Tag des Monats) als
Lesart. Wo die Klemmung greift, antwortet das Modell `offen` für die Tage, an denen die andere Lesart anders ausginge.

Ein rückwärts gerechnetes Ende, das auf einen Samstag, Sonntag oder Feiertag fällt, rückt nicht vor (`Fristfunktion.rueckwaerts`,
vorangehender Werktag, `offen` dazwischen). Ein vorwärts gerechnetes Ende folgt der Regel, die das Modul als Eingabe
nennt (`Regel`; für das Zivilrecht `Regel.zivilrecht`), welche Verschiebung nach § 33 Abs 2 AVG oder § 903 ABGB gilt, entscheidet das Landesmodul als Eingabe.

## Sommer 2020 (COVID-19)

Fristen vor Behörden, die zwischen 22. März und 30. April 2020 liefen, sind nach den COVID-19-Vorschriften gehemmt.
Die Vorschrift ist hier nicht gelesen: Berührt der Zeitraum der Frist diese Zeit, ist ein „nein“ `offen` (Lesart).

## Geltungsbeginn

Die Fassungen der Anzeige- und Antragsfrist, die hier gelesen sind, gelten seit 21. Februar 2018 (Kärnten, § 4,
`LKT40012078`) bzw. seit 25. Oktober 2019 (Burgenland, § 4 Abs 2, `LBG40021498`). Frühere Fassungen (2005, 2014) sind
nicht gelesen. Jede Funktion nimmt den Stichtag der gelesenen Fassung als Eingabe (`stichtag`) und gibt vor ihm `offen`.
-/

namespace AustrianLawLean.GentechnikVorsorge.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristfunktion argKalender)

/-- Vor dem Jahr 2000 rechnen die Funktionen nicht (`offen`): die Tageszählung ist dort nicht geprüft, und die Landesgesetze
    reichen nicht so weit zurück. Die Rückrechnung nutzt `DatumZurueck.monateZurueck` und `Fristfunktion.rueckwaerts`. -/
def jahr2000 : Datum := ⟨2000, 1, 1⟩

/-- Beginn der COVID-19-Hemmung (Lesart, siehe Kopf). -/
def covidBeginn : Datum := ⟨2020, 3, 22⟩

/-- Ende der COVID-19-Hemmung (Lesart, siehe Kopf). -/
def covidEnde : Datum := ⟨2020, 4, 30⟩

/-- Berührt der Zeitraum von `von` bis `bis` die COVID-19-Zeit? Dann ist ein „nein“ nicht sicher (`offen`). -/
def beruehrtCovid (von bis : Datum) : Bool :=
  Datum.le von covidEnde && Datum.le covidBeginn bis

/-- Lage eines Tages zu einer Frist, die am Tag `ende` abläuft und spätestens am Tag `spaet` endet, falls das Ende
    auf einen freien Tag fällt oder geklemmt ist. Vor dem Ende `ja`; bis `spaet` `offen`; danach `nein`. -/
def vorAblauf (tag ende spaet : Datum) : Wertung.Wertung :=
  if Datum.lt tag ende then .ja
  else if Datum.le tag spaet then .offen
  else .nein

/-- Das späteste Ende einer vorwärts gerechneten Frist: das Ende, wie es `Regel` nach einem freien Tag verschiebt, und
    der Tag der Klemmregel (`alt`: gleicher Tag im Zielmonat, überlaufend), je der spätere. -/
def spaetesEnde (regel : Regel) (ende alt : Datum) : Datum :=
  let verschoben := Datum.ofTag (Ende.spaet (regel.ende argKalender (Datum.toTag ende)))
  if Datum.le alt verschoben then verschoben else alt

/-- Anzeige (Kärnten § 4 Abs 1) bzw. Antrag (Burgenland § 4 Abs 2) ist „spätestens drei Monate vor der beabsichtigten
    Nutzung“ einzubringen. Die Frist ist an die Landesregierung oder die Behörde gerichtet, daher rückwärts gerechnet mit
    der Behördenregel (`rueckwaertsBehoerde`: Samstag, Sonntag und Feiertag zählen nicht; das Ende rückt nicht vor).
    Ein Eingang am rechnerischen Ende ist rechtzeitig, ein Eingang am freien Tag davor ist `offen`, danach `nein`.
    Fällt die Rückrechnung in einen kürzeren Monat (31. Mai, Rückrechnung auf den 28. Februar; Lesart), ist ein Eingang
    bis zum überlaufenden Tag `offen`, sonst `nein`. Vor dem Stichtag `offen`. -/
def anzeigeRechtzeitig (stichtag eingang nutzung : Datum) : Wertung.Wertung :=
  if Datum.lt eingang stichtag || Datum.lt eingang jahr2000 || Datum.lt nutzung jahr2000 then .offen
  else
    let ende := AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck nutzung 3
    let alt := Datum.ofTag (Datum.toTag ende + (nutzung.tag - ende.tag))
    let geklemmt := decide (ende.tag < nutzung.tag)
    let frist := (Fristfunktion.rueckwaertsBehoerde).ende argKalender (Datum.toTag ende)
    let r := frist.rechtzeitig (Datum.toTag eingang)
    let r' : Wertung.Wertung := if r = .nein && beruehrtCovid ende eingang then .offen else r
    if geklemmt && Datum.le eingang alt then (if r' = .ja then .ja else .offen) else r'

/-- Frist zur Geltendmachung (Kärnten § 12 Abs 3, Burgenland § 11 Abs 3): Der Anspruch ist rechtzeitig, wenn er binnen
    zwei Monaten nach der ersten Kenntnis (`kenntnis`, auch das Kennenmüssen) bei der Behörde einlangt. Das Ende rechnet
    `regel` (die Verschiebung ist eine Eingabe); ein Ende in der COVID-19-Zeit oder bis sieben Tage danach ist bei „nein“
    `offen`. Ein nachgewiesenes unvorhergesehenes oder unabwendbares Ereignis (`hinderung` ja) hält den Anspruch aufrecht.
    Vor dem Stichtag `offen`. -/
def entschaedigungRechtzeitig (stichtag : Datum) (regel : Regel) (kenntnis geltend : Datum)
    (hinderung : Wertung.Wertung) : Wertung.Wertung :=
  if Datum.lt kenntnis stichtag || Datum.lt kenntnis jahr2000 || Datum.lt geltend jahr2000 then .offen
  else
    let ende := Datum.plusMonate kenntnis 2
    let alt := Datum.ofTag (Datum.toTag ende + (kenntnis.tag - ende.tag))
    let geklemmt := decide (ende.tag < kenntnis.tag)
    let r := (regel.ende argKalender (Datum.toTag ende)).rechtzeitig (Datum.toTag geltend)
    let r' : Wertung.Wertung := if r = .nein && beruehrtCovid kenntnis (Datum.plusTage ende 7) then .offen else r
    let zeit : Wertung.Wertung :=
      if geklemmt && Datum.le geltend alt then (if r' = .ja then .ja else .offen) else r'
    match hinderung with
    | .ja => .ja
    | .offen => if zeit = .ja then .ja else .offen
    | .nein => zeit

/-! ## Beispiele und Grenzfälle -/

/-- Drei Monate vor dem 2. Juni 2026 ist der 2. März (ein Montag): am 2. März eingebracht rechtzeitig, am 3. März zu spät. -/
example : anzeigeRechtzeitig ⟨2025, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja := by decide
example : anzeigeRechtzeitig ⟨2025, 1, 1⟩ ⟨2026, 3, 3⟩ ⟨2026, 6, 2⟩ = .nein := by decide
/-- Vor dem Stichtag nicht beantwortet. -/
example : anzeigeRechtzeitig ⟨2018, 2, 21⟩ ⟨2017, 12, 1⟩ ⟨2018, 3, 1⟩ = .offen := by decide
/-- Ende auf einem Sonntag (1. März 2026): am Sonntag selbst offen, am Montag danach nein, weil die Frist nicht vorrückt. -/
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = .offen := by decide
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ = .nein := by decide
/-- Klemmfall: drei Monate vor dem 31. Mai ist der 28. Februar 2026 (ein Samstag, freier Tag der Behörde). Am 27. Februar ja. -/
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ ⟨2026, 5, 31⟩ = .ja := by decide
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 28⟩ ⟨2026, 5, 31⟩ = .offen := by decide
/-- Klemmung nur bis zum überlaufenden Tag offen: am 30. Mai eingebracht ist es verspätet. -/
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 5, 30⟩ ⟨2026, 5, 31⟩ = .nein := by decide
example : anzeigeRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .offen := by decide
/-- COVID-19-Zeit: Ende am 1. April 2020, Eingang am 2. April 2020 ist nicht sicher „nein“. -/
example : anzeigeRechtzeitig ⟨2020, 1, 1⟩ ⟨2020, 4, 2⟩ ⟨2020, 7, 1⟩ = .offen := by decide

/-- Frist zur Geltendmachung: Kenntnis am 10. Jänner 2026, Ende am 10. März 2026 (ein Dienstag). -/
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 9⟩ .nein = .ja := by decide
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩ .nein = .ja := by decide
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 11⟩ .nein = .nein := by decide
/-- Derselbe Tag nach Ablauf, aber mit einem nachgewiesenen unabwendbaren Ereignis: der Anspruch bleibt. -/
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 11⟩ .ja = .ja := by decide
/-- Feiertag und COVID-19-Zeit: Kenntnis am 1. März 2020, das Ende fällt auf den 1. Mai (Feiertag), also auf Montag, den
    4. Mai. Am 4. Mai rechtzeitig; am 5. Mai nicht mehr sicher (die Hemmung berührt den Zeitraum). -/
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2020, 3, 1⟩ ⟨2020, 5, 4⟩ .nein = .ja := by decide
example : entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2020, 3, 1⟩ ⟨2020, 5, 5⟩ .nein = .offen := by decide

end AustrianLawLean.GentechnikVorsorge.Fristen
