import AustrianLawLean.WienADG.Geltendmachung

/-!
# Fragen: Wiener Antidiskriminierungsgesetz (Geltendmachung)

Beispielfragen zu Schadenersatz und Klage nach dem Wiener Antidiskriminierungsgesetz (§ 4, § 4a). Die Antworten
gelten für die Fassung ab 2026-12-16 und, wo das Gesetz es sagt, für die Fassung bis 2026-12-15.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienADG

open AustrianLawLean.WienADG.Geltendmachung
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie wurden in Wien wegen Ihrer Behinderung benachteiligt und haben am 10. Jänner 2027 ein
Schlichtungsverfahren beantragt. Es ist abgeschlossen: keine Einigung, und Sie haben die Bestätigung. Ihr Anspruch wird
nicht nach dem Amtshaftungsgesetz entschieden. Dürfen Sie klagen?
**Antwort:** Ja. Die Klage ist zulässig, weil das Schlichtungsverfahren durchgeführt wurde, keine Einigung innerhalb
von drei Monaten erzielt wurde und die Bestätigung beiliegt (§ 4a Abs 1 und 2). -/
theorem frage_wadg_klage_schlichtung :
    klagevoraussetzungen
      { nachAHG := false, schlichtungEingeleitet := true,
        einigungInnerhalbDreiMonate := false, bestaetigungVorhanden := true } = .zulaessig := by
  decide

/-- **Frage:** In Wien hat Ihr Schlichtungsverfahren innerhalb von drei Monaten zu einer Einigung geführt. Können Sie
danach noch klagen? **Antwort:** Nein. Eine Einigung innerhalb von drei Monaten ab Einleitung macht die Klage
unzulässig (§ 4a Abs 2 Satz 1). -/
theorem frage_wadg_klage_einigung :
    klagevoraussetzungen
      { nachAHG := false, schlichtungEingeleitet := true,
        einigungInnerhalbDreiMonate := true, bestaetigungVorhanden := false } = .unzulaessig := by
  decide

/-- **Frage:** Eine Belästigung geschah in Wien am 1. Juni 2026. Wie lange haben Sie, sie gerichtlich geltend zu
machen? **Antwort:** Das ist offen. Bis 15. Dezember 2026 betrug die Frist für eine Belästigung ein Jahr, ab
16. Dezember 2026 drei Jahre. Das Gesetz sagt nicht, welche Frist für Fälle vor der Änderung gilt (§ 4a Abs 3). -/
theorem frage_wadg_belaestigung_alt :
    verjaehrungJahre .belaestigung ⟨2026, 6, 1⟩ = none := by
  decide

/-- **Frage:** Ein Vermieter in Wien hat Sie am 1. März 2027 wegen Ihrer Herkunft schlechter behandelt. Ihr Vermögensschaden
beträgt 200 Euro, und das Gericht schätzt die angemessene Entschädigung auf 500 Euro. Wie viel können Sie insgesamt verlangen?
**Antwort:** 1 200 Euro: der Schaden von 200 Euro und eine Entschädigung, die nicht unter 1 000 Euro liegt; die
500 Euro werden also auf 1 000 Euro angehoben (§ 4 Abs 1). -/
theorem frage_wadg_schadenersatz_mindestbetrag :
    anspruchGesamt 20000 50000 = 120000 := by
  decide

/-- **Frage:** Eine Belästigung geschah in Wien am 20. Dezember 2026. Wie lange haben Sie Zeit für die Klage?
**Antwort:** Drei Jahre (§ 4a Abs 3 in der Fassung ab 16. Dezember 2026). -/
theorem frage_wadg_belaestigung_neu :
    verjaehrungJahre .belaestigung ⟨2026, 12, 20⟩ = some 3 := by
  decide

end AustrianLawLean.Fragen.WienADG
