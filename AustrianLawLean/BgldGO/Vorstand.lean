import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Burgenländische Gemeindeordnung 2003: Gemeindevorstand und Amtsenthebung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 26. Dezember
2026: § 17 (`LBG40028809`), § 26 (`LBG40028811`), beide seit 12. Dezember 2025; § 41 (`LBG40004145`, seit 13. August 2003).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 17 Abs 1:** „Der Gemeindevorstand besteht aus dem Bürgermeister, einem oder höchstens zwei Vizebürgermeistern und den
  übrigen Gemeindevorstandsmitgliedern.“ Die Gesamtzahl: 9, 11 oder 13 Gemeinderatsmitglieder 3; 15 oder 19: 5; 21, 23 oder
  25: 7. „Der nach Abs. 3 dritter Satz nicht stimmberechtigte Bürgermeister ist in die Gesamtzahl nicht mitzuzählen.“
* **§ 26 Abs 1:** „Die Volksabstimmung ist durchzuführen, wenn sie der Gemeinderat aufgrund eines schriftlichen Antrags mit
  Zweidrittelmehrheit verlangt.“ „Der Antrag auf Durchführung einer Volksabstimmung über die Absetzung des Bürgermeisters muss
  von mindestens einem Viertel der Gemeinderatsmitglieder unterfertigt sein.“
* **§ 26 Abs 2:** „Haben an der Volksabstimmung über die Absetzung des Bürgermeisters mindestens 40 % der zum Gemeinderat
  Wahlberechtigten teilgenommen und lautet mehr als die Hälfte der abgegebenen gültigen Stimmen auf „Ja”, so gilt der
  Bürgermeister mit Kundmachung des Abstimmungsergebnisses an der Amtstafel als abgesetzt.“
* **§ 26 Abs 3:** „Der Misstrauensantrag muss von mindestens einem Viertel der Gemeinderatsmitglieder unterfertigt sein.“
* **§ 26 Abs 4:** „Bei Vornahme der Abstimmung über den Misstrauensantrag müssen mindestens drei Viertel der Mitglieder des
  Gemeinderats der betreffenden Gemeinderatspartei anwesend sein.“
* **§ 41 Abs 1 und 2:** „mindestens zwei Drittel bei der Beschlussfassung anwesend sind.“ In der neuerlichen Sitzung: „Der Gemeinderat ist
  in diesem Falle beschlussfähig, wenn mindestens die Hälfte der Mitglieder anwesend ist.“

## Geltungsbeginn

§§ 17 und 26 gelten in der modellierten Fassung seit 12. Dezember 2025 (LGBl. Nr. 97/2025, am Tag nach der Kundmachung); davor
geben die Funktionen `none`. Die Fassungen davor (`LBG40004121`, `LBG40004130`, gelesen am 26. Dezember 2026) hatten dieselbe
Staffel; § 26 Abs 3 nannte nur den aus der Mitte der Mitglieder gewählten Bürgermeister (nicht den nach § 17 Abs 4a).

## Lesarten

* **Zweidrittelmehrheit (§ 26 Abs 1).** Der Text nennt die Bezugsgröße nicht; zwei Drittel aller Mitglieder ist ja, weniger als
  zwei Drittel der Anwesenden nein, dazwischen `offen`.
* **Misstrauen nach Abs 3.** § 26 nennt keine eigene Mehrheit; das Modell nimmt die Regel des § 42 Abs 1 (einfache Mehrheit der
  Anwesenden, Enthaltung gilt als Ablehnung) und die Beschlussfähigkeit des § 41 (zwei Drittel, in der neuerlichen Sitzung die
  Hälfte), ebenso beim Verlangen nach Abs 1, wo § 26 eine Zweidrittelmehrheit vorschreibt. Die ordnungsgemäße Einladung ist
  Annahme.
* **Misstrauen nach Abs 4.** Abgestimmt wird unter den Gemeinderatsmitgliedern der Partei. § 42 Abs 1 (`LBG40028815`) spricht vom Beschluss der
  „in beschlussfähiger Anzahl anwesenden Stimmberechtigten“ des Gemeinderates; ob das auch für die Abstimmung in der Partei gilt,
  sagt § 26 Abs 4 nicht. Mehr als die Hälfte aller Parteimitglieder ist ja, höchstens die Hälfte der Anwesenden nein,
  dazwischen `offen`.
