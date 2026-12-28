import AustrianLawLean.KtnFwG.Mitglieder
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Feuerwehrgesetz 2021: Reserve, Einsatzalter, Wahlrecht, Jugendgruppe, Wählbarkeit der Kommandanten

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Feuerwehrgesetz 2021 (K-FWG 2021, LGBl. Nr. 32/2021; Gesetzesnummer 20000381), abgerufen am
28. Dezember 2026. Dokumente: § 9 `LKT40015520`, § 10 `LKT40020511`, § 11 `LKT40020512`, § 59 `LKT40015570`, § 60 `LKT40020532`,
§ 61 `LKT40020533`, § 62 `LKT40020534`, § 63 `LKT40020535`, § 64 `LKT40015575`, § 75 `LKT40015586`.

## Geltungsbeginn

§ 9 gilt seit 1. April 2021, §§ 10, 11 und 61 bis 63 in der modellierten Fassung seit 1. August 2025, der Abschnitt über
die Wahlen (darunter §§ 59, 60 und 64) seit 1. Jänner 2022 (§ 75 Abs 2). Für frühere Tage geben die Funktionen `none`; die
früheren Fassungen sind nicht gelesen. § 75 Abs 2 Satz 2 lässt die im Jahr 2021 fälligen Wahlen nach dem früheren Gesetz
durchführen.

**§ 9 Abs 1 Sätze 3 und 4 K-FWG 2021:** „Mit seiner Zustimmung gilt das Mitglied der Feuerwehr danach bis zum Ablauf des
Jahres, in dem es das 70. Lebensjahr vollendet, als Mitglied der Reserve.“ „Jugendliche unter 16 Jahren dürfen zu
Einsätzen nicht herangezogen werden.“
**§ 9 Abs 2 Satz 2 K-FWG 2021 (Auszug):** „… das aktive Wahlrecht zum Ortsfeuerwehrkommandanten haben überdies auch die
Mitglieder der Reserve.“
**§ 10 Abs 3 Satz 2 K-FWG 2021:** „Die Mitgliedschaft eines Mitglieds einer Feuerwehrjugendgruppe endet überdies mit der
Vollendung des 15. Lebensjahres oder mit dem Widerruf der Bewilligung durch den Gemeinderat (§ 11 Abs. 6).“
**§ 11 Abs 4a Satz 2 K-FWG 2021 (Auszug):** „… vor Antritt der Funktion und danach alle sechs Jahre nachzuweisen.“
**§ 59 Abs 5 Satz 2 K-FWG 2021:** „Mitglieder einer Freiwilligen Feuerwehr, die gleichzeitig Mitglieder einer
Betriebsfeuerwehr sind, sind darüber hinaus zum Stellvertreter eines Ortsfeuerwehrkommandanten nur wählbar, wenn der
gewählte Ortsfeuerwehrkommandant kein Angehöriger einer Betriebsfeuerwehr ist.“
**§ 60 Abs 1 K-FWG 2021 (Auszug):** „… so ist der Gemeindefeuerwehr-kommandant von den Ortsfeuerwehr- und
Betriebsfeuerwehrkommandanten sowie ihren Stellvertretern aus der Mitte der Ortsfeuerwehrkommandanten“ zu wählen.
**§ 64 Satz 1 K-FWG 2021 (Auszug):** „Die nach § 63 Abs. 1 Wahlberechtigten haben mit einfacher Mehrheit der
abgegebenen Stimmen zwei Rechnungsprüfer und ihre Stellvertreter zu wählen.“
**§ 62 Abs 2 Satz 2 K-FWG 2021 (Auszug):** „… wer während eines gesamten Wahlabschnitts oder mindestens während sechs
Jahren Kommandant einer Feuerwehr in Kärnten war.“

## Lesarten

* **Reserve:** Die Reserve beginnt nach dem Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wurde, und endet mit
  dem Ablauf des Jahres, in dem das 70. vollendet wird; `geburtsjahr` ist das Geburtsjahr.
* **Wählbarkeit zum Bezirks- und Landeskommandanten:** Die weiteren Voraussetzungen des § 59 Abs 2 (sinngemäß) kommen
  dazu; die Funktion prüft nur die zusätzliche Zeit als Kommandant.
* **Jugendgruppe:** `jugendMitgliedschaftEndet` prüft nur Satz 2. Liegt keiner der beiden Gründe vor, ist das Ergebnis
  `offen`: Satz 1 (Austritt, Ausschluss, Verurteilung) wird nicht geprüft.
* **Sechs Jahre Strafregisternachweis:** Der Nachweis ist spätestens am sechsten Jahrestag des vorigen fällig.

## Nicht modelliert

