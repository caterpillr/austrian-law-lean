import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.MarkSchG.Loeschung

/-!
# Marke: Verjährung, einstweilige Verfügung, Einwände und Verwirkung (§§ 55, 56 bis 59 MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 55 (`NOR12041094`), § 56 (`NOR40209585`), § 56a (`NOR40152751`), § 56b (`NOR40209599`), § 57 (`NOR12028579`), § 58 (`NOR40209586`), § 59 (`NOR40078578`).

Ergänzend gelesen (RIS, geltende Fassung vom 31. Dezember 2026): Patentgesetz 1970 (Gesetzesnummer `10002181`): § 154 (`NOR40059535`). ABGB (Gesetzesnummer `10001622`): § 1489 (`NOR12019236`), § 1497 (`NOR12019245`).

Zitate:
* **§ 154 PatG:** „§ 1489 ABGB gilt für alle Ansprüche in Geld (§ 150), den Anspruch auf Rechnungslegung (§ 151) und den Anspruch auf Auskunft (§ 151a). Die Verjährung aller dieser Ansprüche wird auch durch die Klage auf Rechnungslegung oder einen Feststellungsantrag (§ 163) unterbrochen.“
* **§ 56 Abs 1 MSchG:** „Jedoch kann eine einstweilige Verfügung, die auf eine Marke gestützt wird, gegen die ein Verfallsantrag gemäß § 33a Abs. 1a oder 1b möglich ist, nur erlassen werden, wenn glaubhaft gemacht wird, dass der Verfallsgrund des § 33a im Zeitpunkt der Klagserhebung und Antragstellung, gegebenenfalls auch im Zeitpunkt gemäß § 30 Abs. 6 2. und 3. Satz nicht vorliegt.“
* **§ 56 Abs 2 MSchG:** „Zur Sicherung von Ansprüchen auf angemessenes Entgelt, Schadenersatz und Herausgabe des Gewinns können im Fall von gewerbsmäßig begangenen Rechtsverletzungen einstweilige Verfügungen erlassen werden, wenn wahrscheinlich ist, dass die Erfüllung dieser Forderungen gefährdet ist.“
* **§ 56 Abs 3 MSchG:** „Zur Sicherung von Unterlassungs- und Beseitigungsansprüchen können einstweilige Verfügungen erlassen werden, auch wenn die im § 381 der Exekutionsordnung bezeichneten Voraussetzungen nicht zutreffen.“
* **§ 56a MSchG:** „Für Klagen und einstweilige Verfügungen nach diesem Abschnitt ist ausschließlich das Handelsgericht Wien zuständig.“
* **§ 56b Abs 1 MSchG:** „Der Inhaber einer Marke kann sich der Benutzung eines Zeichens nur soweit widersetzen, als die Marke im Zeitpunkt der Klagserhebung nicht gemäß § 33a gelöscht werden könnte.“
* **§ 56b Abs 4 MSchG:** „Im Fall der Abs. 2 bis 3 kann sich der Inhaber der jüngeren Marke der Benutzung der älteren Marke nicht widersetzen, obwohl diese ihm gegenüber nicht mehr geltend gemacht werden kann.“
* **§ 58 Abs 1 MSchG:** „Hat der Inhaber einer älteren Marke die Benutzung eine jüngeren registrierten Marke im Inland während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in Kenntnis dieser Benutzung geduldet, so kann er sich hinsichtlich der Waren oder Dienstleistungen, für die diese jüngere Marke benutzt worden ist, nicht aufgrund seines älteren Rechts der Benutzung widersetzen, es sei denn, die Anmeldung der jüngeren Marke wurde bösgläubig vorgenommen.“

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

Die §§ 56 Abs 1, 56b, 58 und 51 Abs 2 gelten in der heutigen Fassung seit 14. Jänner 2019 (§ 81c Abs 1); auf früher eingebrachte Klagen ist der III. Abschnitt alt anzuwenden (§ 77f Abs 4): `verfuegungNachAbs1`, `einwandAus56b`, `juengereMarkeNachAbs2`, `juengereUnionsmarke`, `verwirkung` und `juengererInhaberGegenAeltere` antworten dort offen. § 56a (und § 60a Abs 2) gilt für Klagen ab 1. Jänner 2014 (§ 77c Abs 3). § 77 Abs 2 (Beginn der Frist des § 58 für alte Ansprüche 1999) ist seit 2004 verstrichen. Die übrigen Funktionen haben keinen Klagstag und rechnen die heutige Fassung.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §N" --gericht Justiz` für §§ 55 bis 59. 4Ob143/04i im Volltext gelesen.
* **RS0119308 (OGH 4Ob143/04i):** »Der Unterlassungsanspruch auf Grund einer Markenrechtsverletzung nach § 51 MSchG verjährt gleich dem Unterlassungsanspruch wegen einer Patentrechtsverletzung in drei Jahren.« Der Beginn ist in der Entscheidung mit Kenntnis des Eingriffs und des Verletzers angegeben (§ 1489 ABGB analog). Ob der Anspruch während eines andauernden Eingriffs verjährt, war nicht zu entscheiden: `unterlassungRechtzeitig` antwortet dort offen.
* **RS0067025 (OGH):** »Sofern nicht die Voraussetzungen des § 57 MSchG vorliegen oder über ein Löschungsbegehren des Beklagten schon vor Beginn des Rechtsstreites rechtskräftig abschlägig entschieden wurde, ist das Gericht bei der Beurteilung des wettbewerbsrechtlichen Schutzes nach den Bestimmungen des UWG, der durch die Eintragung seiner Marke in das Markenregister erworben wird, an die Entscheidung des Patentamtes nicht gebunden.« Ergänzt `gerichtGebunden`; der Fall einer schon rechtskräftig abgewiesenen Löschung ist nicht gerechnet.
* **RS0119756 (OGH):** »Wer sich auf diese Bestimmung beruft, muss behaupten und beweisen, dass dem Inhaber des älteren Zeichens die Benutzung des jüngeren Zeichens bekannt war.« Deshalb ist `kenntnisSeit` ohne Nachweis `none`.
* **RS0125301 (OGH):** Verwirkt wird nur der Anspruch zum geduldeten Sachverhalt; in `verwirkung` die Eingabe `fuerDieseWaren`.

## Spannungen

* **Verjährung gerichtlich strafbarer Verletzungen:** § 1489 Satz 2 ABGB gibt dreißig Jahre, wenn der Schaden aus einer nur vorsätzlich begehbaren Straftat mit mehr als einjähriger Freiheitsstrafe entstand; gewerbsmäßige Markenverletzung ist mit bis zu zwei Jahren bedroht (§ 60 Abs 1 MSchG). Die Geldansprüche rechnen diesen Satz mit (Lesart: auch für Entgelt und Gewinn, weil § 154 PatG § 1489 für alle Geldansprüche anwendet). Für die Unterlassung ist offen, ob Satz 2 analog gilt.
* § 56b Abs 2 nennt § 30 Abs 2 und 4 bis 6; das Modell nimmt das Ergebnis eines Antrags nach § 30 ohne Duldung (§ 58) und ohne Zustimmung.

## Nicht modelliert

* Exekutive Durchsetzung (EO § 355) selbst.
* Beweissicherung im Einzelnen (§ 56 Abs 1 Satz 1 Fall 2 wird nur als zulässiger Zweck genannt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 56a, 56b, 57, 58, 59 MSchG 1970, § 154 PatG, OGH RS0119308 | `marke_verjaehrung_beispiele`, `marke_verfuegung_beispiele`, `marke_einwaende_beispiele`, `marke_verwirkung_beispiele`

namespace AustrianLawLean.MarkSchG.Durchsetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)
open AustrianLawLean.ABGB.VerjaehrungSchadenersatz (Fall klageRechtzeitig)

/-! ## Verjährung (§ 55 MSchG mit § 154 PatG und § 1489 ABGB) -/

/-- Geld, Rechnungslegung und Auskunft: drei Jahre ab Kenntnis des Schadens und des Schädigers, höchstens dreißig Jahre
    (`ABGB.VerjaehrungSchadenersatz.klageRechtzeitig`); eine frühere, rechtzeitige Klage auf Rechnungslegung unterbricht die Frist.
    `rechnungslegungsklage`: Tag dieser Klage, `none`, wenn es keine gab; `fortgesetzt`: sie wurde gehörig fortgesetzt oder hatte Erfolg
    (§ 1497 ABGB). `none` als Ergebnis: die Klage auf Rechnungslegung liegt nach der Geldklage.
    @key 10002180/p55/t1 -/
def geldklageRechtzeitig (f : Fall) (rechnungslegungsklage : Option Datum) (fortgesetzt : Wertung) (klage : Datum) : Option Wertung :=
  let am (d : Datum) := klageRechtzeitig (argKalender .offen) f d false
  match rechnungslegungsklage with
  | none => some (am klage)
  | some r => if Datum.lt klage r then none else some (oder (am klage) (und (am r) fortgesetzt))

/-- § 55 mit § 1489 ABGB analog (RS0119308): Unterlassungsklage rechtzeitig? Drei Jahre ab Kenntnis des Eingriffs und des Verletzers.
    Dauert der Eingriff an, offen; ob die dreißig Jahre für Straftaten auch hier gelten, offen.
    @key 10002180/p55/t1 -/
def unterlassungRechtzeitig (f : Fall) (eingriffDauertAn : Bool) (klage : Datum) : Wertung :=
  let kurz := klageRechtzeitig (argKalender .offen) { f with vorsatzstraftat := false } klage false
  if eingriffDauertAn then .offen
  else if kurz = .nein ∧ f.vorsatzstraftat then .offen
  else kurz

/-! ## § 56: einstweilige Verfügung -/

/-- Der gesicherte Anspruch. -/
inductive Gesichert where
  | unterlassung
  | beseitigung
  | entgelt
  | schadenersatz
  | gewinn
  deriving DecidableEq, Repr

/-- Die Ansprüche auf Geld. -/
def Gesichert.istGeld : Gesichert → Bool
  | .entgelt | .schadenersatz | .gewinn => true
  | _ => false

/-- § 56 Abs 2 und 3: Gefahrenvoraussetzung. Geld: nur bei gewerbsmäßiger Verletzung und wahrscheinlicher Gefährdung (Abs 2, „wenn“:
    sonst sagt Abs 2 nichts, § 381 EO bleibt). Unterlassung und Beseitigung: auch ohne die Voraussetzungen des § 381 EO (Abs 3).
    @key 10002180/p56/abs1/satz1
    @key 10002180/p56/abs2
    @key 10002180/p56/abs3 -/
def verfuegungOhne381 (a : Gesichert) (gewerbsmaessig gefaehrdungWahrscheinlich : Wertung) : Anspruchsfolge :=
  if a.istGeld then folgtWenn (und gewerbsmaessig gefaehrdungWahrscheinlich) else .besteht

/-- § 56 Abs 1 Satz 2: Gestützt auf eine Marke, gegen die ein Verfallsantrag wegen Nichtbenutzung möglich ist, gibt es die Verfügung nur
    bei glaubhaft gemachter Benutzung (zu allen dort genannten Zeitpunkten). Sonst sperrt der Satz nicht.
    @key 10002180/p56/abs1/satz2
    @key 10002180/p56/abs1/satz3 -/
def verfuegungNachAbs1 (klage : Datum) (verfallsantragMoeglich benutzungGlaubhaft : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else ausgeschlossenWenn (und verfallsantragMoeglich (nicht benutzungGlaubhaft))

/-- § 56 Abs 4: Ohne Anhörung des Gegners? Auf Antrag, bei wahrscheinlich nicht wiedergutzumachendem Schaden durch Verzögerung oder bei
    Gefahr, dass Beweise vernichtet werden. Gilt für Verfügungen nach Abs 1.
    @key 10002180/p56/abs4 -/
def ohneAnhoerung (antrag : Bool) (unersetzlicherSchadenWahrscheinlich beweisvernichtungGefahr : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ofBool antrag) (oder unersetzlicherSchadenWahrscheinlich beweisvernichtungGefahr))

/-- § 56a: Ausschließlich das Handelsgericht Wien (für Klagen ab 1. Jänner 2014, § 77c Abs 3); früher offen.
    @key 10002180/p56a/t1 -/
