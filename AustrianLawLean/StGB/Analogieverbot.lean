import AustrianLawLean.ABGB.Auslegung
import AustrianLawLean.StPO.Verfahrensgrundsaetze

/-!
# Analogieverbot im Strafrecht (§ 1 Abs 1 StGB, Art 7 MRK)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Dokumentnummern: § 1 StGB `NOR12029542`, Art 7 MRK `NOR12016938`, § 5 StPO `NOR40181015`.
Rechtsprechung (RIS Justiz) am 10. Dezember 2026 abgefragt: `ris.py judikatur "StGB §1"` (alle 94 Rechtssätze, davon die zum Analogieverbot
gelesen), dazu VwGH `ris.py judikatur "ABGB §6"` (Verwaltungsstrafrecht). Zu Eingriffen im Strafverfahren am 23. Dezember 2026 auf der
RIS-Webseite gelesen: RS0088780, RS0105930 und RS0124162, Justiz zur Norm `StPO §5` (42 Treffer, 7 Rechtssätze mit Text) und nach den
Suchworten ‚Analogieverbot Grundrechtseingriff StPO‘ (3 Entscheidungen) und ‚Analogie Zwangsmaßnahme Beschuldigter‘ (1), VfGH (2), die
ErläutRV 25 BlgNR 22. GP (Strafprozessreformgesetz, parlament.gv.at), Zu § 5, S. 29 bis 31.

Zitate:
* **§ 1 Abs 1 StGB:** „Eine Strafe oder eine vorbeugende Maßnahme darf nur wegen einer Tat verhängt werden, die unter eine ausdrückliche
  gesetzliche Strafdrohung fällt und schon zur Zeit ihrer Begehung mit Strafe bedroht war.“
* **Art 7 Abs 1 MRK:** „Niemand kann wegen einer Handlung oder Unterlassung verurteilt werden, die zur Zeit ihrer Begehung nach inländischem
  oder internationalem Recht nicht strafbar war.“

## Rechtsprechung (nur Wortlaut der Rechtssätze; Zahl der Entscheidungen nach `Grundlagen.Rechtssatz`)

* **Keine Erweiterung zulasten:** OGH RS0008831 (4 Entscheidungen, Teil b): »Ein Gesetz darf niemals extensiv zum Nachteil eines
  Beschuldigten (Verurteilten) ausgelegt werden«. RS0107583 (1): »Durch Analogie oder Größenschluß kann nicht neues Strafrecht geschaffen
  werden, für Tatsachenfeststellungen gilt dies jedoch nicht.« VwGH (ECLI:AT:VWGH:2025:RA2024010068.L06, 1 Entscheidung, § 1 VStG): »Eine
  Ergänzung dieses Gesetzes durch Analogie oder jede andere Art von Lückenschließung (etwa durch Größenschluss) zum Nachteil des Täters
  ist untersagt.«
* **Wortsinn als Grenze:** RS0088691 (1): »Begrenzt - extensive Auslegung einer Strafbestimmung (das ist im Rahmen des äußerstmöglichen
  Wortsinnes der Norm) ist auch zum Nachteil des Täters zulässig, exzessiv - ausdehnende Interpretation (das ist über diese Grenze hinaus)
  in diese Richtung hin unzulässig«. RS0088977 (6): eine Auslegung über den Wortsinn hinaus »überschritte das strenge Gesetzlichkeitsprinzip
  des § 1 Abs 1 StGB«. VwGH (ECLI:AT:VWGH:2025:RA2024010068.L02, 1): »Im Verwaltungsstrafrecht bildet daher der äußerst mögliche Wortsinn die
  Grenze belastender Strafrechtsgewinnung«.
* **Was das Analogieverbot verbietet:** RS0075142 (2): Es sei »nur das Verbot einer Analogie zum Zwecke der Rechtsneuschaffung (insbesondere
  in malam partem) zu verstehen«.
