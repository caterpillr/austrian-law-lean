import AustrianLawLean.WrBaumSchG.Schutz
import AustrianLawLean.WrBaumSchG.Bewilligung
import AustrianLawLean.WrBaumSchG.Strafen

/-!
# Fragen: Baumschutz in Wien

Beispielfragen an die Module `WrBaumSchG.Schutz`, `WrBaumSchG.Bewilligung` und `WrBaumSchG.Strafen`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Baumschutz

/-! ## Welche Bäume sind geschützt? -/

open WrBaumSchG.Schutz in
/-- **Frage:** In meinem Wiener Hausgarten steht eine Birke mit 38 cm Stammumfang, gemessen in 1 m Höhe. Fällt sie unter das
    Wiener Baumschutzgesetz?
    **Antwort:** Nein, geschützt sind nur Bäume mit mindestens 40 cm Stammumfang (§ 1 Abs 1); bei 40 cm wäre sie geschützt
    (kein Obstbaum, kein Ausnahmegrund vorausgesetzt). Ob andere Vorschriften (Naturschutz, Nachbarrecht) gelten, sagt das
    Modell nicht. -/
theorem frage_birke_38 :
    geschuetzt 38 .andere Ausnahmen.keine = .nein ∧ geschuetzt 40 .andere Ausnahmen.keine = .ja := by
  decide

open WrBaumSchG.Schutz in
/-- **Frage:** Mein Walnussbaum hat 120 cm Stammumfang. Brauche ich für das Fällen in Wien eine Bewilligung?
    **Antwort:** Nein, die Walnuss steht in der Obstbaumliste des § 1 Abs 2 Z 3; Obstbäume sind vom Gesetz ausgenommen,
    gleich wie dick sie sind. Eine Vogelkirsche mit 45 cm wäre dagegen geschützt, denn die Liste nimmt sie ausdrücklich aus. -/
theorem frage_walnuss :
    geschuetzt 120 .walnuss Ausnahmen.keine = .nein ∧ geschuetzt 45 .vogelkirsche Ausnahmen.keine = .ja := by
  decide

/-! ## Ersatzpflanzung und Ausgleichsabgabe -/

open WrBaumSchG.Bewilligung in
/-- **Frage:** Meine Linde mit 100 cm Stammumfang muss einem Neubau weichen (§ 4 Abs 1 Z 4). Muss ich mindestens sieben
    Ersatzbäume pflanzen, und wie viele wären es, wenn sie stattdessen wegen Gefahr für das Haus weg muss (Z 3)?
    **Antwort:** Ja, bei einem Neubau je angefangene 15 cm einen, bei 100 cm also sieben (§ 6 Abs 2 Satz 1); bei Gefahr
    (Z 3) im Verhältnis 1:1 nur einen (Satz 2). -/
theorem frage_linde_ersatz :
    ersatz .z4 100 = .genau 7 ∧ ersatz .z3 100 = .genau 1 := by
  decide

open WrBaumSchG.Bewilligung in
/-- **Frage:** Für einen bewilligten Baum wären sechs Ersatzbäume nötig, ich kann nur vier pflanzen. Kostet mich das nach der
    Fassung ab 1. 1. 2027 mehr als nach der heutigen?
    **Antwort:** Ja, wenn die Fassung ab 1. 1. 2027 anzuwenden ist (welcher Stichtag zählt, sagt das Modell nicht; ein Bescheid
    nach § 6 Abs 5 ist vorausgesetzt): Die Ausgleichsabgabe ist der Einheitssatz mal die fehlenden Bäume: zwei mal 5.000 Euro nach der
    Fassung bis 31. 12. 2026, zwei mal 5.230 Euro nach der Fassung ab 1. 1. 2027 (§ 9 Abs 3). -/
theorem frage_ausgleichsabgabe :
    abgabe (einheitssatz ⟨2026, 11, 1⟩) 6 4 = 1000000 ∧ abgabe (einheitssatz ⟨2027, 2, 1⟩) 6 4 = 1046000 ∧
    abgabe (einheitssatz ⟨2026, 11, 1⟩) 6 4 < abgabe (einheitssatz ⟨2027, 2, 1⟩) 6 4 := by
  decide

/-! ## Strafen -/

open WrBaumSchG.Strafen in
/-- **Frage:** Ein Bauträger lässt ohne Bewilligung 25 geschützte Bäume entfernen. Ist dafür der Magistrat zuständig?
    **Antwort:** Nein, wer mehr als 20 Bäume ohne Bewilligung entfernt, ist vom ordentlichen Gericht zu bestrafen (§ 13 Abs 1);
    bei genau 20 Bäumen wäre es eine Verwaltungsübertretung vor dem Magistrat (Abs 2 Z 3, 1.000 bis 70.000 Euro). -/
theorem frage_25_baeume :
    zustaendigBeiEntfernung 25 = .gericht ∧ zustaendigBeiEntfernung 20 = .magistrat := by
  decide

end AustrianLawLean.Fragen.Baumschutz