def handelsgerichtWien (klage : Datum) : Wertung := if Datum.lt klage ⟨2014, 1, 1⟩ then .offen else .ja

/-! ## § 56b: Einwände des Beklagten -/

/-- § 56b Abs 1: Könnte die Marke im Zeitpunkt der Klage wegen Nichtbenutzung gelöscht werden (§ 33a)? Dann kann der Inhaber sich nicht
    widersetzen. Rechnung: `Verfall.verfallWegenNichtbenutzung`.
    @key 10002180/p56b/abs1 -/
def einwandAus56b (klage : Datum) (beginn : Option Datum) (benutzungNachgewiesen : Wertung) (e : Verfall.Entschuldigung) :
    Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else ausgeschlossenWenn (Verfall.verfallWegenNichtbenutzung beginn klage benutzungNachgewiesen e)

/-- § 56b Abs 2: Die jüngere Marke darf benutzt werden, wenn der Inhaber der älteren sie nicht löschen lassen könnte. `a`: der
    hypothetische Löschungsantrag am Tag der Klage; Duldung (§ 58), Zustimmung und die Frist für Einwände vor dem Patentamt bleiben außer
    Betracht.
    @key 10002180/p56b/abs2 -/
def juengereMarkeNachAbs2 (a : Loeschung.Antrag30) : Anspruchsfolge :=
  match Loeschung.ausgang30 { a with duldung := .nein, einwaendeRechtzeitig := true, zugestimmt := .nein, nurAnmeldung := false } with
  | .abweisen => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtAusDieser

/-- § 56b Abs 3: Eine jüngere Unionsmarke darf benutzt werden, wenn sie nicht nach Art 60 Abs 1, 3 oder 4 oder Art 64 Abs 2 der
    Verordnung (EU) 2017/1001 für nichtig erklärt werden könnte.
    @key 10002180/p56b/abs3 -/
