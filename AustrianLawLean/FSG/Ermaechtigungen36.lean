import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag

/-!
# Behörden und Ermächtigungen (§§ 35, 36 FSG, mit §§ 42 und 44)

Welche Behörde ist zuständig, wer erteilt Ermächtigungen an Fahrschulen und andere Stellen, wann wird widerrufen, und was passiert, wenn eine Fahrschule die Eintragungen verweigert?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 35 (`NOR40151191`), § 36 (`NOR40277357`), § 42 (`NOR12157963`), § 44 (`NOR40277359`) FSG, Gesetzesnummer `10012723`. Die Zuständigkeit der Landespolizeidirektion und die Ermächtigungen
des § 36 Abs 1 stehen so seit 1. Jänner 2014 (§ 43 Abs 22); vorher antwortet das Modell `offen`.

§ 35 Abs 1 FSG: „Für die in diesem Bundesgesetz vorgesehenen Amtshandlungen ist, sofern darin nichts anderes bestimmt ist, in erster Instanz die Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich
Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion zuständig.“

§ 35 Abs 2 und 3 FSG (Auszug): „An der Vollziehung dieses Bundesgesetzes […] haben mitzuwirken: 1. die Organe der Bundespolizei, […] 3. die Organe der Gemeindewachen und, 4. sonstige Straßenaufsichtsorgane.“ „[…] die Einhaltung der in diesem Bundesgesetz
genannten Vorschriften zu überwachen; zu diesem Zweck sind sie berechtigt, gemäß § 97 Abs. 5 StVO 1960 Fahrzeuglenker zum Anhalten aufzufordern“.

§ 36 Abs 3 FSG: „Eine Ermächtigung gemäß Abs. 1 Z 1 und Abs. 2 ist auf Antrag zu erteilen, wenn der Antragsteller: 1. vertrauenswürdig ist, 2. über das erforderliche Personal und die erforderlichen Einrichtungen verfügt und 3. die besonderen Anforderungen
erfüllt, die durch die jeweiligen Verordnungen festgelegt werden.“

§ 36 Abs 4 FSG (Auszug): „Die Ermächtigung […] sowie die Bestellung gemäß Abs. 1 Z 2 sind vorbehaltlich der Bestimmungen des Abs. 5 zu widerrufen, wenn die Voraussetzungen für die Erteilung nicht mehr gegeben sind oder die Aufgaben nicht vorschriftsmäßig
durchgeführt werden oder es zur Wahrung öffentlicher Interessen notwendig ist.“ „Wurden von der Fahrschule […] die […] vorgeschriebenen Abgaben […] für das dem laufenden Jahr vorangegangenen Jahr ganz oder teilweise nicht entrichtet, so […] hat die genannte
Ermächtigung bis zur Entrichtung aller offenen Beträge zu widerrufen.“

§ 36 Abs 5 FSG: „Wenn die Fahrschule ihre Mitwirkung am Lenkberechtigungserteilungsverfahren beharrlich verweigert (insbesondere wenn die Fahrschule die Vornahme von Eintragungen im Führerscheinregister entsprechend den Bestimmungen der §§ 16b Abs. 1
verweigert oder diese wiederholt mangelhaft vornimmt) so ist nach einem Zeitraum von drei Monaten von der Behörde eine Verwarnung mit der Androhung des Entzuges der Berechtigung gemäß Abs. 1 Z 1 lit. d und gegebenenfalls der Fahrschulbewilligung anzudrohen.
Wurden nach einem weiteren Zeitraum von drei Monaten die Mängel oder Missstände nicht beseitigt, ist die Berechtigung gemäß Abs. 1 Z 1 lit. d zu entziehen. Gleichzeitig kann auch die Vertrauenswürdigkeit gemäß § 109 Abs. 1 lit. b KFG 1967 in Frage gestellt
werden und bejahendenfalls die Fahrschulbewilligung entzogen werden. Frühestens ein Monat nach Entziehung der genannten Berechtigung kann die Fahrschule erneut den Antrag auf Zuerkennung der Berechtigung gemäß Abs. 1 Z 1 lit. d und gegebenenfalls der
Fahrschulbewilligung stellen.“

§ 42 FSG: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese, sofern nichts anderes ausdrücklich bestimmt wird, in ihrer jeweils geltenden Fassung anzuwenden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung wird hier verwertet.

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §36“ (5 Treffer, nach Normen durchgesehen), OGH zu „FSG §36“ (1: RS0114917, betrifft die Nachschulungseinrichtungen nach dem UWG), zu §§ 35, 42, 44 je 0.

## Befunde

