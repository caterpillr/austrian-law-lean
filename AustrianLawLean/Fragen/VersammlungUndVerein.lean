import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.VersG.Untersagung
import AustrianLawLean.VersG.Ordnung
import AustrianLawLean.VerG.Gruendung
import AustrianLawLean.VerG.Mitgliedschaft
import AustrianLawLean.StGG.Art12
import AustrianLawLean.Faelle.KundgebungOhneAnmeldung

/-!
# Fragen: Versammlungen und Vereine

Beispielfragen an die Module von AP 194 (Lauf B): `VersG/Untersagung.lean`, `VersG/Ordnung.lean`, `VerG/Gruendung.lean`,
`VerG/Mitgliedschaft.lean`, `StGG/Art12.lean` und Fall 7.16 (`Faelle/KundgebungOhneAnmeldung.lean`). Die Antworten gelten im
Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.VersammlungUndVerein

open Grundlagen.Wertung VersG.Anzeige VersG.Untersagung VersG.Ordnung VerG.Gruendung StGG.Art12
open Faelle.KundgebungOhneAnmeldung (kundgebung offenerZugang anzeigeVor)
open VersG.Begriff (einordnen Einordnung)

/-! ## Demonstration: anmelden und untersagen -/

/-- **Frage:** Ich will mit anderen auf dem Hauptplatz demonstrieren. Muss ich die Demonstration anmelden, und wie früh?
    **Antwort:** Ja, wenn jeder teilnehmen kann: Eine allgemein zugängliche Versammlung ist der Behörde schriftlich mit Zweck,
    Ort und Zeit anzuzeigen, und die Anzeige muss spätestens 48 Stunden vor dem Beginn bei der Behörde einlangen (§ 2 Abs 1 VersG,
    im Modell auf die Minute: 48 Stunden genügen, 47 nicht; bei beabsichtigter Teilnahme von Vertretern ausländischer
    Staaten oder internationaler Organisationen eine Woche). Nur die Veranstalterin ist wegen der fehlenden Anzeige strafbar (bis
    720 Euro, § 19), nicht die Teilnehmer (VwGH Ro 2024/01/0001). Offen bleibt, ob die Anzeige bei einer Spontanversammlung nötig ist, wenn die
    fristgerechte Anzeige unmöglich wäre, ohne den Zweck zu gefährden: Das Modell weist die Veranstalterin dann weder als strafbar noch
    als straflos aus (keine Entscheidung gefunden). -/
theorem frage_demonstration_anmelden :
    einordnen {} kundgebung offenerZugang = .allgemeinZugaenglicheVersammlung ∧
    pflicht .allgemeinZugaenglicheVersammlung {} = .anzeigepflichtig ∧
    rechtzeitig false (anzeigeVor 48) = true ∧ rechtzeitig false (anzeigeVor 47) = false ∧
    anzeigeFolge .anzeigepflichtig none false {} .veranstalter = .strafbarNachParagraph19 ∧
    anzeigeFolge .anzeigepflichtig none false {} .teilnehmer = .nichtStrafbarWegenAnzeige ∧
    anzeigeFolge .anzeigepflichtig none false { fristgerechteAnzeigeUnmoeglich := true } .veranstalter =
      .offenSpontanversammlung := by
  decide

/-- **Frage:** Darf die Behörde meine Demonstration untersagen oder auflösen, weil ich sie zu spät angemeldet habe oder weil sie den Verkehr stört?
    **Antwort:** Nein, die verspätete Anmeldung allein trägt weder die Untersagung noch die Auflösung: § 6 Abs 1 VersG verlangt, dass der Zweck den
    Strafgesetzen zuwiderläuft oder die Abhaltung die öffentliche Sicherheit oder das öffentliche Wohl gefährdet, und eine versäumte Anzeige trägt die
    Maßnahme nach VfGH B2229/94 erst, wenn ohne sie ein Schutzgut des Art 11 Abs 2 EMRK gefährdet wäre. Eine Verkehrsstörung ist nicht schon als solche
    eine Gefährdung der öffentlichen Sicherheit oder des öffentlichen Wohls, kann es aber nach einer Interessenabwägung im Einzelfall sein (VfGH B158/73,
    Rechtssatz `JFR_19731207_73B00158_01`); das ist eine Wertung und bleibt im Modell offen, solange sie nicht feststeht. Steht ein Grund fest, ist die
    Untersagung nach dem Wortlaut geboten; nach der Rechtsprechung aber nur, wenn sie zwingend notwendig ist, immer nur als letztes Mittel
    (VfGH E1446/2025 ua, ebenso E118/2025). Ob eine Gefährdung vorliegt und ob die Untersagung notwendig ist, sind Wertungen: Sind sie offen, ist es auch das Ergebnis. Der
    Wortlaut des § 6 Abs 1 und die Rechtsprechung unterscheiden sich (siehe die Spannung in `VersG.Untersagung`). -/
