import AustrianLawLean.BgldLKFG.Klubfinanzierung
import AustrianLawLean.NOeLKFG.Klubbeitrag
import AustrianLawLean.OoeLKFG.Landesbeitrag

/-!
# Fragen: Klubfinanzierung in Burgenland, Niederösterreich und Oberösterreich

Beispielfragen an die Module `BgldLKFG.Klubfinanzierung`, `NOeLKFG.Klubbeitrag` und `OoeLKFG.Landesbeitrag`. Die Antworten
gelten im Modell, mit der Fassung am 1. Jänner 2027. Beträge ohne die Erhöhungen, die die Gesetze an Gehälter oder Indizes
binden, sind als Untergrenze oder offen gekennzeichnet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagsklubsFinanzierung

open AustrianLawLean.Grundlagen AustrianLawLean.Landtagsklubs

/-! ## Burgenland -/

/-- **Frage:** Gehört zu Ihrem Klub im Burgenland ein Mitglied der Landesregierung, das bei der Verteilung mitzählt?
    **Antwort:** Nein. Ein Regierungsmitglied gehört zum Klub, wird bei der Berechnung des Anteils aber nicht mitgezählt
    (§ 2 Abs 2 und 3 Bgld LKFG). Hat Ihr Klub vier Mitglieder, davon eines in der Landesregierung, zählt er drei. -/
theorem frage_bgld_regierung_zaehlt_nicht :
    BgldLKFG.zaehlendeMitglieder 4 1 = some 3 := by
  decide

/-- **Frage:** Bekommt Ihr Klub im Burgenland die Unterstützung zu festen Terminen im Jahr?
    **Antwort:** Ja: in vier gleich großen Teilbeträgen, am 1. Februar, 1. Mai, 1. August und 1. November des Jahres
    (§ 3 Abs 1 Bgld LKFG). Geht der Jahresbetrag nicht in vier gleiche Cent-Teile auf, ist die Höhe der Teile offen. -/
theorem frage_bgld_termine :
    BgldLKFG.zahlungstermine 2027 = [⟨2027, 2, 1⟩, ⟨2027, 5, 1⟩, ⟨2027, 8, 1⟩, ⟨2027, 11, 1⟩] := by
  decide

/-- **Frage:** Wenn im Burgenland am 15. März ein Abgeordneter in Ihren Klub wechselt, ab wann ändert sich die Höhe
der Unterstützung?
    **Antwort:** Ab dem 1. April: ab dem Monatsersten, der der Veränderung folgt (§ 3 Abs 2 Bgld LKFG). -/
theorem frage_bgld_neuberechnung :
    monatserstesNach ⟨2027, 3, 15⟩ = ⟨2027, 4, 1⟩ := by
  decide

/-! ## Niederösterreich -/

/-- **Frage:** Ihre Partei hat drei Abgeordnete im Niederösterreichischen Landtag und kein Mitglied der Landesregierung. Können die
drei einen Landtagsklub bilden?
    **Antwort:** Nein. Ein Klub entsteht erst, wenn mehr als drei Abgeordnete derselben Partei angehören; mit vier
    Abgeordneten ist es so weit (§ 1 Abs 1 NÖ LKFG). Ob ein Regierungsmitglied der Partei mitzählt, sagt der Text nicht; mit einem
    solchen wäre die Antwort offen. -/
theorem frage_noe_drei_nein :
    NOeLKFG.klubBildetMitRegierung 3 0 = .nein ∧ NOeLKFG.klubBildetMitRegierung 4 0 = .ja ∧
      NOeLKFG.klubBildetMitRegierung 3 1 = .offen := by
  decide

/-- **Frage:** Der neugewählte Niederösterreichische Landtag tagt erstmals am 15. Jänner 2027. Ab wann bekommt ein
Klub, der dann entsteht, die Förderung?
    **Antwort:** Ab dem 1. April 2027: die Förderung gebührt ab dem Quartal, das auf die erste Sitzung folgt (§ 2 Abs 3
    NÖ LKFG). -/
theorem frage_noe_beginn :
    NOeLKFG.foerderBeginn ⟨2027, 1, 15⟩ = ⟨2027, 4, 1⟩ := by
  decide

/-- **Frage:** Wie hoch ist der Anteil eines Klubs in Niederösterreich, wenn es 1.000.000 Wahlberechtigte gab, 700.000
gültige Stimmen insgesamt und Ihr Klub 70.000?
    **Antwort:** Das ist offen. Mit dem Betrag von 2,82 Euro je Wahlberechtigtem aus dem Jahr 2003 ergäbe sich mindestens
    282.000 Euro (§ 2 Abs 2 NÖ LKFG). Die Erhöhung nach § 4 an die Gehälter ist nicht gerechnet, der geltende Betrag ist
    deshalb höher und offen. -/
theorem frage_noe_anteil :
    NOeLKFG.klubAnteilCent? 1000000 700000 70000 = some 28200000 := by
  decide

/-! ## Oberösterreich -/

/-- **Frage:** Bis wann muss Ihr Klub in Oberösterreich den Antrag für den Landesbeitrag des Jahres 2027 stellen?
    **Antwort:** Bis 31. Dezember 2026. Wer später beantragt, verliert den Anspruch (§ 1 Abs 3 Oö LKFG). Ob ein
    Wochenende den Termin verschiebt, sagt das Gesetz nicht; das ist offen. -/
theorem frage_ooe_antrag :
    OoeLKFG.antragsfrist 2027 = ⟨2026, 12, 31⟩ := by
  decide

/-- **Frage:** Bekommt Ihr Klub in Oberösterreich einen Aufschlag von 3 %, wenn 3 der 7 Landtagsabgeordneten des Klubs Frauen sind?
    **Antwort:** Ja. Mehr als 40 % der Abgeordneten des Klubs sind Frauen; 3 von 7 sind 42,9 % (§ 2 Abs 3 Oö LKFG). Bei genau
    2 von 5 (40 %) gibt es keinen Aufschlag. -/
theorem frage_ooe_zuschlag :
    OoeLKFG.frauenanteilUeber40 3 7 = true ∧ OoeLKFG.frauenanteilUeber40 2 5 = false := by
  decide

/-- **Frage:** Wird der Gesamtbetrag in Oberösterreich für die Jahre 2026 und 2027 angepasst?
    **Antwort:** Nein. Für diese Jahre entfällt die Anpassung; es bleibt der Betrag des Vorjahres (§ 2 Abs 4 Oö LKFG in
    der Fassung LGBl. Nr. 122/2026). Ab 2028 wird wieder angepasst. -/
theorem frage_ooe_2026_2027 (v a b : Nat) :
    OoeLKFG.gesamtbetragCent? 2026 v a b = some v ∧ OoeLKFG.gesamtbetragCent? 2027 v a b = some v :=
  ⟨OoeLKFG.anpassung_2026_entfaellt v a b, OoeLKFG.anpassung_2027_entfaellt v a b⟩

end AustrianLawLean.Fragen.LandtagsklubsFinanzierung
