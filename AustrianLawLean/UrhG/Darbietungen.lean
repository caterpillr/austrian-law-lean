import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Ausübende Künstler: Begriff, geistige Interessen, Verwertungsrechte, Film, Ensembles (§§ 66 bis 70 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 66 (`NOR40173327`), § 67 (`NOR40173328`),
§ 68 (`NOR40241413`), § 69 (`NOR40241414`), § 70 (`NOR40173331`).

Ergänzend gelesen: § 116 Abs 5, Abs 9 und Abs 16, § 16 Abs 3, Art IV Abs 2 UrhG-Novelle 2005 (BGBl I Nr 22/2006, Übergang zu § 69 Abs 1), § 67 in der Fassung vom 1. Jänner 2013 (`NOR12038416`, historisch) und § 31.

* **Ausübende (§ 66):** Wer ein Werk vorträgt, aufführt oder künstlerisch mitwirkt, auch wenn das Werk selbst nicht geschützt ist.
* **Geistige Interessen (§ 67):** Nennung, Schutz vor rufschädigender Wiedergabe; enden nicht vor dem Tod.
* **Verwertungsrechte (§ 68):** Aufnehmen, vervielfältigen, verbreiten, zur Verfügung stellen, senden, außerhalb des Saales wiedergeben; fünfzig Jahre, bei Tonträgern siebzig.
* **Film (§ 69):** Die Verwertungsrechte stehen dem Filmhersteller zu.
* **Ensembles (§ 70):** Ein gemeinsamer Vertreter.

* **Geltung:** Heutige Fassung; §§ 68 und 69 in dieser Fassung seit 1. Jänner 2022, §§ 66, 67 und 70 seit 1. Oktober 2015. Die Fristen werden ab dem Jahr der Darbietung mit den
  Übergangsregeln des § 116 Abs 5 gerechnet; ältere Fassungen sind sonst nicht geprüft. Wer überhaupt geschützt ist (Staatsangehörigkeit, Ort der Darbietung; §§ 97 bis 99c), ist nicht gerechnet; freie
  Nutzungen stehen in `UrhG.DarbietungenFrei`.

Zitate:
* **§ 66 UrhG:** „Ausübender Künstler im Sinn dieses Bundesgesetzes ist, wer ein Werk vorträgt, aufführt, auf eine andere Weise darbietet oder an einer solchen
  Darbietung künstlerisch mitwirkt, und zwar unabhängig davon, ob das dargebotene Werk den urheberrechtlichen Schutz dieses Bundesgesetzes genießt oder nicht.“
* **§ 67 Abs 2 UrhG:** „Eine Darbietung darf weder auf eine Art, die sie der Öffentlichkeit zugänglich macht, benutzt noch zum Zweck der Verbreitung vervielfältigt
  werden, wenn sie mit solchen Änderungen oder so mangelhaft wiedergegeben wird, dass dadurch der künstlerische Ruf des ausübenden Künstlers beeinträchtigt werden kann.“
* **§ 68 Abs 3 Satz 1 und 2 UrhG:** „Unbeschadet des § 67 Abs. 3 erlöschen die Verwertungsrechte der ausübenden Künstler fünfzig Jahre nach der Darbietung, wenn aber
  vor dem Ablauf dieser Frist eine Aufzeichnung der Darbietung erscheint oder öffentlich wiedergegeben (§§ 17, 18 und 18a) wird, fünfzig Jahre nach dem Erscheinen oder
  der öffentlichen Wiedergabe, je nach dem, welches Ereignis zuerst stattgefunden hat. Erscheint vor dem Ablauf derselben Frist eine Aufzeichnung der Darbietung auf
  einem Schallträger oder wird sie auf einem Schallträger öffentlich wiedergegeben, so erlöschen die Verwertungsrechte erst siebzig Jahre nach dem Erscheinen oder
  der öffentlichen Wiedergabe, je nach dem, welches Ereignis zuerst stattgefunden hat.“
* **§ 69 Abs 1 UrhG:** „Die Verwertungsrechte ausübender Künstler, die an den zum Zweck der Herstellung eines gewerbsmäßig hergestellten Filmwerkes oder anderen
  kinematographischen Erzeugnisses vorgenommenen Darbietungen in Kenntnis dieses Zwecks mitgewirkt haben, stehen dem Inhaber des Unternehmens (Filmhersteller oder
  Hersteller) zu. Die gesetzlichen Vergütungsansprüche stehen den ausübenden Künstlern und dem Filmhersteller oder Hersteller je zur Hälfte zu, soweit sie nicht
  unverzichtbar sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §66"` bis `§72` (Justiz, je erste zehn Treffer; alle Treffer gezeigt): §§ 68 und 72 ohne Rechtssatztreffer (zu § 72 findet die Volltextsuche 4 Ob 141/21w, siehe `UrhG.VeranstalterUndSendung`). Gelesen nur als Rechtssatz:
* **RS0125546:** »Das Kündigungsrecht des Urhebers oder Leistungsschutzberechtigten nach § 31 Abs 2 UrhG (gegebenenfalls iVm § 67 Abs 2 UrhG) kann nicht dadurch
  umgangen werden, dass dem Werknutzungsberechtigten für den Fall der Kündigung eine Option zur Verlängerung des Vertrags eingeräumt wird.« Die Verweisung betrifft
  die frühere Nummerierung; heute steht die Regel in § 68 Abs 4.
* **RS0077017:** »Mangels einer anderen Vereinbarung wird das bedungene, vom Absatz unabhängige Pauschalhonorar für das Festhalten auf Bildträger oder Schallträger
  analog § 1170 ABGB mit dem Zeitpunkt fällig, zu dem der Vortrag oder die Aufführung erfolgt, die festgehalten werden soll.« Fälligkeit ist nicht gerechnet.

## Zweifel

* **Alte Schutzfristen (§ 116 Abs 5):** Die Verlängerung auf siebzig Jahre gilt nur, wenn am 1. November 2013 die Frist nach dem bisherigen Recht noch lief. Als
  bisheriges Recht ist § 67 Abs 1 in der Fassung 2013 gerechnet: „Die Verwertungsrechte … erlöschen fünfzig Jahre nach dem Vortrag oder der Aufführung, wenn aber vor dem Ablauf dieser Frist ein Bild- oder Schallträger … veröffentlicht wird, fünfzig Jahre nach der Veröffentlichung.“ Als Veröffentlichung zählt hier das Erscheinen oder die öffentliche Wiedergabe.
* **§ 31 Abs 2 bei Darbietungen (§ 68 Abs 4):** An die Stelle der „Frist von fünf Jahren“ tritt ein Jahr; gerechnet ist die Wartezeit seit Vertragsabschluss. Ob auch die Schwelle „fünf Jahre übersteigend“
  für die Bindung sinkt, ist eine offene Wortlautfrage und nicht gerechnet.
* **„Vor dem Ablauf derselben Frist“ (§ 68 Abs 3 Satz 2):** Gelesen als fünfzig Jahre ab Darbietung. Die andere Lesart (die nach Satz 1 schon verlängerte Frist) ergäbe mehr, wenn ein Film 2015 eine Darbietung von 1970
  zeigt (Ende 2065) und erst 2040 ein Schallträger erscheint: Dann liefe der Schutz bis 2110.
* **Erscheinen vor Darbietung:** Ein Ereignisjahr vor dem Jahr der Darbietung ist unmöglich und ergibt keine Frist.

## Nicht modelliert

* @nicht-modelliert 10001848/p68/abs4: Verweisliste; daraus gerechnet sind § 31 Abs 2 (`wartezeitNach31Abgelaufen`), §§ 24c und 31a (`regeln24cUnd31aAnwendbar`) und die Erschöpfung nach § 16 Abs 3 (`kuenstlerVorbehalt`).
* @nicht-modelliert 10001848/p68/abs3/satz3: Berechnung nach § 64 ist in der Fristfunktion enthalten (Jahresende).

Mutation: die überlebenden Mutanten vertauschen die Argumente von `letztesJahr` und sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 70 UrhG: Ausübende Künstler, Nennung, Rufschutz, Verwertungsrechte, Film, Ensembles, OGH RS0125546, RS0077017 | `darbietung_fristen`, `film_und_ensemble`, `verwertungsrechte_beispiele`

namespace AustrianLawLean.UrhG.Darbietungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt)
open AustrianLawLean.UrhG.Schutzdauer (letztesJahr)
open AustrianLawLean.Grundlagen (Datum)