theorem frage_demonstration_untersagen :
    untersagung { zweckStrafgesetzwidrig := .nein, gefaehrdung := .nein, politischeTaetigkeitDrittstaat := .nein } = .keinGrund ∧
    massnahmeNachRechtsprechung ⟨true, false, false, false⟩ = false ∧
    untersagung { gefaehrdung := .ja } = .geboten ∧
    untersagungNachWortlaut { gefaehrdung := .ja } = .ja ∧
    untersagungNachRechtsprechung { gefaehrdung := .ja } .nein = .nein ∧
    untersagungNachRechtsprechung { gefaehrdung := .ja } .ja = .ja ∧
    untersagungNachRechtsprechung { gefaehrdung := .ja } .offen = .offen ∧
    untersagung {} = .offen := by
  decide

/-! ## Vor dem Parlament -/

/-- **Frage:** Darf ich vor dem Parlament demonstrieren, 250 m vom Gebäude entfernt, während der Nationalrat tagt?
    **Antwort:** Nein: Während Nationalrat, Bundesrat, Bundesversammlung oder ein Landtag versammelt ist, darf im Umkreis von 300 m
    keine Versammlung unter freiem Himmel stattfinden (§ 7 VersG); die Zone ist von der Außengrenze des Gebäudes zu messen
    (VfGH B1495/94), und das Verbot gilt für den gesamten Tätigkeitszeitraum, auch für die Mittagspause (VfGH E102/2025). Es gilt
    unabhängig von einer Anzeige, und die Behörde hat die Versammlung ohne weitere Gründe aufzulösen. Auf 301 m, in einem Saal oder außerhalb des
    Tätigkeitszeitraums gilt das Verbot nicht. Genau 300 m rechnet das Modell noch in die Zone (Lesart des Wortlauts „im Umkreis von 300 m“). -/
theorem frage_bannmeile :
    let nationalrat : Tagung := { beginn := 9 * 60, ende := 20 * 60, pausen := [(12 * 60, 13 * 60)] }
    verbotNachParagraph7 true 250 nationalrat (11 * 60) = .ja ∧
    verbotNachParagraph7 true 250 nationalrat (12 * 60 + 30) = .ja ∧
    verbotNachParagraph7 true 301 nationalrat (11 * 60) = .nein ∧
    verbotNachParagraph7 false 250 nationalrat (11 * 60) = .nein ∧
    verbotNachParagraph7 true 250 nationalrat (21 * 60) = .nein ∧
    aufloesbar (verbotNachParagraph7 true 250 nationalrat (11 * 60))
      { anzeigeMangel := false, schutzgutGefaehrdet := .nein, gesetzwidrigeVorgaenge := .nein,
        bedrohenderCharakter := .nein } = .ja := by
  decide

/-! ## Verein: Ausschluss -/

