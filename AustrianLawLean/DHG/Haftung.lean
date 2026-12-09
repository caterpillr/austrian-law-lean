import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AHG.Haftung

/-!
# Dienstnehmerhaftung: Geltungsbereich, Mäßigung, entschuldbare Fehlleistung, Abdingbarkeit (§§ 1, 2, 5 DHG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Dienstnehmerhaftpflichtgesetz (Gesetzesnummer 10008209), Art. I § 1
(`NOR12095204`), § 2 (`NOR40264543`), § 5 (`NOR12095208`). Eine Abfrage von § 2 mit `--datum 2027-06-01` liefert dieselbe Dokumentnummer;
eine kundgemachte künftige Fassung gibt es für das ganze Gesetz nicht. Die frühere Fassung von § 2 Abs 4 sprach vom „Homeoffice“ (Fassung bis 31. Dezember 2024),
die geltende Fassung (BGBl. I Nr. 110/2024, in Kraft seit 1. Jänner 2025) von „Telearbeit“; das Modell behandelt Abs 4 nicht eigens (siehe unten).

Zitate:
* **§ 1 Abs 1 DHG:** „Die Vorschriften dieses Bundesgesetzes gelten für Dienstnehmer (Lehrlinge) in einem privatrechtlichen oder in einem
  öffentlich-rechtlichen Dienst(Lehr)verhältnis (im folgenden als Dienstnehmer bezeichnet). Sie sind auf Heimarbeiter und Personen, die gemäß § 3 des Heimarbeitsgesetzes 1960
  den Entgeltschutz für Heimarbeit genießen, ferner auf sonstige Personen, die, ohne in einem Dienstverhältnis zu stehen, im Auftrag und für Rechnung bestimmter anderer Personen
  Arbeit leisten und wegen wirtschaftlicher Unselbständigkeit als arbeitnehmerähnlich anzusehen sind, im Verhältnis zu ihren Auftraggebern sinngemäß anzuwenden.“
* **§ 1 Abs 2 DHG:** „Ausgenommen vom Geltungsbereich dieses Bundesgesetzes sind Dienstnehmer, soweit sie als Organe der im Artikel 23 Abs. 1 des Bundes-Verfassungsgesetzes
  in der Fassung von 1929 genannten Rechtsträger in Vollziehung der Gesetze dem Rechtsträger oder einem Dritten einen Schaden zugefügt haben.“
* **§ 2 Abs 1 DHG:** „Hat ein Dienstnehmer bei Erbringung seiner Dienstleistungen dem Dienstgeber durch ein Versehen einen Schaden zugefügt, so kann das Gericht aus Gründen der
  Billigkeit den Ersatz mäßigen oder, sofern der Schaden durch einen minderen Grad des Versehens zugefügt worden ist, auch ganz erlassen.“
* **§ 2 Abs 2 DHG:** „Bei der Entscheidung über die Ersatzpflicht im Sinn des Abs. 1 hat das Gericht vor allem auf das Ausmaß des Verschuldens des Dienstnehmers und außerdem
  insbesondere auf folgende Umstände Bedacht zu nehmen: 1. auf das Ausmaß der mit der ausgeübten Tätigkeit verbundenen Verantwortung, 2. inwieweit bei der Bemessung des Entgelts ein
  mit der ausgeübten Tätigkeit verbundenes Wagnis berücksichtigt worden ist, 3. auf den Grad der Ausbildung des Dienstnehmers, 4. auf die Bedingungen, unter denen die Dienstleistung
  zu erbringen war und 5. ob mit der vom Dienstnehmer erbrachten Dienstleistung erfahrungsgemäß die nur schwer vermeidbare Möglichkeit oder Wahrscheinlichkeit des Eintritts eines Schadens
  verbunden ist.“
