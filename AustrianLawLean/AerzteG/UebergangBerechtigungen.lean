import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AerzteG.Notarzt

/-!
# Ärztegesetz 1998: Berechtigungen, die aus altem Recht fortwirken (§§ 205, 209, 210, 212, 220, 241, 250, 254b Abs 1 und 4)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 205 (`NOR12142843`), § 209 (`NOR40080348`), § 210 (`NOR40072058`), § 212 (`NOR12142850`), § 220 (`NOR40072060`),
§ 241 (`NOR40211908`), § 250 (`NOR40260716`), § 254b (`NOR40279721`).

Wer aus einer früheren Regelung heute noch eine Berechtigung hat und was sie heißt. Jedes Ergebnis beantwortet nur, ob die
genannte Übergangsbestimmung trägt: Trägt sie nicht, können andere Wege zum selben Ziel führen.

Zitate:
* **§ 205** (Auszug): „denen die venia docendi für das gesamte Gebiet eines Sonderfaches oder für ein Teilgebiet desselben
  längstens bis 31. Dezember 1989 verliehen wurde, gelten als Fachärzte“
* **§ 210 Abs 2 Satz 2:** „Die §§ 16a und 17 des Ärztegesetzes 1984 sind für diese Bescheide mit der Maßgabe anzuwenden, dass der
  Erwerb der österreichischen Staatsbürgerschaft kein Anlass zur Zurücknahme der Bewilligung ist.“
* **§ 212:** „Nach dem Ärztegesetz 1984 im Zeitpunkt seines Außerkrafttretens bestehende Ansprüche und Anwartschaften auf
  Versorgungs- oder Unterstützungsleistungen aus dem Wohlfahrtsfonds bleiben unberührt.“
* **§ 241 Abs 1** (Auszug): „bis zum Ablauf des 30. Juni 2022 bisherige Lehrgänge gemäß § 40 in der Fassung vor der Novelle BGBl. I
  Nr. 59/2018 begonnen oder absolviert haben, sind unter der Voraussetzung der regelmäßigen Absolvierung der erforderlichen
  Fortbildung weiterhin berechtigt“
* **§ 250 Satz 2:** „Diese Frist ist nicht verlängerbar.“
* **§ 254b Abs 1** (Auszug): „die am 1. Juli 2026 über eine Bewilligung zur Haltung einer ärztlichen Hausapotheke gemäß § 29
  ApoG verfügen, haben dies bis spätestens 30. Juni 2027 der Österreichischen Ärztekammer zu melden.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze, Normsuche „ÄrzteG §N“ und „ÄrzteG 1998 §N“): Justiz, VwGH und VfGH zu §§ 205, 209, 210,
212, 220, 241 und 250 je kein Treffer. § 254b: Justiz kein Treffer; VwGH und VfGH nicht abgefragt.

## Spannungen

### Zahnärzte: Erlöschen nach Abs 2 und Verbleib nach Abs 4

**Art:** Wortlaut. **Wortlaut:** § 220 Abs 2 lässt die „Kammerangehörigkeit“ aller Zahnärzte erlöschen, die nicht nach Abs 1 als
Arzt eingetragen sind; Abs 4 lässt außerordentliche Angehörige, ausgenommen die Personen nach Abs 3, „weiterhin“ Angehörige.
**Modell:** `zahnaerztlicheKammer` liest Abs 4 als besondere Regel für außerordentliche Angehörige.

### Begonnener Notarztlehrgang

**Art:** Wortlaut. **Wortlaut:** § 241 Abs 1 nennt auch Personen, die einen Lehrgang bis 30. Juni 2022 nur „begonnen“ haben, und
sagt, sie seien „weiterhin berechtigt“; wer nicht abgeschlossen hat, war noch nicht berechtigt. **Modell:** Für einen nicht
abgeschlossenen Lehrgang ist das Ergebnis offen (`altNotarzt`).

## Annahmen

* § 205: Die Venia ist für das ganze Sonderfach oder ein Teilgebiet verliehen; „längstens bis 31. Dezember 1989“ wird auf den Tag
  der Verleihung bezogen.