/-- **Frage:** Darf mich ein Verein ausschließen?
    **Antwort:** Offen, es hängt an einem wichtigen Grund: Ein Vereinsausschluss ist die weitestgehende Vertragsstrafe und darf nur aus wichtigen Gründen erfolgen
    (OGH RS0080399). Fehlt ein wichtiger Grund, ist der Ausschluss unwirksam. Ist ein Ausschluss in den Statuten vorgesehen, aber sind die Gründe nicht angeführt, steht er
    nicht im Belieben der Vereinsorgane, sondern ist nach § 1210 ABGB zu beurteilen und darf nicht mit weit zurückliegenden oder erst nachher eingetretenen
    Tatsachen gerechtfertigt werden (RS0022285). Ob ein wichtiger Grund vorliegt, ist eine Wertung (strenger bei einem Verein mit Monopolcharakter, RS0080399;
    Zweck und Zusammensetzung des Vereins sind zu beachten, RS0080402); solange sie offen ist, ist es auch das Ergebnis. Ob ein Ausschluss, den die Statuten gar nicht
    vorsehen, zulässig ist, sagt das Modell nicht (keine Entscheidung gelesen). Den Rechtsweg eröffnet § 8 VerG nach Ende der Schlichtung oder sechs Monate nach ihrer Anrufung. -/
theorem frage_ausschluss :
    VerG.Mitgliedschaft.ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true } = .offen ∧
    VerG.Mitgliedschaft.ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true, wichtigerGrund := .nein } =
      .unwirksam ∧
    VerG.Mitgliedschaft.ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := false, wichtigerGrund := .ja,
                                              tatsachenZeitnah := .nein, zustaendigesOrgan := .ja } = .unwirksam ∧
    VerG.Mitgliedschaft.ausschlussPruefung { imStatutVorgesehen := true, grundImStatutAngefuehrt := true, wichtigerGrund := .ja,
                                              zustaendigesOrgan := .ja } = .rechtmaessig ∧
    VerG.Mitgliedschaft.ausschlussPruefung { imStatutVorgesehen := false, grundImStatutAngefuehrt := false, wichtigerGrund := .ja,
                                              zustaendigesOrgan := .ja } = .offen ∧
    VerG.Mitgliedschaft.rechtswegAusschluss 6 false = true ∧ VerG.Mitgliedschaft.rechtswegAusschluss 5 false = false := by
  decide

/-! ## Verein: Gründung -/

/-- **Frage:** Kann die Behörde die Gründung meines Vereins einfach untersagen, und ab wann darf der Verein loslegen?
    **Antwort:** Nein, nicht nach Belieben: Die Vereinsbehörde hat mit Bescheid zu erklären, dass die Gründung nicht gestattet wird, nur bei Vorliegen der Voraussetzungen des
    Art 11 Abs 2 EMRK und wenn der Verein nach Zweck, Namen oder Organisation gesetzwidrig wäre (§ 12 Abs 1 VerG; Kernbereich der Vereinsfreiheit: Eingriffe nur, wenn zwingend notwendig, VwGH
    Ra 2017/01/0105). Ergeht die Erklärung nicht binnen vier Wochen nach Einlangen der Errichtungsanzeige (bei Verlängerung nach § 12 Abs 3 binnen längstens sechs Wochen), gilt das Schweigen als
    Einladung, und der Verein entsteht mit Fristablauf (§ 13 Abs 1). Im Modell, tagesgenau: Einlangen am Montag, 14. Dezember 2026: Fristende Montag, 11. Jänner 2027 (die Erklärung ist am Fristende noch rechtzeitig); der Verein ist
    am 11. Jänner noch nicht entstanden, am 12. Jänner ja; bei Verlängerung endet die Frist am 25. Jänner. Ob eine unvollständige Anzeige die Frist in Lauf setzt, ist offen. -/
theorem frage_vereinsgruendung :
    let einlangen := AVG.Fristen.tagNr 2026 12 14
    fristEnde AVG.Fristen.kalender2026 einlangen false = AVG.Fristen.tagNr 2027 1 11 ∧
    fristEnde AVG.Fristen.kalender2026 einlangen true = AVG.Fristen.tagNr 2027 1 25 ∧
    entstanden AVG.Fristen.kalender2026 einlangen false false false (AVG.Fristen.tagNr 2027 1 11) = false ∧
    entstanden AVG.Fristen.kalender2026 einlangen false false false (AVG.Fristen.tagNr 2027 1 12) = true ∧
    entstanden AVG.Fristen.kalender2026 einlangen true false false (AVG.Fristen.tagNr 2027 1 25) = false ∧
    entstanden AVG.Fristen.kalender2026 einlangen true false false (AVG.Fristen.tagNr 2027 1 26) = true ∧
    erklaerung { zweck := .nein, name := .nein, organisation := .nein } = .keinGrund ∧
    erklaerung { zweck := .ja, art11Abs2 := .ja } = .geboten ∧
    erklaerung { zweck := .ja, art11Abs2 := .nein } = .keinGrund ∧
    erklaerung { zweck := .ja } = .offen ∧
    (⟨0, true, true, true, true, true, false⟩ : Errichtungsanzeige).fristLaeuft = .offen := by
  decide +kernel

