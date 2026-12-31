import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.MarkSchG.Loeschung

/-!
# Marke: Verjährung, einstweilige Verfügung, Einwände und Verwirkung (§§ 55, 56 bis 59 MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 55 (`NOR12041094`), § 56 (`NOR40209585`), § 56a (`NOR40152751`), § 56b (`NOR40209599`), § 57 (`NOR12028579`), § 58 (`NOR40209586`), § 59 (`NOR40078578`).

Ergänzend gelesen (RIS, geltende Fassung vom 31. Dezember 2026): Patentgesetz 1970 (Gesetzesnummer `10002181`): § 154 (`NOR40059535`). ABGB (Gesetzesnummer `10001622`): § 1489 (`NOR12019236`), § 1497 (`NOR12019245`). UWG (Gesetzesnummer `10002665`): § 20 (`NOR12033593`). EO (Gesetzesnummer `10001700`): § 379 (`NOR40233891`), § 389 (`NOR40254172`). Richtlinie (EU) 2015/2436 Art 8 und 18 (CELLAR).

Zitate:
* **§ 20 Abs 2 UWG:** „Solange ein gesetzwidriger Zustand fortbesteht, bleibt der Anspruch auf seine Beseitigung (§ 15) und auf Unterlassung der Gesetzesverletzung gewahrt.“
* **§ 389 Abs 1 EO:** „sind diese Tatsachen und, sofern nicht schon ein den Anspruch zuerkennendes Urteil vorliegt, auch der von der gefährdeten Partei behauptete Anspruch auf Verlangen des Gerichtes glaubhaft zu machen“.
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

Abfrage `ris.py judikatur "MSchG §N" --gericht Justiz` für §§ 55 bis 59; `"PatG §154"`, `"ABGB §1489"`. Im Volltext gelesen: 4Ob143/04i, 4Ob317/85 (zur Verjährung des Unterlassungsanspruchs). Von 6Ob92/21d und 6Ob239/20w nur die Abschnitte zur langen Verjährungsfrist.
* **RS0119308 (OGH 4Ob143/04i):** »Der Unterlassungsanspruch auf Grund einer Markenrechtsverletzung nach § 51 MSchG verjährt gleich dem Unterlassungsanspruch wegen einer Patentrechtsverletzung in drei Jahren.« Der Beginn ist in der Entscheidung mit Kenntnis des Eingriffs und des Verletzers angegeben (§ 1489 ABGB analog). Ob der Anspruch während eines andauernden Eingriffs verjährt, war dort nicht zu entscheiden.
* **RS0071360 (OGH 4Ob317/85, zu § 154 PatG):** »Auf die Frist für die Verjährung von Ansprüchen auf Unterlassung von Verstößen gegen das PatG ist § 1489 ABGB analog anzuwenden. Der Unterlassungsanspruch bleibt jedoch - analog § 20 Abs 2 UWG - auch nach Ablauf der Verjährungsfrist gewahrt, solange ein gesetzwidriger Zustand fortbesteht.« Für die Marke ist das eine **Analogie aus dem Patentrecht** (RS0119308 stellt die Marke dem Patent gleich): `unterlassungRechtzeitig` gibt bei andauerndem Zustand `ja`.
* **RS0034393 (OGH):** »Die dreißigjährige Frist des § 1489 ABGB gilt nur gegenüber dem Verbrecher selbst, nicht aber gegen Dritte.« **RS0133754 (OGH 6Ob92/21d):** Schädigt ein Organ einer juristischen Person durch eine qualifiziert strafbare Handlung, gilt die lange Frist auch gegen die juristische Person, vor Inkrafttreten des VbVG (1. Jänner 2006) »jedenfalls dann, wenn der wirtschaftliche Erfolg der strafbaren Handlung im Vermögen der juristischen Person eintrat«; seit dem VbVG nach 6Ob239/20w auch sonst. Eingabe `Taeterschaft`.
* **RS0067025 (OGH):** »Sofern nicht die Voraussetzungen des § 57 MSchG vorliegen oder über ein Löschungsbegehren des Beklagten schon vor Beginn des Rechtsstreites rechtskräftig abschlägig entschieden wurde, ist das Gericht bei der Beurteilung des wettbewerbsrechtlichen Schutzes nach den Bestimmungen des UWG, der durch die Eintragung seiner Marke in das Markenregister erworben wird, an die Entscheidung des Patentamtes nicht gebunden.« Ergänzt `gerichtGebunden`; der Fall einer schon rechtskräftig abgewiesenen Löschung ist nicht gerechnet.
* **RS0119756 (OGH):** »Wer sich auf diese Bestimmung beruft, muss behaupten und beweisen, dass dem Inhaber des älteren Zeichens die Benutzung des jüngeren Zeichens bekannt war.« Deshalb ist `kenntnisSeit` ohne Nachweis `none`.
* **RS0125301 (OGH):** Verwirkt wird nur der Anspruch zum geduldeten Sachverhalt; in `verwirkung` die Eingabe `fuerDieseWaren`.

## Spannungen

* **Verjährung gerichtlich strafbarer Verletzungen:** § 1489 Satz 2 ABGB gibt dreißig Jahre, wenn der Schaden aus einer nur vorsätzlich begehbaren Straftat mit mehr als einjähriger Freiheitsstrafe entstand; gewerbsmäßige Markenverletzung ist mit bis zu zwei Jahren bedroht (§ 60 Abs 1 MSchG). Gegen den Täter rechnet das Modell das für den **Schadenersatz**; für Entgelt, Gewinn und Rechnungslegung ist es offen (§ 154 PatG wendet § 1489 auf alle an, Satz 2 spricht aber vom Schaden; kein Beleg). Für die Unterlassung ist offen, ob Satz 2 analog gilt.
* **Nach dem Ende eines Rechnungslegungsverfahrens:** § 154 Satz 2 PatG und § 1497 ABGB geben eine Unterbrechung, die mit dem Verfahren endet; ob danach eine neue dreijährige Frist läuft, ist ohne gelesenen Beleg nicht gerechnet (`offen`).
* **Feststellungsantrag:** § 154 Satz 2 PatG nennt ihn (§ 163 PatG). Ob es im Markenrecht ein Gegenstück gibt, ist offen; ein behaupteter Antrag macht ein sonst verspätetes Ergebnis nur `offen`.
* **§ 56b Abs 2 gegen den Wortlaut:** Er nennt § 30 Abs 2 und 4 bis 6, nicht Abs 1; wörtlich genommen könnte auch bei bloßer Verwechslungsgefahr nichts untersagt werden. Art 18 Abs 1 Richtlinie (EU) 2015/2436 sperrt die Untersagung nur, wenn die jüngere Marke ‚nach Maßgabe von Artikel 8, Artikel 9 Absätze 1 oder 2 oder Artikel 46 Absatz 3 nicht für nichtig erklärt werden könnte‘ (Art 8: Einreden der schwachen älteren Marke; Art 9: Duldung; Art 46 Abs 3: Nichtbenutzung). Lesart: `juengereMarkeNachAbs2` sagt `ausgeschlossen` nur, wenn ein Löschungsgrund aus § 30 Abs 1 oder 2 besteht und eine Einrede ihn nimmt; fehlt jeder Grund, trägt § 56b Abs 2 nichts (`nichtAusDieser`).

## Nicht modelliert

* Exekutive Durchsetzung (EO § 355) selbst.
* Beweissicherung im Einzelnen (§ 56 Abs 1 Satz 1 Fall 2 wird nur als zulässiger Zweck genannt).
* Die übrigen Voraussetzungen einer einstweiligen Verfügung (Bescheinigung des Anspruchs, § 389 EO; Sicherheitsleistung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 56a, 56b, 57, 58, 59 MSchG 1970, § 154 PatG, OGH RS0119308, RS0071360, RS0034393 | `marke_verjaehrung_beispiele`, `marke_verjaehrung_straftat`, `marke_unterlassung_verjaehrung_beispiele`, `marke_verfuegung_beispiele`, `marke_einwaende_beispiele`, `marke_verwirkung_beispiele`

namespace AustrianLawLean.MarkSchG.Durchsetzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)
open AustrianLawLean.ABGB.VerjaehrungSchadenersatz (Fall klageRechtzeitig)

/-! ## Verjährung (§ 55 MSchG mit § 154 PatG und § 1489 ABGB) -/

/-- Welcher Geldanspruch (§ 154 PatG: auch Rechnungslegung). -/
inductive Geldanspruch where
  | schadenersatz
  | entgelt
  | gewinn
  | rechnungslegung
  deriving DecidableEq, Repr

/-- Wer beklagt ist, für die dreißigjährige Frist (RS0034393, RS0133754). -/
inductive Taeterschaft where
  /-- Die Person, die die Straftat selbst begangen hat. -/
  | selbst
  /-- Eine juristische Person, deren Organ sie begangen hat. -/
  | juristischePersonOrganTat
  /-- Jemand anderer, etwa der Inhaber nach § 54. -/
  | dritter
  | unklar
  deriving DecidableEq, Repr

