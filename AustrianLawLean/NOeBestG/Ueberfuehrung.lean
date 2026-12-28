import AustrianLawLean.NOeBestG.Totenbeschau

/-!
# NÖ Bestattungsgesetz 2007: Aufbahrung, Erd- und Feuerbestattung, Urne und Überführung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 27. Dezember 2026, CC BY 4.0.
§ 13 (`LNO40014726`), § 15 (`LNO40009936`), § 16 (`LNO40014729`), § 17 (`LNO40014730`), § 18 (`LNO40014731`).

**§ 13 Abs 1:** „Nach Ausstellung der Todesbescheinigung ist die Leiche in eine Aufbahrungshalle oder Leichenkammer zu
überführen.“ Abs 2: „Die Aufbahrung einer Leiche außerhalb einer Aufbahrungshalle oder Leichenkammer darf nur nach vorheriger
Anzeige an die Gemeinde erfolgen. Der Anzeige ist ein ärztliches Gutachten über die sanitäre Unbedenklichkeit beizulegen.“
Abs 3: „Die Gemeinde hat die Aufbahrung nach Abs. 2 mit Bescheid zu untersagen, wenn sanitätspolizeiliche Bedenken bestehen
oder kein ärztliches Gutachten vorgelegt wurde.“

**§ 15 Abs 2:** „Außerhalb von Friedhöfen dürfen Leichen nur in einer von der Landesregierung bewilligten privaten
Begräbnisstätte beigesetzt werden. Eine private Begräbnisstätte darf nur als gemauerte Grabstelle (Gruft) errichtet werden.“

**§ 16 Abs 2:** „Die Einäscherung von Leichen darf nur in einem behördlich bewilligten Krematorium (§ 20a) erfolgen.“ Abs 6:
In einer Erdgrabstelle, einer Naturbestattungsanlage oder einem Gewässer sind die Aschenreste „in einem Behältnis (Urne oder
Aschenkapsel) aus verrottbarem Material aufzunehmen“. Abs 7: „Das Vermischen der Aschenreste mehrerer eingeäscherter Leichen
ist verboten.“

**§ 17 Abs 4:** „Der Betreiber oder die Betreiberin einer Feuerbestattungsanlage darf eine Urne oder Aschenkapsel nur an ein
befugtes Bestattungsunternehmen, an Betreiber von Bestattungsanlagen oder an Personen, die über eine Bewilligung gemäß Abs. 2
verfügen, übergeben.“

**§ 18 Abs 1:** Die Überführung einer Leiche ist „spätestens am Tag der Überführung durch das Bestattungsunternehmen der
Gemeinde, in der sich die Leiche befindet, und der Gemeinde, in der die Bestattung erfolgen soll, schriftlich anzuzeigen“.
Abs 2: „Leichen dürfen nur von einem befugten Bestattungsunternehmen überführt werden.“ Abs 3 nimmt von der Anzeigepflicht aus:
die Überführung innerhalb einer Gemeinde, an ein anatomisches Universitätsinstitut, im Zusammenhang mit einer behördlich oder
gerichtlich angeordneten Obduktion, zur thanatopraktischen Behandlung sowie von Urnen mit Aschenresten.

## Geltungsbeginn

§ 15 gilt in der verwendeten Fassung seit 1. Jänner 2015, §§ 13, 16, 17 und 18 seit 7. Juli 2015. Für Tage davor sagen die
Funktionen nichts (`none`). Vor dem 7. Juli 2015 war etwa nach § 18 Abs 1 tunlichst 24 Stunden vorher anzuzeigen, und § 18 Abs 3
kannte die Ausnahmen für die Thanatopraxie und für Urnen nicht; § 17 nannte Naturbestattungsanlagen nicht.

## Lesarten

* § 13 Abs 3 nennt die Untersagung; ob eine Aufbahrung außerhalb der Halle ohne jede Anzeige zulässig sein könnte, ist nach
  Abs 2 ausgeschlossen (‚nur nach vorheriger Anzeige‘).
