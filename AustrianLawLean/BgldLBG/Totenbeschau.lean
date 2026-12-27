import AustrianLawLean.BgldLBG.Grab

/-!
# Burgenländisches Leichen- und Bestattungswesengesetz 2019: Totenbeschau, Obduktion und Eingriffe

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Leichen- und Bestattungswesengesetz 2019, LGBl.Nr. 76/2018, Gesetzesnummer 20001189, Fassung
vom 27. Dezember 2026, CC BY 4.0. §§ 1 bis 3, 5 bis 9, 11 bis 16 (`LBG40020384`, `LBG40020385`, `LBG40020386`,
`LBG40020388`, `LBG40020389`, `LBG40020390`, `LBG40020391`, `LBG40020392`, `LBG40020394`, `LBG40020395`, `LBG40020396`,
`LBG40020397`, `LBG40020398`, `LBG40020399`), alle in Kraft seit 1. Jänner 2019.

**§ 1 Abs 1 Satz 2:** „Der Totenbeschau unterliegen auch Totgeburten, nicht jedoch Fehlgeburten im Sinne des § 8 des
Hebammengesetzes - HebG, BGBl. Nr. 310/1994, in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2018.“

**§ 11 Abs 3:** „Als nahe Angehörige sind die Ehegattin oder der Ehegatte, die eingetragene Partnerin oder der eingetragene
Partner, die Lebensgefährtin oder der Lebensgefährte, die volljährigen Kinder sowie die Eltern und Geschwister der oder des
Verstorbenen anzusehen, jedoch sind im Einzelfall in der Reihenfolge später Genannte nur dann heranzuziehen, wenn vorher
Genannte nicht vorhanden oder geschäftsunfähig sind oder wenn sie auf dieses Recht verzichten.“

## Geltungsbeginn

Alle Bestimmungen gelten seit 1. Jänner 2019 (§ 44 Abs 1). Jede Funktion sagt für Tage davor nichts (`none`).

## Rechnung (Lesarten)

* **§ 6 Abs 1:** ‚spätestens am nächsten Werktag‘ wird als Zahl der Werktage nach dem Todestag bis einschließlich des Tags der
  Beschau eingegeben (0: am Todestag). Ob der Samstag ein Werktag ist, entscheidet, wer die Zahl bildet.
* **§ 11 Abs 2:** Verlangt ist die Willenserklärung der verstorbenen Person ‚oder‘ das Einverständnis der nahen Angehörigen.
  Hat die Person die Obduktion abgelehnt, sagt der Text nicht, ob die Angehörigen sie überstimmen: `offen`.
* **§ 11 Abs 3:** Die Reihenfolge der nahen Angehörigen steht in `BgldLBG.Grab.berufen` und wird hier nicht wiederholt.

