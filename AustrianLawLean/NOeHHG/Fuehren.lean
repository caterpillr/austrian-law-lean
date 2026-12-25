import AustrianLawLean.Grundlagen.Geregelt
/-!
# NÖ Hundehaltegesetz: Sachkunde, Haftpflicht, Führen von Hunden und Strafen (§§ 4, 8, 10)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Landesrecht Niederösterreich, Gesetzesnummer
`20000995`). § 4 (`LNO40062823`), § 8 (`LNO40043939`), § 10 (`LNO40062832`).

Zitate:
* **§ 4 Abs 1 Z 5 und 6:** „Nachweis der erforderlichen Sachkunde: a) für alle Hunde die allgemeine
  Sachkunde gemäß Abs. 4 und b) zusätzlich für Hunde gemäß § 2 und § 3 die erweiterte Sachkunde gemäß
  Abs. 6 zur Haltung dieser Hunde 6. Nachweis einer ausreichenden Haftpflichtversicherung“.
* **§ 4 Abs 1 Satz 1:** „Das Halten von Hunden ist vom Hundehalter oder der Hundehalterin bei der
  Gemeinde, in der der Hund gehalten wird oder gehalten werden soll, unverzüglich zu melden.“
* **§ 4 Abs 3 und 5:** „Wenn der Nachweis der allgemeinen Sachkunde (Abs. 1 Z 5 lit. a) nicht bereits bei
  der Meldung erbracht werden kann, ist er binnen sechs Monaten ab diesem Zeitpunkt der Gemeinde
  vorzulegen.“ und „Wenn der Nachweis der erweiterten Sachkunde (Abs. 1 Z 5 lit. b) nicht bereits bei
  der Meldung erbracht werden kann, ist er binnen sechs Monaten ab diesem Zeitpunkt der Gemeinde
  vorzulegen. Handelt es sich um einen jungen Hund, ist er innerhalb des ersten Lebensjahres des Hundes
  vorzulegen.“
* **§ 4 Abs 4 und 6** (Auszug): Die allgemeine Sachkunde umfasst „a) eine einstündige Information durch
  einen Tierarzt oder durch eine Tierärztin“ und „b) eine zweistündige Information durch eine
  fachkundige Person“; „Die erweiterte Sachkunde ist mit dem betreffenden Hund bei einer speziell
  geschulten Person im Ausmaß von zehn Stunden zu absolvieren“.
* **§ 4 Abs 8 Satz 1:** „Der Nachweis einer ausreichenden Haftpflichtversicherung ist dann gegeben, wenn
  der Hundehalter oder die Hundehalterin eine auf seinen oder ihren Namen lautende
  Haftpflichtversicherung mit einer Mindestversicherungssumme in der Höhe von“ […] „pro Hund für
  Personen- und Sachschäden abgeschlossen hat und aufrechterhält.“ (Betrag im Wortlaut: 725.000 Euro)
* **§ 8 Abs 3 bis 5:** „Hunde müssen an öffentlichen Orten im Ortsbereich mit Maulkorb oder an der
  Leine geführt werden.“ – „Hunde gemäß § 2 und § 3 müssen an öffentlichen Orten im Ortsbereich immer
  mit Maulkorb und an der Leine geführt werden.“ – „Sofern erforderlich, jedenfalls aber 1. in
  öffentlichen Verkehrsmitteln, 2. in Schulen, Kindergärten, Horten und sonstigen
  Kinderbetreuungseinrichtungen, 3. auf Kinderspielplätzen, 4. an Orten bei denen üblicherweise größere
  Menschenansammlungen auftreten“ […] „5. bei Veranstaltungen und 6. in beengten Räumen wie z. B. Lifte,
  Aufzüge und Gondeln, müssen Hunde an der Leine und mit Maulkorb geführt werden.“
* **§ 8 Abs 6 und 7** (Auszug): „Die Maulkorbpflicht gilt nicht für das Führen von Hunden, die ständig am
  Arm oder in einem Behältnis getragen werden, sowie für Hunde, für die auf Grund einer Erkrankung der
  Atemwege durch chronische und irreversible Atembeschwerden bei Vorliegen eines veterinärmedizinischen
  Attests das Tragen eines Maulkorbs nicht zumutbar ist.“ und „Die Leinenpflicht gilt nicht für das
  Führen von Hunden, die ständig am Arm oder in einem Behältnis getragen werden.“
