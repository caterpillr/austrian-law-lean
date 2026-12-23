import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.FinStrG.Selbstanzeige
import AustrianLawLean.FinStrG.Strafrahmen
import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.FinStrG.Verband
import AustrianLawLean.FinStrG.Verjaehrung
import AustrianLawLean.FinStrG.Zustaendigkeit
import AustrianLawLean.VbVG.Verantwortlichkeit

/-!
# Fall 5.10: Die Betriebsprüfung ist angekündigt

## Sachverhalt

Karl ist Geschäftsführer der Karl Bau GmbH. In der Körperschaftsteuererklärung 2023 hat er Erlöse nicht
erklärt; die Körperschaftsteuer wurde um 60 000 Euro zu niedrig festgesetzt. In der Umsatzsteuererklärung
2024 hat er Vorsteuern von 100 000 Euro angesetzt, die nicht zustehen; dabei hielt er es für möglich, dass
sie nicht zustehen, und fand sich damit ab (bedingter Vorsatz). Dieselben Vorsteuern stehen schon in den
Umsatzsteuervoranmeldungen 2024; auch dort hielt er die Unrichtigkeit nur für möglich, nicht für gewiss.
Weitere 20 000 Euro Vorsteuer hat er aus einer Rechnung gezogen, ohne sie zu prüfen: leicht fahrlässig. Beide
Verkürzungen fallen in die Zuständigkeit derselben Finanzstrafbehörde; über sie wurde noch nicht entschieden.

Am Dienstag, 1. Dezember 2026, kündigt das Finanzamt eine Außenprüfung der GmbH an; sie beginnt am Montag, 14.
Dezember 2026. Karl möchte sich selbst anzeigen. Was wäre er der Behörde schuldig? Wer würde ihn bestrafen, und
was drohte ihm und der GmbH? Wie ändert sich das, wenn er erst am 15. Dezember (nach Prüfungsbeginn) anzeigt,
oder wenn ihn das Finanzamt schon am 3. Dezember als Verdächtigen vernommen hat? Dazu: Auch die
Körperschaftsteuer 2019 hat er nicht richtig erklärt (Bescheid am 30. Juni 2020): kann man ihn dafür heute noch
bestrafen? Und die Umsatzsteuervorauszahlung für Oktober 2026 hat die GmbH am 23. November statt am 15.
November überwiesen.

## Was der Fall zeigt

Ein Sachverhalt berührt sechs Module: Tatbestand (FinStrG §§ 8, 13, 33, 34, 49), Zuständigkeit (§ 53, § 58 Abs 2),
Strafrahmen (§§ 15, 16, 23, 33 Abs 5), Selbstanzeige (§ 29), Verjährung (§ 31) und Verband (§ 28a, §§ 2, 3 VbVG).

* **Tatbestand:** Die Körperschaftsteuerverkürzung und die Umsatzsteuererklärung 2024 sind vollendete
  Abgabenhinterziehung nach § 33 Abs 1 (bedingter Vorsatz genügt); die Voranmeldungen allein wären keine
  Hinterziehung nach § 33 Abs 2 lit a (er hielt die Unrichtigkeit nur für möglich, nicht für gewiss), und die
  leicht fahrlässigen 20 000 Euro sind weder Hinterziehung noch grob fahrlässige Verkürzung
  (`karl_tatbestand`).
* **Zuständigkeit:** Einzeln liegen 60 000 und 100 000 Euro unter 150 000 Euro: Spruchsenat wegen des
  Wertbetrags über 33 000 Euro. Zusammengerechnet (160 000 Euro, dieselbe Finanzstrafbehörde, noch nicht
  rechtskräftig entschieden) ist das Gericht zuständig; die leicht fahrlässigen 20 000 Euro zählen nicht mit, und
  ohne die Umsatzsteuer bliebe die Körperschaftsteuer bei der Behörde (`karl_zustaendigkeit`).
