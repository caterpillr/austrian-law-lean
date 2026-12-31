import AustrianLawLean.OoeFwG.Mitglieder
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Feuerwehrgesetz 2015: Jugendgruppe, Betriebsfeuerwehr, ehrenvolle Entlassung, Erlöschen, Vorlagefristen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Feuerwehrgesetz 2015 (LGBl. Nr. 104/2014; Gesetzesnummer 20000798), abgerufen am 28. Dezember 2026.
Dokumente: § 20 `LOO40015809`, § 23 `LOO40025506`, § 25 `LOO40015814`, § 30 `LOO40025511`, § 44 `LOO40026882`,
§ 47 `LOO40015836`.

## Geltungsbeginn

§§ 20, 25 und 47 seit 1. Jänner 2015, §§ 23 und 30 in der modellierten Fassung seit 1. Dezember 2024 (LGBl.
Nr. 95/2024), § 44 seit 1. Juli 2026 (LGBl. Nr. 44/2026). Die Funktionen mit Stichtag geben für frühere Tage `none`; die
früheren Fassungen sind nicht gelesen.
LGBl. Nr. 122/2026 (Art III, in Kraft mit 1. Jänner 2027) ändert vom Oö. FWG 2015 nur § 36 Abs 4: Das dort genannte Organ und
seine Stellvertretung erhalten Bezüge nach dem Oö. Landes-Bezügegesetz 1998; die hier modellierten Bestimmungen bleiben gleich.

**§ 20 Abs 1 Oö. FWG 2015 (Auszug):** „… es sei denn, 1. die Befolgung eines solchen Befehls würde gegen
strafrechtliche Vorschriften verstoßen oder 2. der Befehl bezieht sich auf das Abstimmungsverhalten …“
**§ 20 Abs 6 Oö. FWG 2015:** „Die Mitglieder der Freiwilligen Feuerwehr und der Betriebsfeuerwehr haben nach
einjährigem, anstandslosem Dienst der Feuerwehrkommandantin bzw. dem Feuerwehrkommandanten gegenüber das Gelöbnis gemäß
der Dienstordnung abzulegen.“
**§ 23 Abs 4 Oö. FWG 2015:** „Jugendliche bis zum 16. Lebensjahr können zur Ausbildung und zur Vorbereitung auf den
aktiven Feuerwehrdienst in die Jugendgruppe(n) der Feuerwehr aufgenommen werden, sofern sie dafür gesundheitlich
geeignet sind.“
**§ 30 Abs 10 Sätze 1 und 2 Oö. FWG 2015:** „Jede Auflösung des Dienstverhältnisses mit Ausnahme des Übertritts in den
Ruhestand gilt als Austritt aus der Betriebsfeuerwehr.“ „Ein Austritt aus anderen Gründen ist jederzeit möglich; er wird
vier Wochen nach Einlangen einer schriftlichen Austrittserklärung bei der Feuerwehrkommandantin bzw. beim
Feuerwehrkommandanten wirksam.“
**§ 25 Abs 2 Oö. FWG 2015:** „Der Voranschlag für das folgende Kalenderjahr und ein allfälliger Nachtragsvoranschlag sind
spätestens drei Monate vor Ablauf des Kalenderjahres der (den) Gemeinde(n) des Pflichtbereichs zur Genehmigung
vorzulegen.“
**§ 25 Abs 3 Satz 1 Oö. FWG 2015:** „Der Rechnungsabschluss für das abgelaufene Kalenderjahr ist spätestens bis Ende
Februar der (den) Gemeinde(n) des Pflichtbereichs vorzulegen.“
**§ 30 Abs 8 Oö. FWG 2015:** „Jugendliche können ab dem 15. Lebensjahr zur Ausbildung und zur Vorbereitung auf den
aktiven Feuerwehrdienst in die Jugendgruppe(n) der Feuerwehr aufgenommen werden, sofern sie dafür gesundheitlich
geeignet sind.“
**§ 30 Abs 9 Oö. FWG 2015:** „Aktive Feuerwehrmitglieder gelten mit dem Übertritt in den Ruhestand, spätestens jedoch
mit Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wurde, als Feuerwehrmitglieder der Reserve.“

## Lesarten

