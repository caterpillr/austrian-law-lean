import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.Grundlagen.Fristende

/-!
# Klassifizierung und Vollzugsplan (§§ 134, 135 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 134 (`NOR40281236`), seit 1. November 2026, davor `NOR40203109`, § 135 (`NOR40281237`), seit 1. November 2026, davor `NOR40203110`.

Nach §§ 134 und 135 geändert zum 1. November 2026 (§ 181 Abs 34): die Bezeichnung des Ministeriums und der neue § 135 Abs 4 (Vollzugsplan an das Vollzugsgericht; der frühere Abs 4 ist Abs 5). Der ältere Wortlaut des § 135 ist ab 1. Jänner 2011 gelesen; davor gibt das Modul zu Abs 4 keine Antwort. Für die übrigen Regeln rechnet das Modul den heutigen Text; wer das Ministerium früher war (Vollzugsdirektion bis 2015), ist nicht gerechnet. Für Strafzeiten bis 18 Monate nennt § 153 Abs 1 den § 134 nicht; das Modul rechnet ihn für längere. § 135 Abs 1 bis 3 gilt sinngemäß auch bei Strafzeit über drei Monaten (§ 153 Abs 2). Die Funktionen nehmen die Strafzeit nicht entgegen; sie setzen voraus, dass diese Schwellen überschritten sind.

Zitate:
* **§ 134 StVG:**
  * § 134 Abs 1: „Das Bundesministerium für Justiz hat längstens binnen sechs Wochen nach der Aufnahme zu bestimmen, in welcher Strafvollzugsanstalt, in welcher Form und nach welchen Grundsätzen innerhalb des durch die Bestimmungen dieses Bundesgesetzes geschaffenen Rahmens die Strafe im Einzelfall zu vollziehen ist.“
  * § 134 Abs 2: „Bei der Bestimmung ist auf die Wesensart des Strafgefangenen, sein Vorleben, seine persönlichen Verhältnisse und die Beschaffenheit der Straftat, deren er schuldig erkannt worden ist, insoweit Bedacht zu nehmen, als es erforderlich ist, um die Erreichung der Zwecke des Strafvollzuges unter bestmöglicher Ausnützung der Vollzugseinrichtungen zu gewährleisten.“
  * § 134 Abs 3 Satz 1: „Zur Vorbereitung der Entscheidung sind die notwendigen Erhebungen zu pflegen.“
  * § 134 Abs 3 Satz 2: „Erforderlichenfalls kann auch angeordnet werden, dass der Strafgefangene zum Zwecke der Beobachtung durch sachverständige Personen vorübergehend in einer hiezu besonders eingerichteten Anstalt angehalten wird.“
  * § 134 Abs 4 Satz 1: „Ist die nähere Erforschung der Wesensart eines Strafgefangenen erforderlich, so ist er einer besonderen psychiatrischen psychotherapeutischen oder psychologischen Beobachtung und Untersuchung zu unterziehen.“
  * § 134 Abs 4 Satz 2: „Das hierüber erstellte Gutachten hat auch Vorschläge darüber zu enthalten, wie die Strafe vollzogen werden soll.“
  * § 134 Abs 5 Satz 1: „Vom Ergebnis der Klassifizierung sind die Leiter der zur Einleitung und Durchführung des Strafvollzuges zuständigen Anstalten zu verständigen.“
  * § 134 Abs 5 Satz 2: „Der Strafgefangene ist davon insoweit in Kenntnis zu setzen, als es sich auf den unmittelbar anschließenden Strafvollzug bezieht, und in die zur Durchführung des weiteren Strafvollzuges zuständige Anstalt zu überstellen.“
  * § 134 Abs 6 Satz 1: „Erscheint es im späteren Verlauf des Strafvollzuges unter Bedachtnahme auf die im Abs. 2 angeführten Umstände und zur Erreichung der dort genannten Zwecke erforderlich, den Strafvollzug in einer anderen Anstalt, in anderer Form oder nach anderen Grundsätzen fortzusetzen, so hat das Bundesministerium für Justiz die entsprechenden Änderungen ohne förmliches Verfahren und ohne Erlassung eines Bescheides anzuordnen.“
  * § 134 Abs 6 Satz 2: „Die Abs. 3 bis 5 sind hiebei dem Sinne nach anzuwenden.“
