import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Kostenerstattung
import AustrianLawLean.ASVG.Rezeptgebuehr
import AustrianLawLean.ASVG.RezeptgebuehrAufwertung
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

open ASVG.RezeptgebuehrAufwertung in
/-- **Frage:** Wurde die Rezeptgebühr für 2026 wie in den Jahren davor um die Aufwertungszahl erhöht (1,073 hätte 8,10 Euro ergeben)?
    **Antwort:** Nein. § 809 Abs 3 ASVG bestimmt, dass die Rezeptgebühr für 2026 „nicht zu vervielfachen“ ist; sie blieb bei 7,55 Euro. Rechnet man die
    Fortschreibung nach § 136 Abs 3 und § 108 Abs 6 ASVG (Betrag vom 31. Dezember mal Aufwertungszahl, auf fünf Cent gerundet) nach, trifft sie
    die Kundmachungen (`ASVG.RezeptgebuehrAufwertung.kundgemacht_nachgerechnet` für 2021 bis 2025; hier als Beispiel 2025: 7,10 Euro mal 1,063 gibt 7,55 Euro);
    für 2026 ergäbe sie 8,10 Euro. -/
theorem frage_rezeptgebuehr_2026_nicht_aufgewertet :
    kundgemacht 2026 = some 755 ∧ fortschreibung 755 1073 = 810 ∧ fortschreibung 710 1063 = 755 := by
  decide

open ASVG.RezeptgebuehrAufwertung in
/-- **Frage:** Steigt die Rezeptgebühr 2027, wenn die Aufwertungszahl nur 1,003 beträgt?
    **Antwort:** Nein, sie bleibt bei 7,55 Euro; ab 1,004 steigt sie auf mindestens 7,60 Euro (für alle Werte ab 1,004: `ASVG.RezeptgebuehrAufwertung.gebuehr2027_schwelle`; Annahme: Betrag vom 31. Dezember 2026 7,55 Euro, Rundung auf fünf Cent
    kaufmännisch; die Aufwertungszahl 2027 war am 13. Dezember 2026 nicht kundgemacht). -/
theorem frage_rezeptgebuehr_2027_schwelle :
    gebuehr2027 1003 = 755 ∧ gebuehr2027 1004 = 760 ∧ gebuehr2027 1010 = 765 ∧
    (∀ az, 1004 ≤ az → 760 ≤ gebuehr2027 az) :=
  ⟨by decide, by decide, by decide, fun az h => (gebuehr2027_schwelle az).2 h⟩

end AustrianLawLean.Fragen.Krankenversicherung
