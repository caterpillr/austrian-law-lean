import AustrianLawLean.ASVG.Faelligkeit58

/-!
# ASVG: Verzugszinsen auf Beiträge (§ 59 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 59 (`NOR40172551`), Vorfassungen `NOR40124929` (2011 bis 2016, historisch) und `NOR40185259` (2017 bis 2018).
Den Aufschlag der Fassungen vor 2011 rechnet das Modell nicht.
Fassung: RIS, geltende Fassung vom 30. Dezember 2026: § 746 (`NOR40253583`).

Ergänzt `ASVG.Faelligkeit58`, das die Frist von 15 Tagen, die drei Nachtage und die Vorschreibung (Abs 3) rechnet.

Zitate:
* **§ 59 Abs 1 Z 2 ASVG:** „in den Fällen des § 4 Abs. 4 nach dem Ende des Monats, in dem der Dienstgeber Entgelt leistet,“
* **§ 59 Abs 1 Schlussteil:** „Der Hundertsatz berechnet sich jeweils für ein Kalenderjahr aus dem Basiszinssatz“
* **§ 59 Abs 1 Schlussteil:** „Für die Berechnung der Verzugszinsen können die rückständigen Beiträge auf den vollen Eurobetrag
  abgerundet werden.“
* **§ 59 Abs 2 Satz 2:** „Die Verzugszinsen können überdies nachgesehen werden, wenn es sich um einen kurzfristigen
  Zahlungsverzug handelt und der Beitragsschuldner ansonsten regelmäßig seine Beitragspflicht erfüllt hat.“
* **§ 746 Abs 4 ASVG:** „Abweichend von § 59 Abs. 1 dritter Satz berechnet sich der Hundertsatz der rückständigen Beiträge im Zeitraum vom 1. Juli 2021 bis zum 30. September 2022 aus dem Basiszinssatz zuzüglich zwei Prozentpunkten.“

## Rechtsprechung

Zu § 59 nicht abgefragt.

## Spannungen

**Wortlaut:**
* Der Hundertsatz wird für ein Kalenderjahr aus dem Basiszinssatz des 31. Oktober berechnet; der Text regelt daneben die
  Neuberechnung bei einer Änderung des Hundertsatzes. Das Modell verlangt den Basiszinssatz jedes Stichtags als Eingabe.
* § 746 Abs 4 bestimmt den Hundertsatz nach dem Zeitraum, in dem er gilt, für rückständige Beiträge ohne Einschränkung auf
  Beitragszeiträume. § 59 Abs 1 Schlussteil Satz 4 rechnet noch nicht vorgeschriebene Zinsen aus älteren Beitragszeiträumen mit dem
  geänderten Hundertsatz. Wie beides bei einer Zinsrechnung nach dem 30. September 2022 für Tage im Fenster zusammentrifft, sagt der
  Text nicht.

## Annahmen

Der Basiszinssatz ist Eingabe in Basispunkten (er ändert sich außerhalb des ASVG). Auch im Zeitraum des § 746 Abs 4 zählt der
Stand vom 31. Oktober des Vorjahres: Abs 4 nennt keinen Stichtag, das Modell liest die Stichtagsregel des § 59 weiter (Lesart).

## Mutation

Überleben muss die Vertauschung der zwei Voraussetzungen des Satzes 2 in `nachlass`: die Verknüpfung ist symmetrisch.

## Nicht modelliert

Die verzugszinsenfreie Stundung der Beiträge für Februar bis April 2020 (§ 733 ASVG, befristet) rechnet `verzugszinsenGeschuldet`
nicht: für diese Zeiträume vorher prüfen (`ASVG.BeitragsrueckstandCorona733`). Die Zinsrechnung nach Tagen (der Text nennt nur den Hundertsatz), die Aufteilung zwischen den Trägern (Abs 4) und der
Verweis auf § 108 Abs 3 BAO.

## Stellen

@nicht-modelliert p59/abs1/s1/satz5: Verweis auf § 108 Abs 3 BAO, dessen Inhalt nicht geladen ist
@nicht-modelliert p59/abs4: Verrechnung zwischen den Trägern, nur Rahmen (Katalog-Regel)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 746 Abs 4 ASVG (Verzugszinsen) | `asvg_verzugszinsenGeschuldet59`, `asvg_nachsicht59`, `asvg_zinssatz746_fenster`

namespace AustrianLawLean.ASVG.Verzugszinsen59

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 59 Abs 1 Z 1 und 2: Die Frist beginnt mit der Fälligkeit, in den Fällen des § 4 Abs 4 (freie Dienstnehmer) mit dem Ende des
    Monats, in dem der Dienstgeber Entgelt leistet. Fehlt dort der Zahlungstag, ist der Beginn unbekannt (`none`).

    @key p59/abs1/satz1
    @key p59/abs1/z1
    @key p59/abs1/z2 -/
