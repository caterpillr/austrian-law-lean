import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Tiroler Gemeindeordnung 2001: Gemeindevorstand, Selbstauflösung und Verlust des Mandats

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 26. Dezember 2026:
§ 23 (`LTI40040211`, seit 25. August 2017), § 25 (`LTI40042516`, seit 12. Juli 2019), § 27 (`LTI40016992`, seit 1. Juli 2001), § 35 (`LTI40017000`), § 45 (`LTI40017010`).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 35 Abs 3:** „Über einen Antrag auf Selbstauflösung des Gemeinderates darf nur dann abgestimmt werden, wenn dieser in der in der
  Einladung bekannt gegebenen Tagesordnung enthalten ist.“
* **§ 45 Abs 2:** „Stimmenthaltung gilt als Ablehnung.“
* **§ 23 Abs 3:** „In Gemeinden mit höchstens 1000 Einwohnern ist ein Bürgermeister-Stellvertreter zu wählen. In Gemeinden mit
  mehr als 1000 und höchstens 5000 Einwohnern kann der Gemeinderat einen zweiten Bürgermeister-Stellvertreter wählen, wenn dies
  zur Erfüllung der Aufgaben des Gemeindevorstandes erforderlich ist. In Gemeinden mit mehr als 5000 Einwohnern sind zwei
  Bürgermeister-Stellvertreter zu wählen.“
* **§ 23 Abs 4:** „Sie darf nicht mehr als ein Viertel der Anzahl der Mitglieder des Gemeinderates betragen.“ (die Zahl der
  weiteren stimmberechtigten Mitglieder)
* **§ 27 Abs 2:** „Zu einem Beschluss über die Selbstauflösung ist die Anwesenheit von mehr als der Hälfte der Mitglieder des
  Gemeinderates und die Mehrheit von wenigstens zwei Dritteln der abgegebenen Stimmen erforderlich.“
* **§ 25 Abs 2 lit c:** „sich das Mitglied ohne triftigen Entschuldigungsgrund und trotz Aufforderung weigert, das Mandat
  auszuüben; als Weigerung der Ausübung des Mandates gilt ein dreimaliges aufeinander folgendes unentschuldigtes Fernbleiben
  von ordnungsgemäß einberufenen Sitzungen des Gemeinderates.“

## Geltungsbeginn

Die Funktionen geben vor dem Beginn der modellierten Fassung `none`. Die Fassung des § 23 vor dem 25. August 2017
(`LTI40016988`) enthielt die Staffel des Abs 3 und die Viertelgrenze gleich; die Fassung des § 25 vor dem 12. Juli 2019
(`LTI40016990`) enthielt die Weigerung mit dem dreimaligen Fernbleiben ebenfalls (gelesen am 26. Dezember 2026). § 126 Abs 2 bis 5
(sinngemäß bei der Selbstauflösung) ist nicht modelliert.

## Lesarten

* **Der zweite Stellvertreter zwischen 1001 und 5000.** Ob er „erforderlich“ ist, ist eine Wertung.
* **Weitere Mitglieder.** Mindestens eines: Abs 1 lit c nennt „einem oder mehreren weiteren stimmberechtigten Mitgliedern“.
* **Enthaltungen.** § 27 Abs 2 rechnet zwei Drittel „der abgegebenen Stimmen“, nach § 45 Abs 2 gilt die Enthaltung als
  Ablehnung. Erreicht `ja` zwei Drittel aller Anwesenden, ja; erreicht es nicht einmal zwei Drittel von ja und nein, nein;
  dazwischen `offen`.
* **Weigerung.** Das dreimalige Fernbleiben ist ein Fall der Weigerung; eine ausdrückliche Weigerung ist eine eigene Eingabe.
  Den Verlust spricht die Landesregierung mit Bescheid aus; `weigerung` prüft nur den Grund.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Tir 2001 §25‘ und ‚§27‘, nur Rechtssätze): zu § 25 ein
VwGH-Rechtssatz (2007/06/0084) zur Parteistellung im Widmungsverfahren, nicht zum Mandat; zu § 27 kein Treffer.

## Befunde