* **Altersgrenzen der Jugendgruppen:** „bis zum 16. Lebensjahr“ (§ 23) und „ab dem 15. Lebensjahr“ (§ 30) lassen offen,
  ob das laufende Lebensjahr oder der Geburtstag gemeint ist. Bei 15 vollendeten Jahren (§ 23) und bei 14 (§ 30) ist
  das Ergebnis `offen`.
* **‚Jugendliche‘ (§ 23 Abs 4):** Der Text nennt kein Mindestalter. Ob schon ein jüngeres Kind zu den Jugendlichen zählt,
  ist die Eingabe `alsJugendlich`.
* **Aufnahme in die Betriebsfeuerwehr (§ 30 Abs 7):** ‚nur … die‘ nennt notwendige Voraussetzungen. Sind sie erfüllt, ist
  die Aufnahme noch nicht sicher (`offen`): Abs 5 verlangt Zustimmungen.
* **Einjähriger Dienst:** vollendet am Jahrestag des Eintritts (Eintritt am 29. Februar: am 1. März); wann anstandslos, ist Wertung.
* **Vorlagefristen:** Der Voranschlag ist bis Ende September vorzulegen (drei Monate vor dem Jahresende), gezählt
  rückwärts: Er rückt nicht auf den nächsten Werktag; liegt die Vorlage nach dem vorangehenden Werktag eines freien
  30. September, ist das Ergebnis `offen`. Der Rechnungsabschluss (bis Ende Februar) wird mit und ohne Verschiebung nach
  § 33 Abs 2 AVG gerechnet, dazwischen `offen`.

## Nicht modelliert

* § 30 Abs 10 Satz 1 (die Auflösung des Dienstverhältnisses gilt als Austritt, außer beim Übertritt in den Ruhestand):
  eine reine Zuordnung ohne eigene Rechnung.
* § 20 Abs 2 bis 5 und 7 bis 8 (Dienstbekleidung, Teilnahmepflichten), § 23 Abs 2 (Beitritt), § 25 Abs 1 (Aufgaben).
* § 30 Abs 1 bis 6 und 11 (Einrichtung, Vereinbarungen und Zustimmung der Gemeinden).
* § 44 Abs 2, 4 bis 11 (Fristablauf nach §§ 42, 43, Enthebung und Suspendierung der Organe des Landes-Feuerwehrverbandes).
* § 47 Abs 4 (Strafbemessung), die Verjährung nach den für Disziplinarstrafen geltenden Regeln.

## Rechtsprechung

Abfragen im RIS am 25. und 28. Dezember 2026 (siehe `OoeFwG.Mitglieder`); keine Entscheidung zu den hier modellierten
Sätzen bekannt. Das Modell folgt dem Wortlaut.

## Befunde

* **§ 44 nur für Verbandsfunktionen:** Die Altersgrenze und die Jahresfrist der Verhinderung nennen die Landes-, Bezirks-
  und Abschnittsebene, nicht den Feuerwehrkommandanten.
* **Verschiedene Jugendgruppen-Grenzen (`jugend_grenzen_ooe`):** Freiwillige Feuerwehr (bis 16) und Betriebsfeuerwehr
  (ab 15) sind verschieden gefasst.
-/

-- Modultabelle: §§ 20, 23, 25, 30, 44, 47 Oö. FWG 2015 (Jugendgruppe, Betriebsfeuerwehr, Entlassung, Erlöschen der Funktion, Vorlagefristen) | `jugend_grenzen_ooe`, `vorlage_grenzen`, `verbandsstrafe_zustaendigkeit`

namespace AustrianLawLean.OoeFwG.Funktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.OoeFwG.Mitglieder

def giltAb2015 : Datum := ⟨2015, 1, 1⟩

/-! ## Jugendgruppe und Betriebsfeuerwehr (§§ 23, 30) -/

