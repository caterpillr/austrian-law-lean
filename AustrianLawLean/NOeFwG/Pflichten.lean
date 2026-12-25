import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Feuerwehrgesetz 2015: Kostenersatz, Hilfeleistung außerhalb der Gemeinde, Wahlanfechtung, Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Feuerwehrgesetz 2015 (Gesetzesnummer 20001094), Gesamtfassung abgerufen am 25. Dezember 2026. Dokumente:
§ 35 `LNO40015112`, § 66 `LNO40019588`, § 79 `LNO40015174`, § 80 `LNO40015175`, § 81 `LNO40015176`,
§ 85 `LNO40024684`, § 88 `LNO40080428`.

## Geltungsbeginn

§§ 35 und 79 bis 81 seit 1. Jänner 2016; § 66 im RIS ab 5. April 2016; § 85 ab 22. August 2017. Die Funktionen mit
Stichtag geben vor dem jeweiligen Tag `none`; die frühere Fassung des § 85 und das bis 2015 geltende NÖ Feuerwehrgesetz
(LGBl. 4400, dort kein Ersatz bei Rettungen) sind nicht modelliert.

**§ 79 Abs 2 NÖ FG 2015:** „Die Inanspruchnahme der Feuerwehr bei Bränden, bei Elementarereignissen und zur Rettung von
Menschen und Tieren bei Unfällen und Notständen begründen keinen Kostenersatz.“
**§ 79 Abs 4 NÖ FG 2015 (Auszug):** „Wer vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der den Einsatz einer
Feuerwehr auslöst, oder wer ohne hinreichenden Grund das Ausrücken der Feuerwehr veranlasst, hat der Gemeinde die Kosten
des Einsatzes und die dabei der Feuerwehr entstandenen Schäden zu ersetzen.“
**§ 85 Abs 2 NÖ FG 2015 (Auszug; die Geldstrafe reicht bis 10 000 Euro):** „… zugleich für den Fall ihrer
Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu zwei Wochen, zu bestrafen.“

## Lesarten

* **Brand und Verschulden (§ 79 Abs 2 und 4):** Abs 2 nimmt die Inanspruchnahme bei Bränden, Elementarereignissen und
  Rettungen aus, Abs 4 verpflichtet den, der vorsätzlich oder grob fahrlässig den Einsatz auslöst. Für Rettungen folgt das
  Modell dem unten genannten Erkenntnis und den dort wiedergegebenen Materialien (Abs 4 geht vor). Für Brände und
  Elementarereignisse sagen beide nichts Ausdrückliches; das Modell gibt dort `offen`.
* **Ausnahme des Abs 2 bei Abs 1 Z 3 und 4:** Die Bekämpfung einer örtlichen Gefahr begründet keinen Ersatz, soweit sie
  bei Brand, Elementarereignis oder Menschen- und Tierrettung geschieht.
* **Ein Jahr (§ 35 Abs 3):** am Jahrestag selbst ist offen, ob das Jahr schon abgelaufen ist.
* **Zwei Wochen (§ 66 Abs 2):** vom Bescheidverfahren her nach §§ 32, 33 AVG berechnet; Tag der Bekanntgabe ist Eingabe.

## Nicht modelliert

* Die Verpflichtungen und Zuständigkeiten der §§ 1 bis 34 (Feuerpolizei), § 36, § 82 (Waldbrände: Forstgesetz 1975), § 83 und § 84.
* Die Höhe der Kosten (Tarifordnung, Verordnung des Gemeinderates) und die Berechnung nach § 80 Abs 1.
* Die einzelnen Tatbestände des § 85 Abs 1 Z 1 bis 15: nur der Strafrahmen.
* Vorschriften des VStG (Verjährung, Strafbemessung).
* § 66 Abs 4 (Beschwerde an das Landesverwaltungsgericht gegen die Entscheidung über die Wahlanfechtung, binnen vier
  Wochen).

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 (Entscheidungstexte, Suchworte ‚NÖ Feuerwehrgesetz‘ oder ‚NÖ FG 2015‘: VwGH 11,
LVwG 59, ordentliche Gerichte 13, VfGH 2 Treffer; dazu die Norm §§ 76 und 79 beim LVwG). Gelesen und einschlägig:

