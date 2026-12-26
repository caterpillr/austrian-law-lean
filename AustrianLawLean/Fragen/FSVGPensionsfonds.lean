import AustrianLawLean.FSVG.Pensionsfonds
import AustrianLawLean.FSVG.Einbeziehung

/-!
# Fragen: Pensionsfonds der Ziviltechniker und Übergangsrecht (FSVG)

Beispielfragen an `FSVG.Pensionsfonds` und `FSVG.Einbeziehung` (§§ 4, 12, 18, 20c bis 20e, 25, 27, 33 FSVG). Beträge in
Cent. Die Antworten gelten im Modell mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FSVGPensionsfonds

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel kalender2026)
open AustrianLawLean.FSVG.Pensionsfonds AustrianLawLean.FSVG.Einbeziehung
open AustrianLawLean.FSVG

/-- **Frage:** Ich hatte Ende 2012 eine Anwartschaft aus dem Pensionsfonds der Ziviltechniker und werde mit 55 Jahren
    erwerbsunfähig, habe aber erst 90 Beitragsmonate. Bekomme ich die Besondere Pensionsleistung wegen Berufsunfähigkeit?
    **Antwort:** Nein, im Modell, wenn die Wartezeit nicht entfällt (etwa nach einem Arbeitsunfall). Bei Eintritt nach dem
    50. Geburtstag braucht es 96 erworbene Beitragsmonate (§ 20d Z 2 lit b FSVG, `bu`). Mit 96 Monaten hängt die Antwort noch davon ab, ob die übrigen Voraussetzungen des GSVG
    vorliegen. -/
theorem frage_wartezeit :
    bu true .ja 660 90 ⟨2026, 1, 1⟩ .nein = some .nein ∧ bu true .ja 660 96 ⟨2026, 1, 1⟩ .nein = some .ja ∧
    bu true .offen 660 96 ⟨2026, 1, 1⟩ = some .offen := by
  decide

/-- **Frage:** Gilt die Wartezeit von 96 Monaten auch, wenn ich mit 45 erwerbsunfähig werde?
    **Antwort:** Nein. Die 96 Monate stehen nur für den Eintritt nach dem 50. Geburtstag (§ 20d Z 2 lit b FSVG); davor
    gelten die Voraussetzungen der Erwerbsunfähigkeitspension nach dem GSVG samt dessen Wartezeit, die das Modell als
    Eingabe nimmt. -/
theorem frage_wartezeit_vor_50 :
    bu true .ja 540 60 ⟨2026, 1, 1⟩ .nein = some .ja ∧ bu true .nein 540 120 ⟨2026, 1, 1⟩ = some .nein := by decide

/-- **Frage:** Ich habe eine Leistung des Pensionsfonds bezogen, der Feststellungsbescheid kam erst im März 2014, weil die
    Voraussetzungen erst dann vorlagen. Bekomme ich die Besondere Pensionsleistung erst ab einem späteren Tag als dem 1. Februar 2014?
    **Antwort:** Ja: erst ab 1. April 2014 (§ 33 Abs 9 FSVG, `beginn`). -/
theorem frage_spaeter_bescheid : beginn true ⟨2014, 3, 12⟩ = ⟨2014, 4, 1⟩ := by decide +kernel

/-- **Frage:** Ich beziehe aus dem früheren Pensionsfonds nur eine Alterspension. Zählen meine dort festgestellten
    Versicherungszeiten auch für die Wartezeit nach dem GSVG?
    **Antwort:** Nicht nach § 33 Abs 3 FSVG: Er nimmt Personen aus, die ausschließlich eine Alterspension als Besondere
    Pensionsleistung nach § 20c beziehen (`zeitGilt`). Ob die Zeiten aus einem anderen Grund zählen, sagt Abs 3 nicht. -/
theorem frage_zeiten : zeitGilt true .verpflichtung .wartezeit = .keineNachAbs3 := by decide

