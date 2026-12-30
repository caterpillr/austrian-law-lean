import AustrianLawLean.TirEUBAG.Berufsausweis
import AustrianLawLean.VbgLDBG.Berufsausweis

/-!
# Fragen: Anerkennung einer ausländischen Berufsqualifikation in Tirol und Vorarlberg

Beispielfragen an die Module `TirEUBAG.Anerkennung`, `TirEUBAG.Berufsausweis` und `VbgLDBG.Berufsausweis`. Sie gelten für
Berufe, die durch Landesrecht geregelt sind, in der Fassung vom 29. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsanerkennungVoraussetzungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung
open AustrianLawLean.TirEUBAG AustrianLawLean.VbgLDBG

/-- **Frage:** Sie haben in einem EU-Staat, in dem man Ihren Beruf ohne besondere Ausbildung ausüben darf, ein Jahr lang
    Vollzeit darin gearbeitet und außerdem eine Ausbildung dafür abgeschlossen. Kann Tirol Sie anerkennen?
    **Antwort:** Ja, wenn das Jahr in den letzten zehn Jahren vor dem Antrag liegt, Sie Arbeit und Ausbildung belegen und die
    Ausbildung überwiegend in EU- oder EWR-Staaten, der Schweiz oder gleichgestellten Staaten stattfand. Bei großen
    Unterschieden kann ein Lehrgang oder eine Prüfung dazukommen, und verlangt der Beruf die höchste Stufe, während Sie
    nur die unterste haben, wird abgelehnt (§§ 7 und 8 Tiroler EU-Berufsangelegenheiten-Gesetz). -/
theorem frage_tirol_praxisjahr :
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall musterPraxis = some .ja ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall { musterPraxis with monateInDenLetztenZehnJahren := 11 }
      = some .nein := by
  decide

/-- **Frage:** Ihre Ausbildung unterscheidet sich wesentlich von der, die Tirol für Ihren Beruf verlangt, liegt aber auf
    derselben Stufe. Dürfen Sie wählen, ob Sie einen Lehrgang machen oder eine Prüfung ablegen?
    **Antwort:** Ja, wenn die Unterschiede nicht schon durch Kenntnisse aus Berufspraxis oder lebenslangem Lernen, die eine
    einschlägige Stelle als gültig anerkannt hat, ausgeglichen sind, Ihre Ausbildung keinem
    gemeinsamen europäischen Ausbildungsrahmen entspricht, Sie keine gemeinsame Ausbildungsprüfung abgelegt haben und keine
    Verordnung die Wahl ausschließt (§§ 8, 9 und 11 Tiroler EU-Berufsangelegenheiten-Gesetz). -/
theorem frage_tirol_wahl :
    auflage .c .c { faecher := .ja, taetigkeiten := .nein, ausgeglichen := .nein, gemeinsamerRahmen := false } = .wahl ∧
    auflage .c .c { faecher := .ja, taetigkeiten := .nein, ausgeglichen := .ja, gemeinsamerRahmen := false } = .keine := by
  decide

/-- **Frage:** Sie haben nur einen Befähigungsnachweis (unterste Stufe), Ihr Beruf verlangt in Tirol ein Studium von
    mindestens vier Jahren (höchste Stufe, Niveau e). Kann Tirol Sie mit einem Lehrgang oder einer Prüfung anerkennen?
    **Antwort:** Nein. Tirol muss den Antrag abweisen, auch wenn Sie viel Berufspraxis haben (§ 8 Abs 5 Tiroler
    EU-Berufsangelegenheiten-Gesetz). -/
theorem frage_tirol_abweisung :
    auflage .a .e { faecher := .nein, taetigkeiten := .nein, ausgeglichen := .ja, gemeinsamerRahmen := false } = .abweisen ∧
    auflage .a .e { gemeinsamerRahmen := true } = .abweisen := by
  decide

/-- **Frage:** Kann Tirol Ihnen einen Anpassungslehrgang von vier Jahren vorschreiben?
    **Antwort:** Nein. Ein Anpassungslehrgang dauert höchstens drei Jahre (§ 9 Abs 1 Tiroler
    EU-Berufsangelegenheiten-Gesetz). -/
theorem frage_tirol_lehrgang_dauer :
    anpassungslehrgangHoechstdauerEingehalten 48 = false ∧ anpassungslehrgangHoechstdauerEingehalten 36 = true := by
  decide

/-- **Frage:** Sie dürfen in Ihrem Herkunftsstaat nur einen Teil dessen tun, was der Beruf in Vorarlberg umfasst. Können Sie
    dafür in Vorarlberg anerkannt werden?
    **Antwort:** Ja, wenn Ihr Ausbildungsnachweis aus einem EU-Mitgliedstaat (oder einem gleichgestellten Fall) stammt, Sie
    dort voll für die Tätigkeit qualifiziert sind, ein Ausgleich die ganze Vorarlberger Ausbildung bedeuten würde, sich die
    Tätigkeit sachlich abtrennen lässt und kein zwingendes öffentliches Interesse dagegen spricht (§ 20 Vorarlberger
    Landes-Dienstleistungs- und Berufsrechtsgesetz). -/
theorem frage_vorarlberg_partiell :
    partiellerZugangVbg ⟨2026, 3, 1⟩ .ja .ja .ja .ja .nein = some .ja ∧
    partiellerZugangVbg ⟨2026, 3, 1⟩ .ja .ja .ja .nein .nein = some .nein ∧
    partiellerZugangVbg ⟨2026, 3, 1⟩ .ja .ja .ja .ja .ja = some .nein := by
  decide

/-- **Frage:** Sie wollen sich in Vorarlberg in Ihrem Beruf niederlassen, beantragen einen Europäischen Berufsausweis und Ihre Ausbildung entspricht dem gemeinsamen
    europäischen Ausbildungsrahmen für Ihren Beruf. Muss die Landesregierung ihn ausstellen?
    **Antwort:** Ja, wenn Sie Unionsbürgerin oder Unionsbürger oder gleichgestellt sind, es für den Beruf überhaupt einen
    Berufsausweis gibt und keine begründeten Zweifel offenbleiben (§§ 21 Abs 2 und 22 Abs 2 und 4 Vorarlberger
    Landes-Dienstleistungs- und Berufsrechtsgesetz). -/
theorem frage_vorarlberg_ausweis :
    ausweisNichtAusgeschlossenVbg true true = true ∧
    ausweisQualifikationVbg ⟨2026, 3, 1⟩ .ja .nein false .ja = some .ausstellen ∧
    ausweisQualifikationVbg ⟨2026, 3, 1⟩ .ja .nein true .nein = some .abweisen := by
  decide

/-- **Frage:** Sie haben in Tirol einen Europäischen Berufsausweis für eine vorübergehende Dienstleistung in einem anderen
    EU-Staat beantragt, in einem Beruf, der nicht die öffentliche Gesundheit oder Sicherheit betrifft. Drei Wochen nach Ablauf
    der Wochenfrist ist nichts geschehen. Können Sie Beschwerde erheben?
    **Antwort:** Ja. Ist die Frist abgelaufen, ohne dass ausgestellt oder mit Bescheid abgewiesen wurde, können Sie beim
    Landesverwaltungsgericht Beschwerde erheben (§ 17 Abs 3 und 4 Tiroler EU-Berufsangelegenheiten-Gesetz). -/
theorem frage_tirol_beschwerde :
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 8⟩ false false = some .ja ∧
    beschwerdeBerechtigt ⟨2026, 3, 9⟩ ⟨2026, 3, 16⟩ ⟨2026, 4, 7⟩ false false = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsanerkennungVoraussetzungen
