import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Wer baut, erhält, räumt und zahlt (§§ 8, 20, 22, 28, 34)

Fassung: RIS, Landesrecht Kärnten, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 8 `LKT40018176`, § 28
`LKT40018185`, § 34 `LKT40018188` (ab 1. 7. 2023); § 20 `LKT40011354`, § 22 `LKT40011355` (ab 10. 3. 2017). Frühere Fassungen (10. 3. 2017
bis 30. 6. 2023): § 8 `LKT40011341`, § 28 `LKT40011362`, § 34 `LKT40011366`. Übergangsrecht (Art. II LGBl. Nr. 44/2023): Anlage 4 `LKT40019959`.
Zitate (RIS, Landesrecht Kärnten):
* **§ 8 Z 2:** „bei überregionalen Radverkehrswegen hinsichtlich der Herstellung das Land und hinsichtlich der Erhaltung jene Gemeinden, in denen der überregionale Radverkehrsweg liegt;“
* **§ 20 Abs 3:** „auf Grund eines Kostenvoranschlags Bauschbeträge für einen höchstens fünfjährigen Zeitraum festgesetzt werden.“
* **§ 22 Abs 2 Satz 1:** „Soweit Gemeindestraßen überwiegend auf der Grenze oder an der Grenze zweier Gemeinden verlaufen, obliegt die Herstellung und Erhaltung beiden Gemeinden zu gleichen Teilen.“
* **§ 22 Abs 3 Satz 2:** „Die Höhe des Beitrags ist mangels eines Übereinkommens nach dem Verhältnis der Benützung, mangels sicherer Anhaltspunkte hierfür nach der finanziellen Leistungsfähigkeit der beteiligten Gemeinden zu bestimmen.“
* **§ 28:** „die Abfuhr des von der Straße abgeräumten Schnees, die Bestreuung der Übergänge über die Fahrbahn sowie die Gehsteigreinigung und die Streuung der Gehsteige auf eigene Kosten zu besorgen“
* **§ 34 Abs 3:** „Die Kosten der Schneeräumung trägt nach Abs. 1 die zuständige Straßenverwaltung, bei Verbindungsstraßen die zur Erhaltung dieser Straßen Verpflichteten.“
* **§ 34 Abs 4 der Fassung bis 30. 6. 2023** (`LKT40011366`): „Die Kosten der Schneeräumung tragen bei Landesstraßen mit der im Abs. 2 angeführten Ausnahme, bei Bezirksstraßen, Eisenbahnzufahrts- und Gemeindestraßen die Gemeinden, bei Verbindungsstraßen die zur Erhaltung dieser Straßen Verpflichteten.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: `K-StrG 2017` und `StrG Krnt 2017` je 0 Treffer, beim VfGH `K-StrG 2017` 0 Treffer. Zum Vorgänger
(`LStG Krnt 1991`) 92 Treffer beim VwGH, keine beim VfGH und OGH (Justiz); gelesen wurde je der erste Rechtssatz der zehn neuesten
Geschäftszahlen, die nicht schon in anderen Modulen stehen, davon betrifft keiner §§ 8, 20, 22, 28 oder 34. Die übrigen 82, die Entscheidungstexte und eine Volltextsuche nicht.

## Geltungsbeginn

Die Funktionen, die nach dem Tag fragen (`stichtag`), sagen vor dem maßgeblichen Stand `none`; die übrigen (etwa die Reihung oder die
Fälligkeit) gelten ab dem 10. März 2017.

## Befunde

* **Beim überregionalen Radverkehrsweg ist die Pflicht geteilt: Das Land stellt ihn her, die Gemeinden erhalten ihn (`radweg_geteilt`).**
* **Auf einer Landesstraße im Ortsgebiet räumt die Straßenverwaltung den Schnee, die Gemeinde fährt den abgeräumten Schnee ab und bezahlt
  das selbst, soweit nicht die Anrainer verpflichtet sind (`schnee_raeumen_und_abfuehren`).**
* **Lawinen und Schneeverwehungen zählen zur Erhaltung, nicht zur Schneeräumung: Bei der Verbindungsstraße bleibt der Kreis derselbe, beim
  Radverkehrsweg liegt die Erhaltung bei den Gemeinden (`lawine_radweg`), die dafür nach § 63 Abs 1 auch Straßenverwaltung sind.** Vorbehalten sind zivilrechtliche Vereinbarungen mit der
  Landesstraßenverwaltung (§ 16 Abs 7); die Kosten der Wiederinstandsetzung nach Elementarereignissen verteilt § 16 Abs 6 auf Land und
  Gemeinde bzw. andere Träger. Beides rechnet das Modell nicht.