* **Vizebürgermeister.** § 17 Abs 1 lässt einen oder zwei zu; wie viele es sind, legt der Gemeinderat fest (§ 17 Abs 2). Das
  Modell prüft die Zahl.
* **Teilnahme.** „mindestens 40 %“ der Wahlberechtigten: die abgegebenen Stimmen (gültige und ungültige) sind die Teilnahme.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚Bgld GdO 2003 §26‘, nur Rechtssätze): kein Treffer.

## Befunde

* **Ohne 40 % Beteiligung bleibt der Bürgermeister (`bgld_absetzung_braucht_beteiligung`).**
* **Zwischen den Anwesenden und der Partei ist offen, ob ein Vorstandsmitglied sein Amt verliert
  (`bgld_misstrauen_vorstandsmitglied_offen`).**
* **Für die Volksabstimmung braucht es zwei Schwellen (`bgld_absetzung_grenzen_beispiel`).** 40 % Beteiligung, mehr als die
  Hälfte der gültigen Stimmen.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Wahl des Bürgermeisters und der Vorstandsmitglieder und der Anteil der Parteien (§ 17 Abs 3 bis 5, Gemeindewahlordnung),
  die Festlegung der Zahl der Vizebürgermeister in der konstituierenden Sitzung (§ 17 Abs 2 und 3a), die Funktionsperiode, die
  Tagesordnung (§ 26 Abs 5) und § 26 Abs 6.
* Das Ende des Mandats nach § 19 (in `BgldGO.Mandate`).

-/

-- Modultabelle: §§ 17 Abs 1, 26, 41 Abs 1 und 2 BgldGO 2003 | `bgld_absetzung_braucht_beteiligung`, `bgld_absetzung_grenzen_beispiel`, `bgld_vorstand_groesse`, `bgld_misstrauen_vorstandsmitglied_offen`

namespace AustrianLawLean.BgldGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung der §§ 17 und 26. -/
def beginn : Datum := ⟨2025, 12, 12⟩

/-- § 17 Abs 1: Gesamtzahl des Gemeindevorstandes ohne den nicht stimmberechtigten Bürgermeister. -/
def vorstandsgroesse (stichtag : Datum) (gemeinderaete : Nat) : Option (Option Nat) :=
  seit beginn stichtag
    (if gemeinderaete = 9 ∨ gemeinderaete = 11 ∨ gemeinderaete = 13 then some 3
     else if gemeinderaete = 15 ∨ gemeinderaete = 19 then some 5
     else if gemeinderaete = 21 ∨ gemeinderaete = 23 ∨ gemeinderaete = 25 then some 7 else none)

/-- § 17 Abs 1 letzter Satz: der nicht stimmberechtigte Bürgermeister zählt nicht mit; die Zahl der Personen am Tisch ist dann
um eins größer. -/
def mitgliederMitBuergermeister (gesamtzahl : Nat) (bgmStimmberechtigt : Bool) : Nat :=
  if bgmStimmberechtigt then gesamtzahl else gesamtzahl + 1

/-- § 17 Abs 1 Satz 1: einer oder höchstens zwei Vizebürgermeister. -/
def vizebuergermeisterZulaessig (stichtag : Datum) (anzahl : Nat) : Option Bool :=
  seit beginn stichtag (decide (1 ≤ anzahl) && decide (anzahl ≤ 2))

/-- § 26 Abs 1 Satz 4: Der Antrag auf Volksabstimmung (und nach Abs 3 der Misstrauensantrag) braucht ein Viertel der
Mitglieder. -/
def antragUnterfertigt (stichtag : Datum) (unterschriften mitglieder : Nat) : Option Wertung :=
  seit beginn stichtag (pruefeZahl unterschriften mitglieder (mindestensEinTeil 4 unterschriften mitglieder))

/-- § 41 Abs 1 und 2: Beschlussfähigkeit bei der Beschlussfassung. -/
def beschlussfaehig (anwesend mitglieder : Nat) (neuerlicheSitzung : Bool) : Bool :=
  mindestensZweiDrittel anwesend mitglieder || (neuerlicheSitzung && mindestensHaelfte anwesend mitglieder)

