import AustrianLawLean.NOeVAG.Anzeige
import AustrianLawLean.StmkVAG.Anzeige
import AustrianLawLean.KtnVAG.Anzeige

/-!
# Fragen: Landes-Veranstaltungsgesetze (Niederösterreich, Steiermark, Kärnten)

Beispielfragen an `NOeVAG.Anzeige`, `StmkVAG.Anzeige` und `KtnVAG.Anzeige`. Die Antworten gelten im Modell
(siehe Dateikopf der Module: Lesarten für „oder“-Bedingungen, Wochen mit sieben Tagen, Monate mit ihrer kürzesten
Länge). Alle drei Gesetze gelten nur für öffentliche Veranstaltungen und nehmen manche Arten aus; die Fragen setzen eine
öffentliche Veranstaltung ohne Ausnahme voraus. Eine Geburtstagsfeier mit geladenen Gästen ist nicht gemeint.
Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVeranstaltungen

/-! ## Veranstaltungsgesetze der Länder -/

/-- **Frage:** Ich organisiere in Niederösterreich ein öffentliches Konzert mit 3 500 gleichzeitigen Besuchern, das nur in
einer Gemeinde stattfindet (sonst ohne Besonderheiten). Muss ich bei der Gemeinde anmelden?
    **Antwort:** Nein: Über 3 000 gleichzeitige Besucher ist die Bezirksverwaltungsbehörde zuständig (§ 4 Abs 1
    Z 2 lit b NÖ Veranstaltungsgesetz). Bei 3 000 Besuchern genau bliebe es bei der Gemeinde. -/
theorem frage_noe_konzert_nicht_gemeinde :
    NOeVAG.Anzeige.zustaendigkeit { NOeVAG.Anzeige.beispielBasis with besucherGleichzeitig := 3500 } =
      NOeVAG.Anzeige.Stelle.bezirksverwaltungsbehoerde := by
  decide

/-- **Frage:** Ich reiche in Niederösterreich meine Anmeldung bei der Gemeinde 21 Tage vor dem öffentlichen Fest ein. Ist das
rechtzeitig?
    **Antwort:** Nein: Bei der Gemeinde muss die Anmeldung spätestens vier Wochen vor Beginn eingehen (§ 4 Abs 2).
    Mit der Lesart, dass eine Woche sieben Tage sind, sind das 28 Tage; 21 Tage reichen nicht. -/
theorem frage_noe_anmeldung_zu_spaet :
    NOeVAG.Anzeige.anmeldungRechtzeitig .gemeinde 21 = false := by
  decide

/-- **Frage:** Mein öffentliches Fest in Niederösterreich beginnt am Samstag, 12. Juni 2027, und ist bei der Gemeinde anzumelden.
Die Anmeldung langt am Samstag, 15. Mai 2027, ein. Ist sie rechtzeitig?
    **Antwort:** Offen. 28 Tage vor Beginn ist Samstag, der 15. Mai. § 4 Abs 2 NÖ Veranstaltungsgesetz sagt nicht, ob eine so
    zurückgerechnete Frist wegen des freien Tages schon am Freitag, dem 14. Mai, endet (§ 33 Abs 2 AVG spiegelbildlich).
    Annahme: Eine Woche sind sieben Tage, maßgeblich ist der Tag des Einlangens (Postlauf nicht modelliert). Am 14. Mai wäre
    sie sicher rechtzeitig, am 16. Mai verspätet. -/
theorem frage_noe_anmeldung_samstag :
    NOeVAG.Anzeige.anmeldungRechtzeitigAm .gemeinde ⟨2027, 6, 12⟩ ⟨2027, 5, 15⟩ = .offen := by
  decide +kernel

/-- **Frage:** Mein öffentliches Kinderfest in der Steiermark hat höchstens 250 Gäste, auch gleichzeitig, dauert einen Tag
und läuft von 10 bis 20 Uhr; eine Gefährdung im Sinn des § 4 Abs 2 Z 1 ist nicht zu erwarten, ein
Gastgewerbebetrieb ist es nicht. Genügt eine Meldung?
    **Antwort:** Ja: Das ist eine Kleinveranstaltung (§ 2 Z 9 Stmk. Veranstaltungsgesetz). Die Meldung ist
    spätestens zwei Wochen vor Beginn zu erstatten (§ 7 Abs 2). Annahme: Es ist keine
    Gefährdung zu erwarten (lit a), wie die Frage es sagt. Das beurteilt die Behörde; bleibt es offen, ist auch die
    Verfahrensart offen. -/
