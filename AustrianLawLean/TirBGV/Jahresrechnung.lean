import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Buchführungs- und Gebarungsverordnung für atypische Gemeindegutsagrargemeinschaften: Geltungsbereich, Jahresrechnung, Veröffentlichung (§§ 1, 9, 11)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Buchführungs- und Gebarungsverordnung für atypische Gemeindegutsagrargemeinschaften (Tirol, Gesetzesnummer `20000564`),
Gesamtfassung abgerufen am 2. Jänner 2027 (Zwischenspeicher `.ris-cache/GF_LrT_20000564_2027-01-02.html`).
Fassung: § 1 (`LTI40036690`, seit 15. Juli 2014), § 9 (`LTI40039285`, seit 1. Jänner 2017; die Fassung vom 15. Juli 2014 bis
31. Dezember 2016 ist nicht gelesen), § 11 (`LTI40036700`, seit 15. Juli 2014).

Wortlaut (Auszug):

* § 1 Abs 1: Die Verordnung „regelt die Buchhaltung und Gebarung von Agrargemeinschaften auf Gemeindegut“ im Sinn des § 33 Abs 2 lit c Z 2
  des Tiroler Flurverfassungslandesgesetzes 1996 (TFLG 1996).
* § 1 Abs 2 und 3: mehrere substanzberechtigte Gemeinden nach Maßgabe des § 36j TFLG 1996; nur teilweise auf Gemeindegut, dann nur für
  diesen Teil (§ 36a Abs 3 TFLG 1996).
* § 9 Abs 1: Jahresrechnung und Voranschlag „ausschließlich anhand der im Portal Tirol … vorgegebenen Sachkonten“; die Vorlage an die
  Agrarbehörde „ausschließlich digital über diese Portalanwendung“.
* § 11: Die Agrarbehörde hat die Jahresrechnung, „wenn diese vollständig und rechnerisch richtig ist“, auf der Internetseite des Landes
  Tirol zu veröffentlichen.

## Geltungsbeginn

Die Verordnung gilt in dieser Gesamtfassung seit 15. Juli 2014 (RIS). § 9 gilt in der jetzigen Fassung seit 1. Jänner 2017; für einen
Tag davor sagt `vorlageAm` `offen`, weil der ältere Wortlaut nicht gelesen ist.

## Lesarten und Annahmen

* **Gemeindegut** (§ 33 Abs 2 lit c Z 2 TFLG 1996) ist eine Tatsache und hier Eingabe. Der Verweis auf das Landesgesetz ist nicht gelesen.
* **Mehrere Gemeinden und Teilbestand** (§ 1 Abs 2 und 3): Das Modell sagt nur, dass die Verordnung für den Teil gilt, der auf
  Gemeindegut steht, und dass bei mehreren Gemeinden § 36j TFLG 1996 maßgeblich ist. Was § 36j sagt, ist nicht gebaut.
* **Veröffentlichung** (§ 11): Die Pflicht entsteht nur bei vollständiger und rechnerisch richtiger Jahresrechnung. Fehlt das, sagt die
  Vorschrift nichts, also `offen` und nicht `nein`.

## Befunde

* Eine Agrargemeinschaft, die nicht auf Gemeindegut steht, fällt nicht unter die Verordnung (`umfang`, Ergebnis `nicht`).
* Die Vorlage der Jahresrechnung ist nur in digitaler Form und mit den Sachkonten des Portals ordnungsgemäß (`vorlageGemaess`); eine
  Papiervorlage ist `nein`.

## Rechtsprechung

Keine Rechtssätze im RIS zur Verordnung (Abfragen vom 2. Jänner 2027, siehe `Zahlungen.lean`).

## Nicht modelliert

* @nicht-modelliert 20000564/p9/abs2: Grundsätze der ordnungsgemäßen Buchführung, Vollständigkeit und Bilanzkontinuität; Wertungen ohne Zahl.
* @nicht-modelliert 20000564/p9/abs3: Grundsätze der Richtigkeit, Vollständigkeit und Bilanzkontinuität; Wertungen ohne Zahl.
* Die Vorlage des Voranschlags und des Abschlusses an die Agrarbehörde nennt die Verordnung nur als „fristgerecht“ und „rechtzeitig“
  (§ 2 Abs 1 lit h, Abs 2 lit h und i); ein Maß an Tagen steht nicht im Text, daher nicht gebaut.
* @nicht-modelliert 20000564/p9/abs1/satz1: Stichtag 31. Dezember für Erstellung und Abschluss; keine Rechtsfolge, die das Modell braucht.
* @nicht-modelliert 20000564/p9/abs1/satz3: Abschluss des Abrechnungskontos der Nutzungsberechtigten und Voranschlag nach dem Formblatt (Anlage 1), Vorlage digital „tunlichst“; nicht gebaut.
* Vorlage des Abschlusses durch den Obmann: nicht gebaut (`vorlageGemaess` gilt für die Jahresrechnung des Substanzverwalters).
-/

-- Modultabelle: §§ 1, 9 Abs 1 und 11 Tiroler Buchführungs- und Gebarungsverordnung (Gemeindegut) | `tir_umfang_nicht_iff`

namespace AustrianLawLean.TirBGV.Jahresrechnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag der Fassung von § 9 (1. Jänner 2017). -/
def geltungsbeginnNeu : Datum := ⟨2017, 1, 1⟩