## Rechtsprechung

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`). Zu den hier modellierten Bestimmungen fand sich keine Entscheidung.

## Nicht modelliert

* § 1 Abs 2 (Zweck), § 2 Abs 2, 3, 5 und 6 (Stellvertretung, Bestellung, Gelöbnis), § 4 (Auskunftspflicht), § 6 Abs 2 (Inhalt der
  Feststellungen), § 7 Abs 3, § 8 Abs 1, § 9 Abs 2, § 10 (Aufsicht), § 11 Abs 1 (Verhältnis zu Bundes- und Anstaltsrecht),
  § 12 Abs 3 (Niederschrift).
* Wann jemand ‚in der Lage‘ ist, was ‚notwendige Fälle‘ und ‚zwingende Gründe‘ sind: Eingaben.
* Strafen: siehe `BgldLBG.Strafen`.
-/

-- Modultabelle: §§ 1 bis 3, 5 bis 9, 11 bis 16 Bgld. LBwG 2019 | `angehoerige_zuerst`, `befund_wartet_auf_freigabe`, `ohne_willen_und_einverstaendnis_nie`

namespace AustrianLawLean.BgldLBG.Totenbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldLBG.Grab (abInKraft inKraft)

/-- Womit sich die Totenbeschau befasst (§ 1 Abs 1). -/
inductive Fall where
  | leiche
  | totgeburt
  | fehlgeburt
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Ist eine Totenbeschau nötig? -/
def beschauPflicht (stichtag : Datum) (f : Fall) : Option Bool :=
  abInKraft stichtag <|
    match f with
    | .fehlgeburt => false
    | _ => true

/-- Wer beschaut (§ 2 Abs 1). -/
inductive Beschauer where
  | stadtarzt
  | gemeindearzt
  /-- § 2 Abs 1 Z 2 letzter Halbsatz: bestellte Ärzte in Orten ohne Ärzte im öffentlichen Dienst. -/
  | bestellt
  | prosektor
  | anstaltsarzt
  deriving DecidableEq, Repr

/-- § 2 Abs 1. `freistadt`: Eisenstadt oder Rust; `krankenhaus`: öffentliche Krankenanstalt, `prosektur`: mit Prosektur;
`nurPrivateAerzteBestellt`: Ort, an dem nur Ärzte außerhalb des öffentlichen Dienstes wohnen und diese bestellt sind. -/
def berufen (stichtag : Datum) (krankenhaus prosektur freistadt nurPrivateAerzteBestellt : Bool) : Option Beschauer :=
  abInKraft stichtag <|
    if krankenhaus then (if prosektur then .prosektor else .anstaltsarzt)
    else if freistadt then .stadtarzt
    else if nurPrivateAerzteBestellt then .bestellt
    else .gemeindearzt

/-- Wo der Tod eingetreten ist (§ 3 Abs 1). -/
inductive Sterbeort where
  | wohnung
  | anstalt
  | sonst
  deriving DecidableEq, Repr

inductive Anzeiger where
  | angehoerigeImHaushalt
  | mitbewohner
  | pflegeperson
  | wohnungsinhaber
  | hausbesitzer
  | hausverwalter
  | anstaltsleitung
  | ersterFinder
  | arztUndHebamme
  | arzt
  | hebamme
  deriving DecidableEq, Repr

/-- Die Reihenfolge des § 3 Abs 1 Z 1. -/
def haushaltsReihenfolge : List Anzeiger :=
  [.angehoerigeImHaushalt, .mitbewohner, .pflegeperson, .wohnungsinhaber, .hausbesitzer, .hausverwalter]

/-- § 3 Abs 1. `kann a`: vorhanden und zur unverzüglichen Anzeige in der Lage. -/
def anzeigepflichtig (stichtag : Datum) (ort : Sterbeort) (kann : Anzeiger → Bool) : Option (Option Anzeiger) :=
  abInKraft stichtag <|
    match ort with
    | .anstalt => some .anstaltsleitung
    | .wohnung => haushaltsReihenfolge.find? kann
    | .sonst => some .ersterFinder

/-- § 3 Abs 3: Bei Totgeburten zeigen die beigezogene Ärztin oder der Arzt und die Hebamme an, jede Person für sich; ohne
beide gilt Abs 1. -/
def anzeigepflichtigTotgeburt (stichtag : Datum) (ort : Sterbeort) (arzt hebamme : Bool) (kann : Anzeiger → Bool) :
    Option (Option Anzeiger) :=
  if arzt && hebamme then abInKraft stichtag (some .arztUndHebamme)
  else if arzt then abInKraft stichtag (some .arzt)
  else if hebamme then abInKraft stichtag (some .hebamme)
  else anzeigepflichtig stichtag ort kann

/-- § 3 Abs 2: Auf welchem Weg darf die Anzeige laufen? -/
inductive Weg where
  | unmittelbar
  | bestattungsunternehmen
  | gemeindeamt
  | polizei
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Gemeindeamt und Polizeiinspektion nur beim Auffinden einer Leiche. -/
def anzeigeWegZulaessig (stichtag : Datum) (w : Weg) (leicheAufgefunden : Bool) : Option Bool :=
  abInKraft stichtag <|
    match w with
    | .unmittelbar => true
    | .bestattungsunternehmen => true
    | .gemeindeamt => leicheAufgefunden
    | .polizei => leicheAufgefunden

/-- § 5 Abs 1 bis 3: Darf die Leiche vor der Totenbeschau vom Sterbeort abtransportiert werden? `verdacht`: gewaltsam
herbeigeführter Tod oder Verdacht auf fremdes Verschulden; `zwingend`: Wiederbelebung oder andere zwingende Gründe;
`notwendig` und `todFestgestellt`: die Voraussetzungen des Abs 2. -/
def abtransportZulaessig (stichtag : Datum) (verdacht zwingend notwendig todFestgestellt : Bool) : Option Bool :=
  abInKraft stichtag <|
    if verdacht then zwingend else notwendig && todFestgestellt

/-- § 6 Abs 1: `werktage` nach dem Todestag bis einschließlich des Tags der Beschau. -/
def beschauRechtzeitig (stichtag : Datum) (werktage : Nat) : Option Bool :=
  abInKraft stichtag (decide (werktage ≤ 1))

/-- Die Anzeige nach der Beschau (§ 7). -/
inductive Meldung where
  /-- Staatsanwaltschaft, Bezirksgericht oder Polizeiinspektion. -/
  | strafverfolgung
  | bezirksverwaltungsbehoerde
  | keine
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2. -/
def meldung (stichtag : Datum) (fremdverschulden ursacheEinwandfrei andereUmstaende : Bool) : Option Meldung :=
  abInKraft stichtag <|
    if fremdverschulden then .strafverfolgung
    else if !ursacheEinwandfrei || andereUmstaende then .bezirksverwaltungsbehoerde
    else .keine

/-- § 8 Abs 2: Darf der Totenbeschaubefund ausgestellt werden? -/
def befundAusstellbar (stichtag : Datum) (m : Meldung) (freigegeben : Bool) : Option Bool :=
  abInKraft stichtag <|
    match m with
    | .keine => true
    | _ => freigegeben

/-- Wer die Kosten der Totenbeschau trägt (§ 9 Abs 1): die Gemeinde des Sterbeortes. -/
def beschaukosten {G : Type} (stichtag : Datum) (sterbegemeinde : G) : Option G :=
  abInKraft stichtag sterbegemeinde

/-! ## §§ 11 bis 14: Obduktion -/

/-- Die Willenserklärung der verstorbenen Person. -/
inductive Wille where
  | dafuer
  | dagegen
  | keiner
  deriving DecidableEq, Repr

/-- § 11 Abs 2 (und §§ 15 Abs 2, 16 Abs 3): Liegt Willenserklärung oder Einverständnis vor? `angehoerige` ist das
Einverständnis der heranzuziehenden Angehörigen; `offen`, wenn sie sich nicht einig sind. -/
def grundlage (w : Wille) (angehoerige : Wertung) : Wertung :=
  match w with
  | .dafuer => .ja
  | .keiner => angehoerige
  | .dagegen => if angehoerige == .nein then .nein else .offen

/-- § 11 Abs 2: Darf obduziert werden? Die behördliche Anordnung braucht weder Wille noch Einverständnis, aber die
Totenbeschau und eine berechtigte Ärztin oder einen Arzt braucht jede Obduktion. -/
def obduktionZulaessig (stichtag : Datum) (beschauErfolgt aerztlichBerechtigt behoerdlichAngeordnet : Bool) (w : Wille)
    (angehoerige : Wertung) : Option Wertung :=
  abInKraft stichtag <|
    if !beschauErfolgt || !aerztlichBerechtigt then .nein
    else if behoerdlichAngeordnet then .ja
    else grundlage w angehoerige

/-- § 11 Abs 4 Satz 3: Wer unmittelbar vor dem Tod behandelt hat, darf nicht obduzieren. `true`: dieses Verbot greift
nicht. -/
def obduzentNichtAusgeschlossen (stichtag : Datum) (unmittelbarVorTodBehandelt : Bool) : Option Bool :=
  abInKraft stichtag (!unmittelbarVorTodBehandelt)

/-- § 12 Abs 2: Trägt die Gemeinde die Kosten der Überführung und der Raumnutzung? Nur bei behördlich angeordneter
Obduktion und ohne eigenen geeigneten Raum. -/
def gemeindeTraegtUeberfuehrung (stichtag : Datum) (behoerdlich eigenerRaum : Bool) : Option Bool :=
  abInKraft stichtag (behoerdlich && !eigenerRaum)

/-- § 13: Muss unterbrochen und die Behörde verständigt werden? -/
def unterbrechenPflicht (stichtag : Datum) (andereObduktionGeboten : Bool) : Option Bool :=
  abInKraft stichtag andereObduktionGeboten

/-! ## §§ 14 bis 16: Eingriffe, Einbalsamierung, Thanatopraxie -/

inductive Massnahme where
  | obduktion
  | teilEingriff
  | einbalsamierung
  | thanatopraxie
  deriving DecidableEq, Repr

/-- § 14: Gelten die Bestimmungen über Obduktionen sinngemäß? (§§ 15 und 16 sind ausgenommen.) -/
def obduktionsrechtGilt (stichtag : Datum) (m : Massnahme) : Option Bool :=
  abInKraft stichtag <|
    match m with
    | .obduktion | .teilEingriff => true
    | .einbalsamierung | .thanatopraxie => false

/-- § 15 Abs 1 und 2: Einbalsamierung durch Ausgebildete nach der Totenbeschau mit Grundlage. -/
def einbalsamierungZulaessig (stichtag : Datum) (ausgebildet beschauErfolgt : Bool) (w : Wille) (angehoerige : Wertung) :
    Option Wertung :=
  abInKraft stichtag <|
    if !ausgebildet || !beschauErfolgt then .nein else grundlage w angehoerige

/-- § 16 Abs 2 und 3: Thanatopraxie durch gewerberechtlich Befugte in geeigneten Räumen, nach der Totenbeschau, mit
Grundlage, beauftragt von nahen Angehörigen. -/
def thanatopraxieZulaessig (stichtag : Datum) (befugt geeigneterRaum beschauErfolgt auftragVonNahenAngehoerigen : Bool)
    (w : Wille) (angehoerige : Wertung) : Option Wertung :=
  abInKraft stichtag <|
    if !befugt || !geeigneterRaum || !beschauErfolgt || !auftragVonNahenAngehoerigen then .nein else grundlage w angehoerige

/-! ## Sätze -/

/-- § 3 Abs 1 Z 1: Wer später genannt ist, ist frei, solange die Angehörigen im Haushalt anzeigen können. -/
theorem angehoerige_zuerst (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (kann : Anzeiger → Bool)
    (ha : kann .angehoerigeImHaushalt = true) :
    anzeigepflichtig stichtag .wohnung kann = some (some .angehoerigeImHaushalt) := by
  simp [anzeigepflichtig, abInKraft, h, haushaltsReihenfolge, ha]

example : anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => true) = some (some .angehoerigeImHaushalt) :=
  angehoerige_zuerst _ (by decide) _ rfl

theorem anzeiger_faelle_bgld :
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a != .angehoerigeImHaushalt) = some (some .mitbewohner) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a == .pflegeperson || a == .wohnungsinhaber) = some (some .pflegeperson) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a == .hausbesitzer || a == .hausverwalter) = some (some .hausbesitzer) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a == .hausverwalter) = some (some .hausverwalter) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => false) = some none ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .anstalt (fun _ => true) = some (some .anstaltsleitung) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .sonst (fun _ => true) = some (some .ersterFinder) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .wohnung true true (fun _ => true) = some (some .arztUndHebamme) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .wohnung true false (fun _ => true) = some (some .arzt) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .anstalt false true (fun _ => true) = some (some .hebamme) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .anstalt false false (fun _ => true) = some (some .anstaltsleitung) ∧
    anzeigeWegZulaessig ⟨2026, 3, 1⟩ .polizei false = some false ∧ anzeigeWegZulaessig ⟨2026, 3, 1⟩ .polizei true = some true ∧
    anzeigeWegZulaessig ⟨2026, 3, 1⟩ .gemeindeamt false = some false ∧
    anzeigeWegZulaessig ⟨2026, 3, 1⟩ .bestattungsunternehmen false = some true ∧
    anzeigeWegZulaessig ⟨2026, 3, 1⟩ .unmittelbar false = some true := by decide

/-- § 1 Abs 1 und § 2 Abs 1. -/
theorem beschau_faelle_bgld :
    beschauPflicht ⟨2026, 1, 1⟩ .leiche = some true ∧ beschauPflicht ⟨2026, 1, 1⟩ .totgeburt = some true ∧
    beschauPflicht ⟨2026, 1, 1⟩ .fehlgeburt = some false ∧ beschauPflicht ⟨2018, 12, 31⟩ .leiche = none ∧
    berufen ⟨2026, 1, 1⟩ true true true true = some .prosektor ∧
    berufen ⟨2026, 1, 1⟩ true false false false = some .anstaltsarzt ∧
    berufen ⟨2026, 1, 1⟩ false false true true = some .stadtarzt ∧
    berufen ⟨2026, 1, 1⟩ false false false true = some .bestellt ∧
    berufen ⟨2026, 1, 1⟩ false false false false = some .gemeindearzt ∧
    abtransportZulaessig ⟨2026, 1, 1⟩ true false true true = some false ∧
    abtransportZulaessig ⟨2026, 1, 1⟩ true true false false = some true ∧
    abtransportZulaessig ⟨2026, 1, 1⟩ false false true true = some true ∧
    abtransportZulaessig ⟨2026, 1, 1⟩ false true true false = some false ∧
    abtransportZulaessig ⟨2026, 1, 1⟩ false true false true = some false ∧
    beschauRechtzeitig ⟨2026, 1, 1⟩ 1 = some true ∧ beschauRechtzeitig ⟨2026, 1, 1⟩ 2 = some false ∧
    beschaukosten ⟨2026, 1, 1⟩ "Oberwart" = some "Oberwart" := by decide

/-- § 7 und § 8 Abs 2: Nach jeder Anzeige wartet der Befund auf die Freigabe. -/
theorem befund_wartet_auf_freigabe (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (m : Meldung) (hm : m ≠ .keine) :
    befundAusstellbar stichtag m false = some false ∧ befundAusstellbar stichtag m true = some true := by
  cases m <;> simp_all [befundAusstellbar, abInKraft]

example : befundAusstellbar ⟨2026, 1, 1⟩ .strafverfolgung false = some false :=
  (befund_wartet_auf_freigabe _ (by decide) _ (by decide)).1

theorem meldung_faelle_bgld :
    meldung ⟨2026, 1, 1⟩ true true false = some .strafverfolgung ∧
    meldung ⟨2026, 1, 1⟩ false false false = some .bezirksverwaltungsbehoerde ∧
    meldung ⟨2026, 1, 1⟩ false true true = some .bezirksverwaltungsbehoerde ∧
    meldung ⟨2026, 1, 1⟩ false true false = some .keine ∧
    befundAusstellbar ⟨2026, 1, 1⟩ .keine false = some true := by decide

/-- § 11 Abs 2: Ohne Willenserklärung und ohne Einverständnis darf nicht obduziert werden, wenn keine Behörde anordnet. -/
theorem ohne_willen_und_einverstaendnis_nie (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (b a : Bool) :
    obduktionZulaessig stichtag b a false .keiner .nein = some .nein := by
  cases b <;> cases a <;> simp [obduktionZulaessig, abInKraft, h, grundlage]

example : obduktionZulaessig ⟨2026, 1, 1⟩ true true false .keiner .nein = some .nein :=
  ohne_willen_und_einverstaendnis_nie _ (by decide) _ _

theorem obduktion_faelle_bgld :
    obduktionZulaessig ⟨2026, 1, 1⟩ true true true .dagegen .nein = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ false true true .dafuer .ja = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true false true .dafuer .ja = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true true false .dafuer .nein = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true true false .keiner .ja = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true true false .keiner .offen = some .offen ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true true false .dagegen .ja = some .offen ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ true true false .dagegen .nein = some .nein := by decide

/-- §§ 11 bis 16 an Beispielen. -/
theorem eingriffe_faelle_bgld :
    obduzentNichtAusgeschlossen ⟨2026, 1, 1⟩ true = some false ∧ obduzentNichtAusgeschlossen ⟨2026, 1, 1⟩ false = some true ∧
    gemeindeTraegtUeberfuehrung ⟨2026, 1, 1⟩ true false = some true ∧
    gemeindeTraegtUeberfuehrung ⟨2026, 1, 1⟩ true true = some false ∧
    gemeindeTraegtUeberfuehrung ⟨2026, 1, 1⟩ false false = some false ∧
    unterbrechenPflicht ⟨2026, 1, 1⟩ true = some true ∧ unterbrechenPflicht ⟨2026, 1, 1⟩ false = some false ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .obduktion = some true ∧ obduktionsrechtGilt ⟨2026, 1, 1⟩ .teilEingriff = some true ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .einbalsamierung = some false ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .thanatopraxie = some false ∧
    einbalsamierungZulaessig ⟨2026, 1, 1⟩ true true .dafuer .nein = some .ja ∧
    einbalsamierungZulaessig ⟨2026, 1, 1⟩ false true .dafuer .ja = some .nein ∧
    einbalsamierungZulaessig ⟨2026, 1, 1⟩ true false .dafuer .ja = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true true true true .keiner .ja = some .ja ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ false true true true .dafuer .ja = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true false true true .dafuer .ja = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true true false true .dafuer .ja = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true true true false .dafuer .ja = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true true true true .keiner .nein = some .nein := by decide

end AustrianLawLean.BgldLBG.Totenbeschau