/-- § 66: Ist jemand ausübender Künstler? Er trägt ein Werk vor, führt es auf, bietet es anders dar oder wirkt künstlerisch daran mit. Ob das Werk geschützt ist, ist gleichgültig.
    * @key 10001848/p66/t1 -/
def istAusuebenderKuenstler (werk darbietetOderMitwirktKuenstlerisch : Wertung) : Wertung := und werk darbietetOderMitwirktKuenstlerisch

/-- Die Person, deren Rechte an der Darbietung in Frage stehen: Einzelkünstlerin oder bloß in Chor oder Orchester mitwirkend (§ 67 Abs 4). -/
inductive Rolle where
  | einzeln
  /-- Bloß in einem Chor, Orchester oder auf ähnliche Art mitwirkend. -/
  | ensemblemitglied
  deriving DecidableEq, Repr

/-- § 67 Abs 1 und 4: Wie darf die Nennung verlangt werden? Der Name (oder gar keiner) nach Wahl der Person, bei bloß mitwirkenden Chor- und Orchestermitgliedern der Name des Ensembles. -/
inductive Nennung where
  /-- Die Person bestimmt, ob und mit welchem Namen sie genannt wird. -/
  | eigenerNameNachWahl
  /-- Anzugeben ist der Name des Chores oder Orchesters. -/
  | nameDesEnsembles
  deriving DecidableEq, Repr

