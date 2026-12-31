import AustrianLawLean.KtnOBG.Verfahren
import AustrianLawLean.SbgOBG.Verfahren
import AustrianLawLean.SbgOBG.Ensembleschutz
import AustrianLawLean.TirOBG.Verfahren

/-!
# Fragen zum Ortsbildschutz: Entfernen, Verlängern, Fristen, Erhalten (Kärnten, Salzburg, Tirol)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OrtsbildVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Kärnten -/

/-- **Frage:** Ihre Bewilligung für eine Werbetafel in Kärnten ist Ende 2026 abgelaufen. Darf die Gemeinde die Tafel am
4. Jänner 2027 entfernen?
**Antwort:** Ja, es zählt, ob es bei ihrem Einschreiten eine Bewilligung gibt. -/
theorem frage_ktn_abgelaufene_tafel :
    KtnOBG.Verfahren.sofortZuEntfernen ⟨2027, 1, 4⟩ (KtnOBG.Verfahren.fundWerbung ⟨2027, 1, 4⟩ (some ⟨2026, 12, 31⟩))
      = some true := by decide +kernel

/-- **Frage:** Eine Gemeinde in Kärnten hat Ihren Gegenstand entfernt und Sie zur Übernahme aufgefordert. Auf den Verfall hat sie
nicht hingewiesen. Gehört er nach einem Monat der Gemeinde?
**Antwort:** Nein, verfallen kann er nur nach einer Aufforderung mit diesem Hinweis. -/
theorem frage_ktn_verfall_ohne_hinweis :
    KtnOBG.Verfahren.verfallen ⟨2027, 1, 4⟩ false none ⟨2027, 12, 31⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre Bewilligung für eine Werbung in Kärnten endete am 9. Jänner 2027. Sie beantragen die Verlängerung erst am
1. Februar. Bekommen Sie sie noch?
**Antwort:** Nein, der Antrag muss vor dem Ende der Bewilligung gestellt werden. -/
theorem frage_ktn_erstreckung_zu_spaet :
    KtnOBG.Verfahren.erstrecken ⟨2027, 2, 1⟩ ⟨2027, 1, 9⟩ 60 .nein .nein .nein = some .verspaetet := by decide +kernel

/-! ## Salzburg -/

/-- **Frage:** Ihre Plakatwand in Salzburg stört das Ortsbild ein wenig, aber nicht erheblich. Sie steht außerhalb eines
Schutzgebiets. Sie haben rechtzeitig um Verlängerung angesucht. Bekommen Sie sie?
**Antwort:** Ja, bei einer solchen Wand verhindert nur eine erhebliche Störung die Verlängerung. -/
theorem frage_sbg_wand_verlaengern :
    SbgOBG.Verfahren.verlaengern ⟨2027, 1, 9⟩ ⟨2027, 1, 9⟩ ⟨2029, 1, 9⟩ true false .ja .nein .nein
      = some (.verlaengert (Datum.toTag ⟨2029, 1, 9⟩)) := by decide +kernel

/-- **Frage:** Sie haben in Salzburg ohne Bewilligung eine Plakatwand aufgestellt. Darf die Gemeinde sie sofort entfernen, ohne
Ihnen vorher einen Bescheid zu schicken?
**Antwort:** Ja, das Gesetz erlaubt die sofortige Entfernung. -/
theorem frage_sbg_entfernen_ohne_bescheid :
    SbgOBG.Verfahren.entfernenDarf ⟨2027, 1, 4⟩ .anlageOhneBewilligung false = some .ja := by decide +kernel

/-- **Frage:** Eine Gemeinde in Salzburg hat Ihre Tafel entfernt. Die Aufforderung zur Abholung wurde Ihnen am 4. Jänner 2027
zugestellt. Sie kommen erst am 15. Februar. Haben Sie noch Rechte an der Tafel?
**Antwort:** Nein, die Rechte erlöschen einen Monat nach der Zustellung. -/
theorem frage_sbg_tafel_abholen :
    SbgOBG.Verfahren.rechteErloschen (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 15⟩) ⟨2027, 2, 15⟩ = some .ja := by decide +kernel