* § 9 Abs 2 Satz 1 (Dienstkleidung), Abs 3 bis 5 (Dienst bei anderen Feuerwehren, Vorrang, Schutz).
* § 11 Abs 1, 3, 5 und 6 (Bedarf, Aufnahmealter und Widerruf: `KtnFwG.Mitglieder`).
* §§ 61 bis 63 Abs 1, 3 und 4 (Wahlberechtigte, Stimmen).
* § 56 (Wahlabschnitt: Der Zuschlag von vier Monaten kann verschieden verstanden werden), § 58. Von § 60 ist nur
  modelliert, wer den Gemeindefeuerwehrkommandanten wählt; ob es in der Gemeinde mehrere Feuerwehren gibt und die
  Städte Klagenfurt und Villach (Abs 3) sind nicht geprüft.
* § 61 Abs 2 Satz 2 (Abschnittskommandant nur, wer Kommandant ist oder war): eine reine Tatsache ohne eigene Rechnung.
* § 10 Abs 3 Satz 1 (Austritt, Ausschluss, Verurteilung).
* § 63 Abs 3 (Wahlbehörde) und § 66 (Wahlordnung).

## Rechtsprechung

Abfragen im RIS am 25. und 28. Dezember 2026 (siehe `KtnFwG.Mitglieder`); keine Entscheidung zu den hier modellierten
Sätzen bekannt. Das Modell folgt dem Wortlaut.

## Befunde

* **Verschiedene Hürden (`wahlbarkeit_stufen`):** Zusätzlich zu § 59 Abs 2 verlangen die §§ 61 bis 63 für den Bezirks- und
  den Landesfeuerwehrkommandanten alternativ einen ganzen Wahlabschnitt oder sechs Jahre als Kommandant; für den
  Abschnitt genügt es, Kommandant zu sein oder gewesen zu sein.
-/

-- Modultabelle: §§ 9, 10, 11, 59 bis 64 K-FWG 2021 (Reserve, Einsatzalter, Wahlrecht, Jugendgruppe, Wählbarkeit) | `wahlbarkeit_stufen`, `reserve_grenzen_ktn`

namespace AustrianLawLean.KtnFwG.Funktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnFwG.Mitglieder

/-! ## Reserve, Einsatz, Wahlrecht (§ 9) -/