* **§ 135 StVG:**
  * § 135 Abs 1 Satz 1: „Der Leiter der zum Strafvollzug bestimmten Anstalt hat festzulegen, wie die Strafe innerhalb des durch die Bestimmungen dieses Bundesgesetzes und das Ergebnis der Klassifizierung geschaffenen Rahmens vollzogen werden soll (Vollzugsplan).“
  * § 135 Abs 1 Satz 2: „Der Vollzugsplan hat sich auf die Form des Strafvollzuges, auf die Arbeit, die erzieherische und ärztliche Betreuung, den Verkehr mit der Außenwelt und die Aufsicht zu erstrecken.“
  * § 135 Abs 2 Satz 1: „Jeder Strafgefangene hat zur Vorbereitung des Vollzugsplanes eigenhändig einen Lebenslauf zu schreiben; zu dem gleichen Zweck ist er zu hören.“
  * § 135 Abs 2 Satz 2: „Wenn es zweckmäßig ist, können auch der Anstaltsarzt, der Anstaltspsychiater oder Anstaltspsychologe und andere mit der Wesensart des Strafgefangenen oder mit dem in Aussicht genommenen Vollzug vertraute Strafvollzugsbedienstete gehört werden.“
  * § 135 Abs 2 Satz 3: „Hält der Anstaltsleiter eine Strafvollzugsortsänderung für zweckmäßig oder kann den im Ergebnis der Klassifizierung zum Ausdruck gebrachten Vorschlägen nicht Rechnung getragen werden, so bedarf der Vollzugsplan der Genehmigung des Bundesministeriums für Justiz.“
  * § 135 Abs 3 Satz 1: „Mit dem Strafgefangenen ist ein Gespräch über die für die Klassifizierung maßgebenden Erwägungen sowie über den Inhalt des Vollzugsplanes zu führen.“
  * § 135 Abs 3 Satz 2: „Dies gilt für den Fall einer Strafvollzugsortsänderung dem Sinne nach.“
  * § 135 Abs 4: „Der Vollzugsplan und allfällige Anpassungen sind dem Vollzugsgericht zur Kenntnis zu bringen.“
  * § 135 Abs 5: „Im übrigen gilt § 134 dem Sinne nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS). Justiz: § 134 3 Treffer, § 135 0. VwGH § 134 14 Rechtssätze (alle gesehen, die einschlägigen unten), VfGH § 134 2 Rechtssätze. Am 24. Dezember 2026 Entscheidungstexte zu ‚§ 134 StVG‘: Justiz 29 Treffer (nicht einzeln gelesen; die Anzeige nennt Entscheidungen des OLG Wien zu Verfahren nach §§ 121a, 121b); VwGH und VfGH nicht durchsucht.
* **§ 134, VfGH B681/91:** Aus dem StVG ergibt sich kein Recht, in einer bestimmten Anstalt angehalten zu werden.
* **§ 134 Abs 6, VwGH 2008/06/0013 und 2005/06/0218:** Bei einer amtswegigen Änderung des Vollzugsortes besteht kein subjektives Recht des Gefangenen.
* **§ 134 mit § 10 Abs 1 Z 2, VwGH 2001/20/0666, 2003/20/0275, 2003/20/0222, 95/20/0750:** Begehrt der Gefangene aus dem Grund des § 10 Abs 1 Z 2 eine Änderung, macht er ein subjektives Recht geltend; darüber ist mit Bescheid zu entscheiden (zum älteren Behördenaufbau).
* **§ 134 Abs 5, VwGH 89/01/0043:** Die Bestimmung der Anstalt und ihre Bekanntgabe sind kein Bescheid; VwGH 2006/06/0008: keine schriftliche Ausfertigung des Klassifizierungserlasses im StVG vorgesehen.
* **§ 134 Abs 5, OGH RS0074626:** Die Kenntnisgabe genügt auch mündlich unmittelbar vor der Überstellung am selben Tag.
* **§ 134, OGH RS0087466:** Die Bestimmung der Anstalt und ihre Änderung ist nicht Sache des Gerichts.
* **§ 134, OGH RS0053912:** Betrifft den Beschluss eines unzuständigen Gerichts statt der Verwaltungsbehörde; nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Änderung des Vollzugsortes ohne Bescheid:** § 134 Abs 6 Satz 1 lässt Änderungen ohne förmliches Verfahren und ohne Bescheid anordnen; der VwGH verlangt für ein Ansuchen des Gefangenen nach § 10 Abs 1 Z 2 einen Bescheid (siehe ‚Rechtsprechung‘). Beides widerspricht sich nicht, weil Abs 6 die Anordnung der Behörde meint; das Modell rechnet beide Fälle getrennt (`bescheidUeberOrtsaenderung`).

