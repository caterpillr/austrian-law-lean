import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.EO.Gewaltschutz
import AustrianLawLean.WaffG.Vorlaeufig
import AustrianLawLean.WaffG.Waffenverbot

/-!
# Fragen: Schutz vor Gewalt

Beispielfragen an die Module von AP 29. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gewaltschutz

/-! ## Betretungs- und Annäherungsverbot -/

open SPG.Betretungsverbot AVG.Fristen in
/-- **Frage:** Die Polizei hat meinem Partner am Freitag, dem 4. Dezember 2026, ein Betretungs- und
    Annäherungsverbot für unsere Wohnung erteilt. Ich habe nichts weiter unternommen. Bis wann gilt
    das Verbot?
    **Antwort:** Ja, es gilt zwei Wochen, also bis zum Ablauf des Freitags, 18. Dezember 2026
    (§ 38a Abs 10 SPG). Beantragen Sie binnen dieser Frist bei Gericht eine einstweilige Verfügung und
    wird die Sicherheitsbehörde rechtzeitig informiert, gilt es bis zur Zustellung der Entscheidung
    an Ihren Partner, höchstens aber vier Wochen. -/
theorem verbot_zwei_wochen :
    ende (tagNr 2026 12 4) .keinAntrag = tagNr 2026 12 18 ∧
    ende (tagNr 2026 12 4) (.antrag (tagNr 2026 12 8) (tagNr 2027 3 1)) = tagNr 2027 1 1 := by
  decide

open SPG.Betretungsverbot AVG.Fristen in
/-- **Frage:** Das Verbot wurde an einem Samstag erteilt. Verlängert sich die Frist, wenn das Ende auf
    einen Samstag fällt, auf den Montag?
    **Antwort:** Nein, für die Fristen des § 38a SPG gelten nur §§ 32 und 33 Abs 1 AVG, nicht die
    Verschiebung auf den nächsten Werktag nach § 33 Abs 2 AVG. Ein am Samstag, dem 5. Dezember 2026,
    angeordnetes Verbot endet daher am Samstag, dem 19. Dezember 2026. -/
theorem verbot_endet_am_samstag :
    ende (tagNr 2026 12 5) .keinAntrag = tagNr 2026 12 19 ∧
    wtNr (tagNr 2026 12 19) = 5 := by
  decide

open SPG.Betretungsverbot AVG.Fristen in
/-- **Frage:** Mein Partner muss nach dem Verbot (Anordnung am 4. Dezember 2026) binnen fünf Tagen eine
    Beratungsstelle für Gewaltprävention kontaktieren. Er ruft am 8. Dezember an. Ist das rechtzeitig?
    Und am 10. Dezember?
    **Antwort:** Ja, der Anruf am 8. Dezember (vierter Tag) ist rechtzeitig. Am 10. Dezember wäre die
    Frist am 9. Dezember schon abgelaufen; was dann geschieht, nennt der Wortlaut des § 38a Abs 8 SPG
    nicht ausdrücklich (ohne jeden Kontakt oder ohne aktive Teilnahme wird er zur Sicherheitsbehörde
    geladen). -/
theorem beratung_frist :
    beratungsFolge (tagNr 2026 12 4) false ⟨some (tagNr 2026 12 8), true⟩ = .erfuellt ∧
    beratungsFolge (tagNr 2026 12 4) false ⟨some (tagNr 2026 12 10), true⟩ = .verspaetet := by
  decide

/-! ## Einstweilige Verfügung -/

open EO.Gewaltschutz in
/-- **Frage:** Mein Mann hat mich geschlagen; ich möchte, dass er aus der Wohnung muss, die ich dringend
    zum Wohnen brauche, und dass er mich nicht mehr kontaktiert. Wie lange kann das Gericht ihn
    höchstens aus der Wohnung weisen und wie lange den Kontakt verbieten?
    **Antwort:** Ja, beides ist möglich: Der Auftrag zum Verlassen der Wohnung nach § 382b EO längstens
    sechs Monate, das Kontakt- und Annäherungsverbot nach § 382c EO längstens ein Jahr (§ 382e EO).
    Ob das Zusammenleben unzumutbar ist, beurteilt das Gericht; im Modell ist das ein Parameter. -/
theorem ev_dauer :
    kann382b { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := true,
               dringendesWohnbeduerfnis := true } = true ∧
    dauerZulaessig .wohnung 6 = true ∧ dauerZulaessig .wohnung 7 = false ∧
    dauerZulaessig .allgemein 12 = true := by
  decide

/-! ## Waffenverbot -/

open WaffG.Vorlaeufig AVG.Fristen in
/-- **Frage:** Mein Mann hat ein Jagdgewehr zu Hause. Muss die Polizei dafür extra ein Waffenverbot
    aussprechen, wenn sie ihm das Betretungsverbot erteilt (Anordnung am 4. Dezember 2026)? Wie lange
    gilt es?
    **Antwort:** Nein, mit der Anordnung des Betretungs- und Annäherungsverbots gilt ein vorläufiges
    Waffenverbot als ausgesprochen (§ 13 Abs 1 WaffG). Es ist auf vier Wochen befristet, also bis
    1. Jänner 2027, und gilt damit länger als ein Betretungsverbot ohne Antrag auf einstweilige
    Verfügung (zwei Wochen), sofern es die Behörde nicht früher aufhebt. -/
theorem vorlaeufiges_waffenverbot :
    dauer .betretungsverbot (beginn (tagNr 2026 12 4) none) none = .bisTag (tagNr 2027 1 1) ∧
    SPG.Betretungsverbot.ende (tagNr 2026 12 4) .keinAntrag < tagNr 2027 1 1 := by
  decide

end AustrianLawLean.Fragen.Gewaltschutz
