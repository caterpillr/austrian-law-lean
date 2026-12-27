import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heilfürsorge: § 12 OFG 1947

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 12 (`NOR40210619`, seit 1. 1. 2020). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 12 Abs 1 OFG** (Auszug): „weder einer gesetzlichen Krankenversicherung unterliegen noch freiwillig krankenversichert sind
  oder sofern für sie nicht als Familienangehörige ein Anspruch auf Leistungen der gesetzlichen Krankenversicherung besteht“
* **§ 12 Abs 2 OFG** (Auszug): „Hinterbliebene (§ 1 Abs. 3), die Inhaber einer Amtsbescheinigung sind, Inhaber eines
  Opferausweises und Personen, die eine Rentenfürsorgeleistung gemäß § 11 Abs. 5 und 6 beziehen, haben keinen Anspruch auf
  Krankengeld.“
* **§ 12 Abs 3 OFG** (Auszug): „und freiwillig krankenversicherten Opfern das Krankengeld gewähren.“

## Geltungsbeginn

§ 19 Abs 19 OFG setzt § 12 Abs 1, 2 erster Satz und Abs 6 zweiter Satz in der Fassung BGBl. I Nr. 100/2018 mit 1. Jänner 2020
in Kraft (Österreichische Gesundheitskasse). `anspruchOegk` gibt vor diesem Tag `none`; die frühere Fassung ist nicht gelesen.

## Rechtsprechung

Abfragen vom 27. Dezember 2026, Rechtssätze: VwGH `OFG §12` kein Treffer; Justiz drei Treffer (RS0109278, RS0109279,
RS0109280, alle 9 ObA 387/97w vom 10. 12. 1997, zur früheren Fassung mit den Gebietskrankenkassen): Gleichstellung mit
Pflichtversicherten und Kostenersatz nach Abs 5; keine entscheidet die Verbindung der Alternativen des Abs 1.

## Befunde

* **Die Verbindung in § 12 Abs 1 ist offen (`oegk_offen_bei_einer_alternative`):** Der Satz verbindet ‚weder einer
  gesetzlichen Krankenversicherung unterliegen noch freiwillig krankenversichert‘ mit ‚oder sofern für sie nicht als
  Familienangehörige ein Anspruch besteht‘. Wörtlich genügt eine der beiden Alternativen; sinngemäß liegt nahe, dass beide
  verlangt sind, weil die Leistung sonst neben einen bestehenden Anspruch träte. Das Modell antwortet `ja`, wenn beide
  vorliegen, `nein`, wenn keine vorliegt, sonst `offen`.
* **Kein Krankengeld haben Hinterbliebene mit Amtsbescheinigung, Inhaber eines Opferausweises und Bezieher einer
  Rentenfürsorge nach § 11 Abs 5 oder 6 (`kein_krankengeld`):** Auch eigene Opfer mit Unterhaltsrente sind ausgeschlossen.

**Annahmen:** Die Merkmale der Person sind Eingaben.

## Nicht modelliert

* § 12 Abs 2 Satz 1 (Mehrleistung aller Krankenversicherungsträger im Umfang der Pflichtversicherten der ÖGK).
* § 12 Abs 3 und 4 (Ermessen: „kann … gewähren“), Abs 5 und 6 (Kostenersatz des Bundes und Pauschbeträge).
* Die Bemessungsgrundlage des Krankengelds nach § 12 Abs 2 Satz 2 und 3 (Höchstbeitragsgrundlage nach § 45 Abs 1 und
  § 54 Abs 1 ASVG).

## Stellen ohne Modell

@nicht-modelliert 10008113/p12/abs2/satz1: Leistungsumfang wie für Pflichtversicherte der ÖGK; er folgt aus ASVG und Satzung, die hier nicht modelliert sind
@nicht-modelliert 10008113/p12/abs2/satz2: Bemessungsgrundlage des Krankengelds aus der Höchstbeitragsgrundlage des ASVG, hier nicht gerechnet
@nicht-modelliert 10008113/p12/abs2/satz3: Sonderzahlungen in dieser Bemessungsgrundlage nach § 54 Abs 1 ASVG, hier nicht gerechnet
@nicht-modelliert 10008113/p12/abs3: Ermessen: „kann … gewähren“
@nicht-modelliert 10008113/p12/abs4: Ermessen: „kann … bewilligen“ nach Befunden und Gutachten
@nicht-modelliert 10008113/p12/abs5: Kostenersatz zwischen Bund und Krankenversicherungsträgern; kein Anspruch der Person, die Kosten selbst nennt das Gesetz nicht
@nicht-modelliert 10008113/p12/abs6: Ermächtigung zu Pauschbeträgen; ihre Höhe steht nicht im Gesetz

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 1 und 2 OFG | `oegk_offen_bei_einer_alternative`, `kein_krankengeld`

