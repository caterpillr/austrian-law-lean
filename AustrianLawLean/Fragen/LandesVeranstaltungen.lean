import AustrianLawLean.NOeVAG.Anzeige
import AustrianLawLean.StmkVAG.Anzeige
import AustrianLawLean.KtnVAG.Anzeige
import AustrianLawLean.KtnVAG.Geltung
import AustrianLawLean.KtnVAG.Verfahren
import AustrianLawLean.NOeVAG.Geltung
import AustrianLawLean.NOeVAG.Verfahren
import AustrianLawLean.StmkVAG.Geltung
import AustrianLawLean.StmkVAG.Verfahren

/-!
# Fragen: Landes-Veranstaltungsgesetze (Niederösterreich, Steiermark, Kärnten)

Beispielfragen an die Module `Anzeige`, `Geltung` und `Verfahren` in `NOeVAG`, `StmkVAG` und `KtnVAG`. Die Antworten gelten im Modell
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
    **Antwort:** Sechs Wochen ab Einlangen des Antrages (§ 15 Abs 4 lit c Kärntner Veranstaltungsgesetz). Die Frist beginnt erst mit
    einem vollständigen und mängelfreien Antrag, und die Behörde darf sie einmal angemessen verlängern (§ 16 Abs 4). Versagt sie in dieser
    Zeit nicht und teilt keine Verlängerung mit, gilt die Bewilligung grundsätzlich als erteilt (§ 15 Abs 7). -/
theorem frage_ktn_versagung_sechs_wochen :
    KtnVAG.Anzeige.versagungsfrist .abc = KtnVAG.Anzeige.Frist.wochen 6 := by
  decide

/-! ## Geltung, Verbote, Verfahren -/

/-- **Frage:** Darf ich in Kärnten am Heiligen Abend 2027 eine öffentliche Tanzveranstaltung durchführen?
    **Antwort:** Nein. Das Kärntner Veranstaltungsgesetz verbietet Veranstaltungen am 24. Dezember (§ 8 Abs 3). Angenommen ist, dass Ihre
    Veranstaltung nicht vom Gesetz ausgenommen ist. -/
theorem frage_ktn_heiligabend :
    KtnVAG.Geltung.verbot ⟨⟨2027, 12, 24⟩, 1200, .nein, .nein⟩ = some .verbotenHeiligabend := by
  decide +kernel

/-- **Frage:** Ich lade in Niederösterreich nur persönlich und namentlich Eingeladene ein und lasse niemand sonst ein. Ist meine Feier
eine öffentliche Veranstaltung?
    **Antwort:** In der Regel nein, wenn zwischen Ihnen und den Gästen und unter den Gästen ein persönliches Band besteht. Das hat ein
    Verwaltungsgericht so entschieden, kein Höchstgericht (LVwG-AV-1260/001-2022). Ohne ein solches Band ist die Antwort offen. Wird
    jemand nur zum Mitfeiern Mitglied Ihres Vereins, ist die Veranstaltung öffentlich (§ 1 Abs 2 NÖ Veranstaltungsgesetz). -/
theorem frage_noe_private_feier :
    NOeVAG.Geltung.oeffentlich ⟨false, true, .ja, false⟩ ⟨2027, 6, 1⟩ = some .nein ∧
      NOeVAG.Geltung.oeffentlich ⟨false, true, .nein, false⟩ ⟨2027, 6, 1⟩ = some .offen ∧
      NOeVAG.Geltung.oeffentlich ⟨false, true, .ja, true⟩ ⟨2027, 6, 1⟩ = some .ja := by
  decide

/-- **Frage:** In Niederösterreich: Darf meine zehnjährige Tochter, die ich als Erziehungsberechtigter begleite, einen Film
mit Altersfreigabe 14 sehen?
    **Antwort:** Nein. Mit Begleitung dürfen Kinder Filme sehen, deren Altersfreigabe um höchstens drei Jahre höher ist (§ 13 Abs 4 NÖ
    Veranstaltungsgesetz). Die Freigabe 14 liegt vier Jahre über ihrem Alter. Angenommen ist, dass sie ein Kind im Sinn dieser Bestimmung ist. -/
theorem frage_noe_film_begleitung :
    NOeVAG.Geltung.filmbesuch ⟨⟨2017, 1, 1⟩, some 14, true, .ja, ⟨2027, 6, 1⟩⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Mein Gartenfest in der Steiermark soll ein Maibaum-Aufstellen mit 200 Gästen am 1. Mai 2027 sein, das ich nach