* **Strafrahmen:** Der strafbestimmende Wertbetrag zählt nur die vorsätzlichen Posten (160 000 Euro, nicht
  180 000). Höchstmaß der Geldstrafe 320 000 Euro, beim Gericht mindestens 32 000 Euro; eine Freiheitsstrafe
  (bis zu vier Jahre neben der Geldstrafe) nur beim Gericht und nur, wenn es ihrer bedarf. Beim Spruchsenat wegen
  des Wertbetrags höchstens drei Monate, auf Antrag oder bei der Behörde ohne Spruchsenat keine
  (`karl_strafrahmen`).
* **Selbstanzeige:** Mit Anzeige am Montag, 7. Dezember 2026, vor Prüfungsbeginn, mit Offenlegung ohne Verzug und
  Zahlung binnen eines Monats ist er straffrei; weil die Prüfung angemeldet ist und er vorsätzlich handelte,
  braucht es zusätzlich die Abgabenerhöhung: 20 % der Summe der Mehrbeträge von 160 000 Euro, also 32 000 Euro
  (über 100 000 Euro, nicht über 250 000 Euro). Zahlt er sie nicht, tritt keine Straffreiheit ein. Die
  Monatsfrist läuft für die selbst zu berechnende Umsatzsteuer bis 7. Jänner 2027 (`karl_selbstanzeige`).
* **Zu spät:** Nach Beginn der Prüfung (15. Dezember) ist die Selbstanzeige bei Vorsatz nicht mehr straffrei
  (§ 29 Abs 3 lit c); nach der Vernehmung am 3. Dezember auch nicht, weil eine Verfolgungshandlung vorher
  gesetzt wurde (lit a; `karl_zu_spaet`).
* **Verjährung:** Die Strafbarkeit der Körperschaftsteuer 2019 ist seit 30. Juni 2025 verjährt (fünf Jahre ab
  Bescheid); das Finanzamt kann die hinterzogene Abgabe bei zehnjähriger Verjährungsfrist aber noch festsetzen
  (`karl_verjaehrung`).
* **Verband:** Die GmbH ist als Verband für die Tat des Geschäftsführers zu ihren Gunsten verantwortlich; die
  Verbandsgeldbuße beträgt vor dem Gericht höchstens das 1,5-fache der angedrohten Geldstrafe (480 000 Euro, wenn
  die Freiheitsstrafe nach § 15 Abs 2 geboten wäre), vor der Behörde das 1-fache. Eine Mitarbeitertat ohne
  Organisationsmangel führt nicht zur Verantwortlichkeit (`karl_verband`).
* **Verspätete Zahlung:** Acht Tage nach Fälligkeit ist (bei Vorsatz und ohne Bekanntgabe der Höhe) eine
  Finanzordnungswidrigkeit nach § 49 Abs 1 lit a; am fünften Tag nicht (`karl_voranmeldung_zahlung`).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FinStrG § 8
(`NOR40173948`), § 13 (`NOR12043044`), § 14 (`NOR40273557`), § 15 (`NOR40123208`), § 16 (`NOR40093319`), § 21
(`NOR40123210`), § 23 (`NOR40216012`), § 28a (`NOR40123215`), § 29 (`NOR40218770`), § 31 (`NOR40264216`), § 33
(`NOR40273559`), § 34 (`NOR40273560`), § 39 (`NOR40216016`), § 49 (`NOR40123233`), § 51 (`NOR40173953`), § 53
(`NOR40273562`), § 58 (`NOR40218773`); BAO § 207 (`NOR40161286`); VbVG §§ 1 bis 3 (siehe
`VbVG/Verantwortlichkeit.lean`).

## Nicht modelliert

* Ob eine Pflicht verletzt wurde, die Beweiswürdigung (Vorsatz und Fahrlässigkeit sind Eingaben), die Höhe der
  Körperschaft- und Umsatzsteuer, Strafbemessung im Rahmen (Erschwerungs- und Milderungsgründe), die bedingte
  Nachsicht und die Ersatzfreiheitsstrafe.
* Die Aufteilung der Selbstanzeige auf mehrere Abgaben und Jahre, die Frage, ob mehrere Selbstanzeigen zu
  verschiedenen Prüfungen zusammenzurechnen sind, die Wirkung der Selbstanzeige für die GmbH (§ 29 Abs 5: nur für
  die genannten Personen), die Verjährung und Entstehung der Abgabenerhöhung (VwGH Ro 2022/16/0020).