/-- § 26 Abs 1 Satz 2 (der schriftliche Antrag wird vorausgesetzt): Der Gemeinderat verlangt die Volksabstimmung mit Zweidrittelmehrheit (*Lesart* zur Bezugsgröße). -/
def verlangenBeschlossen (stichtag : Datum) (ja anwesend mitglieder : Nat) (neuerlicheSitzung : Bool) : Option Wertung :=
  seit beginn stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja then .offen
     else if !beschlussfaehig anwesend mitglieder neuerlicheSitzung then .nein
     else if mindestensZweiDrittel ja mitglieder then .ja
     else if mindestensZweiDrittel ja anwesend then .offen else .nein)

/-- § 26 Abs 2: Abgesetzt ist der Bürgermeister bei mindestens 40 % Teilnahme und mehr als der Hälfte der gültigen Stimmen
auf Ja. -/
def abgesetzt (stichtag : Datum) (teilgenommen wahlberechtigte ja gueltige : Nat) : Option Wertung :=
  seit beginn stichtag
    (if wahlberechtigte = 0 ∨ wahlberechtigte < teilgenommen ∨ teilgenommen < gueltige ∨ gueltige < ja then .offen
     else Wertung.ofBool (decide (2 * wahlberechtigte ≤ 5 * teilgenommen) && mehrAlsHaelfte ja gueltige))

/-- § 26 Abs 3: Misstrauen gegen einen vom Gemeinderat gewählten Bürgermeister: Antrag eines Viertels, geheime Abstimmung,
Beschlussfähigkeit (§ 41) und einfache Mehrheit (§ 42, *Lesart*). -/
def misstrauenBuergermeister (stichtag : Datum) (antragsteller ja anwesend mitglieder : Nat) (geheim neuerlicheSitzung : Bool) :
    Option Wertung :=
  seit beginn stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja ∨ mitglieder < antragsteller then .offen
     else Wertung.ofBool (mindestensEinTeil 4 antragsteller mitglieder && geheim &&
       beschlussfaehig anwesend mitglieder neuerlicheSitzung && mehrAlsHaelfte ja anwesend))

/-- § 26 Abs 4 (der schriftliche Antrag wird vorausgesetzt): Misstrauen gegen ein anderes Vorstandsmitglied durch die
Gemeinderatsmitglieder seiner Partei: geheim, drei Viertel der Partei anwesend. Mehr als die Hälfte aller Parteimitglieder ist
ja, höchstens die Hälfte der Anwesenden nein, dazwischen `offen` (die Mehrheit nennt der Absatz nicht). -/
def misstrauenVorstandsmitglied (stichtag : Datum) (ja anwesend partei : Nat) (geheim : Bool) : Option Wertung :=
  seit beginn stichtag
    (if partei = 0 ∨ partei < anwesend ∨ anwesend < ja then .offen
     else if !(geheim && decide (3 * partei ≤ 4 * anwesend) && mehrAlsHaelfte ja anwesend) then .nein
     else if mehrAlsHaelfte ja partei then .ja else .offen)

/-! ## Vorstand -/

/-- Die Staffel, mit einer nicht genannten Zahl. -/
theorem bgld_vorstand_groesse :
    vorstandsgroesse ⟨2026, 3, 1⟩ 13 = some (some 3) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 15 = some (some 5) ∧
    vorstandsgroesse ⟨2026, 3, 1⟩ 19 = some (some 5) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 21 = some (some 7) ∧
    vorstandsgroesse ⟨2026, 3, 1⟩ 25 = some (some 7) ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 17 = some none := by decide +kernel

example : mitgliederMitBuergermeister 5 true = 5 ∧ mitgliederMitBuergermeister 5 false = 6 := by decide

/-! ## Amtsenthebung -/

/-- Unter 40 % Teilnahme bleibt er, auch bei lauter Ja-Stimmen. -/
theorem bgld_absetzung_braucht_beteiligung (t w j g : Nat) (ht : t ≤ w) (hg : g ≤ t) (hj : j ≤ g) (h : 5 * t < 2 * w) :
    abgesetzt ⟨2026, 3, 1⟩ t w j g = some .nein := by
  have hb : beginn.le ⟨2026, 3, 1⟩ = true := by decide +kernel
  have h1 : ¬ (w = 0 ∨ w < t ∨ t < g ∨ g < j) := by omega
  have h2 : ¬ (2 * w ≤ 5 * t) := by omega
  simp [abgesetzt, seit, hb, h1, h2, Wertung.ofBool]

