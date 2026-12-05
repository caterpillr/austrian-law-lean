import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Kostenerstattung
import AustrianLawLean.ASVG.Rezeptgebuehr
import AustrianLawLean.EFZG.Krankenstand

/-!
# Fragen: Krankenversicherung

Beispielfragen an die Module von AP 81. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krankenversicherung

/-! ## Krankengeld -/

open ASVG.Krankengeld in
/-- **Frage:** Ich bin seit zwei Tagen krank geschrieben und versichert. Zahlt mir die
    Krankenkasse schon jetzt Krankengeld?
    **Antwort:** Nein. Das Krankengeld gebührt erst vom vierten Tag der Arbeitsunfähigkeit an
    (§ 138 Abs 1 ASVG). Davor gibt es nur die Entgeltfortzahlung durch den Arbeitgeber, wenn sie
    Ihnen zusteht. -/
theorem frage_wartetage :
    tagesErgebnis { bemessungsgrundlage := 8000 } 0 2 = .wartetag ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } 0 4 = .gebuehrt 4000 := by
  decide

open ASVG.Krankengeld in
/-- **Frage:** Ich bin Arbeiter, seit sechs Jahren im Betrieb, und in der fünften Woche des
    Krankenstands. Mein Chef zahlt das volle Gehalt weiter. Bekomme ich zusätzlich Krankengeld?
    **Antwort:** Nein. Solange mehr als die Hälfte des Entgelts weitergezahlt wird, ruht das
    Krankengeld ganz (§ 143 Abs 1 Z 3 ASVG). Bei sechs Dienstjahren gibt es acht Wochen volles
    Entgelt (§ 2 Abs 1 EFZG). -/
theorem frage_volle_fortzahlung :
    fortzahlungProzentEfzg { dienstjahre := 6 } 29 = 100 ∧
    tagesErgebnis { bemessungsgrundlage := 8000 } (fortzahlungProzentEfzg { dienstjahre := 6 } 29) 29
      = .ruhtGanz := by
  decide

open ASVG.Krankengeld in
/-- **Frage:** Ich bin Arbeiter mit sechs Dienstjahren, der Krankenstand dauert schon 100 Tage und
    meine Bemessungsgrundlage beträgt 80 Euro am Tag. Bekomme ich von der Kasse 48 Euro am Tag?
    **Antwort:** Ja. Die Fortzahlung von acht Wochen voll und vier Wochen halb ist nach 84 Tagen zu
    Ende. Das Krankengeld beträgt ab dem 43. Tag 60 Prozent der Bemessungsgrundlage, also 48 Euro
    am Tag, längstens 26 Wochen, bei mindestens sechs Versicherungsmonaten in den letzten zwölf
    Monaten 52 Wochen (§§ 139, 141 Abs 2 ASVG). -/
theorem frage_nach_der_fortzahlung :
    tagesErgebnis { bemessungsgrundlage := 8000 } (fortzahlungProzentEfzg { dienstjahre := 6 } 100) 100
      = .gebuehrt 4800 := by
  decide

open ASVG.Krankengeld in
/-- **Frage:** In der zehnten Woche meines Krankenstands zahlt mir der Arbeitgeber noch das halbe
    Entgelt. Bekomme ich dann von der Kasse das halbe Krankengeld?
    **Antwort:** Ja. Bei einer Weiterleistung von genau 50 Prozent der Bezüge ruht das Krankengeld zur
    Hälfte (§ 143 Abs 1 Z 3 ASVG). Bei 80 Euro Bemessungsgrundlage sind das ab dem 43. Tag 24 Euro am
    Tag. -/
theorem frage_halbe_fortzahlung :
    tagesErgebnis { bemessungsgrundlage := 8000 } (fortzahlungProzentEfzg { dienstjahre := 6 } 64) 64
      = .gebuehrtZurHaelfte 2400 := by
  decide

/-! ## Wahlarzt und Rezeptgebühr -/

open ASVG.Kostenerstattung in
/-- **Frage:** Ich war bei einem Wahlarzt und habe 120 Euro bezahlt. Die Kasse zahlt für dieselbe
    Leistung ihrem Vertragspartner 60 Euro. Bekomme ich 96 Euro (80 Prozent von 120 Euro) zurück?
    **Antwort:** Nein. Die Kasse ersetzt 80 Prozent des Betrags, den sie einem Vertragspartner
    gezahlt hätte (§ 131 Abs 1 ASVG; für ärztliche Hilfe legt die Satzung die Höhe fest, im Modell
    mit diesen 80 Prozent angenommen), hier 48 Euro; die Satzungen deckeln die Erstattung außerdem mit dem
    tatsächlich bezahlten Honorar (hier 120 Euro, also kein Einfluss). Die restlichen 72 Euro tragen Sie
    selbst. -/
theorem frage_wahlarzt :
    erstattung .wahlarzt true false 80 6000 12000 = .erstattung 4800 ∧
    erstattung .wahlarzt true false 80 6000 12000 ≠ .erstattung 9600 := by
  decide

open ASVG.Rezeptgebuehr in
/-- **Frage:** Ich habe nach den Richtlinien eine besondere soziale Schutzbedürftigkeit
    festgestellt bekommen. Muss ich für ein verordnetes Medikament, das 15 Euro kostet, die
    Rezeptgebühr zahlen?
    **Antwort:** Nein. Der Versicherungsträger hat dann von der Einhebung der Rezeptgebühr
    abzusehen (§ 136 Abs 5 ASVG). Die Höhe der Gebühr ändert nichts daran; ohne Befreiung wären es 2026
    7,55 Euro (§ 136 Abs 3 mit § 809 Abs 3 ASVG: 2026 nicht vervielfacht). -/
theorem frage_rezeptgebuehr_befreit :
    einzuheben gebuehr2026 1500 true true { schutzbeduerftig := true } = 0 ∧
    einzuheben gebuehr2026 1500 true true {} = 755 := by
  decide

end AustrianLawLean.Fragen.Krankenversicherung
