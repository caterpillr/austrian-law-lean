import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflanzenschutzgesetz 2018: Aufbewahrung der Unterlagen (§ 7 Abs 3 Z 2)

Keine Rechtsauskunft. Siehe README.

Fassung: § 7 (`NOR40204871`), Pflanzenschutzgesetz 2018 (Gesetzesnummer `20010262`), seit 14. Dezember 2019 (vgl. § 19 Abs 1 in
`PflSchG.Strafen`).

Zitat (wörtlich, § 7 Abs 3 Z 2 Schlussteil):
* „zu führen und sachdienliche Unterlagen mindestens ein Jahr lang aufzubewahren;“

Lesarten (nicht im Gesetz entschieden):
* **Beginn der Frist:** Das Gesetz nennt keinen Beginn der Aufbewahrung. Die Eingabe `beginn` ist der Tag der Aufzeichnung (Annahme).
* **Ende der Frist:** `ende` ist der erste Tag, an dem die Unterlagen weg dürfen. Ein Jahr lang ist die Zeit bis zum Jahrestag des
  Beginns (Datumsrechnung mit `Datum.plusJahre`). Ob der Tag vor dem Jahrestag noch mitzählt, ist als Lesart gesetzt, nicht geregelt.
* **Geltungsbereich:** Die Pflicht trifft registrierte Unternehmer (§ 7 Abs 1). Ob der Betrieb registriert ist, ist Voraussetzung
  und wird hier nicht geprüft.
* **Wahrheit der Aufzeichnungen:** Vollständigkeit der Angaben (Z 2 lit a bis c) wird nicht geprüft; es geht nur um die Dauer.

## Geltungsbeginn

In Kraft seit 14. Dezember 2019 (§ 19 Abs 1 des Gesetzes). Für einen Stichtag davor gibt `aufbewahrungAm` `none` aus: das
Pflanzenschutzgesetz 2011 ist nicht modelliert.

## Rechtsprechung

Abgefragt im RIS (Vwgh, Vfgh, Lvwg, Justiz) zu „PflSchG 2018“ und „Pflanzenschutzgesetz 2018“: keine Entscheidung. Es gibt also
keinen Rechtssatz zu § 7 Abs 3 Z 2.

## Befunde

* **Eine Aufbewahrung, die vor dem Jahrestag endet, verletzt die Pflicht (`.nein`).** Das gilt nach der Lesart oben: die Unterlagen
  werden weggegeben, bevor ein Jahr um ist.
* **Am Jahrestag selbst ist das Ergebnis `.offen`:** ob der Jahrestag noch zur Frist gehört, regelt das Gesetz nicht.
* **Eine Aufbewahrung über den Jahrestag hinaus steht der Pflicht nicht entgegen (`.ja`).** Das ist nur eine notwendige
  Bedingung: ob die Unterlagen vollständig sind (Z 2 lit a bis c) und ob die Pflicht insgesamt erfüllt ist, sagt das Modell nicht.
  `.ja` heißt nur, dass § 7 Abs 3 Z 2 nicht entgegensteht. Für die Rückverfolgbarkeits-Aufzeichnungen nach Art 69 Abs 1 bis 3 der
  Verordnung (EU) 2016/2031 verlangt Art 69 Abs 4 unmittelbar mindestens drei Jahre ab Lieferung bzw. Auslieferung.

## Nicht modelliert

* Art 69 der Verordnung (EU) 2016/2031 (Rückverfolgbarkeit): Aufbewahrung der dort genannten Aufzeichnungen mindestens drei Jahre
  (Abs 4; Abweichungen durch Durchführungsrechtsakte nach Abs 5 nicht geprüft).
* Die Pflichten des § 7 Abs 1 und 2 (Meldung atypischer Schädlingsauftreten) und Abs 3 Z 1 und Z 3 bis Z 7 (Plan, Kontakt,
  Lokalaugenschein, Zugang, Mitteilung von Rechtsformänderungen, Zusammenarbeit).
* Die Strafbarkeit einer Verletzung (§ 14 Abs 1, siehe `PflSchG.Strafen`).
* Die Fassung vor dem 14. Dezember 2019.

Zuordnung der übrigen Stellen:

* @nicht-modelliert 20010262/p7/abs1: Unbeschadet der Unionspflichten: Verweis auf die Verordnung (EU) 2017/625, keine Rechtsfolge im Modell.
* @nicht-modelliert 20010262/p7/abs2: Meldung atypischen Schädlingsauftretens an den Landeshauptmann: keine Frist, keine Zahl.
* @nicht-modelliert 20010262/p7/abs3/z1: Plan der Betriebsstätte: kein Rechenwert.
* @nicht-modelliert 20010262/p7/abs3/z2/lita: Vollständigkeit der Angaben: keine Zahl, nur Inhalt der Aufzeichnung.
* @nicht-modelliert 20010262/p7/abs3/z2/litb: Vollständigkeit der Angaben: keine Zahl, nur Inhalt der Aufzeichnung.
* @nicht-modelliert 20010262/p7/abs3/z2/litc: Vollständigkeit der Angaben: keine Zahl, nur Inhalt der Aufzeichnung.
* @nicht-modelliert 20010262/p7/abs3/satz1: Einleitung der Pflichtenliste: keine Rechtsfolge im Modell.
* @nicht-modelliert 20010262/p7/abs3/z2/satz1: Aufzeichnungspflicht selbst (Inhalt): keine Zahl; nur der Schlussteil ist Dauer.
* @nicht-modelliert 20010262/p7/abs3/z3: Ansprechperson: keine Zahl.
* @nicht-modelliert 20010262/p7/abs3/z4: Lokalaugenschein: „zur geeigneten Zeit“, keine Zahl.
* @nicht-modelliert 20010262/p7/abs3/z5: Zugang für Kontrollorgane: keine Zahl.
* @nicht-modelliert 20010262/p7/abs3/z6: Mitteilung von Änderungen: „unverzüglich“, keine Zahl.
* @nicht-modelliert 20010262/p7/abs3/z7: Zusammenarbeit: keine Zahl.
-/

-- Modultabelle: § 7 Abs 3 Z 2 Pflanzenschutzgesetz 2018 (Aufbewahrung mindestens ein Jahr bis zum Jahrestag) | `pflschg_aufbewahrung_vor_jahrestag_nein`, `pflschg_aufbewahrung_nach_jahrestag_ja`

namespace AustrianLawLean.PflSchG.Aufzeichnungen

open AustrianLawLean.Grundlagen

/-- Inkrafttreten des Gesetzes (§ 19 Abs 1): 14. Dezember 2019. -/
def inkraft : Datum := ⟨2019, 12, 14⟩

/-- @key 20010262/p7/abs3/z2/s1
    Ob die Aufbewahrung, die am Tag `beginn` beginnt und am Tag `ende` endet (erster Tag ohne Aufbewahrung), der Pflicht des
    § 7 Abs 3 Z 2 „mindestens ein Jahr lang“ nicht entgegensteht. `nein`: `ende` liegt vor dem Jahrestag von `beginn`.
    `offen`: `ende` ist der Jahrestag selbst. `ja`: `ende` liegt nach dem Jahrestag (notwendige Bedingung, keine Erfüllung der ganzen Pflicht). -/
def aufbewahrungStehtNichtEntgegen (beginn ende : Datum) : Wertung.Wertung :=
  let jahrestag := Datum.plusJahre beginn 1
  if Datum.lt ende jahrestag then .nein
  else if Datum.schluessel ende == Datum.schluessel jahrestag then .offen
  else .ja

/-- Wie `aufbewahrungStehtNichtEntgegen`, aber nur am oder nach dem Inkrafttreten (§ 19 Abs 1). `none` davor und bei ungültigem Stichtag. -/
def aufbewahrungAm (stichtag beginn ende : Datum) : Option Wertung.Wertung :=
  if stichtag.gueltig && Datum.le inkraft stichtag then some (aufbewahrungStehtNichtEntgegen beginn ende) else none

/-- **Satz (vor dem Jahrestag):** Endet die Aufbewahrung vor dem Jahrestag des Beginns, verletzt sie § 7 Abs 3 Z 2. -/
theorem pflschg_aufbewahrung_vor_jahrestag_nein (beginn ende : Datum) (h : Datum.lt ende (Datum.plusJahre beginn 1) = true) :
    aufbewahrungStehtNichtEntgegen beginn ende = .nein := by
  simp [aufbewahrungStehtNichtEntgegen, h]

/-- **Satz (nach dem Jahrestag):** Endet die Aufbewahrung nach dem Jahrestag, steht die Dauer der Pflicht nicht entgegen. -/
theorem pflschg_aufbewahrung_nach_jahrestag_ja (beginn ende : Datum)
    (h1 : Datum.lt ende (Datum.plusJahre beginn 1) = false)
    (h2 : Datum.schluessel ende ≠ Datum.schluessel (Datum.plusJahre beginn 1)) :
    aufbewahrungStehtNichtEntgegen beginn ende = .ja := by
  simp [aufbewahrungStehtNichtEntgegen, h1, h2]

/-- Beispiel (Grenze am Jahrestag): Beginn 1. März 2020. Am 28. Februar 2021 weg: `nein`. Am 1. März 2021 weg: `offen`. Am 2. März 2021: `ja`. -/
example : aufbewahrungStehtNichtEntgegen ⟨2020, 3, 1⟩ ⟨2021, 2, 28⟩ = .nein ∧
    aufbewahrungStehtNichtEntgegen ⟨2020, 3, 1⟩ ⟨2021, 3, 1⟩ = .offen ∧
    aufbewahrungStehtNichtEntgegen ⟨2020, 3, 1⟩ ⟨2021, 3, 2⟩ = .ja := by
  decide

/-- Beispiel (Schaltjahr): Beginn 29. Februar 2020; am 27. Februar 2021 weggegeben ist `nein`, egal wie der Jahrestag fällt. -/
example : aufbewahrungStehtNichtEntgegen ⟨2020, 2, 29⟩ ⟨2021, 2, 27⟩ = .nein := by
  decide

/-- Beispiel (Stichtag): Eine Aufbewahrung am 13. Dezember 2019 ist nicht nach diesem Gesetz zu beurteilen, am 14. Dezember 2019 schon. -/
example : aufbewahrungAm ⟨2019, 12, 13⟩ ⟨2019, 12, 13⟩ ⟨2020, 12, 13⟩ = none ∧
    aufbewahrungAm ⟨2019, 12, 14⟩ ⟨2019, 12, 14⟩ ⟨2020, 12, 13⟩ = some .nein := by
  decide

end AustrianLawLean.PflSchG.Aufzeichnungen
