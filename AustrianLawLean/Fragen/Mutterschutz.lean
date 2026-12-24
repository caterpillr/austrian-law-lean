import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.MSchG.Entlassungsschutz
import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.MSchG.SchutzfristenAllgemein

/-!
# Fragen: Mutterschutz und Wochengeld

Beispielfragen an die Module von AP 92. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Mutterschutz

/-! ## Mutterschutz und Wochengeld -/

open MSchG.Schutzfristen ASVG.Wochengeld in
/-- **Frage:** Mein Kind kommt laut Zeugnis am 14. Oktober 2026 und wird an diesem Tag per Kaiserschnitt
    geholt. Bekomme ich Wochengeld für mehr als 20 Wochen?
    **Antwort:** Ja. Das Wochengeld gebührt ab dem 19. August 2026 (acht Wochen vor dem Termin), für den
    Tag der Entbindung und bei Kaiserschnitt zwölf Wochen danach, bis zum 6. Jänner 2027: zusammen 141
    Tage, also 20 Wochen und ein Tag (§ 162 Abs 1 ASVG, § 5 Abs 1 MSchG). -/
theorem frage_kaiserschnitt :
    let g : Geburt := ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩
    wochengeldTage g = 141 ∧ wochengeldBeginn g = ⟨2026, 8, 19⟩ ∧ wochengeldEnde g = ⟨2027, 1, 6⟩ := by
  decide +kernel

open MSchG.Schutzfristen ASVG.Wochengeld in
/-- **Frage:** Mein Termin war der 4. November 2026, das Kind (keine besondere Geburt) kommt aber erst am
    9. November. Verliere ich dadurch Wochengeld?
    **Antwort:** Nein, es wird länger. Die Frist vor der Entbindung verlängert sich um die fünf Tage nach
    dem Termin (§ 162 Abs 2 ASVG, § 3 Abs 2 MSchG); nach der Geburt bleibt es bei acht Wochen. Zusammen
    gibt es 118 statt 113 Tage Wochengeld. -/
theorem frage_spaetere_geburt :
    let g : Geburt := ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩
    wochengeldTage g = 118 ∧ 113 < wochengeldTage g := by
  decide +kernel

open ASVG.Wochengeld in
/-- **Frage:** Ich bin geringfügig beschäftigt und nach § 19a ASVG selbstversichert. Bekomme ich
    Wochengeld, und wie viel?
    **Antwort:** Ja. Als geringfügig Beschäftigte mit Selbstversicherung bekommen Sie 2026 pauschal 12,19
    Euro täglich, unabhängig von Ihrem Verdienst (§ 162 Abs 3b Z 1 ASVG, Kundmachung BGBl. II Nr.
    263/2025). -/
theorem frage_geringfuegig_selbstversichert :
    wochengeld .geringfuegigSelbstversichert none { netto := 40000, tage := 91 } 0 = .tagessatz 1219 := by
  decide

open ASVG.Wochengeld in
/-- **Frage:** Ich bin geringfügig beschäftigt und habe mich nicht selbstversichert. Bekomme ich
    Wochengeld?
    **Antwort:** Nein. Ohne Selbstversicherung sind Sie nicht krankenversichert (nur unfallversichert); im
    Modell gebührt dann kein Wochengeld. -/
theorem frage_geringfuegig_ohne_selbstversicherung :
    wochengeld .geringfuegigOhneSelbstversicherung none { netto := 40000, tage := 91 } 0 = .keinAnspruch := by
  decide

open ASVG.Wochengeld in
/-- **Frage:** Ich habe im Juni einen Urlaubszuschuss in Höhe eines Monatsgehalts bekommen. Erhöht das
    mein Wochengeld?
    **Antwort:** Ja. Die Sonderzahlungen der letzten drei Kalendermonate erhöhen den Nettoverdienst nach
    der Satzung der Österreichischen Gesundheitskasse um einen Prozentsatz (bis zu einem Monatsbezug 14
    Prozent, bis zu zwei 17, darüber 21; § 162 Abs 4 ASVG). Bei 2 400 Euro netto im Monat sind es 89,21
    statt 78,26 Euro täglich. -/
theorem frage_urlaubszuschuss :
    tagessatzDn { netto := 720000, tage := 92, sonderzahlungen := 300000, monatsbezug := 300000 } = some 8921 ∧
    tagessatzDn { netto := 720000, tage := 92 } = some 7826 := by
  decide

