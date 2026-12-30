import AustrianLawLean.BgldLVwG.Bezugsanpassung
import AustrianLawLean.KtnLVwG.Bezuege

/-!
# Fragen: Bezüge der Landesverwaltungsrichter (Burgenland, Kärnten)

Beispielfragen an die Module `BgldLVwG.Bezugsanpassung` und `KtnLVwG.Bezuege`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026; Geltungsbeginn und Übergangsrecht im Kopf der Module; Beträge in Cent, hier in Euro
geschrieben). Die Kärntner Antworten gelten nur für neu ernannte Richter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesverwaltungsrichterBezuege

open BgldLVwG.Bezugsanpassung KtnLVwG.Bezuege

/-- **Frage:** Eine Landesverwaltungsrichterin im Burgenland wird nach der Gehaltstabelle des § 24 bezahlt. Bekommt sie ab 1. August 2027
    ein höheres Gehalt?
    **Antwort:** Ja. Nach § 37a Abs 1 des Burgenländischen Landesverwaltungsgerichtsgesetzes steigt ein Gehalt bis
    3 010 Euro um 58,30 Euro, ein Gehalt über 3 010 Euro bis 6 163 Euro um 40,40 Euro und ein Gehalt darüber um 20,60 Euro.
    Für Mitglieder, die am 1. Jänner 2014 als Landesbeamte übernommen
    wurden und keine Erklärung abgegeben haben, gilt statt der Tabelle das Beamtengehalt (§ 25 Abs 1). -/
theorem frage_bgld_erhoehung_2027 :
    gehalt2027 587250 = 591290 ∧ gehalt2027 301000 = 306830 ∧ gehalt2027 630190 = 632250 := by
  decide

/-- **Frage:** Kann eine Landesverwaltungsrichterin im Burgenland nach der Erhöhung weniger haben als eine
    Kollegin mit weniger Gehalt?
    **Antwort:** Nein, bei den Gehaltsstufen der Tabelle nicht: Die Reihenfolge bleibt erhalten. Anders wäre es bei
    Beträgen direkt an einer Grenze: Ein Gehalt von 3 010,00 Euro steigt auf 3 068,30 Euro, eines von 3 010,01 Euro
    nur auf 3 050,40 Euro (§ 37a Abs 1 Bgld LVwGG). Solche Beträge kommen in der Tabelle nicht vor. -/
theorem frage_bgld_reihenfolge :
    (gehalt2028 587250 < gehalt2028 630190 ∧ gehalt2028 948320 > gehalt2028 587250) ∧
    gehalt2027 301001 < gehalt2027 301000 := by
  decide

/-- **Frage:** Sie sind in Kärnten neu zur Landesverwaltungsrichterin ernannt, Ihr Vorrückungsstichtag ist der 15. Juni 2019.
    Haben Sie schon am 15. Juni 2026 die zweite Gehaltsstufe? **Antwort:** Nein. Die sieben Jahre sind dann zwar um, vorgerückt
    wird aber erst am 1. Juli 2026 (§ 24 Abs 4 des Kärntner Landesverwaltungsgerichtsgesetzes, § 143 Abs 2 K-DRG 1994). -/
theorem frage_ktn_vorrueckung :
    stufeAm ⟨2019, 6, 15⟩ ⟨2026, 6, 15⟩ = some 1 ∧ stufeAm ⟨2019, 6, 15⟩ ⟨2026, 7, 1⟩ = some 2 := by
  decide +kernel

/-- **Frage:** Bekommt der Vizepräsident eines Kärntner Landesverwaltungsgerichts, der neu ernannt ist, eine
    Verwendungszulage von 15 Prozent der Gehaltsstufe 1?
    **Antwort:** Ja, dem Grunde nach (§ 24 Abs 3). Die Höhe ist offen: 15 Prozent von 6 620,68 Euro sind 993,102 Euro,
    also kein ganzer Cent, und das Gesetz sagt nichts zur Rundung. Das Modell nennt deshalb keinen Betrag. -/
theorem frage_ktn_vizepraesident :
    verwendungszulage 15 = none ∧ verwendungszulage 25 = some 165517 := by
  decide

end AustrianLawLean.Fragen.LandesverwaltungsrichterBezuege
