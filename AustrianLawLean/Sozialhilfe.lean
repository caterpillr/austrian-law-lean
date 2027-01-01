import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.SHGG.Bezugsberechtigung
import AustrianLawLean.SHGG.Hoechstsaetze
import AustrianLawLean.SHGG.Anrechnung
import AustrianLawLean.SOHAG.Richtsaetze
import AustrianLawLean.SOHAG.Anrechnung
import AustrianLawLean.WMG.Mindeststandards
import AustrianLawLean.WMG.Anrechnung
import AustrianLawLean.WMG.Mietbeihilfe
import AustrianLawLean.WWBG.Wohnbeihilfe

/-!
# Sozialhilfe nach Bundesland (Wien und Oberösterreich im Vergleich)

Die Sozialhilfe ist Landessache; der Bund gibt nur die Grundsätze vor (Sozialhilfe-Grundsatzgesetz, Modul
`SHGG`). Seit 30. Dezember 2026 gelten neue Grundsätze (`SHGG.Saetze2027`, `SHGG.Bezug2027`, `SHGG.Pflichten2027`); bis zu den
Ausführungsgesetzen der Länder (zwölf Monate) gilt das hier verglichene Landesrecht unverändert. Die Vergleiche dieses Moduls mit dem
Grundsatzgesetz beziehen sich auf die Fassung davor. Von den neun Ländern sind zwei ausgeführt: **Wien** (Wiener Mindestsicherungsgesetz, Modul `WMG`, dazu
die Wohnbeihilfe nach dem Wiener Wohnbeihilfegesetz, Modul `WWBG`) und **Oberösterreich** (Oö.
Sozialhilfe-Ausführungsgesetz, Modul `SOHAG`). Für die übrigen sieben Länder antworten die Funktionen mit
`none`.

**Ehrlichkeit:** `none` heißt „das Modell weiß es nicht“, nicht „gibt es nicht“. `some` gilt nur im Rahmen der
Dateiköpfe der Module.

## Befunde über die beiden Länder

* **Gleiches Schonvermögen (`schonvermoegen_wien_ooe_gleich`):** Beide Länder lassen verwertbares Vermögen bis
  zum Sechsfachen des Basiswerts (Wien: Mindeststandard nach Z 1; Oberösterreich: Netto-Ausgleichszulagen-
  Richtsatz) frei, so wie es § 7 Abs 8 Z 3 SHG-G vorgibt.
* **Kinder in Wien teurer (`oberoesterreich_kinder_nie_mehr_als_wien`):** Für minderjährige Personen setzt Wien
  27 % je Kind an; Oberösterreich staffelt von 25 % (ein Kind) bis 12 % (fünf und mehr). Die Summe für alle
  Kinder ist in Oberösterreich nie höher als in Wien (bei gleichem Basiswert; beide Länder rechnen sonst mit
  eigenen Zuschlägen).
* **Subsidiär Schutzberechtigte (`beide_schliessen_subsidiaer_schutz_aus`):** Das Grundsatzgesetz ließe
  Kernleistungen auf Grundversorgungsniveau zu; Wien (§ 5 Abs 3 Z 2 WMG) und Oberösterreich (§ 5 Abs 5 Z 5 Oö.
  SOHAG) schließen die Gruppe ganz aus.
* **Erwerbsfreibetrag nur in Oberösterreich modelliert (`erwerbsfreibetrag`):** Das Grundsatzgesetz verlangt
  einen Freibetrag bis 35 %; Oberösterreich begrenzt ihn auf 20 % des Basiswerts. Im Wiener Mindestsicherungsgesetz
  steht dazu in § 11 nur die Ausnahme der Sonderzahlungen aus Erwerbstätigkeit; ob und wo Wien einen Prozent-
  Freibetrag regelt, weiß das Modell nicht (`none`).