/-- Trifft die dreißigjährige Frist diese Person? Für die juristische Person ab dem VbVG (1. Jänner 2006) nach 6Ob239/20w; früher nur
    mit weiteren Voraussetzungen (RS0133754), offen. -/
def Taeterschaft.dreissigJahre (handlung : Datum) : Taeterschaft → Wertung
  | .selbst => .ja
  | .juristischePersonOrganTat => if Datum.lt handlung ⟨2006, 1, 1⟩ then .offen else .ja
  | .dritter => .nein
  | .unklar => .offen

/-- Eine Klage auf Rechnungslegung, die die Verjährung unterbrechen kann. `verfahrenBeendet`: Tag, an dem das Verfahren endete, `none`,
    solange es läuft. -/
structure Rechnungslegungsklage where
  eingebracht : Datum
  /-- Gehörig fortgesetzt oder erfolgreich (§ 1497 ABGB). -/
  fortgesetzt : Wertung
  verfahrenBeendet : Option Datum
  deriving DecidableEq, Repr

/-- Die Fristen nach § 1489 ABGB für diesen Anspruch, ohne eine Klage auf Rechnungslegung: drei Jahre ab Kenntnis, bei einer Straftat
    gegen den Täter für Schadenersatz dreißig Jahre ab der Handlung; für Entgelt, Gewinn und Rechnungslegung ist diese Verlängerung offen. -/
def fristNach1489 (f : Fall) (art : Geldanspruch) (t : Taeterschaft) (hemmung : Bool) (tag : Datum) : Wertung :=
  let kurz := klageRechtzeitig (argKalender .offen) { f with vorsatzstraftat := false } tag hemmung
  if !f.vorsatzstraftat then kurz
  else
    let lang := klageRechtzeitig (argKalender .offen) f tag hemmung
    let taeter : Wertung := match t.dreissigJahre f.handlung with
      | .ja => lang
      | .nein => kurz
      | .offen => if lang = kurz then kurz else .offen
    match art with
    | .schadenersatz => taeter
    | _ => if taeter = kurz then kurz else .offen

/-- § 154 PatG: Ist die Klage auf Geld oder Rechnungslegung am Tag `klage` rechtzeitig? Eine davor eingebrachte, rechtzeitige und gehörig
    fortgesetzte Klage auf Rechnungslegung unterbricht die Frist, solange ihr Verfahren läuft; danach ist es offen (ob eine neue Frist
    läuft, ist nicht belegt), nie `ja`. `feststellungsantrag`: ein Antrag nach Art des § 163 PatG ist behauptet; `hemmungOderAnerkenntnis`:
    Vergleichsgespräche, Anerkenntnis oder eine andere Hemmung oder Unterbrechung nach §§ 1494 bis 1497 ABGB. Beides macht ein sonst
    verspätetes Ergebnis nur `offen`.
    @key 10002180/p55/t1 -/
def geldklageRechtzeitig (f : Fall) (art : Geldanspruch) (t : Taeterschaft) (r : Option Rechnungslegungsklage)
    (feststellungsantrag hemmungOderAnerkenntnis : Bool) (klage : Datum) : Wertung :=
  let h := feststellungsantrag || hemmungOderAnerkenntnis
  let am (a : Geldanspruch) (d : Datum) := fristNach1489 f a t h d
  match r with
  | none => am art klage
  | some r =>
    if Datum.lt klage r.eingebracht then am art klage
    else
      let gehalten := und (am .rechnungslegung r.eingebracht) r.fortgesetzt
      let unterbrochen : Wertung := match r.verfahrenBeendet with
        | none => gehalten
        | some e =>
          if Datum.lt e r.eingebracht then .offen
          else if Datum.lt e klage then (if gehalten = .nein then .nein else .offen)
          else gehalten
      oder (am art klage) unterbrochen

/-- § 55 mit § 1489 ABGB analog (RS0119308): Unterlassungsklage rechtzeitig? Drei Jahre ab Kenntnis des Eingriffs und des Verletzers;
    solange der gesetzwidrige Zustand fortbesteht, bleibt der Anspruch gewahrt (RS0071360, Analogie aus dem Patentrecht zu § 20 Abs 2
    UWG). Ob die dreißig Jahre für Straftaten auch hier gelten, ist offen (außer gegen Dritte). Rechnungslegungsklagen unterbrechen die
    Unterlassung nicht.
    @key 10002180/p55/t1 -/
