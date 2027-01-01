import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.BDG.Aufloesung

/-!
# Bundesbeamte: Umgang, Vorgesetzte, Gutachten, Geschenke, Ruhestand und Amtstitel (§§ 43a, 45 bis 45b, 57 bis 63 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 43a (`NOR40114900`), § 45 (`NOR40220037`), § 45a (`NOR40274166`), § 45b (`NOR12107865`), § 57 (`NOR40251034`), § 58 (`NOR12098867`),
§ 59 (`NOR40250344`), § 60 (`NOR40230001`), § 61 (`NOR40265550`), § 62 (`NOR40030920`), § 63 (`NOR40133720`).

Geltung: Text, wie er am 1. Jänner 2027 gilt (§ 45a seit 30. Dezember 2025). Personenkreis: Beamtinnen und Beamte des Bundes; § 61 betrifft
die des Ruhestandes. Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter sind nicht erfasst.

Zitate:
* **§ 59 Abs 1 Satz 1 BDG:** „Der Beamtin oder dem Beamten ist es verboten, im Hinblick auf ihre oder seine amtliche Stellung oder
  Amtsführung für sich oder eine Dritte oder einen Dritten ein Geschenk oder einen sonstigen Vorteil zu fordern oder anzunehmen.“
* **§ 59 Abs 2 BDG:** „Eine orts- oder landesübliche Aufmerksamkeit von geringem Wert gilt nicht als Geschenk oder sonstiger Vorteil im
  Sinne des Abs. 1, soweit die Beamtin oder der Beamte nicht die Absicht verfolgt, sich oder einer oder einem Dritten durch die
  wiederkehrende Begehung im Sinne des Abs. 1 eine fortlaufende Einnahme zu verschaffen.“
* **§ 61 Abs 4 BDG:** „Abs. 3 ist nur anzuwenden, wenn der für den letzten Monat des aktiven Dienstverhältnisses gebührende Monatsbezug
  das Zwanzigfache der täglichen Höchstbeitragsgrundlage nach § 45 ASVG überschritten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, Rechtssätze): `ris.py judikatur "BDG 1979 §43a" --gericht Vwgh` (19 Treffer) und `… §59` (12 Treffer), je die ersten zehn
nach Norm gesehen. Zu §§ 45 bis 45b, 57, 58, 60 bis 63 wurde nicht abgefragt.
* **VwGH Ro 2025/09/0002 (ECLI:AT:VWGH:2025:RO2025090002.J03):** »in der Regel nicht um Einzeläußerungen und Einzelhandlungen geht, sondern um ein prozesshaftes Geschehen« (zum Mobbingverbot). Das Modell
  verlangt für ‚verboten‘ eine Feststellung des Aufrufers, ohne die Zahl der Handlungen zu prüfen.
* **VwGH 96/09/0053 (ECLI:AT:VWGH:1997:1996090053.X01):** »Die Annahme von Geldleistungen selbst geringen Ausmaßes ("Trinkgeld") zur Durchführung einer (gleichgültig, ob rechtmäßigen oder rechtswidrigen) Amtshandlung ist nicht als Annahme einer ortsüblichen oder landesüblichen Aufmerksamkeit iSd § 59 Abs 2 BDG 1979 anzusehen«. Das Modell hat dafür die Eingabe `geldFuerAmtshandlung` (`bdg_geld_fuer_amtshandlung_verboten`).

## Spannungen

### § 59 Abs 2 BDG: Geld für eine Amtshandlung
**Art:** Einschränkung. **Wortlaut:** Abs 2 nimmt jede „orts- oder landesübliche Aufmerksamkeit von geringem Wert“ aus.
**Rechtsprechung:** VwGH 96/09/0053 rechnet Geldleistungen zur Durchführung einer Amtshandlung nicht dazu. **Modell:** folgt der
Rechtsprechung als eigener Eingabe.

## Befunde

* **Trinkgeld:** Geld für eine Amtshandlung ist auch in kleiner Höhe keine Aufmerksamkeit (`bdg_geld_fuer_amtshandlung_verboten`).
* **Sechs Monate nach dem Dienst:** Die Sperre trifft nur, wenn der letzte Monatsbezug mehr als das Zwanzigfache der täglichen
  Höchstbeitragsgrundlage betrug (`bdg_sperre_nur_ueber_grenze`).

## Annahmen

* Die Wertungen (Vertrauen, maßgeblicher Einfluss, dienstliche Interessen, Üblichkeit und Wert) sind Feststellungen des Aufrufers.
* Das Zwanzigfache der Höchstbeitragsgrundlage wird mit dem Wert des Jahres gerechnet, das der Aufrufer angibt (§ 61 Abs 4 nennt
  keinen Stichtag; der Bezug des letzten aktiven Monats).
* Die sechs Monate werden wie bei § 20 Abs 3a (`Aufloesung.inWartefrist`) gerechnet: nach dem Tag des Übertritts oder der Versetzung
  und bis zum Tag mit derselben Zahl sechs Monate später.

## Nicht modelliert

* Die Straftaten rund um Geschenke (StGB), die Verordnungen über Ehrengeschenke, Dienstkleidung, Dienstausweise und Lehrveranstaltungen.
* Die besonderen Vorschriften über Bezüge (§ 62) und die Amtstitel des Besonderen Teils (§ 63 Abs 2).

@nicht-modelliert p45a/abs7: Verständigungspflicht nach jedem geführten Gespräch ohne weitere Voraussetzung
@nicht-modelliert p58/t1: Teilnahmepflicht, wenn dienstliche Interessen sie erfordern; die Beurteilung ist die einzige Voraussetzung
@nicht-modelliert p60/abs2b/satz1: Vertrag über ein qualifiziertes Zertifikat, soweit dienstlich erforderlich, auf Kosten des Dienstgebers; keine Rechnung
@nicht-modelliert p60/abs2b/satz2: Vertrag über ein qualifiziertes Zertifikat, soweit dienstlich erforderlich, auf Kosten des Dienstgebers; keine Rechnung
@nicht-modelliert p63/abs6/satz2: der Zusatz „i. R.“ folgt allein aus dem Ruhestand
@nicht-modelliert p63/abs3/satz1: Kann-Bestimmung: Zusatz zur Dienststelle und Titelverleihung beim Übertritt stehen im Ermessen
@nicht-modelliert p63/abs5: Kann-Bestimmung: Zusatz zur Dienststelle und Titelverleihung beim Übertritt stehen im Ermessen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43a, 45 bis 45b, 57 bis 63 BDG (Achtung und Mobbingverbot, Anzeige, Mitarbeitergespräch, Gutachten, Geschenke, Ruhestand, Amtstitel), VwGH Ro 2025/09/0002, 96/09/0053 | `bdg_geld_fuer_amtshandlung_verboten`, `bdg_sperre_nur_ueber_grenze`

namespace AustrianLawLean.BDG.Nebenpflichten

open AustrianLawLean.Grundlagen

/-! ## Achtung und Mobbingverbot (§ 43a BDG)

@nicht-modelliert p43a/t1/satz1: Gebot der Achtung und der guten Zusammenarbeit ohne bestimmte Schwelle; das Maß der Verletzung ist nach den Umständen des Einzelfalls zu beurteilen
-/

/-- § 43a Satz 2: Verhaltensweisen oder Arbeitsbedingungen, die die Würde verletzen, dies bezwecken oder sonst diskriminierend sind, sind zu
    unterlassen. Sonst sagt der Satz nichts.
    @key p43a/t1/satz2 -/
def verhaltenVerboten (verletztWuerde bezweckt diskriminierend : Bool) : Option Bool :=
  if verletztWuerde || bezweckt || diskriminierend then some true else none

example : verhaltenVerboten true false false = some true ∧ verhaltenVerboten false true false = some true ∧
    verhaltenVerboten false false true = some true ∧ verhaltenVerboten false false false = none := by
  decide

/-! ## Vorgesetzte (§ 45 BDG)

@nicht-modelliert p45/abs1/satz1: Aufsichtspflicht über gesetzmäßige und sparsame Aufgabenerfüllung; ohne bestimmte Rechtsfolge für Einzelne
@nicht-modelliert p45/abs1/satz2: Anleitung, Weisungen und Einhaltung der Dienstzeit; Organisationspflicht der Vorgesetzten
@nicht-modelliert p45/abs1/satz3: Förderung und Verwendung nach Fähigkeiten; Fürsorgepflicht ohne Zahl oder Frist
@nicht-modelliert p45/abs2: Zusammenwirken der Organisationseinheiten; Organisationspflicht der Leitung
-/

/-- § 45 Abs 1a: Droht Verfall von Urlaub oder ist ein Ausscheiden absehbar, hat die Vorgesetzte rechtzeitig, unmissverständlich und nachweislich
    auf die Inanspruchnahme hinzuwirken. @key p45/abs1a -/
def urlaubHinwirkenPflicht (verfallDroht ausscheidenAbsehbar : Bool) : Bool := verfallDroht || ausscheidenAbsehbar

