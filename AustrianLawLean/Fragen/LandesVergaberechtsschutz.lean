import AustrianLawLean.KtnVergRSG.Nachpruefung
import AustrianLawLean.SbgVergKG.Nachpruefung
import AustrianLawLean.VbgVergNG.Nachpruefung
import AustrianLawLean.BgldVergRSG.Nachpruefung
import AustrianLawLean.StmkVergRSG.Nachpruefung

/-!
# Fragen: Nachprüfung von Vergabeentscheidungen vor dem Landesverwaltungsgericht (Kärnten, Salzburg, Vorarlberg, Burgenland, Steiermark)

Beispielfragen an die Module `KtnVergRSG.Nachpruefung`, `SbgVergKG.Nachpruefung`, `VbgVergNG.Nachpruefung`,
`BgldVergRSG.Nachpruefung` und `StmkVergRSG.Nachpruefung` (und den gemeinsamen Rahmen `LandesVergabe.Nachpruefung`). Die Antworten gelten im
Modell mit den dort genannten Lesarten; wo der Wortlaut zwei Lesarten zulässt, lautet die Antwort „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVergaberechtsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- **Frage:** Ein Unternehmer in Kärnten bekommt die Entscheidung über den Ausschluss am Montag, 2. März 2026, elektronisch zugestellt.
Kann er den Nachprüfungsantrag bis Freitag, 13. März 2026, stellen?
**Antwort:** Nein. Die Frist von zehn Tagen endet am Donnerstag, 12. März 2026 (Lesart: der Tag der Zustellung zählt nicht mit).
Ein Antrag am 13. März kommt zu spät. -/
theorem frage_ktn_zehn_tage_nein :
    AustrianLawLean.KtnVergRSG.Nachpruefung.fristendeMitHemmung ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung 0
      = .am (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- **Frage:** Ein Unternehmer in Salzburg hat eine Nichtigerklärung am 2. März 2026 beantragt. Hat das Landesverwaltungsgericht
am 20. April 2026 rechtzeitig entschieden?
**Antwort:** Nein, im Sinn der Ordnungsfrist: Sechs Wochen (§ 18) enden am 13. April 2026. Das Gesetz knüpft an eine verspätete
Entscheidung keine Rechtsfolge; die Antwort ist also eine Feststellung über die Frist, nicht über die Gültigkeit der Entscheidung. -/
theorem frage_sbg_sechs_wochen_nein :
    AustrianLawLean.SbgVergKG.Nachpruefung.entscheidungsfristTage = 42 ∧
    innerhalbTage ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ AustrianLawLean.SbgVergKG.Nachpruefung.entscheidungsfristTage = false := by
  decide +kernel

/-- **Frage:** In Vorarlberg wurde eine Entscheidung am Montag, 2. März 2026, öffentlich bekannt gemacht. Kann der Antrag am
Donnerstag, 12. März 2026, noch gestellt werden?
**Antwort:** Offen. Der Tag der Veröffentlichung kann mitzählen (dann endet die Frist am Mittwoch, 11. März 2026) oder nicht
(dann am Donnerstag, 12. März 2026). Das Gesetz (§ 7 Abs 1 lit b) sagt nur „die Frist beginnt am Tag der Veröffentlichung“. -/
theorem frage_vbg_veroeffentlichung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.veroeffentlichungEnde ⟨2026, 3, 2⟩
      = .offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag := by
  decide +kernel

/-- **Frage:** Eine Ausschreibung in Vorarlberg hat eine Angebotsfrist von zehn Tagen. Kann der Antrag gegen die Ausschreibung am
fünften Tag noch gestellt werden?
**Antwort:** Offen. Nach Lesart A (§ 7 Abs 2 allein) endet die Frist am dritten Tag, nach Lesart B (mindestens zehn Tage) am zehnten
Tag. Das Modell zeigt beide Werte und entscheidet nicht. -/
theorem frage_vbg_ausschreibung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ausschreibungLesartA 10 = 3 ∧
    AustrianLawLean.VbgVergNG.Nachpruefung.ausschreibungLesartB 10 = 10 := by
  decide +kernel

/-- **Frage:** Im Burgenland beträgt die Angebotsfrist einer elektronisch bereitgestellten Ausschreibung 23 Tage. Bis zu welchem Tag
kann der Antrag gegen die Ausschreibung gestellt werden?
**Antwort:** Bis zum 16. Tag (23 − 7), weil die Angebotsfrist die Schwelle von 17 Tagen überschreitet. Die Frist des Abs 1 (zehn Tage) bleibt
die Untergrenze. -/
theorem frage_bgld_ausschreibung_sechzehn :
    AustrianLawLean.LandesVergabe.Nachpruefung.ausschreibungsFristTage true .elektronischOderBekanntmachung 23 = 16 := by
  decide +kernel

/-- **Frage:** In der Steiermark wird im Verhandlungsverfahren ohne Bekanntmachung aus dringlichen Gründen eine einstweilige Verfügung
erlassen. Ist die Nichtigerklärung am 14. April 2026 rechtzeitig entschieden, wenn der Antrag am 2. März 2026 eingelangt ist?
**Antwort:** Nein. Hier gilt die Sechs-Wochen-Frist (§ 11 Abs 2); sie endet am 13. April 2026, der 14. April liegt außerhalb. Ohne die
beiden Bedingungen hätte die Regelfrist von zwei Monaten gegolten, und die Antwort wäre Ja. -/
theorem frage_stmk_dringlich_nein :
    AustrianLawLean.StmkVergRSG.Nachpruefung.innerhalbStmk ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true true = false := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVergaberechtsschutz
