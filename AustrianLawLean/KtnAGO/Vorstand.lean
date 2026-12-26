import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.KtnAGO.Gemeinderat
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Kärntner Allgemeine Gemeindeordnung: Gemeindevorstand, Absetzung des Bürgermeisters und Abberufung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Allgemeine Gemeindeordnung, Gesetzesnummer 10000276, Fassung vom 26. Dezember 2026:
§ 18 (`LKT40020034`), § 22 (`LKT40010148`, seit 1. April 2015), §§ 37 bis 39 (`LKT40009141`, `LKT12004996`, `LKT40015699`), § 24 (`LKT40017173`, Nachwahl), § 66 (`LKT12005024`, seit 6. Oktober 1998), § 67 (`LKT40017195`, seit
1. Jänner 2023). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 22 Abs 1:** „Der Gemeindevorstand besteht aus dem Bürgermeister und zwei Vizebürgermeistern und in Gemeinden mit mehr als
  1000 Einwohnern auch aus weiteren Mitgliedern.“ Die Gesamtzahl: 15 Mitglieder des Gemeinderates 4, 19: 5, 23: 6, 27, 31 und
  35: 7.
* **§ 37 Abs 1 und 2:** beschlussfähig mit „mindestens zwei Drittel seiner Mitglieder“, in der zweiten Sitzung mit „mindestens die
  Hälfte seiner Mitglieder einschließlich des Bürgermeisters“; § 38 verlangt für Wahlen dasselbe.
* **§ 39 Abs 2:** „Stimmenthaltung und Erklärungen, weder zuzustimmen noch abzulehnen, gelten als Ablehnung.“
* **§ 22 Abs 3:** „Der Bürgermeister ist in die Gesamtzahl der Mitglieder des Gemeindevorstandes (Abs. 1) nur dann einzurechnen,
  wenn er einer Gemeinderatspartei angehört, die Anspruch auf Vertretung im Gemeindevorstand hat“
* **§ 66 Abs 1:** „Für einen Beschluß des Gemeinderates auf Erlassung einer Verordnung auf Durchführung eines Volksentscheides zur
  Frage, ob der Bürgermeister abgesetzt werden soll, ist die Anwesenheit von mindestens drei Vierteln der Mitglieder des
  Gemeinderates und eine Mehrheit von mindestens zwei Dritteln der Stimmen erforderlich.“
* **§ 66 Abs 2:** „Wurde mehr als die Hälfte der abgegebenen gültigen Stimmen des Volksentscheides für die Absetzung des
  Bürgermeisters abgegeben, so endet das Amt des Bürgermeisters“
* **§ 67 Abs 2:** „Ein Antrag auf Abwahl nach Abs. 1 lit. a muß von mehr als der Hälfte der Mitglieder jener Gemeinderatspartei,
  auf deren Vorschlag“ das Mitglied gewählt wurde, „in einer Sitzung des Gemeinderates eingebracht werden.“
* **§ 67 Abs 4:** „Über einen ordnungsgemäßen Antrag auf Abwahl ist in geheimer Wahl mit Stimmzetteln zu entscheiden, wobei die
  Stimmabgabe in einer Wahlzelle zu erfolgen hat.“; abgewählt
  ist, wenn die Ja-Stimmen (lit a) „mehr als der Hälfte der Mitglieder jener Gemeinderatspartei“ entsprechen oder (lit b) „mehr
  als die Hälfte der abgegebenen Stimmen“ auf Abberufung lautet.
* **§ 24 Abs 8:** „Im Falle des Endens des Amtes eines Vizebürgermeisters oder eines sonstigen Mitgliedes des Gemeindevorstandes
  sind innerhalb von acht Wochen Nachwahlen durchzuführen.“

## Geltungsbeginn

§ 22 gilt seit 1. April 2015; die Änderung der Gesamtzahl war ‚mit Beginn der auf die Kundmachung dieses Gesetzes folgenden
Amtsperiode des Gemeinderates‘ anzuwenden (LGBl. Nr. 3/2015), davor (`LKT12004978`) hatten 35 Gemeinderatsmitglieder einen
Vorstand mit 9. Die Amtsperiode begann nach der Wahl 2015 je Gemeinde mit der ersten Sitzung; das Modell wendet die neue Zahl erst ab
1. Jänner 2016 an (*Lesart*) und gibt davor `none`. § 66 gilt seit 1998, §§ 39 und 67 in der gelesenen Fassung seit 2023; davor
`none` (der Beschluss zum Volksentscheid braucht § 39 und beginnt erst 2023).

