import AustrianLawLean.LAG.SceBetriebsrat
import AustrianLawLean.LAG.Wirtschaftsmitwirkung
import AustrianLawLean.ArbVG.MitbestimmungsRechte247
import AustrianLawLean.ArbVG.SeStrafbestimmungen252

/-!
# Landarbeitsgesetz 2021: Mitbestimmung in der Europäischen Genossenschaft, Rechtsstellung, Verhältnis zu anderen Bestimmungen (§§ 406 bis 414 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 406 (`NOR40233025`), § 407 (`NOR40233026`), § 408 (`NOR40233027`), § 409 (`NOR40233028`), § 410 (`NOR40233029`), § 411 (`NOR40233030`), § 412 (`NOR40233031`), § 413 (`NOR40233032`), § 414 (`NOR40233033`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 413 Abs 3 Satz 1:** „Die Organe der Arbeitnehmerschaft in den beteiligten juristischen Personen im Inland, deren Rechtspersönlichkeit mit der Eintragung der Europäischen Genossenschaft erlischt, bestehen auch nach deren Eintragung fort.“
* **§ 410 Abs 1:** „gilt § 359 Abs. 5 dritter und vierter Satz.“

## Rechtsprechung

Wie bei den §§ 370 bis 381: keine Treffer in der RIS-Justiz, abgerufen am 2027-01-01. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

§§ 406 bis 412 folgen den §§ 244 bis 248, 250, 251 ArbVG mit § 257 Abs 4; §§ 413, 414 den §§ 252 und 257 Abs 5 bis 7. Abweichend:

* § 409 hat keine Regel zur Geschlechterquote (§ 247 Abs 1a ArbVG mit § 110 Abs 2a bis 2e).
* § 410 Abs 3 nimmt von den Verwaltungsratsausschüssen zu den Direktoren nur Bestellung und Abberufung aus, nicht auch die Einräumung von Aktienoptionen (§ 248 Abs 2 ArbVG).
* Abschnitt 24 hat keine Ausnahme für Tendenzbetriebe wie § 249 ArbVG.
* Die doppelte Mehrheit folgt § 359 Abs 5 LAG (`LAG.Wirtschaftsmitwirkung.lag_vorstandsBeschlussWirksam`).

## Annahmen

* § 413 Abs 3 und § 414 Abs 2 sagen wortgleich, dass die Organe fortbestehen; die Strafbestimmung nennt nur § 414 Abs 2 (`LAG.Behoerden`).

## Nicht modelliert

* `@nicht-modelliert 20011524/p406/abs4: Unterrichtung über die Beschlüsse, ohne eigene Rechtsfolge`
* `@nicht-modelliert 20011524/p407/abs2: bei Umwandlung gelten die bisherigen Bestimmungen weiter; ihr Inhalt ist nicht gerechnet`
* `@nicht-modelliert 20011524/p409/abs1: die Entsendung folgt dem Beschluss nach § 408`
* `@nicht-modelliert 20011524/p413/abs2: Abschnitt 23 bleibt im Übrigen unberührt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 406 bis 414 LAG (Mitbestimmung in der Europäischen Genossenschaft, Rechtsstellung, Verhältnis zu anderen Bestimmungen) | `lag_sceMb_anwendung`, `lag_sceMb_verteilung`, `lag_sceMb_organBeschluss`

namespace AustrianLawLean.LAG.SceMitbestimmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254 (Sce arbvgMbSceMitbestimmung257 arbvgMbSceNiveau257 arbvgMbSceEignungGilt)
open AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244 (Weg Anwendung Wahl Staat Pruefung Zusatzsitz arbvgMbForm244 arbvgMbHoechsterAnteil245 arbvgMbSitze245
  arbvgMbVerteilung246 arbvgMbNeuverteilung246 arbvgMbZusatzsitz246 arbvgMbAenderung246)
open AustrianLawLean.ArbVG.MitbestimmungsRechte247 (Organ Entsender Beschlussart Person arbvgMbEntsender247 arbvgMbBekanntgabe247 arbvgMbVerschwiegen250
  arbvgMbSchweigtGegenueberOertlichen250 arbvgMbSchutz251 arbvgMbFreistellungRest251 arbvgMbDoppelt)
open AustrianLawLean.LAG.Wirtschaftsmitwirkung (lag_vorstandsBeschlussWirksam lag_ausschussSitze)
open AustrianLawLean.LAG.SceGeltung (lag_sceAb)

/-! ## Anwendbarkeit und Zahl der Sitze (§§ 406, 407) -/

/-- § 406 Abs 1 und 2: Kommt die Mitbestimmung kraft Gesetzes zur Anwendung? Bei Umwandlung nur, wenn vorher Vorschriften bestanden; bei Verschmelzung ab 25 %, sonst ab 50 %, darunter mit Beschluss.
    @key 20011524/p406/abs1/satz1, 20011524/p406/abs1/z1, 20011524/p406/abs1/z2
    @key 20011524/p406/abs2/satz1, 20011524/p406/abs2/z1, 20011524/p406/abs2/z2/satz1, 20011524/p406/abs2/z2/lita, 20011524/p406/abs2/z2/litb
    @key 20011524/p406/abs2/z3/satz1, 20011524/p406/abs2/z3/lita, 20011524/p406/abs2/z3/litb -/
def lag_sceMb_anwendung (s : Sce) (weg : Weg) (besteht : Bool) (erfasst gesamt : Nat) (beschluss : Bool) : Anwendung :=
  arbvgMbSceMitbestimmung257 s weg besteht erfasst gesamt beschluss

/-- § 406 Abs 3 und 5: Welche Form? Ohne Beschluss die, die die meisten Beschäftigten erfasst.
    @key 20011524/p406/abs3, 20011524/p406/abs5 -/
def lag_sceMb_form (formen : List (String × Nat)) (beschluss : Option String) : Wahl := arbvgMbForm244 formen beschluss

/-- § 407 Abs 1: Höchster Anteil an Arbeitnehmervertretern vor der Eintragung (Zähler, Nenner).
    @key 20011524/p407/abs1/satz1, 20011524/p407/abs1/satz2 -/
def lag_sceMb_hoechsterAnteil (organe : List (Nat × Nat)) : Option (Nat × Nat) := arbvgMbHoechsterAnteil245 organe

/-- § 407 Abs 1 Satz 2: Zahl der Sitze aus dem Anteil; `none`, wenn sie nicht ganzzahlig ist (dazu sagt das Gesetz nichts). -/
def lag_sceMb_sitzzahl (anteil : Nat × Nat) (organ : Nat) : Option Nat := arbvgMbSitze245 anteil organ

/-! ## Verteilung der Sitze (§ 408) -/

/-- § 408 Abs 1: Entspricht die Verteilung den Anteilen der Beschäftigten? `offen`, wenn die Rundung Spielraum lässt.
    @key 20011524/p408/abs1 -/
def lag_sceMb_verteilung (sitze : Nat) (staaten : List Staat) : Pruefung := arbvgMbVerteilung246 sitze staaten

/-- § 408 Abs 2 Satz 1: Neu verteilen, wenn ein Staat mehrere Sitze hat und ein anderer leer ausgeht.
    @key 20011524/p408/abs2/satz1 -/
def lag_sceMb_neuverteilung (staaten : List Staat) : Bool := arbvgMbNeuverteilung246 staaten

/-- § 408 Abs 2 Satz 2 bis 4: Wohin geht der zurückbehaltene Sitz? Zum Sitzstaat, sonst zum unberücksichtigten Staat mit den meisten Beschäftigten.
    @key 20011524/p408/abs2/satz2, 20011524/p408/abs2/satz3, 20011524/p408/abs2/satz4 -/
def lag_sceMb_zusatzsitz (sitzstaat : String) (staaten : List Staat) : Zusatzsitz := arbvgMbZusatzsitz246 sitzstaat staaten

/-- § 408 Abs 3: Bei geänderter Zahl sind Sitze abzuberufen oder zu verteilen (abzuberufen, zu verteilen).
    @key 20011524/p408/abs3 -/
def lag_sceMb_aenderung (alt neu : Nat) : Nat × Nat := arbvgMbAenderung246 alt neu

/-! ## Entsendung und Rechte (§§ 409, 410) -/

/-- § 409 Abs 2: Wer entsendet? Aus Staaten ohne nationales Entsendeorgan der SCE-Betriebsrat, wenn der Sitz im Inland ist.
    @key 20011524/p409/abs2 -/
def lag_sceMb_entsender (oesterreichisch nationaleEntsendung sitzInland : Bool) : Entsender := arbvgMbEntsender247 oesterreichisch nationaleEntsendung sitzInland

/-- § 409 Abs 3: Bekanntgabe an den Betriebsrat und an das Organ der Genossenschaft.
    @key 20011524/p409/abs3 -/
def lag_sceMb_bekanntgabe (anBetriebsrat anOrgan : Bool) : Bool := arbvgMbBekanntgabe247 anBetriebsrat anOrgan

/-- § 409 Abs 4: Mitgliedschaft ab der Bekanntgabe bis zu einem Ende nach § 399 Abs 5 Z 2 bis 5 oder § 408 Abs 3 (`ende`). Am Ereignistag und vor dem 1. Juli 2021 `offen`.
    @key 20011524/p409/abs4 -/
def lag_sceMb_mitglied (bekanntgabe tag : Datum) (ende : Option Datum) : Wertung :=
  if Datum.lt bekanntgabe lag_sceAb then offen else AustrianLawLean.ArbVG.MitbestimmungsRechte247.arbvgMbMitglied247 bekanntgabe tag ende

/-- § 410 Abs 1 und 2: Ist ein Beschluss wirksam? Vorstandsbestellung, Vorsitzwahlen und Direktorenbestellung brauchen auch die Mehrheit der Kapitalseite (§ 359 Abs 5); im Übrigen gleiche Stimmen.
    `none`: mehr Ja-Stimmen der Kapitalseite als Mitglieder.
    @key 20011524/p410/abs1, 20011524/p410/abs2 -/
def lag_sceMb_organBeschluss (art : Beschlussart) (allgemeineMehrheit : Bool) (jaKapital kapital : Nat) : Option Bool :=
  if kapital < jaKapital then none
  else if arbvgMbDoppelt art then some (lag_vorstandsBeschlussWirksam allgemeineMehrheit jaKapital kapital)
  else some allgemeineMehrheit

/-- § 410 Abs 3: Arbeitnehmersitze in einem Ausschuss; in Verwaltungsratsausschüssen zu den Direktoren keine, außer bei deren Bestellung oder Abberufung.
    @key 20011524/p410/abs3 -/
def lag_sceMb_ausschuss (organ : Organ) (beziehungenZurLeitung bestellung : Bool) (kapital : Nat) : Nat :=
  lag_ausschussSitze kapital (match organ with
    | .aufsichtsrat => beziehungenZurLeitung
    | .verwaltungsrat => beziehungenZurLeitung && !bestellung)

/-! ## Rechtsstellung (§§ 411, 412) -/

/-- § 411 Abs 1: Gilt die Verschwiegenheit nach § 362 Abs 4 auch nach dem Mandat? `none`: über die Person sagt der Absatz nichts.
    @key 20011524/p411/abs1 -/
def lag_sceMb_verschwiegen (p : Person) : Option Bool := arbvgMbVerschwiegen250 p

/-- § 411 Abs 2: Gilt sie auch gegenüber den örtlichen Vertretungen? Nicht, wenn diese nach Vereinbarung oder § 404 zu unterrichten sind.
    @key 20011524/p411/abs2 -/
def lag_sceMb_schweigtOertlich (unterrichtungVereinbart unterrichtungNach404 : Bool) : Bool :=
  arbvgMbSchweigtGegenueberOertlichen250 unterrichtungVereinbart unterrichtungNach404

/-- § 412 Abs 1: Gelten Freizeit-, Benachteiligungs- und Kündigungsschutz (§§ 362 Abs 2 und 3, 363, 367, 368)? Für österreichische, dort beschäftigte Mitglieder; sonst `none`.
    @key 20011524/p412/abs1 -/
def lag_sceMb_schutz (p : Person) (oesterreichisch beschaeftigt : Bool) : Option Bool := arbvgMbSchutz251 p oesterreichisch beschaeftigt

/-- § 412 Abs 2: Restliche Bildungsfreistellung in Wochen nach `genommen` Wochen: höchstens eine je Funktionsperiode, neben § 365 Abs 1.
    @key 20011524/p412/abs2 -/
def lag_sceMb_freistellungRest (oesterreichischesMitglied : Bool) (genommen : Nat) : Nat := arbvgMbFreistellungRest251 oesterreichischesMitglied genommen

/-! ## Verhältnis zu anderen Bestimmungen (§§ 413, 414) -/

/-- Einheit, für die nach § 359 gefragt wird. -/
inductive Einheit359 where
  | sceUnterAbschnitt24
  | sceNichtUnterAbschnitt24
  | tochterImInland
  | tochterImAusland
  deriving DecidableEq, Repr

/-- § 413 Abs 1: Findet § 359 (Aufsichtsratsmitbestimmung) Anwendung? `none`: nicht geregelt.
    @key 20011524/p413/abs1/satz1, 20011524/p413/abs1/satz2, 20011524/p413/abs1/z1, 20011524/p413/abs1/z2, 20011524/p413/abs1/s1 -/
def lag_sce359 : Einheit359 → Option Bool
  | .sceUnterAbschnitt24 => some false
  | .sceNichtUnterAbschnitt24 => some true
  | .tochterImInland => some true
  | .tochterImAusland => none

/-- § 413 Abs 3 und § 414 Abs 2: Bestehen die Organe fort, wenn die inländische Rechtsperson mit der Eintragung erlischt?
    @key 20011524/p413/abs3/satz1, 20011524/p413/abs3/satz2, 20011524/p414/abs2/satz1, 20011524/p414/abs2/satz2 -/
def lag_sceOrganBestehtFort (inland erlischt : Bool) : Option Bool := AustrianLawLean.ArbVG.SeStrafbestimmungen252.arbvgMbOrganBestehtFort252 inland erlischt

/-- § 413 Abs 4: Gelten die Eignungserfordernisse von Aufsichtsgesetzen? Für entsandte Arbeitnehmervertreter nicht, außer sie werden geschäftsführende Direktoren.
    @key 20011524/p413/abs4 -/
def lag_sceEignungGilt (entsandtNachAbschnitt geschaeftsfuehrenderDirektor : Bool) : Bool := arbvgMbSceEignungGilt entsandtNachAbschnitt geschaeftsfuehrenderDirektor

/-- § 414 Abs 1: Sitzverlegung ins Inland: Ein kleinerer Anteil an Vertretern genügt nicht; ein gleicher oder größerer ist nur notwendig.
    @key 20011524/p414/abs1 -/
def lag_sceNiveau (neuZ neuN altZ altN : Nat) : Option Wertung := arbvgMbSceNiveau257 neuZ neuN altZ altN

/-! ## Sätze -/

/-- Neugründung: erst ab der Hälfte kraft Gesetzes, darunter mit Beschluss; Verschmelzung schon ab einem Viertel. -/
theorem lag_sceMb_anwendung_rand :
    lag_sceMb_anwendung (.neugruendung 2 2 0) .vereinbart true 300 600 false = .angewendet ∧
    lag_sceMb_anwendung (.neugruendung 2 2 0) .vereinbart true 299 600 false = .nichtAngewendet ∧
    lag_sceMb_anwendung (.neugruendung 2 2 0) .vereinbart true 299 600 true = .angewendet ∧
    lag_sceMb_anwendung (.verschmelzung 2 2 true) .vereinbart true 150 600 false = .angewendet := by decide

/-- Vorstandsbestellung braucht zwei von drei Kapitalmitgliedern; ein gewöhnlicher Beschluss nur die allgemeine Mehrheit. -/
theorem lag_sceMb_organBeschluss_rand :
    lag_sceMb_organBeschluss .vorstandBestellung true 1 3 = some false ∧ lag_sceMb_organBeschluss .vorstandBestellung true 2 3 = some true ∧
    lag_sceMb_organBeschluss .sonstiger true 0 3 = some true ∧ lag_sceMb_organBeschluss .sonstiger true 3 3 = some true ∧
    lag_sceMb_organBeschluss .sonstiger true 4 3 = none := by decide

/-- Im Verwaltungsratsausschuss zu den Direktoren sitzen Arbeitnehmervertreter nur bei deren Bestellung. -/
theorem lag_sceMb_ausschuss_direktoren :
    lag_sceMb_ausschuss .verwaltungsrat true false 4 = 0 ∧ lag_sceMb_ausschuss .aufsichtsrat true true 4 = 0 ∧
    0 < lag_sceMb_ausschuss .verwaltungsrat true true 4 := by decide

/-- § 359 gilt für die Genossenschaft unter Abschnitt 24 nicht, für inländische Töchter schon. -/
theorem lag_sceMb_359 :
    lag_sce359 .sceUnterAbschnitt24 = some false ∧ lag_sce359 .tochterImInland = some true ∧ lag_sce359 .tochterImAusland = none := by decide

/-- Vor dem 1. Juli 2021 keine Antwort; danach Mitglied ab der Bekanntgabe. -/
theorem lag_sceMb_mitgliedschaft :
    lag_sceMb_mitglied ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none = ja ∧ lag_sceMb_mitglied ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none = nein ∧
    lag_sceMb_mitglied ⟨2021, 6, 30⟩ ⟨2027, 3, 1⟩ none = offen ∧ lag_sceMb_mitglied ⟨2021, 7, 1⟩ ⟨2027, 3, 1⟩ none = ja := by decide +kernel

/-- Übernommene Regeln der §§ 408 bis 414 an unterscheidenden Eingaben. -/
theorem lag_sceMb_rechte_faelle :
    lag_sceMb_aenderung 4 3 = (1, 0) ∧ lag_sceMb_aenderung 3 5 = (0, 2) ∧
    lag_sceMb_entsender true false false = .oesterreich ∧ lag_sceMb_entsender false true true = .nationalesOrgan ∧
    lag_sceMb_entsender false false true = .seBetriebsrat ∧ lag_sceMb_entsender false false false = .nichtGeregelt ∧
    lag_sceMb_bekanntgabe true true = true ∧ lag_sceMb_bekanntgabe true false = false ∧ lag_sceMb_bekanntgabe false true = false ∧
    lag_sceMb_schweigtOertlich false false = true ∧ lag_sceMb_schweigtOertlich true false = false ∧ lag_sceMb_schweigtOertlich false true = false ∧
    lag_sceMb_schutz .organvertreter true true = some true ∧ lag_sceMb_schutz .seBetriebsrat true false = none ∧
    lag_sceMb_schutz .seBetriebsrat false true = none ∧ lag_sceMb_schutz .sachverstaendiger true true = none ∧
    lag_sceMb_freistellungRest true 0 = 1 ∧ lag_sceMb_freistellungRest true 1 = 0 ∧ lag_sceMb_freistellungRest false 0 = 0 ∧
    lag_sce359 .sceNichtUnterAbschnitt24 = some true ∧
    lag_sceOrganBestehtFort true true = some true ∧ lag_sceOrganBestehtFort false true = none ∧ lag_sceOrganBestehtFort true false = none ∧
    lag_sceEignungGilt true false = false ∧ lag_sceEignungGilt true true = true ∧ lag_sceEignungGilt false false = true ∧
    lag_sceNiveau 1 4 1 3 = some .nein ∧ lag_sceNiveau 1 3 1 4 = some .offen := by decide +kernel

end AustrianLawLean.LAG.SceMitbestimmung
