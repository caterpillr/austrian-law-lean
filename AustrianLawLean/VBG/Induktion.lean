import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen: Induktionsphase, Mentoring, Masterstudium, pädagogisch-praktische Studien, Ausbildungsphase (§§ 39 bis 40 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 39 (`NOR40249710`), § 39a (`NOR40246081`), § 39b (`NOR40265672`), § 39c (`NOR40267100`), § 40 (`NOR40249711`). Personenkreis:
Vertragslehrpersonen des Bundes; §§ 39a und 39c Abs 5 gelten nach § 37 Abs 10 auch für zustimmende Bundeslehrer und Vertragsbedienstete im
alten Lehramtsrecht. Nicht für Beamte im Übrigen und nicht für Landesvertragslehrpersonen.

Zitate:
* **§ 39 Abs 2 VBG:** „Die Induktionsphase beginnt mit dem Dienstantritt und endet spätestens nach zwölf Monaten. Bei Dienstantritt bis spätestens dem ersten Unterrichtstag nach den Herbstferien endet die Induktionsphase mit dem Ende des betreffenden Schuljahres.“
* **§ 39a Abs 2 VBG (Auszug):** „dürfen gleichzeitig bis zu drei Vertragslehrpersonen in der Induktionsphase zugewiesen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, erste zehn Treffer): `"VBG §39"` (5), `"VBG §39a"`, `"VBG §39b"`,
`"VBG §39c"` (je 0), `"VBG §40"` (4). VwGH und VfGH nicht abgefragt.
* **OGH RS0081609, RS0081579, RS0120571, RS0081733, RS0081720:** ergangen zur früheren Fassung (Vertragslehrer, Vertretung und
  Befristung); betreffen die heutige Induktionsphase nicht.
* **OGH RS0081560, RS0052627, RS0031453, RS0127643:** zu § 40 in früherer Fassung (Entlohnungsschema I L) oder zu Sonderverträgen; die
  heutige Ausbildungsphase nicht betroffen.

## Befunde

* Wer bis zum ersten Unterrichtstag nach den Herbstferien antritt, hat die Induktionsphase nur bis zum Ende des Schuljahres (`vbg_lp_induktion_ende_schuljahr`).

## Annahmen

* ‚Spätestens nach zwölf Monaten‘ wird als der Vortag des Jahrestags des Dienstantritts gerechnet; eine Hemmung (Beschäftigungsverbot nach dem MSchG) wird als Tage darauf angerechnet.
* Fristen in Monaten vor einem Ereignis: die Handlung ist rechtzeitig, wenn das Datum plus die Monate nicht nach dem Ereignis liegt.

## Nicht modelliert

* Aufgaben der Mentorin, der Schulleitung und der Vertragslehrperson ohne Zahl (§§ 39 Abs 1, 10, 39a Abs 3 und 5, 39c Abs 5) sind je Stelle unten begründet.
* Die Kündigung nach § 48 Abs 1 Z 1 bei sechssemestrigem Bachelor (§ 39b Abs 5 Satz 2) betrifft § 48 (Paket 6); hier nur die Fristlänge.

## Mutation

`tools/mutiere.py` (2. Jänner 2027). Nach dem Nachbessern der Beispiele keine Überlebenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 40 VBG (Induktionsphase, Mentoring, Studium, Ausbildungsphase) | `vbg_lp_induktion_ende_schuljahr`, `vbg_lp_mentor_hoechstens_drei`

namespace AustrianLawLean.VBG.Induktion

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Induktionsphase (§ 39)

