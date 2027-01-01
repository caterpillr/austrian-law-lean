import AustrianLawLean.WrBehandlungsbeitrag.Beitrag
import AustrianLawLean.OoPatBestellung.Verfahren
import AustrianLawLean.OoPatEntschaedigung.Entschaedigung

/-!
# Fragen: Patientenvertretung und Behandlungsbeitrag in Wien und Oberösterreich

Beispielfragen zu den Verordnungen über den Behandlungsbeitrag in Wien (Verordnung Gesetzesnummer 20000285), die Bestellung und die
Entschädigung der Patientenvertretung in Oberösterreich (20000312, 20000350). Die Antworten gelten im Modell, mit den Eingaben,
die jeweils angegeben sind.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PatientenLaender

open AustrianLawLean.WrBehandlungsbeitrag.Beitrag
open AustrianLawLean.OoPatBestellung.Verfahren
open AustrianLawLean.OoPatEntschaedigung.Entschaedigung

/-- **Frage:** Ich habe meinen Hauptwohnsitz in Niederösterreich und liege in der allgemeinen Gebührenklasse im Allgemeinen
Krankenhaus in Wien. Muss ich den Behandlungsbeitrag pro Pflegetag selbst zahlen?
**Antwort:** Nein, den Beitrag schulden nicht Sie, sondern Ihr Wohnsitz-Bundesland, wenn es mit dem Spitalsträger nichts vereinbart hat
(§ 51a Abs 1 Wiener Krankenanstaltengesetz). Gibt es eine solche Vereinbarung, fällt dieser Beitrag nicht an. Andere Kosten,
etwa Ihr Kostenbeitrag nach § 46a, können trotzdem bleiben. Die Verordnung in der Fassung seit 2002 verlangt dafür einen
ordentlichen Wohnsitz außerhalb Wiens, das Gesetz den Hauptwohnsitz. Nächster Schritt: Fragen Sie bei der Spitalsverwaltung nach. -/
theorem frage_wien_nicht_sozialversichert :
    beitragProTag ⟨2027, 1, 1⟩ true .anderesBundesland (some true) false .g2 false none none = .keinBeitrag ∧
    beitragProTag ⟨2027, 1, 1⟩ true .anderesBundesland (some false) false .g2 false none none = .betrag 47960 := by decide

/-- **Frage:** Ich habe meinen Wohnsitz in Wien und liege in einem Wiener Spital in der allgemeinen Gebührenklasse. Gilt für mich der
Behandlungsbeitrag?
**Antwort:** Nein. Er betrifft nur Patienten ohne Wohnsitz in Wien (§ 51a Wiener Krankenanstaltengesetz; §§ 1 und 2 der
Verordnung). Andere Kosten können trotzdem anfallen. -/
theorem frage_wien_wohnsitz_nein :
    beitragProTag ⟨2027, 1, 1⟩ true .wien (some false) true .g1 false (some 10000) (some 0) = .nichtGeregelt := by decide

/-- **Frage:** Ich bin Mitglied der Patientenvertretung in Oberösterreich und habe an einer Sitzung stimmberechtigt teilgenommen.
Bekomme ich eine Sitzungsentschädigung?
**Antwort:** Ja, 4 % des Gehalts einer Landesbeamtin oder eines Landesbeamten der Gehaltsstufe 2 der Dienstklasse V für jede Sitzung
(§ 1 Z 1 der Verordnung). Rechenbeispiel mit einem angenommenen Gehalt von
3 000 Euro: 120 Euro. -/
theorem frage_ooe_sitzungsentschaedigung_ja :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung true (some 300000) = .betrag 1200000 := by decide

/-- **Frage:** Wie lange muss die Bewerbungsfrist für die Patientenvertretung in Oberösterreich mindestens laufen?
**Antwort:** Mindestens drei Wochen ab der Verlautbarung in der Amtlichen Linzer Zeitung (§ 1 Abs 3). Ein Ende am 21. Tag
erreicht diese Mindestdauer, ein Ende am Freitag davor nicht; endet die Frist an einem freien Tag kurz davor, ist es offen. Die Frist
muss außerdem angemessen sein. -/
theorem frage_ooe_bewerbungsfrist_drei_wochen :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = .ja ∧
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 19⟩ = .nein ∧
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 21⟩ = .offen := by decide +kernel

/-- **Frage:** Die Bewerbungsfrist für die Patientenvertretung in Oberösterreich endet an einem Sonntag. Ist meine Bewerbung am
Montag danach noch rechtzeitig?
**Antwort:** Das ist offen. Die Verordnung sagt nicht, ob sich das Ende der Frist auf den nächsten Werktag verschiebt (§ 4 Abs 1).
Reichen Sie daher spätestens am Freitag davor ein. -/
theorem frage_ooe_bewerbung_nach_frist_offen :
    fristgerecht ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.Fragen.PatientenLaender
