import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen im alten Lehramtsrecht: Geltung, Ausschreibung, Dienstvertrag, Einreihung (§§ 90 bis 90d VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 90 (`NOR40274564`), § 90a (`NOR40249751`), § 90b (`NOR40160551`), § 90c (`NOR40175648`), § 90d (`NOR40206422`).

Personenkreis: Vertragslehrer des Bundes im alten Lehramtsrecht (Entlohnungsschemata I L und II L). Nicht Beamte, nicht Landes- und
Gemeindebedienstete, nicht Vertragslehrpersonen im Pädagogischen Dienst (§§ 37 ff).

Zitate:
* **§ 90 Abs 1 Satz 1 VBG (Auszug):** „die vor dem Beginn des Schuljahres 2019/2020 in ein Dienstverhältnis als Vertragslehrperson des Bundes aufgenommen werden, wenn nicht anlässlich ihrer Anstellung die Anwendung der Sonderbestimmungen für Vertragsbedienstete im Pädagogischen Dienst festgelegt worden ist“
* **§ 90c Abs 3 VBG (Auszug):** „können die Stunden der nicht gesicherten Verwendung vom Dienstgeber ohne Zustimmung der Dienstnehmerin oder des Dienstnehmers in Wegfall gebracht werden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, Rechtssätze): `"VBG §90"` und `"VBG §90c"` je 0 Treffer. §§ 90a, 90b, 90d,
VwGH, VfGH und Entscheidungstexte nicht abgefragt.

## Spannungen

* **§ 90 Abs 1 Satz 3:** „Im Sinne dieses Abschnittes“ sind Vertragslehrer auch die Erzieher an den dort genannten Anstalten; der Satz steht im Unterabschnitt.
* **§ 90d Abs 2:** Satz 1 nennt die Gruppen „l ph, l 1, l 2 und l 3“, Abs 1 teilt l 2 in l 2a 2, l 2a 1 und l 2b 1; Satz 2 ordnet die Verwendungsgruppen einzeln zu.

## Befunde

* Für Vertragslehrpersonen, die seit weniger als fünf Jahren Lehrer sind, kann der Dienstgeber die Stunden der nicht gesicherten Verwendung ohne Zustimmung streichen (`vbg_lalt_stunden_streichbar_bis_fuenf_jahre`).

## Annahmen

* „Beginn des Schuljahres 2019/2020“ ist je Bundesland verschieden: die aufrufende Stelle gibt an, ob vorher aufgenommen wurde.
* Gesamtverwendungsdauer in ganzen Monaten; „weniger als fünf Jahre“ sind weniger als 60 Monate.

## Nicht modelliert

* @nicht-modelliert p90/abs1/satz3: Begriffsbestimmung, wer als Vertragslehrer gilt; wer darunter fällt, gibt die aufrufende Stelle an.
* @nicht-modelliert p90b/abs1/satz3: Verweis auf § 10 BLVG für die Festlegung der Wochenstunden der Erzieher; das BLVG ist nicht formalisiert, die Stundenzahl ist Eingabe.
* @nicht-modelliert p90b/abs3: aufgehoben.
* @nicht-modelliert p90d/abs2: Die Einreihungsvoraussetzungen sind die Ernennungserfordernisse der §§ 202, 204 bis 206 BDG und der Anlage 1; die Zuordnung der Verwendungs- zu den Entlohnungsgruppen steht in `entlohnungsgruppe`, die Voraussetzungen selbst sind Eingabe.
* @nicht-modelliert p90a/abs2/satz2: Auswahlkriterien des § 203h BDG sind sinngemäß anzuwenden; die Bewertung ist nicht gerechnet.

## Mutation

147 Mutanten, 145 gültig, 145 getötet, 0 überlebt; 2 ungültig. Beide Sätze werden von einem Mutanten gebrochen. `entlohnungsgruppe`
hat keinen gültigen Mutanten (reine Zuordnung ohne mutierbare Stelle).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90 bis 90d VBG (Vertragslehrpersonen alt: Geltung, Ausschreibung, Einreihung) | `vbg_lalt_stunden_streichbar_bis_fuenf_jahre`, `vbg_lalt_pd_gewaehlt_nicht_alt`

namespace AustrianLawLean.VBG.LehramtAltEinreihung

open AustrianLawLean.Grundlagen.Wertung

/-! ## Anwendungsbereich (§ 90) -/

/-- § 90 Abs 1: Gelten die Bestimmungen des Unterabschnitts? `erzieher`: ausschließlich als Erzieher verwendet. `begonnenVor2019`: vor dem
    Beginn des Schuljahres 2019/2020 in ein Dienstverhältnis als Vertragslehrperson des Bundes aufgenommen (bei Erziehern: Dienstverhältnis
    vorher begonnen). `pdBeiAnstellung`: bei der Anstellung die Anwendung des Pädagogischen Dienstes festgelegt (§ 37 Abs 2).
    @key p90/abs1/satz1 @key p90/abs1/satz2 -/
def unterabschnittGilt (erzieher begonnenVor2019 pdBeiAnstellung : Bool) : Bool :=
  begonnenVor2019 && (erzieher || !pdBeiAnstellung)

/-- Befund: Wer bei der Anstellung den Pädagogischen Dienst festgelegt hat (und nicht nur Erzieher ist), fällt nicht darunter. -/
theorem vbg_lalt_pd_gewaehlt_nicht_alt (v : Bool) : unterabschnittGilt false v true = false := by cases v <;> rfl

example : unterabschnittGilt false true false = true ∧ unterabschnittGilt false false false = false ∧
    unterabschnittGilt true true true = true ∧ unterabschnittGilt true false false = false := by decide

/-- § 90 Abs 2: Abschnitt I gilt, soweit Abschnitt II nichts anderes bestimmt; Bestimmungen, die sich ausschließlich auf andere
    Entlohnungsschemata beziehen, gelten nicht. `abschnittZweiAnderes`: Abschnitt II bestimmt anderes; `nurAndereSchemata`: die Norm betrifft
    ausschließlich andere Entlohnungsschemata. @key p90/abs2/satz1 @key p90/abs2/satz2 -/
def abschnittEinsAnwendbar (abschnittZweiAnderes nurAndereSchemata : Bool) : Bool := !abschnittZweiAnderes && !nurAndereSchemata

example : abschnittEinsAnwendbar false false = true ∧ abschnittEinsAnwendbar true false = false ∧ abschnittEinsAnwendbar false true = false := by decide

/-- § 90 Abs 2 Satz 3: Die §§ 50a bis 50e BDG gelten über § 20 mit den Abweichungen des § 213 BDG. Die Bedingung ist, dass sie für
    Vertragsbedienstete gelten. @key p90/abs2/satz3 -/
def herabsetzungMitAbweichungen213 (gelteuberP20 : Bool) : Wertung := if gelteuberP20 then .ja else .offen

/-- § 90 Abs 3: Wird ein l-1-Vertragslehrer an Schulen und an Universitäten (auch der Künste) verwendet, ist § 201 BDG sinngemäß anzuwenden.
    @key p90/abs3 -/
def paragraph201Anwendbar (l1ImSchemaIL schuleOderHeim universitaet : Bool) : Wertung :=
  if l1ImSchemaIL && schuleOderHeim && universitaet then .ja else .offen

/-- § 90 Abs 4: Die §§ 47a bis 50 BDG (Dienstzeit) gelten für Vertragslehrer nicht. @key p90/abs4 -/
def dienstzeitBdgAnwendbar (vertragslehrer : Bool) : Wertung := if vertragslehrer then .nein else .offen

/-- § 90 Abs 5: § 40 Abs 5 und 6 ist auf Vertragslehrpersonen dieses Unterabschnitts anzuwenden (die Regeln selbst stehen dort).
    @key p90/abs5 -/
def paragraph40Abs5und6Anwendbar (imUnterabschnitt : Bool) : Wertung := if imUnterabschnitt then .ja else .offen

example : paragraph201Anwendbar true true true = .ja ∧ paragraph201Anwendbar true true false = .offen ∧ paragraph201Anwendbar false true true = .offen ∧
    dienstzeitBdgAnwendbar true = .nein ∧ dienstzeitBdgAnwendbar false = .offen ∧ paragraph40Abs5und6Anwendbar true = .ja ∧
    paragraph40Abs5und6Anwendbar false = .offen ∧ herabsetzungMitAbweichungen213 true = .ja ∧ herabsetzungMitAbweichungen213 false = .offen := by decide