@nicht-modelliert p39/abs1/satz1: Zweckbestimmung ohne Rechtsfolge
@nicht-modelliert p39/abs1/satz2: Begleitpflicht ohne Zahl; die Einteilung steht in Abs 7
@nicht-modelliert p39/abs3/satz3: Gelegenheit zur Stellungnahme, Verfahrensrecht ohne eigene Folge
@nicht-modelliert p39/abs4/satz2: Informationspflicht ohne Frist in Tagen (‚unverzüglich‘)
@nicht-modelliert p39/abs4/satz3: Teilnahmepflicht an Veranstaltungen nach vorzeitigem Ende, ohne Zahl
@nicht-modelliert p39/abs6: reine Bestätigungspflicht der Personalstelle
@nicht-modelliert p39/abs10/satz1: Zusammenarbeitspflicht ohne Zahl
@nicht-modelliert p39/abs10/satz2: Beobachtung ‚nach Möglichkeit‘, ohne Zahl
@nicht-modelliert p39/abs10/satz3: Teilnahmepflicht ohne Zahl
@nicht-modelliert p39/abs10/satz4: Anrechnung einer Wochenstunde, gerechnet in LehrpersonenPflichten.weitereAufgabenstunden
-/

/-- § 39 Abs 2 und 5: Spätestes Ende der Induktionsphase. Bei Dienstantritt bis zum ersten Unterrichtstag nach den Herbstferien das Ende
    des Schuljahres, sonst der Vortag des Jahrestags; Hemmungstage (Beschäftigungsverbot nach dem MSchG) werden angehängt.
    @key p39/abs2/satz1 @key p39/abs2/satz2 @key p39/abs5/satz1 -/
def spaetestesEnde (antritt schuljahresende : Datum) (antrittBisHerbstferienEnde : Bool) (hemmungTage : Nat) : Datum :=
  (if antrittBisHerbstferienEnde then schuljahresende else (antritt.plusMonate 12).vortag).plusTage hemmungTage

/-- Befund: Bei Antritt bis zum ersten Unterrichtstag nach den Herbstferien endet die Induktionsphase mit dem Schuljahr, also früher als
    nach zwölf Monaten. -/
theorem vbg_lp_induktion_ende_schuljahr :
    spaetestesEnde ⟨2027, 9, 6⟩ ⟨2028, 8, 31⟩ true 0 = ⟨2028, 8, 31⟩ ∧
    spaetestesEnde ⟨2027, 11, 8⟩ ⟨2028, 8, 31⟩ false 0 = ⟨2028, 11, 7⟩ ∧
    spaetestesEnde ⟨2027, 11, 8⟩ ⟨2028, 8, 31⟩ false 10 = ⟨2028, 11, 17⟩ := by decide +kernel

/-- § 39 Abs 5 Satz 2: Wurde wegen eines Beschäftigungsverbots die vorgesehene Dauer nicht erreicht oder endete das Dienstverhältnis
    vorher, ist die Induktionsphase beim selben Dienstgeber bis zu den vollen zwölf Monaten fortzusetzen (verbleibende Monate).
    @key p39/abs5/satz2 -/
def restMonate (absolviertMonate : Nat) (wegenVerbotOderEndeNichtErreicht selberDienstgeber : Bool) : Option Nat :=
  if wegenVerbotOderEndeNichtErreicht && selberDienstgeber then some (12 - absolviertMonate) else none

example : restMonate 7 true true = some 5 ∧ restMonate 12 true true = some 0 ∧ restMonate 7 true false = none ∧ restMonate 7 false true = none := by
  decide

/-- § 39 Abs 3 Satz 1 und 2: Bericht der Schulleitung über den Verwendungserfolg: spätestens zwei Monate vor Ablauf; endet das
    Dienstverhältnis vorher, spätestens zum Ende des Dienstverhältnisses.
    @key p39/abs3/satz1 @key p39/abs3/satz2 -/
def berichtRechtzeitig (bericht ablauf : Datum) (dienstverhaeltnisEnde : Option Datum) : Bool :=
  match dienstverhaeltnisEnde with
  | some ende => if ende.lt ablauf then bericht.le ende else (bericht.plusMonate 2).le ablauf
  | none => (bericht.plusMonate 2).le ablauf

