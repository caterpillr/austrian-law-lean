import AustrianLawLean.Grundlagen.Datum

/-!
# Rechte und Pflichten der eingetragenen Partner (§§ 8, 9, 11, 12 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 8 (`NOR40168273`), § 9 (`NOR40112710`), § 11
(`NOR40112712`), § 12 (`NOR40112713`). Der Name (§ 7 EPG, `NOR40112708`) steht in `ABGB.Name` (`epgNamen`).
Eine zum 1. Jänner 2027 oder später kundgemachte Fassung dieser Paragraphen gibt es im RIS nicht.

Zitate:
* **§ 8 Abs 2 EPG:** „Die eingetragenen Partner sind einander zur umfassenden partnerschaftlichen
  Lebensgemeinschaft und Vertrauensbeziehung, besonders zum gemeinsamen Wohnen, zur anständigen Begegnung und
  zum Beistand, verpflichtet.“
* **§ 8 Abs 3 Satz 2 EPG:** „Von einer einvernehmlichen Gestaltung kann ein eingetragener Partner abgehen, wenn
  dem nicht ein wichtiges Anliegen des anderen entgegensteht oder, auch wenn ein solches Anliegen vorliegt,
  persönliche Gründe des einen Partners als gewichtiger anzusehen sind.“
* **§ 9 Abs 2 EPG:** „Verlangt ein eingetragener Partner aus gerechtfertigten Gründen die Verlegung der
  gemeinsamen Wohnung, so hat der andere diesem Verlangen zu entsprechen, es sei denn, er habe gerechtfertigte
  Gründe von zumindest gleichem Gewicht, nicht mitzuziehen.“
* **§ 9 Abs 3 EPG:** „Ein eingetragener Partner kann vorübergehend gesondert Wohnung nehmen, solange ihm ein
  Zusammenleben mit dem anderen, besonders wegen körperlicher Bedrohung, unzumutbar oder dies aus wichtigen
  persönlichen Gründen gerechtfertigt ist.“
* **§ 11 Abs 1 EPG:** „Ein eingetragener Partner hat im Erwerb des anderen mitzuwirken, soweit dies zumutbar, es
  nach den Lebensverhältnissen beider üblich und nichts anderes vereinbart ist.“
* **§ 11 Abs 2 Satz 1 EPG:** „Für die Mitwirkung besteht ein Anspruch auf angemessene Abgeltung.“
* **§ 11 Abs 3 Satz 2 EPG:** „Der Anspruch auf Abgeltung verjährt in sechs Jahren vom Ende des Monats, in dem die
  Leistung erbracht worden ist.“
* **§ 11 Abs 4 EPG:** „Die Abs. 2 und 3 berühren nicht vertragliche Ansprüche aus einem Mit- oder Zusammenwirken
  im Erwerb. Solche Ansprüche schließen einen Anspruch nach Abs. 2 aus; bei einem Dienstverhältnis bleibt dem
  eingetragenen Partner jedoch der Anspruch nach Abs. 2 gewahrt, soweit dieser die Ansprüche aus dem
  Dienstverhältnis übersteigt.“
* **§ 12 Abs 1 EPG:** „Die eingetragenen Partner haben nach ihren Kräften und gemäß der Gestaltung ihrer
  Lebensgemeinschaft zur Deckung der ihren Lebensverhältnissen angemessenen Bedürfnisse gemeinsam
  beizutragen.“
* **§ 12 Abs 2 EPG:** „Wer den gemeinsamen Haushalt führt, leistet dadurch den Beitrag nach Abs. 1; bei dem
  dadurch entstehenden Anspruch auf Unterhalt sind eigene Einkünfte angemessen zu berücksichtigen. Dies gilt
  nach der Aufhebung des gemeinsamen Haushalts zugunsten des bisher Unterhaltsberechtigten weiter, sofern nicht
  die Geltendmachung des Unterhaltsanspruchs, besonders wegen der Gründe, die zur Aufhebung des gemeinsamen
  Haushalts geführt haben, ein Missbrauch des Rechts wäre. Ein Unterhaltsanspruch steht einem eingetragenen
  Partner auch zu, soweit er seinen Beitrag nach Abs. 1 nicht zu leisten vermag.“
* **§ 12 Abs 3 Satz 2 EPG:** „Auf den Unterhaltsanspruch an sich kann im Vorhinein nicht verzichtet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §8"`, `"EPG §9"`, `"EPG §11"`, `"EPG §12"` (Justiz). Zu § 8 nur **OGH RS0129043**
(2Ob220/12k), die aber den inzwischen aufgehobenen Abs 4 betrifft (Normenangabe: „EPG idF AdRÄG 2013 §8 Abs4“) und
hier nicht verwendet wird; zu §§ 9, 11, 12 keine Treffer.

## Befunde

* **Mitwirkung im Erwerb braucht drei Dinge (`mitwirkung_genau_dann`):** Die Pflicht besteht nur, soweit die
  Mitwirkung zumutbar und nach den Lebensverhältnissen beider üblich ist und nichts anderes vereinbart wurde.
* **Vertrag und Abgeltung (`abgeltung_mit_dienstverhaeltnis_summe`, `abgeltung_ohne_dienstverhaeltnis_vertrag`):**
  Besteht ein vertraglicher Anspruch, schließt er den gesetzlichen Abgeltungsanspruch aus. Bei einem
  Dienstverhältnis bleibt der Anspruch nur, soweit er die Ansprüche aus dem Dienstverhältnis übersteigt: Der
  Partner erhält dann in Summe nie weniger als die angemessene Abgeltung.
* **Verjährung (`verjaehrt_beispiel`):** Die sechs Jahre laufen ab dem Ende des Monats der Leistung (Lesart für
  das Fristende: `Datum.plusJahre`, siehe Annahmen).
* **Unterhalt in drei Gründen (`unterhaltsgruende_beispiele`):** Der laufende Unterhalt kommt aus der
  Haushaltsführung, setzt sich nach Aufhebung des Haushalts fort, wenn die Geltendmachung kein Rechtsmissbrauch
  ist, und steht auch dem zu, der seinen Beitrag nicht leisten kann. Ein Verzicht im Vorhinein ist unwirksam
  (`verzicht_im_vorhinein_unwirksam`); ob ein späterer Verzicht wirksam ist, regelt der Satz nicht.

**Annahmen:** (1) Geld in Cent. (2) Die Verjährung nach § 11 Abs 3 endet nach **Lesart** am Tag, der dem letzten
Tag des Monats der Leistung sechs Jahre später entspricht (Frist nach Jahren wie § 902 Abs 2 ABGB); das EPG
ordnet das nicht an, Rechtsprechung dazu wurde nicht gefunden. Randfall: Eine Leistung im Februar 2022 hat das
Monatsende am 28. 2. 2022; das Modell endet die Frist am 28. 2. 2028, obwohl der Februar 2028 bis zum 29. dauert
(`verjaehrungsEnde`, Klemmung nur bei fehlendem Tag); ob das Ende der letzte Tag des Monats ist, sagt das Gesetz
nicht. (3) Zumutbarkeit, Üblichkeit, gerechtfertigte
Gründe, Unzumutbarkeit des Zusammenlebens, Rechtsmissbrauch und Unvermögen sind Wertungen und daher Parameter.

## Nicht modelliert

* Die Höhe des laufenden Unterhalts („nach ihren Kräften“, „eigene Einkünfte angemessen“): das Gesetz gibt keine
  Formel vor. Der Geldunterhalt auf Verlangen (§ 12 Abs 3 Satz 1), die Rechtsprechung zur Bemessung, der Unterhalt
  gemeinsamer Kinder (Verweis des § 43 Abs 1 Z 27 auf die kindschaftsrechtlichen Bestimmungen).
* Die Unterlassungs- und Vorkehrungspflicht bei der Wohnung (§ 9 Abs 1), das gerichtliche Verfahren über Verlegung
  und gesonderte Wohnungnahme (§ 9 Abs 4), die gesetzliche Vertretungsmacht für Geschäfte des täglichen Lebens
  (§ 10), § 8 Abs 1 (gleiche persönliche Rechte), § 8 Abs 3 Satz 1, § 11 Abs 3 Satz 1 (Übertragbarkeit und
  Vererbung des Abgeltungsanspruchs).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EPG.Pflichten

open Grundlagen

/-! ## Gestaltung der Lebensgemeinschaft und Wohnen (§§ 8, 9) -/

/-- § 8 Abs 3 Satz 2 EPG: Darf ein Partner von der einvernehmlichen Gestaltung abgehen?
    `anliegenDesAnderen`: ein wichtiges Anliegen des anderen steht entgegen; `eigeneGruendeGewichtiger`:
    die persönlichen Gründe des Abgehenden sind als gewichtiger anzusehen (Wertung, Parameter). -/
def darfAbgehen (anliegenDesAnderen eigeneGruendeGewichtiger : Bool) : Bool :=
  !anliegenDesAnderen || eigeneGruendeGewichtiger

/-- Befund: Steht ein wichtiges Anliegen des anderen entgegen und sind die eigenen Gründe nicht
    gewichtiger, darf er nicht abgehen. -/
theorem abgehen_nicht_bei_gewichtigem_anliegen :
    darfAbgehen true false = false ∧ darfAbgehen true true = true ∧ darfAbgehen false false = true := by
  decide