* **Zugunsten des Täters:** RS0088796 (2): »Fall einer zugunsten des Täters zulässigen Analogie«; RS0064076 (1): eine den Täter privilegierende Rechtsanwendung sei »auch im Wege von Ähnlichkeitsschlüssen (Gesetzesanalogie) zulässig«.
* **Strafverfahrensrecht:** RS0088780 (9): »In bezug auf strafprozessuale Vorschriften ist die Schließung einer unbeabsichtigten
  Regelungslücke im Wege der Analogie generell zulässig.« RS0105930 (1): »Kein Analogieverbot im Strafverfahrensrecht.« Ob das auch für Eingriffe
  in Rechte des Beschuldigten (Zwangsmaßnahmen) gilt, sagen die beiden Sätze selbst nicht; die jüngste Entscheidung zu RS0088780 nimmt aber
  § 5 Abs 1 StPO aus.
* **Eingriffe in Rechte (§ 5 Abs 1 StPO):** OGH 14 Os 85/25v (7. Oktober 2025), Beisatz T3 zu RS0088780: »Abgesehen vom Fall des § 5 Abs 1
  erster Satz StPO.« Die Entscheidung selbst (Absatz 7) schreibt »erster Fall« und hält fest: »strafprozessuale Vorschriften – vom hier nicht
  relevanten Fall des § 5 Abs 1 erster Fall StPO abgesehen – zwar einer Analogie zugänglich sind« (14 Os 85/25v). Der Fall des § 5 war dort nicht
  zu entscheiden; ‚erster Fall‘ kann sich allein auf die Ausübung von Befugnissen beziehen, nicht auf die Beweisaufnahme. OLG Wien 32 Bs 135/21v (15. September 2021, zweite Instanz): »Aus dieser Bestimmung ist ein Analogieverbot für (für den
  Betroffenen nachteilige) Grundrechtseingriffe abzuleiten«. Das ist dort der Obersatz: Unter dieser Prämisse hätte das Gericht beim elektronisch
  überwachten Hausarrest keine Bedenken gegen eine Analogie gehabt und verneinte sie mangels Lücke (den dabei angeführten JAB 406 BlgNR 22. GP
  haben wir nicht gelesen). OGH 13 Os 83/08t (27. August 2008) nimmt ein solches Verbot nur an, um zu zeigen, dass
  es der Verwertung dort nicht entgegenstand (RS0124162). OGH RS0124164 (13 Os 83/08t): »Das aus Gründen der Beweistauglichkeit geltende
  Verhüllungsverbot des § 162 StPO betrifft nur Zeugen, die Vorschrift des § 5 Abs 1 erster Satz StPO steht seiner Ausdehnung auf Angeklagte
  entgegen.« OGH 12 Os 93/14i (5. März 2015) spricht vom »Analogieverbot des § 5 StPO«, das der dort beurteilten Auslegung nicht entgegenstand.
* **§ 5 Abs 1 Satz 1 StPO** (`StPO.Verfahrensgrundsaetze.eingriffZulaessig`): „Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen bei der
  Ausübung von Befugnissen und bei der Aufnahme von Beweisen nur soweit in Rechte von Personen eingreifen, als dies gesetzlich ausdrücklich
  vorgesehen und zur Aufgabenerfüllung erforderlich ist.“
* **Materialien** (ErläutRV 25 BlgNR 22. GP, Zu § 5, S. 31): ‚dass im Rahmen von Ermittlungen nur dann in Rechte von Personen eingegriffen
  werden darf, wenn hiefür eine ausdrückliche gesetzliche Grundlage besteht‘.
* **Nicht Strafrecht im engeren Sinn:** RS0088744 (1): Zulässigkeit der Analogie auch zum Nachteil des Täters, »soweit diese nicht materielles Strafrecht
  (sondern bloß einen Adhäsionsanspruch, hier: § 24 (3) PresseG …) betrifft« (nicht modelliert).

## Was modelliert ist

* **`strafbar`:** Eine Tat ist unter einer Lesart strafbar, wenn die Lesart sie erfasst **und** sie im äußersten möglichen Wortsinn der
  Strafbestimmung liegt (`Auslegung.Rahmen`). Das ist die Übersetzung von „ausdrückliche gesetzliche Strafdrohung“ als Wortsinngrenze; sie stützt sich für
  das StGB auf RS0088691 und RS0088977 (der VwGH-Satz betrifft § 1 VStG, siehe „Nicht modelliert“); **eine Modellentscheidung**, kein Wortlaut des § 1 StGB.
  Die Rechtssätze sagen nur, dass die Auslegung über den Wortsinn hinaus das Gesetzlichkeitsprinzip überschritte; sie sagen nicht, dass alles
  innerhalb des äußersten Wortsinns strafbar sei: Die Lesart `l` entscheidet, was innerhalb erfasst ist.