* **§ 2 Abs 3 DHG:** „Für eine entschuldbare Fehlleistung haftet der Dienstnehmer nicht.“
* **§ 2 Abs 4 DHG:** „Wird der Dienstgeberin oder dem Dienstgeber durch im gemeinsamen Haushalt mit der Dienstnehmerin oder dem Dienstnehmer lebende Personen im Zusammenhang mit Arbeiten
  in Telearbeit ein Schaden zugefügt, so sind die Bestimmungen dieses Gesetzes sinngemäß anzuwenden.“
* **§ 5 DHG:** „Die Rechte des Dienstnehmers, die sich aus den §§ 2 bis 4 ergeben, können nur durch Kollektivvertrag aufgehoben oder beschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DHG §2" --gericht Justiz --text` und `"DHG §2 Abs1"` (die zehn bzw. zwölf ersten Rechtssätze), `"DHG §6"`, `"DHG §4"`. Aus dem Wortlaut der Rechtssätze:
* **OGH RS0054783** (Norm DHG § 2 Abs 1): „Der mindere Grad des Versehens stimmt mit dem Begriff der leichten Fahrlässigkeit des allgemeinen Schadenersatzrechtes überein.“ Das Modell
  übernimmt das: `Grad.mindererGrad` ist die leichte Fahrlässigkeit (vergleiche `ABGB.Schadenersatz.Verschuldensgrad`).
* **OGH RS0054752** (Norm DHG § 2 Abs 1): „Bei der Ermittlung des tatsächlich zu leistenden Ersatzes des Dienstnehmers ist bei Vorliegen mehrerer Schädiger und bei Anwendung des
  Mäßigungsrechtes richtigerweise zunächst der dem Dienstgeber an sich gebührende Ersatz (das ist der Schadenersatzanspruch, gekürzt um die Mitverschuldensquote, und die Höhe der
  Regreßquote bei mehreren Regreßpflichtigen) festzustellen und erst dann zu entscheiden, wie weit dieser Ersatz noch zu mäßigen ist.“ Das Modell rechnet in dieser Reihenfolge:
  zuerst `anspruch` (Mitverschuldensquote nach `ABGB.Schadenersatz.ersatz`), dann die Grenzen der Mäßigung.
* **OGH RS0054726** (Norm DHG § 2 Abs 1): „Die Minderung der Ersatzpflicht des Dienstnehmers ist im Gegensatz zur Verschuldensteilung nach § 1304 ABGB nicht bloß vom Verschulden
  abhängig.“ Darum bestimmt das Modell nicht den Betrag der Mäßigung, sondern nur ihre Grenzen; der Betrag ist Ermessen des Gerichts (Parameter zuerkannt).
* **OGH RS0120869** (Norm DHG § 6): „Fügt ein Dienstnehmer seinem Dienstgeber anlässlich seiner Dienstleistung einen Schaden zu, so wird der für die Anwendbarkeit des DHG geforderte
  Zusammenhang zwischen der Schadenszufügung und der Dienstleistung nicht dadurch aufgehoben, dass ein erlaubtes, übliches oder sozialadäquates Verhalten (hier: Rauchen), das mit der
  eigentlichen Dienstleistung unmittelbar nichts zu tun hat, als unmittelbare Schadensursache anzusehen ist.“ Dazu **OGH RS0054575** (Norm DHG § 2 Abs 1; DHG § 4 Abs 2): „Wurde der Schaden im Zusammenhang
  mit einem Verhalten verursacht, das nicht der Erfüllung der vom Arbeitnehmer übernommenen Verpflichtungen aus dem Arbeitsvertrag diente (unbefugte Inbetriebnahme von zur Reparatur übernommenen
  Kraftfahrzeugen durch einen Servicearbeiter mittels entwendeter Schlüssel), dann kann von einer Schadenszufügung „bei“ Erbringung der Dienstleistung keine Rede sein; die Anwendung des DHG und damit des
  Haftungsausschlusses nach § 4 Abs 2 DHG kommt daher nicht in Frage.“ Ob der Zusammenhang besteht, ist Einzelfallbeurteilung und im Modell ein Parameter.
* **OGH RS0032716** (Norm DHG § 5; DHG § 6): „Die Bestimmungen des § 5 DHG stehen der Gültigkeit eines Vergleiches oder eines konstitutiven Anerkenntnisses, mit dem nach Schadenseintritt ein Betrag
  versprochen wird, der über dem durch eine richtige Mäßigung (§ 2 DHG) gemilderten liegt, grundsätzlich nicht entgegen.“
* **OGH RS0128179** (Norm ABGB § 1302; DHG § 2): „Sind an der Schädigung des Dienstgebers neben einem Dritten auch (fahrlässig handelnde) haftungsbegünstigte Dienstnehmer beteiligt, so ist die Ersatzpflicht
  des Privilegierten mit seiner Haftung bei alleiniger Schadensverursachung begrenzt.“ Mehrere Schädiger sind nicht modelliert.

Rechtssätze mit Zahlen (etwa RS0054730 und RS0054738, Schilling) gibt es, aber keinen gefestigten Rechtssatz mit Zahlen, der eine Rechenregel trägt: Die Höhe der Mäßigung ist Einzelfall (RS0054726). Darum kein Praxisfall.

## Befunde

* Die Mäßigung hat in jedem Fall eine Untergrenze und eine Obergrenze, nie eine feste Zahl (`pruefe`): bei entschuldbarer Fehlleistung 0 und 0, bei minderem Grad 0 bis zum Anspruch, bei grobem
  Versehen über 0 bis zum Anspruch, bei Vorsatz (Lesart) der volle Anspruch. Die Untergrenze steigt mit dem Grad nie ab (`untergrenze_monoton`).
* Der Höchstbetrag ist der Anspruch nach Abzug der Mitverschuldensquote, nicht der Schaden (`zuerkannt_nie_ueber_anspruch`; Beispiel `beispiel_quote_dann_maessigung`).
* Wer nach § 1 Abs 2 DHG als Organ in Vollziehung der Gesetze handelt, fällt nicht unter das DHG; das Modell gibt dann `Ergebnis.ausserhalbDHG` zurück, nie „keine Haftung“ (`organ_nie_dhg`;
  Organhaftung siehe `AHG.Haftung.regress`).
* § 5 DHG lässt eine Abdingung nur durch Kollektivvertrag zu; ein Einzelvertrag vor dem Schaden oder eine Betriebsvereinbarung beschränkt die Rechte nicht (`abdingungWirkung`, `nur_kollektivvertrag_beschraenkt`).

## Nicht modelliert

* Die Umstände nach § 2 Abs 2 (Verantwortung, Wagnis im Entgelt, Ausbildung, Bedingungen, Schadensneigung) und das Verschulden selbst: Sie bestimmen, wie weit das Gericht mäßigt; im Modell sind der
  Grad (`Grad`) und der zuerkannte Betrag Parameter. Die Einordnung eines Versehens als minderer oder grober Grad ist Einzelfall (RS0030644 und andere zur groben Fahrlässigkeit, nicht gelesen).
* Vorsatz: § 2 Abs 1 nennt nur das „Versehen“, eine Mäßigung bei vorsätzlicher Schadenszufügung sieht der Wortlaut nicht vor; ein Rechtssatz dazu wurde nicht gelesen (Lesart).
* § 2 Abs 4 (Schaden durch Haushaltsangehörige bei Telearbeit, sinngemäße Anwendung), mehrere Schädiger und Regressquoten (RS0128179, RS0109980), die Haftung des Dienstnehmers gegenüber Dritten (siehe `DHG.Rueckgriff`),
  Mankohaftung und Pauschalierungen, Verjährung und Aufrechnung (siehe `DHG.Fristen`), Beweislast, Kosten.
* Schadenersatz bei Selbständigen und Organen (andere Regeln), Ansprüche aus Auftrag (ABGB § 1014 gilt nicht nach § 6, RS0077944).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DHG.Haftung