/-! ## Wiedereingliederung und Teilpension (§ 90 Abs 6 bis 8) -/

/-- § 90 Abs 6 Satz 1: Während der Wiedereingliederungsteilzeit (§ 20c) darf die Wochendienstzeit 30 % der Lehrverpflichtung nicht
    unterschreiten; Angabe in Hundertstel der Lehrverpflichtung (10000 = voll). Untergrenze eingehalten.
    @key p90/abs6/satz1 -/
def wiedereingliederungUntergrenze (anteilHundertstel : Nat) : Bool := decide (3000 ≤ anteilHundertstel)

example : wiedereingliederungUntergrenze 3000 = true ∧ wiedereingliederungUntergrenze 2999 = false := by decide

/-- § 90 Abs 6 Satz 2: Im Anwendungsbereich des § 213 Abs 7 BDG steht § 20c Abs 3 der Heranziehung zu einer wöchentlichen Supplierstunde und
    der anteiligen Supplierverpflichtung nicht entgegen. @key p90/abs6/satz2 -/
def supplierstundeTrotzP20cAbs3 (bereich213Abs7 : Bool) : Wertung := if bereich213Abs7 then .ja else .offen

example : supplierstundeTrotzP20cAbs3 true = .ja ∧ supplierstundeTrotzP20cAbs3 false = .offen := by decide

/-- § 90 Abs 7: Zulässiges Maß der Lehrverpflichtung (Prozent) für eine Teilpension mit Ziel 25, 50 oder 75 %. Ist die Herabsetzung auf das
    genaue Maß mit ganzen Unterrichtsstunden möglich (`genauMoeglich`), gilt § 20d unverändert; sonst die Spanne (25 bis 35, 45 bis 55,
    65 bis 75 %). Die verbleibende Unterrichtstätigkeit umfasst ganze Stunden (`ganzeStunden`). Dieselbe Spanne wie § 213 Abs 11 BDG.
    @key p90/abs7/satz1 @key p90/abs7/z1 @key p90/abs7/z2 @key p90/abs7/z3 @key p90/abs7/s1 -/
def teilpensionMassZulaessig (ziel ist : Nat) (genauMoeglich ganzeStunden : Bool) : Bool :=
  AustrianLawLean.BDG.LehrerDienst.teilpensionMassZulaessig ziel ist genauMoeglich ganzeStunden

/-- § 90 Abs 8: Darf eine Vertragslehrperson, deren Lehrverpflichtung zur Teilpension (§ 20d) herabgesetzt ist, zu Dienstleistungen über die
    Verpflichtung hinaus herangezogen werden? Nur, wenn unverzüglich zur Schadensvermeidung nötig und keine Lehrperson ohne Herabsetzung
    verfügbar ist. @key p90/abs8 -/
def mehrleistungTeilpension (unverzueglichNotwendig nichtHerabgesetzteVerfuegbar : Bool) : Bool :=
  AustrianLawLean.BDG.LehrerDienst.mehrdienstTeilpension unverzueglichNotwendig nichtHerabgesetzteVerfuegbar

example : teilpensionMassZulaessig 25 30 false true = true ∧ teilpensionMassZulaessig 25 36 false true = false ∧
    teilpensionMassZulaessig 50 45 false true = true ∧ teilpensionMassZulaessig 75 75 false true = true ∧
    teilpensionMassZulaessig 50 45 true true = false ∧ mehrleistungTeilpension true false = true ∧
    mehrleistungTeilpension true true = false ∧ mehrleistungTeilpension false false = false := by decide

/-! ## Ausschreibung und Besetzung (§ 90a) -/

/-- § 90a Abs 1 und 5: Muss der Besetzung einer freien Planstelle (einschließlich Leiterstellen) eines Vertragslehrers I L oder II L ein
    Ausschreibungs- und Bewerbungsverfahren vorangehen? Im Bereich der Justizanstalten sind Abs 1 bis 4 nicht anzuwenden (dann nach diesem
    Paragrafen nicht entschieden). @key p90a/abs1/satz1 @key p90a/abs1/satz2 @key p90a/abs5 -/
def ausschreibungNoetig (justizanstalt : Bool) : Wertung := if justizanstalt then .offen else .ja

/-- § 90a Abs 2 und 3: Besetzung ohne Verfahren ist möglich, wenn die Stelle unvorhergesehen frei wurde und so rasch zu besetzen ist, dass ein
    Verfahren nicht mehr durchführbar ist, längstens bis zum Ende des laufenden Unterrichtsjahres. Darüber hinaus nur nach Verfahren.
    Nicht für Justizanstalten (Abs 5).
    `nachUnterrichtsjahr`: Verwendung über das Ende des laufenden Unterrichtsjahres hinaus. @key p90a/abs2/satz1 @key p90a/abs3 -/
def ohneVerfahrenZulaessig (unvorhergesehen zuRaschFuerVerfahren nachUnterrichtsjahr verfahrenDurchgefuehrt : Bool) : Bool :=
  if nachUnterrichtsjahr then verfahrenDurchgefuehrt else (unvorhergesehen && zuRaschFuerVerfahren) || verfahrenDurchgefuehrt

example : ausschreibungNoetig false = .ja ∧ ausschreibungNoetig true = .offen ∧
    ohneVerfahrenZulaessig true true false false = true ∧ ohneVerfahrenZulaessig true false false false = false ∧
    ohneVerfahrenZulaessig false true false false = false ∧ ohneVerfahrenZulaessig true true true false = false ∧
    ohneVerfahrenZulaessig false false true true = true := by decide

/-- § 90a Abs 4: Dürfen Personen ohne die Einreihungsvoraussetzungen aufgenommen werden? Nur, wenn sich ausschließlich solche Personen bewerben
    und sie die Erfordernisse des Art X BGBl 350/1982 erfüllen. @key p90a/abs4/satz1 -/
def aufnahmeOhneEinreihungsvoraussetzungen (nurUnqualifizierteBewerbungen artXErfordernisse : Bool) : Bool :=
  nurUnqualifizierteBewerbungen && artXErfordernisse

/-- § 90a Abs 4 Z 1 und 2: Rang unter mehreren solchen Personen: zuerst jene mit mindestens zweijähriger erfolgreicher Verwendung als Lehrer,
    dann nach der Qualifikation (höhere Zahl = höher qualifiziert). `ergebnis`: ob die erste vor der zweiten heranzuziehen ist; bei
    Gleichstand offen. @key p90a/abs4/satz2 @key p90a/abs4/z1 @key p90a/abs4/z2 -/
def vorzuziehen (erfahrungA erfahrungB : Bool) (qualifikationA qualifikationB : Nat) : Wertung :=
  if erfahrungA && !erfahrungB then .ja else if !erfahrungA && erfahrungB then .nein
  else if qualifikationB < qualifikationA then .ja else if qualifikationA < qualifikationB then .nein else .offen

example : aufnahmeOhneEinreihungsvoraussetzungen true true = true ∧ aufnahmeOhneEinreihungsvoraussetzungen true false = false ∧
    aufnahmeOhneEinreihungsvoraussetzungen false true = false ∧ vorzuziehen true false 1 9 = .ja ∧ vorzuziehen false true 9 1 = .nein ∧
    vorzuziehen true true 3 2 = .ja ∧ vorzuziehen false false 2 3 = .nein ∧ vorzuziehen true true 4 4 = .offen := by decide

/-- § 90a Abs 6: Gelten die Ernennungserfordernisse des § 207e Abs 2 Z 1 BDG (§ 26 Abs 6 Z 1 LDG) als erfüllt? Bei Erfüllung der
    Zuordnungserfordernisse des § 38 Abs 3 oder 3a VBG oder § 3 Abs 3 oder 3a LVG. `lehrpraxisJahre`: erfolgreiche Lehrpraxis nach
    § 207e Abs 2 Z 2 BDG; ab zehn Jahren ersetzt sie die Z 2 und 3 der Zuordnungserfordernisse (`ziffer1`: die Z 1 ist erfüllt,
    `ziffern2und3`: die Z 2 und 3 sind erfüllt). @key p90a/abs6 -/
def ernennungserfordernisErfuellt (ziffer1 ziffern2und3 : Bool) (lehrpraxisJahre : Nat) : Wertung :=
  if ziffer1 && (ziffern2und3 || decide (10 ≤ lehrpraxisJahre)) then .ja else .offen

example : ernennungserfordernisErfuellt true true 0 = .ja ∧ ernennungserfordernisErfuellt true false 10 = .ja ∧
    ernennungserfordernisErfuellt true false 9 = .offen ∧ ernennungserfordernisErfuellt false true 20 = .offen := by decide

/-! ## Dienstvertrag (§ 90b) -/

/-- § 90b Abs 1: Vollbeschäftigt ist, wessen Wochenstundenanzahl die Lehrverpflichtung erreicht, die für die Fachgruppe oder die
    entsprechende Verwendungsgruppe der öffentlich-rechtlichen Lehrer gilt (Eingabe). Bei Erziehern legt der Dienstvertrag das Ausmaß fest.
    @key p90b/abs1/satz1 @key p90b/abs1/satz2 -/
def vollbeschaeftigt (wochenstundenZehntel lehrverpflichtungZehntel : Nat) : Bool := decide (lehrverpflichtungZehntel ≤ wochenstundenZehntel)

/-- § 90b Abs 2: Auf bestimmte Zeit eingegangen ist das Dienstverhältnis auch, wenn es von vornherein auf Unterrichtsperioden abgestellt ist.
    Fehlt das, folgt daraus nichts. @key p90b/abs2 -/
def befristetWegenUnterrichtsperioden (aufPeriodenAbgestellt : Bool) : Wertung := if aufPeriodenAbgestellt then .ja else .offen

example : vollbeschaeftigt 200 200 = true ∧ vollbeschaeftigt 199 200 = false ∧ vollbeschaeftigt 230 220 = true ∧
    befristetWegenUnterrichtsperioden true = .ja ∧ befristetWegenUnterrichtsperioden false = .offen := by decide

/-! ## Einreihung in das Entlohnungsschema I L (§§ 90c, 90d) -/

/-- Die beiden Entlohnungsschemata der Vertragslehrer. -/
inductive Schema
  | il | iil
  deriving DecidableEq, Repr

/-- § 90c Abs 1 mit § 90h Abs 1: In I L ist einzureihen, wer nicht ausschließlich in nicht gesicherter Verwendung steht; sonst II L.
    @key p90c/abs1 -/
def schema (ausschliesslichNichtGesichert : Bool) : Schema := if ausschliesslichNichtGesichert then .iil else .il

/-- § 90c Abs 2: Im Dienstvertrag sind die Werteinheiten der gesicherten und der nicht gesicherten Verwendung getrennt festzulegen.
    Vorbehalt § 91i: nicht für Personen, die schon vor dem 1. Jänner 1996 I L angehörten und seither ununterbrochen bei einer
    Gebietskörperschaft stehen (dann nach diesem Satz nicht entschieden). @key p90c/abs2/satz1 @key p90c/abs2/z1 @key p90c/abs2/z2 @key p90c/abs2/s1 -/
def vertragGetrennt (gesichertAngegeben nichtGesichertAngegeben ausnahme91i : Bool) : Wertung :=
  if ausnahme91i then .offen else .ofBool (gesichertAngegeben && nichtGesichertAngegeben)

/-- § 90c Abs 3: Kann der Dienstgeber die Stunden der nicht gesicherten Verwendung ohne Zustimmung streichen? Bei Gesamtverwendung unter
    fünf Jahren (60 Monaten). Nicht bei der Ausnahme des § 91i; ab fünf Jahren schweigt der Absatz (offen). @key p90c/abs3 -/
def nichtGesicherteStundenStreichbar (gesamtMonate : Nat) (ausnahme91i : Bool) : Wertung :=
  if ausnahme91i then .offen else if gesamtMonate < 60 then .ja else .offen