namespace AustrianLawLean.OFG.Heilfuersorge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Merkmale einer Person für § 12. -/
structure Person where
  /-- Inhaber einer Amtsbescheinigung. -/
  amtsbescheinigung : Bool
  /-- Inhaber eines Opferausweises. -/
  opferausweis : Bool
  /-- Empfänger einer Rentenfürsorgeleistung nach § 11 Abs 6 (Hinterbliebene). -/
  rente11Abs6 : Bool
  /-- Empfänger einer Rentenfürsorgeleistung nach § 11 Abs 5 (Unterhaltsrente). -/
  rente11Abs5 : Bool
  /-- Hinterbliebene Person nach § 1 Abs 3. -/
  hinterbliebene : Bool
  /-- Pflicht- oder freiwillig krankenversichert. -/
  versichert : Bool
  /-- Anspruch als Familienangehörige auf Leistungen der gesetzlichen Krankenversicherung. -/
  angehoerigenAnspruch : Bool
  deriving Repr

/-- § 12 Abs 1 OFG: Anspruch gegen die Österreichische Gesundheitskasse auf die Leistungen für Pflichtversicherte; `none` vor
dem 1. 1. 2020. Zu den Alternativen siehe Befunde. @key 10008113/p12/abs1 -/
def anspruchOegk (stichtag : Datum) (p : Person) : Option Wertung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then none
  else if !(p.amtsbescheinigung || p.opferausweis || p.rente11Abs6) then some .nein
  else if !p.versichert && !p.angehoerigenAnspruch then some .ja
  else if p.versichert && p.angehoerigenAnspruch then some .nein
  else some .offen

/-- § 12 Abs 2 letzter Satz OFG: kein Anspruch auf Krankengeld. @key 10008113/p12/abs2/satz4 -/
def krankengeldAusgeschlossen (p : Person) : Bool :=
  (p.hinterbliebene && p.amtsbescheinigung) || p.opferausweis || p.rente11Abs5 || p.rente11Abs6

def opfer : Person :=
  { amtsbescheinigung := true, opferausweis := false, rente11Abs6 := false, rente11Abs5 := false, hinterbliebene := false,
    versichert := false, angehoerigenAnspruch := false }

theorem oegk_offen_bei_einer_alternative :
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with versichert := true } = some .offen ∧
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with angehoerigenAnspruch := true } = some .offen ∧
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with versichert := true, angehoerigenAnspruch := true } = some .nein := by decide

/-- Ein `ja` setzt voraus, dass weder eigene Versicherung noch Angehörigenanspruch besteht. -/
theorem oegk_ja_nur_ohne_andere_versicherung (t : Datum) (p : Person) (h : anspruchOegk t p = some .ja) :
    p.versichert = false ∧ p.angehoerigenAnspruch = false := by
  unfold anspruchOegk at h
  split at h
  · exact nomatch h
  · split at h
    · exact nomatch h
    · split at h
      · rename_i hb
        simpa using hb
      · split at h <;> exact nomatch h

example : oegk_ja_nur_ohne_andere_versicherung ⟨2026, 1, 1⟩ opfer (by decide) = ⟨rfl, rfl⟩ := rfl

theorem oegk_stichtag :
    anspruchOegk ⟨2019, 12, 31⟩ opfer = none ∧ anspruchOegk ⟨2020, 1, 1⟩ opfer = some .ja ∧
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with amtsbescheinigung := false } = some .nein ∧
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with amtsbescheinigung := false, rente11Abs6 := true } = some .ja ∧
    anspruchOegk ⟨2026, 1, 1⟩ { opfer with amtsbescheinigung := false, opferausweis := true } = some .ja := by decide

theorem kein_krankengeld :
    krankengeldAusgeschlossen opfer = false ∧ krankengeldAusgeschlossen { opfer with hinterbliebene := true } = true ∧
    krankengeldAusgeschlossen { opfer with opferausweis := true } = true ∧
    krankengeldAusgeschlossen { opfer with rente11Abs5 := true } = true ∧
    krankengeldAusgeschlossen { opfer with rente11Abs6 := true } = true ∧
    krankengeldAusgeschlossen { opfer with amtsbescheinigung := false, hinterbliebene := true } = false := by decide

end AustrianLawLean.OFG.Heilfuersorge