open AustrianLawLean.ABGB.Schadenersatz (Anteil ersatz mitverschulden_summe)

/-! ## § 1: Geltungsbereich -/

/-- Wer den Schaden zugefügt hat, soweit für § 1 DHG von Belang. -/
inductive Person where
  /-- Dienstnehmer in einem privatrechtlichen oder öffentlich-rechtlichen Dienstverhältnis (§ 1 Abs 1 Satz 1). -/
  | dienstnehmer
  /-- Lehrling (§ 1 Abs 1 Satz 1, „Dienstnehmer (Lehrlinge)“). -/
  | lehrling
  /-- Heimarbeiter und Personen, die den Entgeltschutz nach § 3 Heimarbeitsgesetz 1960 genießen (§ 1 Abs 1 Satz 2). -/
  | heimarbeiter
  /-- Arbeitnehmerähnliche Person (§ 1 Abs 1 Satz 2). -/
  | arbeitnehmerAehnlich
  /-- Jemand anderer, etwa ein Selbständiger mit Werkvertrag oder Auftrag. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ob das DHG gilt: § 1 Abs 1 und 2, mit dem Zusammenhang zur Dienstleistung aus § 2 Abs 1 („bei Erbringung seiner Dienstleistungen“). -/
inductive Geltung where
  /-- Das DHG gilt unmittelbar (§ 1 Abs 1 Satz 1). -/
  | unmittelbar
  /-- Das DHG gilt sinngemäß im Verhältnis zu den Auftraggebern (§ 1 Abs 1 Satz 2). -/
  | sinngemaess
  /-- Ausgenommen: Organ in Vollziehung der Gesetze (§ 1 Abs 2); es gilt die Organhaftung (Amtshaftung). -/
  | organhaftung
  /-- Kein Dienstverhältnis und keine Arbeitnehmerähnlichkeit (§ 1 Abs 1 erfasst die Person nicht). -/
  | nichtErfasst
  /-- Der Schaden wurde nicht „bei Erbringung“ der Dienstleistung zugefügt (§ 2 Abs 1; RS0054575). -/
  | nichtBeiDienstleistung
  deriving DecidableEq, Repr

/-- § 1 DHG, § 2 Abs 1: Ob das DHG gilt. Zuerst die Ausnahme nach Abs 2 (Organ in Vollziehung der Gesetze), dann der Personenkreis nach Abs 1, dann der
    Zusammenhang mit der Dienstleistung (Parameter, Einzelfall nach RS0120869 und RS0054575). -/
def geltung (p : Person) (organInVollziehung beiDienstleistung : Bool) : Geltung :=
  if organInVollziehung then .organhaftung
  else match p with
    | .sonstige => .nichtErfasst
    | .heimarbeiter => if beiDienstleistung then .sinngemaess else .nichtBeiDienstleistung
    | .arbeitnehmerAehnlich => if beiDienstleistung then .sinngemaess else .nichtBeiDienstleistung
    | .dienstnehmer => if beiDienstleistung then .unmittelbar else .nichtBeiDienstleistung
    | .lehrling => if beiDienstleistung then .unmittelbar else .nichtBeiDienstleistung

/-- Ob das DHG nach `geltung` gilt (unmittelbar oder sinngemäß). -/
def Geltung.gilt : Geltung → Bool
  | .unmittelbar => true
  | .sinngemaess => true
  | _ => false

/-! ## § 2: Mäßigung und entschuldbare Fehlleistung -/