* **Die Novelle LGBl. Nr. 44/2023 hat die Kosten der Schneeräumung umgedreht: Bis 30. Juni 2023 zahlten auf Landesstraßen die Gemeinden,
  außer auf den durch Verordnung bestimmten Strecken; seit 1. Juli 2023 zahlt die Straßenverwaltung (`schneekosten_seit_2023_bei_der_strassenverwaltung`).**

Zu § 28: Die Säuberung und Streuung von Gehsteigen trifft im Ortsgebiet weitgehend die Anrainer (§ 93 StVO 1960, Modul
`StVO.Anrainerpflichten`, Ausnahmen dort). Dann besorgt die Gemeinde sie nicht; das Modell nimmt das als Eingabe `obliegtAnrainern`.

## Nicht modelliert

* § 16 Abs 6 und 7: Wiederinstandsetzung überregionaler Radverkehrswege und Vereinbarungen über ihre Erhaltungskosten.
* § 34 der früheren Fassung: auch der Satz über Lawinen und Schneeverwehungen.
* § 34 Abs 2: sinngemäße Anwendung der §§ 45 und 46 (Inanspruchnahme von Arbeitskräften und Hilfsmitteln).
* § 20 Abs 2 zweiter Satz: Abschlagszahlungen nach Baufortschritt, ohne Maß.
* § 34 der früheren Fassung: Abs 5 (Beitrag benachbarter Gemeinden) und Abs 6 (Schneeräumungsplan); die Bezirksstraßen (mit der Novelle
  entfallen) kommen in keinem Modell dieses Moduls vor.
* § 22 Abs 3 letzter Satz: Einigung der Gemeinden über Ausmaß und Kosten; § 22 Abs 6 zweiter Satz: Bedingungen eines Zuschusses.

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p34/abs2: Verweis auf §§ 45 und 46, ohne eigene Rechnung
* @nicht-modelliert 20000303/p20/abs2/satz2: Abschlagszahlungen nach Maßgabe des Baufortschritts, ohne Maß
* @nicht-modelliert 20000303/p22/abs3/satz3: Einigung der Gemeinden, ohne Rechnung
* @nicht-modelliert 20000303/p22/abs6/satz2: Bedingungen eines Zuschusses nach Ermessen
-/

-- Modultabelle: §§ 8, 20, 22, 28, 34 Kärntner Straßengesetz 2017 (Erhaltungspflicht, Kosten von Gemeinde- und Eisenbahnzufahrtsstraßen, Winterdienst) | `radweg_geteilt`, `schnee_raeumen_und_abfuehren`, `eisenbahnzufahrt_ein_drittel`

namespace AustrianLawLean.KtnStrG.Erhaltungspflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten der Fassung LGBl. Nr. 44/2023. -/
def abJuli2023 : Datum := ⟨2023, 7, 1⟩
/-- Inkrafttreten des K-StrG 2017. -/
def ab2017 : Datum := ⟨2017, 3, 10⟩

/-! ## § 8: die Straßenerhaltungspflicht -/

/-- Die Straßengruppen des § 3 Abs 1, die § 8 nennt. -/
inductive Strassenart where
  | landesstrasse
  | radverkehrsweg
  | eisenbahnzufahrt
  | gemeindestrasse
  | verbindungsstrasse
  deriving DecidableEq, Repr

/-- § 8 spricht von ‚Herstellung und Erhaltung‘. -/
inductive Taetigkeit where
  | herstellung
  | erhaltung
  deriving DecidableEq, Repr

/-- Wen die Pflicht trifft. -/
inductive Traeger where
  | land
  /-- § 8 Z 2: die Gemeinden, in denen der überregionale Radverkehrsweg liegt. -/
  | gemeinden
  /-- § 8 Z 4: die im § 20 Abs 1 genannten Beteiligten (Land, Eisenbahnunternehmen). -/
  | landUndEisenbahnunternehmen
  | gemeinde
  /-- § 8 Z 6: die im § 25 Abs 1 genannten Kostenträger. -/
  | kostentraegerNachParagraf25
  deriving DecidableEq, Repr

