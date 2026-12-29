import AustrianLawLean.ASVG.Rentenaenderung183
import AustrianLawLean.ASVG.Unfallheilbehandlung189
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Anfall, Ruhen und vorläufige Versehrtenrente (§§ 204, 208, 209 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 204 (`NOR40206230`), § 208 (`NOR12093702`), § 209 (`NOR12093703`).

Zitate:
* **§ 204 ASVG:**
  * § 204 Abs 1: „Besteht für eine durch einen Arbeitsunfall oder eine Berufskrankheit verursachte Arbeitsunfähigkeit ein Anspruch auf Krankengeld aus der Krankenversicherung nach diesem Bundesgesetz, so fällt die Versehrtenrente mit dem Tage nach dem Wegfall des Krankengeldes, spätestens mit Beginn der 27. Woche nach dem Eintritt des Versicherungsfalles an.“
  * § 204 Abs 1a: „Tritt der Arbeitsunfall oder die Berufskrankheit während des Bezugs von Wiedereingliederungsgeld (§ 143d) ein, so fällt die Versehrtenrente mit dem Tag nach dem Ende der durch diesen Versicherungsfall bedingten Arbeitsunfähigkeit, spätestens mit Beginn der 27. Woche nach dem Eintritt des Versicherungsfalls an.“
  * § 204 Abs 2: „Den in der Unfallversicherung gemäß § 7 Z. 2 lit. a und Z. 3 lit. b teilversicherten Personen, sofern sie keinen Anspruch auf Krankengeld haben (§ 472 Abs. 3 erster Satz), fällt die Versehrtenrente vom Tage nach dem Wegfall der durch den Arbeitsunfall oder die Berufskrankheit verursachten Arbeitsunfähigkeit, wenn aber der Gehaltsbezug früher eingestellt wird, vom Tage nach dessen Einstellung an.“
  * § 204 Abs 3 Satz 1: „Bei den im § 192 angeführten Versicherten fällt die Versehrtenrente mit dem Beginn des dritten Monates nach dem Eintritt des Versicherungsfalles an.“
  * § 204 Abs 3 Satz 2: „Die Satzung kann bestimmen, daß die Versehrtenrente bei Gefährdung des Lebensunterhaltes auch zu einem früheren Zeitpunkt nach dem Eintritt des Versicherungsfalles anfällt.“
  * § 204 Abs 4: „Bei den in der Unfallversicherung nach § 8 Abs. 1 Z 3 lit. h, i und l Teilversicherten fällt die Versehrtenrente mit dem Zeitpunkt an, in dem der Schulbesuch voraussichtlich abgeschlossen gewesen und der Eintritt in das Erwerbsleben erfolgt wäre.“
  * § 204 Abs 5: „In allen übrigen Fällen fällt die Versehrtenrente mit dem Tage nach dem Eintritt des Versicherungsfalles an.“
* **§ 208 ASVG:**
  * § 208 Satz 1: „Wird einem Versehrten wegen der Folgen eines Arbeitsunfalles oder wegen einer Berufskrankheit Anstaltspflege aus der Krankenversicherung oder Unfallversicherung gewährt, so ruht während dieser Zeit die auf Grund dieses Versicherungsfalles gebührende Versehrtenrente einschließlich allfälliger Kinderzuschüsse.“
  * § 208 Satz 2: „Das Ruhen tritt jedoch in dem Ausmaß nicht ein, in dem die Rente unmittelbar vor der Anstaltspflege bzw. vor Beginn einer die Anstaltspflege verursachenden Arbeitsunfähigkeit gebührte.“
* **§ 209 ASVG:**
  * § 209 Abs 1 Satz 1: „Kann die Versehrtenrente während der ersten zwei Jahre nach dem Eintritt des Versicherungsfalles wegen der noch nicht absehbaren Entwicklung der Folgen des Arbeitsunfalles oder der Berufskrankheit ihrer Höhe nach noch nicht als Dauerrente festgestellt werden, so hat der Träger der Unfallversicherung die Versehrtenrente als vorläufige Rente zu gewähren.“
  * § 209 Abs 1 Satz 2: „Spätestens mit Ablauf des zweijährigen Zeitraumes ist die Versehrtenrente als Dauerrente festzustellen; diese Feststellung setzt eine Änderung der Verhältnisse (§ 183 Abs. 1) nicht voraus und ist an die Grundlagen für die Berechnung der vorläufigen Rente nicht gebunden.“
  * § 209 Abs 2 Satz 1: „Ist zu erwarten, daß nur eine vorläufige Versehrtenrente zu gewähren ist, so kann der Träger der Unfallversicherung den Versehrten durch eine Gesamtvergütung in der Höhe des voraussichtlichen Rentenaufwandes abfinden.“
  * § 209 Abs 2 Satz 2: „Nach Ablauf des dieser Vergütung zugrunde gelegten Zeitraumes ist auf Antrag unter den Voraussetzungen des § 203 die entsprechende Versehrtenrente zu gewähren, und zwar ab dem auf den Ablauf dieses Zeitraumes folgenden Tag, wenn der Antrag innerhalb von zwei Jahren gestellt wird, ansonsten ab dem Tag der Antragstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, Justiz (§ 204: 3 Treffer, § 208: 3, § 209: 16, davon die ersten 10). VwGH und VfGH nicht abgefragt.

* **OGH RS0084262** (`ECLI:AT:OGH0002:1991:RS0084262`): Auch ein ruhender Krankengeldanspruch hält den Anfall bis zur 27. Woche auf (§ 204 Abs 1).
* **OGH RS0054043** (`ECLI:AT:OGH0002:1992:RS0054043`): Keine verfassungsrechtlichen Bedenken gegen § 204 Abs 3.
* **OGH RS0083624** (`ECLI:AT:OGH0002:1992:RS0083624`): Für Versicherte nach § 192 fällt auch die Heilbehandlung erst mit dem dritten Monat an; die Rechnung steht in `ASVG.Unfallheilbehandlung189`.
* **OGH RS0129815** (`ECLI:AT:OGH0002:2014:RS0129815`): »Bestand vor dem Eintritt der Arbeitsunfähigkeit, die die Rehabilitation in Anstaltspflege notwendig machte, noch keine Minderung der Erwerbsfähigkeit und damit auch kein Bezug von Versehrtenrente, ruht der Anspruch auf Versehrtenrente für die Dauer der Anstaltspflege«.
* **OGH RS0108291** (`ECLI:AT:OGH0002:1997:RS0108291`) und **RS0084291** (`ECLI:AT:OGH0002:1992:RS0084291`): Es ruhen nur die Erhöhungen, die aus der Verschlechterung folgen; der Anspruch selbst bleibt.
* **OGH RS0084296** (`ECLI:AT:OGH0002:1989:RS0084296`), **RS0084331** (`ECLI:AT:OGH0002:1989:RS0084331`), **RS0084336** (`ECLI:AT:OGH0002:1989:RS0084336`), **RS0084181** (`ECLI:AT:OGH0002:1989:RS0084181`): Die Dauerrente ist möglichst bald festzustellen, ohne Bindung an die vorläufige Rente; siehe `ASVG.Rentenaenderung183`.
* **OGH RS0116511** (`ECLI:AT:OGH0002:2002:RS0116511`): Des Antrags nach Abs 2 bedarf es nur, wenn die Gesamtvergütung schon rechtskräftig zuerkannt wurde.
* **OGH RS0084304** (`ECLI:AT:OGH0002:1987:RS0084304`), **RS0128142** (`ECLI:AT:OGH0002:2012:RS0128142`), **RS0084366** (`ECLI:AT:OGH0002:1993:RS0084366`), **RS0116509** (`ECLI:AT:OGH0002:2002:RS0116509`): Verfahren zu vorläufiger Rente, befristeter Dauerrente und Gesamtrente (Klagerecht, neuer Antrag, gerichtliche Bildung); nicht modelliert. Ein Rechtssatz eines Oberlandesgerichtes (RG0000066) betrifft die Bindung bei der ersten Dauerrente.

## Spannungen

* **Frühjahr 2020.** Eine eigene Regel des ASVG zu dieser Antragsfrist habe ich in den §§ 733, 734 und 736 bis 740 nicht gefunden. Ob § 2 1. COVID-19-JuBG oder das COVID-19-VwBG die Zweijahresfrist vom 22. März bis 30. April 2020 gehemmt hat, ist offen; berührte Anträge im Zeitraum der möglichen Verlängerung bleiben ohne Antwort.
* **Beginn der 27. Woche.** Ob der Unfalltag zur ersten Woche zählt, sagt der Text nicht; der Anfall ist daher an diesem Tag offen (wie bei § 195 Abs 5 in `ASVG.Unfallheilbehandlung189`).
* **Beginn des dritten Monats.** Ob Kalender- oder Fristmonate gemeint sind, sagt der Text nicht; zwischen dem gleichnamigen Tag zwei Monate nach dem Eintritt und dem 1. des dritten folgenden Kalendermonats ist der Anfall offen.

## Befunde

* Vor dem Ende des Krankengeldes ist die Rente nicht fällig, aber spätestens mit der 27. Woche, auch wenn das Krankengeld weiterläuft (`asvg_204_spaetestens_27`).
* Anstaltspflege nimmt nur den Zuwachs: Bezog die versehrte Person vorher nichts, ruht alles (`asvg_208_ohne_vorbezug`).

## Annahmen

* Die Zuordnung zu den Gruppen des § 204 (Krankengeldanspruch, Wiedereingliederungsgeld, Teilversicherung, § 192) ist Eingabe. Treffen die Angaben mehrere Absätze zugleich, antwortet das Modell nicht.
* Die erste Fassung ist ab 1. Juli 2018 gerechnet (§ 204 idF BGBl. I Nr. 54/2018), § 208 ab 1. Jänner 1973, § 209 ab 1. Jänner 1977; davor `offen` bzw. `none`.

## Nicht modelliert

* Wann der Schulbesuch ‚voraussichtlich‘ abgeschlossen wäre, ist eine Prognose (Eingabe).
* Verfahren nach § 209 (Bescheid, Klage, gerichtliche Bildung der Dauerrente), Höhe der Gesamtvergütung (Prognose und Ermessen).

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen
-/

-- Modultabelle: §§ 204, 208, 209 ASVG, OGH RS0084262, RS0129815 | `asvg_204_spaetestens_27`, `asvg_208_ohne_vorbezug`, `asvg_209_antragsfrist`

namespace AustrianLawLean.ASVG.Rentenanfall204

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristkalender)

/-! ## § 204: Anfall der Versehrtenrente -/

/-- Die Tatsachen für § 204. Die Gruppen sind Angaben zur Person; `none` bei einem Ende heißt: noch nicht eingetreten. -/
structure Anfallfall where
  /-- Eintritt des Versicherungsfalles. -/
  unfall : Datum
  /-- Anspruch auf Krankengeld aus der Krankenversicherung nach dem ASVG für die verursachte Arbeitsunfähigkeit (auch ruhend). -/
  krankengeld : Bool
  /-- Letzter Tag des Krankengeldes. -/
  krankengeldBis : Option Datum
  /-- Der Versicherungsfall trat während des Bezugs von Wiedereingliederungsgeld ein. -/
  wiedereingliederung : Bool
  /-- Letzter Tag der durch den Versicherungsfall bedingten Arbeitsunfähigkeit. -/
  arbeitsunfaehigBis : Option Datum
  /-- Teilversichert nach § 7 Z 2 lit a oder Z 3 lit b. -/
  teilversichert7 : Bool
  /-- Letzter Tag des Gehaltsbezugs, wenn er eingestellt wurde. -/
  gehaltBis : Option Datum
  /-- Versicherte nach § 192. -/
  person192 : Bool
  /-- Teilversichert nach § 8 Abs 1 Z 3 lit h, i oder l (Schule, Studium, letztes Kindergartenjahr). -/
  teilversichert8 : Bool
  /-- Tag, an dem nach dem Schulbesuch der Eintritt in das Erwerbsleben erfolgt wäre (Prognose). -/
  erwerbseintritt : Option Datum

