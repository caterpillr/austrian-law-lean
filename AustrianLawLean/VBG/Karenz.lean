import AustrianLawLean.BDG.Karenzurlaub
import AustrianLawLean.BDG.Freistellung

/-!
# Vertragsbedienstete des Bundes: Karenzurlaub, Pflegekarenz und Frühkarenzurlaub (§§ 29b bis 29e, 29o VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 29b (`NOR40206096`), § 29c (`NOR40145416`), § 29d (`NOR40197760`), § 29e (`NOR40160465`), § 29o (`NOR40230344`), § 83b (`NOR40060302`).

Fassung: RIS, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen, historisch (Wortlaut, auf den § 83b verweist):
§ 29c (`NOR40060258`).
Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete); § 29o gilt nach seinem Abs 8 für alle vertraglich
Bediensteten des Bundes.

Vieles entspricht den §§ 75 bis 75d BDG und wird aus `BDG.Karenzurlaub` übernommen und am VBG-Text gelesen. Abweichungen: Die Beurlaubung kraft Gesetzes
(§ 29b Abs 2) nennt keine Ernennungserfordernisse und keinen Militärstab, die Anrechnung der Karenzzeit (§ 29c) gilt für alle dienstzeitabhängigen Rechte,
die Rückkehr (§ 29d) kennt keinen gleichwertigen Arbeitsplatz der eigenen Dienststelle, und die Meldefrist richtet sich nach bürgerlichem Recht statt nach dem AVG.

Zitate:
* **§ 29b Abs 1 VBG:** „Dem Vertragsbediensteten kann auf Antrag ein Urlaub unter Entfall der Bezüge (Karenzurlaub) gewährt werden, sofern nicht zwingende dienstliche Gründe entgegenstehen.“
* **§ 29c Abs 3 VBG:** „Die Zeit des Karenzurlaubes nach § 29b Abs. 4 Z 1 wird mit dem Tag des Wiederantrittes des Dienstes zur Hälfte für die Vorrückung wirksam.“
* **§ 29o Abs 4 VBG:** „Die Vertragsbedienstete oder der Vertragsbedienstete hat Beginn und Dauer des Frühkarenzurlaubs spätestens eine Woche vor dem beabsichtigten Antritt bzw. spätestens am Tag der Annahme an Kindes Statt oder der Übernahme in unentgeltliche Pflege zu melden und die anspruchsbegründenden sowie die anspruchsbeendenden Umstände unverzüglich darzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Gericht Justiz, Rechtssätze): `ris.py judikatur "VBG §29b"`, `"VBG §29e"` und `"VBG §29o"` je 0 Treffer.
§§ 29c und 29d nicht abgefragt; VwGH und VfGH nicht abgefragt.

## Annahmen

* § 83b: Der Wortlaut („noch nicht beendete und nach dem 31. Dezember 2004 neu angetretene“) nennt zwei Gruppen von Karenzurlauben, die das Modell zusammen als
  ‚am oder nach dem 1. Jänner 2005 noch laufend‘ liest. Die damalige lit e (Dienstverhältnis zu einer anderen Gebietskörperschaft) ist heute § 29c Abs 4 Z 2
  lit b sublit cc. `beruecksichtigteMonate` setzt voraus, dass der Karenzurlaub diese Bedingung erfüllt.
Zeiten in ganzen Monaten. Die Meldefrist nach § 29e Abs 4 ist eine Handlungsfrist mit der zivilrechtlichen Verschiebung (Samstag, Sonntag, Feiertag).
**Lesart:** Die drei Ziffern des § 29e Abs 6 müssen gemeinsam vorliegen (Z 2 endet mit „und“).

## Nicht modelliert

* Die Folgen der Karenz nach § 29b Abs 2 im Einzelnen (Gehaltsgesetz), das Kinderbetreuungsgeld und das Versicherungsrecht.

Mutation zu § 83b: der überlebende Mutant (Anlassdauer 0 auf 1) ist gleichwertig, weil die Dauer des Anlasses für diesen Zweck nicht zählt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29b bis 29e, 29o VBG (Karenzurlaub, Anrechnung, Rückkehr, Pflegekarenz, Frühkarenz) | `vbg_karenzurlaub_ohne_ausnahme_zaehlt_nicht`