* § 212 schützt gegen den Wechsel vom Ärztegesetz 1984 zum Ärztegesetz 1998. Ob spätere Änderungen der Satzung eine solche
  Anwartschaft kürzen dürfen, sagt die Stelle nicht.
* § 250: Nachweislich gestellt heißt, der Tag des Antrags ist nachgewiesen. Vor dem 1. August 2024 ist die Stellung „zum 31. Juli
  2024“ nicht feststellbar. Ob die Berechtigung nach § 36b in der Fassung BGBl. I Nr. 16/2020 wegen einer Pandemie oder einer
  anderen Krise erteilt war, ist nicht Gegenstand. Die alte Fassung des § 36b Abs 1 trat schon mit Ablauf des 30. Juni 2023
  außer Kraft (§ 251 Abs 3); wer am 31. Juli 2024 noch über eine Berechtigung nach ihr verfügte, ist Eingabe.
* § 254b Abs 2 bis 6 rechnet `Basisausbildung`, ausgenommen Abs 4, der hier steht.

## Nicht modelliert

* `@nicht-modelliert 10011138/p210/abs6: Verfahren, die zum 1. Juli 2002 anhängig waren, sind längst abgeschlossen`
* `@nicht-modelliert 10011138/p210/abs8: begonnene Ausbildungen der neuen EU-Staatsangehörigen von 2004, nach der damaligen Rechtslage abzuschließen; das Recht dafür rechnet das Modul nicht`
* `@nicht-modelliert 10011138/p220/abs5: Streichung aus der Ärzteliste bis 30. Juni 2006, erledigt`
* `@nicht-modelliert 10011138/p241/abs3: Inkrafttreten der Novelle BGBl. I Nr. 20/2019`
* `@nicht-modelliert 10011138/p241/abs4: Inkrafttreten der Notarztregeln zum 1. Juli 2019`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 205, 209, 210, 212, 220, 241, 250, 254b Abs 1 und 4 ÄrzteG (fortwirkende Berechtigungen, Ukraine nicht genannt, Hausapotheke) | `aerzteg_venia_facharzt_grenzen`, `aerzteg_zahnarzt_kammer`, `aerzteg_krisenberechtigung_bis_august_2028`, `aerzteg_alter_notarztlehrgang`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.UebergangBerechtigungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Facharzt kraft Venia docendi (§ 205) -/

/-- Wofür die Lehrbefugnis verliehen wurde. -/
inductive Venia where
  /-- Für das gesamte Gebiet eines Sonderfaches. -/
  | sonderfach
  /-- Für ein Teilgebiet eines Sonderfaches. -/
  | teilgebiet
  deriving DecidableEq, Repr

/-- @key 10011138/p205/t1
    § 205: Gilt die Person als Facharzt, und wofür? `doktorat` ist der Tag des Erwerbs oder der Nostrifikation in Österreich,
    `venia` die Lehrbefugnis samt Tag der Verleihung (`none`: keine). `none` als Ergebnis: § 205 trägt nicht. -/
def facharztKraftVenia (doktorat : Datum) (inOesterreichErworbenOderNostrifiziert : Bool)
    (venia : Option (Venia × Datum)) : Option Venia :=
  match venia with
  | none => none
  | some (art, verliehen) =>
    if inOesterreichErworbenOderNostrifiziert && Datum.lt doktorat ⟨1984, 1, 1⟩ && Datum.le verliehen ⟨1989, 12, 31⟩ then
      some art
    else none

/-! ## Berechtigungen und Anerkennungen aus dem Ärztegesetz 1984 (§§ 209, 210) -/

/-- @key 10011138/p209/abs1
    § 209 Abs 1: Eine beim Außerkrafttreten des Ärztegesetzes 1984 bestehende Berechtigung bleibt unberührt, soweit § 210 nichts
    anderes bestimmt. -/
def altberechtigungBleibt (bestandBeimAusserkrafttreten par210Anderes : Bool) : Wertung :=
  if bestandBeimAusserkrafttreten && !par210Anderes then .ja else .offen