/-- § 67 Abs 1 und 4: Die Person wählt Namen oder Nennung; bei bloß Mitwirkenden tritt der Ensemblename an die Stelle des eigenen.
    * @key 10001848/p67/abs1/satz1
    * @key 10001848/p67/abs1/satz2
    * @key 10001848/p67/abs4 -/
def nennung (r : Rolle) : Nennung :=
  match r with
  | .einzeln => .eigenerNameNachWahl
  | .ensemblemitglied => .nameDesEnsembles

/-- § 67 Abs 2: Ist diese Nutzung der Darbietung verboten? Die Rechte bestehen noch (`persoenlichkeitsrechtBesteht`), Zugänglichmachen oder Vervielfältigung zur Verbreitung, geändert oder so mangelhaft, dass der
    künstlerische Ruf leiden kann. `nein` heißt nur: § 67 Abs 2 verbietet es nicht.
    * @key 10001848/p67/abs2 -/
def rufschadenVerboten (rechtBesteht zugaenglichmachenOderVerbreitungskopie geaendertOderMangelhaft rufgefaehrdend : Wertung) : Wertung :=
  allesErfuellt [rechtBesteht, zugaenglichmachenOderVerbreitungskopie, geaendertOderMangelhaft, rufgefaehrdend]

/-- § 67 Abs 3: Bestehen die Rechte aus Abs 1 und 2 im Jahr `jahr` noch? Bis zum Tod jedenfalls; danach bis zum Erlöschen der Verwertungsrechte (`verwertungsEnde`, letztes Jahr).
    Bei mehreren zählt der Tod des zuletzt Verstorbenen: `mindestensEinerLebt`.
    * @key 10001848/p67/abs3/satz1
    * @key 10001848/p67/abs3/satz2
    * @key 10001848/p67/abs3/satz3 -/
def persoenlichkeitsrechtBesteht (mindestensEinerLebt : Bool) (jahr verwertungsEnde : Nat) : Bool :=
  mindestensEinerLebt || decide (jahr ≤ verwertungsEnde)

