import AustrianLawLean.ArbVG.KuendigungsverfahrenAllaussagen
import AustrianLawLean.ArbVG.Kuendigungsschutz105

/-!
# Fragen: Fristen bei Kündigung mit Betriebsrat (§§ 105, 107 ArbVG)

Beispielfragen an `ArbVG.Kuendigungsverfahren` und `ArbVG.KuendigungsverfahrenAllaussagen` (§§ 105, 107, 169 ArbVG mit §§ 32, 33 AVG). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Feiertagskalender ist der Beispielkalender
`AVG.Fristen.kalender2026`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kuendigungsverfahren

open AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.ArbVG.Kuendigungsanfechtung in
/-- **Frage:** Wir haben den Betriebsrat am Samstag, dem 5. Dezember 2026, von einer geplanten Kündigung verständigt; er hat nicht Stellung genommen. Können wir am Montag, dem 14. Dezember 2026, kündigen?
    **Antwort:** Nein. Die Woche des § 105 Abs 1 ArbVG endet nach §§ 32 und 33 AVG (§ 169 ArbVG) rechnerisch am Samstag, dem 12. Dezember; fällt das Ende auf einen Samstag, rückt es auf den nächsten anderen Tag, den Montag, 14. Dezember.
    Eine Kündigung an diesem Tag ist noch „vor Ablauf dieser Frist“ ausgesprochen und rechtsunwirksam, am 15. Dezember 2026 nicht mehr wegen des Vorverfahrens. Allgemein (Satz `kuendigung_ohne_feiertage_scharf`): Ohne Feiertage dauert die Frist bei
    Verständigung von Montag bis Freitag sieben, am Sonntag acht, am Samstag neun Tage. Hat der Betriebsrat schon Stellung genommen, ist das Vorverfahren erledigt (`stellungnahme_genuegt`). Ob die Kündigung aus anderen Gründen unwirksam ist, sagt das Modell nicht. -/
theorem frage_kuendigung_am_montag_nach_samstag :
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 14⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 5⟩) false ⟨2026, 12, 15⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 12, 5⟩) true ⟨2026, 12, 14⟩ = .ohneMangelDesVorverfahrens := by
  decide +kernel

open AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.ArbVG.Kuendigungsanfechtung in
/-- **Frage:** Der Betriebsrat hat unserer Kündigungsabsicht weder zugestimmt noch widersprochen. Kann er die Kündigung trotzdem anfechten, wenn der Gekündigte es verlangt?
    **Antwort:** Nein. Der Betriebsrat kann nach § 105 Abs 4 Satz 2 ArbVG nur anfechten, wenn er der Kündigungsabsicht ausdrücklich widersprochen hat, und nur auf Verlangen des gekündigten Arbeitnehmers (Wortlaut; zum Arbeitnehmer OGH RS0133000). Im Modell hat er
    in jedem anderen Fall keine Anfechtungsfrist (Satz `betriebsrat_nur_nach_widerspruch_und_verlangen`). Der Arbeitnehmer selbst ficht dann innerhalb von zwei Wochen nach Zugang an. -/
theorem frage_betriebsrat_ohne_widerspruch :
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .keineStellungnahme true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .betriebsrat .zustimmung true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ := by
  decide +kernel

open AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.ArbVG.Kuendigungsanfechtung in
/-- **Frage:** Mir wurde am Freitag, dem 18. Dezember 2026, gekündigt; der Betriebsrat hat nicht widersprochen. Reicht meine Klage am Montag, dem 4. Jänner 2027?
    **Antwort:** Ja. Zwei Wochen nach Zugang sind rechnerisch der Freitag, 1. Jänner 2027 (Feiertag); danach folgen Samstag und Sonntag, das Fristende ist Montag, der 4. Jänner 2027 (§ 33 Abs 2 AVG). Am 5. Jänner wäre es zu spät. Wer am 19. oder am 21. Dezember 2026
    gekündigt wird, hat dasselbe Fristende (Satz `anfechtung_zugang_mono`: ein späterer Zugang gibt nie ein früheres Ende; dass es nicht immer ein späteres ist, zeigt das Beispiel dort). Es genügt, die Klage am letzten Tag zur Post zu geben (§ 33 Abs 3 AVG, RS0052030). -/
theorem frage_klage_nach_jahreswechsel :
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 18⟩ ⟨2026, 12, 18⟩ = .bis ⟨2027, 1, 4⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 19⟩ ⟨2026, 12, 19⟩ = .bis ⟨2027, 1, 4⟩ ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 12, 21⟩ ⟨2026, 12, 21⟩ = .bis ⟨2027, 1, 4⟩ ∧
    rechtzeitigAm (.bis ⟨2027, 1, 4⟩) ⟨2027, 1, 4⟩ = .innerhalbDerFrist ∧
    rechtzeitigAm (.bis ⟨2027, 1, 4⟩) ⟨2027, 1, 5⟩ = .nachFristende ∧
    anfechtungRechtzeitig (.bis ⟨2027, 1, 4⟩) ⟨2027, 1, 8⟩ (some ⟨2027, 1, 4⟩) = .innerhalbDerFrist := by
  decide +kernel

open AustrianLawLean.ArbVG.Kuendigungsschutz105 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich wurde entlassen, und der Betriebsrat hat der Entlassung zugestimmt. Kann ich sie trotzdem anfechten?
    **Antwort:** Ja, wenn Sie wegen eines verbotenen Grundes wie Ihrer Gewerkschaftsmitgliedschaft entlassen wurden und selbst keinen Entlassungsgrund gesetzt haben. Als bloß sozial ungerecht können Sie die Entlassung dann aber nicht mehr anfechten. Haben Sie einen Entlassungsgrund gesetzt, hilft die Anfechtung nicht. -/
theorem frage_entlassung_mit_zustimmung :
    entlassungAnfechtbar ja nein true nein = ja ∧ entlassungAnfechtbar nein ja true nein = nein ∧
    entlassungAnfechtbar ja ja true ja = nein := by
  decide

open AustrianLawLean.ArbVG.Kuendigungsschutz105 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin 57 und seit 20 Jahren in der Firma. Man will mich kündigen, weil ich altersbedingt langsamer arbeite. Schützt mich mein Alter?
    **Antwort:** Ja, hier gilt eine höhere Hürde. Der Arbeitgeber kann sich darauf nur stützen, wenn Ihre Weiterbeschäftigung die Interessen des Betriebs erheblich beeinträchtigt. Wurden Sie erst mit 50 oder später eingestellt, ist nach dem Gesetzestext unklar, ob diese Hürde gilt. -/
theorem frage_kuendigung_im_alter :
    personBeiAlter ja ja ja ja nein false = nein ∧ personBeiAlter ja ja ja ja ja false = ja ∧ personBeiAlter ja ja ja ja nein true = offen := by
  decide

end AustrianLawLean.Fragen.Kuendigungsverfahren