* LVwG Niederösterreich LVwG-AV-372/001-2020, 26. Mai 2020: Für Einsätze vor dem 1. Jänner 2016 gilt das alte Gesetz; § 79
  Abs 4 wirkt nicht zurück. Zu Abs 4 gibt das Gericht den Motivenbericht wieder (Ltg.-687/F-6/1-2015) und schließt daraus,
  dass bei vorsätzlich oder grob fahrlässig verursachten Rettungseinsätzen Ersatz zu leisten ist (nicht tragend für den
  Ausgang).
* LVwG Niederösterreich LVwG-AV-1274/001-2021, 8. Oktober 2021: Kostenersatz nach § 79 ist im Verfahren nach dem AVG
  vorzuschreiben. Zum Elementarereignis hält es die Ansicht der Behörde (unter Berufung auf OGH 1 Ob 285/01w) fest,
  Wetterlagen, die innerhalb von zehn Jahren auftreten können, seien keines; das Modell führt das Merkmal als Wertung.
* LVwG Niederösterreich LVwG-AV-1568/001-2017, 21. Februar 2018: Fernbleiben von Einsätzen, Übungen und Ausbildung kann den
  Ausschluss nach § 76 Abs 4 (frühere Fassung) tragen (zu `NOeFwG.Mitglieder`).

Zur Wahlanfechtung (§ 66), zu § 35 Abs 3 und zum Strafrahmen (§ 85 Abs 2) ergaben die Abfragen keine auslegende
Entscheidung; das Modell folgt dort dem Wortlaut.

## Befunde

* **Sonderlöschmittel trotz Brand (`sonderloeschmittel_trotz_brand`).**
* **Rettung nach Leichtsinn kostet, Brand ist offen (`rettung_fahrlaessig_ersetzt`):** eine grob fahrlässig
  verursachte Rettung ist zu ersetzen, obwohl Abs 2 Rettungen ausnimmt.
-/

-- Modultabelle: §§ 35, 66, 79, 81, 85 NÖ FG 2015 (Kostenersatz, Hilfeleistungskosten, Wahlanfechtung, Strafrahmen) | `sonderloeschmittel_trotz_brand`, `rettung_fahrlaessig_ersetzt`, `anfechtung_grenzen`

namespace AustrianLawLean.NOeFwG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- RIS-Fassungsbeginn des § 66. -/
def giltAbAnfechtung : Datum := ⟨2016, 4, 5⟩
/-- § 88 Abs 1. -/
def giltAb : Datum := ⟨2016, 1, 1⟩
/-- RIS-Fassungsbeginn des § 85. -/
def giltAbStrafe : Datum := ⟨2017, 8, 22⟩

/-! ## Kostenersatz (§ 79) -/

structure Einsatzlage where
  /-- § 79 Abs 2: Brand oder Elementarereignis. -/
  brandOderElementar : Wertung
  /-- § 79 Abs 2: Rettung von Menschen und Tieren bei Unfällen und Notständen. -/
  rettung : Wertung
  /-- § 79 Abs 1 Z 3 und 4: in seinem Interesse begehrte oder erfolgte Bekämpfung einer örtlichen Gefahr, oder
  Verursacher der Gefahr, auch ohne Verschulden. -/
  oertlicheGefahr : Bool
  /-- § 79 Abs 4: vorsätzlich oder grob fahrlässig herbeigeführt. -/
  vorsatzOderGrobeFahrlaessigkeit : Wertung := .offen
  ohneHinreichendenGrund : Wertung := .offen
  /-- § 82: Waldbrand; die Kostentragung richtet sich dann nach dem Forstgesetz 1975. -/
  waldbrand : Bool
  deriving DecidableEq, Repr

