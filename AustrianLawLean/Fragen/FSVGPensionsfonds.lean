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

/-- **Frage:** Sie hatten in Österreich Ende 2012 eine Anwartschaft aus dem Pensionsfonds der Ziviltechniker. Mit 55
    Jahren werden Sie erwerbsunfähig und haben 90 Beitragsmonate. Bekommen Sie auf Antrag die Besondere
    Pensionsleistung wegen Berufsunfähigkeit?
    **Antwort:** Nein, in Österreich nicht, wenn die Wartezeit nicht entfällt, etwa nach einem Arbeitsunfall. Ab dem
    50. Geburtstag brauchen Sie 96 Beitragsmonate. Auch mit 96 Monaten müssen die übrigen Voraussetzungen der
    Erwerbsunfähigkeitspension erfüllt sein. -/
theorem fsvg_frage_wartezeit :
    buAufAntrag true .ja 660 90 ⟨2026, 1, 1⟩ .nein = some .nein ∧ buAufAntrag true .ja 660 96 ⟨2026, 1, 1⟩ .nein = some .ja ∧
    buAufAntrag true .offen 660 96 ⟨2026, 1, 1⟩ = some .offen := by
  decide

/-- **Frage:** Sie werden in Österreich mit 45 Jahren erwerbsunfähig und hatten Ende 2012 eine Anwartschaft aus dem
    Pensionsfonds der Ziviltechniker. Gilt auch für Sie die Wartezeit von 96 Monaten?
    **Antwort:** Nein. In Österreich gelten die 96 Monate nur, wenn Sie ab dem 50. Geburtstag erwerbsunfähig werden.
    Davor gelten die Voraussetzungen der Erwerbsunfähigkeitspension samt ihrer Wartezeit. -/
theorem fsvg_frage_wartezeit_vor_50 :
    buAufAntrag true .ja 540 60 ⟨2026, 1, 1⟩ .nein = some .ja ∧ buAufAntrag true .nein 540 120 ⟨2026, 1, 1⟩ = some .nein := by decide

/-- **Frage:** Sie bezogen in Österreich eine Leistung aus dem Pensionsfonds der Ziviltechniker. Der
    Feststellungsbescheid kam erst im März 2014, weil die Voraussetzungen erst dann vorlagen. Beginnt die Besondere
    Pensionsleistung erst nach dem 1. Februar 2014?
    **Antwort:** Ja. Nach österreichischem Recht beginnt sie in diesem Fall erst am 1. April 2014. -/
theorem frage_spaeter_bescheid : beginn true ⟨2014, 3, 12⟩ = ⟨2014, 4, 1⟩ := by decide +kernel

/-- **Frage:** Sie beziehen in Österreich aus dem früheren Pensionsfonds der Ziviltechniker nur eine Alterspension.
    Zählen Ihre dort festgestellten Versicherungszeiten auch für die Wartezeit der gesetzlichen Pensionsversicherung?
    **Antwort:** Nein. Die österreichische Regel, nach der solche Zeiten für die Wartezeit zählen, gilt nicht für
    Personen, die nur eine solche Alterspension beziehen. -/
theorem frage_zeiten : zeitGilt true .verpflichtung .wartezeit = .keineNachAbs3 := by decide

/-- **Frage:** Sie sind Ziviltechnikerin in Österreich, haben schon am 1. Jänner 2013 eine Eigenpension aus den
    Wohlfahrtseinrichtungen bezogen und arbeiten weiter. Müssen Sie in die Pensionsversicherung für Freiberufler?
    **Antwort:** Nein. Das österreichische Gesetz nimmt genau diese Gruppe aus, auch wenn Sie die übrigen
    Voraussetzungen erfüllen. -/
theorem frage_eigenpension :
    pvMitUebergang { Pflichtversicherung.musterApotheker with gruppe := .ziviltechniker } true .keine false =
      .nichtVersichert := eigenpension2013_schlaegt_offen _ rfl _ _

/-- **Frage:** Sie wurden in Österreich in die Unfallversicherung für Freiberufler einbezogen und kündigen Ihre
    private Versicherung nach der Sonderregel dieses Gesetzes. Die Prämien für das ganze Jahr haben Sie im Voraus
    bezahlt. Bekommen Sie den Rest zurück?
    **Antwort:** Nein. Nach dem Wortlaut des österreichischen Gesetzes muss der Versicherer die Prämien für die Zeit
    nach dem Ende des Vertrags nicht erstatten. -/
theorem frage_praemien : ∀ bezahlt, praemienErstattung true bezahlt = some 0 := praemien_nie_erstattet

/-- **Frage:** Sie wurden in Österreich am 15. Februar 2026 als freiberufliche Ärztin in die Unfallversicherung
    einbezogen. Ihre private Unfallversicherung deckt auch Arbeitsunfälle. Können Sie sie am 17. August 2026 noch
    kündigen, wenn die Kündigungsregel für Sie gilt?
    **Antwort:** Ja, in Österreich noch am 17. August, wenn die Regel für Ihre Einbeziehung gilt. Die sechs Monate
    enden rechnerisch am Samstag, 15. August, einem Feiertag. Nach der zivilrechtlichen Regel genügt dann der Montag. -/
theorem fsvg_frage_kuendigung :
    kuendigungsrecht ⟨false, true, true, true⟩ .uv = true ∧
    kuendigungRechtzeitig kalender2026 Regel.zivilrecht ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .ja := by
  decide +kernel

/-- **Frage:** Sie wurden in Österreich am 15. Februar 2026 in die Pensionsversicherung für Freiberufler einbezogen.
    Ist Ihre Anmeldung am 17. August 2026 noch rechtzeitig, wenn die Meldefrist für Sie gilt?
    **Antwort:** Offen. Die sechs Monate enden rechnerisch am 15. August, einem Samstag und Feiertag. Ob sich das Ende
    dieser Meldefrist in Österreich verschiebt, sagt das Gesetz nicht. -/
theorem frage_anmeldung : anmeldungRechtzeitig kalender2026 .avg33 ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .offen :=
  anmeldung_feiertag_grenze.2.1

/-- **Frage:** Sie sind ein Mann und haben in Österreich Versicherungszeiten eingekauft, und Ihr Beitrag wurde auf die
    Hälfte herabgesetzt. Zählt für die Pension noch der volle Betrag von 977,45 Euro je Monat?
    **Antwort:** Nein. In Österreich zählt dann nur der Teil, der dem herabgesetzten Beitrag entspricht, hier 488,72
    Euro je Monat. Das gilt, wenn die Sonderregel für diese Bemessung anzuwenden ist. -/
theorem frage_herabgesetzt : bemessungHerabgesetzt .mann 97745 4277 = some 48872 := by decide

end AustrianLawLean.Fragen.FSVGPensionsfonds
