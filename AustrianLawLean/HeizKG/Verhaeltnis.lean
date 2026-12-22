import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.WEG.Verwaltung

/-!
# Heizkosten: Verhältnis zu MRG und WEG (§ 4 Abs 1 HeizKG, § 24 Abs 1 MRG, § 32 WEG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. HeizKG § 4 (`NOR40234263`), § 13 (`NOR40234272`),
MRG § 24 (`NOR12040719`), WEG 2002 § 32 (`NOR40240620`, Wortlaut in `WEG.Verwaltung`).

Zitate:
* **§ 4 Abs 1 HeizKG:** „Sonstige bundesgesetzliche oder vertragliche Regelungen über die
  Versorgungskosten sind nur anzuwenden, soweit sie nicht mit diesem Bundesgesetz in Widerspruch stehen.“
* **§ 13 Abs 1 HeizKG (Eingang):** „Die Abnehmer und der Abgeber können einstimmig festlegen: […]“
* **§ 24 Abs 1 MRG:** „Ist der Hauptmieter eines Mietgegenstandes auf Grund des Mietvertrags oder einer
  anderen Vereinbarung berechtigt, eine der gemeinsamen Benützung der Bewohner dienende Anlage des
  Hauses, wie einen Personenaufzug, eine gemeinsame Wärmeversorgungsanlage oder eine zentrale Waschküche
  zu benützen, so bestimmt sich sein Anteil an den Gesamtkosten des Betriebes dieser Anlage – soweit nicht
  das Heizkostenabrechnungsgesetz anzuwenden ist – nach den Grundsätzen des § 17.“