seiner Art als Volksbrauch betrachte. Eine Gefährdung ist nicht zu erwarten. Gilt das Veranstaltungsgesetz?
    **Antwort:** Nein. Seit 27. Februar 2026 sind Kleinveranstaltungen ausgenommen, die nach ihrer Art im Volksbrauchtum begründet sind
    (§ 1 Abs 2 Z 16 Stmk. Veranstaltungsgesetz). Angenommen ist, dass Ihr Fest wirklich darin begründet ist. Außerdem höchstens 300 Gäste,
    höchstens drei Tage und zwischen 8 und 23 Uhr. -/
theorem frage_stmk_maibaum :
    StmkVAG.Geltung.ausnahme (.brauchtumKlein .ja ⟨200, 200, 10, 22, 1, .nein⟩ false) ⟨2027, 5, 1⟩ = some .ja := by
  decide

/-- **Frage:** Ich habe meine Anzeige in der Steiermark verspätet, aber noch vor Beginn eingebracht, und die Behörde hat sie nicht
zurückgewiesen. Habe ich die Veranstaltung damit „ohne vorherige Anzeige“ durchgeführt?
    **Antwort:** Nein. Erst die Zurückweisung beseitigt die Anzeige (VwGH 13. 8. 2024, Ra 2022/02/0217). -/
theorem frage_stmk_verspaetet :
    StmkVAG.Verfahren.ohneAnzeige .anhaengig true ⟨2027, 1, 1⟩ = some false := by
  decide

/-- **Frage:** Ich habe in der Steiermark die Bewilligung einer mobilen Veranstaltung am 1. März 2027 mängelfrei beantragt. Bis
zum 2. Juni ist kein Bescheid gekommen. Ist die Bewilligung erteilt?
    **Antwort:** Ja. Die Behörde hat drei Monate Zeit, und diese endeten am 1. Juni (§ 11 Abs 1 Stmk. Veranstaltungsgesetz). Angenommen
    ist, dass Ihr Antrag rechtzeitig war, keine Verlängerung mitgeteilt wurde und eine Zustellung im Inland möglich ist. -/
theorem frage_stmk_fiktion :
    StmkVAG.Verfahren.bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, none, true⟩ ⟨2027, 6, 2⟩ = some .ja ∧
      StmkVAG.Verfahren.bewilligungsfiktion ⟨⟨2027, 3, 1⟩, none, false, none, true⟩ ⟨2027, 6, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ich schenke bei meinem Fest in der Steiermark nur Glühwein aus und biete zwei kalte, besonders gekennzeichnete
alkoholfreie Sorten an. Erfüllt das die Preisregel?
    **Antwort:** Das ist offen. § 3 Abs 2 Stmk. Veranstaltungsgesetz vergleicht mit dem billigsten kalten alkoholischen Getränk, und Sie
    schenken keines aus. Was dann gilt, sagt das Gesetz nicht. -/
theorem frage_stmk_gluehwein :
    StmkVAG.Geltung.preisregel [⟨true, false, 400, 200, false⟩, ⟨false, true, 200, 250, true⟩, ⟨false, true, 300, 500, true⟩]
      ⟨2027, 1, 1⟩ = some .offen := by
  decide

/-- **Frage:** Ich habe in Kärnten eine Veranstaltung der Gruppe lit. i oder j beantragt, vollständig und mängelfrei eingelangt am
1. März 2027. Bis 12. März hat die Behörde weder versagt noch eine Verlängerung mitgeteilt. Gilt die Bewilligung als erteilt?
    **Antwort:** Ja. Die zehn Tage, in denen die Behörde versagen kann, sind am 11. März abgelaufen (§ 15 Abs 4 lit a und Abs 7
    Kärntner Veranstaltungsgesetz). Angenommen ist, dass Ihr Antrag rechtzeitig war, keine weiteren Unterlagen verlangt wurden und Sie die
    Zustellung nicht vereitelt haben. -/
theorem frage_ktn_fiktion :
    KtnVAG.Verfahren.genehmigungsfiktion .veranstaltungIJ ⟨2027, 3, 1⟩ none none .ja false ⟨2027, 3, 12⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVeranstaltungen
