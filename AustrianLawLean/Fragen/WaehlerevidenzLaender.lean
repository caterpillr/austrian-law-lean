import AustrianLawLean.BgldWEG.Eintragung
import AustrianLawLean.VlbgWKG.Eintragung
import AustrianLawLean.OoeUWEVKV.Bauschbetrag

/-!
# Fragen: Wählerevidenz und Wählerkartei in Burgenland, Oberösterreich und Vorarlberg

Beispielfragen an die Module `BgldWEG.Eintragung`, `VlbgWKG.Eintragung` und `OoeUWEVKV.Bauschbetrag`. Die Antworten gelten für
die Fassung am 31. Dezember 2026 (Stichtage vor dem Geltungsbeginn der modellierten Fassung sind `offen`; siehe die Köpfe der Module)
und nur für die genannten Fälle. Die Bundes-Wählerevidenz hat eigene Fragen in `Fragen/Waehlerevidenz.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaehlerevidenzLaender

open AustrianLawLean.BgldWEG AustrianLawLean.VlbgWKG AustrianLawLean.OoeUWEVKV AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind Unionsbürgerin, wohnen im Burgenland nach § 17 Abs 2 der Gemeindewahlordnung und haben keinen Antrag gestellt.
    Werden Sie in die Gemeinde-Wählerevidenz aufgenommen?
    **Antwort:** Nein. Nach § 3 Abs 1 des Burgenländischen Wählerevidenz-Gesetzes werden Unionsbürger mit diesem Wohnsitz nur auf Antrag
    eingetragen. Mit Antrag wäre die Eintragung möglich, wenn die übrigen Voraussetzungen erfüllt sind. -/
theorem frage_bgld_union_ohne_antrag :
    BgldWEG.gemeindeVoraussetzungenUnion BgldWEG.musterUnionsbuerger ⟨2026, 3, 1⟩ (.abs2 false) = Wertung.Wertung.nein := by
  decide +kernel

/-- **Frage:** Sie sind am 1. Jänner 2010 geboren. Erfüllen Sie 2024 im Burgenland die Altersvoraussetzung für die Landes-Wählerevidenz?
    **Antwort:** Das ist offen. Das 14. Lebensjahr muss vor dem 1. Jänner 2024 vollendet sein, und bei einem Geburtstag am 1. Jänner
    hängt das von der Zählweise ab. Stehen Sie in der Bundes-Wählerevidenz der Gemeinde, werden Sie jedenfalls eingetragen
    (§ 2 Abs 1 Z 2 und Abs 2 Bgld. Wählerevidenz-Gesetz). -/
theorem frage_bgld_neujahr_offen :
    BgldWEG.vierzehnVorJahr ⟨2010, 1, 1⟩ 2024 = Wertung.Wertung.offen := by
  decide +kernel

/-- **Frage:** Sie sind am 2. Jänner 2010 geboren. Erfüllen Sie 2024 im Burgenland die Altersvoraussetzung für die Landes-Wählerevidenz?
    **Antwort:** Nein. Sie vollenden das 14. Lebensjahr nicht vor dem 1. Jänner 2024. Nur wenn Sie in der Bundes-Wählerevidenz der
    Gemeinde stehen, werden Sie trotzdem eingetragen (§ 2 Abs 1 Z 2 und Abs 2 Bgld. Wählerevidenz-Gesetz). -/
theorem frage_bgld_zweiter_jaenner_nein :
    BgldWEG.vierzehnVorJahr ⟨2010, 1, 2⟩ 2024 = Wertung.Wertung.nein := by
  decide +kernel

/-- **Frage:** Sie haben Vorarlberg am 1. März 2016 verlassen, weil Ihr Hauptwohnsitz ins Ausland verlegt wurde. Können Sie am 2. März 2026
    auf Antrag wieder in die Wählerkartei aufgenommen werden?
    **Antwort:** Nein. Nach § 3 Abs 2 lit b des Vorarlberger Wählerkartei-Gesetzes darf die Verlegung höchstens zehn Jahre zurückliegen.
    Am zehnten Jahrestag selbst, dem 1. März 2026, wäre die Aufnahme auf Antrag noch möglich. -/
theorem frage_vlbg_zehn_jahre :
    VlbgWKG.ehemaligeAufnahme VlbgWKG.musterLandesbuerger true true true ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = Wertung.Wertung.nein ∧
    VlbgWKG.ehemaligeAufnahme VlbgWKG.musterLandesbuerger true true true ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ = Wertung.Wertung.ja := by
  decide +kernel

/-- **Frage:** Die Gemeindewahlbehörde hat über Ihren Berichtigungsantrag mit Bescheid entschieden. Können Sie dagegen beim
    Landesverwaltungsgericht Beschwerde erheben?
    **Antwort:** Nein. Nach § 10 Abs 4 des Vorarlberger Wählerkartei-Gesetzes ist gegen einen Bescheid nach § 10 Abs 2 eine Beschwerde
    an das Landesverwaltungsgericht nicht zulässig. Im Burgenland ist das anders geregelt (§ 7 Abs 1 des Burgenländischen Gesetzes). -/
theorem frage_vlbg_keine_beschwerde : VlbgWKG.beschwerdeZulaessig = Wertung.Wertung.nein := rfl

/-- **Frage:** Bekommt eine Gemeinde in Oberösterreich mit 1 000 am Jahresende erfassten Personen in der Unionsbürger-Wählerevidenz
    einen Bauschbetrag von 2 180 Euro?
    **Antwort:** Ja. Nach § 1 der Verordnung beträgt der Bauschbetrag 2,18 Euro je erfasster Person am Jahresende, also 2 180 Euro.
    Die Verordnung sieht vor, dass die Hälfte der Kosten so ersetzt wird; die Kosten selbst sind im Modell nicht berechnet. -/
theorem frage_ooe_bauschbetrag : bauschbetragCent 1000 = 218000 := bauschbetrag_tausend

end AustrianLawLean.Fragen.WaehlerevidenzLaender