example : berichtRechtzeitig ⟨2028, 6, 30⟩ ⟨2028, 8, 31⟩ none = true ∧ berichtRechtzeitig ⟨2028, 7, 1⟩ ⟨2028, 8, 31⟩ none = false ∧
    berichtRechtzeitig ⟨2028, 2, 15⟩ ⟨2028, 8, 31⟩ (some ⟨2028, 2, 15⟩) = true ∧
    berichtRechtzeitig ⟨2028, 2, 16⟩ ⟨2028, 8, 31⟩ (some ⟨2028, 2, 15⟩) = false ∧ berichtRechtzeitig ⟨2028, 7, 15⟩ ⟨2028, 9, 15⟩ none = true ∧
    berichtRechtzeitig ⟨2028, 7, 16⟩ ⟨2028, 9, 15⟩ none = false ∧ berichtRechtzeitig ⟨2028, 7, 15⟩ ⟨2028, 9, 15⟩ (some ⟨2028, 9, 15⟩) = true ∧
    berichtRechtzeitig ⟨2028, 7, 16⟩ ⟨2028, 9, 15⟩ (some ⟨2028, 10, 31⟩) = false := by decide

/-- § 39 Abs 4 Satz 1: Vorzeitige Beendigung: Bericht über den erbrachten Verwendungserfolg nach mindestens sechsmonatiger
    unterrichtlicher Verwendung; dann ‚hat‘ die Personalstelle zu beenden.
    @key p39/abs4/satz1 -/
def vorzeitigZuBeenden (unterrichtMonate : Nat) (berichtUeberErfolg : Bool) : Bool := decide (6 ≤ unterrichtMonate) && berichtUeberErfolg

example : vorzeitigZuBeenden 6 true = true ∧ vorzeitigZuBeenden 5 true = false ∧ vorzeitigZuBeenden 12 false = false := by decide

/-- § 39 Abs 11: Während der Induktionsphase gebotene und ausgeschlossene Einsätze. -/
inductive Einsatz where
  /-- Unterricht im Rahmen der Lehrbefähigung. -/
  | unterrichtMitLehrbefaehigung
  /-- Unterricht ohne Lehrbefähigung. -/
  | unterrichtOhneLehrbefaehigung
  /-- Klassenvorständin oder Klassenvorstand. -/
  | klassenvorstand
  /-- Dauernde Mehrdienstleistungen. -/
  | dauerndeMehrdienstleistung
  /-- Klassenlehrerin oder Klassenlehrer an einer Volksschule. -/
  | klassenlehrerVolksschule
  deriving DecidableEq, Repr

/-- § 39 Abs 11: Zulässigkeit in der Induktionsphase. Die Bindung an die Lehrbefähigung gilt nach dem Wortlaut nur für Personen mit
    Lehramtsausbildung; für andere sagt der Satz dazu nichts.
    @key p39/abs11/satz1 @key p39/abs11/satz2 @key p39/abs11/satz3 -/
def einsatzZulaessig (lehramtsausbildung : Bool) : Einsatz → Wertung
  | .unterrichtMitLehrbefaehigung => .ja
  | .unterrichtOhneLehrbefaehigung => if lehramtsausbildung then .nein else .offen
  | .klassenvorstand => .nein
  | .dauerndeMehrdienstleistung => .nein
  | .klassenlehrerVolksschule => .ja

example : einsatzZulaessig true .unterrichtOhneLehrbefaehigung = .nein ∧ einsatzZulaessig false .unterrichtOhneLehrbefaehigung = .offen ∧
    einsatzZulaessig true .klassenvorstand = .nein ∧ einsatzZulaessig false .dauerndeMehrdienstleistung = .nein ∧
    einsatzZulaessig true .klassenlehrerVolksschule = .ja ∧ einsatzZulaessig true .unterrichtMitLehrbefaehigung = .ja := by decide

/-- § 39 Abs 12: Die Induktionsphase entfällt: erfolgreich als Landesvertragslehrperson abgeschlossen; Zuordnung nach § 38 Abs 7 mit Anlage 1
    Z 23.1 Abs 1 und 7 BDG; oder mindestens ein Jahr Lehrpraxis mit Vollbeschäftigung oder mindestens 25 vH an einschlägigen Schulen.
    @key p39/abs12 -/
def induktionEntfaellt (alsLandesvertragslehrpersonAbgeschlossen zuordnungAltlehramtZ231 : Bool) (lehrpraxisMonate lehrpraxisProzent : Nat) : Bool :=
  alsLandesvertragslehrpersonAbgeschlossen || zuordnungAltlehramtZ231 || (decide (12 ≤ lehrpraxisMonate) && decide (25 ≤ lehrpraxisProzent))