namespace AustrianLawLean.VBG.Karenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)
open AustrianLawLean.BDG.Karenzurlaub (Ausnahme Zweck Pflegefall)

/-! ## Karenzurlaub (§ 29b) -/

/-- § 29b Abs 1 VBG: Karenzurlaub auf Antrag, sofern keine zwingenden dienstlichen Gründe entgegenstehen („kann“).
    @key p29b/abs1 -/
def karenzurlaub (antrag : Bool) (zwingendeGruende : Wertung) : Gewaehrung := BDG.Karenzurlaub.karenzurlaubAntrag antrag zwingendeGruende

example : karenzurlaub true .nein = .moeglich ∧ karenzurlaub true .ja = .ausgeschlossen ∧ karenzurlaub false .nein = .ausgeschlossen := by decide

/-- Die Funktionen des § 29b Abs 2. -/
inductive Funktion where
  | organZwischenstaatlich
  | bildungsdirektion
  | generalsekretariat
  | rektoratUniversitaet
  | rektoratPaedagogischeHochschule
  deriving DecidableEq, Repr

/-- § 29b Abs 2 VBG: Wer eine dieser Funktionen übernimmt, ist für ihre Dauer gegen Entfall des Monatsentgelts beurlaubt; beim Organ einer zwischenstaatlichen
    Einrichtung nur bei befristeter Bestellung über Vorschlag der oder im Einvernehmen mit der Republik.
    @key p29b/abs2/satz1 @key p29b/abs2/z1 @key p29b/abs2/z2 @key p29b/abs2/z3 @key p29b/abs2/z4 @key p29b/abs2/z5 @key p29b/abs2/s1 -/
def beurlaubtKraftGesetzes (f : Funktion) (befristetMitRepublik : Bool) : Bool :=
  match f with
  | .organZwischenstaatlich => befristetMitRepublik
  | _ => true

example : beurlaubtKraftGesetzes .organZwischenstaatlich true = true ∧ beurlaubtKraftGesetzes .organZwischenstaatlich false = false ∧
    beurlaubtKraftGesetzes .bildungsdirektion false = true ∧ beurlaubtKraftGesetzes .generalsekretariat false = true ∧
    beurlaubtKraftGesetzes .rektoratUniversitaet false = true ∧ beurlaubtKraftGesetzes .rektoratPaedagogischeHochschule false = true := by decide

/-- § 29b Abs 3 und 4 VBG: Spätestes Ende: Monatsende, in dem mit früheren Karenzurlauben und Freistellungen nach § 160 Abs 2 BDG zehn Jahre erreicht werden;
    `none`, wenn eine Ausnahme des Abs 4 gilt (Kinderbetreuung bis zur Schulpflicht, Rechtsanspruch, kraft Gesetzes).
    @key p29b/abs3/satz1 @key p29b/abs3/satz2 @key p29b/abs4/z1/satz1 @key p29b/abs4/z1/lita @key p29b/abs4/z1/litb @key p29b/abs4/z1/litc @key p29b/abs4/z1/s1 @key p29b/abs4/z2 @key p29b/abs4/z3 -/
def hoechstEnde (beginn : Datum) (fruehereMonate : Nat) (a : Ausnahme) (bisSchulpflicht : Bool) : Option Datum :=
  BDG.Karenzurlaub.karenzurlaubHoechstEnde beginn fruehereMonate a bisSchulpflicht

example : hoechstEnde ⟨2027, 3, 15⟩ 0 .keine false = some ⟨2037, 3, 31⟩ ∧ hoechstEnde ⟨2027, 3, 15⟩ 60 .keine false = some ⟨2032, 3, 31⟩ ∧
    hoechstEnde ⟨2027, 3, 15⟩ 0 .eigenesOderWahlKind true = none ∧ hoechstEnde ⟨2027, 3, 15⟩ 0 .rechtsanspruch false = none := by decide +kernel

/-! ## Berücksichtigung der Zeit (§ 29c) -/

/-- Art der Abwesenheit. -/
inductive Art where
  | karenzurlaub
  /-- Karenz nach dem MSchG oder VKG, auch der Frühkarenzurlaub (§ 29o Abs 6). -/
  | karenzMSchGoderVKG
  deriving DecidableEq, Repr

