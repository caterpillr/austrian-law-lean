import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Für wen gilt das VBG? Kollektivverträge, Planstellen, Personalstellen (§§ 1 bis 2e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 1 (`NOR40274512`), § 1a (`NOR40047656`), § 1b (`NOR40160461`), § 2 (`NOR40093673`), § 2a (`NOR40274513`), § 2e (`NOR40274514`).

Zitate:
* **§ 1 Abs 1 VBG:** „Dieses Bundesgesetz ist, soweit nicht die Abs. 3 und 5 oder die Abschnitte Ia und VII anderes bestimmen, auf Personen anzuwenden, die in einem privatrechtlichen Dienstverhältnis zum Bund stehen.“
* **§ 1 Abs 2 VBG:** „Auf Personen, die in einem Dienstverhältnis zu Fonds, Stiftungen oder Anstalten stehen, die von Organen des Bundes oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen des Bundes bestellt sind, sind die Bestimmungen dieses Bundesgesetzes dem Sinne nach soweit anzuwenden, als nicht anderes bestimmt ist.“
* **§ 1 Abs 3 VBG (Auszug):** „auf Land- und Forstarbeiter mit Ausnahme der bei der Verwaltung der Bundesgärten und der Truppenübungsplätze ständig verwendeten Arbeiter;“ „auf das Küchenpersonal an den Bundeserziehungsanstalten, Bundeskonvikten und Bundesschullandheimen, wenn für dieses Personal der Kollektivvertrag für das Hotel- und Gastgewerbe in Betracht kommt;“ „auf Personen, die ausschließlich für eine Tätigkeit im Ausland aufgenommen werden und den Mittelpunkt ihrer Lebensinteressen im Ausland haben; mit diesen Personen sind Dienstverträge nach dem für den Dienstort maßgebenden ausländischen Recht abzuschließen;“
* **§ 2 Abs 1 VBG:** „so bleibt dieses Bundesgesetz bis zu dem Tage rechtsverbindlich, an dem für diese Gruppen ein Kollektivvertrag oder eine Satzung im Sinne des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974, rechtswirksam wird.“
* **§ 2a Abs 2 VBG:** „Abs. 1 ist abweichend von den Bestimmungen des § 1 auf alle Bundesbediensteten anzuwenden, die nicht Beamte sind.“
* **§ 2e Abs 2 VBG:** „In Dienstrechtsangelegenheiten einer oder eines Vertragsbediensteten, die oder der eine nachgeordnete Personalstelle leitet, sowie einer oder eines Vertragsbediensteten einer nachgeordneten Dienststelle, die oder der der Zentralstelle ohne Unterbrechung mehr als zwei Monate zur Dienstleistung zugeteilt ist, ist die oberste Personalstelle zuständig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: `ris.py judikatur "VBG §1"` (30 Treffer, die ersten 10 gelesen), `"VBG §1a"`, `"VBG §1b"`, `"VBG §2"`, `"VBG §2a"` und `"VBG §2e"` (je 0 Treffer in den Rechtssätzen), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0028921 (9 ObA 67/88, 8 ObA 55/14t):** »Die Anwendung des VBG - wenn die Voraussetzungen des § 1 Abs 1 und 2 VBG vorliegen - geht der Anwendung des AngG vor.« Das Modell nennt nur die Anwendung des VBG; das AngG ist nicht modelliert.
* **OGH RS0120103 (8 ObA 6/05y u. a.), zu § 1 Abs 2:** »§1 Abs2 VBG ist (jedenfalls) auf gemeinnützige Privatstiftungen, deren Verwaltung vom Bund dominiert wird, anzuwenden. (Hier: Leopold-Museum.)«
* **OGH RS0120102 (8 ObA 6/05y u. a.), zu § 1 Abs 2:** »Dabei kommt es auf die rechtliche Konstruktion des Bestellungsvorgangs nicht an.« Die Eingabe fondsStiftungAnstalt verlangt deshalb nur die vom Bund kontrollierte Verwaltung, nicht eine Form der Bestellung.
* **OGH RS0081571 (9 ObA 182/88, 9 ObA 131/03k):** »§ 1 Abs 3 lit i VBG ist auf Heeresvertragsärzte auch nicht analog anzuwenden.« Betrifft eine aufgehobene Fassung der Ausnahmen; im Modell keine Folge.
* **Nicht einschlägig für den heutigen Wortlaut:** RS0081557 (Beschäftigungsausmaß, Ausnahme für kurze oder fallweise Verwendung, heute nicht mehr in § 1 Abs 3), RS0081528 und RS0076567 (Auslandsverwendung, ältere Fassung), RS0119989 (Lehraufträge an Universitäten), RS0037906 (Zulage an zugeteilte Lehrer), RS0081583 (fallweise Verwendung).

## Spannungen

### § 2 Abs 2 VBG: Verweis auf Abs 4 oder Abs 5 des § 1
**Art:** Wortlaut.
**Wortlaut:** Das RIS gibt § 2 Abs 2 mit „nach § 1 Abs. 4“ wieder; § 1 Abs 4 regelt heute die Partieführer, die Verordnungsermächtigung steht in Abs 5. **Rechtsprechung:** nicht abgefragt.
**Modell:** Nach BGBl. I Nr. 96/2007, Art. 3 Z 2 ist in § 2 das Zitat ‚§ 1 Abs. 4‘ jeweils durch ‚§ 1 Abs. 5‘ ersetzt (in Kraft mit 10. August 2002); das Modell rechnet so.
Die Abweichung des RIS steht als eigene Seite unter site/ris-abweichungen.

## Befunde

* Eine durch Verordnung ausgenommene Gruppe bleibt erfasst, bis ein Kollektivvertrag oder eine Satzung wirksam ist (`vbg_verordnung_wirkt_erst_mit_kollektivvertrag`).

## Annahmen

* Eine Unterstellung durch Verordnung (§ 1 Abs 5) geht den Ausnahmen des § 1 Abs 3 vor.

## Nicht modelliert

* Ob die Stellung einer Person ein privatrechtliches Dienstverhältnis ist (Abgrenzung zum Werkvertrag und zum freien Dienstvertrag): Eingabe.
* Welche Verordnungen nach § 1 Abs 5 Gruppen ausnehmen oder unterstellen: nicht gesucht und nicht gelesen, Eingabe.
* Die Dienstrechtsverfahrens- und Personalstellenverordnungen der Ressorts (§ 2e): nicht gelesen; ob eine Übertragung, eine nachgeordnete Personalstelle oder eine Angelegenheit der Dienststellenleitung vorliegt, ist Eingabe.

## Mutation

Überlebt sind nur Änderungen an Musterwerten, die allein nichts bewirken (Küchenpersonal ohne Kollektivvertrag in Betracht, Verordnung ohne Kollektivvertrag, Felder ohne Einfluss auf das Muster der Zuständigkeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 2e VBG (Anwendungsbereich, Ausnahmen, Kollektivverträge, Personalstellen), OGH RS0028921, RS0120103 | `vbg_ausland_braucht_beides`, `vbg_verordnung_wirkt_erst_mit_kollektivvertrag`, `vbg_beamte_nie_anwendbar`

namespace AustrianLawLean.VBG.Geltung

open AustrianLawLean.Grundlagen

/-! ## Für wen gilt das VBG? (§ 1)

@nicht-modelliert p1/abs4/s1/satz1: Bestellpflicht durch das Landwirtschaftsministerium; der Text bestimmt keine Folge eines Mangels der Schriftform
@nicht-modelliert p1a/t1: Auslegungsregel für die Personenbezeichnungen ohne eigenes Ergebnis
-/

/-- In welcher Stellung steht eine Person zum Bund? -/
inductive Stellung where
  /-- Privatrechtliches Dienstverhältnis zum Bund. -/
  | privatrechtlichZumBund
  /-- Öffentlich-rechtliches Dienstverhältnis (Beamtin oder Beamter des Bundes). -/
  | beamterBund
  /-- Dienstverhältnis zu einem Fonds, einer Stiftung oder Anstalt, die von Organen des Bundes oder von diesen bestellten Personen verwaltet wird. -/
  | fondsStiftungAnstalt
  /-- Verwaltungspraktikum (Abschnitt Ia, kein Dienstverhältnis). -/
  | verwaltungspraktikum
  /-- Anderes (Land, Gemeinde, privater Dienstgeber, kein Dienstverhältnis). -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Ausnahmen des § 1 Abs 3, deren Merkmale der Aufrufer feststellt. -/
structure Merkmale where
  /-- Z 1: Dienstverhältnis durch das Gehaltskassengesetz 2002 oder das Hausbesorgergesetz geregelt. -/
  gehaltskassenOderHausbesorgergesetz : Bool
  /-- Z 2: bei der Wiener Hofmusikkapelle beschäftigt. -/
  hofmusikkapelle : Bool
  /-- Z 3: Land- oder Forstarbeiter. -/
  landOderForstarbeiter : Bool
  /-- Z 3: bei der Verwaltung der Bundesgärten oder der Truppenübungsplätze ständig verwendet. -/
  staendigBundesgaertenOderTruppenuebungsplatz : Bool
  /-- Z 4: Bauarbeiter im Sinne des Bauarbeiter-Urlaubs- und Abfertigungsgesetzes. -/
  bauarbeiter : Bool
  /-- Z 5: in Berufsausbildung stehende Ärztin oder stehender Arzt (§§ 7 und 8 ÄrzteG 1998). -/
  aerzteInAusbildung : Bool
  /-- Z 6: Schularzt oder Theaterarzt. -/
  schulOderTheaterarzt : Bool
  /-- Z 7: Küchenpersonal an Bundeserziehungsanstalten, Bundeskonvikten oder Bundesschullandheimen. -/
  kuechenpersonal : Bool
  /-- Z 7: Für dieses Personal kommt der Kollektivvertrag für das Hotel- und Gastgewerbe in Betracht. -/
  kollektivvertragGastgewerbeInBetracht : Bool
  /-- Z 9: Partieführer in der Wildbach- und Lawinenverbauung (siehe `istPartiefuehrer`). -/
  partiefuehrer : Bool
  /-- Z 10: Lehrling. -/
  lehrling : Bool
  /-- Z 11: ausschließlich für eine Tätigkeit im Ausland aufgenommen. -/
  nurFuerAuslandAufgenommen : Bool
  /-- Z 11: Mittelpunkt der Lebensinteressen im Ausland. -/
  lebensmittelpunktAusland : Bool
  /-- Z 12: Dienstverhältnis zur Stiftung Theresianische Akademie. -/
  theresianischeAkademie : Bool
  /-- Z 13: Dienstverhältnis zum Österreichischen Integrationsfonds. -/
  integrationsfonds : Bool
  /-- Abs 5: Die Gruppe ist durch Verordnung der Bundesregierung ausgenommen. -/
  durchVerordnungAusgenommen : Bool
  /-- § 2 Abs 1: Für die ausgenommene Gruppe ist ein Kollektivvertrag oder eine Satzung rechtswirksam. -/
  kollektivvertragOderSatzungWirksam : Bool
  /-- Abs 5: Die Gruppe ist durch Verordnung der Anwendung unterstellt. -/
  durchVerordnungUnterstellt : Bool

/-- Muster: keine Ausnahme, keine Verordnung. -/
def merkmaleMuster : Merkmale :=
  { gehaltskassenOderHausbesorgergesetz := false, hofmusikkapelle := false, landOderForstarbeiter := false,
    staendigBundesgaertenOderTruppenuebungsplatz := false, bauarbeiter := false, aerzteInAusbildung := false,
    schulOderTheaterarzt := false, kuechenpersonal := false, kollektivvertragGastgewerbeInBetracht := false, partiefuehrer := false,
    lehrling := false, nurFuerAuslandAufgenommen := false, lebensmittelpunktAusland := false, theresianischeAkademie := false,
    integrationsfonds := false, durchVerordnungAusgenommen := false, kollektivvertragOderSatzungWirksam := false,
    durchVerordnungUnterstellt := false }

/-- Eine Ausnahme des § 1 Abs 3. -/
inductive Ausnahme where
  /-- Z 1. -/
  | gehaltskassenOderHausbesorger
  /-- Z 2. -/
  | hofmusikkapelle
  /-- Z 3. -/
  | landForstarbeiter
  /-- Z 4. -/
  | bauarbeiter
  /-- Z 5. -/
  | aerzteInAusbildung
  /-- Z 6. -/
  | schulTheaterarzt
  /-- Z 7. -/
  | kuechenpersonal
  /-- Z 9. -/
  | partiefuehrer
  /-- Z 10. -/
  | lehrling
  /-- Z 11. -/
  | ausland
  /-- Z 12. -/
  | theresianum
  /-- Z 13. -/
  | integrationsfonds
  deriving DecidableEq, Repr

/-- § 1 Abs 3: Die erste Ausnahme, deren Tatbestand vollständig erfüllt ist. Land- und Forstarbeiter bei Bundesgärten oder
    Truppenübungsplätzen sind nicht ausgenommen; das Küchenpersonal nur, wenn der Gastgewerbe-Kollektivvertrag in Betracht kommt;
    die Auslandsausnahme braucht Aufnahme nur für das Ausland und den Lebensmittelpunkt dort. Die Z 8 ist aufgehoben.
    @key p1/abs3/satz1 @key p1/abs3/z1 @key p1/abs3/z2 @key p1/abs3/z3 @key p1/abs3/z4 @key p1/abs3/z5 @key p1/abs3/z6
    @key p1/abs3/z7 @key p1/abs3/z9 @key p1/abs3/z10 @key p1/abs3/z11 @key p1/abs3/z12 @key p1/abs3/z13 -/
def ausnahme (m : Merkmale) : Option Ausnahme :=
  if m.gehaltskassenOderHausbesorgergesetz then some .gehaltskassenOderHausbesorger
  else if m.hofmusikkapelle then some .hofmusikkapelle
  else if m.landOderForstarbeiter && !m.staendigBundesgaertenOderTruppenuebungsplatz then some .landForstarbeiter
  else if m.bauarbeiter then some .bauarbeiter
  else if m.aerzteInAusbildung then some .aerzteInAusbildung
  else if m.schulOderTheaterarzt then some .schulTheaterarzt
  else if m.kuechenpersonal && m.kollektivvertragGastgewerbeInBetracht then some .kuechenpersonal
  else if m.partiefuehrer then some .partiefuehrer
  else if m.lehrling then some .lehrling
  else if m.nurFuerAuslandAufgenommen && m.lebensmittelpunktAusland then some .ausland
  else if m.theresianischeAkademie then some .theresianum
  else if m.integrationsfonds then some .integrationsfonds
  else none

/-- Befund: Wer nur für das Ausland aufgenommen ist, aber den Lebensmittelpunkt im Inland hat, ist nicht ausgenommen, ebenso
    wer den Mittelpunkt im Ausland hat, aber nicht nur für das Ausland aufgenommen ist. -/
theorem vbg_ausland_braucht_beides :
    ausnahme { merkmaleMuster with nurFuerAuslandAufgenommen := true } = none ∧
    ausnahme { merkmaleMuster with lebensmittelpunktAusland := true } = none ∧
    ausnahme { merkmaleMuster with nurFuerAuslandAufgenommen := true, lebensmittelpunktAusland := true } = some .ausland := by
  decide

/-- Beispiele (alle Ausnahmen und die beiden Rückausnahmen). -/
example :
    ausnahme merkmaleMuster = none ∧
    ausnahme { merkmaleMuster with gehaltskassenOderHausbesorgergesetz := true } = some .gehaltskassenOderHausbesorger ∧
    ausnahme { merkmaleMuster with hofmusikkapelle := true } = some .hofmusikkapelle ∧
    ausnahme { merkmaleMuster with landOderForstarbeiter := true } = some .landForstarbeiter ∧
    ausnahme { merkmaleMuster with landOderForstarbeiter := true, staendigBundesgaertenOderTruppenuebungsplatz := true } = none ∧
    ausnahme { merkmaleMuster with bauarbeiter := true } = some .bauarbeiter ∧
    ausnahme { merkmaleMuster with aerzteInAusbildung := true } = some .aerzteInAusbildung ∧
    ausnahme { merkmaleMuster with schulOderTheaterarzt := true } = some .schulTheaterarzt ∧
    ausnahme { merkmaleMuster with kuechenpersonal := true } = none ∧
    ausnahme { merkmaleMuster with kuechenpersonal := true, kollektivvertragGastgewerbeInBetracht := true } = some .kuechenpersonal ∧
    ausnahme { merkmaleMuster with partiefuehrer := true } = some .partiefuehrer ∧
    ausnahme { merkmaleMuster with lehrling := true } = some .lehrling ∧
    ausnahme { merkmaleMuster with theresianischeAkademie := true } = some .theresianum ∧
    ausnahme { merkmaleMuster with integrationsfonds := true } = some .integrationsfonds := by
  decide

/-- Was für die Person gilt. -/
inductive Anwendung where
  /-- Das VBG ist anzuwenden. -/
  | anwendbar
  /-- Dem Sinne nach, soweit nichts anderes bestimmt ist (Fonds, Stiftungen, Anstalten). -/
  | demSinneNach
  /-- Nach § 1 Abs 3 nicht anzuwenden. -/
  | ausgenommen (a : Ausnahme)
  /-- Durch Verordnung ausgenommen, Kollektivvertrag oder Satzung wirksam. -/
  | ausgenommenDurchVerordnung
  /-- Verwaltungspraktikum: Abschnitt Ia, Abschnitt I nur mit den Ausnahmen des § 36a Abs 3. -/
  | verwaltungspraktikum
  /-- Das VBG regelt diese Person nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1 Abs 1, 2, 3 und 5 mit § 2 Abs 1: Gilt das VBG? Reihenfolge: Beamte und andere Dienstgeber sind nicht erfasst, das
    Verwaltungspraktikum hat eigene Regeln. Eine Verordnungsunterstellung (Abs 5) geht jeder Ausnahme vor. Eine durch Verordnung
    ausgenommene Gruppe bleibt erfasst, bis ein Kollektivvertrag oder eine Satzung wirksam wird.
    @key p1/abs1 @key p1/abs2 @key p1/abs5 @key p2/abs1 -/
def anwendung (s : Stellung) (m : Merkmale) : Anwendung :=
  match s with
  | .beamterBund | .anderes => .nichtGeregelt
  | .verwaltungspraktikum => .verwaltungspraktikum
  | s =>
    let grund : Anwendung := if s = .fondsStiftungAnstalt then .demSinneNach else .anwendbar
    if m.durchVerordnungUnterstellt then grund
    else match ausnahme m with
      | some a => .ausgenommen a
      | none =>
        if m.durchVerordnungAusgenommen && m.kollektivvertragOderSatzungWirksam then .ausgenommenDurchVerordnung else grund

/-- Befund: Auf Beamtinnen und Beamte ist das VBG nicht anzuwenden (sie haben ein öffentlich-rechtliches Dienstverhältnis). -/
theorem vbg_beamte_nie_anwendbar (m : Merkmale) : anwendung .beamterBund m = .nichtGeregelt := rfl

/-- Befund: Nimmt eine Verordnung eine Gruppe aus, gilt das VBG weiter, solange kein Kollektivvertrag und keine Satzung wirksam
    sind (§ 2 Abs 1). -/
theorem vbg_verordnung_wirkt_erst_mit_kollektivvertrag :
    anwendung .privatrechtlichZumBund { merkmaleMuster with durchVerordnungAusgenommen := true } = .anwendbar ∧
    anwendung .privatrechtlichZumBund
      { merkmaleMuster with durchVerordnungAusgenommen := true, kollektivvertragOderSatzungWirksam := true } =
      .ausgenommenDurchVerordnung := by
  decide

/-- Beispiele (alle Ausgänge). -/
example :
    anwendung .privatrechtlichZumBund merkmaleMuster = .anwendbar ∧ anwendung .fondsStiftungAnstalt merkmaleMuster = .demSinneNach ∧
    anwendung .fondsStiftungAnstalt { merkmaleMuster with integrationsfonds := true } = .ausgenommen .integrationsfonds ∧
    anwendung .privatrechtlichZumBund { merkmaleMuster with lehrling := true } = .ausgenommen .lehrling ∧
    anwendung .privatrechtlichZumBund { merkmaleMuster with lehrling := true, durchVerordnungUnterstellt := true } = .anwendbar ∧
    anwendung .verwaltungspraktikum merkmaleMuster = .verwaltungspraktikum ∧ anwendung .anderes merkmaleMuster = .nichtGeregelt := by
  decide

/-- Was das VBG für eine ausgenommene Gruppe an anderer Stelle nennt. -/
inductive Ersatzregel where
  /-- Gehaltskassengesetz 2002 oder Hausbesorgergesetz (Z 1). -/
  | gehaltskassenOderHausbesorgergesetz
  /-- Kollektivvertrag (Abs 4: Anstellungserfordernisse, Dienstpflichten, arbeits- und lohnrechtliche Belange). -/
  | kollektivvertrag
  /-- Das für den Dienstort maßgebende ausländische Recht (Z 11). -/
  | auslaendischesRecht
  /-- Das VBG nennt keine. -/
  | nichtImVbgGenannt
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Z 1 und Z 11, Abs 4 Schlussteil: Welche Regel nennt das VBG für die Ausgenommenen?
    @key p1/abs3/z1 @key p1/abs3/z11 @key p1/abs4/s1/satz2 -/
def ersatzregel : Ausnahme → Ersatzregel
  | .gehaltskassenOderHausbesorger => .gehaltskassenOderHausbesorgergesetz
  | .partiefuehrer => .kollektivvertrag
  | .ausland => .auslaendischesRecht
  | _ => .nichtImVbgGenannt

example : ersatzregel .gehaltskassenOderHausbesorger = .gehaltskassenOderHausbesorgergesetz ∧ ersatzregel .partiefuehrer = .kollektivvertrag ∧
    ersatzregel .ausland = .auslaendischesRecht ∧ ersatzregel .lehrling = .nichtImVbgGenannt := by decide

/-- § 1 Abs 4: Ist die Person Partieführer in der Wildbach- und Lawinenverbauung? Angestellte, die Aufträge der Bauleitung
    ausführen, „vor allem“ auf Baustellen die Arbeiten einteilen und überwachen oder am Bauhof für Lagern und Versorgung
    verantwortlich sind. Liegt weder das eine noch das andere vor, ist die Frage offen („vor allem“ ist nicht abschließend).
    @key p1/abs4/satz1 @key p1/abs4/z1 @key p1/abs4/z2 -/
def istPartiefuehrer (angestellt fuehrtAuftraegeDerBauleitungAus leitetArbeiterAufBaustellen verantwortetBauhof : Bool) : Wertung.Wertung :=
  if !angestellt || !fuehrtAuftraegeDerBauleitungAus then .nein
  else if leitetArbeiterAufBaustellen || verantwortetBauhof then .ja else .offen

example : istPartiefuehrer true true true false = .ja ∧ istPartiefuehrer true true false true = .ja ∧
    istPartiefuehrer true true false false = .offen ∧ istPartiefuehrer false true true true = .nein ∧
    istPartiefuehrer true false true true = .nein := by decide

/-- § 2 Abs 2: Erlischt das bisherige Kollektivrecht (Kollektivvertrag, Satzung, sonstige Bestimmungen) an `stichtag`? Wird die
    Gruppe durch Verordnung unterstellt, ab dem Tag, an dem das VBG für sie wirksam wird. Vorher und ohne Unterstellung sagt die
    Bestimmung nichts.
    @key p2/abs2 -/
def kollektivrechtErloschen (unterstellt : Bool) (vbgWirksamAb stichtag : Datum) : Option Bool :=
  if unterstellt && Datum.le vbgWirksamAb stichtag then some true else none

example : kollektivrechtErloschen true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    kollektivrechtErloschen true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    kollektivrechtErloschen false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = none := by decide

/-! ## Eingetragene Partnerschaft (§ 1b) und Planstellen (§ 2a)

@nicht-modelliert p2a/abs3: Erklärt nur, dass Abs 1 und 2 die Rechtsbeziehungen zwischen Dienstgeber und Dienstnehmer nicht berühren
-/

/-- Die in § 1b genannten Bestimmungen. -/
inductive PartnerBestimmung where
  /-- § 29b Abs 4 Z 1 lit c. -/
  | freistellung29bAbs4Z1c
  /-- § 29f Abs 2. -/
  | freistellung29fAbs2
  /-- § 84 Abs 3. -/
  | paragraph84Abs3
  /-- § 84 Abs 3a. -/
  | paragraph84Abs3a
  /-- Eine andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1b: Auf eingetragene Partnerinnen und Partner von Vertragsbediensteten sind die genannten Bestimmungen sinngemäß
    anzuwenden. Für andere Bestimmungen sagt § 1b nichts.
    @key p1b/t1 -/
def partnerSinngemaess : PartnerBestimmung → Option Bool
  | .andere => none
  | _ => some true

example : partnerSinngemaess .freistellung29bAbs4Z1c = some true ∧ partnerSinngemaess .freistellung29fAbs2 = some true ∧
    partnerSinngemaess .paragraph84Abs3 = some true ∧ partnerSinngemaess .paragraph84Abs3a = some true ∧
    partnerSinngemaess .andere = none := by decide

/-- Bundesbedienstete für § 2a (und die ebenso weit reichenden Sätze in §§ 3b, 4a und 6b). -/
inductive Bundesbedienstete where
  /-- Vertragsbedienstete des Bundes. -/
  | vertragsbedienstete
  /-- Beamtin oder Beamter. -/
  | beamte
  /-- Andere vertraglich Bedienstete des Bundes (auch nach § 1 ausgenommene). -/
  | andereVertraglichBedienstete
  /-- Keine Bundesbediensteten. -/
  | keine
  deriving DecidableEq, Repr

/-- § 2a Abs 1 und 2: Gelten die Bestimmungen der Beamten über die Mitwirkung der Bundeskanzlerin oder des Bundeskanzlers an der
    Besetzung einer Planstelle? Ja für alle Bundesbediensteten, die nicht Beamte sind; für die Beamten selbst sagt § 2a nichts.
    @key p2a/abs1 @key p2a/abs2 -/
def mitwirkungBeiBesetzung : Bundesbedienstete → Option Bool
  | .vertragsbedienstete | .andereVertraglichBedienstete => some true
  | .beamte | .keine => none

example : mitwirkungBeiBesetzung .vertragsbedienstete = some true ∧ mitwirkungBeiBesetzung .andereVertraglichBedienstete = some true ∧
    mitwirkungBeiBesetzung .beamte = none ∧ mitwirkungBeiBesetzung .keine = none := by decide

/-! ## Personalstellen (§ 2e)

@nicht-modelliert p2e/abs4/satz2: Zuordnung nach den Organisationsvorschriften, wenn die eigene Dienststelle keine Personalstelle ist
-/

/-- Wer nimmt die Dienstrechtsangelegenheit wahr? -/
inductive Personalstelle where
  /-- Die oberste Personalstelle (oberstes Verwaltungsorgan). -/
  | oberste
  /-- Die nachgeordnete Personalstelle nach Verordnung. -/
  | nachgeordnete
  /-- Die Personalstelle, der durch Verordnung die einzelne Angelegenheit übertragen ist. -/
  | uebertragene
  /-- Die Leitung der Dienststelle (sofort zu erledigende oder unbedeutende Angelegenheit). -/
  | dienststellenleitung
  /-- Die Universität, weisungsfrei. -/
  | universitaet
  /-- Der Text entscheidet es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Angaben zur Zuständigkeit nach § 2e. -/
structure Zustaendigkeit where
  /-- Abs 5: Vertragsbedienstete einer Universität oder Kunstuniversität. -/
  universitaet : Bool
  /-- Abs 2: leitet eine nachgeordnete Personalstelle. -/
  leitetNachgeordnetePersonalstelle : Bool
  /-- Abs 2: gehört einer nachgeordneten Dienststelle an und ist der Zentralstelle zugeteilt. -/
  nachgeordnetZurZentralstelleZugeteilt : Bool
  /-- Abs 2: Dauer dieser Zuteilung ohne Unterbrechung in vollen Monaten. -/
  zuteilungsmonate : Nat
  /-- Abs 2: Über die vollen Monate hinaus noch mindestens ein Tag. -/
  resttage : Bool
  /-- Abs 3: Die Angelegenheit ist nach Verordnung sofort zu erledigen oder von untergeordneter Bedeutung. -/
  sofortOderUntergeordnet : Bool
  /-- Abs 3 Satz 2: Verfassungsrechtliche Vorschriften über die Diensthoheit stehen entgegen. -/
  verfassungEntgegen : Bool
  /-- Abs 1b: Die Angelegenheit ist durch Verordnung einer Personalstelle übertragen. -/
  uebertragen : Bool
  /-- Abs 1a: Für die Dienststelle ist durch Verordnung eine nachgeordnete Personalstelle errichtet. -/
  nachgeordnetePersonalstelleErrichtet : Bool

/-- Muster: Angelegenheit ohne Besonderheit bei einer obersten Personalstelle. -/
def vbgZustaendigkeitMuster : Zustaendigkeit :=
  { universitaet := false, leitetNachgeordnetePersonalstelle := false, nachgeordnetZurZentralstelleZugeteilt := false,
    zuteilungsmonate := 0, resttage := false, sofortOderUntergeordnet := false, verfassungEntgegen := false, uebertragen := false,
    nachgeordnetePersonalstelleErrichtet := false }

/-- § 2e Abs 1 bis 3 und 5: Die zuständige Stelle. Die Universitäten bleiben unberührt. Trifft zugleich Abs 2 (oberste
    Personalstelle) und Abs 3 (Dienststellenleitung) zu, entscheidet der Text nicht. Die Übertragung nach Abs 1b weicht nur von
    Abs 1 und 1a ab, Abs 2 geht ihr also vor.
    @key p2e/abs1 @key p2e/abs1a @key p2e/abs1b @key p2e/abs2 @key p2e/abs3/satz1 @key p2e/abs3/satz2 @key p2e/abs5 -/
def personalstelle (z : Zustaendigkeit) : Personalstelle :=
  let abs2 := z.leitetNachgeordnetePersonalstelle ||
    (z.nachgeordnetZurZentralstelleZugeteilt && (2 < z.zuteilungsmonate || (z.zuteilungsmonate == 2 && z.resttage)))
  let abs3 := z.sofortOderUntergeordnet && !z.verfassungEntgegen
  if z.universitaet then .universitaet
  else if abs2 && abs3 then .offen
  else if abs3 then .dienststellenleitung
  else if abs2 then .oberste
  else if z.uebertragen then .uebertragene
  else if z.nachgeordnetePersonalstelleErrichtet then .nachgeordnete
  else .oberste

/-- Beispiele (alle Ausgänge). Zwei Monate genau genügen nicht, ein Tag darüber schon. -/
example :
    personalstelle vbgZustaendigkeitMuster = .oberste ∧
    personalstelle { vbgZustaendigkeitMuster with universitaet := true, sofortOderUntergeordnet := true } = .universitaet ∧
    personalstelle { vbgZustaendigkeitMuster with nachgeordnetePersonalstelleErrichtet := true } = .nachgeordnete ∧
    personalstelle { vbgZustaendigkeitMuster with uebertragen := true, nachgeordnetePersonalstelleErrichtet := true } = .uebertragene ∧
    personalstelle { vbgZustaendigkeitMuster with nachgeordnetePersonalstelleErrichtet := true, nachgeordnetZurZentralstelleZugeteilt := true, zuteilungsmonate := 2 } = .nachgeordnete ∧
    personalstelle { vbgZustaendigkeitMuster with nachgeordnetePersonalstelleErrichtet := true, nachgeordnetZurZentralstelleZugeteilt := true, zuteilungsmonate := 2, resttage := true } = .oberste ∧
    personalstelle { vbgZustaendigkeitMuster with nachgeordnetePersonalstelleErrichtet := true, nachgeordnetZurZentralstelleZugeteilt := true, zuteilungsmonate := 3 } = .oberste ∧
    personalstelle { vbgZustaendigkeitMuster with uebertragen := true, leitetNachgeordnetePersonalstelle := true } = .oberste ∧
    personalstelle { vbgZustaendigkeitMuster with sofortOderUntergeordnet := true } = .dienststellenleitung ∧
    personalstelle { vbgZustaendigkeitMuster with sofortOderUntergeordnet := true, verfassungEntgegen := true } = .oberste ∧
    personalstelle { vbgZustaendigkeitMuster with sofortOderUntergeordnet := true, leitetNachgeordnetePersonalstelle := true } = .offen := by
  decide

/-- Die Dienststelle, nach der sich die Personalstelle richtet. -/
inductive Massgeblich where
  /-- Die Dienststelle, der die oder der Vertragsbedienstete angehört. -/
  | angehoerigeDienststelle
  /-- Die Dienststelle, bei der die Anstellung angestrebt wird. -/
  | angestrebteDienststelle
  deriving DecidableEq, Repr

/-- § 2e Abs 4 Satz 1: Bei der Begründung des Dienstverhältnisses die angestrebte Dienststelle, sonst die angehörige.
    @key p2e/abs4/satz1 -/
def massgeblicheDienststelle (begruendungDesDienstverhaeltnisses : Bool) : Massgeblich :=
  if begruendungDesDienstverhaeltnisses then .angestrebteDienststelle else .angehoerigeDienststelle

example : massgeblicheDienststelle true = .angestrebteDienststelle ∧ massgeblicheDienststelle false = .angehoerigeDienststelle := by decide

end AustrianLawLean.VBG.Geltung