* § 18 Abs 4 lässt das Internationale Abkommen über Leichenbeförderung und das Bundesrecht unberührt; das Modell prüft sie nicht.

## Rechtsprechung

VwGH 23. 9. 2026, Ro 2023/11/0017 (ECLI:AT:VWGH:2026:RO2023110017.J00) sagt zu § 17 Abs 2, dass er ausschließlich die
ausnahmsweise Beisetzung oder Aufbewahrung einzelner Urnen oder Aschenkapseln im Blick hat (Rz 39); eine Bewilligung nach § 17
Abs 2 schließt eine Verwaltungsübertretung nach § 40 Abs 1 Z 12 (Naturbestattungsanlage ohne Bewilligung) nicht aus (Rz 29).
Die Bewilligung selbst steht in `NOeBestG.Bestimmung`, die Anlage in `NOeBestG.Anlagen`. Zu §§ 13, 15, 16 und 18 ergab die Suche
nach dem Gesetzesnamen (27. Dezember 2026, VwGH und Landesverwaltungsgericht) keine Entscheidung.

## Nicht modelliert

* § 14 (Einsargung: Pietät und Umweltgefahr, Verordnung).
* § 15 Abs 1 Satz 2; § 15 Abs 3 Satz 1 (Anzeige der Beisetzung in einer privaten Begräbnisstätte im Vorhinein).
* § 16 Abs 1 (Begriff), Abs 3 (Inhalt des Einäscherungsverzeichnisses), Abs 5 (dichtes Behältnis), Abs 6 Satz 2 (Beschriftung),
  Abs 8 (symbolische Aschenmenge: keine Rechenregel).
* § 17 Abs 2 (Bewilligung: `NOeBestG.Bestimmung.urneBewilligungW`) und Abs 3 (zuständige Gemeinde beim Gewässer).
* § 18 Abs 4 (Abkommen und Bundesrecht).
-/

-- Modultabelle: §§ 13, 15, 16, 17 Abs 4, 18 NÖ Bestattungsgesetz 2007 (Aufbahrung, Bestattung, Überführung) | `aufbahrung_ohne_gutachten`, `ueberfuehrung_nur_unternehmen`

namespace AustrianLawLean.NOeBestG.Ueberfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open NOeBestG.Totenbeschau (seit fassung2015 fassungJuli2015)

/-! ## Aufbahrung (§ 13) -/

/-- Ergebnis für eine Aufbahrung. -/
inductive Aufbahrung where
  /-- In Aufbahrungshalle oder Leichenkammer. -/
  | inHalle
  /-- Außerhalb, ohne vorherige Anzeige: nicht zulässig. -/
  | ohneAnzeige
  /-- Außerhalb, die Gemeinde hat zu untersagen. -/
  | zuUntersagen
  /-- Außerhalb, mit Anzeige und Gutachten und ohne Bedenken. -/
  | zulaessig
  /-- Ob sanitätspolizeiliche Bedenken bestehen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 1 bis 3. Feststehende Mängel gehen offenen Bedenken vor. -/
def aufbahrung (stichtag : Datum) (inHalleOderKammer anzeigeVorher gutachten : Bool) (bedenken : Wertung) :
    Option Aufbahrung :=
  seit fassungJuli2015 stichtag <|
    if inHalleOderKammer then .inHalle
    else if !anzeigeVorher then .ohneAnzeige
    else if !gutachten then .zuUntersagen
    else match bedenken with
      | .ja => .zuUntersagen
      | .nein => .zulaessig
      | .offen => .offen

/-! ## Erd- und Feuerbestattung (§§ 15 und 16) -/

/-- Wo eine Leiche beigesetzt werden soll. -/
inductive Erdort where
  /-- Friedhof (Erdgrab oder Gruft). -/
  | friedhof
  /-- Private Begräbnisstätte: `bewilligt` von der Landesregierung, `gruft` als gemauerte Grabstelle. -/
  | privat (bewilligt gruft : Bool)
  /-- Sonst außerhalb eines Friedhofs. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2: Ist die Erdbestattung an diesem Ort zulässig? -/