/-- Angaben zur Anzeigepflicht der Dienststellenleitung (§ 45 Abs 3 und 4). -/
structure Anzeige where
  /-- Begründeter Verdacht in Ausübung des Dienstes. -/
  begruendeterVerdacht : Bool
  /-- Von Amts wegen zu verfolgende Straftat im Wirkungsbereich der Dienststelle. -/
  vonAmtsWegenImWirkungsbereich : Bool
  /-- Die Leitung hat ohnehin nach § 109 Abs 1 vorzugehen. -/
  verfahrenNach109 : Bool
  /-- Die Meldung würde eine amtliche Tätigkeit mit Vertrauensverhältnis beeinträchtigen (Abs 4 Z 1). -/
  vertrauensverhaeltnis : Bool
  /-- Die Strafbarkeit entfällt voraussichtlich binnen kurzem durch Schadensgutmachung (Abs 4 Z 2). -/
  schadensgutmachungErwartet : Bool

/-- § 45 Abs 3 und 4: Muss die Leitung der zur Anzeige berufenen Stelle melden bzw. selbst anzeigen (nach § 78 StPO)? Nicht nach dieser
    Bestimmung heißt: Andere Vorschriften bleiben unberührt.
    @key p45/abs3/satz1 @key p45/abs3/satz2 @key p45/abs4/satz1 @key p45/abs4/z1 @key p45/abs4/z2 -/
def anzeigepflicht (a : Anzeige) : Bool :=
  a.begruendeterVerdacht && a.vonAmtsWegenImWirkungsbereich && !a.verfahrenNach109 && !a.vertrauensverhaeltnis && !a.schadensgutmachungErwartet

/-- Muster: begründeter Verdacht, keine Ausnahme. -/
def anzeigeMuster : Anzeige :=
  { begruendeterVerdacht := true, vonAmtsWegenImWirkungsbereich := true, verfahrenNach109 := false, vertrauensverhaeltnis := false,
    schadensgutmachungErwartet := false }

example : urlaubHinwirkenPflicht true false = true ∧ urlaubHinwirkenPflicht false true = true ∧ urlaubHinwirkenPflicht false false = false ∧
    anzeigepflicht anzeigeMuster = true ∧ anzeigepflicht { anzeigeMuster with begruendeterVerdacht := false } = false ∧
    anzeigepflicht { anzeigeMuster with vonAmtsWegenImWirkungsbereich := false } = false ∧
    anzeigepflicht { anzeigeMuster with verfahrenNach109 := true } = false ∧
    anzeigepflicht { anzeigeMuster with vertrauensverhaeltnis := true } = false ∧
    anzeigepflicht { anzeigeMuster with schadensgutmachungErwartet := true } = false := by
  decide

/-! ## Mitarbeitergespräch und Teambesprechung (§§ 45a, 45b BDG)

@nicht-modelliert p45a/abs2/satz1: Einleitung der drei Teile
@nicht-modelliert p45a/abs2/z1/lita: Inhalt des ersten Teils (Arbeitsziele); keine Rechtsfolge
@nicht-modelliert p45a/abs2/z1/litb: Vorjahresvereinbarungen als Grundlage; keine Rechtsfolge
@nicht-modelliert p45a/abs2/z2: Inhalt des zweiten Teils (Maßnahmen); keine Rechtsfolge
@nicht-modelliert p45a/abs2/z3: Inhalt des dritten Teils (Nachhaltigkeit); keine Rechtsfolge
@nicht-modelliert p45a/abs8/satz1: Einleitung der Maßgaben für die IKT-Dokumentation
@nicht-modelliert p45b/abs2: Gegenstand der Teambesprechung mit Beispielen; ohne Rechtsfolge
-/

/-- § 45a Abs 1 und 3: Einmal jährlich mit jedem Mitarbeiter, ausschließlich zu zweit. @key p45a/abs1 @key p45a/abs3 -/
def gespraechFaellig (monateSeitLetztem : Nat) : Bool := decide (12 ≤ monateSeitLetztem)

/-- Rollen, die beim abschließenden Termin als Vertrauensperson in Frage kommen. -/
inductive Vertrauensperson where
  /-- Gleichbehandlungsbeauftragte oder Personalvertreterin oder Behindertenvertrauensperson. -/
  | inlandsRolle
  /-- Angehörige der betreffenden Dienststelle (im Ausland). -/
  | dienststellenangehoerige
  /-- Andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 45a Abs 4: Ergebnisse schriftlich zusammenfassen und unterschreiben oder in den IKT-Verfahren bestätigen; bei fehlender Übereinstimmung
    ein abschließender Termin mit Vertrauensperson (nur auf Wunsch).
    @key p45a/abs4/satz1 @key p45a/abs4/satz2 @key p45a/abs4/z1 @key p45a/abs4/z2 -/