/-- Einrichtungen, wie sie nach dem Ärztegesetz 1984 anerkannt sein konnten. -/
inductive AlteEinrichtung where
  /-- Ausbildungsstätte für die Ausbildung zum Arzt für Allgemeinmedizin. -/
  | staetteAllgemeinmedizin
  /-- Ausbildungsstätte für die Ausbildung zum Facharzt oder in einem Additivfach. -/
  | staetteFachOderAdditiv
  /-- Lehrpraxis. -/
  | lehrpraxis
  /-- Lehrambulatorium. -/
  | lehrambulatorium
  /-- Eine andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- Die drei Anerkennungen der §§ 9 bis 13. -/
inductive Anerkennung1998 where
  /-- Ausbildungsstätte (§§ 9 bis 11). -/
  | ausbildungsstaette
  /-- Lehrpraxis (§ 12). -/
  | lehrpraxis
  /-- Lehrambulatorium (§ 13). -/
  | lehrambulatorium
  deriving DecidableEq, Repr

/-- @key 10011138/p209/abs2
    § 209 Abs 2: Als was gilt eine beim Außerkrafttreten anerkannte Einrichtung weiter? `none`: § 209 Abs 2 nennt sie nicht
    oder sie war nicht anerkannt. -/
def giltAlsAnerkennung (anerkanntBeimAusserkrafttreten : Bool) (e : AlteEinrichtung) : Option Anerkennung1998 :=
  if !anerkanntBeimAusserkrafttreten then none
  else match e with
    | .staetteAllgemeinmedizin | .staetteFachOderAdditiv => some .ausbildungsstaette
    | .lehrpraxis => some .lehrpraxis
    | .lehrambulatorium => some .lehrambulatorium
    | .andere => none

/-- Eine alte Bewilligung oder Berechtigung, die § 210 nennt. -/
inductive AlteBewilligung where
  /-- Bewilligung nach § 16 Abs 3 des Ärztegesetzes 1984. -/
  | bewilligung16Abs3
  /-- Verlängerung nach § 16 Abs 5 des Ärztegesetzes 1984, mit ihrem letzten Tag. -/
  | verlaengerung16Abs5 (bis : Datum)
  /-- Bewilligung nach § 16a oder § 17 des Ärztegesetzes 1984. -/
  | bewilligung16aOder17
  /-- Bewilligung nach §§ 32, 33 in der Fassung BGBl. I Nr. 169/1998, vor der 2. Ärztegesetz-Novelle. -/
  | bewilligung32Oder33Alt
  /-- Berechtigung nach § 4 Abs 7 in derselben alten Fassung. -/
  | berechtigung4Abs7Alt
  /-- Bewilligung nach §§ 32, 33, 35 für Angehörige der zehn 2004 beigetretenen Staaten, am 1. Mai 2004 in Kraft. -/
  | bewilligungBeitrittsstaat2004
  deriving DecidableEq, Repr

/-- Was aus ihr geworden ist. -/
inductive Folge210 where
  /-- Bewilligung nach § 35 Abs 2. -/
  | bewilligung35Abs2
  /-- Verlängerung nach § 35 Abs 4 bis zu diesem Tag. -/
  | verlaengerung35Abs4 (bis : Datum)
  /-- Bleibt unberührt. -/
  | unberuehrt
  deriving DecidableEq, Repr

/-- @key 10011138/p210/abs1/satz1, 10011138/p210/abs1/satz2, 10011138/p210/abs2/satz1, 10011138/p210/abs4, 10011138/p210/abs5, 10011138/p210/abs7
    § 210: Was gilt für eine Bewilligung, die beim jeweiligen Stichtag des Absatzes in Kraft war (Eingabe)? `none`: § 210
    trägt nicht. -/
def folgeDerBewilligung (inKraftAmStichtag : Bool) (b : AlteBewilligung) : Option Folge210 :=
  if !inKraftAmStichtag then none
  else some (match b with
    | .bewilligung16Abs3 => .bewilligung35Abs2
    | .verlaengerung16Abs5 bis => .verlaengerung35Abs4 bis
    | .bewilligung16aOder17 | .bewilligung32Oder33Alt | .berechtigung4Abs7Alt | .bewilligungBeitrittsstaat2004 => .unberuehrt)

/-- @key 10011138/p210/abs2/satz2
    § 210 Abs 2: Bei Bewilligungen nach §§ 16a, 17 ist der Erwerb der österreichischen Staatsbürgerschaft kein Anlass zur
    Zurücknahme. Für andere Bewilligungen und andere Anlässe sagt die Stelle nichts. -/