* **§ 8 Abs 8** (Auszug): „Während der Ausbildung, des Trainings oder der bestimmungsgemäßen Verwendung
  sind Dienst-, Jagd-, Hirten-, Hüte-, Herdenschutz-, Wach-, Rettungs-, Behindertenbegleit- und
  Therapiehunde“ […] „von der Maulkorb- bzw. Leinenpflicht ausgenommen.“
* **§ 8 Abs 2:** „Wer einen Hund führt, muss die Exkremente des Hundes, welche dieser an öffentlichen
  Orten im Ortsbereich, in Stiegenhäusern“ […] „hinterlässt, unverzüglich beseitigen und entsorgen.“
* **§ 10 Abs 1 Z 14 und 15:** „Eine Verwaltungsübertretung begeht, wer“ […] „14. gegen die Bestimmung des
  § 8 Abs. 1 bis 3 verstößt 15. gegen die Bestimmung des § 8 Abs. 4 oder 5 verstößt“.
* **§ 10 Abs 2** (Auszug): „Verwaltungsübertretungen sind, sofern die Tat nicht den Tatbestand einer in die
  Zuständigkeit der Gerichte fallenden strafbaren Handlungen bildet, von der Bezirksverwaltungsbehörde
  mit einer Geldstrafe bis zu“ […] „im Falle einer Bestrafung gemäß Abs. 1 Z 2, 3, 4, 5, 8, 11, 14, 16
  und 19 mit einer Geldstrafe bis zu“ […] (Beträge im Wortlaut: 10.000 Euro, bei den genannten Ziffern
  7.000 Euro)
* **§ 10 Abs 3 Satz 1 und Abs 5:** „Hunde, die Gegenstand einer strafbaren Handlung sind, können, außer
  bei einer Bestrafung gemäß Abs. 1 Z 2, 3, 4, 5, 8, 11, 14, 16 und 19 für verfallen erklärt werden.“
  und „Bei gemäß § 8 Abs. 2 mit Strafe bedrohten Verstößen können mit Organstrafverfügung Geldstrafen
  bis zu“ […] „eingehoben werden.“ (Betrag im Wortlaut: 90 Euro)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NÖ HundehalteG §8" --gericht Vwgh` (1 Treffer: VwGH 2013/03/0061,
ECLI:AT:VWGH:2013:2013030061.X06, zu § 8 der Fassung 2010; ohne Rechtssatztext abgefragt, nicht zitiert).
Keine Rechtssätze zitiert.

## Befunde

* **Listenhund immer mit beidem (`listenhund_braucht_beides`):** Ein Hund nach § 2 oder § 3 muss im
  Ortsbereich immer mit Maulkorb und an der Leine geführt werden (Abs 4); bloße Leine oder bloßer Maulkorb
  verletzt Abs 4, nicht aber Abs 3, der „oder“ verlangt.
* **Beides genügt immer (`maulkorb_und_leine_genuegen`):** Maulkorb und Leine zusammen verletzen keinen
  der Absätze 3 bis 5.
* **Strafe und Verfall hängen zusammen (`verfall_nur_bei_hoechststrafe_10000`):** Ein Hund kann nur bei
  den Tatbeständen für verfallen erklärt werden, für die die höhere Obergrenze von 10 000 Euro gilt;
  bei den Tatbeständen mit 7 000 Euro (darunter der Verstoß gegen § 8 Abs 1 bis 3) nie.
* **Listenhund ohne Maulkorb teurer (`listenhund_verstoss_hoeher_bestraft`):** Der Verstoß gegen § 8
  Abs 4 oder 5 (bis 10 000 Euro) ist höher bedroht als der gegen Abs 1 bis 3 (bis 7 000 Euro).
* **Sachkunde (`sachkunde_stunden`):** Die allgemeine Sachkunde sind insgesamt drei Stunden (eine
  Stunde Tierarzt, zwei Stunden fachkundige Person), die erweiterte zehn Stunden.

