import AustrianLawLean.AussStrG.Vertretung
import AustrianLawLean.AussStrG.Verfahrensfuehrung
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.AussStrG.Revisionsrekurs
import AustrianLawLean.AussStrG.Kostenersatz
import AustrianLawLean.AussStrG.Eheverfahren

/-!
# Fragen: Verfahren außer Streitsachen

Beispielfragen an die Module des AußStrG. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ausserstreit

open AustrianLawLean.AussStrG.Vertretung in
/-- **Frage:** Brauche ich im Außerstreitverfahren einen Anwalt?
    **Antwort:** Vor dem Erstgericht und im Rekurs darfst du selbst auftreten (§ 4 Abs 1 AußStrG). Für den Revisionsrekurs zum Obersten Gerichtshof musst du dich
    vertreten lassen (§ 6 Abs 1 und 2): bei Verfahren, in denen Parteien gegeneinander Anträge stellen können, durch einen Rechtsanwalt; in allen anderen Verfahren
    (etwa Erwachsenenvertretung, Verlassenschaft, Grundbuch) genügt auch ein Notar. Lässt du dich im Rekurs vertreten, dann ebenso nur durch Rechtsanwalt bzw. Notar. Annahme: Die angefochtene Entscheidung erging ab 1. Juli 2018; einzelne Gesetze
    (etwa das Mietrechtsgesetz) regeln die Vertretung anders. Praktisch: Kannst du dir keinen Anwalt leisten, beantrage Verfahrenshilfe innerhalb der Rechtsmittelfrist
    (§ 7 Abs 2 AußStrG). -/
theorem frage_anwalt_ausserstreit :
    selbstHandeln .erste = .besteht ∧ selbstHandeln .rekurs = .besteht ∧
    vertretungspflichtAm ⟨2026, 12, 1⟩ .revisionsrekurs false = some .besteht ∧
    vertreterBefugt6 .rekurs (.sonstiges true) .notar = .ausgeschlossen ∧ vertreterBefugt6 .rekurs .annahme .andere = .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Verfahrensfuehrung in
/-- **Frage:** Das Gericht fordert mich auf, mich zum Antrag zu äußern. Was passiert, wenn ich nicht reagiere?
    **Antwort:** Dann darf das Gericht annehmen, dass du gegen die Angaben der anderen Seite nichts einwendest (§ 17 AußStrG), wenn die Frist abgelaufen ist, die
    Aufforderung wie eine Klage zugestellt wurde und darauf hingewiesen hat. Es muss das nicht. Die Annahme reicht nur für konkrete Behauptungen,
    die nicht widerlegt sind; ob der Antrag auch berechtigt ist, prüft das Gericht trotzdem. Praktisch: Antworte innerhalb der Frist und zu **jedem** Punkt: Wozu du nichts
    sagst, das kann als zugestanden gelten, auch wenn du anderes bestritten hast (OGH RS0114222). Hast du die Frist versäumt, ohne grob fahrlässig zu sein, kann eine
    Wiedereinsetzung in den vorigen Stand helfen (§ 21 AußStrG, § 146 Abs 1 ZPO; nicht, wenn der Nachteil durch ein Rechtsmittel oder einen neuen Antrag abgewendet
    werden kann); im Rekurs kannst du die Äußerung nicht nachholen (OGH RS0120657). -/
theorem frage_nicht_geaeussert :
    einwendungsverzicht musterSaeumnis = .besteht ∧ einwendungsverzicht { musterSaeumnis with heute := 100 } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with wieKlageZugestellt := false } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with bestritten := true } = .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Rekurs AustrianLawLean.AussStrG.Revisionsrekurs AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Wie lange habe ich Zeit, einen Beschluss des Außerstreitgerichts zu bekämpfen?
    **Antwort:** Für den Rekurs vierzehn Tage ab dem Tag, an dem dir die schriftliche Ausfertigung zugestellt wurde (§ 46 Abs 1 AußStrG); auch der Revisionsrekurs hat vierzehn
    Tage (§ 65 Abs 1). Der Zustelltag zählt nicht mit; fällt das Ende auf Samstag, Sonntag, Feiertag oder Karfreitag, gilt der nächste andere Tag (§ 23 AußStrG mit § 126 ZPO).
    Die Sommerpause der Zivilprozessordnung verlängert die Frist nicht. Beispiel: Zustellung am Freitag, 11. Dezember 2026, letzter Tag ist Montag, 28. Dezember 2026.
    Annahme: Es gilt die Grundregel; Sondergesetze (etwa im Mietrecht) bestimmen zum Teil andere Fristen. Praktisch: Notiere den Zustelltag, lies die Rechtsmittelbelehrung
    und gib den Rekurs beim Erstgericht ab; wer die Frist versäumt hat, sollte sofort rechtlichen Rat holen. -/
theorem frage_rekursfrist_ausserstreit :
    rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    revisionsrekursfristEnde65 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide

open AustrianLawLean.AussStrG.Kostenersatz in
/-- **Frage:** Muss ich dem Gegner im Außerstreitverfahren die Kosten ersetzen, wenn ich verliere?
    **Antwort:** Nach der Grundregel hat die andere Seite Anspruch auf ihre notwendigen Kosten, soweit sie gegen dich Erfolg hatte, wenn ihr entgegengesetzte Interessen
    verfolgt habt (§ 78 Abs 2 AußStrG). Aus Billigkeit kann das Gericht davon abweichen, etwa bei schwierigen Sachen. Ohne Gegner mit entgegengesetztem Interesse trägt
    jede Partei ihre Kosten selbst. Viele Verfahren haben eigene Regeln, die vorgehen. Praktisch: Prüfe zuerst, ob dein Verfahren eine Sonderregel hat, und bringe
    gegen ein Kostenverzeichnis der anderen Seite rechtzeitig Einwendungen vor. -/
theorem frage_kosten_ausserstreit :
    ersatz78 ⟨false, true, 100000, some (1, 1), .nein⟩ = .ersatz 100000 ∧ ersatz78 ⟨false, false, 100000, some (1, 1), .nein⟩ = .selbstTragen ∧
    ersatz78 ⟨true, true, 100000, some (1, 1), .nein⟩ = .sondervorschrift ∧ ersatz78 ⟨false, true, 100000, some (1, 1), .ja⟩ = .offen := by
  decide

open AustrianLawLean.AussStrG.Eheverfahren AustrianLawLean.AussStrG.Rekurs AustrianLawLean.Grundlagen.Fristende AustrianLawLean.AVG.Fristen in
/-- **Frage:** Kann ich nach dem Scheidungstermin meinen Antrag auf einvernehmliche Scheidung noch zurückziehen?
    **Antwort:** Ja, bis der Scheidungsbeschluss rechtskräftig ist, auch wenn er schon verkündet oder zugestellt wurde (§ 94 Abs 3 AußStrG); dann wird er wirkungslos. Nicht
    mehr, wenn du nach Vorliegen der schriftlichen Vereinbarung wirksam auf Rechtsmittel und Zurückziehung verzichtet hast (OGH RS0121724). Ein Verzicht, den du erklärt hast,
    bevor die Vereinbarung schriftlich vorlag, ist wirkungslos (§ 95 Abs 2). Ohne Verzicht wird der Beschluss erst rechtskräftig, wenn kein Rekurs mehr möglich ist; die Frist
    dafür ist vierzehn Tage ab Zustellung (§ 46 Abs 1). Beispiel: Zustellung am Freitag, 11. Dezember 2026, letzter Tag der Rekursfrist ist Montag, 28. Dezember 2026; die
    Rechtskraft hängt auch von der Zustellung an den anderen Ehegatten ab. Annahmen: Es gilt österreichisches Verfahrensrecht in der heutigen Fassung. Praktisch: Erkläre die
    Zurücknahme schriftlich oder zu Protokoll beim Erstgericht, bevor die Rechtskraft eintritt, und lies im Protokoll nach, ob du einen Verzicht erklärt hast. -/
theorem frage_scheidung_zurueckziehen :
    zuruecknahme94 (some 120) none 119 = .besteht ∧ zuruecknahme94 (some 120) (some (musterVerzicht true false)) 105 = .ausgeschlossen ∧
    zuruecknahme94 (some 120) (some (musterVerzicht false false)) 105 = .besteht ∧ zuruecknahme94 (some 120) none 121 = .ausgeschlossen ∧
    rekursfristEnde46 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by
  decide

open AustrianLawLean.AussStrG.Eheverfahren in
/-- **Frage:** Brauche ich für die einvernehmliche Scheidung einen Anwalt?
    **Antwort:** Nein, du kannst selbst auftreten. Lässt du dich vertreten, dann nur durch einen Rechtsanwalt, nicht durch einen Notar oder eine andere Person, und nicht durch
    denselben Rechtsanwalt wie dein Ehegatte (§ 93 Abs 1 AußStrG). Bist du nicht anwaltlich vertreten und hast keine Beratung über die gesamten Scheidungsfolgen, weist dich
    das Gericht auf Beratungsangebote hin und gibt Gelegenheit, sie zu nutzen (§ 95 Abs 1). Eltern minderjähriger Kinder müssen sich beraten lassen und das bescheinigen
    (§ 95 Abs 1a). Annahmen: Der Antrag wird heute eingebracht; für den Revisionsrekurs zum Obersten Gerichtshof gilt die Vertretungspflicht des § 6. Praktisch: Lass die
    Vereinbarung zu Unterhalt, Vermögen, Wohnung und Kindern vorher rechtlich prüfen, vor allem wenn ein Ehegatte wirtschaftlich schwächer ist. -/
theorem frage_scheidung_anwalt :
    vertretung93 .scheidungImEinvernehmen .selbst = .besteht ∧ vertretung93 .scheidungImEinvernehmen .rechtsanwalt = .besteht ∧
    vertretung93 .scheidungImEinvernehmen .andererBevollmaechtigter = .ausgeschlossen ∧ doppelvertretung93 none true = .ausgeschlossen ∧
    hinweisPflicht95 ⟨2026, 12, 1⟩ false false = some .besteht ∧ bescheinigungPflicht95 ⟨2026, 12, 1⟩ true = some .besteht := by
  decide

end AustrianLawLean.Fragen.Ausserstreit