/-- **Sängerin und Chor:** Lebt jemand, bestehen die Rechte fort; nach dem Tod bis zum Ende der Verwertungsrechte. -/
theorem geistige_interessen :
    persoenlichkeitsrechtBesteht true 2100 2040 = true ∧ persoenlichkeitsrechtBesteht false 2040 2040 = true ∧
    persoenlichkeitsrechtBesteht false 2041 2040 = false ∧ nennung .einzeln = .eigenerNameNachWahl ∧ nennung .ensemblemitglied = .nameDesEnsembles ∧
    rufschadenVerboten ja ja ja ja = ja ∧ rufschadenVerboten ja ja nein ja = nein ∧ rufschadenVerboten ja nein ja ja = nein ∧ rufschadenVerboten ja ja ja Wertung.offen = Wertung.offen ∧ rufschadenVerboten nein ja ja ja = nein ∧
    istAusuebenderKuenstler ja ja = ja ∧ istAusuebenderKuenstler nein ja = nein ∧ istAusuebenderKuenstler ja nein = nein := by decide

/-- Art der Nutzung einer Darbietung, um die es geht. -/
inductive Nutzung where
  /-- Auf einem Bild- oder Schallträger festhalten (§ 68 Abs 1 Z 1). -/
  | festhalten
  /-- Den Träger vervielfältigen (§ 68 Abs 1 Z 1). -/
  | vervielfaeltigen
  /-- Den Träger verbreiten (§ 68 Abs 1 Z 1). -/
  | verbreiten
  /-- Zum Abruf zur Verfügung stellen (§ 68 Abs 1 Z 1). -/
  | zurVerfuegungStellen
  /-- Rundfunksendung (§ 68 Abs 1 Z 2). -/
  | sendung
  /-- Öffentliche Wiedergabe durch Lautsprecher oder Technik außerhalb des Ortes (§ 68 Abs 1 Z 3). -/
  | wiedergabeAusserhalbDesOrtes
  /-- Öffentliche Wiedergabe am Ort der Darbietung (nur § 68 Abs 2). -/
  | wiedergabeAmOrt
  deriving DecidableEq, Repr

/-- Der Träger, mit dem gesendet oder wiedergegeben wird. -/
inductive Traeger where
  /-- Kein Bild- oder Schallträger (etwa live). -/
  | keiner
  /-- Mit Einwilligung des Künstlers hergestellt und verbreitet. -/
  | mitEinwilligung
  /-- Ohne Einwilligung hergestellt oder verbreitet. -/
  | ohneEinwilligung
  deriving DecidableEq, Repr

/-- § 68 Abs 1 und 2: Ist diese Nutzung dem ausübenden Künstler vorbehalten? `schutzLaeuft`: die Verwertungsrechte bestehen noch (`verwertungsEnde`). `erschoepft`: das Stück wurde mit Einwilligung durch Eigentumsübertragung
    im EWR in Verkehr gebracht (§ 16 Abs 3, nicht für das Vermieten). Aufnehmen, Vervielfältigen und abrufbar Machen sind stets vorbehalten. Gesendet oder außerhalb des Saales wiedergegeben wird nicht vorbehalten, wenn ein
    rechtmäßiger Träger dient (bei der Wiedergabe auch eine zulässige Sendung); ein unrechtmäßiger Träger darf zu keiner Wiedergabe benutzt werden, auch nicht am Ort (Abs 2). `ja` heißt: vorbehalten, soweit keine freie
    Werknutzung greift (`UrhG.DarbietungenFrei`; Rechte einer gewerbsmäßigen Filmdarbietung stehen dem Filmhersteller zu). `nein` heißt nur: dieses Verbotsrecht besteht nicht, andere Rechte bleiben.
    * @key 10001848/p68/abs1/satz1
    * @key 10001848/p68/abs1/z1
    * @key 10001848/p68/abs1/z2
    * @key 10001848/p68/abs1/z3
    * @key 10001848/p68/abs2 -/
def kuenstlerVorbehalt (n : Nutzung) (t : Traeger) (zulaessigeRundfunksendung : Bool) (erschoepft schutzLaeuft : Wertung) : Wertung :=
  und schutzLaeuft (match n, t with
    | .verbreiten, _ => erschoepft.nicht
    | .festhalten, _ | .vervielfaeltigen, _ | .zurVerfuegungStellen, _ => ja
    | _, .ohneEinwilligung => ja
    | .sendung, .mitEinwilligung => nein
    | .sendung, .keiner => ja
    | .wiedergabeAmOrt, _ => nein
    | .wiedergabeAusserhalbDesOrtes, .mitEinwilligung => nein
    | .wiedergabeAusserhalbDesOrtes, .keiner => ofBool (!zulaessigeRundfunksendung))