**Befund:** Der Widerruf wegen Abgabenrückstands trifft die Ermächtigung zur Eintragung in das Führerscheinregister (§ 36 Abs 1 Z 1 lit d) und endet mit der Zahlung (`fsg_ermaechtigung_abgaben`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 36 Abs 4 zweiter Satz nennt die Ermächtigung ‚gemäß Z 1 lit. d‘, ohne den Absatz; gemeint ist wohl § 36 Abs 1 Z 1 lit d.
* Abs 5 erster Satz spricht davon, eine Verwarnung ‚anzudrohen‘; das Modell liest, dass sie auszusprechen ist.

## Annahmen

Vertrauenswürdigkeit und die übrigen Anforderungen sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10012723/p35/abs3/z2: Maßnahmen für das Verwaltungsstrafverfahren, keine Voraussetzung ohne Weiteres.
* @nicht-modelliert 10012723/p35/abs3/z3: Einschreiten in den ausdrücklich vorgesehenen Fällen; die Fälle stehen in den §§ 38 und 39.
* @nicht-modelliert 10012723/p35/abs3/s1: Fachliche Unterstellung der Organe.
* @nicht-modelliert 10012723/p36/abs1/satz1: Einleitungssatz; die Zuständigkeiten stehen in `zustaendig`.
* @nicht-modelliert 10012723/p36/abs1/z1/satz1: Einleitungssatz der Ermächtigungen.
* @nicht-modelliert 10012723/p36/abs1/z1/s1: Anmerkung über die Aufhebung der lit b.
* @nicht-modelliert 10012723/p36/abs2/s1/satz1: Aufsicht und Weisungen.
* @nicht-modelliert 10012723/p36/abs2/s1/satz2: Statistische Evaluationen.
* @nicht-modelliert 10012723/p36/abs2/s1/satz3: Meldung pseudonymisierter Daten.
* @nicht-modelliert 10012723/p36/abs2/s1/satz4: Ausnahme der Meldungen weiterer Standorte.
* @nicht-modelliert 10012723/p36/abs2/s1/satz5: Prüfung der Standorte auf Antrag.
* @nicht-modelliert 10012723/p36/abs2/s1/satz6: Kostenersatz an den Landeshauptmann.
* @nicht-modelliert 10012723/p36/abs2/s1/satz7: Verordnungsermächtigung zur Höhe.
* @nicht-modelliert 10012723/p36/abs2/s1/satz8: Vierteljährliche Mitteilung.
* @nicht-modelliert 10012723/p36/abs5/satz3: Die Behörde kann die Vertrauenswürdigkeit nach dem KFG in Frage stellen.
* @nicht-modelliert 10012723/p42/t1: Verweise auf andere Gesetze in geltender Fassung.
* @nicht-modelliert 10012723/p44/abs1: Vollzugsklausel.
* @nicht-modelliert 10012723/p44/abs2: Vollzugsklausel.
* @nicht-modelliert 10012723/p44/abs3/satz1: Vollzugsklausel.
* @nicht-modelliert 10012723/p44/abs3/satz2: Vollzugsklausel.
* @nicht-modelliert 10012723/p44/abs4: Vollzugsklausel.
* @nicht-modelliert 10012723/p44/abs5: Vollzugsklausel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36 FSG (Behörden, Ermächtigungen) | `fsg_ermaechtigung_behoerde`, `fsg_ermaechtigung_zustaendig`, `fsg_ermaechtigung_erteilen`, `fsg_ermaechtigung_widerruf`, `fsg_ermaechtigung_abgaben`, `fsg_ermaechtigung_fahrschule`, `fsg_ermaechtigung_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Ermaechtigungen36

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Behörde erster Instanz. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 35 Abs 1: Bezirksverwaltungsbehörde, im Gebiet, in dem die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, diese. `none` vor dem 1. Jänner 2014.

* @key 10012723/p35/abs1 -/
def behoerdeErsterInstanz (lpdIstSicherheitsbehoerde : Bool) (tag : Datum) : Option Behoerde :=
  if tag.lt ⟨2014, 1, 1⟩ then none
  else some (if lpdIstSicherheitsbehoerde then .landespolizeidirektion else .bezirksverwaltungsbehoerde)

/-- Die Organe des § 35 Abs 2. -/
inductive Organ where
  | bundespolizei
  | gemeindewache
  /-- Sonstiges Straßenaufsichtsorgan (Z 4). -/
  | sonstigeStrassenaufsicht
  /-- Ein Organ, das § 35 Abs 2 nicht nennt. -/
  | anderesOrgan
  deriving DecidableEq, Repr

/-- § 35 Abs 2: Wirkt das Organ an der Vollziehung mit?

* @key 10012723/p35/abs2/satz1
* @key 10012723/p35/abs2/z1
* @key 10012723/p35/abs2/z3
* @key 10012723/p35/abs2/z4 -/
def wirktMit : Organ → Bool
  | .bundespolizei | .gemeindewache | .sonstigeStrassenaufsicht => true
  | .anderesOrgan => false

/-- § 35 Abs 3 Z 1: Darf das Organ zum Anhalten auffordern, um die Einhaltung zu überwachen?

* @key 10012723/p35/abs3/satz1
* @key 10012723/p35/abs3/z1 -/
def darfZumAnhaltenAuffordern (o : Organ) : Bool := wirktMit o

/-- Die Gegenstände des § 36. -/
inductive Gegenstand where
  /-- Theoretische Fahrprüfungen in der Fahrschule (Abs 1 Z 1 lit a). -/
  | pruefungsstelle
  /-- Eintragung von Perfektionsfahrten, Fahrsicherheitstrainings und Gruppengesprächen (lit c). -/
  | eintragungFahrsicherheit
  /-- Eintragung der Daten des § 16b Abs 1 und 4 (lit d). -/
  | registerdaten
  /-- Bestellung sachverständiger Ärzte und Fahrprüfer (Z 2). -/
  | bestellungAerztePruefer
  | nachschulung
  | verkehrspsychologischeStelle
  | internationalerFuehrerschein
  | herstellerEintragung
  | neueTestverfahren
  deriving DecidableEq, Repr

/-- Wer zuständig ist. -/
inductive Stelle where
  | landeshauptmann
  | bundesminister
  deriving DecidableEq, Repr

/-- § 36 Abs 1, 2 und 2a: Wer ist für den Gegenstand zuständig?

* @key 10012723/p36/abs1/z1/lita
* @key 10012723/p36/abs1/z1/litc
* @key 10012723/p36/abs1/z1/litd
* @key 10012723/p36/abs1/z2
* @key 10012723/p36/abs2/satz1
* @key 10012723/p36/abs2/z1
* @key 10012723/p36/abs2/z2
* @key 10012723/p36/abs2/z3
* @key 10012723/p36/abs2/z4
* @key 10012723/p36/abs2a -/
def zustaendig : Gegenstand → Stelle
  | .pruefungsstelle | .eintragungFahrsicherheit | .registerdaten | .bestellungAerztePruefer => .landeshauptmann
  | _ => .bundesminister

/-- § 36 Abs 3: Ist die beantragte Ermächtigung zu erteilen? Mit allen drei Voraussetzungen ja; was ohne sie gilt, sagt der Absatz nicht. Vor dem 1. Jänner 2014 `offen`.

* @key 10012723/p36/abs3/satz1
* @key 10012723/p36/abs3/z1
* @key 10012723/p36/abs3/z2
* @key 10012723/p36/abs3/z3 -/
def zuErteilen (antrag : Bool) (vertrauenswuerdig personalUndEinrichtungen verordnungsanforderungen : Wertung) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2014, 1, 1⟩ tag
    (match antrag, Wertung.und vertrauenswuerdig (Wertung.und personalUndEinrichtungen verordnungsanforderungen) with
      | true, .ja => .ja
      | _, _ => .offen)

/-- § 36 Abs 4 Satz 2 und 3: Widerruf der Registerermächtigung, solange Abgaben des Vorjahres für die Melderegisterabfrage offen sind.

* @key 10012723/p36/abs4/satz2
* @key 10012723/p36/abs4/satz3 -/
def widerrufWegenAbgaben (g : Gegenstand) (abgabenVorjahrOffen : Bool) : Bool := g == .registerdaten && abgabenVorjahrOffen

/-- § 36 Abs 4: Ist die Ermächtigung oder Bestellung zu widerrufen? Ein Grund des Satzes 1 genügt; ein Abgabenrückstand verlangt den Widerruf der Registerermächtigung (Satz 3, `widerrufWegenAbgaben`).

* @key 10012723/p36/abs4/satz1 -/
def zuWiderrufen (g : Gegenstand) (abgabenVorjahrOffen : Bool) (voraussetzungenWeggefallen aufgabenNichtVorschriftsmaessig oeffentlicheInteressen : Wertung) : Wertung :=
  if widerrufWegenAbgaben g abgabenVorjahrOffen then .ja
  else Wertung.oder voraussetzungenWeggefallen (Wertung.oder aufgabenNichtVorschriftsmaessig oeffentlicheInteressen)

/-- Die Stufe bei beharrlicher Verweigerung. -/
inductive Stufe where
  /-- Noch nichts. -/
  | keine
  | verwarnung
  | entziehung
  deriving DecidableEq, Repr

/-- § 36 Abs 5 Satz 1 und 2: Nach drei Monaten Verwarnung, nach weiteren drei Monaten ohne Abhilfe Entziehung. `verwarntSeitMonate`: `none`, solange nicht verwarnt.

* @key 10012723/p36/abs5/satz1
* @key 10012723/p36/abs5/satz2 -/
def stufeBeiVerweigerung (monateVerweigerung : Nat) (verwarntSeitMonate : Option Nat) (maengelBeseitigt : Bool) : Stufe :=
  if maengelBeseitigt then .keine
  else match verwarntSeitMonate with
    | some m => if 3 ≤ m then .entziehung else .verwarnung
    | none => if 3 ≤ monateVerweigerung then .verwarnung else .keine

/-- § 36 Abs 5 Satz 4: Frühestens ein Monat nach der Entziehung ist ein neuer Antrag möglich.

* @key 10012723/p36/abs5/satz4 -/
def neuerAntragFruehestens (entzogen : Datum) : Datum := entzogen.plusMonate 1

private def heute : Datum := ⟨2026, 12, 27⟩

/-- Behörde und mitwirkende Organe. -/
theorem fsg_ermaechtigung_behoerde :
    behoerdeErsterInstanz false heute = some .bezirksverwaltungsbehoerde ∧ behoerdeErsterInstanz true heute = some .landespolizeidirektion ∧
    behoerdeErsterInstanz true ⟨2013, 12, 31⟩ = none ∧ wirktMit .bundespolizei = true ∧ wirktMit .gemeindewache = true ∧
    wirktMit .sonstigeStrassenaufsicht = true ∧ wirktMit .anderesOrgan = false ∧ darfZumAnhaltenAuffordern .gemeindewache = true ∧
    darfZumAnhaltenAuffordern .anderesOrgan = false := by decide

/-- Fahrschulsachen und Bestellungen beim Landeshauptmann, der Rest beim Bundesminister. -/
theorem fsg_ermaechtigung_zustaendig :
    zustaendig .registerdaten = .landeshauptmann ∧ zustaendig .bestellungAerztePruefer = .landeshauptmann ∧
    zustaendig .pruefungsstelle = .landeshauptmann ∧ zustaendig .eintragungFahrsicherheit = .landeshauptmann ∧
    zustaendig .nachschulung = .bundesminister ∧ zustaendig .verkehrspsychologischeStelle = .bundesminister ∧
    zustaendig .internationalerFuehrerschein = .bundesminister ∧ zustaendig .herstellerEintragung = .bundesminister ∧
    zustaendig .neueTestverfahren = .bundesminister := by decide

/-- Erteilung: nur mit Antrag und allen drei Voraussetzungen; sonst offen. -/
theorem fsg_ermaechtigung_erteilen :
    zuErteilen true .ja .ja .ja heute = .ja ∧ zuErteilen false .ja .ja .ja heute = .offen ∧ zuErteilen true .nein .ja .ja heute = .offen ∧
    zuErteilen true .ja .ja .ja ⟨2013, 12, 31⟩ = .offen := by decide

/-- Widerruf: ein Grund genügt. -/
theorem fsg_ermaechtigung_widerruf :
    zuWiderrufen .registerdaten false .nein .nein .nein = .nein ∧ zuWiderrufen .registerdaten false .ja .nein .nein = .ja ∧ zuWiderrufen .registerdaten false .nein .ja .nein = .ja ∧
    zuWiderrufen .registerdaten false .nein .nein .ja = .ja ∧ zuWiderrufen .registerdaten false .nein .offen .nein = .offen ∧
    zuWiderrufen .registerdaten true .nein .nein .nein = .ja ∧ zuWiderrufen .pruefungsstelle true .nein .nein .nein = .nein := by decide

/-- Abgabenrückstand: Widerruf nur der Registerermächtigung und nur, solange Abgaben offen sind. -/
theorem fsg_ermaechtigung_abgaben : widerrufWegenAbgaben .registerdaten true = true ∧ widerrufWegenAbgaben .registerdaten false = false ∧
    widerrufWegenAbgaben .pruefungsstelle true = false := by decide

/-- Fahrschule: Verwarnung nach drei Monaten, Entziehung nach weiteren drei; neuer Antrag frühestens einen Monat später. -/
theorem fsg_ermaechtigung_fahrschule :
    stufeBeiVerweigerung 2 none false = .keine ∧ stufeBeiVerweigerung 3 none false = .verwarnung ∧
    stufeBeiVerweigerung 9 (some 2) false = .verwarnung ∧ stufeBeiVerweigerung 9 (some 3) false = .entziehung ∧
    stufeBeiVerweigerung 9 (some 9) true = .keine ∧ neuerAntragFruehestens ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ := by decide +kernel

/-- Die Stichtage: am Tag selbst gilt die neue Regel. -/
theorem fsg_ermaechtigung_stichtage :
    (behoerdeErsterInstanz true ⟨2014, 1, 1⟩).isSome = true ∧ zuErteilen true .ja .ja .ja ⟨2014, 1, 1⟩ = .ja ∧
    zuErteilen true .ja .offen .ja heute = .offen := by decide

end AustrianLawLean.FSG.Ermaechtigungen36
