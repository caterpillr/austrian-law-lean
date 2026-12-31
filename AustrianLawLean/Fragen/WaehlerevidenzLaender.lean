import AustrianLawLean.BgldWEG.Eintragung
import AustrianLawLean.VlbgWKG.Eintragung

/-!
# Fragen: Wählerevidenz und Wählerkartei im Burgenland und in Vorarlberg

Beispielfragen an die Module `BgldWEG.Eintragung` und `VlbgWKG.Eintragung`. Die Antworten gelten für
die Fassung am 31. Dezember 2026 (Stichtage vor dem Geltungsbeginn der modellierten Fassung sind `offen`; siehe die Köpfe der Module)
und nur für die genannten Fälle. Die Bundes-Wählerevidenz hat eigene Fragen in `Fragen/Waehlerevidenz.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaehlerevidenzLaender

open AustrianLawLean.BgldWEG AustrianLawLean.VlbgWKG AustrianLawLean.Grundlagen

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

/-- **Frage:** Die Gemeindewahlbehörde hat Ihnen im Burgenland am 1. September 2026 ihre Entscheidung über Ihren Berichtigungsantrag
    zugestellt. Bis wann können Sie Beschwerde erheben?
    **Antwort:** Bis Dienstag, 15. September 2026, also innerhalb von zwei Wochen ab der Zustellung. Die Beschwerde muss schriftlich
    sein und bei der Gemeindewahlbehörde eingebracht werden. Wer zu spät kommt, verliert das Rechtsmittel (§ 7 Abs 1 Burgenländisches
    Wählerevidenz-Gesetz). -/
theorem frage_bgld_beschwerdefrist :
    BgldWEG.beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ = Wertung.Wertung.ja ∧
    BgldWEG.beschwerdeRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ = Wertung.Wertung.nein := by
  decide +kernel

end AustrianLawLean.Fragen.WaehlerevidenzLaender
