import AustrianLawLean.FinStrG.Abstimmung
import AustrianLawLean.FinStrG.Erkenntnis
import AustrianLawLean.FinStrG.Verhandlung

/-!
# Fragen: Finanzstrafrecht, Verhandlung und Erkenntnis

Beispielfragen zu §§ 115 bis 142 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für das Verfahren vor der Finanzstrafbehörde, nicht vor Gericht. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtErkenntnis

open FinStrG

/-- **Frage:** Die Finanzstrafbehörde hat das Verfahren gegen mich am 2. März 2026 eingeleitet, seither höre ich nichts. Kann ich verlangen, dass es eingestellt wird?
    **Antwort:** Ja, seit 3. September 2026 dürfen Sie die Einstellung beantragen, solange das Untersuchungsverfahren nicht abgeschlossen ist (§ 124 Abs 1 Finanzstrafgesetz). Eingestellt wird aber nur, wenn ein Grund dafür vorliegt, etwa weil die Tat nicht erwiesen werden kann oder weil Ihr Verschulden
    geringfügig ist und die Tat höchstens unbedeutende Folgen hatte (§ 25 Abs 1). Dass es lange dauert, genügt allein nicht. Wird der Antrag mit Bescheid abgewiesen, können Sie binnen eines Monats Beschwerde an das Bundesfinanzgericht erheben. Einen neuen Antrag dürfen Sie erst stellen, wenn seit der Rechtskraft der Abweisung wieder sechs Monate vergangen sind. -/
theorem frage_einstellung_beantragen :
    Untersuchungsverfahren.antragErlaubt ⟨2026, 9, 2⟩ ⟨2026, 3, 2⟩ none false = some false ∧ Untersuchungsverfahren.antragErlaubt ⟨2026, 9, 3⟩ ⟨2026, 3, 2⟩ none false = some true ∧ Untersuchungsverfahren.antragErlaubt ⟨2026, 12, 23⟩ ⟨2026, 3, 2⟩ none false = some true ∧ Untersuchungsverfahren.antragErlaubt ⟨2026, 12, 23⟩ ⟨2026, 3, 2⟩ none true = some false ∧
    Untersuchungsverfahren.einstellen .nein .nein Einleitung.musterPruefung = .nein ∧ Untersuchungsverfahren.einstellen .ja .nein Einleitung.musterPruefung = .ja ∧ Untersuchungsverfahren.einstellen .nein .ja Einleitung.musterPruefung = .ja ∧ Untersuchungsverfahren.beschwerdeMoeglich .abweisung false = true := by
  decide +kernel

/-- **Frage:** Ich habe am 7. Jänner 2027 die Vorladung zur Verhandlung vor dem Spruchsenat am 18. Jänner bekommen. Ist das nicht zu kurzfristig?
    **Antwort:** In der Regel ja. Zwischen der Zustellung und der Verhandlung sollen wenigstens zwei Wochen liegen (§ 125 Abs 1 Finanzstrafgesetz); ab 22. Jänner wäre das sicher erfüllt. Ausnahmen sind erlaubt, wenn der Fall sie rechtfertigt. Ersuchen Sie gleich schriftlich um einen späteren Termin und begründen Sie,
    wofür Sie die Zeit brauchen. Kommen Sie trotzdem hin, wenn der Termin nicht verschoben wird: Sonst kann ohne Sie entschieden werden. -/
theorem frage_kurzfristige_verhandlung :
    Verhandlung.vorbereitungszeit AVG.Fristen.kalender2026 ⟨2027, 1, 7⟩ ⟨2027, 1, 18⟩ .nein = .nein ∧ Verhandlung.vorbereitungszeit AVG.Fristen.kalender2026 ⟨2027, 1, 7⟩ ⟨2027, 1, 22⟩ .nein = .ja ∧ Verhandlung.vorbereitungszeit AVG.Fristen.kalender2026 ⟨2027, 1, 7⟩ ⟨2027, 1, 18⟩ .ja = .ja ∧ Verhandlung.abwesenheitsverfahren ⟨2027, 1, 18⟩ Verhandlung.musterAusbleiben = .ja := by
  decide +kernel

/-- **Frage:** Ich bin am Tag der Verhandlung krank. Darf der Spruchsenat ohne mich entscheiden?
    **Antwort:** Nein, wenn Sie die Krankheit rechtzeitig bescheinigen, am besten mit einem ärztlichen Attest, das vor der Entscheidung bei der Behörde ist (§ 126 Finanzstrafgesetz). Eine bloße Behauptung genügt nicht. Ist Ihr Verteidiger ausdrücklich einverstanden, darf auch ohne Sie verhandelt werden. Wurden Sie nicht wirksam
    geladen, darf nicht ohne Sie entschieden werden. Ein späteres Attest macht die Entscheidung nicht rechtswidrig. Kam die Krankheit unvorhergesehen oder konnten Sie die Verhinderung nicht abwenden, können Sie aber binnen eines Monats, nachdem das Hindernis weggefallen ist, bei der Finanzstrafbehörde die Wiedereinsetzung beantragen (§ 167); beim
    Spruchsenat entscheidet der Vorsitzende. Die Fristen für Anmeldung und Beschwerde laufen daneben weiter. -/
theorem frage_krank_am_verhandlungstag :
    let a := Verhandlung.musterAusbleiben
    let v := Verhandlung.abwesenheitsverfahren ⟨2026, 12, 23⟩
    v { a with hindernis := .ja, bescheinigt := true } = .nein ∧ v { a with hindernis := .ja } = .ja ∧ v { a with hindernis := .ja, bescheinigt := true, verteidigerEinverstanden := true } = .ja ∧ v { a with ladungWirksam := false } = .nein := by
  decide +kernel

/-- **Frage:** Sitzen bei meiner Verhandlung Fremde im Saal, und dürfen sie filmen?
    **Antwort:** Vor dem Spruchsenat ist die Verhandlung öffentlich, jeder darf zuhören. Seit 1. September 2025 genügt es nicht mehr, dass Sie den Ausschluss verlangen. Sie können ihn aber beantragen, solange Ihre steuerlichen Verhältnisse oder andere geschützte Umstände besprochen werden müssen (§ 127 Abs 2
    Finanzstrafgesetz). Bei Jugendlichen genügt auch, dass der Ausschluss in ihrem Interesse geboten ist. Verhandelt ein einzelner Beamter, ist die Verhandlung nie öffentlich. Filmen, Fotografieren und Übertragen ist immer verboten. Ist die Verhandlung nicht öffentlich, dürfen Sie zwei Vertrauenspersonen mitnehmen, die mit der Sache
    nichts zu tun haben und nicht als Zeugen oder Sachverständige in Frage kommen. Gibt es mehrere Beschuldigte oder Nebenbeteiligte, ist nicht geklärt, ob jeder zwei mitnehmen darf oder alle zusammen nur zwei. -/
theorem frage_zuschauer :
    let m := Verhandlung.musterOeffentlich
    let n := Verhandlung.nichtOeffentlich ⟨2026, 12, 23⟩
    n true m = .nein ∧ n true { m with verlangen := true } = .nein ∧ n true { m with geheimnis := .ja } = .ja ∧ n true { m with jugendlich := true, jugendinteresse := .ja } = .ja ∧ n false m = .ja ∧ Verhandlung.aufnahme ⟨2026, 12, 23⟩ .fernsehenFilmFoto = some false ∧
    Verhandlung.vertrauenspersonen 1 2 true = .ja ∧ Verhandlung.vertrauenspersonen 1 3 true = .nein ∧ Verhandlung.vertrauenspersonen 1 2 false = .nein ∧ Verhandlung.vertrauenspersonen 2 4 true = .offen := by
  decide +kernel

/-- **Frage:** Der Spruchsenat hat mich am 17. Dezember 2026 mündlich verurteilt. Was muss ich tun, wenn ich das nicht hinnehmen will?
    **Antwort:** Melden Sie die Beschwerde binnen einer Woche bei der Finanzstrafbehörde an, schriftlich oder mündlich zu Protokoll. Wegen der Feiertage endet die Frist hier am Montag, 28. Dezember 2026 (§ 150 Abs 4 Finanzstrafgesetz); geben Sie den Brief spätestens dann auf, zählen die Tage des Postlaufs nicht mit. Danach bekommen Sie das
    Erkenntnis schriftlich; ab der Zustellung haben Sie einen Monat für die begründete Beschwerde. Ohne Anmeldung wird die Beschwerde zurückgewiesen, außer Sie waren in der Verhandlung weder anwesend noch vertreten. Hat Ihnen niemand gesagt, dass Sie anmelden müssen, läuft die Woche trotzdem. Das kann aber ein Grund für die Wiedereinsetzung sein: Beantragen
    Sie sie binnen eines Monats, nachdem das Hindernis weggefallen ist, bei der Finanzstrafbehörde und melden Sie die Beschwerde gleichzeitig an (§ 167 Abs 2 und 3). -/
theorem frage_beschwerde_anmelden :
    let k := AVG.Fristen.kalender2026
    let v : Grundlagen.Datum := ⟨2026, 12, 17⟩
    Erkenntnis.anmeldefristEnde k v = ⟨2026, 12, 28⟩ ∧ Erkenntnis.anmeldungGenuegt k v (some ⟨2026, 12, 28⟩) true true = some true ∧ Erkenntnis.anmeldungGenuegt k v (some ⟨2026, 12, 29⟩) true true = some false ∧ Erkenntnis.anmeldungGenuegt k v none true true = some false ∧ Erkenntnis.anmeldungGenuegt k v none false false = some true := by
  decide +kernel

