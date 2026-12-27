import AustrianLawLean.Grundlagen.Fristende

/-!
# Fristen, die von einem Tag zurück gerechnet werden (§ 74 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 74 (`NOR12124161`).

Manche Fristen der Schule laufen rückwärts, etwa drei Wochen vor dem Ende des ersten Semesters (§ 12a Abs 2) oder vier Wochen vor der nächsten Veranstaltung (§ 13a Abs 3). Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, ist nicht geklärt, was gilt:

* § 74 Abs 4: „Fällt das Ende einer Frist auf einen Samstag, Sonn- oder Feiertag, so ist der nächste Werktag als letzter Tag der Frist anzusehen.“ Nach dem Wortlaut könnte das auch hier gelten, dann wäre länger Zeit.
* Der Zweck einer solchen Frist ist, dass die Schule genug Zeit hat. Dann rückt der Tag nicht nach hinten. Er bleibt, oder es zählt der Werktag davor.

Das Modell rechnet den Werktag davor und den Werktag danach. Bis zum ersten ist es sicher rechtzeitig, nach dem zweiten sicher zu spät, dazwischen `offen`.

## Zweifel

* **Welche Lesart gilt?** Rechtsprechung zu § 74 Abs 4 bei zurück gerechneten Fristen ist nicht gefunden. Für das Verfahren gegen Entscheidungen der Schule rechnet `SchUG.Widerspruch` vorwärts, dort ist die Regel klar.
* **Fristen für die Schule selbst:** § 74 unterscheidet nicht, für wen eine Frist läuft. Ob die Schule den nächsten Werktag für sich nutzen darf, etwa bei einer Mitteilung an die Eltern, ist nicht entschieden (`mitOderOhneVerlaengerung`).
* **Karfreitag:** Ob er wie ein Feiertag zählt, ist offen (`Grundlagen.Fristende`). Hier wirkt er in beide Richtungen als möglicher freier Tag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 74 SchUG: Fristen, die von einem Tag zurück gerechnet werden, an freien Tagen | `rueckwaerts_beispiele`, `rueckwaerts_ordnung`

namespace AustrianLawLean.SchUG.Rueckwaertsfrist

open Grundlagen
open Grundlagen.Fristende

/-- Der letzte Tag einer zurück gerechneten Frist. `frueh` und `spaet`: die rechnerischen letzten Tage nach der strengen und der großzügigen Zählung, oft derselbe Tag. -/
def ende (frueh spaet : Nat) : Ende :=
  Ende.aus (rueckVerschiebeP (Regel.art5.frei argKalender true) 14 frueh) (Regel.art5.verschiebe argKalender true spaet)

/-- Das Ende einer Frist, bei der offen ist, ob § 74 Abs 4 sie verlängert, etwa wenn die Schule selbst etwas bis dahin tun muss oder ein Termin höchstens so weit hinausgeschoben werden darf: der rechnerische Tag oder der nächste Werktag. -/
def mitOderOhneVerlaengerung (letzterTag : Nat) : Ende := Ende.aus letzterTag (Regel.art5.verschiebe argKalender true letzterTag)

/-- An einem Werktag steht das Ende fest. Am Sonntag, 10. Jänner 2027, ist offen, ob der Montag noch zählt, am Karfreitag, 26. März, ob es der Dienstag nach Ostern tut. -/
theorem verlaengerung_offen :
    mitOderOhneVerlaengerung (Datum.toTag ⟨2027, 1, 13⟩) = .am (Datum.toTag ⟨2027, 1, 13⟩) ∧
    mitOderOhneVerlaengerung (Datum.toTag ⟨2027, 1, 10⟩) = .offen (Datum.toTag ⟨2027, 1, 10⟩) (Datum.toTag ⟨2027, 1, 11⟩) ∧
    mitOderOhneVerlaengerung (Datum.toTag ⟨2027, 3, 26⟩) = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) := by
  decide +kernel

/-- Fällt der letzte Tag auf Mittwoch, 13. Jänner 2027, steht er fest. Beim Sonntag, 10. Jänner, ist es zwischen Freitag, 8., und Montag, 11., offen. Am Karfreitag, 26. März, ist es zwischen dem Donnerstag davor und dem Dienstag nach Ostern offen. -/
theorem rueckwaerts_beispiele :
    ende (Datum.toTag ⟨2027, 1, 13⟩) (Datum.toTag ⟨2027, 1, 13⟩) = .am (Datum.toTag ⟨2027, 1, 13⟩) ∧
    ende (Datum.toTag ⟨2027, 1, 10⟩) (Datum.toTag ⟨2027, 1, 10⟩) = .offen (Datum.toTag ⟨2027, 1, 8⟩) (Datum.toTag ⟨2027, 1, 11⟩) ∧
    ende (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 26⟩) = .offen (Datum.toTag ⟨2027, 3, 25⟩) (Datum.toTag ⟨2027, 3, 30⟩) := by
  decide +kernel

/-- Der sichere Tag liegt nie nach dem rechnerischen, der späteste nie davor. -/
theorem rueckwaerts_ordnung (frueh spaet : Nat) : (ende frueh spaet).frueh ≤ frueh ∧ spaet ≤ (ende frueh spaet).spaet := by
  unfold ende
  rw [aus_frueh, aus_spaet]
  exact ⟨rueckVerschiebeP_le _ _ _, verschiebe_nie_frueher _ _ _ _⟩

end AustrianLawLean.SchUG.Rueckwaertsfrist
