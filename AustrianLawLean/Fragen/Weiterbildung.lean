import AustrianLawLean.AVRAG.Weiterbildung
import AustrianLawLean.AlVG.Weiterbildungsgeld
import AustrianLawLean.AMSG.Weiterbildungsbeihilfe

/-!
# Fragen: Weiterbildung

Beispielfragen an die Module von AP 59. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Weiterbildung

/-! ## Bildungsteilzeit und Bildungskarenz -/

open AustrianLawLean.AVRAG.Weiterbildung in
/-- **Frage:** Ich arbeite seit drei Jahren in einem Betrieb, 40 Stunden pro Woche. Kann ich mit meinem
    Arbeitgeber schriftlich eine Bildungsteilzeit von zwölf Monaten auf 25 Stunden pro Woche vereinbaren?
    **Antwort:** Ja, im Modell ist das nach § 11a AVRAG zulässig: mindestens zwölf Monate
    Arbeitsverhältnis, vier bis 24 Monate Dauer, Herabsetzung um mindestens ein Viertel und höchstens die
    Hälfte, mindestens zehn Stunden Rest. Der Arbeitgeber muss freiwillig zustimmen. -/
theorem frage_bildungsteilzeit_moeglich :
    teilzeit { dauer := 12, arbeitsverhaeltnis := 36 } { vorher := 400, nachher := 250 } true
      = .zulaessig := by
  decide

open AustrianLawLean.AVRAG.Weiterbildung in
/-- **Frage:** Ich möchte meine Arbeitszeit für eine Weiterbildung von 40 auf 15 Stunden pro Woche
    senken. Geht das als Bildungsteilzeit?
    **Antwort:** Nein, die Herabsetzung darf höchstens die Hälfte der Normalarbeitszeit betragen (§ 11a
    Abs 1 AVRAG); von 40 auf 15 Stunden sind es 62,5 Prozent. -/
theorem frage_zu_weit_gesenkt :
    teilzeit { dauer := 12, arbeitsverhaeltnis := 36 } { vorher := 400, nachher := 150 } true
      = .herabsetzungZuGross := by
  decide

open AustrianLawLean.AVRAG.Weiterbildung in
/-- **Frage:** Ich war sechs Monate in Bildungskarenz. Kann ich anschließend noch eine Bildungsteilzeit
    von zwölf Monaten in derselben Rahmenfrist vereinbaren?
    **Antwort:** Ja, nach § 11 Abs 3a AVRAG ist ein einmaliger Wechsel möglich: höchstens das Doppelte des
    nichtausgeschöpften Teils, also bei sechs verbrauchten Monaten bis zu zwölf Monate Teilzeit. -/
theorem frage_wechsel_karenz_teilzeit :
    wechselKarenzZuTeilzeit 6 12 = true := by
  decide

/-! ## Weiterbildungsgeld und Bildungsteilzeitgeld -/

open AustrianLawLean.AlVG.Weiterbildungsgeld in
/-- **Frage:** Ich vereinbare im Jänner 2027 eine Bildungsteilzeit. Bekomme ich das alte
    Bildungsteilzeitgeld vom AMS?
    **Antwort:** Nein, die §§ 26 und 26a AlVG sind mit Ablauf des 31. März 2025 außer Kraft getreten
    (§ 80 Abs 19 AlVG); ohne Übergangsrecht nach § 81 Abs 19 AlVG gibt es kein Bildungsteilzeitgeld. Möglich
    ist nur die Weiterbildungsbeihilfe nach § 37e AMSG, auf die kein Rechtsanspruch besteht. -/
theorem frage_geld_2027 :
    rechtslage ⟨2027, 1, 1⟩ {} = .nurBeihilfe := by
  decide

open AustrianLawLean.AMSG.Weiterbildungsbeihilfe in
/-- **Frage:** Ich mache eine Bildungsteilzeit mit einem Lehrgang von zwölf Wochenstunden. Kann ich die
    Weiterbildungsbeihilfe des AMS bekommen?
    **Antwort:** Nein, nach § 37e Abs 3 AMSG muss die Weiterbildungsmaßnahme mindestens 20 Wochenstunden
    haben, bei Betreuungspflichten für Kinder bis sieben Jahre mindestens 16. Und auch bei erfüllten
    Voraussetzungen „kann“ das AMS die Beihilfe nur gewähren, ein Anspruch besteht nicht. -/
theorem frage_beihilfe_kurs :
    pruefe { wochenstunden := 12, monateBeschaeftigt := 36, karenz := false } = .nichtMoeglich .kursZuKlein := by
  decide

open AustrianLawLean.AlVG.Weiterbildungsgeld in
/-- **Frage:** Ich habe meine Bildungskarenz am 28. Februar 2025 vereinbart, der Lehrgang beginnt am 31.
    Mai 2025. Bekomme ich noch Weiterbildungsgeld?
    **Antwort:** Ja, dem Grunde nach: Nach dem Übergangsrecht des § 81 Abs 19 AlVG gelten die alten Regeln
    weiter, wenn die Vereinbarung spätestens am 28. Februar 2025 geschlossen wurde und die Maßnahme
    spätestens am 31. Mai 2025 beginnt. Ob das Weiterbildungsgeld gebührt, hängt dann noch von den übrigen
    Voraussetzungen des § 26 AlVG ab (Anwartschaft, 20 Wochenstunden Weiterbildung und anderes). -/
theorem frage_uebergang_2025 :
    rechtslage ⟨2025, 6, 1⟩ { vereinbart := some ⟨2025, 2, 28⟩, massnahmeBeginn := some ⟨2025, 5, 31⟩ }
      = .uebergangsrecht := by
  decide

end AustrianLawLean.Fragen.Weiterbildung
