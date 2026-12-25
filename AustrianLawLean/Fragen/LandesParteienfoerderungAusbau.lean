import AustrianLawLean.KtnPFG.Raten
import AustrianLawLean.KtnPFG.Wahlwerbung
import AustrianLawLean.SbgPFG.Verwendung
import AustrianLawLean.SbgPFG.Fraktionen
import AustrianLawLean.VbgPFG.Wahl
import AustrianLawLean.VbgPFG.Sanktionen

/-!
# Fragen: Landesparteienförderung, Wahlwerbung, Rückzahlung und Fraktionen

Beispielfragen an die Module `KtnPFG`, `SbgPFG` und `VbgPFG`. Die Antworten gelten im Modell (siehe die Dateiköpfe), mit den
Eingaben, die die Fragen selbst nennen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesParteienfoerderungAusbau

open AustrianLawLean.Grundlagen

open AustrianLawLean.KtnPFG.Wahlwerbung in
/-- **Frage:** Eine Kärntner Landtagspartei gibt bei der Wahl 2023 insgesamt 500 001 Euro für Wahlwerbung aus, ohne Personenwerbung.
Ist die Höchstsumme eingehalten?
**Antwort:** Nein, die Grenze war 500 000 Euro (§ 5 Abs 1 K-PFG, Fassung vor der Valorisierung ab 20. Oktober 2026). -/
theorem ktn_500001_ueber :
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[50000100], []⟩ = some false := by
  decide +kernel

open AustrianLawLean.KtnPFG.Wahlwerbung in
/-- **Frage:** Die Höchstsumme wird überschritten, der Bericht aber rechtzeitig vorgelegt. Kann die Partei trotzdem das Antragsrecht
auf die Förderung für ein Jahr verlieren?
**Antwort:** Ja, nach VfGH B 1302/2013 (zur damaligen Fassung); der Wortlaut des § 5 Abs 4 nennt nur eine Verpflichtung (siehe
Spannung im Modulkopf). -/
theorem ktn_verlust_trotz_bericht : antragsrechtVerloren true .ja = .ja := by
  decide

open AustrianLawLean.KtnPFG.Raten in
/-- **Frage:** Die Partei scheidet bei der Landtagswahl am 5. März 2023 aus dem Kärntner Landtag aus. Bekommt sie die am 1. Jänner
2023 fällige Rate?
**Antwort:** Ja, mit den bisherigen Mitgliedern (Rate vor dem Wahltag, § 3 Abs 7); die nach der Wahl fälligen Raten nicht (§ 3 Abs 8). -/
theorem ktn_ausscheiden_rate_davor :
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 1, 1⟩ = some 2 ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 4, 1⟩ = some 0 := by
  decide +kernel

open AustrianLawLean.SbgPFG.Verwendung in
/-- **Frage:** Ein Spender gibt einer Salzburger Landtagspartei in einem Jahr 2 000 Euro. Kommt die Spende auf die Spendenliste nach
§ 6 Abs 1?
**Antwort:** Ja, der Jahresbetrag liegt zwischen 500 und 3 500 Euro. -/
theorem sbg_spende_2000 : spendenlistePflicht ⟨2026, 1, 1⟩ 200000 = some .ja := by
  decide +kernel

open AustrianLawLean.SbgPFG.Verwendung in
/-- **Frage:** Ist genau 500 Euro Jahresspende auf die Liste zu setzen?
**Antwort:** Offen: ‚zwischen 500 und 3.500 €‘ sagt nicht, ob die Grenzbeträge dazugehören. -/
theorem sbg_spende_500_offen : spendenlistePflicht ⟨2026, 1, 1⟩ 50000 = some .offen := by
  decide +kernel

open AustrianLawLean.SbgPFG.Fraktionen in
/-- **Frage:** Ein Klub im Salzburger Landtag hat sechs Mitglieder, eines davon aufgenommen. Beträgt der Monatsbetrag 2026 für die
anderen fünf 12 769 Euro?
**Antwort:** Ja, fünf mal 2 553,80 Euro (§ 10 Abs 2); für 2025 und ab 2029 gibt das Modell wegen der Wertsicherung keinen Betrag. -/
theorem sbg_klub_sechs : monatsbetragCent 2026 6 1 = some 1276900 := by
  decide

open AustrianLawLean.VbgPFG.Wahl in
/-- **Frage:** Eine Vorarlberger Fraktion mit zwei Mitgliedern ist nicht in der Landesregierung. Bekommt sie 370 % der
Berechnungsgrundlage?
**Antwort:** Nein, mit ein oder zwei Mitgliedern je 27 % (hier 54 %); 370 % gilt erst ab drei Mitgliedern (§ 7 Abs 2). -/
theorem vbg_zwei_mitglieder_54 : prozent 2 false = some 54 := by
  decide

open AustrianLawLean.VbgPFG.Sanktionen in
/-- **Frage:** Eine Partei weist Mitgliedsbeiträge von 4 340 Euro nicht gesondert aus (2023), nennt sie aber an anderer Stelle des
Berichts. Sind 13 020 Euro zurückzuzahlen?
**Antwort:** Ja, das Dreifache (§ 12 Abs 1 lit e), ohne Ermessen nach LVwG Vorarlberg 22. 4. 2026, LVwG-381-3/2025. -/
theorem vbg_mitgliedsbeitraege_13020 :
    rueckzahlung ⟨2023, 12, 31⟩ (.nichtAusgewiesen 434000) = some 1302000 := by
  decide +kernel

end AustrianLawLean.Fragen.LandesParteienfoerderungAusbau
