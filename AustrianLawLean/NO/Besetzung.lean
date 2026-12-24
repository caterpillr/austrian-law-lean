import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NO.Ernennung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Besetzung von Notarstellen und Befugnisse (§§ 8, 10, 11, 12 NO)

Wer ernennt, wie wird ausgeschrieben, wer wird vorgeschlagen und gereiht, und welche Sprachbefugnis hat der Notar? Die Voraussetzungen der Ernennung (§ 6) stehen in `NO.Ernennung`.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 8 (`NOR40015657`), § 10 (`NOR40114710`), § 11 (`NOR40263734`), § 12 (`NOR40015661`).

Zitate:
* **§ 8 NO** (`NOR40015657`):
  * § 8: „Der Notar darf alle seine Befugnisse im ganzen Bundesgebiet ausüben.“
* **§ 10 NO** (`NOR40114710`):
  * § 10 Abs 1: „Die Ernennung der Notare steht dem Bundesminister für Justiz zu.“
  * § 10 Abs 2 Satz 1: „Jede zu besetzende Notarstelle ist von der Notariatskammer auszuschreiben.“
  * § 10 Abs 2 Satz 2: „Die Ausschreibung ist auf der Website der Österreichischen Notariatskammer allgemein zugänglich bekanntzumachen; sie kann daneben auch auf andere geeignete Weise verlautbart werden.“
  * § 10 Abs 2 Satz 3: „Hiebei ist eine Bewerbungsfrist mit einem Kalendertag als Endzeitpunkt zu bestimmen.“
  * § 10 Abs 2 Satz 4: „Zwischen der Bekanntmachung auf der Website der Österreichischen Notariatskammer und dem Ende der Bewerbungsfrist muss ein Zeitraum von mindestens 14 Tagen liegen.“
  * § 10 Abs 3 Satz 1: „Der Bundesminister für Justiz kann auf Antrag der Notariatskammer einen Tausch von Notarstellen ohne vorherige Ausschreibung durch entsprechende Ernennungen bewilligen.“
  * § 10 Abs 3 Satz 2: „Der Antrag ist unzulässig, wenn einer der beteiligten Notare das 64. Lebensjahr bereits vollendet hat oder die Amtszeit eines der beiden in der letzten Notarstelle noch nicht sechs Jahre beträgt.“
  * § 10 Abs 4: „Die Bewerbung eines Notars um eine andere Notarstelle ist unzulässig, wenn im Zeitpunkt des Endes der Bewerbungsfrist oder, wenn die zu besetzende Amtsstelle erst zu einem späteren Zeitpunkt frei oder neu errichtet wird, zu diesem Zeitpunkt der Bewerber das 64. Lebensjahr bereits vollendet hat oder seine Amtszeit in der letzten Notarstelle noch nicht sechs Jahre beträgt.“
  * § 10 Abs 5: „Eine Versetzung von Amts wegen ist unzulässig.“
* **§ 11 NO** (`NOR40263734`):
  * § 11 Abs 1 Satz 1: „Die Bewerbungsgesuche sind gemeinsam mit den zum Nachweis der Erfüllung der Erfordernisse des § 6 beizubringenden Belegen an die ausschreibende Notariatskammer zu richten.“
  * § 11 Abs 1 Satz 2: „Ist fraglich, ob das vom Bewerber abgeschlossene Studium des österreichischen Rechts den Voraussetzungen des § 6a entspricht, kann die Notariatskammer vor Erstellung eines Besetzungsvorschlags auf Kosten des Bewerbers im Wege des Präses der gemäß § 5 Abs. 4 ABAG zuständigen Ausbildungsprüfungskommission ein Gutachten eines oder mehrerer Prüfungskommissäre aus dem Kreis der Universitätsprofessoren (§ 3 Abs. 3 ABAG) einholen.“
  * § 11 Abs 2 Satz 1: „Die Notariatskammer hat einen Besetzungsvorschlag zu machen und ihn dem Präsidenten des Gerichtshofs erster Instanz, in dessen Sprengel die zu besetzende Stelle gelegen ist, zuzuleiten.“
  * § 11 Abs 2 Satz 2: „Der Präsident des Gerichtshofs erster Instanz hat den Vorschlag mit einem vom Personalsenat des Gerichtshofs erster Instanz zu beschließenden Besetzungsvorschlag dem Präsidenten des Oberlandesgerichts vorzulegen, der beide Vorschläge mit einem vom Personalsenat des Oberlandesgerichts zu beschließenden Besetzungsvorschlag dem Bundesminister für Justiz vorzulegen hat.“
  * § 11 Abs 2 Satz 3: „Die Besetzungsvorschläge haben, soweit geeignete Bewerber vorhanden sind, drei Bewerber in einer bestimmten Reihung zu enthalten; die übrigen Bewerber sind gesondert anzuführen.“
  * § 11 Abs 2 Satz 4: „Sind am selben Amtssitz mehrere Notarstellen zu besetzen, so hat der Besetzungsvorschlag doppelt so viele Personen zu umfassen, als Notare zu ernennen sind.“
  * § 11 Abs 3 Satz 1: „Bei der Prüfung der Eignung eines Bewerbers für die Aufnahme in die Besetzungsvorschläge und bei seiner Reihung sind zu berücksichtigen:“
  * § 11 Abs 3 Z 1: „die Vertrauenswürdigkeit;“
  * § 11 Abs 3 Z 2: „das Maß seiner Eignung für die Führung der zu besetzenden Notarstelle, wobei insbesondere auf eine Praxis an der ausgeschriebenen Notarstelle oder aktuelle Kenntnisse der Kanzleiführung Bedacht zu nehmen ist;“
  * § 11 Abs 3 Z 3: „der Erfolg seiner bisherigen Verwendung, die besonderen Verdienste sowie sein Verhalten;“
  * § 11 Abs 3 Z 4: „die Dauer der praktischen Verwendung im Sinn des § 6 Abs. 1 Z 6, besonders als Notariatskandidat, oder seine allfällige Amtszeit als Notar, wobei Zeiten der praktischen Verwendung ab einer Dauer von insgesamt 14 Jahren gegenüber den sonstigen Reihungskriterien schwächer zu gewichten sind;“
  * § 11 Abs 3 Z 5: „die bewiesenen Fähigkeiten und Kenntnisse, wobei insbesondere auch darauf Bedacht zu nehmen ist, ob der Bewerber ein weiteres Studium oder ein Post-Graduate-Studium an einer in- oder ausländischen Bildungseinrichtung mit einem akademischen Grad oder einen akademischen Lehrgang abgeschlossen hat, sofern all diese Ausbildungen für die Ausübung des Notarberufs dienlich sind, ob er in die vom Bundesminister für Justiz geführte Liste der Mediatoren eingetragen ist oder eine Dolmetscherbefähigung im Sinne des § 62 erworben hat; (Anm.: Z 6 aufgehoben durch BGBl. I Nr. 111/2007)“
  * § 11 Abs 3 Z 7: „im Fall der Gleichwertigkeit der Bewerber nach den Z 1 bis 6 die persönlichen Verhältnisse.“
  * § 11 Abs 4: „Die Besetzungsvorschläge sind zu begründen.“
  * § 11 Abs 5 Satz 1: „Bewerbungsgesuche, die nach Ablauf der Bewerbungsfrist bei der ausschreibenden Notariatskammer einlangen, sind zurückzuweisen, wenn innerhalb der Bewerbungsfrist mindestens drei Gesuche geeigneter Bewerber eingelangt sind.“
  * § 11 Abs 5 Satz 2: „Nach Beschlußfassung über den Besetzungsvorschlag einlangende Bewerbungsgesuche sind jedenfalls zurückzuweisen.“
  * § 11 Abs 6 Satz 1: „Die Notariatskammer hat ihrem Besetzungsvorschlag alle rechtzeitig eingelangten Gesuche samt den von den Bewerbern beigebrachten Belegen beizuschließen.“
  * § 11 Abs 6 Satz 2: „Ferner hat sie beizuschließen“
  * § 11 Abs 6 Z 1: „den Nachweis der Bekanntmachung der Ausschreibung (§ 10 Abs. 2);“
  * § 11 Abs 6 Z 2: „eine von ihr einzuholende Auskunft des Strafregisteramts über die vorgeschlagenen Bewerber;“
  * § 11 Abs 6 Z 3: „hinsichtlich der Bewerber aus dem Stand der Notare und Notariatskandidaten eine Bestätigung ihrer Notariatskammer über die Dauer der bis zum Ende der Bewerbungsfrist berechneten praktischen Verwendung, wobei die tatsächlich zurückgelegten und die angerechneten Zeiten im Sinn des § 6 Abs. 2 und 3 nach den einzelnen Verwendungen aufzugliedern sind;“
  * § 11 Abs 6 Z 4: „hinsichtlich der zu Z 3 genannten Bewerber eine Beurteilung ihrer Notariatskammer, hinsichtlich anderer Bewerber gegebenenfalls eine Dienstbeurteilung ihrer Behörde oder ein sonstiges Dienstzeugnis;“
  * § 11 Abs 6 Z 5: „eine Übersichtstabelle über alle Bewerber.“