/-- § 9 Abs 2 EPG: Muss der andere der Verlegung der gemeinsamen Wohnung zustimmen, also mitziehen?
    `verlangenGerechtfertigt`: Verlangen aus gerechtfertigten Gründen; `gegengruendeGleichesGewicht`: der
    andere hat gerechtfertigte Gründe von zumindest gleichem Gewicht, nicht mitzuziehen. -/
def mussMitziehen (verlangenGerechtfertigt gegengruendeGleichesGewicht : Bool) : Bool :=
  verlangenGerechtfertigt && !gegengruendeGleichesGewicht

/-- § 9 Abs 3 EPG: Darf ein Partner vorübergehend gesondert Wohnung nehmen? `zusammenlebenUnzumutbar`:
    das Zusammenleben ist ihm unzumutbar (besonders wegen körperlicher Bedrohung);
    `wichtigePersoenlicheGruende`: es ist aus wichtigen persönlichen Gründen gerechtfertigt. -/
def darfGesondertWohnen (zusammenlebenUnzumutbar wichtigePersoenlicheGruende : Bool) : Bool :=
  zusammenlebenUnzumutbar || wichtigePersoenlicheGruende

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    mussMitziehen true false = true ∧ mussMitziehen true true = false ∧ mussMitziehen false false = false ∧
    darfGesondertWohnen true false = true ∧ darfGesondertWohnen false true = true ∧
    darfGesondertWohnen false false = false := by
  decide

/-! ## Mitwirkung im Erwerb (§ 11) -/

/-- § 11 Abs 1 EPG: Besteht die Pflicht zur Mitwirkung im Erwerb des anderen? -/
def mussMitwirken (zumutbar ueblich nichtsAnderesVereinbart : Bool) : Bool :=
  zumutbar && ueblich && nichtsAnderesVereinbart

/-- Befund: Die Mitwirkungspflicht besteht genau dann, wenn alle drei Voraussetzungen vorliegen. -/
theorem mitwirkung_genau_dann (z u v : Bool) :
    mussMitwirken z u v = true ↔ (z = true ∧ u = true ∧ v = true) := by
  simp [mussMitwirken, Bool.and_eq_true, and_assoc]

/-- § 11 Abs 2 und 4 EPG: Der Abgeltungsanspruch in Cent. `angemessen`: die angemessene Abgeltung nach
    Art und Dauer der Leistungen (Abs 2, Wertung); `vertraglich`: Betrag, den ein vertraglicher Anspruch
    aus dem Mit- oder Zusammenwirken im Erwerb gewährt (`none`: kein Vertrag); `dienstverhaeltnis`: der
    vertragliche Anspruch beruht auf einem Dienstverhältnis. Ohne Vertrag: die angemessene Abgeltung. Mit
    Vertrag: ausgeschlossen, außer bei einem Dienstverhältnis, dort nur der Betrag, der die Ansprüche aus
    dem Dienstverhältnis übersteigt. -/
def abgeltung (angemessen : Nat) (vertraglich : Option Nat) (dienstverhaeltnis : Bool) : Nat :=
  match vertraglich with
  | none => angemessen
  | some v => if dienstverhaeltnis then angemessen - v else 0

/-- Befund: Bei einem Dienstverhältnis erhält der Partner aus Dienstverhältnis und Abgeltung zusammen nie
    weniger als die angemessene Abgeltung, und genau diese, soweit der vertragliche Anspruch sie nicht
    übersteigt. -/
theorem abgeltung_mit_dienstverhaeltnis_summe (a v : Nat) :
    a ≤ v + abgeltung a (some v) true ∧ (v ≤ a → v + abgeltung a (some v) true = a) := by
  simp only [abgeltung, ite_true]
  omega

/-- Befund: Ohne Dienstverhältnis schließt ein vertraglicher Anspruch den gesetzlichen aus, auch wenn er
    niedriger ist als die angemessene Abgeltung. -/
theorem abgeltung_ohne_dienstverhaeltnis_vertrag (a v : Nat) : abgeltung a (some v) false = 0 := by
  simp [abgeltung]

/-- Beispiel in Cent: Angemessen sind 600,00 Euro; aus dem Dienstverhältnis stehen 250,00 Euro zu, es
    bleiben 350,00 Euro; liegt das Gehalt über der angemessenen Abgeltung (700,00 Euro), bleibt nichts; ohne
    Vertrag sind es 600,00 Euro; ein Werkvertrag über 250,00 Euro schließt den Anspruch aus. -/
example :
    abgeltung 60000 (some 25000) true = 35000 ∧ abgeltung 60000 (some 70000) true = 0 ∧
    abgeltung 60000 none false = 60000 ∧ abgeltung 60000 (some 25000) false = 0 := by
  decide

/-- Letzter Tag des Kalendermonats, in dem `d` liegt. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 11 Abs 3 Satz 2 EPG (Lesart für das Fristende, siehe Annahmen): Letzter Tag der Verjährungsfrist von
    sechs Jahren vom Ende des Monats, in dem die Leistung erbracht wurde. -/