def fristbeginn (freierDienstnehmer : Bool) (faellig : Datum) (entgeltZahlung : Option Datum) : Option Datum :=
  if freierDienstnehmer then
    entgeltZahlung.map (fun z => ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩)
  else some faellig

/-- § 59 Abs 1 Schlussteil Satz 1 und 2: Verzugszinsen, wenn die Einzahlung nicht folgenlos blieb (folgenlos aus
    `ASVG.Faelligkeit58.einzahlungFolgenlos`) und weder ein Beitragszuschlag (§ 113 Abs 1) noch ein Säumniszuschlag
    (§ 114 Abs 1) vorgeschrieben wird.

    @key p59/abs1/s1/satz1
    @key p59/abs1/s1/satz2 -/
def verzugszinsenGeschuldet (folgenlos : Wertung) (beitragszuschlag113 saeumniszuschlag114 : Bool) : Wertung :=
  if beitragszuschlag113 || saeumniszuschlag114 then .nein else folgenlos.nicht

/-- § 59 Abs 1 Schlussteil Satz 3: Aufschlag auf den Basiszinssatz in Basispunkten je Kalenderjahr, ohne § 746 Abs 4: vier Prozentpunkte ab 2017
    (§ 689 Abs 1 Z 1 ASVG), acht Prozentpunkte für 2011 bis 2016 (Fassung des Budgetbegleitgesetzes 2011, § 658 Abs 1 Z 1;
    `NOR40124929`, historisch). Davor ist keine Fassung gelesen (`none`). -/
def aufschlagBp (jahr : Nat) : Option Int :=
  if jahr < 2011 then none else if jahr < 2017 then some 800 else some 400

/-- § 59 Abs 1 Schlussteil Satz 3 und § 746 Abs 4: Hundertsatz am Tag in Basispunkten: Basiszinssatz vom 31. Oktober des Vorjahres
    plus Aufschlag; vom 1. Juli 2021 bis 30. September 2022 zwei Prozentpunkte statt vier. Ohne diesen Basiszinssatz oder vor 2011
    `none`. Für Zinsen aus alten Zeiträumen, die bei einer Änderung noch nicht vorgeschrieben waren, gilt nach `geaenderterSatzBp`
    der geänderte Satz.

    @key p59/abs1/s1/satz3
    @key 10008147/p746/abs4 -/
def zinssatzBp (tag : Datum) (basisBpAm : Datum → Option Int) : Option Int :=
  let aufschlag := if Datum.le ⟨2021, 7, 1⟩ tag && Datum.le tag ⟨2022, 9, 30⟩ then some 200 else aufschlagBp tag.jahr
  match aufschlag with
  | none => none
  | some a => (basisBpAm ⟨tag.jahr - 1, 10, 31⟩).map (· + a)

/-- § 59 Abs 1 Schlussteil Satz 4: Für Beitragszeiträume vor der Änderung gilt der neue Hundertsatz, soweit die Zinsen zum
    Änderungszeitpunkt nicht schon vorgeschrieben sind; für vorgeschriebene sagt der Satz nichts (`none`), ebenso für
    Zeiträume nach der Änderung.

    @key p59/abs1/s1/satz4 -/
def geaenderterSatzBp (zeitraumVorAenderung bereitsVorgeschrieben : Bool) (neu : Int) : Option Int :=
  if zeitraumVorAenderung && !bereitsVorgeschrieben then some neu else none

/-- § 59 Abs 1 Schlussteil Satz 6: Die rückständigen Beiträge dürfen für die Zinsrechnung auf volle Euro abgerundet werden
    (in Cent; eine Befugnis, keine Pflicht).

    @key p59/abs1/s1/satz6 -/
def zinsgrundlageAbgerundet (cent : Nat) : Nat := cent / 100 * 100

/-- Die Befugnisse nach § 59 Abs 2. -/
structure Nachlass where
  /-- Herabsetzung der Zinsen -/
  herabsetzung : Wertung
  /-- Nachsicht der Zinsen -/
  nachsicht : Wertung
  deriving DecidableEq, Repr

/-- § 59 Abs 2: Herabsetzen oder Nachsehen, wenn die Einhebung in voller Höhe die wirtschaftlichen Verhältnisse gefährden würde
    (Satz 1); Nachsehen überdies bei kurzfristigem Verzug und sonst regelmäßiger Erfüllung (Satz 2). `ja` heißt, der Träger darf,
    nicht, dass er muss.

    @key p59/abs2/satz1
    @key p59/abs2/satz2 -/
