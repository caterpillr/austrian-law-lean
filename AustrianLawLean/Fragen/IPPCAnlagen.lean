import AustrianLawLean.BgldIPPC.Geltung
import AustrianLawLean.BgldIPPC.Aenderung
import AustrianLawLean.BgldIPPC.Betreiberpflichten
import AustrianLawLean.BgldIPPC.Seveso
import AustrianLawLean.KrntIPPC.Geltung
import AustrianLawLean.KrntIPPC.Aenderung
import AustrianLawLean.KrntIPPC.Betreiberpflichten

/-!
# Fragen: Große Anlagen und Störfallbetriebe (Burgenland und Kärnten)

Beispielfragen an die IPPC-Anlagengesetze. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.IPPCAnlagen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ein Hühnerstall in der Landwirtschaft -/

/-- **Frage:** Ich plane im Burgenland einen Stall für 40 000 Hühner, der nur dem IPPC-Anlagengesetz unterliegen kann. Fällt er darunter? **Antwort:** Nein, erst bei mehr als 40 000 Plätzen für Geflügel (§ 2 Abs 1 Z 2 lit a Bgld. IAG). -/
theorem bgld_40000_huehner :
    BgldIPPC.Geltung.anlageErfasst ⟨2027, 1, 1⟩
      { BgldIPPC.Geltung.musterStall with gefluegelPlaetze := 40000 } = some .nein := by
  decide

/-- **Frage:** Meine Anlage im Burgenland unterliegt der Gewerbeordnung und hat 41 000 Hühnerplätze. Gilt für sie das Burgenländische IPPC-Anlagengesetz? **Antwort:** Nein, für Anlagen, die der Gewerbeordnung unterliegen, gilt es nicht (§ 2a Abs 3 Bgld. IAG). -/
theorem bgld_gewerbe_ausgenommen :
    BgldIPPC.Geltung.anlageErfasst ⟨2027, 1, 1⟩
      { BgldIPPC.Geltung.musterStall with bundesrecht := .ja } = some .nein := by
  decide

/-! ## Änderungen anzeigen -/

/-- **Frage:** Ich habe in Burgenland eine Änderung meiner Anlage vollständig angezeigt, und die Behörde hat sich sechs Wochen nicht gemeldet. Gilt die Änderung als genehmigt? **Antwort:** Ja, wird innerhalb von sechs Wochen weder zur Kenntnis genommen noch untersagt, gilt das Vorhaben als genehmigt (§ 7 Abs 4 Bgld. IAG). -/
theorem bgld_schweigen_genehmigt :
    BgldIPPC.Aenderung.anzeigestand ⟨2027, 6, 1⟩ ⟨2027, 7, 14⟩ .ja .keiner = some .genehmigtDurchFiktion := by
  decide

/-- **Frage:** In Kärnten will ich meine Anlage am 1. März 2027 geringfügig ändern. Reicht es, die Änderung am 2. Februar 2027 anzuzeigen? **Antwort:** Nein, die Anzeige muss spätestens vier Wochen vorher bei der Behörde sein, hier am 1. Februar 2027 (§ 3 Abs 4 Ktn. IPPC-AnlG). -/
theorem krnt_anzeige_vier_wochen :
    KrntIPPC.Aenderung.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = some .nein := by
  decide

/-- **Frage:** In Kärnten vergrößere ich eine Sauenhaltung um 188 Plätze, und in den letzten fünf Jahren wurden 562 Plätze genehmigt. Ist das eine wesentliche Änderung? **Antwort:** Ja, die Erweiterung erreicht ein Viertel des Schwellenwerts von 750 und zusammen mit den früheren Plätzen den Schwellenwert (§ 2 Abs 6 Ktn. IPPC-AnlG). -/
theorem krnt_saeue_wesentlich :
    KrntIPPC.Aenderung.wesentlich ⟨2027, 1, 1⟩ 750 188 562 .nein = some .ja := by
  decide

/-! ## Überwachung und Besichtigung -/

/-- **Frage:** Wir betreiben in Kärnten eine Anlage der höchsten Risikostufe. Darf zwischen zwei Besichtigungen durch die Behörde mehr als ein Jahr liegen? **Antwort:** Nein, bei der höchsten Risikostufe höchstens ein Jahr (§ 9 Abs 4 Ktn. IPPC-AnlG). Gezeigt ist das am Beispiel von zwei Jahren. -/
theorem krnt_hoechste_stufe_jaehrlich :
    KrntIPPC.Betreiberpflichten.abstandZulaessig .hoechste ⟨2025, 6, 2⟩ ⟨2027, 6, 2⟩ = some .nein := by
  decide

/-- **Frage:** Muss ich meine Anlage in Burgenland alle fünf Jahre prüfen lassen, auch wenn der Genehmigungsbescheid sieben Jahre vorsieht? **Antwort:** Nein, die Behörde kann die Frist im Genehmigungsbescheid verlängern oder verkürzen (§ 9 Abs 3 Bgld. IAG). -/
theorem bgld_bescheid_sieben_jahre :
    BgldIPPC.Betreiberpflichten.ueberpruefungRechtzeitig ⟨2025, 6, 2⟩ ⟨2031, 6, 2⟩ (some 84) = some .ja := by
  decide

/-! ## Störfallbetriebe (Seveso) -/

/-- **Frage:** Unser Betrieb im Burgenland geht am 1. Juli 2027 in Betrieb und fällt unter Seveso III und unter das Bgld. IAG (nicht etwa unter die Gewerbeordnung). Reicht es, die Mitteilung im Mai 2027 zu schicken? **Antwort:** Nein, sie muss spätestens drei Monate vor der Inbetriebnahme bei der Behörde sein, hier am 1. April 2027 (§ 13 Abs 2 Bgld. IAG). -/
theorem bgld_seveso_drei_monate :
    BgldIPPC.Seveso.vorInbetriebnahme ⟨2027, 7, 1⟩ ⟨2027, 5, 3⟩ = some .nein := by
  decide

/-- **Frage:** Wir sind im Burgenland ein Seveso-Betrieb der unteren Klasse, der unter das Bgld. IAG fällt (nicht etwa unter die Gewerbeordnung). Müssen wir einen Sicherheitsbericht erstellen? **Antwort:** Nein, den Sicherheitsbericht braucht nur die obere Klasse; die untere Klasse braucht ein Sicherheitskonzept (§ 14 Abs 1 und 4 Bgld. IAG). -/
theorem bgld_seveso_untere_kein_bericht :
    BgldIPPC.Seveso.verlangt ⟨2027, 1, 1⟩ .untere .sicherheitsbericht = some false := by
  decide

end AustrianLawLean.Fragen.IPPCAnlagen
