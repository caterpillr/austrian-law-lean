import AustrianLawLean.NOeFwG.Pflichten
import AustrianLawLean.NOeFwG.Mitglieder
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Feuerwehrgesetz 2015: Vertretung, Rechnungsprüfer, zweiter Stellvertreter, Disziplinarzuständigkeit, Beschwerde

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (LGBl. Nr. 85/2015; Gesetzesnummer 20001094), abgerufen am 28. Dezember 2026.
Dokumente: § 41 `LNO40015118`, § 44 `LNO40015121`, § 55 `LNO40019572`, § 61 `LNO40052701`, § 62 `LNO40052702`,
§ 66 `LNO40019588`, § 70 `LNO40052716`, § 76 `LNO40052727`.

## Geltungsbeginn

Die Funktionen mit Stichtag gelten für die Fassungen, die das RIS für das jeweilige Dokument ausweist: §§ 41 und 44
seit 1. Jänner 2016, §§ 55 und 66 seit 5. April 2016, §§ 61, 62, 70 und 76 seit 16. Oktober 2020. Für frühere Tage geben
sie `none`; die früheren Fassungen sind nicht gelesen. Das Übergangsrecht (§ 87) betrifft die hier modellierten Sätze nicht.

**§ 41 Abs 3 NÖ FG 2015 (Auszug):** „Im Falle seiner Verhinderung erfolgt die Vertretung und Führung nach folgender
Reihenfolge:“
**§ 41 Abs 5 Z 4 NÖ FG 2015 (Auszug):** „… wobei dieselbe Person höchstens für zwei aufeinander folgende Jahre bestellt
werden darf“
**§ 44 Abs 5 NÖ FG 2015:** „Die Aufwandsentschädigung für die fachkundigen Laienrichter im Landesverwaltungsgericht
beträgt 150 % der vollen Tagesgebühr gemäß § 111 des NÖ Landes-Bedienstetengesetzes, LGBl. 2100. Die Entschädigungen
sind jeweils auf volle Euro-Beträge aufzurunden.“
**§ 55 Abs 2 NÖ FG 2015:** „Der Landesfeuerwehrkommandant hat den Landesfeuerwehrrat zu mindestens sechs Sitzungen im
Kalenderjahr einzuberufen.“
**§ 66 Abs 4 NÖ FG 2015:** „Gegen eine Entscheidung gemäß Abs. 3 ist eine Beschwerde an das Landesverwaltungsgericht
binnen vier Wochen möglich.“
**§ 76 Abs 7 NÖ FG 2015:** „Bescheide gemäß Abs. 3 oder Abs. 5 können vom betroffenen Feuerwehrmitglied binnen 4 Wochen
beim Landesverwaltungsgericht angefochten werden.“

## Lesarten

* **Vertretung:** Die Funktionen nennen die erste in der Reihenfolge verfügbare Stelle; wer verhindert ist, ist Eingabe.
  Die letzte Stufe (ranghöchstes Mitglied, § 41 Abs 3 Z 4; dienstältester Abschnittskommandant, § 61 Abs 7 Z 2) gilt als
  vorhanden.
* **Beginn der Beschwerdefrist:** Die §§ 66 Abs 4 und 76 Abs 7 nennen keinen Beginn; das Modell zählt ab der Zustellung
  des Bescheids (§ 7 Abs 4 VwGVG) und verschiebt nach § 33 Abs 2 AVG
  (§ 17 VwGVG). Für beide Bestimmungen
  zählt das Modell erst Zustellungen ab dem 16. Oktober 2020 (Fassung des § 76), auch wenn § 66 seit 2016 gilt.
* **Einbringungsstelle:** § 76 Abs 7 spricht von ‚beim Landesverwaltungsgericht angefochten‘; nach § 12 VwGVG sind
  Schriftsätze bis zur Vorlage bei der belangten Behörde einzubringen. Das Modell prüft nur den Zeitpunkt.
* **Aufrunden:** 150 % der Tagesgebühr, aufgerundet auf den nächsten vollen Euro; die Tagesgebühr ist Eingabe in Cent.
* **Zweiter Stellvertreter:** Die Liste der übergeordneten Funktionen in § 70 Abs 4 ist abschließend gelesen; der
  Unterabschnittsfeuerwehrkommandant und die Vorsitzenden der Ausschüsse stehen nicht darin.