example : induktionEntfaellt true false 0 0 = true ∧ induktionEntfaellt false true 0 0 = true ∧ induktionEntfaellt false false 12 25 = true ∧
    induktionEntfaellt false false 11 100 = false ∧ induktionEntfaellt false false 12 24 = false := by decide

/-! ## Mentorinnen und Mentoren (§§ 39 Abs 7 bis 9, 39a)

@nicht-modelliert p39/abs7/satz2: Erstreckung im Schulcluster nach Maßgabe der Einteilung, ohne Zahl
@nicht-modelliert p39/abs8/satz1: Möglichkeit schulübergreifender Einteilung im Einvernehmen, Ermessen ohne Zahl
@nicht-modelliert p39a/abs2/satz1: Begleitpflicht bei Einteilung, ohne Zahl
@nicht-modelliert p39a/abs3/satz1: Aufgaben der Mentorin ohne Zahl
@nicht-modelliert p39a/abs3/satz2: Hospitation ‚im erforderlichen Ausmaß‘
@nicht-modelliert p39a/abs3/satz3: Einführung in den Standort ohne Zahl
@nicht-modelliert p39a/abs4/satz1: Koordinations- und Informationspflicht der Schulleitung ohne Zahl
@nicht-modelliert p39a/abs4/satz3: Organisation bei mehreren Schulen ohne Zahl
@nicht-modelliert p39a/abs5/satz1: Hospitationspflicht ‚im erforderlichen Ausmaß‘
@nicht-modelliert p39a/abs5/satz2: Beratungspflicht ‚soweit erforderlich‘
-/

/-- § 39 Abs 7 Satz 1: Dauer der Einteilung einer Mentorin: für die Dauer des Schuljahres, längstens bis zum Ende der Induktionsphase.
    @key p39/abs7/satz1 -/
def mentorEinteilungBis (schuljahresende induktionsende : Datum) : Datum := if induktionsende.lt schuljahresende then induktionsende else schuljahresende

example : mentorEinteilungBis ⟨2028, 8, 31⟩ ⟨2028, 3, 1⟩ = ⟨2028, 3, 1⟩ ∧ mentorEinteilungBis ⟨2028, 8, 31⟩ ⟨2028, 11, 7⟩ = ⟨2028, 8, 31⟩ := by decide

/-- § 39 Abs 8 Satz 2: Braucht eine Einteilung für mehrere nicht in einem Cluster zusammengefasste Schulen die Zustimmung der Mentorin? Nur, wenn
    sie über den Dienstort hinausreicht. (Die Einteilung selbst trifft die zuständige Schulleitung.)
    @key p39/abs8/satz2 -/
def zustimmungDerMentorinNoetig (mehrereSchulenOhneCluster ueberDienstortHinaus : Bool) : Option Bool :=
  if mehrereSchulenOhneCluster then some ueberDienstortHinaus else none

example : zustimmungDerMentorinNoetig true true = some true ∧ zustimmungDerMentorinNoetig true false = some false ∧
    zustimmungDerMentorinNoetig false true = none := by decide

/-- § 39 Abs 9: Ersatz-Mentorin: nur wenn die Mentorin mehr als einen Monat vom Dienst abwesend ist (‚kann‘); volle Monate und Resttage.
    @key p39/abs9 -/
def ersatzMentorinMoeglich (abwesendMonate resttage : Nat) : Bool := decide (1 < abwesendMonate) || (decide (abwesendMonate = 1) && decide (0 < resttage))

example : ersatzMentorinMoeglich 1 0 = false ∧ ersatzMentorinMoeglich 1 1 = true ∧ ersatzMentorinMoeglich 2 0 = true ∧ ersatzMentorinMoeglich 0 20 = false := by
  decide

/-- § 39a Abs 1 und 6: Voraussetzung der Einteilung zur Mentorin: fünf Jahre Berufserfahrung an einer einschlägigen Schule und der
    Hochschullehrgang (mindestens 30 ECTS); bis zum Schuljahr 2029/2030 dürfen auch besonders Geeignete eingesetzt werden (Ermessen).
    @key p39a/abs1 @key p39a/abs6 -/