/-- § 29c Abs 1 und 2 VBG: Zählt die Zeit für Rechte nach der Dauer des Dienstverhältnisses? Karenz nach MSchG oder VKG ja, Karenzurlaub
    grundsätzlich nicht (Ausnahmen: `beruecksichtigteMonate`).
    @key p29c/abs1 @key p29c/abs2 -/
def zaehltFuerDienstzeitRechte : Art → Bool
  | .karenzMSchGoderVKG => true
  | .karenzurlaub => false

example : zaehltFuerDienstzeitRechte .karenzMSchGoderVKG = true ∧ zaehltFuerDienstzeitRechte .karenzurlaub = false := by decide

/-- Befund: Ein Karenzurlaub zählt grundsätzlich nicht für dienstzeitabhängige Rechte. -/
theorem vbg_karenzurlaub_ohne_ausnahme_zaehlt_nicht : zaehltFuerDienstzeitRechte .karenzurlaub = false := rfl

/-- § 29c Abs 3 VBG: Der Karenzurlaub zur Kinderbetreuung (§ 29b Abs 4 Z 1) wird mit dem Wiederantritt zur Hälfte für die Vorrückung wirksam (Bruch: Monate,
    Nenner 2); andere Karenzurlaube nach diesem Absatz nicht.
    @key p29c/abs3 -/
def haelfteVorrueckung (kinderbetreuung wiederangetreten : Bool) (monate : Nat) : Nat × Nat :=
  if kinderbetreuung && wiederangetreten then (monate, 2) else (0, 2)

example : haelfteVorrueckung true true 25 = (25, 2) ∧ haelfteVorrueckung true false 25 = (0, 2) ∧ haelfteVorrueckung false true 25 = (0, 2) := by decide

/-- § 29c Abs 4 und 6 VBG: Monate, die trotz Abs 1 zählen: kraft Gesetzes die Dauer des Anlasses, zur Ausbildung höchstens 36, zu Entwicklungshilfe,
    EU-Partnerschaftsprojekten oder einem Dienstverhältnis zu einer anderen Gebietskörperschaft insgesamt höchstens 60, zu einer EU- oder
    zwischenstaatlichen Einrichtung höchstens 120, sonst keine; frühere berücksichtigte Zeiten werden angerechnet, außer sie beruhten auf Gesetz oder
    Rechtsanspruch.
    @key p29c/abs4/satz1 @key p29c/abs4/z1 @key p29c/abs4/z2/satz1 @key p29c/abs4/z2/lita @key p29c/abs4/z2/litb/satz1 @key p29c/abs4/z2/litb/litaa @key p29c/abs4/z2/litb/litbb @key p29c/abs4/z2/litb/litcc @key p29c/abs4/z2/litb/s1 @key p29c/abs4/z2/litc @key p29c/abs6/satz1 @key p29c/abs6/satz2 -/
def beruecksichtigteMonate (z : Zweck) (dauer anlassMonate : Nat) (frueher : List (Nat × Bool)) : Nat :=
  BDG.Karenzurlaub.vorrueckungMonate z dauer anlassMonate frueher

example : beruecksichtigteMonate .kraftGesetzes 30 24 [(200, false)] = 24 ∧ beruecksichtigteMonate .ausbildung 48 0 [] = 36 ∧
    beruecksichtigteMonate .ausbildung 48 0 [(12, false), (10, true)] = 24 ∧ beruecksichtigteMonate .entwicklungOderGebietskoerperschaft 72 0 [] = 60 ∧
    beruecksichtigteMonate .europaeischeEinrichtung 150 0 [] = 120 ∧ beruecksichtigteMonate .sonstiger 24 0 [] = 0 := by decide

/-- § 83b: Die Zeit eines Karenzurlaubs zur Begründung eines Dienstverhältnisses zu einer anderen Gebietskörperschaft, einem Gemeindeverband oder einer
    vergleichbaren EWR-Einrichtung (damals lit e) zählt nach dieser Regel nur, wenn der Karenzurlaub am 1. Jänner 2005 noch nicht beendet war oder danach
    angetreten wurde. `letzterTag`: letzter Tag des Karenzurlaubs. Für frühere regelt die Bestimmung nichts (`none`, die damalige Rechtslage ist nicht
    gerechnet). Höchstausmaß und Anrechnung früherer Zeiten wie nach `beruecksichtigteMonate`.
    @key 10008115/p83b/t1 -/