## Lesarten

* **„zwei Dritteln der Stimmen“ (§ 66 Abs 1).** Nach § 39 Abs 2 gilt die Enthaltung als Ablehnung: zwei Drittel aller
  Anwesenden ist ja, weniger als zwei Drittel von ja und nein ist nein, dazwischen `offen`.
* **Bürgermeister oder Stellvertreter.** § 37 Abs 1 und 2 verlangen ihre Anwesenheit für die Beschlussfähigkeit
  (`KtnAGO.Gemeinderat`); ohne sie antworten die Beschlussfunktionen nein. § 66 Abs 1 nennt nur die drei Viertel; das Modell liest
  das als höhere Zahl und lässt § 37 im Übrigen gelten. § 38 nennt für Wahlen nur den Bürgermeister; das Modell zählt den
  Stellvertreter gleich (er vertritt ihn).
* **Abwahl im Gemeinderat.** Sie ist eine Wahl (§ 67 Abs 4); das Modell verlangt die Anwesenheit nach §§ 37 und 38. Die
  Stimmabgabe in der Wahlzelle und die Tagesordnung nach § 67 Abs 3 sind Annahmen.
* **Ersatzmitglieder.** § 67 erfasst sie ebenso.
* **Acht Wochen.** 56 Tage ab dem Ende des Amtes.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Allg Krnt 1998 §66‘ und ‚§67‘, nur Rechtssätze): kein
Treffer.

## Befunde

* **Zwei Fassungen der Vorstandsgröße (`ktn_vorstand_35_sieben`).** Seit 2015 sieben, nicht neun.
* **Die Abwahl durch die Partei braucht mehr als die Hälfte aller Parteimitglieder, nicht der Abstimmenden
  (`ktn_abwahl_zaehlt_alle_parteimitglieder`).**

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Wahlen (§§ 23, 23a, 24 Abs 1 bis 7a), das Ende des Amtes durch Verzicht, Verurteilung oder Amtsverlust (§§ 65, 68a), die
  Vertretung (§ 68) und die Regeln des Volksentscheides (§§ 51 bis 53).

-/

-- Modultabelle: §§ 22, 24 Abs 8, 37 bis 39, 66, 67 K-AGO | `ktn_vorstand_35_sieben`, `ktn_abwahl_zaehlt_alle_parteimitglieder`, `ktn_absetzung_beschluss_beispiel`

namespace AustrianLawLean.KtnAGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 22. -/
def beginn22 : Datum := ⟨2016, 1, 1⟩

/-- Beginn der modellierten Fassung des § 66. -/
def beginn66 : Datum := ⟨1998, 10, 6⟩

/-- Beginn der modellierten Fassung des § 67. -/
def beginn67 : Datum := ⟨2023, 1, 1⟩

/-- § 22 Abs 1: Gesamtzahl des Gemeindevorstandes nach der Zahl der Gemeinderatsmitglieder; `some none`, wenn die Staffel die
Zahl nicht nennt. Bei 11
Mitgliedern (bis 1000 Einwohner, § 18) sind es Bürgermeister und zwei Vizebürgermeister. -/
def vorstandsgroesse (stichtag : Datum) (gemeinderaete : Nat) : Option (Option Nat) :=
  seit beginn22 stichtag
    (if gemeinderaete = 11 then some 3 else if gemeinderaete = 15 then some 4 else if gemeinderaete = 19 then some 5 else if gemeinderaete = 23 then some 6
     else if gemeinderaete = 27 ∨ gemeinderaete = 31 ∨ gemeinderaete = 35 then some 7 else none)

/-- § 22 Abs 3: Zahl der Personen im Vorstand: der Bürgermeister ist nur eingerechnet, wenn seine Partei Anspruch hat. -/
def mitgliederMitBuergermeister (gesamtzahl : Nat) (bgmFraktionMitAnspruch : Bool) : Nat :=
  if bgmFraktionMitAnspruch then gesamtzahl else gesamtzahl + 1

/-- § 37 Abs 1 und 2, § 38: Beschlussfähigkeit mit dem Bürgermeister oder seinem Stellvertreter und zwei Dritteln, in der zweiten
Sitzung mit der Hälfte (dieselbe Rechnung wie `KtnAGO.Gemeinderat`). -/
def beschlussfaehig (anwesend mitglieder : Nat) (bgmOderStellvertreter zweiteSitzung : Bool) : Wertung :=
  Wertung.oder (AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig anwesend mitglieder bgmOderStellvertreter)
    (if zweiteSitzung then AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehigZweiteSitzung anwesend mitglieder bgmOderStellvertreter
     else .nein)