/-- **§ 8:** Wen trifft die Pflicht, eine öffentliche Straße herzustellen oder zu erhalten?
    @key 20000303/p8 -/
def pflichtig (stichtag : Datum) (art : Strassenart) (taetigkeit : Taetigkeit) : Option Traeger :=
  if Datum.lt stichtag ab2017 then none
  else some (match art, taetigkeit with
    | .landesstrasse, _ => .land
    | .radverkehrsweg, .herstellung => .land
    | .radverkehrsweg, .erhaltung => .gemeinden
    | .eisenbahnzufahrt, _ => .landUndEisenbahnunternehmen
    | .gemeindestrasse, _ => .gemeinde
    | .verbindungsstrasse, _ => .kostentraegerNachParagraf25)

/-- Der überregionale Radverkehrsweg: Herstellung beim Land, Erhaltung bei den Gemeinden. -/
theorem radweg_geteilt (stichtag : Datum) (h : Datum.lt stichtag ab2017 = false) :
    pflichtig stichtag .radverkehrsweg .herstellung = some .land ∧
    pflichtig stichtag .radverkehrsweg .erhaltung = some .gemeinden := by
  simp [pflichtig, h]

example : pflichtig ⟨2026, 12, 29⟩ .radverkehrsweg .herstellung = some .land ∧
    pflichtig ⟨2026, 12, 29⟩ .radverkehrsweg .erhaltung = some .gemeinden := radweg_geteilt _ (by decide)

/-- Für die fünf Gruppen ist § 8 seit dem 10. 3. 2017 gleich (vorher sagt das Modell nichts); die Bezirksstraßen der früheren Z 3 sind nicht
    abgebildet. -/
example : pflichtig ⟨2017, 3, 9⟩ .gemeindestrasse .erhaltung = none ∧
    pflichtig ⟨2017, 3, 10⟩ .gemeindestrasse .erhaltung = some .gemeinde := by decide
example : pflichtig ⟨2026, 12, 29⟩ .eisenbahnzufahrt .erhaltung = some .landUndEisenbahnunternehmen ∧
    pflichtig ⟨2026, 12, 29⟩ .verbindungsstrasse .herstellung = some .kostentraegerNachParagraf25 ∧
    pflichtig ⟨2026, 12, 29⟩ .landesstrasse .erhaltung = some .land := by decide

/-! ## § 28: Leistungen der Gemeinde an Landesstraßen im Ortsgebiet -/

/-- Die Arbeiten, die § 28 aufzählt. -/
inductive Arbeit28 where
  | fahrbahnreinigung
  | ausraeummaterialBeseitigen
  | schneeAbfuhr
  | uebergaengeBestreuen
  | gehsteigReinigung
  | gehsteigStreuung
  deriving DecidableEq, Repr

/-- **§ 28:** Muss die Gemeinde diese Arbeit auf eigene Kosten besorgen? Nur für Landesstraßen im Ortsgebiet; „soweit diese Arbeiten nicht
    den Eigentümern und den Benützern der angrenzenden Gebäude und Grundstücke obliegen“. Ob sie ihnen obliegen, ist Eingabe. Außerhalb
    dieses Falls sagt § 28 nichts (`none`).
    @key 20000303/p28/t1 -/
