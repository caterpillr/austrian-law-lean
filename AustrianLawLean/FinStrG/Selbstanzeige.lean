import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Tatbestand

/-!
# Selbstanzeige (§ 29 FinStrG, § 14 Abs 3 FinStrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. FinStrG § 29 (`NOR40218770`), § 14
(`NOR40273557`). Das Modell rechnet nach der Fassung für Selbstanzeigen ab 1. Oktober 2014 (§ 265 Abs 1w,
`Geltung.fassungSelbstanzeige`); für frühere Selbstanzeigen gibt `ergebnisAm` `none`.

Zitate:
* **§ 29 Abs 1 FinStrG:** „Wer sich eines Finanzvergehens schuldig gemacht hat, wird insoweit straffrei, als er
  seine Verfehlung darlegt (Selbstanzeige). Die Darlegung hat, wenn die Handhabung der verletzten Abgaben- oder
  Monopolvorschriften dem Zollamt Österreich obliegt, gegenüber diesem, sonst gegenüber einem Finanzamt oder dem
  Amt für Betrugsbekämpfung zu erfolgen. Sie ist bei Betretung auf frischer Tat ausgeschlossen.“
* **§ 29 Abs 2 FinStrG:** „War mit einer Verfehlung eine Abgabenverkürzung oder ein sonstiger Einnahmenausfall
  verbunden, so tritt die Straffreiheit nur insoweit ein, als der Behörde ohne Verzug die für die Feststellung
  der Verkürzung oder des Ausfalls bedeutsamen Umstände offen gelegt werden, und binnen einer Frist von einem
  Monat die sich daraus ergebenden Beträge, die vom Anzeiger geschuldet werden, oder für die er zur Haftung
  herangezogen werden kann, tatsächlich mit schuldbefreiender Wirkung entrichtet werden. Die Monatsfrist beginnt
  bei selbst zu berechnenden Abgaben (§§ 201 und 202 BAO) mit der Selbstanzeige, in allen übrigen Fällen mit der
  Bekanntgabe des Abgaben- oder Haftungsbescheides zu laufen und kann durch Gewährung von Zahlungserleichterungen
  (§ 212 BAO) auf höchstens zwei Jahre verlängert werden. Lebt die Schuld nach Entrichtung ganz oder teilweise
  wieder auf, so bewirkt dies unbeschadet der Bestimmungen des § 31 insoweit auch das Wiederaufleben der
  Strafbarkeit.“
* **§ 29 Abs 3 FinStrG:** „Straffreiheit tritt nicht ein, a) wenn zum Zeitpunkt der Selbstanzeige
  Verfolgungshandlungen (§ 14 Abs. 3) gegen den Anzeiger, gegen andere an der Tat Beteiligte oder gegen Hehler
  gesetzt waren, b) wenn zum Zeitpunkt der Selbstanzeige die Tat hinsichtlich ihrer objektiven Tatbestandsmerkmale
  bereits ganz oder zum Teil entdeckt und dies dem Anzeiger bekannt war oder die Entdeckung der Verletzung einer
  zollrechtlichen Verpflichtung hinsichtlich ihrer objektiven Tatbestandsmerkmale unmittelbar bevorstand und dies
  dem Anzeiger bekannt war, oder c) wenn bei einem vorsätzlich begangenen Finanzvergehen die Selbstanzeige
  anläßlich einer finanzbehördlichen Nachschau, Beschau, Abfertigung oder Prüfung von Büchern oder Aufzeichnungen
  nicht schon bei Beginn der Amtshandlung erstattet wird, oder d) bereits einmal hinsichtlich desselben
  Abgabenanspruches, ausgenommen Vorauszahlungen, eine Selbstanzeige erstattet worden ist.“
* **§ 29 Abs 5 FinStrG:** „Die Selbstanzeige wirkt nur für den Anzeiger und für die Personen, für die sie
  erstattet wird.“