def mentorinEinteilbar (berufserfahrungJahre lehrgangEcts schuljahr : Nat) (besondersGeeignet : Wertung) : Wertung :=
  if decide (5 ≤ berufserfahrungJahre) && decide (30 ≤ lehrgangEcts) then .ja
  else if schuljahr ≤ 2029 then besondersGeeignet
  else .nein

example : mentorinEinteilbar 5 30 2027 .nein = .ja ∧ mentorinEinteilbar 4 30 2027 .nein = .nein ∧ mentorinEinteilbar 5 29 2031 .ja = .nein ∧
    mentorinEinteilbar 4 30 2029 .ja = .ja ∧ mentorinEinteilbar 4 30 2030 .ja = .nein ∧ mentorinEinteilbar 0 0 2027 .offen = .offen := by decide

/-- § 39a Abs 2 Satz 2: Gleichzeitig höchstens drei Personen in der Induktionsphase je Mentorin.
    @key p39a/abs2/satz2 -/
def zuweisungZulaessig (bereitsBetreut : Nat) : Bool := decide (bereitsBetreut < 3)

/-- Befund: Eine vierte Person in der Induktionsphase darf nicht zugewiesen werden. -/
theorem vbg_lp_mentor_hoechstens_drei : zuweisungZulaessig 2 = true ∧ zuweisungZulaessig 3 = false := by decide

/-- § 39a Abs 4 Satz 2: Drei- bis viermal je Semester gemeinsame Vernetzungs- und Beratungsveranstaltungen.
    @key p39a/abs4/satz2 -/
def veranstaltungenJeSemesterGenuegen (anzahl : Nat) : Bool := decide (3 ≤ anzahl) && decide (anzahl ≤ 4)

example : veranstaltungenJeSemesterGenuegen 3 = true ∧ veranstaltungenJeSemesterGenuegen 4 = true ∧ veranstaltungenJeSemesterGenuegen 2 = false ∧
    veranstaltungenJeSemesterGenuegen 5 = false := by decide

/-! ## Erleichterungen während des Lehramts-Masterstudiums (§ 39b)

@nicht-modelliert p39b/abs1/satz1: Rücksichtnahme ‚angemessen‘, ohne Zahl
@nicht-modelliert p39b/abs2: Rücksicht auf den Besuch von Lehrveranstaltungen, ohne Zahl
@nicht-modelliert p39b/abs3/satz1: Ausschluss der Anrechnung auf die Obergrenze des § 20 Abs 1 Z 2; dort wird keine Summe dieser Zeiten geführt
@nicht-modelliert p39b/abs4/satz1: ‚kann‘ den Nachweis verlangen, Ermessen
-/

/-- § 39b Abs 1 und 3: Darf eine Person im Masterstudium im angegebenen Umfang verwendet werden (Wochenstunden; halbe
    Unterrichtsverpflichtung = zwölf)? Bis zwölf immer; bis vierzehn, wenn es im Fachlehrpersonensystem nötig ist; mehr nur auf ein
    je Schuljahr gestellten Antrag.
    @key p39b/abs1/satz2 @key p39b/abs1/z1 @key p39b/abs1/s1/satz3 @key p39b/abs3/satz2 -/
def verwendungsUmfangZulaessig (wochenstunden : Nat) (fachsystemNoetig antragDiesesSchuljahr : Bool) : Bool :=
  decide (wochenstunden ≤ 12) || (fachsystemNoetig && decide (wochenstunden ≤ 14)) || antragDiesesSchuljahr

example : verwendungsUmfangZulaessig 12 false false = true ∧ verwendungsUmfangZulaessig 13 false false = false ∧
    verwendungsUmfangZulaessig 14 true false = true ∧ verwendungsUmfangZulaessig 15 true false = false ∧
    verwendungsUmfangZulaessig 20 false true = true := by decide

/-- § 39b Abs 1 Z 2 und 3, Schlussteil und Abs 3 Satz 3: Einsatz während des Masterstudiums. Klassenlehrerin ist zulässig; Klassenvorstand
    nur mit Einvernehmen, wenn niemand sonst in Betracht kommt; dauernde Mehrdienstleistungen und Unterricht ohne Lehrbefähigung unterbleiben.
    @key p39b/abs1/z2 @key p39b/abs1/z3 @key p39b/abs1/s1/satz1 @key p39b/abs1/s1/satz2 @key p39b/abs3/satz3 -/
def einsatzImMasterstudium (einvernehmen keineAndere : Bool) : Einsatz → Bool
  | .unterrichtMitLehrbefaehigung => true
  | .unterrichtOhneLehrbefaehigung => false
  | .klassenvorstand => einvernehmen && keineAndere
  | .dauerndeMehrdienstleistung => false
  | .klassenlehrerVolksschule => true

example : einsatzImMasterstudium true true .klassenvorstand = true ∧ einsatzImMasterstudium true false .klassenvorstand = false ∧
    einsatzImMasterstudium false true .klassenvorstand = false ∧ einsatzImMasterstudium true true .dauerndeMehrdienstleistung = false ∧
    einsatzImMasterstudium true true .unterrichtOhneLehrbefaehigung = false ∧ einsatzImMasterstudium false false .unterrichtMitLehrbefaehigung = true ∧
    einsatzImMasterstudium false false .klassenlehrerVolksschule = true := by decide

/-- § 39b Abs 4 Satz 2 und 3: Hat die Personalstelle den Studienerfolg verlangt und fehlt er für mindestens zwei Studienjahre auch bis zum Ende
    des zweiten Unterrichtsjahres, besteht kein Anspruch auf weitere Erleichterungen; aus besonders berücksichtigungswürdigen Gründen kann die
    Personalstelle um bis zu zwei Schuljahre verlängern. Fehlt er nur für ein Studienjahr, ist das
    Ergebnis `offen`: „für mindestens zwei Studienjahre nicht … nachgewiesen“ kann heißen, dass zwei Jahre fehlen oder dass nicht zwei belegt sind.
    @key p39b/abs4/satz2 @key p39b/abs4/satz3 -/
def erleichterungAnspruch (nachweisVerlangt fristAbgelaufen : Bool) (fehlendeStudienjahre verlaengerungSchuljahre : Nat) (verlaengert : Bool) : Wertung :=
  if !(nachweisVerlangt && fristAbgelaufen) || fehlendeStudienjahre = 0 || (verlaengert && decide (verlaengerungSchuljahre ≤ 2)) then .ja
  else if fehlendeStudienjahre = 1 then .offen else .nein

example : erleichterungAnspruch true false 2 0 false = .ja ∧ erleichterungAnspruch true true 2 0 false = .nein ∧
    erleichterungAnspruch true true 1 0 false = .offen ∧ erleichterungAnspruch true true 0 0 false = .ja ∧ erleichterungAnspruch false true 5 0 false = .ja ∧
    erleichterungAnspruch true true 2 2 true = .ja ∧ erleichterungAnspruch true true 2 3 true = .nein ∧ erleichterungAnspruch true true 2 2 false = .nein := by decide

/-- § 39b Abs 5: Absolventinnen des sechssemestrigen Bachelors erfüllen die Voraussetzungen, wenn sie sich zum Master binnen fünf Jahren
    verpflichten.
    @key p39b/abs5/satz1 -/
def zuordnungSechssemestrig (sechssemestrigerBachelor verpflichtungMasterFuenfJahre : Bool) : Bool :=
  sechssemestrigerBachelor && verpflichtungMasterFuenfJahre

example : zuordnungSechssemestrig true true = true ∧ zuordnungSechssemestrig true false = false ∧ zuordnungSechssemestrig false true = false := by decide

/-- § 39b Abs 5 Satz 2: Für die Kündigung nach § 48 Abs 1 Z 1 tritt bei diesem Personenkreis an die Stelle von acht Jahren die Frist von
    fünf Jahren.
    @key p39b/abs5/satz2 -/
def masterFristJahre (sechssemestrigerBachelor : Bool) : Nat := if sechssemestrigerBachelor then 5 else 8

example : masterFristJahre true = 5 ∧ masterFristJahre false = 8 := by decide

/-! ## Pädagogisch-praktische Studien (§ 39c)

@nicht-modelliert p39c/abs1/satz2: Zuweisungspflicht der Mentorin, ohne Zahl
@nicht-modelliert p39c/abs1/satz3: Bekanntgabe der betreuenden Hochschullehrperson ohne eigene Folge
@nicht-modelliert p39c/abs2: Pflichten nach § 39 Abs 10, dort begründet
@nicht-modelliert p39c/abs4: ‚kann‘ Blockung festlegen, Ermessen
@nicht-modelliert p39c/abs5/satz1: Aufgaben nach § 39a Abs 2 und 3
@nicht-modelliert p39c/abs5/satz2: Leistungsbeschreibung, Pflicht ohne Zahl
@nicht-modelliert p39c/abs5/satz3: Inhalt der Leistungsbeschreibung
@nicht-modelliert p39c/abs5/z1: Inhalt der Leistungsbeschreibung
@nicht-modelliert p39c/abs5/z2: Inhalt der Leistungsbeschreibung
@nicht-modelliert p39c/abs5/z3: Inhalt der Leistungsbeschreibung
@nicht-modelliert p39c/abs5/z4: Inhalt der Leistungsbeschreibung
@nicht-modelliert p39c/abs5/s1/satz1: Dokumentationspflicht
@nicht-modelliert p39c/abs5/s1/satz2: ‚soll‘ sich abstimmen, ohne Zahl
-/

/-- § 39c Abs 1 Satz 1: Die Mitteilung der pädagogisch-praktischen Studien (mit ECTS-Anrechnungspunkten) muss mindestens drei Monate vor
    deren Beginn bei der Schulleitung sein.
    @key p39c/abs1/satz1 -/
def mitteilungRechtzeitig (mitteilung beginn : Datum) : Bool := (mitteilung.plusMonate 3).le beginn

example : mitteilungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ = true ∧ mitteilungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 9, 1⟩ = false := by decide

/-- § 39c Abs 3: Zugleich in der Induktionsphase: gemeinsame Absolvierung, und die Tätigkeiten der Induktionsphase werden auf die
    pädagogisch-praktischen Studien angerechnet.
    @key p39c/abs3/satz1 @key p39c/abs3/satz2 -/
def induktionAufStudienAnrechnen (inInduktionsphase inPaedPraktischenStudien : Bool) : Bool := inInduktionsphase && inPaedPraktischenStudien

example : induktionAufStudienAnrechnen true true = true ∧ induktionAufStudienAnrechnen false true = false ∧ induktionAufStudienAnrechnen true false = false := by
  decide

/-! ## Ausbildungsphase (§ 40) -/

/-- Wege, auf denen die Zuordnung zu pd mit noch offener Ausbildung erfolgt. -/
inductive Weg where
  /-- § 38 Abs 2b Z 1 lit a: Berufsbildung, Bachelor fehlt. -/
  | berufsbildungBachelor
  /-- § 38 Abs 2b Z 1 lit b: Berufsbildung, Master. -/
  | berufsbildungMaster
  /-- § 38 Abs 3. -/
  | quereinstieg
  /-- § 38 Abs 3a. -/
  | mangel
  /-- § 38 Abs 7 ohne Lehramtsstudium. -/
  | altrechtOhneLehramt
  /-- § 38 Abs 11. -/
  | ohneVolleVoraussetzungen
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 4: Welche Ausbildung ist in der Ausbildungsphase berufsbegleitend zu absolvieren? -/
inductive Ausbildung where
  | bachelorLehramt
  | masterLehramt
  /-- Ergänzende pädagogisch-didaktische Ausbildung. -/
  | paedagogischDidaktisch
  /-- Bachelor und anschließend Master (Abs 4). -/
  | bachelorDannMaster
  deriving DecidableEq, Repr