def gemeindeLeistet (stichtag : Datum) (art : Strassenart) (imOrtsgebiet : Bool) (_arbeit : Arbeit28) (obliegtAnrainern : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ab2017 || art != .landesstrasse || !imOrtsgebiet then none
  else some (Wertung.nicht obliegtAnrainern)

/-- Jede aufgezählte Arbeit folgt derselben Regel (ausgewiesen: folgt durch `rfl` aus der Definition). -/
theorem jede_arbeit_gleich (stichtag : Datum) (art : Strassenart) (o : Bool) (a b : Arbeit28) (w : Wertung) :
    gemeindeLeistet stichtag art o a w = gemeindeLeistet stichtag art o b w := rfl

example : gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .schneeAbfuhr .nein
    = gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .gehsteigStreuung .nein := jede_arbeit_gleich _ _ _ _ _ _

example : gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .gehsteigStreuung .nein = some .ja ∧
    gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .gehsteigStreuung .ja = some .nein ∧
    gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .gehsteigStreuung .offen = some .offen ∧
    gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse false .schneeAbfuhr .nein = none ∧
    gemeindeLeistet ⟨2026, 12, 29⟩ .gemeindestrasse true .schneeAbfuhr .nein = none ∧
    gemeindeLeistet ⟨2017, 3, 9⟩ .landesstrasse true .schneeAbfuhr .nein = none := by decide

/-! ## § 34: Schneeräumung -/

/-- § 34 unterscheidet die Schneeräumung von Lawinen und Schneeverwehungen. -/
inductive Winterarbeit where
  | schneeraeumung
  | lawinenOderVerwehungen
  deriving DecidableEq, Repr

/-- Wer die Kosten einer Winterarbeit trägt. -/
inductive Kostenstelle where
  /-- § 34 Abs 3: die zuständige Straßenverwaltung. -/
  | strassenverwaltung
  /-- § 34 Abs 3: bei Verbindungsstraßen die zur Erhaltung Verpflichteten. -/
  | erhaltungspflichtige
  deriving DecidableEq, Repr

/-- **§ 34 Abs 3:** Wer trägt die Kosten? Lawinen und Schneeverwehungen sind Erhaltungskosten, die die Erhaltungspflichtigen treffen.
    @key 20000303/p34/abs3 -/
def winterKosten (stichtag : Datum) (art : Strassenart) (arbeit : Winterarbeit) : Option Kostenstelle :=
  if Datum.lt stichtag abJuli2023 then none
  else some (match arbeit, art with
    | .lawinenOderVerwehungen, _ => .erhaltungspflichtige
    | .schneeraeumung, .verbindungsstrasse => .erhaltungspflichtige
    | .schneeraeumung, _ => .strassenverwaltung)

/-- **§ 34 Abs 1:** Die Schneeräumung obliegt der zuständigen Straßenverwaltung; § 34 Abs 3 lässt die Verbindungsstraße bei den
    Erhaltungspflichtigen bezahlen.
    @key 20000303/p34/abs1 -/
theorem verbindungsstrasse_zahlt_erhalter (stichtag : Datum) (h : Datum.lt stichtag abJuli2023 = false) :
    winterKosten stichtag .verbindungsstrasse .schneeraeumung = some .erhaltungspflichtige ∧
    winterKosten stichtag .gemeindestrasse .schneeraeumung = some .strassenverwaltung := by
  simp [winterKosten, h]

example : winterKosten ⟨2026, 12, 29⟩ .verbindungsstrasse .schneeraeumung = some .erhaltungspflichtige ∧
    winterKosten ⟨2026, 12, 29⟩ .gemeindestrasse .schneeraeumung = some .strassenverwaltung :=
  verbindungsstrasse_zahlt_erhalter _ (by decide)

/-- Die Lawine auf dem Radverkehrsweg trifft nach § 8 die Gemeinden; die Kosten der Schneeräumung trägt nach § 34 die Straßenverwaltung. Das
    ist beim Radverkehrsweg nicht zwingend ein anderer Rechtsträger: Nach § 63 Abs 1 sind dort hinsichtlich der Erhaltung die Gemeinden
    Straßenverwaltung; wer es für die Räumung ist, sagt das Ergebnis nicht. -/
theorem lawine_radweg :
    winterKosten ⟨2026, 12, 29⟩ .radverkehrsweg .lawinenOderVerwehungen = some .erhaltungspflichtige ∧
    pflichtig ⟨2026, 12, 29⟩ .radverkehrsweg .erhaltung = some .gemeinden ∧
    winterKosten ⟨2026, 12, 29⟩ .radverkehrsweg .schneeraeumung = some .strassenverwaltung := by decide

/-- Auf der Landesstraße im Ortsgebiet räumt die Straßenverwaltung, die Gemeinde führt den Schnee ab. -/
theorem schnee_raeumen_und_abfuehren :
    winterKosten ⟨2026, 12, 29⟩ .landesstrasse .schneeraeumung = some .strassenverwaltung ∧
    gemeindeLeistet ⟨2026, 12, 29⟩ .landesstrasse true .schneeAbfuhr .nein = some .ja := by decide

example : winterKosten ⟨2023, 6, 30⟩ .landesstrasse .schneeraeumung = none := by decide

/-- Wer die Schneeräumung nach § 34 in der Fassung bis 30. 6. 2023 bezahlte. -/
inductive Kostenstelle2017 where
  | gemeinden
  /-- § 34 Abs 2 alt: auf den durch Verordnung bestimmten Landesstraßenstrecken räumte die Landesstraßenverwaltung auf Landeskosten. -/
  | land
  | erhaltungspflichtige
  deriving DecidableEq, Repr

/-- **§ 34 Abs 2 und 4 in der Fassung bis 30. 6. 2023:** `bestimmteStrecke` heißt: Die Strecke der Landesstraße ist durch Verordnung der
    Landesregierung als besonders wichtig bestimmt. Die Radverkehrswege nennt der alte Abs 4 nicht (`none`). -/
def schneeKostenBis2023 (stichtag : Datum) (art : Strassenart) (bestimmteStrecke : Bool) : Option Kostenstelle2017 :=
  if Datum.lt stichtag ab2017 || !Datum.lt stichtag abJuli2023 then none
  else match art with
    | .landesstrasse => some (if bestimmteStrecke then .land else .gemeinden)
    | .eisenbahnzufahrt | .gemeindestrasse => some .gemeinden
    | .verbindungsstrasse => some .erhaltungspflichtige
    | .radverkehrsweg => none

example : schneeKostenBis2023 ⟨2023, 1, 10⟩ .landesstrasse true = some .land ∧
    schneeKostenBis2023 ⟨2023, 1, 10⟩ .gemeindestrasse false = some .gemeinden ∧
    schneeKostenBis2023 ⟨2023, 1, 10⟩ .eisenbahnzufahrt false = some .gemeinden ∧
    schneeKostenBis2023 ⟨2023, 1, 10⟩ .verbindungsstrasse false = some .erhaltungspflichtige ∧
    schneeKostenBis2023 ⟨2023, 1, 10⟩ .radverkehrsweg false = none ∧
    schneeKostenBis2023 ⟨2023, 7, 1⟩ .landesstrasse false = none ∧ schneeKostenBis2023 ⟨2017, 3, 9⟩ .landesstrasse false = none := by
  decide

/-- Auf einer Landesstraße, die nicht zu den bestimmten Strecken gehörte, zahlten bis 30. Juni 2023 die Gemeinden, seit 1. Juli 2023 die
    Straßenverwaltung. -/
theorem schneekosten_seit_2023_bei_der_strassenverwaltung :
    schneeKostenBis2023 ⟨2023, 6, 30⟩ .landesstrasse false = some .gemeinden ∧
    winterKosten ⟨2023, 7, 1⟩ .landesstrasse .schneeraeumung = some .strassenverwaltung := by decide

/-- **§ 34 Abs 4:** Darf eine Straßenverwaltung mit einer anderen die Schneeräumung auf deren Straßen vereinbaren? Nötig sind Straßen
    anderer Kategorie und Kostentragung der anderen Seite (sonst spricht Abs 4 nicht davon, `none`) und dass es ‚ohne größeren
    organisatorischen oder technischen Mehraufwand‘ geht.
    @key 20000303/p34/abs4 -/
def raeumungsVereinbarung (stichtag : Datum) (andereKategorie gegenKostentragung : Bool) (ohneGroesserenMehraufwand : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag abJuli2023 || !(andereKategorie && gegenKostentragung) then none
  else some ohneGroesserenMehraufwand

example : raeumungsVereinbarung ⟨2026, 12, 29⟩ true true .ja = some .ja ∧
    raeumungsVereinbarung ⟨2026, 12, 29⟩ true true .nein = some .nein ∧
    raeumungsVereinbarung ⟨2026, 12, 29⟩ false true .ja = none ∧
    raeumungsVereinbarung ⟨2026, 12, 29⟩ true false .offen = none ∧
    raeumungsVereinbarung ⟨2026, 12, 29⟩ true true .offen = some .offen ∧
    raeumungsVereinbarung ⟨2023, 6, 30⟩ true true .ja = none := by decide

/-! ## § 20: Eisenbahnzufahrtsstraßen -/

/-- Die Anteile an den Kosten einer Eisenbahnzufahrtsstraße. -/
structure Anteile20 where
  land : Rat
  eisenbahnunternehmen : Rat
  deriving DecidableEq, Repr

/-- **§ 20 Abs 1:** Land ein Drittel, Eisenbahnunternehmen zwei Drittel. Verpflichtet ein besonderer Rechtstitel das Unternehmen oder einen
    Dritten (`besondererTitel`), entscheidet der Titel (`none`). ‚Unter Berücksichtigung allfälliger Beitragsleistungen nach den §§ 32
    und 33‘ sagt nicht, wessen Anteil die Beiträge mindern: Ist ein Beitrag geleistet, sagt das Modell ebenfalls `none`.
    Für ‚besondere Verbesserungen‘ (`besondereVerbesserung`) verlangt § 19 Abs 2 eine Einigung der Erhaltungspflichtigen, sonst entscheidet
    die Landesregierung; ob dabei auch der Schlüssel des § 20 offen ist, sagt der Text nicht: `none`.
    @key 20000303/p20/abs1 -/
def eisenbahnAnteile (stichtag : Datum) (besondereVerbesserung besondererTitel : Bool) (beitraege : Nat) (kosten : Rat) : Option Anteile20 :=
  if Datum.lt stichtag ab2017 || besondereVerbesserung || besondererTitel || beitraege != 0 then none
  else some ⟨kosten / 3, 2 * kosten / 3⟩

/-- Ohne Titel und ohne Beiträge trägt das Land ein Drittel und das Unternehmen das Doppelte. -/
theorem eisenbahnzufahrt_ein_drittel (stichtag : Datum) (h : Datum.lt stichtag ab2017 = false) (kosten : Rat) :
    eisenbahnAnteile stichtag false false 0 kosten = some ⟨kosten / 3, 2 * kosten / 3⟩ := by
  simp [eisenbahnAnteile, h]

example : eisenbahnAnteile ⟨2026, 12, 29⟩ false false 0 900 = some ⟨900 / 3, 2 * 900 / 3⟩ :=
  eisenbahnzufahrt_ein_drittel _ (by decide) _
example : (eisenbahnAnteile ⟨2026, 12, 29⟩ false false 0 900).map (·.land) = some 300 ∧
    (eisenbahnAnteile ⟨2026, 12, 29⟩ false false 0 900).map (·.eisenbahnunternehmen) = some 600 ∧
    eisenbahnAnteile ⟨2026, 12, 29⟩ false true 0 900 = none ∧ eisenbahnAnteile ⟨2026, 12, 29⟩ true false 0 900 = none ∧ eisenbahnAnteile ⟨2026, 12, 29⟩ false false 1 900 = none ∧
    eisenbahnAnteile ⟨2017, 3, 9⟩ false false 0 900 = none := by decide +kernel

/-- **§ 20 Abs 2 erster Satz:** Ist der Anteil zu entrichten? Baukosten nach Vollendung des Baus, Erhaltungskosten nach Schluss des
    Kalenderjahres, jeweils ‚auf Grund‘ der Kostenaufteilung der Landesstraßenverwaltung (ohne sie nicht).
    @key 20000303/p20/abs2/satz1 -/
def anteilFaellig (taetigkeit : Taetigkeit) (kostenaufteilung bauVollendet kalenderjahrZuEnde : Bool) : Bool :=
  kostenaufteilung && (match taetigkeit with
    | .herstellung => bauVollendet
    | .erhaltung => kalenderjahrZuEnde)

example : anteilFaellig .herstellung true true false = true ∧ anteilFaellig .herstellung true false true = false ∧
    anteilFaellig .erhaltung true false true = true ∧ anteilFaellig .erhaltung true true false = false ∧
    anteilFaellig .erhaltung false true true = false := by decide

/-- **§ 20 Abs 3:** Darf die Landesregierung Bauschbeträge für die jährlichen Erhaltungskosten festsetzen? Nötig sind die Anhörung des
    Unternehmens, ein Kostenvoranschlag und ein Zeitraum von höchstens fünf Jahren (in Monaten).
    @key 20000303/p20/abs3 -/
def bauschbetragZulaessig (stichtag : Datum) (angehoert voranschlag : Bool) (monate : Nat) : Option Bool :=
  if Datum.lt stichtag ab2017 then none
  else some (angehoert && voranschlag && decide (monate ≤ 60))

example : bauschbetragZulaessig ⟨2026, 12, 29⟩ true true 60 = some true ∧
    bauschbetragZulaessig ⟨2026, 12, 29⟩ true true 61 = some false ∧
    bauschbetragZulaessig ⟨2026, 12, 29⟩ false true 12 = some false ∧
    bauschbetragZulaessig ⟨2026, 12, 29⟩ true false 12 = some false ∧
    bauschbetragZulaessig ⟨2017, 3, 9⟩ true true 12 = none := by decide

/-! ## § 22: Gemeindestraßen -/

/-- **§ 22 Abs 1 und 2:** Anteil einer Gemeinde an den Kosten ihrer Gemeindestraße (1 = alles). Verläuft die Straße überwiegend auf oder an
    der Grenze zweier Gemeinden oder ist es eine Brücke über ein Grenzgewässer, tragen beide zu gleichen Teilen. Die §§ 32 und 33
    (Beiträge Dritter) bleiben unberührt und sind hier nicht abgezogen; das Ergebnis gilt ohne Beiträge nach § 22 Abs 3 und 4 und ohne
    besonderen Rechtstitel.
    @key 20000303/p22/abs1
    @key 20000303/p22/abs2 -/
def gemeindeAnteil (stichtag : Datum) (grenzstrasse grenzbruecke : Bool) : Option Rat :=
  if Datum.lt stichtag ab2017 then none
  else some (if grenzstrasse || grenzbruecke then 1 / 2 else 1)

example : gemeindeAnteil ⟨2026, 12, 29⟩ false false = some 1 ∧ gemeindeAnteil ⟨2026, 12, 29⟩ true false = some (1 / 2) ∧
    gemeindeAnteil ⟨2026, 12, 29⟩ false true = some (1 / 2) ∧ gemeindeAnteil ⟨2017, 3, 9⟩ true false = none := by decide +kernel

/-- Zwei Grenzgemeinden tragen zusammen das Ganze. -/
theorem grenzstrasse_ganz (stichtag : Datum) (h : Datum.lt stichtag ab2017 = false) :
    gemeindeAnteil stichtag true false = some (1 / 2) ∧ (1 / 2 : Rat) + 1 / 2 = 1 := by
  refine ⟨by simp [gemeindeAnteil, h], by decide +kernel⟩

example : gemeindeAnteil ⟨2026, 12, 29⟩ true false = some (1 / 2) ∧ (1 / 2 : Rat) + 1 / 2 = 1 :=
  grenzstrasse_ganz _ (by decide)

/-- **§ 22 Abs 3 erster und zweiter Satz:** Beitrag benachbarter Gemeinden zu einer Gemeindestraße, die ‚in hervorragendem Maß‘ ihrem
    Verkehr dient (in Cent oder einer anderen Einheit von `kosten`). Die Gemeinde muss als beitragspflichtig erklärt sein. Gibt es ein
    Übereinkommen, gilt es; sonst das Verhältnis der Benützung; fehlen dafür sichere Anhaltspunkte, die finanzielle Leistungsfähigkeit.
    Ohne Erklärung ergibt sich `some 0` nur für diesen Beitrag; Beiträge nach § 22 Abs 4, §§ 32 und 33 oder aus besonderem Rechtstitel
    bleiben offen. `benuetzungsAnteil` und `finanzAnteil` sind die Anteile der Nachbargemeinde. Ob Anhaltspunkte sicher sind, ist offen möglich (`none`).
    @key 20000303/p22/abs3/satz1-2 -/
def nachbarBeitrag (stichtag : Datum) (erklaert : Bool) (uebereinkommen : Option Rat) (sichereAnhaltspunkte : Wertung)
    (benuetzungsAnteil finanzAnteil kosten : Rat) : Option Rat :=
  if Datum.lt stichtag ab2017 then none
  else if !erklaert then some 0
  else match uebereinkommen, sichereAnhaltspunkte with
    | some vereinbart, _ => some vereinbart
    | none, .ja => some (benuetzungsAnteil * kosten)
    | none, .nein => some (finanzAnteil * kosten)
    | none, .offen => none

/-- Das Übereinkommen geht jedem Schlüssel vor. -/
theorem ktnstrg_uebereinkommen_geht_vor (stichtag : Datum) (h : Datum.lt stichtag ab2017 = false) (v b f k : Rat) (w : Wertung) :
    nachbarBeitrag stichtag true (some v) w b f k = some v := by
  simp [nachbarBeitrag, h]

example : nachbarBeitrag ⟨2026, 12, 29⟩ true (some 7) .offen (1 / 4) (1 / 2) 800 = some 7 :=
  ktnstrg_uebereinkommen_geht_vor _ (by decide) _ _ _ _ _
example : nachbarBeitrag ⟨2026, 12, 29⟩ true none .ja (1 / 4) (1 / 2) 800 = some 200 ∧
    nachbarBeitrag ⟨2026, 12, 29⟩ true none .nein (1 / 4) (1 / 2) 800 = some 400 ∧
    nachbarBeitrag ⟨2026, 12, 29⟩ true none .offen (1 / 4) (1 / 2) 800 = none ∧
    nachbarBeitrag ⟨2026, 12, 29⟩ false none .ja (1 / 4) (1 / 2) 800 = some 0 := by decide +kernel

/-- **§ 22 Abs 4:** Kann die Verwaltung der Straße einer der Gemeinden übertragen werden? Alle genannten Voraussetzungen sind nötig; sind sie
    erfüllt, bleibt es eine Kann-Bestimmung (`offen`).
    @key 20000303/p22/abs4 -/
def verwaltungUebertragbar (stichtag : Datum) (antrag : Bool) (groessereBedeutung : Wertung) (gemeinden : Nat)
    (zustimmungUebernehmende : Bool) (zweckmaessiger : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none
  else some (Wertung.und (Wertung.und (Wertung.ofBool (antrag && decide (2 ≤ gemeinden) && zustimmungUebernehmende))
    (Wertung.und groessereBedeutung zweckmaessiger)) .offen)

example : verwaltungUebertragbar ⟨2026, 12, 29⟩ true .ja 2 true .ja = some .offen ∧
    verwaltungUebertragbar ⟨2026, 12, 29⟩ true .ja 1 true .ja = some .nein ∧
    verwaltungUebertragbar ⟨2026, 12, 29⟩ false .ja 3 true .ja = some .nein ∧
    verwaltungUebertragbar ⟨2026, 12, 29⟩ true .ja 2 false .ja = some .nein ∧
    verwaltungUebertragbar ⟨2026, 12, 29⟩ true .ja 2 true .nein = some .nein ∧
    verwaltungUebertragbar ⟨2017, 3, 9⟩ true .ja 2 true .ja = none := by decide

/-- Behörde nach § 22 Abs 5. -/
inductive Behoerde22 where
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- **§ 22 Abs 5:** Wer trifft die Verfügungen nach Abs 3 und 4 und entscheidet bei Uneinigkeit nach Abs 2 bis 4?
    @key 20000303/p22/abs5 -/
def zustaendig22 (stichtag : Datum) (verschiedeneBezirke : Bool) : Option Behoerde22 :=
  if Datum.lt stichtag ab2017 then none
  else some (if verschiedeneBezirke then .landesregierung else .bezirksverwaltungsbehoerde)

example : zustaendig22 ⟨2026, 12, 29⟩ true = some .landesregierung ∧
    zustaendig22 ⟨2026, 12, 29⟩ false = some .bezirksverwaltungsbehoerde ∧ zustaendig22 ⟨2017, 3, 9⟩ false = none := by decide

/-- **§ 22 Abs 6 erster Satz:** Kommt ein Landeszuschuss in Betracht? Nur zu den Kosten der Herstellung (sonst sagt der Satz nichts, `none`);
    nötig ist die besondere Bedeutung der Straße oder die berücksichtigungswürdige Finanzlage. Liegt eines vor, bleibt die Gewährung eine
    Kann-Entscheidung (`offen`).
    @key 20000303/p22/abs6/satz1 -/
def landeszuschuss (stichtag : Datum) (taetigkeit : Taetigkeit) (besondereBedeutung finanzlage : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2017 || taetigkeit != .herstellung then none
  else some (Wertung.und (Wertung.oder besondereBedeutung finanzlage) .offen)

example : landeszuschuss ⟨2026, 12, 29⟩ .herstellung .nein .nein = some .nein ∧
    landeszuschuss ⟨2026, 12, 29⟩ .herstellung .ja .nein = some .offen ∧
    landeszuschuss ⟨2026, 12, 29⟩ .erhaltung .ja .ja = none ∧ landeszuschuss ⟨2017, 3, 9⟩ .herstellung .ja .ja = none := by decide

end AustrianLawLean.KtnStrG.Erhaltungspflicht