/-- § 66 Abs 1 mit § 37 Abs 1: Beschluss zum Volksentscheid: Bürgermeister oder Stellvertreter und drei Viertel der Mitglieder
anwesend, zwei Drittel der Stimmen (*Lesart* zu Enthaltungen nach § 39 Abs 2 und zu § 37, siehe Kopf). -/
def absetzungEingeleitet (stichtag : Datum) (anwesend mitglieder ja nein : Nat) (bgmOderStellvertreter : Bool) : Option Wertung :=
  seit beginn67 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja + nein then .offen
     else if !(bgmOderStellvertreter && decide (3 * mitglieder ≤ 4 * anwesend) && decide (0 < ja) &&
       mindestensZweiDrittel ja (ja + nein)) then .nein
     else if mindestensZweiDrittel ja anwesend then .ja else .offen)

/-- § 66 Abs 2: Das Amt endet bei mehr als der Hälfte der gültigen Stimmen für die Absetzung. -/
def amtEndet (stichtag : Datum) (ja gueltige : Nat) : Option Wertung :=
  seit beginn66 stichtag (pruefeZahl ja gueltige (mehrAlsHaelfte ja gueltige))

/-- § 67 Abs 2: Der Antrag der Partei braucht mehr als die Hälfte ihrer Mitglieder. -/
def abwahlAntrag (stichtag : Datum) (unterschriften partei : Nat) : Option Wertung :=
  seit beginn67 stichtag (pruefeZahl unterschriften partei (mehrAlsHaelfte unterschriften partei))

/-- § 67 Abs 4 lit a mit §§ 37, 38: Abwahl durch die Partei in geheimer Wahl in beschlussfähiger Sitzung: mehr Ja-Stimmen als
die Hälfte der Parteimitglieder. -/
def abwahlDurchPartei (stichtag : Datum) (ja partei anwesend mitglieder : Nat) (geheim bgmOderStellvertreter zweiteSitzung : Bool) :
    Option Wertung :=
  seit beginn67 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ mitglieder < partei ∨ anwesend < ja then .offen
     else Wertung.und (Wertung.und (Wertung.ofBool geheim) (beschlussfaehig anwesend mitglieder bgmOderStellvertreter zweiteSitzung))
       (pruefeZahl ja partei (mehrAlsHaelfte ja partei)))

/-- § 67 Abs 4 lit b mit §§ 37, 38: Abwahl eines nach § 24 Abs 7a gewählten Mitglieds durch den Gemeinderat: mehr als die Hälfte
der abgegebenen Stimmen. `abgegeben` zählt nur gültige Stimmen: Abs 4 verweist auf § 23a Abs 4, nach dem leere Stimmzettel
ungültig sind und außer Betracht bleiben. -/
def abwahlDurchGemeinderat (stichtag : Datum) (ja abgegeben anwesend mitglieder : Nat)
    (geheim bgmOderStellvertreter zweiteSitzung : Bool) : Option Wertung :=
  seit beginn67 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < abgegeben then .offen
     else Wertung.und (Wertung.und (Wertung.ofBool geheim) (beschlussfaehig anwesend mitglieder bgmOderStellvertreter zweiteSitzung))
       (pruefeZahl ja abgegeben (mehrAlsHaelfte ja abgegeben)))

/-- § 24 Abs 8: Nachwahl innerhalb von acht Wochen. -/
def nachwahlRechtzeitig (ende wahl : Datum) : Option Wertung :=
  seit beginn67 ende (binnenTagen ende wahl 56)

/-! ## Vorstandsgröße -/

/-- Ab 2016 sind es bei 35 Gemeinderatsmitgliedern sieben; davor sagt das Modell nichts. -/
theorem ktn_vorstand_35_sieben :
    vorstandsgroesse ⟨2026, 3, 1⟩ 35 = some (some 7) ∧ vorstandsgroesse ⟨2015, 12, 31⟩ 35 = none := by decide +kernel

example : vorstandsgroesse ⟨2026, 3, 1⟩ 11 = some (some 3) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 15 = some (some 4) ∧
    vorstandsgroesse ⟨2026, 3, 1⟩ 23 = some (some 6) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 21 = some none ∧
    mitgliederMitBuergermeister 5 false = 6 := by decide +kernel

/-! ## Absetzung -/