def beiziehbar (wunsch dienststelleImAusland : Bool) (p : Vertrauensperson) : Bool :=
  wunsch && (if dienststelleImAusland then p == .dienststellenangehoerige else p == .inlandsRolle)

/-- Wem Ausfertigungen zustehen. -/
inductive Empfaenger where
  /-- Mitarbeiterin oder Mitarbeiter. -/
  | mitarbeiter
  /-- Vorgesetzte oder Vorgesetzter. -/
  | vorgesetzter
  /-- Personalführende Stelle, Personalentwicklung und Ausbildung. -/
  | personalstelle
  /-- Sonstige. -/
  | andere
  deriving DecidableEq, Repr

/-- § 45a Abs 5, 6, 8: Erste und dritte Teile bleiben bei den beiden; der zweite geht zusätzlich an die Personalstelle; weitergegeben werden darf
    nicht. Bei IKT-Dokumentation treten Zugriffe an die Stelle der Ausfertigungen, mit denselben Beschränkungen.
    @key p45a/abs5/satz1 @key p45a/abs5/satz2 @key p45a/abs6/satz1 @key p45a/abs6/satz2 @key p45a/abs8/z1 @key p45a/abs8/z2 -/
def zugangZuErgebnis (zweiterTeil : Bool) (e : Empfaenger) : Bool :=
  match e with
  | .mitarbeiter | .vorgesetzter => true
  | .personalstelle => zweiterTeil
  | .andere => false

/-- § 45b Abs 1 und 3: Nach den Gesprächen eine Teamarbeitsbesprechung; Maßnahmen schriftlich festhalten und, soweit das Team sie nicht selbst
    setzen kann, dem nächsthöheren Vorgesetzten mitteilen.
    @key p45b/abs1 @key p45b/abs3/satz1 @key p45b/abs3/satz2 -/
def anHoehereWeiterzugeben (massnahmeNoetig teamKannSelbst : Bool) : Bool := massnahmeNoetig && !teamKannSelbst

example : gespraechFaellig 12 = true ∧ gespraechFaellig 11 = false ∧ beiziehbar true false .inlandsRolle = true ∧
    beiziehbar true false .dienststellenangehoerige = false ∧ beiziehbar true true .dienststellenangehoerige = true ∧
    beiziehbar true true .inlandsRolle = false ∧ beiziehbar false false .inlandsRolle = false ∧
    zugangZuErgebnis false .mitarbeiter = true ∧ zugangZuErgebnis false .vorgesetzter = true ∧
    zugangZuErgebnis false .personalstelle = false ∧ zugangZuErgebnis true .personalstelle = true ∧ zugangZuErgebnis true .andere = false ∧ anHoehereWeiterzugeben true false = true ∧
    anHoehereWeiterzugeben true true = false ∧ anHoehereWeiterzugeben false false = false := by
  decide

/-! ## Gutachten und Lehrveranstaltungen (§§ 57, 58 BDG) -/

/-- Folge für ein außergerichtliches Sachverständigengutachten. -/
inductive Gutachtenfolge where
  /-- § 57 verlangt keine Genehmigung. -/
  | keineGenehmigungNoetig
  /-- Genehmigung der Dienstbehörde nötig. -/
  | genehmigungNoetig
  /-- Genehmigung zu verweigern, weil dienstliche Interessen gefährdet werden. -/
  | zuVerweigern
  deriving DecidableEq, Repr

/-- § 57 Satz 1 und 2: Genehmigung nur für außergerichtliche Gutachten im Zusammenhang mit den Aufgaben, nicht bei Meldung nach § 53a.
    Über gerichtliche Gutachten sagt § 57 nichts.
    @key p57/t1/satz1 @key p57/t1/satz2 -/
def gutachten (aussergerichtlich zusammenhangMitAufgaben meldungNach53a gefaehrdetInteressen : Bool) : Gutachtenfolge :=
  if !aussergerichtlich || !zusammenhangMitAufgaben || meldungNach53a then .keineGenehmigungNoetig
  else if gefaehrdetInteressen then .zuVerweigern else .genehmigungNoetig

example : gutachten true true false false = .genehmigungNoetig ∧ gutachten true true false true = .zuVerweigern ∧
    gutachten false true false true = .keineGenehmigungNoetig ∧ gutachten true false false true = .keineGenehmigungNoetig ∧
    gutachten true true true true = .keineGenehmigungNoetig := by
  decide

/-! ## Geschenke (§ 59 BDG)