/-- Ein Fall ohne besondere Merkmale: die übrigen Versicherten des Abs 5. -/
def uebrig (unfall : Datum) : Anfallfall :=
  { unfall := unfall, krankengeld := false, krankengeldBis := none, wiedereingliederung := false, arbeitsunfaehigBis := none,
    teilversichert7 := false, gehaltBis := none, person192 := false, teilversichert8 := false, erwerbseintritt := none }

/-- Beginn der 27. Woche nach dem Eintritt: offen zwischen dem 182. und dem 183. Tag danach (ob der Unfalltag zur ersten
    Woche zählt, sagt der Text nicht). -/
def woche27 (unfall : Datum) : Ende := .offen (Datum.toTag unfall + 182) (Datum.toTag unfall + 183)

/-- ‚Mit dem Tage nach‘ dem Ende `ende`, spätestens mit Beginn der 27. Woche. -/
def nachEndeSpaetestens (unfall : Datum) (ende : Option Datum) : Ende :=
  let w := woche27 unfall
  match ende with
  | none => w
  | some d => Ende.aus (min (Datum.toTag d + 1) w.frueh) (min (Datum.toTag d + 1) w.spaet)

/-- Beginn des dritten Monats nach dem Eintritt: offen zwischen dem gleichnamigen Tag zwei Monate danach und dem 1. des
    dritten folgenden Kalendermonats. -/
def dritterMonat (unfall : Datum) : Ende :=
  Ende.aus (Datum.toTag (Datum.plusMonate unfall 2))
    (Datum.toTag (Datum.plusMonate ⟨unfall.jahr, unfall.monat, 1⟩ 3))

/-- Die Absätze, die nach den Angaben greifen. -/
def gruppen (f : Anfallfall) : List Nat :=
  (if f.krankengeld then [1] else []) ++ (if f.wiedereingliederung then [11] else []) ++
  (if f.teilversichert7 && !f.krankengeld then [2] else []) ++ (if f.person192 then [3] else []) ++
  (if f.teilversichert8 then [4] else [])

/-- § 204: Anfallstag der Versehrtenrente (als Tageszahl, `Datum.toTag`). `none`: Die Angaben greifen in mehrere Absätze,
    der Tag hängt an einem noch nicht eingetretenen Ende oder der Versicherungsfall liegt vor dem 1. 7. 2018.
    @key 10008147/p204/abs1
    @key 10008147/p204/abs1a
    @key 10008147/p204/abs2
    @key 10008147/p204/abs3/satz1
    @key 10008147/p204/abs4
    @key 10008147/p204/abs5 -/
def anfall (f : Anfallfall) : Option Ende :=
  if Datum.lt f.unfall ⟨2018, 7, 1⟩ then none
  else match gruppen f with
    | [] => some (.am (Datum.toTag f.unfall + 1))
    | [1] => some (nachEndeSpaetestens f.unfall f.krankengeldBis)
    | [11] => some (nachEndeSpaetestens f.unfall f.arbeitsunfaehigBis)
    | [2] =>
      match f.arbeitsunfaehigBis, f.gehaltBis with
      | none, none => none
      | some a, none => some (.am (Datum.toTag a + 1))
      | none, some g => some (.am (Datum.toTag g + 1))
      | some a, some g => some (.am (min (Datum.toTag a) (Datum.toTag g) + 1))
    | [3] => some (dritterMonat f.unfall)
    | [4] => f.erwerbseintritt.map (fun d => .am (Datum.toTag d))
    | _ => none

/-- § 204 Abs 3 Satz 2: Eine Satzung kann bei Gefährdung des Lebensunterhalts einen früheren Anfall nach dem Eintritt
    vorsehen. `ja`: Der Tag `tag` liegt nach dem Eintritt und vor dem Regelanfall, die Satzung bestimmt es und die
    Gefährdung besteht; der Text ordnet dann nur ‚kann‘ an.
    @key 10008147/p204/abs3/satz2 -/
def fruehererAnfallZulaessig (f : Anfallfall) (satzung : Bool) (gefaehrdet : Wertung) (tag : Datum) : Wertung :=
  if !f.person192 then .nein
  else if !satzung then .nein
  else if !(Datum.lt f.unfall tag) then .nein
  else if (dritterMonat f.unfall).spaet ≤ Datum.toTag tag then .nein
  else gefaehrdet

/-! ## § 208: Ruhen bei Anstaltspflege -/

/-- § 208: der ruhende Teil der Rente samt Kinderzuschüssen in Cent, während Anstaltspflege wegen der Folgen dieses
    Versicherungsfalles gewährt wird. `vorher`: die Rente, die unmittelbar vor der Anstaltspflege bzw. vor Beginn der
    verursachenden Arbeitsunfähigkeit gebührte. Ohne solche Anstaltspflege ordnet § 208 kein Ruhen an (`none`).
    @key 10008147/p208/t1/satz1
    @key 10008147/p208/t1/satz2 -/
def ruht (tag : Datum) (anstaltspflegeWegenFolgen : Bool) (rente vorher : Nat) : Option Nat :=
  if Datum.lt tag ⟨1973, 1, 1⟩ then none
  else if anstaltspflegeWegenFolgen then some (rente - min vorher rente) else none

/-! ## § 209: vorläufige Rente und Gesamtvergütung -/

/-- § 209 Abs 1 Satz 1: Muss während der ersten zwei Jahre eine vorläufige Rente gewährt werden? `anspruch203`: Die
    Versehrtenrente gebührt dem Grunde nach (§ 203: Minderung über drei Monate hinaus mindestens 20 bzw. 50 v. H.); nur dann
    kommt es darauf an, ob die Höhe der
    Dauerrente wegen noch nicht absehbarer Entwicklung der Folgen noch nicht feststellbar ist? Nach Ablauf der zwei Jahre
    ist eine Dauerrente festzustellen (`ASVG.Rentenaenderung183.neuBemessung`); am Jahrestag offen.
    @key 10008147/p209/abs1/satz1 -/
def vorlaeufigPflicht (versFall tag : Datum) (anspruch203 nichtAbsehbar : Wertung) : Wertung :=
  if Datum.lt tag ⟨1977, 1, 1⟩ then .offen
  else
    let v := Wertung.und anspruch203 nichtAbsehbar
    match Rentenaenderung183.nachJahrestag versFall 2 tag with
    | .ja => .nein
    | .nein => v
    | .offen => if v = .nein then .nein else .offen

/-- Ergebnis einer Befugnis. -/
inductive Befugnis where
  | kann
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 209 Abs 2 Satz 1: Ist nur eine vorläufige Rente zu erwarten, kann der Träger durch eine Gesamtvergütung abfinden;
    sonst sagt der Satz nichts.
    @key 10008147/p209/abs2/satz1 -/
def gesamtverguetung (nurVorlaeufigZuErwarten : Wertung) : Befugnis :=
  match nurVorlaeufigZuErwarten with
  | .ja => .kann
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Läuft eine Frist von `beginn` bis `ende` durch die Zeit vom 22. März bis 30. April 2020 (`Grundlagen.GrundverkehrFrist`)? -/
def covidBeruehrt (beginn ende : Datum) : Bool :=
  Datum.le beginn GrundverkehrFrist.covidEnde && Datum.le GrundverkehrFrist.covidBeginn ende

