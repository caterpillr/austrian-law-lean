import AustrianLawLean.VlbgSchulerhaltungsG.Beitraege
import AustrianLawLean.VlbgSchulerhaltungsG.Verfahren

/-!
# Fragen: Vorarlberger Schulerhaltungsgesetz (Schulerhaltungsbeiträge)

Beispielfragen an `VlbgSchulerhaltungsG/Beitraege.lean` (§§ 20, 21) und `VlbgSchulerhaltungsG/Verfahren.lean` (§ 22).
Die Antworten setzen voraus, was die Frage nennt (siehe die Köpfe der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VlbgSchulerhaltung

open AustrianLawLean.VlbgSchulerhaltungsG.Beitraege
open AustrianLawLean.VlbgSchulerhaltungsG.Verfahren

/-- **Frage:** Sie rechnen für eine Gemeinde in Vorarlberg: Sie ist beitragspflichtig, 100 von 400 Schülern einer Gemeindeschule
    haben bei Ihnen den Hauptwohnsitz, der Beitrag wurde Ihnen rechtzeitig bekannt gegeben, und eine Vereinbarung über die Kosten
    gibt es nicht. Der Betriebsaufwand 2026 beträgt nach
    Abzug der Einnahmen 10 000 Euro. Müssen Sie ein Viertel davon tragen?
    **Antwort:** Ja, 2 500 Euro, nach der Zahl der Schüler am 1. Februar (§ 21 Abs 2 Vorarlberger Schulerhaltungsgesetz). -/
theorem frage_betriebsanteil_hauptwohnsitz : betriebsanteil 1000000 muster = some ⟨100000000, 400⟩ := by decide

/-- **Frage:** Ein Kind aus Ihrer Vorarlberger Gemeinde besucht mit sonderpädagogischem Förderbedarf eine Schule außerhalb Ihres
    Schulsprengels, und die Behörde hat dem nie ausdrücklich zugestimmt, Sie haben aber früher immer gezahlt. Sind Sie deshalb
    beitragspflichtig?
    **Antwort:** Nein, eine bloß gelebte Praxis ersetzt die Zustimmung nicht; seit September 2021 muss sie mit Bescheid erteilt
    sein (§ 20 Abs 5 Vorarlberger Schulerhaltungsgesetz). -/
theorem frage_zustimmung_praxis :
    beitragspflichtig 2026 ⟨false, false, false, .foerderbedarf true true .ja .konkludent⟩ = .nein := by decide

/-- **Frage:** Die Schulsitzgemeinde in Vorarlberg hat Ihrer Gemeinde die Zahlungsaufforderung für 2026 erst am 2. März 2027
    zugestellt; eine Vereinbarung gibt es nicht. Müssen Sie noch zahlen?
    **Antwort:** Nein, sie hätte binnen zwei Monaten nach Jahresende bekannt geben müssen; der Anspruch ist verfallen
    (§ 22 Abs 2 Vorarlberger Schulerhaltungsgesetz). -/
theorem frage_verspaetete_aufforderung :
    anspruchVerfallen .keine 2026 { musterAufforderung with zustellung := ⟨2027, 3, 2⟩ } = .ja := by decide +kernel

/-- **Frage:** Die Zahlungsaufforderung für 2026 ist Ihrer Vorarlberger Gemeinde am Montag, dem 1. März 2027, zugegangen. Ist das
    noch rechtzeitig?
    **Antwort:** Das ist offen. Die zwei Monate enden an einem Sonntag, und das Gesetz sagt nicht, ob sich die Frist auf den Montag
    verschiebt (§ 22 Abs 1 Vorarlberger Schulerhaltungsgesetz). -/
theorem frage_bekanntgabe_sonntag :
    bekanntgabeRechtzeitig 2026 { musterAufforderung with zustellung := ⟨2027, 3, 1⟩ } = .offen := by decide +kernel

/-- **Frage:** Sie halten den Beitrag, den eine Vorarlberger Schulerhalterin Ihrer Gemeinde am 15. Februar 2027 zugestellt hat, für
    falsch. Können Sie sich am 16. März 2027 noch mit Einwendungen dagegen wehren?
    **Antwort:** Nein, die Einwendungen waren binnen einem Monat beim Schulerhalter zu erheben, also bis 15. März
    (§ 22 Abs 3 Vorarlberger Schulerhaltungsgesetz). -/
theorem frage_einwendungen_verspaetet : einwendungenRechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.VlbgSchulerhaltung