/-- § 79 Abs 1 Z 3 und 4 mit Abs 2: Ersatz für die Bekämpfung einer örtlichen Gefahr an die Gemeinde.
Vor dem 1. Jänner 2016 und bei Waldbränden (§ 82) `none`. -/
def ersatzOertlicheGefahr (l : Einsatzlage) (einsatz : Datum) : Option Wertung :=
  if Datum.lt einsatz giltAb || l.waldbrand then none else
  some (Wertung.und (Wertung.ofBool l.oertlicheGefahr)
    (Wertung.nicht (Wertung.oder l.brandOderElementar l.rettung)))

/-- § 79 Abs 4: Ersatz der Einsatzkosten und Schäden bei Verschulden oder unnötigem Alarm. Eine Rettung hindert nicht
(LVwG-AV-372/001-2020); bei Brand oder Elementarereignis ist das Ergebnis `offen` (Lesart). Vor dem 1. Jänner 2016 `none`
(keine Rückwirkung), ebenso bei Waldbränden (§ 82). -/
def ersatzVerschulden (l : Einsatzlage) (einsatz : Datum) : Option Wertung :=
  if Datum.lt einsatz giltAb || l.waldbrand then none else
  some (Wertung.oder l.ohneHinreichendenGrund
    (Wertung.und l.vorsatzOderGrobeFahrlaessigkeit
      (Wertung.oder (Wertung.nicht l.brandOderElementar) .offen)))

/-- § 79 Abs 3: Sonderlöschmittel ersetzt die Person, in deren Interesse sie zur Brandbekämpfung verwendet wurden.
Bei Waldbränden (§ 82) `none`. -/
def ersatzSonderloeschmittel (brandbekaempfungMitSondermittel inIhremInteresse waldbrand : Bool) : Option Bool :=
  if waldbrand then none else some (brandbekaempfungMitSondermittel && inIhremInteresse)

/-- § 79 Abs 1 Z 1 und 2: Brandsicherheitswache oder angeordnete Brandwache. -/
def ersatzWache (sicherheitswacheBegehrtOderVorgeschrieben brandwacheAngeordnet : Bool) : Bool :=
  sicherheitswacheBegehrtOderVorgeschrieben || brandwacheAngeordnet

/-- § 81 Abs 1 und 2: Bescheid der Gemeinde (`true`) für Ersatz nach § 79 Abs 1, 3 und 4; Zivilrechtsweg (`false`)
für sonstige Hilfeleistungen nach Abs 5. -/
def vorschreibungPerBescheid (abs : Nat) : Option Bool :=
  if abs = 1 || abs = 3 || abs = 4 then some true else if abs = 5 then some false else none

/-! ## Hilfeleistung außerhalb der Gemeinde (§ 35) -/

/-- § 35 Abs 2: Verpflichtet, über Anforderung außerhalb des Gemeindegebietes zu helfen, sofern die eigenen Aufgaben
nicht beeinträchtigt werden; Betriebsfeuerwehren nur im Rahmen bestehender Vereinbarungen. -/
def auswaertsHilfepflicht (angefordert betriebsfeuerwehr vereinbarung : Bool)
    (eigeneAufgabenBeeintraechtigt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (angefordert && (!betriebsfeuerwehr || vereinbarung)))
    (Wertung.nicht eigeneAufgabenBeeintraechtigt)

/-- § 35 Abs 3 Satz 2: Kann das Landesgericht um Festsetzung angerufen werden? Ein Jahr ab der Geltendmachung ohne
Einigung; am Jahrestag `offen`. Vor dem 1. Jänner 2016 `none`. -/
def festsetzungBegehrbar (geltendmachung tag : Datum) (geeinigt : Bool) : Option Wertung :=
  if Datum.lt geltendmachung giltAb then none else
  let jahr := Datum.plusJahre geltendmachung 1
  some (if geeinigt then .nein else if Datum.lt tag jahr then .nein else if tag == jahr then .offen else .ja)

/-! ## Wahlanfechtung (§ 66) -/

/-- § 66 Abs 1: nur ein Wahlwerber, der eine Verletzung seines passiven Wahlrechts behauptet, wegen Unrichtigkeit der
Ergebnisermittlung oder gesetzwidriger Vorgänge. -/
def anfechtungsbefugt (wahlwerber behauptetPassivVerletzt : Bool) : Bool := wahlwerber && behauptetPassivVerletzt

/-- § 66 Abs 2: schriftlich, mit begründetem Antrag auf Nichtigerklärung. -/
def beschwerdeForm (schriftlich begruendeterAntrag : Bool) : Bool := schriftlich && begruendeterAntrag

/-- § 66 Abs 2 mit §§ 32, 33 AVG: letzter Tag der zwei Wochen. Vor dem 5. April 2016 `none`.
Berührt die Frist die Zeit vom 22. März bis 30. April 2020, in der das COVID-19-VwBG Fristen für verfahrenseinleitende
Anträge hemmt („nicht eingerechnet“, § 2) und Fristen in anhängigen Verfahren unterbricht (§ 1), und ist nicht geklärt,
was hier gilt: `none`. -/
def anfechtungsfristEnde (bekanntgabe : Datum) : Option Datum :=
  if Datum.lt bekanntgabe giltAbAnfechtung then none
  else if Datum.le bekanntgabe ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeAvg33 (Datum.plusTage bekanntgabe 14)) then none
  else some (fristendeAvg33 (Datum.plusTage bekanntgabe 14))

inductive Wahlorgan where
  | feuerwehr
  | uebergeordnet
  | land
  deriving DecidableEq, Repr

inductive Behoerde where
  | gemeindevorstand
  | landesfeuerwehrrat
  | landesregierung
  deriving DecidableEq, Repr

/-- § 66 Abs 3: wer über die Beschwerde entscheidet. -/
def entscheidet : Wahlorgan → Behoerde
  | .feuerwehr => .gemeindevorstand
  | .uebergeordnet => .landesfeuerwehrrat
  | .land => .landesregierung

/-! ## Strafen (§ 85) -/

/-- § 85 Abs 2: Höchststrafe in Cent und Ersatzfreiheitsstrafe in Tagen. Vor dem 22. August 2017 `none`. -/
def hoechststrafe (tat : Datum) : Option (Nat × Nat) :=
  if Datum.lt tat giltAbStrafe then none else some (1000000, 14)

/-! ## Sätze -/

private def brand : Einsatzlage := ⟨.ja, .nein, true, .nein, .nein, false⟩
private def t : Datum := ⟨2027, 1, 1⟩

theorem sonderloeschmittel_trotz_brand :
    ersatzOertlicheGefahr brand t = some .nein ∧ ersatzVerschulden brand t = some .nein ∧
    ersatzSonderloeschmittel true true false = some true ∧ ersatzSonderloeschmittel true false false = some false ∧
    ersatzSonderloeschmittel false true false = some false ∧ ersatzSonderloeschmittel true true true = none ∧
    ersatzVerschulden { brand with waldbrand := true } t = none := by decide

private def rettung : Einsatzlage := ⟨.nein, .ja, true, .ja, .nein, false⟩

/-- **Grob fahrlässig verursachte Rettung:** Ersatz nach Abs 4, nicht nach Abs 1; beim Brand offen; vor 2016 `none`. -/
theorem rettung_fahrlaessig_ersetzt :
    ersatzVerschulden rettung t = some .ja ∧ ersatzOertlicheGefahr rettung t = some .nein ∧
    ersatzVerschulden { brand with vorsatzOderGrobeFahrlaessigkeit := .ja } t = some .offen ∧
    ersatzVerschulden { brand with brandOderElementar := .nein } t = some .nein ∧
    ersatzVerschulden { brand with ohneHinreichendenGrund := .ja } t = some .ja ∧
    ersatzVerschulden rettung ⟨2016, 1, 1⟩ = some .ja ∧ ersatzVerschulden rettung ⟨2015, 12, 31⟩ = none := by decide

