import AustrianLawLean.NOeGO.Sitzung
import AustrianLawLean.TirGO.Sitzung
import AustrianLawLean.OoeGO.Sitzung
import AustrianLawLean.StmkGO.Sitzung
import AustrianLawLean.BgldGO.Sitzung
import AustrianLawLean.KtnAGO.Sitzung
import AustrianLawLean.SbgGO.Sitzung

/-!
# Fragen: Sitzungen des Gemeinderates in sieben Gemeindeordnungen (Verlangen, Tagesordnung, Befangenheit)

Beispielfragen an die Sitzungsmodule. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für die genannten
Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeSitzung

/-- **Frage:** Ein Drittel des niederösterreichischen Gemeinderates verlangt am 1. März 2027 eine Sitzung. Der Bürgermeister setzt sie für den 23. März an. Ist das rechtzeitig?
**Antwort:** Nein, die Sitzung ist spätestens innerhalb von drei Wochen ab dem Einlangen abzuhalten (§ 45 Abs 2 NÖ GdO 1973); der 22. März wäre der letzte Tag. -/
theorem frage_noe_sitzung_nach_verlangen :
    AustrianLawLean.NOeGO.Sitzung.sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by decide +kernel

/-- **Frage:** In Niederösterreich hat ein befangenes Mitglied mitgestimmt: 17 von 19 sind anwesend, 15 stimmen dafür. Ist der Beschluss wegen der Befangenheit aufzuheben?
**Antwort:** Nein, auch ohne diese Stimme wären die Beschlussfähigkeit und die Mehrheit erreicht (§ 52 lit c NÖ GdO 1973). -/
theorem frage_noe_beschluss_trotz_befangenem :
    AustrianLawLean.NOeGO.Sitzung.aufzuhebenWegenBefangenheit false false 17 19 15 true ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Im Tiroler Gemeindevorstand mit vier Mitgliedern sind zwei befangen. Geht die Entscheidung auf den Gemeinderat über?
**Antwort:** Ja, nach dem Verwaltungsgerichtshof (Ra 2014/06/0024) ist der Vorstand dann nicht beschlussfähig; der Wortlaut des § 29 Abs 7 TGO spricht von der Mehrheit. -/
theorem frage_tirol_vorstand_haelfte :
    AustrianLawLean.TirGO.Sitzung.vorstandUnfaehig 2 4 ⟨2027, 3, 16⟩ = some .ja := by decide +kernel

/-- **Frage:** Der Bruder einer Tiroler Gemeinderätin ist von einer Verordnung besonders betroffen. Ist sie bei der Verordnung befangen?
**Antwort:** Nein, bei der Beratung und Beschlussfassung über Verordnungen gilt die Befangenheit nicht (§ 29 Abs 1 TGO). -/
theorem frage_tirol_verordnung_bruder :
    AustrianLawLean.TirGO.Sitzung.befangen { AustrianLawLean.TirGO.Sitzung.beispielBruder with gegenstand := .verordnung } ⟨2027, 3, 16⟩ = some .nein := by decide

/-- **Frage:** In einem oberösterreichischen Gemeinderat unterschreiben 15 von 24 Antragsberechtigten einen Misstrauensantrag. Ist er gültig?
**Antwort:** Nein, es braucht wenigstens zwei Drittel der Antragsberechtigten, also 16 (§ 31 Abs 2 OÖ GemO 1990). -/
theorem frage_ooe_misstrauen_fuenfzehn :
    AustrianLawLean.OoeGO.Sitzung.antragGueltig true true false 15 24 ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Kann ein einzelnes Mitglied in Oberösterreich einen Punkt auf die Tagesordnung bringen, wenn es das zwei Wochen vor der Sitzung schriftlich verlangt?
**Antwort:** Ja, bei einem Gegenstand in der Zuständigkeit des Gemeinderates (§ 46 Abs 2 OÖ GemO 1990). -/
theorem frage_ooe_tagesordnung_ein_mitglied :
    AustrianLawLean.OoeGO.Sitzung.aufzunehmen true true ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = some .ja := by decide +kernel

