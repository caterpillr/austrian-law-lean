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
/-- **Frage:** Die Polizei in Österreich hat Sie nicht bei der Tat erwischt. Darf sie Sie trotzdem wegen einer Verwaltungsübertretung festnehmen?
    **Antwort:** Nein. § 35 VStG verlangt, dass Sie auf frischer Tat betreten werden. Ein Fluchtverdacht ändert daran nichts. Nur ein eigens
    geregelter Fall in einem anderen Gesetz kann die Festnahme erlauben. -/
theorem frage_festnahme_ohne_frische_tat (b : Betretung) (h : b.frischeTat = .nein) (hb : b.besondererFall = .nein) :
    festnahmeErlaubt b = .nein :=
  festnahme_braucht_frische_tat b h hb

open AustrianLawLean.VStG.Festnahme34b in
/-- **Frage:** Sie wurden in Österreich wegen einer Verwaltungsübertretung festgenommen. Darf die Behörde Sie länger als 24 Stunden festhalten?
    **Antwort:** Nein. Genau 24 Stunden sind noch zulässig, eine Minute mehr nicht (§ 36 Abs 1 VStG). Fällt der Grund vorher weg, sind Sie
    sofort freizulassen. -/
theorem frage_anhaltung_24_stunden :
    anhaltung 0 1440 .nein .nein = .uebergeben ∧ anhaltung 0 1441 .nein .nein = .zuLang ∧ anhaltung 0 60 .ja .nein = .freilassen := by
  simpa using anhaltung_24_stunden 0

open AustrianLawLean.VStG.Festnahme34b in
/-- **Frage:** Sie wurden in Österreich festgenommen und möchten eine Vertrauensperson verständigen. Ist Ihnen das zu gestatten?
    **Antwort:** Ja. Sie dürfen einen Angehörigen oder eine sonstige Person Ihres Vertrauens verständigen, dazu einen Verteidiger
    (§ 36 Abs 3 VStG). Bestehen Bedenken dagegen, dass Sie das selbst tun, verständigt die Behörde. -/
theorem frage_vertrauensperson :
    verstaendigungGestattet false .vertrauensperson = true ∧ werVerstaendigt .ja = .behoerde := by
  decide

/-! ## Sicherheit -/

open AustrianLawLean.VStG.Sicherheit37 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Sie haben in Österreich am 15. März 2024 eine Sicherheit erlegt, und bis heute wurde sie nicht für verfallen erklärt. Ist sie am
    16. März 2025 wieder frei?
    **Antwort:** Ja. Sie wird frei, wenn nicht binnen zwölf Monaten der Verfall ausgesprochen wird (§ 37 Abs 4 VStG). Am letzten Tag der Frist,
    dem 15. März 2025, ist das noch offen. Ein rechtzeitig ausgesprochener und nicht aufgehobener Verfall hält sie fest. -/
theorem frage_sicherheit_frei :
    sicherheitFrei ⟨false, false, none⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 16) = .ja ∧
    sicherheitFrei ⟨false, false, none⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 15) = .offen ∧
    sicherheitFrei ⟨false, false, some ⟨2025, 3, 10⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 18) = .nein := by
  decide

/-! ## Schuld und Strafe -/

open AustrianLawLean.VStG.TatStrafe2 in
/-- **Frage:** Sie waren in Österreich durch selbst verschuldete Trunkenheit stark beeinträchtigt. Wirkt das bei der Verwaltungsstrafe mildernd?
    **Antwort:** Nein. Eine Bewusstseinsstörung aus selbst verschuldeter Trunkenheit ist kein Milderungsgrund (§ 3 Abs 2 VStG). Ohne eigenes
    Verschulden an der Trunkenheit wäre die stark verminderte Fähigkeit ein Milderungsgrund. -/
theorem frage_trunkenheit :
    milderungWegenVerminderung .bewusstseinsstoerung .ja .ja = .nein ∧
    milderungWegenVerminderung .bewusstseinsstoerung .ja .nein = .ja := by
  decide

open AustrianLawLean.VStG.TatStrafe2 in
/-- **Frage:** Kann die Behörde in Österreich ohne besondere Erschwerungsgründe mehr als zwei Wochen Verwaltungshaft verhängen?
    **Antwort:** Nein. Über zwei Wochen geht es nur, wenn besondere Erschwerungsgründe das gebieten (§ 12 Abs 1 VStG). Mehr als sechs Wochen
    sind auch dann nicht zulässig. -/
theorem frage_haft_zwei_wochen :
    dauerZulaessig 337 .nein = .nein ∧ dauerZulaessig 337 .ja = .ja ∧ dauerZulaessig 1009 .ja = .nein := by
  decide

open AustrianLawLean.VStG.Beschuldigte32a AustrianLawLean.AVG.Fristen in
/-- **Frage:** Sie haben in Österreich etwas Geringfügiges übertreten und können es noch in Ordnung bringen. Muss die Behörde Sie zuerst
    beraten, statt zu strafen?
    **Antwort:** Ja, wenn Rechtsgut, Beeinträchtigung und Verschulden gering sind und kein Ausschlussgrund vorliegt (§ 33a VStG). Haben Sie
    Schäden an Personen oder Sachen bewirkt oder sind solche auch bei kurzem Andauern zu erwarten, gilt das nicht. Schreibt eine
    Verwaltungsvorschrift etwas anderes vor, ist das offen. -/
theorem frage_beraten_statt_strafen :
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ false .nein .ja = some .ja ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .nein, .nein⟩ true .nein .ja = some .offen ∧
    zuerstBeraten (tagNr 2026 1 1) ⟨.ja, .ja, .ja, .ja, .ja⟩ false .nein .ja = some .nein := by
  decide

open AustrianLawLean.VStG.Rechtfertigung40 in
/-- **Frage:** Sie bleiben in Österreich trotz Ladung ohne guten Grund weg. Darf die Behörde dann ohne Ihre Anhörung entscheiden?
    **Antwort:** Ja, wenn die Ladung das angedroht hat und Ihnen zu eigenen Handen zugestellt wurde (§ 41 Abs 2 VStG). Fehlt eines davon,
    darf die Behörde das nicht. -/
theorem frage_ohne_anhoerung :
    ohneAnhoerung true true .ja = .ja ∧ ohneAnhoerung false true .ja = .nein ∧ ohneAnhoerung true false .ja = .nein := by
  decide

end AustrianLawLean.Fragen.Verwaltungsstrafe
