import AustrianLawLean.JN.Firmenbuchgericht
import AustrianLawLean.JN.BeglaubigungBezirksgericht

/-!
# Fragen: Firmenbuch und Beglaubigung beim Bezirksgericht

Beispielfragen an die Module zu §§ 120 und 121 JN. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende
Fassung. Die Gerichtssprengel stehen als Nummern. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FirmenbuchGericht

open JN.Firmenbuchgericht in
/-- **Frage:** Welches Gericht führt das Firmenbuch für meine Firma?
**Antwort:** Das Gericht für Handelssachen (ein Landesgericht oder das Handelsgericht), in dessen Bezirk der Sitz oder die Hauptniederlassung
liegt (§ 120 Abs 1 und 2 JN). Sitzt die Firma im Ausland, zählt die älteste Zweigniederlassung in Österreich (Abs 3). Praktisch: Schau im
Firmenbuchauszug nach, welches Gericht dort steht. -/
theorem jnFrageFirmenbuch :
    sachlichZustaendig ⟨2026, 3, 1⟩ true true = some true ∧
      oertlichZustaendig ⟨2026, 3, 1⟩ .firmenbuch ⟨some 2, [], none, none, none⟩ = .sprengel 2 ∧
      oertlichZustaendig ⟨2026, 3, 1⟩ .firmenbuch ⟨none, [(⟨2015, 1, 1⟩, 7), (⟨2012, 1, 1⟩, 8)], none, none, none⟩ = .sprengel 8 := by
  decide

open JN.BeglaubigungBezirksgericht in
/-- **Frage:** Muss ich zum Bezirksgericht meines Wohnorts, um eine Unterschrift beglaubigen zu lassen?
**Antwort:** Nein. Das kann jedes Bezirksgericht machen (§ 121 JN), auch Abschriften von Urkunden. Ein Testament nimmt seit dem 1. August 2026
kein Gericht mehr auf; vor zwei Notaren oder einem Notar und zwei Zeugen geht es weiter (§ 583 ABGB). Praktisch: Ruf beim Gericht an und frag nach den Beglaubigungszeiten; nimm die Urkunde und einen
Lichtbildausweis mit. -/
theorem jnFrageBeglaubigungWo :
    vornahmeAmBezirksgericht ⟨2026, 9, 1⟩ .unterschriftBeglaubigen = .jedesBezirksgericht ∧
      vornahmeAmBezirksgericht ⟨2026, 9, 1⟩ .letztwilligeAnordnungAufnehmen = .nichtMehrGenannt := by
  decide

end AustrianLawLean.Fragen.FirmenbuchGericht