* **§ 29 Abs 6 FinStrG:** „Werden Selbstanzeigen anlässlich einer finanzbehördlichen Nachschau, Beschau,
  Abfertigung oder Prüfung von Büchern oder Aufzeichnungen nach deren Anmeldung oder sonstigen Bekanntgabe
  erstattet, tritt strafbefreiende Wirkung hinsichtlich vorsätzlich oder grob fahrlässig begangener
  Finanzvergehen nur unter der weiteren Voraussetzung insoweit ein, als auch eine mit einem Bescheid der
  Abgabenbehörde festzusetzende Abgabenerhöhung unter sinngemäßer Anwendung des Abs. 2 entrichtet wird. Die
  Abgabenerhöhung beträgt 5 % der Summe der sich aus den Selbstanzeigen ergebenden Mehrbeträgen. Übersteigt die
  Summe der Mehrbeträge 33 000 Euro, ist die Abgabenerhöhung mit 15 %, übersteigt die Summe der Mehrbeträge 100
  000 Euro, mit 20 % und übersteigt die Summe der Mehrbeträge 250 000 Euro, mit 30 % zu bemessen. Insoweit
  Straffreiheit nicht eintritt, entfällt die Verpflichtung zur Entrichtung der Abgabenerhöhung, dennoch
  entrichtete Beträge sind gutzuschreiben.“
* **§ 14 Abs 3 FinStrG:** „Verfolgungshandlung ist jede nach außen erkennbare Amtshandlung eines Gerichtes, einer
  Staatsanwaltschaft, einer Finanzstrafbehörde, des Bundesfinanzgerichtes oder der Organe der Abgabenbehörden
  oder des öffentlichen Sicherheitsdienstes, die sich gegen eine bestimmte Person als den eines Finanzvergehens
  Verdächtigen, Beschuldigten oder Angeklagten richtet“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "FinStrG §29" --gericht Vwgh` (121 Treffer, die ersten zehn gelesen) und `--gericht
Justiz` (44 Treffer, die ersten zehn gelesen).
* **OGH RS0106202:** »Die Bestimmung des § 29 FinStrG ist als Ausnahmeregelung eng zu interpretieren. Es müssen
  daher alle Voraussetzungen für den Eintritt dieses Strafaufhebungsgrundes strikte gegeben sein. Allfällige
  Mängel der Selbstanzeige gehen zu Lasten des Täters.« Das Modell verlangt darum jede Voraussetzung einzeln
  (`straffrei_setzt_alles_voraus`).
* **OGH RS0086251:** »Die Darlegung der Verfehlung verlangt eine präzise Beschreibung, womit der Finanzbehörde
  eine rasche und richtige Entscheidung in der Sache selbst ermöglicht wird.« (`Selbstanzeige.praezise`)
* **OGH RS0086250:** »Für den Zeitpunkt der Selbstanzeige ist nicht die Postaufgabe derselben, sondern das
  Einlagen der Anzeige bei der Behörde entscheidend« (so im Wortlaut; gemeint: Einlangen). Das Modell vergleicht
  darum das Einlangen mit der Verfolgungshandlung (`einlangen_massgeblich`).
* **OGH RS0110925:** Wer an einem vorsätzlich begangenen Finanzvergehen beteiligt war, haftet (primär) für die
  hinterzogenen Beträge als Gesamtschuldner und hat, um Straffreiheit zu erlangen, auch diese zu entrichten
  (Eingabe `geschuldetCent` umfasst solche Beträge).
* **VwGH Ro 2022/16/0020** (ECLI:AT:VWGH:2024:RO2022160020.J04, Stammrechtssatz): »Dass die Höhe der
  Abgabenerhöhung, nämlich der Prozentsatz der Mehrbeträge, von der Summe der sich aus einer Selbstanzeige
  ergebenden Mehrbeträge abhängt und nicht von der Höhe des Mehrbetrages an einer Abgabe, lässt die Beurteilung der
  einzelnen Abgabenerhöhung als Nebenanspruch zu einer konkreten Abgabe unberührt« (`abgabenerhoehungSumme`).
* **VwGH Ro 2022/16/0020** (ECLI:AT:VWGH:2024:RO2022160020.J03): Der Sachverhalt, der zur Festsetzung einer
  Abgabenerhöhung nach § 29 Abs 6 führt, besteht in der Erstattung einer Selbstanzeige, einem Verhalten nach der
  Tat; die Verjährung der Abgabenerhöhung ist an die der Abgabe gebunden (Ro 2022/16/0020 J05, siehe
  `BAO/Verjaehrung.lean`, nicht modelliert).
* **VwGH Ro 2025/13/0044** (ECLI:AT:VWGH:2026:RO2025130044.J04): Eine bereits entstandene Abgabenschuld kann »auch
  schon vor ihrer bescheidmäßigen Festsetzung durch Zahlungsvorgänge - wie etwa eine Zahlung aufgrund einer
  Selbstanzeige - getilgt werden; ein Guthaben auf dem Abgabenkonto entsteht dadurch nicht.«

* **VfGH E 2751/2018:** Die Abgabenerhöhung als weitere Voraussetzung der Straffreiheit verletzt weder den
  Gleichheitssatz noch Art 7 EMRK.

## Befunde

* **Wiederaufleben (`wiederaufleben_faelle`):** Lebt die bezahlte Schuld zum Teil wieder auf (etwa nach einer
  Anfechtung), geht die Straffreiheit insoweit wieder verloren.
* **Alles oder nichts je Voraussetzung (`straffrei_setzt_alles_voraus`):** Ohne Darlegung, bei Betretung auf
  frischer Tat, bei früherer Verfolgungshandlung oder Entdeckung ist die Selbstanzeige nie strafbefreiend.
* **Prüfung nur zu Beginn (`pruefung_nie_straffrei_ohne_beginn`):** Bei Vorsatz und einer Selbstanzeige anlässlich
  einer Prüfung, die nicht schon bei Beginn der Amtshandlung erstattet wird, tritt nie Straffreiheit ein.
* **Zeitpunkt ist das Einlangen (`einlangen_massgeblich`):** Eine am 9. aufgegebene, am 11. eingelangte
  Selbstanzeige kommt nach einer Verfolgungshandlung am 10. zu spät.
* **Die Abgabenerhöhung wächst nie mit sinkendem Mehrbetrag (`erhoehung_monoton`):** Trotz der Stufen 5, 15, 20,
  30 % ist die Abgabenerhöhung monoton in der Summe der Mehrbeträge. Die Grenze „übersteigt“ liegt genau bei 33 000
  Euro (`stufen_grenzen`): 33 000 Euro zahlen 1 650 Euro, ein Cent mehr zahlt rund 4 950 Euro (`sprung_bei_33000`).
* **Keine Abgabenerhöhung bei leichter Fahrlässigkeit (`leicht_fahrlaessig_keine_erhoehung`):** § 29 Abs 6
  betrifft nur vorsätzlich oder grob fahrlässig begangene Finanzvergehen.
* **Monatsfrist (`monatsfrist_beispiel`):** Bei selbst zu berechnenden Abgaben ab Selbstanzeige (rechnerisch ein
  Monat, ohne Verschiebung bei Wochenende), sonst ab Bekanntgabe des Bescheides; Verlängerung nur durch
  Zahlungserleichterung und höchstens auf 24 Monate (`frist_hoechstens_24_monate`).
* **Wirkung nur für Genannte (`wirkt_nur_fuer_genannte`).**

**Annahmen:** Alle Tatsachen (präzise Darlegung, Entdeckung, Verfolgungshandlung, Prüfung) sind Eingaben. Gleichtag
von Verfolgungshandlung und Einlangen zählt gegen den Anzeiger (Lesart, die Tageszählung kennt keine Uhrzeit).
Die Abgabenerhöhung wird auf ganze Cent abgerundet. Teilzahlung führt zu `teilweiseStraffrei` („insoweit“, ohne
Aufteilung auf Taten).

## Nicht modelliert

* Welche Zahlungen „mit schuldbefreiender Wirkung“ entrichtet sind und wieweit Zahlungen auf mehrere Abgaben
  aufzuteilen sind, Verfall von Monopolgegenständen (Abs 4, siehe `Verfall`),
  Selbstanzeigen im Zuge der Umsatzsteuerjahreserklärung (Abs 7), die Sonderregeln für Finanzordnungswidrigkeiten
  nach §§ 49a, 49e und den Ausschluss der Selbstanzeige nach §§ 49b, 49c, Verschiebung der Monatsfrist auf einen Werktag (die Abfrage fand
  keine Rechtsprechung dazu), Verjährung und Entstehung der Abgabenerhöhung (VwGH Ro 2022/16/0020), die
  Selbstanzeige beim Rücktritt vom Versuch (§ 14).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29, § 14 Abs 3 FinStrG, OGH RS0106202, RS0086250, RS0086251, VwGH Ro 2022/16/0020, Ro 2025/13/0044 | `straffrei_setzt_alles_voraus`, `erhoehung_monoton`, `sprung_bei_33000`, `pruefung_nie_straffrei_ohne_beginn`

namespace AustrianLawLean.FinStrG.Selbstanzeige

open AustrianLawLean.AVG.Fristen (Tag Datum tagNr)
open AustrianLawLean.BAO.Fristen (Frist rohEnde)
open Tatbestand (Schuldform)

/-! ## Die Monatsfrist (Abs 2) -/

/-- § 29 Abs 2: Beginn der Monatsfrist: bei selbst zu berechnenden Abgaben die Selbstanzeige, sonst die
    Bekanntgabe des Abgaben- oder Haftungsbescheides. -/
def fristBeginn (selbstBerechnet : Bool) (selbstanzeige : Datum) (bescheid : Option Datum) : Option Datum :=
  if selbstBerechnet then some selbstanzeige else bescheid

/-- § 29 Abs 2: Länge der Zahlungsfrist in Monaten: ein Monat, durch Zahlungserleichterung (§ 212 BAO) auf
    die bewilligten Monate verlängerbar, höchstens aber auf zwei Jahre. -/
def fristMonate (bewilligt : Option Nat) : Nat :=
  match bewilligt with
  | none => 1
  | some n => max 1 (min n 24)

/-- § 29 Abs 2: Letzter Tag der Zahlungsfrist (rechnerisches Ende nach § 108 Abs 1 und 2 BAO, ohne
    Verschiebung auf einen Werktag). `none`, wenn die Frist noch nicht läuft (Bescheid nicht bekanntgegeben). -/
def fristEnde (selbstBerechnet : Bool) (selbstanzeige : Datum) (bescheid : Option Datum)
    (bewilligt : Option Nat) : Option Tag :=
  (fristBeginn selbstBerechnet selbstanzeige bescheid).map fun b => rohEnde (.monate (fristMonate bewilligt)) b

/-- Befund: Die Frist ist nie länger als 24 Monate und nie kürzer als ein Monat. -/
theorem frist_hoechstens_24_monate (b : Option Nat) : 1 ≤ fristMonate b ∧ fristMonate b ≤ 24 := by
  cases b <;> simp [fristMonate] <;> omega

/-- Befund: Selbstanzeige am 4. Dezember 2026 bei einer selbst zu berechnenden Abgabe: Ende am 4. Jänner 2027;
    ist ein Bescheid nötig und noch nicht bekanntgegeben, läuft keine Frist; mit Zahlungserleichterung über 36
    Monate nur bis 24 Monate. -/
theorem monatsfrist_beispiel :
    fristEnde true ⟨2026, 12, 4⟩ none none = some (tagNr 2027 1 4) ∧
    fristEnde false ⟨2026, 12, 4⟩ none none = none ∧
    fristEnde false ⟨2026, 12, 4⟩ (some ⟨2027, 2, 15⟩) none = some (tagNr 2027 3 15) ∧
    fristEnde true ⟨2026, 12, 4⟩ none (some 36) = some (tagNr 2028 12 4) := by
  decide

/-! ## Die Selbstanzeige -/

/-- § 29 Abs 3 lit b: Entdeckung der Tat zum Zeitpunkt der Selbstanzeige, soweit sie dem Anzeiger bekannt war. -/
inductive Entdeckung where
  /-- Nicht entdeckt, oder der Anzeiger wusste davon nichts. -/
  | keineBekannte
  /-- Erster Fall: Die Tat war hinsichtlich ihrer objektiven Merkmale ganz oder zum Teil entdeckt und das war ihm bekannt. -/
  | bekanntEntdeckt
  /-- Zweiter Fall: Die Entdeckung der Verletzung einer zollrechtlichen Verpflichtung stand unmittelbar bevor und das war ihm bekannt. -/
  | bekanntBevorstehendZoll
  deriving DecidableEq, Repr

/-- Eine Selbstanzeige samt Umfeld. Beträge in Cent, Zeitpunkte als Tageszahlen. -/
structure Selbstanzeige where
  /-- § 29 Abs 1: Die Verfehlung wird dargelegt, und zwar präzise (OGH RS0086251). -/
  praezise : Bool := true
  /-- § 29 Abs 1 Satz 2: Die Darlegung geht an die zuständige Behörde (Zollamt Österreich bzw. Finanzamt oder
      Amt für Betrugsbekämpfung). -/
  richtigeBehoerde : Bool := true
  /-- § 29 Abs 1 Satz 3: Betretung auf frischer Tat. -/
  frischeTat : Bool := false
  /-- Tag des Einlangens bei der Behörde (nicht der Postaufgabe; OGH RS0086250). -/
  einlangen : Tag
  /-- § 29 Abs 3 lit a: Tag der ersten Verfolgungshandlung (§ 14 Abs 3) gegen den Anzeiger, Mittäter oder
      Hehler, falls es eine gibt. -/
  verfolgungshandlung : Option Tag := none
  /-- § 29 Abs 3 lit b: War die Tat bei der Selbstanzeige entdeckt, und wusste der Anzeiger das? -/
  entdeckung : Entdeckung
  /-- § 29 Abs 3 lit c: Die Selbstanzeige erfolgt anlässlich einer Nachschau, Beschau, Abfertigung oder
      Prüfung von Büchern oder Aufzeichnungen. -/
  anlassPruefung : Bool := false
  /-- § 29 Abs 3 lit c: ... und zwar nicht schon bei Beginn der Amtshandlung. -/
  nichtBeiBeginn : Bool := false
  /-- § 29 Abs 6: Die Prüfung war angemeldet oder sonst bekanntgegeben. -/
  pruefungAngemeldet : Bool := false
  /-- § 29 Abs 3 lit d: Hinsichtlich desselben Abgabenanspruchs wurde schon eine Selbstanzeige erstattet. -/
  fruehereSelbstanzeige : Bool := false
  /-- § 29 Abs 3 lit d: Es geht um Vorauszahlungen (dann kein Ausschluss). -/
  vorauszahlungen : Bool := false
  /-- Schuldform des Finanzvergehens (§ 29 Abs 3 lit c: Vorsatz; Abs 6: Vorsatz oder grobe Fahrlässigkeit). -/
  schuld : Schuldform
  /-- § 29 Abs 2: War mit der Verfehlung eine Abgabenverkürzung oder ein Einnahmenausfall verbunden? -/
  mitVerkuerzung : Bool := true
  /-- § 29 Abs 2: Die bedeutsamen Umstände wurden ohne Verzug offengelegt. -/
  umstaendeOhneVerzug : Bool := true
  /-- § 29 Abs 2: Vom Anzeiger geschuldete oder haftungshalber zu zahlende Beträge in Cent. -/
  geschuldetCent : Nat := 0
  /-- § 29 Abs 2: Davon binnen der Frist mit schuldbefreiender Wirkung entrichtet, in Cent. -/
  fristgerechtGezahltCent : Nat := 0
  /-- § 29 Abs 2 letzter Satz: Davon später wieder aufgelebte Schuld in Cent. -/
  wiederaufgelebtCent : Nat := 0
  /-- § 29 Abs 6: Summe der Mehrbeträge aller Selbstanzeigen in Cent. -/
  mehrbetragSummeCent : Nat := 0
  /-- § 29 Abs 6: Die Abgabenerhöhung wurde (unter sinngemäßer Anwendung des Abs 2) entrichtet. -/
  erhoehungEntrichtet : Bool := false
  deriving DecidableEq, Repr

/-- Gründe, aus denen keine (volle) Straffreiheit eintritt. -/
inductive Grund where
  /-- Abs 1: keine (präzise) Darlegung. -/
  | nichtDargelegt
  /-- Abs 1 Satz 2: falsche Behörde. -/
  | falscheBehoerde
  /-- Abs 1 Satz 3: Betretung auf frischer Tat. -/
  | frischeTat
  /-- Abs 3 lit a: Verfolgungshandlung war schon gesetzt. -/
  | verfolgungshandlungGesetzt
  /-- Abs 3 lit b: Tat entdeckt und dem Anzeiger bekannt. -/
  | tatEntdeckt
  /-- Abs 3 lit b zweiter Fall: Entdeckung einer Zollverletzung stand bekanntermaßen bevor. -/
  | zollentdeckungBevorstehend
  /-- Abs 3 lit c: bei Vorsatz nicht schon bei Beginn der Prüfung. -/
  | pruefungNichtBeiBeginn
  /-- Abs 3 lit d: schon einmal angezeigt. -/
  | zweiteSelbstanzeige
  /-- Abs 2: Umstände nicht ohne Verzug offengelegt. -/
  | umstaendeNichtOffengelegt
  /-- Abs 2: gar nichts fristgerecht entrichtet. -/
  | zahlungFehlt
  /-- Abs 6: die Abgabenerhöhung wurde nicht entrichtet. -/
  | abgabenerhoehungNichtEntrichtet
  deriving DecidableEq, Repr

/-- Ergebnis. „Teilweise“ ist die Straffreiheit „insoweit“ des Abs 1 und 2. -/
inductive Ergebnis where
  /-- Straffreiheit. -/
  | straffrei
  /-- Straffreiheit nur insoweit, als entrichtet wurde. -/
  | teilweiseStraffrei
  /-- Keine Straffreiheit. -/
  | nichtStraffrei (grund : Grund)
  deriving DecidableEq, Repr

/-- § 29 Abs 3 lit a: War zum Zeitpunkt der Selbstanzeige schon eine Verfolgungshandlung gesetzt? Maßgebend ist
    das Einlangen; am selben Tag zählt gegen den Anzeiger. -/
def verfolgungVorher (s : Selbstanzeige) : Bool :=
  match s.verfolgungshandlung with
  | none => false
  | some v => decide (v ≤ s.einlangen)

/-- § 29 Abs 6: Gilt die Abgabenerhöhung? Selbstanzeige anlässlich einer angemeldeten Prüfung, bei vorsätzlich
    oder grob fahrlässig begangenem Finanzvergehen. -/
def erhoehungGilt (s : Selbstanzeige) : Bool :=
  s.anlassPruefung && s.pruefungAngemeldet && (s.schuld.istVorsatz || decide (s.schuld = .grobFahrlaessig))

/-- § 29 Abs 6 Satz 2 und 3: Prozentsatz der Abgabenerhöhung nach der Summe der Mehrbeträge in Cent: 5 %,
    bei „übersteigt“ 33 000 Euro 15 %, 100 000 Euro 20 %, 250 000 Euro 30 %. -/
def erhoehungProzent (summeCent : Nat) : Nat :=
  if 25000000 < summeCent then 30
  else if 10000000 < summeCent then 20
  else if 3300000 < summeCent then 15
  else 5

/-- § 29 Abs 6: Betrag der Abgabenerhöhung in Cent (abgerundet). Der Prozentsatz hängt von der Summe
    aller Mehrbeträge ab (VwGH Ro 2022/16/0020). -/
def abgabenerhoehungSumme (summeCent : Nat) : Nat := summeCent * erhoehungProzent summeCent / 100

/-- § 29 Abs 2: Fristgerecht gezahlt und nicht wieder aufgelebt, in Cent. -/
def getilgtCent (s : Selbstanzeige) : Nat := s.fristgerechtGezahltCent - s.wiederaufgelebtCent

/-- § 29: Prüfung der Selbstanzeige: Abs 1, Abs 3, Abs 2, Abs 6 in dieser Reihenfolge. -/
def ergebnis (s : Selbstanzeige) : Ergebnis :=
  if !s.praezise then .nichtStraffrei .nichtDargelegt
  else if !s.richtigeBehoerde then .nichtStraffrei .falscheBehoerde
  else if s.frischeTat then .nichtStraffrei .frischeTat
  else if verfolgungVorher s then .nichtStraffrei .verfolgungshandlungGesetzt
  else if s.entdeckung = .bekanntEntdeckt then .nichtStraffrei .tatEntdeckt
  else if s.entdeckung = .bekanntBevorstehendZoll then .nichtStraffrei .zollentdeckungBevorstehend
  else if s.schuld.istVorsatz && s.anlassPruefung && s.nichtBeiBeginn then
    .nichtStraffrei .pruefungNichtBeiBeginn
  else if s.fruehereSelbstanzeige && !s.vorauszahlungen then .nichtStraffrei .zweiteSelbstanzeige
  else if s.mitVerkuerzung && !s.umstaendeOhneVerzug then .nichtStraffrei .umstaendeNichtOffengelegt
  else if s.mitVerkuerzung && 0 < s.geschuldetCent && getilgtCent s = 0 then
    .nichtStraffrei .zahlungFehlt
  else if erhoehungGilt s && !s.erhoehungEntrichtet then .nichtStraffrei .abgabenerhoehungNichtEntrichtet
  else if s.mitVerkuerzung && getilgtCent s < s.geschuldetCent then .teilweiseStraffrei
  else .straffrei

/-- § 29 mit § 265 Abs 1w: Ergebnis nur für Selbstanzeigen, die ab 1. Oktober 2014 einlangen; für frühere `none`. -/
def ergebnisAm (s : Selbstanzeige) : Option Ergebnis :=
  match Geltung.fassungSelbstanzeige (AustrianLawLean.AVG.Fristen.Datum.ofTag s.einlangen) with
  | .neues => some (ergebnis s)
  | .altes => none

/-- Befund (OGH RS0106202: alle Voraussetzungen strikt): Straffreiheit setzt Darlegung, die richtige Behörde,
    keine Betretung, keine frühere Verfolgungshandlung und keine bekannte Entdeckung voraus. -/
theorem straffrei_setzt_alles_voraus (s : Selbstanzeige) (h : ergebnis s = .straffrei) :
    s.praezise = true ∧ s.richtigeBehoerde = true ∧ s.frischeTat = false ∧ verfolgungVorher s = false ∧
    s.entdeckung = .keineBekannte := by
  revert h
  unfold ergebnis
  cases s.praezise <;> cases s.richtigeBehoerde <;> cases s.frischeTat <;> cases verfolgungVorher s <;>
    cases s.entdeckung <;> simp

/-- Befund (§ 29 Abs 3 lit c): Bei Vorsatz und einer Selbstanzeige anlässlich einer Prüfung, die nicht schon
    bei Beginn der Amtshandlung erstattet wird, tritt nie Straffreiheit ein (auch nicht teilweise). -/
theorem pruefung_nie_straffrei_ohne_beginn (s : Selbstanzeige) (hv : s.schuld.istVorsatz = true)
    (hp : s.anlassPruefung = true) (hb : s.nichtBeiBeginn = true) :
    ergebnis s ≠ .straffrei ∧ ergebnis s ≠ .teilweiseStraffrei := by
  unfold ergebnis
  cases s.praezise <;> cases s.richtigeBehoerde <;> cases s.frischeTat <;> cases verfolgungVorher s <;>
    cases s.entdeckung <;> simp [hv, hp, hb]

/-- Befund (OGH RS0086250): Maßgebend ist das Einlangen: Verfolgungshandlung am 10., Postaufgabe am 9.,
    Einlangen am 11.: zu spät; Einlangen am 9. (vor der Verfolgungshandlung): rechtzeitig. -/
theorem einlangen_massgeblich :
    ergebnis { einlangen := 11, entdeckung := .keineBekannte, verfolgungshandlung := some 10, schuld := .vorsatz }
      = .nichtStraffrei .verfolgungshandlungGesetzt ∧
    ergebnis { einlangen := 9, entdeckung := .keineBekannte, verfolgungshandlung := some 10, schuld := .vorsatz } = .straffrei := by
  decide

/-- Hilfssatz: Der Prozentsatz wächst mit der Summe der Mehrbeträge. -/
theorem erhoehungProzent_monoton (a b : Nat) (h : a ≤ b) : erhoehungProzent a ≤ erhoehungProzent b := by
  unfold erhoehungProzent
  repeat' split
  all_goals omega

/-- Befund: Die Abgabenerhöhung ist trotz der Stufen monoton: eine größere Summe der Mehrbeträge kostet nie
    weniger. -/
theorem erhoehung_monoton (a b : Nat) (h : a ≤ b) : abgabenerhoehungSumme a ≤ abgabenerhoehungSumme b := by
  unfold abgabenerhoehungSumme
  exact Nat.div_le_div_right (Nat.mul_le_mul h (erhoehungProzent_monoton a b h))

/-- Befund (Grenze „übersteigt“): Genau 33 000, 100 000 und 250 000 Euro gehören noch zur niedrigeren Stufe;
    ein Cent mehr führt in die nächste. -/
theorem stufen_grenzen :
    erhoehungProzent 0 = 5 ∧ erhoehungProzent 3300000 = 5 ∧ erhoehungProzent 3300001 = 15 ∧
    erhoehungProzent 10000000 = 15 ∧ erhoehungProzent 10000001 = 20 ∧
    erhoehungProzent 25000000 = 20 ∧ erhoehungProzent 25000001 = 30 := by
  decide

/-- Befund: Bei 33 000 Euro Mehrbetrag betragen die 5 % genau 1 650 Euro, ein Cent mehr führt zu 15 %, das
    sind 4 950 Euro (abgerundet 495 000 Cent): fast das Dreifache. -/
theorem sprung_bei_33000 :
    abgabenerhoehungSumme 3300000 = 165000 ∧ abgabenerhoehungSumme 3300001 = 495000 := by
  decide

/-- Befund (§ 29 Abs 6): Bei leichter Fahrlässigkeit gilt die Abgabenerhöhung nie. -/
theorem leicht_fahrlaessig_keine_erhoehung (s : Selbstanzeige) (h : s.schuld = .leichtFahrlaessig) :
    erhoehungGilt s = false := by
  simp [erhoehungGilt, h, Schuldform.istVorsatz]

/-- § 29 Abs 5: Die Selbstanzeige wirkt für den Anzeiger und die Personen, für die sie erstattet wird,
    für niemanden sonst. -/
def wirktFuer (anzeiger : Nat) (fuerWen : List Nat) (person : Nat) : Bool :=
  decide (person = anzeiger) || fuerWen.contains person

/-- Befund: Die Wirkung erreicht nur den Anzeiger und die genannten Personen. -/
theorem wirkt_nur_fuer_genannte (anzeiger : Nat) (fuerWen : List Nat) (person : Nat)
    (h : wirktFuer anzeiger fuerWen person = true) : person = anzeiger ∨ person ∈ fuerWen := by
  simp only [wirktFuer, Bool.or_eq_true, decide_eq_true_eq, List.contains_iff_mem] at h
  exact h

/-! ## Nicht-Leerheit: jeder Ausgang kommt vor -/

/-- Beispiele für alle Ausgänge: Straffreiheit, teilweise Straffreiheit und jeder Grund der Ablehnung. -/
theorem beispiele_ergebnis :
    let b : Selbstanzeige := { einlangen := 100, entdeckung := .keineBekannte, schuld := .vorsatz, geschuldetCent := 1000000,
                               fristgerechtGezahltCent := 1000000 }
    ergebnis b = .straffrei ∧
    ergebnis { b with fristgerechtGezahltCent := 400000 } = .teilweiseStraffrei ∧
    ergebnis { b with praezise := false } = .nichtStraffrei .nichtDargelegt ∧
    ergebnis { b with richtigeBehoerde := false } = .nichtStraffrei .falscheBehoerde ∧
    ergebnis { b with frischeTat := true } = .nichtStraffrei .frischeTat ∧
    ergebnis { b with verfolgungshandlung := some 50 } = .nichtStraffrei .verfolgungshandlungGesetzt ∧
    ergebnis { b with entdeckung := .bekanntEntdeckt } = .nichtStraffrei .tatEntdeckt ∧
    ergebnis { b with entdeckung := .bekanntBevorstehendZoll } = .nichtStraffrei .zollentdeckungBevorstehend ∧
    ergebnis { b with anlassPruefung := true, nichtBeiBeginn := true }
      = .nichtStraffrei .pruefungNichtBeiBeginn ∧
    ergebnis { b with fruehereSelbstanzeige := true } = .nichtStraffrei .zweiteSelbstanzeige ∧
    ergebnis { b with fruehereSelbstanzeige := true, vorauszahlungen := true } = .straffrei ∧
    ergebnis { b with umstaendeOhneVerzug := false } = .nichtStraffrei .umstaendeNichtOffengelegt ∧
    ergebnis { b with fristgerechtGezahltCent := 0 } = .nichtStraffrei .zahlungFehlt ∧
    ergebnis { b with anlassPruefung := true, pruefungAngemeldet := true, mehrbetragSummeCent := 1000000 }
      = .nichtStraffrei .abgabenerhoehungNichtEntrichtet ∧
    ergebnis { b with anlassPruefung := true, pruefungAngemeldet := true, mehrbetragSummeCent := 1000000,
                      erhoehungEntrichtet := true } = .straffrei ∧
    ergebnis { b with anlassPruefung := true, pruefungAngemeldet := true, schuld := .leichtFahrlaessig }
      = .straffrei := by
  decide

/-- **Befund (§ 29 Abs 2 letzter Satz):** Von 10 000 Euro leben 4 000 wieder auf: nur noch teilweise straffrei; leben alle wieder auf, gar nicht. -/
theorem wiederaufleben_faelle :
    let b : Selbstanzeige := { einlangen := 100, entdeckung := .keineBekannte, schuld := .vorsatz, geschuldetCent := 1000000, fristgerechtGezahltCent := 1000000 }
    ergebnis { b with wiederaufgelebtCent := 400000 } = .teilweiseStraffrei ∧ ergebnis { b with wiederaufgelebtCent := 1000000 } = .nichtStraffrei .zahlungFehlt := by
  decide

/-- Grenztage des § 265 Abs 1w: Eine am 30. September 2014 eingelangte Selbstanzeige beurteilt das Modell nicht. -/
theorem ergebnis_grenztage :
    ergebnisAm { einlangen := tagNr 2014 10 1, entdeckung := .keineBekannte, schuld := .vorsatz } = some .straffrei ∧ ergebnisAm { einlangen := tagNr 2014 9 30, entdeckung := .keineBekannte, schuld := .vorsatz } = none := by
  decide +kernel

/-- Randfälle: Eine Erleichterung für einen Monat verlängert nichts; am selben Tag zählt die Verfolgungshandlung gegen den Anzeiger; auch ein Cent offene Schuld muss gezahlt sein. -/
theorem randfaelle_selbstanzeige :
    let b : Selbstanzeige := { einlangen := 100, entdeckung := .keineBekannte, schuld := .vorsatz }
    fristMonate (some 1) = 1 ∧ ergebnis { b with verfolgungshandlung := some 100 } = .nichtStraffrei .verfolgungshandlungGesetzt ∧ ergebnis { b with geschuldetCent := 1 } = .nichtStraffrei .zahlungFehlt := by
  decide

end AustrianLawLean.FinStrG.Selbstanzeige
