import AustrianLawLean.Grundlagen.Wertung

/-!
# Maschinen und Werkzeug sicher benutzen (§§ 33 bis 36, 38, 39 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 33 (`NOR12108930`), § 34 (`NOR12108931`), § 35 (`NOR40026127`), § 36 (`NOR12108933`), § 38 (`NOR12108935`), § 39 (`NOR40144398`).

* **Arbeitsmittel:** alles, womit gearbeitet wird, von der Leiter bis zum Kran. Zur Benutzung gehören auch Transport, Reparatur und Putzen.
* **Kaufen:** Hat eine Maschine die vorgeschriebene Kennzeichnung, darf sich der Arbeitgeber darauf verlassen, solange er nichts anderes weiß.
* **Benutzen:** nur wenn das Arbeitsmittel für die Arbeit geeignet ist, wie vom Hersteller vorgesehen, nach der Bedienungsanleitung und mit allen Schutzeinrichtungen.
* **Beschädigt:** Kann ein Schaden die Sicherheit beeinträchtigen, darf niemand mehr damit arbeiten.
* **Umgebaut oder neu kombiniert:** nur nach einer Gefahrenanalyse. Geeignet muss das Arbeitsmittel trotzdem sein.
* **Nahe an Freileitungen:** Aufstellen und Benutzen nur mit Maßnahmen gegen gefährliches Annähern und Stromschlag.
* **Gefährliche Arbeitsmittel:** nur für Beschäftigte, die eigens damit beauftragt sind.
* **Seit wann:** § 35 gilt in dieser Fassung seit 1. Jänner 2002, § 33 seit 1. Jänner 1995. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §33` bis `§39`.

* **VwGH 2007/02/0206, 25. 4. 2008** (`ECLI:AT:VWGH:2008:2007020206.X01`): Der Schaden muss keinen Unfall verursacht haben. Es genügt, dass er die Sicherheit beeinträchtigen kann, etwa lockere Schrauben an einem Hubzug.
* **VwGH Ra 2015/02/0179, 20. 11. 2015** (`ECLI:AT:VWGH:2015:RA2015020179.L02`): Der Arbeitgeber muss für die Einhaltung der Bedienungsanleitung auch dort sorgen, wo sie nur wiederholt, was schon ein anderes Gesetz vorschreibt.
* **VwGH Ra 2023/02/0079, 23. 6. 2025** (`ECLI:AT:VWGH:2025:RA2023020079.L01`): Wie der Betrieb die Einhaltung sicherstellt, entscheidet der Arbeitgeber. Die Maßnahmen müssen aber taugen.
* **VwGH Ra 2017/02/0039, 19. 4. 2017** (`ECLI:AT:VWGH:2017:RA2017020039.L01`): Bei Arbeiten nahe an Freileitungen ist schon das Fehlen geeigneter Maßnahmen strafbar, auch wenn nichts passiert.

## Zweifel

* **Umbau und Angaben des Herstellers:** § 35 Abs 1 Z 1 verlangt, dass das Arbeitsmittel geeignet und vom Hersteller für diese Arbeit vorgesehen ist. Abs 2 und 4 lassen Änderungen und Kombinationen zu, die der Hersteller nicht vorsieht. Das Modell versteht das so, dass dort nur die Vorgabe des Herstellers zurücktritt, nicht die Eignung. Ausdrücklich steht das nicht im Gesetz.
* **Gefährliches Arbeitsmittel:** § 36 beschreibt es nur allgemein. Welche dazugehören, legt eine Verordnung fest (§ 39 Abs 1 Z 2). Das ist hier Eingabe.
* **Führen von Staplern und Kranen:** Die Arbeitsmittelverordnung verlangt dafür eine Fahrbewilligung des Arbeitgebers (§ 33 der Verordnung). Sie ist nicht Teil dieses Modells.

## Nicht modelliert

* @nicht-modelliert 10008910/p33/abs2: allgemeine Pflicht, für sichere Arbeitsmittel zu sorgen.
* @nicht-modelliert 10008910/p33/abs5/satz1: was bei der Auswahl zu berücksichtigen ist.
* @nicht-modelliert 10008910/p34/abs1: Begriff der Aufstellung.
* @nicht-modelliert 10008910/p34/abs2/satz1: was bei der Aufstellung zu berücksichtigen ist.
* @nicht-modelliert 10008910/p34/abs6: Kleidung und Körperteile dürfen nicht erfasst werden.
* @nicht-modelliert 10008910/p34/abs7: Beleuchtung am Arbeitsmittel.
* @nicht-modelliert 10008910/p35/abs3: Anweisungen an die Beschäftigten (Mängel vor der Benutzung suchen, niemanden gefährden, Auffälliges bei der Ablösung sagen).
* @nicht-modelliert 10008910/p35/abs5/satz3: zusätzliche Schutzmaßnahmen.
* @nicht-modelliert 10008910/p38/abs2: Wartungsbuch aktuell halten.
* @nicht-modelliert 10008910/p39: Ermächtigung zu Verordnungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 33 bis 36, 38, 39 ASchG: Maschinen und Werkzeug nur in Ordnung, nach Anleitung und mit Schutzeinrichtungen benutzen | `beschaedigt_nicht_benutzen`, `umbau_ersetzt_eignung_nicht`, `kennzeichnung_genuegt_beim_kauf`

namespace AustrianLawLean.ASchG.Arbeitsmittel

open Grundlagen.Wertung (Wertung)

/-- § 33 Abs 1: Tätigkeiten mit einem Arbeitsmittel. -/
inductive Taetigkeit where
  | gebrauch
  | inbetriebnahme
  | ausserbetriebnahme
  | transport
  | instandsetzung
  | umbau
  | instandhaltung
  | wartung
  | reinigung
  /-- Das Arbeitsmittel steht nur da, niemand befasst sich damit. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 33 Abs 1: Zählt das als Benutzung?
    * @key 10008910/p33/abs1 -/
def istBenutzung (t : Taetigkeit) : Bool := t != .nichts

/-- § 33 Abs 3 und Abs 5 Satz 2: Darf der Arbeitgeber das Arbeitsmittel zur Verfügung stellen? `geeignet`: für die Arbeit geeignet oder passend gemacht. `vorschriftsgemaess`: Bauweise und Schutz entsprechen den Vorschriften. `soSicherWieMoeglich`: Es gefährdet nach dem Stand der Technik so wenig wie möglich.
    * @key 10008910/p33/abs3
    * @key 10008910/p33/abs5/satz2 -/
def darfBereitstellen (geeignet vorschriftsgemaess soSicherWieMoeglich : Wertung) : Wertung :=
  Wertung.und geeignet (Wertung.und vorschriftsgemaess soSicherWieMoeglich)

/-- § 33 Abs 4: Darf der Arbeitgeber beim Kauf annehmen, dass die Maschine den Bauvorschriften entspricht?
    * @key 10008910/p33/abs4 -/
def aufKennzeichnungVerlassen (gekennzeichnet weissAnderes : Bool) : Bool := gekennzeichnet && !weissAnderes

/-- § 33 Abs 6: Bleibt eine Gefahr, die sich nicht ganz vermeiden lässt? Dann genügt es nur, wenn sie so weit wie möglich verringert ist, nötige Notmaßnahmen feststehen und die Leute sich rasch in Sicherheit bringen können.
    * @key 10008910/p33/abs6 -/
def restgefahrOk (weitestgehendVerringert notmassnahmenSoweitNoetig : Wertung) (raschWeg : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool raschWeg) (Wertung.und weitestgehendVerringert notmassnahmenSoweitNoetig)

/-- Wie ein Arbeitsmittel aufgestellt ist. -/
structure Aufstellung where
  /-- Genug Raum zwischen beweglichen Teilen und der Umgebung. -/
  abstand : Bool
  /-- Energie und Stoffe werden sicher zu- und abgeführt. -/
  zufuhrSicher : Bool
  /-- Genug Platz für die Benutzer. -/
  platz : Bool
  /-- Boden und tragende Teile halten das Gewicht. -/
  traglast : Bool
  /-- Steht es im Freien, ist es gegen Blitz und Wetter geschützt, soweit das nötig ist. -/
  wetterschutzSoweitNoetig : Bool
  /-- Unter oder nahe einer Freileitung: Maßnahmen verhindern gefährliches Annähern und Stromschlag. Sonst `true`. -/
  freileitungGesichert : Bool
  /-- Befestigt oder stabilisiert, soweit das nötig ist. -/
  standfestSoweitNoetig : Bool
  deriving DecidableEq, Repr

/-- § 34 Abs 2 bis 5: Ist das Arbeitsmittel richtig aufgestellt?
    * @key 10008910/p34/abs2/satz2
    * @key 10008910/p34/abs2/z1
    * @key 10008910/p34/abs2/z2
    * @key 10008910/p34/abs2/z3
    * @key 10008910/p34/abs2/z4
    * @key 10008910/p34/abs3
    * @key 10008910/p34/abs4
    * @key 10008910/p34/abs5 -/
def aufstellungOk (a : Aufstellung) : Bool :=
  a.abstand && a.zufuhrSicher && a.platz && a.traglast && a.wetterschutzSoweitNoetig && a.freileitungGesichert && a.standfestSoweitNoetig

/-- Wie ein Arbeitsmittel benutzt werden soll. -/
structure Einsatz where
  /-- Für diese Arbeit und unter diesen Bedingungen geeignet, bei Umbau oder Kombination im neuen Zustand. -/
  geeignet : Bool
  /-- Vom Hersteller für diese Arbeit und Bedingungen vorgesehen. -/
  vorgesehen : Bool
  /-- Bedienungsanleitung und elektrotechnische Vorschriften werden eingehalten. -/
  nachAnleitung : Bool
  /-- Alle vorgesehenen Schutzeinrichtungen sind da und werden richtig verwendet. -/
  schutzVerwendet : Bool
  /-- Die Schutzeinrichtungen funktionieren. -/
  schutzFunktioniert : Bool
  /-- Ein festgestellter Schaden kann die Sicherheit beeinträchtigen. Ohne Schaden `nein`. -/
  schadenGefaehrlich : Wertung
  /-- Unter oder nahe einer Freileitung: Maßnahmen verhindern gefährliches Annähern und Stromschlag. Sonst `true`. -/
  freileitungGesichert : Bool
  /-- Stärker verändert, als der Hersteller vorsieht. -/
  veraendert : Bool
  /-- Mit anderen Arbeitsmitteln kombiniert, ohne dass die Hersteller das vorsehen. -/
  kombiniert : Bool
  /-- Eine Gefahrenanalyse wurde gemacht, und ihre Maßnahmen und Grenzen werden eingehalten. -/
  gefahrenanalyse : Bool
  /-- Die kombinierten Arbeitsmittel vertragen sich. -/
  vertraeglich : Bool
  deriving DecidableEq, Repr

/-- § 35 Abs 1, 2 und 4, § 34 Abs 4: Darf damit gearbeitet werden? Ob das Arbeitsmittel geprüft sein muss, steht in `ASchG.ArbeitsmittelPruefung`. Bei einer Kombination oder Änderung tritt nur die Vorgabe des Herstellers zurück (Auslegung, siehe Zweifel). Geeignet sein muss das Arbeitsmittel immer.
    * @key 10008910/p34/abs4
    * @key 10008910/p35/abs1
    * @key 10008910/p35/abs2
    * @key 10008910/p35/abs4 -/
def benutzungErlaubt (e : Einsatz) : Wertung :=
  Wertung.und e.schadenGefaehrlich.nicht (Wertung.ofBool (
    e.geeignet && e.freileitungGesichert && (e.vorgesehen || e.veraendert || e.kombiniert) && e.nachAnleitung && e.schutzVerwendet && e.schutzFunktioniert &&
    (!e.veraendert || e.gefahrenanalyse) && (!e.kombiniert || (e.gefahrenanalyse && e.vertraeglich))))

/-- § 35 Abs 5: Ist ein stillgelegtes Arbeitsmittel ordentlich gesichert? Entweder hat es noch alle Schutzeinrichtungen, oder es ist zerlegt, unzugänglich oder funktionsunfähig.
    * @key 10008910/p35/abs5/satz1
    * @key 10008910/p35/abs5/satz2 -/
def stillgelegtOk (mitSchutzeinrichtungen zerlegtOderUnzugaenglichOderUnbrauchbar : Bool) : Bool :=
  mitSchutzeinrichtungen || zerlegtOderUnzugaenglichOderUnbrauchbar

/-- § 36: Darf diese Person ein gefährliches Arbeitsmittel benutzen oder daran arbeiten? Für Reparatur, Umbau, Instandhaltung, Reinigung und Wartung braucht es eine Befugnis und eine besondere Unterweisung, sonst einen eigenen Auftrag.
    * @key 10008910/p36/abs1
    * @key 10008910/p36/abs2 -/
def gefaehrlichesErlaubt (gefaehrlich : Wertung) (t : Taetigkeit) (beauftragt befugt speziellUnterwiesen : Bool) : Wertung :=
  if t = .nichts then .ja
  else if t ∈ [Taetigkeit.instandsetzung, .umbau, .instandhaltung, .reinigung, .wartung] then Wertung.oder gefaehrlich.nicht (Wertung.ofBool (befugt && speziellUnterwiesen))
  else Wertung.oder gefaehrlich.nicht (Wertung.ofBool beauftragt)

/-- § 38 Abs 1: Ist das Arbeitsmittel ausreichend gewartet? Es muss während der ganzen Zeit der Benutzung den Vorschriften entsprechen, und die Anleitungen der Hersteller sind zu berücksichtigen.
    * @key 10008910/p38/abs1 -/
def wartungOk (zustandVorschriftsgemaess anleitungBeruecksichtigt : Bool) : Bool := zustandVorschriftsgemaess && anleitungBeruecksichtigt

/-- **Auch Putzen zählt:** Reinigung, Transport und Reparatur einer Maschine sind Benutzung. -/
theorem putzen_ist_benutzung :
    istBenutzung .reinigung = true ∧ istBenutzung .transport = true ∧ istBenutzung .instandsetzung = true ∧ istBenutzung .nichts = false := by decide

/-- **Bereitstellen:** Eine Maschine, die nicht für die Arbeit geeignet ist, die Vorschriften nicht erfüllt oder unnötig gefährlich ist, darf der Arbeitgeber nicht hergeben. -/
theorem nur_geeignetes_werkzeug :
    darfBereitstellen .ja .ja .ja = .ja ∧ darfBereitstellen .nein .ja .ja = .nein ∧ darfBereitstellen .ja .nein .ja = .nein ∧ darfBereitstellen .ja .ja .nein = .nein ∧ darfBereitstellen .ja .ja .offen = .offen := by decide

/-- **Kennzeichnung:** Auf sie darf sich der Käufer verlassen, außer er weiß es besser. -/
theorem kennzeichnung_genuegt_beim_kauf :
    aufKennzeichnungVerlassen true false = true ∧ aufKennzeichnungVerlassen true true = false ∧ aufKennzeichnungVerlassen false false = false := by decide

/-- **Restgefahr:** Sie ist nur hinzunehmen, wenn alles Mögliche getan ist und man sich rasch in Sicherheit bringen kann. -/
theorem restgefahr_nur_mit_fluchtmoeglichkeit :
    restgefahrOk .ja .ja true = .ja ∧ restgefahrOk .ja .ja false = .nein ∧ restgefahrOk .nein .ja true = .nein ∧ restgefahrOk .ja .nein true = .nein := by decide

/-- **Aufstellen:** Fehlt eine der Voraussetzungen, ist die Maschine nicht richtig aufgestellt. -/
theorem aufstellung_alle_voraussetzungen :
    aufstellungOk ⟨true, true, true, true, true, true, true⟩ = true ∧ aufstellungOk ⟨false, true, true, true, true, true, true⟩ = false ∧
    aufstellungOk ⟨true, false, true, true, true, true, true⟩ = false ∧ aufstellungOk ⟨true, true, false, true, true, true, true⟩ = false ∧
    aufstellungOk ⟨true, true, true, false, true, true, true⟩ = false ∧ aufstellungOk ⟨true, true, true, true, false, true, true⟩ = false ∧
    aufstellungOk ⟨true, true, true, true, true, false, true⟩ = false ∧ aufstellungOk ⟨true, true, true, true, true, true, false⟩ = false := by decide

/-- **Beschädigt:** Kann der Schaden die Sicherheit beeinträchtigen oder funktioniert der Schutz nicht, darf niemand damit arbeiten. Ein bloßer Kratzer stört nicht. -/
theorem beschaedigt_nicht_benutzen :
    benutzungErlaubt ⟨true, true, true, true, true, .nein, true, false, false, false, false⟩ = .ja ∧ benutzungErlaubt ⟨true, true, true, true, true, .ja, true, false, false, false, false⟩ = .nein ∧
    benutzungErlaubt ⟨true, true, true, true, false, .nein, true, false, false, false, false⟩ = .nein ∧ benutzungErlaubt ⟨true, true, true, true, true, .offen, true, false, false, false, false⟩ = .offen := by decide

/-- **Anleitung und Schutz:** Ohne Schutzeinrichtung, gegen die Anleitung oder für eine nicht vorgesehene Arbeit ist die Benutzung verboten. -/
theorem nur_nach_anleitung :
    benutzungErlaubt ⟨true, false, true, true, true, .nein, true, false, false, false, false⟩ = .nein ∧ benutzungErlaubt ⟨true, true, false, true, true, .nein, true, false, false, false, false⟩ = .nein ∧
    benutzungErlaubt ⟨true, true, true, false, true, .nein, true, false, false, false, false⟩ = .nein := by decide

/-- **Umbau und Kombination:** Beides geht nur nach einer Gefahrenanalyse, eine Kombination auch nur, wenn sich die Geräte vertragen. -/
theorem umbau_nur_nach_gefahrenanalyse :
    benutzungErlaubt ⟨true, false, true, true, true, .nein, true, true, false, true, false⟩ = .ja ∧ benutzungErlaubt ⟨true, true, true, true, true, .nein, true, true, false, false, false⟩ = .nein ∧
    benutzungErlaubt ⟨true, false, true, true, true, .nein, true, false, true, true, true⟩ = .ja ∧ benutzungErlaubt ⟨true, true, true, true, true, .nein, true, false, true, true, false⟩ = .nein ∧
    benutzungErlaubt ⟨true, true, true, true, true, .nein, true, false, true, false, true⟩ = .nein := by decide

/-- **Umbau macht nichts geeignet:** Taugt die umgebaute oder kombinierte Maschine nicht für die Arbeit, hilft auch eine Gefahrenanalyse nicht. -/
theorem umbau_ersetzt_eignung_nicht :
    benutzungErlaubt ⟨false, false, true, true, true, .nein, true, true, false, true, false⟩ = .nein ∧ benutzungErlaubt ⟨false, false, true, true, true, .nein, true, false, true, true, true⟩ = .nein ∧
    benutzungErlaubt ⟨false, true, true, true, true, .nein, true, false, false, false, false⟩ = .nein := by decide

/-- **Freileitung:** Neben einer ungesicherten Freileitung darf auch mit einem sonst einwandfreien Kran nicht gearbeitet werden. -/
theorem freileitung_nur_gesichert :
    benutzungErlaubt ⟨true, true, true, true, true, .nein, false, false, false, false, false⟩ = .nein ∧ benutzungErlaubt ⟨true, true, true, true, true, .nein, true, false, false, false, false⟩ = .ja := by decide

/-- **Stillgelegt:** Eine alte Maschine ohne Schutz darf nicht einfach herumstehen. -/
theorem stillgelegte_maschine_sichern :
    stillgelegtOk false false = false ∧ stillgelegtOk true false = true ∧ stillgelegtOk false true = true := by decide

/-- **Gefährliche Maschine:** Arbeiten darf damit nur, wer eigens beauftragt ist. Putzen und Reparieren darf nur, wer befugt und besonders unterwiesen ist. -/
theorem gefaehrliche_maschine_nur_mit_auftrag :
    gefaehrlichesErlaubt .ja .gebrauch true false false = .ja ∧ gefaehrlichesErlaubt .ja .gebrauch false true true = .nein ∧ gefaehrlichesErlaubt .ja .inbetriebnahme false true true = .nein ∧
    gefaehrlichesErlaubt .ja .transport false true true = .nein ∧ gefaehrlichesErlaubt .ja .reinigung true true false = .nein ∧ gefaehrlichesErlaubt .ja .reinigung true false true = .nein ∧
    gefaehrlichesErlaubt .ja .reinigung false true true = .ja ∧ gefaehrlichesErlaubt .ja .instandsetzung true false false = .nein ∧ gefaehrlichesErlaubt .ja .umbau true false false = .nein ∧
    gefaehrlichesErlaubt .ja .instandhaltung true false false = .nein ∧ gefaehrlichesErlaubt .ja .wartung true false false = .nein ∧ gefaehrlichesErlaubt .nein .gebrauch false false false = .ja ∧
    gefaehrlichesErlaubt .nein .wartung false false false = .ja ∧ gefaehrlichesErlaubt .ja .nichts false false false = .ja := by decide

/-- **Wartung:** Der Zustand muss passen, und die Anleitung des Herstellers zählt. -/
theorem wartung_nach_herstellerangaben : wartungOk true true = true ∧ wartungOk true false = false ∧ wartungOk false true = false := by decide

end AustrianLawLean.ASchG.Arbeitsmittel