def verjaehrungsEnde (leistung : Datum) : Datum :=
  (monatsende leistung).plusJahre 6

/-- Ist der Abgeltungsanspruch am Tag `heute` verjährt? -/
def verjaehrt (leistung heute : Datum) : Bool :=
  Datum.lt (verjaehrungsEnde leistung) heute

/-- Beispiel: Leistung am 10. März 2022: Fristbeginn 31. März 2022, Ende 31. März 2028; am 31. März 2028 noch
    nicht, am 1. April 2028 verjährt. -/
theorem verjaehrt_beispiel :
    verjaehrungsEnde ⟨2022, 3, 10⟩ = ⟨2028, 3, 31⟩ ∧
    verjaehrt ⟨2022, 3, 10⟩ ⟨2028, 3, 31⟩ = false ∧ verjaehrt ⟨2022, 3, 10⟩ ⟨2028, 4, 1⟩ = true := by
  decide

/-! ## Laufender Unterhalt (§ 12) -/

/-- Der Grund eines laufenden Unterhaltsanspruchs nach § 12 Abs 2 EPG. -/
inductive Unterhaltsgrund where
  /-- Der Berechtigte führt den gemeinsamen Haushalt (Abs 2 Satz 1). -/
  | haushaltsfuehrung
  /-- Der bisher Unterhaltsberechtigte behält den Anspruch nach Aufhebung des Haushalts (Abs 2 Satz 2). -/
  | nachAufhebungDesHaushalts
  /-- Der Berechtigte kann seinen Beitrag nach Abs 1 nicht leisten (Abs 2 Satz 3). -/
  | unvermoegen
  deriving DecidableEq, Repr

/-- § 12 Abs 2 EPG: Die Gründe, aus denen ein Unterhaltsanspruch besteht. `fuehrtHaushalt`: der Partner führt
    (bzw. führte bis zur Aufhebung) den gemeinsamen Haushalt; `haushaltAufgehoben`: der gemeinsame Haushalt
    ist aufgehoben; `rechtsmissbrauch`: die Geltendmachung wäre ein Missbrauch des Rechts;
    `beitragNichtMoeglich`: er vermag seinen Beitrag nach Abs 1 nicht zu leisten. Die Höhe regelt das Gesetz
    nicht (Nicht modelliert). -/
def unterhaltsgruende (fuehrtHaushalt haushaltAufgehoben rechtsmissbrauch beitragNichtMoeglich : Bool) :
    List Unterhaltsgrund :=
  (if fuehrtHaushalt && !haushaltAufgehoben then [Unterhaltsgrund.haushaltsfuehrung] else []) ++
  (if fuehrtHaushalt && haushaltAufgehoben && !rechtsmissbrauch then
    [Unterhaltsgrund.nachAufhebungDesHaushalts] else []) ++
  (if beitragNichtMoeglich then [Unterhaltsgrund.unvermoegen] else [])

/-- Beispiele: jeder Grund kommt vor; bei Rechtsmissbrauch nach Aufhebung des Haushalts bleibt kein Grund;
    wer den Haushalt führt und seinen Beitrag nicht leisten kann, hat zwei Gründe. -/
theorem unterhaltsgruende_beispiele :
    unterhaltsgruende true false false false = [.haushaltsfuehrung] ∧
    unterhaltsgruende true true false false = [.nachAufhebungDesHaushalts] ∧
    unterhaltsgruende true true true false = [] ∧
    unterhaltsgruende false false false true = [.unvermoegen] ∧
    unterhaltsgruende true false false true = [.haushaltsfuehrung, .unvermoegen] := by
  decide

/-- Befund: Wer den Haushalt nie geführt hat und seinen Beitrag leisten kann, hat keinen Anspruch aus § 12
    Abs 2 (ausgewiesen: entfaltet `unterhaltsgruende`). -/
theorem ohne_haushalt_und_ohne_unvermoegen_kein_grund (a r : Bool) :
    unterhaltsgruende false a r false = [] := by
  simp [unterhaltsgruende]

/-- § 12 Abs 3 Satz 2 EPG: Auf den Unterhaltsanspruch an sich kann im Vorhinein nicht verzichtet werden.
    `some false`: der Verzicht im Vorhinein ist unwirksam; `none`: der Satz regelt den Fall nicht. -/
def verzichtWirksam (imVorhinein : Bool) : Option Bool :=
  if imVorhinein then some false else none

/-- Befund: Ein Verzicht im Vorhinein ist unwirksam; für den späteren Verzicht sagt der Satz nichts
    (ausgewiesen: entfaltet `verzichtWirksam`). -/
theorem verzicht_im_vorhinein_unwirksam :
    verzichtWirksam true = some false ∧ verzichtWirksam false = none := by
  decide

end AustrianLawLean.EPG.Pflichten