/-- Befund: Vor Ablauf von fünf Jahren Gesamtverwendung (ohne § 91i) sind die Stunden streichbar. -/
theorem vbg_lalt_stunden_streichbar_bis_fuenf_jahre (m : Nat) (h : m < 60) : nichtGesicherteStundenStreichbar m false = .ja := by
  simp [nichtGesicherteStundenStreichbar, h]

example : schema true = .iil ∧ schema false = .il ∧ vertragGetrennt true true false = .ja ∧ vertragGetrennt true false false = .nein ∧
    vertragGetrennt false true false = .nein ∧ vertragGetrennt true true true = .offen ∧ nichtGesicherteStundenStreichbar 59 false = .ja ∧
    nichtGesicherteStundenStreichbar 60 false = .offen ∧ nichtGesicherteStundenStreichbar 12 true = .offen := by decide

/-- Die Entlohnungsgruppen der Vertragslehrer (§§ 90d Abs 1 und 90n Abs 1). -/
inductive LGruppe
  | lph | l1 | l2a2 | l2a1 | l2b1 | l3
  deriving DecidableEq, Repr

/-- § 90d Abs 1 (und § 90n Abs 1 für II L): Die Gruppen beider Schemata. @key p90d/abs1 -/
def gruppen : List LGruppe := [.lph, .l1, .l2a2, .l2a1, .l2b1, .l3]

/-- Die Verwendungsgruppen der Lehrerinnen und Lehrer im öffentlich-rechtlichen Dienst. -/
inductive Verwendungsgruppe
  | LPH | L1 | L2a2 | L2a1 | L2b1 | L3
  deriving DecidableEq, Repr

/-- § 90d Abs 2 Satz 2: Welche Entlohnungsgruppe welcher Verwendungsgruppe entspricht. -/
def entlohnungsgruppe : Verwendungsgruppe → LGruppe
  | .LPH => .lph
  | .L1 => .l1
  | .L2a2 => .l2a2
  | .L2a1 => .l2a1
  | .L2b1 => .l2b1
  | .L3 => .l3

example : gruppen.length = 6 ∧ entlohnungsgruppe .LPH = .lph ∧ entlohnungsgruppe .L1 = .l1 ∧ entlohnungsgruppe .L2a2 = .l2a2 ∧
    entlohnungsgruppe .L2a1 = .l2a1 ∧ entlohnungsgruppe .L2b1 = .l2b1 ∧ entlohnungsgruppe .L3 = .l3 := by decide

/-- § 90d Abs 3: In l 2b 1 abweichend von Abs 2 einzureihen, wenn es günstiger ist (`guenstiger`): Z 1 bei den dort genannten Verwendungen
    (Berufsschulen, Fachunterricht an Fach- und Lehranstalten, Werken und praktischer Unterricht an Werkschulheimen) ohne Lehrbefähigung,
    aber mit Zulassungsvoraussetzungen nach § 51 Hochschulgesetz 2005; Z 2 bei den dort genannten Verwendungen an Bildungsanstalten,
    Übungskindergärten und -horten mit der je Verwendung nötigen Befähigungsprüfung.
    @key p90d/abs3/satz1 @key p90d/abs3/z1 @key p90d/abs3/z2/satz1 @key p90d/abs3/z2/lita @key p90d/abs3/z2/litb @key p90d/abs3/z2/litc -/
def einreihungL2b1 (guenstiger verwendungZ1 ohneLehrbefaehigung zulassungP51 verwendungZ2 befaehigungspruefung : Bool) : Wertung :=
  if guenstiger && ((verwendungZ1 && ohneLehrbefaehigung && zulassungP51) || (verwendungZ2 && befaehigungspruefung)) then .ja else .offen

/-- § 90d Abs 4: In l 2a 1 abweichend von Abs 2, wenn günstiger: Sonderkindergärtnerin an Übungskindergärten in der qualifizierten Betreuung
    behinderter Kinder, mit (a) Befähigungsprüfung für Kindergärtnerinnen samt Reifeprüfung oder Reife- und Befähigungsprüfung und (b)
    Befähigungsprüfung für Sonderkindergärten. @key p90d/abs4/satz1 @key p90d/abs4/z1 @key p90d/abs4/z2/lita @key p90d/abs4/z2/litb @key p90d/abs4/z2/s1 -/