/-- § 209 Abs 2 Satz 2: Ab wann gebührt die Rente nach Ablauf des abgefundenen Zeitraumes (`ende`, letzter Tag)? Bei Antrag
    innerhalb von zwei Jahren ab dem Folgetag, sonst ab dem Antragstag. Die Zweijahresfrist läuft ab dem Ende (Annahme);
    ob ihr Ende auf einem freien Tag rückt, sagt die Regel `r` mit dem Kalender `k`. Lief die Frist durch die Zeit vom
    22. März bis 30. April 2020, ist offen, ob eine Hemmung (40 Tage) sie verlängert hat (§ 2 1. COVID-19-JuBG, COVID-19-VwBG):
    Ein Antrag nach dem gewöhnlichen, aber nicht nach dem um 40 Tage verlängerten Ende bleibt `none`. `none` auch: Der Antrag
    fällt zwischen die beiden möglichen Enden, oder die Voraussetzungen des § 203 sind nicht bejaht.
    @key 10008147/p209/abs2/satz2 -/
def renteNachVerguetung (r : Regel) (k : Fristkalender) (ende antrag : Datum) (voraussetzungen203 : Wertung) :
    Option Datum :=
  if voraussetzungen203 ≠ .ja then none
  else
    let letzter := Datum.toTag (Datum.plusJahre ende 2)
    match (r.ende k letzter).rechtzeitig (Datum.toTag antrag) with
    | .ja => some (Datum.folgetag ende)
    | .offen => none
    | .nein =>
      if covidBeruehrt ende (Datum.plusJahre ende 2) &&
          decide ((r.ende k (letzter + 40)).rechtzeitig (Datum.toTag antrag) ≠ .nein) then none
      else some antrag

/-! ## Sätze -/

set_option maxRecDepth 20000 in
/-- § 204 Abs 1: Läuft das Krankengeld weiter, fällt die Rente spätestens mit der 27. Woche an; endet es früher, mit dem
    Tag danach. -/
