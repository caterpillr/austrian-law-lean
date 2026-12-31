import AustrianLawLean.Kammern.Disziplinarfristen

/-!
# Verfolgungsverjährung und Tilgung der Disziplinarstrafen der Tierärztekammer (§§ 62, 65 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer 20007942), geltende Fassung am 31. Dezember 2026. Dokumentnummern:
§ 62 (`NOR40141879`, 15. August 2012), § 65 (`NOR40141882`, 15. August 2012). Das RIS führt für beide keine frühere Fassung.
Gelesen: die Einzelbestimmungen im Zwischenspeicher und die Gesamtfassung; §§ 61 bis 87 im Wortlaut, §§ 1 bis 60 nur die Überschriften.

Zitate (wörtlich, Auszug):
* § 62 Abs 1 Z 1: „innerhalb eines Jahres ab Kenntnis des Disziplinaranwaltes von dem einem Disziplinarvergehen zugrundeliegenden Sachverhalt“
* § 62 Abs 1 Z 2: „innerhalb von fünf Jahren nach der Beendigung eines disziplinären Verhaltens“
* § 65 Abs 2 Z 1: „bei einem schriftlichen Verweis ein Jahr ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 2 Z 2: „bei einer Geldstrafe fünf Jahre ab der vollständigen Zahlung oder der Feststellung der Uneinbringlichkeit“
* § 65 Abs 2 Z 3: „bei befristeter Untersagung der Berufsausübung zehn Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 2 Z 4: „bei Streichung aus der Tierärzteliste fünfzehn Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 65 Abs 5: „verlängert sich aber um so viele Jahre, als rechtskräftige und noch nicht getilgte Verurteilungen vorliegen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Bestimmungen gelten in der geltenden Fassung seit 15. August 2012. Die datierten Funktionen (`…Am`) geben für frühere
Tage `none`. Eine Verfolgung oder Tilgung nach einer älteren Fassung wurde nicht modelliert.

**Übergang (§ 84 Abs 3 TÄKG):** Für Disziplinarangelegenheiten, bei denen vor dem Inkrafttreten der Beschluss über die
Verweisung zur mündlichen Verhandlung gefasst wurde, gelten die Straf- und Verfahrensbestimmungen des Tierärztegesetzes
BGBl. Nr. 16/1975. Die Übergangsregel knüpft an diesen Verweisungsbeschluss, nicht an die Beendigung oder die Rechtskraft. Die
datierten Funktionen geben deshalb nur dann eine Antwort, wenn Kenntnis, Beendigung und Rechtskraft (bei Geldstrafe die Zahlung)
nach dem 15. August 2012 liegen. Das ist eine vorsichtige Eingrenzung; ein Verfahren mit Verweisung vor diesem Tag, dessen Tat
danach liegt, wird so nicht erfasst und bleibt ungeprüft.

**AVG (§ 72 Abs 1 Z 1 TÄKG):** Auf das Disziplinarverfahren ist das AVG anzuwenden, ausgenommen die dort genannten
Paragraphen; §§ 32 und 33 sind nicht ausgenommen. Ob das die Verfolgungsfristen des § 62 erfasst, ist Annahme 2 der
gemeinsamen Bausteine (`Kammern/Disziplinarfristen`).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: Justiz, VwGH, VfGH und LVwG zu „Tierärztekammergesetz“ (Rechtssätze und
Entscheidungstexte), zu „TÄKG“ und zu „Tierärztekammer“ mit „Disziplinar“ und „Verjährung“: je 0 Treffer. Keine Entscheidung
zu § 62 oder § 65 TÄKG gefunden. Die Modelle folgen dem Wortlaut.

## Befunde

* **Zwei Fristen, keine Tilgungsfrist für die Verfolgung:** Die Verfolgung ist nach § 62 Abs 1 mit zwei getrennten Fristen
  begrenzt (ein Jahr ab Kenntnis, fünf Jahre ab Beendigung); die Tilgung nach § 65 Abs 2 gilt erst für die verhängte Strafe.
  `verfolgbar` verknüpft die beiden Fristen mit „und“, die Tilgung ist eine eigene Funktion (`getilgtAm`).
* **Tilgungsende bei mehreren Strafen (`tilgungsEndeTAeKG`):** Mit zwei Verurteilungen verlängert sich die Frist um zwei Jahre
  über die späteste Einzelfrist hinaus (Beispiel: Verweis und Streichung, Tilgung 2036 statt 2034).