@nicht-modelliert p59/abs4/satz4: Verwertung eingegangener Ehrengeschenke; Haushaltsgrundsätze
@nicht-modelliert p59/abs4/satz5: Verwendung des Erlöses für Wohlfahrt und Karitatives
@nicht-modelliert p59/abs4/satz6: Verordnungsermächtigung je Ressort
@nicht-modelliert p59/abs7/satz1: Einleitung der sechs Voraussetzungen
@nicht-modelliert p59/abs6/satz1: Einleitung zum Veranstaltungsvorteil; die vier Merkmale stehen in `veranstaltungsvorteil`
-/

/-- Angaben zu einem Vorteil. -/
structure Vorteil where
  /-- Im Hinblick auf die amtliche Stellung oder Amtsführung. -/
  imHinblickAufAmt : Bool
  /-- Gefordert, angenommen, verschafft oder versprochen. -/
  gefordertOderAngenommen : Bool
  /-- Orts- oder landesübliche Aufmerksamkeit von geringem Wert. -/
  ueblicheAufmerksamkeitGeringerWert : Bool
  /-- Geld für die Durchführung einer Amtshandlung (VwGH 96/09/0053). -/
  geldFuerAmtshandlung : Bool
  /-- Absicht, durch Wiederholung eine fortlaufende Einnahme zu verschaffen. -/
  absichtFortlaufendeEinnahme : Bool
  /-- Angenommenes Ehrengeschenk (Abs 4, `istEhrengeschenk`), Vorteil bei einer Veranstaltung (Abs 6, `veranstaltungsvorteil`) oder kein
      Geschenk nach Abs 7 (`keinGeschenkNachAbs7`). -/
  ausnahmeAbs4Bis7 : Bool

/-- § 59 Abs 1 und 2 mit den Ausnahmen der Abs 4, 6 und 7: Ist der Vorteil verboten? Ohne Bezug zum Amt regelt § 59 nichts.
    @key p59/abs1/satz1 @key p59/abs1/satz2 @key p59/abs2 -/
def vorteilVerboten (v : Vorteil) : Option Bool :=
  if !v.imHinblickAufAmt || !v.gefordertOderAngenommen then none
  else if v.ausnahmeAbs4Bis7 then some false
  else if v.ueblicheAufmerksamkeitGeringerWert && !v.geldFuerAmtshandlung && !v.absichtFortlaufendeEinnahme then some false
  else some true

/-- Muster: eine übliche Aufmerksamkeit von geringem Wert. -/
def vorteilMuster : Vorteil :=
  { imHinblickAufAmt := true, gefordertOderAngenommen := true, ueblicheAufmerksamkeitGeringerWert := true, geldFuerAmtshandlung := false,
    absichtFortlaufendeEinnahme := false, ausnahmeAbs4Bis7 := false }

/-- Befund: Geld für eine Amtshandlung ist keine Aufmerksamkeit (VwGH 96/09/0053). -/
theorem bdg_geld_fuer_amtshandlung_verboten (v : Vorteil) (h1 : v.imHinblickAufAmt = true) (h2 : v.gefordertOderAngenommen = true)
    (h3 : v.geldFuerAmtshandlung = true) (h4 : v.ausnahmeAbs4Bis7 = false) : vorteilVerboten v = some true := by
  simp [vorteilVerboten, h1, h2, h3, h4]

example : vorteilVerboten vorteilMuster = some false ∧ vorteilVerboten { vorteilMuster with ueblicheAufmerksamkeitGeringerWert := false } = some true ∧
    vorteilVerboten { vorteilMuster with geldFuerAmtshandlung := true } = some true ∧
    vorteilVerboten { vorteilMuster with absichtFortlaufendeEinnahme := true } = some true ∧
    vorteilVerboten { vorteilMuster with ueblicheAufmerksamkeitGeringerWert := false, ausnahmeAbs4Bis7 := true } = some false ∧
    vorteilVerboten { vorteilMuster with imHinblickAufAmt := false } = none ∧
    vorteilVerboten { vorteilMuster with gefordertOderAngenommen := false } = none := by
  decide

/-- § 59 Abs 6 Z 1 bis 4: Vorteil im Rahmen einer Veranstaltung (dienstliches oder sachliches Interesse an der Teilnahme): Alle Merkmale
    müssen zutreffen.
    @key p59/abs6/z1 @key p59/abs6/z2 @key p59/abs6/z3 @key p59/abs6/z4 -/
def veranstaltungsvorteil (interesseAnTeilnahme allenGewaehrt ueblicherStandard inhaltlicherBezug keinKonnexZuAmtsgeschaeft : Bool) : Bool :=
  interesseAnTeilnahme && allenGewaehrt && ueblicherStandard && inhaltlicherBezug && keinKonnexZuAmtsgeschaeft

