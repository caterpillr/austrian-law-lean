import AustrianLawLean.KtnAGO.Gemeinderat
import AustrianLawLean.StmkGO.Gemeinderat
import AustrianLawLean.TirGO.Gemeinderat
import AustrianLawLean.BgldGO.Gemeinderat
import AustrianLawLean.NOeGO.Gemeinderat
import AustrianLawLean.OoeGO.Gemeinderat
import AustrianLawLean.SbgGO.Gemeinderat

/-!
# Fragen: Gemeinderat in sieben Landes-Gemeindeordnungen (Einberufung, Beschlussfähigkeit, Beschluss)

Beispielfragen an die Module der Gemeindeordnungen Kärnten, Steiermark, Tirol, Burgenland, Niederösterreich, Oberösterreich und
Salzburg. Die Antworten gelten im Modell, mit den dort genannten Lesarten. Eine Antwort, die weder mit „Ja“ noch mit „Nein“
beginnt, ist offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeinderat

/-! ## Kärnten: Einladung und Beschlussfähigkeit -/

/-- **Frage:** In Kärnten wird der Gemeinderat am Montagabend für Dienstagfrüh eingeladen. Ist die Einladung rechtzeitig?
**Antwort:** Nein, zwölf Stunden Vorlauf reichen nicht: die Einladung braucht eine Woche, und nur in dringenden Fällen
genügen 24 Stunden (§ 35 Abs 2 K-AGO). -/
theorem frage_ktn_einladung_montag :
    AustrianLawLean.KtnAGO.Gemeinderat.vorlauf 12 = .nein := by
  decide

/-- **Frage:** In Kärnten hat der Gemeinderat 14 Mitglieder; in der ersten Sitzung sind neun Mitglieder mit dem Bürgermeister
da. Ist er beschlussfähig?
**Antwort:** Nein, in der ersten Sitzung braucht es zwei Drittel von 14, also mindestens zehn Mitglieder (§ 37 Abs 1 K-AGO). In
einer zweiten Sitzung würde die Hälfte reichen (§ 37 Abs 2). -/
theorem frage_ktn_neun_von_vierzehn :
    AustrianLawLean.KtnAGO.Gemeinderat.beschlussfaehig 9 14 true = .nein := by
  decide

/-! ## Steiermark: Aufrundung und Gleichstand -/

/-- **Frage:** Ein steirischer Gemeinderat hat zehn Mitglieder, in der ersten Sitzung sind sechs anwesend. Kann er beschließen?
**Antwort:** Nein, in der ersten Sitzung braucht es zwei Drittel von zehn, das sind 6,67, aufgerundet sieben (§ 56 Abs 1 und 3
StmkGO). In einer neuerlichen Sitzung würde die Hälfte reichen (§ 56 Abs 2). -/
theorem frage_stmk_sechs_von_zehn :
    AustrianLawLean.StmkGO.Gemeinderat.beschlussfaehig 6 10 true = .nein := by
  decide

/-- **Frage:** In der Steiermark stimmen bei zehn Anwesenden fünf für einen Antrag, fünf dagegen. Ist er beschlossen?
**Antwort:** Nein, bei Stimmengleichheit gilt der Antrag als abgelehnt (§ 57 Abs 6 StmkGO). -/
theorem frage_stmk_gleichstand :
    AustrianLawLean.StmkGO.Gemeinderat.beschluss 5 10 = .abgelehnt := by
  decide

/-! ## Tirol: Werktage und die Hälfte -/

/-- **Frage:** In Tirol wurde die Einladung fünf Werktage vor der Sitzung zugestellt. Reicht das?
**Antwort:** Ja, fünf Werktage genügen (§ 34 Abs 2 TirGO). Ob Samstage als Werktage zählen, sagt das Gesetz nicht; hier
wird die Zahl der Werktage als gegeben angenommen. -/
theorem frage_tir_fuenf_werktage :
    AustrianLawLean.TirGO.Gemeinderat.rechtzeitig 5 .offen = .ja := by
  decide

/-- **Frage:** In Tirol sind bei einem Gemeinderat mit 14 Mitgliedern acht anwesend. Ist er beschlussfähig?
**Antwort:** Ja, mehr als die Hälfte der Mitglieder ist anwesend (§ 44 TirGO). -/
theorem frage_tir_acht_von_vierzehn :
    AustrianLawLean.TirGO.Gemeinderat.beschlussfaehig 8 14 = .ja := by
  decide

/-! ## Burgenland: acht Tage und der Vorsitz bei Bescheiden -/

/-- **Frage:** Im Burgenland wird der Gemeinderat sieben Tage vor der Sitzung am 17. März 2027 eingeladen, und ein Mitglied
erscheint nicht. Reicht das?
**Antwort:** Nein, die Einberufung muss spätestens am achten Tag vor der Sitzung zukommen (§ 36 Abs 3 BgldGO). Rechtzeitiges
Erscheinen würde den Mangel beheben (§ 41 Abs 1), das ist hier nicht der Fall. -/
theorem frage_bgld_sieben_tage :
    AustrianLawLean.BgldGO.Gemeinderat.vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 10⟩ false = .nein := by
  decide +kernel

