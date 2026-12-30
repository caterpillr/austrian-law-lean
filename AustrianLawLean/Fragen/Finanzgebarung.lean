import AustrianLawLean.KtnSpvG.Gesetz
import AustrianLawLean.VbgSpekVG.Gesetz
import AustrianLawLean.OoeFGSVG.Gesetz

/-!
# Fragen: Finanzgebarung der Länder und Gemeinden (Kärnten, Vorarlberg, Oberösterreich)

Beispielfragen an die Module `KtnSpvG.Gesetz`, `VbgSpekVG.Gesetz` und `OoeFGSVG.Gesetz`. Die Antworten gelten für die Fassung am
31. Dezember 2026 (Stichtage im Kopf der Module). Beträge und Nominale sind in Cent, Anteile in ganzen Prozent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Finanzgebarung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ihre Gemeinde in Kärnten will einen Kredit in Schweizer Franken aufnehmen, weil der Zinssatz niedriger ist. Darf sie das?
    **Antwort:** Nein. Kredite müssen auf Euro lauten, und Geschäfte in fremder Währung sind ganz verboten (§§ 4 und 7 K-SpvG). -/
theorem frage_kaernten_fremdwaehrung :
    AustrianLawLean.KtnSpvG.Gesetz.waehrungSteht false = nein ∧
    AustrianLawLean.KtnSpvG.Gesetz.fremdwaehrungSteht true = nein := by
  decide

/-- **Frage:** Eine Einrichtung in Kärnten hat einen Kredit über 100.000 Euro und will ihn mit einem Zinstausch über 101.000 Euro absichern. Geht das?
    **Antwort:** Nein. Das Absicherungsgeschäft darf zu keinem Zeitpunkt höher sein als der Kredit selbst (§ 5 Abs 2 K-SpvG). -/
theorem frage_kaernten_nominal :
    AustrianLawLean.KtnSpvG.Gesetz.derivatSteht
      { AustrianLawLean.KtnSpvG.Gesetz.beispielSwap with nominale := [(10000000, 10000000), (10100000, 10000000)] } = nein := by
  decide

/-- **Frage:** Muss Ihre Gemeinde in Kärnten ihren Bericht über Finanzgeschäfte bis 31. Mai abgeben?
    **Antwort:** Nein. Für Gemeinden nennt das Gesetz keinen solchen Termin: Sie weisen die Angaben in einer Beilage zum Rechnungsabschluss aus und leiten sie mit ihm an die Landesregierung weiter (§ 12 Abs 6 K-SpvG). -/
theorem frage_kaernten_bericht :
    AustrianLawLean.KtnSpvG.Gesetz.berichtRechtzeitig .gemeinde 2025 { jahr := 2026, monat := 5, tag := 31 } = none := by
  decide

/-- **Frage:** Ihre Gemeinde in Kärnten hat 3.000 Einwohner und nimmt nur Bankkredite auf. Braucht sie für die Prüfung zwei Personen?
    **Antwort:** Nein. Gemeinden unter 5.000 Einwohnern sind ausgenommen, solange sie nur solche einfachen Geschäfte machen (§ 3 der Durchführungsverordnung 2021). -/
theorem frage_kaernten_vier_augen :
    AustrianLawLean.KtnSpvG.Gesetz.dvAusnahme
      { traeger := .gemeinde, einwohner := 3000, geschaefte := [.darlehenMarktOderLeasing], marktTransaktionenImJahr := 2,
        vorabGenehmigt := false, zeitnahBerichtet := false } { jahr := 2026, monat := 1, tag := 1 } = ja := by
  decide

/-- **Frage:** Ihre Gemeinde in Vorarlberg will einen Kredit aufnehmen, um das Geld anzulegen. Darf sie das?
    **Antwort:** Nein. Kredite dürfen nicht zum Zweck der Veranlagung aufgenommen werden (§ 4 Abs 2 Vorarlberger Spekulationsverbotsgesetz). -/
theorem frage_vorarlberg_zweck :
    AustrianLawLean.VbgSpekVG.Gesetz.darlehenZweckSteht true = nein := by
  decide

/-- **Frage:** Ihre Gemeinde in Vorarlberg will in einen Euro-Mischfonds investieren, der zu 69 Prozent aus gut bewerteten Euro-Anleihen und zu 31 Prozent aus Aktien besteht. Darf sie das?
    **Antwort:** Nein. Mindestens 70 Prozent müssen gut bewertete Euro-Anleihen sein, der Rest Aktien. Anderes gälte nur, wenn die Landesregierung eine solche Form mit Verordnung zulässt (§ 6 Vorarlberger Spekulationsverbotsgesetz). -/
theorem frage_vorarlberg_fonds :
    AustrianLawLean.VbgSpekVG.Gesetz.veranlagungSteht .gemischterFonds
      { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 69, aktienProzent := 31 } offen { jahr := 2026, monat := 12, tag := 30 } = nein ∧
    AustrianLawLean.VbgSpekVG.Gesetz.veranlagungSteht .gemischterFonds
      { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, anleihenLitBProzent := 70, aktienProzent := 30 } offen { jahr := 2026, monat := 12, tag := 30 } = ja := by
  decide

/-- **Frage:** Ihre kleine Gemeinde in Vorarlberg hat zu wenig Fachleute und will einen Zinstausch ohne zweiten Prüfer und ohne Gutachten abschließen. Geht das?
    **Antwort:** Nein. Ohne zweite Prüfperson geht ein Zinstausch nur, wenn ein schriftliches, unabhängiges Gutachten vorliegt (§ 8 Abs 2 Vorarlberger Spekulationsverbotsgesetz). -/
theorem frage_vorarlberg_gutachten :
    AustrianLawLean.VbgSpekVG.Gesetz.vierAugenAusnahme
      { istLand := false, zuWenigPersonen := ja, unverhaeltnismaessig := ja, geschaefte := [⟨.sonstig, nein⟩] } = nein := by
  decide

/-- **Frage:** Ihre Gemeinde in Oberösterreich will Geld auf einem Sichtkonto in US-Dollar halten. Ist das erlaubt?
    **Antwort:** Nein. Spar-, Sicht- und Termineinlagen sind nur in Euro zulässig (§ 6 Abs 1 Z 1 Oö. FGSVG). -/
theorem frage_ooe_einlage :
    AustrianLawLean.OoeFGSVG.Gesetz.veranlagungSteht .einlagen
      { euro := false, gutesRating := offen, ohneWaehrungsrisiko := true, gebietskoerperschaft := false } offen
      { jahr := 2026, monat := 12, tag := 30 } = nein := by
  decide

/-- **Frage:** Darf Ihre Gemeinde in Oberösterreich heute Bundesschatzscheine kaufen?
    **Antwort:** Ja. Seit 12. Mai 2026 lässt eine Verordnung Veranlagungen bei der Republik in Form von Bundesschatzscheinen zu (§ 1 Oö. Bundesschatz-Veranlagungsverordnung). Die Finanzgebarung muss trotzdem risikoarm sein und vor dem Kauf wie jedes Geschäft geprüft werden (§§ 3 und 8 Oö. FGSVG). -/
theorem frage_ooe_bundesschatz :
    AustrianLawLean.OoeFGSVG.Gesetz.veranlagungSteht .bundesschatz
      { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, gebietskoerperschaft := false } nein
      { jahr := 2026, monat := 12, tag := 30 } = ja := by
  decide

end AustrianLawLean.Fragen.Finanzgebarung