## Nicht modelliert

* § 41 Abs 3 letzte Sätze (Gleichrangigkeit, Sonderdienstgrade), § 62 Abs 3 letzter Satz, § 70 Abs 4 Satz 2 (Erlöschen
  des zweiten Stellvertreters), § 76 Abs 5 (Ausschluss durch Bescheid).
* § 55 Abs 1 (Zusammensetzung des Landesfeuerwehrrates), §§ 56 bis 60 (Aufgaben, Landesfeuerwehrkommandant), die
  Zuständigkeitskataloge der §§ 61 Abs 1 und 62 Abs 4.
* Die Disziplinarkommission, ihr Verfahren und die Disziplinarstrafen selbst (§ 76 Abs 2, §§ 76a, 77).

## Rechtsprechung

Abfragen im RIS am 25. und 28. Dezember 2026 (LVwG, VwGH, VfGH, OGH; Suchworte ‚NÖ Feuerwehrgesetz‘ oder ‚NÖ FG 2015‘):

* LVwG Niederösterreich LVwG-AV-35/001-2017, 29. März 2017, ECLI:AT:LVWGNI:2017:LVwG.AV.35.001.2017 (Disziplinarstrafe, damalige Dienstordnung): Für die
  Zuständigkeit ist die Lage bei Erlassung des Bescheids maßgebend; wurde der vom Landesfeuerwehrkommandanten verliehene
  Dienstgrad vorher aberkannt, ist wieder der Feuerwehrkommandant zuständig. `disziplinarbehoerde` nimmt daher den Tag
  des Bescheids als Stichtag und den an diesem Tag geführten Dienstgrad.
* LVwG Niederösterreich LVwG-AV-40/001-2017, 29. März 2017, ECLI:AT:LVWGNI:2017:LVwG.AV.40.001.2017: Für den Ausschluss aus wichtigen Gründen (§ 76 Abs 4, 5)
  ist der Feuerwehrkommandant zuständig. `disziplinarbehoerde` betrifft nur die Disziplinarstrafen nach Abs 3.

Zu den übrigen hier modellierten Sätzen ist keine Entscheidung bekannt; das Modell folgt dem Wortlaut.

## Befunde

* **Nicht genanntes Amt (`unterabschnitt_ohne_zweiten_stellvertreter`):** Ein Kommandant, der zugleich
  Unterabschnittsfeuerwehrkommandant ist, ermöglicht keine Nachwahl eines zweiten Stellvertreters.
-/

-- Modultabelle: §§ 41, 44, 55, 61, 62, 66, 70, 76 NÖ FG 2015 (Vertretung, Rechnungsprüfer, Laienrichter, Landesfeuerwehrrat, Disziplinarzuständigkeit, Beschwerde) | `aufwand_grenzen`, `disziplinar_zustaendigkeit`

namespace AustrianLawLean.NOeFwG.Funktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

def giltAb2016 : Datum := ⟨2016, 1, 1⟩
def giltAbApril2016 : Datum := ⟨2016, 4, 5⟩
def giltAb2020 : Datum := ⟨2020, 10, 16⟩

/-! ## Vertretung (§§ 41, 61, 62) -/

inductive Vertreter where
  | ersterStellvertreter
  | zweiterStellvertreter
  | leiterVerwaltungsdienst
  | ranghoechstesMitglied
  | dienstaeltesterAbschnittskommandant
  | dienstaeltesterUnterabschnittskommandant
  | dienstaeltesterFeuerwehrkommandant
  deriving DecidableEq, Repr

/-- § 41 Abs 3: wer den verhinderten Feuerwehrkommandanten vertritt: erster, zweiter Stellvertreter, Leiter des
Verwaltungsdienstes, ranghöchstes Mitglied. Die Argumente sagen, ob die jeweilige Stelle verfügbar ist. -/
def vertreterFeuerwehr (erster zweiter leiter : Bool) (stichtag : Datum) :
    Option Vertreter :=
  if Datum.lt stichtag giltAb2016 then none
  else some (if erster then .ersterStellvertreter else if zweiter then .zweiterStellvertreter
  else if leiter then .leiterVerwaltungsdienst else .ranghoechstesMitglied)

/-- § 61 Abs 7: Vertretung des verhinderten Bezirksfeuerwehrkommandanten. -/
def vertreterBezirk (stellvertreter leiter : Bool) (stichtag : Datum) :
    Option Vertreter :=
  if Datum.lt stichtag giltAb2020 then none
  else some (if stellvertreter then .ersterStellvertreter else if leiter then .leiterVerwaltungsdienst
  else .dienstaeltesterAbschnittskommandant)

/-- § 62 Abs 3: Vertretung des verhinderten Abschnittsfeuerwehrkommandanten; gibt es keine Unterabschnitte, tritt am
Ende der dienstälteste Feuerwehrkommandant ein. -/
def vertreterAbschnitt (stellvertreter leiter unterabschnitteGebildet : Bool) (stichtag : Datum) :
    Option Vertreter :=
  if Datum.lt stichtag giltAb2020 then none
  else some (if stellvertreter then .ersterStellvertreter else if leiter then .leiterVerwaltungsdienst
  else if unterabschnitteGebildet then .dienstaeltesterUnterabschnittskommandant
  else .dienstaeltesterFeuerwehrkommandant)

/-- § 62 Abs 2 Satz 2: eine Statutarstadt oder eine Gemeinde mit über 20 000 Einwohnern **kann** einen
Feuerwehrabschnitt für sich bilden. Die Funktion sagt nur, ob diese Befugnis besteht; `false` sagt nicht, dass es
keinen eigenen Abschnitt geben kann (§ 62 Abs 1, 2 Satz 1). -/
def sonderbefugnisEigenerAbschnitt (statutarstadt : Bool) (einwohner : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAb2020 then none else some (statutarstadt || decide (20000 < einwohner))

/-! ## Rechnungsprüfer, Laienrichter, Landesfeuerwehrrat (§§ 41, 44, 55) -/

/-- § 41 Abs 5 Z 4: dieselbe Person darf höchstens für zwei aufeinander folgende Jahre als Rechnungsprüfer bestellt
werden; `jahreInFolge` sind die unmittelbar vorangegangenen Jahre als Prüfer. -/
def pruefungsbestellungZulaessig (jahreInFolge : Nat) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag giltAb2016 then none
  else some (decide (jahreInFolge < 2))

/-- § 44 Abs 2 und 3: fachkundige Laienrichter aus dem Bereich der Feuerwehr müssen fachkundig sein (`fachkundig`),
aktive Mitglieder einer Feuerwehr in Niederösterreich sein und das 18. Lebensjahr vollendet haben. Die Bestellung durch
die Landesregierung ist nicht geprüft. -/
def laienrichterGeeignet (aktivInNoe : Bool) (alter : Nat) (fachkundig : Wertung) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag giltAb2016 then none
  else some (Wertung.und (Wertung.ofBool (aktivInNoe && decide (18 ≤ alter))) fachkundig)

/-- § 44 Abs 5: Aufwandsentschädigung der Laienrichter in Cent: 150 % der vollen Tagesgebühr, auf volle Euro
aufgerundet. -/
def aufwandsentschaedigung (tagesgebuehrCent : Nat) (stichtag : Datum) :
    Option Nat :=
  if Datum.lt stichtag giltAb2016 then none
  else some ((tagesgebuehrCent * 150 + 9999) / 10000 * 100)

/-- § 55 Abs 2: Zahl der Sitzungen des Landesfeuerwehrrates im Kalenderjahr genügt. -/
def sitzungenGenuegen (sitzungen : Nat) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag giltAbApril2016 then none
  else some (decide (6 ≤ sitzungen))

/-! ## Zweiter Stellvertreter (§ 70 Abs 4) -/

inductive Hoeheramt where
  | landeskommandant
  | landeskommandantStellvertreter
  | viertelvertreter
  | bezirkskommandant
  | bezirkskommandantStellvertreter
  | abschnittskommandant
  | abschnittskommandantStellvertreter
  | unterabschnittskommandant
  | ausschussVorsitzender
  deriving DecidableEq, Repr

/-- § 70 Abs 4: die Liste der Funktionen, die einen zweiten Stellvertreter ermöglichen. -/
def hoeherAmtZaehlt : Hoeheramt → Bool
  | .unterabschnittskommandant => false
  | .ausschussVorsitzender => false
  | _ => true

/-- § 70 Abs 4: ein zweiter Feuerwehrkommandantstellvertreter **kann** nachträglich gewählt werden, wenn der
Kommandant oder der erste Stellvertreter eine der genannten Funktionen innehat. `false` sagt nur, dass § 70 Abs 4 keine
Nachwahl eröffnet; über andere Gründe für einen zweiten Stellvertreter sagt die Funktion nichts. -/
def zweiterStellvertreterWaehlbar (kommandant ersterStellvertreter : Option Hoeheramt) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag giltAb2020 then none
  else some (kommandant.any hoeherAmtZaehlt || ersterStellvertreter.any hoeherAmtZaehlt)

/-! ## Disziplinarzuständigkeit (§ 76 Abs 3) und Beschwerde -/

inductive Disziplinarbehoerde where
  | feuerwehrkommandant
  | disziplinarkommission
  deriving DecidableEq, Repr

/-- § 76 Abs 3 Z 1 und 2: der Kommandant ist für die Mitglieder seiner Feuerwehr zuständig, ausgenommen Funktionäre
gemäß § 41 Abs 2 (Kommandant, Stellvertreter, Leiter des Verwaltungsdienstes), Funktionäre gemäß § 52 Abs 2 (Verband)
und Mitglieder, deren Dienstgrad der Landesfeuerwehrkommandant verliehen hat; für diese die Disziplinarkommission. -/
def disziplinarbehoerde (funktionaerFeuerwehr funktionaerVerband dienstgradVomLandeskommandanten : Bool)
    (stichtag : Datum) : Option Disziplinarbehoerde :=
  if Datum.lt stichtag giltAb2020 then none
  else if funktionaerFeuerwehr || funktionaerVerband || dienstgradVomLandeskommandanten then
    some .disziplinarkommission
  else some .feuerwehrkommandant

/-- §§ 66 Abs 4 und 76 Abs 7: Ende der vierwöchigen Frist für die Beschwerde an das Landesverwaltungsgericht; dieselbe
Frist wie `NOeFwG.Mitglieder.anfechtungsfristEnde` (§ 33 Abs 2 AVG). `none` für Zustellungen vor dem 16. Oktober 2020. -/
def beschwerdeEnde (zustellung : Datum) : Option Datum := Mitglieder.anfechtungsfristEnde zustellung

/-- § 76 Abs 7: die Beschwerde ist rechtzeitig. -/
def beschwerdeRechtzeitig (zustellung einbringung : Datum) : Option Bool :=
  if Datum.lt einbringung zustellung then none else (beschwerdeEnde zustellung).map (fun e => Datum.le einbringung e)

/-! ## Sätze -/

/-- Die Entschädigung ist nie kleiner als 150 % der Tagesgebühr und übersteigt sie um weniger als einen Euro. -/
theorem aufwand_aufgerundet (t a : Nat) (d : Datum) (h : aufwandsentschaedigung t d = some a) :
    t * 150 ≤ a * 100 ∧ a * 100 < t * 150 + 10000 := by
  unfold aufwandsentschaedigung at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    omega

/-- Zwei Beispiele: 26,40 € Tagesgebühr ergeben 40 €, 20 € ergeben genau 30 €. -/
theorem aufwand_grenzen :
    aufwandsentschaedigung 2640 ⟨2026, 1, 1⟩ = some 4000 ∧ aufwandsentschaedigung 2000 ⟨2026, 1, 1⟩ = some 3000 ∧
    aufwandsentschaedigung 2001 ⟨2026, 1, 1⟩ = some 3100 ∧ aufwandsentschaedigung 0 ⟨2026, 1, 1⟩ = some 0 := by decide +kernel

theorem sitzungen_und_pruefer :
    sitzungenGenuegen 6 ⟨2026, 1, 1⟩ = some true ∧ sitzungenGenuegen 5 ⟨2026, 1, 1⟩ = some false ∧
    pruefungsbestellungZulaessig 1 ⟨2026, 1, 1⟩ = some true ∧ pruefungsbestellungZulaessig 2 ⟨2026, 1, 1⟩ = some false ∧
    laienrichterGeeignet true 18 .ja ⟨2026, 1, 1⟩ = some .ja ∧ laienrichterGeeignet true 17 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    laienrichterGeeignet false 40 .ja ⟨2026, 1, 1⟩ = some .nein ∧ laienrichterGeeignet true 40 .offen ⟨2026, 1, 1⟩ = some .offen ∧
    laienrichterGeeignet true 40 .nein ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

theorem vertretung_reihenfolge :
    vertreterFeuerwehr true true true ⟨2026, 1, 1⟩ = some .ersterStellvertreter ∧
    vertreterFeuerwehr false true true ⟨2026, 1, 1⟩ = some .zweiterStellvertreter ∧
    vertreterFeuerwehr false false true ⟨2026, 1, 1⟩ = some .leiterVerwaltungsdienst ∧
    vertreterFeuerwehr false false false ⟨2026, 1, 1⟩ = some .ranghoechstesMitglied ∧
    vertreterBezirk true true ⟨2026, 1, 1⟩ = some .ersterStellvertreter ∧ vertreterBezirk false true ⟨2026, 1, 1⟩ = some .leiterVerwaltungsdienst ∧
    vertreterBezirk false false ⟨2026, 1, 1⟩ = some .dienstaeltesterAbschnittskommandant ∧
    vertreterAbschnitt true true true ⟨2026, 1, 1⟩ = some .ersterStellvertreter ∧
    vertreterAbschnitt false true true ⟨2026, 1, 1⟩ = some .leiterVerwaltungsdienst ∧
    vertreterAbschnitt false false true ⟨2026, 1, 1⟩ = some .dienstaeltesterUnterabschnittskommandant ∧
    vertreterAbschnitt false false false ⟨2026, 1, 1⟩ = some .dienstaeltesterFeuerwehrkommandant := by decide +kernel

theorem eigener_abschnitt_grenzen :
    sonderbefugnisEigenerAbschnitt false 20000 ⟨2026, 1, 1⟩ = some false ∧
    sonderbefugnisEigenerAbschnitt false 20001 ⟨2026, 1, 1⟩ = some true ∧
    sonderbefugnisEigenerAbschnitt true 100 ⟨2026, 1, 1⟩ = some true ∧
    sonderbefugnisEigenerAbschnitt true 100 ⟨2020, 10, 15⟩ = none := by decide +kernel

theorem unterabschnitt_ohne_zweiten_stellvertreter :
    zweiterStellvertreterWaehlbar (some .unterabschnittskommandant) none ⟨2026, 1, 1⟩ = some false ∧
    zweiterStellvertreterWaehlbar (some .ausschussVorsitzender) (some .unterabschnittskommandant) ⟨2026, 1, 1⟩
      = some false ∧
    zweiterStellvertreterWaehlbar none (some .abschnittskommandant) ⟨2026, 1, 1⟩ = some true ∧
    zweiterStellvertreterWaehlbar (some .viertelvertreter) none ⟨2026, 1, 1⟩ = some true ∧
    zweiterStellvertreterWaehlbar none none ⟨2026, 1, 1⟩ = some false ∧
    zweiterStellvertreterWaehlbar (some .bezirkskommandant) none ⟨2020, 10, 15⟩ = none := by decide +kernel

theorem disziplinar_zustaendigkeit :
    disziplinarbehoerde false false false ⟨2026, 1, 1⟩ = some .feuerwehrkommandant ∧
    disziplinarbehoerde true false false ⟨2026, 1, 1⟩ = some .disziplinarkommission ∧
    disziplinarbehoerde false true false ⟨2026, 1, 1⟩ = some .disziplinarkommission ∧
    disziplinarbehoerde false false true ⟨2026, 1, 1⟩ = some .disziplinarkommission ∧
    disziplinarbehoerde false false false ⟨2020, 10, 15⟩ = none := by decide +kernel

/-- Vier Wochen ab Freitag, 3. Juli 2026 enden am Freitag, 31. Juli; ab Samstag, 5. Dezember 2026 fällt das
rechnerische Ende auf den 2. Jänner 2027 (Samstag) und rückt auf Montag, 4. Jänner. -/
theorem beschwerde_grenzen :
    beschwerdeRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 7, 31⟩ = some true ∧
    beschwerdeRechtzeitig ⟨2026, 7, 3⟩ ⟨2026, 8, 1⟩ = some false ∧
    beschwerdeEnde ⟨2026, 12, 5⟩ = some ⟨2027, 1, 4⟩ ∧
    beschwerdeRechtzeitig ⟨2020, 10, 15⟩ ⟨2020, 10, 20⟩ = none := by decide +kernel

end AustrianLawLean.NOeFwG.Funktionen