open MSchG.Entlassungsschutz in
/-- **Frage:** Mein Chef weiß nicht, dass ich schwanger bin, und entlässt mich wegen Zuspätkommens. Ist die
    Entlassung ohne Zustimmung des Gerichts gültig?
    **Antwort:** Nein, wenn Sie die Schwangerschaft dem Dienstgeber binnen fünf Arbeitstagen nach der Entlassung
    mitteilen und nachweisen (zum Nachweis unten): Dann ist die Entlassung ohne vorherige Zustimmung des Gerichts rechtsunwirksam (§ 12 Abs 1 und 4 MSchG;
    der Schutz hängt nicht von der Kenntnis ab, OGH RS0070716, mit der Mitteilungsobliegenheit analog § 10
    Abs 2, OGH RS0101984). Können Sie die Frist nicht einhalten, weil ein Grund entgegensteht, den Sie nicht zu vertreten haben (etwa weil Sie selbst noch nichts von der Schwangerschaft wissen; das Beispiel ist eine Anwendung),
    genügt die nachgeholte Mitteilung: „so ist die Bekanntgabe rechtzeitig, wenn sie unmittelbar nach Wegfall des Hinderungsgrundes nachgeholt wird.“ (§ 10 Abs 2 MSchG; für die Entlassung nach der Lesart des Modells analog).
    Schriftlich genügt die Aufgabe zur Post innerhalb der Frist (§ 10 Abs 2 Satz 2 MSchG). Zur Mitteilung gehört der Nachweis durch eine Bestätigung des Arztes über die Schwangerschaft oder die Vermutung der Schwangerschaft oder die Geburtsurkunde (§ 10 Abs 2 Satz 3 MSchG); beides ist nach OGH RS0111397 (zur Kündigung; für die Entlassung eine Analogie)
    Voraussetzung des Schutzes, muss aber nicht gleichzeitig geschehen; der Wortlaut sagt dagegen für die Einwendung innerhalb der Frist, „so hat
    sie gleichzeitig“ den Nachweis zu erbringen (Spannung, siehe `MSchG.Mutterschutz`). RS0070716 sagt noch, die Fristbestimmung des § 10 gelte bei Entlassung nicht; das Modell folgt der Mitteilungsobliegenheit nach RS0101984. Nachweis und Nachholung prüft das Modell nicht: Die Eingabe `nachgemeldet` meint die Mitteilung binnen fünf Arbeitstagen. Wird weder fristgerecht noch so nachgeholt mitgeteilt, ist die Entlassung insoweit wirksam; bei der Kündigung gilt § 10 Abs 2 unmittelbar. -/
theorem frage_entlassung :
    entlassung .schwanger .pflichtverletzung { kenntnis := false } = .rechtsunwirksam ∧
    entlassung .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false } = .wirksamOhneKenntnis ∧
    MSchG.Mutterschutz.kuendigung .schwanger false false false = .wirksamOhneKenntnis := by
  decide

open MSchG.Schutzfristen in
/-- **Frage:** Ich habe am 31. Oktober 2026 entbunden. Läuft die Viermonatsfrist des Kündigungsschutzes am
    28. Februar 2027 noch, am 1. März nicht mehr?
    **Antwort:** Ja, im Modell: am 28. Februar 2027 noch (Schutz, wenn dem Dienstgeber die Entbindung bekannt
    ist; die Kenntnis ist hier nicht Gegenstand, siehe `MSchG.Mutterschutz.kuendigung`), am 1. März nein, wenn keine Karenz in Anspruch genommen wird (bei Karenz erstreckt sich der Kündigungsschutz nach § 15 Abs 4 MSchG „bis zum Ablauf von vier Wochen nach Beendigung der Karenz“; siehe `MSchG.KarenzSchutz.karenzSchutz`). Der Schutz dauert „bis zum Ablauf von vier Monaten nach der Entbindung“ (§ 10
    Abs 1 MSchG); das Modell rechnet das Ende nach § 902 Abs 2 ABGB auf den entsprechenden Tag, im Februar auf
    dessen letzten Tag, also den 28. Februar 2027 (einschließlich). Ob die Gerichte den Tag so zählen oder einen
    Tag früher enden lassen, ist offen (Issue #99). Dass beide Zählungen des Schutzendes im Modell für jede gültige Entbindung und jeden gültigen Tag ab 2000 übereinstimmen,
    beweist `MSchG.SchutzfristenAllgemein.modul_gleich_tag`; dass die Grenze einschließlich ist, `MSchG.SchutzfristenAllgemein.schutz_gdw_tageszahl`. -/
theorem frage_schutzende_februar :
    geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    geschuetztNachEntbindungAm ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.Mutterschutz