/-- **Frage:** Im Straferkenntnis steht nichts darüber, bis wann ich Beschwerde erheben kann. Habe ich die Frist versäumt?
    **Antwort:** Nein. Fehlt die Rechtsmittelbelehrung oder die Frist darin, oder steht dort zu Unrecht, dass keine Beschwerde möglich ist, beginnt die Monatsfrist nicht zu laufen (§ 140 Abs 2 Finanzstrafgesetz). Ist eine längere Frist angegeben, gilt die längere. Nennt das Erkenntnis die falsche Behörde, dürfen Sie die Beschwerde
    dort einbringen. Wurde das Erkenntnis mündlich verkündet, müssen Sie die Beschwerde aber binnen einer Woche nach der Verkündung angemeldet haben, außer Sie waren in der Verhandlung weder anwesend noch vertreten (§ 150 Abs 4). Haben Sie die Woche unverschuldet versäumt, etwa weil Ihnen niemand davon gesagt hat, kommt die Wiedereinsetzung in
    Frage; der Antrag ist binnen eines Monats nach Wegfall des Hindernisses zu stellen (§ 167). -/
theorem frage_keine_rechtsmittelbelehrung :
    let e := Erkenntnis.beschwerdefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩
    e .fehlt = none ∧ e .ohneFrist = none ∧ e .zuUnrechtUnzulaessig = none ∧ e (.nenntFrist (.wochen 6)) = some ⟨2026, 12, 28⟩ ∧ e (.nenntFrist (.monate 1)) = some ⟨2026, 12, 16⟩ ∧ Erkenntnis.stelleRichtig .falschAngegebene = true ∧
    Erkenntnis.anmeldungGenuegt AVG.Fristen.kalender2026 ⟨2026, 11, 2⟩ none true true = some false ∧ Erkenntnis.anmeldungGenuegt AVG.Fristen.kalender2026 ⟨2026, 11, 2⟩ none false false = some true := by
  decide +kernel

/-- **Frage:** Kann mich die Finanzstrafbehörde nach der Verurteilung gleich einsperren, obwohl ich Beschwerde erhebe?
    **Antwort:** Nur, wenn das Erkenntnis eine Freiheitsstrafe verhängt und Fluchtgefahr besteht (§ 142 Finanzstrafgesetz), und nur mit einem begründeten Bescheid. Reichen gelindere Mittel wie ein Gelöbnis oder die Abnahme des Reisepasses, ist die Haft nicht erlaubt. Sie muss auf Ihr Verlangen auch unterbleiben, wenn Sie die festgesetzte
    Sicherheit leisten und die vorgesehenen Gelöbnisse ablegen; das gilt nicht, wenn Sie Anstalten zur Flucht treffen oder neue Umstände die Festnahme erfordern (§ 88 Abs 2 und 6). Die Haft endet mit der Rechtskraft und dauert nie länger als die verhängte Strafe; ob sie länger als zwei Monate dauern darf, ist nicht geklärt.
    Die Beschwerde gegen das Erkenntnis schiebt diese Haft nicht auf (§ 151 Abs 2). Sie können aber gegen den Haftbescheid binnen eines Monats eigens Beschwerde erheben (§ 152 Abs 1) und die Enthaftung beantragen, über die unverzüglich zu entscheiden ist (§ 87 Abs 5). Die Strafe selbst wird bei einer rechtzeitigen Beschwerde vorerst nicht vollzogen. -/
theorem frage_haft_trotz_beschwerde :
    let h := Erkenntnis.musterHaftfall
    Erkenntnis.haftZulaessig h = .ja ∧ Erkenntnis.haftZulaessig { h with strafeMonate := none } = .nein ∧ Erkenntnis.haftZulaessig { h with gruende := Untersuchungshaft.ohneGrund } = .nein ∧ Erkenntnis.haftZulaessig { h with gelindereMittel := .ja } = .nein ∧ Erkenntnis.haftZulaessig { h with sicherheit := true } = .nein ∧ Erkenntnis.haftZulaessig { h with sicherheit := true, trotzSicherheit := .ja } = .ja ∧
    Erkenntnis.haftDauertNoch 1 ⟨2026, 12, 9⟩ ⟨2027, 1, 9⟩ none = .nein ∧ Erkenntnis.haftDauertNoch 3 ⟨2026, 12, 9⟩ ⟨2027, 2, 9⟩ none = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.FinanzstrafrechtErkenntnis
