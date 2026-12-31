import AustrianLawLean.EvKircheG.Rechtspersoenlichkeit
import AustrianLawLean.OrientOrthodoxG.Kirchenrecht

/-!
# Fragen: Religionsgesellschaften (Evangelische Kirche, orientalisch-orthodoxes Kirchengesetz)

Beispielfragen an die Module `EvKircheG.Rechtspersoenlichkeit` (Rechtspersönlichkeit nach § 4 des Gesetzes 10009255) und
`OrientOrthodoxG.Kirchenrecht` (orientalisch-orthodoxes Kirchengesetz, 20002664). Die Annahmen stehen in den Dateiköpfen.
Fassung vom 29. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ReligionsgesellschaftenRest

open AustrianLawLean.Grundlagen

open AustrianLawLean.EvKircheG.Rechtspersoenlichkeit in
/-- **Frage:** Eine Gemeinde der Evangelischen Kirche in Österreich wird gegründet, die ausgefertigte Anzeige der Kirchenleitung geht am 4. Mai 2020
beim Bundesministerium für Unterricht ein, sie ist vollständig. Hat die Gemeinde am selben Tag Rechtspersönlichkeit des öffentlichen Rechts?
**Antwort:** Ja, schon am Tag des Einlangens (§ 4 Abs 1: „mit dem Tage des Einlangens“), sofern sie nach kirchlichem Recht errichtet ist. -/
theorem frage_evk_gemeinde_einlangen :
    paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 4⟩ ⟨true, true, true, true⟩ = .ja := by decide

open AustrianLawLean.EvKircheG.Rechtspersoenlichkeit in
/-- **Frage:** Österreich: Und wenn die Anzeige am 3. Mai 2020 noch nicht eingelangt ist?
**Antwort:** Nein, eine Rechtspersönlichkeit nach § 4 Abs 1 entsteht erst mit dem Einlangen. -/
theorem frage_evk_gemeinde_vorher :
    paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 3⟩ ⟨true, true, true, true⟩ = .nein := by decide

open AustrianLawLean.OrientOrthodoxG.Kirchenrecht in
/-- **Frage:** Reicht es bei der orientalisch-orthodoxen Kirchenkommission in Österreich, wenn alle sechs Mitglieder zustimmen, und scheitert der
Beschluss an einer Gegenstimme?
**Antwort:** Ja, beides: Sie fasst ihre Beschlüsse einstimmig (§ 2 Abs 3; je zwei Vertreter der drei anerkannten Kirchen). -/
theorem frage_oo_einstimmig : kommissionEinstimmig 6 6 0 = some .ja ∧ kommissionEinstimmig 6 5 1 = some .nein := by decide

open AustrianLawLean.OrientOrthodoxG.Kirchenrecht in
/-- **Frage:** Kann eine Person, die vor fünf Jahren wegen einer vorsätzlichen Tat zu dreizehn Monaten Freiheitsstrafe rechtskräftig
verurteilt wurde, vertretungsbefugtes Organ einer orientalisch-orthodoxen Kirche in Österreich werden?
**Antwort:** Nein, solange die Verurteilung nicht getilgt ist (§ 5 Abs 2: mehr als einjährige Freiheitsstrafe, Vorsatz). -/
theorem frage_oo_sperre : keineSperreAbs2 [⟨true, true, 13, 0, .nein⟩] = .nein := by decide

open AustrianLawLean.OrientOrthodoxG.Kirchenrecht in
/-- **Frage:** Österreich, orientalisch-orthodoxe Kirche: Ab wann kann die Bestellung eines Organs wirken, dessen Anzeige am 10. März 2025 eingelangt ist?
**Antwort:** Frühestens ab dem 11. März 2025 (§ 5 Abs 4), nicht schon am 10. März. Ob sie tatsächlich wirkt, hängt von Sperre und
Ablehnung ab, die diese Rechnung nicht prüft. -/
theorem frage_oo_bestellung : bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = .nein ∧
    bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 11⟩ = .ja := by decide

end AustrianLawLean.Fragen.ReligionsgesellschaftenRest