* **§ 12 NO** (`NOR40015661`):
  * § 12 Abs 1: „Dem ernannten Notare ist, wenn in dem Sprengel seines Amtssitzes mehrere Sprachen üblich sind, von dem Oberlandesgerichte die Bestätigung darüber zu ertheilen, in welcher dieser Sprachen er nach den bei der Ernennung vorgelegenen Nachweisen Notariatsurkunden aufzunehmen berufen sei.“
  * § 12 Abs 2 Satz 1: „Sind in dem Lande, wo sich der Amtssitz des Notars befindet, mehrere Sprachen üblich, so kann dem Notare jederzeit die Befugniß zur Aufnahme von Notariatsurkunden in allen diesen Sprachen von dem Oberlandesgerichte ertheilt werden, wenn er seine Kenntniß dieser Sprachen ausweist.“
  * § 12 Abs 2 Satz 2: „Diese Befugniß kann dem Notare vom Oberlandesgerichte auch wieder entzogen werden, wenn er bei der Aufnahme von Notariatsurkunden solche Fehler begeht, aus welchen seine nicht genügende Kenntniß dieser Sprachen sich ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz: § 8 1 Treffer (RS0071116, zur alten Fassung des § 8 Abs 1: Befugnisse im ganzen Gebiet, aber keine zweite Amtsstelle, § 31; dazu kein Modellsatz), § 10 und § 11 0, § 12 1 (RS0071125, betrifft Notarsgebühren, nicht § 12). VwGH zu § 11: 5 Treffer, davon gelesen Ra 2024/03/0007 (Fristen und Reihung; die Reihung nach § 11 Abs 3 richtet sich nicht allein nach der Praxisdauer), 99/10/0024 (Praxisdauer und die Kriterien des Abs 3), 95/19/1019 (die Notariatskammer ist Behörde beim Zurückweisen verspäteter Gesuche nach Abs 5). VfGH 0; BVwG 0 (ein Treffer der Suche ‚Notarstelle und Besetzungsvorschlag‘ betrifft das Informationsfreiheitsgesetz und wurde nicht gelesen). VfGH G146/08 (ECLI:AT:VFGH:2009:G146.2008, 25. September 2009): Ein Antrag gegen die Sechsjahresgrenze des § 10 Abs 4 wurde zurückgewiesen, weil der Antragsteller die sechs Jahre bis zur Entscheidung erreicht hatte; über die Verfassungsmäßigkeit ist nicht entschieden.

## Spannungen

**Wortlautfragen:**
* § 10 Abs 2 Satz 4 verlangt ‚zwischen‘ Bekanntmachung und Ende der Bewerbungsfrist ‚mindestens 14 Tage‘; ob Bekanntmachungs- und Endtag mitzählen, sagt der Text nicht (`no_ausschreibungsfrist_beidseitig`).
* § 11 Abs 2 Satz 4 verdoppelt die Zahl der Personen bei mehreren Stellen am selben Amtssitz; dass es bei weniger geeigneten Bewerbern bei den vorhandenen bleibt, ist eine Lesart (Satz 3 sagt das für die Dreierliste).

## Befunde

* **Verspätete Gesuche:** Zurückzuweisen ist bei drei rechtzeitigen Gesuchen geeigneter Bewerber und nach der Beschlussfassung jedenfalls; darunter schweigt Abs 5 (`no_verspaetetes_gesuch`).
* **Vollendung des 64. Lebensjahres:** wie in `NO/Ernennung.lean` (Lesart dort) gilt der Geburtstag als Grenze (`no_wechsel_grenzen`).

## Annahmen

* Der Endtag der Bewerbungsfrist auf einem freien Tag: ob er auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), ist offen gelassen (`ja` bis zum Endtag, `nein` nach dem verschobenen, dazwischen `offen`).
* Die Amtszeit in der letzten Notarstelle beträgt am sechsten Jahrestag des Amtsantritts sechs Jahre.
* Eignung, Gleichwertigkeit, Kenntnisse und ‚solche Fehler‘ sind Wertungen oder Eingaben.

## Nicht modelliert

* @nicht-modelliert p10/abs1: Zuständigkeitsaussage (Bundesminister für Justiz) ohne eigene Rechtsfolge.
* @nicht-modelliert p11/abs1/satz2: ‚kann‘ ein Gutachten einholen; Befugnis ohne berechenbare Folge (vgl. `Studium.studiumGenuegt6a`).
* @nicht-modelliert p11/abs4: Begründungspflicht ohne eigene Rechtsfolge.
* Die Bindung des Bundesministers an die Besetzungsvorschläge: §§ 10, 11 sagen dazu nichts.
* Die Zuleitung an die Präsidenten und die Beschlüsse der Personalsenate sind nur als Kette der Vorlagen erfasst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 11, 12 NO (Befugnisse, Ausschreibung, Vorschläge, Sprachen) | `no_ausschreibungsfrist_beidseitig`, `no_wechsel_grenzen`, `no_verspaetetes_gesuch`, `no_vorschlag_umfang`, `no_besetzung_stichtage_und_stationen`, `no_besetzung_erster_tag`

namespace AustrianLawLean.NO.Besetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 8: Gebiet -/

/-- **§ 8:** Die Befugnisse reichen im ganzen Bundesgebiet; für Handlungen im Ausland sagt die Bestimmung nichts.
    * @key p8/t1 -/
def befugnisImGebiet8 (stichtag : Datum) (imInland : Bool) : Option Ausgang :=
  if Datum.lt stichtag ⟨1977, 5, 1⟩ then none else some (if imInland then .besteht else .nichtGeregelt)

theorem no_bundesgebiet_beispiele :
    befugnisImGebiet8 ⟨2026, 12, 24⟩ true = some .besteht ∧ befugnisImGebiet8 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    befugnisImGebiet8 ⟨1977, 4, 30⟩ true = none := by decide

/-! ## § 10 Abs 2: Ausschreibung -/

/-- **§ 10 Abs 2:** Ist die Ausschreibung ordnungsgemäß bekanntgemacht: durch die Kammer, auf der Website der Österreichischen Notariatskammer (eine weitere Verlautbarung daneben ist frei), mit einem
    Kalendertag als Ende der Bewerbungsfrist, und liegen dazwischen mindestens 14 Tage? Bei einem Abstand von 15 Tagen oder mehr erfüllt, bei 13 oder weniger nicht,
    bei genau 14 je nach Zählweise offen. `none` vor dem 1. Jänner 2010 und vor 2000 (Zählung der Tage).
    * @key p10/abs2/satz1
    * @key p10/abs2/satz2
    * @key p10/abs2/satz3
    * @key p10/abs2/satz4 -/
def ausschreibungOrdnungsgemaess10 (durchKammer websiteOENK kalendertagAlsEnde : Bool) (bekanntmachung ende : Datum) : Option Wertung :=
  if Datum.lt bekanntmachung ⟨2010, 1, 1⟩ then none
  else
    let abstand := ende.toTag - bekanntmachung.toTag
    let frist : Wertung := if 15 ≤ abstand then .ja else if abstand ≤ 13 then .nein else .offen
    some (Wertung.und (Wertung.ofBool (durchKammer && websiteOENK && kalendertagAlsEnde)) frist)

theorem no_ausschreibungsfrist_beidseitig :
    ausschreibungOrdnungsgemaess10 true true true ⟨2026, 12, 1⟩ ⟨2026, 12, 14⟩ = some .nein ∧
    ausschreibungOrdnungsgemaess10 true true true ⟨2026, 12, 1⟩ ⟨2026, 12, 15⟩ = some .offen ∧
    ausschreibungOrdnungsgemaess10 true true true ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ = some .ja ∧
    ausschreibungOrdnungsgemaess10 false true true ⟨2026, 12, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    ausschreibungOrdnungsgemaess10 true false true ⟨2026, 12, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    ausschreibungOrdnungsgemaess10 true true false ⟨2026, 12, 1⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    ausschreibungOrdnungsgemaess10 true true true ⟨2009, 12, 31⟩ ⟨2010, 2, 1⟩ = none := by decide

/-! ## § 11 Abs 1 und 5: Gesuche -/

/-- Die Behandlung eines Gesuchs, was den Zeitpunkt betrifft. -/
inductive Zurueckweisung where
  | zurueckzuweisen
  | nichtWegenVerspaetung
  /-- Abs 5 nennt diesen Fall nicht. -/
  | nichtGeregelt
  /-- Ob das Gesuch rechtzeitig einlangte, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1 Satz 1 mit Abs 5:** Ein Gesuch, das am `eingang` bei der ausschreibenden Kammer einlangt, bei Fristende `ende`, `geeigneteRechtzeitig` rechtzeitig eingelangten Gesuchen
    geeigneter Bewerber und vor oder nach der Beschlussfassung über den Vorschlag.
    * @key p11/abs1/satz1
    * @key p11/abs5/satz1
    * @key p11/abs5/satz2 -/
def gesuch11 (ende eingang : Datum) (geeigneteRechtzeitig : Nat) (nachBeschluss : Bool) : Option Zurueckweisung :=
  if Datum.lt ende ⟨2024, 8, 1⟩ then none
  else some
    (if nachBeschluss then .zurueckzuweisen
     else match Fristende.rechtzeitigMitOderOhneVerschiebung ende eingang with
     | .ja => .nichtWegenVerspaetung
     | .offen => .offen
     | .nein => if 3 ≤ geeigneteRechtzeitig then .zurueckzuweisen else .nichtGeregelt)

/-- Am Endtag und danach, mit drei und mit zwei rechtzeitigen Gesuchen geeigneter Bewerber; 5. Dezember 2026 ist ein Samstag. -/
theorem no_verspaetetes_gesuch :
    gesuch11 ⟨2026, 12, 4⟩ ⟨2026, 12, 4⟩ 5 false = some .nichtWegenVerspaetung ∧
    gesuch11 ⟨2026, 12, 4⟩ ⟨2026, 12, 7⟩ 3 false = some .zurueckzuweisen ∧
    gesuch11 ⟨2026, 12, 4⟩ ⟨2026, 12, 7⟩ 2 false = some .nichtGeregelt ∧
    gesuch11 ⟨2026, 12, 5⟩ ⟨2026, 12, 7⟩ 3 false = some .offen ∧
    gesuch11 ⟨2026, 12, 5⟩ ⟨2026, 12, 8⟩ 3 false = some .zurueckzuweisen ∧
    gesuch11 ⟨2026, 12, 4⟩ ⟨2026, 12, 1⟩ 0 true = some .zurueckzuweisen := by decide

/-! ## § 10 Abs 3 bis 5: Stellenwechsel -/

/-- Ein Notar, der die Stelle wechseln will. -/
structure Wechselnder where
  geburt : Datum
  /-- Amtsantritt in der letzten Notarstelle. -/
  antrittLetzteStelle : Datum
  deriving DecidableEq, Repr

/-- Das 64. Lebensjahr ist am `stichtag` noch nicht vollendet und die Amtszeit in der letzten Stelle beträgt schon sechs Jahre (Lesart der Grenzen wie oben). -/
def wechselfaehig (w : Wechselnder) (stichtag : Datum) : Bool :=
  Ernennung.jungGenug w.geburt stichtag && Datum.le (w.antrittLetzteStelle.plusJahre 6) stichtag

/-- **§ 10 Abs 3 Satz 2:** Der Antrag auf Tausch ohne Ausschreibung ist unzulässig, wenn einer der beteiligten Notare 64 vollendet hat oder die Amtszeit eines der beiden in der letzten Stelle
    noch nicht sechs Jahre beträgt. Zulässig ist der Antrag nur, die Bewilligung bleibt Ermessen (‚kann‘).
    * @key p10/abs3/satz1
    * @key p10/abs3/satz2 -/
def tauschAntragZulaessig10 (antragTag : Datum) (a b : Wechselnder) : Option Bool :=
  if Datum.lt antragTag ⟨2010, 1, 1⟩ then none else some (wechselfaehig a antragTag && wechselfaehig b antragTag)

/-- **§ 10 Abs 4:** Die Bewerbung um eine andere Stelle: maßgebend ist das Ende der Bewerbungsfrist oder, wenn die Stelle erst später frei oder neu errichtet wird, dieser Zeitpunkt.
    * @key p10/abs4 -/
def bewerbungZulaessig10 (fristEnde : Datum) (spaeterFrei : Option Datum) (w : Wechselnder) : Option Bool :=
  if Datum.lt fristEnde ⟨2010, 1, 1⟩ then none else some (wechselfaehig w (spaeterFrei.getD fristEnde))

/-- **§ 10 Abs 5:** Eine Versetzung von Amts wegen ist nie zulässig; ein Wechsel setzt einen Antrag (Tausch) oder eine Bewerbung voraus.
    * @key p10/abs5 -/
inductive Wechselweg where
  | tausch (antragTag : Datum) (partner : Wechselnder)
  | bewerbung (fristEnde : Datum) (spaeterFrei : Option Datum)
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- Kann der Notar auf diesem Weg die Stelle wechseln (Zulässigkeit, nicht Bewilligung)? -/
def wechselZulaessig10 (w : Wechselnder) : Wechselweg → Option Bool
  | .tausch t p => tauschAntragZulaessig10 t w p
  | .bewerbung e s => bewerbungZulaessig10 e s w
  | .vonAmtsWegen => some false

/-- Geburt 15. März 1963 (64. Geburtstag 15. März 2027), Antritt 1. April 2021 (sechs Jahre am 1. April 2027). -/
def beispielWechsel : Wechselnder := { geburt := ⟨1963, 3, 15⟩, antrittLetzteStelle := ⟨2021, 4, 1⟩ }

theorem no_wechsel_grenzen :
    wechselZulaessig10 beispielWechsel (.bewerbung ⟨2027, 4, 1⟩ none) = some false ∧
    wechselZulaessig10 beispielWechsel (.bewerbung ⟨2027, 3, 14⟩ none) = some false ∧
    wechselZulaessig10 { beispielWechsel with geburt := ⟨1970, 1, 1⟩ } (.bewerbung ⟨2027, 3, 31⟩ none) = some false ∧
    wechselZulaessig10 { beispielWechsel with geburt := ⟨1970, 1, 1⟩ } (.bewerbung ⟨2027, 4, 1⟩ none) = some true ∧
    wechselZulaessig10 { beispielWechsel with antrittLetzteStelle := ⟨2010, 1, 1⟩ } (.bewerbung ⟨2027, 3, 14⟩ none) = some true ∧
    wechselZulaessig10 { beispielWechsel with antrittLetzteStelle := ⟨2010, 1, 1⟩ } (.bewerbung ⟨2027, 3, 15⟩ none) = some false ∧
    wechselZulaessig10 { beispielWechsel with antrittLetzteStelle := ⟨2010, 1, 1⟩ } (.bewerbung ⟨2027, 3, 1⟩ (some ⟨2027, 3, 20⟩)) = some false ∧
    wechselZulaessig10 { beispielWechsel with antrittLetzteStelle := ⟨2010, 1, 1⟩ } (.tausch ⟨2026, 12, 24⟩ beispielWechsel) = some false ∧
    wechselZulaessig10 { beispielWechsel with antrittLetzteStelle := ⟨2010, 1, 1⟩ } (.tausch ⟨2026, 12, 24⟩ { geburt := ⟨1980, 1, 1⟩, antrittLetzteStelle := ⟨2010, 1, 1⟩ }) = some true ∧
    wechselZulaessig10 beispielWechsel .vonAmtsWegen = some false := by decide

/-! ## § 11 Abs 2: Besetzungsvorschlag -/

/-- Die Stationen, die einen Besetzungsvorschlag machen und weiterreichen. -/
inductive Station where
  | notariatskammer
  | gerichtshofErsterInstanz
  | oberlandesgericht
  | bundesministerium
  deriving DecidableEq, Repr

/-- **§ 11 Abs 2 Satz 1 und 2:** Wohin die Station ihre Vorschläge zuleitet. Die Kammer an den Präsidenten des Gerichtshofs erster Instanz des Sprengels, dieser mit dem Vorschlag seines Personalsenats
    an den Präsidenten des Oberlandesgerichts, dieser mit beiden und dem seines Personalsenats an den Bundesminister.
    * @key p11/abs2/satz1
    * @key p11/abs2/satz2 -/
def naechsteStation : Station → Option Station
  | .notariatskammer => some .gerichtshofErsterInstanz
  | .gerichtshofErsterInstanz => some .oberlandesgericht
  | .oberlandesgericht => some .bundesministerium
  | .bundesministerium => none

/-- Die Zahl der Vorschläge, die dem Bundesminister vorliegen, wenn jede Station vor ihm einen macht. -/
def vorschlaegeBis : Station → Nat
  | .notariatskammer => 1
  | .gerichtshofErsterInstanz => 2
  | .oberlandesgericht => 3
  | .bundesministerium => 3

/-- **§ 11 Abs 2 Satz 3 und 4:** Wie viele Bewerber der Vorschlag in Reihung enthält: bei einer Stelle drei, soweit geeignete vorhanden sind; bei mehreren am selben Amtssitz doppelt so viele
    wie zu ernennen (Lesart: auch dann nicht mehr als geeignete).
    * @key p11/abs2/satz3
    * @key p11/abs2/satz4 -/
def vorschlagsgroesse11 (stellenAmSitz geeignete : Nat) : Nat :=
  min (if stellenAmSitz ≤ 1 then 3 else 2 * stellenAmSitz) geeignete

/-- Die übrigen Bewerber, die gesondert anzuführen sind. -/
def gesondertAnzufuehren11 (stellenAmSitz geeignete bewerber : Nat) : Nat := bewerber - vorschlagsgroesse11 stellenAmSitz geeignete

theorem no_vorschlag_umfang :
    vorschlagsgroesse11 1 5 = 3 ∧ vorschlagsgroesse11 1 2 = 2 ∧ vorschlagsgroesse11 2 5 = 4 ∧ vorschlagsgroesse11 2 3 = 3 ∧ vorschlagsgroesse11 3 10 = 6 ∧
    gesondertAnzufuehren11 1 5 7 = 4 ∧ gesondertAnzufuehren11 2 5 7 = 3 ∧ naechsteStation .oberlandesgericht = some .bundesministerium ∧
    naechsteStation .bundesministerium = none ∧ vorschlaegeBis .oberlandesgericht = 3 := by decide

/-! ## § 11 Abs 3: Reihungskriterien -/

/-- Die Kriterien des Abs 3 (Z 6 ist aufgehoben). -/
inductive Kriterium where
  | vertrauenswuerdigkeit
  | eignungFuerDieStelle
  | verwendungserfolgVerdiensteVerhalten
  | dauerDerVerwendung
  | faehigkeitenUndKenntnisse
  /-- Z 7: nur bei Gleichwertigkeit nach Z 1 bis 6. -/
  | persoenlicheVerhaeltnisse
  deriving DecidableEq, Repr

/-- **§ 11 Abs 3:** Die zu berücksichtigenden Kriterien; die persönlichen Verhältnisse nur, wenn die Bewerber nach Z 1 bis 6 gleichwertig sind.
    * @key p11/abs3/satz1
    * @key p11/abs3/z1
    * @key p11/abs3/z2
    * @key p11/abs3/z3
    * @key p11/abs3/z5
    * @key p11/abs3/z7 -/
def reihungskriterien11 (gleichwertig : Bool) : List Kriterium :=
  [.vertrauenswuerdigkeit, .eignungFuerDieStelle, .verwendungserfolgVerdiensteVerhalten, .dauerDerVerwendung, .faehigkeitenUndKenntnisse] ++
    (if gleichwertig then [.persoenlicheVerhaeltnisse] else [])

/-- **§ 11 Abs 3 Z 4:** Aufteilung einer praktischen Verwendung (in Monaten) in den Teil bis 14 Jahre und den darüber, der schwächer zu gewichten ist. Wie viel schwächer, sagt der Text nicht.
    * @key p11/abs3/z4 -/
def verwendungsanteile11 (monate : Nat) : Nat × Nat := (min monate 168, monate - 168)

theorem no_reihung_beispiele :
    reihungskriterien11 false = [.vertrauenswuerdigkeit, .eignungFuerDieStelle, .verwendungserfolgVerdiensteVerhalten, .dauerDerVerwendung, .faehigkeitenUndKenntnisse] ∧
    Kriterium.persoenlicheVerhaeltnisse ∈ reihungskriterien11 true ∧
    verwendungsanteile11 100 = (100, 0) ∧ verwendungsanteile11 168 = (168, 0) ∧ verwendungsanteile11 200 = (168, 32) := by decide

/-! ## § 11 Abs 6: Beilagen -/

/-- Der Stand, aus dem ein Bewerber kommt (Abs 6 Z 3 und 4). -/
inductive Bewerberstand where
  | notarOderKandidat
  | anderer
  deriving DecidableEq, Repr

/-- Was die Kammer dem Vorschlag beizuschließen hat. -/
inductive Beilage11 where
  | alleRechtzeitigenGesucheMitBelegen
  | nachweisDerBekanntmachung
  | strafregisterauskunftUeberVorgeschlagene
  | verwendungsbestaetigung
  | beurteilungDerKammer
  | dienstbeurteilungOderZeugnis
  | uebersichtstabelle
  deriving DecidableEq, Repr

/-- **§ 11 Abs 6:** Die Beilagen für die Gruppe der Bewerber. Die Dienstbeurteilung anderer Bewerber nur ‚gegebenenfalls‘.
    * @key p11/abs6/satz1
    * @key p11/abs6/satz2
    * @key p11/abs6/z1
    * @key p11/abs6/z2
    * @key p11/abs6/z3
    * @key p11/abs6/z4
    * @key p11/abs6/z5 -/
def beilagen11 (stand : Bewerberstand) : List Beilage11 :=
  [.alleRechtzeitigenGesucheMitBelegen, .nachweisDerBekanntmachung, .strafregisterauskunftUeberVorgeschlagene, .uebersichtstabelle] ++
    (match stand with
     | .notarOderKandidat => [.verwendungsbestaetigung, .beurteilungDerKammer]
     | .anderer => [.dienstbeurteilungOderZeugnis])

theorem no_beilagen_beispiele :
    Beilage11.verwendungsbestaetigung ∈ beilagen11 .notarOderKandidat ∧ Beilage11.beurteilungDerKammer ∈ beilagen11 .notarOderKandidat ∧
    Beilage11.verwendungsbestaetigung ∉ beilagen11 .anderer ∧ Beilage11.dienstbeurteilungOderZeugnis ∈ beilagen11 .anderer := by decide

/-! ## § 12: Sprachen -/

/-- **§ 12 Abs 1:** In welchen Sprachen des Sprengels das Oberlandesgericht die Bestätigung zu erteilen hat: wenn mehrere üblich sind, in denen, die bei der Ernennung nachgewiesen waren. Sonst keine Bestätigung.
    Sprachen sind Nummern.
    * @key p12/abs1 -/
def sprachbestaetigung12 (imSprengel nachgewiesen : List Nat) : List Nat :=
  if 2 ≤ imSprengel.length then imSprengel.filter (fun s => nachgewiesen.contains s) else []

/-- **§ 12 Abs 2 Satz 1:** Kann das Oberlandesgericht die Befugnis für alle Sprachen des Landes erteilen: nur bei mehreren üblichen Sprachen und ausgewiesener Kenntnis (‚kann‘).
    * @key p12/abs2/satz1 -/
def befugnisErteilbar12 (sprachenImLand : Nat) (kenntnisAllerAusgewiesen : Bool) : Bool := 2 ≤ sprachenImLand && kenntnisAllerAusgewiesen

/-- **§ 12 Abs 2 Satz 2:** Kann die Befugnis wieder entzogen werden: wenn Fehler bei Notariatsurkunden die nicht genügende Sprachkenntnis zeigen.
    * @key p12/abs2/satz2 -/
def befugnisEntziehbar12 (befugnisErteilt fehler : Bool) (zeigenUnkenntnis : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (befugnisErteilt && fehler)) zeigenUnkenntnis

theorem no_sprachen_beispiele :
    sprachbestaetigung12 [1, 2] [2, 3] = [2] ∧ sprachbestaetigung12 [1] [1] = [] ∧
    befugnisErteilbar12 2 true = true ∧ befugnisErteilbar12 1 true = false ∧ befugnisErteilbar12 2 false = false ∧
    befugnisEntziehbar12 true true .ja = .ja ∧ befugnisEntziehbar12 true false .ja = .nein ∧ befugnisEntziehbar12 false true .ja = .nein ∧
    befugnisEntziehbar12 true true .offen = .offen := by decide

/-- Vor der Fassung kein Ergebnis; die ganze Kette der Vorlagen und die Beilagen. -/
theorem no_besetzung_stichtage_und_stationen :
    tauschAntragZulaessig10 ⟨2009, 12, 31⟩ beispielWechsel beispielWechsel = none ∧
    bewerbungZulaessig10 ⟨2009, 12, 31⟩ none beispielWechsel = none ∧
    naechsteStation .notariatskammer = some .gerichtshofErsterInstanz ∧
    naechsteStation .gerichtshofErsterInstanz = some .oberlandesgericht ∧
    vorschlaegeBis .notariatskammer = 1 ∧
    vorschlaegeBis .gerichtshofErsterInstanz = 2 ∧
    vorschlaegeBis .bundesministerium = 3 ∧
    beilagen11 .notarOderKandidat = [.alleRechtzeitigenGesucheMitBelegen, .nachweisDerBekanntmachung, .strafregisterauskunftUeberVorgeschlagene, .uebersichtstabelle, .verwendungsbestaetigung, .beurteilungDerKammer] ∧
    beilagen11 .anderer = [.alleRechtzeitigenGesucheMitBelegen, .nachweisDerBekanntmachung, .strafregisterauskunftUeberVorgeschlagene, .uebersichtstabelle, .dienstbeurteilungOderZeugnis] := by decide

/-- Am ersten Tag der gelesenen Fassung gibt es ein Ergebnis, am Vortag nicht. -/
theorem no_besetzung_erster_tag :
    (befugnisImGebiet8 ⟨1977, 5, 1⟩ true).isSome = true ∧
    (ausschreibungOrdnungsgemaess10 true true true ⟨2010, 1, 1⟩ ⟨2010, 2, 1⟩).isSome = true ∧
    (gesuch11 ⟨2024, 8, 1⟩ ⟨2024, 8, 1⟩ 0 false).isSome = true ∧
    (gesuch11 ⟨2024, 7, 31⟩ ⟨2024, 7, 31⟩ 0 false).isSome = false ∧
    (tauschAntragZulaessig10 ⟨2010, 1, 1⟩ beispielWechsel beispielWechsel).isSome = true ∧
    (bewerbungZulaessig10 ⟨2010, 1, 1⟩ none beispielWechsel).isSome = true := by decide

end AustrianLawLean.NO.Besetzung