* **Hauptsatz `analogie_nicht_strafbegruendend`:** Die Menge der strafbaren Fälle unter der analog erweiterten Lesart ist dieselbe wie unter
  der Ausgangslesart. Die Analogie begründet im Modell keine Strafbarkeit.
* **`Gebiet`, `analogieZuLasten`:** Zulasten des Täters verboten im materiellen Strafrecht und, nach dem VwGH mit einer Entscheidung, im
  Verwaltungsstrafrecht; im Strafverfahrensrecht erlaubt (RS0088780), außer für Eingriffe in Rechte von Personen (§ 5 Abs 1 Satz 1 StPO,
  `Gebiet.strafverfahrenEingriff`).
* **`befugnisVorgesehen`:** ‚Gesetzlich ausdrücklich vorgesehen‘ als Lesart: Die Befugnisnorm erfasst den Fall, und er liegt im äußersten
  möglichen Wortsinn (dieselbe Übersetzung wie bei `strafbar`; eine Modellentscheidung, kein Wortlaut des § 5).
* **`analogieZuGunsten`, `strafbarEntlastet`:** Zugunsten des Täters nur so weit, wie Rechtssätze es belegen (RS0088796 mit 2, RS0064076 mit 1
  Entscheidung): `erlaubt` bei erreichter Schwelle, sonst `offen`, nie `verboten`.
* **`strafeZulaessig`:** § 1 Abs 1 verlangt zusätzlich, dass die Tat schon zur Zeit der Begehung mit Strafe bedroht war (Parameter).

## Befunde

* **Eine Analogie macht nichts strafbar** (`analogie_nicht_strafbegruendend`, `analogiefall_nie_strafbar`): Jeder Fall, den nur die Analogie
  erfasst, liegt außerhalb des äußersten Wortsinns und ist deshalb im Modell nicht strafbar. **Annahmen:** die Wortsinngrenze als Übersetzung
  der „ausdrückliche gesetzliche Strafdrohung“ (siehe oben) und die Lage (`Auslegung.Lage`) als Parameter.
* **Die Auslegung darf bis zur Wortsinngrenze erweitern** (`extensive_auslegung_beispiel`): Ein Fall zwischen üblichem und äußerstem Wortsinn ist
  unter der erweiterten Lesart strafbar, unter der üblichen nicht. Das ist der Unterschied zu RS0008831 („niemals extensiv“), den RS0088691
  auflöst: „begrenzt“ extensiv ist zulässig. Beide Rechtssätze stehen im RIS; sie stimmen nur zusammen, wenn „extensiv“ in RS0008831 die Grenze
  überschreitet; das Modell folgt RS0088691.
* **Zugunsten des Täters hängt an der Schwelle** (`zugunsten_schwelle`, `entlastung_nie_belastend`, `entlastung_ohne_beleg_wirkungslos`): Mit
  der Schwelle 2 ist die Analogie zugunsten belegt, mit 3 nicht (RS0088796 hat 2 Entscheidungen); eine Entlastung macht nie jemanden
  strafbar, den die Ausgangslesart nicht erfasst hätte.
* **Im Strafverfahren gilt das Verbot nicht für Verfahrensvorschriften, wohl aber für Eingriffe** (`strafverfahren_analogie_erlaubt`,
  `eingriff_analogie_verboten`, `materiell_und_verwaltungsstraf_verboten`).
* **Eine Analogie schafft keine Befugnis zum Eingriff** (`analogie_gibt_keine_befugnis`, `analogiefall_eingriff_ausgeschlossen`): Ein Fall, den
  nur die Analogie erfasst, ist nicht ‚ausdrücklich vorgesehen‘; der Eingriff ist nach § 5 Abs 1 Satz 1 ausgeschlossen, ob er erforderlich wäre
  oder nicht. **Annahme:** die Wortsinngrenze als Übersetzung von ‚ausdrücklich vorgesehen‘ (`befugnisVorgesehen`).

## Spannungen

### „Niemals extensiv zum Nachteil“ (RS0008831) gegen „begrenzt extensiv ist zulässig“ (RS0088691)
**Art:** Höchstgericht

