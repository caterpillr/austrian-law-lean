/-!
# Strafbestimmungen (§ 130 ASchG, Rahmen)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 130 (`NOR40196065`). Künftige Fassung: keine angekündigt (abgefragt mit `--datum 2027-07-01`).

Zitate:
* **§ 130 Abs 1 Eingang ASchG:** „Eine Verwaltungsübertretung, die mit Geldstrafe von 166 bis 8 324 €,
  im Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist, begeht, wer als Arbeitgeber
  entgegen diesem Bundesgesetz oder den dazu erlassenen Verordnungen“ (es folgen die Z 1 bis 31; hier
  modelliert: Z 5, 6, 7, 12, 25, 27 und 27c).
* **§ 130 Abs 1 Z 5 bis 7 ASchG:** „5. die Verpflichtung zur Ermittlung und Beurteilung der Gefahren
  verletzt, 6. die durchzuführenden Schutzmaßnahmen nicht festlegt oder nicht für deren Einhaltung
  sorgt, 7. die Verpflichtungen betreffend die Sicherheits- und Gesundheitsschutzdokumente verletzt,“
* **§ 130 Abs 1 Z 25 ASchG:** „25. die Verpflichtungen betreffend Bildschirmarbeit verletzt,“
* **§ 130 Abs 1 Z 27c ASchG:** „27c. die Verpflichtungen betreffend Präventionszeit gemäß § 82a
  verletzt,“
* **§ 130 Abs 2 ASchG:** „Eine Verwaltungsübertretung, die mit Geldstrafe von 166 bis 8 324 €, im
  Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist, begeht, wer als Arbeitgeber
  Verpflichtungen, die ihm nach einem aufgrund dieses Bundesgesetzes erlassenen Bescheid oder
  verwaltungsgerichtlichen Erkenntnis obliegen, nicht einhält.“
* **§ 130 Abs 4 ASchG** (Eingang): „Eine Verwaltungsübertretung, die mit Geldstrafe bis 250 €, im
  Wiederholungsfall mit Geldstrafe bis 413 € zu bestrafen ist, begeht, wer als Arbeitnehmer trotz
  Aufklärung und nachweislich schriftlicher Aufforderung durch den Arbeitgeber oder das
  Arbeitsinspektorat entgegen diesem Bundesgesetz oder den dazu erlassenen Verordnungen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §130" --gericht Vwgh` (194 Rechtssätze, zehn angezeigt). Sie
betreffen vor allem die Bestimmtheit des Tatvorwurfs (§ 44a Z 1 VStG; VwGH 2008/02/0118: Tatort ist
„der Sitz der Unternehmensführung“) und die Verantwortlichkeit nach § 9 VStG (VwGH Ra 2025/02/0191 zu
Z 19). Beides bleibt außerhalb des Modells (siehe `VStG/`). Für Z 5 siehe `ASchG/Gefahrenermittlung`
(VwGH Ra 2015/02/0145).

## Befunde

* **Die Wiederholung verdoppelt grob (`wiederholung_nie_milder`):** Bei jedem Verstoß liegen im
  Wiederholungsfall untere und obere Grenze nicht niedriger als im Erstfall (166 bis 8 324 Euro gegen
  333 bis 16 659 Euro beim Arbeitgeber, bis 250 Euro gegen bis 413 Euro beim Arbeitnehmer).
* **Der Arbeitnehmer wird milder gestraft (`arbeitnehmer_milder`):** Selbst im Wiederholungsfall bleibt
  die Obergrenze für den Arbeitnehmer (413 Euro) unter der Obergrenze des Arbeitgebers im Erstfall
  (8 324 Euro). Der Arbeitnehmer wird nur nach schriftlicher Aufforderung bestraft.
* **Mindeststrafe (`unter_mindeststrafe_unzulaessig`):** Gegen einen Arbeitgeber sind im Erstfall
  weniger als 166 Euro unzulässig; für den Arbeitnehmer gibt es nur eine Obergrenze.

**Annahmen:** Beträge in ganzen Euro. Ob ein Wiederholungsfall vorliegt, ist ein Parameter.

## Nicht modelliert

* Die übrigen Ziffern des Abs 1, Abs 3, 5 bis 7, die Ziffern des Abs 4 (außer als Beispiele), die Frage,
  wer Täter ist (§ 9 VStG), Verschulden, Verjährung, außerordentliche Strafmilderung (§ 20 VStG),
  Ersatzfreiheitsstrafe und Strafbemessung im Rahmen (§ 19 VStG).