/-- **Mitschnitt und Lautsprecher:** Aufnehmen ist vorbehalten; mit erlaubter CD ist Senden frei; eine Raubkopie darf nirgends laufen; der gekaufte Träger darf weiterverkauft werden; nach dem Schutzende ist nichts vorbehalten. -/
theorem verwertungsrechte_beispiele :
    kuenstlerVorbehalt .festhalten .keiner true nein ja = ja ∧ kuenstlerVorbehalt .vervielfaeltigen .mitEinwilligung true ja ja = ja ∧ kuenstlerVorbehalt .zurVerfuegungStellen .mitEinwilligung true ja ja = ja ∧
    kuenstlerVorbehalt .verbreiten .mitEinwilligung false ja ja = nein ∧ kuenstlerVorbehalt .verbreiten .mitEinwilligung false nein ja = ja ∧ kuenstlerVorbehalt .verbreiten .mitEinwilligung false Wertung.offen ja = Wertung.offen ∧
    kuenstlerVorbehalt .sendung .mitEinwilligung false nein ja = nein ∧ kuenstlerVorbehalt .sendung .keiner false nein ja = ja ∧ kuenstlerVorbehalt .sendung .ohneEinwilligung false nein ja = ja ∧
    kuenstlerVorbehalt .wiedergabeAusserhalbDesOrtes .keiner false nein ja = ja ∧ kuenstlerVorbehalt .wiedergabeAusserhalbDesOrtes .keiner true nein ja = nein ∧
    kuenstlerVorbehalt .wiedergabeAusserhalbDesOrtes .mitEinwilligung false nein ja = nein ∧ kuenstlerVorbehalt .wiedergabeAusserhalbDesOrtes .ohneEinwilligung true nein ja = ja ∧
    kuenstlerVorbehalt .wiedergabeAmOrt .ohneEinwilligung true nein ja = ja ∧ kuenstlerVorbehalt .wiedergabeAmOrt .keiner false nein ja = nein ∧
    kuenstlerVorbehalt .festhalten .keiner true nein nein = nein ∧ kuenstlerVorbehalt .festhalten .keiner true nein Wertung.offen = Wertung.offen := by decide

/-- § 68 Abs 3 mit § 116 Abs 5: letztes Jahr der Verwertungsrechte. `ereignis`: erstes Erscheinen oder erste öffentliche Wiedergabe irgendeiner Aufzeichnung; `tontraeger`: erstes Erscheinen
    oder erste öffentliche Wiedergabe auf einem Schallträger. Ohne Erscheinen oder Wiedergabe binnen fünfzig Jahren: Darbietungsjahr + 50. Sonst ab dem Ereignis fünfzig, beim Schallträger siebzig Jahre;
    letzteres nur, wenn die Frist am 1. November 2013 noch lief. `none`: unmögliche Jahre.
    * @key 10001848/p68/abs3/satz1
    * @key 10001848/p68/abs3/satz2
    * @key 10001848/p109/abs1
    * @key 10001848/p110/abs1 -/
def verwertungsEnde (darbietung : Nat) (ereignis tontraeger : Option Nat) : Option Nat :=
  let vorher := fun (o : Option Nat) => match o with | some j => decide (j < darbietung) | none => false
  if vorher ereignis || vorher tontraeger then none
  else
    let basis := letztesJahr darbietung 50
    let erstes : Option Nat := match ereignis, tontraeger with
      | some e, some s => some (min e s)
      | some e, none => some e
      | none, some s => some s
      | none, none => none
    let alt := match erstes with
      | some e => if e ≤ basis then letztesJahr e 50 else basis
      | none => basis
    some (match tontraeger with
      | some s => if s ≤ basis && decide (2013 ≤ alt) then letztesJahr s 70 else alt
      | none => alt)

