import AustrianLawLean.BPraesWG.Ergebnis

/-!
# Fall: Die Bundespräsidentenwahl 2034 (fiktiver Fall)

## Sachverhalt

Die Bundesregierung setzt den Wahltag auf Sonntag, 23. April 2034 fest. Vier Wahlvorschläge werden
vorgelegt (alle Personen sind erfunden, sie heißen hier Wahlwerberin A bis Wahlwerber D):

* A und B legen je 7 000 Unterstützungserklärungen vor, mit Zustimmungserklärung und Kostenbeitrag,
  rechtzeitig (A am 45. Tag vor dem Wahltag um 10 Uhr).
* Der Vorschlag für C kommt am Mittwoch, 15. März 2034 (39 Tage vor dem Wahltag) mit 5 990
  Unterstützungserklärungen. Die Bundeswahlbehörde fordert den Vertreter am Donnerstag, 16. März 2034 auf,
  den Mangel binnen drei Tagen zu beheben. Er reicht die fehlenden Erklärungen am Sonntag, 19. März 2034 nach.
  Variante: erst am Montag, 20. März 2034.
* Der Vorschlag für D kommt am 40. Tag vor dem Wahltag um 9 Uhr mit 8 000 Unterstützungserklärungen, aber der
  Vertreter erlegt den Kostenbeitrag von 3 600 Euro nicht.
* Die Bundeswahlbehörde veröffentlicht die Wahlvorschläge für A, B und C (§ 9 Abs 1), den für D nicht.

Im ersten Wahlgang erhält A 1 500 000 gültige Stimmen, B und C je 1 050 000. Der Bundeswahlleiter zieht das
Los, es fällt auf B. Im zweiten Wahlgang erhält A 1 900 000 und B 1 900 001 gültige Stimmen. Die
Bundeswahlbehörde verlautbart das Ergebnis am Mittwoch, 24. Mai 2034. Die Anfechtung des Vertreters des
Vorschlags für A langt am Mittwoch, 31. Mai 2034 beim VfGH ein, die des Vertreters des Vorschlags für D
ebenso. Variante: Der Vertreter von A gibt die Anfechtung am 31. Mai zur Post, sie langt am 2. Juni ein.

## Was der Fall zeigt

* **Die Verbesserungsfrist endet am Sonntag (`c_rechtzeitig_verbessert`):** Die drei Tage laufen nach
  § 123 Abs 1 NRWO (über § 24 Abs 1 BPräsWG) über das Wochenende durch; die Nachreichung am Sonntag ist
  rechtzeitig, die am Montag nicht mehr. Das gilt nach der Lesart des Modells, dass der Tag der Aufforderung
  (Donnerstag, 16. März, im Modell der Tag des Zugangs) nicht mitzählt; zählte er mit, endete die Frist schon am
  Samstag, 18. März. Das BPräsWG sagt dazu nichts, auch die gefundenen Entscheidungen nicht.
* **Ohne Kostenbeitrag hilft keine Unterschrift (`d_nicht_eingebracht`):** Der Vorschlag für D gilt als
  nicht eingebracht (§ 7 Abs 9), ohne Verbesserungsauftrag (VfGH WI5/2016).
* **Niemand hat im ersten Wahlgang die Mehrheit, das Los entscheidet über den zweiten Platz
  (`erster_wahlgang`):** A hat 1 500 000 von 3 600 000 Stimmen, weniger als die Hälfte; B und C haben
  gleich viele Stimmen (§ 18 Satz 2).
* **Termine (`termine`):** Der zweite Wahlgang ist am vierten Sonntag, dem 21. Mai 2034; die Briefwahl
  dafür ist frühestens ab dem 2. Mai 2034 möglich (den Erhalt der Wahlkarte bildet das Modell nicht ab); die
  Anfechtungsfrist endet am 31. Mai 2034.
* **Eine Stimme entscheidet, die Anfechtung des Vertreters von A ist zulässig und rechtzeitig, die des
  Vertreters von D nicht zulässig (`zweiter_wahlgang_und_anfechtung`).** In der Variante ist sie verspätet:
  Nach § 123 Abs 2 NRWO zählt der Postlauf mit, nach VfGH WI11/2022 also das Einlangen. Ob die Anfechtung Erfolg hätte, sagt das Modell
  nicht.

## Verwendete Normen

§§ 6 bis 10, 17 bis 21, 24 BPräsWG; Art 60 B-VG; §§ 41, 123 NRWO (`BPraesWG/Wahlvorschlag.lean`,
`BPraesWG/Ergebnis.lean`).

## Nicht modelliert

Die Wählbarkeit der vier Wahlwerber (angenommen), die Gültigkeit einzelner Stimmzettel, der Ablauf des
Losentscheids, der Ausgang der Anfechtung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bundespraesidentenwahl

open BPraesWG Wahlvorschlag Ergebnis

