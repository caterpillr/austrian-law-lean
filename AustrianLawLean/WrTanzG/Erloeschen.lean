import AustrianLawLean.WrTanzG.Betrieb

/-!
# Wiener Tanzschulgesetz 1996: Erlöschen und Entziehung der Befugnis, Geschäftsführerwiderruf, Unterrichtsstätte und Straftatbestände

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 28. Dezember 2026 (LGBl. Nr. 12/1997 in der Fassung LGBl. Nr. 40/2024).
Ergänzt `WrTanzG.Betrieb`; die dortigen Regeln (Zuverlässigkeit, Geschäftsführung, Drei-Jahres-Frist, Strafrahmen) werden verwendet.

Zitate (Dokumentnummern `LWI…`):
* **§ 10 Abs 4** (`LWI40017094`): „Die Bestellung der Geschäftsführerin bzw. des Geschäftsführers ist durch die Behörde zu widerrufen, wenn die
  Voraussetzungen des § 12 Abs. 2 vorliegen und deren bzw. dessen Verantwortungsbereich zuzurechnen sind.“
* **§ 11 Abs 1, 4** (`LWI40017095`, Auszug): „Der Anzeige ist der Nachweis über die Eignung der Unterrichtsstätte gemäß § 14 anzuschließen.“ und
  „Der Nachweis gemäß Abs. 1 ist nicht erforderlich, sofern für den neuen Standort eine entsprechende Betriebsanlagengenehmigung“.
* **§ 12 Abs 1** (`LWI40017096`, Auszug): „bei natürlichen Personen mit dem Tod der bzw. des Tanzlehrbefugten, im Falle von Fortführungen gemäß § 13
  mit Endigung oder Zurücklegung des Fortführungsrechtes“.
* **§ 12 Abs 2 Z 4** (`LWI40017096`, Auszug): „sich trotz wiederholter Bestrafung gemäß § 29 Abs. 2 Z 3 einer Geschäftsführerin bzw. eines
  Geschäftsführers (§ 10) bedient“.
* **§ 12 Abs 2 Z 5** (`LWI40017096`, Auszug): „wesentliche Mängel in der Unterrichtsstätte trotz behördlicher Aufforderung nicht behebt“.
* **§ 14 Abs 1** (`LWI40017098`, Auszug): „Sie muss örtlich bestimmt, ortsfest und für die Behörde jederzeit zugänglich sein.“
* **§ 14 Abs 3** (`LWI40017098`, Auszug): „Soll die Unterrichtsstätte dem Tanzunterricht für Personen mit Rollstuhl dienen, muss die
  uneingeschränkte Barrierefreiheit gewährleistet sein.“
* **§ 14 Abs 4** (`LWI40017098`, Auszug): „In den für Besucherinnen und Besucher zugänglichen Räumlichkeiten oder Zelten von Unterrichtsstätten gilt
  Rauchverbot.“
* **§ 15** (`LWI40017100`, Auszug): „welche die in § 18 Abs. 1 Wiener Veranstaltungsgesetz 2020, LGBl. Nr. 53/2020 idgF genannten Interessen
  beeinträchtigen können“.
* **§ 29 Abs 1 Z 1** (`LWI40017104`, Auszug): „wer Tanzunterricht ohne Tanzlehrbefugnis (§ 2), ohne rechtswirksam erlangtes Fortführungsrecht“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wie in `WrTanzG.Betrieb`: vor dem 5. März 2025 (§ 32 Abs 3, LGBl. Nr. 40/2024) antworten die Funktionen mit `none`; die frühere Fassung ist nicht
modelliert. Für am 5. März 2025 anhängige Verfahren gilt sie weiter (§ 31 Abs 4, `WrTanzG.Betrieb.verfahrenAltesRecht`).

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur --suchworte Tanzschule` (Justiz: 5 Treffer; LVwG: 13 Treffer, die 10 gezeigten zu anderen
Gesetzen) und `--suchworte Tanzlehrer --gericht Vwgh` (1 Treffer: VwGH 2013/02/0175 zum NÖ Veranstaltungsgesetz 2007). Zu den modellierten Stellen wurde keine Entscheidung gefunden. Die Modelle sind aus dem Wortlaut
gebildet.

## Befunde

* **Sieben Entziehungsgründe nebeneinander (`wr_entziehung_beispiele`):** Jeder Grund des § 12 Abs 2 und 3 genügt für sich; die Ausnahmen der
  Abs 4 und 5 (`WrTanzG.Betrieb.absehenZulaessig`, `zeitweiseUntersagbar`) kommen erst danach.
* **Tod beendet die Befugnis nicht immer (`wr_erloeschen_tod`):** Wird nach § 13 fortgeführt, erlischt sie erst mit dem Fortführungsrecht.
* **Strafen auf zwei Stufen (`wr_stufe_hoeher`):** Unterricht ohne Befugnis und in einer nicht geeigneten Stätte kostet bis 3 500 Euro, die
  Verstöße des Abs 2 (etwa Rauchen) bis 2 100 Euro.

**Annahmen und Lesarten:**
* *Lesart (§ 12 Abs 2 Z 1):* Fehlt der natürlichen Person eine Voraussetzung nach Z 1, 2 oder 4 des § 3, genügt ein bestellter Geschäftsführer
  (`WrTanzG.Betrieb.entziehungsgrundWegenPerson`).
* *Lesart (§ 12 Abs 2 Z 4):* „wiederholt“ heißt mindestens zwei Bestrafungen.
* *Lesart (§ 29 Abs 1 Z 1, zweiter Fall):* Die Fortführung ist nur rechtswirksam erlangt, wenn sie angezeigt und nicht untersagt ist.

## Nicht modelliert

§ 11 Abs 2 (Stellungnahme der Wirtschaftskammer), § 14 Abs 2 außer der Behördenfrist (Antragsbeilagen), § 14 Abs 3 außer der Barrierefreiheit
(Verweis auf das Veranstaltungsgesetz, Höchstzahl der Personen), § 15a (Auflagen: Ermessen nach Stand der Technik), § 28 (Zuständigkeit), § 30
(Daten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 12, 14, 15, 29 Wiener Tanzschulgesetz 1996 | `wr_entziehung_beispiele`, `wr_erloeschen_tod`, `wr_stufe_hoeher`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrTanzG.Betrieb

namespace AustrianLawLean.WrTanzG.Erloeschen

/-! ## Entziehung (§ 12 Abs 2 und 3) -/

/-- Die Tatsachen, aus denen die Entziehungsgründe des § 12 Abs 2 und 3 folgen. -/
structure Lage where
  /-- Natürliche Person, der eine Voraussetzung des § 3 Z 1, 2 oder 4 fehlt, ohne Geschäftsführer (Z 1). -/
  voraussetzungFehltOhneGf : Bool
  /-- Natürliche Person, die nicht mehr zuverlässig ist (Z 2). -/
  unzuverlaessig : Bool
  /-- Juristische Person oder eingetragene Personengesellschaft, bei der der Ausschluss des § 4 Abs 3 zutrifft (Z 3). -/
  traegerAusgeschlossen : Bool
  /-- Bestrafungen nach § 29 Abs 2 Z 3 (Einsatz eines ungeeigneten Geschäftsführers). -/
  bestrafungenGf : Nat
  /-- Die Person wird trotzdem noch als Geschäftsführer eingesetzt (Z 4). -/
  ungeeigneterGfImEinsatz : Bool
  /-- Wesentliche Mängel der Unterrichtsstätte (Wertung, Z 5). -/
  wesentlicheMaengel : Wertung
  /-- Die Behörde hat zur Behebung aufgefordert, und es wurde nicht behoben (Z 5). -/
  trotzAufforderungNichtBehoben : Bool
  /-- Drei Jahre ohne Ausübung (Z 6), siehe `WrTanzG.Betrieb.nichtAusgeuebt`. -/
  nichtAusgeuebtDreiJahre : Wertung
  /-- Bestrafungen nach diesem Gesetz (Abs 3). -/
  bestrafungen : Nat
  /-- Weiteres vorschriftswidriges Verhalten ist zu befürchten (Abs 3). -/
  befuerchtung : Wertung
  deriving Repr

/-- Eine Lage ohne jeden Grund. -/
def unauffaellig : Lage :=
  { voraussetzungFehltOhneGf := false, unzuverlaessig := false, traegerAusgeschlossen := false, bestrafungenGf := 0,
    ungeeigneterGfImEinsatz := false, wesentlicheMaengel := .nein, trotzAufforderungNichtBehoben := false, nichtAusgeuebtDreiJahre := .nein,
    bestrafungen := 0, befuerchtung := .nein }

/-- Ob der einzelne Grund vorliegt. -/
def grundLiegtVor (l : Lage) : Betrieb.Grund → Wertung
  | .z1 => Wertung.ofBool l.voraussetzungFehltOhneGf
  | .z2 => Wertung.ofBool l.unzuverlaessig
  | .z3 => Wertung.ofBool l.traegerAusgeschlossen
  | .z4 => Wertung.ofBool (decide (2 ≤ l.bestrafungenGf) && l.ungeeigneterGfImEinsatz)
  | .z5 => Wertung.und l.wesentlicheMaengel (Wertung.ofBool l.trotzAufforderungNichtBehoben)
  | .z6 => l.nichtAusgeuebtDreiJahre
  | .abs3 => Wertung.und (Wertung.ofBool (decide (2 ≤ l.bestrafungen))) l.befuerchtung

/-- § 12 Abs 2 und 3: Liegt ein Entziehungsgrund vor? Ein Grund genügt. Das Absehen (Abs 4, Insolvenz) und die zeitweise Untersagung (Abs 5)
kommen danach (`WrTanzG.Betrieb.absehenZulaessig`, `zeitweiseUntersagbar`). -/
def entziehungsgrundVorliegt (stichtag : Datum) (l : Lage) : Option Wertung :=
  inFassung stichtag <|
    [Betrieb.Grund.z1, .z2, .z3, .z4, .z5, .z6, .abs3].foldl (fun w g => Wertung.oder w (grundLiegtVor l g)) .nein

/-- Jeder Grund genügt für sich; Z 4 braucht zwei Bestrafungen und den weiteren Einsatz, Z 5 Mängel und Nichtbehebung, Abs 3 zwei Bestrafungen
und die Befürchtung. -/
theorem wr_entziehung_beispiele :
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ unauffaellig = some .nein ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with voraussetzungFehltOhneGf := true } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with unzuverlaessig := true } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with traegerAusgeschlossen := true } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungenGf := 2, ungeeigneterGfImEinsatz := true } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungenGf := 1, ungeeigneterGfImEinsatz := true } = some .nein ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungenGf := 2 } = some .nein ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .ja, trotzAufforderungNichtBehoben := true } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .offen, trotzAufforderungNichtBehoben := true } = some .offen ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .ja } = some .nein ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with nichtAusgeuebtDreiJahre := .ja } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungen := 2, befuerchtung := .ja } = some .ja ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungen := 1, befuerchtung := .ja } = some .nein ∧
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with bestrafungen := 2, befuerchtung := .nein } = some .nein ∧
    entziehungsgrundVorliegt ⟨2025, 3, 4⟩ unauffaellig = none := by decide

/-- § 10 Abs 4: Die Bestellung der Geschäftsführung ist zu widerrufen, wenn ein Grund des § 12 Abs 2 vorliegt und ihrem Verantwortungsbereich
zuzurechnen ist. Die Gründe des Abs 3 nennt § 10 Abs 4 nicht. Z 1 des § 12 Abs 2 setzt voraus, dass keine Geschäftsführung bestellt ist, und kann
daher keinen Widerruf tragen. -/
def widerrufGf (stichtag : Datum) (l : Lage) (zurechenbar : Bool) : Option Wertung :=
  inFassung stichtag <|
    Wertung.und (Wertung.ofBool zurechenbar)
      ([Betrieb.Grund.z2, .z3, .z4, .z5, .z6].foldl (fun w g => Wertung.oder w (grundLiegtVor l g)) .nein)

/-- Zurechnung und Grund sind beide nötig; die bloß wiederholte Bestrafung (Abs 3) führt nicht zum Widerruf. -/
theorem wr_widerruf_beispiele :
    widerrufGf ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .ja, trotzAufforderungNichtBehoben := true } true = some .ja ∧
    widerrufGf ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .ja, trotzAufforderungNichtBehoben := true } false = some .nein ∧
    widerrufGf ⟨2027, 1, 1⟩ unauffaellig true = some .nein ∧
    widerrufGf ⟨2027, 1, 1⟩ { unauffaellig with voraussetzungFehltOhneGf := true } true = some .nein ∧
    widerrufGf ⟨2027, 1, 1⟩ { unauffaellig with bestrafungen := 3, befuerchtung := .ja } true = some .nein := by decide

/-! ## Erlöschen (§ 12 Abs 1) -/

/-- Ereignisse, an die § 12 Abs 1 anknüpft. -/
inductive Ereignis where
  /-- Zurücklegung (Z 1). -/
  | zuruecklegung
  /-- Entziehung (Z 2). -/
  | entziehung
  /-- Tod einer natürlichen Person (Z 3), mit oder ohne Fortführung nach § 13; bei Fortführung, ob diese noch läuft. -/
  | tod (fortfuehrungLaeuft : Bool)
  /-- Auflösung einer juristischen Person oder eingetragenen Personengesellschaft (Z 4). -/
  | aufloesung
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Ist die Befugnis mit dem Ereignis erloschen? -/
def erloschen (stichtag : Datum) (e : Ereignis) : Option Bool :=
  inFassung stichtag <|
    match e with
    | .tod laeuft => !laeuft
    | _ => true

/-- § 12 Abs 1 Z 3: Der Tod beendet die Befugnis nur, wenn nicht (mehr) fortgeführt wird. -/
theorem wr_erloeschen_tod :
    erloschen ⟨2027, 1, 1⟩ (.tod true) = some false ∧ erloschen ⟨2027, 1, 1⟩ (.tod false) = some true ∧
    erloschen ⟨2027, 1, 1⟩ .zuruecklegung = some true ∧ erloschen ⟨2027, 1, 1⟩ .entziehung = some true ∧
    erloschen ⟨2027, 1, 1⟩ .aufloesung = some true := by decide

/-! ## Standortverlegung und Änderungen (§§ 11, 15) -/

/-- § 11 Abs 1 und 4: Braucht die Anzeige der Verlegung den Eignungsnachweis? Nein, wenn für den neuen Standort eine entsprechende
Betriebsanlagengenehmigung oder Eignungsfeststellung nach dem Wiener Veranstaltungsgesetz 2020 besteht. -/
def verlegungNachweisNoetig (stichtag : Datum) (genehmigungBesteht : Bool) : Option Bool :=
  inFassung stichtag (!genehmigungBesteht)

/-- § 15: Muss vor weiterem Unterricht die Eignung neu festgestellt werden? Nur bei Änderungen an einer als geeignet festgestellten Stätte, die die
Interessen des § 18 Abs 1 Wiener Veranstaltungsgesetz 2020 beeinträchtigen können (Wertung). -/
def aenderungNeuFeststellen (stichtag : Datum) (festgestellt : Bool) (beeintraechtigend : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool festgestellt) beeintraechtigend)

/-- Ohne bestehende Genehmigung ist der Nachweis nötig; eine unschädliche Änderung braucht nichts. -/
theorem wr_verlegung_beispiele :
    verlegungNachweisNoetig ⟨2027, 1, 1⟩ false = some true ∧ verlegungNachweisNoetig ⟨2027, 1, 1⟩ true = some false ∧
    aenderungNeuFeststellen ⟨2027, 1, 1⟩ true .ja = some .ja ∧ aenderungNeuFeststellen ⟨2027, 1, 1⟩ true .nein = some .nein ∧
    aenderungNeuFeststellen ⟨2027, 1, 1⟩ false .ja = some .nein ∧ aenderungNeuFeststellen ⟨2027, 1, 1⟩ true .offen = some .offen := by decide

/-! ## Unterrichtsstätte (§ 14 Abs 1, 3 bis 5) -/

/-- Tatsachen zur Unterrichtsstätte. -/
structure Staette where
  /-- Örtlich bestimmt. -/
  oertlichBestimmt : Bool
  /-- Ortsfest. -/
  ortsfest : Bool
  /-- Für die Behörde jederzeit zugänglich. -/
  zugaenglich : Bool
  /-- Soll Personen mit Rollstuhl dienen. -/
  fuerRollstuhl : Bool
  /-- Uneingeschränkt barrierefrei. -/
  barrierefrei : Bool
  /-- Äußere Bezeichnung mit Name der befugten Person und Hinweis auf den Tanzunterricht. -/
  bezeichnet : Bool
  deriving Repr

/-- § 14 Abs 1, 3 Satz 3 und 5: Die genannten Anforderungen. Die Eignung nach dem Veranstaltungsgesetz ist nicht eingeschlossen; `true` heißt nur, dass
diese Anforderungen erfüllt sind. -/
def anforderungenErfuellt (stichtag : Datum) (s : Staette) : Option Bool :=
  inFassung stichtag
    (s.oertlichBestimmt && s.ortsfest && s.zugaenglich && (!s.fuerRollstuhl || s.barrierefrei) && s.bezeichnet)

/-- Eine Stätte, die alle Anforderungen erfüllt. -/
def passendeStaette : Staette :=
  { oertlichBestimmt := true, ortsfest := true, zugaenglich := true, fuerRollstuhl := false, barrierefrei := false, bezeichnet := true }

/-- Jede Anforderung ist nötig; die Barrierefreiheit nur, wenn die Stätte Rollstuhlfahrern dienen soll. -/
theorem wr_staette_beispiele :
    anforderungenErfuellt ⟨2027, 1, 1⟩ passendeStaette = some true ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with oertlichBestimmt := false } = some false ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with ortsfest := false } = some false ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with zugaenglich := false } = some false ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with fuerRollstuhl := true } = some false ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with fuerRollstuhl := true, barrierefrei := true } = some true ∧
    anforderungenErfuellt ⟨2027, 1, 1⟩ { passendeStaette with bezeichnet := false } = some false := by decide

/-- § 14 Abs 4: Rauchen ist in den für Besucher zugänglichen Räumen und Zelten der Unterrichtsstätte verboten. Anderswo sagt das Gesetz nichts
(`offen`). -/
def rauchverbot (stichtag : Datum) (fuerBesucherZugaenglich : Bool) : Option Wertung :=
  inFassung stichtag (if fuerBesucherZugaenglich then .ja else .offen)

/-- In zugänglichen Räumen gilt das Verbot; sonst sagt § 14 Abs 4 nichts. -/
theorem wr_rauchverbot :
    rauchverbot ⟨2027, 1, 1⟩ true = some .ja ∧ rauchverbot ⟨2027, 1, 1⟩ false = some .offen := by decide

/-! ## Straftatbestände (§ 29 Abs 1 und 2) -/

/-- Die Übertretungen des § 29. -/
inductive Tat where
  /-- Unterricht ohne Befugnis, ohne rechtswirksames Fortführungsrecht, in nicht geeigneter Stätte oder trotz Untersagung (Abs 1 Z 1). -/
  | unterrichtUnbefugt
  /-- Unbefugte Verwendung der Bezeichnung „Tanzschule“ (Abs 1 Z 2). -/
  | bezeichnungUnbefugt
  /-- Unterricht ohne neue Eignungsfeststellung nach Änderungen (Abs 1 Z 3). -/
  | ohneNeueFeststellung
  /-- Keine Geschäftsführung bestellt (Abs 2 Z 1). -/
  | keineGf
  /-- Ausscheiden oder Neubestellung nicht unverzüglich angezeigt (Abs 2 Z 2). -/
  | gfNichtAngezeigt
  /-- Ungeeignete Geschäftsführung eingesetzt (Abs 2 Z 3). -/
  | ungeeigneteGf
  /-- Wechsel einer Person mit maßgebendem Einfluss nicht angezeigt (Abs 2 Z 4). -/
  | einflussNichtAngezeigt
  /-- Rauchverbot nicht durchgesetzt oder selbst geraucht (Abs 2 Z 5). -/
  | rauchen
  /-- Auflagen nicht eingehalten (Abs 2 Z 6). -/
  | auflagen
  /-- Überprüfung behindert oder Aufforderung nicht befolgt (Abs 2 Z 7). -/
  | ueberpruefungBehindert
  deriving DecidableEq, Repr

/-- § 29: Fällt die Tat unter den zweiten, niedrigeren Rahmen (Abs 2)? -/
def unterAbs2 : Tat → Bool
  | .unterrichtUnbefugt | .bezeichnungUnbefugt | .ohneNeueFeststellung => false
  | _ => true

/-- § 29 Abs 1 und 2: Strafrahmen der Tat (Geld in Cent, Ersatzfreiheitsstrafe in Stunden), über `WrTanzG.Betrieb.strafrahmen`. -/
def rahmen (stichtag : Datum) (t : Tat) : Option Betrieb.Rahmen :=
  strafrahmen stichtag (unterAbs2 t)

/-- Unbefugter Unterricht bis 3 500 Euro, Rauchen bis 2 100 Euro. -/
theorem wr_rahmen_beispiele :
    rahmen ⟨2027, 1, 1⟩ .unterrichtUnbefugt = some ⟨350000, 336⟩ ∧ unterAbs2 .bezeichnungUnbefugt = false ∧
    unterAbs2 .ohneNeueFeststellung = false ∧ unterAbs2 .keineGf = true ∧ unterAbs2 .gfNichtAngezeigt = true ∧
    unterAbs2 .ungeeigneteGf = true ∧ unterAbs2 .einflussNichtAngezeigt = true ∧ unterAbs2 .auflagen = true ∧
    unterAbs2 .ueberpruefungBehindert = true ∧ rahmen ⟨2025, 3, 4⟩ .rauchen = none := by decide

/-- Jede Tat des Abs 1 hat an jedem Tag ab Geltungsbeginn einen höheren Höchstbetrag als jede des Abs 2. -/
theorem wr_stufe_hoeher (s : Datum) (hs : Datum.le fassungAb s = true) (a b : Tat) (ha : unterAbs2 a = false) (hb : unterAbs2 b = true) :
    rahmen s a = some ⟨350000, 336⟩ ∧ rahmen s b = some ⟨210000, 202⟩ := by
  constructor <;> simp [rahmen, ha, hb, strafrahmen, inFassung, hs]

/-- Anwendung: am 1. Jänner 2027 kostet unbefugter Unterricht höchstens 3 500, Rauchen höchstens 2 100 Euro. -/
example : rahmen ⟨2027, 1, 1⟩ .unterrichtUnbefugt = some ⟨350000, 336⟩ ∧ rahmen ⟨2027, 1, 1⟩ .rauchen = some ⟨210000, 202⟩ :=
  wr_stufe_hoeher _ (by decide) _ _ rfl rfl

/-- § 29 Abs 1 Z 1: Ist der Unterricht unbefugt? Er ist es, wenn die Stätte nicht geeignet oder nicht als geeignet festgestellt ist oder trotz
Untersagung unterrichtet wird, sonst wenn weder Befugnis noch rechtswirksames Fortführungsrecht besteht. Ob eine dienstleistende Person nach § 25
(`dienstleistung`) eine Befugnis nach § 2 braucht, sagt das Gesetz nicht (`offen`); die landesgesetzlichen Vorschriften gelten für sie (§ 25 Abs 3).
Die Feststellung ist entbehrlich bei einer entsprechenden Betriebsanlagengenehmigung oder Eignungsfeststellung nach dem Veranstaltungsgesetz
(§ 14 Abs 6, `festgestelltOderEntbehrlich`). -/
def unterrichtUnbefugt (stichtag : Datum) (befugnis fortfuehrung dienstleistung staetteGeeignet festgestelltOderEntbehrlich untersagt : Bool) :
    Option Wertung :=
  inFassung stichtag
    (if !staetteGeeignet || !festgestelltOderEntbehrlich || untersagt then .ja
     else if befugnis || fortfuehrung then .nein else if dienstleistung then .offen else .ja)

/-- Jeder der Fälle für sich macht den Unterricht unbefugt, auch die geeignete, aber nie festgestellte Stätte; bei der Dienstleistung bleibt die
Befugnis offen, die Stätte nicht. -/
theorem wr_unbefugt_beispiele :
    unterrichtUnbefugt ⟨2027, 1, 1⟩ true false false true true false = some .nein ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ false true false true true false = some .nein ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ false false false true true false = some .ja ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ false false true true true false = some .offen ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ false false true false true false = some .ja ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ true false false false true false = some .ja ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ true false false true false false = some .ja ∧
    unterrichtUnbefugt ⟨2027, 1, 1⟩ true true false true true true = some .ja := by decide

end AustrianLawLean.WrTanzG.Erloeschen