def zuruecknahmeWegenStaatsbuergerschaft : AlteBewilligung → Wertung
  | .bewilligung16aOder17 => .nein
  | _ => .offen

/-- Nach welcher Bestimmung ein beim Inkrafttreten anhängiges Verfahren fortzusetzen ist. -/
inductive Fortsetzung where
  /-- Als Verfahren nach § 35. -/
  | par35
  /-- Als Verfahren nach §§ 32 oder 33. -/
  | par32Oder33
  deriving DecidableEq, Repr

/-- @key 10011138/p210/abs3/satz1, 10011138/p210/abs3/satz2
    § 210 Abs 3: Verfahren nach § 16 des Ärztegesetzes 1984 werden nach § 35 fortgesetzt, solche nach §§ 16a oder 17 nach
    §§ 32 oder 33. -/
def verfahrenFortsetzung (nach16aOder17 : Bool) : Fortsetzung :=
  if nach16aOder17 then .par32Oder33 else .par35

/-! ## Wohlfahrtsfonds (§ 212) -/

/-- Ansprüche aus dem Wohlfahrtsfonds. -/
inductive Fondsposition where
  /-- Anspruch oder Anwartschaft auf eine Versorgungsleistung. -/
  | versorgung
  /-- Anspruch oder Anwartschaft auf eine Unterstützungsleistung. -/
  | unterstuetzung
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p212/t1
    § 212: Bleibt die beim Außerkrafttreten des Ärztegesetzes 1984 bestehende Position unberührt? -/
def fondsPositionBleibt (bestandBeimAusserkrafttreten : Bool) (p : Fondsposition) : Wertung :=
  if bestandBeimAusserkrafttreten && p != .andere then .ja else .offen

/-! ## Zahnärzte und Ärztekammer (§ 220) -/

/-- Lage eines Angehörigen des zahnärztlichen Berufs am 31. Dezember 2005. -/
structure Zahnarzt2005 where
  /-- Zugleich als Arzt für Allgemeinmedizin, approbierter Arzt, Facharzt, Turnusarzt, Arbeitsmediziner oder Notarzt in die
      Ärzteliste eingetragen (Abs 1). -/
  auchAlsArztEingetragen : Bool
  /-- Außerordentlicher Kammerangehöriger nach § 68 Abs 5 in der Fassung der 6. Ärztegesetz-Novelle. -/
  ausserordentlich : Bool
  /-- Zur Ausübung des zahnärztlichen Berufs auf Grund einer Bewilligung nach §§ 32, 33, 35 oder 210 berechtigt. -/
  bewilligung : Bool
  /-- Seit dem 31. Dezember 2005 aus der Kammer ausgetreten. -/
  ausgetreten : Bool
  deriving DecidableEq, Repr

/-- Was aus der Kammerangehörigkeit geworden ist. -/
inductive Folge220 where
  /-- Bleibt ordentlicher Kammerangehöriger (Kurie der Angestellten oder Niedergelassenen nach § 71). -/
  | ordentlichBleibt
  /-- Bleibt außerordentlicher Kammerangehöriger. -/
  | ausserordentlichBleibt
  /-- Erlosch mit Ablauf des 31. Dezember 2005 oder durch Austritt. -/
  | erloschen
  deriving DecidableEq, Repr

/-- @key 10011138/p220/abs1, 10011138/p220/abs2, 10011138/p220/abs3/satz1, 10011138/p220/abs3/z1-2, 10011138/p220/abs3/s1, 10011138/p220/abs4
    § 220 Abs 1 bis 4: Kammerangehörigkeit von Zahnärzten. Die Bedingungen des Abs 3 (Bewilligung und außerordentliche
    Mitgliedschaft) gelten nur zusammen. -/
def zahnaerztlicheKammer (z : Zahnarzt2005) : Folge220 :=
  if z.auchAlsArztEingetragen then .ordentlichBleibt
  else if z.ausserordentlich && !z.bewilligung && !z.ausgetreten then .ausserordentlichBleibt
  else .erloschen

/-! ## Alte Notarztlehrgänge (§ 241) -/

