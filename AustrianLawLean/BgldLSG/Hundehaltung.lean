import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Geregelt
/-!
# Burgenland: Hunde führen, melden, mehr als vier Hunde (Bgld. Landessicherheitsgesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Burgenland, Gesetzesnummer `20001216`).
§ 16 (`LBG40020807`), § 19 (`LBG40020810`), § 22 (`LBG40020813`), § 25 (`LBG40020816`), § 26 (`LBG40020817`); in Kraft seit
1. Mai 2019.

Zitate:
* **§ 16 Abs 5 Satz 1 und 2:** „Die Haltung von mehr als vier Hunden und/oder acht Katzen in privaten
  Haushalten ist ohne Bewilligung der Gemeinde nicht zulässig. Ausgenommen ist die Haltung von Welpen bis zu
  ihrem sechsten Lebensmonat, wenn diese gemeinsam mit dem Muttertier gehalten werden“.
* **§ 19 Abs 1 Satz 1:** „Eine Person, die einen über zwölf Wochen alten Hund hält, hat dies der Gemeinde, in
  der sie ihren Hauptwohnsitz hat, binnen zwei Wochen ab Beginn der Haltung zu melden.“
* **§ 22 Abs 3 Satz 1** (Auszug): „der Nachweis einer aufrechten Haftpflichtversicherung zur Deckung von durch
  den Hund verursachten Schäden mit einer Mindestdeckungssumme von 750 000 Euro vorgelegt wird.“
* **§ 16 Abs 1** (Auszug): „Tiere sind so zu halten oder zu verwahren, dass 1. Menschen und Tiere nicht
  gefährdet, 2. Menschen, die nicht im selben Haushalt leben, nicht unzumutbar belästigt“ […] werden.
* **§ 22 Abs 3 Satz 1** (Auszug): „wenn der Hundehalter volljährig und entscheidungsfähig ist“.
* **§ 25 Abs 2 Satz 2:** „Entgegen § 26 dürfen auffällige Hunde in diesem Fall auch ohne Sachkundenachweis an
  öffentlichen Orten geführt werden.“
* **§ 26:** „Auffällige Hunde dürfen an öffentlichen Orten nur von Personen geführt werden, die über einen
  Sachkundenachweis verfügen, sind an einer Leine zu führen und müssen einen Maulkorb tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LSG Bgld 2019 §22"` bei LVwG und VwGH je 0 Treffer. Keine
Rechtssätze zitiert.

## Befunde

* **Keine allgemeine Leinenpflicht im Landesgesetz (`bgld_keine_allgemeine_leinenpflicht`):** Die Funktion
  verlangt für nicht auffällige Hunde weder Sachkunde noch Leine oder Maulkorb; nach § 20 kann die Gemeinde
  Leine und Maulkorb anordnen.

**Annahmen:** Die allgemeine Aufsichtspflicht (§ 16 Abs 1) ist eine Wertung und nicht gerechnet. Die
Gemeindeverordnungen nach § 20 und § 21 sind nicht eingerechnet. Vor dem 1. Mai 2019 gibt die
Funktion nichts aus.

## Nicht modelliert

* Gemeindeverordnungen (§ 20), Hundeauslaufzonen (§ 21), Einstufung als auffällig und Bewilligung (§ 22),
  persönliche Eignung (§ 23), Sachkunde (§ 24 und
  die Hundehaltungssachkundeverordnung), Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 19, 26 Bgld. Landessicherheitsgesetz | `bgld_keine_allgemeine_leinenpflicht`

namespace AustrianLawLean.BgldLSG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten (1. Mai 2019); davor gibt die Prüfung nichts aus. -/
def inkraft : Datum := ⟨2019, 5, 1⟩

/-- § 16 Abs 5: Zahl der Hunde im privaten Haushalt ohne Bewilligung (Welpen bis zum sechsten Monat mit der
    Mutter zählen nicht).

@key 20001216/p16/abs5/satz1
@key 20001216/p16/abs5/satz2
@nicht-modelliert 20001216/p16/abs1-4: allgemeine Grundsätze der Tierhaltung
@nicht-modelliert 20001216/p16/abs5/satz3: Vorlage der Genehmigungen
@nicht-modelliert 20001216/p16/abs6: Bewilligung für mehr Hunde -/
def hoechstzahlOhneBewilligung : Nat := 4

