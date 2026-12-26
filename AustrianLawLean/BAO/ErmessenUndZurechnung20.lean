import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ermessen, wirtschaftliche Betrachtung, Missbrauch, Schein und Zurechnung (§§ 20 bis 24 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 20 (`NOR12043791`),
§ 21 (`NOR12043792`), § 22 (`NOR40205326`), § 23 (`NOR12043794`), § 24 (`NOR12043795`).
§ 22 bis zur Novelle BGBl. I Nr. 62/2018 (`NOR12043793`, historisch).

Zitate:
* **§ 20 BAO:** „Entscheidungen, die die Abgabenbehörden nach ihrem Ermessen zu treffen haben (Ermessensentscheidungen),
  müssen sich in den Grenzen halten, die das Gesetz dem Ermessen zieht.“ „Innerhalb dieser Grenzen sind
  Ermessensentscheidungen nach Billigkeit und Zweckmäßigkeit unter Berücksichtigung aller in Betracht kommenden Umstände
  zu treffen.“
* **§ 21 BAO:** „Für die Beurteilung abgabenrechtlicher Fragen ist in wirtschaftlicher Betrachtungsweise der wahre
  wirtschaftliche Gehalt und nicht die äußere Erscheinungsform des Sachverhaltes maßgebend.“ „Vom Abs. 1 abweichende
  Grundsätze der Abgabenvorschriften bleiben unberührt.“
* **§ 22 Abs 1 bis 3 BAO:** „Durch Missbrauch von Gestaltungsmöglichkeiten des privaten Rechts kann die Abgabepflicht
  nicht umgangen oder gemindert werden.“ „Missbrauch liegt vor, wenn eine rechtliche Gestaltung, die einen oder mehrere
  Schritte umfassen kann, oder eine Abfolge rechtlicher Gestaltungen im Hinblick auf die wirtschaftliche Zielsetzung
  unangemessen ist.“ „Unangemessen sind solche Gestaltungen, die unter Außerachtlassung der damit verbundenen
  Steuerersparnis nicht mehr sinnvoll erscheinen, weil der wesentliche Zweck oder einer der wesentlichen Zwecke darin
  besteht, einen steuerlichen Vorteil zu erlangen, der dem Ziel oder Zweck des geltenden Steuerrechts zuwiderläuft.“
  „Bei Vorliegen von triftigen wirtschaftlichen Gründen, die die wirtschaftliche Realität widerspiegeln, liegt kein
  Missbrauch vor.“ „Liegt Missbrauch vor, so sind die Abgaben so zu erheben, wie sie bei einer den wirtschaftlichen
  Vorgängen, Tatsachen und Verhältnissen angemessenen rechtlichen Gestaltung zu erheben wären.“
* **§ 22 in der Fassung vor 2019:** „Durch Mißbrauch von Formen und Gestaltungsmöglichkeiten des bürgerlichen Rechtes kann
  die Abgabepflicht nicht umgangen oder gemindert werden.“ „Liegt ein Mißbrauch (Abs. 1) vor, so sind die Abgaben so zu
  erheben, wie sie bei einer den wirtschaftlichen Vorgängen, Tatsachen und Verhältnissen angemessenen rechtlichen
  Gestaltung zu erheben wären.“ Nach § 323 Abs 57 BAO gilt die neue Fassung erstmals für Sachverhalte, die
  nach dem 1. Jänner 2019 verwirklicht werden.
* **§ 23 BAO:** „Scheingeschäfte und andere Scheinhandlungen sind für die Erhebung von Abgaben ohne Bedeutung.“ „Wird
  durch ein Scheingeschäft ein anderes Rechtsgeschäft verdeckt, so ist das verdeckte Rechtsgeschäft für die
  Abgabenerhebung maßgebend.“ „Die Erhebung einer Abgabe wird nicht dadurch ausgeschlossen, daß ein Verhalten (ein
  Handeln oder ein Unterlassen), das den abgabepflichtigen Tatbestand erfüllt oder einen Teil des abgabepflichtigen
  Tatbestandes bildet, gegen ein gesetzliches Gebot oder Verbot oder gegen die guten Sitten verstößt.“ „Ist ein
  Rechtsgeschäft wegen eines Formmangels oder wegen des Mangels der Rechts- oder Handlungsfähigkeit nichtig, so ist dies
  für die Erhebung der Abgaben insoweit und so lange ohne Bedeutung, als die am Rechtsgeschäft beteiligten Personen
  dessen wirtschaftliches Ergebnis eintreten und bestehen lassen.“ „Die Anfechtbarkeit eines Rechtsgeschäftes ist für die
  Erhebung von Abgaben insoweit und so lange ohne Bedeutung, als nicht die Anfechtung mit Erfolg durchgeführt ist.“ „Von
  den Anordnungen der Abs. 2 bis 4 abweichende Grundsätze der Abgabenvorschriften bleiben unberührt.“
* **§ 24 Abs 1 BAO:** „Für die Zurechnung der Wirtschaftsgüter gelten bei der Erhebung von Abgaben, soweit in den
  Abgabenvorschriften nicht anderes bestimmt ist, folgende Vorschriften:“ „Wirtschaftsgüter, die zum Zweck der Sicherung
  übereignet worden sind, werden demjenigen zugerechnet, der die Sicherung einräumt.“ „Wirtschaftsgüter, die zu treuen
  Handen übereignet worden sind, werden dem Treugeber zugerechnet.“ „Wirtschaftsgüter, die zu treuen Handen für einen
  Treugeber erworben worden sind, werden dem Treugeber zugerechnet.“ „Wirtschaftsgüter, über die jemand die Herrschaft
  gleich einem Eigentümer ausübt, werden diesem zugerechnet.“ „Wirtschaftsgüter, die mehreren Personen ungeteilt gehören,
  sind diesen so zuzurechnen, als wären sie nach Bruchteilen berechtigt.“ „Die Höhe der Bruchteile ist nach den Anteilen
  zu bestimmen, zu denen die beteiligten Personen an dem Vermögen ungeteilt berechtigt sind, oder, wenn die Anteile nicht
  feststellbar sind, nach dem Verhältnis dessen, was den beteiligten Personen bei Auflösung der Gemeinschaft zufallen
  würde.“
* **§ 24 Abs 2 BAO:** „Die Bestimmungen des Abs. 1 gelten auch für wirtschaftliche Einheiten im Sinn des
  Bewertungsgesetzes 1955, BGBl. Nr. 148.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §20" --gericht Vwgh --text` (694 Treffer, die ersten zehn gelesen); `ris.py judikatur
"BAO §21 Abs1" --gericht Vwgh --text` (792 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §22" --gericht
Vwgh --text` (684 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §23 Abs1" --gericht Vwgh --text` (206
Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §24 Abs1 litd" --gericht Vwgh --text` (258 Treffer, die
ersten zehn gelesen); `ris.py judikatur "BAO §12" --gericht Vwgh --text` (40 Treffer, die ersten zehn gelesen). Entscheidungstexte und OGH nicht abgefragt.
* **VwGH 99/13/0060** (ECLI:AT:VWGH:2002:1999130060.X01): »Dem Gesetzesbegriff "Billigkeit" ist dabei die Bedeutung
  "berechtigte Interessen der Partei", dem Gesetzesbegriff "Zweckmäßigkeit" die Bedeutung "öffentliches Anliegen an
  der Einbringung der Abgaben" beizumessen.« (`bao_massstab`).
* **VwGH Ro 2025/13/0023** (ECLI:AT:VWGH:2026:RO2025130023.J03): »Dabei ist im Rahmen des Ermessens etwa die
  Unbilligkeit angesichts lange verstrichener Zeit zu berücksichtigen« Die lange Zeit geht in die Wertungen ein.
* **VwGH Ro 2023/15/0009** (ECLI:AT:VWGH:2026:RO2023150009.J03): »Die Ermessensübung hat primär den Grundsatz der
  Gleichmäßigkeit der Besteuerung zu berücksichtigen«
* **VwGH Ro 2022/15/0039** (ECLI:AT:VWGH:2026:RO2022150039.J04): »als Missbrauch im Sinne des § 22 BAO eine rechtliche
  Gestaltung angesehen, die im Hinblick auf die wirtschaftliche Zielsetzung - vor dem Hintergrund des mit der Regelung
  des Abgabengesetzes verfolgten Zieles - ungewöhnlich und unangemessen ist und die nur auf Grund der damit
  verbundenen Steuerersparnis verständlich wird.« (zur früheren Fassung; `bao_missbrauchAlt`).
* **VwGH Ra 2023/13/0002** (ECLI:AT:VWGH:2026:RA2023130002.L05): »Ein Missbrauch iSd § 22 BAO liegt dann nicht vor,
  wenn der Steuerpflichtige unmittelbar jenen Weg beschreitet, den das Gesetz selbst vorzeichnet« Eingabe in die
  Wertungen.
* **VwGH Ra 2021/15/0027** (ECLI:AT:VWGH:2023:RA2021150027.L01): »Ein Scheingeschäft (§ 916 ABGB) liegt vor, wenn sich
  die Parteien dahingehend geeinigt haben, dass das offen geschlossene Geschäft nicht oder nicht so gelten soll, wie
  die Erklärungen lauten« (`bao_massgeblichesGeschaeft`).
* **VwGH Ra 2026/15/0091** (ECLI:AT:VWGH:2026:RA2026150091.L02): »Die Zurechnung von Einkünften muss sich nicht mit
  dem wirtschaftlichen Eigentum an den für die Einkunftserzielung eingesetzten Gegenständen decken« (`bao_zurechnung`
  rechnet das Eigentum an Wirtschaftsgütern, nicht die Einkünfte).
* **VwGH Ra 2024/13/0131** (ECLI:AT:VWGH:2026:RA2024130131.L01): »Die Zurechnung von passiven Einkünften (also
  insbesondere auch solchen aus Kapitalvermögen) erfolgt grundsätzlich an denjenigen, der das (wirtschaftliche)
  Eigentum an den die Einkünfte generierenden Vermögenswerten hat«
* **VwGH Ra 2024/15/0065** (ECLI:AT:VWGH:2026:RA2024150065.L06): »Vertragliche Vereinbarungen zwischen nahen
  Angehörigen können für den Bereich des Steuerrechts nur als erwiesen angenommen werden und damit Anerkennung finden,
  wenn sie nach außen ausreichend zum Ausdruck kommen, einen eindeutigen, klaren und jeden Zweifel ausschließenden
  Inhalt haben und auch zwischen Familienfremden unter den gleichen Bedingungen abgeschlossen worden wären«
  (`bao_angehoerigenvertrag`).

## Befunde

* **Vor und nach 2019 gelten zwei verschiedene Missbrauchsregeln (`bao_missbrauch_stichtag`):** Die alte Fassung nennt
  keine Definition und keinen Ausschluss; die Rechtsprechung verlangte eine ungewöhnliche, unangemessene Gestaltung, die
  nur aus der Steuerersparnis verständlich ist.
* **Verbot und Sittenwidrigkeit hindern die Besteuerung nicht (`bao_sittenwidrig_ohne_einfluss`).**
* **Treuhand zählt beim Treugeber, Sicherungseigentum beim Sicherungsgeber (`bao_zurechnung_faelle`).**

**Annahmen:** Zeiten sind Tage, Beträge Cent. Angemessenheit, Zweck und wirtschaftliche Herrschaft sind Wertungen oder
Eingaben. Welche Gestaltung die angemessene wäre, ist Eingabe.

## Nicht modelliert

* Abweichende Grundsätze einzelner Abgabenvorschriften (§ 21 Abs 2, § 23 Abs 5, § 24 Abs 1 Satz 1) und was der wahre
  wirtschaftliche Gehalt im Einzelfall ist.
* Die Mitwirkungspflicht nach § 162 BAO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20 bis 24 BAO (Ermessen, Gehalt, Missbrauch, Schein, Zurechnung) | `bao_missbrauch_stichtag`, `bao_sittenwidrig_ohne_einfluss`, `bao_zurechnung_faelle`, `bao_bruchteile_beispiele`

namespace AustrianLawLean.BAO.ErmessenUndZurechnung20

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ermessen (§ 20) -/

/-- § 20: Ist eine Ermessensentscheidung in Ordnung? Außerhalb der gesetzlichen Grenzen nein; innerhalb nach Billigkeit und
    Zweckmäßigkeit unter Berücksichtigung aller Umstände.
    @key p20/t1/satz1
    @key p20/t1/satz2 -/
def bao_ermessen (innerhalbGrenzen : Bool) (billig zweckmaessig alleUmstaendeBeruecksichtigt : Wertung) : Wertung :=
  if !innerhalbGrenzen then .nein
  else Wertung.und billig (Wertung.und zweckmaessig alleUmstaendeBeruecksichtigt)

/-- Die Grenzen zuerst; innerhalb entscheiden die drei Wertungen. -/
theorem bao_ermessen_beispiele :
    bao_ermessen false .ja .ja .ja = .nein ∧ bao_ermessen true .ja .ja .ja = .ja ∧
    bao_ermessen true .nein .ja .ja = .nein ∧ bao_ermessen true .ja .offen .ja = .offen ∧
    bao_ermessen true .ja .ja .nein = .nein := by decide

/-! ## Wirtschaftlicher Gehalt (§ 21) -/

/-- Woran sich die Beurteilung hält. -/
inductive Massstab where
  /-- Der wahre wirtschaftliche Gehalt. -/
  | wirtschaftlicherGehalt
  /-- Eine abweichende Abgabenvorschrift. -/
  | abweichendeVorschrift
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Maßgebend ist der wirtschaftliche Gehalt, nicht die äußere Form, außer die Abgabenvorschrift bestimmt
    anderes. Die äußere Form ändert daran nichts.
    @key p21/abs1
    @key p21/abs2 -/
def bao_massstab (abweichendeGrundsaetze : Bool) (_aeussereForm : Nat) : Massstab :=
  if abweichendeGrundsaetze then .abweichendeVorschrift else .wirtschaftlicherGehalt

/-- Die äußere Erscheinungsform ist unerheblich. -/
theorem bao_form_unerheblich (a : Bool) (x y : Nat) : bao_massstab a x = bao_massstab a y := rfl

/-- Ohne abweichende Vorschrift der wirtschaftliche Gehalt, sonst die Vorschrift. -/
theorem bao_massstab_beispiele :
    bao_massstab false 0 = .wirtschaftlicherGehalt ∧ bao_massstab true 0 = .abweichendeVorschrift := by decide

/-! ## Missbrauch (§ 22) -/

/-- Wertungen zu einer Gestaltung. Die ersten vier gelten für die neue Fassung, die letzten drei für die alte. -/
structure Gestaltung where
  /-- Ohne die Steuerersparnis nicht mehr sinnvoll. -/
  ohneErsparnisSinnlos : Wertung
  /-- Ein steuerlicher Vorteil ist wesentlicher oder einer der wesentlichen Zwecke. -/
  wesentlicherZweckVorteil : Wertung
  /-- Der Vorteil läuft Ziel oder Zweck des geltenden Steuerrechts zuwider. -/
  vorteilZielwidrig : Wertung
  /-- Triftige wirtschaftliche Gründe, die die wirtschaftliche Realität widerspiegeln. -/
  triftigeGruende : Wertung
  /-- Alt: Ungewöhnlich und unangemessen im Hinblick auf die wirtschaftliche Zielsetzung. -/
  ungewoehnlichUnangemessen : Wertung
  /-- Alt: Nur wegen der Steuerersparnis verständlich. -/
  nurDurchErsparnisVerstaendlich : Wertung
  /-- Alt: Beachtliche außersteuerliche Gründe. -/
  beachtlicheAussersteuerlicheGruende : Wertung
  deriving DecidableEq, Repr

/-- § 22 Abs 2 (Fassung ab 2019): Unangemessen ist die Gestaltung, wenn sie ohne die Ersparnis nicht sinnvoll ist, weil der
    steuerwidrige Vorteil ein wesentlicher Zweck ist; triftige wirtschaftliche Gründe schließen Missbrauch aus.
    @key p22/abs2/satz1
    @key p22/abs2/satz2
    @key p22/abs2/satz3 -/
def bao_missbrauchNeu (g : Gestaltung) : Wertung :=
  Wertung.und g.ohneErsparnisSinnlos (Wertung.und g.wesentlicherZweckVorteil
    (Wertung.und g.vorteilZielwidrig (Wertung.nicht g.triftigeGruende)))

/-- § 22 (Fassung vor 2019) nach der Rechtsprechung: ungewöhnlich und unangemessen, nur durch die Ersparnis verständlich,
    ohne beachtliche außersteuerliche Gründe. -/
def bao_missbrauchAlt (g : Gestaltung) : Wertung :=
  Wertung.und g.ungewoehnlichUnangemessen (Wertung.und g.nurDurchErsparnisVerstaendlich
    (Wertung.nicht g.beachtlicheAussersteuerlicheGruende))

/-- § 22 Abs 1 mit § 323 Abs 57: die Regel des Tages, an dem der Sachverhalt verwirklicht wurde. Nach dem 1. Jänner 2019
    gilt die neue Fassung.
    @key p22/abs1 -/
def bao_missbrauch (verwirklicht : Tag) (g : Gestaltung) : Wertung :=
  if tagNr 2019 1 1 < verwirklicht then bao_missbrauchNeu g else bao_missbrauchAlt g

/-- Eine Gestaltung, die neu kein Missbrauch ist (kein zielwidriger Vorteil), nach alter Rechtsprechung aber schon. -/
def beispielGestaltung : Gestaltung := ⟨.ja, .ja, .nein, .nein, .ja, .ja, .nein⟩

/-- Am 1. Jänner 2019 noch die alte Regel, am 2. Jänner die neue. -/
theorem bao_missbrauch_stichtag :
    bao_missbrauch (tagNr 2019 1 1) beispielGestaltung = .ja ∧
    bao_missbrauch (tagNr 2019 1 2) beispielGestaltung = .nein := by decide

/-- Triftige Gründe schließen neu den Missbrauch aus, auch wenn alles andere zutrifft; offene Wertung bleibt offen. -/
theorem bao_missbrauch_beispiele :
    bao_missbrauchNeu ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein⟩ = .nein ∧
    bao_missbrauchNeu ⟨.ja, .ja, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
    bao_missbrauchNeu ⟨.ja, .ja, .ja, .offen, .nein, .nein, .nein⟩ = .offen ∧
    bao_missbrauchNeu ⟨.nein, .ja, .ja, .nein, .ja, .ja, .nein⟩ = .nein ∧
    bao_missbrauchAlt ⟨.ja, .ja, .ja, .nein, .ja, .ja, .ja⟩ = .nein := by decide

/-- § 22 Abs 3: Bei Missbrauch die Abgabe der angemessenen Gestaltung, sonst die der gewählten; ist der Missbrauch offen,
    nur dann eine Zahl, wenn beide gleich sind.
    @key p22/abs3 -/
def bao_abgabeNachMissbrauch (missbrauch : Wertung) (gewaehlt angemessen : Nat) : Option Nat :=
  match missbrauch with
  | .ja => some angemessen
  | .nein => some gewaehlt
  | .offen => if gewaehlt = angemessen then some gewaehlt else none

/-- Die drei Ausgänge. -/
theorem bao_abgabeNachMissbrauch_beispiele :
    bao_abgabeNachMissbrauch .ja 10 30 = some 30 ∧ bao_abgabeNachMissbrauch .nein 10 30 = some 10 ∧
    bao_abgabeNachMissbrauch .offen 10 30 = none ∧ bao_abgabeNachMissbrauch .offen 10 10 = some 10 := by decide

/-! ## Schein, Verbot, Formmangel, Anfechtbarkeit (§ 23) -/

/-- § 23 Abs 1: Was für die Erhebung maßgebend ist. Ein Scheingeschäft ist ohne Bedeutung; verdeckt es ein anderes,
    zählt dieses. `none`: nichts davon.
    @key p23/abs1/satz1
    @key p23/abs1/satz2 -/
def bao_massgeblichesGeschaeft (schein : Bool) (geschlossen : Nat) (verdeckt : Option Nat) : Option Nat :=
  if schein then verdeckt else some geschlossen

/-- Ohne verdecktes Geschäft bleibt beim Schein nichts übrig. -/
theorem bao_schein_beispiele :
    bao_massgeblichesGeschaeft true 1 (some 2) = some 2 ∧ bao_massgeblichesGeschaeft true 1 none = none ∧
    bao_massgeblichesGeschaeft false 1 (some 2) = some 1 := by decide

/-- § 23 Abs 2: Ist der Tatbestand erfüllt, schließt ein Gesetz- oder Sittenverstoß die Erhebung nicht aus.
    @key p23/abs2 -/
def bao_erhebungTrotzVerstoss (tatbestandErfuellt _verboten : Bool) : Bool := tatbestandErfuellt

/-- Der Verstoß ändert nichts. -/
theorem bao_sittenwidrig_ohne_einfluss (t a b : Bool) : bao_erhebungTrotzVerstoss t a = bao_erhebungTrotzVerstoss t b := rfl

/-- Der erfüllte Tatbestand wird erhoben, auch bei Verbot; der nicht erfüllte nicht. -/
theorem bao_erhebung_beispiele :
    bao_erhebungTrotzVerstoss true true = true ∧ bao_erhebungTrotzVerstoss false true = false := by decide

/-- § 23 Abs 3: Ist die Nichtigkeit (Formmangel, fehlende Rechts- oder Handlungsfähigkeit) für die Abgabe ohne Bedeutung?
    Ja, solange die Beteiligten das wirtschaftliche Ergebnis eintreten und bestehen lassen.
    @key p23/abs3 -/
def bao_nichtigkeitUnbeachtlich (nichtig : Bool) (ergebnisBesteht : Wertung) : Wertung :=
  if nichtig then ergebnisBesteht else .nein

/-- § 23 Abs 4: Die Anfechtbarkeit ist ohne Bedeutung, solange nicht erfolgreich angefochten ist.
    @key p23/abs4 -/
def bao_anfechtbarkeitUnbeachtlich (anfechtbar erfolgreichAngefochten : Bool) : Bool :=
  anfechtbar && !erfolgreichAngefochten

/-- Beispiele zu Nichtigkeit und Anfechtbarkeit.
    @nicht-modelliert p23/abs5: abweichende Grundsätze einzelner Abgabenvorschriften, ohne eigene Rechtsfolge. -/
theorem bao_nichtig_beispiele :
    bao_nichtigkeitUnbeachtlich true .ja = .ja ∧ bao_nichtigkeitUnbeachtlich true .nein = .nein ∧
    bao_nichtigkeitUnbeachtlich true .offen = .offen ∧ bao_nichtigkeitUnbeachtlich false .ja = .nein ∧
    bao_anfechtbarkeitUnbeachtlich true false = true ∧ bao_anfechtbarkeitUnbeachtlich true true = false ∧
    bao_anfechtbarkeitUnbeachtlich false false = false := by decide

/-! ## Zurechnung (§ 24) -/

/-- Wer das Wirtschaftsgut hält. -/
inductive Sachlage where
  /-- lit a: zur Sicherung übereignet. -/
  | sicherungsuebereignung
  /-- lit b: zu treuen Handen übereignet. -/
  | treuhandUebereignet
  /-- lit c: zu treuen Handen für einen Treugeber erworben. -/
  | treuhandErworben
  /-- lit d: jemand übt die Herrschaft gleich einem Eigentümer aus. -/
  | wirtschaftlicheHerrschaft
  /-- Keine dieser Lagen. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wem das Gut zugerechnet wird. -/
inductive Zurechnung where
  /-- Dem, der die Sicherung einräumt. -/
  | sicherungsgeber
  /-- Dem Treugeber. -/
  | treugeber
  /-- Dem, der wie ein Eigentümer herrscht. -/
  | herrschender
  deriving DecidableEq, Repr

/-- § 24 Abs 1 lit a bis d, soweit die Abgabenvorschriften nichts anderes bestimmen; sonst `none`. Abs 2: gilt auch für
    wirtschaftliche Einheiten des Bewertungsgesetzes.
    @key p24/abs1/satz1
    @key p24/abs1/lita
    @key p24/abs1/litb
    @key p24/abs1/litc
    @key p24/abs1/litd
    @key p24/abs2 -/
def bao_zurechnung (anderesBestimmt _wirtschaftlicheEinheit : Bool) (s : Sachlage) : Option Zurechnung :=
  if anderesBestimmt then none
  else match s with
    | .sicherungsuebereignung => some .sicherungsgeber
    | .treuhandUebereignet | .treuhandErworben => some .treugeber
    | .wirtschaftlicheHerrschaft => some .herrschender
    | .sonst => none

/-- Die Fälle der lit a bis d; abweichende Vorschriften gehen vor. -/
theorem bao_zurechnung_faelle :
    bao_zurechnung false false .sicherungsuebereignung = some .sicherungsgeber ∧
    bao_zurechnung false false .treuhandUebereignet = some .treugeber ∧
    bao_zurechnung false false .treuhandErworben = some .treugeber ∧
    bao_zurechnung false true .wirtschaftlicheHerrschaft = some .herrschender ∧
    bao_zurechnung false false .sonst = none ∧ bao_zurechnung true false .treuhandErworben = none := by decide

/-- § 24 Abs 2: Ob es um ein einzelnes Gut oder eine wirtschaftliche Einheit geht, ändert die Zurechnung nicht. -/
theorem bao_zurechnung_einheit (a : Bool) (s : Sachlage) : bao_zurechnung a true s = bao_zurechnung a false s := rfl

/-- § 24 Abs 1 lit e: der Bruchteil (Zähler, Nenner) eines Beteiligten an einem gemeinschaftlichen Gut: nach den Anteilen am
    Vermögen; sind sie nicht feststellbar, nach dem, was bei Auflösung zufiele. Ohne beides `none`.
    @key p24/abs1/lite/satz1
    @key p24/abs1/lite/satz2 -/
def bao_bruchteil (anteil : Option (Nat × Nat)) (beiAufloesung : Option (Nat × Nat)) : Option (Nat × Nat) :=
  match anteil with
  | some b => some b
  | none => beiAufloesung

/-- Der feststellbare Anteil geht vor dem Auflösungsverhältnis. -/
theorem bao_bruchteile_beispiele :
    bao_bruchteil (some (1, 3)) (some (1, 2)) = some (1, 3) ∧ bao_bruchteil none (some (1, 2)) = some (1, 2) ∧
    bao_bruchteil none none = none := by decide

/-! ## Vereinbarungen zwischen Angehörigen (Rechtsprechung) -/

/-- VwGH (Beweiswürdigung): Vereinbarungen zwischen nahen Angehörigen werden anerkannt, wenn sie nach außen zum Ausdruck
    kommen, klar und eindeutig sind und auch unter Fremden so geschlossen worden wären. -/
def bao_angehoerigenvertrag (nachAussen klar fremdueblich : Wertung) : Wertung :=
  Wertung.und nachAussen (Wertung.und klar fremdueblich)

/-- Fehlt eines der drei, zählt die Vereinbarung nicht. -/
theorem bao_angehoerige_beispiele :
    bao_angehoerigenvertrag .ja .ja .ja = .ja ∧ bao_angehoerigenvertrag .nein .ja .ja = .nein ∧
    bao_angehoerigenvertrag .ja .nein .ja = .nein ∧ bao_angehoerigenvertrag .ja .ja .nein = .nein ∧
    bao_angehoerigenvertrag .ja .offen .ja = .offen := by decide

end AustrianLawLean.BAO.ErmessenUndZurechnung20