* @nicht-modelliert 10008910/p130/abs3: Strafe für Überlasser und Beschäftiger bei Leiharbeit.
* @nicht-modelliert 10008910/p130/abs4/z2: Arbeitnehmer prüft Arbeitsmittel vor der Inbetriebnahme nicht.
* @nicht-modelliert 10008910/p130/abs5: Verstöße gegen weitergeltende alte Bestimmungen und Bescheide.
* @nicht-modelliert 10008910/p130/abs6: Strafen für sicherheitstechnische und arbeitsmedizinische Zentren.
* @nicht-modelliert 10008910/p130/abs7: Tatort bei Verstößen im Ausland.
* Die Strafbarkeit der Nichtbestellung von Sicherheitsvertrauenspersonen (Z 12) steht in
  `ASchG/Sicherheitsvertrauenspersonen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 130 ASchG (Rahmen) | `wiederholung_nie_milder`, `arbeitnehmer_milder`, `unter_mindeststrafe_unzulaessig`

namespace AustrianLawLean.ASchG.Strafbestimmungen

/-- Wer begeht die Verwaltungsübertretung. -/
inductive Taeter where
  /-- Arbeitgeber: § 130 Abs 1 bis 3, 5, 6. -/
  | arbeitgeber
  /-- Arbeitnehmer: § 130 Abs 4. -/
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- Verstöße, die das Modell kennt. -/
inductive Verstoss where
  /-- Abs 1 Z 5: Verpflichtung zur Ermittlung und Beurteilung der Gefahren. -/
  | gefahrenermittlung
  /-- Abs 1 Z 6: Schutzmaßnahmen nicht festgelegt oder nicht für Einhaltung gesorgt. -/
  | schutzmassnahmen
  /-- Abs 1 Z 7: Sicherheits- und Gesundheitsschutzdokumente. -/
  | dokumente
  /-- Abs 1 Z 12: Sicherheitsvertrauenspersonen in Betrieben und Arbeitsstätten mit mehr als 50
      Arbeitnehmern oder Pflichten gegenüber ihnen. -/
  | sicherheitsvertrauenspersonen
  /-- Abs 1 Z 25: Bildschirmarbeit. -/
  | bildschirmarbeit
  /-- Abs 1 Z 27: Bestellung oder Beiziehung von Sicherheitsfachkräften und Arbeitsmedizinern. -/
  | praeventivfachkraefte
  /-- Abs 1 Z 27c: Präventionszeit nach § 82a. -/
  | praeventionszeit
  /-- Abs 2: Verpflichtung aus Bescheid oder Erkenntnis nicht eingehalten. -/
  | bescheidNichtEingehalten
  /-- Abs 4 Z 4: Arbeitnehmer entfernt eine Schutzeinrichtung (nach schriftlicher Aufforderung). -/
  | arbeitnehmerSchutzeinrichtung
  /-- Abs 4 Z 5: Arbeitnehmer versetzt sich durch Alkohol, Arzneimittel oder Suchtgift in einen
      gefährlichen Zustand (nach schriftlicher Aufforderung). -/
  | arbeitnehmerBerauscht
  deriving DecidableEq, Repr

/-- Täter des Verstoßes. -/
def taeter : Verstoss → Taeter
  | .arbeitnehmerSchutzeinrichtung => .arbeitnehmer
  | .arbeitnehmerBerauscht => .arbeitnehmer
  | _ => .arbeitgeber

/-- Rahmen der Geldstrafe in Euro (untere, obere Grenze) nach Täter und Wiederholung (§ 130 Abs 1 und 4).
    „Bis 250 €“ heißt untere Grenze 0.
    * @key 10008910/p130/abs1/satz1
    * @key 10008910/p130/abs2
    * @key 10008910/p130/abs4/satz1 -/
def rahmenVon : Taeter → Bool → Nat × Nat
  | .arbeitgeber, false => (166, 8324)
  | .arbeitgeber, true => (333, 16659)
  | .arbeitnehmer, false => (0, 250)
  | .arbeitnehmer, true => (0, 413)

/-- Rahmen der Geldstrafe für den Verstoß (Euro), im Erstfall oder `wiederholung`. -/
def rahmen (v : Verstoss) (wiederholung : Bool) : Nat × Nat := rahmenVon (taeter v) wiederholung

/-- Liegt die Strafe (Euro) im Rahmen? -/
def imRahmen (v : Verstoss) (wiederholung : Bool) (strafe : Nat) : Bool :=
  decide ((rahmen v wiederholung).1 ≤ strafe ∧ strafe ≤ (rahmen v wiederholung).2)

/-- Im Wiederholungsfall sind untere und obere Grenze nie niedriger. -/
theorem wiederholung_nie_milder (v : Verstoss) :
    (rahmen v false).1 ≤ (rahmen v true).1 ∧ (rahmen v false).2 ≤ (rahmen v true).2 := by
  cases v <;> decide

/-- Der Arbeitnehmer wird selbst im Wiederholungsfall mit niedrigerer Obergrenze bestraft als der
    Arbeitgeber im Erstfall. -/
theorem arbeitnehmer_milder (v w : Verstoss) (hv : taeter v = .arbeitnehmer)
    (hw : taeter w = .arbeitgeber) :
    (rahmen v true).2 < (rahmen w false).2 := by
  simp [rahmen, hv, hw, rahmenVon]

/-- Unter 166 Euro ist eine Geldstrafe gegen einen Arbeitgeber im Erstfall unzulässig. -/
theorem unter_mindeststrafe_unzulaessig (v : Verstoss) (hv : taeter v = .arbeitgeber) (s : Nat)
    (hs : s < 166) : imRahmen v false s = false := by
  simp [imRahmen, rahmen, hv, rahmenVon]
  omega

/-- Beispiele: Ausgänge der Rahmenprüfung für beide Täter, Erstfall und Wiederholung. -/
example :
    rahmen .gefahrenermittlung false = (166, 8324) ∧
    rahmen .praeventionszeit true = (333, 16659) ∧
    rahmen .arbeitnehmerBerauscht false = (0, 250) ∧
    rahmen .arbeitnehmerSchutzeinrichtung true = (0, 413) ∧
    imRahmen .dokumente false 166 = true ∧ imRahmen .dokumente false 165 = false ∧
    imRahmen .dokumente false 8325 = false ∧ imRahmen .bildschirmarbeit true 333 = true ∧
    imRahmen .arbeitnehmerBerauscht false 251 = false ∧ imRahmen .arbeitnehmerBerauscht false 0 = true := by
  decide

end AustrianLawLean.ASchG.Strafbestimmungen
