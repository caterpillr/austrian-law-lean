import AustrianLawLean.KtnWBFG.Baubeginn

/-!
# Fragen: Wohnbauförderung in Kärnten, vom Antrag bis zum Bau

Alltagsfragen zu den §§ 1, 8, 11, 43 und 44 des Kärntner Wohnbauförderungsgesetzes 2017. Die Antworten gelten im Modell (siehe die
Dateiköpfe) und für Vorhaben, deren Förderung nach dem 1. Jänner 2018 beantragt wurde. Keine Rechtsauskunft. Siehe README.
Abweichungen eines Förderungsprogramms aus Bundesmitteln (§ 2a Abs 1, vom 27. Juni 2024 bis 31. Dezember 2026) sind nicht
berücksichtigt.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungKaerntenBau

open AustrianLawLean.KtnWBFG
open AustrianLawLean.KtnWBFG.Baubeginn

/-- **Frage:** Sie haben in Kärnten die Wohnbauförderung für Ihr Eigenheim beantragt, die Zusicherung aber noch nicht angenommen. Dürfen
    Sie schon zu bauen beginnen?
    **Antwort:** Nein. Vor der Annahme der Zusicherung dürfen Sie nur beginnen, wenn das Land dem vorzeitigen Baubeginn schriftlich
    zugestimmt hat (§ 43 K-WBFG 2017). -/
theorem frage_bauen_vor_zusicherung :
    baubeginn .abschnittZwei musterUnterlagen false none true .nein true ⟨2026, 5, 4⟩ = some .verboten := by decide

/-- **Frage:** Das Land Kärnten hat Ihnen schriftlich den vorzeitigen Baubeginn erlaubt. Bekommen Sie damit sicher die Förderung?
    **Antwort:** Nein. Aus dieser Zustimmung folgt kein Anspruch auf die Förderung (§ 43 Abs 4 K-WBFG 2017). -/
theorem frage_zustimmung_kein_anspruch :
    anspruchAusZustimmung true true ⟨2026, 5, 4⟩ = some false := by decide

/-- **Frage:** Sie wollen in Kärnten eine neue, eigenständige Ölheizung einbauen. Kann die Wohnbauförderung das bezahlen?
    **Antwort:** Nein. Seit 1. Jänner 2025 darf die Installation eigenständiger Heizungen mit fossilen Brennstoffen nicht gefördert
    werden (§ 1 Abs 2 Z 11 K-WBFG 2017). -/
theorem frage_oelheizung_foerderung :
    Grundsaetze.heizungFoerderbar true true ⟨2026, 5, 4⟩ = some false := by decide

/-- **Frage:** Können Sie Ihre zugesicherte Kärntner Wohnbauförderung an Ihre Bank verpfänden?
    **Antwort:** Nein. Über den Anspruch aus der Förderungszusicherung können Sie zu Lebzeiten weder durch Verpfändung noch durch Abtretung
    verfügen, und Gläubiger können ihn nicht pfänden (§ 44 Abs 2 K-WBFG 2017). -/
theorem frage_foerderung_verpfaenden :
    zugriffMoeglich .verpfaendung true ⟨2026, 5, 4⟩ = some false ∧
    zugriffMoeglich .abtretung true ⟨2026, 5, 4⟩ = some false ∧
    zugriffMoeglich .exekutionDurchDritte true ⟨2026, 5, 4⟩ = some false := by decide

/-- **Frage:** Haben Sie in Kärnten ein Recht darauf, dass Ihr Förderungskredit vor der Sicherstellung im Grundbuch ausgezahlt wird?
    **Antwort:** Nein. Ausgezahlt wird erst nach der Sicherstellung im Grundbuch, nach Maßgabe der Budgetmittel und nach dem
    Baufortschritt (§ 8 Abs 3 K-WBFG 2017). Ob eine Treuhanderklärung eines Notars oder Rechtsanwalts (§ 11 Abs 4) dafür
    genügt, sagt das Gesetz nicht. -/
theorem frage_auszahlung_ohne_grundbuch :
    Grundsaetze.auszahlungGehindert false true true true ⟨2026, 5, 4⟩ = some true := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungKaerntenBau
