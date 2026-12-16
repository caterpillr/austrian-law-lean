import AustrianLawLean.AStG.VerfahrenAllaussagen

/-!
# Fragen: Fristen der Schlichtung für jedes Datum (Alternative-Streitbeilegung-Gesetz)

Beispielfragen zu `AStG/VerfahrenAllaussagen.lean`. Die Antworten gelten im Modell (Rechnung der Tage ohne Verschiebung über freie
Tage, siehe Kopf von `AStG/Verfahren.lean`). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: AStG: drei Fragen (Einreichfrist nach 365 Tagen, späteste Löschung der Daten, Ablehnung und Ergebnis) | `frage_einreichfrist_365_tage`, `frage_loeschung_spaetestens`, `frage_ablehnung_und_ergebnis`

namespace AustrianLawLean.Fragen.StreitbeilegungFristen

open AustrianLawLean.AStG
open AustrianLawLean.Grundlagen

/-- **Frage:** Die Verfahrensregeln der Schlichtungsstelle verlangen eine Beschwerde „binnen eines Jahres“. Ich habe mich beim Händler am
    20. Mai 2027 beschwert und reiche am 19. Mai 2028 bei der Stelle ein, also 365 Tage später. Kann sie mich wegen der Frist abweisen?
    **Antwort:** Nein. Eine Beschwerde, die höchstens 365 Tage nach dem Vorbringen beim Unternehmer eingeht, trägt nie eine Ablehnung wegen der
    Einreichfrist des § 6 Abs 6 Z 4 AStG, welche Frist die Verfahrensregeln auch festsetzen (zulässig ist nur eine Frist von mindestens
    einem Jahr). Nach mehr als 366 Tagen ist sie bei einer Frist von zwölf Monaten immer verspätet, der 366. Tag hängt davon ab, ob in die Frist ein
    29. Februar fällt. Ob die Stelle im Einzelfall ablehnen darf, hängt außerdem daran, dass die Ablehnung den Zugang zum Verfahren nicht
    erheblich beeinträchtigt (§ 6 Abs 6 letzter Satz); das prüft das Modell nicht. -/
theorem frage_einreichfrist_365_tage :
    (∀ m, Verfahren.ablehnbarWegenFrist ⟨2027, 5, 20⟩ ⟨2028, 5, 19⟩ m = false) ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 5, 20⟩ ⟨2028, 5, 22⟩ 12 = true := by
  have hd : (⟨2027, 5, 20⟩ : Datum).gueltig = true := by decide
  refine ⟨fun m => VerfahrenAllaussagen.nicht_ablehnbar_binnen_365_tagen _ _ m hd (by decide) (by decide +kernel), ?_⟩
  exact (VerfahrenAllaussagen.ablehnbar_zwoelf_monate_nach_366 _ _ hd (by decide)).2 (by decide +kernel)

/-- **Frage:** Die Schlichtungsstelle hat mir am 15. März 2027 das Ergebnis meines Verfahrens mitgeteilt und darf meine Daten nach drei
    Jahren löschen. Ab wann muss sie spätestens gelöscht haben?
    **Antwort:** Die Löschung ist in einem Zeitraum von drei Monaten nach Ablauf von drei Jahren ab der Mitteilung vorzunehmen (§ 8 Abs 2
    AStG). Nach der Rechnung des Modells läuft das dritte Jahr am 15. März 2030 ab, der Zeitraum geht vom 16. März bis 15. Juni 2030; ab dem
    16. Juni 2030 ist die Löschung überfällig. Allgemein ist die Löschung bei jeder gültigen Mitteilung ab 2000 spätestens nach mehr als 1188 Tagen überfällig, wann genau, hängt vom
    Datum ab. Ob die Stelle früher löschen darf, sagt der Satz nicht. -/
theorem frage_loeschung_spaetestens :
    Verfahren.loeschzeitraumEnde ⟨2027, 3, 15⟩ = ⟨2030, 6, 15⟩ ∧
    Verfahren.loeschlage ⟨2027, 3, 15⟩ ⟨2030, 6, 15⟩ = .imZeitraum ∧
    Verfahren.loeschlage ⟨2027, 3, 15⟩ ⟨2030, 6, 16⟩ = .ueberfaellig ∧
    (∀ m : Datum, m.gueltig = true → 2000 ≤ m.jahr → ∀ h : Datum, Datum.toTag m + 1188 < Datum.toTag h →
      Verfahren.loeschlage m h = .ueberfaellig) := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, fun m hm h2 h hh => ?_⟩
  exact (VerfahrenAllaussagen.loeschlage_sicher m h hm h2).2.2 hh

/-- **Frage:** Die Stelle lehnt meine Beschwerde ab und teilt mir das am 25. Jänner 2027 mit; die vollständigen Unterlagen hat sie am
    4. Jänner 2027 erhalten. War das rechtzeitig?
    **Antwort:** Ja, die drei Wochen des § 6 Abs 7 AStG enden nach der Rechnung des Modells am 25. Jänner 2027 (ein Montag, kein freier Tag; am 26. Jänner wäre die Verständigung feststehend verspätet). Ob dasselbe
    Datum für die Beschwerde gilt, wenn die Unterlagen erst später vollständig wurden, ist offen: § 6 Abs 7 knüpft an die „vollständigen
    Unterlagen“, § 14 Abs 1 an die „vollständige Beschwerde“. Fallen beide auf denselben Tag (Annahme), liegt das Ende der 90 Tage 69 Tage
    nach dem der drei Wochen. -/
theorem frage_ablehnung_und_ergebnis :
    Verfahren.verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja ∧
    Verfahren.verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = .nein ∧
    Verfahren.ergebnislage ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false .nein = .rechtzeitig ∧
    Datum.toTag (Verfahren.ergebnisfristEnde ⟨2027, 1, 4⟩) =
      Datum.toTag (Verfahren.verstaendigungsfristEnde ⟨2027, 1, 4⟩) + 69 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_⟩
  · exact (VerfahrenAllaussagen.verstaendigung_vor_ergebnisfrist ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false .nein (by decide +kernel)).1
  · exact (VerfahrenAllaussagen.verstaendigung_vor_ergebnisfrist ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false .nein (by decide +kernel)).2

end AustrianLawLean.Fragen.StreitbeilegungFristen
