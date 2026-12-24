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

/-- **Frage:** Ein Unternehmer in Kärnten bekommt in einem 2026 eingeleiteten Vergabeverfahren die Zuschlagsentscheidung am Montag,
2. März 2026, elektronisch übermittelt und führt kein Vorverfahren. Kann er sie noch mit einem Antrag am Freitag, 13. März 2026,
anfechten (die Ausschreibung nennt die zuständige Behörde richtig)?
**Antwort:** Nein. Die Frist von zehn Tagen endet am Donnerstag, 12. März 2026 (Lesart: der Tag der Übermittlung zählt nicht mit). -/
theorem frage_ktn_zehn_tage_nein :
    AustrianLawLean.KtnVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none true
      = some (.am (⟨2026, 3, 12⟩ : Datum).toTag) := by
  decide +kernel

/-- **Frage:** In Salzburg langt in einem 2026 eingeleiteten Vergabeverfahren am 2. März 2026 ein Antrag auf Nichtigerklärung ein. Entscheidet das Landesverwaltungsgericht am
20. April 2026 innerhalb der Frist?
**Antwort:** Nein. Sechs Wochen (§ 18) enden am 13. April 2026. Die Bestimmung nennt keine Folge für eine spätere Entscheidung. -/
theorem frage_sbg_sechs_wochen_nein :
    AustrianLawLean.SbgVergKG.Nachpruefung.entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .nein := by
  decide +kernel

/-- **Frage:** In Vorarlberg wird in einem 2026 eingeleiteten Vergabeverfahren eine Entscheidung am Montag, 2. März 2026, veröffentlicht. Kann der Antrag am Donnerstag,
12. März 2026, noch gestellt werden?
**Antwort:** Offen. Zählt der Tag der Veröffentlichung mit, endet die Frist am Mittwoch, 11. März 2026, sonst am Donnerstag,
12. März 2026 (§ 7 Abs 1 lit b). -/
theorem frage_vbg_veroeffentlichung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .veroeffentlichung
      = some (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag) := by
  decide +kernel

/-- **Frage:** Eine Ausschreibung in Vorarlberg aus dem Jahr 2026 hat eine Angebotsfrist von zehn Tagen. Kann der Antrag gegen die Ausschreibung am
fünften Tag noch gestellt werden?
**Antwort:** Offen. Nach Lesart A (§ 7 Abs 2 allein) endet die Frist am dritten Tag, nach Lesart B (mindestens zehn Tage) am zehnten. -/
theorem frage_vbg_ausschreibung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ausschreibungTage ⟨2026, 1, 5⟩ 10 = some (3, 10) := by
  decide +kernel

/-- **Frage:** Im Burgenland wird in einem Vergabeverfahren, das im Juni 2018 eingeleitet wurde, eine Entscheidung elektronisch
übermittelt. Welche Nachprüfungsfrist gilt dafür?
**Antwort:** Offen. Das Verfahren ist nach der Rechtslage bei seiner Einleitung zu Ende zu führen (§ 25 Abs 4); diese frühere Fassung
ist nicht modelliert. -/
theorem frage_bgld_altes_verfahren_offen :
    AustrianLawLean.BgldVergRSG.Nachpruefung.frist ⟨2018, 6, 1⟩ .elektronischOderBekanntmachung = none := by
  decide +kernel

/-- **Frage:** In der Steiermark wird bei einem 2026 eingeleiteten Verhandlungsverfahren ohne vorherige Bekanntmachung aus dringlichen, zwingenden Gründen im Nachprüfungsverfahren
eine einstweilige Verfügung erlassen. Ist am 14. April 2026 noch rechtzeitig entschieden, wenn der Antrag am 2. März 2026 eingelangt ist?
**Antwort:** Nein. Hier gilt die Frist von sechs Wochen (§ 11 Abs 2); sie endet am 13. April 2026. -/
theorem frage_stmk_dringlich_nein :
    AustrianLawLean.StmkVergRSG.Nachpruefung.entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true true = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVergaberechtsschutz
