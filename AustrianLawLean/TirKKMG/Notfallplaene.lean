import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Notfallpläne und Verordnungen bei Gefahr im Verzug (§§ 12 bis 14 und 20)

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20001011), §§ 12 bis 14 und 20 in der
Fassung seit 1. Mai 2025 (§ 12 `LTI40052125`, § 13 `LTI40052126`, § 14 `LTI40052127`, § 20 `LTI40052133`). Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 12 Abs 1 und 2** (`LTI40052125`, gekürzt): „durch Verordnung innerhalb von zwei Jahren nach Erhalt der erforderlichen
  Informationen vom Betreiber einen externen Notfallplan zu erlassen, sofern nicht eine Zuständigkeit des Bundes zur Regelung von
  externen Notfallplänen besteht und im Abs. 9 nichts anderes bestimmt ist.“
* **§ 12 Abs 4** (`LTI40052125`): „Der Betreiber hat der Bezirksverwaltungsbehörde die für die Erstellung des externen
  Notfallplanes erforderlichen Informationen spätestens drei Monate vor der Inbetriebnahme oder vor Änderungen, die eine Änderung des
  Verzeichnisses gefährlicher Stoffe zur Folge haben, zu übermitteln.“
* **§ 12 Abs 7** (`LTI40052125`, gekürzt): „Der Entwurf des externen Notfallplanes ist von der Bezirksverwaltungsbehörde sechs Wochen
  zur öffentlichen Einsichtnahme während der für den Parteienverkehr bestimmten Amtsstunden aufzulegen. Jedermann hat das Recht,
  während der Auflagefrist zum Entwurf Stellung zu nehmen.“
* **§ 12 Abs 8** (`LTI40052125`, gekürzt): „Der externe Notfallplan ist mindestens alle drei Jahre sowie bei wesentlichen Änderungen
  des Notfallplan-Betriebes zu überprüfen, zu erproben und erforderlichenfalls zu überarbeiten […]“
* **§ 13 Abs 1** (`LTI40052126`, gekürzt): „[…] spätestens drei Monate vor der Inbetriebnahme oder vor Änderungen […] der
  Bezirksverwaltungsbehörde einen internen Notfallplan vorzulegen.“
* **§ 13 Abs 4 und 5** (`LTI40052126`): „Der Betreiber hat den internen Notfallplan mindestens alle drei Jahre sowie bei wesentlichen
  Änderungen des Notfallplan-Betriebes zu überprüfen und erforderlichenfalls zu ändern.“ „Der Betreiber hat einen geänderten internen
  Notfallplan innerhalb von vier Wochen nach der Änderung des Notfallplan-Betriebes der Bezirksverwaltungsbehörde vorzulegen.“
* **§ 14 Abs 1** (`LTI40052127`, gekürzt): „Der Notfallplan ist innerhalb von drei Monaten nach der Aufnahme des Betriebes dem
  Bürgermeister vorzulegen.“
* **§ 20 Abs 2** (`LTI40052133`): „Verordnungen nach Abs. 1 treten mit der Verlautbarung im Rundfunk, mit der Durchsage über
  Lautsprecher oder mit der Kundmachung an der Amtstafel oder auf der Internetseite der Behörde in Kraft. Sie sind aufzuheben, sobald
  die Abwehr und die Bekämpfung der Katastrophe abgeschlossen ist. Sie treten jedenfalls drei Monate nach ihrem Inkrafttreten außer
  Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen zum Rechnen

* **Vorwärtsfristen** (zwei Jahre, drei Monate, vier Wochen): Zählung nach § 32 AVG (Jahre und Monate bis zum gleich bezeichneten Tag,
  mit Klemmregel; Wochen als Tage). Ob ein Ende an einem Samstag, Sonntag oder Feiertag rückt, ist offen geführt (die Fristen sind teils
  Pflichten außerhalb eines Verfahrens): bis zum rechnerischen Tag `ja`, nach dem nach § 33 Abs 2 AVG verschobenen `nein`, dazwischen `offen`.
* **Rückwärtsfristen** („spätestens drei Monate vor“): Der letzte Tag liegt drei Monate vor dem Stichtag. Fällt er auf einen freien Tag,
  ist offen, ob er auf den vorangehenden Werktag rückt: `ja` bis zu diesem, `nein` nach dem rechnerischen Tag, dazwischen `offen`. Ist der
  Stichtag der letzte seines Monats, ist auch offen, ob ein späterer Tag des Vormonats-Endes noch genügt (30. Juni: rechnerisch 30. März,
  vorwärts gezählt genügt auch der 31. März): `nein` erst nach dem Monatsende.
* **Frist der Auflage** (sechs Wochen): Der erste Tag der Auflage ist Tag 1; ob er mitzählt, ist offen, ebenso die Verschiebung.

## Rechtsprechung

Suche am 30. 12. 2026 in den Rechtssätzen des RIS (VwGH, VfGH, Justiz, Landesverwaltungsgerichte) nach den Worten ‚Krisen- und
Katastrophenmanagementgesetz‘ und ‚Tiroler Katastrophenmanagementgesetz‘ (Vorgängergesetz): Treffer nur bei Entscheidungstexten des LVwG
Tirol, deren angeführte Normen andere Gesetze sind; eine (LVwG-2024/35/1422-6) nennt daneben ‚TKKMG §2 Abs2‘ aus der Zeit vor diesem Gesetz
(Entscheidungstext nicht gelesen). Entscheidungstexte des VwGH nicht durchsucht. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Der Drei-Monats-Vorlauf zählt zurück (`notfallplan_vorlauf_grenzen`)**: Die Informationen und der interne Notfallplan sind drei Monate vor
  Inbetriebnahme fällig, nicht danach; für eine Inbetriebnahme am 1. Juli 2026 ist der 1. April 2026 der letzte Tag, der 2. April zu spät.
* **Verordnungen bei Gefahr im Verzug enden von selbst (`verordnung_endet`)**: auch wenn sie nicht aufgehoben werden, nach drei Monaten.
  Der Tag des Ablaufs selbst bleibt offen (ob die Verordnung bei seinem Beginn oder erst mit seinem Ende außer Kraft tritt).

## Geltungsbeginn

Alle Bestimmungen gelten seit 1. Mai 2025 (§ 33 Abs 1). Ereignisse davor beurteilt das Modell nicht; `vorBeginn` gibt dort `offen`.

## Nicht modelliert

* §§ 12 Abs 3, 5 und 6 und 13 Abs 2 und 3: Beteiligung des Betreibers und Inhalt der Pläne (Kataloge).
* § 12 Abs 9 zweiter Satz (Begründung, Information der Nachbarn) und Abs 7 dritter Satz (Hinweis an der Amtstafel).
* § 14 Abs 2 (Verordnungsermächtigung), § 9 Abs 2 sinngemäß.
* § 20 Abs 1 Satz 2 (Wiedergabe im RIS, ‚ehestmöglich‘).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12 bis 14 und 20 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `notfallplan_vorlauf_grenzen`, `verordnung_endet`

namespace AustrianLawLean.TirKKMG.Notfallplaene

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender rechtzeitigMitOderOhneVerschiebung vorangehenderTagAvg)

/-! ## § 12: externer Notfallplan -/

/-- Wer den externen Notfallplan erlässt. -/
inductive Erlasser where
  | bezirksverwaltungsbehoerde
  | landesregierung
  /-- Der Bund regelt externe Notfallpläne; das Tiroler Gesetz verlangt keinen. -/
  | bundZustaendig
  /-- Bescheid nach § 12 Abs 9: nicht erforderlich. -/
  | nichtErforderlich
  deriving DecidableEq, Repr

/-- § 12 Abs 1, 2 und 9. `sprengel` ist die Zahl der Bezirksverwaltungsbehörden, deren Sprengel der Auswirkungsbereich erfasst
    (mindestens eine). Bundeszuständigkeit geht vor; der Feststellungsbescheid nach Abs 9 (Eingabe) entfällt die Pflicht. -/
def externerPlan (sprengel : Nat) (bundZustaendig bescheidNichtErforderlich : Bool) : Option Erlasser :=
  if sprengel = 0 then none
  else if bundZustaendig then some .bundZustaendig
  else if bescheidNichtErforderlich then some .nichtErforderlich
  else if sprengel = 1 then some .bezirksverwaltungsbehoerde
  else some .landesregierung

/-- § 12 Abs 2: Ab zwei Sprengeln erlässt die Landesregierung den Plan, wenn weder Bund noch Bescheid entgegenstehen. -/
theorem plan_mehrere_sprengel_landesregierung (n : Nat) (h : 2 ≤ n) : externerPlan n false false = some .landesregierung := by
  have h0 : n ≠ 0 := by omega
  have h1 : n ≠ 1 := by omega
  simp [externerPlan, h0, h1]

example : externerPlan 3 false false = some .landesregierung := plan_mehrere_sprengel_landesregierung 3 (by decide)

/-- Beide Seiten: ein Sprengel, zwei, Bund, Bescheid, unmöglich. -/
example : externerPlan 1 false false = some .bezirksverwaltungsbehoerde ∧ externerPlan 2 false false = some .landesregierung ∧
    externerPlan 2 true false = some .bundZustaendig ∧ externerPlan 1 false true = some .nichtErforderlich ∧ externerPlan 0 false false = none := by
  decide

/-- Inkrafttreten (§ 33 Abs 1). -/
def stichtag : Datum := ⟨2025, 5, 1⟩

/-- Vor dem Inkrafttreten am 1. Mai 2025 sagt das Modell nichts. -/
def vorBeginn (tag : Datum) : Bool := Datum.lt tag stichtag

/-- § 12 Abs 1 und 2: Die Verordnung ist innerhalb von zwei Jahren nach Erhalt der Informationen zu erlassen. -/
def externerPlanRechtzeitig (erhalten erlassen : Datum) : Wertung :=
  if vorBeginn erhalten then .offen
  else if Datum.lt erlassen erhalten then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre erhalten 2) erlassen

/-- § 12 Abs 1: Der letzte Tag der zwei Jahre ist rechtzeitig, der Tag danach nicht (hier ein Werktag). -/
example : externerPlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧ externerPlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2027, 9, 2⟩ = .nein := by
  decide +kernel

/-! ## Der Vorlauf von drei Monaten (§ 12 Abs 4, § 13 Abs 1) -/

/-- Die Grenzen für ‚spätestens drei Monate vor `d`‘: sicher rechtzeitig bis `frueh`, sicher zu spät nach `spaet`. Ist `d` der
    Monatsletzte, reicht `spaet` bis zum Ende des Monats; `frueh` rückt über freie Tage zurück. -/
def vorlaufGrenzen (d : Datum) : Datum × Datum :=
  let r := monateZurueck d 3
  let letzter := Datum.tageImMonat r.jahr r.monat
  let spaet : Datum := if d.tag = Datum.tageImMonat d.jahr d.monat then ⟨r.jahr, r.monat, letzter⟩ else r
  (Datum.ofTag (vorangehenderTagAvg (argKalender .offen) r.toTag), spaet)

/-- § 12 Abs 4 und § 13 Abs 1: Ist die Übermittlung am Tag `tag` vor der Inbetriebnahme oder Änderung am Tag `start` rechtzeitig? -/
def vorlaufRechtzeitig (start tag : Datum) : Wertung :=
  if vorBeginn start then .offen
  else
    let (f, s) := vorlaufGrenzen start
    if Datum.le tag f then .ja else if Datum.lt s tag then .nein else .offen

/-- § 12 Abs 4: Inbetriebnahme Mittwoch, 1. Juli 2026: bis 1. April 2026 (Mittwoch) rechtzeitig, am 2. April nicht. Inbetriebnahme am
    9. Juli 2026: der 9. April ist ein Donnerstag; Inbetriebnahme am 5. Oktober 2026: der 5. Juli ist ein Sonntag, dann ist der Freitag
    davor sicher rechtzeitig, Samstag und Sonntag offen, Montag zu spät. -/
theorem notfallplan_vorlauf_grenzen :
    vorlaufRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧ vorlaufRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 4, 2⟩ = .nein ∧
    vorlaufRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 7, 3⟩ = .ja ∧ vorlaufRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 7, 5⟩ = .offen ∧
    vorlaufRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 7, 6⟩ = .nein := by decide +kernel

/-- Monatsende: drei Monate vor dem 30. September 2026 ist rechnerisch der 30. Juni; der 31. Mai ergibt den 28. Februar 2026 (Samstag).
    Vor dem 31. Mai 2026 ist der Freitag, 27. Februar, sicher rechtzeitig, der 28. Februar offen, der 1. März (Sonntag) zu spät. -/
example : monateZurueck ⟨2026, 9, 30⟩ 3 = ⟨2026, 6, 30⟩ ∧ vorlaufRechtzeitig ⟨2026, 5, 31⟩ ⟨2026, 2, 27⟩ = .ja ∧
    vorlaufRechtzeitig ⟨2026, 5, 31⟩ ⟨2026, 2, 28⟩ = .offen ∧ vorlaufRechtzeitig ⟨2026, 5, 31⟩ ⟨2026, 3, 1⟩ = .nein := by decide +kernel

/-- Stichtag Monatsletzter: vor dem 30. Juni 2026 ist der 30. März sicher rechtzeitig, der 31. März offen, der 1. April zu spät. -/
example : vorlaufRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 3, 30⟩ = .ja ∧ vorlaufRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 3, 31⟩ = .offen ∧
    vorlaufRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 4, 1⟩ = .nein := by decide +kernel

/-- § 13 Abs 1: der interne Notfallplan. Fällt der Betrieb in die Gesetzgebungszuständigkeit des Bundes, verlangt dieses Gesetz keinen
    (`none`, keine Aussage über Bundesrecht). -/
def internerPlanRechtzeitig (bundeszustaendig : Bool) (start tag : Datum) : Option Wertung :=
  if bundeszustaendig then none else some (vorlaufRechtzeitig start tag)

/-- § 13 Abs 1: Betrieb in Bundeszuständigkeit, keine Pflicht nach diesem Gesetz. -/
example : internerPlanRechtzeitig true ⟨2026, 7, 1⟩ ⟨2026, 4, 2⟩ = none ∧
    internerPlanRechtzeitig false ⟨2026, 7, 1⟩ ⟨2026, 4, 2⟩ = some .nein := by decide +kernel

/-! ## § 13 Abs 5 und § 14 Abs 1: Vorlage nach einem Ereignis -/

/-- § 13 Abs 5: Der geänderte interne Notfallplan ist innerhalb von vier Wochen nach der Änderung vorzulegen. -/
def geaendertPlanRechtzeitig (aenderung tag : Datum) : Wertung :=
  if vorBeginn aenderung ∨ Datum.lt tag aenderung then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aenderung 28) tag

/-- § 13 Abs 5: Änderung am 1. September 2025 (Montag): Tag 28 ist Montag, der 29. September. -/
example : geaendertPlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2025, 9, 29⟩ = .ja ∧ geaendertPlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2025, 9, 30⟩ = .nein := by
  decide +kernel

/-- Wer nach § 14 Abs 1 einen Notfallplan erstellen muss. -/
inductive Gebaeude where
  /-- Krankenanstalt: der Verwaltungsleiter. -/
  | krankenanstalt
  /-- Heim im Sinn des Tiroler Heim- und Pflegeleistungsgesetzes: der Heimleiter. -/
  | heim
  /-- Schul-, Kindergarten- oder Hortgebäude: die Brandschutzbeauftragten. -/
  | schuleKindergartenHort
  | sonstiges
  deriving DecidableEq, Repr

/-- Die verantwortliche Stelle nach § 14 Abs 1. -/
inductive Verantwortlich where
  | verwaltungsleiter
  | heimleiter
  | brandschutzbeauftragte
  /-- § 14 nennt für dieses Gebäude niemanden (andere Vorschriften sind nicht geprüft). -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 14 Abs 1. -/
def notfallplanPflicht : Gebaeude → Verantwortlich
  | .krankenanstalt => .verwaltungsleiter
  | .heim => .heimleiter
  | .schuleKindergartenHort => .brandschutzbeauftragte
  | .sonstiges => .nichtGenannt

/-- § 14 Abs 1: innerhalb von drei Monaten nach Aufnahme des Betriebes dem Bürgermeister vorzulegen. -/
def gebaeudePlanRechtzeitig (betriebsaufnahme tag : Datum) : Wertung :=
  if vorBeginn betriebsaufnahme ∨ Datum.lt tag betriebsaufnahme then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate betriebsaufnahme 3) tag

/-- § 14 Abs 1: Betriebsaufnahme am 1. September 2025: der 1. Dezember 2025 (Montag) ist rechtzeitig, der 2. nicht. -/
example : gebaeudePlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2025, 12, 1⟩ = .ja ∧ gebaeudePlanRechtzeitig ⟨2025, 9, 1⟩ ⟨2025, 12, 2⟩ = .nein := by
  decide +kernel

/-! ## § 12 Abs 8 und § 13 Abs 4: wiederkehrende Überprüfung -/

/-- Ist die Überprüfung des Notfallplans (§ 12 Abs 8 extern, § 13 Abs 4 intern) überfällig? `ja` bei wesentlicher Änderung ohne
    Überprüfung seither oder wenn mehr als drei Jahre seit der letzten Überprüfung vergangen sind; am rechnerischen Tag selbst noch
    nicht (Lesart: „mindestens alle drei Jahre“ lässt den Jahrestag zu), an einem freien Tag danach offen. -/
def ueberpruefungUeberfaellig (letzte heute : Datum) (wesentlicheAenderungOhnePruefung : Bool) : Wertung :=
  if vorBeginn heute then .offen
  else if wesentlicheAenderungOhnePruefung then .ja
  else (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) heute).nicht

/-- § 12 Abs 8: Überprüft am 1. Juni 2026: am 1. Juni 2029 (Freitag) nicht überfällig, am 2. Juni schon; eine wesentliche Änderung macht
    die Prüfung sofort fällig. -/
example : ueberpruefungUeberfaellig ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ false = .nein ∧ ueberpruefungUeberfaellig ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ false = .ja ∧
    ueberpruefungUeberfaellig ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true = .ja := by decide +kernel

/-! ## § 12 Abs 7: Auflage des Entwurfs -/

/-- § 12 Abs 7: Kann jedermann am Tag `tag` Stellung nehmen, wenn die Auflage am `erster` Tag beginnt und sechs Wochen dauert? `ja` in den
    ersten 42 Tagen, am 43. Tag (Verschiebung oder Zählung ohne den ersten Tag) offen bis zum nächsten Werktag, sonst `nein`; vor der
    Auflage `nein`. -/
def stellungnahmeMoeglich (erster tag : Datum) : Wertung :=
  if vorBeginn erster then .offen
  else if Datum.lt tag erster then .nein
  else (Fristende.Ende.aus (Datum.plusTage erster 41).toTag (Fristende.fristendeAvg33 (Datum.plusTage erster 42)).toTag).rechtzeitig tag.toTag

/-- § 12 Abs 7: Auflage ab Montag, 7. September 2026: der 18. Oktober (Sonntag, Tag 42) ist möglich, der 19. Oktober offen, der 20. nicht. -/
example : stellungnahmeMoeglich ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ = .ja ∧ stellungnahmeMoeglich ⟨2026, 9, 7⟩ ⟨2026, 10, 18⟩ = .ja ∧
    stellungnahmeMoeglich ⟨2026, 9, 7⟩ ⟨2026, 10, 19⟩ = .offen ∧ stellungnahmeMoeglich ⟨2026, 9, 7⟩ ⟨2026, 10, 20⟩ = .nein ∧
    stellungnahmeMoeglich ⟨2026, 9, 7⟩ ⟨2026, 9, 6⟩ = .nein := by decide +kernel

/-! ## § 20 Abs 2: Verordnungen bei Gefahr im Verzug -/

/-- § 20 Abs 2: Gilt eine Verordnung nach Abs 1 am Tag `tag`? Vor dem Inkrafttreten nein; ab einer Aufhebung (`aufgehoben`, der erste
    Tag ohne Geltung) nein; bis zum Vortag des dritten Monatstags ja, am Tag selbst offen, danach nein. -/
def verordnungGilt (inKraft tag : Datum) (aufgehoben : Option Datum) : Wertung :=
  if vorBeginn inKraft then .offen
  else if Datum.lt tag inKraft then .nein
  else if aufgehoben.any (fun a => Datum.le a tag) then .nein
  else if Datum.lt tag (Datum.plusMonate inKraft 3) then .ja
  else if tag = Datum.plusMonate inKraft 3 then .offen
  else .nein

/-- § 20 Abs 2: Inkraft am 10. März 2026: am 9. Juni gilt sie noch, am 10. Juni ist offen, am 11. Juni nicht mehr; eine Aufhebung am
    1. April beendet sie dann; davor gilt sie noch nicht. -/
theorem verordnung_endet :
    verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 6, 9⟩ none = .ja ∧ verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ none = .offen ∧
    verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ none = .nein ∧ verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = .nein ∧
    verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 3, 31⟩ (some ⟨2026, 4, 1⟩) = .ja ∧ verordnungGilt ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ none = .nein := by
  decide +kernel

end AustrianLawLean.TirKKMG.Notfallplaene
