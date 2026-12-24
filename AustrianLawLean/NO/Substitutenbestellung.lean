import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notare: Wer den Notar vertreten darf (Substitute, §§ 119 bis 122 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 119 (`NOR40244401`) seit 1. Juli 2022, § 120 (`NOR40015778`), § 121 (`NOR40263756`) seit 1. August 2024, § 121a (`NOR40015780`), § 121b (`NOR40015781`), § 122 (`NOR40072216`) seit 1. Jänner 2006.
Die Funktionen zu §§ 119, 120, 121a, 121b und 122 antworten ab 1. Juli 2022, die zu § 121 ab 1. August 2024; davor `none`.

Zitate:
* **§ 119 NO:**
  * § 119 Abs 1 Satz 1: „Wird durch Urlaub, Krankheit oder Abwesenheit eines Notars die Substituierung notwendig, so ist auf Antrag der Notariatskammer vom Präsidenten des Gerichtshofs erster Instanz am Sitz der Kammer ein Notarsubstitut und bei Verwaisung der Amtsstelle, insbesondere durch Suspension, Amtsentsetzung, Tod, Amtsverzicht oder Übernahme einer Tätigkeit nach § 7 Abs. 1, ein Notariatssubstitut zu bestellen.“
  * § 119 Abs 1 Satz 2: „Zum Zweck der elektronischen Unterfertigung bei den Amtsgeschäften nach § 1 ist der Substitut verpflichtet, sich einer qualifizierten elektronischen Signatur (Art. 3 Z 12 eIDAS-VO) zu bedienen, die den Amtsgeschäften nach § 1 vorbehalten ist (elektronische Beurkundungssignatur des Substituten).“
  * § 119 Abs 1 Satz 3: „Der Substitut ist berechtigt, sich bei der Besorgung der Amtsgeschäfte nach § 5 einer qualifizierten elektronischen Signatur (Art. 3 Z 12 eIDAS-VO) als Substitut zu bedienen (elektronische Notarsignatur des Substituten).“
  * § 119 Abs 1 Satz 4: „§§ 13, 17 Abs. 1, 32 Abs. 3 und 41 Abs. 3 bis 5 sind in Ansehung dieser Signaturen sinngemäß anzuwenden.“
  * § 119 Abs 1 Satz 5: „Bei Notarsubstituten kann die Angabe des Amtssitzes im qualifizierten Zertifikat entfallen.“
  * § 119 Abs 1 Satz 6: „Der Amtssitz, auf den sich die Signaturberechtigung bezieht, muss jedoch aus dem elektronischen Verzeichnis für die Beurkundungs- und Notarsignaturen ersichtlich sein.“
  * § 119 Abs 2: „Im Falle eines Urlaubes oder einer Krankheit hat der zu substituirende Notar, in anderen Fällen die Notariatskammer einen geeigneten Substituten in Vorschlag zu bringen.“
  * § 119 Abs 3 Satz 1: „Als Substitut ist ein Notar desselben Kammersprengels zu bestellen; es kann jedoch auch ein geeigneter Notariatskandidat desselben Kammersprengels oder eine andere geeignete Person zum Substituten bestellt werden, wenn der Betreffende alle Erfordernisse zur Erlangung einer Notarstelle aufweist; hinsichtlich des Erfordernisses nach § 6 Abs. 1 Z 6 genügt jedoch für diese Person eine vierjährige praktische Verwendung nach § 6 Abs. 2, davon mindestens zwei Jahre als Notariatskandidat; nach § 6 Abs. 3 angerechnete Zeiten sind nicht zu berücksichtigen.“
  * § 119 Abs 3 Satz 2: „Eine mindestens zweijährige Verwendung als Notariatskandidat genügt, wenn sonst eine Substituierung nicht möglich oder die Bestellung eines anderen Substituten nicht angebracht wäre, doch bedarf die Bestellung in diesem Fall der Zustimmung des Bundesministers für Justiz.“
  * § 119 Abs 4: „Ist ein Substitut weder Notar noch Notariatskandidat, so gilt er für die Dauer der Ausübung der Substitution als Notariatskandidat und ist mit dem Zeitpunkt des Beginnes seiner Tätigkeit in das Verzeichnis der Notariatskandidaten einzutragen.“
* **§ 120 NO:**
  * § 120 Abs 1 Satz 1: „Auf Antrag der Notariatskammer ist ein von dem zu substituierenden Notar vorgeschlagener Notar oder Notariatskandidat (§ 119 Abs. 3) desselben Kammersprengels für alle während eines Kalenderjahres eintretenden Substitionsfälle im vorhinein zum Substituten zu bestellen (Dauersubstitut).“
  * § 120 Abs 1 Satz 2: „Die Bestellung einer Person zum Dauersubstituten für mehrere Notare und die Bestellung von zwei Dauersubstituten für einen Notar ist zulässig.“
  * § 120 Abs 1 Satz 3: „Es ist erforderlich, daß der vorgeschlagene Dauersubstitut schriftlich erklärt, mit seiner Bestellung einverstanden zu sein.“
  * § 120 Abs 2 Satz 1: „Der Dauersubstitut hat den Zeitpunkt des Beginnes seiner Amtstätigkeit und den Grund der Substitution, der Notar den Zeitpunkt der Wiederaufnahme seiner Amtstätigkeit unverzüglich dem Präsidenten des Gerichtshofes erster Instanz am Sitze der Kammer (§ 119 Abs. 1), dem Präsidenten des Gerichtshofes erster Instanz, in dessen Sprengel der Notar seinen Amtssitz hat, und der Notariatskammer schriftlich anzuzeigen.“
  * § 120 Abs 2 Satz 2: „Sofern es möglich ist, hat der Notar die Anzeige des Dauersubstituten, dieser die Anzeige des Notars mit zu unterschreiben.“
  * § 120 Abs 2 Satz 3: „Fehlt diese Unterschrift, so hat der Präsident des Gerichtshofes erster Instanz am Sitze der Kammer den Notar vom Beginn der Amtstätigkeit des Dauersubstituten, diesen von der Wiederaufnahme der Amtstätigkeit des Notars zu verständigen.“
  * § 120 Abs 2 Satz 4: „Die vorstehenden Sätze gelten nicht, wenn der Dauersubstitut mit dem zu substituierenden Notar eine Gesellschaft im Sinn der §§ 22 bis 29 eingegangen oder bei diesem Notariatskandidat ist.“
  * § 120 Abs 3 Satz 1: „Die Bestellung eines Dauersubstituten schließt die Bestellung eines anderen Substituten für einen bestimmten Substitutionsfall nicht aus, doch ist davon auch der Dauersubstitut zu verständigen.“
  * § 120 Abs 3 Satz 2: „Während der Zeit, für die ein anderer Substitut bestellt worden ist, ist es dem Dauersubstituten nicht gestattet, notarielle Amtshandlungen vorzunehmen, es sei denn, daß dies dringend notwendig ist, um die Partei vor Schaden zu bewahren.“
  * § 120 Abs 3 Satz 3: „Sind für einen Notar zwei Dauersubstituten bestellt, so dürfen diese nicht gleichzeitig als Substituten tätig werden.“
* **§ 121 NO:**
  * § 121 Abs 1: „Die Bestellung eines zum Dauersubstituten vorgeschlagenen Notars oder Notariatskandidaten, der alle Erfordernisse zur Erlangung einer Notarstelle erfüllt, hat ohne zeitliche Befristung zu erfolgen.“
  * § 121 Abs 2 Satz 1: „Ist der nach Abs. 1 zum Dauersubstituten bestellte Notariatskandidat außerdem bei dem zu substituierenden Notar angestellt oder dessen Partner, so ist er berechtigt, den Notar in Amtsgeschäften auch dann zu vertreten, wenn kein Substitutionsfall nach § 119 Abs. 1 vorliegt.“
  * § 121 Abs 2 Satz 2: „Dies setzt voraus, dass ein wichtiger Grund dafür vorliegt, warum der Notar die Amtshandlungen nicht selbst vornimmt.“
  * § 121 Abs 3: „§ 120 Abs. 2 und § 123 Abs. 5 sind auf Dauersubstituten nach Abs. 2 nicht anzuwenden.“
* **§ 121a NO:**
  * § 121a: „Wenn das Amt des Notars erlischt, hat der Dauersubstitut, bei zwei bestellten Dauersubstituten derjenige mit der längeren Dauer der praktischen Verwendung, seine Amtstätigkeit so lange fortzusetzen, bis der nach § 119 Abs. 1 bestellte Substitut das Amt angetreten hat.“
* **§ 121b NO:**
  * § 121b Satz 1: „Die Bestellung zum Dauersubstituten ist auf Antrag der Notariatskammer vom Präsidenten des Gerichtshofs erster Instanz am Sitz der Notariatskammer zu widerrufen.“
  * § 121b Satz 2: „Die Notariatskammer hat einen solchen Antrag jedenfalls zu stellen, wenn es der Notar oder Dauersubstitut verlangt.“
* **§ 122 NO:**
  * § 122 Abs 1 Satz 1: „Ein Substitut, der nicht Notar ist, muß vor dem Antritt seines Amtes die Angelobung vor dem Präsidenten des Gerichtshofes erster Instanz ablegen, von dem er bestellt worden ist, und seine Unterschrift in der erforderlichen Anzahl von Ausfertigungen vorlegen; beides entfällt, wenn er bereits früher einmal als Substitut angelobt wurde.“
  * § 122 Abs 1 Satz 2: „Er hat außerdem vor Antritt seines Amtes jedesmal das Bestehen der Haftpflichtversicherung (§ 30) nachzuweisen; der Dauersubstitut hat diesen Nachweis bloß vor seiner Bestellung (§ 120 Abs. 1) zu erbringen.“
  * § 122 Abs 2 Satz 1: „Der Präsident des Gerichtshofes erster Instanz hat den Tag zu bestimmen, an dem der Substitut sein Amt anzutreten hat, oder das Kalenderjahr zu bezeichnen, für das der Dauersubstitut (§ 120) bestellt wird.“
  * § 122 Abs 2 Satz 2: „Davon sind die Notariatskammer und der Gerichtshof erster Instanz zu verständigen, in dessen Sprengel der zu substituierende Notar seinen Amtssitz hat; dieser Verständigung ist eine Ausfertigung der Unterschrift des Substituten anzuschließen, falls er nicht Notar ist.“
  * § 122 Abs 2 Satz 3: „Dem Substituten ist ein Bestellungsdekret auszufolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §119` (Justiz, 2 Rechtssätze), `NO §120` (1), `NO §121`, `§121a`, `§121b`, `§122` (je 0, Rechtssätze); Suchwort ‚Dauersubstitut‘ (1 Rechtssatz) und ‚Notarsubstitut‘ (Volltext Justiz, 67 Treffer, die ersten 50 gezeigt, drei davon gelesen).
* **RS0019386** (`ECLI:AT:OGH0002:1987:RS0019386`): »Substitut gemäß § 119 NO ist nicht etwa ein Substitut nach § 1010 ABGB, für den der Notar allenfalls für culpa in eligendo haften würde (vgl SZ 40/68), sondern ein amtlich bestellter "Ersatzmann", gleichsam ein Notar "auf Zeit" oder "auf Widerruf"«.
* **RS0029470** (`ECLI:AT:OGH0002:1993:RS0029470`): Betreuung durch zu Dauersubstituten bestellte angestellte Kandidaten, während der Notar nicht verhindert ist, »ist haftungsrechtlich nicht anders zu beurteilen als eine solche Tätigkeit von nicht zu Notarsubstituten bestellten Notariatskanditaten«; dafür haftet der Notar nach § 1313a ABGB. Gerechnet in `NO.SubstitutWirkung`.
* RS0105747 (§ 119, 1952): zur Einrechnung der Praxiszeit; frühere Fassung, nicht angewandt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 120 Abs 1 Satz 2 erlaubt zwei Dauersubstituten für einen Notar, zu einem dritten sagt der Text nichts: ‚nicht geregelt‘.
* § 121a: Haben zwei Dauersubstituten gleich lange praktische Verwendung, ist nicht geregelt, wer fortfährt.

## Befunde

* Ob ein Notar- oder Notariatssubstitut bestellt wird, folgt aus der Lage: Verhinderung (Urlaub, Krankheit, Abwesenheit) oder Verwaisung (`art_nach_lage_119`).
* Wer als ungeeignet feststeht, ist ausgeschlossen. Ohne alle Erfordernisse zur Notarstelle kann nur ein Notar substituieren; mit vier Jahren praktischer Verwendung, davon zwei als Kandidat, auch ein Kandidat oder eine andere Person, mit zwei Jahren als Kandidat nur im Ausnahmefall mit Zustimmung des Justizministers (`eignung_119`).

## Annahmen

* Verwendungszeiten in vollen Monaten; nach § 6 Abs 3 angerechnete Zeiten sind in diesen Zahlen nicht enthalten.
* Ob die übrigen Erfordernisse des § 6 (Z 1 bis 5 und 7) vorliegen, ist Wertung (`NO.Ernennung`).

## Nicht modelliert

* @nicht-modelliert 10001677/p119/abs1/satz4: Verweis (§§ 13, 17 Abs 1, 32 Abs 3, 41 Abs 3 bis 5 sinngemäß für die Signaturen).
* @nicht-modelliert 10001677/p122/abs2/satz3: Aushändigung des Bestellungsdekrets ohne Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 119 bis 122 NO (Substitutsarten, Eignung mit Verwendungszeiten, Dauersubstitut, Anzeige, Vertretung ohne Verhinderung, Fortführung, Antritt) | `eignung_119`, `art_nach_lage_119`, `dauersubstitut_handeln_120`

namespace AustrianLawLean.NO.Substitutenbestellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Der Anlass, aus dem der Notar nicht amtiert. -/
inductive Anlass119 where
  | urlaub
  | krankheit
  | abwesenheit
  | suspension
  | amtsentsetzung
  | tod
  | amtsverzicht
  | taetigkeit7
  /-- Ein anderer Verwaisungsgrund (‚insbesondere‘). -/
  | andereVerwaisung
  deriving DecidableEq, Repr

/-- Ist die Amtsstelle verwaist? -/
def Anlass119.verwaist : Anlass119 → Bool
  | .urlaub | .krankheit | .abwesenheit => false
  | _ => true

/-- Die Art des Substituten. -/
inductive Substitutsart where
  | notarsubstitut
  | notariatssubstitut
  deriving DecidableEq, Repr

/-- Die Art des Amtsgeschäfts, für das signiert wird. -/
inductive Geschaeftsart119 where
  | paragraph1
  | paragraph5
  deriving DecidableEq, Repr

/-- Ab wann die Funktionen zu § 119 antworten. -/
def ab119 (stichtag : Datum) : Bool := Datum.le ⟨2022, 7, 1⟩ stichtag

/-- § 119 Abs 1 Satz 1 NO: Welcher Substitut ist zu bestellen? Bei Urlaub, Krankheit, Abwesenheit nur, wenn die Substituierung notwendig wird; bei
    Verwaisung immer. Die Bestellung erfolgt auf Antrag der Kammer durch den Präsidenten des Gerichtshofs erster Instanz.
    @key 10001677/p119/abs1/satz1 -/
def substitutsart119 (stichtag : Datum) (a : Anlass119) (notwendig : Wertung) : Option (Wertung × Substitutsart) :=
  if !ab119 stichtag then none
  else if a.verwaist then some (.ja, .notariatssubstitut) else some (notwendig, .notarsubstitut)

/-- § 119 Abs 1 Satz 2 und 3 NO: die elektronischen Signaturen des Substituten. Ergebnis: (Pflicht zur Beurkundungssignatur, Recht auf die Notarsignatur).
    Satz 2 gilt für die Amtsgeschäfte nach § 1, Satz 3 für die nach § 5.
    @key 10001677/p119/abs1/satz2
    @key 10001677/p119/abs1/satz3 -/
def signaturen119 (stichtag : Datum) (geschaeftNach : Geschaeftsart119) : Option (Wertung × Wertung) :=
  if !ab119 stichtag then none
  else some (match geschaeftNach with | .paragraph1 => (.ja, .offen) | .paragraph5 => (.offen, .ja))

/-- § 119 Abs 1 Satz 5 und 6 NO: Kann die Angabe des Amtssitzes im Zertifikat entfallen? Nur für den Notarsubstituten ist es angeordnet; der Amtssitz muss
    aber im Verzeichnis ersichtlich sein.
    @key 10001677/p119/abs1/satz5
    @key 10001677/p119/abs1/satz6 -/
def amtssitzImZertifikatEntbehrlich119 (stichtag : Datum) (a : Substitutsart) : Option Wertung :=
  if !ab119 stichtag then none else some (if a = .notarsubstitut then .ja else .offen)

/-- § 119 Abs 2 NO: Wer schlägt den Substituten vor?
    @key 10001677/p119/abs2 -/
def vorschlagendeStelle119 (stichtag : Datum) (a : Anlass119) : Option String :=
  if !ab119 stichtag then none
  else if a = .urlaub ∨ a = .krankheit then some "Notar" else some "Notariatskammer"

/-- Die Person, die substituieren soll. -/
structure Kandidatur119 where
  istNotar : Bool
  selberKammersprengel : Bool
  geeignet : Wertung := .offen
  /-- § 6 Abs 1 ohne Z 6. -/
  uebrigeErfordernisse : Wertung := .offen
  /-- Praktische Verwendung nach § 6 Abs 2 in Monaten (ohne Anrechnungen nach Abs 3). -/
  verwendung : Nat
  /-- Davon als Notariatskandidat. -/
  alsKandidat : Nat
  /-- Sonst keine Substituierung möglich oder die Bestellung eines anderen nicht angebracht. -/
  ausnahmefall : Wertung := .offen

/-- Ergebnis der Eignung. -/
inductive Eignung119 where
  | zulaessig
  /-- Nur mit Zustimmung des Bundesministers für Justiz (§ 119 Abs 3 Satz 2). -/
  | zulaessigNurMitZustimmung
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 119 Abs 2 und 3 NO: Darf diese Person zum Substituten bestellt werden? Vorzuschlagen ist ein ‚geeigneter Substitut‘ (Abs 2): wer als ungeeignet
    feststeht, ist ausgeschlossen, auch als Notar.
    @key 10001677/p119/abs2
    @key 10001677/p119/abs3/satz1
    @key 10001677/p119/abs3/satz2 -/
def eignung119 (stichtag : Datum) (k : Kandidatur119) : Option Eignung119 :=
  if !ab119 stichtag then none
  else some (
    if !k.selberKammersprengel then .ausgeschlossen
    else if k.geeignet = .nein then .ausgeschlossen
    else if k.istNotar then (if k.geeignet = .ja then .zulaessig else .offen)
    else match Wertung.und k.geeignet k.uebrigeErfordernisse with
      | .nein => .ausgeschlossen
      | w =>
        if 48 ≤ k.verwendung && 24 ≤ k.alsKandidat then (if w = .ja then .zulaessig else .offen)
        else if 24 ≤ k.alsKandidat then
          match Wertung.und w k.ausnahmefall with
          | .ja => .zulaessigNurMitZustimmung
          | .nein => .ausgeschlossen
          | .offen => .offen
        else .ausgeschlossen)

/-- § 119 Abs 4 NO: Gilt der Substitut für die Dauer als Notariatskandidat (und ist ab Beginn einzutragen)?
    @key 10001677/p119/abs4 -/
def giltAlsKandidat119 (stichtag : Datum) (istNotar istKandidat : Bool) : Option Bool :=
  if !ab119 stichtag then none else some (!istNotar && !istKandidat)

/-- Der Antrag auf Dauersubstitution. -/
structure Dauerantrag120 where
  antragDerKammer : Bool
  vorgeschlagenVomNotar : Bool
  /-- Notar oder Notariatskandidat nach § 119 Abs 3 desselben Sprengels. -/
  geeignet : Wertung := .offen
  schriftlichEinverstanden : Bool
  /-- Schon bestellte Dauersubstituten dieses Notars. -/
  bereitsBestellt : Nat

/-- § 120 Abs 1 NO: Kann der Dauersubstitut bestellt werden? Mehr als zwei Dauersubstituten für einen Notar sind nicht geregelt (`offen`).
    @key 10001677/p120/abs1/satz1
    @key 10001677/p120/abs1/satz2
    @key 10001677/p120/abs1/satz3 -/
def dauersubstitutZulaessig120 (stichtag : Datum) (a : Dauerantrag120) : Option Wertung :=
  if !ab119 stichtag then none
  else some (
    if !a.antragDerKammer || !a.vorgeschlagenVomNotar || !a.schriftlichEinverstanden then .nein
    else if a.geeignet = .nein then .nein
    else if 2 ≤ a.bereitsBestellt then .offen
    else a.geeignet)

/-- § 120 Abs 2 NO: Muss Beginn und Wiederaufnahme angezeigt werden? Nicht, wenn der Dauersubstitut Partner (§§ 22 bis 29) oder Kandidat dieses Notars ist
    (Satz 4).
    @key 10001677/p120/abs2/satz4 -/
def anzeigePflicht120 (stichtag : Datum) (partner kandidatDiesesNotars : Bool) : Option Bool :=
  if !ab119 stichtag then none else some (!(partner || kandidatDiesesNotars))

/-- Wer anzeigt. -/
inductive Anzeigender120 where
  | dauersubstitut
  | notar
  deriving DecidableEq, Repr

/-- Eine Anzeige des § 120 Abs 2 Satz 1. -/
structure Anzeige120 where
  von : Anzeigender120
  inhalt : List String
  unverzueglich : Bool
  schriftlich : Bool
  empfaenger : List String
  deriving DecidableEq, Repr

/-- Die drei Empfänger. -/
def empfaenger120 : List String :=
  ["Präsident des Gerichtshofs erster Instanz am Sitz der Kammer", "Präsident des Gerichtshofs erster Instanz im Sprengel des Amtssitzes des Notars",
    "Notariatskammer"]

/-- § 120 Abs 2 Satz 1 und 4 NO: Welche Anzeigen sind zu machen? Beginn und Grund durch den Dauersubstituten, Wiederaufnahme durch den Notar, unverzüglich
    und schriftlich an drei Stellen; keine, wenn der Dauersubstitut Partner oder Kandidat dieses Notars ist.
    @key 10001677/p120/abs2/satz1 -/
def anzeigen120 (stichtag : Datum) (partner kandidatDiesesNotars : Bool) : Option (List Anzeige120) :=
  (anzeigePflicht120 stichtag partner kandidatDiesesNotars).map (fun p =>
    if p then
      [⟨.dauersubstitut, ["Zeitpunkt des Beginns der Amtstätigkeit", "Grund der Substitution"], true, true, empfaenger120⟩,
       ⟨.notar, ["Zeitpunkt der Wiederaufnahme der Amtstätigkeit"], true, true, empfaenger120⟩]
    else [])

/-- § 120 Abs 2 Satz 2 und 3 NO: Verständigt der Präsident (den anderen Teil), weil die Mitunterschrift fehlt? Nur, wo anzuzeigen ist; die Unterschrift ist
    ‚sofern es möglich ist‘ zu leisten.
    @key 10001677/p120/abs2/satz2
    @key 10001677/p120/abs2/satz3 -/
def verstaendigungDurchPraesident120 (stichtag : Datum) (partner kandidatDiesesNotars mitunterschrieben : Bool) : Option Bool :=
  (anzeigePflicht120 stichtag partner kandidatDiesesNotars).map (fun p => p && !mitunterschrieben)

/-- Die Lage, in der ein Dauersubstitut handeln will. -/
structure Dauerlage120 where
  /-- Für diesen Substitutionsfall ist ein anderer Substitut bestellt. -/
  andererBestellt : Bool
  /-- Dringend notwendig, um die Partei vor Schaden zu bewahren. -/
  dringend : Wertung := .offen
  /-- Der zweite Dauersubstitut ist gleichzeitig als Substitut tätig. -/
  zweiterTaetig : Bool

/-- § 120 Abs 3 NO: Darf der Dauersubstitut notarielle Amtshandlungen vornehmen, soweit Abs 3 etwas sagt? `ja` heißt: Abs 3 steht nicht entgegen.
    @key 10001677/p120/abs3/satz2
    @key 10001677/p120/abs3/satz3 -/
def dauersubstitutDarf120 (stichtag : Datum) (l : Dauerlage120) : Option Wertung :=
  if !ab119 stichtag then none
  else some (
    if l.zweiterTaetig then .nein
    else if l.andererBestellt then l.dringend else .ja)

/-- § 120 Abs 3 Satz 1 NO: Wer ist von der Bestellung eines anderen Substituten für einen Substitutionsfall ‚auch‘ zu verständigen? Die Bestellung des anderen
    bleibt möglich.
    @key 10001677/p120/abs3/satz1 -/
def zusaetzlichZuVerstaendigen120 (stichtag : Datum) (dauersubstitutBestellt : Bool) : Option (List String) :=
  if !ab119 stichtag then none else some (if dauersubstitutBestellt then ["Dauersubstitut"] else [])

/-- Die Dauer der Bestellung zum Dauersubstituten. -/
inductive Dauer121 where
  | unbefristet
  | kalenderjahr
  | offen
  deriving DecidableEq, Repr

/-- § 121 Abs 1 NO: unbefristet, wenn alle Erfordernisse zur Notarstelle erfüllt sind; sonst gilt die Bestellung für das Kalenderjahr (§ 120 Abs 1).
    @key 10001677/p121/abs1 -/
def dauer121 (stichtag : Datum) (alleErfordernisse : Wertung) : Option Dauer121 :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none
  else some (match alleErfordernisse with | .ja => .unbefristet | .nein => .kalenderjahr | .offen => .offen)

/-- § 121 Abs 2 NO: Darf der Dauersubstitut den Notar ohne Substitutionsfall vertreten? Nur der nach Abs 1 bestellte Kandidat, der angestellt oder Partner
    ist, und nur bei wichtigem Grund.
    @key 10001677/p121/abs2/satz1
    @key 10001677/p121/abs2/satz2 -/
def vertretungOhneFall121 (stichtag : Datum) (kandidatNachAbs1 angestelltOderPartner : Bool) (wichtigerGrund : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none
  else some (if kandidatNachAbs1 && angestelltOderPartner then wichtigerGrund else .nein)

/-- § 121 Abs 3 NO: Welche Vorschriften sind auf den nach Abs 2 vertretenden Dauersubstituten nicht anzuwenden? Zu anderen Fällen sagt Abs 3 nichts (leere Liste).
    @key 10001677/p121/abs3 -/
def nichtAnzuwenden121 (stichtag : Datum) (nachAbs2 : Bool) : Option (List String) :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none else some (if nachAbs2 then ["§ 120 Abs 2", "§ 123 Abs 5"] else [])

/-- Wer die Tätigkeit fortsetzt. -/
inductive Fortfuehrung121a where
  /-- Der Substitut nach § 119 Abs 1 hat das Amt angetreten. -/
  | nichtNoetig
  | erster
  | zweiter
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 121a NO: Wer führt nach Erlöschen des Amtes die Tätigkeit fort, bis der Substitut nach § 119 Abs 1 das Amt antritt? Bei zweien der mit der längeren
    praktischen Verwendung; Gleichstand ist nicht geregelt.
    @key 10001677/p121a/t1 -/
def fortfuehrung121a (stichtag : Datum) (substitutGekommen : Bool) (erster : Nat) (zweiter : Option Nat) : Option Fortfuehrung121a :=
  if !ab119 stichtag then none
  else if substitutGekommen then some .nichtNoetig
  else match zweiter with
    | none => some .erster
    | some z => if z < erster then some .erster else if erster < z then some .zweiter else some .nichtGeregelt

/-- § 121b NO: Muss die Kammer den Widerruf der Dauerbestellung beantragen? Jedenfalls, wenn Notar oder Dauersubstitut es verlangt (Satz 2); sonst sagt Satz 2
    nichts. Der Widerruf selbst obliegt auf Antrag dem Präsidenten.
    @key 10001677/p121b/t1/satz1
    @key 10001677/p121b/t1/satz2 -/
def antragPflicht121b (stichtag : Datum) (notarVerlangt substitutVerlangt : Bool) : Option Wertung :=
  if !ab119 stichtag then none else some (if notarVerlangt || substitutVerlangt then .ja else .offen)

/-- Eine Pflicht vor dem Antritt. -/
inductive Antrittspflicht122 where
  | angelobung
  | unterschriftsproben
  | versicherungsnachweis
  deriving DecidableEq, Repr

/-- Ergebnis zu den Pflichten vor Antritt. -/
inductive Antritt122 where
  | pflichten (liste : List Antrittspflicht122)
  /-- Der Substitut ist selbst Notar: dazu sagt Abs 1 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 122 Abs 1 NO: Pflichten eines Substituten, der nicht Notar ist, vor Antritt: Angelobung und Unterschriften entfallen nach früherer Angelobung; der
    Versicherungsnachweis ist jedes Mal fällig, beim Dauersubstituten nur vor der Bestellung. Zum Notar als Substitut sagt Satz 1 nichts.
    @key 10001677/p122/abs1/satz1
    @key 10001677/p122/abs1/satz2 -/
def pflichtenVorAntritt122 (stichtag : Datum) (istNotar schonAngelobt dauersubstitut schonBestellt : Bool) : Option Antritt122 :=
  if !ab119 stichtag then none
  else if istNotar then some .nichtGeregelt
  else some (.pflichten ((if schonAngelobt then [] else [.angelobung, .unterschriftsproben]) ++
    (if dauersubstitut && schonBestellt then [] else [.versicherungsnachweis])))

/-- § 122 Abs 2 NO: Der Präsident bestimmt den Antrittstag oder, beim Dauersubstituten, das Kalenderjahr; der Verständigung ist eine Unterschrift anzuschließen,
    wenn der Substitut nicht Notar ist.
    @key 10001677/p122/abs2/satz1
    @key 10001677/p122/abs2/satz2 -/
def bestellung122 (stichtag : Datum) (dauersubstitut istNotar : Bool) : Option (String × Bool) :=
  if !ab119 stichtag then none
  else some (if dauersubstitut then "Kalenderjahr" else "Antrittstag", !istNotar)

/-- Verhinderung führt zum Notarsubstituten, Verwaisung zum Notariatssubstituten; ohne Notwendigkeit bleibt offen, ob einer nötig ist. -/
theorem art_nach_lage_119 :
    substitutsart119 ⟨2026, 1, 1⟩ .urlaub .ja = some (.ja, .notarsubstitut) ∧ substitutsart119 ⟨2026, 1, 1⟩ .krankheit .nein = some (.nein, .notarsubstitut) ∧
    substitutsart119 ⟨2026, 1, 1⟩ .tod .nein = some (.ja, .notariatssubstitut) ∧ substitutsart119 ⟨2026, 1, 1⟩ .suspension .offen = some (.ja, .notariatssubstitut) ∧
    substitutsart119 ⟨2026, 1, 1⟩ .abwesenheit .offen = some (.offen, .notarsubstitut) ∧ substitutsart119 ⟨2022, 6, 30⟩ .urlaub .ja = none ∧
    Anlass119.verwaist .amtsentsetzung = true ∧ Anlass119.verwaist .amtsverzicht = true ∧ Anlass119.verwaist .taetigkeit7 = true ∧ Anlass119.verwaist .andereVerwaisung = true ∧
    vorschlagendeStelle119 ⟨2026, 1, 1⟩ .urlaub = some "Notar" ∧ vorschlagendeStelle119 ⟨2026, 1, 1⟩ .krankheit = some "Notar" ∧
    vorschlagendeStelle119 ⟨2026, 1, 1⟩ .abwesenheit = some "Notariatskammer" ∧ vorschlagendeStelle119 ⟨2026, 1, 1⟩ .tod = some "Notariatskammer" := by
  decide

/-- Kandidat mit vier Jahren, davon zwei als Kandidat: zulässig; nur zwei Jahre: nur im Ausnahmefall mit Zustimmung; ein geeigneter Notar des
    Sprengels immer, ein ungeeigneter nie. -/
theorem eignung_119 :
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .ja, 48, 24, .nein⟩ = some .zulaessig ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .ja, 47, 24, .ja⟩ = some .zulaessigNurMitZustimmung ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .ja, 47, 24, .nein⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .ja, 48, 23, .ja⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .ja, 23, 23, .ja⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .offen, .ja, 48, 24, .nein⟩ = some .offen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨false, true, .ja, .nein, 60, 30, .ja⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨true, true, .nein, .nein, 0, 0, .nein⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨true, true, .ja, .nein, 0, 0, .nein⟩ = some .zulaessig ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨true, true, .offen, .ja, 48, 24, .nein⟩ = some .offen ∧
    eignung119 ⟨2026, 1, 1⟩ ⟨true, false, .ja, .ja, 100, 100, .ja⟩ = some .ausgeschlossen ∧
    eignung119 ⟨2022, 6, 30⟩ ⟨true, true, .ja, .ja, 100, 100, .ja⟩ = none := by
  decide

/-- Signaturen: Pflicht für die Amtsgeschäfte nach § 1, Recht für die nach § 5; der Amtssitz im Zertifikat ist nur beim Notarsubstituten ausdrücklich entbehrlich. -/
theorem signaturen_119 :
    signaturen119 ⟨2026, 1, 1⟩ .paragraph1 = some (.ja, .offen) ∧ signaturen119 ⟨2026, 1, 1⟩ .paragraph5 = some (.offen, .ja) ∧
    signaturen119 ⟨2022, 6, 30⟩ .paragraph1 = none ∧
    amtssitzImZertifikatEntbehrlich119 ⟨2026, 1, 1⟩ .notarsubstitut = some .ja ∧ amtssitzImZertifikatEntbehrlich119 ⟨2026, 1, 1⟩ .notariatssubstitut = some .offen ∧
    giltAlsKandidat119 ⟨2026, 1, 1⟩ false false = some true ∧ giltAlsKandidat119 ⟨2026, 1, 1⟩ true false = some false ∧
    giltAlsKandidat119 ⟨2026, 1, 1⟩ false true = some false := by
  decide

/-- Dauerbestellung: schriftliches Einverständnis nötig; ein dritter ist nicht geregelt. -/
theorem dauerantrag_120 :
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .ja, true, 0⟩ = some .ja ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .ja, true, 1⟩ = some .ja ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .ja, true, 2⟩ = some .offen ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .ja, false, 0⟩ = some .nein ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨false, true, .ja, true, 0⟩ = some .nein ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, false, .ja, true, 0⟩ = some .nein ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .nein, true, 0⟩ = some .nein ∧
    dauersubstitutZulaessig120 ⟨2026, 1, 1⟩ ⟨true, true, .offen, true, 0⟩ = some .offen := by
  decide

/-- Anzeige entfällt bei Partner oder eigenem Kandidaten; fehlt die Mitunterschrift, verständigt der Präsident. -/
theorem anzeige_120 :
    anzeigePflicht120 ⟨2026, 1, 1⟩ false false = some true ∧ anzeigePflicht120 ⟨2026, 1, 1⟩ true false = some false ∧
    anzeigePflicht120 ⟨2026, 1, 1⟩ false true = some false ∧
    verstaendigungDurchPraesident120 ⟨2026, 1, 1⟩ false false false = some true ∧ verstaendigungDurchPraesident120 ⟨2026, 1, 1⟩ false false true = some false ∧
    verstaendigungDurchPraesident120 ⟨2026, 1, 1⟩ true false false = some false ∧ zusaetzlichZuVerstaendigen120 ⟨2026, 1, 1⟩ true = some ["Dauersubstitut"] ∧
    zusaetzlichZuVerstaendigen120 ⟨2026, 1, 1⟩ false = some [] ∧
    (anzeigen120 ⟨2026, 1, 1⟩ false false).map (fun l => l.map (fun a => (a.von, a.inhalt.length, a.unverzueglich, a.schriftlich, a.empfaenger.length)))
      = some [(.dauersubstitut, 2, true, true, 3), (.notar, 1, true, true, 3)] ∧
    anzeigen120 ⟨2026, 1, 1⟩ true false = some [] ∧ anzeigen120 ⟨2026, 1, 1⟩ false true = some [] ∧ anzeigen120 ⟨2022, 6, 30⟩ false false = none := by
  decide

/-- Ein anderer Substitut sperrt den Dauersubstituten bis auf den Notfall; zwei Dauersubstituten dürfen nie gleichzeitig. -/
theorem dauersubstitut_handeln_120 :
    dauersubstitutDarf120 ⟨2026, 1, 1⟩ ⟨true, .nein, false⟩ = some .nein ∧ dauersubstitutDarf120 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ = some .ja ∧
    dauersubstitutDarf120 ⟨2026, 1, 1⟩ ⟨false, .nein, false⟩ = some .ja ∧ dauersubstitutDarf120 ⟨2026, 1, 1⟩ ⟨false, .ja, true⟩ = some .nein ∧
    dauersubstitutDarf120 ⟨2022, 6, 30⟩ ⟨false, .ja, false⟩ = none := by
  decide

/-- Ohne Verhinderung darf nur der angestellte oder partnerschaftliche Kandidat nach Abs 1, und nur aus wichtigem Grund. -/
theorem vertretung_ohne_fall_121 :
    vertretungOhneFall121 ⟨2026, 1, 1⟩ true true .ja = some .ja ∧ vertretungOhneFall121 ⟨2026, 1, 1⟩ true true .nein = some .nein ∧
    vertretungOhneFall121 ⟨2026, 1, 1⟩ true false .ja = some .nein ∧ vertretungOhneFall121 ⟨2026, 1, 1⟩ false true .ja = some .nein ∧
    vertretungOhneFall121 ⟨2024, 7, 31⟩ true true .ja = none ∧ nichtAnzuwenden121 ⟨2026, 1, 1⟩ true = some ["§ 120 Abs 2", "§ 123 Abs 5"] ∧ nichtAnzuwenden121 ⟨2026, 1, 1⟩ false = some [] ∧
    dauer121 ⟨2026, 1, 1⟩ .ja = some .unbefristet ∧ dauer121 ⟨2026, 1, 1⟩ .nein = some .kalenderjahr ∧ dauer121 ⟨2026, 1, 1⟩ .offen = some .offen ∧
    dauer121 ⟨2024, 7, 31⟩ .ja = none := by
  decide

/-- Fortführung durch den mit der längeren Verwendung; ohne Dauersubstituten-Ende, Widerruf auf Verlangen. -/
theorem fortfuehrung_121a :
    fortfuehrung121a ⟨2026, 1, 1⟩ false 40 none = some .erster ∧ fortfuehrung121a ⟨2026, 1, 1⟩ false 40 (some 30) = some .erster ∧
    fortfuehrung121a ⟨2026, 1, 1⟩ false 30 (some 40) = some .zweiter ∧ fortfuehrung121a ⟨2026, 1, 1⟩ false 30 (some 30) = some .nichtGeregelt ∧
    fortfuehrung121a ⟨2026, 1, 1⟩ true 30 none = some .nichtNoetig ∧ fortfuehrung121a ⟨2022, 6, 30⟩ true 30 none = none ∧
    antragPflicht121b ⟨2026, 1, 1⟩ true false = some .ja ∧ antragPflicht121b ⟨2026, 1, 1⟩ false true = some .ja ∧ antragPflicht121b ⟨2026, 1, 1⟩ false false = some .offen := by
  decide

/-- Vor Antritt: beim ersten Mal Angelobung, Unterschriften und Nachweis; der bereits bestellte Dauersubstitut braucht keinen neuen Nachweis. -/
theorem antritt_122 :
    pflichtenVorAntritt122 ⟨2026, 1, 1⟩ false false false false = some (.pflichten [.angelobung, .unterschriftsproben, .versicherungsnachweis]) ∧
    pflichtenVorAntritt122 ⟨2026, 1, 1⟩ false true false false = some (.pflichten [.versicherungsnachweis]) ∧
    pflichtenVorAntritt122 ⟨2026, 1, 1⟩ false true true true = some (.pflichten []) ∧ pflichtenVorAntritt122 ⟨2026, 1, 1⟩ false true true false = some (.pflichten [.versicherungsnachweis]) ∧
    pflichtenVorAntritt122 ⟨2026, 1, 1⟩ true false false false = some .nichtGeregelt ∧ pflichtenVorAntritt122 ⟨2022, 6, 30⟩ false false false false = none ∧
    bestellung122 ⟨2026, 1, 1⟩ true false = some ("Kalenderjahr", true) ∧ bestellung122 ⟨2026, 1, 1⟩ false true = some ("Antrittstag", false) := by
  decide

/-- Die Stichtage: Vor der gelesenen Fassung keine Antwort, ab dem ersten Tag eine. -/
theorem stichtage_119 :
    ab119 ⟨2022, 7, 1⟩ = true ∧ ab119 ⟨2022, 6, 30⟩ = false ∧
    giltAlsKandidat119 ⟨2022, 6, 30⟩ false false = none ∧ anzeigePflicht120 ⟨2022, 6, 30⟩ false false = none ∧
    dauer121 ⟨2024, 7, 31⟩ .ja = none ∧ dauer121 ⟨2024, 8, 1⟩ .ja = some .unbefristet ∧
    vertretungOhneFall121 ⟨2024, 7, 31⟩ true true .ja = none ∧ vertretungOhneFall121 ⟨2024, 8, 1⟩ true true .ja = some .ja ∧
    nichtAnzuwenden121 ⟨2024, 7, 31⟩ true = none ∧ nichtAnzuwenden121 ⟨2024, 8, 1⟩ false = some [] := by
  decide

end AustrianLawLean.NO.Substitutenbestellung
