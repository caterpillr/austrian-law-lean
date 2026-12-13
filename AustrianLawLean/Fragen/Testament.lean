import AustrianLawLean.ABGB.TestamentForm
import AustrianLawLean.ABGB.TestamentWiderruf
import AustrianLawLean.ABGB.Erbantritt
import AustrianLawLean.AussStrG.Verlassenschaftsverfahren

/-!
# Fragen: Testament und Verlassenschaftsverfahren

Beispielfragen an die Module von AP 34 (ABGB, AußStrG). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Testament

/-! ## Ein Testament richtig errichten -/

open ABGB.TestamentForm in
/-- **Frage:** Ich habe mein Testament am Computer geschrieben, ausgedruckt und mit meinem Namen
    unterschrieben. Zeugen waren keine dabei. Ist das gültig?
    **Antwort:** Nein, wer schriftlich ohne Zeugen verfügt, muss die Verfügung eigenhändig schreiben
    und eigenhändig unterschreiben (§ 578 ABGB). Ein Ausdruck genügt nicht. Mit drei gleichzeitig
    anwesenden fähigen Zeugen kann man aber ein fremdhändiges Testament errichten (§ 579 ABGB). -/
theorem frage_ausdruck_ohne_zeugen :
    pruefeEigenhaendig { textEigenhaendig := false, unterschriftEigenhaendig := true }
      = .mangel .textNichtEigenhaendig ∧
    pruefeFremdhaendig { zeugen := dreiZeugen } = .formgueltig := by
  decide

open ABGB.TestamentForm in
/-- **Frage:** Bei meinem fremdhändigen Testament soll als dritter Zeuge der Mann meiner Tochter
    unterschreiben, die ich zur Erbin einsetze. Geht das?
    **Antwort:** Nein, der Ehegatte des Erben ist als Zeuge für die zugedachte Zuwendung nicht fähig
    (§ 588 Abs 1 ABGB). Das Testament wäre formungültig, auch wenn sonst alles stimmt. -/
theorem frage_schwiegersohn_als_zeuge :
    pruefeFremdhaendig
      { zeugen := [{ alter := 50 }, { alter := 61 }, { alter := 40, bedachtOderNahestehend := true }] }
      = .mangel .zeugeUnfaehig := by
  decide

open ABGB.TestamentForm in
/-- **Frage:** Mein Nachbar hat mir mein Testament nach meinem Diktat aufgeschrieben. Er erbt nichts.
    Darf er auch einer der drei Zeugen sein?
    **Antwort:** Ja, der Verfasser einer nicht vom Verfügenden geschriebenen Erklärung kann zugleich
    Zeuge sein (§ 590 ABGB); nur wenn er selbst bedacht wird, nicht (§ 591 ABGB). Wer nicht lesen
    kann, darf sich von ihm aber nicht vorlesen lassen. -/
theorem frage_verfasser_als_zeuge :
    pruefeFremdhaendig
      { zeugen := [{ alter := 50, verfasser := true }, { alter := 61 }, { alter := 44 }] }
      = .formgueltig ∧
    pruefeFremdhaendig
      { zeugen := [{ alter := 50, verfasser := true }, { alter := 61 }, { alter := 44 }],
        kannLesen := false, vorgelesenUndBekraeftigt := true, zeugenKennenInhalt := true,
        vorleserIstVerfasser := true } = .mangel .vorlesenFehlt := by
  decide

/-! ## Das Nottestament -/

open ABGB.TestamentForm in
/-- **Frage:** Ich habe im Spital nach einem Herzinfarkt vor zwei Zeugen ein Nottestament gemacht und
    wurde vor zwei Monaten entlassen. Gilt es noch? Und nach fünf Monaten?
    **Antwort:** Ja, nach zwei Monaten noch: Das Nottestament verliert erst drei Monate nach Wegfall
    der Gefahr seine Gültigkeit (§ 584 Abs 2 ABGB). Nach fünf Monaten gilt es als nicht errichtet. -/