/-- @key 10011138/p241/abs1, 10011138/p241/abs2
    § 241 Abs 1 und 2: Darf jemand mit altem Lehrgang oder alter Berechtigung weiter als Notarzt tätig sein? `lehrgang` ist der
    Beginn eines Lehrgangs nach § 40 in der Fassung vor BGBl. I Nr. 59/2018 und ob er abgeschlossen ist; `altberechtigung` ist
    die bei Inkrafttreten des BGBl. I Nr. 20/2019 bestehende Berechtigung im organisierten Rettungsdienst. Die
    Fortbildungspflicht rechnet `Notarzt.notarzttaetigkeitErlaubt`. -/
def altNotarzt (lehrgang : Option (Datum × Bool)) (altberechtigung : Bool) (fortbildung : Wertung) : Wertung :=
  let traegt := altberechtigung || (match lehrgang with
    | some (beginn, abgeschlossen) => abgeschlossen && Datum.le beginn ⟨2022, 6, 30⟩
    | none => false)
  if traegt then Notarzt.notarzttaetigkeitErlaubt .altberechtigt fortbildung else .offen

/-! ## Krisenberechtigungen nach dem alten § 36b (§ 250) -/

/-- Lage zu § 250. -/
structure Lage250 where
  /-- Am 31. Juli 2024 Berechtigung nach § 36b Abs 1 in der Fassung BGBl. I Nr. 16/2020. -/
  berechtigt36b : Bool
  /-- Erfüllt die Erfordernisse nach § 4 Abs 3. -/
  erfuellt4Abs3 : Bool
  /-- Übt den ärztlichen Beruf im Inland aus. -/
  uebtImInlandAus : Bool
  /-- Tag des nachgewiesenen Nostrifizierungsantrags an einer Medizinischen Universität oder Fakultät. -/
  nostrifizierungAntrag : Option Datum
  deriving DecidableEq, Repr

/-- @key 10011138/p250/t1/satz1, 10011138/p250/t1/satz2
    § 250: Trägt § 250 an diesem Tag die befristete Eintragung und Berufsausübung? Die Befristung endet mit dem 1. August 2028
    und ist nicht verlängerbar. `false` heißt nur, dass § 250 nichts gibt; andere Wege (volle Berufsberechtigung nach § 4,
    § 36, § 36a, § 37, eine neue Verordnung nach § 36b) sind nicht mitgemeint. -/
def paragraph250Traegt (l : Lage250) (tag : Datum) : Bool :=
  l.berechtigt36b && !l.erfuellt4Abs3 && l.uebtImInlandAus &&
    Datum.le ⟨2024, 8, 1⟩ tag && Datum.le tag ⟨2028, 8, 1⟩ &&
    (match l.nostrifizierungAntrag with
     | some a => Datum.le a ⟨2024, 12, 31⟩ && Datum.le a tag
     | none => false)

/-- @key 10011138/p250/t1/satz1
    § 250: Darf die Person so tätig sein? Nur wer in die Ärzteliste eingetragen ist und in Zusammenarbeit mit im Inland
    selbständig Berechtigten arbeitet; sonst trägt § 250 nicht. -/
def ausuebungNach250 (l : Lage250) (tag : Datum) (eingetragen inZusammenarbeit : Bool) : Wertung :=
  if paragraph250Traegt l tag && eingetragen && inZusammenarbeit then .ja else .offen

/-! ## Hausapotheke melden (§ 254b Abs 1) -/

/-- @key 10011138/p254b/abs1
    § 254b Abs 1: Wer muss melden? Selbständig Berechtigte, die am 1. Juli 2026 eine Bewilligung für eine ärztliche
    Hausapotheke nach § 29 ApoG hatten. -/
def hausapothekeZuMelden (selbstaendigBerechtigt bewilligungAm1Juli2026 : Bool) : Bool :=
  selbstaendigBerechtigt && bewilligungAm1Juli2026

/-- @key 10011138/p254b/abs1
    § 254b Abs 1: „bis spätestens 30. Juni 2027“ (ein Mittwoch). -/
def hausapothekenMeldungRechtzeitig (meldung : Datum) : Wertung :=
  if Datum.lt meldung ⟨2026, 7, 1⟩ then .offen else .ofBool (Datum.le meldung ⟨2027, 6, 30⟩)