def unterlassungRechtzeitig (f : Fall) (zustandDauertAn : Wertung) (t : Taeterschaft) (hemmungOderAnerkenntnis : Bool) (klage : Datum) :
    Wertung :=
  let kurz := klageRechtzeitig (argKalender .offen) { f with vorsatzstraftat := false } klage hemmungOderAnerkenntnis
  let ohneZustand : Wertung :=
    if !f.vorsatzstraftat then kurz
    else if t.dreissigJahre f.handlung = .nein then kurz
    else if klageRechtzeitig (argKalender .offen) f klage hemmungOderAnerkenntnis = kurz then kurz
    else .offen
  match zustandDauertAn with
  | .ja => .ja
  | .nein => ohneZustand
  | .offen => if ohneZustand = .ja then .ja else .offen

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

/-- § 56 Abs 2 und 3: Nur die **Gefahrenvoraussetzung** einer einstweiligen Verfügung. `besteht`: nach diesen Absätzen ist sie erfüllt oder
    nicht nötig. Das heißt nicht, dass die Verfügung ergeht: Der Anspruch selbst ist auf Verlangen glaubhaft zu machen (§ 389 Abs 1 EO), und
    Abs 1 Satz 2 kann sperren. Geld: bei gewerbsmäßiger Verletzung und wahrscheinlicher Gefährdung (Abs 2, „wenn“: sonst sagt Abs 2 nichts;
    Geldforderungen sichert dann § 379 EO). Unterlassung und Beseitigung: auch ohne die Voraussetzungen des § 381 EO (Abs 3).
    @key 10002180/p56/abs1/satz1
    @key 10002180/p56/abs2
    @key 10002180/p56/abs3 -/
def gefahrenvoraussetzungNach56 (a : Gesichert) (gewerbsmaessig gefaehrdungWahrscheinlich : Wertung) : Anspruchsfolge :=
  if a.istGeld then folgtWenn (und gewerbsmaessig gefaehrdungWahrscheinlich) else .besteht

/-- § 56 Abs 1 Satz 2: Gestützt auf eine Marke, gegen die ein Verfallsantrag wegen Nichtbenutzung möglich ist, gibt es die Verfügung nur,
    wenn glaubhaft gemacht wird, dass der Verfallsgrund des § 33a nicht vorliegt (zu allen dort genannten Zeitpunkten): Benutzung oder
    Rechtfertigung der Nichtbenutzung (§ 33a Abs 1 und 2). Sonst sperrt der Satz nicht.
    @key 10002180/p56/abs1/satz2
    @key 10002180/p56/abs1/satz3 -/
