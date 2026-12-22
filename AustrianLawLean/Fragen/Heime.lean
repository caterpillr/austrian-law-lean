import AustrianLawLean.KtnHG.Aenderungen
import AustrianLawLean.TirHPG.Anwendungsbereich
import AustrianLawLean.TirHPG.Anzeige
import AustrianLawLean.WrWWPG.Anwendungsbereich
import AustrianLawLean.WrWWPG.Anzeige

/-!
# Fragen: Heime in Kärnten, Tirol und Wien (Anzeigen, Fristen, Anwendungsbereich)

Beispielfragen an die Module der Familie Landes-Heimrecht (K-HG, THPG, WWPG). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Wo der Text offen lässt, ist die Antwort ‚Offen‘ und nicht ‚Nein‘ oder ‚Ja‘. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heime

open AustrianLawLean.Grundlagen (Datum)

/-! ## Kärnten -/

open KtnHG.Aenderungen in
/-- **Frage:** Wir ändern die Qualitätssicherung unseres Heims in Kärnten und wollen sie am 27. Februar 2026 durchführen. Reicht es, wenn wir am 2. Januar 2026 anzeigen?
    **Antwort:** Ja, das sind genau acht Wochen (56 Tage), und das ist die Frist des § 18 Abs 3a K-HG. Schon am 26. Februar 2026 wäre es zu kurz. **Annahme:** Eine Woche sind sieben Tage, zurückgerechnet ohne besondere Regel im Gesetz. -/
theorem frage_ktn_acht_wochen :
    anzeigeAbs3aRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 2, 27⟩ = .ja ∧
      anzeigeAbs3aRechtzeitig ⟨2026, 1, 2⟩ ⟨2026, 2, 26⟩ = .nein := by
  decide +kernel

open KtnHG.Aenderungen in
/-- **Frage:** Wir haben eine Änderung am 4. März 2026 angezeigt. Dürfen wir sie am 5. Mai 2026 in Betrieb nehmen, wenn die Landesregierung nicht untersagt hat?
    **Antwort:** Offen. Nach § 18 Abs 2a K-HG ist die Inbetriebnahme vor Ablauf der Untersagungsfrist unzulässig; danach sagt der Text nichts ausdrücklich, weder ja noch nein. Das Modell antwortet deshalb „nicht geregelt“. **Annahme:** Die Untersagungsfrist (zwei Monate ab der Anzeige) endet am 4. Mai 2026 ohne Verschiebung. -/
theorem frage_ktn_inbetriebnahme :
    inbetriebnahmeAbs2a (untersagungsEndeAbs2a .keine ⟨2026, 3, 4⟩) false (⟨2026, 5, 5⟩ : Datum).toTag = .nichtGeregelt := by
  decide

/-! ## Tirol -/

open TirHPG.Anzeige in
/-- **Frage:** Wir wollen in Tirol am 1. September 2027 mit dem Betrieb unseres Heims beginnen. Reicht eine Anzeige am 1. März 2027?
    **Antwort:** Ja, was die Frist angeht: Das sind sechs Monate, die § 4 THPG verlangt. Beizulegen sind aber der Nachweis der Baubewilligung und das Betriebsleitbild (§ 4 Satz 2), das prüft das Modell nicht. **Annahme:** Vorwärts vom Tag der Anzeige und rückwärts vom Beginn gerechnet ergibt sich derselbe Tag, ein Montag. -/
theorem frage_thpg_anzeige :
    betriebsaufnahmeAnzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja := by
  decide +kernel

open TirHPG.Anwendungsbereich in
/-- **Frage:** Wir betreiben in Tirol ein Heim für drei Personen, die entgeltlich betreut werden. Gilt für uns das Heimrecht des THPG (erstes Hauptstück)?
    **Antwort:** Nein. Dieses Hauptstück gilt für Einrichtungen, die für „mehr als drei“ Personen bestimmt sind (§ 2 Abs 1 THPG). -/
theorem frage_thpg_drei :
    gilt ⟨3, .ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .nein := by
  decide

/-! ## Wien -/

open WrWWPG.Anzeige in
/-- **Frage:** Wir haben in Wien die Aufnahme am 4. März 2026 angezeigt und die vollständigen Unterlagen gleich mitgeschickt. Dürfen wir am 5. Juni 2026 aufnehmen, wenn der Magistrat weder untersagt noch etwas erklärt hat?
    **Antwort:** Offen. Drei Monate nach dem 4. März ist der 4. Juni 2026, Fronleichnam. Ohne Verschiebung ist die Frist dann abgelaufen und der Betrieb darf aufgenommen werden (§ 22 Abs 7 WWPG); nach § 33 Abs 2 AVG liefe sie bis 5. Juni. Am 6. Juni ist die Antwort in beiden Rechnungen Ja. -/
theorem frage_wien_aufnahme :
    betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 6, 5⟩ : Datum).toTag = .offen ∧
      betriebDarf .aufnahme (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 6, 6⟩ : Datum).toTag = .erlaubt := by
  decide +kernel

open WrWWPG.Anzeige in
/-- **Frage:** Wir haben in Wien den Wechsel des Heimträgers angezeigt, und drei Monate später hat der Magistrat nichts getan. Ist der Wechsel damit erlaubt?
    **Antwort:** Offen. § 22 Abs 7 WWPG spricht die Erlaubnis nur für die Aufnahme, die Erweiterung, die wesentliche Einschränkung und die sonstige wesentliche Änderung aus, nicht für den Trägerwechsel. Das Modell antwortet deshalb „nicht geregelt“. -/
theorem frage_wien_traegerwechsel_ablauf :
    betriebDarf .traegerwechsel (untersagungsEndeOffen ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false none (⟨2026, 6, 6⟩ : Datum).toTag =
      .nichtGeregelt := by
  decide +kernel

open WrWWPG.Anzeige in
/-- **Frage:** Der neue Träger eines Wiener Heims ist nicht verlässlich, hat aber das Eigentum am Heim. Untersagt der Magistrat den Trägerwechsel?
    **Antwort:** Offen. Der RIS-Text von § 23 Abs 2 WWPG nennt zwei Gründe, aber nicht ausdrücklich, ob sie mit ‚oder‘ oder ‚und‘ verbunden sind. Nach der Lesart ‚oder‘ wird untersagt, nach der Lesart ‚und‘ nicht. Das Modell zeigt beide, entscheidet aber nicht. -/
theorem frage_wien_traegerwechsel :
    traegerwechselUntersagen .nein .ja = .offen := by
  decide

end AustrianLawLean.Fragen.Heime
