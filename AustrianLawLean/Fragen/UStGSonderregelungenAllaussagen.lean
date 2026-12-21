import AustrianLawLean.UStG.SonderregelungenAllaussagen

/-!
# Fragen: Fristen der Sonderregelungen für Drittlandsunternehmer, Versandhandel und Einfuhr

Beispielfragen an `UStG.SonderregelungenAllaussagen` (§§ 25a, 25b, 26a UStG 1994). Die Antworten gelten im Modell
(Dateikopf von `UStG.Sonderregelungen` und `UStG.SonderregelungenAllaussagen`: Fristen ohne Verschiebung auf einen Werktag, die
Sperre endet am Tag vor dem zweiten Jahrestag, Jahre ab 2000). Stand 21. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UStGSonderregelungenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum (toTag)
open AustrianLawLean.UStG.Sonderregelungen

/-- **Frage:** Ein Unternehmer aus einem Drittland nimmt die Sonderregelung nach § 25a UStG in Anspruch. Hat er nach dem Ende jedes
    Kalendervierteljahres mindestens 30 Tage Zeit für die Steuererklärung?
    **Antwort:** Ja: Die Frist ist der letzte Tag des Folgemonats; das sind in jedem Jahr ab 2000 und für jedes Vierteljahr 30 oder
    31 Tage nach dem Quartalsende (30 nach dem ersten Vierteljahr, 31 nach den anderen drei). -/
theorem frage_quartal_dreissig_tage (j n : Nat) (hj : 2000 ≤ j) (h1 : 1 ≤ n) (h2 : n ≤ 4) :
    toTag (periodenende .quartal j n) + 30 ≤ toTag (erklaerungsfrist .quartal j n) ∧
      toTag (erklaerungsfrist .quartal j n) ≤ toTag (periodenende .quartal j n) + 31 :=
  erklaerungsfrist_abstand_quartal j n hj h1 h2

/-- **Frage:** Ein Unternehmer will die Sonderregelung nach § 25a mit Wirkung vom 1. 1. 2027 beenden und erklärt das am 17. 12. 2026. Ist das
    rechtzeitig (spätestens fünfzehn Tage vor Ablauf des vorangehenden Kalendervierteljahres)?
    **Antwort:** Offen: Läuft das Vierteljahr mit seinem letzten Tag (31. 12.) ab, war der 16. 12. der letzte Tag, die Erklärung ist zu spät
    (Lesart A). Läuft es mit dem Beginn des 1. 1. ab, war der 17. 12. der letzte Tag (Lesart B). Der Unterschied beträgt für jede Wirkung
    genau einen Tag; er betrifft nur die Erklärung genau 15 Tage vor dem Tag der Wirkung. Der Text sagt nichts dazu. -/
theorem frage_beendigung_17_dezember :
    beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 17⟩ = false ∧ beendigungMoeglichB .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 17⟩ = true ∧
    ∀ (p : Periode) (w e : Datum), w.gueltig = true → 2001 ≤ w.jahr → e.gueltig = true → 2000 ≤ e.jahr →
      (beendigungMoeglichB p w e = true ∧ beendigungMoeglich p w e = false ↔
        istPeriodenbeginn p w = true ∧ toTag e + 15 = toTag w) :=
  ⟨by decide +kernel, by decide +kernel, fun p w e hw hj he hej => (beendigung_lesarten_unterschied p w e hw hj he hej).2⟩

/-- **Frage:** Wer wegen wiederholter Verstöße ausgeschlossen wird, kann die Sonderregelung zwei Jahre lang nicht in Anspruch nehmen. Sind das
    immer 730 Tage?
    **Antwort:** Nein: 730 oder 731 Tage, je nach Beginn (im Modell, Annahme: die Sperre endet am Tag
    vor dem zweiten Jahrestag). Ab Wirksamkeit am 31. 1. 2026 sind es 730 Tage, ab 1. 3. 2027 731. Für jede Wirksamkeit ab 2000 gilt:
    Vor 730 Tagen ist man gesperrt, ab 731 Tagen nicht mehr. -/
theorem frage_sperre_730_tage :
    toTag (Datum.plusJahre ⟨2026, 1, 31⟩ 2) = toTag ⟨2026, 1, 31⟩ + 730 ∧ toTag (Datum.plusJahre ⟨2027, 3, 1⟩ 2) = toTag ⟨2027, 3, 1⟩ + 731 ∧
    ∀ w h : Datum, w.gueltig = true → 2000 ≤ w.jahr → h.gueltig = true → 2000 ≤ h.jahr →
      (toTag w ≤ toTag h → toTag h < toTag w + 730 → gesperrt w h = true) ∧ (toTag w + 731 ≤ toTag h → gesperrt w h = false) :=
  ⟨by decide +kernel, by decide +kernel, fun w h hw hwj hh hhj => sperre_laenge w h hw hwj hh hhj⟩

/-- **Frage:** Ist die Steuer für eine Einfuhr nach der Sonderregelung des § 26a UStG im Modell früher fällig als der Tag, bis zu dem die
    Erklärung nach der Sonderregelung für den Einfuhr-Versandhandel (§ 25b Abs 3) für denselben Monat abzugeben ist?
    **Antwort:** Ja, im Modell für jeden Monat ab 2000: Der 15. des Folgemonats (§ 26a Abs 5 Satz 4) liegt 13 bis 16 Tage vor dem letzten Tag
    des Folgemonats. Das vergleicht nur die Modellfristen; beide Regelungen betreffen verschiedene Sachverhalte, und ein Vergleich steht im
    Gesetz nicht. -/
theorem frage_einfuhr_frueher (j n : Nat) (hj : 2000 ≤ j) (h1 : 1 ≤ n) (h2 : n ≤ 12) :
    toTag (faelligkeit26a j n) + 13 ≤ toTag (erklaerungsfrist .monat j n) ∧
      toTag (erklaerungsfrist .monat j n) ≤ toTag (faelligkeit26a j n) + 16 :=
  faelligkeit26a_frueher j n hj h1 h2

end AustrianLawLean.Fragen.UStGSonderregelungenAllaussagen