def erdbestattungOrtZulaessig (stichtag : Datum) (o : Erdort) : Option Bool :=
  seit fassung2015 stichtag <| match o with
    | .friedhof => true
    | .privat bewilligt gruft => bewilligt && gruft
    | .sonst => false

/-- § 15 Abs 3: Die Beisetzung in einer privaten Begräbnisstätte ist der Gemeinde im Vorhinein anzuzeigen; diese untersagt, wenn
der Zustand nicht dem Bewilligungsbescheid entspricht. `ja`: zu untersagen. -/
def privatUntersagen (stichtag : Datum) (entsprichtBescheid : Wertung) : Option Wertung :=
  seit fassung2015 stichtag (Wertung.nicht entsprichtBescheid)

/-- § 16 Abs 2: Einäscherung „nur“ in einem behördlich bewilligten Krematorium. Ohne Bewilligung `nein`; mit ihr ist nur diese
notwendige Bedingung erfüllt, ob die Einäscherung sonst zulässig ist (etwa Totenbeschau, Bestimmung der Bestattungsart), bleibt
`offen`. -/
def einaescherungZulaessig (stichtag : Datum) (krematoriumBewilligt : Bool) : Option Wertung :=
  seit fassungJuli2015 stichtag (if krematoriumBewilligt then .offen else .nein)

/-- § 16 Abs 4: Die Entfernung medizinischer Implantate kann der Betreiber aus Sicherheitsgründen veranlassen; vornehmen darf
sie nur ein zur selbständigen Berufsausübung berechtigter Arzt. Ohne Arzt nein; die Befugnis des Betreibers deckt den Fall mit
seinem Auftrag aus Sicherheitsgründen; sonst sagt der Absatz nichts (`none`). -/
def implantatEntfernungZulaessig (stichtag : Datum) (vomBetreiberVeranlasst sicherheitsgruende arztBerechtigt : Bool) :
    Option Bool :=
  if !arztBerechtigt then seit fassungJuli2015 stichtag false
  else if vomBetreiberVeranlasst && sicherheitsgruende then seit fassungJuli2015 stichtag true
  else none

/-- Wohin die Urne kommt. -/
inductive Urnenziel where
  | erdgrab
  | naturbestattungsanlage
  | gewaesser
  /-- Sonst (etwa Urnennische). -/
  | sonst
  deriving DecidableEq, Repr

/-- § 16 Abs 6: Muss die Urne aus verrottbarem Material sein? -/
def verrottbarNoetig (stichtag : Datum) (z : Urnenziel) : Option Bool :=
  seit fassungJuli2015 stichtag (z != .sonst)

/-- § 16 Abs 7: Die Aschenreste mehrerer Leichen dürfen nicht vermischt werden. -/
def vermischenZulaessig (stichtag : Datum) (verschiedeneLeichen : Bool) : Option Bool :=
  seit fassungJuli2015 stichtag (!verschiedeneLeichen)

/-- Wem das Krematorium die Urne übergeben kann. -/
inductive Empfaenger where
  | bestattungsunternehmen (befugt : Bool)
  | betreiberBestattungsanlage
  /-- Person mit Bewilligung nach § 17 Abs 2. -/
  | bewilligtePerson
  | angehoerige
  deriving DecidableEq, Repr

/-- § 17 Abs 4: Das Krematorium darf „nur“ an diese Empfänger übergeben. An Angehörige oder ein unbefugtes Unternehmen `nein`;
sonst ist nur diese notwendige Bedingung erfüllt (`offen`). -/
def urneUebergabeZulaessig (stichtag : Datum) (e : Empfaenger) : Option Wertung :=
  seit fassungJuli2015 stichtag <| match e with
    | .bestattungsunternehmen befugt => if befugt then .offen else .nein
    | .betreiberBestattungsanlage => .offen
    | .bewilligtePerson => .offen
    | .angehoerige => .nein

