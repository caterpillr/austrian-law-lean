import AustrianLawLean.AStG.VerfahrenAllaussagen

/-!
# Fragen: Fristen der Schlichtung für jedes Datum (Alternative-Streitbeilegung-Gesetz)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AStG (Gesetzesnummer `20009242`): § 6 (`NOR40173787`), § 8 (`NOR40202322`), § 14 (`NOR40173795`).

Beispielfragen zu `AStG/VerfahrenAllaussagen.lean`. Die Antworten gelten im Modell (Rechnung der Tage ohne Verschiebung über freie
Tage, siehe Kopf von `AStG/Verfahren.lean`, wo die Verschiebung offen ist). Die Beispieldaten sind so gewählt, dass die rechnerischen Enden auf Werktage fallen;
dann geht die Antwort mit und ohne Verschiebung gleich aus. Wo eine Antwort an einem möglichen verschobenen Ende hängen könnte, sagt sie das. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: AStG: drei Fragen (Einreichfrist nach 365 Tagen, späteste Löschung der Daten, Ablehnung und Ergebnis) | `frage_einreichfrist_365_tage`, `frage_loeschung_spaetestens`, `frage_ablehnung_und_ergebnis`

namespace AustrianLawLean.Fragen.StreitbeilegungFristen

open AustrianLawLean.AStG
open AustrianLawLean.Grundlagen

/-- **Frage:** Die Verfahrensregeln der Schlichtungsstelle verlangen eine Beschwerde ‚binnen eines Jahres‘ (§ 6 Abs 6 Z 4: „von zumindest einem Jahr“). Ich habe mich beim Händler am
    18. Mai 2027 beschwert und reiche am 17. Mai 2028 bei der Stelle ein, also 365 Tage später. Kann sie mich wegen der Frist abweisen?
    **Antwort:** Nein. Eine Beschwerde, die höchstens 365 Tage nach dem Vorbringen beim Unternehmer eingeht, trägt nie eine Ablehnung wegen der
    Einreichfrist des § 6 Abs 6 Z 4 AStG, welche zulässige Frist (mindestens ein Jahr) die Verfahrensregeln auch festsetzen (Lesart des Moduls: eine kürzere Frist trägt keine Ablehnung; der Wortlaut lässt offen, ob sie stattdessen als ein Jahr gilt). Nach mehr als 366 Tagen ist sie bei einer Frist von zwölf Monaten im rechnerischen Modell (ohne Verschiebung über freie Tage) verspätet, der 366. Tag hängt davon ab, ob in die Frist ein
    29. Februar fällt. Beispiel: Vorbringen am 18. Mai 2027, rechnerisches Ende Donnerstag, 18. Mai 2028 (ein Werktag, die Verschiebung ändert nichts), Eingang am Montag, 22. Mai 2028 (370 Tage): verspätet.
    Fällt das rechnerische Ende dagegen auf einen Samstag, Sonntag oder Feiertag, kann es nach einer Lesart erst auf den nächsten Werktag rücken (Art 5 EuFrÜb; offen, `AStG.Verfahren`); dann ist die Beschwerde in den Tagen dazwischen noch rechtzeitig, und
    die Aussage ‚immer verspätet‘ gilt nur ohne Verschiebung. Ob die Stelle im Einzelfall ablehnen darf, hängt außerdem daran, dass die Ablehnung den Zugang zum Verfahren nicht
    erheblich beeinträchtigt (§ 6 Abs 6 letzter Satz); das prüft das Modell nicht. -/
theorem frage_einreichfrist_365_tage :
    (∀ m, Verfahren.ablehnbarWegenFrist ⟨2027, 5, 18⟩ ⟨2028, 5, 17⟩ m = false) ∧
    Verfahren.ablehnbarWegenFrist ⟨2027, 5, 18⟩ ⟨2028, 5, 22⟩ 12 = true := by
  have hd : (⟨2027, 5, 18⟩ : Datum).gueltig = true := by decide
  refine ⟨fun m => VerfahrenAllaussagen.nicht_ablehnbar_binnen_365_tagen _ _ m hd (by decide) (by decide +kernel), ?_⟩
  exact (VerfahrenAllaussagen.ablehnbar_zwoelf_monate_nach_366 _ _ hd (by decide)).2 (by decide +kernel)

/-- **Frage:** Die Schlichtungsstelle hat mir am 12. März 2027 das Ergebnis meines Verfahrens mitgeteilt. Ist die Löschung meiner Daten
    am 13. Juni 2030 überfällig?
    **Antwort:** Ja, im Modell. Die Löschung ist in einem Zeitraum von drei Monaten nach Ablauf von drei Jahren ab der Mitteilung vorzunehmen (§ 8 Abs 2
    AStG). Nach der Rechnung des Modells läuft das dritte Jahr am Dienstag, 12. März 2030 ab, der Zeitraum geht vom 13. März bis Mittwoch, 12. Juni 2030; beide Tage sind Werktage, die Antwort
    hängt also nicht davon ab, ob ein Ende an einem freien Tag verschoben wird. Ab dem 13. Juni 2030 ist die Löschung überfällig. Allgemein ist die Löschung bei jeder gültigen Mitteilung ab 1600 im Modell (ohne Verschiebung über freie Tage; fällt ein Ende auf einen freien Tag, kann es nach einer
    offenen Lesart später liegen) spätestens nach mehr als 1188 Tagen überfällig, wann genau, hängt vom Datum ab. Ob die Stelle früher löschen darf, sagt der Satz nicht. -/
theorem frage_loeschung_spaetestens :
    Verfahren.loeschzeitraumEnde ⟨2027, 3, 12⟩ = ⟨2030, 6, 12⟩ ∧
    Verfahren.loeschlage ⟨2027, 3, 12⟩ ⟨2030, 6, 12⟩ = .imZeitraum ∧
    Verfahren.loeschlage ⟨2027, 3, 12⟩ ⟨2030, 6, 13⟩ = .ueberfaellig ∧
    (∀ m : Datum, m.gueltig = true → 1600 ≤ m.jahr → ∀ h : Datum, Datum.toTag m + 1188 < Datum.toTag h →
      Verfahren.loeschlage m h = .ueberfaellig) := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, fun m hm h2 h hh => ?_⟩
  exact (VerfahrenAllaussagen.loeschlage_sicher m h hm h2).2.2 hh

/-- **Frage:** Die Stelle lehnt meine Beschwerde ab und teilt mir das am 25. Jänner 2027 mit; die vollständigen Unterlagen hat sie am
    4. Jänner 2027 erhalten. War das rechtzeitig?
    **Antwort:** Ja, die drei Wochen des § 6 Abs 7 AStG enden nach der Rechnung des Modells am 25. Jänner 2027 (ein Montag, kein freier Tag; am 26. Jänner wäre die Verständigung feststehend verspätet). Ob dasselbe
    Datum für die Beschwerde gilt, wenn die Unterlagen erst später vollständig wurden, ist offen: § 6 Abs 7 knüpft an die „vollständigen
    Unterlagen“, § 14 Abs 1 an die „vollständige Beschwerde“. Fallen beide auf denselben Tag (Annahme), liegt das rechnerische Ende der 90 Tage 69 Tage
    nach dem der drei Wochen (der 4. April 2027 ist ein Sonntag; ob das Ende dort stehen bleibt oder auf den Montag rückt, ist offen und ändert nichts an der Antwort). -/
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