* **Ohne ausdrückliche Weigerung erst beim dritten Fernbleiben (`tir_weigerung_erst_beim_dritten_mal`).** Die Aufforderung und das
  Fehlen eines Entschuldigungsgrundes müssen hinzukommen.
* **Die Selbstauflösung rechnet Stimmen, nicht Mitglieder (`tir_aufloesung_braucht_anwesenheit`).** Ohne mehr als die Hälfte der
  Mitglieder gibt es keine Auflösung; eine Enthaltung kann die Antwort offen machen.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Wahl und Verteilung der Vorstandssitze (TGWO 1994), die Ersatzmitglieder (§ 23 Abs 5 und 6), § 26 und der Verlust des Amtes
  durch Erklärung der Landesregierung (§ 25 Abs 4 und 5).
* Die übrigen Gründe des § 25 (Wählbarkeit, Unionsbürgerschaft, Gelöbnis) und der Amtsverlust bei Angelobung als Mitglied der
  Landesregierung.

-/

-- Modultabelle: §§ 23 Abs 3 und 4, 25 Abs 2 lit c, 27 Abs 2, 35 Abs 3, 45 Abs 2 TirGO 2001 | `tir_weigerung_erst_beim_dritten_mal`, `tir_aufloesung_braucht_anwesenheit`, `tir_stellvertreter_grenzen`

namespace AustrianLawLean.TirGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 23. -/
def beginn23 : Datum := ⟨2017, 8, 25⟩

/-- Beginn der modellierten Fassung des § 25. -/
def beginn25 : Datum := ⟨2019, 7, 12⟩

/-- Beginn der modellierten Fassung des § 27. -/
def beginn27 : Datum := ⟨2001, 7, 1⟩

/-- § 23 Abs 3: Ist die Zahl der Bürgermeister-Stellvertreter zulässig? erforderlich ist die Wertung, ob ein zweiter zur
Erfüllung der Aufgaben nötig ist. -/
def stellvertreterZulaessig (stichtag : Datum) (anzahl einwohner : Nat) (erforderlich : Wertung) : Option Wertung :=
  seit beginn23 stichtag
    (if anzahl = 1 then (if 5000 < einwohner then .nein else .ja)
     else if anzahl = 2 then (if 5000 < einwohner then .ja else if 1000 < einwohner then erforderlich else .nein)
     else .nein)

/-- § 23 Abs 4: Die weiteren stimmberechtigten Mitglieder: mindestens eines, höchstens ein Viertel der Gemeinderatsmitglieder. -/
def weitereZulaessig (stichtag : Datum) (weitere gemeinderaete : Nat) : Option Bool :=
  seit beginn23 stichtag (decide (1 ≤ weitere) && decide (4 * weitere ≤ gemeinderaete))

/-- § 27 Abs 2, § 35 Abs 3, § 45 Abs 2: Selbstauflösung: auf der Tagesordnung der Einladung, mehr als die Hälfte der
Mitglieder anwesend, wenigstens zwei Drittel der Stimmen (*Lesart* zu Enthaltungen, siehe Kopf). -/
def selbstaufloesung (stichtag : Datum) (anwesend mitglieder ja nein : Nat) (aufTagesordnung : Bool) : Option Wertung :=
  seit beginn27 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja + nein then .offen
     else if !(aufTagesordnung && mehrAlsHaelfteDerMitglieder anwesend mitglieder && decide (0 < ja) &&
       mindestensZweiDrittel ja (ja + nein)) then .nein
     else if mindestensZweiDrittel ja anwesend then .ja else .offen)

/-- § 25 Abs 2 lit c: Weigerung trotz Aufforderung und ohne triftigen Grund: ausdrücklich oder durch dreimaliges aufeinander
folgendes unentschuldigtes Fernbleiben (`fehlInFolge` zählt nur unentschuldigtes Fernbleiben von ordnungsgemäß einberufenen
Sitzungen). -/
def weigerung (stichtag : Datum) (ausdruecklich : Bool) (fehlInFolge : Nat) (aufgefordert : Bool)
    (triftigerGrund : Wertung) : Option Wertung :=
  seit beginn25 stichtag
    (Wertung.und (Wertung.ofBool ((ausdruecklich || decide (3 ≤ fehlInFolge)) && aufgefordert)) (Wertung.nicht triftigerGrund))