/-- § 23 Abs 4: Aufnahme in die Jugendgruppe der Freiwilligen Feuerwehr, `alter` in vollendeten Jahren. `alsJugendlich`:
ob das Kind zu den ‚Jugendlichen‘ zählt (der Text nennt kein Mindestalter). Die Zustimmung der gesetzlichen Vertretung
(§ 23 Abs 2) wird nicht geprüft. -/
def jugendFreiwillige (alter : Nat) (alsJugendlich geeignet : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none
  else some (Wertung.und (if alter < 15 then .ja else if alter = 15 then .offen else .nein)
    (Wertung.und alsJugendlich geeignet))

/-- § 30 Abs 8: Aufnahme in die Jugendgruppe der Betriebsfeuerwehr. Der Text spricht von ‚Jugendlichen‘ ohne
Obergrenze zu nennen; ab 18 Jahren ist das Ergebnis `offen`. Zustimmungen (Abs 5) werden nicht geprüft. -/
def jugendBetrieb (alter : Nat) (geeignet : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none
  else some (Wertung.und (if 18 ≤ alter then .offen else if 15 ≤ alter then .ja else if alter = 14 then .offen else .nein) geeignet)

/-- § 30 Abs 7: Aufnahme als aktives Mitglied der Betriebsfeuerwehr. ‚Nur‘ aufgenommen werden dürfen Personen mit
Dienstverhältnis, gesundheitlicher Eignung und vollendetem 16. Lebensjahr. Fehlt eines, ist das Ergebnis `nein`; sonst
`offen`, weil die Voraussetzungen nur notwendig sind (Zustimmungen nach Abs 5 nicht geprüft). -/
def betriebsAufnahmeAbs7 (dienstverhaeltnis : Bool) (alter : Nat) (geeignet : Wertung) (stichtag : Datum) :
    Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool (dienstverhaeltnis && decide (16 ≤ alter))) geeignet) .offen)

/-- § 30 Abs 9: Reserve der Betriebsfeuerwehr mit Übertritt in den Ruhestand, spätestens mit Ablauf des Jahres, in dem
das 65. Lebensjahr vollendet wurde. -/
def betriebsReserve (ruhestand : Bool) (geburtsjahr jahr : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2024 then none
  else some (ruhestand || decide (geburtsjahr + 65 < jahr))

/-- § 30 Abs 10 Satz 2: der Austritt aus anderen Gründen wird vier Wochen nach Einlangen der schriftlichen Erklärung
wirksam. -/
def austrittWirksamAm (einlangen : Datum) : Option Datum :=
  if Datum.lt einlangen giltAbNovelle2024 then none else some (Datum.plusTage einlangen 28)

/-! ## Pflichten und Entlassung (§§ 20, 23) -/

/-- § 20 Abs 1: ein Befehl der zuständigen Vorgesetzten ist zu befolgen, außer er verstieße gegen Strafrecht oder
betrifft das Abstimmungsverhalten in Sitzungen. -/
def befehlZuBefolgen (verstiesseGegenStrafrecht betrifftAbstimmung : Bool) (stichtag : Datum) :
    Option Bool :=
  if Datum.lt stichtag giltAb2015 then none
  else some (!verstiesseGegenStrafrecht && !betrifftAbstimmung)

/-- § 20 Abs 6: das Gelöbnis ist nach einjährigem, anstandslosem Dienst abzulegen. -/
def geloebnisAbzulegen (eintritt tag : Datum) (anstandslos : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb2015 then none
  else some (Wertung.und (Wertung.ofBool (if eintritt.monat = 2 && eintritt.tag = 29 then Datum.lt (Datum.plusMonate eintritt 12) tag
      else Datum.le (Datum.plusMonate eintritt 12) tag)) anstandslos)

/-- § 23 Abs 8: die ehrenvolle Entlassung ist zu gewähren, wenn die Eignung auch für den Reservedienst auf Dauer
verloren ist (Z 1), die Person auf Dauer nicht mehr in der Lage ist, sich zu betätigen (Z 2), oder sie einer
Betriebs- oder Berufsfeuerwehr beitritt und die Pflichterfüllung nicht zu erwarten ist (Z 3). -/
def ehrenvolleEntlassungZuGewaehren (z1 z2 z3 : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none
  else some (Wertung.oder z1 (Wertung.oder z2 z3))

/-! ## Erlöschen der Funktion (§ 44) -/

/-- § 44 Abs 1 Z 3 (Abs 3: auch Stellvertreter): gilt nur für die Kommandanten und Stellvertreter auf Landes-, Bezirks-
und Abschnittsebene, nicht für den Feuerwehrkommandanten (§ 26). Erlöschen mit Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wurde. -/
def verbandsfunktionErloschenAlter (geburtsjahr jahr : Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag giltAbNovelle2026 then none else some (decide (geburtsjahr + 65 < jahr))

/-- § 44 Abs 1 Z 7: Erlöschen durch länger als ein Jahr dauernde Verhinderung, für dieselben Funktionen wie oben.
Lesart der Zählweise: `verhindertSeit` ist der Tag, mit dem die Jahresfrist beginnt; am Jahrestag ist sie noch nicht
überschritten. -/
def verbandsfunktionErloschenVerhinderung (verhindertSeit tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbNovelle2026 then none
  else some (Datum.lt (Datum.plusMonate verhindertSeit 12) tag)

/-! ## Vorlagefristen (§ 25) und Verbandsstrafen (§ 47) -/

/-- § 25 Abs 2: der Voranschlag für das Jahr `jahr` ist spätestens drei Monate vor Ablauf des Vorjahres vorzulegen
(Rückwärtsfrist, `DatumZurueck.monateZurueck`: bis 30. September). Ist der 30. September ein freier Tag, ist offen, ob
schon der vorangehende Werktag der letzte ist. Erstes erfasstes Voranschlagsjahr ist 2016. -/
def voranschlagRechtzeitig (jahr : Nat) (vorlage : Datum) : Option Wertung :=
  if Datum.lt vorlage giltAb2015 || jahr < 2016 then none
  else
    let grenze := (DatumZurueck.monateZurueck ⟨jahr - 1, 12, 31⟩ 3).toTag
    some (if grenze < vorlage.toTag then .nein
      else if vorangehenderTagAvg (argKalender .offen) grenze < vorlage.toTag then .offen
      else .ja)

/-- § 25 Abs 3: der Rechnungsabschluss für `jahr` ist bis Ende Februar des Folgejahres vorzulegen. -/
def rechnungsabschlussRechtzeitig (jahr : Nat) (vorlage : Datum) : Option Wertung :=
  if jahr < 2014 || Datum.lt vorlage giltAb2015 then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩ vorlage)

inductive Reichweite where
  | abschnitt
  | bezirk
  | darueber
  deriving DecidableEq, Repr

inductive Verbandsorgan where
  | abschnittskommandant
  | bezirkskommandant
  | landeskommandantOderInspektor
  deriving DecidableEq, Repr

/-- § 47 Abs 3: zuständig für Disziplinarstrafen nach der Reichweite der Auswirkungen des Verhaltens. -/
def verbandsstrafeZustaendig (r : Reichweite) (stichtag : Datum) : Option Verbandsorgan :=
  if Datum.lt stichtag giltAb2015 then none
  else some (match r with
    | .abschnitt => .abschnittskommandant
    | .bezirk => .bezirkskommandant
    | .darueber => .landeskommandantOderInspektor)

/-! ## Sätze -/

theorem jugend_grenzen_ooe :
    jugendFreiwillige 14 .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧ jugendFreiwillige 15 .ja .ja ⟨2026, 1, 1⟩ = some .offen ∧
    jugendFreiwillige 16 .ja .ja ⟨2026, 1, 1⟩ = some .nein ∧ jugendFreiwillige 3 .offen .ja ⟨2026, 1, 1⟩ = some .offen ∧
    jugendFreiwillige 3 .nein .ja ⟨2026, 1, 1⟩ = some .nein ∧ jugendFreiwillige 14 .ja .nein ⟨2026, 1, 1⟩ = some .nein ∧
    jugendBetrieb 15 .ja ⟨2026, 1, 1⟩ = some .ja ∧
    jugendBetrieb 14 .ja ⟨2026, 1, 1⟩ = some .offen ∧ jugendBetrieb 13 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    jugendBetrieb 17 .ja ⟨2026, 1, 1⟩ = some .ja ∧ jugendBetrieb 18 .ja ⟨2026, 1, 1⟩ = some .offen ∧
    jugendFreiwillige 10 .ja .ja ⟨2024, 11, 30⟩ = none := by decide +kernel

theorem betrieb_grenzen_ooe :
    betriebsAufnahmeAbs7 true 16 .ja ⟨2026, 1, 1⟩ = some .offen ∧ betriebsAufnahmeAbs7 true 15 .ja ⟨2026, 1, 1⟩ = some .nein ∧
    betriebsAufnahmeAbs7 false 30 .ja ⟨2026, 1, 1⟩ = some .nein ∧ betriebsAufnahmeAbs7 true 30 .nein ⟨2026, 1, 1⟩ = some .nein ∧
    betriebsReserve false 1961 2026 ⟨2026, 1, 1⟩ = some false ∧ betriebsReserve false 1961 2027 ⟨2027, 1, 1⟩ = some true ∧
    betriebsReserve true 1980 2026 ⟨2026, 1, 1⟩ = some true ∧
    austrittWirksamAm ⟨2027, 3, 1⟩ = some ⟨2027, 3, 29⟩ ∧ austrittWirksamAm ⟨2024, 11, 30⟩ = none := by
  decide +kernel

theorem befehl_und_geloebnis :
    befehlZuBefolgen false false ⟨2026, 1, 1⟩ = some true ∧ befehlZuBefolgen true false ⟨2026, 1, 1⟩ = some false ∧ befehlZuBefolgen false true ⟨2026, 1, 1⟩ = some false ∧
    geloebnisAbzulegen ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ .ja = some .nein ∧
    geloebnisAbzulegen ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .ja = some .ja ∧
    geloebnisAbzulegen ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ .ja = some .nein ∧ geloebnisAbzulegen ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ .ja = some .ja := by decide +kernel

theorem entlassung_grenzen_fwg :
    ehrenvolleEntlassungZuGewaehren .nein .nein .nein ⟨2026, 1, 1⟩ = some .nein ∧
    ehrenvolleEntlassungZuGewaehren .nein .ja .nein ⟨2026, 1, 1⟩ = some .ja ∧
    ehrenvolleEntlassungZuGewaehren .nein .nein .offen ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

theorem funktion_grenzen_ooe :
    verbandsfunktionErloschenAlter 1961 2026 ⟨2026, 12, 31⟩ = some false ∧
    verbandsfunktionErloschenAlter 1961 2027 ⟨2027, 1, 1⟩ = some true ∧
    verbandsfunktionErloschenAlter 1961 2026 ⟨2026, 6, 30⟩ = none ∧
    verbandsfunktionErloschenVerhinderung ⟨2026, 7, 1⟩ ⟨2027, 7, 1⟩ = some false ∧
    verbandsfunktionErloschenVerhinderung ⟨2026, 7, 1⟩ ⟨2027, 7, 2⟩ = some true := by decide +kernel

/-- Schaltjahr und Wochenende: Ende Februar 2028 ist der 29.; der 30. September 2028 ist ein Samstag. -/
theorem vorlage_grenzen :
    rechnungsabschlussRechtzeitig 2027 ⟨2028, 2, 29⟩ = some .ja ∧ rechnungsabschlussRechtzeitig 2027 ⟨2028, 3, 1⟩ = some .nein ∧
    rechnungsabschlussRechtzeitig 2026 ⟨2027, 3, 1⟩ = some .offen ∧
    voranschlagRechtzeitig 2027 ⟨2026, 9, 30⟩ = some .ja ∧ voranschlagRechtzeitig 2027 ⟨2026, 10, 1⟩ = some .nein ∧
    voranschlagRechtzeitig 2029 ⟨2028, 9, 29⟩ = some .ja ∧ voranschlagRechtzeitig 2029 ⟨2028, 9, 30⟩ = some .offen ∧
    voranschlagRechtzeitig 2029 ⟨2028, 10, 2⟩ = some .nein ∧
    voranschlagRechtzeitig 1990 ⟨2020, 1, 1⟩ = none := by
  decide +kernel

theorem verbandsstrafe_zustaendigkeit :
    verbandsstrafeZustaendig .abschnitt ⟨2026, 1, 1⟩ = some .abschnittskommandant ∧
    verbandsstrafeZustaendig .bezirk ⟨2026, 1, 1⟩ = some .bezirkskommandant ∧
    verbandsstrafeZustaendig .darueber ⟨2026, 1, 1⟩ = some .landeskommandantOderInspektor := by decide +kernel

end AustrianLawLean.OoeFwG.Funktionen