theorem frage_stmk_kinderfest_melden :
    StmkVAG.Anzeige.verfahren ⟨250, 250, 10, 20, 1, .nein⟩ = StmkVAG.Anzeige.Verfahren.melden := by
  decide

/-- **Frage:** Bei meinem öffentlichen Sommerfest in der Steiermark kommen insgesamt 250 Gäste, aber 350 können gleichzeitig
dort sein (sonst wie beim Kinderfest). Genügt wieder eine Meldung?
    **Antwort:** Offen: Der Wortlaut des § 2 Z 9 („nicht mehr als 300 Personen erwartet werden oder … gleichzeitig …“)
    lässt zwei Lesarten zu. Nach der strengeren Lesart des Modells (beide Zahlen höchstens 300) ist das keine
    Kleinveranstaltung, sondern eine Anzeige spätestens sechs Wochen vor Beginn (§ 8 Abs 2); genügt die Gesamtzahl
    allein, wäre es eine Meldung zwei Wochen vorher. Für die Meldung spricht das amtliche Formular zur Kleinveranstaltung, das
    nur auf die erwartete Zahl abstellt; gerichtlich geklärt ist die Frage nicht (siehe Dateikopf von
    StmkVAG/Anzeige.lean). Der Satz zeigt das Ergebnis in der Lesart des Modells und dass die andere Lesart den Fall als
    klein einstuft. Im Zweifel vorher bei der Behörde fragen. -/
theorem frage_stmk_fest_anzeigen :
    StmkVAG.Anzeige.verfahren ⟨250, 350, 10, 20, 1, .nein⟩ = StmkVAG.Anzeige.Verfahren.anzeigen ∧
      StmkVAG.Anzeige.kleinTatsachenEineZahl ⟨250, 350, 10, 20, 1, .nein⟩ := by
  decide

/-- **Frage:** Ich will in Kärnten eine Veranstaltung der Gruppe lit. d bis h (etwa Peep-Show-Vorführungen oder
Tierschauen) durchführen. Reicht der Antrag drei Wochen vor Beginn?
    **Antwort:** Nein: Der Antrag muss spätestens einen Monat vor dem geplanten Beginn einlangen (§ 15 Abs 1
    lit b). Ein Monat hat mindestens 28 Tage, 21 Tage sind also sicher zu spät. Die Behörde darf den verspäteten Antrag
    dann ohne weitere Prüfung zurückweisen oder ihn trotzdem behandeln (§ 15 Abs 1 letzter Satz, nicht modelliert). -/
theorem frage_ktn_antrag_zu_spaet :
    KtnVAG.Anzeige.antragSicherVerspaetet .defgh 21 = true := by
  decide

/-- **Frage:** Wie viel Zeit hat die Kärntner Behörde bei einer Veranstaltung der Gruppe lit. a bis c, einen Antrag
mit Bescheid zu versagen?
    **Antwort:** Sechs Wochen: Sind die Voraussetzungen zur Versagung gegeben, hat die Behörde innerhalb von sechs
    Wochen ab Einlangen des Antrages mit Bescheid zu versagen (§ 15 Abs 4 lit c Kärntner Veranstaltungsgesetz). Die
    Frist beginnt erst mit dem Einlangen eines vollständigen und mängelfreien Antrags, und die Behörde darf sie einmal
    angemessen verlängern (§ 16 Abs 4, nicht modelliert). Versagt die Behörde in dieser Zeit nicht und teilt sie auch keine
    Verlängerung mit, gilt die Bewilligung grundsätzlich als erteilt (§ 15 Abs 7, nicht modelliert). -/
theorem frage_ktn_versagung_sechs_wochen :
    KtnVAG.Anzeige.versagungsfrist .abc = KtnVAG.Anzeige.Frist.wochen 6 := by
  decide

end AustrianLawLean.Fragen.LandesVeranstaltungen