def juengereUnionsmarke (klage : Datum) (nichtigErklaerbar : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen else ausgeschlossenWenn (nicht nichtigErklaerbar)

/-- §§ 56b Abs 4 und 58 Abs 2: Der Inhaber der jüngeren Marke kann die ältere nicht untersagen, obwohl sie ihm gegenüber nicht mehr
    geltend gemacht werden kann. `aeltereGesperrt`: Ergebnis eines der Einwände.
    @key 10002180/p56b/abs4
    @key 10002180/p58/abs2 -/
def juengererInhaberGegenAeltere (klage : Datum) (aeltereGesperrt : Anspruchsfolge) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else match aeltereGesperrt with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtAusDieser

/-! ## § 57: Unterbrechung und Bindung -/

/-- § 57: Muss das Gericht die Entscheidung des Patentamts zugrunde legen? Wenn es unterbrochen hat, um die rechtskräftige Entscheidung
    über die schon davor oder während des Verfahrens anhängig gemachte Vorfrage abzuwarten.
    @key 10002180/p57/t1 -/
def gerichtGebunden (unterbrochen vorfrageBeimPatentamtAnhaengig rechtskraeftigEntschieden : Bool) : Anspruchsfolge :=
  folgtWenn (ofBool (unterbrochen && vorfrageBeimPatentamtAnhaengig && rechtskraeftigEntschieden))

/-! ## § 58: Verwirkung durch Duldung -/

/-- Worauf sich der Inhaber der älteren Marke stützt. -/
inductive AeltereMarke where
  | registriert
  /-- Angemeldet, „vorbehaltlich ihrer Registrierung“. -/
  | angemeldet (registriertWird : Wertung)
  /-- Notorisch bekannte Marke nach Art 6bis der Pariser Verbandsübereinkunft. -/
  | notorisch (istNotorisch : Wertung)
  /-- Anderes älteres Recht; Abs 1 nennt es nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 58 Abs 1 Satz 2: Zählt das Recht als ältere Marke? -/
def AeltereMarke.zaehlt : AeltereMarke → Wertung
  | .registriert => .ja
  | .angemeldet w => w
  | .notorisch w => w
  | .anderes => .offen

/-- § 58 Abs 1: Ist die Klage wegen der geduldeten Benutzung der jüngeren registrierten Marke verwirkt? Fünf aufeinanderfolgende Jahre
    Duldung in Kenntnis, beginnend frühestens mit der Eintragung (EuGH C-482/09; `Loeschung.duldungsEinwand`); nur für die Waren, für die
    die jüngere Marke benutzt wurde; nicht bei bösgläubiger Anmeldung. `kenntnisSeit`: seit wann der Inhaber der älteren Marke von der
    Benutzung im Inland wusste und sie hinnahm (`none`: nie).
    @key 10002180/p58/abs1/satz1
    @key 10002180/p58/abs1/satz2 -/
def verwirkung (m : AeltereMarke) (kenntnisSeit : Option Datum) (eintragungJuengere klage : Datum) (boesglaeubig fuerDieseWaren : Wertung) :
    Anspruchsfolge :=
  ausgeschlossenWenn (und m.zaehlt (und fuerDieseWaren (Loeschung.duldungsEinwand kenntnisSeit eintragungJuengere klage boesglaeubig)))

/-- § 58 Abs 3: Gegenüber einer jüngeren Unionsmarke ist das Untersagungsrecht verwirkt, wenn diese nach Art 61 Abs 1 oder 2 der
    Verordnung (EU) 2017/1001 nicht mehr für nichtig erklärt werden könnte.
    @key 10002180/p58/abs3 -/
def verwirktGegenUnionsmarke (klage : Datum) (nichtMehrNichtigErklaerbar : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen else ausgeschlossenWenn nichtMehrNichtigErklaerbar

/-! ## § 59: Gebot an Herausgeber von Druckwerken -/

/-- § 59 Abs 1 und 2: Kann ein Gebot an den Verlag oder Verbreiter ergehen? Bei Exekutionstitel auf Unterlassung (auf Antrag des
    betreibenden Gläubigers) oder als einstweilige Verfügung (auf Antrag der gefährdeten Partei), wenn die Kundgebung in einem Druckwerk
    erscheint, über das der Verpflichtete nicht verfügt. „Kann“: Das Gericht entscheidet.
    @key 10002180/p59/abs1
    @key 10002180/p59/abs2/satz1
    @key 10002180/p59/abs2/satz2 -/
def gebotAnVerlagZulaessig (titelOderGefaehrdet antrag : Bool) (verpflichteterVerfuegtNicht : Wertung) : Anspruchsfolge :=
  folgtWenn (und (ofBool (titelOderGefaehrdet && antrag)) verpflichteterVerfuegtNicht)

/-- § 59 Abs 3: Schadenersatz bei Zuwiderhandeln gegen das Gebot: § 53 Abs 2 Z 1 (bei Verschulden) und Abs 4 sinngemäß.
    @key 10002180/p59/abs3 -/
def zuwiderhandlungsErsatz (v : Verletzung.Verschulden) : Anspruchsfolge :=
  if Verletzung.schuldhaft v then .besteht else .nichtAusDieser

/-! ## Sätze -/

/-- Die Verletzung am 2. März 2026, bekannt seit 5. März. -/
def markenfall : Fall :=
  let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 5⟩ }
  { handlung := ⟨2026, 3, 2⟩, schadenseintritt := ⟨2026, 3, 2⟩, schaden := k, schaediger := k, ursache := k, geburt := .volljaehrig, hindernis := .keines }

/-- Drei Jahre ab Kenntnis, für Geld und für die Unterlassung; die Klage auf Rechnungslegung hält die Frist offen; eine
    gewerbsmäßige Straftat verlängert die Geldansprüche auf dreißig Jahre. -/
theorem marke_verjaehrung_beispiele :
    geldklageRechtzeitig markenfall none .nein ⟨2029, 3, 5⟩ = some .ja ∧ geldklageRechtzeitig markenfall none .ja ⟨2029, 3, 6⟩ = some .nein ∧
    geldklageRechtzeitig markenfall (some ⟨2029, 3, 5⟩) .ja ⟨2030, 1, 8⟩ = some .ja ∧
    geldklageRechtzeitig markenfall (some ⟨2029, 3, 6⟩) .ja ⟨2030, 1, 8⟩ = some .nein ∧
    geldklageRechtzeitig markenfall (some ⟨2028, 2, 2⟩) .ja ⟨2028, 2, 1⟩ = none ∧
    geldklageRechtzeitig { markenfall with vorsatzstraftat := true } none .nein ⟨2040, 3, 6⟩ = some .ja ∧
    unterlassungRechtzeitig markenfall false ⟨2029, 3, 5⟩ = .ja ∧ unterlassungRechtzeitig markenfall false ⟨2029, 3, 6⟩ = .nein ∧
    unterlassungRechtzeitig markenfall true ⟨2029, 3, 6⟩ = .offen ∧
    unterlassungRechtzeitig { markenfall with vorsatzstraftat := true } false ⟨2029, 3, 6⟩ = .offen ∧
    unterlassungRechtzeitig { markenfall with vorsatzstraftat := true } false ⟨2029, 3, 5⟩ = .ja := by decide +kernel

theorem marke_verfuegung_beispiele :
    verfuegungOhne381 .unterlassung .nein .nein = .besteht ∧ verfuegungOhne381 .beseitigung .nein .nein = .besteht ∧
    verfuegungOhne381 .entgelt .ja .ja = .besteht ∧ verfuegungOhne381 .schadenersatz .nein .ja = .nichtAusDieser ∧
    verfuegungOhne381 .gewinn .ja .offen = .offen ∧
    verfuegungNachAbs1 ⟨2019, 1, 14⟩ .ja .nein = .ausgeschlossen ∧ verfuegungNachAbs1 ⟨2019, 1, 14⟩ .ja .ja = .nichtAusDieser ∧
    verfuegungNachAbs1 ⟨2027, 1, 4⟩ .nein .nein = .nichtAusDieser ∧ verfuegungNachAbs1 ⟨2027, 1, 4⟩ .offen .nein = .offen ∧
    verfuegungNachAbs1 ⟨2019, 1, 13⟩ .ja .nein = .offen ∧
    ohneAnhoerung true .ja .nein = .besteht ∧ ohneAnhoerung true .nein .ja = .besteht ∧ ohneAnhoerung true .nein .nein = .nichtAusDieser ∧
    ohneAnhoerung false .ja .ja = .nichtAusDieser ∧
    handelsgerichtWien ⟨2014, 1, 1⟩ = .ja ∧ handelsgerichtWien ⟨2013, 12, 31⟩ = .offen := by decide +kernel

/-- Eine ältere Marke, die der Inhaber selbst nicht benutzt hat, sperrt nichts; ein Widerspruch gegen die jüngere Marke ohne
    Löschungsanspruch ebenso. -/
def klageAntrag : Loeschung.Antrag30 :=
  { antrag := ⟨2027, 1, 4⟩, frueherAngemeldet := .ja, doppelteIdentitaet := .ja, verwechslungsgefahr := .nein, bekannt := .nein,
    unlautereAusnutzung := .nein, duldung := .nein, ohneUnterscheidungskraft := .nein, zuSchwachFuerVerwechslung := .nein,
    unbenutzt := .nein, einwaendeRechtzeitig := true, zugestimmt := .nein, nurAnmeldung := false }

theorem marke_einwaende_beispiele :
    einwandAus56b ⟨2027, 1, 4⟩ (some ⟨2020, 1, 1⟩) .nein (.rechtfertigung .nein) = .ausgeschlossen ∧
    einwandAus56b ⟨2027, 1, 4⟩ (some ⟨2020, 1, 1⟩) .ja (.rechtfertigung .nein) = .nichtAusDieser ∧
    einwandAus56b ⟨2027, 1, 4⟩ (some ⟨2024, 1, 1⟩) .nein (.rechtfertigung .nein) = .nichtAusDieser ∧
    einwandAus56b ⟨2019, 1, 13⟩ (some ⟨2010, 1, 1⟩) .nein (.rechtfertigung .nein) = .offen ∧
    juengereMarkeNachAbs2 klageAntrag = .nichtAusDieser ∧
    juengereMarkeNachAbs2 { klageAntrag with unbenutzt := .ja } = .ausgeschlossen ∧
    juengereMarkeNachAbs2 { klageAntrag with ohneUnterscheidungskraft := .offen } = .offen ∧
    juengereMarkeNachAbs2 { klageAntrag with duldung := .ja, zugestimmt := .ja, einwaendeRechtzeitig := false, unbenutzt := .ja } = .ausgeschlossen ∧
    juengereMarkeNachAbs2 { klageAntrag with doppelteIdentitaet := .nein } = .ausgeschlossen ∧
    juengereUnionsmarke ⟨2027, 1, 4⟩ .nein = .ausgeschlossen ∧ juengereUnionsmarke ⟨2027, 1, 4⟩ .ja = .nichtAusDieser ∧
    juengereUnionsmarke ⟨2019, 1, 13⟩ .nein = .offen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ .ausgeschlossen = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ .nichtAusDieser = .nichtAusDieser ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ .offen = .offen ∧ juengererInhaberGegenAeltere ⟨2019, 1, 13⟩ .ausgeschlossen = .offen ∧
    gerichtGebunden true true true = .besteht ∧ gerichtGebunden false true true = .nichtAusDieser ∧
    gerichtGebunden true false true = .nichtAusDieser ∧ gerichtGebunden true true false = .nichtAusDieser := by decide +kernel

/-- Fünf Jahre Duldung sperren die Klage, aber erst ab der Eintragung, nicht bei Bösgläubigkeit und nur für die benutzten Waren. -/
theorem marke_verwirkung_beispiele :
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .ausgeschlossen ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2025, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .nichtAusDieser ∧
    verwirkung .registriert none ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .ja = .nichtAusDieser ∧
    verwirkung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = .nichtAusDieser ∧
    verwirkung (.angemeldet .offen) (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .offen ∧
    verwirkung (.notorisch .ja) (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .ausgeschlossen ∧
    verwirkung .anderes (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .offen ∧
    verwirktGegenUnionsmarke ⟨2027, 1, 4⟩ .ja = .ausgeschlossen ∧ verwirktGegenUnionsmarke ⟨2027, 1, 4⟩ .nein = .nichtAusDieser ∧
    verwirktGegenUnionsmarke ⟨2019, 1, 13⟩ .ja = .offen ∧
    gebotAnVerlagZulaessig true true .ja = .besteht ∧ gebotAnVerlagZulaessig true false .ja = .nichtAusDieser ∧
    gebotAnVerlagZulaessig false true .ja = .nichtAusDieser ∧ gebotAnVerlagZulaessig true true .nein = .nichtAusDieser ∧
    zuwiderhandlungsErsatz .leicht = .besteht ∧ zuwiderhandlungsErsatz .keines = .nichtAusDieser := by decide +kernel

/-- Die heutige Fassung gilt ab dem 14. Jänner 2019; am Tag selbst ist nichts mehr offen. -/
theorem marke_einwaende_stichtag :
    einwandAus56b ⟨2019, 1, 14⟩ (some ⟨2010, 1, 1⟩) .nein (.rechtfertigung .nein) = .ausgeschlossen ∧
    juengereUnionsmarke ⟨2019, 1, 14⟩ .nein = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2019, 1, 14⟩ .ausgeschlossen = .ausgeschlossen ∧
    verwirktGegenUnionsmarke ⟨2019, 1, 14⟩ .ja = .ausgeschlossen := by decide +kernel

/-- Endet die Frist am Karfreitag (30. März 2029), bleibt der Dienstag nach Ostern offen; eine Klage am selben Tag wie die
    Rechnungslegungsklage zählt. -/
theorem marke_verjaehrung_karfreitag :
    let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 30⟩ }
    let f := { markenfall with schaden := k, schaediger := k, ursache := k }
    geldklageRechtzeitig f none .nein ⟨2029, 4, 3⟩ = some .offen ∧ unterlassungRechtzeitig f false ⟨2029, 4, 3⟩ = .offen ∧
    geldklageRechtzeitig markenfall (some ⟨2029, 3, 5⟩) .ja ⟨2029, 3, 5⟩ = some .ja := by decide +kernel

end AustrianLawLean.MarkSchG.Durchsetzung
