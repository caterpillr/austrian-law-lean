import AustrianLawLean.NOeLWO.Waehlerverzeichnis
import AustrianLawLean.NOeLWO.Wahlvorschlag
import AustrianLawLean.NOeLWO.Stimmabgabe
import AustrianLawLean.NOeLWO.Stimmzettel

/-!
# Fragen: Wählen und kandidieren bei der Landwirtschaftskammerwahl in Niederösterreich

Beispielfragen an die Module zur NÖ Landwirtschaftskammer-Wahlordnung 2018 (Wählerverzeichnis, Wahlvorschläge, Wahlkarte,
Stimmzettel). Die Tage sind Rechenbeispiele für einen Wahltag am 3. März 2030 und einen Stichtag am 4. Dezember 2029; die wirklichen
Tage setzt die Landesregierung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandwirtschaftskammerwahlNOe

open AustrianLawLean.Grundlagen AustrianLawLean.NOeLWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie stehen nicht im abgeschlossenen Wählerverzeichnis der Landwirtschaftskammerwahl in Niederösterreich. Dürfen Sie
    trotzdem wählen?
    **Antwort:** Nein. Nur wer im abgeschlossenen Verzeichnis steht, darf teilnehmen (§ 27 Abs 1 NÖ LWO 2018). -/
theorem lwo_frage_nicht_im_verzeichnis : Verzeichnis.teilnahme .ja false = .nein := by
  decide

/-- **Frage:** Sie wollen in Niederösterreich die Wahlkarte für die Landwirtschaftskammerwahl telefonisch bestellen. Geht das?
    **Antwort:** Nein. Ein Antrag geht schriftlich (auch per E-Mail) oder mündlich bei der Gemeinde, nicht am Telefon
    (§ 44 Abs 1 NÖ LWO 2018). -/
theorem lwo_frage_wahlkarte_telefon :
    Stimmabgabe.antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 1⟩ 600 .telefonisch true true = some false := by
  decide +kernel

/-- **Frage:** Ihre Gemeinde in Niederösterreich ist in Wahlsprengel eingeteilt. Ihre Wahlkarte für die Landwirtschaftskammerwahl kommt am
    Wahltag erst um 8 Uhr mit der Post bei der Gemeindewahlbehörde an, die nicht Ihre Sprengelwahlbehörde ist. Zählt Ihre Stimme?
    **Antwort:** Nein. Bei der Gemeindewahlbehörde muss die Karte bis 6:30 Uhr am Wahltag sein. Bis zum Wahlschluss zählt sie nur, wenn sie
    bei Ihrer Sprengelwahlbehörde einlangt (§ 56 Abs 2 und 4 NÖ LWO 2018). -/
theorem lwo_frage_wahlkarte_spaet :
    Stimmabgabe.rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 480 .gemeinde 720 = some false ∧
      Stimmabgabe.rechtzeitigEingelangt ⟨2030, 3, 3⟩ ⟨2030, 3, 3⟩ 480 .eigenerSprengel 720 = some true := by
  decide +kernel

/-- **Frage:** Sie haben auf Ihrer Wahlkarte zur Landwirtschaftskammerwahl in Niederösterreich nicht unterschrieben. Zählt die Briefwahlstimme?
    **Antwort:** Nein. Ohne die eidesstattliche Erklärung durch Sie selbst ist die Briefwahl nichtig (§ 56 Abs 4 Z 1 NÖ LWO
    2018). -/
theorem lwo_frage_ohne_unterschrift :
    Stimmabgabe.nichtig ⟨2030, 3, 3⟩ { Stimmabgabe.musterKarte with erklaerungVomWahlberechtigten := false } true = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben Ihre Wahlkarte zur Landwirtschaftskammerwahl in Niederösterreich verloren. Bekommen Sie eine neue?
    **Antwort:** Nein. Duplikate für verlorene oder unbrauchbar gewordene Wahlkarten werden nicht ausgestellt
    (§ 44 Abs 4 NÖ LWO 2018). -/
theorem lwo_frage_wahlkarte_verloren : Stimmabgabe.duplikatZulaessig true = false := by
  decide

/-- **Frage:** Auf einem Stimmzettel zur Landwirtschaftskammerwahl in Niederösterreich haben Sie zwei Listen angekreuzt. Zählt Ihre
    Stimme?
    **Antwort:** Nein. Wer zwei oder mehr Listen anzeichnet, gibt einen ungültigen Stimmzettel ab (§ 60 Abs 1 Z 4 NÖ LWO 2018). -/
theorem lwo_frage_zwei_kreuze :
    Stimmzettel.stimme ⟨2030, 3, 3⟩ [{ Stimmzettel.musterZettel 1 with markiert := [1, 2] }] = some .ungueltig := by
  decide +kernel

/-- **Frage:** Ihre Liste will in Niederösterreich für die Landes-Landwirtschaftskammer kandidieren und ist dort nicht vertreten. Sie
    haben 39 Unterschriften. Genügt das?
    **Antwort:** Nein. Für den Landeswahlvorschlag sind wenigstens 40 Unterschriften von Wahlberechtigten nötig (§ 28 Abs 2 NÖ LWO
    2018). -/
theorem lwo_frage_neununddreissig :
    Vorschlag.nichtEingebracht ⟨false, 5, 5, 39, false⟩ (Vorschlag.unterschriftenErforderlich .land false (1, 1)) = true := by
  decide

/-- **Frage:** Sie wollen in Niederösterreich das Wählerverzeichnis der Landwirtschaftskammerwahl berichtigen lassen, haben aber noch nicht
    alle Belege. Muss Ihr Antrag trotzdem entgegengenommen werden?
    **Antwort:** Ja. Auch mangelhaft belegte Anträge sind entgegenzunehmen und weiterzuleiten. Ob der Antrag ohne Belege Erfolg hat, ist
    damit nicht gesagt (§ 20 Abs 3 NÖ LWO 2018). -/
theorem lwo_frage_belege : Verzeichnis.entgegenzunehmen false = true := by
  decide

end AustrianLawLean.Fragen.LandwirtschaftskammerwahlNOe
