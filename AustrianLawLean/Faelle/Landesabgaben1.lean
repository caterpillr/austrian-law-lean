import AustrianLawLean.LandesAbg.Wohnsitzabgaben
import AustrianLawLean.LandesAbg.Naturabgaben

/-!
# Fall: Ein Freizeitwohnsitz und ein Kiesabbau in Tirol

**Der Fall ist erfunden.** Alle Zahlen, Orte und Personen sind für den Fall angenommen, es sind keine Daten einer Person oder einer Gemeinde. Der Satz der Gemeinde ist eine **angenommene Eingabe**,
keine Verordnung einer Tiroler Gemeinde. Geprüft wird nur, ob er in den Rahmen des Landesgesetzes passt. Der Fall ist **kein Praxisfall**: Er stützt sich nicht auf eine Entscheidung mit Zahlen.

## Sachverhalt

Eine Person besitzt in einer Tiroler Gemeinde eine Ferienwohnung mit 80 m² Nutzfläche, die sie nur im Urlaub und an Wochenenden nutzt (Freizeitwohnsitz). Die Gemeinde hat die Abgabe durch Verordnung mit 800 Euro im Jahr festgesetzt (angenommen).
Dieselbe Person ist Inhaberin der naturschutzrechtlichen Bewilligung für einen Kiesabbau auf einem Grundstück in Tirol, die im Jahr 2026 rechtskräftig geworden ist (angenommen); bewilligt sind 20.000 m³, bis Jahresende abgebaut sind erst 12.000 m³.

Was verlangen Gemeinde und Land, und was ändert sich, wenn sie die Wohnung länger als ein Jahr vermietet?

## Was der Fall zeigt

* **Freizeitwohnsitzabgabe (Tiroler Freizeitwohnsitz- und Leerstandsabgabegesetz § 4 Abs 3):** Für 80 m² gilt der Rahmen mindestens 340 Euro und höchstens 810 Euro (Gesetz), nach der Verordnung LGBl. Nr. 85/2025 höchstens 893 Euro seit 1. 1. 2026.
  Der angenommene Satz von 800 Euro liegt im Rahmen (`fall_rahmen`); 893,01 Euro wären unzulässig.
* **Wer schuldet die Abgabe (§ 3):** Der Eigentümer. Vermietet die Person die Wohnung für mehr als ein Jahr (13 Monate), ist der Inhaber der Schuldner und der Eigentümer haftet neben ihm als Gesamtschuldner; bei zwölf Monaten bleibt es beim Eigentümer (`fall_schuldner`).
* **Naturschutzabgabe (Tiroler Naturschutzgesetz 2005 § 19):** Maßgeblich ist die **bewilligte** Menge, nicht die bisher abgebaute: Die Abgabenbehörde ist an den Bewilligungsbescheid und die dort festgesetzte Abbaumenge gebunden
  (VwGH 19. 4. 2023, Ra 2023/13/0005). 20.000 m³ zu 29 Cent (Verordnung LGBl. Nr. 84/2025 für 2026) sind 5.800 Euro; nach dem Grundbetrag des Gesetzes (27,50 Cent) wären es 5.500 Euro (`fall_naturschutz`).
  Der Anspruch entsteht mit der Rechtskraft der Bewilligung und wird mit dem Beginn der Ausführung fällig (§ 19 Abs 4): einmalig, nicht jährlich. Der Fall nimmt die Rechtskraft im Jahr 2026 an und rechnet daher mit der Verordnung für 2026 (Lesart: für den Satz zählt das Jahr der Anspruchsentstehung, nicht das des Abbaus oder der Fälligkeit). Entsteht der Anspruch im Jahr 2027, gelten nach derselben Lesart 30 Cent (Verordnung LGBl. Nr. 106/2026), das sind 6.000 Euro (`fall_2027`).
