import AustrianLawLean.KtnVergRSG.Nachpruefung
import AustrianLawLean.SbgVergKG.Nachpruefung
import AustrianLawLean.VbgVergNG.Nachpruefung
import AustrianLawLean.BgldVergRSG.Nachpruefung
import AustrianLawLean.StmkVergRSG.Nachpruefung

/-!
# Fragen: Nachprüfung von Vergabeentscheidungen vor dem Landesverwaltungsgericht (Kärnten, Salzburg, Vorarlberg, Burgenland, Steiermark)

Beispielfragen an die Module `KtnVergRSG.Nachpruefung`, `SbgVergKG.Nachpruefung`, `VbgVergNG.Nachpruefung`,
`BgldVergRSG.Nachpruefung` und `StmkVergRSG.Nachpruefung` (und den gemeinsamen Rahmen `LandesVergabe.Nachpruefung`). Die Antworten gelten im
Modell mit den dort genannten Lesarten; wo der Wortlaut zwei Lesarten zulässt, lautet die Antwort ‚Offen‘. Die Gesetze gelten für
Aufträge von Land, Gemeinden und deren Einrichtungen; bei Aufträgen des Bundes ist das Bundesverwaltungsgericht zuständig. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVergaberechtsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- **Frage:** Ich habe den Zuschlag nicht bekommen. Die Zuschlagsentscheidung kam in einem 2026 eingeleiteten Vergabeverfahren am
Montag, 2. März 2026, elektronisch, der Zuschlag ist noch nicht erteilt, ein Schlichtungsverfahren führe ich nicht. Reicht es, wenn
ich den Antrag am Freitag, 13. März, stelle?
**Antwort:** Nein. In Kärnten, Salzburg, Burgenland und der Steiermark ist Donnerstag, 12. März, der letzte Tag, in Vorarlberg
sicher nur Mittwoch, 11. März; im Zweifel den früheren Tag nehmen. Zuständig ist das Landesverwaltungsgericht (in Kärnten kann man
vorher die Ombudsstelle anrufen, auch das innerhalb der Frist). Beim Antrag fällt eine Pauschalgebühr an, deren Höhe die
Landesregierung festsetzt (in Vorarlberg höchstens 3.800 Euro je Antrag). Per E-Mail nicht erst nach den Amtsstunden des letzten Tages
schicken; mit der Post genügt die Aufgabe am letzten Tag. Der Antrag allein verhindert den Zuschlag nicht: Dafür zugleich eine einstweilige Verfügung beantragen. Ist der Zuschlag
erteilt, ist die Nachprüfung nicht mehr zulässig. Gilt für Aufträge von Land, Gemeinden und deren Einrichtungen, nicht für Aufträge
des Bundes. -/
theorem frage_zuschlag_nicht_bekommen_nein :
    AustrianLawLean.KtnVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.SbgVergKG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ false .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.BgldVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.StmkVergRSG.Nachpruefung.fristEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderBekanntmachung none
      ⟨2026, 3, 13⟩ = some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    AustrianLawLean.VbgVergNG.Nachpruefung.ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderTelefax none ⟨2026, 3, 13⟩ =
      some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- **Frage:** In Salzburg langt in einem 2026 eingeleiteten Vergabeverfahren am 2. März 2026 ein Antrag auf Nichtigerklärung ein. Entscheidet das Landesverwaltungsgericht am
20. April 2026 innerhalb der Frist?
**Antwort:** Nein. Sechs Wochen (§ 18) enden am 13. April 2026. Die Bestimmung nennt keine Folge für eine spätere Entscheidung; danach kann beim Verwaltungsgerichtshof ein Fristsetzungsantrag
gestellt werden. -/
theorem frage_sbg_sechs_wochen_nein :
    AustrianLawLean.SbgVergKG.Nachpruefung.entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 20⟩ = some .nein := by
  decide +kernel

/-- **Frage:** In Vorarlberg wird in einem 2026 eingeleiteten Vergabeverfahren eine Entscheidung am Montag, 2. März 2026,
veröffentlicht. Kann der Antrag am Donnerstag, 12. März 2026, noch gestellt werden?
**Antwort:** Offen. Ob der Tag der Veröffentlichung mitzählt, ist unklar: Sicher ist nur Mittwoch, 11. März. -/
theorem frage_vbg_veroeffentlichung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .veroeffentlichung none ⟨2026, 3, 12⟩
      = some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- **Frage:** In Vorarlberg wird 2026 ein Auftrag am Montag, 2. März, bekanntgemacht, die Angebotsfrist läuft bis Donnerstag,
12. März. Kann man die Ausschreibung noch am Montag, 9. März, anfechten?
**Antwort:** Offen. Nach dem Wortlaut geht es bis Donnerstag, 5. März (siebter Tag vor Ende der Angebotsfrist), im Zweifel einen Tag
früher. Ob die zehn Tage ab der Bekanntmachung mehr Zeit geben, sagt das Gesetz nicht. -/
theorem frage_vbg_ausschreibung_offen :
    AustrianLawLean.VbgVergNG.Nachpruefung.ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ .veroeffentlichung false none
      ⟨2026, 3, 9⟩ = some (.bis (.offen (⟨2026, 3, 5⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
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