* **§ 62 nennt keinen Erfolg:** Die Frist der Z 2 läuft ab der Beendigung des Verhaltens; anders als § 40 ApoKG enthält § 62 keinen
  Schlussteil für einen späteren Erfolg.

## Annahmen (Lesarten)

(1) Die Fristen rechnen nach den gemeinsamen Bausteinen (`Kammern/Disziplinarfristen`, Annahme 1). (2) Ob die Verschiebung nach
§ 33 Abs 2 AVG die Verfolgungs- und Tilgungsfristen erfasst, ist eine Lesart: Das Modell gibt zwischen dem rechnerischen und
dem verschobenen Tag `offen`. (3) Die Hemmung nach § 62 Abs 2 ist eine Zahl von Tagen, die der Aufrufer aus den Verfahren
ermittelt; das Modell prüft nicht, ob Hemmungen sich überschneiden. (4) Jede Strafe ist eine Verurteilung; ein Erkenntnis mit
zwei Strafen wird als zwei Einträge eingegeben. Das ist eine Lesart, denn „Verurteilungen“ ist im Wortlaut nicht eindeutig
gegenüber „Strafen“. Fehlt der Beginn einer Geldstrafe, ist das Ende `none`. (5) Der Einleitungsbeschluss und die Wiederaufnahme
sind zusammen das Ereignis der Z 2; der Aufrufer nimmt den früheren von beiden. (6) Die Verfolgungsfristen gelten für alle
Vergehen gleich; § 62 Abs 4 (neues gleichartiges Vergehen) ist nicht eingegeben. (7) COVID-19 (22. März bis 30. April 2020): Ob
die COVID-19-Gesetze eine Frist dieses Moduls gehemmt haben, ist nicht geprüft und offen; die Funktionen rechnen ohne Hemmung
durch sie.

## Nicht modelliert

* § 62 Abs 3: Ist die strafrechtliche Verjährungsfrist länger, tritt sie an die Stelle der Fristen nach Abs 1 Z 2. `verfolgbar`
  gilt deshalb nur, wenn diese Frist nicht eingreift; eine Eingabe dafür gibt es noch nicht.
* § 62 Abs 4: Wiederholt sich das Vergehen innerhalb der Frist, bleibt die Verfolgung bis zum Ende der späteren Frist zulässig.
  Das Ergebnis von `verfolgbar` ist deshalb nur ohne eine solche Wiederholung richtig.
* § 62 Abs 2 Z 2 (Erlöschen der Berufsberechtigung): als Teil der Hemmungstage, nicht gesondert.
* § 63 einstweilige Maßnahmen; § 64 Strafarten, Höchstbeträge (30-fache Kammerumlage), bedingte Nachsicht und Dauer der
  befristeten Untersagung (höchstens drei Jahre, Abs 7).
* § 65 Abs 3 und 4: Eintragung ins Register und Verbot, getilgte Strafen zu berücksichtigen.
* Bedingt nachgesehene Strafen (§ 64 Abs 5) in der Tilgung: offen.

## Lean

Die Frist ist im Modul `AustrianLawLean.Kammern.Disziplinarfristen` gebaut; hier stehen nur die Fristen des TÄKG.
-/

-- Modultabelle: §§ 62 und 65 TÄKG (Verfolgungsverjährung, Tilgung der Disziplinarstrafen) | `verfolgbar`, `getilgtAm`

namespace AustrianLawLean.TAeKG.Disziplinar

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Kammern.Disziplinarfristen

/-- Die §§ 62 und 65 TÄKG gelten seit dem 15. August 2012 (Geltungsbeginn der geltenden Fassung). -/
def fassungAb : Datum := ⟨2012, 8, 15⟩

/-- Die Verschiebungsregel: § 33 Abs 2 AVG über § 72 Abs 1 Z 1 TÄKG (Annahme 2). -/
def regel : Fristende.Regel := .avg33

/-! ## Verfolgungsverjährung (§ 62 Abs 1 und 2) -/

/-- § 62 Abs 1 Z 1: Frist ein Jahr ab Kenntnis des Disziplinaranwalts; die Hemmung nach Abs 2 steht in `hemmung` (Tage). -/
def z1 (kenntnis : Datum) (hemmung : Nat) (verfolgung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde kenntnis 1 hemmung) verfolgung heute

/-- § 62 Abs 1 Z 2: Frist fünf Jahre ab der Beendigung des disziplinären Verhaltens; das Ereignis ist der
    Einleitungsbeschluss oder die Wiederaufnahme, je der frühere. -/
def z2 (beendigung : Datum) (hemmung : Nat) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beendigung 5 hemmung) einleitung heute

/-- § 62 Abs 1: Die Verfolgung ist ausgeschlossen, wenn Z 1 oder Z 2 eintritt. Verfolgbar ist ein Kammermitglied nur,
    wenn beide Fristen eingehalten sind (`und`). Nicht berücksichtigt sind die Fälle des § 62 Abs 3 und 4 (siehe
    Nicht modelliert): Ein `ja` gilt nur, wenn keiner dieser Umstände vorliegt. -/
def verfolgbar (kenntnis beendigung : Datum) (hemmung : Nat) (verfolgung einleitung : Option Datum) (heute : Datum) :
    Wertung :=
  Wertung.und (z1 kenntnis hemmung verfolgung heute) (z2 beendigung hemmung einleitung heute)

/-- Die Antwort zur Verfolgung für den Tag `stichtag`; `none`, wenn Kenntnis oder Beendigung vor dem Geltungsbeginn liegen
    (Übergang, siehe Kopf) oder der Stichtag davor liegt. -/
def verfolgbarAm (stichtag kenntnis beendigung : Datum) (hemmung : Nat) (verfolgung einleitung : Option Datum)
    (heute : Datum) : Option Wertung :=
  if Datum.le fassungAb kenntnis && Datum.le fassungAb beendigung then
    inFassung fassungAb stichtag (verfolgbar kenntnis beendigung hemmung verfolgung einleitung heute)
  else none

/-- Beispiel (Grenzfall Z 1): Kenntnis am 3. März 2026, Verfolgungshandlung am 3. März 2027 ist noch rechtzeitig. -/
example : z1 ⟨2026, 3, 3⟩ 0 (some ⟨2027, 3, 3⟩) ⟨2027, 3, 3⟩ = .ja := by decide +kernel

/-- Beispiel: am 4. März 2027 ist es zu spät. -/
example : z1 ⟨2026, 3, 3⟩ 0 (some ⟨2027, 3, 4⟩) ⟨2027, 3, 4⟩ = .nein := by decide +kernel

/-- Beispiel (Hemmung): 30 Hemmungstage verschieben das Ende vom 3. März 2027 auf den 2. April 2027. -/
example : z1 ⟨2026, 3, 3⟩ 30 (some ⟨2027, 4, 2⟩) ⟨2027, 4, 2⟩ = .ja := by decide +kernel

/-- Beispiel (Wochenende): Das Ende fällt auf den Sonntag, 10. Januar 2027; für den Montag ist die Antwort `offen`. -/
example : z1 ⟨2026, 1, 10⟩ 0 (some ⟨2027, 1, 11⟩) ⟨2027, 1, 11⟩ = .offen := by decide +kernel

/-- Beispiel (Z 2): Beendigung am 3. März 2021, Einleitungsbeschluss am 3. März 2026 (Grenzfall) ist rechtzeitig. -/
example : verfolgbar ⟨2026, 3, 3⟩ ⟨2021, 3, 3⟩ 0 (some ⟨2027, 3, 3⟩) (some ⟨2026, 3, 3⟩) ⟨2027, 3, 3⟩ = .ja := by
  decide +kernel

/-- Beispiel: Ohne Einleitungsbeschluss ist die Verfolgung nach fünf Jahren ausgeschlossen (am 4. März 2027 heute). -/
example : verfolgbar ⟨2026, 3, 3⟩ ⟨2021, 3, 3⟩ 0 (some ⟨2027, 3, 3⟩) none ⟨2027, 3, 4⟩ = .nein := by decide +kernel

/-- Beispiel: Vor dem Geltungsbeginn gibt es keine Antwort. -/
example : verfolgbarAm ⟨2012, 8, 14⟩ ⟨2011, 1, 1⟩ ⟨2011, 1, 1⟩ 0 none none ⟨2012, 8, 14⟩ = none := by decide +kernel

/-! ## Tilgung der Disziplinarstrafen (§ 65) -/

/-- Die Disziplinarstrafen nach § 64 Abs 1 TÄKG, soweit § 65 Abs 2 sie als Tilgungsfrist nennt. -/
inductive Strafe where
  /-- Schriftlicher Verweis (§ 64 Abs 1 Z 1): Tilgung nach einem Jahr. -/
  | verweis
  /-- Geldstrafe (§ 64 Abs 1 Z 2): Tilgung nach fünf Jahren ab vollständiger Zahlung. -/
  | geldstrafe
  /-- Befristete Untersagung der Berufsausübung (§ 64 Abs 1 Z 3): Tilgung nach zehn Jahren. -/
  | untersagung
  /-- Streichung aus der Tierärzteliste (§ 64 Abs 1 Z 4): Tilgung nach fünfzehn Jahren. -/
  | streichung
  deriving DecidableEq, Repr

/-- Die Tilgungsfrist in Jahren nach § 65 Abs 2 Z 1 bis 4. -/
def Strafe.jahre : Strafe → Nat
  | .verweis => 1
  | .geldstrafe => 5
  | .untersagung => 10
  | .streichung => 15

/-- Rechnerisches Tilgungsende der unge tilgten Strafen (§ 65 Abs 2 und 5); der Beginn ist die Rechtskraft, bei einer
    Geldstrafe die vollständige Zahlung oder die Feststellung der Uneinbringlichkeit. `none`, wenn ein Beginn fehlt. -/
def tilgungsEndeTAeKG (strafen : List (Strafe × Option Datum)) : Option Datum :=
  tilgungsEnde Strafe.jahre strafen

/-- Die Tilgung am Tag `tag` für die unge tilgten Strafen; `none`, wenn der Stichtag vor dem Geltungsbeginn liegt oder eine
    Strafe davor rechtskräftig wurde (Übergang, siehe Kopf). -/
def getilgtAm (stichtag tag : Datum) (strafen : List (Strafe × Option Datum)) : Option Wertung :=
  if strafen.all (fun sb => match sb.2 with | some d => Datum.le fassungAb d | none => false)
      && Datum.le fassungAb stichtag then
    (tilgungsEndeTAeKG strafen).map (fun e => getilgt regel e tag)
  else none

/-- Beispiel: Ein Verweis, rechtskräftig am 4. Mai 2020, ist am 5. Mai 2021 getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 5⟩ [(.verweis, some ⟨2020, 5, 4⟩)] = some .ja := by decide +kernel

/-- Beispiel: Am Tag des Fristendes selbst ist der Verweis noch nicht getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 4⟩ [(.verweis, some ⟨2020, 5, 4⟩)] = some .nein := by decide +kernel

/-- Beispiel: Fällt das Ende auf einen Samstag (1. Mai 2021), wird es nach § 33 AVG auf Montag, 3. Mai, verschoben. Am 3. Mai
    ist die Tilgung `offen`, am 4. Mai `ja`. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 3⟩ [(.verweis, some ⟨2020, 5, 1⟩)] = some .offen := by decide +kernel
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2021, 5, 4⟩ [(.verweis, some ⟨2020, 5, 1⟩)] = some .ja := by decide +kernel

/-- Beispiel (Abs 5): Ein Verweis und eine Streichung zusammen enden nicht vor 2036; die Streichung endet 2034, der
    Zuschlag für zwei Verurteilungen ergibt 2036. -/
example : tilgungsEndeTAeKG [(.verweis, some ⟨2020, 5, 4⟩), (.streichung, some ⟨2019, 1, 1⟩)] = some ⟨2036, 1, 1⟩ := by
  decide +kernel

/-- Beispiel: Fehlt der Zahlungstag einer Geldstrafe, ist das Tilgungsende insgesamt `none`. -/
example : tilgungsEndeTAeKG [(.geldstrafe, none), (.verweis, some ⟨2020, 5, 4⟩)] = none := by decide +kernel

/-- Beispiel: Vor dem Geltungsbeginn der Fassung gibt es keine Antwort. -/
example : getilgtAm ⟨2012, 8, 14⟩ ⟨2021, 5, 5⟩ [(.verweis, some ⟨2020, 5, 4⟩)] = none := by decide +kernel

/-- Verweis und Untersagung haben verschiedene Tilgungsfristen (§ 65 Abs 2 Z 1 und Z 3). Konstantenvergleich, ausgewiesen. -/
theorem takg_tilgung_verweis_untersagung_verschieden :
    (Strafe.verweis).jahre ≠ (Strafe.untersagung).jahre := by decide +kernel

end AustrianLawLean.TAeKG.Disziplinar