* **Wohnbeihilfe und Sozialhilfe (`wohnbeihilfe_neben_mindestsicherung`):** Nach § 2 Abs 5 SHG-G in der Fassung bis
  29. Dezember 2026 musste der gleichzeitige Bezug von Wohnbeihilfe und der monatlichen Leistung ausgeschlossen sein
  (seit 30. Dezember 2026 ‚kann‘ das Land ihn ausschließen); Wien tut das in § 3 Abs 5 WWBG. Für Oberösterreich (Wohnbeihilfe nach dem Oö. Wohnbauförderungsgesetz 1993) ist das nicht
  modelliert.

* **Wiens 75-Prozent-Sätze liegen über dem Höchstsatz (`wien_75_ueber_grundsatzhoechstsatz`):** Für
  Personen in Ehe oder Lebensgemeinschaft setzt Wien 70 % an, wie § 5 Abs 2 Z 2 lit a SH-GG (je Person
  70 %). Die Mindeststandards der Z 2a (Personen nach § 8 Abs 3 Z 1 bis 3 WMG im Paar) und der Z 5 (unter
  25 in Gemeinschaft, in Ausbildung) betragen 75 % und damit mehr. VfGH G 270/2022 hat § 8 Abs 2 Z 2 WMG in
  der früheren Fassung (75 %) aufgehoben, weil die Länder die Höchstsätze nicht überschreiten dürfen
  (Rechtssatz im Kopf von `SHGG/Hoechstsaetze.lean`). Ob Z 2a und Z 5 vom Grundsatzgesetz gedeckt sind
  (etwa über § 2 Abs 4 SHG-G für Leistungen bei Alter, Pflege oder Behinderung), prüft das Modell nicht;
  der Satz zeigt nur den Zahlenabstand. Zur Rechtslage: VfGH G 270/2022 u. a. vom 15. 3. 2023
  (Entscheidungstext `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vfgh&Dokumentnummer=JFT_20230315_22G00270_00`,
  Abschnitt 2.3.5 und 2.3.6): „Soweit der Wiener Landesgesetzgeber daher im Rahmen des Armenwesens gemäß Art12
  Abs1 Z1 B-VG Leistungen zur Deckung des allgemeinen Lebensunterhalts und des Wohnbedarfs gewährt, ist er bei
  der Ausgestaltung dieser Bedarfsbereiche an die von der Bundesgesetzgebung im SH-GG aufgestellten Grundsätze
  gebunden.“ und „Für die Landesgesetzgeber besteht im Anwendungsbereich des SH-GG somit kein Spielraum, die in
  §5 Abs2 SH-GG festgelegten Höchstsätze für die Bedarfsbereiche des allgemeinen Lebensunterhalts und des
  Wohnbedarfs ohne entsprechende Ermächtigung zu überschreiten.“ Der Spruch hob § 8 Abs 2 Z 2 WMG (75 % für
  Personen in Ehe oder Lebensgemeinschaft) und die zugehörigen Verordnungsstellen auf. Der Höchstsatz gilt in
  Wien also im Anwendungsbereich des SH-GG; der VfGH hat das für Z 2 der damaligen Fassung entschieden. Nicht
  entschieden ist, ob die heutigen Z 2a (Personen nach § 8 Abs 3 Z 1 bis 3 WMG: dauerhaft arbeitsunfähig,
  Regelpensionsalter) und Z 5 (unter 25 in Ausbildung) mit je 75 % wegen § 2 Abs 4 SH-GG (Sonderbedarf bei Alter
  oder Behinderung) oder aus einem anderen Grund außerhalb des Anwendungsbereichs liegen; das Erkenntnis behandelt
  § 2 Abs 4 nur in der Beschreibung des Anwendungsbereichs (2.3.4: „§2 Abs4 SH-GG stellt hiezu klar, welche
  Bedarfsbereiche nicht dem SH-GG unterfallen (etwa der Sonderbedarf bei Alter, Schwangerschaft, Krankheit, Pflege
  oder Behinderung; vgl dazu Erläut zur RV des Sozialhilfe-Grundsatzgesetzes 514 BlgNR 26. GP, 3).“). Eine
  spätere VfGH-Entscheidung zu Z 2a oder Z 5 wurde nicht gefunden (`ris.py judikatur "Sozialhilfe-GrundsatzG §5"`
  und `"… §2"`, Vfgh).
  *Issue #45, teilweise:* Z 2a ist keine Lücke des Modells, sondern die Antwort des Wiener Landesgesetzgebers auf
  G 270/2022: Die Novelle LGBl. Nr. 34/2023 (kundgemacht am 5. 12. 2023, in Kraft seit 1. 1. 2024; RIS
  LWI40016392) setzte Z 2 von 75 % auf 70 % herab und fügte Z 2a (75 %) für Personen nach § 8 Abs 3 Z 1 bis 3
  WMG im Paar ein. Die Materialien (nur der Begutachtungsentwurf Beilage Nr. 24/2023,
  www.wien.gv.at/ma08/hist-gesetzesentwurf/2023/beilage-24-23.pdf, Erläuterungen zu Z 3, nicht die
  Landtagsbeilage und kein bindender Text) begründen Z 2a mit § 2 Abs 4 SH-GG: „Zielgruppe der Dauerleistung nach
  § 8 Abs. 3 WMG sind Menschen mit Behinderungen, alte und dauerhaft arbeitsunfähige Personen. Für eine
  Überschreitung der Höchstwerte des SH-GG bzw. für eine finanzielle Besserstellung dieser Bezugsberechtigten
  besteht somit ein Gestaltungsspielraum“. Das ist die Auffassung des Landesgesetzgebers (Materialien), keine
  Entscheidung eines Gerichts. Für Z 5 (unter 25, in Ausbildung, 75 %) enthalten diese Erläuterungen nichts; die
  Ziffer blieb von der Novelle unberührt. Abgefragt (Stand 10. 12. 2026): VfGH seit 2023 (Norm Sozialhilfe-
  GrundsatzG § 5: nur G 76/2025 u. a. und G 158/2025 vom 17. 3. 2026 sowie G 134/2025 vom 5. 3. 2026, alle zum
  Steiermärkischen Sozialunterstützungsgesetz und zur Einkommensanrechnung nach § 7 Abs 1 SH-GG; sie wiederholen,
  dass der Gestaltungsspielraum der Landesgesetzgeber durch das Grundsatzgesetz begrenzt ist, äußern sich aber
  weder zu § 2 Abs 4 noch zu Wien); Volltextsuche VfGH und LVwG seit 4/2023 zu Mindeststandard, Höchstsatz und
  Sozialhilfe-Grundsatzgesetz ohne Treffer zu Z 2a oder Z 5. Offen bleibt, ob der VfGH Z 2a und Z 5 hält.