/-- Der Umfang, in dem die Verordnung für eine Agrargemeinschaft gilt (§ 1 Abs 1 bis 3). -/
inductive Umfang where
  /-- Die Verordnung gilt nicht, weil die Agrargemeinschaft nicht auf Gemeindegut steht. -/
  | nicht
  /-- Die Verordnung gilt ganz. -/
  | vollstaendig
  /-- Die Verordnung gilt nur für den Teil, der auf Gemeindegut steht (§ 1 Abs 3). -/
  | nurGemeindegutTeil
  /-- Mehrere Gemeinden: Die Verordnung gilt nach Maßgabe des § 36j TFLG 1996 (§ 1 Abs 2); dessen Inhalt ist nicht gebaut. -/
  | nachMassgabe36j
  /-- Mehrere Gemeinden und nur teilweise auf Gemeindegut: nach § 36j TFLG 1996 und nur für den Gemeindegutteil (§ 1 Abs 2 und 3). -/
  | nachMassgabe36jNurTeil
  deriving DecidableEq, Repr

/-- § 1 Abs 1 bis 3: Wer nicht auf Gemeindegut steht, fällt nicht unter die Verordnung. Bei mehreren Gemeinden gilt § 36j TFLG 1996,
    sonst bei teilweisem Bestand nur für den Gemeindegutteil, sonst ganz.
    Gemeindegut, Teilbestand und mehrere Gemeinden sind Eingaben.
    @key p1@LTI40036690/abs1
    @key p1@LTI40036690/abs2
    @key p1@LTI40036690/abs3
    -/
def umfang (gemeindegut teilweise mehrereGemeinden : Bool) : Umfang :=
  if !gemeindegut then .nicht
  else if mehrereGemeinden && teilweise then .nachMassgabe36jNurTeil
  else if mehrereGemeinden then .nachMassgabe36j
  else if teilweise then .nurGemeindegutTeil
  else .vollstaendig

/-- § 9 Abs 1 Satz 2 für die Jahresrechnung des Substanzverwalters: Die Sachkonten sind die des Portals und die Vorlage erfolgt ausschließlich
    digital über die Portalanwendung (`ueberPortal`). Fehlt eines davon, `nein`; sonst entspricht die Vorlage dieser Vorschrift (`ja`).
    @key p9/abs1/satz2
    -/
def vorlageGemaess (sachkontenDesPortals digitalVorgelegt ueberPortal : Bool) : Wertung :=
  if sachkontenDesPortals && digitalVorgelegt && ueberPortal then .ja else .nein

/-- `vorlageGemaess` mit dem Stichtag: vor dem 1. Jänner 2017 gilt der nicht gelesene ältere Wortlaut von § 9, also `offen`. -/
def vorlageAm (tag : Datum) (sachkontenDesPortals digitalVorgelegt ueberPortal : Bool) : Wertung :=
  if Datum.lt tag geltungsbeginnNeu then .offen else vorlageGemaess sachkontenDesPortals digitalVorgelegt ueberPortal

/-- § 11: Die Veröffentlichung der Jahresrechnung ist nur dann Pflicht, wenn sie vollständig und rechnerisch richtig ist. Sonst sagt
    die Vorschrift nichts, also `offen` und nicht `nein`.
    @key p11
    -/
def veroeffentlichung (vollstaendig rechnerischRichtig : Bool) : Wertung :=
  if vollstaendig && rechnerischRichtig then .ja else .offen

/-! ## Sätze -/

/-- Eine Agrargemeinschaft, die nicht auf Gemeindegut steht, fällt nicht unter die Verordnung. -/
theorem tir_umfang_nicht_iff (g t m : Bool) : umfang g t m = .nicht ↔ g = false := by
  cases g <;> cases t <;> cases m <;> simp [umfang]

/-- Beispiel: eine Agrargemeinschaft auf Gemeindegut, in einer Gemeinde, ganz auf Gemeindegut. Die Verordnung gilt ganz. -/
example : umfang true false false = .vollstaendig := by decide

/-- Beispiel: auf Gemeindegut, aber nur teilweise; es gilt nur der Gemeindegutteil. -/
example : umfang true true false = .nurGemeindegutTeil := by decide

/-- Beispiel: mehrere Gemeinden, dann § 36j TFLG 1996; ist der Bestand nur teilweise auf Gemeindegut, gilt die Verordnung zusätzlich nur für
    diesen Teil. -/
example : umfang true false true = .nachMassgabe36j ∧ umfang true true true = .nachMassgabe36jNurTeil := by decide

/-- Beispiel: nicht auf Gemeindegut; die Verordnung gilt nicht, obwohl die Vorlage sonst stimmte. -/
example : umfang false false false = .nicht := by decide

/-- Beispiel: Eine Papiervorlage ist nicht ordnungsgemäß, auch mit den Sachkonten des Portals. -/
example : vorlageGemaess true false true = .nein := by decide

/-- Beispiel: digital über die Portalanwendung mit deren Sachkonten ist ordnungsgemäß; per E-Mail nicht. -/
example : vorlageGemaess true true true = .ja ∧ vorlageGemaess true true false = .nein := by decide

/-- Beispiel: vor dem Stichtag 1. Jänner 2017 ist die Vorlage `offen`, ab dem Stichtag entscheidet die Vorschrift. -/
example : vorlageAm ⟨2016, 12, 31⟩ true true true = .offen ∧ vorlageAm ⟨2017, 1, 1⟩ true false true = .nein := by decide

/-- Beispiel: Veröffentlichung nur bei vollständiger und richtiger Jahresrechnung; sonst `offen`, nicht `nein`. -/
example : veroeffentlichung true true = .ja ∧ veroeffentlichung true false = .offen := by decide

end AustrianLawLean.TirBGV.Jahresrechnung
