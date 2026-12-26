import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wer ist zuständig: Gemeinde, Bezirk, Polizei, Land oder Ministerium (§§ 94 bis 95 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 94 (`NOR40276977`) und § 94e (`NOR40276978`) in Kraft ab 24. April 2026, § 94a (`NOR40139295`) und § 94f (`NOR40139298`) in Kraft ab 1. September 2012,
§ 94b (`NOR40147696`) in Kraft ab 1. Jänner 2014, § 94c (`NOR40261455`) in Kraft ab 1. Juli 2024, § 94d (`NOR40276990`) in Kraft ab 1. Mai 2026, § 95 (`NOR40276994`) in Kraft ab 1. Juli 2026.

* **Gemeinde:** Auf reinen Gemeindestraßen entscheidet sie über vieles selbst, etwa Kurzparkzonen, Halteverbote, Tempolimits, Schanigärten und Baustellen.
* **Bezirksverwaltungsbehörde:** Sie ist auf den anderen Straßen zuständig, und fast überall für Strafen.
* **Landespolizeidirektion:** In Gemeinden, in denen sie Sicherheitsbehörde ist, straft sie statt des Bezirks und erteilt etwa Lenkverbote.
* **Land:** Es ist für die Verkehrspolizei auf der Autobahn zuständig und für alles, was sonst niemandem zugewiesen ist.
* **Ministerium:** Es erlässt Verordnungen für Autobahnen und legt Vorrangstraßen auf Bundesstraßen fest.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 94 bis 95 StVO; die meistzitierten und die neuesten Rechtssätze gelesen.

* **VwGH Ra 2025/02/0079** (`ECLI:AT:VWGH:2025:RA2025020079.L01`): Die Landesregierung ist nach ihrer »Generalkompetenz« für alles zuständig, was die Aufzählungen der anderen Behörden nicht enthalten.
* **VwGH 87/18/0016** (Dokumentnummer `JWR_1987180016_19870320X01`): Ein Fahrverbot zu verordnen gehört, außer in den Fällen des § 94d Z 4 und 8, nicht zum eigenen Wirkungsbereich der Gemeinde.
* **OGH 2 Ob 53/99d** (Dokumentnummer `JJR_19990225_OGH0002_0020OB00053_99D0000_002`): Schanigarten und andere Bewilligungen nach § 82 erteilt die Gemeinde nur auf bloßen Gemeindestraßen.
* **VwGH 0949/79** (Dokumentnummer `JWR_1979000949_19791030X02`): § 94d Z 9 betrifft nur die Bewilligung nach § 82, nicht das Strafverfahren.
* **VwGH 1565/66** (Dokumentnummer `JWR_1966001565_19671023X01`): In Wien bestraft der Magistrat, nicht die Polizei, wer die Straße verkehrsfremd benützt.
* **VwGH Ra 2023/02/0200** (`ECLI:AT:VWGH:2024:RA2023020200.L03`), zur Fassung vor dem 1. Juli 2026: Die Landespolizeidirektion Wien ist »nicht für Übertretungen nach § 8 Abs. 4 StVO 1960 zuständig«.
* **VwGH 99/02/0014** (Dokumentnummer `JWR_1999020014_20020125X01`): Dass einzelne Anwälte ihre Kanzlei in der Straße haben, macht die Anhörung ihrer Kammer nicht nötig.

## Befunde

* **Tempo 30 auf der Gemeindestraße** (`stvo_gemeinde`): Das verordnet die Gemeinde. Ein Fahrverbot in derselben Straße verordnet der Bezirk.
* **Eine Straße, zwei Behörden** (`stvo_gemeinde`): Den Schanigarten an der Landesstraße bewilligt der Bezirk, um die Ecke die Gemeinde.
* **Falschparken in der Stadt mit Polizeidirektion** (`stvo_strafe`): Ob die Polizei oder der Bezirk straft, hängt von einem Landesgesetz ab.
* **Radar ohne Gemeindewache** (`stvo_uebertragung`): Seit 1. Juli 2024 darf das Land auch solchen Gemeinden die punktuelle Messung der Geschwindigkeit übertragen, sonst aber keine Verkehrspolizei.
* **Verweis ins Leere:** § 95 Abs 2 verweist auf „§ 94 Abs. 3“. § 94 hat keine Absätze.

## Auslegung

* **§ 95 Abs 1a und 1b:** Nach den Materialien (ErläutRV 411 BlgNR 28. GP) wirken sie erst, wenn ein Landesgesetz dasselbe bestimmt. Ob es eines gibt, ist Eingabe; unbekannt heißt `offen`.
* **Strafen:** § 94b nennt sie nicht eigens. Das Modell folgt VwGH 0949/79 und ordnet sie der Bezirksverwaltungsbehörde zu.
* **Anzeige eines Umzugs außerhalb reiner Gemeindestraßen:** § 94b nennt sie nicht. Für das Land spricht seine allgemeine Zuständigkeit (§ 94a Abs 1, VwGH Ra 2025/02/0079). Für den Bezirk spricht, dass er den Verkehr überwacht und regelt (§ 94b Abs 1 lit a), worauf die Anzeige zielt, und dass § 95 sie in Polizeistädten der Landespolizeidirektion gibt. In den gelesenen Rechtssätzen steht dazu nichts; das Ergebnis bleibt `offen`.
* **Abschlepptarife an anderen Straßen:** § 94b Abs 1 lit c nimmt sie aus; das Modell ordnet sie daher dem Land zu.
* **Baustellenverordnung auf der Autobahn** (§ 43 Abs 1a): vom Ministerium ausgenommen; es gilt die allgemeine Regel nach dem Gebiet.
* **Wien:** Der Magistrat ist Gemeinde und Bezirksverwaltungsbehörde zugleich; das Modell nennt, in welcher Rolle er entscheidet.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 95 Abs 1a gilt in dieser Form seit 1. Juli 2026, Abs 1b und 1c seit 1. Mai 2026.

## Nicht modelliert

* @nicht-modelliert p94/z1: Welche Verordnungen dem Ministerium vorbehalten sind, steht bei den einzelnen Bestimmungen.
* @nicht-modelliert p94c/abs1/satz3, p94c/abs2/satz1, p94c/abs2/satz3, p94c/abs3/satz2, p94c/abs3/satz5: Verfahren, Umfang und Widerruf der Übertragung; Organe außerhalb der Gemeinde.
* @nicht-modelliert p94d/z20/satz2: Anmerkung des RIS zu einer aufgehobenen Ziffer.
* @nicht-modelliert p94e: Zuordnung zu Bund oder Land im Sinn der Verfassung.
* @nicht-modelliert p94f/abs3/satz2: Verweis; siehe `StVO.Strassenaufsicht`.
* @nicht-modelliert p95/abs3: Stellungnahme der Gemeinde zu Sportveranstaltungen und Umzügen.
* Zuständigkeit bei mehreren Bundesländern: siehe `StVO.Ausnahmebewilligung`, `StVO.Sportveranstaltung`, `StVO.FahrzeugUndLadung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94 bis 95 StVO, VwGH Ra 2025/02/0079, 87/18/0016, 0949/79, 1565/66, Ra 2023/02/0200, OGH 2 Ob 53/99d | `stvo_gemeinde_auf_gemeindestrasse`, `stvo_gemeinde`, `stvo_strafe`, `stvo_behoerden`, `stvo_landesverkehrspolizei`, `stvo_uebertragung`, `stvo_kamera_erst_nach_uebertragung`, `stvo_anhoerung`

namespace AustrianLawLean.StVO.Zustaendigkeit

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wer zuständig ist -/

inductive Behoerde where
  | ministerium
  | landesregierung
  | bezirksverwaltungsbehoerde
  /-- Gemeinde im eigenen Wirkungsbereich. -/
  | gemeinde
  | landespolizeidirektion
  | offen
  deriving DecidableEq, Repr

inductive Strasse where
  | autobahn
  /-- Autostraße oder andere Bundesstraße. -/
  | bundesstrasse
  /-- Landesstraße oder eine ihr gleichzuhaltende Straße. -/
  | landesstrasse
  | gemeindestrasse
  deriving DecidableEq, Repr

/-- Gebiet, in dem die Entscheidung wirken soll. -/
inductive Gebiet where
  | eineGemeinde
  | einBezirk
  | mehrereBezirke
  deriving DecidableEq, Repr

/-- Angelegenheiten, die § 94d der Gemeinde für ihre Straßen gibt. -/
inductive Gemeindesache where
  /-- Z 1: Tempolimit für die ganze Gemeinde oder Teile (§ 20 Abs 2a). -/
  | tempoOrtsgebiet
  /-- Z 1a: Ausnahme nach § 24 Abs 8. -/
  | ausnahmeHalteverbot
  /-- Z 1b: Kurzparkzone. -/
  | kurzparkzone
  /-- Z 1c: Verordnung nach § 25 Abs 5. -/
  | kurzparkzoneAusnahmen
  /-- Z 2. -/
  | wirtschaftsfuhren
  /-- Z 3: Duldung von Verkehrszeichen am Haus. -/
  | duldungVerkehrszeichen
  /-- Z 3a: störende Schilder, Lichter und Ähnliches (§ 35). -/
  | stoerendeGegenstaende
  /-- Z 4 lit a. -/
  | halteOderParkverbot
  /-- Z 4 lit b. -/
  | hupverbot
  /-- Z 4 lit c. -/
  | rollschuhverbotRadweg
  /-- Z 4 lit d. -/
  | tempolimit
  /-- Z 4a: Parken für Bewohner (§ 43 Abs 2a). -/
  | bewohnerparken
  /-- Z 5. -/
  | gefahrenhinweis
  /-- Z 6: Ausnahme (§ 45) von einem Verbot, das die Gemeinde erlassen hat. -/
  | ausnahmeVonGemeindeverbot
  /-- Z 7. -/
  | ladetaetigkeit
  /-- Z 8. -/
  | fussgaengerzone
  /-- Z 8a. -/
  | wohnstrasse
  /-- Z 8b. -/
  | fahrradstrasse
  /-- Z 8c. -/
  | begegnungszone
  /-- Z 8d. -/
  | schulstrasse
  /-- Z 9: Bewilligung nach § 82, etwa Schanigarten. -/
  | verkehrsfremdeBenuetzung
  /-- Z 10. -/
  | werbung
  /-- Z 11. -/
  | bettelmusik
  /-- Z 12. -/
  | umzugsanzeige
  /-- Z 13. -/
  | wintersport
  /-- Z 14. -/
  | spielstrasse
  /-- Z 15. -/
  | abschleppen
  /-- Z 15a. -/
  | abschlepptarif
  /-- Z 16. -/
  | baustelle
  /-- Z 17. -/
  | verschmutzung
  /-- Z 18. -/
  | anrainerpflichten
  /-- Z 19. -/
  | taxistandplatz
  /-- Z 20. -/
  | schulweg
  deriving DecidableEq, Repr

/-- Wofür gestraft oder überwacht wird. -/
inductive Verstoss where
  /-- §§ 82 bis 88a. -/
  | verkehrsfremd
  /-- § 8 Abs 4, § 9 Abs 7, §§ 23 bis 25, § 26a Abs 3 und Kurzparkzonen-Überwachungsverordnung. -/
  | halteUndParken
  /-- Durch die Zufahrtskontrolle nach § 98h festgestellt. -/
  | zufahrtskontrolle
  | anderer
  deriving DecidableEq, Repr

inductive Sache where
  | gemeindesache (g : Gemeindesache)
  /-- Fahrverbot, Einbahn und andere Verordnungen nach § 43, die § 94d nicht nennt. -/
  | andereVerkehrsverordnung
  /-- Baustellenverordnung nach § 43 Abs 1a. -/
  | baustellenverordnung
  /-- Erklärung zur Autostraße oder Vorrangstraße. -/
  | autostrasseOderVorrangstrasse
  /-- Überwachung und Regelung des Verkehrs. -/
  | verkehrspolizei (v : Verstoss)
  | strafe (v : Verstoss)
  | verkehrsunterricht
  /-- §§ 5, 5a, 5b. -/
  | alkoholUndDrogen
  | lenkverbot
  | sportveranstaltung
  /-- Verzeichnis nach § 96 Abs 7. -/
  | strafverzeichnis
  /-- Maßnahmen bei Unfallhäufung nach § 96 Abs 1. -/
  | unfallverhuetung
  /-- Radfahrausweis (§ 65 Abs 2). -/
  | radfahrausweis
  deriving DecidableEq, Repr

/-- Ist das eine Verordnung für die Straße, die auf der Autobahn das Ministerium erlässt? -/
def Sache.istVerordnung : Sache → Bool
  | .gemeindesache g => match g with
    | .tempoOrtsgebiet | .kurzparkzone | .kurzparkzoneAusnahmen | .halteOderParkverbot | .hupverbot | .rollschuhverbotRadweg | .tempolimit | .bewohnerparken | .fussgaengerzone | .wohnstrasse | .fahrradstrasse | .begegnungszone | .schulstrasse
    | .wintersport | .spielstrasse | .abschlepptarif => true
    | _ => false
  | .andereVerkehrsverordnung | .autostrasseOderVorrangstrasse => true
  | _ => false

structure Fall where
  sache : Sache
  strasse : Strasse
  gebiet : Gebiet
  /-- Die Landespolizeidirektion ist in dieser Gemeinde Sicherheitsbehörde erster Instanz. -/
  polizeistadt : Bool
  /-- Ein Landesgesetz überträgt die Aufgabe, wie § 95 Abs 1a oder 1b es vorsieht, zurück auf den Bezirk. -/
  landesgesetz : Wertung
  deriving DecidableEq, Repr

/-- § 94a Abs 1 Satz 1, § 94b Abs 1: Bezirk, wenn die Entscheidung nur in einem Bezirk wirkt, sonst Land.
    * @key p94a/abs1/satz1
    * @key p94b/abs1/satz1 -/
def nachGebiet : Gebiet → Behoerde
  | .mehrereBezirke => .landesregierung
  | _ => .bezirksverwaltungsbehoerde

/-- § 95 Abs 1 lit a und b, Abs 1a, 1b: Wer überwacht oder straft in der Polizeistadt?
    * @key p95/abs1/litb
    * @key p95/abs1a
    * @key p95/abs1b/satz1
    * @key p95/abs1b/z1
    * @key p95/abs1b/z2
    * @key p95/abs1b/z3
    * @key p95/abs1b/s1 -/
def inPolizeistadt (v : Verstoss) (strafe : Bool) (landesgesetz : Wertung) : Behoerde :=
  match v with
  | .verkehrsfremd => if strafe then .bezirksverwaltungsbehoerde else .landespolizeidirektion
  | .halteUndParken | .zufahrtskontrolle => match landesgesetz with
    | .ja => .bezirksverwaltungsbehoerde
    | .nein => .landespolizeidirektion
    | .offen => .offen
  | .anderer => .landespolizeidirektion

/-- §§ 94 bis 95: Welche Behörde ist zuständig? Eine Übertragung auf die Gemeinde nach § 94c ist nicht berücksichtigt (siehe `uebertragbar`).
    * @key p94/t1/satz1
    * @key p94/z2
    * @key p94/z3
    * @key p94a/abs1/satz2
    * @key p94b/abs1/lita
    * @key p94b/abs1/litb
    * @key p94b/abs1/litc
    * @key p94b/abs1/litd
    * @key p94b/abs1/lite
    * @key p94b/abs1/litf
    * @key p94b/abs1/litg
    * @key p94b/abs1/lith
    * @key p94b/abs2/satz1
    * @key p94b/abs2/litb
    * @key p94d/t1/satz1
    * @key p94d/z1
    * @key p94d/z1a
    * @key p94d/z1b
    * @key p94d/z1c
    * @key p94d/z2
    * @key p94d/z3
    * @key p94d/z3a
    * @key p94d/z4/satz1
    * @key p94d/z4/lita
    * @key p94d/z4/litb
    * @key p94d/z4/litc
    * @key p94d/z4/litd
    * @key p94d/z4/s1
    * @key p94d/z4a
    * @key p94d/z5
    * @key p94d/z6
    * @key p94d/z7
    * @key p94d/z8
    * @key p94d/z8a
    * @key p94d/z8b
    * @key p94d/z8c
    * @key p94d/z8d
    * @key p94d/z9
    * @key p94d/z10
    * @key p94d/z11
    * @key p94d/z12
    * @key p94d/z13
    * @key p94d/z14
    * @key p94d/z15
    * @key p94d/z15a
    * @key p94d/z16
    * @key p94d/z17
    * @key p94d/z18
    * @key p94d/z19
    * @key p94d/z20/satz1
    * @key p95/abs1/satz1
    * @key p95/abs1/lita
    * @key p95/abs1/litc
    * @key p95/abs1/litd
    * @key p95/abs1/lite
    * @key p95/abs1/litf
    * @key p95/abs1/litg
    * @key p95/abs1/lith -/
def Fall.zustaendig (f : Fall) : Behoerde :=
  if f.strasse == .autobahn && f.sache.istVerordnung then .ministerium else
  match f.sache with
  | .autostrasseOderVorrangstrasse => if f.strasse == .bundesstrasse then .ministerium else nachGebiet f.gebiet
  | .andereVerkehrsverordnung | .baustellenverordnung | .unfallverhuetung => nachGebiet f.gebiet
  | .radfahrausweis => .bezirksverwaltungsbehoerde
  | .verkehrspolizei v =>
    if f.strasse == .autobahn then .landesregierung else if f.polizeistadt then inPolizeistadt v false f.landesgesetz else nachGebiet f.gebiet
  | .strafe v => if f.polizeistadt then inPolizeistadt v true f.landesgesetz else .bezirksverwaltungsbehoerde
  | .verkehrsunterricht | .strafverzeichnis => if f.polizeistadt then .landespolizeidirektion else .bezirksverwaltungsbehoerde
  | .alkoholUndDrogen | .lenkverbot | .sportveranstaltung => if f.polizeistadt then .landespolizeidirektion else nachGebiet f.gebiet
  | .gemeindesache g =>
    if g == .umzugsanzeige && f.polizeistadt then .landespolizeidirektion
    else if f.strasse == .gemeindestrasse && f.gebiet == .eineGemeinde then .gemeinde
    else match g with
      | .umzugsanzeige => if f.gebiet == .mehrereBezirke then .landesregierung else .offen
      | .abschlepptarif => .landesregierung
      | .schulweg => if f.polizeistadt then .landespolizeidirektion else nachGebiet f.gebiet
      | _ => nachGebiet f.gebiet

/-- Auf reinen Gemeindestraßen und ohne Polizeidirektion entscheidet in allen Sachen des § 94d die Gemeinde. -/
theorem stvo_gemeinde_auf_gemeindestrasse (g : Gemeindesache) (l : Wertung) : (⟨.gemeindesache g, .gemeindestrasse, .eineGemeinde, false, l⟩ : Fall).zustaendig = .gemeinde := by
  cases g <;> rfl

/-- Befund: Tempolimit, Halteverbot und Schanigarten auf der Gemeindestraße sind Sache der Gemeinde, das Fahrverbot nicht. An der Landesstraße entscheidet der Bezirk. -/
theorem stvo_gemeinde :
    let f : Gemeindesache → Strasse → Fall := fun g s => ⟨.gemeindesache g, s, .eineGemeinde, false, nein⟩
    (f .tempolimit .gemeindestrasse).zustaendig = .gemeinde ∧ (f .tempolimit .landesstrasse).zustaendig = .bezirksverwaltungsbehoerde ∧ (f .tempolimit .autobahn).zustaendig = .ministerium ∧ (f .verkehrsfremdeBenuetzung .landesstrasse).zustaendig = .bezirksverwaltungsbehoerde ∧
    (f .verkehrsfremdeBenuetzung .autobahn).zustaendig = .bezirksverwaltungsbehoerde ∧ (f .umzugsanzeige .landesstrasse).zustaendig = .offen ∧ (f .abschlepptarif .landesstrasse).zustaendig = .landesregierung ∧ (f .schulweg .landesstrasse).zustaendig = .bezirksverwaltungsbehoerde ∧
    ({ f .umzugsanzeige .gemeindestrasse with polizeistadt := true } : Fall).zustaendig = .landespolizeidirektion ∧ ({ f .schulweg .gemeindestrasse with polizeistadt := true } : Fall).zustaendig = .gemeinde ∧ ({ f .schulweg .landesstrasse with polizeistadt := true } : Fall).zustaendig = .landespolizeidirektion ∧
    ({ f .tempolimit .gemeindestrasse with polizeistadt := true } : Fall).zustaendig = .gemeinde ∧ ({ f .tempolimit .gemeindestrasse with gebiet := .einBezirk } : Fall).zustaendig = .bezirksverwaltungsbehoerde ∧ ({ f .umzugsanzeige .landesstrasse with gebiet := .mehrereBezirke } : Fall).zustaendig = .landesregierung ∧
    (⟨.andereVerkehrsverordnung, .gemeindestrasse, .eineGemeinde, false, nein⟩ : Fall).zustaendig = .bezirksverwaltungsbehoerde := by
  decide

/-- Befund: In der Polizeistadt straft die Polizei, beim Falschparken nur, wenn kein Landesgesetz das dem Bezirk gibt. Schanigärten ohne Bewilligung straft immer der Bezirk. -/
theorem stvo_strafe :
    let f : Verstoss → Bool → Wertung → Fall := fun v p l => ⟨.strafe v, .gemeindestrasse, .eineGemeinde, p, l⟩
    (f .anderer false nein).zustaendig = .bezirksverwaltungsbehoerde ∧ (f .anderer true ja).zustaendig = .landespolizeidirektion ∧ (f .verkehrsfremd true nein).zustaendig = .bezirksverwaltungsbehoerde ∧ (f .halteUndParken true ja).zustaendig = .bezirksverwaltungsbehoerde ∧
    (f .halteUndParken true nein).zustaendig = .landespolizeidirektion ∧ (f .halteUndParken true offen).zustaendig = .offen ∧ (f .zufahrtskontrolle true ja).zustaendig = .bezirksverwaltungsbehoerde ∧
    (⟨.verkehrspolizei .verkehrsfremd, .landesstrasse, .eineGemeinde, true, nein⟩ : Fall).zustaendig = .landespolizeidirektion ∧ (⟨.verkehrspolizei .anderer, .autobahn, .eineGemeinde, true, nein⟩ : Fall).zustaendig = .landesregierung ∧
    (⟨.verkehrspolizei .anderer, .landesstrasse, .einBezirk, false, nein⟩ : Fall).zustaendig = .bezirksverwaltungsbehoerde ∧ (⟨.strafe .anderer, .autobahn, .einBezirk, false, nein⟩ : Fall).zustaendig = .bezirksverwaltungsbehoerde := by
  decide

/-- Befund: Vorrangstraßen auf Bundesstraßen legt das Ministerium fest. Das Lenkverbot für Radfahrer spricht der Bezirk aus, in der Polizeistadt die Polizei. Den Radfahrausweis gibt es immer beim Bezirk. -/
theorem stvo_behoerden :
    let f : Sache → Strasse → Gebiet → Bool → Behoerde := fun s t g p => (⟨s, t, g, p, nein⟩ : Fall).zustaendig
    f .autostrasseOderVorrangstrasse .bundesstrasse .einBezirk false = .ministerium ∧ f .autostrasseOderVorrangstrasse .landesstrasse .einBezirk false = .bezirksverwaltungsbehoerde ∧ f .autostrasseOderVorrangstrasse .landesstrasse .mehrereBezirke false = .landesregierung ∧
    f .baustellenverordnung .autobahn .einBezirk false = .bezirksverwaltungsbehoerde ∧ f .andereVerkehrsverordnung .autobahn .einBezirk false = .ministerium ∧ f .lenkverbot .landesstrasse .einBezirk false = .bezirksverwaltungsbehoerde ∧ f .lenkverbot .landesstrasse .einBezirk true = .landespolizeidirektion ∧
    f .radfahrausweis .landesstrasse .einBezirk true = .bezirksverwaltungsbehoerde ∧ f .verkehrsunterricht .landesstrasse .einBezirk true = .landespolizeidirektion ∧ f .verkehrsunterricht .landesstrasse .einBezirk false = .bezirksverwaltungsbehoerde ∧
    f .unfallverhuetung .landesstrasse .einBezirk true = .bezirksverwaltungsbehoerde ∧ f .sportveranstaltung .landesstrasse .mehrereBezirke false = .landesregierung := by
  decide

/-! ## Polizei des Landes (§ 94a Abs 2 bis 4) -/

/-- Wo oder wozu das Land Beamte der Landespolizeidirektion für den Verkehr einsetzen will. -/
inductive Einsatz where
  | autobahn
  | verkehrsreicheStrasse
  | verkehrVerlangtEs
  | vorhersehbaresEreignis
  /-- Gegen schwere Übertretungen oder über den Bezirk hinaus. -/
  | schwereUebertretungen
  deriving DecidableEq, Repr

/-- § 94a Abs 2 bis 4: Darf das Land sie dort einsetzen? Auf der Autobahn immer, sonst nicht in einer Polizeistadt.
    * @key p94a/abs2/satz1
    * @key p94a/abs2/lita
    * @key p94a/abs2/litb
    * @key p94a/abs2/litc
    * @key p94a/abs2/litd
    * @key p94a/abs2/lite
    * @key p94a/abs3
    * @key p94a/abs4 -/
def landDarfEinsetzen (e : Einsatz) (polizeistadt : Bool) : Bool := e == .autobahn || !polizeistadt

theorem stvo_landesverkehrspolizei :
    landDarfEinsetzen .autobahn true = true ∧ landDarfEinsetzen .verkehrsreicheStrasse true = false ∧ landDarfEinsetzen .verkehrsreicheStrasse false = true ∧ landDarfEinsetzen .schwereUebertretungen true = false := by decide

/-! ## Übertragung auf die Gemeinde (§ 94c) -/

/-- Was das Land der Gemeinde übertragen will. -/
inductive Uebertragung where
  /-- Strafverfahren; ob es nur um Organmandate (§ 50 VStG) geht. -/
  | strafverfahren (nurOrganmandat : Bool)
  | verkehrsunterricht
  /-- Punktuelle Messung der Geschwindigkeit (§ 98b). -/
  | radarmessung
  | andereVerkehrspolizei
  /-- Andere Aufgaben des Bezirks nach § 94b. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 94c, § 95 Abs 2: Darf das Land diese Aufgabe des Bezirks durch Verordnung der Gemeinde übertragen? Dann entscheidet die Gemeinde statt des Bezirks.
    `zweckmaessig`: Es ist zweckmäßiger, rascher und einfacher. `sicherheitUndMittel`: Die Verkehrssicherheit erfordert die Messung, und die Gemeinde kann sie mit ihren Mitteln besorgen.
    * @key p94c/abs1/satz1
    * @key p94c/abs1/satz2
    * @key p94c/abs2/satz2
    * @key p94c/abs3/satz1
    * @key p94c/abs3/satz3
    * @key p94c/abs3/satz4
    * @key p95/abs2 -/
def uebertragbar (u : Uebertragung) (nurDieseGemeinde polizeistadt gemeindewache : Bool) (zweckmaessig sicherheitUndMittel : Wertung) : Wertung :=
  und (und (ofBool nurDieseGemeinde) zweckmaessig)
    (match u with
    | .strafverfahren nurOrganmandat => ofBool nurOrganmandat
    | .verkehrsunterricht => nein
    | .radarmessung => if polizeistadt then nein else if gemeindewache then ja else sicherheitUndMittel
    | .andereVerkehrspolizei => ofBool (!polizeistadt && gemeindewache)
    | .sonstige => ja)

/-- Befund: Ohne Gemeindewache kann die Gemeinde nur das Radar übertragen bekommen. Strafverfahren bleiben immer beim Bezirk, Organmandate nicht. -/
theorem stvo_uebertragung :
    uebertragbar .radarmessung true false false ja ja = ja ∧ uebertragbar .radarmessung true false false ja nein = nein ∧ uebertragbar .radarmessung true false true ja nein = ja ∧ uebertragbar .radarmessung true true true ja ja = nein ∧
    uebertragbar .andereVerkehrspolizei true false false ja ja = nein ∧ uebertragbar .andereVerkehrspolizei true false true ja nein = ja ∧ uebertragbar .andereVerkehrspolizei true true true ja ja = nein ∧ uebertragbar (.strafverfahren false) true false true ja ja = nein ∧
    uebertragbar (.strafverfahren true) true false false ja nein = ja ∧ uebertragbar .verkehrsunterricht true false true ja ja = nein ∧ uebertragbar .sonstige true false false ja nein = ja ∧ uebertragbar .sonstige false false false ja nein = nein ∧ uebertragbar .sonstige true false false nein nein = nein := by
  decide

/-- § 95 Abs 1c: Darf in dieser Gemeinde eine Zufahrtskontrolle mit Kameras betrieben werden, soweit es auf die Zuständigkeit ankommt? In der Polizeistadt erst, wenn das Landesgesetz sie dem Bezirk übertragen hat.
    * @key p95/abs1c -/
def zufahrtskontrolleMoeglich (polizeistadt : Bool) (landesgesetz : Wertung) : Wertung := oder (ofBool (!polizeistadt)) landesgesetz

theorem stvo_kamera_erst_nach_uebertragung : zufahrtskontrolleMoeglich true nein = nein ∧ zufahrtskontrolleMoeglich true ja = ja ∧ zufahrtskontrolleMoeglich true offen = offen ∧ zufahrtskontrolleMoeglich false nein = ja := by decide

/-! ## Anhörung (§ 94f) -/

/-- Was erlassen werden soll. -/
inductive Akt where
  /-- Verordnung; ob es eine Baustellenverordnung (§ 43 Abs 1a) für eine Autobahn ist. -/
  | verordnung (baustelleAutobahn : Bool)
  /-- Bescheid, ausgenommen Strafen und Verkehrsunterricht. -/
  | bescheid
  | strafeOderVerkehrsunterricht
  deriving DecidableEq, Repr

/-- Wer vorher anzuhören ist. -/
structure Anhoerung where
  gemeinde : Wertung
  polizeidirektion : Wertung
  /-- Gesetzliche Interessenvertretung der Berufsgruppe. -/
  interessenvertretung : Wertung
  deriving DecidableEq, Repr

/-- § 94f: Wen muss die Behörde vorher anhören? `gemeindeBetroffen`: Der Akt betrifft eine Gemeinde (beim Bescheid: das Gebiet nur einer). `polizeistadtBetroffen`: Er erstreckt sich auf eine Polizeistadt. `berufsgruppe`: Interessen von Mitgliedern einer Berufsgruppe sind berührt.
    Ist die Gemeinde selbst Straßenerhalter, entfällt ihre Anhörung; dann ist sie als Straßenerhalter beteiligt (§ 98 Abs 1).
    Vor Strafen und vor der Anordnung von Verkehrsunterricht ist niemand anzuhören. Eine Gemeinde entscheidet darüber nie (§ 94c Abs 2 Satz 2); `gemeindeEntscheidet` ist dort ohne Bedeutung.
    * @key p94f/abs1/satz1
    * @key p94f/abs1/lita/satz1
    * @key p94f/abs1/lita/z1
    * @key p94f/abs1/lita/z2
    * @key p94f/abs1/lita/z3
    * @key p94f/abs1/litb/satz1
    * @key p94f/abs1/litb/z1
    * @key p94f/abs1/litb/z2
    * @key p94f/abs2/satz1
    * @key p94f/abs2/satz2
    * @key p94f/abs2/satz3
    * @key p94f/abs3/satz1 -/
def anzuhoeren (gemeindeEntscheidet : Bool) (a : Akt) (gefahrImVerzug : Wertung) (gemeindeBetroffen gemeindeIstErhalter polizeistadtBetroffen : Bool) (berufsgruppe : Wertung) : Anhoerung :=
  let noetig := nicht gefahrImVerzug
  let gem := und noetig (ofBool (!gemeindeEntscheidet && gemeindeBetroffen && !gemeindeIstErhalter))
  let pol := und noetig (ofBool polizeistadtBetroffen)
  match a with
  | .verordnung true => ⟨nein, nein, nein⟩
  | .verordnung false => ⟨gem, pol, und noetig berufsgruppe⟩
  | .bescheid => ⟨gem, pol, nein⟩
  | .strafeOderVerkehrsunterricht => ⟨nein, nein, nein⟩

/-- Befund: Vor einem Halteverbot muss der Bezirk die Gemeinde anhören, außer sie erhält die Straße selbst. Vor einer Strafe ist niemand anzuhören. -/
theorem stvo_anhoerung :
    anzuhoeren false (.verordnung false) nein true false false ja = ⟨ja, nein, ja⟩ ∧ anzuhoeren false (.verordnung false) nein true true true nein = ⟨nein, ja, nein⟩ ∧ anzuhoeren false (.verordnung false) ja true false true ja = ⟨nein, nein, nein⟩ ∧
    anzuhoeren false (.verordnung true) nein true false true ja = ⟨nein, nein, nein⟩ ∧ anzuhoeren true (.verordnung false) nein true false true ja = ⟨nein, ja, ja⟩ ∧ anzuhoeren false .bescheid nein true false true ja = ⟨ja, ja, nein⟩ ∧ anzuhoeren false .bescheid nein false false false ja = ⟨nein, nein, nein⟩ ∧
    anzuhoeren false .strafeOderVerkehrsunterricht nein true false true ja = ⟨nein, nein, nein⟩ := by
  decide

end AustrianLawLean.StVO.Zustaendigkeit