/-! ## Verein: Beschluss anfechten -/

/-- **Frage:** Kann ich einen gesetz- oder statutenwidrigen Beschluss meines Vereins noch anfechten, wenn er vor neun Monaten gefasst wurde?
    **Antwort:** Ja, innerhalb eines Jahres ab Beschlussfassung, wenn er nicht ohnehin nichtig ist: Andere gesetz- oder statutenwidrige Beschlüsse als die nach Inhalt und Zweck des
    Gesetzes oder den guten Sitten nichtigen bleiben gültig, sofern sie nicht binnen eines Jahres gerichtlich angefochten werden (§ 7 VerG); jedes betroffene Mitglied ist
    berechtigt. Im Modell, tagesgenau: Beschluss am 15. 3. 2026: Klage bis 15. 3. 2027 rechtzeitig, am 16. 3. 2027 nicht mehr; ein nichtiger Beschluss ist ohne Frist nichtig. Fällt das Fristende auf einen Samstag, Sonntag
    oder Feiertag, genügt der nächste Werktag (§ 903 ABGB, Art 5 EuFrÜb; keine Entscheidung zu § 7 VerG selbst). Eine bloße Statutenverletzung, die kein Recht aus dem
    Vereinsverhältnis beeinträchtigt, begründet kein Rechtsschutzinteresse (RS0039040). -/
theorem frage_beschluss_anfechten :
    VerG.Mitgliedschaft.wirkung .ja .nein ⟨2026, 3, 15⟩ (AVG.Fristen.tagNr 2026 12 11) = .wirksamAnfechtbar ∧
    VerG.Mitgliedschaft.wirkung .ja .nein ⟨2026, 3, 15⟩ (AVG.Fristen.tagNr 2027 3 15) = .wirksamAnfechtbar ∧
    VerG.Mitgliedschaft.wirkung .ja .nein ⟨2026, 3, 15⟩ (AVG.Fristen.tagNr 2027 3 16) = .wirksamUnanfechtbar ∧
    VerG.Mitgliedschaft.wirkung .ja .ja ⟨2026, 3, 15⟩ (AVG.Fristen.tagNr 2030 1 1) = .nichtig ∧
    VerG.Mitgliedschaft.wirkung .ja .offen ⟨2026, 3, 15⟩ (AVG.Fristen.tagNr 2026 12 11) = .offen ∧
    VerG.Mitgliedschaft.anfechtungsberechtigt true true = true := by
  decide +kernel

/-- **Frage:** Der Vereinsbeschluss wurde am 7. März 2026 gefasst; der Jahrestag 2027 ist ein Sonntag. Ist meine Anfechtungsklage zu spät,
    wenn sie erst am Montag, 8. März 2027, bei Gericht einlangt?
    **Antwort:** Nein, sie ist im Modell noch rechtzeitig: Das Fristende rückt auf den nächsten Werktag (§ 903 ABGB); am 9. März wäre sie zu spät. Angenommen ist, dass
    diese allgemeine Regel für die Klage nach § 7 VerG gilt (keine Entscheidung dazu gefunden) und der Beschluss nicht nichtig ist. -/
theorem frage_beschluss_anfechten_sonntag :
    VerG.Mitgliedschaft.anfechtungRechtzeitig ⟨2026, 3, 7⟩ (AVG.Fristen.tagNr 2027 3 8) = .ja ∧
    VerG.Mitgliedschaft.anfechtungRechtzeitig ⟨2026, 3, 7⟩ (AVG.Fristen.tagNr 2027 3 9) = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.VersammlungUndVerein