/-- Grad des Verschuldens des Dienstnehmers im Sinn der §§ 2, 3, 4, 6 DHG. Die Einordnung ist unbestimmt und daher Parameter des Aufrufers. -/
inductive Grad where
  /-- Entschuldbare Fehlleistung (§ 2 Abs 3): „Für eine entschuldbare Fehlleistung haftet der Dienstnehmer nicht.“ -/
  | entschuldbareFehlleistung
  /-- Minderer Grad des Versehens (§ 2 Abs 1), nach RS0054783 die leichte Fahrlässigkeit. -/
  | mindererGrad
  /-- Versehen, das mehr als ein minderer Grad ist (etwa grobe Fahrlässigkeit): Mäßigung, aber kein ganzer Erlass (§ 2 Abs 1 Halbsatz 1 gegen Halbsatz 2). -/
  | groberGrad
  /-- Vorsatz: kein „Versehen“ im Sinn des § 2 Abs 1; Lesart, dass der Wortlaut dafür keine Mäßigung vorsieht. -/
  | vorsatz
  deriving DecidableEq, Repr

/-- Rang des Grades, zum Vergleichen: entschuldbare Fehlleistung 0, minderer Grad 1, grober Grad 2, Vorsatz 3. -/
def Grad.rang : Grad → Nat
  | .entschuldbareFehlleistung => 0
  | .mindererGrad => 1
  | .groberGrad => 2
  | .vorsatz => 3

/-- § 2 Abs 1: Der Ersatzanspruch des Dienstgebers nach Abzug der Mitverschuldensquote, in Cent (RS0054752: zuerst die Quote, dann die Mäßigung). Der Dienstgeber
    ist der Geschädigte im Sinn von `ABGB.Schadenersatz.ersatz` (abgerundet, bei unbestimmbarer Quote die Hälfte). -/
def anspruch (schadenCent : Nat) (quote : Anteil) : Nat := ersatz schadenCent quote

/-- § 2 Abs 1 und 3: Die kleinste Summe, die das Gericht zusprechen darf: bei entschuldbarer Fehlleistung und bei minderem Grad nichts (Erlass), bei grobem Grad mehr als nichts
    (mindestens ein Cent, wenn überhaupt ein Anspruch besteht; ein ganzer Erlass ist nur beim minderen Grad zulässig), bei Vorsatz der ganze Anspruch. -/
def untergrenze (g : Grad) (anspruch : Nat) : Nat :=
  match g with
  | .entschuldbareFehlleistung => 0
  | .mindererGrad => 0
  | .groberGrad => if 0 < anspruch then 1 else 0
  | .vorsatz => anspruch

/-- § 2 Abs 1 und 3: Die größte Summe, die das Gericht zusprechen darf: bei entschuldbarer Fehlleistung nichts, sonst der Anspruch. -/
def obergrenze (g : Grad) (anspruch : Nat) : Nat :=
  match g with
  | .entschuldbareFehlleistung => 0
  | _ => anspruch

/-- Rechtsfolge einer Prüfung nach §§ 1, 2 DHG. -/
inductive Ergebnis where
  /-- Das DHG gilt nicht (aus dem genannten Grund); es gelten die allgemeinen Regeln (bei Organen die Amtshaftung). Nicht „keine Haftung“. -/
  | ausserhalbDHG (grund : Geltung)
  /-- § 2 Abs 3: keine Haftung (entschuldbare Fehlleistung). -/
  | keineHaftung
  /-- § 2 Abs 1 Halbsatz 2: Mäßigung oder ganzer Erlass; die Summe liegt zwischen 0 und dem Anspruch. -/
  | erlassOderMaessigung (anspruch : Nat)
  /-- § 2 Abs 1 Halbsatz 1: nur Mäßigung; die Summe liegt über 0 und höchstens beim Anspruch. -/
  | nurMaessigung (anspruch : Nat)
  /-- Vorsatz (Lesart): keine Mäßigung nach § 2 Abs 1; der ganze Anspruch. -/
  | volleHaftung (anspruch : Nat)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt für § 2 DHG. -/
