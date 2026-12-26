import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StVO.HaltenParken
import AustrianLawLean.StVO.Geschwindigkeit

/-!
# Strafrahmen der Straßenverkehrsordnung (§ 99 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer 10011336) § 99 `NOR40280099`. Eine künftige Fassung ist nicht bekannt. Die Strafrahmen für Alkohol (Abs 1, 1a, 1b) stehen in `StVO.Alkohol`, für die Geschwindigkeit (Abs 2d, 2e, 2f, 3 lit a) in `StVO.Geschwindigkeit`, für verkehrsfremde Benützung (Abs 3 lit d, Abs 4 lit c) in `StVO.Verkehrsfremd`;
dieses Modul fügt die Rahmen für das Verhalten bei Unfällen und im Fahrverkehr (Lauf 1 von AP 178: §§ 4, 7, 11, 12, 16, 17, 18) sowie für Schutzweg, Halten und Parken (Lauf 2) hinzu.

**Ausgewählte Absätze, wörtlich.**
* **Abs 2:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe von 36 Euro bis 2 180 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden bis sechs Wochen, zu bestrafen, a) der Lenker eines Fahrzeuges, dessen Verhalten am Unfallsort mit einem Verkehrsunfall in ursächlichem Zusammenhang steht, sofern er den Bestimmungen des § 4 Abs. 1 und 2 zuwiderhandelt, insbesondere nicht anhält, nicht Hilfe leistet oder
  herbeiholt oder nicht die nächste Polizeidienststelle verständigt, […] c) wer als Lenker eines Fahrzeuges, zB beim Überholen, als Wartepflichtiger oder in Hinblick auf eine allgemeine oder durch Straßenverkehrszeichen kundgemachte Geschwindigkeitsbeschränkung, unter besonders gefährlichen Verhältnissen oder mit besonderer Rücksichtslosigkeit gegenüber anderen Straßenbenützern gegen die Vorschriften dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen
  Verordnungen verstößt, sofern nicht eine Übertretung nach Abs. 2d oder 2e vorliegt, d) wer im Bereich von Fahrbahnkuppen oder von unübersichtlichen Kurven auf einem von den Lenkern herannahender Fahrzeuge zu benützenden Fahrstreifen oder auf Vorrangstraßen außerhalb des Ortsgebietes bei starkem Nebel oder bei sonstiger erheblicher Sichtbehinderung hält oder parkt (§ 24 Abs. 1) oder wer ein Verkehrshindernis nicht kennzeichnet (§ 89),“
* **Abs 2c:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe von 72 Euro bis 2 180 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden bis sechs Wochen, zu bestrafen, wer als Lenker eines Fahrzeuges 1. Fußgänger, die Schutzwege vorschriftsmäßig benützen, gefährdet, 2. Radfahrer oder Rollerfahrer, die Radfahrerüberfahrten vorschriftsmäßig benützen, gefährdet, 3. Fußgänger, die Schutzwege vorschriftsmäßig benützen oder Radfahrer oder Rollerfahrer,
  die Radfahrerüberfahrten vorschriftsmäßig benützen, behindert, 4. den erforderlichen Sicherheitsabstand zum nächsten vor ihm fahrenden Fahrzeug gemäß § 18 Abs. 1 nicht einhält, sofern der zeitliche Sicherheitsabstand 0,2 Sekunden oder mehr, aber weniger als 0,4 Sekunden beträgt,“ (Z 5 bis 10 hier nicht modelliert).
* **Abs 3:** „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu 726 Euro, im Fall ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen, zu bestrafen, a) wer als Lenker eines Fahrzeuges, als Fußgänger, als Reiter oder als Treiber oder Führer von Vieh gegen die Vorschriften dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen verstößt und das Verhalten nicht nach den Abs. 1, 1a, 1b, 2, 2a, 2b, 2c, 2d, 2e oder 4
  zu bestrafen ist, b) wer in anderer als der in Abs. 2 lit. a bezeichneten Weise gegen die Bestimmungen des § 4 verstößt, insbesondere die Herbeiholung einer Hilfe nicht ermöglicht, den bei einem Verkehrsunfall entstandenen Sachschaden nicht meldet oder als Zeuge eines Verkehrsunfalles nicht Hilfe leistet,“