* Für 2019: Verfolgungshandlungen und Verfahren, die die Verjährung hemmen (§ 31 Abs 4); im Beispiel sind es
  keine. Der Fall rechnet auch nicht, ob die Körperschaftsteuer 2019 noch festgesetzt werden darf (nur die
  Verjährungsfrist der Abgabe).
* Konkurrenz von Hinterziehung nach Abs 1 und Abs 2 lit a derselben Umsatzsteuer (OGH RS0086719: Abs 1
  konsumiert Abs 2 lit a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.10: Die Betriebsprüfung ist angekündigt (FinStrG §§ 8, 29, 31, 33, 49, 53, 28a) | `karl_tatbestand`, `karl_zustaendigkeit`, `karl_selbstanzeige`, `karl_verband`

namespace AustrianLawLean.Faelle.AngekuendigtePruefung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.FinStrG

/-- Teil 1: Körperschaftsteuer 2023 (vorsätzlich, bewirkt) und Umsatzsteuererklärung 2024 (bedingter
    Vorsatz) sind Abgabenhinterziehung; die Voranmeldungen 2024 allein (Weg § 33 Abs 2 lit a, bedingter
    Vorsatz) erfüllen den Tatbestand nicht; die leicht fahrlässigen 20 000 Euro auch nicht. -/
theorem karl_tatbestand :
    Tatbestand.ergebnis { schuld := .vorsatz } = .hinterziehung ∧
    Tatbestand.ergebnis { weg := .voranmeldung, schuld := .vorsatz }
      = .tatbestandNichtErfuellt .wissentlichkeitFehlt ∧
    Tatbestand.ergebnis { schuld := .leichtFahrlaessig }
      = .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit := by
  decide

/-- Die Körperschaftsteuerverkürzung 2023: 60 000 Euro, vorsätzlich. -/
def koest : Zustaendigkeit.Vergehen := { wertCent := 6000000, vorsaetzlich := true }

/-- Die Umsatzsteuerverkürzung 2024: 100 000 Euro, vorsätzlich (bedingter Vorsatz). -/
def ust : Zustaendigkeit.Vergehen := { wertCent := 10000000, vorsaetzlich := true }

/-- Die leicht fahrlässig gezogenen 20 000 Euro Vorsteuer (kein Finanzvergehen nach §§ 33, 34; hier nur, um zu
    zeigen, dass ein nicht vorsätzlicher Posten nicht mitzählt). -/
def fahrl : Zustaendigkeit.Vergehen := { wertCent := 2000000, vorsaetzlich := false }

/-- Teil 2: Einzeln Spruchsenat (über 33 000 Euro), zusammen (160 000 Euro) das Gericht; die
    fahrlässigen 20 000 Euro zählen für die Summe nicht mit, werden aber vom Gericht mitgeahndet (§ 53
    Abs 3); bei verschiedenen Finanzstrafbehörden bliebe es bei zwei Spruchsenaten. -/
theorem karl_zustaendigkeit :
    Zustaendigkeit.organ koest [koest] true false = .spruchsenatWertbetrag ∧
    Zustaendigkeit.organ ust [ust] true false = .spruchsenatWertbetrag ∧
    Zustaendigkeit.organ koest [koest, ust] true false = .gericht ∧
    Zustaendigkeit.organ ust [koest, ust, fahrl] true false = .gericht ∧
    Zustaendigkeit.organ fahrl [koest, ust, fahrl] true false = .gericht ∧
    Zustaendigkeit.organ koest [koest, ust] false false = .spruchsenatWertbetrag := by
  decide

/-- Die Posten des Täters: Körperschaftsteuer, Umsatzsteuer (bedingter Vorsatz), Rechnung (leicht
    fahrlässig). -/
def posten : List Strafrahmen.Posten :=
  [⟨6000000, .vorsatz⟩, ⟨10000000, .vorsatz⟩, ⟨2000000, .leichtFahrlaessig⟩]

/-- Teil 3: Wertbetrag 160 000 Euro (die leicht fahrlässigen 20 000 Euro zählen nicht); Höchstmaß der Geldstrafe
    320 000 Euro; beim Gericht mindestens 32 000 Euro; die Finanzstrafbehörde dürfte aus besonderen Gründen
    darunter. Freiheitsstrafe von sechs Monaten: beim Gericht nur bei Bedarf, beim Spruchsenat wegen des
    Wertbetrags nie (mehr als drei Monate), auf Antrag oder bei der Behörde nie. -/
theorem karl_strafrahmen :
    Strafrahmen.wertbetrag .hinterziehung posten = 16000000 ∧
    Strafrahmen.geldstrafeHoechstCent .hinterziehung 16000000 = 32000000 ∧
    Strafrahmen.geldstrafeMindestCent .hinterziehung 16000000 true false = 3200000 ∧
    Strafrahmen.geldstrafeMindestCent .hinterziehung 16000000 false true = 2000 ∧
    Strafrahmen.freiheitsstrafeZulaessig .hinterziehung .gericht 6 false true = true ∧
    Strafrahmen.freiheitsstrafeZulaessig .hinterziehung .gericht 6 false false = false ∧
    Strafrahmen.freiheitsstrafeZulaessig .hinterziehung .spruchsenatWertbetrag 6 false true = false ∧
    Strafrahmen.freiheitsstrafeZulaessig .hinterziehung .spruchsenatWertbetrag 3 false true = true ∧
    Strafrahmen.freiheitsstrafeZulaessig .hinterziehung .spruchsenatAufAntrag 1 false true = false := by
  decide

/-- Karls Selbstanzeige am Montag, 7. Dezember 2026, vor Beginn der angemeldeten Prüfung (14. Dezember):
    Vorsatz, alles offengelegt, 160 000 Euro fristgerecht entrichtet, Abgabenerhöhung entrichtet. -/
def anzeige : Selbstanzeige.Selbstanzeige :=
  { einlangen := tagNr 2026 12 7, entdeckung := .keineBekannte, schuld := .vorsatz, anlassPruefung := true, pruefungAngemeldet := true,
    geschuldetCent := 16000000, fristgerechtGezahltCent := 16000000, mehrbetragSummeCent := 16000000,
    erhoehungEntrichtet := true }

/-- Teil 4: Straffrei mit entrichteter Abgabenerhöhung von 20 % (32 000 Euro); ohne sie nicht; mit nur
    gezahlter Körperschaftsteuer (60 000 Euro) nur teilweise; ohne Zahlung gar nicht. Die Monatsfrist für
    die selbst zu berechnende Umsatzsteuer endet am 7. Jänner 2027. -/
theorem karl_selbstanzeige :
    Selbstanzeige.ergebnis anzeige = .straffrei ∧
    Selbstanzeige.abgabenerhoehungSumme 16000000 = 3200000 ∧
    Selbstanzeige.ergebnis { anzeige with erhoehungEntrichtet := false }
      = .nichtStraffrei .abgabenerhoehungNichtEntrichtet ∧
    Selbstanzeige.ergebnis { anzeige with fristgerechtGezahltCent := 6000000 } = .teilweiseStraffrei ∧
    Selbstanzeige.ergebnis { anzeige with fristgerechtGezahltCent := 0 } = .nichtStraffrei .zahlungFehlt ∧
    Selbstanzeige.fristEnde true ⟨2026, 12, 7⟩ none none = some (tagNr 2027 1 7) := by
  decide

/-- Teil 5: Zu spät. Anzeige nach Prüfungsbeginn (15. Dezember): bei Vorsatz nicht straffrei (§ 29 Abs 3
    lit c). Eine Verfolgungshandlung am 3. Dezember (Vernehmung als Verdächtiger) sperrt auch die
    Anzeige vom 7. Dezember (lit a); bei grober Fahrlässigkeit statt Vorsatz wäre die späte Anzeige nach
    Prüfungsbeginn nicht gesperrt (aber die Abgabenerhöhung gilt). -/
theorem karl_zu_spaet :
    Selbstanzeige.ergebnis { anzeige with einlangen := tagNr 2026 12 15, nichtBeiBeginn := true }
      = .nichtStraffrei .pruefungNichtBeiBeginn ∧
    Selbstanzeige.ergebnis { anzeige with verfolgungshandlung := some (tagNr 2026 12 3) }
      = .nichtStraffrei .verfolgungshandlungGesetzt ∧
    Selbstanzeige.ergebnis { anzeige with einlangen := tagNr 2026 12 15, nichtBeiBeginn := true,
                                          schuld := .grobFahrlaessig } = .straffrei := by
  decide

/-- Teil 6: Körperschaftsteuer 2019: Erfolg am 30. Juni 2020 (Bescheid), Entstehung am 31. Dezember 2019.
    Die Strafbarkeit ist am 5. Dezember 2026 verjährt (fünf Jahre, Ende 30. Juni 2025); das Recht auf
    Festsetzung der hinterzogenen Abgabe (zehn Jahre, bis Ende 2029) besteht noch. -/
theorem karl_verjaehrung :
    let t : Verjaehrung.Tat := { tatEnde := ⟨2020, 6, 30⟩, erfolgEintritt := some ⟨2020, 6, 30⟩,
                                 anspruchEntstehungsJahr := some 2019 }
    let a : BAO.Verjaehrung.Anspruch := { entstehung := ⟨2019, 12, 31⟩, hinterzogen := true }
    Verjaehrung.verjaehrt t ⟨2026, 12, 5⟩ = .ja ∧
    BAO.Verjaehrung.festsetzungsrecht a (tagNr 2026 12 5) = .moeglich := by
  decide

/-- Karl als Geschäftsführer: Entscheidungsträger (Vertretungsbefugter), Tat zu Gunsten der GmbH; angenommen (Wertung, seit AP 177
    ausdrücklich): Karl hat schuldhaft gehandelt; seit AP 209c ebenso ausdrücklich rechtswidrig (die Voreinstellung wäre `offen`). -/
def karlTat : VbVG.Verantwortlichkeit.Tat :=
  { taeter := .vertretungsbefugt, zuGunsten := true, finanzvergehen := true, vorsatzdelikt := true,
    rechtswidrig := .ja, schuldhaft := .ja }

/-- Teil 7: Die GmbH ist verantwortlich. Verbandsgeldbuße: Höchstmaß vor dem Gericht 480 000 Euro
    (das 1,5-fache von 320 000 Euro, wenn die Freiheitsstrafe geboten wäre), sonst 320 000 Euro; vor dem
    Spruchsenat 320 000 Euro. Ein Mitarbeiter, der ohne Organisationsmangel handelt, begründet keine
    Verantwortlichkeit. -/
theorem karl_verband :
    Verband.folge karlTat .hinterziehung 16000000 .gericht true = .geldbusse 48000000 ∧
    Verband.folge karlTat .hinterziehung 16000000 .gericht false = .geldbusse 32000000 ∧
    Verband.folge karlTat .hinterziehung 16000000 .spruchsenatWertbetrag true = .geldbusse 32000000 ∧
    Verband.folge { karlTat with taeter := .arbeitsverhaeltnis, mitarbeiterVorsatz := true }
      .hinterziehung 16000000 .gericht true = .nichtVerantwortlich .organisationsmangelFehlt := by
  decide

/-- Teil 8: Die Vorauszahlung Oktober (fällig 15. November 2026) am 23. November bezahlt: acht Tage, mehr als
    fünf; bei Vorsatz und ohne Bekanntgabe der Höhe eine Finanzordnungswidrigkeit nach § 49 Abs 1 lit a,
    Höchststrafe die Hälfte des Betrags. Am 20. November wäre es noch keine; mit Bekanntgabe auch nicht. -/
theorem karl_voranmeldung_zahlung :
    Tatbestand.finanzordnungswidrigkeit49 true (tagNr 2026 11 15) (tagNr 2026 11 23) false = true ∧
    Tatbestand.finanzordnungswidrigkeit49 true (tagNr 2026 11 15) (tagNr 2026 11 20) false = false ∧
    Tatbestand.finanzordnungswidrigkeit49 true (tagNr 2026 11 15) (tagNr 2026 11 23) true = false ∧
    Strafrahmen.geldstrafeHoechstCent .finanzordnungswidrigkeit49 4000000 = 2000000 := by
  decide

end AustrianLawLean.Faelle.AngekuendigtePruefung
