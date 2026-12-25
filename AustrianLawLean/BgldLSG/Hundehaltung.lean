import AustrianLawLean.Grundlagen.Datum
/-!
# Burgenland: Hunde führen, melden, mehr als vier Hunde (Bgld. Landessicherheitsgesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Burgenland, Gesetzesnummer `20001216`).
§ 16 (`LBG40020807`), § 19 (`LBG40020810`), § 22 (`LBG40020813`), § 26 (`LBG40020817`); in Kraft seit
1. Mai 2019.

Zitate:
* **§ 16 Abs 5 Satz 1 und 2:** „Die Haltung von mehr als vier Hunden und/oder acht Katzen in privaten
  Haushalten ist ohne Bewilligung der Gemeinde nicht zulässig. Ausgenommen ist die Haltung von Welpen bis zu
  ihrem sechsten Lebensmonat, wenn diese gemeinsam mit dem Muttertier gehalten werden“.
* **§ 19 Abs 1 Satz 1:** „Eine Person, die einen über zwölf Wochen alten Hund hält, hat dies der Gemeinde, in
  der sie ihren Hauptwohnsitz hat, binnen zwei Wochen ab Beginn der Haltung zu melden.“
* **§ 22 Abs 3 Satz 1** (Auszug): „der Nachweis einer aufrechten Haftpflichtversicherung zur Deckung von durch
  den Hund verursachten Schäden mit einer Mindestdeckungssumme von 750 000 Euro vorgelegt wird.“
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

**Annahmen:** Die Gemeindeverordnungen nach § 20 und § 21 sind nicht eingerechnet. Vor dem 1. Mai 2019 gibt die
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

/-- § 26: Darf diese Person den Hund so an einem öffentlichen Ort führen? Nur für auffällige Hunde verlangt das
    Landesgesetz etwas. `none` vor dem 1. Mai 2019.

@key 20001216/p26 -/
def erlaubt (d : Datum) (auffaellig sachkunde maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none else some (if auffaellig then sachkunde && maulkorb && leine else true)

/-- Befund: Ohne Auffälligkeit verlangt das Gesetz weder Sachkunde noch Leine oder Maulkorb; auffällig braucht
    alle drei. -/
theorem bgld_keine_allgemeine_leinenpflicht :
    erlaubt ⟨2026, 12, 25⟩ false false false false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ true true true false = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true false true true = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true true true true = some true ∧
    erlaubt ⟨2019, 4, 30⟩ false true true true = none := by decide

/-- Beispiel: Meldung ab der 13. Lebenswoche. -/
example : meldepflichtig 12 = false ∧ meldepflichtig 13 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    hoechstzahlOhneBewilligung = 4 ∧ meldefristWochen = 2 ∧ meldealterWochen = 12 ∧
    mindestdeckungAuffaellig = 75000000 ∧ erlaubt ⟨2019, 5, 1⟩ false false false false = some true := by decide

end AustrianLawLean.BgldLSG.Hundehaltung