def gebietskoerperschaftMonate (letzterTag : Datum) (dauer : Nat) (frueher : List (Nat × Bool)) : Option Nat :=
  if Datum.lt letzterTag ⟨2005, 1, 1⟩ then none else some (beruecksichtigteMonate .entwicklungOderGebietskoerperschaft dauer 0 frueher)

example : gebietskoerperschaftMonate ⟨2004, 12, 31⟩ 24 [] = none ∧ gebietskoerperschaftMonate ⟨2005, 1, 1⟩ 24 [] = some 24 ∧
    gebietskoerperschaftMonate ⟨2027, 1, 1⟩ 72 [] = some 60 := by decide

/-! ## Arbeitsplatz (§ 29d) -/

/-- § 29d Abs 1 VBG: Antritt eines mehr als sechsmonatigen Karenzurlaubs oder einer Karenz (samt den Zeiten der letzten zwölf Monate) führt zur Abberufung,
    sofern gesetzlich nichts anderes bestimmt ist.
    @key p29d/abs1/satz1 @key p29d/abs1/satz2 -/
def abberufung (monateNeu monateLetzteZwoelf : Nat) (andersBestimmt : Bool) : Bool :=
  BDG.Karenzurlaub.abberufung monateNeu monateLetzteZwoelf andersBestimmt

example : abberufung 7 0 false = true ∧ abberufung 6 0 false = false ∧ abberufung 4 3 false = true ∧ abberufung 7 0 true = false := by decide

/-- Arbeitsplatz nach dem Wiederantritt. -/
inductive Rueckkehr where
  | frueherer
  | gleichwertigAndereDienststelle
  /-- Dafür trifft § 29d Abs 2 keine Regel. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 29d Abs 2 VBG: nach Karenz nach MSchG oder VKG Anspruch auf den früheren Arbeitsplatz, wenn er nicht zur Verfügung steht auf einen gleichwertigen einer
    anderen Dienststelle; ohne Karenz oder ohne beides keine Regel.
    @key p29d/abs2/satz1 @key p29d/abs2/z1 @key p29d/abs2/z3 @key p29d/abs2/s1/satz1 -/
def rueckkehr (karenzMSchGVKG fruehererVerfuegbar gleichwertigAndere : Bool) : Rueckkehr :=
  if !karenzMSchGVKG then .nichtGeregelt
  else if fruehererVerfuegbar then .frueherer
  else if gleichwertigAndere then .gleichwertigAndereDienststelle
  else .nichtGeregelt

example : rueckkehr true true true = .frueherer ∧ rueckkehr true false true = .gleichwertigAndereDienststelle ∧
    rueckkehr true false false = .nichtGeregelt ∧ rueckkehr false true true = .nichtGeregelt := by decide

/-! ## Karenzurlaub zur Pflege (§ 29e) -/

/-- § 29e Abs 1 und 2 VBG: Voraussetzungen: behindertes Kind im gemeinsamen Haushalt mit erhöhter Familienbeihilfe bei gänzlicher Beanspruchung, bis zum 40.
    Lebensjahr, oder eine in § 29k Abs 1 genannte Person (`person29k`) mit Pflegegeld ab Stufe 3 in häuslicher Umgebung, oder demenziell erkrankt oder
    minderjährig ab Stufe 1.
    @key p29e/abs1/satz1 @key p29e/abs1/z1 @key p29e/abs1/z2 @key p29e/abs1/z3 @key p29e/abs1/s1 @key p29e/abs2/satz1 @key p29e/abs2/z1 @key p29e/abs2/z2 @key p29e/abs2/z3 -/
def pflegeVoraussetzungen (person29k : Bool) (f : Pflegefall) : Bool := BDG.Karenzurlaub.pflegekarenzVoraussetzungen person29k f