structure Sachverhalt where
  /-- Wer den Schaden zugefügt hat. -/
  person : Person
  /-- Ob die Person als Organ nach Art 23 Abs 1 B-VG in Vollziehung der Gesetze gehandelt hat (§ 1 Abs 2). -/
  organInVollziehung : Bool
  /-- Ob der Schaden „bei Erbringung“ der Dienstleistung zugefügt wurde (§ 2 Abs 1; Einzelfall). -/
  beiDienstleistung : Bool
  /-- Grad des Verschuldens (Parameter, Einzelfall). -/
  grad : Grad
  /-- Der Schaden des Dienstgebers in Cent. -/
  schadenCent : Nat
  /-- Mitverschuldensquote des Dienstgebers (Parameter des Gerichts); `none` heißt „nicht bestimmbar“. -/
  quote : Anteil

/-- § 2 Abs 1 und 3: Die Rechtsfolge nach dem Grad des Verschuldens, wenn das DHG gilt und der Anspruch `a` (Cent) besteht. -/
def folge (g : Grad) (a : Nat) : Ergebnis :=
  match g with
  | .entschuldbareFehlleistung => .keineHaftung
  | .mindererGrad => .erlassOderMaessigung a
  | .groberGrad => .nurMaessigung a
  | .vorsatz => .volleHaftung a

/-- §§ 1, 2 DHG: Die Rechtsfolge für den Dienstnehmer. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  let g := geltung s.person s.organInVollziehung s.beiDienstleistung
  if g.gilt then folge s.grad (anspruch s.schadenCent s.quote) else .ausserhalbDHG g

/-- Ob das Gericht den Betrag zuerkannt (Cent) nach § 2 DHG zusprechen darf: `some true` oder `some false` innerhalb des Anwendungsbereichs, `none` außerhalb (das DHG sagt dazu nichts). -/
def zulaessig : Ergebnis → Nat → Option Bool
  | .ausserhalbDHG _, _ => none
  | .keineHaftung, z => some (decide (z = 0))
  | .erlassOderMaessigung a, z => some (decide (z ≤ a))
  | .nurMaessigung a, z => some (decide (z ≤ a) && decide (0 < z ∨ a = 0))
  | .volleHaftung a, z => some (decide (z = a))

/-! ### Sätze zu § 2 -/

/-- Befund (§ 2 Abs 3): Bei einer entschuldbaren Fehlleistung haftet der Dienstnehmer nie, wo das DHG gilt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem entschuldbar_keine_haftung (s : Sachverhalt) (hg : (geltung s.person s.organInVollziehung s.beiDienstleistung).gilt = true)
    (h : s.grad = .entschuldbareFehlleistung) : pruefe s = .keineHaftung := by
  simp [pruefe, hg, h, folge]

/-- Befund (§ 1 Abs 2): Wer als Organ in Vollziehung der Gesetze gehandelt hat, ist nie nach dem DHG zu beurteilen; das Ergebnis ist `ausserhalbDHG`, nicht „keine Haftung“. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem organ_nie_dhg (s : Sachverhalt) (h : s.organInVollziehung = true) :
    pruefe s = .ausserhalbDHG .organhaftung := by
  simp [pruefe, geltung, h, Geltung.gilt]

/-- Befund: Außerhalb des Anwendungsbereichs sagt das DHG über einen Betrag nichts (`none`), weder „zulässig“ noch „unzulässig“. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ausserhalb_sagt_nichts (g : Geltung) (z : Nat) : zulaessig (.ausserhalbDHG g) z = none := rfl

/-- Befund (§ 2 Abs 1): Die Untergrenze der Mäßigung steigt mit dem Grad des Verschuldens nie ab: wer schwerer verschuldet hat, kann nicht auf weniger als ein weniger
    schwer Verschuldeter hoffen (schwach monoton). -/
theorem untergrenze_monoton (g g' : Grad) (a : Nat) (h : g.rang ≤ g'.rang) : untergrenze g a ≤ untergrenze g' a := by
  cases g <;> cases g' <;> simp [Grad.rang, untergrenze] at h ⊢ <;> split <;> omega

/-- Befund (§ 2 Abs 1): Die Obergrenze ist nie größer als der Anspruch. -/
theorem obergrenze_le_anspruch (g : Grad) (a : Nat) : obergrenze g a ≤ a := by
  cases g <;> simp [obergrenze]

