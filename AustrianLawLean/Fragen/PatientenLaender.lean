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

/-- **Frage:** Ich wohne in Niederösterreich, bin nicht sozialversichert und liege in der allgemeinen Gebührenklasse im Allgemeinen Krankenhaus in Wien.
Wie hoch ist der Behandlungsbeitrag pro Pflegetag?
**Antwort:** 43,60 Euro plus 10 % Umsatzsteuer, also 47,96 Euro (§ 2 Z 2, § 3 der Verordnung). Das ist nur der
Behandlungsbeitrag; ob daneben Pflegegebühren oder andere Entgelte zu zahlen sind, sagt diese Verordnung nicht. -/
theorem frage_wien_nicht_sozialversichert :
    beitragProTag ⟨2027, 1, 1⟩ true false false .g2 false none none = .betrag 47960 := by decide

/-- **Frage:** Ich wohne in Wien. Gilt für mich der Behandlungsbeitrag nach dieser Verordnung?
**Antwort:** Nein. Die Verordnung gilt nur für Patienten, die ihren Wohnsitz nicht in Wien haben (§ 1 Abs 1 und § 2). -/
theorem frage_wien_wohnsitz_nein :
    beitragProTag ⟨2027, 1, 1⟩ true true true .g1 false (some 10000) (some 0) = .nichtGeregelt := by decide

/-- **Frage:** Ich wohne nicht in Wien, bin sozialversichert und liege in der allgemeinen Gebührenklasse im Wiener Wilhelminenspital.
Der Pflegegebührenersatz beträgt genau 87,35 Euro pro Tag. Wird der Behandlungsbeitrag nach § 4 gekürzt?
**Antwort:** Nein. Abgezogen wird nur, was über 87,35 Euro liegt (im Psychiatrischen Krankenhaus Baumgartner Höhe und in Ybbs schon
über 45,20 Euro). Ohne Kostenbeitrag nach § 46a Wr. KAG beträgt der Behandlungsbeitrag 231,10 Euro, mit Umsatzsteuer 254,21 Euro pro Tag. -/
theorem frage_wien_schwelle_nein :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 8735) (some 0) = .betrag 254210 := by decide

/-- **Frage:** Ich bin Mitglied der Patientenvertretung in Oberösterreich und habe an einer Sitzung stimmberechtigt teilgenommen.
Bekomme ich eine Sitzungsentschädigung?
**Antwort:** Ja, 4 % des Gehalts einer Landesbeamtin oder eines Landesbeamten der Gehaltsstufe 2 der Dienstklasse V für jede Sitzung
(§ 1 Z 1 der Verordnung). Bei einem Gehalt von 3 000 Euro sind das 120 Euro. -/
theorem frage_ooe_sitzungsentschaedigung_ja :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung true (some 300000) = .betrag 1200000 := by decide

/-- **Frage:** Ich war in der Sitzung der Patientenvertretung in Oberösterreich nur als Zuhörer dabei. Bekomme ich Geld?
**Antwort:** Nein. Die Sitzungsentschädigung gibt es nur für eine stimmberechtigte Teilnahme (§ 1 Z 1). -/
theorem frage_ooe_zuhoerer_nein :
    entschaedigung ⟨2027, 1, 1⟩ .sitzung false (some 300000) = .keinAnspruch := by decide

/-- **Frage:** Die Patientenvertretung in Oberösterreich ist frei geworden, weil die Patientenvertreterin vorzeitig
ausgeschieden ist. Muss die Funktion innerhalb von vier Wochen ausgeschrieben werden?
**Antwort:** Ja. In diesem Fall ist binnen vier Wochen nach dem Ausscheiden auszuschreiben (§ 1 Abs 1 Satz 2). Eine Ausschreibung am 19. Tag
nach dem Ereignis ist rechtzeitig. -/
theorem frage_ooe_ausschreibung_vier_wochen :
    ausschreibungNachEnthebung ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ = .ja := by decide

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
**Antwort:** Das ist offen. Die Verordnung sagt nicht, ob sich das Ende einer Frist auf den nächsten Werktag verschiebt (§ 4 Abs 1). -/
theorem frage_ooe_bewerbung_nach_frist_offen :
    fristgerecht ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- **Frage:** Die Begutachtungskommission für die Patientenvertretung in Oberösterreich braucht sechs Wochen für ihre Stellungnahme.
Ist das erlaubt?
**Antwort:** Nein. Die Frist für die Stellungnahme darf vier Wochen nicht überschreiten (§ 4 Abs 1). -/
theorem frage_ooe_stellungnahme_nein :
    stellungnahmeObergrenzeEingehalten ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.PatientenLaender