/-- § 9 Abs 1 Satz 3: Reserve mit Zustimmung nach Ablauf des Jahres des 65. bis zum Ablauf des Jahres des
70. Lebensjahres. -/
def reserveBisSiebzig (zustimmung : Bool) (geburtsjahr jahr : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb then none
  else some (zustimmung && decide (geburtsjahr + 65 < jahr) && decide (jahr ≤ geburtsjahr + 70))

/-- § 9 Abs 1 Sätze 4 und 5: ob eines der beiden Einsatzverbote greift: unter 16 Jahren, oder auf Probe und für die
Aufgabe nicht ausgebildet. `false` sagt nichts über die übrigen Voraussetzungen (aktive Mitgliedschaft, Eignung,
Satz 1 und 2). -/
def einsatzAusgeschlossen (alter : Nat) (aufProbe ausgebildet : Bool) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb then none
  else some (decide (alter < 16) || (aufProbe && !ausgebildet))

inductive Abstimmung where
  | ortskommandant
  | ortsstellvertreter
  | gemeindekommandant
  | rechnungsprueferLand
  | verbandskommandant
  deriving DecidableEq, Repr

/-- Wahlrecht je Abstimmung. § 9 Abs 2 Satz 2 und § 59 Abs 1 und 5: den Ortsfeuerwehrkommandanten und seinen
Stellvertreter wählen aktive Mitglieder und die Reserve. § 60 Abs 1: den Gemeindefeuerwehrkommandanten wählen nur die
Kommandanten von Orts- und Betriebsfeuerwehren und ihre Stellvertreter (`kommandantOderStellvertreter`). § 64: die
Rechnungsprüfer des Landesverbandes wählen nur die nach § 63 Abs 1 Wahlberechtigten (`nachParagraf63`). Die Wahlen auf
Abschnitts-, Bezirks- und Landesebene (§§ 61 bis 63) sind hier nicht geprüft: `offen`. -/
def wahlrecht (aktiv reserve kommandantOderStellvertreter nachParagraf63 : Bool) (a : Abstimmung) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else some (match a with
    | .ortskommandant | .ortsstellvertreter => Wertung.ofBool (aktiv || reserve)
    | .gemeindekommandant => Wertung.ofBool kommandantOderStellvertreter
    | .rechnungsprueferLand => Wertung.ofBool nachParagraf63
    | .verbandskommandant => .offen)

/-! ## Jugendgruppe (§§ 10, 11) -/

/-- § 10 Abs 3 Satz 2: die Mitgliedschaft in der Jugendgruppe endet mit Vollendung des 15. Lebensjahres oder mit dem
Widerruf der Bewilligung (`ja`). Sonst `offen`: die Gründe des Satzes 1 (Austritt, Ausschluss, Verurteilung) prüft die
Funktion nicht. -/
def jugendMitgliedschaftEndet (alter : Nat) (bewilligungWiderrufen : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2025 then none
  else some (if decide (15 ≤ alter) || bewilligungWiderrufen then .ja else .offen)

/-- § 11 Abs 2 Satz 2: die Jugendgruppe ist von mindestens zwei aktiven Mitgliedern gemeinsam zu leiten. Sie müssen zur
Führung und Ausbildung geeignet sein (Abs 4 Z 3, Abs 4a); `leiterGeeignet` sagt, ob das zutrifft. -/
def leitungGenuegt (leiter : Nat) (leiterGeeignet : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2025 then none
  else some (Wertung.und (Wertung.ofBool (decide (2 ≤ leiter))) leiterGeeignet)

/-- § 11 Abs 4a Satz 2: der Strafregisternachweis ist vor Antritt und danach alle sechs Jahre zu erbringen; `true`,
wenn am Tag `heute` der nächste Nachweis seit dem letzten überfällig ist. -/
def nachweisUeberfaellig (letzterNachweis heute : Datum) : Option Bool :=
  if Datum.lt letzterNachweis giltAbNovelle2025 then none
  else some (Datum.lt (Datum.plusMonate letzterNachweis 72) heute)

/-! ## Wählbarkeit (§§ 59, 61 bis 64) -/

/-- § 59 Abs 5 Satz 2: ein Mitglied einer Betriebsfeuerwehr ist zum Stellvertreter des Ortsfeuerwehrkommandanten nur
wählbar, wenn der gewählte Kommandant keiner Betriebsfeuerwehr angehört. Die übrigen Voraussetzungen des Abs 2 prüft
`KtnFwG.Mitglieder.waehlbarKommandant`. -/
def betriebsmitgliedAlsStellvertreter (selbstBetriebsfeuerwehr kommandantBetriebsfeuerwehr : Bool)
    (wahltag : Datum) : Option Bool :=
  if Datum.lt wahltag giltAbWahlen then none
  else some (!selbstBetriebsfeuerwehr || !kommandantBetriebsfeuerwehr)

/-- §§ 62 Abs 2 Satz 2 und 63 Abs 2 Satz 2: Bezirks- oder Landeskommandant kann nur sein, wer einen ganzen
Wahlabschnitt oder mindestens sechs Jahre Kommandant einer Feuerwehr in Kärnten war. -/
def bezirkOderLandZusatz (ganzenWahlabschnitt : Bool) (jahreKommandant : Nat) (wahltag : Datum) : Option Bool :=
  if Datum.lt wahltag giltAbNovelle2025 then none
  else some (ganzenWahlabschnitt || decide (6 ≤ jahreKommandant))

/-- § 64 Satz 2 und 3: Rechnungsprüfer des Landesfeuerwehrverbandes: aktiv, keine unvereinbare Funktion im Verband,
Alter und Ausschluss wie beim Kommandanten, drei Jahre Mitgliedschaft. -/
def rechnungsprueferWaehlbar (aktiv : Bool) (unvereinbareFunktion : Wertung) (ausgeschlossen : Bool) (alter mitgliedsjahre : Nat)
    (wahltag : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAbWahlen then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool (aktiv && !ausgeschlossen && decide (3 ≤ mitgliedsjahre)))
    (waehlbarAlter alter)) (Wertung.nicht unvereinbareFunktion))

/-! ## Sätze -/

theorem reserve_grenzen_ktn :
    reserveBisSiebzig true 1961 2026 ⟨2026, 1, 1⟩ = some false ∧ reserveBisSiebzig true 1961 2027 ⟨2027, 1, 1⟩ = some true ∧
    reserveBisSiebzig true 1961 2031 ⟨2031, 1, 1⟩ = some true ∧ reserveBisSiebzig true 1961 2032 ⟨2032, 1, 1⟩ = some false ∧
    reserveBisSiebzig false 1961 2027 ⟨2027, 1, 1⟩ = some false ∧
    reserveBisSiebzig true 1955 2021 ⟨2021, 3, 31⟩ = none := by decide +kernel

theorem einsatz_und_wahlrecht :
    einsatzAusgeschlossen 16 false false ⟨2026, 1, 1⟩ = some false ∧
    einsatzAusgeschlossen 15 false true ⟨2026, 1, 1⟩ = some true ∧
    einsatzAusgeschlossen 20 true false ⟨2026, 1, 1⟩ = some true ∧
    einsatzAusgeschlossen 20 true true ⟨2026, 1, 1⟩ = some false ∧
    wahlrecht false true false false .ortskommandant ⟨2026, 1, 1⟩ = some .ja ∧
    wahlrecht false true false false .ortsstellvertreter ⟨2026, 1, 1⟩ = some .ja ∧
    wahlrecht false false false false .ortskommandant ⟨2026, 1, 1⟩ = some .nein ∧
    wahlrecht true false false false .verbandskommandant ⟨2026, 1, 1⟩ = some .offen ∧
    wahlrecht false false false false .verbandskommandant ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- Ein gewöhnliches aktives Mitglied wählt den Ortsfeuerwehrkommandanten, aber weder den Gemeindefeuerwehrkommandanten
noch die Rechnungsprüfer des Landesverbandes. -/
theorem gemeindewahl_nur_kommandanten :
    wahlrecht true false false false .ortskommandant ⟨2026, 1, 1⟩ = some .ja ∧
    wahlrecht true false false false .gemeindekommandant ⟨2026, 1, 1⟩ = some .nein ∧
    wahlrecht true false true false .gemeindekommandant ⟨2026, 1, 1⟩ = some .ja ∧
    wahlrecht true false true false .rechnungsprueferLand ⟨2026, 1, 1⟩ = some .nein ∧
    wahlrecht false false false true .rechnungsprueferLand ⟨2026, 1, 1⟩ = some .ja ∧
    wahlrecht true false true false .gemeindekommandant ⟨2021, 3, 31⟩ = none := by decide +kernel

theorem jugend_grenzen_ktn :
    jugendMitgliedschaftEndet 14 false ⟨2026, 1, 1⟩ = some .offen ∧ jugendMitgliedschaftEndet 15 false ⟨2026, 1, 1⟩ = some .ja ∧
    jugendMitgliedschaftEndet 10 true ⟨2026, 1, 1⟩ = some .ja ∧ leitungGenuegt 1 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    leitungGenuegt 2 .ja ⟨2026, 1, 1⟩ = some .ja ∧ leitungGenuegt 2 .offen ⟨2026, 1, 1⟩ = some .offen ∧
    leitungGenuegt 2 .nein ⟨2026, 1, 1⟩ = some .nein ∧ leitungGenuegt 2 .ja ⟨2025, 7, 31⟩ = none ∧
    nachweisUeberfaellig ⟨2025, 9, 1⟩ ⟨2031, 9, 1⟩ = some false ∧
    nachweisUeberfaellig ⟨2025, 9, 1⟩ ⟨2031, 9, 2⟩ = some true := by decide +kernel

theorem wahlbarkeit_stufen :
    bezirkOderLandZusatz false 5 ⟨2026, 1, 1⟩ = some false ∧ bezirkOderLandZusatz false 6 ⟨2026, 1, 1⟩ = some true ∧
    bezirkOderLandZusatz true 0 ⟨2026, 1, 1⟩ = some true ∧ bezirkOderLandZusatz true 0 ⟨2025, 7, 31⟩ = none ∧
    betriebsmitgliedAlsStellvertreter true true ⟨2026, 1, 1⟩ = some false ∧
    betriebsmitgliedAlsStellvertreter true false ⟨2026, 1, 1⟩ = some true ∧
    betriebsmitgliedAlsStellvertreter false true ⟨2026, 1, 1⟩ = some true := by decide +kernel

theorem rechnungspruefer_grenzen :
    rechnungsprueferWaehlbar true .nein false 40 3 ⟨2026, 1, 1⟩ = some .ja ∧
    rechnungsprueferWaehlbar true .nein false 40 2 ⟨2026, 1, 1⟩ = some .nein ∧
    rechnungsprueferWaehlbar true .ja false 40 3 ⟨2026, 1, 1⟩ = some .nein ∧
    rechnungsprueferWaehlbar true .offen false 40 3 ⟨2026, 1, 1⟩ = some .offen ∧
    rechnungsprueferWaehlbar true .nein false 17 3 ⟨2026, 1, 1⟩ = some .nein ∧
    rechnungsprueferWaehlbar true .nein false 18 3 ⟨2026, 1, 1⟩ = some .ja ∧
    rechnungsprueferWaehlbar true .nein false 65 3 ⟨2026, 1, 1⟩ = some .offen ∧
    rechnungsprueferWaehlbar true .nein false 66 3 ⟨2026, 1, 1⟩ = some .nein ∧
    rechnungsprueferWaehlbar true .nein false 40 3 ⟨2021, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.KtnFwG.Funktionen