/-- Wo kein Ausnahmefall vorliegt, haftet der Interessent oder Verursacher der örtlichen Gefahr. -/
theorem sonstige_gefahr_ersatz (l : Einsatzlage) (d : Datum) (hd : Datum.lt d giltAb = false)
    (h₁ : l.brandOderElementar = .nein) (h₂ : l.rettung = .nein) (h₃ : l.oertlicheGefahr = true) (h₄ : l.waldbrand = false) :
    ersatzOertlicheGefahr l d = some .ja := by
  unfold ersatzOertlicheGefahr
  rw [hd, h₁, h₂, h₃, h₄]
  rfl

example : ersatzOertlicheGefahr ⟨.nein, .nein, true, .nein, .nein, false⟩ t = some .ja ∧
    ersatzOertlicheGefahr ⟨.nein, .nein, false, .nein, .nein, false⟩ t = some .nein ∧
    ersatzOertlicheGefahr brand ⟨2015, 12, 31⟩ = none ∧
    ersatzWache true false = true ∧ ersatzWache false true = true ∧ ersatzWache false false = false ∧
    vorschreibungPerBescheid 1 = some true ∧ vorschreibungPerBescheid 3 = some true ∧
    vorschreibungPerBescheid 4 = some true ∧ vorschreibungPerBescheid 5 = some false ∧
    vorschreibungPerBescheid 2 = none ∧ auswaertsHilfepflicht true false false .nein = .ja ∧
    auswaertsHilfepflicht true false false .ja = .nein ∧ auswaertsHilfepflicht false false false .nein = .nein ∧
    auswaertsHilfepflicht true false false .offen = .offen ∧ auswaertsHilfepflicht true true false .nein = .nein ∧
    auswaertsHilfepflicht true true true .nein = .ja := by decide

example : festsetzungBegehrbar ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ false = some .nein ∧
    festsetzungBegehrbar ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false = some .offen ∧
    festsetzungBegehrbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ false = some .ja ∧
    festsetzungBegehrbar ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ true = some .nein ∧
    festsetzungBegehrbar ⟨2015, 12, 31⟩ ⟨2028, 3, 2⟩ false = none := by decide +kernel

/-- **Anfechtung:** Bekanntgabe am 12. Februar 2027, zwei Wochen enden am Freitag, 26. Februar; Bekanntgabe am
13. Februar: der 27. ist ein Samstag, Ende Montag, 1. März. -/
theorem anfechtung_grenzen :
    anfechtungsfristEnde ⟨2027, 2, 12⟩ = some ⟨2027, 2, 26⟩ ∧
    anfechtungsfristEnde ⟨2027, 2, 13⟩ = some ⟨2027, 3, 1⟩ ∧
    anfechtungsfristEnde ⟨2016, 4, 4⟩ = none ∧ anfechtungsfristEnde ⟨2020, 3, 8⟩ = none ∧
    anfechtungsfristEnde ⟨2020, 4, 30⟩ = none ∧
    anfechtungsbefugt true true = true ∧ anfechtungsbefugt false true = false ∧
    anfechtungsbefugt true false = false ∧ beschwerdeForm true true = true ∧ beschwerdeForm true false = false ∧
    beschwerdeForm false true = false := by decide +kernel

example : entscheidet .feuerwehr = .gemeindevorstand ∧ entscheidet .uebergeordnet = .landesfeuerwehrrat ∧
    entscheidet .land = .landesregierung := by decide

example : hoechststrafe ⟨2027, 1, 1⟩ = some (1000000, 14) ∧ hoechststrafe ⟨2017, 8, 21⟩ = none := by decide

end AustrianLawLean.NOeFwG.Pflichten