def verfuegungNachAbs1 (klage : Datum) (verfallsantragMoeglich benutzungGlaubhaft rechtfertigungGlaubhaft : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else ausgeschlossenWenn (und verfallsantragMoeglich (nicht (oder benutzungGlaubhaft rechtfertigungGlaubhaft)))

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
    widersetzen, aber „nur soweit“: Das Ergebnis gilt je Ware oder Dienstleistung, für die die Marke löschbar ist. Rechnung:
    `Verfall.verfallWegenNichtbenutzung`.
    @key 10002180/p56b/abs1 -/
def einwandAus56b (klage : Datum) (beginn : Option Datum) (benutzungNachgewiesen : Wertung) (e : Verfall.Entschuldigung) :
    Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else ausgeschlossenWenn (Verfall.verfallWegenNichtbenutzung beginn klage benutzungNachgewiesen e)

/-- § 56b Abs 2: Die jüngere Marke darf benutzt werden, wenn der Inhaber der älteren sie nicht löschen lassen könnte. `a`: der
    hypothetische Löschungsantrag am Tag der Klage; Duldung (§ 58), Zustimmung und die Frist für Einwände vor dem Patentamt bleiben außer
    Betracht. `ausgeschlossen` nur, wenn ein Grund aus § 30 Abs 1 oder 2 besteht und eine Einrede ihn nimmt (Lesart, Spannungen).
    @key 10002180/p56b/abs2 -/
def juengereMarkeNachAbs2 (a : Loeschung.Antrag30) : Anspruchsfolge :=
  match Loeschung.ausgang30 { a with duldung := .nein, einwaendeRechtzeitig := true, zugestimmt := .nein } with
  | .abweisen => match a.grund with
    | .ja => .ausgeschlossen
    | .nein => .nichtAusDieser
    | .offen => .offen
  | .offen => .offen
  | _ => .nichtAusDieser

/-- § 56b Abs 3: Eine jüngere Unionsmarke darf benutzt werden, wenn sie nicht nach Art 60 Abs 1, 3 oder 4 oder Art 64 Abs 2 der
    Verordnung (EU) 2017/1001 für nichtig erklärt werden könnte.
    @key 10002180/p56b/abs3 -/
def juengereUnionsmarke (klage : Datum) (nichtigErklaerbar : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen else ausgeschlossenWenn (nicht nichtigErklaerbar)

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
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else ausgeschlossenWenn (und m.zaehlt (und fuerDieseWaren (Loeschung.duldungsEinwand kenntnisSeit eintragungJuengere klage boesglaeubig)))

/-- § 58 Abs 3: Gegenüber einer jüngeren Unionsmarke ist das Untersagungsrecht verwirkt, wenn diese nach Art 61 Abs 1 oder 2 der
    Verordnung (EU) 2017/1001 nicht mehr für nichtig erklärt werden könnte.
    @key 10002180/p58/abs3 -/
def verwirktGegenUnionsmarke (klage : Datum) (nichtMehrNichtigErklaerbar : Wertung) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen else ausgeschlossenWenn nichtMehrNichtigErklaerbar

/-! ## §§ 56b Abs 4 und 58 Abs 2: Der Inhaber der jüngeren Marke -/

/-- Die drei Gründe, aus denen die ältere Marke der jüngeren gegenüber nicht mehr geltend gemacht werden kann. -/
inductive Sperre where
  /-- § 56b Abs 2: kein Löschungsanspruch gegen die jüngere Marke. -/
  | juengereMarke (a : Loeschung.Antrag30)
  /-- § 56b Abs 3: die jüngere Unionsmarke ist nicht nichtig erklärbar. -/
  | unionsmarke (nichtigErklaerbar : Wertung)
  /-- § 58 Abs 1: Duldung. -/
  | duldung (m : AeltereMarke) (kenntnisSeit : Option Datum) (eintragungJuengere : Datum) (boesglaeubig fuerDieseWaren : Wertung)
  deriving DecidableEq, Repr

/-- Die Folge der Sperre für den Inhaber der älteren Marke (Klagstag `klage`). -/
def Sperre.folge (klage : Datum) : Sperre → Anspruchsfolge
  | .juengereMarke a => juengereMarkeNachAbs2 { a with antrag := klage }
  | .unionsmarke n => juengereUnionsmarke klage n
  | .duldung m k e b w => verwirkung m k e klage b w

/-- §§ 56b Abs 4 und 58 Abs 2: Im Fall der Sperre nach § 56b Abs 2 oder 3 oder § 58 Abs 1 kann auch der Inhaber der jüngeren Marke die
    ältere nicht untersagen. Andere Sperren (§ 56b Abs 1, § 58 Abs 3) zählen nicht.
    @key 10002180/p56b/abs4
    @key 10002180/p58/abs2 -/
def juengererInhaberGegenAeltere (klage : Datum) (s : Sperre) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else match s.folge klage with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtAusDieser

/-! ## § 59: Gebot an Herausgeber von Druckwerken -/

/-- § 59 Abs 1 und 2: Kann ein Gebot an den Verlag oder Verbreiter ergehen? Bei Exekutionstitel auf Unterlassung (auf Antrag des
    betreibenden Gläubigers) oder als einstweilige Verfügung (auf Antrag der gefährdeten Partei), wenn die Kundgebung in einem Druckwerk
    erscheint, über das der Verpflichtete nicht verfügt. `kundgebungImDruckwerk`: die Kundgebung, auf die sich der Titel oder die Gefährdung
    bezieht, erscheint in diesem Druckwerk. „Kann“: Das Gericht entscheidet.
    @key 10002180/p59/abs1
    @key 10002180/p59/abs2/satz1
    @key 10002180/p59/abs2/satz2 -/
def gebotAnVerlagZulaessig (titelOderGefaehrdet antrag : Bool) (kundgebungImDruckwerk verpflichteterVerfuegtNicht : Wertung) :
    Anspruchsfolge :=
  folgtWenn (und (ofBool (titelOderGefaehrdet && antrag)) (und kundgebungImDruckwerk verpflichteterVerfuegtNicht))

/-- § 59 Abs 3 mit § 53 Abs 2 Z 1: Schadenersatz bei Zuwiderhandeln gegen das Gebot: nur bei Zuwiderhandlung, Verschulden und Schaden
    (auch entgangener Gewinn).
    @key 10002180/p59/abs3 -/
def zuwiderhandlungsErsatz (zuwidergehandelt : Wertung) (v : Verletzung.Verschulden) (schaden : Wertung) : Anspruchsfolge :=
  folgtWenn (und zuwidergehandelt (und (ofBool (Verletzung.schuldhaft v)) schaden))

/-- § 59 Abs 3 mit § 53 Abs 4: Entschädigung für Nachteile ohne Vermögensschaden, wie bei der Markenverletzung.
    @key 10002180/p59/abs3 -/
def zuwiderhandlungsEntschaedigung (zuwidergehandelt : Bool) (v : Verletzung.Verschulden)
    (nachteilOhneVermoegensschaden besondereUmstaende : Wertung) : Anspruchsfolge :=
  Ansprueche.immaterielleEntschaedigung zuwidergehandelt v nachteilOhneVermoegensschaden besondereUmstaende

/-! ## Sätze -/

/-- Die Verletzung am 2. März 2026, bekannt seit 5. März. -/
def markenfall : Fall :=
  let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 5⟩ }
  { handlung := ⟨2026, 3, 2⟩, schadenseintritt := ⟨2026, 3, 2⟩, schaden := k, schaediger := k, ursache := k, geburt := .volljaehrig, hindernis := .keines }

/-- Drei Jahre ab Kenntnis, für Geld und für die Unterlassung; solange ein Verfahren über die Rechnungslegung läuft, bleibt die Frist
    offen, danach ist nichts mehr sicher; dreißig Jahre nur für Schadenersatz und nur gegen den Täter. -/
theorem marke_verjaehrung_beispiele :
    geldklageRechtzeitig markenfall .entgelt .dritter none false false ⟨2029, 3, 5⟩ = .ja ∧
    geldklageRechtzeitig markenfall .entgelt .dritter none false false ⟨2029, 3, 6⟩ = .nein ∧
    geldklageRechtzeitig markenfall .entgelt .dritter none false true ⟨2029, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig markenfall .entgelt .dritter none true false ⟨2029, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, none⟩) false false ⟨2030, 1, 8⟩ = .ja ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, some ⟨2030, 1, 8⟩⟩) false false ⟨2030, 1, 8⟩ = .ja ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, some ⟨2030, 1, 8⟩⟩) false false ⟨2030, 1, 9⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, some ⟨2030, 1, 8⟩⟩) false false ⟨2060, 1, 4⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .nein, none⟩) false false ⟨2030, 1, 8⟩ = .nein ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .offen, none⟩) false false ⟨2030, 1, 8⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 6⟩, .ja, none⟩) false false ⟨2030, 1, 8⟩ = .nein ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 6⟩, .ja, some ⟨2030, 1, 8⟩⟩) false false ⟨2030, 1, 9⟩ = .nein ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2028, 2, 2⟩, .ja, none⟩) false false ⟨2028, 2, 1⟩ = .ja ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, some ⟨2029, 3, 4⟩⟩) false false ⟨2030, 1, 8⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 5⟩, .ja, some ⟨2029, 3, 5⟩⟩) false false ⟨2029, 3, 5⟩ = .ja := by
  decide +kernel