* **Abs 5:** „Der Versuch ist strafbar. […]“
* **Abs 6:** „Eine Verwaltungsübertretung liegt nicht vor, a) wenn durch die Tat lediglich Sachschaden entstanden ist, die Bestimmungen über das Verhalten bei einem Verkehrsunfall mit bloßem Sachschaden (§ 4 Abs. 5) eingehalten worden sind und nicht eine Übertretung nach Abs. 1, 1a oder 1b vorliegt, b) wenn die Tat auf einer Straße ohne öffentlichen Verkehr begangen wurde (§ 1 Abs. 2), c) wenn eine Tat nach diesem Bundesgesetz oder nach den §§ 37 und 37a FSG den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung verwirklicht, d) wenn durch eine Zuwiderhandlung gegen § 25 Abs. 3 oder gegen eine auf Grund des § 25 Abs. 1 oder 4 erlassene Verordnung auch ein abgabenrechtlich strafbarer Tatbestand verwirklicht wird, e) wenn die in § 68 Abs. 6 oder § 68a Abs. 7 letzter Satz genannten Personen einer dort genannten Verpflichtung nicht nachkommen.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur "StVO 1960 §99"` und gezielt zu Abs 6 am 10. Dezember 2026 (VwGH; 20 Rechtssätze zu Abs 6 und 10 zu „Sachschaden“ gelesen; die Rechtssätze zu den Strafen im Einzelfall (Bemessung nach § 19 VStG) sind nicht Gegenstand dieses Moduls). Wörtlich gelesen:

* **Abs 6 lit a: nur Verkehrsunfälle (VwGH 87/18/0062, 11. 9. 1987, `ECLI:AT:VWGH:1987:1987180062.X04`, Dokumentnummer `JWR_1987180062_19870911X04`):** »§ 99 Abs 6 lit a StVO bezieht sich nur auf Verkehrsunfälle mit bloßem Sachschaden. Auf sonstige Übertretungen der StVO ist § 99 Abs 6 lit a nicht anzuwenden.«
* **Abs 6 lit a: nur Pflichtige nach § 4 Abs 5 und nur Normen, die allein den Sachschaden schützen (VwGH 81/03/0294, 15. 12. 1982, `ECLI:AT:VWGH:1982:1981030294.X01`, Dokumentnummer `JWR_1981030294_19821215X01`):** »§ 99 Abs 6 lit a StVO kommt nur hinsichtlich solcher Personen zur Anwendung, für die überhaupt eine Verpflichtung nach § 4 Abs 5 leg cit bestand; nicht also auf einen Kraftfahrlenker, der eine Norm verletzt, deren Schutzzweck nicht allein die Vermeidung von Sachschaden ist. (hier: § 11 Abs 1 und 2 StVO)«
* **Abs 6 lit a: § 4 Abs 5 muss eingehalten sein (VwGH 91/02/0023, 15. 5. 1991, `ECLI:AT:VWGH:1991:1991020023.X01`, Dokumentnummer `JWR_1991020023_19910515X01`):** »Die Rechtswohltat nach § 99 Abs 6 lit a StVO kommt von vornherein nur demjenigen zugute, der die Bestimmungen über das Verhalten bei einem Verkehrsunfall mit bloßem Sachschaden eingehalten hat«; **und (VwGH 92/02/0168, 27. 5. 1992, `ECLI:AT:VWGH:1992:1992020168.X01`, Dokumentnummer `JWR_1992020168_19920527X01`):** »§ 99 Abs 6 lit a StVO stellt nicht darauf ab, ob der Täter nach § 4 Abs 5 StVO bestraft wurde oder ob er diese Verwaltungsübertretung begangen hat, sondern ob die Bestimmungen über das Verhalten bei einem Verkehrsunfall mit bloßem Sachschaden eingehalten worden sind.«
* **Abs 6 lit c: Vermeidung der Doppelbestrafung (VwGH 2004/02/0405, 21. 4. 2006, `ECLI:AT:VWGH:2006:2004020405.X03`, Dokumentnummer `JWR_2004020405_20060421X03`):** »Zweck der Regelung des § 99 Abs. 6 lit. c StVO 1960 ist die Vermeidung einer verfassungswidrigen Doppelbestrafung im Sinne des Art. 4 Abs. 1 des 7. ZPMRK«.

**Nicht übertragen** wurden die Rechtssätze zu § 99 Abs 2 lit c in der Fassung vor der Einführung des Abs 2c Z 3 (Behinderung auf dem Schutzweg): Sie betreffen eine überholte Fassung; ebenso nicht die Rechtssätze zu § 35 Abs 4 StVO (der heutige § 35 hat nur drei Absätze).

## Befunde

* **Alle Rahmen sind zweiseitig und geordnet (`rahmen_wohlgeformt`, `abs2_strenger_als_abs3`):** In jedem Rahmen ist die Untergrenze höchstens die Obergrenze, in Geld und in Ersatzfreiheitsstrafe. Abs 2c (72 bis 2 180 Euro, 24 Stunden bis sechs Wochen) hat eine höhere Untergrenze als Abs 2 (36 Euro); Abs 3 (bis 726 Euro, bis zwei Wochen) hat keine Untergrenze und eine niedrigere Obergrenze.
* **Cent und Euro stimmen mit dem Geschwindigkeitsmodul überein (`abs3_wie_geschwindigkeit`):** Die Obergrenze des Abs 3 (72 600 Cent) ist die des Moduls `StVO.Geschwindigkeit` (726 Euro).
* **Sicherheitsabstand: Grenze beidseitig (`z4_grenze`):** Abs 2c Z 4 gilt ab 0,2 Sekunden (200 Millisekunden) und unter 0,4 Sekunden (400 Millisekunden): 199 ms: nicht; 200 ms: ja; 399 ms: ja; 400 ms: nicht.
* **Abs 6 ist ein Ausschluss, kein Freibrief (`ausschluss_geht_vor`, `keine_vue_ist_nicht_straflos`):** Greift einer der Buchstaben a bis d (Wertungen), liegt keine **Verwaltungsübertretung** vor; das Ergebnis heißt `keineVerwaltungsuebertretung` und sagt nichts darüber, ob eine gerichtliche Strafe (lit c), eine Abgabenstrafe (lit d) oder Schadenersatz bleibt. Ist ein Buchstabe `offen` und keiner `ja`, ist das Ergebnis `offen`, nie ein Rahmen und nie ein Ausschluss.
* **Hauptsatz (`rahmen_genau_wenn`):** Ein Rahmen entsteht genau dann, wenn der Tatbestand zugeordnet ist und alle vier Ausschlüsse `nein` sind; Beispiel: `strafrahmen_beispiele`.
* **Lit d betrifft Verstöße gegen § 25 Abs 3 und gegen Verordnungen nach § 25 Abs 1 oder 4 (`lit_d_nur_parkschein`):** Wer in der Kurzparkzone ohne Parkschein steht (Pflichten nach § 25 Abs 3 und der Verordnung nach Abs 4, der Kurzparkzonen-Überwachungsverordnung), wird nach Abs 3 lit a nur gestraft, wenn die Handlung nicht auch abgabenrechtlich strafbar ist (Landesrecht); das ist eine Wertung des Aufrufers, Voreinstellung `offen`. Steht fest, dass kein solcher Verstoß vorliegt (`parkscheinVerstoss = nein`), schließt lit d nie aus.
* **Zuordnung: lit c gegen Abs 3 lit a (`zuordnung_beispiele`):** Auch beim Parken gilt: Verhältnisse, die „besonders gefährlich“ sind, ergeben Abs 2 lit c (Wertung `besondersGefaehrlich`), sonst Abs 3 lit a. Nur das Halten und Parken in Kuppen, Kurven und bei Nebel hat eine eigene Ziffer (Abs 2 lit d).
* **Abs 2c Z 4 hat unten eine Lücke (`z4_grenze`):** Z 4 gilt nur von 0,2 bis unter 0,4 Sekunden. Bei weniger als 0,2 Sekunden regelt Z 4 nichts (die Ziffern 5 bis 10 betreffen andere Taten); es gilt die allgemeine Zuordnung, also lit c bei besonders gefährlichen Verhältnissen, sonst Abs 3 lit a. Das ist der Wortlaut, keine Lesart des Moduls; ob ein so kleiner Abstand strenger zu bestrafen wäre, beantwortet das Modul nicht.
* **Die Rahmen stehen im Einzelnen fest (`rahmen_werte`):** Abs 2: 36 bis 2 180 Euro und 24 bis 1 008 Stunden (sechs Wochen); Abs 2c: 72 bis 2 180 Euro, ebenso; Abs 3: bis 726 Euro und bis 336 Stunden (zwei Wochen).

**Annahmen:** (1) Das Modul setzt voraus, dass ein Verstoß gegen die jeweilige Vorschrift vorliegt (zum Beispiel nach `Schutzweg.verstoss`, `Kurzparkzone.pruefe` oder `HaltenParken.pruefe`); es berechnet den **Rahmen**, nicht die Strafe: Die Bemessung (§ 19 VStG), das Verschulden (§ 5 VStG; Fahrlässigkeit genügt, Vorsatz ist nicht gefordert) und die Verjährung werden nicht geprüft. (2) Beträge in Cent, Ersatzfreiheitsstrafen
in Stunden (eine Woche sind 168 Stunden). (3) Die Wertungen `besondersGefaehrlich`, `kuppeOderKurve`, `vorschriftsmaessig`, `gefaehrdet`, `behindert` und alle Felder des `Abs6` entscheidet der Aufrufer; Voreinstellung der Felder ist `offen` (keine stillen Bool-Voreinstellungen), nur `Abs6.alleNein` ist als Ausgangspunkt ausdrücklich „keiner trifft zu“. (4) Abs 5 (Versuch) ist nicht modelliert; der Rahmen gilt für die vollendete Übertretung.
(5) *Abs 2c Z 1 bis 4 und Abs 2 lit c: welcher Rahmen, wenn beide passen?* Wortlaut: Abs 2 lit c nennt „zB beim Überholen, als Wartepflichtiger“ und schließt nur Abs 2d und 2e aus („sofern nicht eine Übertretung nach Abs. 2d oder 2e vorliegt“); Abs 2c nennt Gefährden und Behindern auf Schutzwegen und den zu geringen zeitlichen Sicherheitsabstand. Die Rahmen unterscheiden sich in der Untergrenze (36 gegen 72 Euro). Der Wortlaut sagt nicht, welche Bestimmung vorgeht, wenn ein Verhalten beide erfüllt. Das Modell nimmt an (**Lesart**): Die Ziffern des Abs 2c gehen als besondere Regeln dem Abs 2 lit c vor (`zuordnungSchutzweg`, `zuordnungSicherheitsabstand`: es entscheidet zuerst die Ziffer). Eine Rechtsprechung dazu wurde nicht gefunden; die Frage steht im Bericht als offene Frage.

## Nicht modelliert

* Abs 1, 1a, 1b (siehe `StVO.Alkohol`), Abs 2d bis 2f (siehe `StVO.Geschwindigkeit`), Abs 2 lit e und f, Abs 2a, 2b, 2g, Abs 2c Z 5 bis 10, Abs 3 lit c bis k, Abs 4, 4a, 7: siehe `StVO.Strafkatalog`.
* Abs 5 (Versuch): siehe `StVO.Strafkatalog`. Organstrafen und Vorstrafen (§ 100): siehe `StVO.Strafverfahren`. Die Strafbemessung (§ 19 VStG), Kumulation und Absorption (§ 22 VStG), die Verjährung (§ 31 VStG), das Verschulden (§ 5 VStG), die Gerichtszuständigkeit (Abs 6 lit c bleibt eine Wertung des Aufrufers).
* Abs 6 lit e (Personen nach § 68 Abs 6, § 68a Abs 7): siehe `StVO.Strafkatalog`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 99 StVO (Abs 2 lit a, c, d, 2c Z 1–4, 3 lit a und b, 6 lit a–d; Rahmen in Cent und Stunden), VwGH 87/18/0062, 81/03/0294, 91/02/0023, 92/02/0168, 2004/02/0405 | `rahmen_wohlgeformt`, `abs2_strenger_als_abs3`, `abs3_wie_geschwindigkeit`, `z4_grenze`, `zuordnung_beispiele`, `ausschluss_keiner_iff`, `rahmen_genau_wenn`, `ausschluss_geht_vor`, `rahmen_werte`, `lit_d_nur_parkschein`, `Strafen.strafrahmen_beispiele`

namespace AustrianLawLean.StVO.Strafen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die Rahmen -/

/-- Ein Strafrahmen: Geldstrafe in Cent (Unter- und Obergrenze), Ersatzfreiheitsstrafe „im Fall ihrer Uneinbringlichkeit“ in Stunden (Unter- und Obergrenze). Abs 3 nennt nur Obergrenzen („bis zu“); die Untergrenze ist dann 0. -/
structure Rahmen where
  geldMinCent : Nat
  geldMaxCent : Nat
  ersatzMinStunden : Nat
  ersatzMaxStunden : Nat
  deriving DecidableEq, Repr

/-- Die Tatbestandsgruppen dieses Moduls. -/
inductive Tat where
  /-- Abs 2 lit a: Unfallflucht (§ 4 Abs 1 und 2). -/
  | abs2litA
  /-- Abs 2 lit c: besonders gefährliche Verhältnisse oder besondere Rücksichtslosigkeit. -/
  | abs2litC
  /-- Abs 2 lit d: Halten oder Parken in Kuppe, unübersichtlicher Kurve, bei Nebel; Verkehrshindernis nicht kennzeichnen. -/
  | abs2litD
  /-- Abs 2c Z 1: Fußgänger auf dem Schutzweg gefährdet. -/
  | abs2cZ1
  /-- Abs 2c Z 2: Radfahrer oder Rollerfahrer auf der Radfahrerüberfahrt gefährdet. -/
  | abs2cZ2
  /-- Abs 2c Z 3: Fußgänger, Radfahrer oder Rollerfahrer auf Schutzweg oder Radfahrerüberfahrt behindert. -/
  | abs2cZ3
  /-- Abs 2c Z 4: Sicherheitsabstand (zeitlich 0,2 bis unter 0,4 Sekunden). -/
  | abs2cZ4
  /-- Abs 3 lit a: sonstiger Verstoß gegen die StVO oder ihre Verordnungen. -/
  | abs3litA
  /-- Abs 3 lit b: sonstiger Verstoß gegen § 4 (nicht Abs 2 lit a). -/
  | abs3litB
  deriving DecidableEq, Repr

/-- Der Rahmen je Tatbestand, in Cent und Stunden: Abs 2: 36 bis 2 180 Euro, 24 Stunden bis sechs Wochen (1 008 Stunden); Abs 2c: 72 bis 2 180 Euro, 24 Stunden bis sechs Wochen; Abs 3: bis 726 Euro, bis zwei Wochen (336 Stunden). -/
def rahmenDerTat : Tat → Rahmen
  | .abs2litA | .abs2litC | .abs2litD => ⟨3600, 218000, 24, 1008⟩
  | .abs2cZ1 | .abs2cZ2 | .abs2cZ3 | .abs2cZ4 => ⟨7200, 218000, 24, 1008⟩
  | .abs3litA | .abs3litB => ⟨0, 72600, 0, 336⟩

/-- Alle Tatbestandsgruppen. -/
def alleTaten : List Tat :=
  [.abs2litA, .abs2litC, .abs2litD, .abs2cZ1, .abs2cZ2, .abs2cZ3, .abs2cZ4, .abs3litA, .abs3litB]

/-- Befund (Rahmen): In jedem Rahmen ist die Untergrenze höchstens die Obergrenze, in Geld und in Ersatzfreiheitsstrafe. -/
theorem rahmen_wohlgeformt : ∀ t ∈ alleTaten, (rahmenDerTat t).geldMinCent ≤ (rahmenDerTat t).geldMaxCent ∧
    (rahmenDerTat t).ersatzMinStunden ≤ (rahmenDerTat t).ersatzMaxStunden := by
  decide

/-- Befund (Staffelung): Abs 2c hat eine höhere Untergrenze als Abs 2, und Abs 2 eine höhere als Abs 3; die Obergrenze des Abs 3 liegt unter der des Abs 2. -/
theorem abs2_strenger_als_abs3 :
    (rahmenDerTat .abs2litA).geldMinCent < (rahmenDerTat .abs2cZ1).geldMinCent ∧
    (rahmenDerTat .abs3litA).geldMinCent < (rahmenDerTat .abs2litA).geldMinCent ∧
    (rahmenDerTat .abs3litA).geldMaxCent < (rahmenDerTat .abs2litA).geldMaxCent ∧
    (rahmenDerTat .abs3litA).ersatzMaxStunden < (rahmenDerTat .abs2litA).ersatzMaxStunden := by
  decide

/-- Befund (Querverweis): Die Obergrenze des Abs 3 in Cent ist die des Geschwindigkeitsmoduls (726 Euro, dort in Euro). -/
theorem abs3_wie_geschwindigkeit :
    (rahmenDerTat .abs3litA).geldMaxCent = 100 * (Geschwindigkeit.strafrahmen .abs3litA).2 ∧
    (rahmenDerTat .abs3litA).geldMinCent = 100 * (Geschwindigkeit.strafrahmen .abs3litA).1 := by
  decide

/-! ## Von der Handlung zum Tatbestand -/

/-- Die Einordnung einer Handlung: ein Tatbestand oder `offen` (eine Wertung ist nicht entschieden). -/
inductive Zuordnung where
  | tat (t : Tat)
  | offen
  deriving DecidableEq, Repr

/-- Allgemeiner Verstoß: besonders gefährliche Verhältnisse oder besondere Rücksichtslosigkeit (Abs 2 lit c, Wertung) → lit c; sonst Abs 3 lit a. -/
def zuordnungAllgemein (besondersGefaehrlich : Wertung) : Zuordnung :=
  match besondersGefaehrlich with
  | .ja => .tat .abs2litC
  | .nein => .tat .abs3litA
  | .offen => .offen

/-- Abs 2c Z 4 und sonst: Der zeitliche Sicherheitsabstand in Millisekunden. Von 200 bis unter 400 gilt Z 4 (Lesart: vor lit c). Darunter regelt Z 4 nichts (der Wortlaut nennt nur „0,2 Sekunden oder mehr, aber weniger als 0,4 Sekunden“), darüber ebenso nicht; dann entscheidet die allgemeine Zuordnung (lit c oder Abs 3 lit a). Voraussetzung: ein Verstoß gegen § 18 Abs 1 liegt vor. -/
def zuordnungSicherheitsabstand (zeitlichMs : Nat) (besondersGefaehrlich : Wertung) : Zuordnung :=
  if 200 ≤ zeitlichMs && zeitlichMs < 400 then .tat .abs2cZ4 else zuordnungAllgemein besondersGefaehrlich

/-- Schutzweg und Radfahrerüberfahrt (Abs 2c Z 1 bis 3): Wird ein vorschriftsmäßig benützender Fußgänger (oder Radfahrer, Rollerfahrer) gefährdet, gilt Z 1 (Z 2 an der Radfahrerüberfahrt); sonst, wenn er behindert wird, Z 3; sonst, wenn eines der Merkmale fehlt, die allgemeine Zuordnung. Voraussetzung: ein Verstoß gegen § 9 Abs 2 liegt vor. Ist ein Merkmal `offen` und keines
bejaht, ist das Ergebnis `offen`. -/
def zuordnungSchutzweg (radfahrerueberfahrt : Bool) (vorschriftsmaessig gefaehrdet behindert besondersGefaehrlich : Wertung) : Zuordnung :=
  match und vorschriftsmaessig gefaehrdet with
  | .ja => .tat (if radfahrerueberfahrt then .abs2cZ2 else .abs2cZ1)
  | gz =>
    match und vorschriftsmaessig behindert with
    | .ja => .tat .abs2cZ3
    | bz => if gz = nein ∧ bz = nein then zuordnungAllgemein besondersGefaehrlich else .offen

/-- Halten oder Parken (§ 24): Abs 2 lit d erfasst das Halten oder Parken im Bereich von Fahrbahnkuppen oder unübersichtlichen Kurven **auf einem von den Lenkern herannahender Fahrzeuge zu benützenden Fahrstreifen** (`kuppeOderKurve`, Wertung, nur für § 24 Abs 1 lit b: beide Merkmale zusammen) und bei starkem Nebel oder sonstiger erheblicher Sichtbehinderung auf Vorrangstraßen außerhalb des Ortsgebiets (§ 24 Abs 1 lit h). Jedes andere Parkdelikt ist nicht ohne Weiteres Abs 3 lit a: Unter besonders gefährlichen Verhältnissen oder mit besonderer Rücksichtslosigkeit ist es Abs 2 lit c (`besondersGefaehrlich`, Wertung), sonst Abs 3 lit a. Ist ein nötiges Merkmal `offen`, bleibt das Ergebnis `offen`. -/
def zuordnungParken (v : HaltenParken.Verbot) (kuppeOderKurve besondersGefaehrlich : Wertung) : Zuordnung :=
  match v with
  | .abs1h => .tat .abs2litD
  | .abs1b =>
    match kuppeOderKurve with
    | .ja => .tat .abs2litD
    | .nein => zuordnungAllgemein besondersGefaehrlich
    | .offen => .offen
  | _ => zuordnungAllgemein besondersGefaehrlich

/-- Befund (Sicherheitsabstand): Grenze beidseitig: 199 ms: nicht Z 4; 200 ms: Z 4; 399 ms: Z 4; 400 ms: nicht Z 4. -/
theorem z4_grenze :
    zuordnungSicherheitsabstand 199 nein = .tat .abs3litA ∧ zuordnungSicherheitsabstand 200 nein = .tat .abs2cZ4 ∧
    zuordnungSicherheitsabstand 399 nein = .tat .abs2cZ4 ∧ zuordnungSicherheitsabstand 400 nein = .tat .abs3litA ∧
    zuordnungSicherheitsabstand 199 offen = .offen ∧ zuordnungSicherheitsabstand 200 offen = .tat .abs2cZ4 := by
  decide

/-- Befund (Zuordnung Schutzweg und Parken): Gefährdung → Z 1 oder Z 2; Behinderung → Z 3; beides fehlt → Abs 3 lit a oder (bei besonders gefährlichen Verhältnissen) lit c; offen bleibt offen. Parken: nur Kuppe, Kurve und Nebel sind Abs 2 lit d; sonst entscheidet `besondersGefaehrlich` zwischen lit c und Abs 3 lit a. -/
theorem zuordnung_beispiele :
    zuordnungSchutzweg false ja ja nein nein = .tat .abs2cZ1 ∧ zuordnungSchutzweg true ja ja nein nein = .tat .abs2cZ2 ∧
    zuordnungSchutzweg false ja nein ja nein = .tat .abs2cZ3 ∧ zuordnungSchutzweg false ja nein nein nein = .tat .abs3litA ∧
    zuordnungSchutzweg false ja offen nein nein = .offen ∧ zuordnungSchutzweg false ja nein offen nein = .offen ∧
    zuordnungSchutzweg false nein ja ja nein = .tat .abs3litA ∧
    zuordnungParken .abs1h offen offen = .tat .abs2litD ∧ zuordnungParken .abs1b ja offen = .tat .abs2litD ∧
    zuordnungParken .abs1b nein nein = .tat .abs3litA ∧ zuordnungParken .abs1b nein ja = .tat .abs2litC ∧
    zuordnungParken .abs1b offen nein = .offen ∧ zuordnungParken .abs1c offen nein = .tat .abs3litA ∧
    zuordnungParken .abs1c offen ja = .tat .abs2litC ∧ zuordnungParken .abs1c offen offen = .offen ∧
    zuordnungParken .abs3b offen nein = .tat .abs3litA := by
  decide

/-! ## Abs 6: Ausschlüsse -/

/-- Die vier Ausschlüsse des Abs 6, soweit hier geprüft (lit e ist nicht modelliert). Jedes Feld ist eine Wertung mit Voreinstellung `offen`; `Abs6.alleNein` ist der Ausgangspunkt „keiner trifft zu“. -/
structure Abs6 where
  /-- Lit a: durch die Tat ist lediglich Sachschaden entstanden. -/
  nurSachschaden : Wertung := offen
  /-- Lit a: die Bestimmungen des § 4 Abs 5 sind eingehalten worden (VwGH 91/02/0023, 92/02/0168). -/
  abs5Eingehalten : Wertung := offen
  /-- Lit a: es liegt eine Übertretung nach Abs 1, 1a oder 1b (Alkohol) vor. -/
  alkohol : Wertung := offen
  /-- Lit a, **Lesart** nach VwGH 87/18/0062 und 81/03/0294: ein Verkehrsunfall mit bloßem Sachschaden liegt vor und die verletzte Norm schützt allein vor Sachschaden. -/
  unfallUndSachschadenNorm : Wertung := offen
  /-- Lit b: die Tat wurde auf einer Straße ohne öffentlichen Verkehr begangen (§ 1 Abs 2). -/
  strasseOhneOeffentlichenVerkehr : Wertung := offen
  /-- Lit c: die Tat verwirklicht eine in die Zuständigkeit der Gerichte fallende strafbare Handlung. -/
  gerichtlichStrafbar : Wertung := offen
  /-- Lit d: es handelt sich um einen Verstoß gegen § 25 Abs 3 oder eine Verordnung nach § 25 Abs 1 oder 4. -/
  parkscheinVerstoss : Wertung := offen
  /-- Lit d: die Zuwiderhandlung ist auch abgabenrechtlich strafbar (Landesrecht, Wertung). -/
  abgabenrechtlichStrafbar : Wertung := offen
  deriving Repr

/-- Ausgangspunkt: keiner der Ausschlüsse trifft zu. -/
def Abs6.alleNein : Abs6 :=
  { nurSachschaden := nein, abs5Eingehalten := nein, alkohol := nein, unfallUndSachschadenNorm := nein,
    strasseOhneOeffentlichenVerkehr := nein, gerichtlichStrafbar := nein, parkscheinVerstoss := nein,
    abgabenrechtlichStrafbar := nein }

/-- Lit a (Wertung): alle Voraussetzungen zusammen (bloßer Sachschaden, kein Alkohol, § 4 Abs 5 eingehalten, Lesart nach der Rechtsprechung). Fehlt eine sicher (`nein`), ist das Ergebnis `nein`; ist eine `offen` und keine `nein`, ist es `offen`. -/
def Abs6.litA (a : Abs6) : Wertung :=
  und a.nurSachschaden (und (nicht a.alkohol) (und a.abs5Eingehalten a.unfallUndSachschadenNorm))

/-- Lit d (Wertung): Verstoß gegen § 25 Abs 3 oder eine Verordnung nach § 25 Abs 1 oder 4 und zugleich abgabenrechtlich strafbar. Ohne solchen Verstoß: `nein`. -/
def Abs6.litD (a : Abs6) : Wertung :=
  und a.parkscheinVerstoss a.abgabenrechtlichStrafbar

/-- Welcher Buchstabe des Abs 6 greift? -/
inductive Grund where
  | litA | litB | litC | litD
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Ausschlüsse. -/
inductive Ausschluss where
  /-- Ein Buchstabe greift (`ja`): keine Verwaltungsübertretung. -/
  | greift (g : Grund)
  /-- Keiner greift: alle vier sind `nein`. -/
  | keiner
  /-- Keiner ist `ja`, mindestens einer `offen`. -/
  | offen
  deriving DecidableEq, Repr

/-- Die vier Wertungen zusammen: der erste Buchstabe mit `ja` gewinnt; ohne `ja` bleibt `offen`, wenn einer `offen` ist; sonst `keiner`. -/
def ausschlussAus (a b c d : Wertung) : Ausschluss :=
  if a = ja then .greift .litA
  else if b = ja then .greift .litB
  else if c = ja then .greift .litC
  else if d = ja then .greift .litD
  else if a = offen ∨ b = offen ∨ c = offen ∨ d = offen then .offen
  else .keiner

/-- Die Ausschlüsse eines Falls. -/
def Abs6.ausschluss (a : Abs6) : Ausschluss :=
  ausschlussAus a.litA a.strasseOhneOeffentlichenVerkehr a.gerichtlichStrafbar a.litD

/-- Befund (Ausschluss): Es gibt genau dann keinen Ausschluss (`keiner`), wenn alle vier Buchstaben `nein` sind. -/
theorem ausschluss_keiner_iff (a b c d : Wertung) :
    ausschlussAus a b c d = .keiner ↔ (a = nein ∧ b = nein ∧ c = nein ∧ d = nein) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [ausschlussAus]

/-- Befund (Ausschluss): Ein `ja` greift immer, auch wenn ein anderer Buchstabe `offen` ist. -/
theorem ausschluss_ja_gewinnt (a b c d : Wertung) (h : a = ja ∨ b = ja ∨ c = ja ∨ d = ja) :
    ∃ g, ausschlussAus a b c d = .greift g := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [ausschlussAus]

/-- Befund (Ausschluss): Ein `offen` ohne `ja` ergibt `offen`: nie `keiner` (kein Rahmen) und nie einen greifenden Ausschluss. -/
theorem ausschluss_offen (a b c d : Wertung) (hno : a ≠ ja ∧ b ≠ ja ∧ c ≠ ja ∧ d ≠ ja) (h : a = offen ∨ b = offen ∨ c = offen ∨ d = offen) :
    ausschlussAus a b c d = .offen := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [ausschlussAus]

/-! ## Das Ergebnis: Strafrahmen? -/

/-- Ergebnis der Frage „Wie hoch ist der Strafrahmen?“. `keineVerwaltungsuebertretung` heißt nur: Abs 6 greift, es liegt keine Verwaltungsübertretung nach der StVO vor; eine gerichtliche Strafe, eine Abgabenstrafe oder Schadenersatz sind damit nicht ausgeschlossen. `offen`: nicht entschieden (nicht „straflos“). -/
inductive StrafErgebnis where
  | rahmen (r : Rahmen)
  | keineVerwaltungsuebertretung (g : Grund)
  | offen
  deriving DecidableEq, Repr

/-- Der Strafrahmen: zuerst Abs 6 (greift ein Buchstabe, gibt es keine Verwaltungsübertretung, auch bei offener Zuordnung); dann die Zuordnung; ein Rahmen nur, wenn die Zuordnung steht und alle Ausschlüsse `nein` sind. Voraussetzung: ein Verstoß gegen die Vorschrift liegt vor (siehe Annahmen). -/
def strafrahmen (z : Zuordnung) (a : Abs6) : StrafErgebnis :=
  match a.ausschluss with
  | .greift g => .keineVerwaltungsuebertretung g
  | .offen => .offen
  | .keiner =>
    match z with
    | .tat t => .rahmen (rahmenDerTat t)
    | .offen => .offen

/-- Hauptsatz: Ein Rahmen entsteht genau dann, wenn der Tatbestand zugeordnet ist und alle vier Ausschlüsse `nein` sind. Beispiel: `strafrahmen_beispiele`. -/
theorem rahmen_genau_wenn (z : Zuordnung) (a : Abs6) (r : Rahmen) :
    strafrahmen z a = .rahmen r ↔ (∃ t, z = .tat t ∧ r = rahmenDerTat t) ∧ a.ausschluss = .keiner := by
  unfold strafrahmen
  cases h : a.ausschluss <;> cases z <;> simp [eq_comm]

/-- Befund: Ein greifender Ausschluss geht der Zuordnung vor, auch bei offener Zuordnung. -/
theorem ausschluss_geht_vor (z : Zuordnung) (a : Abs6) (g : Grund) (h : a.ausschluss = .greift g) :
    strafrahmen z a = .keineVerwaltungsuebertretung g := by
  simp [strafrahmen, h]

/-- Befund: Ein offener Ausschluss ergibt nie einen Rahmen und nie „keine Verwaltungsübertretung“. -/
theorem offener_ausschluss_bleibt_offen (z : Zuordnung) (a : Abs6) (h : a.ausschluss = .offen) :
    strafrahmen z a = .offen := by
  simp [strafrahmen, h]

/-- Befund: „Keine Verwaltungsübertretung“ ist nicht „straflos“: Das Ergebnis trägt nur den Grund; es ist nie ein Rahmen. (Die Aussage ist die Unterscheidung der Konstruktoren, ausgewiesen als Definition, kein Befund.) -/
theorem keine_vue_ist_nicht_straflos (g : Grund) : StrafErgebnis.keineVerwaltungsuebertretung g ≠ StrafErgebnis.rahmen (rahmenDerTat .abs3litA) := by
  intro h; cases h

/-- Befund (lit d): Der Ausschluss lit d kommt nur bei einem Verstoß gegen § 25 Abs 3 oder eine Verordnung nach § 25 Abs 1 oder 4 in Betracht: Steht fest, dass keiner vorliegt (`nein`), ist `litD` `nein`, was die Abgabenstrafbarkeit nicht ändert. -/
theorem lit_d_nur_parkschein (a : Abs6) (h : a.parkscheinVerstoss = nein) : a.litD = nein := by
  simp [Abs6.litD, h, und]

/-- Befund (Beträge): Die Rahmen stehen im Einzelnen fest, in Cent und Stunden. Abs 2 (lit a, c, d): 36 bis 2 180 Euro und 24 bis 1 008 Stunden (sechs Wochen); Abs 2c (Z 1 bis 4): 72 bis 2 180 Euro, 24 bis 1 008 Stunden; Abs 3 (lit a, b): bis 726 Euro und bis 336 Stunden (zwei Wochen), Untergrenzen 0. -/
theorem rahmen_werte :
    rahmenDerTat .abs2litA = ⟨3600, 218000, 24, 1008⟩ ∧ rahmenDerTat .abs2litC = ⟨3600, 218000, 24, 1008⟩ ∧
    rahmenDerTat .abs2litD = ⟨3600, 218000, 24, 1008⟩ ∧
    rahmenDerTat .abs2cZ1 = ⟨7200, 218000, 24, 1008⟩ ∧ rahmenDerTat .abs2cZ2 = ⟨7200, 218000, 24, 1008⟩ ∧
    rahmenDerTat .abs2cZ3 = ⟨7200, 218000, 24, 1008⟩ ∧ rahmenDerTat .abs2cZ4 = ⟨7200, 218000, 24, 1008⟩ ∧
    rahmenDerTat .abs3litA = ⟨0, 72600, 0, 336⟩ ∧ rahmenDerTat .abs3litB = ⟨0, 72600, 0, 336⟩ := by
  decide

/-- Befund (Beispiele): (1) Parken auf dem Gehsteig (Abs 3 lit a), kein Ausschluss: Rahmen bis 726 Euro. (2) Kurzparkzone ohne Parkschein, abgabenrechtlich strafbar: Ausschluss lit d. (3) Dasselbe mit offener Abgabenstrafbarkeit: `offen`. (4) Gefährdung auf dem Schutzweg: Rahmen ab 72 Euro. (5) Gerichtlich strafbar: lit c. (6) Zuordnung offen, aber lit c greift: keine Verwaltungsübertretung. (7) Zuordnung offen, kein Ausschluss: `offen`. (8) Sachschaden-Ausschluss lit a nur mit allen Voraussetzungen. (9) Ohne jede Angabe (alle Felder in der Voreinstellung `offen`) gibt es keinen Rahmen: `offen`. -/
theorem strafrahmen_beispiele :
    strafrahmen (.tat .abs3litA) Abs6.alleNein = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := ja } = .keineVerwaltungsuebertretung .litD ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := offen } = .offen ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with parkscheinVerstoss := ja, abgabenrechtlichStrafbar := nein } = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    strafrahmen (zuordnungSchutzweg false ja ja nein nein) Abs6.alleNein = .rahmen ⟨7200, 218000, 24, 1008⟩ ∧
    strafrahmen (.tat .abs2litC) { Abs6.alleNein with gerichtlichStrafbar := ja } = .keineVerwaltungsuebertretung .litC ∧
    strafrahmen .offen { Abs6.alleNein with gerichtlichStrafbar := ja } = .keineVerwaltungsuebertretung .litC ∧
    strafrahmen .offen Abs6.alleNein = .offen ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with nurSachschaden := ja, abs5Eingehalten := ja, unfallUndSachschadenNorm := ja } = .keineVerwaltungsuebertretung .litA ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with nurSachschaden := ja, abs5Eingehalten := nein, unfallUndSachschadenNorm := ja } = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with nurSachschaden := ja, abs5Eingehalten := ja, unfallUndSachschadenNorm := ja, alkohol := ja } = .rahmen ⟨0, 72600, 0, 336⟩ ∧
    strafrahmen (.tat .abs3litA) { Abs6.alleNein with nurSachschaden := ja, abs5Eingehalten := ja, unfallUndSachschadenNorm := offen } = .offen ∧
    strafrahmen (.tat .abs3litA) ({} : Abs6) = .offen := by
  decide

end AustrianLawLean.StVO.Strafen
