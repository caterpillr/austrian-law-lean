import AustrianLawLean.NOeBestG.Totenbeschau

/-!
# NÖ Bestattungsgesetz 2007: Friedhöfe, Naturbestattungsanlagen, private Begräbnisstätten und Krematorien

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 27. Dezember 2026, CC BY 4.0.
§ 20 (`LNO40014733`), § 20a (`LNO40014758`), § 21 (`LNO40029001`), § 22 (`LNO40014735`), § 22a (`LNO40014759`), § 23
(`LNO40014736`), § 24 (`LNO40014737`), § 25 (`LNO40014738`).

**§ 20 Abs 2:** „Friedhöfe und Naturbestattungsanlagen können errichtet und betrieben werden von 1. Gemeinden oder
Gemeindeverbänden (kommunale Bestattungsanlage) oder 2. gesetzlich anerkannten Kirchen oder Religionsgesellschaften
(konfessionelle Bestattungsanlage).“ Abs 3: „Besteht in einer Gemeinde kein Friedhof, der den Bedarf der Gemeinde deckt, ist
die Gemeinde zum Betrieb eines Friedhofes verpflichtet.“

**§ 21 Abs 1:** „Für die Errichtung und den Betrieb einer Bestattungsanlage oder eines Krematoriums sowie für Änderungen ist die
Bewilligung der Landesregierung erforderlich.“ Abs 2: Zu erteilen, wenn „die Bestattungsanlage oder das Krematorium den
sanitätspolizeilichen Erfordernissen entspricht und 2. das Eigentumsrecht oder – außer bei privaten Begräbnisstätten (§ 20
Abs. 1 Z 3) – ein sonstiges dauerhaftes Verfügungsrecht an dem Grundstück nachgewiesen wird.“ Abs 4: „Private Begräbnisstätten
sind auf maximal acht Grabstellen zu beschränken.“

**§ 22 Abs 1:** Bei sanitätspolizeilich bedenklichem Zustand ist die Anlage „bis zur Behebung der Mängel für Neubelegungen mit
Bescheid zu sperren oder bei nicht behebbaren Mängeln mit Bescheid zu schließen“. **§ 22a:** Die Bewilligung „ist zu entziehen,
wenn 1. die Voraussetzungen, die zur Erteilung der Bewilligung maßgeblich waren, weggefallen sind oder 2. schwerwiegende Mängel
nicht fristgerecht behoben wurden und daraus eine Gefahr für Leben und Gesundheit entsteht.“

**§ 23 Abs 1:** „Betreiber von Friedhöfen und von Krematorien sind verpflichtet, eine Aufbahrungshalle oder eine
Leichenkammer zu betreiben. Diese Verpflichtung entfällt, wenn im örtlichen Nahbereich bereits eine entsprechende Einrichtung
besteht und der Betreiber dieser Einrichtung die im ersten Satz normierte Verpflichtung übernimmt.“

## Geltungsbeginn

§§ 20, 20a, 22, 22a, 23, 24 und 25 gelten in der verwendeten Fassung seit 7. Juli 2015, § 21 seit 1. Februar 2018. Für Tage davor
sagen die Funktionen nichts (`none`). Vor dem 7. Juli 2015 kannte § 20 Naturbestattungsanlagen und Krematorien nicht in dieser
Form, und § 22a gab es nicht. Nach § 44 Abs 1 bleiben die bei Inkrafttreten des Gesetzes bestehenden Betriebsrechte und
Bewilligungen aufrecht; `bewilligungZuErteilen` und `betreiberZulaessig` sagen nichts über solche alten Rechte.

## Lesarten

* § 21 Abs 2 Z 2: Die Ausnahme ‚außer bei privaten Begräbnisstätten‘ steht beim sonstigen dauerhaften Verfügungsrecht; dort
  zählt nur das Eigentum.
* § 21 Abs 4: „Private Begräbnisstätten sind auf maximal acht Grabstellen zu beschränken.“ § 21 Abs 2 nennt die Zahl nicht als
  Voraussetzung der Bewilligung. Ein Antrag auf mehr kann versagt oder mit der Beschränkung auf acht bewilligt werden; das
  bleibt `offen`.
* § 22 Abs 3 Satz 2 nennt einen Grund, aus dem die Auflassung zu bewilligen ist. Aus seinem Fehlen folgt nicht, dass sie zu
  versagen ist (`offen`).

## Rechtsprechung

* **Verfügungsrecht** (LVwG Niederösterreich, 17. 5. 2021, LVwG-AV-1194/001-2020, ECLI:AT:LVWGNI:2021:LVwG.AV.1194.001.2020):
  Ein nur befristet eingeräumtes Recht genügt nicht, denn das Gesetz verlangt es auf Dauer (in der Begründung der Behebung
  eines Zurückweisungsbescheids).
* **Nachweis fehlt** (LVwG Niederösterreich, 11. 4. 2022, LVwG-AV-169/001-2022, ECLI:AT:LVWGNI:2022:LVwG.AV.169.001.2022):
  Ein fehlender Nachweis nach § 21 Abs 5 Z 4 ist ein Formgebrechen nach § 13 Abs 3 AVG und damit zur Verbesserung aufzutragen.
* **Naturbestattungsanlage ohne Bewilligung** (VwGH 23. 9. 2026, Ro 2023/11/0017, ECLI:AT:VWGH:2026:RO2023110017.J00, Rz 48
  und 49): Ob eine Anlage vorliegt, ist eine Gesamtbetrachtung; aus der Beisetzung einer einzigen Urne folgt sie nicht. Diese
  Frage rechnet das Modell nicht; die Funktionen setzen die Art der Anlage voraus.
* Der LVwG hatte zuvor weiter entschieden, eine Anlage liege schon vor, wenn mehr als eine Urne beigesetzt werden solle (6. 2.
  2019, LVwG-AV-819/001-2018); das Modell folgt dem VwGH.

## Nicht modelliert

* § 20 Abs 1 und § 20a Abs 1 (Begriffe) außer als Art der Anlage; § 20 Abs 3 Satz 2 (Heranziehung Dritter).
* § 21 Abs 1 (dass eine Bewilligung nötig ist), Abs 3 (Auflagen), Abs 5a (Entfall der Urkunden), Abs 6 (Stellungnahme der Gemeinde) und Abs 7 (Fertigstellungsanzeige;
  Strafe in `NOeBestG.Strafen`).
* § 22 Abs 2 und 4 (Auflagen, Aufbewahrung des Verzeichnisses).
* § 23 Abs 1 Satz 3 (Zulassung aller Berechtigten beim Dritten), Abs 2 und 3 (Gestaltung).
* § 24 Abs 2, 3 und 5 (Inhalt der Friedhofsordnung; Abs 3 in `NOeBestG.Grab.ruhejahre`), § 25 Abs 2 und 3 (Plan, Einsicht).
-/

-- Modultabelle: §§ 20, 20a, 21, 22, 22a, 23, 24, 25 NÖ Bestattungsgesetz 2007 (Bestattungsanlagen) | `ohne_dauerhaftes_recht_keine_bewilligung`, `private_ueber_acht_nie_ja`

namespace AustrianLawLean.NOeBestG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open NOeBestG.Totenbeschau (seit fassungJuli2015)

/-- Beginn der verwendeten Fassung des § 21. -/
def fassung21 : Datum := ⟨2018, 2, 1⟩

/-- Die Art der Anlage (§ 20 Abs 1, § 20a). -/
inductive Anlage where
  | friedhof
  | naturbestattungsanlage
  | privateBegraebnisstaette
  | krematorium
  deriving DecidableEq, Repr

/-- Eigenschaften dessen, der betreiben will; sie schließen einander nicht aus (eine Gemeinde mit Friedhof hat zwei). -/
structure Betreiber where
  gemeindeOderVerband : Bool
  kircheOderReligionsgesellschaft : Bool
  /-- Betreibt schon einen Friedhof oder eine Naturbestattungsanlage. -/
  betreibtFriedhofOderNaturanlage : Bool
  befugtesBestattungsunternehmen : Bool
  deriving DecidableEq

/-- § 20 Abs 2 und § 20a Abs 2: Wer darf errichten und betreiben? Friedhöfe und Naturbestattungsanlagen: Gemeinden, Verbände,
anerkannte Kirchen. Krematorien: Betreiber von Friedhöfen und Naturbestattungsanlagen sowie befugte Bestattungsunternehmen. Für
private Begräbnisstätten nennt das Gesetz keinen Kreis (`none`). -/
def betreiberZulaessig (stichtag : Datum) (a : Anlage) (b : Betreiber) : Option Bool :=
  match a with
  | .privateBegraebnisstaette => none
  | .krematorium => seit fassungJuli2015 stichtag (b.betreibtFriedhofOderNaturanlage || b.befugtesBestattungsunternehmen)
  | _ => seit fassungJuli2015 stichtag (b.gemeindeOderVerband || b.kircheOderReligionsgesellschaft)

/-- § 20 Abs 3: Muss die Gemeinde einen Friedhof betreiben? Wenn keiner den Bedarf deckt. -/
def friedhofsPflicht (stichtag : Datum) (bedarfGedeckt : Wertung) : Option Wertung :=
  seit fassungJuli2015 stichtag (Wertung.nicht bedarfGedeckt)

/-- Das Recht am Grundstück, das der Antragsteller nachweist. -/
inductive Grundrecht where
  | eigentum
  /-- Sonstiges Verfügungsrecht; `dauerhaft`: nicht befristet. -/
  | sonstiges (dauerhaft : Bool)
  | keines
  deriving DecidableEq, Repr

/-- § 21 Abs 2 Z 2 (LVwG-AV-1194/001-2020): Genügt das Recht? Bei privaten Begräbnisstätten nur das Eigentum. -/
def grundrechtGenuegt (a : Anlage) : Grundrecht → Bool
  | .eigentum => true
  | .sonstiges dauerhaft => dauerhaft && a != .privateBegraebnisstaette
  | .keines => false

/-- § 21 Abs 2 und 4: Ist die Bewilligung zu erteilen? `sanitaer`: entspricht den sanitätspolizeilichen Erfordernissen;
`grabstellen` zählt bei privaten Begräbnisstätten. Wer betreiben darf (§§ 20, 20a: `betreiberZulaessig`), ist hier vorausgesetzt. Feststehende Mängel gehen der offenen Wertung vor. Bei mehr als acht Grabstellen einer privaten Begräbnisstätte nie `ja`: § 21 Abs 4
sagt nicht, ob die Bewilligung zu versagen oder auf acht Grabstellen zu beschränken ist (siehe Lesarten). -/
def bewilligungZuErteilen (stichtag : Datum) (a : Anlage) (r : Grundrecht) (grabstellen : Nat) (sanitaer : Wertung) :
    Option Wertung :=
  seit fassung21 stichtag <|
    if !grundrechtGenuegt a r then .nein
    else if a == .privateBegraebnisstaette && decide (8 < grabstellen) then Wertung.und .offen sanitaer
    else sanitaer

/-- § 21 Abs 5 Z 5: Ein Gutachten über Boden und Grundwasser braucht es bei Bestattungsanlagen, nicht bei Krematorien. -/
def gutachtenNoetig (stichtag : Datum) (a : Anlage) : Option Bool :=
  seit fassung21 stichtag (a != .krematorium)

/-- Was die Landesregierung bei bedenklichem Zustand tut. -/
inductive Massnahme where
  | keine
  /-- § 22 Abs 1: für Neubelegungen sperren, bis die Mängel behoben sind. -/
  | sperren
  /-- § 22 Abs 1: schließen. -/
  | schliessen
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 1. `bedenklich`: die Weiterbenützung erscheint sanitätspolizeilich bedenklich; `behebbar`: die Mängel sind
behebbar. -/
def massnahme22 (stichtag : Datum) (bedenklich behebbar : Wertung) : Option Massnahme :=
  seit fassungJuli2015 stichtag <| match bedenklich with
    | .nein => .keine
    | .offen => .offen
    | .ja => match behebbar with
      | .ja => .sperren
      | .nein => .schliessen
      | .offen => .offen

/-- § 22 Abs 3: Die Auflassung braucht eine Bewilligung; sie ist zu erteilen, wenn die Erfordernisse nicht mehr eingehalten werden
können (`ja`). Sonst sagt der Text nichts (`offen`). -/
def auflassungZuErteilen (stichtag : Datum) (nichtMehrEinhaltbar : Wertung) : Option Wertung :=
  seit fassungJuli2015 stichtag <| match nichtMehrEinhaltbar with
    | .ja => .ja
    | _ => .offen

/-- § 22a: Ist die Bewilligung zu entziehen? `weggefallen`: maßgebliche Voraussetzungen weggefallen; `nichtBehoben`:
schwerwiegende Mängel nicht fristgerecht behoben; `gefahr`: daraus Gefahr für Leben und Gesundheit. -/
def entzug22a (stichtag : Datum) (weggefallen nichtBehoben gefahr : Wertung) : Option Wertung :=
  seit fassungJuli2015 stichtag (Wertung.oder weggefallen (Wertung.und nichtBehoben gefahr))

/-- § 23 Abs 1: Muss der Betreiber eine Aufbahrungshalle oder Leichenkammer betreiben? `nahEinrichtung`: im örtlichen Nahbereich
besteht eine; `uebernimmt`: deren Betreiber übernimmt die Pflicht. Andere Anlagen nennt der Satz nicht (`none`). -/
def kammerPflicht (stichtag : Datum) (a : Anlage) (nahEinrichtung uebernimmt : Bool) : Option Bool :=
  match a with
  | .friedhof | .krematorium => seit fassungJuli2015 stichtag (!(nahEinrichtung && uebernimmt))
  | _ => none

/-- § 24 Abs 1 und 4: Braucht die Anlage eine Friedhofsordnung? Friedhöfe und Naturbestattungsanlagen; für andere sagt der Text
nichts (`none`). -/
def ordnungPflicht (stichtag : Datum) (a : Anlage) : Option Bool :=
  match a with
  | .friedhof | .naturbestattungsanlage => seit fassungJuli2015 stichtag true
  | _ => none

/-- Die Angaben im Grabstellenverzeichnis (§ 25 Abs 1). -/
structure Verzeichnis where
  identitaetBestattete : Bool
  benuetzungsberechtigte : Bool
  dauerBenuetzungsrecht : Bool
  /-- Grabstellen der Urnen bei Naturbestattungsanlagen. -/
  grabstellen : Bool
  deriving DecidableEq

/-- § 25 Abs 1: Ist das Verzeichnis vollständig? Beim Friedhof mit Berechtigten und Dauer, bei der Naturbestattungsanlage mit den
Grabstellen der Urnen; für andere Anlagen ordnet der Absatz nichts an (`none`). -/
def verzeichnisVollstaendig (stichtag : Datum) (a : Anlage) (v : Verzeichnis) : Option Bool :=
  match a with
  | .friedhof => seit fassungJuli2015 stichtag (v.identitaetBestattete && v.benuetzungsberechtigte && v.dauerBenuetzungsrecht)
  | .naturbestattungsanlage => seit fassungJuli2015 stichtag (v.identitaetBestattete && v.grabstellen)
  | _ => none

/-! ## Sätze -/

/-- Ohne Eigentum und ohne dauerhaftes Verfügungsrecht gibt es keine Bewilligung, gleich wie es sanitätspolizeilich steht. -/
theorem ohne_dauerhaftes_recht_keine_bewilligung (stichtag : Datum) (a : Anlage) (n : Nat) (w : Wertung)
    (h : Datum.le fassung21 stichtag = true) :
    bewilligungZuErteilen stichtag a (.sonstiges false) n w = some .nein ∧
    bewilligungZuErteilen stichtag a .keines n w = some .nein := by
  simp [bewilligungZuErteilen, grundrechtGenuegt, seit, h]

/-- Anwendung: ein befristeter Pachtvertrag für eine Naturbestattungsanlage. -/
example : bewilligungZuErteilen ⟨2026, 3, 1⟩ .naturbestattungsanlage (.sonstiges false) 0 .ja = some .nein :=
  (ohne_dauerhaftes_recht_keine_bewilligung _ _ _ _ (by decide)).1

/-- Eine private Begräbnisstätte mit mehr als acht Grabstellen wird im Modell nie ohne Weiteres bewilligt. -/
theorem private_ueber_acht_nie_ja (stichtag : Datum) (r : Grundrecht) (n : Nat) (w : Wertung) (hn : 8 < n) :
    bewilligungZuErteilen stichtag .privateBegraebnisstaette r n w ≠ some .ja := by
  unfold bewilligungZuErteilen seit
  split <;> cases r <;> cases w <;> simp [grundrechtGenuegt, Wertung.und, hn]

/-- Anwendung: neun Grabstellen auf eigenem Grund. -/
example : bewilligungZuErteilen ⟨2026, 3, 1⟩ .privateBegraebnisstaette .eigentum 9 .ja ≠ some .ja :=
  private_ueber_acht_nie_ja _ _ _ _ (by decide)

/-- Betreiber, Bedarf und Gutachten. -/
theorem betreiber_faelle :
    betreiberZulaessig ⟨2026, 3, 1⟩ .friedhof ⟨true, false, false, false⟩ = some true ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .friedhof ⟨false, true, false, false⟩ = some true ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .naturbestattungsanlage ⟨false, false, true, true⟩ = some false ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .krematorium ⟨false, false, false, true⟩ = some true ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .krematorium ⟨true, false, true, false⟩ = some true ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .krematorium ⟨true, true, false, false⟩ = some false ∧
    betreiberZulaessig ⟨2026, 3, 1⟩ .privateBegraebnisstaette ⟨false, false, false, false⟩ = none ∧
    friedhofsPflicht ⟨2026, 3, 1⟩ .nein = some .ja ∧ friedhofsPflicht ⟨2026, 3, 1⟩ .ja = some .nein ∧
    gutachtenNoetig ⟨2026, 3, 1⟩ .krematorium = some false ∧ gutachtenNoetig ⟨2026, 3, 1⟩ .privateBegraebnisstaette = some true ∧
    gutachtenNoetig ⟨2018, 1, 31⟩ .friedhof = none := by decide

/-- Bewilligung: Eigentum oder dauerhaftes Recht, bei privaten Begräbnisstätten nur Eigentum; über acht Grabstellen bleibt es offen. -/
theorem noe_anlagen_bewilligung_faelle :
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .friedhof (.sonstiges true) 500 .ja = some .ja ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .privateBegraebnisstaette (.sonstiges true) 2 .ja = some .nein ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .privateBegraebnisstaette .eigentum 8 .ja = some .ja ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .privateBegraebnisstaette .eigentum 9 .ja = some .offen ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .privateBegraebnisstaette .eigentum 9 .nein = some .nein ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .krematorium .eigentum 0 .nein = some .nein ∧
    bewilligungZuErteilen ⟨2026, 3, 1⟩ .krematorium .eigentum 0 .offen = some .offen ∧
    bewilligungZuErteilen ⟨2018, 1, 31⟩ .friedhof .eigentum 0 .ja = none ∧
    bewilligungZuErteilen ⟨2018, 2, 1⟩ .friedhof .eigentum 0 .ja = some .ja := by decide

/-- Sperre, Schließung, Auflassung und Entzug. -/
theorem noe_anlagen_massnahme_faelle :
    massnahme22 ⟨2026, 3, 1⟩ .ja .ja = some .sperren ∧ massnahme22 ⟨2026, 3, 1⟩ .ja .nein = some .schliessen ∧
    massnahme22 ⟨2026, 3, 1⟩ .nein .nein = some .keine ∧ massnahme22 ⟨2026, 3, 1⟩ .offen .ja = some .offen ∧
    massnahme22 ⟨2026, 3, 1⟩ .ja .offen = some .offen ∧
    auflassungZuErteilen ⟨2026, 3, 1⟩ .ja = some .ja ∧ auflassungZuErteilen ⟨2026, 3, 1⟩ .nein = some .offen ∧
    entzug22a ⟨2026, 3, 1⟩ .ja .nein .nein = some .ja ∧ entzug22a ⟨2026, 3, 1⟩ .nein .ja .ja = some .ja ∧
    entzug22a ⟨2026, 3, 1⟩ .nein .ja .nein = some .nein ∧ entzug22a ⟨2026, 3, 1⟩ .nein .nein .ja = some .nein ∧
    entzug22a ⟨2026, 3, 1⟩ .nein .offen .ja = some .offen := by decide

/-- Aufbahrungshalle, Friedhofsordnung und Verzeichnis. -/
theorem noe_anlagen_pflichten_faelle :
    kammerPflicht ⟨2026, 3, 1⟩ .friedhof false false = some true ∧ kammerPflicht ⟨2026, 3, 1⟩ .friedhof true false = some true ∧
    kammerPflicht ⟨2026, 3, 1⟩ .krematorium true true = some false ∧
    kammerPflicht ⟨2026, 3, 1⟩ .naturbestattungsanlage false false = none ∧
    ordnungPflicht ⟨2026, 3, 1⟩ .naturbestattungsanlage = some true ∧ ordnungPflicht ⟨2026, 3, 1⟩ .krematorium = none ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .friedhof ⟨true, true, true, false⟩ = some true ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .friedhof ⟨true, true, false, true⟩ = some false ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .friedhof ⟨true, false, true, true⟩ = some false ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .friedhof ⟨false, true, true, true⟩ = some false ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .naturbestattungsanlage ⟨true, false, false, true⟩ = some true ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .naturbestattungsanlage ⟨true, true, true, false⟩ = some false ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .naturbestattungsanlage ⟨false, true, true, true⟩ = some false ∧
    verzeichnisVollstaendig ⟨2026, 3, 1⟩ .krematorium ⟨true, true, true, true⟩ = none := by decide

end AustrianLawLean.NOeBestG.Anlagen