/-- § 59 Abs 7 Z 1 bis 6: Kein Geschenk, wenn das Verhalten eine Zuständigkeit oder einen Dienstauftrag erfüllt, die Zuwendung nur dem Bund
    zukommt, ohne Bezug zu Amtsgeschäften ist, der Anschein einer Beeinflussung ausgeschlossen ist, alles dokumentiert wird und keine
    dienstlichen Interessen entgegenstehen.
    @key p59/abs7/z1 @key p59/abs7/z2 @key p59/abs7/z3 @key p59/abs7/z4 @key p59/abs7/z5 @key p59/abs7/z6 -/
def keinGeschenkNachAbs7 (zustaendigkeitOderAuftrag nurDemBund keinAmtsgeschaeft anscheinAusgeschlossen dokumentiert keineInteressenEntgegen : Bool) : Bool :=
  zustaendigkeitOderAuftrag && nurDemBund && keinAmtsgeschaeft && anscheinAusgeschlossen && dokumentiert && keineInteressenEntgegen

example : veranstaltungsvorteil true true true true true = true ∧ veranstaltungsvorteil false true true true true = false ∧
    veranstaltungsvorteil true false true true true = false ∧ veranstaltungsvorteil true true false true true = false ∧
    veranstaltungsvorteil true true true false true = false ∧ veranstaltungsvorteil true true true true false = false ∧
    keinGeschenkNachAbs7 true true true true true true = true ∧ keinGeschenkNachAbs7 false true true true true true = false ∧
    keinGeschenkNachAbs7 true false true true true true = false ∧ keinGeschenkNachAbs7 true true false true true true = false ∧
    keinGeschenkNachAbs7 true true true false true true = false ∧ keinGeschenkNachAbs7 true true true true false true = false ∧
    keinGeschenkNachAbs7 true true true true true false = false := by
  decide

/-- § 59 Abs 3: Ehrengeschenke sind Gegenstände von Staaten, öffentlich-rechtlichen Körperschaften oder Traditionsinstitutionen für
    Verdienste oder aus Courtoisie. @key p59/abs3 -/
def istEhrengeschenk (gegenstand vonStaatKoerperschaftOderTradition verdiensteOderCourtoisie : Bool) : Bool :=
  gegenstand && vonStaatKoerperschaftOderTradition && verdiensteOderCourtoisie

/-- Folge für ein Ehrengeschenk. -/
inductive Ehrengeschenkfolge where
  /-- Entgegennehmen erlaubt; Dienstbehörde unverzüglich verständigen; Bundesvermögen. -/
  | annehmenMeldenBundesvermoegen
  /-- Wie vorher, darf aber zur persönlichen Nutzung überlassen werden (geringfügiger oder symbolischer Wert). -/
  | annehmenMeldenNutzungMoeglich
  deriving DecidableEq, Repr

/-- § 59 Abs 4 und 5: Wer ein Ehrengeschenk entgegennimmt, hat die Dienstbehörde zu verständigen; diese erfasst es als Bundesvermögen. Bei
    geringfügigem oder symbolischem Wert kann es überlassen werden.
    @key p59/abs4/satz1 @key p59/abs4/satz2 @key p59/abs4/satz3 @key p59/abs5 -/
def ehrengeschenkFolge (geringOderSymbolisch : Bool) : Ehrengeschenkfolge :=
  if geringOderSymbolisch then .annehmenMeldenNutzungMoeglich else .annehmenMeldenBundesvermoegen

example : istEhrengeschenk true true true = true ∧ istEhrengeschenk false true true = false ∧ istEhrengeschenk true false true = false ∧
    istEhrengeschenk true true false = false ∧ ehrengeschenkFolge true = .annehmenMeldenNutzungMoeglich ∧
    ehrengeschenkFolge false = .annehmenMeldenBundesvermoegen := by
  decide

/-! ## Dienstkleidung und Dienstausweis (§ 60 BDG)