/-- Befund (§ 2 Abs 1): Der Anspruch nach Abzug der Mitverschuldensquote ist nie größer als der Schaden (`ABGB.Schadenersatz.mitverschulden_summe`). -/
theorem anspruch_le_schaden (schadenCent : Nat) (q : Anteil) : anspruch schadenCent q ≤ schadenCent :=
  (mitverschulden_summe schadenCent q).2

/-- Befund (§ 2 Abs 1, RS0054752): Was das Gericht zusprechen darf, übersteigt nie den Anspruch nach Abzug der Quote, und damit nie den Schaden. Gilt für jedes Ergebnis mit
    einer Zulässigkeitsaussage. -/
theorem zuerkannt_nie_ueber_anspruch (s : Sachverhalt) (z : Nat) (h : zulaessig (pruefe s) z = some true) :
    z ≤ anspruch s.schadenCent s.quote := by
  unfold pruefe at h
  by_cases hg : (geltung s.person s.organInVollziehung s.beiDienstleistung).gilt = true
  · simp only [hg, ite_true] at h
    cases hgr : s.grad <;> simp [hgr, zulaessig, folge] at h
    · omega
    · exact h
    · exact h.1
    · omega
  · simp [hg, zulaessig] at h

/-- Befund (§ 2 Abs 1 Halbsatz 2): Ein ganzer Erlass trotz Haftung ist nur beim minderen Grad zulässig: beim minderen Grad ist 0 zulässig, beim groben Grad und beim Vorsatz (Lesart) nie (wenn überhaupt ein Anspruch besteht);
    bei entschuldbarer Fehlleistung gibt es keine Haftung, die erlassen werden müsste (`entschuldbar_keine_haftung`). -/