/-- Bei einer Straftat: dreißig Jahre gegen den Täter und die juristische Person für den Schadenersatz, offen für Entgelt und Gewinn und
    bei unklarer Täterschaft; gegen Dritte nur drei Jahre. -/
theorem marke_verjaehrung_straftat :
    let f := { markenfall with vorsatzstraftat := true }
    geldklageRechtzeitig f .schadenersatz .selbst none false false ⟨2040, 3, 6⟩ = .ja ∧
    geldklageRechtzeitig f .schadenersatz .juristischePersonOrganTat none false false ⟨2040, 3, 6⟩ = .ja ∧
    geldklageRechtzeitig f .schadenersatz .dritter none false false ⟨2040, 3, 6⟩ = .nein ∧
    geldklageRechtzeitig f .schadenersatz .unklar none false false ⟨2040, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig f .entgelt .selbst none false false ⟨2040, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig f .gewinn .selbst none false false ⟨2040, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig f .rechnungslegung .selbst none false false ⟨2040, 3, 6⟩ = .offen ∧
    geldklageRechtzeitig f .entgelt .selbst none false false ⟨2029, 3, 5⟩ = .ja ∧
    geldklageRechtzeitig f .schadenersatz .unklar none false false ⟨2029, 3, 5⟩ = .ja ∧
    geldklageRechtzeitig f .schadenersatz .selbst none false false ⟨2056, 3, 3⟩ = .nein ∧
    Taeterschaft.juristischePersonOrganTat.dreissigJahre ⟨2006, 1, 1⟩ = .ja ∧
    Taeterschaft.juristischePersonOrganTat.dreissigJahre ⟨2005, 12, 31⟩ = .offen := by decide +kernel

