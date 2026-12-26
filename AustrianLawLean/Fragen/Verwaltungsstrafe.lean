import AustrianLawLean.VStG.TatStrafe2
import AustrianLawLean.VStG.Festnahme34b
import AustrianLawLean.VStG.Sicherheit37
import AustrianLawLean.VStG.Beschuldigte32a
import AustrianLawLean.VStG.Rechtfertigung40

/-!
# Fragen: Polizei, Strafe und Verfahren im Verwaltungsstrafrecht

Beispielfragen zum Verwaltungsstrafgesetz 1991 (Festnahme, Sicherheit, Trunkenheit, Freiheitsstrafe, Beratung, Entscheidung ohne Anhörung).
Die Antworten gelten im Modell (siehe Dateikopf der Module); Wertungen wie „frische Tat“ oder „geringfügig“ sind dort Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsstrafe

/-! ## Festnahme -/

open AustrianLawLean.VStG.Festnahme34b AustrianLawLean.Grundlagen.Wertung in
/-- **Frage:** Die Polizei hat Sie nicht bei der Tat erwischt. Darf sie Sie trotzdem wegen einer Verwaltungsübertretung festnehmen?
    **Antwort:** Nein. § 35 VStG verlangt, dass Sie auf frischer Tat betreten werden. Daran ändert auch ein Fluchtverdacht nichts. Gesetzlich
    besonders geregelte Fälle sind hier nicht gerechnet. -/
theorem frage_festnahme_ohne_frische_tat (b : Betretung) (h : b.frischeTat = .nein) : festnahmeErlaubt b = .nein :=
  festnahme_braucht_frische_tat b h

open AustrianLawLean.VStG.Festnahme34b in
/-- **Frage:** Sie wurden festgenommen. Darf die Behörde Sie länger als 24 Stunden festhalten?
    **Antwort:** Nein. Nach genau 24 Stunden ist die Anhaltung noch zulässig, eine Minute später nicht mehr, auch wenn der Grund noch besteht
    (§ 36 Abs 1 VStG). Fällt der Grund vorher weg, sind Sie sofort freizulassen. -/
theorem frage_anhaltung_24_stunden :
    anhaltung 0 1440 .nein = .uebergeben ∧ anhaltung 0 1441 .nein = .zuLang ∧ anhaltung 0 60 .ja = .freilassen := by
  simpa using anhaltung_24_stunden 0

open AustrianLawLean.VStG.Festnahme34b in
/-- **Frage:** Sie wurden festgenommen und möchten eine Vertrauensperson verständigen lassen. Ist Ihnen das zu gestatten?
    **Antwort:** Ja. § 36 Abs 3 VStG nennt neben Angehörigen und Verteidiger auch eine Vertrauensperson. Bestehen Bedenken dagegen, dass Sie selbst
    verständigen, tut es die Behörde. -/
theorem frage_vertrauensperson :
    verstaendigungGestattet false .vertrauensperson = true ∧ werVerstaendigt .ja = .behoerde := by
  decide

/-! ## Sicherheit -/

open AustrianLawLean.VStG.Sicherheit37 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Sie haben am 15. März 2024 eine Sicherheit erlegt, und bis heute wurde sie nicht für verfallen erklärt. Ist sie am
    16. März 2025 wieder frei?
    **Antwort:** Ja. Die Sicherheit wird frei, wenn binnen zwölf Monaten kein Verfall ausgesprochen wird (§ 37 Abs 4 VStG). Am letzten Tag der
    Frist, dem 15. März 2025, lässt das Modell die Antwort offen. Ein ausgesprochener Verfall hält sie fest. -/
theorem frage_sicherheit_frei :
    sicherheitFrei ⟨false, false, false⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 16) = .ja ∧
    sicherheitFrei ⟨false, false, false⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 15) = .offen ∧
    sicherheitFrei ⟨false, false, true⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 18) = .nein := by
  decide

/-! ## Schuld und Strafe -/

open AustrianLawLean.VStG.TatStrafe2 in
/-- **Frage:** Sie waren durch selbst verschuldete Trunkenheit stark beeinträchtigt. Wirkt das bei der Strafe mildernd?
    **Antwort:** Nein. Die auf selbst verschuldeter Trunkenheit beruhende Bewusstseinsstörung ist kein Milderungsgrund (§ 3 Abs 2 VStG). Ohne
    eigenes Verschulden an der Trunkenheit wäre die stark verminderte Fähigkeit ein Milderungsgrund. -/
theorem frage_trunkenheit :
    milderungWegenVerminderung .bewusstseinsstoerung .ja .ja = .nein ∧
    milderungWegenVerminderung .bewusstseinsstoerung .ja .nein = .ja := by
  decide

open AustrianLawLean.VStG.TatStrafe2 in
/-- **Frage:** Kann die Behörde ohne besondere Erschwerungsgründe mehr als zwei Wochen Haft verhängen?
    **Antwort:** Nein. Über zwei Wochen geht es nur, wenn besondere Erschwerungsgründe das gebieten (§ 12 Abs 1 VStG). Mehr als sechs Wochen
    sind auch dann nicht zulässig. -/
theorem frage_haft_zwei_wochen :
    dauerZulaessig 337 .nein = .nein ∧ dauerZulaessig 337 .ja = .ja ∧ dauerZulaessig 1009 .ja = .nein := by
  decide

open AustrianLawLean.VStG.Beschuldigte32a in
/-- **Frage:** Sie haben etwas Geringfügiges übertreten und können es noch in Ordnung bringen. Muss die Behörde zuerst beraten, statt zu strafen?
    **Antwort:** Ja, wenn das Rechtsgut, die Beeinträchtigung und Ihr Verschulden gering sind und kein Ausschlussgrund vorliegt (§ 33a VStG).
    Bestimmt eine Verwaltungsvorschrift anderes, bleibt die Antwort im Modell offen. Schon bewirkte Schäden an Personen oder Sachen schließen
    die Beratung aus. -/
theorem frage_beraten_statt_strafen :
    zuerstBeraten ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .ja = .ja ∧
    zuerstBeraten ⟨.ja, .ja, .ja, .nein, .nein⟩ true .nein .ja = .offen ∧
    zuerstBeraten ⟨.ja, .ja, .ja, .ja, .ja⟩ false .nein .ja = .nein := by
  decide

open AustrianLawLean.VStG.Rechtfertigung40 in
/-- **Frage:** Sie bleiben trotz Ladung ohne guten Grund weg. Darf die Behörde dann ohne Ihre Anhörung entscheiden?
    **Antwort:** Ja, wenn die Ladung das angedroht hat und Ihnen zu eigenen Handen zugestellt wurde (§§ 41 und 42 VStG). Fehlt eines davon,
    darf die Behörde das nicht. -/
theorem frage_ohne_anhoerung :
    ohneAnhoerung true true .ja = .ja ∧ ohneAnhoerung false true .ja = .nein ∧ ohneAnhoerung true false .ja = .nein := by
  decide

end AustrianLawLean.Fragen.Verwaltungsstrafe