**Wortlaut:** § 1 Abs 1 StGB: „Eine Strafe oder eine vorbeugende Maßnahme darf nur wegen einer Tat verhängt werden, die unter eine ausdrückliche gesetzliche Strafdrohung fällt und schon zur Zeit ihrer Begehung mit Strafe bedroht war.“ (`NOR12029542`)

**Rechtsprechung:** OGH RS0008831 (4 Entscheidungen, Teil b): „Ein Gesetz darf niemals extensiv zum Nachteil eines Beschuldigten (Verurteilten) ausgelegt werden“; OGH RS0088691 (1 Entscheidung): „Begrenzt - extensive Auslegung einer Strafbestimmung (das ist im Rahmen des äußerstmöglichen Wortsinnes der Norm) ist auch zum Nachteil des Täters zulässig, exzessiv - ausdehnende Interpretation (das ist über diese Grenze hinaus) in diese Richtung hin unzulässig“.

**Modell:** folgt RS0088691 (`strafbar`: erfasst und im äußersten Wortsinn); `extensive_auslegung_beispiel` zeigt einen Fall, der unter der üblichen Lesart nicht, unter der äußersten strafbar ist. Folgte das Modell RS0008831 wörtlich, wäre nur die übliche Lesart zulässig.

### »Kein Analogieverbot im Strafverfahrensrecht« (RS0105930) gegen ‚gesetzlich ausdrücklich vorgesehen‘ (§ 5 Abs 1 StPO)
**Art:** Einschränkung

**Wortlaut:** § 5 Abs 1 Satz 1 StPO: „Kriminalpolizei, Staatsanwaltschaft und Gericht dürfen bei der Ausübung von Befugnissen und bei der Aufnahme von Beweisen nur soweit in Rechte von Personen eingreifen, als dies gesetzlich ausdrücklich vorgesehen und zur Aufgabenerfüllung erforderlich ist.“ (`NOR40181015`)

**Rechtsprechung:** OGH RS0105930 (15 Os 155/96, 7. November 1996, vor der Geltung des § 5 in dieser Gestalt): »Kein Analogieverbot im Strafverfahrensrecht.« OGH 14 Os 85/25v (7. Oktober 2025), Beisatz T3 zu RS0088780: »Abgesehen vom Fall des § 5 Abs 1 erster Satz StPO.« Vor § 5 in der heutigen Gestalt ergangen und auf der anderen Seite: Beisatz T1 zu RS0088780 (12 Os 71/91): »Nicht nur zugunsten, sondern auch zum Nachteil des Beschuldigten (Angeklagten).«; die Entscheidung 15 Os 155/96 wies den Einwand des Analogieverbots bei einem Kautionsverfall zurück.

**Modell:** führt Eingriffe als eigenes Gebiet (`Gebiet.strafverfahrenEingriff`); `eingriff_analogie_verboten` und `strafverfahren_analogie_erlaubt` zeigen den Unterschied.

## Geltungsbeginn

§ 5 Abs 1 StPO stammt aus dem Strafprozessreformgesetz, BGBl. I Nr. 19/2004, in Kraft seit 1. Jänner 2008 (§ 514 Abs 1 StPO, siehe
`StPO.KraftTretenDaten`). `Gebiet.strafverfahrenEingriff` hat keine Zeiteingabe und meint Eingriffe nach dieser Rechtslage; für Verfahren, in
denen nach den Übergangsregeln (§ 516 Abs 1 StPO) noch die früheren Bestimmungen anzuwenden sind, sagt das Modell nichts.

## Nicht modelliert

* Ob Beweise, die ohne ausdrückliche Regelung gewonnen wurden, verwertet werden dürfen: Nach RS0124162 steht selbst ein angenommenes
  Analogieverbot der Verwertung nicht entgegen, solange nicht gerade in der Vorführung ein Grundrechtseingriff liegt.
* Die Analogie zum Vorteil des Betroffenen bei Eingriffen: Das Modell sagt dazu nichts. Die Richtung (‚nachteilig‘) nennt ausdrücklich nur das
  OLG Wien.
* Das Rückwirkungsverbot und der Günstigkeitsvergleich (§ 1 Abs 2, § 61 StGB): andere Frage, nicht Analogie.
* Ob der VwGH-Satz zu § 1 VStG ins Strafrecht des StGB übertragen werden darf, und umgekehrt: Der Wortlaut des Rechtssatzes betrifft § 1 Abs 1 VStG
  (eine Entscheidung); für das StGB tragen RS0008831, RS0107583, RS0088691, RS0088977 und § 1 Abs 1 selbst.
* Was „zugunsten“ im Einzelfall heißt (Entlastung, Privilegierung, Strafaufhebung): `strafbarEntlastet` nimmt eine Fallgruppe als Parameter.
* Der Unterschied zwischen Tatsachenfeststellung und Rechtsfortbildung (RS0107583, zweiter Halbsatz).
* Das Verhältnis von Art 7 MRK und § 1 StGB über das Zitat hinaus; der Rechtssatz RS0075142 nennt beide, mehr ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 StGB, Art 7 Abs 1 MRK, § 5 Abs 1 StPO, OGH RS0008831, RS0107583, RS0088691, RS0088977, RS0088796, RS0088780, 14 Os 85/25v, VwGH Ra 2024/01/0068 | `analogie_nicht_strafbegruendend`, `analogiefall_eingriff_ausgeschlossen`, `analogiefall_nie_strafbar`, `zugunsten_schwelle`, `entlastung_ohne_beleg_wirkungslos`

namespace AustrianLawLean.StGB.Analogieverbot

open AustrianLawLean.ABGB.Auslegung
open AustrianLawLean.Grundlagen.Rechtssatz (Rechtssatz belegt)

/-- § 1 Abs 1 StGB: Strafbar ist eine Tat unter einer Lesart, wenn die Lesart sie erfasst und sie im äußersten möglichen Wortsinn der
    Strafbestimmung liegt („ausdrückliche gesetzliche Strafdrohung“; Modellentscheidung nach RS0088691, RS0088977). -/
def strafbar {α : Type} (r : Rahmen α) (l : Lesart α) (x : α) : Bool := l.erfasst x && r.aeusserst.erfasst x

/-- § 1 Abs 1 StGB: Eine Strafe ist zulässig, wenn die Tat strafbar ist und schon zur Zeit der Begehung mit Strafe bedroht war
    (Parameter „zurTatzeit“). -/
def strafeZulaessig {α : Type} (r : Rahmen α) (l : Lesart α) (zurTatzeit : Bool) (x : α) : Bool := strafbar r l x && zurTatzeit

/-- **Satz (ausgewiesen: strafbar liegt im Wortsinn):** Was strafbar ist, liegt im äußersten möglichen Wortsinn. -/
theorem strafbar_im_wortsinn {α : Type} (r : Rahmen α) (l : Lesart α) (x : α) (h : strafbar r l x = true) :
    r.aeusserst.erfasst x = true := by
  simp only [strafbar, Bool.and_eq_true] at h
  exact h.2

/-- **Hauptsatz (Analogie begründet keine Strafbarkeit):** Die strafbaren Fälle unter der analog erweiterten Lesart sind genau die unter
    der Ausgangslesart. Annahme: die Lage (Rahmen, Planwidrigkeit, Vergleichbarkeit) ist Parameter. -/
theorem analogie_nicht_strafbegruendend {α : Type} (l : Lage α) (w : Lesart α) (x : α) :
    strafbar l.rahmen (l.mitAnalogie w) x = strafbar l.rahmen w x := by
  cases ha : l.rahmen.aeusserst.erfasst x
  · simp [strafbar, ha]
  · have hn : l.behandlung x ≠ .analogie := fun h => by
      have := ((behandlung_analogie_iff l x).1 h).1
      simp_all
    simp [strafbar, ha, Lage.mitAnalogie, hn]

/-- **Satz (Analogiefall nie strafbar):** Ein Fall, für den Analogie geboten wäre, ist unter keiner analog erweiterten Lesart strafbar,
    auch wenn die Analogie ihn erfasst. -/
theorem analogiefall_nie_strafbar {α : Type} (l : Lage α) (w : Lesart α) (x : α) (h : l.behandlung x = .analogie) :
    (l.mitAnalogie w).erfasst x = true ∧ strafbar l.rahmen (l.mitAnalogie w) x = false := by
  have hn := ((behandlung_analogie_iff l x).1 h).1
  refine ⟨by simp [Lage.mitAnalogie, h], ?_⟩
  simp [strafbar, hn]

/-- **Satz (Monotonie der Strafbarkeit; ausgewiesen: entfaltet `strafbar`):** Ist `a` enger als `b` (derselbe Rahmen), dann ist alles, was unter `a`
    strafbar ist, auch unter `b` strafbar: Die engere Lesart straft nie mehr als die weitere. -/
theorem strafbar_monoton {α : Type} (r : Rahmen α) {a b : Lesart α} (h : a.enger b) (x : α)
    (hx : strafbar r a x = true) : strafbar r b x = true := by
  simp only [strafbar, Bool.and_eq_true] at hx ⊢
  exact ⟨h x hx.1, hx.2⟩

/-- Das Rechtsgebiet, in dem die Analogie in Frage steht. -/
inductive Gebiet where
  /-- Materielles Strafrecht (StGB und strafrechtliche Nebengesetze): § 1 Abs 1 StGB. -/
  | materiellesStrafrecht
  /-- Verwaltungsstrafrecht: VwGH zu § 1 VStG (eine Entscheidung). -/
  | verwaltungsstrafrecht
  /-- Strafverfahrensrecht ohne Eingriff in Rechte von Personen: RS0088780. -/
  | strafverfahren
  /-- Eingriff in Rechte von Personen im Strafverfahren: § 5 Abs 1 Satz 1 StPO, Beisatz T3 zu RS0088780 (14 Os 85/25v). -/
  | strafverfahrenEingriff
  deriving DecidableEq, Repr

/-- Zulässigkeit der Analogie. `offen` heißt: kein Rechtssatz im Lesestand entscheidet es. -/
inductive Zulaessig where
  /-- Verboten. -/
  | verboten
  /-- Erlaubt. -/
  | erlaubt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Analogie zulasten des Täters oder Betroffenen: verboten im materiellen Strafrecht (§ 1 Abs 1 StGB, RS0008831, RS0107583), im
    Verwaltungsstrafrecht (VwGH, eine Entscheidung) und bei Eingriffen im Strafverfahren (§ 5 Abs 1 Satz 1 StPO; 14 Os 85/25v, OLG Wien
    32 Bs 135/21v), sonst erlaubt
    im Strafverfahrensrecht (RS0088780 mit 9, RS0105930 mit 1 Entscheidung). -/
def analogieZuLasten : Gebiet → Zulaessig
  | .materiellesStrafrecht => .verboten
  | .verwaltungsstrafrecht => .verboten
  | .strafverfahren => .erlaubt
  | .strafverfahrenEingriff => .verboten

/-- **Satz (Verbot im Strafrecht):** Im materiellen Strafrecht und im Verwaltungsstrafrecht ist die Analogie zulasten verboten; zum
    Strafverfahren siehe `strafverfahren_analogie_erlaubt` und `eingriff_analogie_verboten`. Ausgewiesen: Folgt aus `analogieZuLasten`. -/
theorem materiell_und_verwaltungsstraf_verboten :
    analogieZuLasten .materiellesStrafrecht = .verboten ∧ analogieZuLasten .verwaltungsstrafrecht = .verboten := ⟨rfl, rfl⟩

/-- Ausgewiesen: Im Strafverfahrensrecht ist die Analogie ohne Eingriff in Rechte erlaubt (RS0088780). -/
theorem strafverfahren_analogie_erlaubt : analogieZuLasten .strafverfahren = .erlaubt := rfl

/-- Ausgewiesen: Bei Eingriffen in Rechte ist die Analogie zulasten verboten (§ 5 Abs 1 Satz 1 StPO; 14 Os 85/25v nimmt diesen Fall von der
    Analogie aus; zur Richtung ‚nachteilig‘ OLG Wien 32 Bs 135/21v). -/
theorem eingriff_analogie_verboten : analogieZuLasten .strafverfahrenEingriff = .verboten := rfl

/-! ## § 5 Abs 1 StPO: Eine Analogie schafft keine Befugnis -/

open AustrianLawLean.StPO.Verfahrensgrundsaetze (eingriffZulaessig)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- ‚Gesetzlich ausdrücklich vorgesehen‘ (§ 5 Abs 1 Satz 1 StPO) als Lesart: Die Befugnisnorm, gelesen als `b`, erfasst den Fall, und er
    liegt im äußersten möglichen Wortsinn. Das ist die weiteste Lesart mit Wortsinngrenze; ‚ausdrücklich‘ kann enger zu verstehen sein. -/