/-- § 40 Abs 2 Z 1 bis 6 und Abs 4.
    @key p40/abs2/satz1 @key p40/abs2/z1 @key p40/abs2/z2 @key p40/abs2/z3 @key p40/abs2/z4 @key p40/abs2/z5 @key p40/abs2/z6
    @key p40/abs2/s1 @key p40/abs4 -/
def ausbildung : Weg → Ausbildung
  | .berufsbildungBachelor => .bachelorLehramt
  | .berufsbildungMaster => .masterLehramt
  | .quereinstieg => .paedagogischDidaktisch
  | .mangel => .paedagogischDidaktisch
  | .altrechtOhneLehramt => .paedagogischDidaktisch
  | .ohneVolleVoraussetzungen => .bachelorDannMaster

example : ausbildung .berufsbildungBachelor = .bachelorLehramt ∧ ausbildung .berufsbildungMaster = .masterLehramt ∧
    ausbildung .quereinstieg = .paedagogischDidaktisch ∧ ausbildung .mangel = .paedagogischDidaktisch ∧
    ausbildung .altrechtOhneLehramt = .paedagogischDidaktisch ∧ ausbildung .ohneVolleVoraussetzungen = .bachelorDannMaster := by decide

/-- § 40 Abs 1: Wer beginnt das Dienstverhältnis mit der Ausbildungsphase? Nach dem Wortlaut die nach § 38 Abs 2b Z 1 und Abs 3, Abs 3a
    (auch mit Abs 4) oder Abs 11 Zugeordneten; Abs 7 nennt Abs 1 nicht (Abs 2 Z 5 schon): dann offen.
    @key p40/abs1 -/
def beginntMitAusbildungsphase : Weg → Wertung
  | .altrechtOhneLehramt => .offen
  | _ => .ja

example : beginntMitAusbildungsphase .altrechtOhneLehramt = .offen ∧ beginntMitAusbildungsphase .mangel = .ja := by decide

/-- § 40 Abs 3: Die Ausbildungsphase endet bei Nachweis des Abschlusses rückwirkend mit Ablauf des Monats der letzten Beurteilung.
    @key p40/abs3 -/
def ausbildungsphaseEnde (letzteBeurteilung : Datum) (abschlussNachgewiesen : Bool) : Option Datum :=
  if abschlussNachgewiesen then some (VBG.Beendigung.monatsletzterTag letzteBeurteilung) else none

example : ausbildungsphaseEnde ⟨2028, 2, 3⟩ true = some ⟨2028, 2, 29⟩ ∧ ausbildungsphaseEnde ⟨2028, 2, 3⟩ false = none := by decide

/-- § 40 Abs 5: Für das berufsbegleitende Bachelorstudium Berufsbildung (außer ‚Facheinschlägige Studien ergänzende Studien‘) an BMHS kann
    eine Freistellung von bis zu 22 Wochen oder höchstens 110 Tagen unter Entgeltfortzahlung gewährt werden, soweit für die Präsenz nötig.
    @key p40/abs5 -/
def freistellungFuerStudiumZulaessig (anBmhs bachelorBerufsbildung facheinschlaegigErgaenzend noetigFuerPraesenz : Bool) (tageGesamt : Nat) : Bool :=
  anBmhs && bachelorBerufsbildung && !facheinschlaegigErgaenzend && noetigFuerPraesenz && decide (tageGesamt ≤ 110)

example : freistellungFuerStudiumZulaessig true true false true 110 = true ∧ freistellungFuerStudiumZulaessig true true false true 111 = false ∧
    freistellungFuerStudiumZulaessig true true true true 10 = false ∧ freistellungFuerStudiumZulaessig false true false true 10 = false ∧
    freistellungFuerStudiumZulaessig true false false true 10 = false ∧ freistellungFuerStudiumZulaessig true true false false 10 = false := by decide

/-- § 40 Abs 6: Die Freistellungszeit zählt bei Rechten, die von der Dienstzeit abhängen (Tage).
    @key p40/abs6 -/
def dienstzeitMitFreistellung (dienstTage freistellungTage : Nat) : Nat := dienstTage + freistellungTage

example : dienstzeitMitFreistellung 300 100 = 400 := by decide

end AustrianLawLean.VBG.Induktion