theorem erlass_nur_bei_minderem_grad (a : Nat) (ha : 0 < a) :
    zulaessig (.erlassOderMaessigung a) 0 = some true ∧ zulaessig (.nurMaessigung a) 0 = some false ∧ zulaessig (.volleHaftung a) 0 = some false := by
  have h0 : a ≠ 0 := Nat.pos_iff_ne_zero.mp ha
  have h0' : ¬ 0 = a := fun h => h0 h.symm
  simp [zulaessig, h0, h0']

/-! ### Beispiele (Nicht-Leerheit: jeder Ausgang von `pruefe` wird erreicht) -/

/-- Beispiel: Schaden 10 000 Euro (1 000 000 Cent), Dienstgeber trägt ein Viertel (Quote 1 zu 4), minderer Grad: Anspruch 750 000 Cent; das Gericht darf 300 000 Cent zusprechen und
    auch nichts (Erlass), aber nicht 800 000 Cent (über dem Anspruch nach Abzug der Quote, obwohl unter dem Schaden). -/
theorem beispiel_quote_dann_maessigung :
    let s : Sachverhalt :=
      { person := .dienstnehmer, organInVollziehung := false, beiDienstleistung := true, grad := .mindererGrad, schadenCent := 1000000, quote := some (1, 4) }
    pruefe s = .erlassOderMaessigung 750000 ∧ zulaessig (pruefe s) 300000 = some true ∧ zulaessig (pruefe s) 0 = some true ∧
    zulaessig (pruefe s) 800000 = some false := by
  decide

/-- Beispiel: grober Grad, ohne Mitverschulden (Quote 0 zu 4): nur Mäßigung; der ganze Betrag und 1 Cent sind zulässig, 0 nicht. -/
theorem beispiel_grob_nur_maessigung :
    let s : Sachverhalt :=
      { person := .lehrling, organInVollziehung := false, beiDienstleistung := true, grad := .groberGrad, schadenCent := 500000, quote := some (0, 4) }
    pruefe s = .nurMaessigung 500000 ∧ zulaessig (pruefe s) 0 = some false ∧ zulaessig (pruefe s) 1 = some true ∧
    zulaessig (pruefe s) 500000 = some true ∧ zulaessig (pruefe s) 500001 = some false := by
  decide

/-- Beispiel: entschuldbare Fehlleistung (Heimarbeiter, sinngemäße Geltung): keine Haftung; Vorsatz (Lesart): voller Anspruch; Organ in Vollziehung: außerhalb des DHG;
    Selbständiger ohne Arbeitnehmerähnlichkeit: nicht erfasst; Schaden nicht bei der Dienstleistung: außerhalb des DHG. -/
theorem beispiele_ausgaenge :
    pruefe { person := .heimarbeiter, organInVollziehung := false, beiDienstleistung := true, grad := .entschuldbareFehlleistung, schadenCent := 10000, quote := none } = .keineHaftung ∧
    pruefe { person := .dienstnehmer, organInVollziehung := false, beiDienstleistung := true, grad := .vorsatz, schadenCent := 10000, quote := some (0, 1) } = .volleHaftung 10000 ∧
    pruefe { person := .dienstnehmer, organInVollziehung := true, beiDienstleistung := true, grad := .groberGrad, schadenCent := 10000, quote := none } = .ausserhalbDHG .organhaftung ∧
    pruefe { person := .sonstige, organInVollziehung := false, beiDienstleistung := true, grad := .mindererGrad, schadenCent := 10000, quote := none } = .ausserhalbDHG .nichtErfasst ∧
    pruefe { person := .dienstnehmer, organInVollziehung := false, beiDienstleistung := false, grad := .mindererGrad, schadenCent := 10000, quote := none } =
      .ausserhalbDHG .nichtBeiDienstleistung ∧
    geltung .arbeitnehmerAehnlich false true = .sinngemaess := by
  decide

/-! ## § 5: Abdingbarkeit -/

/-- Wodurch die Rechte des Dienstnehmers aus den §§ 2 bis 4 DHG beschränkt werden sollen. -/
inductive Abdingung where
  /-- Kollektivvertrag (§ 5). -/
  | kollektivvertrag
  /-- Betriebsvereinbarung (nicht genannt). -/
  | betriebsvereinbarung
  /-- Einzelvertrag, etwa im Dienstvertrag vor einem Schaden (nicht genannt). -/
  | einzelvertragVorSchaden
  /-- Vergleich oder konstitutives Anerkenntnis nach Schadenseintritt (RS0032716). -/
  | vergleichNachSchaden
  deriving DecidableEq, Repr

/-- Wirkung einer Vereinbarung auf die Rechte nach §§ 2 bis 4. -/
inductive Wirkung where
  /-- § 5 lässt die Aufhebung oder Beschränkung zu. -/
  | zulaessig
  /-- § 5 lässt sie nicht zu: die Rechte bleiben. -/
  | unwirksam
  /-- § 5 steht dem nach RS0032716 grundsätzlich nicht entgegen („grundsätzlich“; das Modell trifft keine Aussage). -/
  | vonParagraph5NichtErfasst
  deriving DecidableEq, Repr

/-- § 5 DHG: „nur durch Kollektivvertrag“. Für Vergleich und Anerkenntnis nach Schadenseintritt RS0032716. -/
def abdingungWirkung : Abdingung → Wirkung
  | .kollektivvertrag => .zulaessig
  | .betriebsvereinbarung => .unwirksam
  | .einzelvertragVorSchaden => .unwirksam
  | .vergleichNachSchaden => .vonParagraph5NichtErfasst

/-- Befund (§ 5): Nur der Kollektivvertrag beschränkt die Rechte aus §§ 2 bis 4 zulässig. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem nur_kollektivvertrag_beschraenkt (a : Abdingung) (h : abdingungWirkung a = .zulaessig) : a = .kollektivvertrag := by
  cases a <;> simp [abdingungWirkung] at h ⊢

end AustrianLawLean.DHG.Haftung
