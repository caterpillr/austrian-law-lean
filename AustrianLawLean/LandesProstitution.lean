import AustrianLawLean.WrProstG.Querschnitt
import AustrianLawLean.StmkProstG.Querschnitt
import AustrianLawLean.KtnProstG.Querschnitt
import AustrianLawLean.NOeProstG.Querschnitt

/-!
# Landesrecht Prostitution im Vergleich (Wien, Steiermark, Kärnten, Niederösterreich)

Vergleich der vier Module `WrProstG`, `StmkProstG`, `KtnProstG` und `NOeProstG`. Die Gesetze selbst sind in
den Dateiköpfen der Module zitiert (RIS, Fassung vom 20. Dezember 2026). Verglichen werden die Regeln, die
in den jeweils genannten Gesetzen stehen; ungleiche Pflichten werden als solche genannt, nicht gleichgesetzt. Gesetze anderer Länder (Oberösterreich:
Oö. Sexualdienstleistungsgesetz, Tirol, Salzburg, Vorarlberg, Burgenland) sind nicht Teil dieses Vergleichs.

Die Fristen und Abstände der vier Länder gelten für verschiedene Pflichten (Wien: Änderung der Daten binnen einer Woche; Steiermark: Meldung
binnen drei Tagen nach der Aufnahme; Kärnten: Meldung spätestens einen Tag vor der Ausübung; Niederösterreich: Anzeige „vorher“ ohne Frist) und
sind nicht ineinander umrechenbar; die Grenzen stehen deshalb in den Modulen der Länder, nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vergleich der vier Gesetze (WPG 2011, Stmk ProstG, K-PRG, NÖ ProstG) | `altersgrenze_gleich`, `stmk_hoeher_als_ktn`

namespace AustrianLawLean.LandesProstitution

open AustrianLawLean.Grundlagen

/-! ## Mindestalter -/

/-- Die Altersgrenze ist in Wien, der Steiermark und Niederösterreich dieselbe Rechnung: Für jeden Geburtstag und jeden Stichtag stimmen die Ergebnisse überein
(ohne Pflegschaftsbedenken und ohne Gesundheitsmangel). Wien sagt „minderjährig“ (§ 4 Abs 1 lit a WPG 2011), Steiermark und Niederösterreich
sagen ausdrücklich „18. Lebensjahr“ (§ 3 Abs 1 Stmk ProstG, § 3 Abs 1 NÖ ProstG). Kärnten sagt „eigenberechtigt“ (§ 3 Abs 1 lit a K-PRG): Unter der Lesart
‚Volljährigkeit‘ (Eingabe `ja`) und ohne beschränkte Handlungsfähigkeit ist das Gegenstück des Wiener Verbots (die Eigenberechtigung ist die Negation des Verbots). -/
theorem altersgrenze_gleich (geburt stichtag : Datum) :
    StmkProstG.ausuebungVerboten geburt stichtag false = WrProstG.ausuebungVerboten geburt stichtag false false ∧
    NOeProstG.verboten geburt stichtag false = WrProstG.ausuebungVerboten geburt stichtag false false ∧
    KtnProstG.eigenberechtigt geburt stichtag .ja .nein =
      (WrProstG.ausuebungVerboten geburt stichtag false false).map (fun v => Grundlagen.Wertung.Wertung.ofBool (!v)) := by
  refine ⟨by simp [StmkProstG.ausuebungVerboten, WrProstG.ausuebungVerboten], by simp [NOeProstG.verboten, WrProstG.ausuebungVerboten], ?_⟩
  simp only [KtnProstG.eigenberechtigt, WrProstG.ausuebungVerboten, Option.map_map]
  congr 1
  funext u
  cases u <;> simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht, Grundlagen.Wertung.Wertung.ofBool]

/-- Nicht-Leerheit: Pflegschaftsbedenken wirken bei Volljährigen in Wien, der Steiermark und Niederösterreich. § 3 Abs 1 K-PRG (lit a und b)
nennt diesen Grund nicht. -/
example : WrProstG.ausuebungVerboten ⟨1990, 5, 5⟩ ⟨2027, 3, 1⟩ true false = some true ∧
    StmkProstG.ausuebungVerboten ⟨1990, 5, 5⟩ ⟨2027, 3, 1⟩ true = some true ∧
    NOeProstG.verboten ⟨1990, 5, 5⟩ ⟨2027, 3, 1⟩ true = some true := by decide +kernel

/-! ## Höchststrafen -/

/-- Die Steiermark droht für Bordelle ohne Bewilligung (§ 15 Abs 1 Z 4, Abs 2 Z 1) in beiden Fällen (Erstverstoß 10.000 Euro, Wiederholung 20.000 Euro) mehr
als Kärnten (5.400 und 7.200 Euro). Die Wiederholung verdoppelt in der Steiermark, nicht in Kärnten. Niederösterreich hat für Lokale die Anzeige statt der
Bewilligung (§ 4); sein Höchstsatz gilt für alle Verstöße des § 6 und wird nicht verglichen. Ausgewiesen: gibt die Beträge der Definitionen wieder. -/
theorem stmk_hoeher_als_ktn (w : Bool) :
    ∃ n, StmkProstG.hoechststrafe 4 w = some n ∧ KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung w < n := by
  cases w
  · exact ⟨10000, rfl, by decide⟩
  · exact ⟨20000, rfl, by decide⟩

end AustrianLawLean.LandesProstitution