@nicht-modelliert p60/abs2/satz1: Einleitung der Datenliste des Dienstausweises (Datenschutz, keine Pflicht der Person)
@nicht-modelliert p60/abs2/z1: Lichtbild als Ausweisdatum
@nicht-modelliert p60/abs2/z2: Dienststelle oder Standeskörper als Ausweisdatum
@nicht-modelliert p60/abs2/z3: Dienstnummer als Ausweisdatum
@nicht-modelliert p60/abs2/z4: Kurzbezeichnung der Verwendung als Ausweisdatum
@nicht-modelliert p60/abs2/z5: Vor- und Familienname als Ausweisdatum
@nicht-modelliert p60/abs2/z6: akademischer Grad als Ausweisdatum
@nicht-modelliert p60/abs2/z7: Amtstitel als Ausweisdatum
@nicht-modelliert p60/abs2/z8: Geburtsdatum als Ausweisdatum
@nicht-modelliert p60/abs2/z9: Unterschrift als Ausweisdatum
@nicht-modelliert p60/abs2a: technische Eignung für die Bürgerkartenfunktion
@nicht-modelliert p60/abs3/satz1: Verordnungsermächtigung
@nicht-modelliert p60/abs3/z1/satz1: Inhalt der Verordnung (Pflicht zu Dienstkleidung oder Ausweisen)
@nicht-modelliert p60/abs3/z1/lita: Verordnungsinhalt zur Dienstkleidung
@nicht-modelliert p60/abs3/z1/litb: Verordnungsinhalt zum Ausweisen
@nicht-modelliert p60/abs3/z2: Verordnungsinhalt zum Tragen außer Dienst
@nicht-modelliert p60/abs3/z3: Verordnungsinhalt zu weiteren Datenarten
@nicht-modelliert p60/abs4: Kundmachung der Verordnungen durch Auflage
@nicht-modelliert p60/abs5: Sorgfaltsgebot für Dienstkleidung und Ausweise ohne bestimmte Rechtsfolge
-/

/-- § 60 Abs 1: Dienstkleidung tragen oder ausweisen, wenn dienstliche Gründe es erfordern. @key p60/abs1/satz1 @key p60/abs1/z1 @key p60/abs1/z2 -/
def kleidungOderAusweisPflicht (dienstlicheGruende imDienst : Bool) : Bool := dienstlicheGruende && imDienst

example : kleidungOderAusweisPflicht true true = true ∧ kleidungOderAusweisPflicht false true = false ∧
    kleidungOderAusweisPflicht true false = false := by
  decide

/-! ## Ruhestand (§ 61 BDG)

@nicht-modelliert p61/abs5: Unterrichtungspflicht der Dienstbehörde beim Übertritt; Fehlen ändert die Sperre nicht
-/

/-- Pflichten, die im Ruhestand fortwirken. -/
inductive Ruhestandspflicht where
  /-- Geheimhaltung (§ 46). -/
  | geheimhaltung
  /-- Meldung von Name, Stand, Staatsbürgerschaft und Wohnsitz (§ 53 Abs 2 Z 1 bis 4). -/
  | meldungPersonendaten
  /-- Meldung erwerbsmäßiger Nebenbeschäftigung und Organfunktionen (§ 56 Abs 3 und 5). -/
  | nebenbeschaeftigungMelden
  /-- Genehmigung außergerichtlicher Gutachten (§ 57). -/
  | gutachten
  /-- Andere Pflichten des Dienststandes. -/
  | andere
  deriving DecidableEq, Repr

/-- § 61 Abs 1 und 2: Was obliegt dem Beamten des Ruhestandes? `unter60`: das 60. Lebensjahr ist noch nicht vollendet.
    @key p61/abs1 @key p61/abs2 -/
def obliegtImRuhestand (unter60 : Bool) : Ruhestandspflicht → Bool
  | .geheimhaltung | .meldungPersonendaten => true
  | .nebenbeschaeftigungMelden | .gutachten => unter60
  | .andere => false

/-- Angaben zur Tätigkeit in der sechsmonatigen Sperre (§ 61 Abs 3 und 4). -/
structure Sperre where
  /-- Rechtsträger unterliegt nicht der Kontrolle eines Rechnungshofs oder vergleichbaren Kontrolleinrichtung. -/
  ohneRechnungshofKontrolle : Bool
  /-- Dienstliche Entscheidungen hatten in den zwölf Monaten vor dem Ruhestand maßgeblichen Einfluss auf seine Rechtsposition. -/
  massgeblicherEinfluss : Bool
  /-- Die Tätigkeit ist geeignet, das Vertrauen der Allgemeinheit zu beeinträchtigen. -/
  vertrauenBeeintraechtigt : Bool
  /-- Monatsbezug des letzten aktiven Monats in Cent. -/
  monatsbezug : Nat

/-- § 61 Abs 3 und 4: Ist die Tätigkeit untersagt? `hbgTag` ist die tägliche Höchstbeitragsgrundlage nach § 45 ASVG in Cent,
    `ruhestand` der Tag des Übertritts oder der Versetzung, `taetigkeit` der Tag der Tätigkeit (sechs Monate wie bei § 20 Abs 3a).
    @key p61/abs3/satz1 @key p61/abs3/z1 @key p61/abs3/z2 @key p61/abs3/s1 @key p61/abs4 -/
