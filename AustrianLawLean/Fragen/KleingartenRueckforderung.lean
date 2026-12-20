import AustrianLawLean.KlGG.PachtzinsAllaussagen

/-!
# Fragen: Rückforderung überhöhter Ablöse und überhöhten Pachtzinses im Kleingarten

Beispielfragen an das Modul `KlGG/PachtzinsAllaussagen.lean` (§ 5 Abs 4, § 11 Abs 5 und 6 KlGG).
Die Antworten gelten im Modell (siehe Dateikopf der Module; Lesart: Berechnung der Jahre nach § 902 ABGB, Hemmung nicht modelliert). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KleingartenRueckforderung

open AustrianLawLean.KlGG.Pachtzins AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe am 10. Mai 2027 beim Abschluss des Unterpachtvertrags eine überhöhte Ablöse bezahlt. Kann ich sie am 10. Mai 2028 noch zurückfordern, am 11. Mai 2028 nicht mehr?
    **Antwort:** Ja. Überhöhte Ablöseleistungen können innerhalb eines Jahres, gerechnet vom Zeitpunkt der Leistung, zurückgefordert werden (§ 11 Abs 5 Satz 2 KlGG). Im Modell endet das Jahr
    am 10. Mai 2028 (Mittwoch); am 11. Mai 2028 ist es `nein`. Gerechnet wird nach § 902 ABGB (Lesart), ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach der Regel `.zivilrecht` (Art 5 EuFrÜb, Lesart) auf den nächsten Werktag; unter § 903 Satz 3 ABGB allein rückt der Samstag nicht. -/
theorem frage_abloese_ein_jahr :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = nein := by
  decide

open AustrianLawLean.KlGG.Pachtzins AustrianLawLean.KlGG.PachtzinsAllaussagen AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe am selben Tag eine überhöhte Ablöse und einen überhöhten Pachtzins bezahlt. Ist die Rückforderung des Pachtzinses möglich, wenn die der Ablöse es ist?
    **Antwort:** Ja, im Modell für jede Leistung ab dem Jahr 2000, jeden Stichtag und jede Regel, wenn die Rückforderung der Ablöse `ja` ist (`abloese_ja_pachtzins_ja`): Die Frist für den Pachtzins ist drei Jahre (§ 5 Abs 4, § 11 Abs 6 Satz 1), die für
    die Ablöse ein Jahr (§ 11 Abs 5 Satz 2). Umgekehrt nicht: Am 10. Mai 2029 ist die Ablöse vom 10. Mai 2027 verfristet, der Pachtzins nicht. Eine Hemmung (§ 11 Abs 6 Satz 2) ist nicht modelliert. -/
theorem frage_abloese_vs_pachtzins :
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = nein := by
  decide

open AustrianLawLean.KlGG.Pachtzins AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Meine Ablöse vom 10. Juni 2028 (Samstag) war überhöht. Das Jahr endet am Sonntag, 10. Juni 2029. Kann ich am Montag, 11. Juni 2029 noch zurückfordern?
    **Antwort:** Ja, im Modell (Art 5 EuFrÜb, Rückung vom Sonntag; nach § 903 Satz 3 ABGB allein ebenso); am 12. Juni 2029 `nein`. Ob und wie weit die Rückung überhaupt gilt, ordnet das KlGG nicht an
    (Lesart, siehe `KlGG.Pachtzins`). Der Satz `verspaetet_nach_verschiebung` zeigt, dass es mehr als 14 Tage nach dem rechnerischen Ende für jede Regel `nein` ist (Grenze des Modells, keine Zahl des Gesetzes). -/
theorem frage_ende_sonntag :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 11⟩ = ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 12⟩ = nein := by
  decide

end AustrianLawLean.Fragen.KleingartenRueckforderung