def befugnisVorgesehen {α : Type} (r : Rahmen α) (b : Lesart α) (x : α) : Bool := b.erfasst x && r.aeusserst.erfasst x

/-- **Satz (Analogie ändert die Befugnis nicht; ausgewiesen: folgt aus `analogie_nicht_strafbegruendend`):** Ob ein Eingriff nach § 5 Abs 1 Satz 1 StPO ausgeschlossen ist, hängt im Modell nicht davon
    ab, ob die Befugnisnorm analog erweitert wird. -/
theorem analogie_gibt_keine_befugnis {α : Type} (l : Lage α) (b : Lesart α) (x : α) (erforderlich : Bool) :
    eingriffZulaessig (befugnisVorgesehen l.rahmen (l.mitAnalogie b) x) erforderlich =
      eingriffZulaessig (befugnisVorgesehen l.rahmen b x) erforderlich :=
  congrArg (eingriffZulaessig · erforderlich) (analogie_nicht_strafbegruendend l b x)

/-- **Satz (Analogiefall):** Ein Fall, den nur die Analogie erfasst, trägt keinen Eingriff, auch wenn der Eingriff erforderlich wäre. -/
theorem analogiefall_eingriff_ausgeschlossen {α : Type} (l : Lage α) (b : Lesart α) (x : α) (h : l.behandlung x = .analogie)
    (erforderlich : Bool) :
    (l.mitAnalogie b).erfasst x = true ∧
    eingriffZulaessig (befugnisVorgesehen l.rahmen (l.mitAnalogie b) x) erforderlich = .ausgeschlossen := by
  have hg : befugnisVorgesehen l.rahmen (l.mitAnalogie b) x = false := (analogiefall_nie_strafbar l b x h).2
  refine ⟨(analogiefall_nie_strafbar l b x h).1, ?_⟩
  rw [hg]; rfl

/-- Die Rechtssätze, die eine Analogie zugunsten des Täters belegen: RS0088796 (2 Entscheidungen) und RS0064076 (1). -/
def zugunstenBelege : List Rechtssatz := [rs0088796, rs0064076]

/-- Analogie zugunsten des Täters: erlaubt, wenn ein Rechtssatz die Schwelle erreicht, sonst `offen`, nie `verboten` (RS0075142: Verbot nur
    der Analogie zur Rechtsneuschaffung). -/
def analogieZuGunsten (schwelle : Nat) : Zulaessig := if belegt schwelle zugunstenBelege then .erlaubt else .offen

/-- **Satz (Grenze beidseitig):** Mit der Schwelle 2 ist die Analogie zugunsten des Täters belegt (RS0088796), mit 3 ist sie `offen`. -/
theorem zugunsten_schwelle : analogieZuGunsten 2 = .erlaubt ∧ analogieZuGunsten 3 = .offen := by decide

/-- **Satz (zugunsten nie verboten; ausgewiesen: entfaltet `analogieZuGunsten`):** Das Modell verbietet die Analogie zugunsten des Täters nie. -/
theorem zugunsten_nie_verboten (schwelle : Nat) : analogieZuGunsten schwelle ≠ .verboten := by
  unfold analogieZuGunsten; split <;> simp

/-- Strafbar unter einer Lesart mit Entlastung: Eine Fallgruppe (Parameter) wird per Analogie zugunsten ausgenommen, wenn die Analogie
    zugunsten bei der Schwelle erlaubt ist. -/
def strafbarEntlastet {α : Type} (r : Rahmen α) (l : Lesart α) (schwelle : Nat) (gruppe : α → Bool) (x : α) : Bool :=
  strafbar r l x && !(decide (analogieZuGunsten schwelle = .erlaubt) && gruppe x)

/-- **Satz (Entlastung macht nie strafbar; ausgewiesen: entfaltet `strafbarEntlastet`):** Wer unter der Entlastung strafbar ist, war es auch ohne. -/
theorem entlastung_nie_belastend {α : Type} (r : Rahmen α) (l : Lesart α) (s : Nat) (g : α → Bool) (x : α)
    (h : strafbarEntlastet r l s g x = true) : strafbar r l x = true := by
  simp only [strafbarEntlastet, Bool.and_eq_true] at h
  exact h.1

