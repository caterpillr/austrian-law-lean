import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Personenaufzug im Wohngebäude (§ 25 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 30. Dezember 2026 (Gesetzesnummer 20000726), § 25 (`LOO40013715`), gültig seit
dem 1. Juli 2013; eine frühere Fassung ist im RIS nicht gelistet. Vor dem 1. Juli 2013 antwortet das Modell `offen`.

Zitat (wörtlich):
* **§ 25 Abs 3 Satz 1:** „Beim Neubau eines Wohngebäudes mit mehr als drei Geschoßen über dem Erdboden ist mindestens ein
  Personenaufzug zu errichten, sodass jede Wohnung über einen Aufzug erreichbar ist; die Aufzugsstationen müssen in der Ebene des
  jeweiligen Geschoßes angeordnet sein.“
* **§ 25 Abs 3 Satz 2:** „Gleiches gilt bei Zu- und Umbauten eines solchen Gebäudes, die einem Neubau gleichkommen.“

## Annahmen und Lesarten

1. **Geschoße über dem Erdboden** werden gezählt, wie § 2 Z 14 die Geschoße beschreibt (Gebäudeabschnitt zwischen den Fußböden
   übereinanderliegender Räume). Die Anzahl ist eine Eingabe (`geschosse`); das Modell zählt sie nicht selbst.
2. **Wohngebäude** ist im Gesetz nicht eigens definiert. Die Eingabe `wohnGebaeude` ist eine Tatsache (Nutzung nach Plan).
3. **Gleichkommen** bei Zu- und Umbauten ist eine Wertung (`Vorhabensart.zuUmbau`): das Gesetz nennt keinen Maßstab. Sie bleibt
   `offen`, bis sie begründet ist.
4. **Nur die Pflicht zum Aufzug** wird beantwortet. Dass jede Wohnung über einen Aufzug erreichbar ist (‚sodass …‘) und die Lage der
   Stationen sind Bauausführung und nicht als Ergebnis modelliert.
5. **Geschoßzahl bei Zu- und Umbau.** Ob die Zahl „mehr als drei Geschoße“ vor oder nach dem Umbau zählt (etwa bei einer Aufstockung
   von drei auf vier Geschoße), sagt der Wortlaut nicht. Lesart: die Geschoßzahl nach dem Umbau; die Eingabe ist die Zahl des fertigen
   Gebäudes. Eine andere Lesart ist nicht modelliert.

## Geltungsbeginn

§ 25 in dieser Fassung gilt seit dem 1. Juli 2013 (§ 88 Abs 1). Sachverhalte vor diesem Tag richten sich nach dem Oö. Bautechnikgesetz
1994 (§ 88 Abs 2); für sie antwortet das Modell `offen`. Die Anmerkungen zu § 25 nennen keine spätere Novelle. Der Stichtag ist der Tag,
an dem das Vorhaben beurteilt wird (Lesart wie bei `OoeBauTG.Abstaende`).

## Rechtsprechung

Abfrage im RIS am 29. Dezember 2026 nach dem Stichwort ‚Bautechnikgesetz‘ bei VwGH und LVwG (Rechtssätze und Entscheidungstexte): je 0
Treffer. Die Aufzugspflicht ist im Modell nur durch Wortlaut und Eingaben bestimmt.

## Befunde

* Die Pflicht trifft nur den Neubau und den Zu- oder Umbau, der einem Neubau gleichkommt. Bei einem Umbau ohne Gleichkommen sagt
  dieser Absatz nichts; eine Pflicht aus anderen Vorschriften (etwa Barrierefreiheit nach § 31) ist nicht geprüft.
* Der Aufzug nach § 25 Abs 3 ist ein Bauteil. Die Prüfung der Aufzugsanlage selbst richtet sich nach dem Oö. Aufzugsgesetz 1998
  (Modul `OoeAufzG`).

## Nicht modelliert

* § 25 Abs 1 und 2 (Erschließung, Treppen und Rampen); § 31 (Barrierefreiheit; § 31 Abs 2 verlangt für die dort genannten Gebäude keinen
  weiteren Aufzug über § 25 Abs 3 hinaus).
* Was als Geschoß zählt (§ 2: etwa Dachgeschoß und Dachraum): Die Anzahl ist eine Eingabe.
* Weitere Ausnahmen der Baubehörde bei Altbestand (§ 53 Abs 3 Satz 2).
* Die Anordnung der Aufzugsstationen in der Ebene des Geschoßes (Satz 1, zweiter Halbsatz).
* Bauerleichterungen nach § 53 Abs 1 Z 4 (Lage, Niveau und Höhe von Räumen) und Z 6 (barrierefreie Gestaltung) können die Pflicht
  berühren. Das Ergebnis `ja` gilt darum vorbehaltlich einer Ausnahme nach § 53 (nur auf Grund eines Gutachtens, § 53 Abs 4).
* § 1 Abs 3 (gilt nur, soweit auch die Oö. BauO 1994 gilt) als Annahme.
-/

namespace AustrianLawLean.OoeBauTG.Aufzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung von § 25 (1. Juli 2013). Davor antwortet das Modell `offen`. -/
def fassungBeginn : Datum := ⟨2013, 7, 1⟩

/-- Die Art des Vorhabens: Neubau oder Zu- und Umbau. Bei einem Zu- oder Umbau ist die Wertung ‚gleichkommt einem Neubau‘ (§ 25 Abs 3
    Satz 2) eine Eingabe, nicht eine Tatsache. -/
inductive Vorhabensart where
  /-- Neubau. -/
  | neubau
  /-- Zu- oder Umbau; `gleichkommend` sagt, ob er einem Neubau gleichkommt (§ 25 Abs 3 Satz 2). -/
  | zuUmbau (gleichkommend : Wertung)

/-- Ist ein Personenaufzug nach § 25 Abs 3 vorgeschrieben? Die Wertung `ja` heißt: diese Vorschrift verlangt einen Aufzug.
    `nein` heißt: dieser Absatz verlangt keinen Aufzug (der Tatbestand fehlt; andere Vorschriften sind nicht geprüft).
    `offen` heißt: die Frage ist nach dem Wortlaut offen (Gleichkommen). Vor dem 1. Juli 2013 ist die Antwort `offen`.

@key 20000726/p25/abs3
@nicht-modelliert 20000726/p25/abs1: Anforderung an Zugänglichkeit und Durchgangshöhen „entsprechend dem Verwendungszweck“, ohne Maß
@nicht-modelliert 20000726/p25/abs2: Treppen oder Rampen und Treppenhäuser, soweit nach Verwendungszweck und Bauwerkshöhe erforderlich: Wertung ohne Schwelle -/
def aufzugsPflicht (stichtag : Datum) (wohnGebaeude : Bool) (art : Vorhabensart) (geschosse : Nat) : Wertung :=
  if stichtag.lt fassungBeginn then .offen
  else if !wohnGebaeude then .nein
  else if decide (geschosse ≤ 3) then .nein
  else match art with
    | .neubau => .ja
    | .zuUmbau gleich => gleich

/-! ## Sätze -/

/-- **Satz (Grenze bei drei Geschoßen):** Bei drei Geschoßen über dem Erdboden verlangt Abs 3 keinen Aufzug. -/
theorem drei_geschosse_nein (stichtag : Datum) (h : stichtag.lt fassungBeginn = false) (art : Vorhabensart) :
    aufzugsPflicht stichtag true art 3 = .nein := by
  simp [aufzugsPflicht, h]

/-- **Satz (Neubau ab vier Geschoßen):** Ein Wohngebäude mit mehr als drei Geschoßen braucht bei einem Neubau einen Aufzug. -/
theorem neubau_ab_vier_ja (stichtag : Datum) (h : stichtag.lt fassungBeginn = false) (g : Nat) (hg : 4 ≤ g) :
    aufzugsPflicht stichtag true .neubau g = .ja := by
  have hn : ¬ g ≤ 3 := by omega
  simp [aufzugsPflicht, h, hn]

/-- **Satz (Zu- und Umbau):** Ein Zu- oder Umbau, der keinem Neubau gleichkommt, verlangt diesen Aufzug nicht. -/
theorem umbau_ohne_gleichkommen_nicht (stichtag : Datum) (h : stichtag.lt fassungBeginn = false) (g : Nat) (hg : 4 ≤ g) :
    aufzugsPflicht stichtag true (.zuUmbau .nein) g = .nein := by
  have hn : ¬ g ≤ 3 := by omega
  simp [aufzugsPflicht, h, hn]

/-- **Satz (Kein Wohngebäude):** Ohne Wohngebäude verlangt dieser Absatz keinen Aufzug. -/
theorem kein_wohngebaeude_nein (stichtag : Datum) (h : stichtag.lt fassungBeginn = false) (art : Vorhabensart) (g : Nat) :
    aufzugsPflicht stichtag false art g = .nein := by
  simp [aufzugsPflicht, h]

/-- **Nicht-Leerheit (Beispiele):** Ein neues Wohnhaus mit vier Geschoßen braucht einen Aufzug; mit drei Geschoßen nicht. -/
example : aufzugsPflicht ⟨2026, 6, 1⟩ true .neubau 4 = .ja := by decide
example : aufzugsPflicht ⟨2026, 6, 1⟩ true .neubau 3 = .nein := by decide

/-- **Nicht-Leerheit (Gleichkommen offen):** Bei einem Zubau, dessen Gleichkommen nicht geklärt ist, bleibt die Frage offen. -/
example : aufzugsPflicht ⟨2026, 6, 1⟩ true (.zuUmbau .offen) 5 = .offen := by decide

/-- **Nicht-Leerheit (vor dem Beginn der Fassung):** Vor dem 1. Juli 2013 ist die Antwort offen. -/
example : aufzugsPflicht ⟨2013, 6, 30⟩ true .neubau 5 = .offen := by decide

end AustrianLawLean.OoeBauTG.Aufzug