/-- 1.000 Wahlberechtigte: 400 Teilnehmende reichen, 399 nicht; 201 von 400 gültigen reichen, 200 nicht. -/
theorem bgld_absetzung_grenzen_beispiel :
    abgesetzt ⟨2026, 3, 1⟩ 400 1000 201 400 = some .ja ∧ abgesetzt ⟨2026, 3, 1⟩ 399 1000 399 399 = some .nein ∧
    abgesetzt ⟨2026, 3, 1⟩ 400 1000 200 400 = some .nein ∧ abgesetzt ⟨2026, 3, 1⟩ 400 1000 401 400 = some .offen := by
  decide +kernel

/-- Bei 15 Mitgliedern reichen vier Unterschriften, drei nicht. -/
example : antragUnterfertigt ⟨2026, 3, 1⟩ 4 15 = some .ja ∧ antragUnterfertigt ⟨2026, 3, 1⟩ 3 15 = some .nein := by
  decide +kernel

example : verlangenBeschlossen ⟨2026, 3, 1⟩ 10 12 15 false = some .ja ∧ verlangenBeschlossen ⟨2026, 3, 1⟩ 8 12 15 false = some .offen ∧
    verlangenBeschlossen ⟨2026, 3, 1⟩ 7 12 15 false = some .nein ∧ verlangenBeschlossen ⟨2026, 3, 1⟩ 13 12 15 false = some .offen ∧
    verlangenBeschlossen ⟨2026, 3, 1⟩ 8 8 15 false = some .nein ∧ verlangenBeschlossen ⟨2026, 3, 1⟩ 8 8 15 true = some .offen ∧
    verlangenBeschlossen ⟨2026, 3, 1⟩ 7 7 15 true = some .nein := by
  decide +kernel

example : misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 6 10 15 true false = some .ja ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 5 10 15 true false = some .nein ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 3 9 10 15 true false = some .nein ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 9 9 15 true false = some .nein ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 6 8 15 true true = some .ja ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 6 7 15 true true = some .nein ∧
    misstrauenBuergermeister ⟨2026, 3, 1⟩ 4 9 10 15 false false = some .nein := by decide +kernel

/-- Partei mit acht Mitgliedern, sechs anwesend: fünf Ja reichen; vier Ja sind die Mehrheit der Anwesenden, aber nicht der
Partei (offen); drei reichen nicht. Sind nur fünf da, ist die Abstimmung ausgeschlossen. -/
theorem bgld_misstrauen_vorstandsmitglied_offen :
    misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 5 6 8 true = some .ja ∧ misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 4 6 8 true = some .offen ∧
    misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 3 6 8 true = some .nein ∧ misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 5 5 8 true = some .nein ∧
    misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 6 6 8 false = some .nein := by decide +kernel

/-- Ränder: Partei mit einem Mitglied, ganze Partei anwesend, mehr Anwesende als Mitglieder. -/
example : misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 1 1 1 true = some .ja ∧
    misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 5 8 8 true = some .ja ∧
    misstrauenVorstandsmitglied ⟨2026, 3, 1⟩ 5 9 8 true = some .offen := by decide +kernel

/-- Einer und zwei Vizebürgermeister sind zulässig, keiner und drei nicht. -/
example : vizebuergermeisterZulaessig ⟨2026, 3, 1⟩ 0 = some false ∧ vizebuergermeisterZulaessig ⟨2026, 3, 1⟩ 1 = some true ∧
    vizebuergermeisterZulaessig ⟨2026, 3, 1⟩ 2 = some true ∧ vizebuergermeisterZulaessig ⟨2026, 3, 1⟩ 3 = some false ∧
    vizebuergermeisterZulaessig ⟨2025, 12, 11⟩ 1 = none := by decide +kernel

example : abgesetzt ⟨2025, 12, 11⟩ 400 1000 201 400 = none ∧ vorstandsgroesse ⟨2025, 12, 11⟩ 13 = none := by decide +kernel

end AustrianLawLean.BgldGO.Vorstand