theorem frage_nottestament_zwei_monate :
    nottestamentBesteht (some 2) = true ∧ nottestamentBesteht (some 5) = false := by
  decide

/-! ## Erben und Haften -/

open ABGB.Erbantritt in
/-- **Frage:** Mein Vater hat Schulden von 80 000 Euro und Vermögen von 50 000 Euro. Muss ich bei einer
    bedingten Erbantrittserklärung etwas aus eigener Tasche zahlen? Und bei einer unbedingten?
    **Antwort:** Nein, bedingt haftet der Erbe nur so weit, wie die Verlassenschaft reicht (§ 802
    ABGB). Ja, unbedingt haftet er persönlich auch darüber hinaus (§ 801 ABGB), hier mit 30 000 Euro. -/
theorem frage_bedingt_oder_unbedingt :
    eigenesVermoegen .bedingt 5000000 8000000 = 0 ∧
    eigenesVermoegen .unbedingt 5000000 8000000 = 3000000 := by
  decide

open AussStrG.Verlassenschaftsverfahren in
/-- **Frage:** Mein Vater hinterlässt nur ein Konto mit 4 000 Euro. Muss ein Verlassenschaftsverfahren
    durchgeführt werden?
    **Antwort:** Nein, übersteigen die Aktiven 5 000 Euro nicht, unterbleibt die Abhandlung, wenn
    niemand die Fortsetzung beantragt (§ 153 Abs 1 AußStrG). Mit einem Fortsetzungsantrag wird das
    Verfahren durchgeführt. -/
theorem frage_kleiner_nachlass :
    ausgang { aktiven := 400000 } = .abhandlungUnterbleibt ∧
    ausgang { aktiven := 400000, fortsetzungsantrag := true } = .verfahrenLaeuft := by
  decide

open ABGB.TestamentWiderruf in
/-- **Frage:** Ich habe mein Testament in zwei gleichlautenden Ausfertigungen errichtet und eine davon
    zerrissen. Habe ich es damit widerrufen?
    **Antwort:** Im Zweifel nein (Regelfall des Modells). Von mehreren gleichlautenden Urkunden genügt die Zerstörung
    einer im Zweifel nicht für einen Widerruf (§ 721 Satz 2 ABGB); das Modell nimmt den Regelfall an
    („im Zweifel“ ist kein Parameter) und nimmt an, dass der Verfügende testierfähig ist (§ 718).
    Hat er die einzige Urkunde selbst zerrissen, ist es widerrufen. -/
theorem frage_eine_von_zwei_urkunden :
    widerruft true (.zerstoerung { durchVerfuegenden := true, nurEineVonMehreren := true }) = false ∧
    widerruft true (.zerstoerung { durchVerfuegenden := true }) = true := by
  decide

open ABGB.TestamentWiderruf in
/-- **Frage:** Ich habe ein Testament errichtet und später ein zweites, das ich wieder zerrissen habe.
    Gilt wieder das erste, das schriftlich und unversehrt im Schrank liegt?
    **Antwort:** Ja, im Zweifel lebt die frühere Verfügung wieder auf (§ 723 ABGB), wenn der Widerruf des
    zweiten wirksam war; Annahme des Modells (Verknüpfung mit § 718, nicht im Wortlaut des § 723): Der
    Verfügende war testierfähig. Eine frühere bloß mündliche Verfügung lebt nicht wieder auf, außer sie
    war mündlich notariell (§ 723 Satz 2; nur der erste Teil ist hier bewiesen). -/
theorem frage_zweites_testament_zerrissen :
    widerruft true (.zerstoerung { durchVerfuegenden := true }) = true ∧
    fruehereLebtAuf true false false = true ∧
    fruehereLebtAuf true true false = false := by
  decide

end AustrianLawLean.Fragen.Testament
