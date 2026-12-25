import AustrianLawLean.Grundlagen.Datum
/-!
# Salzburg: Hunde melden, Sachkunde, Haftpflicht (Salzburger Landessicherheitsgesetz)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Landesrecht Salzburg, Gesetzesnummer `20000632`; die
Ausbildungsverordnung 20000813). § 16a (`LSB40014154`), § 19 (`LSB40014148`), § 21 (`LSB40022489`), § 23
(`LSB40014150`), Verordnung § 1 (`LSB40025111`).

Zitate:
* **§ 16a Abs 1 Satz 1:** „Eine Person, die einen über zwölf Wochen alten Hund hält, hat dies der Gemeinde,
  in der sie ihren Hauptwohnsitz hat, binnen einer Woche ab Beginn der Haltung zu melden.“
* **§ 19 Abs 7 Satz 2:** „Der Hund ist außerhalb von Gebäuden und von ausreichend eingefriedeten Grundflächen
  anzuleinen und mit einem Maulkorb zu versehen.“
* **§ 23:** „Für jeden Hund ist eine Haftpflichtversicherung zur Deckung von durch ihn verursachte Schäden über
  eine Mindestdeckungssumme von 725.000 € abzuschließen und aufrechtzuerhalten.“
* **Verordnung § 1 Abs 1 Satz 1:** „Die für das Halten von nicht gefährlichen Hunden erforderliche Ausbildung
  des Hundehalters oder der Hundehalterin hat mindestens zwei Kursstunden zu umfassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "LSG Slbg 2009 §19"` bei LVwG und VwGH je 0 Treffer. Keine
Rechtssätze zitiert.

## Befunde

* **Keine allgemeine Leinenpflicht im Landesgesetz (`sbg_keine_allgemeine_leinenpflicht`):** Die Funktion
  verlangt Leine und Maulkorb nur für einen als gefährlich festgestellten Hund während des
  Bewilligungsverfahrens; sonst kann die Gemeinde beides anordnen (§ 17).

**Annahmen:** Gemeindeverordnungen nach § 17 sind nicht eingerechnet; Bescheide über gefährliche Hunde mit
eigenen Auflagen ebenfalls nicht. Vor dem 26. Juni 2021 (Fassung der Verordnung) gibt die Funktion nichts aus.

## Nicht modelliert

* Gemeindeanordnungen (§ 17), Einstufung und Bewilligung gefährlicher Hunde (§§ 19, 20, 22), Führen
  gefährlicher Hunde (§ 24), erweiterte Sachkunde, Gleichwertigkeit (§ 21 Abs 3 bis 5), Strafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16a, 19, 23 Salzburger Landessicherheitsgesetz | `sbg_keine_allgemeine_leinenpflicht`

namespace AustrianLawLean.SbgLSG.Hundehaltung

open AustrianLawLean.Grundlagen

/-- Beginn der gelesenen Fassung der Verordnung (26. Juni 2021). -/
def inkraft : Datum := ⟨2021, 6, 26⟩

/-- § 16a Abs 1: Meldefrist in Wochen ab Beginn der Haltung.

@key 20000632/p16a/abs1/satz1
@nicht-modelliert 20000632/p16a/abs1/satz2: Inhalt der Meldung
@nicht-modelliert 20000632/p16a/abs1/z1-4: Inhalt der Meldung
@nicht-modelliert 20000632/p16a/abs2-4: Beilagen, Beendigung, Daten -/
def meldefristWochen : Nat := 1

/-- Die Meldepflicht gilt erst für Hunde über 12 Wochen. -/
def meldealterWochen : Nat := 12

/-- § 16a Abs 1: Meldepflichtig ist, wer einen über zwölf Wochen alten Hund hält.

@key 20000632/p16a/abs1/satz1 -/
def meldepflichtig (alterWochen : Nat) : Bool := meldealterWochen < alterWochen

/-- § 23: Mindestdeckungssumme der Haftpflichtversicherung in Cent (725 000 Euro) je Hund.

@key 20000632/p23 -/
def mindestdeckung : Nat := 72500000

/-- Verordnung § 1 Abs 1: Kursstunden für nicht gefährliche Hunde.

@key 20000813/p1/abs1/satz1
@nicht-modelliert 20000813/p1/abs1/satz2: Online-Module
@nicht-modelliert 20000813/p1/abs2-3: Inhalte und Tierarzt
@nicht-modelliert 20000632/p21: erweiterte Sachkunde und gleichwertige Nachweise -/
def sachkundeKursstunden : Nat := 2

/-- § 19 Abs 7: Ist der Hund mit dieser Ausstattung erlaubt? `gefaehrlichImVerfahren`: als gefährlich
    festgestellt, Antragsfrist oder Bewilligungsverfahren läuft, außerhalb von Gebäuden und eingefriedeten
    Flächen. `none` vor der gelesenen Fassung.

@key 20000632/p19/abs7/satz2
@nicht-modelliert 20000632/p19/abs1-6: Bewilligung gefährlicher Hunde
@nicht-modelliert 20000632/p19/abs7/satz1: Halten während des Verfahrens
@nicht-modelliert 20000632/p19/abs8: Unterlagen und Fristen -/
def erlaubt (d : Datum) (gefaehrlichImVerfahren maulkorb leine : Bool) : Option Bool :=
  if Datum.lt d inkraft then none else some (if gefaehrlichImVerfahren then maulkorb && leine else true)

/-- Befund: Für den gewöhnlichen Hund verlangt das Gesetz weder Leine noch Maulkorb. -/
theorem sbg_keine_allgemeine_leinenpflicht :
    erlaubt ⟨2026, 12, 25⟩ false false false = some true ∧
    erlaubt ⟨2026, 12, 25⟩ true true false = some false ∧
    erlaubt ⟨2026, 12, 25⟩ true true true = some true ∧
    erlaubt ⟨2021, 6, 25⟩ false true true = none := by decide

/-- Beispiel: Meldung ab der 13. Lebenswoche. -/
example : meldepflichtig 12 = false ∧ meldepflichtig 13 = true := by decide

/-- Beispiele: die Zahlen des Wortlauts und der erste Tag der gelesenen Fassung. -/
example :
    meldefristWochen = 1 ∧ meldealterWochen = 12 ∧ mindestdeckung = 72500000 ∧ sachkundeKursstunden = 2 ∧
    erlaubt ⟨2021, 6, 26⟩ false false false = some true := by decide

end AustrianLawLean.SbgLSG.Hundehaltung
