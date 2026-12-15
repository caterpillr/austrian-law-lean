import AustrianLawLean.WLSG.Strafrahmen
import AustrianLawLean.StLSG.Strafrahmen
import AustrianLawLean.OoePolStG.Strafrahmen

/-!
# Landes-Polizeistrafrecht: Vergleich der Strafrahmen dreier Länder

Vergleicht die Strafrahmen aus `WLSG/Strafrahmen.lean` (Wien), `StLSG/Strafrahmen.lean` (Steiermark) und
`OoePolStG/Strafrahmen.lean` (Oberösterreich) über alle modellierten Tatbestände. Die Fassungen,
Dokumentnummern und Zitate stehen in den Modulköpfen; der gemeinsame Rahmen in `Rahmen.lean`.

Die Befunde gelten nur für die modellierten Tatbestände (Strafrahmen-Zeilen). Sie sagen nichts über
Tatbestände, die nicht als Zeile in einem Modul stehen, und nichts über die Strafbemessung im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Landespolizeistrafrecht.Vergleich

open AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Alle modellierten Strafrahmen der drei Gesetze. -/
def alleRahmen : List Strafrahmen :=
  [ AustrianLawLean.WLSG.Strafen.strafrahmen .anstandOderLaerm,
    AustrianLawLean.WLSG.Strafen.strafrahmen .sexuelleSphaere,
    AustrianLawLean.WLSG.Strafen.strafrahmen .bettelei,
    AustrianLawLean.WLSG.Strafen.strafrahmen .wegweisungMissachtet,
    AustrianLawLean.StLSG.Strafen.strafrahmen .ordnungUndSicherheit,
    AustrianLawLean.StLSG.Strafen.strafrahmen .verordnungUndWeisung,
    AustrianLawLean.StLSG.Strafen.strafrahmen .aufzaehlungAbs3,
    AustrianLawLean.StLSG.Strafen.strafrahmen .jugendlicherOhneLeistung,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .paragraph1und3,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .bettelei,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .betteleiVeranlassen,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .verordnungNach4,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .tiereNach5,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .tiereNach6,
    AustrianLawLean.OoePolStG.Strafen.strafrahmen .bewilligungsinhaber ]

/-- Befund: Kein modellierter Strafrahmen verletzt § 16 Abs 2 VStG (sechs Wochen als Obergrenze). -/
theorem alle_ess_zulaessig : alleRahmen.all (fun r => r.essZulaessig) = true := by
  decide

/-- Befund: Die höchste Geldstrafe im Modell ist 14 500 Euro, und dieser Strafrahmen ist in der Liste
(Oberösterreich, Veranlassen zum Betteln). -/
theorem groesste_geldstrafe : (∀ r ∈ alleRahmen, r.geldstrafeEuro ≤ 14500) ∧
    (∃ r ∈ alleRahmen, r = AustrianLawLean.OoePolStG.Strafen.strafrahmen .betteleiVeranlassen) := by
  decide

/-- Befund: Genau der Strafrahmen des Veranlassens zum Betteln in Oberösterreich (14 500 Euro, sechs Wochen)
hat sechs Wochen Ersatzfreiheitsstrafe unter allen modellierten Zeilen. -/
theorem sechs_wochen_nur_veranlassen : ∀ r ∈ alleRahmen,
    (r.ersatz = .wochen 6 ↔ r = AustrianLawLean.OoePolStG.Strafen.strafrahmen .betteleiVeranlassen) := by
  decide

/-- Beispiel: die Bettelei in Wien (700 Euro) liegt unter der in Oberösterreich (720 Euro, lit b). Die
Steiermark ist hier nicht verglichen. -/
example : (AustrianLawLean.WLSG.Strafen.strafrahmen .bettelei).geldstrafeEuro
    < (AustrianLawLean.OoePolStG.Strafen.strafrahmen .bettelei).geldstrafeEuro := by decide

end AustrianLawLean.Landespolizeistrafrecht.Vergleich
