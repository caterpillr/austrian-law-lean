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

/-- **Frage:** Meine Bewilligung für die Werbetafel ist abgelaufen. Darf die Gemeinde die Tafel entfernen?
**Antwort:** Ja (VwGH 92/05/0014: es zählt die Bewilligung im Zeitpunkt des Einschreitens, § 10 Abs 1 K-OBG). Angenommen:
Einschreiten am 4. Jänner 2027, Bewilligung bis Ende 2026. -/
theorem frage_ktn_abgelaufene_tafel :
    KtnOBG.Verfahren.sofortZuEntfernen ⟨2027, 1, 4⟩ (KtnOBG.Verfahren.fundWerbung ⟨2027, 1, 4⟩ (some ⟨2026, 12, 31⟩))
      = some true := by decide +kernel

/-- **Frage:** Die Gemeinde hat meinen Gegenstand entfernt, mich aber nicht auf den Verfall hingewiesen. Ist er nach einem Monat
verfallen?
**Antwort:** Nein (§ 10 Abs 2 Satz 2 K-OBG: nur nach einer Aufforderung mit Hinweis). -/
theorem frage_ktn_verfall_ohne_hinweis :
    KtnOBG.Verfahren.verfallen ⟨2027, 1, 4⟩ false none ⟨2027, 12, 31⟩ = some .nein := by decide +kernel

/-- **Frage:** Ich beantrage die Erstreckung meiner Werbebewilligung erst nach ihrem Ende. Wird sie erstreckt?
**Antwort:** Nein (§ 7 Abs 2 K-OBG: vor Ablauf). Angenommen: Ende am 9. Jänner 2027, Antrag am 1. Februar. -/
theorem frage_ktn_erstreckung_zu_spaet :
    KtnOBG.Verfahren.erstrecken ⟨2027, 2, 1⟩ ⟨2027, 1, 9⟩ 60 .nein .nein .nein = some .verspaetet := by decide +kernel

/-! ## Salzburg -/

/-- **Frage:** Meine Plakatwand stört das Ortsbild ein wenig, aber nicht erheblich. Bekomme ich die Verlängerung?
**Antwort:** Ja (§ 7 Abs 2 Satz 3: bei Ankündigungsanlagen nur bei erheblicher Störung oder Verunstaltung abweisen).
Angenommen: rechtzeitig angesucht, außerhalb eines Ortsbildschutz- oder Ensembleschutzgebiets. Gilt für Salzburg
(Ortsbildschutzgesetz 1999). -/
theorem frage_sbg_wand_verlaengern :
    SbgOBG.Verfahren.verlaengern ⟨2027, 1, 9⟩ ⟨2027, 1, 9⟩ ⟨2029, 1, 9⟩ true false .ja .nein .nein
      = some (.verlaengert (Datum.toTag ⟨2029, 1, 9⟩)) := by decide +kernel

/-- **Frage:** Muss die Gemeinde mir einen Bescheid schicken, bevor sie meine unbewilligte Plakatwand entfernt?
**Antwort:** Nein (VwGH 2010/06/0203 zu § 8). Das Modell fragt deshalb nach keinem Bescheid. Gilt für Salzburg
(Ortsbildschutzgesetz 1999). -/
theorem frage_sbg_entfernen_ohne_bescheid :
    SbgOBG.Verfahren.entfernenDarf ⟨2027, 1, 4⟩ .anlageOhneBewilligung false = some .ja := by decide +kernel

/-- **Frage:** Die Gemeinde hat mich aufgefordert, die entfernte Tafel abzuholen. Ich komme nach sechs Wochen. Habe ich noch
Rechte daran?
**Antwort:** Nein (§ 8 Satz 3: binnen einem Monat ab Zustellung). Angenommen: Zustellung am 4. Jänner 2027, Abholung am 15.
Februar. Gilt für Salzburg (Ortsbildschutzgesetz 1999). -/
theorem frage_sbg_tafel_abholen :
    SbgOBG.Verfahren.rechteErloschen (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 15⟩) ⟨2027, 2, 15⟩ = some .ja := by decide +kernel

/-- **Frage:** Mein Haus im Ensembleschutzgebiet hat das Erhaltungsgebot nach dem Raumordnungsgesetz; die Verordnung nennt es als
nicht charakteristisch. Ist es trotzdem geschützt?
**Antwort:** Ja (§ 30 Abs 2 Satz 1). Gilt für Salzburg (Ortsbildschutzgesetz 1999). -/
theorem frage_sbg_charakteristisch_trotz_bezeichnung :
    SbgOBG.Ensembleschutz.charakteristisch ⟨true, false, true, none⟩ ⟨2027, 1, 4⟩ ⟨2028, 1, 4⟩ = some .ja := by
  decide +kernel

/-! ## Tirol -/

/-- **Frage:** Ich habe eine 9-kW-Solaranlage an einem charakteristischen Haus eingereicht; die Behörde schweigt seit zwei
Monaten. Gilt sie als genehmigt?
**Antwort:** Ja, wenn der Netzanschluss reicht (§ 5 Abs 3). Angenommen: vollständiges Ansuchen am 1. Februar 2027,
Anschlusskapazität wie die Anlage. Gilt für Tirol (SOG 2021). -/
theorem frage_tir_solar_schweigen :
    TirOBG.Verfahren.solarfiktion ⟨2027, 2, 1⟩ 9000 9000 9000 none ⟨2027, 4, 1⟩ = some .giltAlsErteilt := by decide +kernel

/-- **Frage:** Und bei 12 kW?
**Antwort:** Nein (§ 5 Abs 3: nur bis 11 kW). Gilt für Tirol (SOG 2021). -/
theorem frage_tir_solar_zu_gross :
    TirOBG.Verfahren.solarfiktion ⟨2027, 2, 1⟩ 12000 12000 12000 none ⟨2027, 4, 1⟩ = some .keineFiktion := by decide +kernel

/-- **Frage:** Ich habe ohne Bewilligung in der Schutzzone zu bauen begonnen und die Behörde hat noch nicht untersagt. Muss sie
gleich die Beseitigung auftragen?
**Antwort:** Nein (§ 24 Abs 1: zuerst die Untersagung). Gilt für Tirol (SOG 2021). -/
theorem frage_tir_ohne_bewilligung :
    TirOBG.Verfahren.auftragBeiAusfuehrung ⟨2027, 1, 4⟩ true none none false = some .untersagen := by decide +kernel

end AustrianLawLean.Fragen.OrtsbildVerfahren