* **Zusammen:** 800 Euro jährlich an die Gemeinde und 5.800 Euro einmalig an das Land (`fall_summe`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 (die gelesenen Gesetze sind ab 1. Jänner 2027 gleich); die Tiroler Verordnung für 2027 (LGBl. Nr. 106/2026) gelesen am 24. Dezember 2026. Der Wortlaut steht in den importierten Modulen `LandesAbg.Wohnsitzabgaben` (Tiroler Freizeitwohnsitz- und Leerstandsabgabegesetz §§ 3, 4, Verordnung LGBl. Nr. 85/2025)
und `LandesAbg.Naturabgaben` (Tiroler Naturschutzgesetz 2005 § 19, Verordnungen LGBl. Nr. 84/2025 und 106/2026).

## Nicht modelliert

* Die Ausnahmen (§ 2), die anteilige Abgabe im Jahr des Beginns (§ 5 Abs 1), die Selbstbemessung bis 30. April, die Begründung des Satzes durch die Gemeinde (VfGH V236/2025), die Teilbeträge der Naturschutzabgabe (§ 19 Abs 7),
  Fälligkeit und Anzeige des Beginns der Ausführung, Umsatzsteuer.
* Kein Praxisfall angelegt: Der Rechtssatz des VwGH nennt keine Zahlen; die Zahlen und der Sachverhalt dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Landesabgaben1

open LandesAbg

/-- Die Ferienwohnung: 80 m² Nutzfläche, volles Jahr. -/
def wohnung : Wohnsitzabgaben.Wohnung := ⟨80, 12, false, .c, none⟩

/-- **Frage:** Passt der Satz von 800 Euro für 80 m² in den Rahmen? **Antwort:** Ja: Der Rahmen ist 340 bis 810 Euro (Gesetz), 340 bis 893 Euro nach der Verordnung; 893,01 Euro wären unzulässig, 339,99 Euro auch. -/
theorem fall_rahmen :
    Wohnsitzabgaben.rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag wohnung = .rahmen ⟨34000, 81000⟩ ∧
    Wohnsitzabgaben.rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend wohnung = .rahmen ⟨34000, 89300⟩ ∧
    Wohnsitzabgaben.pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend wohnung 80000 = .innerhalb ∧
    Wohnsitzabgaben.pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend wohnung 89301 = .ausserhalb ∧
    Wohnsitzabgaben.pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend wohnung 33999 = .ausserhalb := by decide

/-- **Frage:** Wer schuldet die Abgabe, wenn die Wohnung 13 Monate vermietet wird? **Antwort:** Der Inhaber (der Mieter); bei zwölf Monaten bleibt der Eigentümer Schuldner. -/
theorem fall_schuldner :
    Wohnsitzabgaben.schuldner .tirol .zweitwohnsitz (some 13) = some .inhaber ∧
    Wohnsitzabgaben.schuldner .tirol .zweitwohnsitz (some 12) = some .eigentuemer ∧
    Wohnsitzabgaben.schuldner .tirol .zweitwohnsitz none = some .inhaber := by decide

/-- **Frage:** Was beträgt die Naturschutzabgabe für den bewilligten Abbau von 20.000 m³ Kies? **Antwort:** 5.800 Euro (29 Cent je m³ nach der Verordnung für 2026); der bisher abgebaute Teil (12.000 m³ wären 3.480 Euro) ist ohne Belang. -/
theorem fall_naturschutz :
    Naturabgaben.betrag .tirol .stichtag2026 .geltend .lockergestein 20000 = .cent 580000 ∧
    Naturabgaben.betrag .tirol .stichtag2026 .grundbetrag .lockergestein 20000 = .cent 550000 ∧
    Naturabgaben.betrag .tirol .stichtag2026 .geltend .lockergestein 12000 = .cent 348000 := by decide

/-- **Frage:** Gilt der Satz 2026 auch für einen Anspruch, der 2027 entsteht? **Antwort:** Nein. Die Verordnung für 2026 tritt mit Ablauf des 31. 12. 2026 außer Kraft; für 2027 setzt die Verordnung LGBl. Nr. 106/2026 30 Cent fest, das sind 6.000 Euro. Gezählt wird das Jahr, in dem der Anspruch entsteht, nicht das des Abbaus (**Lesart**). -/
theorem fall_2027 :
    Naturabgaben.betrag .tirol .ab2027 .geltend .lockergestein 20000 = .cent 600000 := by decide

/-- **Frage:** Was zahlt die Person insgesamt? **Antwort:** 800 Euro im Jahr an die Gemeinde und einmalig 5.800 Euro an das Land, zusammen 6.600 Euro im Jahr der Fälligkeit der Naturschutzabgabe. -/
theorem fall_summe :
    ∃ n, Naturabgaben.betrag .tirol .stichtag2026 .geltend .lockergestein 20000 = .cent n ∧ 80000 + n = 660000 :=
  ⟨580000, by decide, by decide⟩

end AustrianLawLean.Faelle.Landesabgaben1