## Befunde

* **Sechs Wochen (`stvgKlassifizierungFrist`):** Die Klassifizierung ist längstens binnen sechs Wochen nach der Aufnahme vorzunehmen.
* **Genehmigung (`stvgVollzugsplanGenehmigung`):** Ortsänderung oder nicht berücksichtigte Vorschläge machen die Genehmigung des Ministeriums nötig.

**Annahmen:** Ob die Frist an einem freien Tag auf den nächsten Werktag rückt, ist nicht geregelt; dazwischen gibt das Modell ‚offen‘. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p134/abs2: Abwägungsmaßstab der Klassifizierung (Bedachtnahme, ‚insoweit … erforderlich‘); keine eigene Rechtsfolge
* @nicht-modelliert p135/abs5: allgemeine Verweisung auf § 134 ohne eigene Voraussetzung
* Die Gründe einer Ortsänderung nach § 10 (siehe `StVG.Anstalten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 134, 135 StVG (Klassifizierung und Vollzugsplan), VfGH B681/91, VwGH 2008/06/0013 | `stvgKlassifizierungFrist`, `stvgKlassifizierungAenderung`, `stvgVollzugsplanGenehmigung`

namespace AustrianLawLean.StVG.Klassifizierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung

/-- § 134 Abs 1: Wurde innerhalb von sechs Wochen (42 Tagen) nach der Aufnahme bestimmt? Am rechnerischen Ende rechtzeitig, nach dem verschobenen Ende verspätet,
    dazwischen offen. Keine Antwort bei Daten vor dem 1. Jänner 2000.
@key p134/abs1 -/
def klassifizierungRechtzeitig (k : Fristkalender) (aufnahme bestimmung : Datum) : Option Wertung :=
  if !tageRechenbar [aufnahme, bestimmung] then none
  else
    let ende := Datum.toTag aufnahme + 42
    some (if Datum.toTag bestimmung ≤ ende then .ja
    else if Datum.toTag bestimmung ≤ Regel.avg33.verschiebe k true ende then .offen
    else .nein)

/-- § 134 Abs 3 Satz 1: Zur Vorbereitung der Entscheidung sind die notwendigen Erhebungen zu pflegen.
@key p134/abs3/satz1 -/
def erhebungenPflegen (entscheidungVorzubereiten : Bool) : Folge := Folge.angeordnet (Wertung.ofBool entscheidungVorzubereiten)

/-- § 134 Abs 3 Satz 2: Erforderlichenfalls kann eine vorübergehende Beobachtung in einer besonders eingerichteten Anstalt angeordnet werden (‚besteht‘: Befugnis).
@key p134/abs3/satz2 -/
def beobachtungAnordnen (erforderlich : Wertung) : Folge := Folge.angeordnet erforderlich

/-- § 134 Abs 4 Satz 1: Ist die nähere Erforschung der Wesensart erforderlich, ist besonders zu beobachten und zu untersuchen.
@key p134/abs4/satz1 -/
def besondereUntersuchung (naehereErforschungErforderlich : Wertung) : Folge := Folge.angeordnet naehereErforschungErforderlich

/-- § 134 Abs 4 Satz 2: Das Gutachten hat Vorschläge zum Vollzug zu enthalten.
@key p134/abs4/satz2 -/
def gutachtenMitVorschlaegen (gutachtenErstellt : Bool) : Folge := Folge.angeordnet (Wertung.ofBool gutachtenErstellt)

/-- § 134 Abs 5 Satz 1: Die Leiter der zuständigen Anstalten sind vom Ergebnis zu verständigen.
@key p134/abs5/satz1 -/
def anstaltsleiterVerstaendigen (klassifiziert : Bool) : Folge := Folge.angeordnet (Wertung.ofBool klassifiziert)

/-- § 134 Abs 5 Satz 2: Der Gefangene ist in Kenntnis zu setzen, soweit es den unmittelbar anschließenden Vollzug betrifft, und in die zuständige Anstalt zu überstellen.
@key p134/abs5/satz2 -/
def gefangenenInformieren (betrifftUnmittelbarAnschliessendenVollzug : Bool) : Folge :=
  if betrifftUnmittelbarAnschliessendenVollzug then .besteht else .nichtGeregelt

/-- § 134 Abs 5 Satz 2: Der Gefangene ist in die zur Durchführung des weiteren Vollzuges zuständige Anstalt zu überstellen (nach der Klassifizierung, wenn er dort noch nicht ist).
@key p134/abs5/satz2 -/
def inZustaendigeAnstaltUeberstellen (klassifiziert bereitsInZustaendigerAnstalt : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (klassifiziert && !bereitsInZustaendigerAnstalt))

/-- § 134 Abs 6 Satz 1: Erscheint später eine andere Anstalt, Form oder andere Grundsätze erforderlich, hat das Ministerium die Änderung anzuordnen.
@key p134/abs6/satz1 -/
def aenderungAnordnen (aenderungErforderlich : Wertung) : Folge := Folge.angeordnet aenderungErforderlich

/-- § 134 Abs 6 Satz 2: Die Abs 3 bis 5 gelten dabei dem Sinne nach: auch die Änderung wird vorbereitet (Erhebungen).
@key p134/abs6/satz2 -/
def erhebungenBeiAenderung (aenderungVorzubereiten : Bool) : Folge := erhebungenPflegen aenderungVorzubereiten

/-- Braucht die Ortsänderung einen Bescheid? Amtswegig ergeht sie ohne Bescheid (§ 134 Abs 6 Satz 1); auf ein Ansuchen aus dem Grund des § 10 Abs 1 Z 2 verlangt der VwGH
    einen Bescheid.
@key p134/abs6/satz1 -/
def bescheidUeberOrtsaenderung (vonAmtsWegen ansuchenNachP10Z2 : Bool) : Folge :=
  if ansuchenNachP10Z2 then .besteht else if vonAmtsWegen then .ausgeschlossen else .nichtGeregelt

/-! ## § 135: Vollzugsplan -/

/-- § 135 Abs 1 Satz 1: Der Leiter der zum Vollzug bestimmten Anstalt legt den Vollzugsplan fest.
@key p135/abs1/satz1 -/
def vollzugsplanFestlegen (zumVollzugBestimmteAnstalt : Bool) : Folge := Folge.angeordnet (Wertung.ofBool zumVollzugBestimmteAnstalt)

/-- Die Gegenstände des Vollzugsplans nach § 135 Abs 1 Satz 2. -/
inductive Bereich where
  | form
  | arbeit
  | erzieherischeBetreuung
  | aerztlicheBetreuung
  | aussenverkehr
  | aufsicht
  deriving DecidableEq, Repr

/-- § 135 Abs 1 Satz 2: Welche vorgeschriebenen Bereiche fehlen im Plan?
@key p135/abs1/satz2 -/
def fehlendeBereiche (vorhanden : List Bereich) : List Bereich :=
  [Bereich.form, .arbeit, .erzieherischeBetreuung, .aerztlicheBetreuung, .aussenverkehr, .aufsicht].filter fun b => !vorhanden.contains b

/-- § 135 Abs 2 Satz 1: Lebenslauf eigenhändig schreiben und gehört werden, zur Vorbereitung des Vollzugsplans.
@key p135/abs2/satz1 -/
def lebenslaufUndAnhoerung (vollzugsplanWirdVorbereitet : Bool) : Folge := Folge.angeordnet (Wertung.ofBool vollzugsplanWirdVorbereitet)

/-- § 135 Abs 2 Satz 2: Arzt, Psychiater, Psychologe und andere vertraute Bedienstete können gehört werden, wenn es zweckmäßig ist.
@key p135/abs2/satz2 -/
def weitereAnhoeren (zweckmaessig : Wertung) : Folge := Folge.angeordnet zweckmaessig

/-- § 135 Abs 2 Satz 3: Hält der Anstaltsleiter eine Ortsänderung für zweckmäßig oder kann den Vorschlägen der Klassifizierung nicht Rechnung getragen werden, braucht der
    Plan die Genehmigung des Ministeriums.
@key p135/abs2/satz3 -/
def genehmigungDesMinisteriums (ortsaenderungZweckmaessig vorschlaegeNichtBeruecksichtigbar : Wertung) : Folge :=
  Folge.angeordnet (Wertung.oder ortsaenderungZweckmaessig vorschlaegeNichtBeruecksichtigbar)

/-- § 135 Abs 3 Satz 1: Gespräch über die Klassifizierungsgründe und den Inhalt des Plans.
@key p135/abs3/satz1 -/
def gespraechMitGefangenem (vollzugsplanErstellt : Bool) : Folge := Folge.angeordnet (Wertung.ofBool vollzugsplanErstellt)

/-- § 135 Abs 3 Satz 2: Das gilt für eine Ortsänderung dem Sinne nach.
@key p135/abs3/satz2 -/
def gespraechBeiOrtsaenderung (ortsaenderung : Bool) : Folge := gespraechMitGefangenem ortsaenderung

/-- Die älteste gelesene Fassung des § 135. -/
def standP135 : Datum := ⟨2011, 1, 1⟩

/-- § 135 Abs 4 (seit 1. November 2026): Vollzugsplan und Anpassungen sind dem Vollzugsgericht zur Kenntnis zu bringen; davor gab es die Bestimmung nicht.
@key p135/abs4 -/
def planAnVollzugsgericht (tag : Datum) (vollzugsplanOderAnpassung : Bool) : Option Folge :=
  (fassung standP135 tag).map fun f =>
    match f with
    | .alt => .nichtGeregelt
    | .neu => Folge.angeordnet (Wertung.ofBool vollzugsplanOderAnpassung)

/-! ## Grenzfälle -/

/-- Aufnahme am 1. Oktober 2026 (Donnerstag): 42 Tage enden am 12. November. -/
theorem stvgKlassifizierungFrist :
    klassifizierungRechtzeitig kalender2026 ⟨2026, 10, 1⟩ ⟨2026, 11, 12⟩ = some .ja ∧ klassifizierungRechtzeitig kalender2026 ⟨2026, 10, 1⟩ ⟨2026, 11, 13⟩ = some .nein
      ∧ klassifizierungRechtzeitig kalender2026 ⟨2026, 10, 3⟩ ⟨2026, 11, 14⟩ = some .ja ∧ klassifizierungRechtzeitig kalender2026 ⟨2026, 10, 3⟩ ⟨2026, 11, 16⟩ = some .offen
      ∧ klassifizierungRechtzeitig kalender2026 ⟨2026, 10, 3⟩ ⟨2026, 11, 17⟩ = some .nein := by decide

/-- Vor dem 1. Jänner 2000 keine Antwort. -/
theorem stvgKlassifizierungVorZweitausend :
    klassifizierungRechtzeitig kalender2026 ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = none ∧ klassifizierungRechtzeitig kalender2026 ⟨2000, 1, 1⟩ ⟨2000, 1, 5⟩ = some .ja
      ∧ klassifizierungRechtzeitig kalender2026 ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = none := by decide

/-- § 134 Abs 3 bis 6. -/
theorem stvgKlassifizierungAenderung :
    erhebungenPflegen true = .besteht ∧ erhebungenPflegen false = .nichtGeregelt
      ∧ beobachtungAnordnen .ja = .besteht ∧ beobachtungAnordnen .nein = .nichtGeregelt
      ∧ besondereUntersuchung .ja = .besteht ∧ besondereUntersuchung .nein = .nichtGeregelt
      ∧ gutachtenMitVorschlaegen true = .besteht ∧ gutachtenMitVorschlaegen false = .nichtGeregelt
      ∧ anstaltsleiterVerstaendigen true = .besteht ∧ anstaltsleiterVerstaendigen false = .nichtGeregelt
      ∧ gefangenenInformieren true = .besteht ∧ gefangenenInformieren false = .nichtGeregelt
      ∧ inZustaendigeAnstaltUeberstellen true false = .besteht ∧ inZustaendigeAnstaltUeberstellen true true = .nichtGeregelt
      ∧ inZustaendigeAnstaltUeberstellen false false = .nichtGeregelt
      ∧ aenderungAnordnen .ja = .besteht ∧ aenderungAnordnen .nein = .nichtGeregelt ∧ aenderungAnordnen .offen = .offen
      ∧ erhebungenBeiAenderung true = .besteht
      ∧ bescheidUeberOrtsaenderung true false = .ausgeschlossen ∧ bescheidUeberOrtsaenderung true true = .besteht
      ∧ bescheidUeberOrtsaenderung false true = .besteht ∧ bescheidUeberOrtsaenderung false false = .nichtGeregelt := by decide

/-- § 135 Abs 1 bis 4. -/
theorem stvgVollzugsplanGenehmigung :
    vollzugsplanFestlegen true = .besteht ∧ vollzugsplanFestlegen false = .nichtGeregelt
      ∧ fehlendeBereiche [.form, .arbeit, .erzieherischeBetreuung, .aerztlicheBetreuung, .aussenverkehr, .aufsicht] = []
      ∧ fehlendeBereiche [.arbeit, .erzieherischeBetreuung, .aerztlicheBetreuung, .aussenverkehr, .aufsicht] = [.form]
      ∧ fehlendeBereiche [] = [.form, .arbeit, .erzieherischeBetreuung, .aerztlicheBetreuung, .aussenverkehr, .aufsicht]
      ∧ lebenslaufUndAnhoerung true = .besteht ∧ lebenslaufUndAnhoerung false = .nichtGeregelt
      ∧ weitereAnhoeren .ja = .besteht ∧ weitereAnhoeren .nein = .nichtGeregelt
      ∧ genehmigungDesMinisteriums .ja .nein = .besteht ∧ genehmigungDesMinisteriums .nein .ja = .besteht
      ∧ genehmigungDesMinisteriums .nein .nein = .nichtGeregelt ∧ genehmigungDesMinisteriums .nein .offen = .offen
      ∧ gespraechMitGefangenem true = .besteht ∧ gespraechMitGefangenem false = .nichtGeregelt
      ∧ gespraechBeiOrtsaenderung true = .besteht
      ∧ planAnVollzugsgericht ⟨2026, 11, 1⟩ true = some .besteht ∧ planAnVollzugsgericht ⟨2026, 11, 1⟩ false = some .nichtGeregelt
      ∧ planAnVollzugsgericht ⟨2026, 10, 31⟩ true = some .nichtGeregelt ∧ planAnVollzugsgericht ⟨2010, 12, 31⟩ true = none := by decide

/-- Sechs Wochen enden am Karfreitag; der erste gelesene Tag des § 135. -/
theorem stvgKlassifizierungKarfreitag :
    klassifizierungRechtzeitig kalender2026 ⟨2026, 2, 20⟩ ⟨2026, 4, 7⟩ = some .offen
      ∧ planAnVollzugsgericht ⟨2011, 1, 1⟩ true = some .nichtGeregelt := by decide

end AustrianLawLean.StVG.Klassifizierung
