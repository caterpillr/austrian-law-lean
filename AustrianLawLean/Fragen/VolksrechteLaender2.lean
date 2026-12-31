import AustrianLawLean.BgldVolksbegehrensG.Verfahren
import AustrianLawLean.BgldVolksbefragungsG.Verfahren
import AustrianLawLean.SlbgVolksbefragungsG.Verfahren

/-!
# Fragen: Volksbefragung und Volksbegehren in Burgenland und Salzburg

Keine Rechtsauskunft. Siehe README.

Beispielfragen an die Module `BgldVolksbegehrensG`, `BgldVolksbefragungsG` und `SlbgVolksbefragungsG`. Die Antworten gelten im Modell
nach der Fassung vom 31. Dezember 2026 und unter den Annahmen der jeweiligen Dateiköpfe. Die Wiener und niederösterreichischen Gesetze
dieses Themas sind noch nicht formalisiert.
-/

namespace AustrianLawLean.Fragen.VolksrechteLaender2

/-! ## Burgenland: Volksbegehren -/

/-- **Frage:** Ich möchte in Burgenland ein Volksbegehren starten. Reichen 2 000 Unterschriften für den Antrag?
    **Antwort:** Ja. Der Antrag muss von mindestens 2 000 wahlberechtigten Personen unterzeichnet sein (§ 3 Abs 2 Bgld. Volksbegehrensgesetz). -/
theorem frage_bgld_volksbegehren_antrag :
    AustrianLawLean.BgldVolksbegehrensG.antragZahlReicht 2000 = true := by
  decide

/-- **Frage:** Die Eintragungsfrist für ein burgenländisches Volksbegehren soll am 1. März 2027 beginnen. Darf die Verordnung am 4. Jänner 2027 kundgemacht werden?
    **Antwort:** Ja. Die Frist darf frühestens acht Wochen nach der Kundmachung beginnen (§ 7 Abs 1 Bgld. Volksbegehrensgesetz); der
    1. März 2027 ist genau acht Wochen nach dem 4. Jänner 2027. Beginnt die Frist schon am 28. Februar 2027, wäre das nicht zulässig. -/
theorem frage_bgld_volksbegehren_eintragungsfrist :
    AustrianLawLean.BgldVolksbegehrensG.eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.BgldVolksbegehrensG.eintragungsfristZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 28⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Burgenland haben zehn Gemeinden einstimmig gleichlautende Gemeinderatsbeschlüsse für ein Volksbegehren gefasst. Reicht diese Zahl?
    **Antwort:** Ja, die Zahl genügt. Die Beschlüsse müssen außerdem einen Gesetzesentwurf enthalten und innerhalb von sechs Monaten beim
    Präsidenten des Landtages einlangen, und der Vorschlag darf keine negativen finanziellen Auswirkungen auf das Land haben (§ 1 Abs 3 und 4
    Bgld. Volksbegehrensgesetz). -/
theorem frage_bgld_volksbegehren_gemeinden :
    AustrianLawLean.BgldVolksbegehrensG.gemeindeWegErfuellt 10 10 = true := by
  decide

/-! ## Burgenland: Volksbefragung -/

/-- **Frage:** Ich bin 16 Jahre alt, am 25. April 2027 findet in Burgenland eine Volksbefragung statt. Darf ich teilnehmen?
    **Antwort:** Ja, wenn ich am Stichtag das Landtagswahlrecht habe. Ich habe das 16. Lebensjahr am Abstimmungstag vollendet, und der
    25. April 2027 ist ein Sonntag, also ein zulässiger Abstimmungstag (§ 8 Abs 1 und § 7 Abs 2 lit a Bgld. Volksbefragungsgesetz). -/
theorem frage_bgld_volksbefragung_sechzehn :
    AustrianLawLean.BgldVolksbefragungsG.stimmberechtigt
      (AustrianLawLean.BgldVolksbefragungsG.alterAmAbstimmungstag ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩) true = .ja ∧
    AustrianLawLean.BgldVolksbefragungsG.abstimmungstagZulaessig ⟨2027, 4, 25⟩ false false = true := by
  decide +kernel

/-- **Frage:** Ich habe bei einer burgenländischen Volksbefragung bei einer Frage „ja“ und „nein“ angekreuzt. Wie wird meine Stimme gezählt?
    **Antwort:** Die Frage ist ungültig beantwortet und zählt für keine der beiden Antworten (§ 14 Abs 1 Z 4 Bgld. Volksbefragungsgesetz). -/
theorem frage_bgld_volksbefragung_ja_nein :
    AustrianLawLean.BgldVolksbefragungsG.ergebnisEinerFrage true true = none := by
  decide

/-! ## Salzburg: Volksbefragung -/

/-- **Frage:** Reichen in Salzburg 10 000 Antragsberechtigte für einen Antrag auf Volksbefragung?
    **Antwort:** Ja, als Antragsweg genügt dieses Quorum (§ 3 Abs 1 Z 2 lit b Salzburger Volksbefragungsgesetz); die anderen Wege sind Alternativen. Die Zulässigkeit stellt die Landeswahlbehörde mit Bescheid fest (§ 8 Abs 2). -/
theorem frage_slbg_volksbefragung_antrag :
    AustrianLawLean.SlbgVolksbefragungsG.antragsWegErfuellt 36 0 10000 0 0 = true := by
  decide

/-- **Frage:** Eine Unterstützung wurde am 2. Jänner 2027 bestätigt. Zählt sie noch, wenn der Antrag am 2. Juli 2027 eingebracht wird?
    **Antwort:** Ja. Die Bestätigung darf höchstens sechs Monate vor der Einbringung liegen (§ 7 Abs 2 lit b Salzburger Volksbefragungsgesetz);
    am 3. Juli 2027 zählt sie nicht mehr. -/
theorem frage_slbg_volksbefragung_unterstuetzung :
    AustrianLawLean.SlbgVolksbefragungsG.unterstuetzungZaehlt ⟨2027, 1, 2⟩ ⟨2027, 7, 2⟩ = some true ∧
    AustrianLawLean.SlbgVolksbefragungsG.unterstuetzungZaehlt ⟨2027, 1, 2⟩ ⟨2027, 7, 3⟩ = some false := by
  decide

/-- **Frage:** Darf eine Volksbefragung in Salzburg sechs Fragen enthalten?
    **Antwort:** Nein. Die Zahl von fünf Fragen darf nicht überschritten werden (§ 7 Abs 5 Salzburger Volksbefragungsgesetz). -/
theorem frage_slbg_volksbefragung_fuenf_fragen :
    AustrianLawLean.SlbgVolksbefragungsG.hoechstensFuenf 6 = false := by
  decide

end AustrianLawLean.Fragen.VolksrechteLaender2