/-- **Aufnahme 1970:** Ohne Veröffentlichung bis 2020; 1971 als Platte bis 2041; 1975 nur als Film gezeigt bis 2025. Eine 1962 veröffentlichte Aufnahme war vor dem 1. November 2013 abgelaufen (Ende 2012). -/
theorem darbietung_fristen :
    verwertungsEnde 1970 none none = some 2020 ∧ verwertungsEnde 1970 (some 1971) (some 1971) = some 2041 ∧ verwertungsEnde 1970 (some 1975) none = some 2025 ∧
    verwertungsEnde 1962 (some 1962) (some 1962) = some 2012 ∧ verwertungsEnde 1963 (some 1963) (some 1963) = some 2033 ∧
    verwertungsEnde 2000 (some 2000) (some 2051) = some 2050 ∧ verwertungsEnde 2000 (some 2050) (some 2050) = some 2120 ∧
    verwertungsEnde 1970 (some 1971) (some 2000) = some 2070 ∧ verwertungsEnde 1970 (some 2000) (some 2020) = some 2090 ∧
    verwertungsEnde 1970 (some 1969) none = none ∧ verwertungsEnde 1970 none (some 1969) = none ∧
    verwertungsEnde 1960 (some 1961) (some 1964) = some 2011 ∧ verwertungsEnde 1960 (some 1964) (some 1961) = some 2011 ∧ verwertungsEnde 1962 none (some 1964) = some 2034 ∧
    verwertungsEnde 1970 (some 2020) none = some 2070 := by decide

/-- § 68 Abs 4 mit § 31 Abs 2: Ist seit dem Abschluss genug Zeit vergangen, um einen Vertrag über künftige Leistungen zu kündigen? Bei Darbietungen ein Jahr, bei Urhebern fünf.
    Am Jahrestag selbst ist es offen. -/
def wartezeitNach31Abgelaufen (darbietung : Bool) (abschluss heute : Datum) : Wertung :=
  let ende := abschluss.plusMonate (if darbietung then 12 else 60)
  if ende.lt heute then ja else if heute.lt ende then nein else Wertung.offen

/-- Wem die Verwertungsrechte zustehen. -/
inductive Inhaber where
  | kuenstler
  | filmhersteller
  | offen
  deriving DecidableEq, Repr

/-- § 69 Abs 1 Satz 1. `drehbeginnNach2005`: die Aufnahme des Films begann nach dem 31. Dezember 2005 (Übergang der Novelle BGBl I Nr 22/2006); für ältere Filme ist das Ergebnis `offen`.
    * @key 10001848/p69/abs1/satz1
    * @key 10001848/art4@NOR40074752/abs2 -/
def verwertungsrechtsInhaber (drehbeginnNach2005 zumZweckGewerbsmaessigenFilms kenntnisDesZwecks : Wertung) : Inhaber :=
  match drehbeginnNach2005 with
  | .ja => match und zumZweckGewerbsmaessigenFilms kenntnisDesZwecks with
    | .ja => .filmhersteller
    | .nein => .kuenstler
    | .offen => .offen
  | _ => .offen

/-- § 69 Abs 1 Satz 2: Anteil der ausübenden Künstler an den gesetzlichen Vergütungsansprüchen aus der Filmdarbietung in Prozent: die Hälfte, soweit der Anspruch nicht unverzichtbar ist.
    Für unverzichtbare Ansprüche sagt der Satz nichts (`none`).
    * @key 10001848/p69/abs1/satz2 -/
def filmVerguetungKuenstlerProzent (unverzichtbar : Bool) : Option Nat := if unverzichtbar then none else some 50

/-- § 69 Abs 2 mit § 68 Abs 4 und § 116 Abs 16 Satz 1: Gelten die §§ 24c und 31a für den Vertrag über diese Darbietung? Für Darbietungen für ein Filmwerk nicht. Sonst verweist § 68 Abs 4 auf beide; sie gelten für Verträge,
    die ab dem Inkrafttreten der Novelle BGBl I Nr 244/2021 (1. Jänner 2022) geschlossen werden. `ja` heißt: entsprechend anwendbar.
    * @key 10001848/p69/abs2 -/
def regeln24cUnd31aAnwendbar (filmdarbietung : Bool) (vertragstag : Datum) : Wertung := ofBool (!filmdarbietung && !vertragstag.lt ⟨2022, 1, 1⟩)

/-- § 70 Abs 1: Können die Rechte nur durch einen gemeinsamen Vertreter wahrgenommen werden? Bei Darbietungen unter einheitlicher Leitung für bloß in Chor, Orchester oder ähnlich Mitwirkende.
    * @key 10001848/p70/abs1 -/
def nurGemeinsamerVertreter (unterEinheitlicherLeitung : Wertung) (r : Rolle) : Wertung :=
  und unterEinheitlicherLeitung (ofBool (r == .ensemblemitglied))

/-- § 70 Abs 2: Ist jemand gewählt? Wenn die Vertretung nicht schon anders geregelt ist: einfache Mehrheit, Enthaltungen zählen nicht. `none`: die Wahl ist nicht nötig, weil es eine Regelung gibt.
    `ja` = gewählt.
    * @key 10001848/p70/abs2 -/
def gewaehlterVertreter (anderweitigGeregelt : Bool) (dafuer dagegen _enthaltungen : Nat) : Option Bool :=
  if anderweitigGeregelt then none else some (decide (dagegen < dafuer))

/-- § 70 Abs 3: Muss das Bezirksgericht Innere Stadt Wien auf Antrag einen Vertreter bestellen? Wenn keiner vorhanden ist und jemand mit glaubhaftem Interesse an der Verwertung den Antrag stellt.
    * @key 10001848/p70/abs3/satz1
    * @key 10001848/p70/abs3/satz2 -/
def bestellungDurchGericht (vertreterVorhanden interesseGlaubhaft : Wertung) : Wertung := und vertreterVorhanden.nicht interesseGlaubhaft

/-- **Film und Orchester:** Schauspielerinnen verlieren die Verwertungsrechte an den Hersteller; im Chor handelt ein Vertreter, gewählt mit der Mehrheit ohne Enthaltungen. -/
theorem film_und_ensemble :
    verwertungsrechtsInhaber ja ja ja = .filmhersteller ∧ verwertungsrechtsInhaber ja ja nein = .kuenstler ∧ verwertungsrechtsInhaber ja nein ja = .kuenstler ∧ verwertungsrechtsInhaber ja ja Wertung.offen = .offen ∧
    verwertungsrechtsInhaber nein ja ja = .offen ∧ verwertungsrechtsInhaber Wertung.offen ja ja = .offen ∧
    filmVerguetungKuenstlerProzent false = some 50 ∧ filmVerguetungKuenstlerProzent true = none ∧ regeln24cUnd31aAnwendbar true ⟨2027, 1, 1⟩ = nein ∧ regeln24cUnd31aAnwendbar false ⟨2022, 1, 1⟩ = ja ∧
    regeln24cUnd31aAnwendbar false ⟨2021, 12, 31⟩ = nein ∧
    wartezeitNach31Abgelaufen true ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = ja ∧ wartezeitNach31Abgelaufen true ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = Wertung.offen ∧ wartezeitNach31Abgelaufen true ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ = nein ∧
    wartezeitNach31Abgelaufen false ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = nein ∧ wartezeitNach31Abgelaufen false ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ = ja ∧ wartezeitNach31Abgelaufen false ⟨2026, 3, 2⟩ ⟨2031, 2, 15⟩ = nein ∧
    nurGemeinsamerVertreter ja .ensemblemitglied = ja ∧ nurGemeinsamerVertreter ja .einzeln = nein ∧ nurGemeinsamerVertreter nein .ensemblemitglied = nein ∧
    gewaehlterVertreter false 3 2 10 = some true ∧ gewaehlterVertreter false 2 2 0 = some false ∧ gewaehlterVertreter true 3 0 0 = none ∧
    bestellungDurchGericht nein ja = ja ∧ bestellungDurchGericht ja ja = nein ∧ bestellungDurchGericht nein nein = nein := by decide

end AustrianLawLean.UrhG.Darbietungen
