import AustrianLawLean.WrBaumSchG.Schutz
import AustrianLawLean.WrBaumSchG.Bewilligung
import AustrianLawLean.WrBaumSchG.Strafen

/-!
# Fall: Ein Neubau im Garten, zwei geschützte Bäume und eine zu frühe Fällung (fiktiver Fall)

## Sachverhalt

Eine Grundeigentümerin in Wien will auf ihrem Bauplatz ein Haus bauen. Auf dem Grundstück stehen eine Linde mit 90 cm
und eine Vogelkirsche mit 45 cm Stammumfang (gemessen in 1 m Höhe), außerdem ein Walnussbaum mit 120 cm und eine Birke
mit 38 cm. Kein Ausnahmegrund des § 1 Abs 2 liegt vor. Ohne die Entfernung von Linde und Vogelkirsche wäre der Bauplatz
nicht zur Gänze bebaubar (§ 4 Abs 1 Z 4). Der Bewilligungsbescheid wird am 10. März 2026 rechtskräftig. Die
Baubeginnsanzeige langt am 20. März 2026 bei der Baubehörde ein. Die Grundeigentümerin lässt beide Bäume am 12. März 2026
entfernen. Auf ihrem Grundstück pflanzt sie fünf Ersatzbäume; der Bescheid stellt fest, dass der Ersatzpflanzung im Übrigen
nicht entsprochen werden kann.

Welche Bäume sind geschützt, wie viele Ersatzbäume sind zu pflanzen, was kostet die Ausgleichsabgabe, durfte sie am
12. März 2026 fällen, und was droht dafür?

## Was der Fall zeigt

* **Nur zwei der vier Bäume sind geschützt (`fall_schutz`).** Die Birke bleibt unter 40 cm, die Walnuss ist ein Obstbaum
  der Liste (§ 1 Abs 2 Z 3); Linde und Vogelkirsche sind geschützt, denn die Vogelkirsche nimmt die Liste ausdrücklich aus.
* **Sechs und drei Ersatzbäume, neun zusammen (`fall_ersatz`).** Bei Z 4 gilt je angefangene 15 cm ein Ersatzbaum
  (§ 6 Abs 2): 90 cm sind genau sechs mal 15, 45 cm genau drei mal 15 (beides ohne Aufrunden, auf der Grenze).
* **Vier fehlen, 20.000 Euro (`fall_abgabe`).** Neun gefordert, fünf gepflanzt: Vier fehlen, die Ausgleichsabgabe beträgt vier mal den
  Einheitssatz (§ 9 Abs 3): 20.000 Euro, wenn die Fassung bis 31. 12. 2026 anzuwenden ist; 20.920 Euro nach der Fassung ab
  1. 1. 2027 (Annahme: Stichtag des Bescheids; welcher Stichtag zählt, entscheidet das Modell nicht).
* **Die Bewilligung gilt, doch § 11a bremst (`fall_fristen`).** Am 12. März 2026 ist der Bescheid rechtskräftig (§ 5 Abs 5, die
  Bewilligung gilt zwei Jahre, § 5 Abs 6), aber die Baubeginnsanzeige ist erst am 20. März eingelangt: Vor diesem Tag
  durfte bei einer Bewilligung nach Z 4 nicht entfernt werden (§ 11a).
* **Im Modell eine Übertretung nach Z 6 (`fall_strafe`).** Die Entfernung vor dem Einlangen der Baubeginnsanzeige fällt unter
  § 13 Abs 2 Z 6 (die Zuordnung ist Anwendung, der Satz zeigt nur den Rahmen; Z 2 und Z 3 scheiden aus, weil eine Bewilligung
  vorliegt): Geldstrafe bis 12.000 Euro, Ersatzfreiheitsstrafe bis zwei Wochen (Abs 3); die Fassung
  der Z 1 bis 4 mit 1.000 bis 70.000 Euro trifft sie nicht.

## Verwendete Normen

§§ 1, 4, 5, 6, 9, 11a, 13 Wiener Baumschutzgesetz (`WrBaumSchG/Schutz.lean`, `WrBaumSchG/Bewilligung.lean`,
`WrBaumSchG/Strafen.lean`).

## Nicht modelliert

* Die Prüfung der Voraussetzung der Z 4 (nur als Wertung; der Richtwert von höchstens 20 v. H. in den Bauklassen I und II ist
  mangels Angabe von Bauklasse und Bauweise nicht geprüft), die Beurteilung eines anderen Ersatzstandortes (§ 6 Abs 3), die
  Wiederherstellung (§ 13a), die Strafbemessung im Einzelnen und die Frage, welcher Stichtag für den Einheitssatz zählt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Baumfaellung

open WrBaumSchG

/-- Die vier Bäume des Grundstücks sind (Linde 90 cm, Vogelkirsche 45 cm, Walnuss 120 cm, Birke 38 cm): geschützt,
    geschützt, nicht geschützt, nicht geschützt. -/
theorem fall_schutz :
    Schutz.geschuetzt 90 .andere Schutz.Ausnahmen.keine = .ja ∧
    Schutz.geschuetzt 45 .vogelkirsche Schutz.Ausnahmen.keine = .ja ∧
    Schutz.geschuetzt 120 .walnuss Schutz.Ausnahmen.keine = .nein ∧
    Schutz.geschuetzt 38 .andere Schutz.Ausnahmen.keine = .nein := by
  decide

/-- Bei Z 4 sind für die Linde sechs und für die Vogelkirsche drei Ersatzbäume zu pflanzen, zusammen neun. -/
theorem fall_ersatz :
    Bewilligung.ersatz .z4 90 = .genau 6 ∧ Bewilligung.ersatz .z4 45 = .genau 3 ∧
    (Bewilligung.ersatz .z4 90).hoechstzahl + (Bewilligung.ersatz .z4 45).hoechstzahl = 9 := by
  decide

/-- Neun gefordert, fünf gepflanzt: vier fehlen; Ausgleichsabgabe 20.000 Euro (Fassung bis 31. 12. 2026) oder
    20.920 Euro (ab 1. 1. 2027), in Cent. -/
theorem fall_abgabe :
    Bewilligung.abgabe (Bewilligung.einheitssatz ⟨2026, 3, 20⟩) 9 5 = 2000000 ∧
    Bewilligung.abgabe (Bewilligung.einheitssatz ⟨2027, 1, 1⟩) 9 5 = 2092000 := by
  decide

/-- Am 12. März 2026 ist die am 10. März 2026 rechtskräftig gewordene Bewilligung zulässig (Lage), aber die Baubeginnsanzeige
    langte erst am 20. März ein: Am 12. März ist die Entfernung nach § 11a nein, am 21. März ja. -/
theorem fall_fristen :
    Bewilligung.lage ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ = .zulaessig ∧
    Bewilligung.nachBaubeginnsanzeige ⟨2026, 3, 20⟩ ⟨2026, 3, 12⟩ = .nein ∧
    Bewilligung.nachBaubeginnsanzeige ⟨2026, 3, 20⟩ ⟨2026, 3, 21⟩ = .ja := by
  decide

/-- Die Entfernung vor der Baubeginnsanzeige ist eine Übertretung nach Z 6, nicht der schwereren Gruppe Z 1 bis 4: bis
    12.000 Euro, zwei Wochen Ersatzfreiheitsstrafe. -/
theorem fall_strafe :
    Strafen.Uebertretung.vorBaubeginnsanzeige.schwer = false ∧
    Strafen.rahmen .vorBaubeginnsanzeige = ⟨0, 1200000, 2⟩ := by
  decide

end AustrianLawLean.Faelle.Baumfaellung
