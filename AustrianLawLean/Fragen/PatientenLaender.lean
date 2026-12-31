import AustrianLawLean.WrBehandlungsbeitrag.Beitrag
import AustrianLawLean.OoPatBestellung.Verfahren
import AustrianLawLean.OoPatEntschaedigung.Entschaedigung

/-!
# Fragen: Patientenvertretung und Behandlungsbeitrag in Wien und Oberösterreich

Beispielfragen zu den Verordnungen über den Behandlungsbeitrag in Wien (VO Gesetzesnummer 20000285), die Bestellung und die
Entschädigung der Patientenvertretung in Oberösterreich (20000312, 20000350). Die Antworten gelten im Modell, mit den Eingaben,
die jeweils angegeben sind.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PatientenLaender

open AustrianLawLean.WrBehandlungsbeitrag.Beitrag
open AustrianLawLean.OoPatBestellung.Verfahren
open AustrianLawLean.OoPatEntschaedigung.Entschaedigung

/-- **Frage:** Ich wohne in Niederösterreich, bin nicht sozialversichert und lasse mich im Allgemeinen Krankenhaus in Wien behandeln.
Wie viel zahle ich pro Pflegetag?
**Antwort:** Ja, die Verordnung gilt für Sie: 43,60 Euro pro Pflegetag plus 10 % Umsatzsteuer, also 47,96 Euro (§ 2 Z 2, § 3). -/
theorem frage_wien_nicht_sozialversichert :
    beitragProTag ⟨2027, 1, 1⟩ true false false .g2 none none = .betrag 47960 := by decide

/-- **Frage:** Ich wohne in Wien. Gilt für mich der Behandlungsbeitrag nach dieser Verordnung?
**Antwort:** Nein. Die Verordnung gilt nur für Patienten, die ihren Wohnsitz nicht in Wien haben (§ 1 Abs 1 und § 2). -/
theorem frage_wien_wohnsitz_nein :
    beitragProTag ⟨2027, 1, 1⟩ true true true .g1 (some 10000) (some 0) = .nichtGeregelt := by decide

/-- **Frage:** Ich bin sozialversichert und liege in einem Wiener Krankenhaus; mein Pflegegebührenersatz beträgt genau 87,35 Euro pro Tag. Wird mir etwas abgezogen?
**Antwort:** Nein, nicht nach § 4: abgezogen wird nur, was über 87,35 Euro liegt, und das ist hier nichts. Ein Kostenbeitrag nach
§ 46a Wr. KAG wäre gesondert abzuziehen (§ 1 Abs 2). Der volle Beitrag von 231,10 Euro ist 254,21 Euro mit Umsatzsteuer. -/
theorem frage_wien_schwelle_nein :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 (some 8735) (some 0) = .betrag 254210 := by decide

/-- **Frage:** Ich bin Mitglied der Patientenvertretung in Oberösterreich und habe an einer Sitzung stimmberechtigt teilgenommen.
Bekomme ich eine Sitzungsentschädigung?
**Antwort:** Ja, 4 % des Bezugs einer Landesbeamtin oder eines Landesbeamten der Gehaltsstufe 2 der Dienstklasse V für jede Sitzung
(§ 1 Z 1 der Verordnung). Bei einem Bezug von 3 000 Euro sind das 120 Euro. -/
theorem frage_ooe_sitzungsentschaedigung_ja :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung true (some 300000) = .betrag 1200000 := by decide

/-- **Frage:** Ich war in der Sitzung der Patientenvertretung in Oberösterreich nur als Zuhörer dabei. Bekomme ich Geld?
**Antwort:** Nein. Die Sitzungsentschädigung gibt es nur für eine stimmberechtigte Teilnahme (§ 1 Z 1). -/
theorem frage_ooe_zuhoerer_nein :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung false (some 300000) = .keinAnspruch := by decide

/-- **Frage:** Die Patientenvertretung in Oberösterreich ist frei geworden, weil ihr Mitglied vorzeitig ausgeschieden ist. Muss das Land
die Stelle innerhalb von vier Wochen ausschreiben?
**Antwort:** Ja. In diesem Fall ist binnen vier Wochen nach dem Ausscheiden auszuschreiben (§ 1 Abs 1 Satz 2). Eine Ausschreibung am 19. Tag
nach dem Ereignis ist rechtzeitig. -/
theorem frage_ooe_ausschreibung_vier_wochen :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = .ja := by decide

/-- **Frage:** Wie lange muss die Bewerbungsfrist für die Patientenvertretung in Oberösterreich mindestens laufen?
**Antwort:** Mindestens drei Wochen ab der Verlautbarung in der Amtlichen Linzer Zeitung (§ 1 Abs 3). Ein Ende nach genau 21 Tagen
ist zulässig, ein Ende nach 20 Tagen nicht. -/
theorem frage_ooe_bewerbungsfrist_drei_wochen :
    bewerbungsfristMindestens ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = .ja := by decide

/-- **Frage:** Ich reiche mein Bewerbungsgesuch für die Patientenvertretung in Oberösterreich drei Tage nach dem Ende der Frist ein.
Ist das noch rechtzeitig?
**Antwort:** Das ist offen. Der Text sagt nicht, ob sich ein Fristende an einem Wochenende oder Feiertag verschiebt (§ 4 Abs 1); das
Modell prüft keine Feiertage und lässt die Woche nach dem Ende offen. -/
theorem frage_ooe_bewerbung_nach_frist_offen :
    fristgerecht ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ ⟨2027, 2, 25⟩ = .offen := by decide

/-- **Frage:** Die Begutachtungskommission für die Patientenvertretung in Oberösterreich braucht sechs Wochen für ihre Stellungnahme.
Ist das erlaubt?
**Antwort:** Nein. Die Stellungnahme darf vier Wochen nicht überschreiten (§ 4 Abs 1 Satz 2); vier Wochen sind 28 Tage. -/
theorem frage_ooe_stellungnahme_nein :
    stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ 42 = .nein := by decide

end AustrianLawLean.Fragen.PatientenLaender