## Nicht modelliert

Burgenland, Kärnten, Niederösterreich, Salzburg, Steiermark, Tirol und Vorarlberg. Alles, was die
Moduldateien als nicht modelliert nennen (Haushaltsgemeinschaft, Wohnkosten, Sanktionen, Verfahren). Die
Basiswerte der Länder (Wien: WMG-VO des jeweiligen Jahres, die Beispiele rechnen mit 2026; Oberösterreich: Netto-Ausgleichszulagen-Richtsatz) sind
Parameter; ob sie gleich sind, wird hier nicht behauptet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wien und Oberösterreich im Vergleich (sieben Länder `none`) | `schonvermoegen_wien_ooe_gleich`, `oberoesterreich_kinder_nie_mehr_als_wien`, `beide_schliessen_subsidiaer_schutz_aus`

namespace AustrianLawLean.Sozialhilfe

open Grundlagen

/-- Schonvermögen in Cent bei Basiswert `basis`: Wien § 12 Abs 3 Z 5 WMG mit der WMG-VO (Sechsfaches des
    Mindeststandards nach Z 1, je Person), Oberösterreich § 16 Abs 1 Z 3 Oö. SOHAG (600 % des
    Netto-Ausgleichszulagen-Richtsatzes); `none` in den anderen Ländern. -/
def schonvermoegen (land : Bundesland) (basis : Nat) : Option Nat :=
  match land with
  | .wien => some (WMG.Anrechnung.vermoegensfreibetrag basis)
  | .oberoesterreich => some (SOHAG.Anrechnung.schonvermoegen basis)
  | _ => none

/-- Erwerbsfreibetrag in Cent im Monat `monat` nach der Aufnahme: Oberösterreich § 15 Abs 4 Oö. SOHAG; Wien
    und die übrigen Länder `none` (nicht modelliert). -/
def erwerbsfreibetrag (land : Bundesland) (basis netto monat : Nat) : Option Nat :=
  match land with
  | .oberoesterreich => some (SOHAG.Anrechnung.erwerbsfreibetrag basis netto monat)
  | _ => none

/-- Summe der Richtsätze (Mindeststandards) für `k` minderjährige Personen in Promille des Basiswerts:
    Wien § 8 Abs 2 Z 7 WMG (27 % je Person), Oberösterreich § 7 Abs 2 Z 3 Oö. SOHAG (gestaffelt). -/
def kinderPromille (land : Bundesland) (k : Nat) : Option Nat :=
  match land with
  | .wien => some (WMG.Mindeststandards.Konstellation.minderjaehrig.promille * k)
  | .oberoesterreich => some (SOHAG.Richtsaetze.promilleKinder k)
  | _ => none

/-- Schließt das Landesgesetz subsidiär Schutzberechtigte von der Sozialhilfe ganz aus? Wien § 5 Abs 3 Z 2
    WMG, Oberösterreich § 5 Abs 5 Z 5 Oö. SOHAG; sonst `none`. -/
def schliesstSubsidiaerSchutzAus (land : Bundesland) : Option Bool :=
  match land with
  | .wien => some true
  | .oberoesterreich => some true
  | _ => none

/-- Besteht neben der monatlichen Leistung zugleich Anspruch auf Wohnbeihilfe? Wien: nein (§ 3 Abs 5 WWBG),
    sonst `none`. -/
def wohnbeihilfeNebenLeistung (land : Bundesland) : Option Bool :=
  match land with
  | .wien => some false
  | _ => none

/-- Beispiele: Beide Länder kennen das Schonvermögen, alle anderen antworten `none`; der
    Erwerbsfreibetrag ist nur in Oberösterreich modelliert. -/
example :
    schonvermoegen .wien 122989 = some 737934 ∧
    schonvermoegen .oberoesterreich 100000 = some 600000 ∧
    schonvermoegen .tirol 100000 = none ∧
    erwerbsfreibetrag .oberoesterreich 100000 80000 1 = some 20000 ∧
    erwerbsfreibetrag .wien 100000 80000 1 = none ∧
    kinderPromille .wien 2 = some 540 ∧ kinderPromille .oberoesterreich 2 = some 400 ∧
    kinderPromille .salzburg 2 = none := by
  decide

/-- Befund: Wien und Oberösterreich lassen bei gleichem Basiswert gleich viel Vermögen frei. -/
theorem schonvermoegen_wien_ooe_gleich (basis : Nat) :
    schonvermoegen .wien basis = schonvermoegen .oberoesterreich basis := by
  simp only [schonvermoegen, WMG.Anrechnung.vermoegensfreibetrag, SOHAG.Anrechnung.schonvermoegen,
    Option.some.injEq]
  omega

/-- Befund: Die Summe der Kinderrichtsätze ist in Oberösterreich nie höher als in Wien. -/
theorem oberoesterreich_kinder_nie_mehr_als_wien (k : Nat) :
    ∃ o w, kinderPromille .oberoesterreich k = some o ∧ kinderPromille .wien k = some w ∧ o ≤ w := by
  refine ⟨_, _, rfl, rfl, ?_⟩
  show SOHAG.Richtsaetze.promilleKinder k ≤ 270 * k
  unfold SOHAG.Richtsaetze.promilleKinder SOHAG.Richtsaetze.promilleJeKind
  repeat' split
  all_goals omega