/-- **Frage:** Ihr Haus in Salzburg liegt im Ensembleschutzgebiet. Für das Haus gilt bereits das Erhaltungsgebot nach dem
Raumordnungsgesetz. Die Verordnung zum Schutzgebiet nennt es aber nicht charakteristisch. Gilt es trotzdem als
charakteristisch?
**Antwort:** Ja, das Erhaltungsgebot genügt dafür. -/
theorem frage_sbg_charakteristisch_trotz_bezeichnung :
    SbgOBG.Ensembleschutz.charakteristisch ⟨true, false, true, none⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = some .ja := by
  decide +kernel

/-! ## Tirol -/

/-- **Frage:** Sie haben in Tirol am 31. August 2026 eine 9-kW-Solaranlage an einem geschützten Haus beantragt. Die
Behörde hat nichts mitgeteilt und nicht entschieden. Gilt die Anlage am 29. Oktober 2026 als genehmigt?
**Antwort:** Nein, der Monat für die Entscheidung läuft erst 45 Tage nach dem Eingang. -/
theorem frage_tir_solar_schweigen :
    TirOBG.Verfahren.solarfiktion TirOBG.Verfahren.musterAnsuchen 9000 9000 9000 false none ⟨2026, 10, 29⟩
      = some .laeuft := by decide +kernel

/-- **Frage:** Sie haben in Tirol am 31. August 2026 eine 9-kW-Solaranlage an einem geschützten Haus beantragt. Die
Behörde hat bis 17. November 2026 nichts mitgeteilt und nicht entschieden. Ihr Netzanschluss reicht aus. Gilt die Anlage als
genehmigt?
**Antwort:** Ja, sofern keine Zeiten hinzukommen, die nicht mitzählen, etwa ein Gerichtsverfahren. -/
theorem frage_tir_solar_genehmigt :
    TirOBG.Verfahren.solarfiktion TirOBG.Verfahren.musterAnsuchen 9000 9000 9000 false none ⟨2026, 11, 17⟩
      = some .giltAlsErteilt := by decide +kernel

/-- **Frage:** Sie haben in Tirol 2026 eine 12-kW-Solaranlage an einem geschützten Haus beantragt, und die Behörde schweigt
seit Monaten. Gilt sie nach dem Ortsbildschutzgesetz als genehmigt?
**Antwort:** Nein, dort gibt es das nur bis 11 kW; die Tiroler Bauordnung kennt eine eigene Regel bis 100 kW. -/
theorem frage_tir_solar_zu_gross :
    TirOBG.Verfahren.solarfiktion TirOBG.Verfahren.musterAnsuchen 12000 12000 12000 false none ⟨2027, 6, 1⟩
      = some .keineFiktion := by decide +kernel

/-- **Frage:** Sie wollen 2027 in Tirol eine Solaranlage auf das Dach eines ortsbildgeschützten Hauses setzen, das nicht
unter Denkmalschutz steht. Müssen Sie bei der Gemeinde ansuchen?
**Antwort:** Nein, sie ist nach dem Erneuerbaren-Ausbau-Beschleunigungsgesetz des Bundes frei (§ 13 Abs 4). Ausnahmen sind
mehr als 100 m² in einer Flugplatz-Sicherheitszone, ein Gebäude vor allem zur Stromerzeugung und erhebliche Folgen für
Mensch oder Umwelt. Die Anlage muss sicher sein, dem Stand der Technik entsprechen und, wo nötig, vom Fachbetrieb kommen,
sonst ist sie anzuzeigen. -/
theorem frage_tir_solar_2027 :
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with denkmalschutz := true } = .anzeige ∧
    EABG.Verfahren.verfahren { EABG.Verfahren.hausdach with vorgaben14 := .nein } = .anzeige ∧
    TirOBG.Verfahren.solarfiktion ⟨⟨2027, 2, 1⟩, false, none, none⟩ 9000 9000 9000 false none ⟨2027, 6, 1⟩
      = some .offen := by decide +kernel

/-- **Frage:** Sie haben in Tirol in einer Schutzzone ohne Bewilligung zu arbeiten begonnen, und eine Baubewilligung ist dafür
nicht nötig. Die Behörde hat noch nicht untersagt. Muss sie gleich die Beseitigung auftragen?
**Antwort:** Nein, zuerst untersagt sie die weitere Ausführung. -/
theorem frage_tir_ohne_bewilligung :
    TirOBG.Verfahren.auftragBeiAusfuehrung ⟨2027, 1, 4⟩ true none none false = some .untersagen := by decide +kernel

end AustrianLawLean.Fragen.OrtsbildVerfahren