/-- @key 10011138/p254b/abs4
    § 254b Abs 4: Gilt ein Antrag nach § 14 Abs 1 Z 6 in der Fassung BGBl. I Nr. 21/2024 als zurückgezogen? Seit dem
    1. August 2026 (§ 254c Abs 4). Für andere Anträge und frühere Tage sagt die Stelle nichts. -/
def anrechnungsantragZurueckgezogen (nachPar14Abs1Z6Fassung2024 : Bool) (tag : Datum) : Wertung :=
  if nachPar14Abs1Z6Fassung2024 && Datum.le ⟨2026, 8, 1⟩ tag then .ja else .offen

/-! ## Sätze -/

/-- § 205 verlangt beides: Doktorat vor 1984 und Venia bis Ende 1989. -/
theorem aerzteg_venia_facharzt_grenzen :
    facharztKraftVenia ⟨1983, 12, 31⟩ true (some (.sonderfach, ⟨1989, 12, 31⟩)) = some .sonderfach ∧
    facharztKraftVenia ⟨1983, 12, 31⟩ true (some (.teilgebiet, ⟨1985, 5, 2⟩)) = some .teilgebiet ∧
    facharztKraftVenia ⟨1984, 1, 1⟩ true (some (.sonderfach, ⟨1989, 12, 31⟩)) = none ∧
    facharztKraftVenia ⟨1983, 12, 31⟩ true (some (.sonderfach, ⟨1990, 1, 1⟩)) = none ∧
    facharztKraftVenia ⟨1983, 12, 31⟩ false (some (.sonderfach, ⟨1989, 12, 31⟩)) = none ∧
    facharztKraftVenia ⟨1970, 1, 1⟩ true none = none := by
  decide

/-- Zahnärzte: als Arzt eingetragen bleibt ordentlich; außerordentlich nur ohne Bewilligung und ohne Austritt. -/
theorem aerzteg_zahnarzt_kammer :
    zahnaerztlicheKammer ⟨true, false, false, false⟩ = .ordentlichBleibt ∧
    zahnaerztlicheKammer ⟨true, true, true, true⟩ = .ordentlichBleibt ∧
    zahnaerztlicheKammer ⟨false, true, false, false⟩ = .ausserordentlichBleibt ∧
    zahnaerztlicheKammer ⟨false, true, true, false⟩ = .erloschen ∧
    zahnaerztlicheKammer ⟨false, true, false, true⟩ = .erloschen ∧
    zahnaerztlicheKammer ⟨false, false, false, false⟩ = .erloschen := by
  decide

/-- Die Lage eines Arztes mit Krisenberechtigung, Antrag am letzten Tag. -/
def muster250 : Lage250 :=
  { berechtigt36b := true, erfuellt4Abs3 := false, uebtImInlandAus := true, nostrifizierungAntrag := some ⟨2024, 12, 31⟩ }

/-- § 250 endet mit dem 1. August 2028; der Nostrifizierungsantrag muss bis 31. Dezember 2024 gestellt sein. -/
theorem aerzteg_krisenberechtigung_bis_august_2028 :
    paragraph250Traegt muster250 ⟨2028, 8, 1⟩ = true ∧ paragraph250Traegt muster250 ⟨2028, 8, 2⟩ = false ∧
    paragraph250Traegt muster250 ⟨2024, 12, 31⟩ = true ∧ paragraph250Traegt muster250 ⟨2024, 12, 30⟩ = false ∧
    paragraph250Traegt { muster250 with nostrifizierungAntrag := some ⟨2025, 1, 1⟩ } ⟨2027, 1, 1⟩ = false ∧
    paragraph250Traegt { muster250 with nostrifizierungAntrag := some ⟨2024, 7, 1⟩ } ⟨2024, 8, 1⟩ = true ∧
    paragraph250Traegt { muster250 with nostrifizierungAntrag := some ⟨2024, 7, 1⟩ } ⟨2024, 7, 31⟩ = false ∧
    paragraph250Traegt { muster250 with nostrifizierungAntrag := none } ⟨2027, 1, 1⟩ = false ∧
    paragraph250Traegt { muster250 with berechtigt36b := false } ⟨2027, 1, 1⟩ = false ∧
    paragraph250Traegt { muster250 with erfuellt4Abs3 := true } ⟨2027, 1, 1⟩ = false ∧
    paragraph250Traegt { muster250 with uebtImInlandAus := false } ⟨2027, 1, 1⟩ = false ∧
    ausuebungNach250 muster250 ⟨2027, 1, 1⟩ true true = .ja ∧
    ausuebungNach250 muster250 ⟨2027, 1, 1⟩ false true = .offen ∧
    ausuebungNach250 muster250 ⟨2027, 1, 1⟩ true false = .offen ∧
    ausuebungNach250 muster250 ⟨2028, 8, 2⟩ true true = .offen := by
  decide

