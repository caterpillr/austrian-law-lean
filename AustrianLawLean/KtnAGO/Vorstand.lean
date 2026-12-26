import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Kärntner Allgemeine Gemeindeordnung: Gemeindevorstand, Absetzung des Bürgermeisters und Abberufung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Allgemeine Gemeindeordnung, Gesetzesnummer 10000276, Fassung vom 26. Dezember 2026:
§ 22 (`LKT40010148`, seit 1. April 2015), § 24 (`LKT40017173`, Nachwahl), § 66 (`LKT12005024`, seit 6. Oktober 1998), § 67 (`LKT40017195`, seit
1. Jänner 2023). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 22 Abs 1:** „Der Gemeindevorstand besteht aus dem Bürgermeister und zwei Vizebürgermeistern und in Gemeinden mit mehr als
  1000 Einwohnern auch aus weiteren Mitgliedern.“ Die Gesamtzahl: 15 Mitglieder des Gemeinderates 4, 19: 5, 23: 6, 27, 31 und
  35: 7.
* **§ 22 Abs 3:** „Der Bürgermeister ist in die Gesamtzahl der Mitglieder des Gemeindevorstandes (Abs. 1) nur dann einzurechnen,
  wenn er einer Gemeinderatspartei angehört, die Anspruch auf Vertretung im Gemeindevorstand hat“
* **§ 66 Abs 2:** „Für einen Beschluß des Gemeinderates auf Erlassung einer Verordnung auf Durchführung eines Volksentscheides zur
  Frage, ob der Bürgermeister abgesetzt werden soll, ist die Anwesenheit von mindestens drei Vierteln der Mitglieder des
  Gemeinderates und eine Mehrheit von mindestens zwei Dritteln der Stimmen erforderlich.“
* **§ 66 Abs 3:** „Wurde mehr als die Hälfte der abgegebenen gültigen Stimmen des Volksentscheides für die Absetzung des
  Bürgermeisters abgegeben, so endet das Amt des Bürgermeisters“
* **§ 67 Abs 2:** „Ein Antrag auf Abwahl nach Abs. 1 lit. a muß von mehr als der Hälfte der Mitglieder jener Gemeinderatspartei,
  auf deren Vorschlag“ das Mitglied gewählt wurde, „in einer Sitzung des Gemeinderates eingebracht werden.“
* **§ 67 Abs 4:** „Über einen ordnungsgemäßen Antrag auf Abwahl ist in geheimer Wahl mit Stimmzetteln zu entscheiden“; abgewählt
  ist, wenn die Ja-Stimmen (lit a) „mehr als der Hälfte der Mitglieder jener Gemeinderatspartei“ entsprechen oder (lit b) „mehr
  als die Hälfte der abgegebenen Stimmen“ auf Abberufung lautet.
* **§ 24 Abs 8:** „Im Falle des Endens des Amtes eines Vizebürgermeisters oder eines sonstigen Mitgliedes des Gemeindevorstandes
  sind innerhalb von acht Wochen Nachwahlen durchzuführen.“

## Geltungsbeginn

§ 22 gilt seit 1. April 2015; die Änderung der Gesamtzahl war ‚mit Beginn der auf die Kundmachung dieses Gesetzes folgenden
Amtsperiode des Gemeinderates‘ anzuwenden (LGBl. Nr. 3/2015), davor (`LKT12004978`) hatten 35 Gemeinderatsmitglieder einen
Vorstand mit 9. Weil die Amtsperiode im Frühjahr 2015 begann, wendet das Modell die neue Zahl ab 1. April 2015 an (*Lesart*) und
gibt davor `none`. § 66 gilt seit 1998, § 67 seit 2023; davor `none`.

## Lesarten

* **„zwei Dritteln der Stimmen“ (§ 66 Abs 2).** Die abgegebenen Stimmen; die Anwesenheit ist gesondert gefordert.
* **Ersatzmitglieder.** § 67 erfasst sie ebenso.
* **Acht Wochen.** 56 Tage ab dem Ende des Amtes.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚K-AGO §66‘ und ‚§67‘): kein Treffer.

## Befunde

* **Zwei Fassungen der Vorstandsgröße (`ktn_vorstand_35_sieben`).** Seit 2015 sieben, nicht neun.
* **Die Abwahl durch die Partei braucht mehr als die Hälfte aller Parteimitglieder, nicht der Abstimmenden
  (`ktn_abwahl_zaehlt_alle_parteimitglieder`).**

## Nicht modelliert

* Die Wahlen (§§ 23, 23a, 24 Abs 1 bis 7a), das Ende des Amtes durch Verzicht, Verurteilung oder Amtsverlust (§§ 65, 68a), die
  Vertretung (§ 68) und die Regeln des Volksentscheides (§§ 51 bis 53).

-/

-- Modultabelle: §§ 22, 24 Abs 8, 66, 67 K-AGO | `ktn_vorstand_35_sieben`, `ktn_abwahl_zaehlt_alle_parteimitglieder`, `ktn_absetzung_beschluss_beispiel`

namespace AustrianLawLean.KtnAGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 22. -/
def beginn22 : Datum := ⟨2015, 4, 1⟩

/-- Beginn der modellierten Fassung des § 66. -/
def beginn66 : Datum := ⟨1998, 10, 6⟩

/-- Beginn der modellierten Fassung des § 67. -/
def beginn67 : Datum := ⟨2023, 1, 1⟩

/-- § 22 Abs 1: Gesamtzahl des Gemeindevorstandes nach der Zahl der Gemeinderatsmitglieder; `some none`, wenn die Staffel die
Zahl nicht nennt. -/
def vorstandsgroesse (stichtag : Datum) (gemeinderaete : Nat) : Option (Option Nat) :=
  seit beginn22 stichtag
    (if gemeinderaete = 15 then some 4 else if gemeinderaete = 19 then some 5 else if gemeinderaete = 23 then some 6
     else if gemeinderaete = 27 ∨ gemeinderaete = 31 ∨ gemeinderaete = 35 then some 7 else none)

/-- § 22 Abs 3: Zahl der Personen im Vorstand: der Bürgermeister ist nur eingerechnet, wenn seine Partei Anspruch hat. -/
def mitgliederMitBuergermeister (gesamtzahl : Nat) (bgmFraktionMitAnspruch : Bool) : Nat :=
  if bgmFraktionMitAnspruch then gesamtzahl else gesamtzahl + 1

/-- § 66 Abs 2: Beschluss zum Volksentscheid: drei Viertel der Mitglieder anwesend, zwei Drittel der Stimmen. -/
def absetzungEingeleitet (stichtag : Datum) (anwesend mitglieder ja nein : Nat) : Option Wertung :=
  seit beginn66 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja + nein then .offen
     else Wertung.ofBool (decide (3 * mitglieder ≤ 4 * anwesend) && decide (0 < ja) && mindestensZweiDrittel ja (ja + nein)))

/-- § 66 Abs 3: Das Amt endet bei mehr als der Hälfte der gültigen Stimmen für die Absetzung. -/
def amtEndet (stichtag : Datum) (ja gueltige : Nat) : Option Wertung :=
  seit beginn66 stichtag (pruefeZahl ja gueltige (mehrAlsHaelfte ja gueltige))

/-- § 67 Abs 2: Der Antrag der Partei braucht mehr als die Hälfte ihrer Mitglieder. -/
def abwahlAntrag (stichtag : Datum) (unterschriften partei : Nat) : Option Wertung :=
  seit beginn67 stichtag (pruefeZahl unterschriften partei (mehrAlsHaelfte unterschriften partei))

/-- § 67 Abs 4 lit a: Abwahl durch die Partei: mehr Ja-Stimmen als die Hälfte der Parteimitglieder. -/
def abwahlDurchPartei (stichtag : Datum) (ja partei : Nat) (geheim : Bool) : Option Wertung :=
  seit beginn67 stichtag (Wertung.und (Wertung.ofBool geheim) (pruefeZahl ja partei (mehrAlsHaelfte ja partei)))

/-- § 67 Abs 4 lit b: Abwahl eines nach § 24 Abs 7a gewählten Mitglieds durch den Gemeinderat: mehr als die Hälfte der
abgegebenen Stimmen. -/
def abwahlDurchGemeinderat (stichtag : Datum) (ja abgegeben : Nat) (geheim : Bool) : Option Wertung :=
  seit beginn67 stichtag (Wertung.und (Wertung.ofBool geheim) (pruefeZahl ja abgegeben (mehrAlsHaelfte ja abgegeben)))

/-- § 24 Abs 8: Nachwahl innerhalb von acht Wochen. -/
def nachwahlRechtzeitig (ende wahl : Datum) : Option Wertung :=
  seit beginn67 ende (binnenTagen ende wahl 56)

/-! ## Vorstandsgröße -/

/-- Ab 2015 sind es bei 35 Gemeinderatsmitgliedern sieben; vor April 2015 sagt das Modell nichts. -/
theorem ktn_vorstand_35_sieben :
    vorstandsgroesse ⟨2026, 3, 1⟩ 35 = some (some 7) ∧ vorstandsgroesse ⟨2015, 3, 31⟩ 35 = none := by decide +kernel

example : vorstandsgroesse ⟨2026, 3, 1⟩ 15 = some (some 4) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 23 = some (some 6) ∧
    vorstandsgroesse ⟨2026, 3, 1⟩ 21 = some none ∧ mitgliederMitBuergermeister 5 false = 6 := by decide +kernel

/-! ## Absetzung -/

/-- Bei 19 Mitgliedern braucht es 15 Anwesende; 10 von 15 Stimmen reichen. -/
theorem ktn_absetzung_beschluss_beispiel :
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 10 5 = some .ja ∧ absetzungEingeleitet ⟨2026, 3, 1⟩ 14 19 14 0 = some .nein ∧
    absetzungEingeleitet ⟨2026, 3, 1⟩ 15 19 9 6 = some .nein := by decide +kernel

example : amtEndet ⟨2026, 3, 1⟩ 501 1000 = some .ja ∧ amtEndet ⟨2026, 3, 1⟩ 500 1000 = some .nein ∧
    amtEndet ⟨1998, 10, 5⟩ 501 1000 = none := by decide +kernel

/-! ## Abwahl -/

/-- Bei sieben Parteimitgliedern braucht die Abwahl vier Ja, auch wenn nur drei abstimmen und alle Ja sagen. -/
theorem ktn_abwahl_zaehlt_alle_parteimitglieder :
    abwahlDurchPartei ⟨2026, 3, 1⟩ 4 7 true = some .ja ∧ abwahlDurchPartei ⟨2026, 3, 1⟩ 3 7 true = some .nein ∧
    abwahlDurchGemeinderat ⟨2026, 3, 1⟩ 3 3 true = some .ja := by decide +kernel

example : abwahlAntrag ⟨2026, 3, 1⟩ 4 7 = some .ja ∧ abwahlAntrag ⟨2026, 3, 1⟩ 3 7 = some .nein ∧
    abwahlDurchPartei ⟨2026, 3, 1⟩ 7 7 false = some .nein := by decide +kernel

/-- Acht Wochen ab Montag, 2. März: bis Montag, 27. April. -/
example : nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = some .ja ∧
    nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = some .nein := by decide +kernel

example : abwahlAntrag ⟨2022, 12, 31⟩ 4 7 = none ∧ nachwahlRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 1, 5⟩ = none := by decide +kernel

end AustrianLawLean.KtnAGO.Vorstand