**Annahmen:** Hund mit Atemwegs-Attest (Abs 6): befreit nur von der Maulkorbpflicht, nicht von der Leine
(Lesart; der Wortlaut des Abs 3 „Maulkorb oder Leine“ lässt auch die Deutung zu, dass der Hund ganz frei
laufen darf). Gesucht und gelesen: Die Materialien (Antrag Ltg.-832/A-3/331-2019, 3. 10. 2019,
https://noe-landtag.gv.at/fileadmin/gegenstaende/19/08/832/832A.pdf) sagen zu Abs 6 nur, es würden „Standards für das
Führen mit Maulkorb und das Führen an der Leine festgelegt“, und zum Attest nichts. Der Abänderungsantrag vom
22. 10. 2019 (https://noe-landtag.gv.at/fileadmin/gegenstaende/19/08/832/832AB.pdf) liest Abs 3 als
Wahlpflicht: „nach den allgemeinen Bestimmungen des Gesetzes in diesen Gebieten gemäß § 8 Abs. 3 die Hunde
mit Maulkorb oder an der Leine zu führen“; das stützt, dass ohne Maulkorbpflicht die Leine bleibt, ist aber
kein Wort zum Attest. Das LVwG Niederösterreich wendet Abs 3 an (LVwG-S-582/001-2025 vom 2. 6. 2025,
LVwG-S-2267/001-2025 vom 20. 10. 2026; `ris.py judikatur "NÖ HundehalteG §8" --gericht Lvwg`, 16 Treffer, in den
Entscheidungstexten kommen „Attest“ und „Atemwege“ nicht vor); eine Entscheidung zu Abs 6 gibt es danach nicht.
Abgefragt (Issue #66, Stand 9. 12. 2026): OGD-Volltextsuche (Judikatur) bei LVwG und VwGH mit den Suchworten
„Hundehaltegesetz Atemwege Maulkorb“, „Hundehaltegesetz Maulkorb Attest“ und „Hundehaltegesetz Leinenpflicht Tierarzt
Atembeschwerden“: je 0 Treffer; eine Entscheidung zu Abs 6 wurde nicht gefunden. „Im Ortsbereich“ und die Orte nach Abs 5 sind Parameter; die Zahl der Personen bei
„größere Menschenansammlungen“ (nach der authentischen Interpretation zumindest 150) ist nicht
modelliert. Beträge in Cent.

## Nicht modelliert

* Die übrigen Absätze von § 4 (Inhalt der Meldung, Abs 7 Verordnung, Beendigung und Umzug Abs 9 bis 10;
  Abs 2, die Versicherungsform nach Abs 8 Satz 2 und die Fristen des § 3 stehen in `NOeHHG.Nachweise`),
  § 8 Abs 1 (Eignung des Führers), die anderen Tatbestände des § 10 Abs 1 (Z 1 bis 13, 16 bis 19),
  Abs 4 (Verständigung), Beschlagnahme und Kosten bei Verfall.
* Die Übergangsbestimmungen des § 13 (Hunde, die vor dem 1. Juni 2023 gehalten wurden) und die Ausnahmen des
  § 7; beide sind in `NOeHHG.Nachweise` nur für dessen Funktionen berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 8, 10 NÖ Hundehaltegesetz | `listenhund_braucht_beides`, `maulkorb_und_leine_genuegen`, `verfall_nur_bei_hoechststrafe_10000`, `listenhund_verstoss_hoeher_bestraft`

namespace AustrianLawLean.NOeHHG.Fuehren

/-- § 4 Abs 8: Mindestversicherungssumme in Cent (725 000 Euro) pro Hund. -/
def mindestsumme : Nat := 72500000

/-- § 4 Abs 8: Der Nachweis ist gegeben, wenn die Versicherungssumme mindestens 725 000 Euro pro Hund
    beträgt. -/
def haftpflichtGenuegt (summeCent : Nat) : Bool := mindestsumme ≤ summeCent

/-- § 4 Abs 1: Wann das Halten zu melden ist. -/
inductive Meldefrist where
  /-- Ohne schuldhaftes Zögern, ohne Frist in Tagen. -/
  | unverzueglich
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1: Die Meldung ist unverzüglich zu machen (kein Mindestalter des Hundes im Wortlaut). -/
def meldefrist : Meldefrist := .unverzueglich

/-- § 4 Abs 4: Stunden der allgemeinen Sachkunde (eine Stunde Tierarzt, zwei Stunden fachkundige
    Person). -/
def allgemeineSachkundeStunden : Nat := 1 + 2

/-- § 4 Abs 6: Stunden der erweiterten Sachkunde (zehn Stunden mit dem Hund). -/
def erweiterteSachkundeStunden : Nat := 10

/-- § 4 Abs 1 Z 5: Die erforderlichen Sachkundestunden für einen Hund (allgemein für alle, erweitert
    zusätzlich für Hunde nach § 2 und § 3). -/
def sachkundeStunden (listenhund : Bool) : Nat :=
  allgemeineSachkundeStunden + (if listenhund then erweiterteSachkundeStunden else 0)

/-- § 4 Abs 5: Die erweiterte Sachkunde ist bei einem jungen Hund innerhalb des ersten Lebensjahres
    vorzulegen, sonst binnen sechs Monaten ab der Meldung. Frist in Monaten ab der Meldung, bei einem
    jungen Hund die Monate bis zum ersten Geburtstag (`alterBeiMeldungMonate` ≤ 12). -/
def fristErweiterteSachkunde (jungerHund : Bool) (alterBeiMeldungMonate : Nat) : Nat :=
  if jungerHund then 12 - alterBeiMeldungMonate else 6

/-- Der Hund. -/
structure Hund where
  /-- Hund nach § 2 oder § 3. -/
  listenhund : Bool := false
  /-- § 8 Abs 6 und 7: ständig am Arm oder in einem Behältnis getragen. -/
  getragen : Bool := false
  /-- § 8 Abs 6: Attest, dass der Maulkorb wegen chronischer Atemwegserkrankung nicht zumutbar ist. -/
  attestAtemwege : Bool := false
  /-- § 8 Abs 8: Dienst-, Jagd-, Hirten-, … Hund bei Ausbildung, Training oder bestimmungsgemäßer
      Verwendung. -/
  einsatz : Bool := false
  deriving DecidableEq, Repr

/-- Der Ort. -/
structure Ort where
  /-- Öffentlicher Ort im Ortsbereich (§ 8 Abs 3 und 4). -/
  oeffentlichImOrtsbereich : Bool
  /-- Ort nach § 8 Abs 5 (Verkehrsmittel, Schulen, Spielplätze, Menschenansammlungen, Veranstaltungen,
      beengte Räume). -/
  abs5 : Bool := false
  deriving DecidableEq, Repr

/-- Was der Hund trägt. -/
structure Ausstattung where
  /-- Maulkorb, der den Anforderungen des § 8 Abs 6 entspricht. -/
  maulkorb : Bool
  /-- Leine, die eine jederzeitige Beherrschung gewährleistet (§ 8 Abs 7). -/
  leine : Bool
  deriving DecidableEq, Repr

/-- Die verletzten Absätze des § 8 (3, 4, 5). Die Ausnahmen der Abs 6 bis 8 werden eingerechnet: Wer
    einen Einsatzhund führt (Abs 8), verletzt nichts; getragene Hunde brauchen weder Maulkorb noch Leine
    (Abs 6 und 7). Ein Hund mit Atemwegs-Attest ist nur von der Maulkorbpflicht befreit (Abs 6): Für
    Abs 4 und 5 („Maulkorb und Leine“) bleibt die Leine nötig, und Abs 3 („Maulkorb oder Leine“) verlangt
    dann die Leine (Lesart, ohne Rechtsprechung: die Befreiung von der Maulkorbpflicht macht den Hund
    nicht leinenfrei). -/
def verletzt (h : Hund) (o : Ort) (a : Ausstattung) : List Nat :=
  if h.einsatz then []
  else
    let mkAlternative := a.maulkorb || h.getragen
    let mk := mkAlternative || h.attestAtemwege
    let le := a.leine || h.getragen
    (if o.oeffentlichImOrtsbereich && !(mkAlternative || le) then [3] else []) ++
    (if o.oeffentlichImOrtsbereich && h.listenhund && !(mk && le) then [4] else []) ++
    (if o.abs5 && !(mk && le) then [5] else [])

/-- Modellierte Tatbestände des § 10 Abs 1. -/
inductive Delikt where
  /-- Z 4: Meldung des Haltens nicht oder unvollständig vorgelegt (§ 4 Abs 1). -/
  | meldungUnterlassen
  /-- Z 5: Hund ohne Nachweis der allgemeinen Sachkunde. -/
  | ohneAllgemeineSachkunde
  /-- Z 6: Hund nach §§ 2 und 3 ohne Nachweis der erweiterten Sachkunde. -/
  | ohneErweiterteSachkunde
  /-- Z 7: Hund ohne Nachweis einer ausreichenden Haftpflichtversicherung. -/
  | ohneHaftpflicht
  /-- Z 9: mehr als fünf Hunde, ohne dass die Ausnahmen vorliegen (§ 5 Abs 1). -/
  | mehrAlsFuenfHunde
  /-- Z 10: mehr als zwei Hunde nach §§ 2 und 3. -/
  | mehrAlsZweiListenhunde
  /-- Z 14: Verstoß gegen § 8 Abs 1 bis 3. -/
  | fuehrenAbs1Bis3
  /-- Z 15: Verstoß gegen § 8 Abs 4 oder 5. -/
  | fuehrenAbs4Oder5
  deriving DecidableEq, Repr

/-- § 10 Abs 2: Höchststrafe in Cent: 7 000 Euro bei Z 2, 3, 4, 5, 8, 11, 14, 16 und 19, sonst
    10 000 Euro. -/
def hoechst : Delikt → Nat
  | .meldungUnterlassen | .ohneAllgemeineSachkunde | .fuehrenAbs1Bis3 => 700000
  | _ => 1000000

/-- § 10 Abs 3 Satz 1: Ein Hund kann für verfallen erklärt werden, außer bei Z 2, 3, 4, 5, 8, 11, 14,
    16 und 19. -/
def verfallMoeglich : Delikt → Bool
  | .meldungUnterlassen | .ohneAllgemeineSachkunde | .fuehrenAbs1Bis3 => false
  | _ => true

/-- § 10 Abs 5: Höchstbetrag der Organstrafverfügung bei Verstoß gegen § 8 Abs 2 (Exkremente) in Cent
    (90 Euro). -/
def organstrafverfuegungExkremente : Nat := 9000

/-- Befund: Ein Listenhund mit Leine allein (oder Maulkorb allein) verletzt Abs 4, nicht Abs 3. -/
theorem listenhund_braucht_beides :
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [4] ∧
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨true, false⟩ = [4] ∧
    verletzt { listenhund := true } { oeffentlichImOrtsbereich := true } ⟨true, true⟩ = [] ∧
    verletzt { listenhund := false } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] := by
  decide

/-- Befund: Maulkorb und Leine zusammen verletzen keinen der Absätze 3 bis 5. -/
theorem maulkorb_und_leine_genuegen (h : Hund) (o : Ort) : verletzt h o ⟨true, true⟩ = [] := by
  cases h with | mk l g a e =>
  cases o with | mk p q =>
  cases l <;> cases g <;> cases a <;> cases e <;> cases p <;> cases q <;> decide

/-- Befund: Verfall ist genau bei den Tatbeständen mit der Obergrenze von 10 000 Euro möglich. -/
theorem verfall_nur_bei_hoechststrafe_10000 (d : Delikt) :
    verfallMoeglich d = true ↔ hoechst d = 1000000 := by
  cases d <;> decide

/-- Befund: Der Verstoß gegen § 8 Abs 4 oder 5 ist höher bedroht als der gegen Abs 1 bis 3. -/
theorem listenhund_verstoss_hoeher_bestraft :
    hoechst .fuehrenAbs1Bis3 < hoechst .fuehrenAbs4Oder5 := by
  decide

/-- Befund: Die allgemeine Sachkunde dauert drei Stunden, mit erweiterter Sachkunde dreizehn. -/
theorem sachkunde_stunden :
    sachkundeStunden false = 3 ∧ sachkundeStunden true = 13 := by
  decide

/-- Beispiele: Die Entscheidungsfunktionen erreichen jeden wesentlichen Ausgang. -/
example :
    haftpflichtGenuegt 72500000 = true ∧ haftpflichtGenuegt 72499999 = false ∧
    verletzt {} { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3] ∧
    verletzt { getragen := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    verletzt { attestAtemwege := true, listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    verletzt { einsatz := true } { oeffentlichImOrtsbereich := true, abs5 := true } ⟨false, false⟩ = [] ∧
    verletzt {} { oeffentlichImOrtsbereich := false, abs5 := true } ⟨false, true⟩ = [5] ∧
    fristErweiterteSachkunde false 3 = 6 ∧ fristErweiterteSachkunde true 8 = 4 ∧
    verfallMoeglich .ohneHaftpflicht = true ∧ verfallMoeglich .fuehrenAbs1Bis3 = false := by
  decide

/-- Beispiel (Issue #66): Hund mit Atemwegs-Attest (Abs 6) ohne Maulkorb. Ohne Leine verletzt er in jedem Fall
    die jeweils einschlägige Pflicht (Abs 3 als gewöhnlicher Hund, Abs 4 als Listenhund, Abs 5 an einem Ort
    nach Abs 5); an der Leine verletzt er keinen Absatz (Lesart: Attest befreit nur vom Maulkorb). -/
example :
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    verletzt { attestAtemwege := true, listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3, 4] ∧
    verletzt { attestAtemwege := true, listenhund := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true, abs5 := true } ⟨false, false⟩ = [3, 5] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true, abs5 := true } ⟨false, true⟩ = [] := by
  decide

/-- Mindestalter: in den gelesenen Bestimmungen keines. -/
def mindestalter : Grundlagen.Geregelt Nat := .schweigt "kein Mindestalter in den gelesenen Bestimmungen"

end AustrianLawLean.NOeHHG.Fuehren
