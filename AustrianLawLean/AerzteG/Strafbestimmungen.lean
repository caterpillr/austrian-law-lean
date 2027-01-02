import AustrianLawLean.AerzteG.Berufsausuebung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Strafbestimmungen und unberührte Gesetze (§§ 199 und 204)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 199 (`NOR40271134`) (in Kraft seit 1. September 2025), § 204 (`NOR40279718`) (in Kraft seit 30. Juli 2026). Für Taten vorher ist hier alles offen (§ 1 Abs 2 VStG stellt auf die
Zeit der Tat ab, die ältere Fassung ist nicht gelesen).

Zitate:
* **§ 199 Abs 1:** „Wer eine in den §§ 2 Abs. 2 und 3 umschriebene Tätigkeit ausübt, ohne hiezu nach diesem Bundesgesetz oder
  nach anderen gesetzlichen Vorschriften berechtigt zu sein, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu
  3 630 Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 199 Abs 2:** „Sofern aus der Tat (Abs. 1) eine schwer wiegende Gefahr für Leib, Leben oder Gesundheit einer Person
  entstanden ist oder der Täter bereits zweimal wegen unbefugter ärztlicher Tätigkeit bestraft worden ist, ist der Täter mit
  Geldstrafe bis zu 21 800 Euro zu bestrafen.“
* **§ 199 Abs 3** (Auszug): „… begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 2 180 Euro zu bestrafen. Der Versuch ist
  strafbar.“
* **§ 22 Abs 1 VStG** (sinngemäß; Wortlaut in `KtnCPG/Strafen`): Bestimmt die Verwaltungsvorschrift nichts anderes, ist eine Tat
  nicht als Verwaltungsübertretung strafbar, wenn sie einen gerichtlichen Tatbestand erfüllt.

## Rechtsprechung

RIS am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §199"` und `"ÄrzteG 1998 §199"`), Justiz kein Treffer, VfGH ein Rechtssatz, VwGH
acht Rechtssätze, gelesen (nur Rechtssatz). Wortlaut der Rechtssätze zu § 2 steht in `AerzteG/Berufsausuebung`.

* **VwGH Ro 2017/11/0018** (`ECLI:AT:VWGH:2018:RO2017110018.J02`): Die Zugehörigkeit zum ärztlichen Vorbehalt richtet sich nach
  objektiven Kriterien: Mindestmaß an Rationalität und typischerweise durch ein Medizinstudium vermitteltes Wissen. Die
  ältere strafgerichtliche Rechtsprechung, die das für § 184 StGB anders sah, ist nach dem VwGH mit dem Wortlaut unvereinbar.
  (`abs1u2`, Eingang `aerztlich`, mit `Berufsausuebung.aerztlicheTaetigkeit` zu bestimmen.)
* **VwGH 2002/11/0075** (`ECLI:AT:VWGH:2004:2002110075.X01`): Wer als eingeteilter Notarzt bei Verdacht auf Herzinfarkt nicht
  kommt, handelt § 48 zuwider (§ 199 Abs 3).
* **VwGH 2012/11/0095** (`ECLI:AT:VWGH:2013:2012110095.X02`): Die Bezeichnung als zertifizierter Aurachirurgie-Trainer täuscht keine
  ärztliche Berufsberechtigung vor (§ 43 Abs 3 in Verbindung mit § 199 Abs 3).
* **VwGH Ra 2022/11/0150** (`ECLI:AT:VWGH:2022:RA2022110150.L01`) betrifft die vorläufige Untersagung (§ 62), nicht die Strafe.
* **VfGH B1778/07, B446/09** (2009-12-17, `ECLI:AT:VFGH:2009:B1778.2007`): Keine Bedenken gegen das Werbeverbot des § 53; wer
  deshalb schon verwaltungsbehördlich bestraft wurde, darf wegen desselben Verhaltens nicht auch disziplinär wegen der
  Standesehre bestraft werden (Art 4 7. ZPEMRK).

Zum Ärztegesetz 1984 (`ris.py judikatur "ÄrzteG 1984 §108"`, `"ÄrzteG §108"`; Justiz kein Treffer, VwGH fünf Rechtssätze zu zwei
Geschäftszahlen, ältere Fassung):
* **VwGH 89/18/0156** (1990-09-07, `ECLI:AT:VWGH:1990:1989180156.X02` bis `.X05`): Ankündigungen und die bloße Behauptung, heilen
  zu können, beweisen keine Ausübung; die Formel von der fehlenden erforderlichen Ausbildung ist kein gesetzliches Tatbild.
* **VwGH 98/11/0144** (1998-08-25): kein Rechtssatz.

## Spannungen

### Verweise des Abs 3 ohne Gebot

**Art:** Wortlaut. **Wortlaut:** § 199 Abs 3 nennt § 12 Abs 3 (aufgehoben durch BGBl I 17/2023) und § 32 Abs 3 (im Gesetz
nicht enthalten); beide enthalten kein Gebot mehr.
**Modell:** `abs3Erfasst` antwortet nein.

### Verweise auf Regeln ohne eigenes Gebot für Einzelne

**Art:** Wortlaut. **Wortlaut:** § 12a Abs 4 richtet sich an die anerkennende Stelle, § 35 Abs 7 erklärt §§ 27 und 59 nur für
entsprechend anwendbar, § 50 Abs 3 gibt dem Arzt einen Vergütungsanspruch. Was hier „zuwiderhandelt“, ist daraus nicht
bestimmt. Das Gebot in der Nähe, § 50 Abs 2, nennt die Liste nicht.
**Modell:** `abs3Erfasst` antwortet offen. § 130 Abs 4 („§ 89 gilt.“) übernimmt dagegen die Geheimhaltungspflicht des § 89 Abs 1
für die Österreichische Ärztekammer und ist erfasst.

### Anzeigepflicht nicht genannt

**Art:** Wortlaut. **Wortlaut:** § 199 Abs 3 nennt § 54 Abs 1 (Verschwiegenheit), nicht § 54 Abs 4 (Anzeigepflicht).
**Modell:** `abs3Erfasst .p54Abs4` ist nein. Andere Folgen (Disziplinarrecht) sind nicht gerechnet.

## Annahmen

* Abs 1 und 2 sagen nichts über gerichtlich strafbare Taten. Dafür gilt § 22 Abs 1 VStG: Erfüllt die Tat etwa § 184 StGB
  (`StGB/Kurpfuscherei`), ist sie nicht nach § 199 strafbar. Ob das Doppelbestrafungsverbot darüber hinaus eine Bestrafung
  hindert, ist nicht modelliert.
* Abs 2 setzt eine Tat nach Abs 1 voraus; der höhere Rahmen gilt, wenn Gefahr oder zwei Vorstrafen vorliegen. „Bereits
  zweimal“ wird als mindestens zweimal gelesen.
* Ob getilgte Bestrafungen (§ 55 VStG) bei „bereits zweimal“ mitzählen, sagt § 199 Abs 2 nicht; die Zahl ist Eingabe.
* Versuch und Vollendung werden gleich behandelt; bloße Vorbereitung ist nicht mit Strafe bedroht.
* Ob § 199 Abs 3 durch ein Gebot gedeckt ist, sagt die Liste; ob im Einzelfall zuwidergehandelt wurde, ist Eingabe.

## Nicht modelliert

* Strafbemessung, Verjährung und Verfahren (VStG).
* Gerichtliche Straftaten selbst (§ 184 StGB, §§ 121, 95 StGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 199 ÄrzteG (unbefugte Ausübung, Strafrahmen, Liste des Abs 3, Verordnungen), VwGH Ro 2017/11/0018, 2002/11/0075, 2012/11/0095 | `aerzteg_unbefugt_3630_mit_gefahr_21800`, `aerzteg_zwei_verweise_laufen_leer`, `aerzteg_anzeigepflicht_nicht_in_der_strafliste`, `aerzteg_gerichtliche_tat_keine_verwaltungsstrafe`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Strafbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 199 in der heutigen Fassung gilt ab 1. September 2025. -/
def stichtag : Datum := ⟨2025, 9, 1⟩

/-- Höchststrafe nach § 199. -/
inductive Strafe where
  /-- Keine Verwaltungsstrafe nach dieser Bestimmung. -/
  | keine
  /-- Geldstrafe bis zu diesem Betrag in Euro. -/
  | bisEuro (euro : Nat)
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Stand der Tat: vorbereitet, versucht oder vollendet. -/
inductive Stufe where
  /-- Nur Vorbereitung. -/
  | vorbereitung
  /-- Versucht. -/
  | versuch
  /-- Vollendet. -/
  | vollendet
  deriving DecidableEq, Repr

/-- Eine Tat nach § 199 Abs 1 und 2. -/
structure UnbefugteTat where
  /-- Tag der Tat. -/
  tag : Datum
  /-- Vorbereitung, Versuch oder Vollendung. -/
  stufe : Stufe
  /-- Die Tätigkeit ist eine in § 2 Abs 2 oder 3 umschriebene ärztliche (`Berufsausuebung.aerztlicheTaetigkeit`). -/
  aerztlich : Wertung
  /-- Berechtigung nach dem Ärztegesetz. -/
  berechtigtAerzteG : Wertung
  /-- Berechtigung nach anderen gesetzlichen Vorschriften, etwa den in § 204 genannten. -/
  berechtigtAndere : Wertung
  /-- Aus der Tat ist eine schwer wiegende Gefahr für Leib, Leben oder Gesundheit entstanden. -/
  schwereGefahr : Wertung
  /-- Zahl der früheren Bestrafungen wegen unbefugter ärztlicher Tätigkeit. -/
  vorstrafen : Nat
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung (§ 22 Abs 1 VStG). -/
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- @key 10011138/p199/abs1/satz1, 10011138/p199/abs1/satz2, 10011138/p199/abs2
    § 199 Abs 1 und 2: Höchststrafe für die unbefugte ärztliche Tätigkeit: 3 630 Euro, bei schwer wiegender Gefahr oder nach
    zwei Vorstrafen 21 800 Euro; der Versuch ist strafbar. -/
def abs1u2 (t : UnbefugteTat) : Strafe :=
  if Datum.lt t.tag stichtag then .offen
  else if t.stufe == .vorbereitung then .keine
  else match t.aerztlich.und (t.berechtigtAerzteG.oder t.berechtigtAndere).nicht with
    | .nein => .keine
    | .offen => .offen
    | .ja => match t.gerichtlichStrafbar with
      | .ja => .keine
      | .offen => .offen
      | .nein =>
        if t.schwereGefahr == .ja || 2 ≤ t.vorstrafen then .bisEuro 21800
        else if t.schwereGefahr == .offen then .offen
        else .bisEuro 3630

/-! ## § 199 Abs 3: die Liste -/

/-- Die in § 199 Abs 3 genannten Stellen, dazu häufig verwechselte, die dort nicht stehen. -/
inductive Anordnung where
  /-- § 5a Abs 1b Z 1 und 2 (partieller Berufszugang: Bezeichnung, Information). -/
  | p5aAbs1b
  /-- § 7 Abs 3. -/
  | p7Abs3
  /-- § 8 Abs 2. -/
  | p8Abs2
  /-- § 12 Abs 3 (aufgehoben). -/
  | p12Abs3
  /-- § 12a Abs 4. -/
  | p12aAbs4
  /-- § 15 Abs 1 zweiter Satz. -/
  | p15Abs1Satz2
  /-- § 15 Abs 5. -/
  | p15Abs5
  /-- § 27 Abs 2 (Anmeldung vor der Tätigkeit). -/
  | p27Abs2
  /-- § 29 Abs 1 (Meldungen binnen einer Woche). -/
  | p29Abs1
  /-- § 31 Abs 3 (Beschränkung auf das Sonderfach). -/
  | p31Abs3
  /-- § 32 Abs 3 (nicht mehr im Gesetz). -/
  | p32Abs3
  /-- § 35 Abs 7. -/
  | p35Abs7
  /-- § 36 (Ärzte mit ausländischem Berufssitz). -/
  | p36
  /-- § 37 Abs 1 (vorübergehende Dienstleistung). -/
  | p37Abs1
  /-- § 37 Abs 8. -/
  | p37Abs8
  /-- § 43 Abs 2 (Berufsbezeichnungen). -/
  | p43Abs2
  /-- § 43 Abs 3 (Vortäuschen einer Berechtigung). -/
  | p43Abs3
  /-- § 43 Abs 4 (Zusätze). -/
  | p43Abs4
  /-- § 43 Abs 6 (Primar). -/
  | p43Abs6
  /-- § 45 Abs 3 (zwei Berufssitze). -/
  | p45Abs3
  /-- § 45 Abs 4 (Wanderpraxis). -/
  | p45Abs4
  /-- § 46 (Dienstort). -/
  | p46
  /-- § 47 Abs 1 (Wohnsitzarzt). -/
  | p47Abs1
  /-- § 48 (Erste Hilfe). -/
  | p48
  /-- § 49 (Behandlungspflichten). -/
  | p49
  /-- § 49a Abs 1 (Beistand für Sterbende). -/
  | p49aAbs1
  /-- § 50 Abs 1 (Rücktritt von der Behandlung). -/
  | p50Abs1
  /-- § 50 Abs 3 (Vergütungsanspruch des Arztes, kein Gebot). -/
  | p50Abs3
  /-- § 50a (Übertragung auf Laien). -/
  | p50a
  /-- § 50b. -/
  | p50b
  /-- § 51 (Dokumentation und Auskunft). -/
  | p51
  /-- § 52 Abs 2 (Ordinations- und Apparategemeinschaft). -/
  | p52Abs2
  /-- § 53 Abs 1 (Werbung). -/
  | p53Abs1
  /-- § 53 Abs 2 (Provision). -/
  | p53Abs2
  /-- § 53 Abs 3 (auch Gruppenpraxen und andere Personen). -/
  | p53Abs3
  /-- § 54 Abs 1 (Verschwiegenheit). -/
  | p54Abs1
  /-- § 55 (Zeugnisse). -/
  | p55
  /-- § 56 Abs 1 (Ordinationsstätte). -/
  | p56Abs1
  /-- § 57 Abs 1 (Arzneimittelvorrat). -/
  | p57Abs1
  /-- § 63 (Ablieferung des Ausweises). -/
  | p63
  /-- § 89 Abs 1 (Geheimhaltung der Kammerfunktionäre). -/
  | p89Abs1
  /-- § 130 Abs 4 (Geheimhaltung nach § 89 in der Österreichischen Ärztekammer). -/
  | p130Abs4
  /-- § 194 Satz 1 (Mitteilungen über Disziplinarverfahren). -/
  | p194Satz1
  /-- Nicht genannt: § 43 Abs 2a. -/
  | p43Abs2a
  /-- Nicht genannt: § 49a Abs 2. -/
  | p49aAbs2
  /-- Nicht genannt: § 50 Abs 2. -/
  | p50Abs2
  /-- Nicht genannt: § 52 Abs 1. -/
  | p52Abs1
  /-- Nicht genannt: § 52d (Berufshaftpflichtversicherung). -/
  | p52d
  /-- Nicht genannt: § 54 Abs 4 (Anzeigepflicht). -/
  | p54Abs4
  /-- Nicht genannt: § 56 Abs 4 (Bezeichnung der Ordination). -/
  | p56Abs4
  deriving DecidableEq, Repr

/-- @key 10011138/p199/abs3/satz1
    § 199 Abs 3: Bedroht die Bestimmung mit ihren Anordnungen und Verboten? Nein für nicht genannte und für leerlaufende
    Verweise, offen für Stellen ohne eigenes Gebot für Einzelne. -/
def abs3Erfasst : Anordnung → Wertung
  | .p12Abs3 | .p32Abs3 => .nein
  | .p43Abs2a | .p49aAbs2 | .p50Abs2 | .p52Abs1 | .p52d | .p54Abs4 | .p56Abs4 => .nein
  | .p12aAbs4 | .p35Abs7 | .p50Abs3 => .offen
  | .p5aAbs1b | .p7Abs3 | .p8Abs2 | .p15Abs1Satz2 | .p15Abs5 | .p27Abs2 | .p29Abs1 | .p31Abs3 | .p36 | .p37Abs1 | .p37Abs8
  | .p43Abs2 | .p43Abs3 | .p43Abs4 | .p43Abs6 | .p45Abs3 | .p45Abs4 | .p46 | .p47Abs1 | .p48 | .p49 | .p49aAbs1 | .p50Abs1
  | .p50a | .p50b | .p51 | .p52Abs2 | .p53Abs1 | .p53Abs2 | .p53Abs3 | .p54Abs1 | .p55 | .p56Abs1 | .p57Abs1 | .p63 | .p89Abs1
  | .p130Abs4 | .p194Satz1 => .ja

/-- @key 10011138/p199/abs3/satz2
    Höchststrafe nach Abs 3 (2 180 Euro), auch für den Versuch, nur ohne gerichtlich strafbare Tat. -/
def abs3 (tag : Datum) (anordnung : Anordnung) (stufe : Stufe) (zuwidergehandelt gerichtlichStrafbar : Wertung) : Strafe :=
  if Datum.lt tag stichtag then .offen
  else if stufe == .vorbereitung then .keine
  else match (abs3Erfasst anordnung).und (zuwidergehandelt.und gerichtlichStrafbar.nicht) with
    | .ja => .bisEuro 2180
    | .nein => .keine
    | .offen => .offen

/-- @key 10011138/p199/abs4/satz1, 10011138/p199/abs4/satz2
    § 199 Abs 4: Verstoß gegen eine Anordnung in einer auf Grund des Ärztegesetzes erlassenen Verordnung, bis 2 180 Euro, auch
    der Versuch, nur ohne gerichtlich strafbare Tat. -/
def abs4 (tag : Datum) (verordnungAufgrundAerzteG : Bool) (stufe : Stufe) (zuwidergehandelt gerichtlichStrafbar : Wertung) :
    Strafe :=
  if Datum.lt tag stichtag then .offen
  else if stufe == .vorbereitung || !verordnungAufgrundAerzteG then .keine
  else match zuwidergehandelt.und gerichtlichStrafbar.nicht with
    | .ja => .bisEuro 2180
    | .nein => .keine
    | .offen => .offen

/-! ## § 204: unberührte Gesetze -/

/-- Berufsrechte, die § 204 aufzählt. -/
inductive Berufsrecht where
  /-- Zahnärztegesetz. -/
  | zahnaerzte
  /-- Gesundheits- und Krankenpflegegesetz. -/
  | krankenpflege
  /-- Hebammengesetz. -/
  | hebammen
  /-- Kardiotechnikergesetz. -/
  | kardiotechniker
  /-- MTD-Gesetz 2024. -/
  | mtd
  /-- Medizinische Assistenzberufe-Gesetz. -/
  | assistenzberufe
  /-- Sanitätergesetz. -/
  | sanitaeter
  /-- Medizinischer Masseur- und Heilmasseurgesetz. -/
  | masseure
  /-- Apothekengesetz. -/
  | apotheken
  /-- Gewerberechtliche Tätigkeit (etwa Kosmetik oder gewerbliche Massage). -/
  | gewerbe
  /-- Ein anderes Gesetz. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- @key 10011138/p204/t1/satz1, 10011138/p204/s1, 10011138/p204/z1, 10011138/p204/z2, 10011138/p204/z3, 10011138/p204/z4, 10011138/p204/z5,
    @key 10011138/p204/z6, 10011138/p204/z7, 10011138/p204/z8, 10011138/p204/z9
    § 204: Diese Gesetze und die Gewerbetätigkeiten werden vom Ärztegesetz nicht berührt. Für ein anderes Gesetz sagt § 204
    nichts. Ob die konkrete Tätigkeit von der jeweiligen Berechtigung gedeckt ist, steht dort, nicht hier. -/
def unberuehrtNach204 : Berufsrecht → Wertung
  | .sonstiges => .offen
  | _ => .ja

/-! ## Sätze und Beispiele -/

/-- Eine Diagnose ohne jede Berechtigung, ohne Gefahr und ohne Vorstrafe. -/
def muster : UnbefugteTat := ⟨⟨2027, 1, 2⟩, .vollendet, .ja, .nein, .nein, .nein, 0, .nein⟩

/-- Unbefugt: bis 3 630 Euro; mit schwer wiegender Gefahr oder zweimaliger Vorstrafe bis 21 800 Euro. -/
theorem aerzteg_unbefugt_3630_mit_gefahr_21800 :
    abs1u2 muster = .bisEuro 3630 ∧ abs1u2 { muster with schwereGefahr := .ja } = .bisEuro 21800 ∧
    abs1u2 { muster with vorstrafen := 2 } = .bisEuro 21800 ∧ abs1u2 { muster with vorstrafen := 1 } = .bisEuro 3630 ∧
    abs1u2 { muster with stufe := .versuch } = .bisEuro 3630 := by decide

/-- § 12 Abs 3 und § 32 Abs 3 tragen keine Strafe mehr, weil sie kein Gebot enthalten. -/
theorem aerzteg_zwei_verweise_laufen_leer :
    abs3Erfasst .p12Abs3 = .nein ∧ abs3Erfasst .p32Abs3 = .nein ∧
    abs3 ⟨2027, 1, 2⟩ .p32Abs3 .vollendet .ja .nein = .keine := by decide

/-- Die Anzeigepflicht des § 54 Abs 4 steht nicht in der Liste, die Verschwiegenheit schon. -/
theorem aerzteg_anzeigepflicht_nicht_in_der_strafliste :
    abs3 ⟨2027, 1, 2⟩ .p54Abs4 .vollendet .ja .nein = .keine ∧
    abs3 ⟨2027, 1, 2⟩ .p54Abs1 .vollendet .ja .nein = .bisEuro 2180 := by decide

/-- Bildet die Tat eine gerichtlich strafbare Handlung, gibt es keine Verwaltungsstrafe, auch nicht nach Abs 1. -/
theorem aerzteg_gerichtliche_tat_keine_verwaltungsstrafe :
    abs1u2 { muster with gerichtlichStrafbar := .ja } = .keine ∧ abs3 ⟨2027, 1, 2⟩ .p48 .vollendet .ja .ja = .keine ∧
    abs4 ⟨2027, 1, 2⟩ true .vollendet .ja .ja = .keine := by decide

example : abs1u2 { muster with tag := ⟨2025, 8, 31⟩ } = .offen ∧ abs1u2 { muster with tag := ⟨2025, 9, 1⟩ } = .bisEuro 3630 ∧
    abs1u2 { muster with stufe := .vorbereitung } = .keine ∧ abs1u2 { muster with aerztlich := .nein } = .keine ∧
    abs1u2 { muster with aerztlich := .offen } = .offen ∧ abs1u2 { muster with berechtigtAerzteG := .ja } = .keine ∧
    abs1u2 { muster with berechtigtAndere := .ja } = .keine ∧ abs1u2 { muster with berechtigtAndere := .offen } = .offen ∧
    abs1u2 { muster with gerichtlichStrafbar := .offen } = .offen ∧ abs1u2 { muster with schwereGefahr := .offen } = .offen ∧
    abs1u2 { muster with schwereGefahr := .offen, vorstrafen := 3 } = .bisEuro 21800 := by decide

example : abs3 ⟨2025, 8, 31⟩ .p48 .vollendet .ja .nein = .offen ∧ abs3 ⟨2025, 9, 1⟩ .p48 .vollendet .ja .nein = .bisEuro 2180 ∧
    abs3 ⟨2027, 1, 2⟩ .p48 .versuch .ja .nein = .bisEuro 2180 ∧ abs3 ⟨2027, 1, 2⟩ .p48 .vorbereitung .ja .nein = .keine ∧
    abs3 ⟨2027, 1, 2⟩ .p48 .vollendet .nein .nein = .keine ∧ abs3 ⟨2027, 1, 2⟩ .p48 .vollendet .offen .nein = .offen ∧
    abs3 ⟨2027, 1, 2⟩ .p48 .vollendet .ja .offen = .offen ∧ abs3 ⟨2027, 1, 2⟩ .p12aAbs4 .vollendet .ja .nein = .offen ∧
    abs3 ⟨2027, 1, 2⟩ .p35Abs7 .vollendet .ja .nein = .offen ∧ abs3 ⟨2027, 1, 2⟩ .p130Abs4 .vollendet .ja .nein = .bisEuro 2180 ∧
    abs3 ⟨2027, 1, 2⟩ .p50Abs3 .vollendet .ja .nein = .offen := by
  decide

example : abs3Erfasst .p5aAbs1b = .ja ∧ abs3Erfasst .p43Abs3 = .ja ∧ abs3Erfasst .p194Satz1 = .ja ∧
    abs3Erfasst .p89Abs1 = .ja ∧ abs3Erfasst .p53Abs3 = .ja ∧ abs3Erfasst .p43Abs2a = .nein ∧ abs3Erfasst .p49aAbs2 = .nein ∧
    abs3Erfasst .p50Abs2 = .nein ∧ abs3Erfasst .p52Abs1 = .nein ∧ abs3Erfasst .p52d = .nein ∧ abs3Erfasst .p56Abs4 = .nein := by
  decide

-- Alle Stellen mit einem Gebot oder Verbot, die § 199 Abs 3 nennt.
example : ([.p5aAbs1b, .p7Abs3, .p8Abs2, .p15Abs1Satz2, .p15Abs5, .p27Abs2, .p29Abs1, .p31Abs3, .p36, .p37Abs1, .p37Abs8, .p43Abs2,
    .p43Abs3, .p43Abs4, .p43Abs6, .p45Abs3, .p45Abs4, .p46, .p47Abs1, .p48, .p49, .p49aAbs1, .p50Abs1, .p50a, .p50b, .p51, .p52Abs2,
    .p53Abs1, .p53Abs2, .p53Abs3, .p54Abs1, .p55, .p56Abs1, .p57Abs1, .p63, .p89Abs1, .p130Abs4, .p194Satz1] : List Anordnung).all
    (fun a => abs3Erfasst a == .ja) = true := by decide

example : abs4 ⟨2025, 9, 1⟩ true .vollendet .ja .nein = .bisEuro 2180 := by decide

example : abs4 ⟨2027, 1, 2⟩ true .vollendet .ja .nein = .bisEuro 2180 ∧ abs4 ⟨2027, 1, 2⟩ false .vollendet .ja .nein = .keine ∧
    abs4 ⟨2027, 1, 2⟩ true .vorbereitung .ja .nein = .keine ∧ abs4 ⟨2027, 1, 2⟩ true .vollendet .nein .nein = .keine ∧
    abs4 ⟨2027, 1, 2⟩ true .vollendet .offen .nein = .offen ∧ abs4 ⟨2025, 8, 31⟩ true .vollendet .ja .nein = .offen := by decide

example : unberuehrtNach204 .masseure = .ja ∧ unberuehrtNach204 .gewerbe = .ja ∧ unberuehrtNach204 .sonstiges = .offen := by
  decide

end AustrianLawLean.AerzteG.Strafbestimmungen