/-- Tageszahl eines Datums (`AVG.Fristen.tagNr`). -/
abbrev tag (j m t : Nat) : Nat := AVG.Fristen.tagNr j m t

/-- Der Vorschlag für A: 45 Tage vor dem Wahltag, 7 000 Unterstützungserklärungen, ohne Mangel. -/
def vorschlagA : Vorschlag :=
  { tageVorWahltag := 45, minute := 10 * 60, unterstuetzungen := 7000, zustimmung := true,
    kostenbeitragErlegt := true, wahlwerberWaehlbar := true }

/-- Der Vorschlag für C: 39 Tage vor dem Wahltag, 5 990 Unterstützungserklärungen. -/
def vorschlagC : Vorschlag :=
  { tageVorWahltag := 39, minute := 10 * 60, unterstuetzungen := 5990, zustimmung := true,
    kostenbeitragErlegt := true, wahlwerberWaehlbar := true }

/-- Der Vorschlag für D: genug Unterschriften, kein Kostenbeitrag. -/
def vorschlagD : Vorschlag :=
  { tageVorWahltag := 40, minute := 9 * 60, unterstuetzungen := 8000, zustimmung := true,
    kostenbeitragErlegt := false, wahlwerberWaehlbar := true }

/-- Behoben ist der Mangel, wenn die Nachreichung spätestens am letzten Tag der Frist kommt. -/
def behobenAm (aufforderung nachreichung : Nat) : Bool :=
  nachreichung ≤ verbesserungsfristEnde aufforderung

/-- Hauptfall und Variante für C: Nachreichung am Sonntag, 19. März 2034 rechtzeitig, am Montag nicht. -/
theorem c_rechtzeitig_verbessert :
    pruefen vorschlagC = .verbesserungsauftrag .zuWenigUnterstuetzungen ∧
    AVG.Fristen.wtNr (tag 2034 3 19) = 6 ∧
    entsprichtNachPruefung vorschlagC (behobenAm (tag 2034 3 16) (tag 2034 3 19)) = true ∧
    entsprichtNachPruefung vorschlagC (behobenAm (tag 2034 3 16) (tag 2034 3 20)) = false := by
  decide

/-- D: nicht eingebracht, auch mit 8 000 Unterschriften. -/
theorem d_nicht_eingebracht :
    pruefen vorschlagD = .nichtEingebracht .keinKostenbeitrag ∧
    entsprichtNachPruefung vorschlagD true = false := by
  decide

/-- Der erste Wahlgang: keine Mehrheit; A ist sicher in der engeren Wahl, zwischen B und C entscheidet das
    Los. -/
theorem erster_wahlgang :
    gewaehlt [1500000, 1050000, 1050000] = none ∧
    platz [1500000, 1050000, 1050000] 0 (by decide) = .sicher ∧
    platz [1500000, 1050000, 1050000] 1 (by decide) = .los ∧
    platz [1500000, 1050000, 1050000] 2 (by decide) = .los := by
  decide

/-- Die Termine: Wahltag Sonntag; zweiter Wahlgang Sonntag, 21. Mai 2034; Briefwahl ab 2. Mai 2034, am 1. Mai
    noch nicht (§ 10 Abs 4: frühestens am neunten Tag nach dem 23. April); Ende der Anfechtungsfrist 31. Mai
    2034. -/
theorem termine :
    AVG.Fristen.wtNr (tag 2034 4 23) = 6 ∧
    zweiterWahlgang (tag 2034 4 23) = tag 2034 5 21 ∧
    briefwahlZweiterWahlgangMoeglich (tag 2034 4 23) (tag 2034 5 1) = false ∧
    briefwahlZweiterWahlgangMoeglich (tag 2034 4 23) (tag 2034 5 2) = true ∧
    anfechtungsfristEnde (tag 2034 5 24) = tag 2034 5 31 := by
  decide

/-- Der zweite Wahlgang: B ist mit einer Stimme Vorsprung gewählt. Die am 31. Mai eingelangte Anfechtung des
    Vertreters von A (veröffentlichter Vorschlag) ist rechtzeitig und voll zulässig, in der Variante (Einlangen
    am 2. Juni) verspätet; der Vertreter von D (zu Recht nicht veröffentlicht) ist nicht legitimiert. -/
theorem zweiter_wahlgang_und_anfechtung :
    engereWahl 1900000 1900001 = .zweiterGewaehlt ∧
    anfechtungRechtzeitig (tag 2034 5 24) (tag 2034 5 31) = true ∧
    anfechtungRechtzeitig (tag 2034 5 24) (tag 2034 6 2) = false ∧
    pruefen vorschlagA = .entspricht ∧
    legitimation (rolleDesVertreters vorschlagA false true) = .voll ∧
    legitimation (rolleDesVertreters vorschlagD true false) = .keine := by
  decide

end AustrianLawLean.Faelle.Bundespraesidentenwahl