/-- Dauert der Eingriff an, ist die Unterlassungsklage immer rechtzeitig; sonst nach drei Jahren nicht mehr, außer die lange Frist
    kommt gegen den Täter in Betracht. -/
theorem marke_unterlassung_verjaehrung_beispiele :
    let f := { markenfall with vorsatzstraftat := true }
    unterlassungRechtzeitig markenfall .nein .dritter false ⟨2029, 3, 5⟩ = .ja ∧
    unterlassungRechtzeitig markenfall .nein .dritter false ⟨2029, 3, 6⟩ = .nein ∧
    unterlassungRechtzeitig markenfall .nein .dritter true ⟨2029, 3, 6⟩ = .offen ∧
    unterlassungRechtzeitig markenfall .ja .dritter false ⟨2040, 3, 6⟩ = .ja ∧
    unterlassungRechtzeitig markenfall .offen .dritter false ⟨2029, 3, 6⟩ = .offen ∧
    unterlassungRechtzeitig markenfall .offen .dritter false ⟨2029, 3, 5⟩ = .ja ∧
    unterlassungRechtzeitig f .nein .selbst false ⟨2029, 3, 6⟩ = .offen ∧
    unterlassungRechtzeitig f .nein .selbst false ⟨2029, 3, 5⟩ = .ja ∧
    unterlassungRechtzeitig f .nein .dritter false ⟨2029, 3, 6⟩ = .nein ∧
    unterlassungRechtzeitig f .nein .selbst false ⟨2060, 1, 4⟩ = .nein := by decide +kernel

theorem marke_verfuegung_beispiele :
    gefahrenvoraussetzungNach56 .unterlassung .nein .nein = .besteht ∧ gefahrenvoraussetzungNach56 .beseitigung .nein .nein = .besteht ∧
    gefahrenvoraussetzungNach56 .entgelt .ja .ja = .besteht ∧ gefahrenvoraussetzungNach56 .schadenersatz .nein .ja = .nichtAusDieser ∧
    gefahrenvoraussetzungNach56 .gewinn .ja .offen = .offen ∧
    verfuegungNachAbs1 ⟨2019, 1, 14⟩ .ja .nein .nein = .ausgeschlossen ∧
    verfuegungNachAbs1 ⟨2019, 1, 14⟩ .ja .ja .nein = .nichtAusDieser ∧
    verfuegungNachAbs1 ⟨2027, 1, 4⟩ .ja .nein .ja = .nichtAusDieser ∧ verfuegungNachAbs1 ⟨2027, 1, 4⟩ .ja .nein .offen = .offen ∧
    verfuegungNachAbs1 ⟨2027, 1, 4⟩ .nein .nein .nein = .nichtAusDieser ∧ verfuegungNachAbs1 ⟨2027, 1, 4⟩ .offen .nein .nein = .offen ∧
    verfuegungNachAbs1 ⟨2019, 1, 13⟩ .ja .nein .nein = .offen ∧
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
    juengereMarkeNachAbs2 { klageAntrag with doppelteIdentitaet := .nein } = .nichtAusDieser ∧
    juengereMarkeNachAbs2 { klageAntrag with doppelteIdentitaet := .nein, verwechslungsgefahr := .ja, zuSchwachFuerVerwechslung := .ja } =
      .ausgeschlossen ∧
    juengereMarkeNachAbs2 { klageAntrag with doppelteIdentitaet := .offen, unbenutzt := .ja } = .offen ∧
    juengereMarkeNachAbs2 { klageAntrag with frueherAngemeldet := .nein } = .nichtAusDieser ∧
    juengereUnionsmarke ⟨2027, 1, 4⟩ .nein = .ausgeschlossen ∧ juengereUnionsmarke ⟨2027, 1, 4⟩ .ja = .nichtAusDieser ∧
    juengereUnionsmarke ⟨2019, 1, 13⟩ .nein = .offen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ (.unionsmarke .nein) = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ (.unionsmarke .ja) = .nichtAusDieser ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ (.unionsmarke .offen) = .offen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ (.juengereMarke { klageAntrag with unbenutzt := .ja }) = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2027, 1, 4⟩ (.duldung .registriert (some ⟨2021, 1, 4⟩) ⟨2020, 1, 1⟩ .nein .ja) = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2019, 1, 13⟩ (.unionsmarke .nein) = .offen ∧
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
    gebotAnVerlagZulaessig true true .ja .ja = .besteht ∧ gebotAnVerlagZulaessig true false .ja .ja = .nichtAusDieser ∧
    gebotAnVerlagZulaessig false true .ja .ja = .nichtAusDieser ∧ gebotAnVerlagZulaessig true true .ja .nein = .nichtAusDieser ∧
    gebotAnVerlagZulaessig true true .nein .ja = .nichtAusDieser ∧ gebotAnVerlagZulaessig true true .offen .ja = .offen ∧
    zuwiderhandlungsErsatz .ja .leicht .ja = .besteht ∧ zuwiderhandlungsErsatz .ja .keines .ja = .nichtAusDieser ∧
    zuwiderhandlungsErsatz .nein .leicht .ja = .nichtAusDieser ∧ zuwiderhandlungsErsatz .ja .leicht .nein = .nichtAusDieser ∧
    zuwiderhandlungsErsatz .offen .leicht .ja = .offen ∧
    zuwiderhandlungsEntschaedigung true .leicht .ja .ja = .besteht ∧
    zuwiderhandlungsEntschaedigung false .leicht .ja .ja = .nichtAusDieser := by decide +kernel