/-- **Frage:** Im Burgenland geht es um einen Bescheid. Fünf von zehn Anwesenden, einschließlich der Bürgermeisterin, stimmen dafür. Ist der Antrag beschlossen?
**Antwort:** Ja, bei Stimmengleichheit in einer Bescheid-Angelegenheit gilt als beschlossen, wofür der Vorsitz gestimmt hat
(§ 42 Abs 1 BgldGO). -/
theorem frage_bgld_bescheid_vorsitz :
    AustrianLawLean.BgldGO.Gemeinderat.beschluss 5 10 .ja true = .angenommen := by
  decide

/-! ## Niederösterreich: fünf Tage, die Verschiebung auf den Werktag -/

/-- **Frage:** In Niederösterreich wird der Gemeinderat vier Tage vor der Sitzung eingeladen; ein Mitglied
erscheint nicht und gibt keine Kenntnis von der Einberufung bekannt. Ist das ihm gegenüber rechtzeitig?
**Antwort:** Nein, die Einberufung muss spätestens am fünften Tag vor der Sitzung zugestellt sein (§ 45 Abs 3 NÖ GO). -/
theorem frage_noe_vier_tage :
    AustrianLawLean.NOeGO.Gemeinderat.vorlauf 4 false = .nein := by
  decide

/-- **Frage:** In Niederösterreich ist die Sitzung am Donnerstag, 22. Oktober 2026, die Einladung wird am Samstag, 17. Oktober 2026
(fünf Tage vorher) zugestellt, ein Mitglied erscheint nicht und gibt keine Kenntnis bekannt. Ist sie rechtzeitig?
**Antwort:** Im Modell nein. Der fünfte Tag vor der Sitzung ist ein Samstag; nach § 45 Abs 3 NÖ GO verlängert sich die Frist auf den
vorhergehenden Werktag, den Freitag, 16. Oktober 2026 (`vorlaufDatum`, Lesart im Befund des Moduls). -/
theorem frage_noe_fuenf_tage_samstag :
    AustrianLawLean.NOeGO.Gemeinderat.vorlaufDatum ⟨2026, 10, 22⟩ ⟨2026, 10, 17⟩ false = .nein := by
  decide +kernel

/-! ## Oberösterreich: die Hälfte und die Dringlichkeit -/

/-- **Frage:** In Oberösterreich wird ein Gemeinderat 23 Stunden vorher eingeladen, und es liegt kein besonders dringender Fall vor.
Ist das rechtzeitig?
**Antwort:** Nein, 24 Stunden sind die Untergrenze und gelten nur in besonders dringenden Fällen (§ 45 Abs 3 OÖ GO). -/
theorem frage_ooe_dreiundzwanzig_stunden :
    AustrianLawLean.OoeGO.Gemeinderat.vorlauf 23 = .nein := by
  decide

/-- **Frage:** In Oberösterreich sind bei einem Gemeinderat mit 100 Mitgliedern genau 50 da. Ist er beschlussfähig?
**Antwort:** Ja, wenigstens die Hälfte der Mitglieder genügt (§ 50 Abs 1 OÖ GO). -/
theorem frage_ooe_fuenfzig_von_hundert :
    AustrianLawLean.OoeGO.Gemeinderat.beschlussfaehig 50 100 true = .ja := by
  decide

/-! ## Salzburg: der Vorsitz gibt den Stichentscheid -/

/-- **Frage:** In Salzburg wird offen abgestimmt. Bei zehn Anwesenden stimmen vier Mitglieder zu, die Bürgermeisterin stimmt
ebenfalls zu. Ist der Antrag angenommen?
**Antwort:** Ja, bei Stimmengleichheit gilt die Meinung des Vorsitzes (§ 35 Abs 1 SbgGO). -/
theorem frage_sbg_vorsitz_stichentscheid :
    AustrianLawLean.SbgGO.Gemeinderat.beschluss 4 10 true = .angenommen := by
  decide

/-- **Frage:** In Salzburg wird die Einberufung der Gemeindevertretung 24 Stunden vor der Sitzung übermittelt. Reicht das?
**Antwort:** Nein, die Einberufung muss spätestens eine Woche vor dem Sitzungstermin übermittelt sein (§ 30 Abs 3 SbgGO);
auch im Einvernehmen mit der Gemeindevorstehung kann die Frist nur auf drei Tage herabgesetzt werden (§ 30 Abs 4). -/
theorem frage_sbg_ein_tag :
    AustrianLawLean.SbgGO.Gemeinderat.vorlauf 24 = .nein := by
  decide

end AustrianLawLean.Fragen.Gemeinderat
