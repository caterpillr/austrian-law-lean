import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kraftfahrlinien: Fahrzeuge, Zwischenprüfung, Leiter des Betriebsdienstes, Meldepflichten, Beschwerden (§§ 32b, 39 bis 42, 47 KflG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 32b (`NOR40170323`, ab 28. Mai 2015), § 39 (`NOR40242630`, ab 18. März 2022), § 40 (`NOR40147486`, ab 14. Februar 2013),
§ 41 (`NOR40147487`, ab 14. Februar 2013), § 42 (`NOR40270591`, ab 25. Juli 2025), § 47 (`NOR40270600`, ab 24. Oktober 2025).

Zitate:
* **§ 32b Abs 2 KflG:** „Eine Beschwerde gemäß Abs. 1 kann bei der Agentur für Passagier- und Fahrgastrechte eingebracht werden, nachdem der Fahrgast den Berechtigungsinhaber gemäß Artikel 27 der Verordnung (EU) Nr. 181/2011
  befasst hat und es zu keiner Einigung gekommen ist oder binnen drei Monaten nach Eingang der Beschwerde keine endgültige Beantwortung durch den Berechtigungsinhaber erfolgte.“
* **§ 39 Abs 2 KflG:** „Als Linienfahrzeuge kommen in Betracht:“ „Omnibusse mit Ausnahme von Oberleitungsomnibussen,“ „im innerstaatlichen Kraftfahrlinienverkehr sowie im grenzüberschreitenden Kraftfahrlinienverkehr, der
  innerhalb der Grenzzone betrieben wird, in Ausnahmefällen auch Fahrzeuge des Personenbeförderungsgewerbes mit Pkw (Taxi) auf Grund besonderer Bewilligung durch die Konzessionsbehörde. Als Grenzzone wird ein Gebiet
  bezeichnet, das einen Radius von jeweils 30 km ab der Grenzübertrittstelle umfasst.“
* **§ 40 Abs 3 und 4 KflG:** „Vorübergehend außer Verkehr gesetzte Fahrzeuge sind vor erneuter Inbetriebnahme einer Zwischenüberprüfung zu unterziehen, wenn die letzte Zwischenüberprüfung länger als drei Monate zurückliegt.“
  „Werden bei der Zwischenprüfung Mängel festgestellt, die die Verkehrssicherheit beeinträchtigen, so darf das Fahrzeug vor deren Behebung nicht in Betrieb genommen werden.“
* **§ 41 Abs 2 KflG:** „wenn die Aufsichtsbehörde dies zur Wahrung der Sicherheit des Kraftfahrlinienbetriebes anordnet;“ „wenn im Linienbetrieb mehr als 40 Fahrzeuge regelmäßig verwendet werden und der Unternehmer oder
  der Verkehrsleiter nicht selbst die Voraussetzungen des Abs. 3 erfüllt.“
* **§ 42 Abs 1 und 3 KflG:** „Unfälle im Linienbetrieb, bei denen eine Person getötet oder schwer verletzt worden ist;“ „Betriebsstörungen von mehr als 24 Stunden;“ „die Unternehmerin bzw. der Unternehmer oder die
  Verkehrsleiterin bzw. der Verkehrsleiter hat der Aufsichtsbehörde bis Ende Februar für das abgelaufene Kalenderjahr Meldung zu machen“
* **§ 47 Abs 8 KflG:** „Der Unternehmer haftet für die über die von ihm beschäftigten Lenker und Verkehrsleiter verhängten Geldstrafen, sonstige in Geld bemessene Unrechtsfolgen und die Verfahrenskosten zur ungeteilten Hand.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit dem Namensende `Am` und jene mit Datum geben vor dem Beginn der modellierten Fassung `none`; frühere Fassungen sind nicht modelliert. Die Funktionen ohne Datum bilden den Wortlaut der am 28. Dezember 2026
geltenden Fassung ab. Die Übergangsbestimmungen (§§ 52 und 53: alte Konzessionen und Anträge) sind nicht modelliert.

## Rechtsprechung

Die Normsuche im RIS (`KflG 1999 §32b`, `§39` bis `§42`; VwGH, 28. 12. 2026) fand keinen Rechtssatz. Eine Wortsuche mit ‚§ 39‘ liefert Entscheidungen; ihre Texte sind nicht gelesen, ihre Aussagen hier nicht verwendet.

## Annahmen (Lesart)

* **Drei Monate (§ 40 Abs 3):** „länger als drei Monate“: Am Tag drei Monate nach der letzten Überprüfung noch nicht länger, am Tag danach länger. Eine Verschiebung des Endes (Wochenende) gibt es nicht: Es ist ein bloßer
  Zeitablauf vor der Inbetriebnahme (Gegenlesart: § 903 ABGB).
* **Drei Monate (§ 32b Abs 2):** Ob sich das Ende auf den nächsten Werktag verschiebt, ist offen (`Ende.offen`).
* **„zu keiner Einigung gekommen“ (§ 32b Abs 2):** gelesen als ‚die Einigung ist gescheitert‘ (Eingabe `einigungGescheitert`). Gegenlesart: Schon das bloße Fehlen einer Einigung genügt; dann liefe die Alternative mit den
  drei Monaten leer.
* **Ende Februar (§ 42 Abs 3):** Ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt, ist offen (`endeAvgOderArt5`).
* **§ 41 Abs 2 Z 2:** „die Voraussetzungen des Abs. 3“ wird auf Abs 3 Z 2 bezogen (den Fall des Abs 2).

## Befunde

* **40 Fahrzeuge reichen noch nicht (`leiter_ab_41_fahrzeugen`):** Ohne Anordnung ist ein Leiter des Betriebsdienstes erst bei mehr als 40 regelmäßig verwendeten Fahrzeugen zu bestellen.
* **§ 47 Abs 8 nennt nur Lenker und Verkehrsleiter (`haftung_nur_lenker_und_verkehrsleiter`):** Über andere Personen sagt Abs 8 nichts; eine Haftung aus anderen Vorschriften (etwa § 9 Abs 7 VStG) ist nicht geprüft.
* **Ein Taxi ohne besondere Bewilligung ist nie Linienfahrzeug (`taxi_nur_mit_bewilligung`).**

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „jeden dritten Monat“ (§ 40 Abs 1) kann ‚in jedem dritten Kalendermonat‘ oder ‚in Abständen von höchstens drei Monaten‘ heißen; das Modell rechnet Abs 1 nicht.

## Nicht modelliert

* § 39 Abs 1, 3 und 4 (Beschaffenheit, Anhänger, Fahrzielanzeige), § 43 (Fahrdienst), § 44 (Befolgung der Beförderungsbedingungen).
* § 42 Abs 2 (Durchschrift der Verkehrsunfallsanzeige).
* § 40 Abs 2 (Wagenbuch), § 41 Abs 4 und 5 (Genehmigung, Bereichsleiter), § 32b Abs 1 und 3 bis 7 (Verfahren).
* § 47 Abs 1, 3, 5, 9 und 10: Modul `AustrianLawLean.KflG.Betrieb`; Abs 6, 7 und 11.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32b, 39 bis 42 und 47 Abs 2, 4, 8 KflG (Beschwerde an die Agentur, Linienfahrzeuge, Zwischenprüfung, Leiter des Betriebsdienstes, Meldepflichten, Strafrahmen und Haftung des Unternehmers) | `leiter_ab_41_fahrzeugen`, `taxi_nur_mit_bewilligung`, `haftung_nur_lenker_und_verkehrsleiter`

namespace AustrianLawLean.KflG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Linienfahrzeuge (§ 39 Abs 2) -/

/-- Die Fassung des § 39 gilt ab dem 18. März 2022. -/
def fassung39 : Datum := ⟨2022, 3, 18⟩

/-- Fahrzeugarten rund um § 39 Abs 2. -/
inductive Fahrzeug where
  | omnibus
  | oberleitungsomnibus
  | omnibusanhaenger
  | gelenkkraftfahrzeug
  /-- Z 4: Taxi mit Pkw. -/
  | taxi
  deriving DecidableEq, Repr

/-- Ergebnis nach § 39 Abs 2. „Kommt in Betracht“ heißt nicht zugelassen: Abs 1 verlangt weiteres (etwa nach dem KFG 1967). -/
inductive Eignung where
  | kommtInBetracht
  | kommtNichtInBetracht
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 2 KflG. `grenzueberschreitend`: die Linie führt über die Grenze; `weitesterAbstandM`: die größte Entfernung des Betriebs von der Grenzübertrittstelle in Metern. -/
def alsLinienfahrzeug (stichtag : Datum) (f : Fahrzeug) (grenzueberschreitend : Bool) (weitesterAbstandM : Nat) (ausnahmefall : Wertung) (besondereBewilligung : Bool) : Option Eignung :=
  if !(Datum.le fassung39 stichtag) then none
  else some (match f with
    | .omnibus | .omnibusanhaenger | .gelenkkraftfahrzeug => .kommtInBetracht
    | .oberleitungsomnibus => .kommtNichtInBetracht
    | .taxi =>
      if (!grenzueberschreitend || decide (weitesterAbstandM ≤ 30000)) && besondereBewilligung then
        (match ausnahmefall with | .ja => .kommtInBetracht | .nein => .kommtNichtInBetracht | .offen => .offen)
      else .kommtNichtInBetracht)

/-- Ohne besondere Bewilligung ist ein Taxi nie Linienfahrzeug. -/
theorem taxi_nur_mit_bewilligung (t : Datum) (g : Bool) (m : Nat) (a : Wertung) (h : Datum.le fassung39 t = true) :
    alsLinienfahrzeug t .taxi g m a false = some .kommtNichtInBetracht := by
  simp [alsLinienfahrzeug, h]

/-- Grenzzone: 30 km liegen noch darin, 30,001 km nicht; innerstaatlich kommt es auf den Abstand nicht an. -/
theorem grenzzone_grenze :
    alsLinienfahrzeug ⟨2026, 3, 1⟩ .taxi true 30000 .ja true = some .kommtInBetracht ∧ alsLinienfahrzeug ⟨2026, 3, 1⟩ .taxi true 30001 .ja true = some .kommtNichtInBetracht ∧
    alsLinienfahrzeug ⟨2026, 3, 1⟩ .taxi false 30001 .ja true = some .kommtInBetracht ∧ alsLinienfahrzeug ⟨2026, 3, 1⟩ .taxi false 0 .offen true = some .offen ∧
    alsLinienfahrzeug ⟨2022, 3, 17⟩ .omnibus false 0 .ja false = none ∧ alsLinienfahrzeug ⟨2022, 3, 18⟩ .oberleitungsomnibus false 0 .ja false = some .kommtNichtInBetracht := by decide

/-! ## Zwischenprüfung (§ 40 Abs 3 und 4) -/

/-- Die Fassung des § 40 gilt ab dem 14. Februar 2013. -/
def fassung40 : Datum := ⟨2013, 2, 14⟩

/-- § 40 Abs 3 Satz 1 KflG: Braucht ein vorübergehend außer Verkehr gesetztes Fahrzeug vor der Inbetriebnahme eine Zwischenüberprüfung? `false` heißt nur: nicht nach Abs 3; die Zwischenüberprüfung nach § 40 Abs 1 bleibt. -/
def pruefungVorInbetriebnahme (letzte inbetriebnahme : Datum) : Option Bool :=
  if !(Datum.le fassung40 inbetriebnahme) then none
  else some (Datum.lt (letzte.plusMonate 3) inbetriebnahme)

/-- § 40 Abs 4 KflG: Darf das Fahrzeug nach einer Zwischenprüfung in Betrieb genommen werden? Nur das Verbot des Abs 4 ist geprüft, nicht andere Vorschriften. -/
def inbetriebnahmeNachAbs4Gesperrt (sicherheitsrelevanterMangel behoben : Bool) : Bool := sicherheitsrelevanterMangel && !behoben

/-- Genau drei Monate sind nicht „länger als drei Monate“; ein Tag mehr ist es. Monatsende: Nach einer Prüfung am 30. November endet die Frist am 28. Februar. -/
theorem dreimonate_grenzen :
    pruefungVorInbetriebnahme ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some false ∧ pruefungVorInbetriebnahme ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some true ∧
    pruefungVorInbetriebnahme ⟨2025, 11, 30⟩ ⟨2026, 2, 28⟩ = some false ∧ pruefungVorInbetriebnahme ⟨2025, 11, 30⟩ ⟨2026, 3, 1⟩ = some true := by decide

example : inbetriebnahmeNachAbs4Gesperrt true false = true ∧ inbetriebnahmeNachAbs4Gesperrt true true = false ∧ inbetriebnahmeNachAbs4Gesperrt false false = false := by decide

/-! ## Leiter des Betriebsdienstes (§ 41) -/

/-- Die Ausbildung einer Person, soweit § 41 Abs 3 sie nennt. -/
structure Qualifikation where
  mechanikerAusbildung : Bool
  lenkberechtigungD : Bool
  tuOderHtlAbschluss : Bool
  fachpraxisMonate : Nat
  ausbildungKlasseD : Bool

/-- § 41 Abs 3 Z 1 KflG (freiwillige Bestellung). -/
def qualifiziertFreiwillig (q : Qualifikation) : Bool := q.mechanikerAusbildung || q.lenkberechtigungD

/-- § 41 Abs 3 Z 2 KflG (verpflichtende Bestellung). -/
def qualifiziertPflicht (q : Qualifikation) : Bool := q.tuOderHtlAbschluss && decide (36 ≤ q.fachpraxisMonate) && q.ausbildungKlasseD

/-- § 41 Abs 2 KflG: Muss ein Leiter des Betriebsdienstes bestellt werden? `selbstQualifiziert`: Unternehmer oder Verkehrsleiter erfüllt Abs 3 selbst. -/
def leiterZuBestellen (anordnung : Bool) (fahrzeuge : Nat) (selbstQualifiziert : Bool) : Bool :=
  anordnung || (decide (40 < fahrzeuge) && !selbstQualifiziert)

/-- Ohne Anordnung entsteht die Pflicht genau ab 41 Fahrzeugen und ohne eigene Qualifikation. -/
theorem leiter_ab_41_fahrzeugen (n : Nat) (s : Bool) : leiterZuBestellen false n s = true ↔ 40 < n ∧ s = false := by
  cases s <;> simp [leiterZuBestellen]

/-- Muster: HTL-Abschluss, drei Jahre Praxis, Ausbildung Klasse D. -/
def musterQualifikation : Qualifikation := ⟨false, false, true, 36, true⟩

example : qualifiziertPflicht musterQualifikation = true ∧ qualifiziertPflicht { musterQualifikation with fachpraxisMonate := 35 } = false ∧
    qualifiziertFreiwillig musterQualifikation = false ∧ qualifiziertFreiwillig { musterQualifikation with lenkberechtigungD := true } = true := by decide
example : leiterZuBestellen false 40 false = false ∧ leiterZuBestellen false 41 false = true ∧ leiterZuBestellen false 41 true = false ∧ leiterZuBestellen true 1 true = true := by decide

/-! ## Meldepflichten (§ 42) -/

/-- Ein Ereignis, das § 42 Abs 1 nennt oder nicht. -/
inductive Ereignis where
  /-- Z 1: Unfall im Linienbetrieb. -/
  | unfall (getoetetOderSchwerVerletzt : Bool) (besondereBedeutung : Wertung)
  /-- Z 2: Betriebsstörung mit Dauer in Minuten. -/
  | stoerung (minuten : Nat) (besondereBedeutung : Wertung)
  /-- Z 3: sonstiges Betriebsvorkommnis. -/
  | vorkommnis (besondereBedeutung : Wertung)
  /-- Z 4: sonstiger Umstand hinsichtlich bedienter Haltestellen. -/
  | haltestelle (besondereBedeutung : Wertung)
  /-- Z 5: Beginn oder Ende der Miete eines Fahrzeugs der genannten Klassen (M2, M3, O1 bis O4). -/
  | miete (klasseM2M3OderO : Bool)
  deriving DecidableEq, Repr

/-- § 42 Abs 1 KflG: Ist das Ereignis der Aufsichtsbehörde anzuzeigen? Ein Unfall oder eine Störung, die Z 1 oder Z 2 nicht erreicht, kann nach Z 3 („besondere Bedeutung“) anzuzeigen sein. -/
def anzuzeigen : Ereignis → Wertung
  | .unfall s w => Wertung.oder (Wertung.ofBool s) w
  | .stoerung m w => Wertung.oder (Wertung.ofBool (decide (24 * 60 < m))) w
  | .vorkommnis w => w
  | .haltestelle w => w
  | .miete k => Wertung.ofBool k

/-- Das Ende der Frist des § 42 Abs 3: Ende Februar des Folgejahres. -/
def meldungEnde (kalenderjahr : Nat) : Ende :=
  endeAvgOderArt5 ⟨kalenderjahr + 1, 2, Datum.tageImMonat (kalenderjahr + 1) 2⟩

/-- § 42 Abs 3 KflG: Ist die Jahresmeldung zum internationalen Linienverkehr am Tag `tag` rechtzeitig? Die Fassung gilt seit 25. Juli 2025; für Kalenderjahre vor 2025 `none`. -/
def jahresmeldungRechtzeitig (kalenderjahr : Nat) (tag : Datum) : Option Wertung :=
  if kalenderjahr < 2025 || Datum.lt tag ⟨2000, 1, 1⟩ then none else some ((meldungEnde kalenderjahr).rechtzeitig (Datum.toTag tag))

/-- Für 2026 endet die Frist am Sonntag, 28. Februar 2027: nach beiden Regeln rechtzeitig noch am Montag, 1. März, am 2. März verspätet. Für 2027 gilt der 29. Februar 2028 (Schaltjahr). -/
theorem jahresmeldung_grenzen :
    jahresmeldungRechtzeitig 2026 ⟨2027, 2, 28⟩ = some .ja ∧ jahresmeldungRechtzeitig 2026 ⟨2027, 3, 1⟩ = some .ja ∧ jahresmeldungRechtzeitig 2026 ⟨2027, 3, 2⟩ = some .nein ∧
    jahresmeldungRechtzeitig 2027 ⟨2028, 2, 29⟩ = some .ja ∧ jahresmeldungRechtzeitig 2027 ⟨2028, 3, 1⟩ = some .nein ∧
    jahresmeldungRechtzeitig 2024 ⟨2025, 2, 1⟩ = none := by decide +kernel

example : anzuzeigen (.stoerung 1440 .nein) = .nein ∧ anzuzeigen (.stoerung 1441 .nein) = .ja ∧ anzuzeigen (.stoerung 1440 .offen) = .offen ∧ anzuzeigen (.unfall true .nein) = .ja ∧ anzuzeigen (.unfall false .nein) = .nein ∧
    anzuzeigen (.vorkommnis .offen) = .offen ∧ anzuzeigen (.miete false) = .nein := by decide

/-! ## Beschwerde an die Agentur (§ 32b Abs 2) -/

/-- § 32b Abs 1 und 2 KflG: Kann die Beschwerde am Tag `tag` eingebracht werden? `verstossGegenVO181`: die Beschwerde wird wegen eines behaupteten Verstoßes gegen ein Ge- oder Verbot der VO (EU)
Nr. 181/2011 geführt (Abs 1); `befasst`: der Fahrgast hat den Berechtigungsinhaber befasst; `einigungGescheitert`: es ist zu keiner Einigung gekommen;
`eingang`: Tag des Eingangs der Beschwerde beim Unternehmen; `antwortAm`: Tag der endgültigen Beantwortung (`none`: keine). Nach Ablauf der drei Monate ohne Antwort in der Frist ist sie zulässig; eine spätere Antwort ändert daran nichts, eine Antwort zwischen rechnerischem und verschobenem Ende ist offen. -/
def beschwerdeZulaessig (verstossGegenVO181 : Wertung) (befasst einigungGescheitert : Bool) (antwortAm : Option Datum) (eingang tag : Datum) : Option Wertung :=
  if !(Datum.le ⟨2015, 5, 28⟩ eingang) || Datum.lt tag ⟨2000, 1, 1⟩ then none else
  let t := Datum.toTag (eingang.plusMonate 3)
  let ende := Ende.aus t (Regel.zivilrecht.ende argKalender t).spaet
  some (Wertung.und verstossGegenVO181 (Wertung.und (Wertung.ofBool befasst) (Wertung.oder (Wertung.ofBool einigungGescheitert) (Wertung.und (match antwortAm with | none => Wertung.ja | some a => (ende.rechtzeitig (Datum.toTag a)).nicht) (ende.rechtzeitig (Datum.toTag tag)).nicht))))

/-- Eingang am 10. März 2026: Am 10. Juni ist die Frist noch offen, am 11. Juni darf man sich beschweren. Ohne Befassung des Unternehmens oder ohne behaupteten Verstoß gegen die Verordnung nie. Vor der Fassung `none`. -/
theorem fahrgastbeschwerde_grenzen :
    beschwerdeZulaessig .ja true false none ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some .nein ∧ beschwerdeZulaessig .ja true false none ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some .ja ∧
    beschwerdeZulaessig .ja true true (some ⟨2026, 3, 15⟩) ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ = some .ja ∧
    beschwerdeZulaessig .ja true false (some ⟨2026, 6, 10⟩) ⟨2026, 3, 10⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    beschwerdeZulaessig .ja true false (some ⟨2026, 7, 10⟩) ⟨2026, 3, 10⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    beschwerdeZulaessig .ja false true none ⟨2026, 3, 10⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    beschwerdeZulaessig .nein true true none ⟨2026, 3, 10⟩ ⟨2026, 9, 1⟩ = some .nein ∧ beschwerdeZulaessig .offen true true none ⟨2026, 3, 10⟩ ⟨2026, 9, 1⟩ = some .offen ∧
    beschwerdeZulaessig .ja true true none ⟨2015, 5, 27⟩ ⟨2016, 1, 1⟩ = none := by decide +kernel

/-! ## Strafrahmen und Haftung (§ 47 Abs 2, 4 und 8) -/

/-- Die Fassung des § 47 gilt ab dem 24. Oktober 2025. -/
def fassung47 : Datum := ⟨2025, 10, 24⟩

/-- Die hier modellierten Verwaltungsübertretungen. -/
inductive Uebertretung where
  /-- Abs 2: Reisevermittler, Reiseveranstalter, Fahrscheinverkäufer, Busbahnhofbetreiber gegen die VO (EU) 181/2011. -/
  | fahrgastrechte
  /-- Abs 4: Verstoß gegen eine Verordnung nach § 46 Abs 1 Z 1 lit c; `gefaehrdet`: die öffentliche Sicherheit wird dadurch gefährdet. -/
  | verordnung (gefaehrdet : Bool)
  deriving DecidableEq, Repr

/-- § 47 Abs 2 und 4 KflG: der Strafrahmen in Cent; `none`, wenn der Tatbestand nicht erfüllt ist (bei Abs 4 ohne Gefährdung) oder vor der Fassung. -/
def rahmen (stichtag : Datum) : Uebertretung → Option (Nat × Nat)
  | u => if !(Datum.le fassung47 stichtag) then none
    else match u with
      | .fahrgastrechte => some (72600, 726700)
      | .verordnung g => if g then some (72600, 726700) else none

/-- Wen der Unternehmer beschäftigt. -/
inductive Rolle where
  | lenker
  | verkehrsleiter
  | andere
  deriving DecidableEq, Repr

/-- § 47 Abs 8 KflG: Haftet der Unternehmer zur ungeteilten Hand für die Strafen und Kosten? Für andere Rollen sagt Abs 8 nichts (`none`). -/
def haftungUnternehmer (stichtag : Datum) (r : Rolle) (vomUnternehmerBeschaeftigt : Bool) : Option Bool :=
  if !(Datum.le fassung47 stichtag) then none
  else match r with
    | .andere => none
    | .lenker | .verkehrsleiter => if vomUnternehmerBeschaeftigt then some true else none

/-- Ein „ja“ gibt das Modell nach Abs 8 nur für beschäftigte Lenker und Verkehrsleiter. -/
theorem haftung_nur_lenker_und_verkehrsleiter (t : Datum) (r : Rolle) (b : Bool) (h : haftungUnternehmer t r b = some true) : r ≠ .andere ∧ b = true := by
  unfold haftungUnternehmer at h
  split at h
  · contradiction
  · cases r <;> cases b <;> simp_all

example : rahmen ⟨2026, 3, 1⟩ .fahrgastrechte = some (72600, 726700) ∧ rahmen ⟨2026, 3, 1⟩ (.verordnung true) = some (72600, 726700) ∧ rahmen ⟨2026, 3, 1⟩ (.verordnung false) = none ∧
    rahmen ⟨2025, 10, 23⟩ .fahrgastrechte = none := by decide
example : haftungUnternehmer ⟨2026, 3, 1⟩ .lenker true = some true ∧ haftungUnternehmer ⟨2026, 3, 1⟩ .verkehrsleiter true = some true ∧ haftungUnternehmer ⟨2026, 3, 1⟩ .andere true = none := by decide

/-! ## Stichtag für §§ 40 bis 42

§ 40 und § 41 gelten in dieser Fassung seit 14. Februar 2013, § 42 seit 25. Juli 2025. -/

/-- Ein Ergebnis gilt nur ab dem Beginn der modellierten Fassung; für frühere Tage `none`. -/
def seit {α : Type} (beginn stichtag : Datum) (ergebnis : α) : Option α :=
  if Datum.le beginn stichtag then some ergebnis else none

/-- § 40 Abs 4 KflG am Stichtag. -/
def inbetriebnahmeGesperrtAm (stichtag : Datum) (sicherheitsrelevanterMangel behoben : Bool) : Option Bool :=
  seit fassung40 stichtag (inbetriebnahmeNachAbs4Gesperrt sicherheitsrelevanterMangel behoben)

/-- § 41 Abs 2 KflG am Stichtag. -/
def leiterZuBestellenAm (stichtag : Datum) (anordnung : Bool) (fahrzeuge : Nat) (selbstQualifiziert : Bool) : Option Bool :=
  seit ⟨2013, 2, 14⟩ stichtag (leiterZuBestellen anordnung fahrzeuge selbstQualifiziert)

/-- § 42 Abs 1 KflG; `stichtag` ist der Tag des Ereignisses. -/
def anzuzeigenAm (stichtag : Datum) (e : Ereignis) : Option Wertung := seit ⟨2025, 7, 25⟩ stichtag (anzuzeigen e)

example : inbetriebnahmeGesperrtAm ⟨2013, 2, 13⟩ true false = none ∧ leiterZuBestellenAm ⟨2013, 2, 14⟩ false 41 false = some true := by decide
example : anzuzeigenAm ⟨2025, 7, 24⟩ (.miete true) = none ∧ anzuzeigenAm ⟨2025, 7, 25⟩ (.miete true) = some .ja := by decide

/- Anwendungen der allgemeinen Sätze. -/
example : alsLinienfahrzeug ⟨2026, 3, 1⟩ .taxi false 0 .ja false = some .kommtNichtInBetracht := taxi_nur_mit_bewilligung _ _ _ _ (by decide)
example : leiterZuBestellen false 41 false = true := (leiter_ab_41_fahrzeugen 41 false).2 ⟨by decide, rfl⟩
example : Rolle.lenker ≠ .andere ∧ true = true := haftung_nur_lenker_und_verkehrsleiter ⟨2026, 3, 1⟩ .lenker true (by decide)

end AustrianLawLean.KflG.Pflichten