def ruhestandssperre (hbgTag : Nat) (ruhestand taetigkeit : Datum) (s : Sperre) : Bool :=
  Aufloesung.inWartefrist ruhestand taetigkeit && decide (20 * hbgTag < s.monatsbezug) && s.ohneRechnungshofKontrolle && s.massgeblicherEinfluss &&
    s.vertrauenBeeintraechtigt

/-- Muster: 5 000 Euro Monatsbezug, alle Merkmale erfüllt. -/
def sperreMuster : Sperre :=
  { ohneRechnungshofKontrolle := true, massgeblicherEinfluss := true, vertrauenBeeintraechtigt := true, monatsbezug := 500000 }

/-- Befund: Die Sperre greift nur, wenn der Monatsbezug das Zwanzigfache der Höchstbeitragsgrundlage überschritten hat (2027: 4 940 Euro). -/
theorem bdg_sperre_nur_ueber_grenze :
    ruhestandssperre ASVG.Beitragsgrundlage.hbgTag2027 ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ { sperreMuster with monatsbezug := 494000 } = false ∧
    ruhestandssperre ASVG.Beitragsgrundlage.hbgTag2027 ⟨2027, 1, 31⟩ ⟨2027, 2, 1⟩ { sperreMuster with monatsbezug := 494001 } = true := by
  decide

example : obliegtImRuhestand false .geheimhaltung = true ∧ obliegtImRuhestand false .meldungPersonendaten = true ∧
    obliegtImRuhestand true .nebenbeschaeftigungMelden = true ∧ obliegtImRuhestand false .nebenbeschaeftigungMelden = false ∧
    obliegtImRuhestand true .gutachten = true ∧ obliegtImRuhestand false .gutachten = false ∧ obliegtImRuhestand true .andere = false := by
  decide

/-- Beispiele: Ruhestand am 31. Jänner 2027; der letzte gesperrte Tag ist der 31. Juli 2027. -/
example :
    let h := ASVG.Beitragsgrundlage.hbgTag2027
    let r : Datum := ⟨2027, 1, 31⟩
    ruhestandssperre h r ⟨2027, 7, 31⟩ sperreMuster = true ∧ ruhestandssperre h r ⟨2027, 8, 1⟩ sperreMuster = false ∧
    ruhestandssperre h r r sperreMuster = false ∧
    ruhestandssperre h r ⟨2027, 3, 1⟩ { sperreMuster with ohneRechnungshofKontrolle := false } = false ∧
    ruhestandssperre h r ⟨2027, 3, 1⟩ { sperreMuster with massgeblicherEinfluss := false } = false ∧
    ruhestandssperre h r ⟨2027, 3, 1⟩ { sperreMuster with vertrauenBeeintraechtigt := false } = false := by
  decide +kernel

/-! ## Bezüge und Amtstitel (§§ 62, 63 BDG)

@nicht-modelliert p62/t1: Verweis auf besondere gesetzliche Vorschriften über Bezüge
@nicht-modelliert p63/abs2/satz1: Verweis auf den Besonderen Teil
@nicht-modelliert p63/abs3/satz2: Der Zusatz ist nicht Bestandteil des Titels; ohne Rechtsfolge
-/

/-- § 63 Abs 1, 4, 6: Darf der Titel oder die Verwendungsbezeichnung geführt werden? Im Ruhestand der bisherige mit dem Zusatz „im Ruhestand“.
    @key p63/abs1 @key p63/abs4 @key p63/abs6/satz1 -/
def titelFuehrbar (vorgesehen imRuhestand berechtigtBeimAusscheiden : Bool) : Bool :=
  if imRuhestand then berechtigtBeimAusscheiden else vorgesehen

/-- § 63 Abs 2 Satz 2 und 3: Titel in weiblicher oder männlicher Form, soweit sprachlich möglich.
    @key p63/abs2/satz2 @key p63/abs2/satz3 -/
def formAnzupassen (titelFormPasst sprachlichMoeglich : Bool) : Bool := !titelFormPasst && sprachlichMoeglich

example : titelFuehrbar true false false = true ∧ titelFuehrbar false false true = false ∧ titelFuehrbar false true true = true ∧
    titelFuehrbar true true false = false ∧
    formAnzupassen false true = true ∧ formAnzupassen true true = false ∧ formAnzupassen false false = false := by
  decide

example : sperreMuster.monatsbezug = 500000 := by
  decide

end AustrianLawLean.BDG.Nebenpflichten