/-- **Frage:** Ich war als Ziviltechnikerin schon am 1. Jänner 2013 Bezieherin einer Eigenpension aus den
    Wohlfahrtseinrichtungen und arbeite weiter. Muss ich in die FSVG-Pensionsversicherung?
    **Antwort:** Nein. § 33 Abs 4 FSVG nimmt genau diese Gruppe aus, auch wenn die übrigen Voraussetzungen offen sind. -/
theorem frage_eigenpension :
    pvMitUebergang { Pflichtversicherung.musterApotheker with gruppe := .ziviltechniker } true .keine false =
      .nichtVersichert := eigenpension2013_schlaegt_offen _ rfl _ _

/-- **Frage:** Ich bin in die Kranken- oder Unfallversicherung nach dem FSVG einbezogen worden und habe meine
    private Versicherung für ein ganzes Jahr im Voraus bezahlt. Bekomme ich nach der Kündigung den Rest zurück?
    **Antwort:** Nein, nach dem Wortlaut: Prämien für die Zeit nach dem Erlöschen sind nicht zu erstatten (§ 18 Abs 1 Satz 2
    FSVG, `praemien_nie_erstattet`; die Bestimmung steht im Übergangsrecht). -/
theorem frage_praemien : ∀ bezahlt, praemienErstattung true bezahlt = some 0 := praemien_nie_erstattet

/-- **Frage:** Angenommen, § 18 gilt für mich: Ich wurde am 15. Februar 2026 als freiberufliche Ärztin in die
    Unfallversicherung einbezogen und hatte da schon eine private Unfallversicherung, die auch Arbeitsunfälle deckt. Kann ich sie noch am
    17. August 2026 kündigen?
    **Antwort:** Ja, unter dieser Annahme (§ 18 steht im Übergangsrecht; ob er für jede spätere Einbeziehung gilt, ist offen) und nach
    der Regel des Zivilrechts: Der 15. August 2026 ist ein Samstag und Feiertag, die sechs
    Monate laufen erst am Montag, 17. August, ab (§ 18 Abs 1 FSVG, § 903 Satz 3 ABGB, Art 5 des Europäischen
    Fristenübereinkommens). Eine private Krankenversicherung kann sie nicht nach § 18 kündigen,
    weil sie nicht in die Krankenversicherung einbezogen wurde. -/
theorem frage_kuendigung :
    kuendigungsrecht ⟨false, true, true, true⟩ .uv = true ∧ kuendigungsrecht ⟨false, true, true, true⟩ .kv = false ∧
    kuendigungRechtzeitig kalender2026 Regel.zivilrecht ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .ja := by
  decide +kernel

/-- **Frage:** Angenommen, § 17 gilt für meine Einbeziehung am 15. Februar 2026. Ist meine Anmeldung am 17. August 2026 noch rechtzeitig?
    **Antwort:** Offen. Die sechs Monate enden rechnerisch am 15. August (Samstag, Feiertag); ob sich das Ende für diese
    Meldung verschiebt, sagt § 17 FSVG nicht. -/
theorem frage_anmeldung : anmeldungRechtzeitig kalender2026 .avg33 ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .offen :=
  anmeldung_feiertag_grenze.2.1

/-- **Frage:** Mein Beitrag für die eingekauften Zeiten wurde auf die Hälfte herabgesetzt. Zählt für die Pension noch der
    volle Betrag von 977,45 Euro je Monat (vor der Aufwertung), wenn § 127c GSVG anzuwenden
    ist?
    **Antwort:** Nein. Es zählt nur der Teil, der dem herabgesetzten Beitrag entspricht, hier 488,72 Euro (§ 12 Abs 2
    FSVG, abgerundet). -/
theorem frage_herabgesetzt : bemessungHerabgesetzt .mann 97745 4277 = some 48872 := by decide

end AustrianLawLean.Fragen.FSVGPensionsfonds