/-- § 29e Abs 1 und 1a VBG: Auf Ansuchen ist der Karenzurlaub zu gewähren; bei Z 3 ein bis drei Monate, je Angehörigen einmal, ein zweites Mal nach Erhöhung um
    mindestens eine Pflegegeldstufe.
    @key p29e/abs1a/satz1 @key p29e/abs1a/satz2 -/
def pflegeGewaehrung (ansuchen person29k : Bool) (f : Pflegefall) (monate bisherige : Nat) (stufeErhoeht : Bool) : Gewaehrung :=
  BDG.Karenzurlaub.pflegekarenzGewaehrung ansuchen person29k f monate bisherige stufeErhoeht

/-- § 29e Abs 3 VBG: Bei mehr als drei Monaten (Z 1 oder 2) Antrag spätestens zwei Monate vor dem gewollten Beginn.
    @key p29e/abs3 -/
def antragRechtzeitig (z1oder2 : Bool) (monate : Nat) (antrag beginn : Datum) : Bool :=
  BDG.Karenzurlaub.antragRechtzeitig75c z1oder2 monate antrag beginn

example : pflegeVoraussetzungen true (.angehoerigerStufe3 3 true true) = true ∧ pflegeVoraussetzungen false (.angehoerigerStufe3 3 true true) = false ∧
    pflegeGewaehrung true true (.demenzOderMinderjaehrig 2 true) 3 0 false = .anspruch ∧
    pflegeGewaehrung true true (.demenzOderMinderjaehrig 2 true) 4 0 false = .ausgeschlossen ∧
    pflegeGewaehrung true true (.demenzOderMinderjaehrig 2 true) 3 1 true = .anspruch ∧
    pflegeGewaehrung true true (.demenzOderMinderjaehrig 2 true) 3 1 false = .ausgeschlossen ∧
    antragRechtzeitig true 4 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧ antragRechtzeitig true 4 ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = false := by decide +kernel

/-- § 29e Abs 4 VBG: Wegfall einer Voraussetzung binnen zwei Wochen melden; Ergebnis: rechtzeitig am `tag`?
    @key p29e/abs4 -/
def wegfallMeldungRechtzeitig (wegfall tag : Datum) : Wertung :=
  (Regel.zivilrecht.ende argKalender (toTag (plusTage wegfall 14))).rechtzeitig (toTag tag)

example : wegfallMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ wegfallMeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    wegfallMeldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 15⟩ = .ja ∧ wegfallMeldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- § 29e Abs 5 VBG: Die Zeit zählt nicht für dienstzeitabhängige Rechte, wird aber mit dem Wiederantritt zur Hälfte für die Vorrückung wirksam (Bruch).
    @key p29e/abs5/satz1 @key p29e/abs5/satz2 -/
def pflegeHaelfteVorrueckung (wiederangetreten : Bool) (monate : Nat) : Nat × Nat := if wiederangetreten then (monate, 2) else (0, 2)

example : pflegeHaelfteVorrueckung true 25 = (25, 2) ∧ pflegeHaelfteVorrueckung false 25 = (0, 2) := by decide

/-- § 29e Abs 6 VBG: Vorzeitige Beendigung auf Antrag („kann“) nur, wenn der Grund weggefallen ist, das Ausschöpfen eine Härte wäre und keine wichtigen
    dienstlichen Interessen entgegenstehen.
    @key p29e/abs6/satz1 @key p29e/abs6/z1 @key p29e/abs6/z2 @key p29e/abs6/z3 -/
def vorzeitigBeenden (antrag grundWeggefallen : Bool) (haerte interessenEntgegen : Wertung) : Gewaehrung :=
  BDG.Karenzurlaub.vorzeitigBeenden antrag grundWeggefallen haerte interessenEntgegen

example : vorzeitigBeenden true true .ja .nein = .moeglich ∧ vorzeitigBeenden true false .ja .nein = .ausgeschlossen ∧
    vorzeitigBeenden true true .offen .nein = .offen := by decide

/-! ## Frühkarenzurlaub (§ 29o) -/

/-- § 29o Abs 1 Satz 1 VBG: Partner oder Partnerin der Mutter (Ehe, eingetragene Partnerschaft, Lebensgemeinschaft) im gemeinsamen Haushalt mit Mutter und Kind,
    von der Geburt bis zum Ende ihres Beschäftigungsverbots, höchstens 31 Tage.
    @key p29o/abs1/satz1 -/