def einreihungL2a1 (guenstiger sonderkindergaertnerin kindergartenPruefungMitReife sonderPruefung : Bool) : Wertung :=
  if guenstiger && sonderkindergaertnerin && kindergartenPruefungMitReife && sonderPruefung then .ja else .offen

/-- § 90d Abs 4a: Allgemeinbildende Gegenstände an mittleren und höheren Schulen: l 2a 2 bei § 38 Abs 2 Z 1, l 1 bei § 38 Abs 2 Z 1 und 2.
    Sonst nach diesem Absatz nicht entschieden (`none`). @key p90d/abs4a/satz1 @key p90d/abs4a/z1 @key p90d/abs4a/z2 -/
def einreihungAllgemeinbildend (mittlereOderHoehereSchule p38Abs2Z1 p38Abs2Z2 : Bool) : Option LGruppe :=
  if !mittlereOderHoehereSchule || !p38Abs2Z1 then none else if p38Abs2Z2 then some .l1 else some .l2a2

/-- § 90d Abs 4b: l 1 auch mit Anlage 1 Z 23.1 Abs 1 BDG und einer Verwendung nach § 27a Z 1 oder 2 Unterrichtspraktikumsgesetz.
    @key p90d/abs4b -/
def einreihungL1UnterrichtsPraktikum (mittlereOderHoehereSchule z231Abs1 verwendung27a : Bool) : Wertung :=
  if mittlereOderHoehereSchule && z231Abs1 && verwendung27a then .ja else .offen

example : einreihungL2b1 true true true true false false = .ja ∧ einreihungL2b1 true true true false false false = .offen ∧
    einreihungL2b1 true true false true false false = .offen ∧ einreihungL2b1 true false true true true true = .ja ∧
    einreihungL2b1 true false false false true false = .offen ∧ einreihungL2b1 false true true true true true = .offen ∧
    einreihungL2a1 true true true true = .ja ∧ einreihungL2a1 false true true true = .offen ∧ einreihungL2a1 true false true true = .offen ∧
    einreihungL2a1 true true false true = .offen ∧ einreihungL2a1 true true true false = .offen ∧
    einreihungAllgemeinbildend true true false = some .l2a2 ∧ einreihungAllgemeinbildend true true true = some .l1 ∧
    einreihungAllgemeinbildend true false true = none ∧ einreihungAllgemeinbildend false true true = none ∧
    einreihungL1UnterrichtsPraktikum true true true = .ja ∧ einreihungL1UnterrichtsPraktikum true true false = .offen ∧
    einreihungL1UnterrichtsPraktikum false true true = .offen ∧ einreihungL1UnterrichtsPraktikum true false true = .offen := by decide

/-- Die Voraussetzungen, deren Fehlen nach § 90d Abs 5 nachgesehen werden kann. -/
inductive Nachsichtfall
  | berufspraxis202 | praxisZ231Abs2und3 | praxisZ231Abs5b | unterrichtspraktikum | praxisZ241Abs3 | sonstiges
  deriving DecidableEq, Repr

/-- § 90d Abs 5: Kann die fehlende Voraussetzung aus dienstlichen Gründen nachgesehen werden? Nur für die genannten, wenn kein gleich
    geeigneter Bewerber mit allen Erfordernissen vorhanden ist; „kann“ ist Ermessen. Für andere Voraussetzungen nach diesem Absatz nicht.
    @key p90d/abs5/satz1 @key p90d/abs5/z1 @key p90d/abs5/z2 @key p90d/abs5/z3 @key p90d/abs5/z4 @key p90d/abs5/z5 -/
def nachsicht (f : Nachsichtfall) (gleichGeeigneterMitAllemVorhanden : Bool) (dienstlicheGruende : Wertung) : Wertung :=
  if f = .sonstiges || gleichGeeigneterMitAllemVorhanden then .offen else if dienstlicheGruende = .nein then .nein else .offen

example : nachsicht .unterrichtspraktikum false .nein = .nein ∧ nachsicht .unterrichtspraktikum false .ja = .offen ∧
    nachsicht .sonstiges false .nein = .offen ∧ nachsicht .berufspraxis202 true .nein = .offen := by decide

end AustrianLawLean.VBG.LehramtAltEinreihung