* **§ 32 Abs 3 Satz 1 WEG 2002:** „Wenn einzelne Aufwendungen vom Verbrauch abhängig sind und die Anteile
  der Wohnungseigentumsobjekte am Gesamtverbrauch mit wirtschaftlich vernünftigem Kostenaufwand durch
  Messvorrichtungen ermittelt werden können, können die Wohnungseigentümer mit einer Mehrheit von zwei
  Dritteln der Anteile eine Aufteilung dieser Aufwendungen nach den Verbrauchsanteilen festlegen; dieser
  Beschluss wird frühestens für die ihm nachfolgende Abrechnungsperiode wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "HeizKG §4" --gericht Justiz --text`.
* **RS0108142** (OGH 5 Ob 150/97p; 5 Ob 83/18v; 5 Ob 5/22d): »Durch § 4 HeizKG werden nur spezifische
  Bestimmungen betreffend die Aufteilung und Abrechnung der Heizkosten und Warmwasserkosten verdrängt,
  nicht jedoch sonstige Vorschriften, etwa des allgemeinen Zivilrechts, die auch für den Bereich der
  Heizkosten und Warmwasserkosten von Bedeutung sein können.« Das Modell verdrängt deshalb nur die
  Regeln über den Aufteilungsschlüssel (Wortlaut MRG § 24 Abs 1: „soweit nicht das
  Heizkostenabrechnungsgesetz anzuwenden ist“), nicht mehr.

## Befunde

* **Das HeizKG geht für den Schlüssel vor (`heizkg_geht_vor`):** Gilt das HeizKG nach § 3 Abs 1, ist es das
  Regime für Heizkosten, egal ob Miete oder Wohnungseigentum. Gilt es nicht (etwa bei nur drei
  Nutzungsobjekten), bestimmt sich der Anteil des Hauptmieters nach den Grundsätzen des § 17 MRG
  (MRG § 24 Abs 1) und im Wohnungseigentum nach § 32 WEG.
* **Zwei Drittel der Anteile ändern im Modell den Prozentsatz nicht (`wegbeschluss_aendert_heizkg_nicht`):**
  67 von 100 Anteilen reichen für den Verbrauchsbeschluss nach § 32 Abs 3 WEG, aber für einen vom Standard
  abweichenden Verbrauchsanteil nach dem HeizKG verlangt § 13 Abs 1 Einstimmigkeit. Im Modell
  gilt für Perioden ab 31. Dezember 2021 ohne Einstimmigkeit der Standard 70 vH (§ 29 Abs 10). Dass der Mehrheitsbeschluss deshalb „in Widerspruch“ zum
  HeizKG steht (§ 4 Abs 1), ist eine **Lesart** (Anwendung, kein Rechtssatz, keine Rechtsprechung
  gefunden): § 32 Abs 3 WEG ordnet nur eine Aufteilung „nach den Verbrauchsanteilen“ an und könnte
  innerhalb des Rahmens des § 10 Abs 1 HeizKG daneben bestehen.
* **Altfall ohne Vereinbarung (`altfall_ohne_vereinbarung`):** Verlangt § 29 Abs 7 für ein Altgebäude die
  Vereinbarung und fehlt sie, bestimmt das Rechtsverhältnis das Regime, obwohl die Voraussetzungen des HeizKG
  vorliegen; ist das offen, bleibt das Regime offen. Ob ein Altfall vorliegt, rechnet `HeizKG.Uebergang`.
* **Ohne HeizKG bleibt der Verbrauchsbeschluss (`weg_ohne_heizkg`):** Bei drei Nutzungsobjekten kann
  die Gemeinschaft mit zwei Dritteln nach dem Verbrauch aufteilen (`WEG.Verwaltung.schluessel`).

**Annahme:** Ob ein Mehrheitsbeschluss nach § 32 Abs 3 WEG, der innerhalb des Rahmens des § 10 bleibt, als
„Widerspruch“ gilt, ist nicht entschieden; das Modell behandelt jeden Beschluss, der nicht einstimmig
mit dem Abgeber getroffen wurde, als keine Festlegung nach § 13. Im Wohnungseigentum ist der Abgeber die
Eigentümergemeinschaft (sofern sie die Wärme übernimmt und weitergibt, RS0111295); „einstimmig“ heißt
dort einstimmig unter allen Wohnungseigentümern.

## Nicht modelliert

* Das Verhältnis zu § 17 MRG im Einzelnen (Aufteilung nach Nutzfläche), zum WGG und zu § 14 Abs 1 Z 5 WEG
  (Verwalter), das Überprüfungsverfahren (§ 25 HeizKG, § 37 MRG), vertragliche Regelungen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 HeizKG, § 24 Abs 1 MRG, § 32 Abs 3 WEG, OGH RS0108142 | `heizkg_geht_vor`, `altfall_ohne_vereinbarung`, `ohne_heizkg_nie_heizkg`, `wegbeschluss_aendert_heizkg_nicht`

namespace AustrianLawLean.HeizKG.Verhaeltnis

open AustrianLawLean.HeizKG.Aufteilung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Rechtsverhältnis, in dem ein Abnehmer Wärme bezieht, soweit das HeizKG nicht gilt. -/
inductive Rechtsverhaeltnis where
  /-- Hauptmieter (MRG). -/
  | hauptmiete
  /-- Wohnungseigentümer (WEG 2002). -/
  | wohnungseigentum
  deriving DecidableEq, Repr

/-- Welche Regelung die Aufteilung der Heizkosten bestimmt. -/
inductive Regime where
  /-- Die §§ 5 bis 13 HeizKG. -/
  | heizKG
  /-- § 24 Abs 1 MRG: die Grundsätze des § 17 MRG. -/
  | mrgParagraph17
  /-- § 32 WEG 2002 (Anteile, Altmieterschlüssel, Verbrauchsbeschluss). -/
  | wegParagraph32
  /-- § 29 Abs 7: offen, ob die Vereinbarung schon für die Periode wirkt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 1 HeizKG, § 24 Abs 1 MRG („soweit nicht das Heizkostenabrechnungsgesetz anzuwenden ist“):
    Gilt das HeizKG, bestimmt es den Schlüssel; sonst gilt das Regime des Rechtsverhältnisses. `altfallAbs7` ist
    das Ergebnis von `HeizKG.Uebergang.geltungNachAbs7` für einen Altfall (§ 29 Abs 7 und 8; `none`: kein Altfall). -/
def kostenregime (g : Geltung) (r : Rechtsverhaeltnis) (altfallAbs7 : Option Wertung) : Regime :=
  let ohne := match r with
    | .hauptmiete => Regime.mrgParagraph17
    | .wohnungseigentum => Regime.wegParagraph32
  match g with
  | .gilt =>
    match altfallAbs7 with
    | some .nein => ohne
    | some .offen => .offen
    | _ => .heizKG
  | _ => ohne

/-- Gilt das HeizKG, ist es das Regime, in Miete und Wohnungseigentum (außer der Altfall nach § 29 Abs 7 hat
    keine Vereinbarung). -/
theorem heizkg_geht_vor (r : Rechtsverhaeltnis) : kostenregime .gilt r none = .heizKG := by
  cases r <;> rfl

/-- § 29 Abs 7: Ohne die Vereinbarung gilt im Altfall das Regime des Rechtsverhältnisses, offen bleibt offen. -/
theorem altfall_ohne_vereinbarung (r : Rechtsverhaeltnis) :
    kostenregime .gilt r (some .nein) ≠ .heizKG ∧ kostenregime .gilt r (some .offen) = .offen ∧
    kostenregime .gilt r (some .ja) = .heizKG := by
  cases r <;> decide

/-- Gilt das HeizKG nicht, entscheidet das Rechtsverhältnis, nie das HeizKG. -/
theorem ohne_heizkg_nie_heizkg (g : Geltung) (r : Rechtsverhaeltnis) (w : Option Wertung) (h : g ≠ .gilt) :
    kostenregime g r w ≠ .heizKG := by
  cases g <;> cases r <;> simp_all [kostenregime]

/-- Der Beschluss nach § 32 Abs 3 WEG: Zwei Drittel der Anteile (67 von 100) ändern den Verbrauchsanteil
    des HeizKG nicht: In einer Periode ab 2025 gilt ohne Einstimmigkeit der Standard von 70 vH, auch wenn ein anderer Wert
    beschlossen wird. Einstimmig und schriftlich, für die nächste Periode, wird der Wert (hier 60 vH)
    wirksam. -/
theorem wegbeschluss_aendert_heizkg_nicht :
    WEG.Verwaltung.verbrauchsbeschlussGueltig 100 67 = true ∧
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ (some ⟨60, false, true, true⟩) = some 70 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ (some ⟨60, true, true, true⟩) = some 60 := by
  decide

/-- Bei nur drei Nutzungsobjekten gilt das HeizKG nicht (§ 3 Abs 1); im Wohnungseigentum bleibt der
    Verbrauchsbeschluss mit zwei Dritteln der Anteile der Weg: Heizung nach Verbrauch. -/
theorem weg_ohne_heizkg :
    geltung 3 true true false = .wenigerAlsVierObjekte ∧
    kostenregime (geltung 3 true true false) .wohnungseigentum none = .wegParagraph32 ∧
    kostenregime (geltung 3 true true false) .hauptmiete none = .mrgParagraph17 ∧
    WEG.Verwaltung.schluessel .uebrigeVerbrauchsabhaengig .verbrauchsbeschluss false = .verbrauch := by
  decide

end AustrianLawLean.HeizKG.Verhaeltnis