/-- **Frage:** Ein steirischer Gemeinderat entscheidet über die frühere Lebensgefährtin eines Mitglieds. Gehört sie noch zu dessen Angehörigen?
**Antwort:** Offen, die Gemeindeordnung nennt nur die Ehe und die eingetragene Partnerschaft als nach dem Ende fortwirkend (§ 58 Abs 2b und 2c); § 36a Abs 3 AVG wäre anders. -/
theorem frage_stmk_ex_lebensgefaehrtin :
    AustrianLawLean.StmkGO.Sitzung.angehoerig .lebensgemeinschaft false = .offen := by decide

/-- **Frage:** Gilt die Befangenheit in der Steiermark auch, wenn der Gemeinderat eine Wahl durchführt und der Schwager kandidiert?
**Antwort:** Nein, bei Wahlen gelten die Befangenheitsregeln nicht (§ 58 Abs 4 Z 2 Stmk GemO). -/
theorem frage_stmk_wahl_schwager :
    AustrianLawLean.StmkGO.Sitzung.befangen { AustrianLawLean.StmkGO.Sitzung.beispielSchwager with anlass := .wahl } ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Im burgenländischen Gemeinderat wollen 20 von 21 Anwesenden einen Punkt behandeln, der nicht auf der Tagesordnung steht. Geht das?
**Antwort:** Nein, das muss der Gemeinderat einstimmig beschließen (§ 38 Abs 2 Bgld GemO 2003). -/
theorem frage_bgld_neuer_punkt :
    AustrianLawLean.BgldGO.Sitzung.behandelbar false 20 21 ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf eine burgenländische Gemeinderatspartei einen Tagesordnungspunkt verlangen, wenn alle ihre Mitglieder schriftlich zustimmen und sie in dieser Sitzung noch keinen verlangt hat?
**Antwort:** Ja, für einen Gegenstand im Wirkungsbereich des Gemeinderates (§ 38 Abs 4 Bgld GemO 2003). -/
theorem frage_bgld_partei_tagesordnung :
    AustrianLawLean.BgldGO.Sitzung.aufzunehmen (.partei true 0) true true ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Alle 23 anwesenden Kärntner Gemeinderatsmitglieder halten einen Antrag mit Kosten für dringlich. Wird er sofort behandelt?
**Antwort:** Nein, ein Antrag mit finanzieller Belastung geht ohne Abstimmung über die Dringlichkeit zur Vorberatung (§ 42 Abs 4 K-AGO). -/
theorem frage_ktn_finanzantrag :
    AustrianLawLean.KtnAGO.Sitzung.dringlichkeit .finanzielleBelastung true 23 23 ⟨2027, 3, 16⟩ = some .zurVorberatung := by decide

/-- **Frage:** Genügt in Kärnten das Verlangen eines einzigen Mitglieds des Gemeindevorstandes mit Vorschlag der Tagesordnung für eine Sitzung?
**Antwort:** Ja (§ 35 Abs 1 K-AGO). -/
theorem frage_ktn_vorstandsmitglied :
    AustrianLawLean.KtnAGO.Sitzung.verlangenGueltig true true 1 23 ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Ein Mitglied der Salzburger Gemeindevertretung bringt einen dringlichen Antrag mit Kosten über den Voranschlag hinaus ohne Deckungsvorschlag ein. Wird darüber abgestimmt?
**Antwort:** Nein, der Antrag muss zugleich Vorschläge zur Deckung enthalten (§ 30 Abs 7 Sbg GdO 2019). -/
theorem frage_sbg_deckungsvorschlag :
    AustrianLawLean.SbgGO.Sitzung.dringlichAbzustimmen ⟨.sonstiger, true, true, true, false⟩ ⟨2027, 3, 16⟩ = some false := by decide

/-- **Frage:** Eine Fraktion der Salzburger Gemeindevertretung verlangt in ihrer rechtzeitigen Stellungnahme zur Tagesordnung
einen weiteren Punkt, hat aber nur ein Mitglied von 25. Ist die Tagesordnung zu ergänzen?
**Antwort:** Ja, der Stellungnahme ist zu entsprechen (§ 30 Abs 5 Sbg GdO 2019). -/
theorem frage_sbg_fraktion_ergaenzung :
    AustrianLawLean.SbgGO.Sitzung.aufzunehmen true true 1 25 ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.GemeindeSitzung
