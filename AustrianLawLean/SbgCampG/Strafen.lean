import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Campingplatzgesetz (S.CampG): Verwaltungsübertretungen und Strafgruppen in drei Fassungen (§ 15)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 25. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`), § 15 `LSB40031105` (seit 1. 8. 2026). Frühere Fassungen: `LSB40014890` (1. 7. 2013 bis 30. 9. 2022) und `LSB40026101` (1. 10. 2022 bis 31. 7. 2026).

Zitate (wörtlich, heutige Fassung):
* **§ 15 Abs 2 Z 1 S.CampG:** „in den Fällen der Z 1, 6 und 12 mit Geldstrafe bis zu 25.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu fünf Wochen;“
* **§ 15 Abs 2 Z 2 S.CampG:** „in den Fällen der Z 2, 4, 5, 9, 10, 11, 13, 14 und 15 mit Geldstrafe bis zu 10.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen;“
* **§ 15 Abs 2 Z 3 S.CampG:** „in den Fällen der Z 3, 7 und 8 mit Geldstrafe bis zu 1.000 € oder für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu drei Tagen.“
* **§ 15 Abs 1 Z 7 S.CampG (Schluss):** „oder entgegen § 9 Abs 2 dafür sorgt, dass ein Verantwortlicher erreichbar ist;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Der Tag der Tat (§ 1 Abs 2 VStG; ist das spätere Recht günstiger, gilt nach dieser Bestimmung es, das Modell rechnet das nicht). Vor dem 1. Juli 2013 `none`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (VwGH, VfGH und LVwG, Suchwort ‚Campingplatzgesetz‘): zu § 15 eine Entscheidung zur Z 12 alt (Campierverbot, LVwG Salzburg 405-3/509/1/12-2019, 18. Juni 2019; nur im Register gesehen).

## Befunde

* **Ohne Bewilligung bauen ist die schwerste Gruppe (`rahmen_heute`).**
* **Der eigene Tatbestand zu den Bestandrechten gilt seit Oktober 2022 (`andere_rechte_seit_2022`):** Bestraft wird, an einzelnen Stellplätzen andere als Bestandrechte oder solche zu nichttouristischen Zwecken einzuräumen (§ 8a Abs 1); die touristische Dauermiete ist erlaubt. Eigentümer mit höchstens fünf Stellplätzen des Platzes trifft diese Beschränkung nicht (§ 8a Abs 1 zweiter Satz).
* **Ohne eigenen Tatbestand bleibt die Antwort offen (`pruefung_entfallen`):** Die erhöhte Mobilheimüberschreitung (Oktober 2022 bis Juli 2026) und ein unerlaubter Wohnmobil-Campingplatz (vor August 2026) können unter die allgemeinen Tatbestände gefallen sein.
* **Die Überprüfungspflicht des § 10 Abs 2 ist seit August 2026 aus dem Gesetz gestrichen (`pruefung_entfallen`).**
* **§ 15 Abs 1 Z 7 bestraft nach dem Wortlaut das Sorgen (`verantwortlicher_offen`):** Der Halbsatz zu § 9 Abs 2 lautet ‚dafür sorgt, dass ein Verantwortlicher erreichbar ist‘ statt ‚nicht dafür sorgt‘, seit 2013 in allen drei Fassungen. Offensichtlich ein Redaktionsversehen; ob die Unerreichbarkeit nach dem verunglückten Wortlaut strafbar ist, lässt das Modell `offen`. Als zweite Grundlage kommt § 15 Abs 1 Z 9 iVm § 10 in Betracht (‚Vorgaben dieses Gesetz‘, 10 000 Euro); ob er diese Pflicht erfasst, ist nicht entschieden.

**Annahmen (Lesarten):** (1) Die Tat wird als Verstoß bezeichnet, nicht als Ziffer, weil sich die Ziffern verschoben haben; ob der Tatbestand erfüllt ist, prüft das Modell nicht. (2) Für Taten in Übergangsverfahren (§ 16 Abs 11) gilt ohnehin das Recht zur Tatzeit.

## Nicht modelliert

Die Verjährung (§ 31 VStG), die Günstigkeit späteren Rechts (§ 1 Abs 2 VStG), die Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Abs 1 und 2 S.CampG: Strafgruppe je Verstoß und Fassung | `rahmen_heute`, `andere_rechte_seit_2022`, `pruefung_entfallen`, `verantwortlicher_offen`

namespace AustrianLawLean.SbgCampG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Verstöße des § 15 Abs 1 in einer der drei Fassungen. -/
inductive Verstoss where
  | ohneBewilligung
  /-- Die bestehende Überschreitung der 30-Prozent-Grenze weiter erhöht (§ 16 Abs 8). -/
  | mobilheimGrenzeErhoeht
  /-- Verzeichnis (§ 7c Abs 1a) oder Auskunft (§ 7c Abs 5) nicht übermittelt. -/
  | verzeichnisFehlt
  | betriebVorFertigstellung
  | fertigstellungNichtAngezeigt
  /-- Andere als Bestandrechte oder Nutzung zu nichttouristischen Zwecken (§ 8a). -/
  | andereRechte
  | keineCampingordnung
  | verantwortlicherUnerreichbar
  | einrichtungenNichtSauber
  | instandhaltung
  /-- Keine Überprüfung nach § 10 Abs 2 (alt). -/
  | ueberpruefungNicht
  | behoerdeBehindert
  | herstellungNicht
  | betriebTrotzErloeschen
  | hygieneNichtHergestellt
  /-- Wohnmobil-Campingplatz ohne Anzeige oder trotz Untersagung betrieben. -/
  | wohnmobilPlatzUnerlaubt
  | campierverbot
  deriving DecidableEq, Repr

/-- Die drei Strafgruppen. -/
inductive Gruppe where
  | hoch
  | mittel
  | gering
  deriving DecidableEq, Repr

/-- Ergebnis eines Verstoßes an einem Tag. -/
inductive Ergebnis where
  | gruppe (g : Gruppe)
  | nichtStrafbar
  /-- Der Wortlaut bestraft das Gegenteil (§ 15 Abs 1 Z 7 zweiter Fall), oder es fehlt nur der eigene Tatbestand und ein allgemeiner kommt in Betracht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Höchststrafe in Euro und höchste Ersatzfreiheitsstrafe in Tagen. -/
def hoechstbetrag : Gruppe → Nat × Nat
  | .hoch => (25000, 35)
  | .mittel => (10000, 14)
  | .gering => (1000, 3)

/-- Inkrafttreten der Fassung des LGBl Nr 52/2022. -/
def seit2022 : Datum := ⟨2022, 10, 1⟩

/-- Inkrafttreten der Fassung des LGBl Nr 64/2026. -/
def seit2026 : Datum := ⟨2026, 8, 1⟩

/-- § 15: die Gruppe eines am `stichtag` (Tattag) begangenen Verstoßes; `none` vor dem 1. Juli 2013. -/
def ergebnis (stichtag : Datum) (v : Verstoss) : Option Ergebnis :=
  if Datum.lt stichtag ⟨2013, 7, 1⟩ then none
  else
    let v22 := !Datum.lt stichtag seit2022
    let v26 := !Datum.lt stichtag seit2026
    some (match v with
      | .ohneBewilligung => .gruppe .hoch
      | .betriebTrotzErloeschen => .gruppe .hoch
      | .andereRechte => if v22 then .gruppe .hoch else .nichtStrafbar
      | .mobilheimGrenzeErhoeht => if v26 then .gruppe .mittel else if v22 then .offen else .nichtStrafbar
      | .verzeichnisFehlt => if v26 then .gruppe .gering else .nichtStrafbar
      | .wohnmobilPlatzUnerlaubt => if v26 then .gruppe .mittel else .offen
      | .betriebVorFertigstellung => .gruppe .mittel
      | .fertigstellungNichtAngezeigt => .gruppe .mittel
      | .instandhaltung => .gruppe .mittel
      | .ueberpruefungNicht => if v26 then .nichtStrafbar else .gruppe .mittel
      | .behoerdeBehindert => .gruppe .mittel
      | .herstellungNicht => .gruppe .mittel
      | .hygieneNichtHergestellt => .gruppe .mittel
      | .campierverbot => .gruppe .mittel
      | .keineCampingordnung => .gruppe .gering
      | .einrichtungenNichtSauber => .gruppe .gering
      | .verantwortlicherUnerreichbar => .offen)

theorem rahmen_heute :
    ergebnis ⟨2026, 9, 1⟩ .ohneBewilligung = some (.gruppe .hoch) ∧ ergebnis ⟨2026, 9, 1⟩ .campierverbot = some (.gruppe .mittel) ∧
      ergebnis ⟨2026, 9, 1⟩ .keineCampingordnung = some (.gruppe .gering) ∧ hoechstbetrag .hoch = (25000, 35) ∧
      hoechstbetrag .mittel = (10000, 14) ∧ hoechstbetrag .gering = (1000, 3) ∧
      ergebnis ⟨2013, 6, 30⟩ .ohneBewilligung = none ∧ ergebnis ⟨2013, 7, 1⟩ .ohneBewilligung = some (.gruppe .hoch) := by
  decide

theorem andere_rechte_seit_2022 :
    ergebnis ⟨2022, 9, 30⟩ .andereRechte = some .nichtStrafbar ∧ ergebnis ⟨2022, 10, 1⟩ .andereRechte = some (.gruppe .hoch) := by
  decide

theorem pruefung_entfallen :
    ergebnis ⟨2026, 7, 31⟩ .ueberpruefungNicht = some (.gruppe .mittel) ∧
      ergebnis ⟨2026, 8, 1⟩ .ueberpruefungNicht = some .nichtStrafbar ∧
      ergebnis ⟨2026, 7, 31⟩ .verzeichnisFehlt = some .nichtStrafbar ∧ ergebnis ⟨2026, 8, 1⟩ .verzeichnisFehlt = some (.gruppe .gering) ∧
      ergebnis ⟨2026, 7, 31⟩ .wohnmobilPlatzUnerlaubt = some .offen ∧
      ergebnis ⟨2026, 7, 31⟩ .mobilheimGrenzeErhoeht = some .offen ∧ ergebnis ⟨2022, 9, 30⟩ .mobilheimGrenzeErhoeht = some .nichtStrafbar ∧
      ergebnis ⟨2026, 8, 1⟩ .mobilheimGrenzeErhoeht = some (.gruppe .mittel) := by
  decide

theorem verantwortlicher_offen :
    ergebnis ⟨2014, 1, 1⟩ .verantwortlicherUnerreichbar = some .offen ∧ ergebnis ⟨2026, 9, 1⟩ .verantwortlicherUnerreichbar = some .offen := by
  decide

end AustrianLawLean.SbgCampG.Strafen