/-- § 19 Abs 1: Meldefrist in Wochen ab Beginn der Haltung.

@key 20001216/p19/abs1/satz1
@nicht-modelliert 20001216/p19/abs1/satz2: Inhalt der Meldung
@nicht-modelliert 20001216/p19/abs1/z1-3: Inhalt der Meldung
@nicht-modelliert 20001216/p19/abs2: Änderungen -/
def meldefristWochen : Nat := 2

/-- Die Meldepflicht gilt erst für Hunde über 12 Wochen. -/
def meldealterWochen : Nat := 12

/-- § 19 Abs 1: Meldepflichtig ist, wer einen über zwölf Wochen alten Hund hält.

@key 20001216/p19/abs1/satz1 -/
def meldepflichtig (alterWochen : Nat) : Bool := meldealterWochen < alterWochen

/-- § 22 Abs 3: Mindestdeckungssumme in Cent (750 000 Euro), nur für die Bewilligung auffälliger Hunde.

@key 20001216/p22/abs3/satz1
@nicht-modelliert 20001216/p22/abs1-2: Feststellung der Auffälligkeit und Antrag
@nicht-modelliert 20001216/p22/abs3/satz2-7: Fristen und Widerruf -/
def mindestdeckungAuffaellig : Nat := 75000000

/-- § 26 mit § 25 Abs 2: Ist die Sachkunde-, Leinen- und Maulkorbpflicht für auffällige Hunde erfüllt?
    `antragLaeuft`: Antragsfrist oder Bewilligungsverfahren läuft, dann ist keine Sachkunde nötig. (`some true`
    sagt nichts über die Aufsichtspflicht und die Gemeindeverordnungen.) `none` vor dem 1. Mai 2019.

@key 20001216/p26
@key 20001216/p25/abs2
@nicht-modelliert 20001216/p25/abs1: Befristung, Auflagen und Aufhebung der Bewilligung -/
def auffaelligeHundePflichtErfuellt (d : Datum) (auffaellig sachkunde antragLaeuft maulkorb leine : Bool) :
    Option Bool :=
  if Datum.lt d inkraft then none
  else some (if auffaellig then (sachkunde || antragLaeuft) && maulkorb && leine else true)

/-- § 22 Abs 3: Zum Halten eines auffälligen Hundes muss die Person volljährig sein.

@key 20001216/p22/abs3/satz1 -/
def mindestalterAuffaellig : Nat := 18

/-- Die gelesenen Gesetze kennen keine Rassenliste. -/
def rassenliste : Geregelt (List String) := .schweigt "keine Rassenliste in den §§ 16 bis 26"


/-- Befund: Ohne Auffälligkeit verlangt das Gesetz weder Sachkunde noch Leine oder Maulkorb; auffällig braucht
    alle drei. -/
theorem bgld_keine_allgemeine_leinenpflicht :
    auffaelligeHundePflichtErfuellt ⟨2026, 12, 25⟩ false false false false false = some true ∧
    auffaelligeHundePflichtErfuellt ⟨2026, 12, 25⟩ true true false true false = some false ∧
    auffaelligeHundePflichtErfuellt ⟨2026, 12, 25⟩ true false false true true = some false ∧
    auffaelligeHundePflichtErfuellt ⟨2026, 12, 25⟩ true false true true true = some true ∧
    auffaelligeHundePflichtErfuellt ⟨2026, 12, 25⟩ true true false true true = some true ∧
    auffaelligeHundePflichtErfuellt ⟨2019, 4, 30⟩ false true false true true = none := by decide

/-- Beispiel: Meldung ab der 13. Lebenswoche. -/
example : meldepflichtig 12 = false ∧ meldepflichtig 13 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    hoechstzahlOhneBewilligung = 4 ∧ meldefristWochen = 2 ∧ meldealterWochen = 12 ∧
    mindestdeckungAuffaellig = 75000000 ∧ auffaelligeHundePflichtErfuellt ⟨2019, 5, 1⟩ false false false false false = some true := by decide

/-- Beispiel zu § 22 Abs 3: Auffällige Hunde erst ab 18. -/
example : mindestalterAuffaellig = 18 := rfl

end AustrianLawLean.BgldLSG.Hundehaltung