/-- **Satz (ohne Beleg wirkungslos; ausgewiesen: entfaltet `strafbarEntlastet`):** Ist die Analogie zugunsten nicht belegt, ändert die Entlastung nichts. -/
theorem entlastung_ohne_beleg_wirkungslos {α : Type} (r : Rahmen α) (l : Lesart α) (s : Nat) (g : α → Bool) (x : α)
    (h : analogieZuGunsten s = .offen) : strafbarEntlastet r l s g x = strafbar r l x := by
  simp [strafbarEntlastet, h]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel mit der Lage aus `Auslegung`: Fall 2 liegt zwischen üblichem und äußerstem Wortsinn, Fall 3 ist ein Analogiefall. Der `Bereich` der Lage
    (`privatrecht`) spielt hier keine Rolle, weil nur erwiesene Planwidrigkeit vorkommt; das Beispiel steht für jede Strafbestimmung. -/
def lageStrafrecht : Lage (Fin 7) := lageBsp .privatrecht

/-- Nicht-Leerheit von `analogie_nicht_strafbegruendend` und `analogiefall_nie_strafbar`: Fall 3 wird von der Analogie erfasst und ist
    nicht strafbar; die strafbaren Fälle bleiben 0, 1 (und 2 unter der extensiven Lesart). -/
theorem analogie_beispiel :
    (lageStrafrecht.mitAnalogie rahmenBsp.ueblich).erfasst 3 = true ∧
    strafbar rahmenBsp (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 3 = false ∧
    strafbar rahmenBsp (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 1 = true := by decide

/-- Nicht-Leerheit von `analogie_gibt_keine_befugnis` und `analogiefall_eingriff_ausgeschlossen`: Fall 3 erfasst nur die Analogie, der
    erforderliche Eingriff bleibt ausgeschlossen; Fall 1 liegt im Wortsinn, dort sagt Satz 1 allein nichts (die Befugnisnorm entscheidet). -/
theorem eingriff_beispiel :
    lageStrafrecht.behandlung 3 = .analogie ∧
    eingriffZulaessig (befugnisVorgesehen lageStrafrecht.rahmen (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 3) true = .ausgeschlossen ∧
    eingriffZulaessig (befugnisVorgesehen lageStrafrecht.rahmen (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 1) true = .nichtGeregelt ∧
    eingriffZulaessig (befugnisVorgesehen lageStrafrecht.rahmen (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 1) false = .ausgeschlossen := by
  decide

/-- Nicht-Leerheit von `strafbar_monoton` und Befund „Auslegung bis zur Grenze“: Fall 2 ist unter der üblichen Lesart nicht, unter der
    extensiven (äußerster Wortsinn) strafbar. -/
theorem extensive_auslegung_beispiel :
    strafbar rahmenBsp rahmenBsp.ueblich 2 = false ∧ strafbar rahmenBsp rahmenBsp.aeusserst 2 = true ∧
    rahmenBsp.ueblich.enger rahmenBsp.aeusserst := by decide

/-- Nicht-Leerheit von `strafeZulaessig`: ohne Strafdrohung zur Tatzeit keine Strafe, auch wenn die Tat strafbar ist. -/
example : strafeZulaessig rahmenBsp rahmenBsp.ueblich true 1 = true ∧ strafeZulaessig rahmenBsp rahmenBsp.ueblich false 1 = false := by decide

/-- Nicht-Leerheit von `entlastung_ohne_beleg_wirkungslos` und `entlastung_nie_belastend`: Mit Schwelle 2 wirkt die Entlastung der Gruppe {1},
    mit Schwelle 3 nicht. -/
theorem entlastung_beispiel :
    strafbarEntlastet rahmenBsp rahmenBsp.ueblich 2 (fun x => decide (x.val = 1)) 1 = false ∧
    strafbarEntlastet rahmenBsp rahmenBsp.ueblich 3 (fun x => decide (x.val = 1)) 1 = true ∧
    strafbarEntlastet rahmenBsp rahmenBsp.ueblich 2 (fun x => decide (x.val = 1)) 0 = true := by decide

end AustrianLawLean.StGB.Analogieverbot