theorem asvg_204_spaetestens_27 :
    anfall { uebrig ⟨2026, 1, 5⟩ with krankengeld := true } =
      some (.offen (Datum.toTag ⟨2026, 7, 6⟩) (Datum.toTag ⟨2026, 7, 7⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with krankengeld := true, krankengeldBis := some ⟨2026, 3, 31⟩ } =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with krankengeld := true, krankengeldBis := some ⟨2026, 8, 31⟩ } =
      some (.offen (Datum.toTag ⟨2026, 7, 6⟩) (Datum.toTag ⟨2026, 7, 7⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with krankengeld := true, krankengeldBis := some ⟨2026, 7, 5⟩ } =
      some (.am (Datum.toTag ⟨2026, 7, 6⟩)) := by decide

set_option maxRecDepth 20000 in
/-- § 204 Abs 1a: Bei Unfall während Wiedereingliederungsgeld zählt das Ende der Arbeitsunfähigkeit, mit derselben
    Obergrenze. -/
theorem asvg_204_wiedereingliederung :
    anfall { uebrig ⟨2026, 1, 5⟩ with wiedereingliederung := true, arbeitsunfaehigBis := some ⟨2026, 2, 10⟩ } =
      some (.am (Datum.toTag ⟨2026, 2, 11⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with wiedereingliederung := true } =
      some (.offen (Datum.toTag ⟨2026, 7, 6⟩) (Datum.toTag ⟨2026, 7, 7⟩)) := by decide

set_option maxRecDepth 20000 in
/-- § 204 Abs 2: Es zählt der frühere von Ende der Arbeitsunfähigkeit und Einstellung des Gehalts; mit Krankengeld gilt
    Abs 1. -/
theorem asvg_204_teilversicherte :
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true, arbeitsunfaehigBis := some ⟨2026, 3, 1⟩, gehaltBis := some ⟨2026, 2, 1⟩ } = some (.am (Datum.toTag ⟨2026, 2, 2⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true, arbeitsunfaehigBis := some ⟨2026, 1, 20⟩, gehaltBis := some ⟨2026, 2, 1⟩ } = some (.am (Datum.toTag ⟨2026, 1, 21⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true, arbeitsunfaehigBis := some ⟨2026, 1, 20⟩ } =
      some (.am (Datum.toTag ⟨2026, 1, 21⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true, gehaltBis := some ⟨2026, 2, 1⟩ } =
      some (.am (Datum.toTag ⟨2026, 2, 2⟩)) ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true } = none ∧
    anfall { uebrig ⟨2026, 1, 5⟩ with teilversichert7 := true, krankengeld := true, krankengeldBis := some ⟨2026, 2, 1⟩, arbeitsunfaehigBis := some ⟨2026, 3, 1⟩ } =
      some (.am (Datum.toTag ⟨2026, 2, 2⟩)) := by decide

set_option maxRecDepth 20000 in
/-- § 204 Abs 3 bis 5: § 192 mit dem dritten Monat, Teilversicherte nach § 8 mit dem gedachten Erwerbseintritt, sonst
    der Tag nach dem Unfall; widersprüchliche Angaben ergeben keine Antwort, ebenso ein Unfall vor dem 1. 7. 2018. -/
theorem asvg_204_uebrige_gruppen :
    anfall { uebrig ⟨2026, 3, 15⟩ with person192 := true } =
      some (.offen (Datum.toTag ⟨2026, 5, 15⟩) (Datum.toTag ⟨2026, 6, 1⟩)) ∧
    anfall { uebrig ⟨2026, 3, 15⟩ with teilversichert8 := true, erwerbseintritt := some ⟨2030, 7, 1⟩ } =
      some (.am (Datum.toTag ⟨2030, 7, 1⟩)) ∧
    anfall { uebrig ⟨2026, 3, 15⟩ with teilversichert8 := true } = none ∧
    anfall (uebrig ⟨2026, 3, 15⟩) = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) ∧
    anfall { uebrig ⟨2026, 3, 15⟩ with person192 := true, krankengeld := true } = none ∧
    anfall (uebrig ⟨2018, 6, 30⟩) = none ∧ anfall (uebrig ⟨2018, 7, 1⟩) = some (.am (Datum.toTag ⟨2018, 7, 2⟩)) := by
  decide

set_option maxRecDepth 20000 in
/-- § 204 Abs 3 Satz 2: Die frühere Anfallszeit braucht Satzung, Gefährdung und einen Tag zwischen Eintritt und
    Regelanfall. -/
theorem asvg_204_satzung :
    let f := { uebrig ⟨2026, 3, 15⟩ with person192 := true }
    fruehererAnfallZulaessig f true .ja ⟨2026, 4, 1⟩ = .ja ∧
    fruehererAnfallZulaessig f true .offen ⟨2026, 4, 1⟩ = .offen ∧
    fruehererAnfallZulaessig f true .nein ⟨2026, 4, 1⟩ = .nein ∧
    fruehererAnfallZulaessig f false .ja ⟨2026, 4, 1⟩ = .nein ∧
    fruehererAnfallZulaessig f true .ja ⟨2026, 3, 15⟩ = .nein ∧
    fruehererAnfallZulaessig f true .ja ⟨2026, 3, 16⟩ = .ja ∧
    fruehererAnfallZulaessig f true .ja ⟨2026, 5, 31⟩ = .ja ∧
    fruehererAnfallZulaessig f true .ja ⟨2026, 6, 1⟩ = .nein ∧
    fruehererAnfallZulaessig (uebrig ⟨2026, 3, 15⟩) true .ja ⟨2026, 4, 1⟩ = .nein := by decide

/-- § 208: Ohne Vorbezug ruht alles; mit Vorbezug nur der Zuwachs; ohne Anstaltspflege ordnet § 208 nichts an. -/
theorem asvg_208_ohne_vorbezug :
    ruht ⟨2026, 1, 1⟩ true 80000 0 = some 80000 ∧
    ruht ⟨2026, 1, 1⟩ true 80000 50000 = some 30000 ∧
    ruht ⟨2026, 1, 1⟩ true 80000 80000 = some 0 ∧
    ruht ⟨2026, 1, 1⟩ true 80000 90000 = some 0 ∧
    ruht ⟨2026, 1, 1⟩ false 80000 0 = none ∧
    ruht ⟨1972, 12, 31⟩ true 80000 0 = none ∧ ruht ⟨1973, 1, 1⟩ true 80000 0 = some 80000 := by decide

/-- § 209 Abs 1 Satz 1: vor dem zweiten Jahrestag zählen der Anspruch dem Grunde nach und die Absehbarkeit, danach gibt es keine vorläufige Rente mehr. -/
theorem asvg_209_vorlaeufig :
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ .ja .ja = .ja ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ .ja .nein = .nein ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .ja = .offen ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ .ja .nein = .nein ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 3, 2⟩ .ja .ja = .nein ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ .nein .ja = .nein ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ .offen .ja = .offen ∧
    vorlaeufigPflicht ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ .nein .ja = .nein ∧
    vorlaeufigPflicht ⟨1975, 3, 1⟩ ⟨1976, 12, 31⟩ .ja .ja = .offen ∧
    gesamtverguetung .ja = .kann ∧ gesamtverguetung .nein = .nichtGeregelt ∧ gesamtverguetung .offen = .offen := by
  decide

/-- § 209 Abs 2 Satz 2: Zeitraum endet am 30. 4. 2024, Zweijahresfrist rechnerisch bis Donnerstag, 30. 4. 2026. Antrag bis
    dahin wirkt ab 1. 5. 2024, ein Tag später ab dem Antragstag. -/
theorem asvg_209_antragsfrist :
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2024, 4, 30⟩ ⟨2026, 4, 30⟩ .ja = some ⟨2024, 5, 1⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2024, 4, 30⟩ ⟨2026, 5, 4⟩ .ja = some ⟨2026, 5, 4⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2024, 4, 30⟩ ⟨2026, 4, 30⟩ .offen = none := by
  decide

set_option maxRecDepth 20000 in
/-- Fristen durch das Frühjahr 2020: Zeitraum endet am 30. 4. 2019, die Frist rechnerisch am 30. 4. 2021 und läuft damit
    durch die Zeit; ein Antrag knapp danach ist offen, ein viel späterer wirkt ab dem Antragstag. -/
theorem asvg_209_covid :
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2019, 4, 30⟩ ⟨2021, 5, 14⟩ .ja = none ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2019, 4, 30⟩ ⟨2021, 8, 2⟩ .ja = some ⟨2021, 8, 2⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2019, 4, 30⟩ ⟨2021, 4, 30⟩ .ja = some ⟨2019, 5, 1⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2019, 4, 30⟩ ⟨2021, 6, 9⟩ .ja = none ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2019, 4, 30⟩ ⟨2021, 6, 10⟩ .ja = some ⟨2021, 6, 10⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2018, 1, 10⟩ ⟨2020, 1, 20⟩ .ja = some ⟨2020, 1, 20⟩ ∧
    renteNachVerguetung .avg33 Fristende.kalender2026 ⟨2018, 6, 1⟩ ⟨2020, 6, 10⟩ .ja = none ∧
    covidBeruehrt ⟨2020, 4, 30⟩ ⟨2022, 4, 30⟩ = true ∧ covidBeruehrt ⟨2020, 5, 1⟩ ⟨2022, 5, 1⟩ = false ∧
    covidBeruehrt ⟨2018, 3, 22⟩ ⟨2020, 3, 22⟩ = true ∧ covidBeruehrt ⟨2018, 3, 21⟩ ⟨2020, 3, 21⟩ = false := by decide

/-- § 209 Abs 1: Der erste gerechnete Tag ist der 1. Jänner 1977. -/
theorem asvg_209_stichtag : vorlaeufigPflicht ⟨1976, 1, 1⟩ ⟨1977, 1, 1⟩ .ja .ja = .ja := by decide

end AustrianLawLean.ASVG.Rentenanfall204