def fruehkarenzMutter (ansuchen beziehung haushalt : Bool) (geburt verbotEnde von_ bis : Datum) (tage : Nat) : Gewaehrung :=
  BDG.Karenzurlaub.fruehkarenzGeburtMutter ansuchen beziehung haushalt geburt verbotEnde von_ bis tage

/-- § 29o Abs 1 Satz 2 VBG: Gilt für die Mutter keine der Vorschriften, gelten die Fristen des § 5 Abs 1 und 2 MSchG sinngemäß.
    @key p29o/abs1/satz2 -/
def verbotsEndeSinngemaess (geburt : Datum) (besonders : Bool) (verkuerzungWochen : Nat) : Datum :=
  BDG.Karenzurlaub.endeOhneSchutzvorschrift geburt besonders verkuerzungWochen

/-- § 29o Abs 2 VBG: Männer, die mit ihrem Partner leben, auch für das Kind des Partners, von der Geburt bis zur Vollendung des dritten Lebensmonats.
    @key p29o/abs2 -/
def fruehkarenzPartner (ansuchen beziehung haushalt : Bool) (geburt von_ bis : Datum) (tage : Nat) : Gewaehrung :=
  BDG.Karenzurlaub.fruehkarenzGeburtPartner ansuchen beziehung haushalt geburt von_ bis tage

/-- § 29o Abs 3 VBG: Adoption oder Adoptionspflege eines unter Zweijährigen im gemeinsamen Haushalt, Beginn am Tag der Annahme oder Übernahme.
    @key p29o/abs3/satz1 @key p29o/abs3/satz2 -/
def fruehkarenzAdoption (ansuchen haushalt : Bool) (geburt uebernahme beginn : Datum) (tage : Nat) : Gewaehrung :=
  BDG.Karenzurlaub.fruehkarenzAdoption ansuchen haushalt geburt uebernahme beginn tage

/-- § 29o Abs 4 VBG: Meldung spätestens eine Woche vor dem Antritt, bei Adoption spätestens am Tag der Annahme oder Übernahme.
    @key p29o/abs4 -/
def meldungRechtzeitig (adoption : Bool) (meldung antritt : Datum) : Bool := BDG.Karenzurlaub.meldungRechtzeitig75d adoption meldung antritt

/-- § 29o Abs 5 und 7 VBG: endet vorzeitig mit Aufhebung des gemeinsamen Haushalts; je Person und Kind nur einmal.
    @key p29o/abs5 @key p29o/abs7 -/
def fruehkarenzMoeglich (haushaltAufrecht bereitsInAnspruch : Bool) : Bool := BDG.Karenzurlaub.fruehkarenzWeiter haushaltAufrecht bereitsInAnspruch

example : fruehkarenzMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ 31 = .anspruch ∧
    fruehkarenzMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 2, 9⟩ ⟨2027, 3, 8⟩ 28 = .ausgeschlossen ∧
    verbotsEndeSinngemaess ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    fruehkarenzPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ 31 = .anspruch ∧
    fruehkarenzPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 11⟩ ⟨2027, 4, 10⟩ 31 = .ausgeschlossen ∧
    fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ 31 = .anspruch ∧
    fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ 31 = .ausgeschlossen ∧
    meldungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧ meldungRechtzeitig false ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = false ∧
    meldungRechtzeitig true ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ = true ∧ fruehkarenzMoeglich true false = true ∧ fruehkarenzMoeglich true true = false := by
  decide +kernel

/-! ## Nicht gerechnet

@nicht-modelliert p29b/abs4/satz1: Anmerkung des RIS (Abs 5 aufgehoben), kein Normsatz
@nicht-modelliert p29c/abs5: Anmerkung des RIS (aufgehoben), kein Normsatz
@nicht-modelliert p29d/abs2/s1/satz2: Bei einer anderen Dienststelle ist auf örtliche Wünsche „nach Möglichkeit“ Bedacht zu nehmen, ohne Rechtsfolge
@nicht-modelliert p29o/abs8: Personenkreis: alle vertraglich Bediensteten des Bundes, abweichend von § 1; im Modulkopf genannt
-/

end AustrianLawLean.VBG.Karenz