/-- Befund: Beide Länder schließen subsidiär Schutzberechtigte aus, obwohl das Grundsatzgesetz
    Kernleistungen zuließe. -/
theorem beide_schliessen_subsidiaer_schutz_aus :
    schliesstSubsidiaerSchutzAus .wien = some true ∧
    schliesstSubsidiaerSchutzAus .oberoesterreich = some true ∧
    SHGG.Bezugsberechtigung.pruefen { status := .subsidiaerSchutzberechtigter }
      = .nurKernleistungen := by
  decide

/-- Befund: Für Oberösterreich ist der Erwerbsfreibetrag nie höher als das, was das Grundsatzgesetz
    höchstens verlangt (35 %). -/
theorem oberoesterreich_freibetrag_unter_grundsatz (basis netto monat : Nat) :
    ∃ f, erwerbsfreibetrag .oberoesterreich basis netto monat = some f ∧
      f ≤ SHGG.Anrechnung.erwerbsfreibetrag netto monat :=
  ⟨_, rfl, SOHAG.Anrechnung.freibetrag_nie_ueber_grundsatz basis netto monat⟩

/-- Befund: In Wien gibt es neben der Mindestsicherung keine Wohnbeihilfe. -/
theorem wohnbeihilfe_neben_mindestsicherung :
    wohnbeihilfeNebenLeistung .wien = some false ∧ wohnbeihilfeNebenLeistung .kaernten = none := by
  decide

/-- Befund: Der Wiener Mindeststandard im Paar (70 %) entspricht dem Höchstsatz je Person nach § 5 Abs 2
    Z 2 lit a SH-GG (140 % für zwei Personen, je 70 %); die 75-Prozent-Sätze der Z 2a und Z 5 liegen
    darüber. Das ist ein Zahlenvergleich, keine Aussage über die Zulässigkeit. -/
theorem wien_75_ueber_grundsatzhoechstsatz :
    WMG.Mindeststandards.Konstellation.paar.promille = SHGG.Hoechstsaetze.promilleErwachsene 2 / 2 ∧
    SHGG.Hoechstsaetze.promilleErwachsene 2 / 2 < WMG.Mindeststandards.Konstellation.paarDauerhaft.promille ∧
    SHGG.Hoechstsaetze.promilleErwachsene 2 / 2
      < WMG.Mindeststandards.Konstellation.unter25GemeinschaftAusbildung.promille := by
  decide

/-- Beispiel zu Issue #45 (Wien 2026, Paar im Dauerbezug nach § 8 Abs 3 WMG): Nach Z 2a (75 %) beträgt der
    Mindeststandard je Person 922,42 Euro. Läge der Höchstsatz von 70 % (§ 5 Abs 2 Z 2 lit a SH-GG, hier
    gerechnet wie in Z 2: Promille vom Wert nach Z 1) auch für sie, wären es 860,92 Euro, also je Person
    61,50 Euro und für das Paar 123,00 Euro im Monat weniger. Welche Regel für Z 2a gilt, entscheidet das Modell
    nicht (nur die Zahlen beider Lesarten). Das Paar ohne die Voraussetzungen des Abs 3 liegt dagegen in beiden
    Lesarten bei 860,92 Euro. -/
example :
    WMG.Mindeststandards.vo2026 .paarDauerhaft = 92242 ∧
    WMG.Mindeststandards.rund WMG.Mindeststandards.wertZ1
      (SHGG.Hoechstsaetze.promilleErwachsene 2 / 2) = 86092 ∧
    2 * (WMG.Mindeststandards.vo2026 .paarDauerhaft - 86092) = 12300 ∧
    WMG.Mindeststandards.vo2026 .paar = 86092 := by
  decide

end AustrianLawLean.Sozialhilfe