/-- Die heutige Fassung gilt ab dem 14. Jänner 2019; am Tag selbst ist nichts mehr offen. -/
theorem marke_einwaende_stichtag :
    einwandAus56b ⟨2019, 1, 14⟩ (some ⟨2010, 1, 1⟩) .nein (.rechtfertigung .nein) = .ausgeschlossen ∧
    juengereUnionsmarke ⟨2019, 1, 14⟩ .nein = .ausgeschlossen ∧
    juengererInhaberGegenAeltere ⟨2019, 1, 14⟩ (.unionsmarke .nein) = .ausgeschlossen ∧
    verwirktGegenUnionsmarke ⟨2019, 1, 14⟩ .ja = .ausgeschlossen := by decide +kernel

/-- Grenzfälle der Unterbrechung: ein Verfahrensende vor der Klage macht nichts sicher, ein Ende am Tag der Klage auf Rechnungslegung hält nur
    deren Ergebnis; die Rechnungslegungsklage trägt die lange Frist für Entgelt nicht. Vor dem 14. Jänner 2019 ist die Verwirkung offen. -/
theorem marke_verjaehrung_grenzfaelle :
    let f := { markenfall with vorsatzstraftat := true }
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2030, 1, 8⟩, .ja, some ⟨2030, 1, 1⟩⟩) false false ⟨2030, 1, 8⟩ = .offen ∧
    geldklageRechtzeitig markenfall .gewinn .dritter (some ⟨⟨2029, 3, 6⟩, .ja, some ⟨2029, 3, 6⟩⟩) false false ⟨2029, 3, 7⟩ = .nein ∧
    geldklageRechtzeitig f .entgelt .selbst (some ⟨⟨2030, 1, 8⟩, .ja, none⟩) false false ⟨2031, 1, 8⟩ = .offen ∧
    verwirkung .registriert none ⟨2010, 1, 1⟩ ⟨2019, 1, 13⟩ .nein .nein = .offen ∧
    verwirkung .registriert none ⟨2010, 1, 1⟩ ⟨2019, 1, 14⟩ .nein .nein = .nichtAusDieser := by decide +kernel

/-- Endet die lange Frist am Karfreitag (31. März 2056), bleibt der Dienstag nach Ostern offen. -/
theorem marke_lange_frist_karfreitag :
    let f := { markenfall with handlung := ⟨2026, 3, 31⟩, schadenseintritt := ⟨2026, 3, 31⟩, vorsatzstraftat := true }
    geldklageRechtzeitig f .schadenersatz .selbst none false false ⟨2056, 4, 4⟩ = .offen ∧
    unterlassungRechtzeitig f .nein .selbst false ⟨2056, 4, 4⟩ = .offen := by decide +kernel

/-- Endet die Frist am Karfreitag (30. März 2029), bleibt der Dienstag nach Ostern offen. -/
theorem marke_verjaehrung_karfreitag :
    let k : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2026, 3, 30⟩ }
    let f := { markenfall with schaden := k, schaediger := k, ursache := k }
    geldklageRechtzeitig f .entgelt .dritter none false false ⟨2029, 4, 3⟩ = .offen ∧
    unterlassungRechtzeitig f .nein .dritter false ⟨2029, 4, 3⟩ = .offen := by decide +kernel

end AustrianLawLean.MarkSchG.Durchsetzung