/-! ## Vorstand -/

/-- Grenzen 1000 und 5000, beide Seiten. -/
theorem tir_stellvertreter_grenzen :
    stellvertreterZulaessig ⟨2026, 3, 1⟩ 2 1000 .ja = some .nein ∧ stellvertreterZulaessig ⟨2026, 3, 1⟩ 2 1001 .ja = some .ja ∧
    stellvertreterZulaessig ⟨2026, 3, 1⟩ 2 1001 .offen = some .offen ∧ stellvertreterZulaessig ⟨2026, 3, 1⟩ 1 5000 .nein = some .ja ∧
    stellvertreterZulaessig ⟨2026, 3, 1⟩ 1 5001 .nein = some .nein ∧ stellvertreterZulaessig ⟨2026, 3, 1⟩ 2 5001 .nein = some .ja ∧
    stellvertreterZulaessig ⟨2026, 3, 1⟩ 3 9000 .ja = some .nein := by decide +kernel

/-- Bei 17 Mitgliedern höchstens vier weitere. -/
example : weitereZulaessig ⟨2026, 3, 1⟩ 4 17 = some true ∧ weitereZulaessig ⟨2026, 3, 1⟩ 5 17 = some false ∧
    weitereZulaessig ⟨2026, 3, 1⟩ 0 17 = some false := by decide +kernel

/-! ## Selbstauflösung -/

/-- Bei 17 Mitgliedern: 11 Anwesende mit 8 Ja genügen; 8 Anwesende sind zu wenige; 7 Ja von 10 Stimmen sind offen; 6 Ja von 10
genügen nicht; ohne Tagesordnungspunkt ist es nicht möglich. -/
theorem tir_aufloesung_braucht_anwesenheit :
    selbstaufloesung ⟨2026, 3, 1⟩ 11 17 8 3 true = some .ja ∧ selbstaufloesung ⟨2026, 3, 1⟩ 8 17 7 1 true = some .nein ∧
    selbstaufloesung ⟨2026, 3, 1⟩ 11 17 7 3 true = some .offen ∧ selbstaufloesung ⟨2026, 3, 1⟩ 11 17 6 4 true = some .nein ∧
    selbstaufloesung ⟨2026, 3, 1⟩ 11 17 8 3 false = some .nein := by decide +kernel

/-- Unmögliche Zahlen bleiben offen. -/
example : selbstaufloesung ⟨2026, 3, 1⟩ 10 17 8 5 true = some .offen := by decide +kernel

/-! ## Weigerung -/

/-- Ohne ausdrückliche Weigerung reichen zwei Fehlzeiten nie. -/
theorem tir_weigerung_erst_beim_dritten_mal (grund : Wertung) (a : Bool) :
    weigerung ⟨2026, 3, 1⟩ false 2 a grund = some .nein := by
  have hb : beginn25.le ⟨2026, 3, 1⟩ = true := by decide +kernel
  cases grund <;> cases a <;> simp [weigerung, seit, hb] <;> decide

example : weigerung ⟨2026, 3, 1⟩ false 3 true .nein = some .ja ∧ weigerung ⟨2026, 3, 1⟩ false 3 false .nein = some .nein ∧
    weigerung ⟨2026, 3, 1⟩ false 3 true .offen = some .offen ∧ weigerung ⟨2026, 3, 1⟩ false 3 true .ja = some .nein ∧
    weigerung ⟨2026, 3, 1⟩ true 0 true .nein = some .ja ∧ weigerung ⟨2026, 3, 1⟩ true 0 false .nein = some .nein := by
  decide +kernel

example : stellvertreterZulaessig ⟨2017, 8, 24⟩ 1 100 .ja = none ∧ weigerung ⟨2019, 7, 11⟩ false 3 true .nein = none ∧
    selbstaufloesung ⟨2001, 6, 30⟩ 11 17 7 3 true = none := by decide +kernel

end AustrianLawLean.TirGO.Vorstand