/-- Bei 19 Mitgliedern braucht es 15 Anwesende; 10 Ja bei 15 Anwesenden reichen, 9 Ja, 4 Nein nicht sicher; ohne Bürgermeister und
Stellvertreter reicht es nie. -/
theorem ktn_absetzung_beschluss_beispiel :
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 10 5 true = some .ja ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 14 19 14 0 true = some .nein ∧
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 9 4 true = some .offen ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 9 6 true = some .nein ∧
    absetzungEingeleitet ⟨2026, 3, 1⟩ 19 19 19 0 false = some .nein := by
  decide +kernel

example : amtEndet ⟨2026, 3, 1⟩ 501 1000 = some .ja ∧ amtEndet ⟨2026, 3, 1⟩ 500 1000 = some .nein ∧
    amtEndet ⟨1998, 10, 5⟩ 501 1000 = none := by decide +kernel

/-! ## Abwahl -/

/-- Bei sieben Parteimitgliedern braucht die Abwahl vier Ja, auch wenn nur drei abstimmen und alle Ja sagen. -/
theorem ktn_abwahl_zaehlt_alle_parteimitglieder :
    abwahlDurchPartei ⟨2026, 3, 1⟩ 4 7 19 23 true true false = some .ja ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 3 7 19 23 true true false = some .nein ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 3 3 19 23 true true false = some .ja := by decide +kernel

/-- Ohne Beschlussfähigkeit keine Abwahl: 12 von 23 reichen nur in der zweiten Sitzung; ohne Bürgermeister und Stellvertreter in keiner. -/
example : abwahlDurchPartei ⟨2026, 3, 1⟩ 4 7 12 23 true true false = some .nein ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 4 7 12 23 true true true = some .ja ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 3 3 3 23 true true true = some .nein ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 7 7 23 23 true false true = some .nein ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 23 23 23 23 true false false = some .nein ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 3 3 16 23 true true false = some .ja ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 3 3 15 23 true true false = some .nein := by decide +kernel

/-- Ohne Bürgermeister und Stellvertreter ist in keiner Sitzung Beschlussfähigkeit (`KtnAGO.Gemeinderat`). -/
theorem ktn_vorstand_ohne_vorsitz_nicht_beschlussfaehig (a m : Nat) (z : Bool) (hm : 0 < m) (ha : a ≤ m) :
    beschlussfaehig a m false z = .nein := by
  unfold beschlussfaehig
  rw [AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig_ohne_vorsitz a m hm ha,
    AustrianLawLean.KtnAGO.Gemeinderat.zweite_sitzung_ohne_vorsitz a m hm ha]
  cases z <;> rfl

/-- Ränder des Volksentscheids: genau drei Viertel, eine einzige Ja-Stimme, keine Stimme, unmögliche Zahlen. -/
example : absetzungEingeleitet ⟨2026, 3, 1⟩ 15 20 15 0 true = some .ja ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 1 0 true = some .offen ∧
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 0 0 true = some .nein ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 20 19 1 0 true = some .offen ∧
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 10 6 true = some .offen ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 1 1 1 0 true = some .ja ∧
    absetzungEingeleitet ⟨2022, 12, 31⟩ 15 19 10 5 true = none := by decide +kernel

/-- Ränder der Abwahl: ein Mitglied, Partei gleich dem Gemeinderat, alle Anwesenden stimmen zu, unmögliche Zahlen, Stichtag. -/
example : abwahlDurchPartei ⟨2026, 3, 1⟩ 1 1 1 1 true true false = some .ja ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 12 23 23 23 true true false = some .ja ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 19 19 19 23 true true false = some .ja ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 4 7 24 23 true true false = some .offen ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 1 1 1 1 true true false = some .ja ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 4 20 19 23 true true false = some .offen ∧
    abwahlDurchPartei ⟨2022, 12, 31⟩ 4 7 19 23 true true false = none ∧
    abwahlDurchGemeinderat ⟨2022, 12, 31⟩ 3 3 19 23 true true false = none := by decide +kernel

example : abwahlAntrag ⟨2026, 3, 1⟩ 4 7 = some .ja ∧ abwahlAntrag ⟨2026, 3, 1⟩ 3 7 = some .nein ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 7 7 19 23 false true false = some .nein := by decide +kernel

/-- Acht Wochen ab Montag, 2. März: bis Montag, 27. April. -/
example : nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = some .ja ∧
    nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = some .nein := by decide +kernel

example : abwahlAntrag ⟨2022, 12, 31⟩ 4 7 = none ∧ nachwahlRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 1, 5⟩ = none := by decide +kernel

end AustrianLawLean.KtnAGO.Vorstand
