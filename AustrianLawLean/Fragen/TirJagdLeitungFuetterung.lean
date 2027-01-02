import AustrianLawLean.TirJagdG.Fuetterung
import AustrianLawLean.TirJagdG.Leitung
import AustrianLawLean.TirJagdG.Versteigerung

/-!
# Fragen: Jagdleitung, Wildfütterung und Versteigerung der Gemeindejagd in Tirol

Beispielfragen an die Module `TirJagdG.Leitung`, `TirJagdG.Fuetterung` und `TirJagdG.Versteigerung`. Die Antworten gelten
für die genannten Daten und Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirJagdLeitungFuetterung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Jagdleiter und Jagdgast -/

open TirJagdG.Leitung in
/-- **Frage:** Sie wollen in Tirol Jagdleiter werden und wurden am 10. Mai 2025 rechtskräftig wegen einer schweren Übertretung
    der Jagdvorschriften bestraft. Geht das im Jänner 2027?
    **Antwort:** Das ist offen. Nach so einer Strafe gelten Sie drei Jahre lang als nicht verlässlich. Die Behörde darf Sie aber
    nicht ablehnen, wenn das außer Verhältnis zu dem stünde, was vorgefallen ist (§ 11a Abs. 3 und 5 Tiroler Jagdgesetz). -/
theorem frage_jagdleiter_strafe :
    verlaesslich (some ⟨2025, 5, 10⟩) none .ja ⟨2027, 1, 2⟩ = .nein ∧ versagungZulaessig .ja true .offen = .offen := by
  decide +kernel

open TirJagdG.Leitung in
/-- **Frage:** Sie reisen mit einer Jagdgastkarte nach Tirol und wollen Gämsen jagen. Dürfen Sie allein losziehen?
    **Antwort:** Nein. Bei Schalenwild, Murmeltieren und Hühnervögeln muss Sie ein Pirschführer begleiten (§ 12a Abs. 1
    Tiroler Jagdgesetz). -/
theorem frage_gast_pirschfuehrer :
    pirschfuehrung ⟨2027, 9, 1⟩ true false .schalenwild = some .gesetzlich := by
  decide +kernel

/-! ## Wildfütterung -/

open TirJagdG.Fuetterung in
/-- **Frage:** Sie möchten in Tirol im Oktober das Gamswild füttern. Ist das erlaubt?
    **Antwort:** Nein. Die Fütterung von Stein- und Gamswild ist immer verboten (§ 46 Abs. 2 Tiroler Jagdgesetz). -/
theorem frage_gamswild :
    fuetterung ⟨.gamswild, ⟨2026, 10, 1⟩, .ja, false, false, .keine⟩ = some .verboten := by
  decide

open TirJagdG.Fuetterung in
/-- **Frage:** Sie haben in Tirol eine Anzeige für eine neue Rehfütterung vollständig am 4. Jänner 2027 eingereicht und bis
    5. März nichts gehört. Dürfen Sie sie jetzt bauen?
    **Antwort:** Ja, wenn die Behörde die Frist nicht verlängert hat. Untersagt sie nicht binnen zwei Monaten, darf das
    Vorhaben ausgeführt werden (§ 46a Abs. 5 Tiroler Jagdgesetz). Eine Rehfütterung kann außerdem einzuzäunen sein (§ 46a Abs. 7). -/
theorem frage_fuetterungsanlage :
    darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ 2 ⟨false, none⟩ = some .ja := by
  decide +kernel

/-! ## Gemeindejagd -/

open TirJagdG.Versteigerung in
/-- **Frage:** Ihnen gehören in Tirol 3 Hektar Wald in einer Jagdgenossenschaft. Haben Sie damit zwei
    Stimmen?
    **Antwort:** Ja, wenn auf der Fläche die Jagd nicht ruht. Von mehr als zwei bis zehn Hektar gibt es zwei, Flächen mit ruhender Jagd und
    Gletscher zählen nicht (§ 15 Abs. 1 Tiroler Jagdgesetz). -/
theorem frage_stimmen : stimmen ⟨2027, 1, 2⟩ 30000 = some 2 := by
  decide

open TirJagdG.Versteigerung in
/-- **Frage:** Bei der Vollversammlung Ihrer Jagdgenossenschaft in Tirol ist genau die Hälfte aller Stimmen vertreten. Sie
    haben eine halbe Stunde gewartet und die Einladung hat darauf hingewiesen. Kann beschlossen werden?
    **Antwort:** Das ist offen. Beschlussfähig ist die Versammlung mit mehr als der Hälfte, die Wartezeit hilft laut Gesetz nur,
    wenn nicht die Hälfte vertreten ist (§ 15 Abs. 3 Tiroler Jagdgesetz). -/
theorem frage_halbe : beschlussfaehig ⟨2027, 1, 2⟩ true 50 100 true true = some .offen := by
  decide

open TirJagdG.Versteigerung in
/-- **Frage:** Sie wollen in Tirol die Jagd Ihrer Genossenschaft neu verpachten. Reicht dafür in der Versammlung die
    einfache Mehrheit?
    **Antwort:** Nein. Für die Nutzung der Jagd braucht es zwei Drittel der vertretenen Stimmen (§ 15 Abs. 4 Tiroler
    Jagdgesetz). -/
theorem frage_tirjagdleitungfuetterung_mehrheit : angenommen ⟨2027, 1, 2⟩ .nutzung 51 100 = some false := by
  decide

end AustrianLawLean.Fragen.TirJagdLeitungFuetterung