/-! ## Überführung (§ 18) -/

/-- Was überführt wird. -/
inductive Gegenstand where
  | leiche
  /-- Urne oder Aschenkapsel mit Aschenresten. -/
  | urne
  deriving DecidableEq, Repr

/-- Anlass einer Überführung, soweit § 18 Abs 3 darauf abstellt. -/
inductive Anlass where
  | innerhalbDerGemeinde
  | anatomischesInstitut
  | angeordneteObduktion
  | thanatopraxie
  /-- Alles andere, insbesondere zur Bestattung in eine andere Gemeinde. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 3: Ist die Überführung anzuzeigen? Urnen nie. -/
def anzeigepflichtig (stichtag : Datum) (g : Gegenstand) (a : Anlass) : Option Bool :=
  seit fassungJuli2015 stichtag (g == .leiche && a == .sonst)

/-- § 18 Abs 1: rechtzeitig und vollständig? Schriftlich, spätestens am Tag der Überführung, durch das Bestattungsunternehmen an
beide Gemeinden. -/
def anzeigeOrdnungsgemaess (stichtag ueberfuehrung eingang : Datum) (schriftlich durchUnternehmen anStandort anBestattung : Bool) :
    Option Bool :=
  seit fassungJuli2015 stichtag
    (schriftlich && durchUnternehmen && anStandort && anBestattung && Datum.le eingang ueberfuehrung)

/-- § 18 Abs 2: Wer darf überführen? Eine Leiche „nur“ ein befugtes Bestattungsunternehmen: ohne Befugnis `nein`, mit ihr ist
nur diese notwendige Bedingung erfüllt (`offen`). Für Urnen ordnet der Absatz nichts an (`none`). -/
def ueberfuehrungDurch (stichtag : Datum) (g : Gegenstand) (befugtesUnternehmen : Bool) : Option Wertung :=
  if g = .urne then none else seit fassungJuli2015 stichtag (if befugtesUnternehmen then .offen else .nein)

/-! ## Sätze -/

/-- Außerhalb der Halle und ohne Gutachten ist die Aufbahrung nie zulässig, auch wenn die Bedenken offen sind. -/
theorem aufbahrung_ohne_gutachten (stichtag : Datum) (anzeige : Bool) (b : Wertung) :
    aufbahrung stichtag false anzeige false b ≠ some .zulaessig ∧ aufbahrung stichtag false anzeige false b ≠ some .offen := by
  unfold aufbahrung seit
  split <;> cases anzeige <;> simp

/-- Anwendung: mit Anzeige, ohne Gutachten. -/
example : aufbahrung ⟨2026, 3, 1⟩ false true false .offen ≠ some .zulaessig :=
  (aufbahrung_ohne_gutachten _ _ _).1

/-- Ohne befugtes Bestattungsunternehmen gibt es keine zulässige Überführung einer Leiche, gleich welchen Anlass sie hat. -/
theorem ueberfuehrung_nur_unternehmen (stichtag : Datum) (w : Wertung)
    (h : ueberfuehrungDurch stichtag .leiche false = some w) : w = .nein := by
  unfold ueberfuehrungDurch seit at h
  split at h <;> simp at h
  exact h.2.symm

/-- Anwendung: ein Angehöriger am 1. März 2026. -/
example : Wertung.nein = .nein := ueberfuehrung_nur_unternehmen ⟨2026, 3, 1⟩ _ (by decide)

/-- Die fünf Ausgänge der Aufbahrung. -/
theorem aufbahrung_faelle :
    aufbahrung ⟨2026, 3, 1⟩ true false false .ja = some .inHalle ∧
    aufbahrung ⟨2026, 3, 1⟩ false false true .nein = some .ohneAnzeige ∧
    aufbahrung ⟨2026, 3, 1⟩ false true false .nein = some .zuUntersagen ∧
    aufbahrung ⟨2026, 3, 1⟩ false true true .ja = some .zuUntersagen ∧
    aufbahrung ⟨2026, 3, 1⟩ false true true .nein = some .zulaessig ∧
    aufbahrung ⟨2026, 3, 1⟩ false true true .offen = some .offen ∧
    aufbahrung ⟨2015, 7, 6⟩ false true true .nein = none ∧ aufbahrung ⟨2015, 7, 7⟩ false true true .nein = some .zulaessig := by
  decide

