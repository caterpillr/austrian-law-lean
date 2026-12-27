import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Burgenländische Gemeindeordnung 2003: Größe des Gemeinderates, Ersatzmitglieder, Funktionsdauer, Mandatsverlust, Ortsausschuss

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, abgerufen am
27. Dezember 2026: § 15 (`LBG40004119`, seit 13. August 2003), § 15a (`LBG40018460`, seit 2. Oktober 2017, befristet bis
30. Juni 2027), § 16 (`LBG40018416`), § 19 (`LBG40018418`), beide seit 2. Oktober 2017, § 32 (`LBG40028813`, seit
12. Dezember 2025). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 15 Abs 1:** „Für die Bestimmung der Zahl der Mitglieder des Gemeinderats ist die Zahl der Wahlberechtigten im Zeitpunkt
  der Wahlausschreibung maßgebend.“ (Staffel: bis zu 250 Wahlberechtigten 9, von 251 bis zu 500 11, von 501 bis zu 750 13, von
  751 bis zu 1000 15, von 1001 bis zu 1500 19, von 1501 bis zu 2000 21, von 2001 bis zu 3000 23, mit mehr als 3000 25.)
* **§ 15a Abs 1:** „Jeder Gemeinderatspartei kommt nur ein Ersatzmitglied zu.“
* **§ 15a Abs 2:** „In Sitzungen des Gemeindevorstands und der Ausschüsse besitzt das Ersatzmitglied keine
  Vertretungsbefugnis.“
* **§ 16 Abs 2:** „Wenn jedoch infolge vorzeitiger Auflösung des Gemeinderats (§ 93) oder aus sonstigen Gründen in dem Jahr,
  in dem die allgemeinen Gemeinderatswahlen vorgenommen werden, oder im Vorjahr eine Neuwahl des Gemeinderats stattgefunden
  hat, so bleibt der neu gewählte Gemeinderat bis zur zweitnächsten allgemeinen Gemeinderatswahl im Amt.“
* **§ 19 Abs 1 Z 5:** „Als Weigerung das Mandat auszuüben, gilt ein dreimaliges, aufeinanderfolgendes, unentschuldigtes
  Fernbleiben von ordnungsgemäß einberufenen Sitzungen des Gemeinderats, des Gemeindevorstands oder des Prüfungsausschusses.“
* **§ 19 Abs 2:** „Der Mandatsverlust ist mit Bescheid der Landesregierung auszusprechen.“
* **§ 32 Abs 1:** „kann nur eine Person zum Ortsvorsteher bestellt werden, die das passive Wahlrecht zum Gemeinderat besitzt
  und ihren Wohnsitz in dem Ortsverwaltungsteil hat“.
* **§ 32 Abs 3:** „Die Zahl der Mitglieder des Ortsausschusses wird vom Gemeinderat bestimmt, wobei diese ungerade zu sein hat,
  drei nicht unterschreiten und die Hälfte der Zahl der Mitglieder des Gemeinderats nicht überschreiten darf.“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag und gibt vor dem Beginn der gelesenen Fassung `none`. § 99 Abs 15 ersetzt § 15a mit Ablauf des
Wahltags der nächsten allgemeinen Wahlen durch die Fassung LGBl. Nr. 97/2025; das RIS führt die gelesene Fassung bis
30. Juni 2027. Danach `none`: den Wahltag kennt das Modell nicht, und die neue Fassung ist nicht modelliert. Frühere Fassungen sind nicht gelesen.

## Lesarten

* **Drei Fernbleiben (§ 19 Abs 1 Z 5).** Die Zahl ist eine Eingabe über die genannten Sitzungen. Weniger als drei schließt
  eine Weigerung aus anderen Gründen nicht aus (`offen`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Bgld 2003‘ §§ 15a, 16, 19, 32, sowie Suchworte
‚Burgenländische Gemeindeordnung UND Mandatsverlust‘): kein Treffer.

## Befunde

* **§ 15a hat ein Ablaufdatum, das am Wahltag hängt.** § 99 Abs 15 ersetzt ihn mit Ablauf des Wahltags; das RIS führt die
  gelesene Fassung bis 30. Juni 2027. Danach antwortet das Modell nicht.

## Nicht modelliert

* § 15 Abs 2 und 3 und § 11 Abs 3 (Wahlrecht, Gebietsänderungen), aus § 15a Abs 1 die Reihung nach Wahlpunkten (Eingabe `erstgereiht`),
  § 16 Abs 1 und 3, § 19 Abs 3 (Gemeindewahlordnung 1992).
* § 32 Abs 2 und 4 bis 7 (Bestellung, Abberufung, Kundmachung, Aufgaben), Verteilung der Ausschusssitze nach Verhältniswahl.
-/

-- Modultabelle: §§ 15, 15a, 16, 19, 32 BgldGO (Burgenland) | `gemeinderat_grenzen`, `ortsausschuss_grenzen`, `funktionsdauer_vorjahr`

namespace AustrianLawLean.BgldGO.Mandate

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der gelesenen Fassung des § 15. -/
def beginn15 : Datum := ⟨2003, 8, 13⟩

/-- Beginn der gelesenen Fassung der §§ 15a, 16 und 19. -/
def beginn19 : Datum := ⟨2017, 10, 2⟩

/-- Letzter Tag der gelesenen Fassung des § 15a. -/
def ende15a : Datum := ⟨2027, 6, 30⟩

/-- Beginn der gelesenen Fassung des § 32. -/
def beginn32 : Datum := ⟨2025, 12, 12⟩

/-! ## § 15: Zahl der Gemeinderäte -/

/-- § 15 Abs 1: Zahl der Gemeinderatsmitglieder nach der Zahl der Wahlberechtigten bei der Wahlausschreibung. -/
def gemeinderaete (stichtag : Datum) (wahlberechtigte : Nat) : Option Nat :=
  seit beginn15 stichtag
    (if 3000 < wahlberechtigte then 25 else if 2000 < wahlberechtigte then 23 else if 1500 < wahlberechtigte then 21
     else if 1000 < wahlberechtigte then 19 else if 750 < wahlberechtigte then 15 else if 500 < wahlberechtigte then 13
     else if 250 < wahlberechtigte then 11 else 9)

/-! ## § 15a: Ersatzmitglieder -/

/-- Organ, in dem ein verhindertes Mitglied vertreten werden soll. -/
inductive Gremium where
  | gemeinderat
  | vorstand
  | ausschuss
  deriving DecidableEq, Repr

/-- § 15a Abs 1 und 2: Darf ein Ersatzmitglied ein verhindertes Mitglied vertreten? `erstgereiht`: Es ist das erstgereihte
Ersatzmitglied seiner Gemeinderatspartei; nur dieses kommt ihr zu. -/
def ersatzDarfTeilnehmen (stichtag : Datum) (g : Gremium) (verhindert erstgereiht : Bool) : Option Bool :=
  if Datum.lt ende15a stichtag then none
  else seit beginn19 stichtag (verhindert && erstgereiht && decide (g = .gemeinderat))

/-! ## § 16: Funktionsdauer -/

/-- Ende der Funktionsdauer eines neu gewählten Gemeinderates. -/
inductive Funktionsende where
  | zweitnaechsteWahl
  | laufendePeriode
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Neuwahl im Jahr der allgemeinen Wahlen oder im Vorjahr hält bis zur zweitnächsten Wahl, eine frühere nur bis
zum Ende der laufenden Periode; `none` bei einer Neuwahl nach dem Wahljahr. -/
def funktionsende (stichtag : Datum) (neuwahlJahr naechstesWahljahr : Nat) : Option (Option Funktionsende) :=
  seit beginn19 stichtag
    (if naechstesWahljahr < neuwahlJahr then none
     else if neuwahlJahr + 1 < naechstesWahljahr then some .laufendePeriode else some .zweitnaechsteWahl)

/-! ## § 19: Mandatsverlust -/

/-- § 19 Abs 1 Z 5: `ja` heißt, der Verlustgrund ist über die Fiktion erfüllt: Aufforderung und mindestens drei
aufeinanderfolgende unentschuldigte Fernbleiben (Gemeinderat, Vorstand oder Prüfungsausschuss), die als Weigerung gelten.
Die Fiktion selbst setzt keine Aufforderung voraus, der Grund verlangt aber eine Weigerung ‚trotz Aufforderung‘: ohne
Aufforderung nein. Weniger als drei lässt eine Weigerung aus anderen Gründen offen. -/
def weigerungFingiert (stichtag : Datum) (aufgefordert : Bool) (fernbleiben : Nat) : Option Wertung :=
  seit beginn19 stichtag (if !aufgefordert then .nein else if 3 ≤ fernbleiben then .ja else .offen)

/-- § 19 Abs 1 und 2: Das Mandat ist verloren, wenn ein Grund der Z 1 bis 5 vorliegt und die Landesregierung es mit
Bescheid ausgesprochen hat; vorher nicht. -/
def mandatVerloren (stichtag : Datum) (grund : Wertung) (bescheid : Bool) : Option Wertung :=
  seit beginn19 stichtag (Wertung.und grund (Wertung.ofBool bescheid))

/-! ## § 32: Ortsvorsteher und Ortsausschuss -/

/-- § 32 Abs 1: Bestellbar ist, wer das passive Wahlrecht zum Gemeinderat hat und im Ortsverwaltungsteil wohnt; der
Bürgermeister kann die Funktion in seinem Wohnsitzteil selbst wahrnehmen. -/
def ortsvorsteherBestellbar (stichtag : Datum) (passivesWahlrecht wohnsitzImTeil : Bool) : Option Bool :=
  seit beginn32 stichtag (passivesWahlrecht && wohnsitzImTeil)

/-- § 32 Abs 3: ungerade Zahl, mindestens drei, höchstens die Hälfte der Gemeinderäte. -/
def ortsausschussGroesse (stichtag : Datum) (zahl gemeinderaete : Nat) : Option Bool :=
  seit beginn32 stichtag (decide (zahl % 2 = 1) && decide (3 ≤ zahl) && decide (2 * zahl ≤ gemeinderaete))

/-! ## Sätze -/

/-- § 15 Abs 1: alle Grenzen der Staffel, je beide Seiten. -/
theorem gemeinderat_grenzen :
    gemeinderaete ⟨2026, 3, 1⟩ 250 = some 9 ∧ gemeinderaete ⟨2026, 3, 1⟩ 251 = some 11 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 500 = some 11 ∧ gemeinderaete ⟨2026, 3, 1⟩ 501 = some 13 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 750 = some 13 ∧ gemeinderaete ⟨2026, 3, 1⟩ 751 = some 15 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 1000 = some 15 ∧ gemeinderaete ⟨2026, 3, 1⟩ 1001 = some 19 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 1500 = some 19 ∧ gemeinderaete ⟨2026, 3, 1⟩ 1501 = some 21 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 2000 = some 21 ∧ gemeinderaete ⟨2026, 3, 1⟩ 2001 = some 23 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 3000 = some 23 ∧ gemeinderaete ⟨2026, 3, 1⟩ 3001 = some 25 := by decide +kernel

/-- § 15a: im Gemeinderat ja, in Vorstand und Ausschuss nie. -/
example : ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .gemeinderat true true = some true ∧
    ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .gemeinderat true false = some false ∧
    ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .vorstand true true = some false ∧
    ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .ausschuss true true = some false ∧
    ersatzDarfTeilnehmen ⟨2026, 3, 1⟩ .gemeinderat false true = some false ∧
    ersatzDarfTeilnehmen ⟨2027, 6, 30⟩ .gemeinderat true true = some true ∧
    ersatzDarfTeilnehmen ⟨2027, 7, 1⟩ .gemeinderat true true = none := by decide +kernel

/-- § 16 Abs 2: Neuwahl 2026 oder 2027 bei Wahljahr 2027 hält über die Wahl 2027 hinaus, eine von 2025 nicht. -/
theorem funktionsdauer_vorjahr :
    funktionsende ⟨2027, 3, 1⟩ 2027 2027 = some (some .zweitnaechsteWahl) ∧
    funktionsende ⟨2027, 3, 1⟩ 2026 2027 = some (some .zweitnaechsteWahl) ∧
    funktionsende ⟨2027, 3, 1⟩ 2025 2027 = some (some .laufendePeriode) ∧
    funktionsende ⟨2027, 3, 1⟩ 2028 2027 = some none := by decide +kernel

/-- § 19: drei Fernbleiben gelten als Weigerung; ohne Bescheid ist nichts verloren. -/
example : weigerungFingiert ⟨2026, 3, 1⟩ true 3 = some .ja ∧ weigerungFingiert ⟨2026, 3, 1⟩ true 2 = some .offen ∧
    weigerungFingiert ⟨2026, 3, 1⟩ false 3 = some .nein ∧
    mandatVerloren ⟨2026, 3, 1⟩ .ja false = some .nein ∧ mandatVerloren ⟨2026, 3, 1⟩ .ja true = some .ja := by decide +kernel

/-- § 32 Abs 3: bei 15 Gemeinderäten sind 3, 5 und 7 zulässig, 9 nicht, gerade Zahlen und eins auch nicht. -/
theorem ortsausschuss_grenzen :
    ortsausschussGroesse ⟨2026, 3, 1⟩ 3 15 = some true ∧ ortsausschussGroesse ⟨2026, 3, 1⟩ 7 15 = some true ∧
    ortsausschussGroesse ⟨2026, 3, 1⟩ 9 15 = some false ∧ ortsausschussGroesse ⟨2026, 3, 1⟩ 4 15 = some false ∧
    ortsausschussGroesse ⟨2026, 3, 1⟩ 1 15 = some false ∧ ortsausschussGroesse ⟨2026, 3, 1⟩ 3 5 = some false := by
  decide +kernel

/-- § 32 Abs 1: beide Voraussetzungen nötig. -/
example : ortsvorsteherBestellbar ⟨2026, 3, 1⟩ true true = some true ∧
    ortsvorsteherBestellbar ⟨2026, 3, 1⟩ true false = some false ∧
    ortsvorsteherBestellbar ⟨2026, 3, 1⟩ false true = some false := by decide +kernel

/-- Vor dem Beginn der gelesenen Fassung sagt das Modell nichts. -/
example : gemeinderaete ⟨2003, 8, 12⟩ 100 = none ∧ weigerungFingiert ⟨2017, 10, 1⟩ true 3 = none ∧
    ortsausschussGroesse ⟨2025, 12, 11⟩ 3 15 = none := by decide +kernel

end AustrianLawLean.BgldGO.Mandate