def nachlass (gefaehrdet kurzfristig sonstRegelmaessig : Wertung) : Nachlass :=
  { herabsetzung := gefaehrdet, nachsicht := Wertung.oder gefaehrdet (Wertung.und kurzfristig sonstRegelmaessig) }

/-- Freie Dienstnehmer: Zahlung im Februar 2026, Fristbeginn 28. Februar; sonst der Fälligkeitstag; ohne Zahlungstag unbekannt. -/
theorem asvg_fristbeginn59 :
    fristbeginn true ⟨2026, 1, 31⟩ (some ⟨2026, 2, 10⟩) = some ⟨2026, 2, 28⟩ ∧
    fristbeginn false ⟨2026, 1, 31⟩ (some ⟨2026, 2, 10⟩) = some ⟨2026, 1, 31⟩ ∧
    fristbeginn true ⟨2026, 1, 31⟩ none = none := by decide +kernel

/-- Zuschlag schließt Verzugszinsen aus, auch bei Verspätung; folgenlose Zahlung löst keine aus. -/
theorem asvg_verzugszinsenGeschuldet59 :
    verzugszinsenGeschuldet .nein false false = .ja ∧ verzugszinsenGeschuldet .ja false false = .nein ∧
    verzugszinsenGeschuldet .nein true false = .nein ∧ verzugszinsenGeschuldet .nein false true = .nein ∧
    verzugszinsenGeschuldet .offen false false = .offen := by decide

/-- Für 2027 zählt der Basiszinssatz vom 31. Oktober 2026, nicht der spätere. -/
theorem asvg_zinssatz59 :
    zinssatzBp ⟨2027, 1, 1⟩ (fun d => if d = ⟨2026, 10, 31⟩ then some 153 else if d = ⟨2026, 12, 31⟩ then some 203 else none) =
      some 553 ∧ zinssatzBp ⟨2027, 1, 1⟩ (fun _ => none) = none ∧
    zinssatzBp ⟨2010, 12, 31⟩ (fun _ => some 0) = none ∧ zinssatzBp ⟨2011, 1, 1⟩ (fun _ => some 0) = some 800 ∧
    zinssatzBp ⟨2016, 12, 31⟩ (fun _ => some 0) = some 800 ∧ zinssatzBp ⟨2017, 1, 1⟩ (fun _ => some 0) = some 400 := by
  decide +kernel

/-- § 746 Abs 4: Mit Basiszinssatz −0,62 % (Beispielwert) gilt im Fenster 1,38 %, davor und danach 3,38 %. -/
theorem asvg_zinssatz746_fenster :
    zinssatzBp ⟨2021, 6, 30⟩ (fun _ => some (-62)) = some 338 ∧
    zinssatzBp ⟨2021, 7, 1⟩ (fun _ => some (-62)) = some 138 ∧
    zinssatzBp ⟨2022, 9, 30⟩ (fun _ => some (-62)) = some 138 ∧
    zinssatzBp ⟨2022, 10, 1⟩ (fun _ => some (-62)) = some 338 ∧
    zinssatzBp ⟨2022, 1, 1⟩ (fun d => if d = ⟨2021, 10, 31⟩ then some 0 else none) = some 200 ∧
    zinssatzBp ⟨2022, 1, 1⟩ (fun _ => none) = none := by decide +kernel

/-- Änderung des Hundertsatzes: nur noch nicht vorgeschriebene Zinsen früherer Zeiträume. -/
theorem asvg_aenderungZinssatz59 (neu : Int) :
    geaenderterSatzBp true false neu = some neu ∧ geaenderterSatzBp true true neu = none ∧
    geaenderterSatzBp false false neu = none := by simp [geaenderterSatzBp]

/-- Abrunden auf volle Euro: höchstens 99 Cent weniger, nie mehr. -/
theorem asvg_zinsgrundlage59 (c : Nat) : zinsgrundlageAbgerundet c ≤ c ∧ c < zinsgrundlageAbgerundet c + 100 := by
  simp only [zinsgrundlageAbgerundet]; omega

/-- Nachsicht: eine Gefährdung genügt allein; sonst braucht es kurzfristigen Verzug und regelmäßige Zahlung zusammen. -/
theorem asvg_nachsicht59 :
    nachlass .ja .nein .nein = ⟨.ja, .ja⟩ ∧ nachlass .nein .ja .ja = ⟨.nein, .ja⟩ ∧
    nachlass .nein .ja .nein = ⟨.nein, .nein⟩ ∧ nachlass .nein .nein .ja = ⟨.nein, .nein⟩ ∧
    nachlass .nein .offen .ja = ⟨.nein, .offen⟩ := by decide

end AustrianLawLean.ASVG.Verzugszinsen59