/-- Erdbestattung, Feuerbestattung, Urne. -/
theorem noe_bestattung_faelle :
    erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ .friedhof = some true ∧
    erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ (.privat true true) = some true ∧
    erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ (.privat false true) = some false ∧
    erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ (.privat true false) = some false ∧
    erdbestattungOrtZulaessig ⟨2026, 3, 1⟩ .sonst = some false ∧ erdbestattungOrtZulaessig ⟨2014, 12, 31⟩ .friedhof = none ∧
    privatUntersagen ⟨2026, 3, 1⟩ .ja = some .nein ∧ privatUntersagen ⟨2026, 3, 1⟩ .nein = some .ja ∧
    privatUntersagen ⟨2026, 3, 1⟩ .offen = some .offen ∧
    einaescherungZulaessig ⟨2026, 3, 1⟩ false = some .nein ∧ einaescherungZulaessig ⟨2026, 3, 1⟩ true = some .offen ∧
    implantatEntfernungZulaessig ⟨2026, 3, 1⟩ true true true = some true ∧
    implantatEntfernungZulaessig ⟨2026, 3, 1⟩ false true true = none ∧
    implantatEntfernungZulaessig ⟨2026, 3, 1⟩ true false true = none ∧
    implantatEntfernungZulaessig ⟨2026, 3, 1⟩ true true false = some false ∧
    verrottbarNoetig ⟨2026, 3, 1⟩ .erdgrab = some true ∧ verrottbarNoetig ⟨2026, 3, 1⟩ .naturbestattungsanlage = some true ∧
    verrottbarNoetig ⟨2026, 3, 1⟩ .gewaesser = some true ∧ verrottbarNoetig ⟨2026, 3, 1⟩ .sonst = some false ∧
    vermischenZulaessig ⟨2026, 3, 1⟩ true = some false ∧ vermischenZulaessig ⟨2026, 3, 1⟩ false = some true := by decide

/-- § 17 Abs 4: Angehörige ohne Bewilligung bekommen die Urne nicht vom Krematorium. -/
theorem noe_uebergabe_faelle :
    urneUebergabeZulaessig ⟨2026, 3, 1⟩ (.bestattungsunternehmen true) = some .offen ∧
    urneUebergabeZulaessig ⟨2026, 3, 1⟩ (.bestattungsunternehmen false) = some .nein ∧
    urneUebergabeZulaessig ⟨2026, 3, 1⟩ .betreiberBestattungsanlage = some .offen ∧
    urneUebergabeZulaessig ⟨2026, 3, 1⟩ .bewilligtePerson = some .offen ∧
    urneUebergabeZulaessig ⟨2026, 3, 1⟩ .angehoerige = some .nein := by decide

/-- Anzeige der Überführung: Nur die Überführung einer Leiche zu einem anderen als den ausgenommenen Zwecken. -/
theorem noe_ueberfuehrungsanzeige_faelle :
    anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .sonst = some true ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .urne .sonst = some false ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .innerhalbDerGemeinde = some false ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .anatomischesInstitut = some false ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .angeordneteObduktion = some false ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .leiche .thanatopraxie = some false ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ true true true true = some true ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 6⟩ true true true true = some false ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ false true true true = some false ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ true false true true = some false ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ true true false true = some false ∧
    anzeigeOrdnungsgemaess ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ true true true false = some false ∧
    ueberfuehrungDurch ⟨2026, 3, 1⟩ .leiche true = some .offen ∧ ueberfuehrungDurch ⟨2026, 3, 1⟩ .urne false = none := by
  decide

end AustrianLawLean.NOeBestG.Ueberfuehrung
