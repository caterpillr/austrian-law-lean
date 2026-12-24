import AustrianLawLean.ABGB.Angehoerigenbuergschaft

/-!
# Fragen: Haftung naher Angehöriger (§ 879 ABGB)

Beispielfragen zu `ABGB.Angehoerigenbuergschaft` (Issue #397). Gemeint ist die Haftung volljähriger Familienangehöriger ohne zulängliches
Einkommen und Vermögen gegenüber einem Kreditgeber. Ob die einzelnen Merkmale vorliegen, wertet das Gericht; hier sind es Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Angehoerigenbuergschaft

open AustrianLawLean.ABGB.Angehoerigenbuergschaft Grundlagen.Wertung

/-- **Frage:** Sie bürgen für den Kredit eines Angehörigen und könnten die Summe nie zahlen, niemand hat Sie aber gedrängt, überrumpelt
    oder beschwichtigt. Ist die Bürgschaft deshalb ungültig?
    **Antwort:** Nein, deshalb allein nicht (OGH 6 Ob 117/00z). Ein Gericht kann die Schuld aber unter Umständen herabsetzen oder erlassen
    (§ 25d KSchG, wenn Sie als Verbraucher ab 1997 unterschrieben haben): Die Haftung muss unbillig hoch und das für den Kreditgeber
    erkennbar gewesen sein, und nach der Rechtsprechung müssen weitere Umstände dazukommen. Werden Sie geklagt, bringen Sie das im Verfahren
    vor und lassen Sie sich vorher beraten, etwa bei der Arbeiterkammer. Beispiel: Eine Verkäuferin unterschreibt nach ruhiger Überlegung für
    200 000 Euro Schulden ihres Bruders. -/
theorem frage_nur_missverhaeltnis :
    sittenwidrigNachFallgruppe { fremdeSchuld := .ja, missverhaeltnis := .ja, freiheit := .nein } = .nein :=
  ogh_6ob117_00z

/-- **Frage:** Die Bank hat Ihnen das Risiko kleingeredet, die Summe übersteigt Ihre Mittel bei weitem, und vom Kredit haben Sie nichts.
    Sie kennen sich aber mit Geschäften aus; ist die Bürgschaft ungültig?
    **Antwort:** Offen: Manche Entscheidungen des Obersten Gerichtshofs verlangen im Allgemeinen, dass Sie geschäftlich unerfahren waren,
    andere sehen das nur als einen Umstand unter mehreren. Wenden Sie die Sittenwidrigkeit gegen eine Klage ein, legen Sie alle Umstände dar
    und bitten Sie hilfsweise um Herabsetzung der Schuld; lassen Sie sich dafür rechtlich beraten. Beispiel: Ein Buchhalter bürgt für den
    Kredit seines Bruders, nachdem der Bankangestellte ihm versichert hat, es könne nichts passieren. -/
theorem frage_nicht_unerfahren : sittenwidrigNachFallgruppe musterNichtUnerfahren = .offen :=
  lesarten_unerfahrenheit_verschieden.2.2

/-- **Frage:** Sie haben von Geschäften keine Ahnung und vom Kredit nichts, die Summe können Sie nie zahlen. Sie wurden gedrängt, für die
    Schuld eines anderen zu unterschreiben, und die Bank wusste das oder hätte es wissen müssen; ist die Bürgschaft ungültig?
    **Antwort:** Ja, wenn das Gericht das alles so feststellt und die Umstände zusammen schwer wiegen; dass sie dann genügen, ist eine Lesart
    der Rechtsprechung. Unter Umständen ist nur ein Teil ungültig, wenn eine verringerte Bürgschaft für die Bank noch Sinn hat. Die Umstände
    müssen Sie selbst beweisen, lassen Sie sich früh beraten. Beispiel: Eine Frau ohne eigenes Einkommen unterschreibt unter Druck für den
    Geschäftskredit ihres Mannes, an dem sie nicht beteiligt ist. -/
theorem frage_unerfahren_ohne_interesse : sittenwidrigNachFallgruppe musterAlles = .ja := by decide

/-- **Frage:** Sie haben mit Ihrem Ehepartner gemeinsam einen Kredit für das gemeinsame Haus aufgenommen und sind selbst Schuldner. Hilft
    Ihnen die Rechtsprechung zu Bürgschaften naher Angehöriger, wenn die Summe Ihre Mittel weit übersteigt?
    **Antwort:** Nein, sie gilt nur, wenn Sie für die Schuld eines anderen haften (OGH 8 Ob 126/17p). Ob Sie in Wahrheit nur für Ihren Partner
    einstehen, hängt von den Umständen beim Vertragsabschluss ab, und das müssen Sie beweisen (OGH 1 Ob 39/10g). Andere Gründe, etwa Wucher,
    bleiben möglich. -/
theorem frage_gemeinsamer_kredit : sittenwidrigNachFallgruppe musterGemeinsamerKredit = .nein :=
  eigene_schuld_nein _ rfl

end AustrianLawLean.Fragen.Angehoerigenbuergschaft