/-- Alter Notarztlehrgang: Beginn bis 30. Juni 2022, Abschluss und Fortbildung. -/
theorem aerzteg_alter_notarztlehrgang :
    altNotarzt (some (⟨2022, 6, 30⟩, true)) false .ja = .ja ∧
    altNotarzt (some (⟨2022, 7, 1⟩, true)) false .ja = .offen ∧
    altNotarzt (some (⟨2022, 6, 30⟩, false)) false .ja = .offen ∧
    altNotarzt (some (⟨2022, 6, 30⟩, true)) false .nein = .offen ∧
    altNotarzt none true .ja = .ja ∧ altNotarzt none false .ja = .offen := by
  decide

example :
    altberechtigungBleibt true false = .ja ∧ altberechtigungBleibt true true = .offen ∧
    altberechtigungBleibt false false = .offen ∧
    giltAlsAnerkennung true .staetteAllgemeinmedizin = some .ausbildungsstaette ∧
    giltAlsAnerkennung true .staetteFachOderAdditiv = some .ausbildungsstaette ∧
    giltAlsAnerkennung true .lehrpraxis = some .lehrpraxis ∧
    giltAlsAnerkennung true .lehrambulatorium = some .lehrambulatorium ∧ giltAlsAnerkennung true .andere = none ∧
    giltAlsAnerkennung false .lehrpraxis = none ∧
    folgeDerBewilligung true .bewilligung16Abs3 = some .bewilligung35Abs2 ∧
    folgeDerBewilligung true (.verlaengerung16Abs5 ⟨1999, 1, 1⟩) = some (.verlaengerung35Abs4 ⟨1999, 1, 1⟩) ∧
    folgeDerBewilligung true .bewilligung16aOder17 = some .unberuehrt ∧
    folgeDerBewilligung true .bewilligungBeitrittsstaat2004 = some .unberuehrt ∧
    folgeDerBewilligung false .bewilligung16Abs3 = none ∧
    zuruecknahmeWegenStaatsbuergerschaft .bewilligung16aOder17 = .nein ∧
    zuruecknahmeWegenStaatsbuergerschaft .bewilligung16Abs3 = .offen ∧
    verfahrenFortsetzung true = .par32Oder33 ∧ verfahrenFortsetzung false = .par35 ∧
    fondsPositionBleibt true .versorgung = .ja ∧ fondsPositionBleibt true .unterstuetzung = .ja ∧
    fondsPositionBleibt true .andere = .offen ∧ fondsPositionBleibt false .versorgung = .offen ∧
    hausapothekeZuMelden true true = true ∧ hausapothekeZuMelden false true = false ∧
    hausapothekeZuMelden true false = false ∧ hausapothekenMeldungRechtzeitig ⟨2026, 6, 30⟩ = .offen ∧
    hausapothekenMeldungRechtzeitig ⟨2026, 7, 1⟩ = .ja ∧ hausapothekenMeldungRechtzeitig ⟨2027, 6, 30⟩ = .ja ∧
    hausapothekenMeldungRechtzeitig ⟨2027, 7, 1⟩ = .nein ∧
    anrechnungsantragZurueckgezogen true ⟨2026, 8, 1⟩ = .ja ∧ anrechnungsantragZurueckgezogen true ⟨2026, 7, 31⟩ = .offen ∧
    anrechnungsantragZurueckgezogen false ⟨2026, 8, 1⟩ = .offen := by
  decide

end AustrianLawLean.AerzteG.UebergangBerechtigungen
