import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Bescheid

/-!
# Beschwerde an das Verwaltungsgericht (§§ 7, 8, 13, 33 VwGVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. VwGVG § 7 (`NOR40235305`), § 8 (`NOR40147921`),
§ 13 (`NOR40235307`), § 33 (`NOR40235311`).

Zitate:
* **§ 7 Abs 2 VwGVG:** „Eine Beschwerde ist nicht mehr zulässig, wenn die Partei nach der Zustellung oder
  Verkündung des Bescheides ausdrücklich auf die Beschwerde verzichtet hat.“
* **§ 7 Abs 4 VwGVG:** „Die Frist zur Erhebung einer Beschwerde gegen den Bescheid einer Behörde gemäß
  Art. 130 Abs. 1 Z 1 B-VG oder wegen Rechtswidrigkeit des Verhaltens einer Behörde in Vollziehung der
  Gesetze gemäß Art. 130 Abs. 2 Z 1 B-VG beträgt vier Wochen. Die Frist zur Erhebung einer Beschwerde
  gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt gemäß Art. 130
  Abs. 1 Z 2 B-VG beträgt sechs Wochen. Sie beginnt 1. in den Fällen des Art. 132 Abs. 1 Z 1 B-VG dann,
  wenn der Bescheid dem Beschwerdeführer zugestellt wurde, mit dem Tag der Zustellung, wenn der Bescheid
  dem Beschwerdeführer nur mündlich verkündet wurde, mit dem Tag der Verkündung, […]“
* **§ 8 Abs 1 VwGVG:** „Beschwerde wegen Verletzung der Entscheidungspflicht gemäß Art. 130 Abs. 1 Z 3
  B-VG (Säumnisbeschwerde) kann erst erhoben werden, wenn die Behörde die Sache nicht innerhalb von
  sechs Monaten, wenn gesetzlich eine kürzere oder längere Entscheidungsfrist vorgesehen ist, innerhalb
  dieser entschieden hat. Die Frist beginnt mit dem Zeitpunkt, in dem der Antrag auf Sachentscheidung bei
  der Stelle eingelangt ist, bei der er einzubringen war. Die Beschwerde ist abzuweisen, wenn die
  Verzögerung nicht auf ein überwiegendes Verschulden der Behörde zurückzuführen ist.“
* **§ 8 Abs 2 VwGVG:** „In die Frist werden nicht eingerechnet: 1. die Zeit, während deren das Verfahren
  bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist; 2. die Zeit eines Verfahrens vor
  dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen
  Union.“
* **§ 13 Abs 1 VwGVG:** „Eine rechtzeitig eingebrachte und zulässige Beschwerde gemäß Art. 130 Abs. 1
  Z 1 B-VG hat aufschiebende Wirkung.“
* **§ 13 Abs 2 VwGVG:** „Die Behörde kann die aufschiebende Wirkung mit Bescheid ausschließen, wenn nach
  Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien der vorzeitige Vollzug
  des angefochtenen Bescheides oder die Ausübung der durch den angefochtenen Bescheid eingeräumten
  Berechtigung wegen Gefahr im Verzug dringend geboten ist. […]“
* **§ 13 Abs 4 VwGVG:** „Die Beschwerde gegen einen Bescheid gemäß Abs. 2 hat keine aufschiebende
  Wirkung. […]“
* **§ 33 Abs 1 Satz 1 und Abs 3 Satz 1 VwGVG:** „Wenn eine Partei glaubhaft macht, dass sie durch ein
  unvorhergesehenes oder unabwendbares Ereignis – so dadurch, dass sie von einer Zustellung ohne ihr
  Verschulden keine Kenntnis erlangt hat – eine Frist oder eine mündliche Verhandlung versäumt und
  dadurch einen Rechtsnachteil erleidet, so ist dieser Partei auf Antrag die Wiedereinsetzung in den
  vorigen Stand zu bewilligen. […] (3) In den Fällen des Abs. 1 ist der Antrag auf Wiedereinsetzung binnen
  zwei Wochen nach dem Wegfall des Hindernisses zu stellen […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "VwGVG §7" --gericht Vwgh` (256 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2023/17/0003:** „Der Verzicht auf die Beschwerde (wobei auch die Rücknahme als
  solcher zu erachten ist) muss eindeutig bzw. zweifelsfrei erklärt werden. […]“
  (ECLI:AT:VWGH:2026:RA2023170003.L02). Das Modell nimmt den Verzicht als Eingabe an, die der
  Aufrufer nach dieser Strenge beurteilt.
* **VwGH Ra 2025/02/0242:** „Ein Antrag auf Wiedereinsetzung in den vorigen Stand gegen die
  Versäumung der Beschwerdefrist ist unzulässig, wenn keine ordnungsgemäße Zustellung erfolgt ist, weil
  diesfalls keine Fristversäumnis vorliegt“ (ECLI:AT:VWGH:2026:RA2025020242.L01). Das Modell lässt die
  Frist ohne Zustellung gar nicht laufen (`beginn = none`).
* **VwGH Ra 2025/10/0162:** Die Frage der Verspätung ist unabhängig von einem bloß anhängigen
  Wiedereinsetzungsantrag sogleich nach der Aktenlage zu entscheiden
  (ECLI:AT:VWGH:2025:RA2025100162.L01).
* **VwGH Ra 2026/02/0092 (Stammrechtssatz):** Für die Frage, ob sich ein Rechtsmittel nur gegen die
  Strafhöhe oder auch gegen die Bestrafung richtet, ist der Inhalt des Rechtsmittels in seiner
  Gesamtheit maßgebend (ECLI:AT:VWGH:2026:RA2026020092.L02). Das Modell der beschränkten Beschwerde
  bleibt außerhalb.
* **VwGH Fr 2025/20/0024:** Auf die Berechnung von Fristen im Anwendungsbereich des VwGVG sind
  wegen § 17 VwGVG §§ 32 und 33 AVG anzuwenden (dort zur Entscheidungsfrist des Verwaltungsgerichts).
  Die Anwendung auf die Säumnisfrist der Behörde nach § 8 Abs 1 und die Beschwerdefrist ist
  **Analogie** zu diesem Satz.

## Befunde

* **Vier Wochen, sechs bei Zwangsgewalt (`fristen_wochen`).** Die Beschwerde gegen den Bescheid und gegen
  das Verhalten der Behörde (Art 130 Abs 2 Z 1 B-VG) hat vier Wochen, die gegen die Ausübung unmittelbarer
  Befehls- und Zwangsgewalt sechs.
* **Binnen 28 Tagen immer rechtzeitig (`binnen_28_tagen_rechtzeitig`):** Wer binnen 28 Tagen nach der
  Zustellung einbringt, ist rechtzeitig, wie auch immer Wochenenden und Feiertage fallen; die
  Verschiebung nach § 33 Abs 2 AVG kann das Fristende nur nach hinten rücken. Ein Beispiel mit dem
  Jahreswechsel steht in `beschwerde_beispiele`.
* **Ohne Zustellung keine Verspätung, aber auch keine zulässige Beschwerde
  (`ohne_zustellung_laeuft_die_frist_nicht`):** Der Ausgang ist `nichtZugestellt`, nicht `zulaessig`; die
  aufschiebende Wirkung ist dann `some false`.
* **Säumnis erst nach sechs Monaten (`saeumnis_nicht_vor_fristende`):** Die Säumnisbeschwerde ist nicht
  erhebbar, solange der rechnerische Ablauf der sechs Monate nicht vorbei ist. Selbst wenn sie erhebbar
  ist, wird sie abgewiesen, wenn die Verzögerung nicht überwiegend auf Verschulden der Behörde beruht
  (`saeumnis_beispiele`). Das ist die Antwort auf die Frage, was zu tun ist, wenn die Behörde nicht
  entscheidet: abwarten, bis die Frist abgelaufen ist, dann Säumnisbeschwerde.
* **Aufschiebende Wirkung (`aufschiebende_wirkung_beispiele`):** Eine rechtzeitige und zulässige
  Beschwerde gegen einen Bescheid hat aufschiebende Wirkung, außer die Behörde hat sie mit Bescheid
  ausgeschlossen; für die anderen Beschwerdearten sagt § 13 Abs 1 nichts (`none`).

**Annahmen:** Zeiten sind Tageszahlen (siehe `AVG/Fristen.lean`); der Beginn der Frist (Zustellung,
Verkündung, Kenntnis) wird vom Aufrufer geliefert (siehe `ZustG/Zustellung.lean`).

## Nicht modelliert

* Beschwerdeinhalt, Mängelbehebung, Beschwerdevorentscheidung (§ 14), Vorlage (§ 12, § 15), Entscheidung
  des Verwaltungsgerichts (§ 28), Beschwerderecht Dritter und der Amtsbeschwerde (Art 132 Abs 1 Z 2 und
  Abs 4 B-VG), Zuerkennung der aufschiebenden Wirkung durch das Verwaltungsgericht (§ 22), Nachholfrist
  nach Säumnisbeschwerde (§ 16), Verzicht und Zurückziehung im Einzelnen, die gesetzliche Verkürzung der
  Frist in anderen Gesetzen. Fristenbeginn nach Art 132 Abs 2 B-VG (Kenntnis bei Zwangsgewalt) ist nur
  über den Eingabewert abgebildet.
* Beschränkt auf Strafen oder Kosten gerichtete Beschwerden (RS Ra 2026/02/0092), Zuständigkeit des
  Landesverwaltungsgerichts, Revision, Beschwerde an den Verfassungsgerichtshof.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VwGVG.Beschwerde

open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen

/-- Gegenstand der Beschwerde nach Art 130 B-VG. -/
inductive Art where
  /-- Beschwerde gegen den Bescheid einer Behörde (Art 130 Abs 1 Z 1 B-VG). -/
  | bescheid
  /-- Wegen Rechtswidrigkeit des Verhaltens einer Behörde in Vollziehung der Gesetze (Art 130 Abs 2
      Z 1 B-VG). -/
  | verhalten
  /-- Gegen die Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt (Art 130 Abs 1
      Z 2 B-VG). -/
  | zwangsgewalt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 1 und 2 VwGVG: Frist zur Erhebung der Beschwerde in Wochen. -/
def beschwerdefristWochen : Art → Nat
  | .bescheid => 4
  | .verhalten => 4
  | .zwangsgewalt => 6

/-- Befund: Vier Wochen, außer bei unmittelbarer Befehls- und Zwangsgewalt (sechs). -/
theorem fristen_wochen :
    beschwerdefristWochen .bescheid = 4 ∧ beschwerdefristWochen .verhalten = 4 ∧
    beschwerdefristWochen .zwangsgewalt = 6 := by
  decide

/-- Der Ausgang der Prüfung der Rechtzeitigkeit und Zulässigkeit. -/
inductive Zulaessigkeit where
  /-- Rechtzeitig, kein Verzicht. -/
  | zulaessig
  /-- Nach Ablauf der Frist eingebracht (Wiedereinsetzung bleibt offen). -/
  | verspaetet
  /-- Die Partei hat nach Zustellung oder Verkündung ausdrücklich verzichtet (§ 7 Abs 2). -/
  | verzichtet
  /-- Der Bescheid wurde dem Beschwerdeführer weder zugestellt noch verkündet: es fehlt ein tauglicher
      Anfechtungsgegenstand, die Frist läuft nicht. Die Beschwerde ist damit nicht als
      zulässig zu behandeln (Anwendung: ohne Zustellung oder Verkündung ist der Bescheid nicht erlassen,
      eine Rechtsprechungsstelle dazu wurde nicht geprüft); eine Wiedereinsetzung
      scheidet mangels Fristversäumnis aus (VwGH Ra 2025/02/0242). -/
  | nichtZugestellt
  deriving DecidableEq, Repr

/-- Ende der Beschwerdefrist: § 7 Abs 4 VwGVG, § 32 Abs 2 und § 33 Abs 2 AVG (über § 17 VwGVG). -/
def beschwerdefristEnde (k : Kalender) (art : Art) (beginn : Tag) : Tag :=
  fristEndeWochen k beginn (beschwerdefristWochen art)

/-- § 7 Abs 2 und 4 VwGVG: Zulässigkeit der Beschwerde nach Frist und Verzicht. `beginn` ist der Tag
    der Zustellung (bzw. der Verkündung, des Wegfalls der Behinderung, der Kenntnis); `none` heißt: die
    Frist läuft noch nicht (der Bescheid wurde dem Beschwerdeführer nicht zugestellt oder verkündet);
    dann ist die Beschwerde nicht zulässig (`nichtZugestellt`). `eingebracht`
    ist der Tag der Einbringung (Postlauf: Übergabe an den Zustelldienst, siehe `AVG/Fristen.lean`). -/
def zulaessigkeit (k : Kalender) (art : Art) (verzicht : Bool) (beginn : Option Tag)
    (eingebracht : Tag) : Zulaessigkeit :=
  if verzicht then .verzichtet
  else match beginn with
    | none => .nichtZugestellt
    | some b => if eingebracht ≤ beschwerdefristEnde k art b then .zulaessig else .verspaetet

/-- Befund: Wer binnen 28 Tagen nach der Zustellung einbringt, ist bei einer vierwöchigen Frist stets
    rechtzeitig (der Verzicht ist ausgeschlossen vorausgesetzt). -/
theorem binnen_28_tagen_rechtzeitig (k : Kalender) (b e : Nat) (art : Art)
    (hart : art = .bescheid ∨ art = .verhalten) (h : e ≤ b + 28) :
    zulaessigkeit k art false (some b) e = .zulaessig := by
  have hw : beschwerdefristWochen art = 4 := by rcases hart with h | h <;> simp [h, beschwerdefristWochen]
  have hv := verschiebe_nie_frueher k maxVerschiebung (b + 7 * 4)
  simp only [zulaessigkeit, beschwerdefristEnde, fristEndeWochen, hw]
  have : e ≤ verschiebe k maxVerschiebung (b + 7 * 4) := by omega
  simp [this]

/-- Befund: Ohne Zustellung läuft die Frist nicht; die Beschwerde ist nie verspätet, aber auch nicht
    zulässig (`nichtZugestellt`). -/
theorem ohne_zustellung_laeuft_die_frist_nicht (k : Kalender) (art : Art) (e : Tag) :
    zulaessigkeit k art false none e = .nichtZugestellt := by
  simp [zulaessigkeit]

/-- Befund (§ 7 Abs 2): Der Verzicht schließt die Beschwerde stets aus. -/
theorem verzicht_schliesst_aus (k : Kalender) (art : Art) (beginn : Option Tag) (e : Tag) :
    zulaessigkeit k art true beginn e = .verzichtet := by
  simp [zulaessigkeit]

/-- Beispiele (alle drei Ausgänge). Der Bescheid wird am Freitag 4. Dezember 2026 zugestellt: Ende
    der vier Wochen ist Freitag 1. Jänner 2027 (Neujahr), also Montag 4. Jänner 2027. Die Beschwerde am
    4. Jänner ist rechtzeitig, am 5. Jänner verspätet. Bei Zwangsgewalt (sechs Wochen) ist das Ende am
    Freitag 15. Jänner 2027. -/
theorem beschwerde_beispiele :
    let z := tagNr 2026 12 4
    beschwerdefristEnde kalender2026 .bescheid z = tagNr 2027 1 4 ∧
    zulaessigkeit kalender2026 .bescheid false (some z) (tagNr 2027 1 4) = .zulaessig ∧
    zulaessigkeit kalender2026 .bescheid false (some z) (tagNr 2027 1 5) = .verspaetet ∧
    zulaessigkeit kalender2026 .bescheid true (some z) (tagNr 2027 1 4) = .verzichtet ∧
    zulaessigkeit kalender2026 .bescheid false none z = .nichtZugestellt ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some z) (tagNr 2027 1 15) = .zulaessig ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some z) (tagNr 2027 1 16) = .verspaetet := by
  decide

/-! ## Säumnisbeschwerde (§ 8 VwGVG) -/

/-- § 8 Abs 1 Satz 1 und 2, Abs 2 VwGVG: Letzter Tag der Entscheidungsfrist der Behörde. Die Frist
    beginnt, wenn der Antrag bei der Stelle eingelangt ist, und dauert `monate` (sechs, wenn gesetzlich
    nichts anderes vorgesehen ist); die Zeiten nach Abs 2 (`nichtEingerechnet` Tage) zählen nicht mit.
    Die Verschiebung nach § 33 Abs 2 AVG ist Analogie zu VwGH Fr 2025/20/0024. -/
def entscheidungsfristEnde (k : Kalender) (eingelangt : Datum) (monate nichtEingerechnet : Nat) : Tag :=
  verschiebe k maxVerschiebung ((plusMonate eingelangt monate).toTag + nichtEingerechnet)

/-- § 8 Abs 1 Satz 1 VwGVG: Die Säumnisbeschwerde kann erst erhoben werden, wenn die Behörde nicht
    innerhalb der Frist entschieden hat, also frühestens am Tag nach dem Fristende. -/
def saeumnisErhebbar (k : Kalender) (eingelangt : Datum) (monate nichtEingerechnet : Nat)
    (entschieden : Bool) (heute : Tag) : Bool :=
  !entschieden && decide (entscheidungsfristEnde k eingelangt monate nichtEingerechnet < heute)

/-- Der Ausgang einer Säumnisbeschwerde, soweit § 8 ihn bindet. -/
inductive SaeumnisAusgang where
  /-- Noch nicht erhebbar (Frist läuft oder Behörde hat entschieden). -/
  | nichtErhebbar
  /-- Abzuweisen: die Verzögerung beruht nicht überwiegend auf Verschulden der Behörde (Satz 3). -/
  | abzuweisen
  /-- Nicht abzuweisen: überwiegendes Verschulden der Behörde (das Weitere regelt § 28 VwGVG). -/
  | nichtAbzuweisen
  deriving DecidableEq, Repr

/-- § 8 Abs 1 VwGVG: Ausgang der Säumnisbeschwerde. Ob die Verzögerung überwiegend auf Verschulden
    der Behörde beruht, ist eine Wertung und Parameter. -/
def saeumnisAusgang (erhebbar ueberwiegendesVerschulden : Bool) : SaeumnisAusgang :=
  if !erhebbar then .nichtErhebbar
  else if ueberwiegendesVerschulden then .nichtAbzuweisen else .abzuweisen

/-- Befund: Vor dem rechnerischen Ablauf der Frist ist die Säumnisbeschwerde nicht erhebbar. -/
theorem saeumnis_nicht_vor_fristende (k : Kalender) (e : Datum) (m n : Nat) (ent : Bool) (heute : Nat)
    (h : heute ≤ (plusMonate e m).toTag + n) : saeumnisErhebbar k e m n ent heute = false := by
  have hv := verschiebe_nie_frueher k maxVerschiebung ((plusMonate e m).toTag + n)
  simp only [saeumnisErhebbar, entscheidungsfristEnde]
  have : ¬ (verschiebe k maxVerschiebung ((plusMonate e m).toTag + n) < heute) :=
    Nat.not_lt.mpr (Nat.le_trans h hv)
  simp [this]

/-- Beispiele (alle Ausgänge). Antrag eingelangt am 4. Dezember 2026, Entscheidungsfrist sechs
    Monate: Ende am Freitag 4. Juni 2027, also frühestens am 5. Juni (Samstag, im Beispiel der
    Montag 7. Juni) erhebbar; dann wird abgewiesen, wenn kein überwiegendes Verschulden der Behörde
    vorliegt. Sind 30 Tage nach § 8 Abs 2 nicht eingerechnet (etwa ein Vorfrageverfahren), ist die
    Beschwerde am 7. Juni noch nicht erhebbar. Hat die Behörde entschieden, geht es nicht. -/
theorem saeumnis_beispiele :
    let a : Datum := ⟨2026, 12, 4⟩
    saeumnisErhebbar kalender2026 a 6 0 false (tagNr 2027 6 4) = false ∧
    saeumnisErhebbar kalender2026 a 6 0 false (tagNr 2027 6 7) = true ∧
    saeumnisErhebbar kalender2026 a 6 30 false (tagNr 2027 6 7) = false ∧
    saeumnisErhebbar kalender2026 a 6 0 true (tagNr 2027 6 7) = false ∧
    saeumnisAusgang false true = .nichtErhebbar ∧
    saeumnisAusgang true false = .abzuweisen ∧
    saeumnisAusgang true true = .nichtAbzuweisen := by
  decide

/-! ## Aufschiebende Wirkung (§ 13 VwGVG) -/

/-- § 13 Abs 1 und 2 VwGVG (Abs 4 ist nicht modelliert): Hat die Beschwerde aufschiebende Wirkung? Nur für die Beschwerde gegen
    einen Bescheid (Art 130 Abs 1 Z 1 B-VG) regelt Abs 1 das: rechtzeitig und zulässig, und die Behörde
    hat die aufschiebende Wirkung nicht mit Bescheid ausgeschlossen (Abs 2). Für andere Beschwerden
    sagt § 13 Abs 1 nichts, das Modell antwortet `none` (nicht „nein“). -/
def aufschiebendeWirkung (art : Art) (z : Zulaessigkeit) (ausgeschlossen : Bool) : Option Bool :=
  match art with
  | .bescheid => some (decide (z = .zulaessig) && !ausgeschlossen)
  | _ => none

/-- Befund: Die rechtzeitige, zulässige Beschwerde gegen einen Bescheid hat aufschiebende Wirkung, außer
    die Behörde hat sie ausgeschlossen; verspätet nie. -/
theorem aufschiebende_wirkung_beispiele :
    aufschiebendeWirkung .bescheid .zulaessig false = some true ∧
    aufschiebendeWirkung .bescheid .zulaessig true = some false ∧
    aufschiebendeWirkung .bescheid .verspaetet false = some false ∧
    aufschiebendeWirkung .bescheid .nichtZugestellt false = some false ∧
    aufschiebendeWirkung .zwangsgewalt .zulaessig false = none := by
  decide

/-! ## Wiedereinsetzung in die Beschwerdefrist (§ 33 VwGVG) -/

/-- § 33 Abs 1 und 3 VwGVG: Die Wiedereinsetzung gegen die Versäumung der Beschwerdefrist hat im Modell
    dieselben Voraussetzungen wie § 71 Abs 1 Z 1, Abs 2, 3 AVG (zwei Wochen ab Wegfall des Hindernisses,
    Handlung nachholen). Für den Grund „Belehrungsmangel“ (§ 71 Abs 1 Z 2 AVG) kennt § 33 Abs 1 VwGVG
    keinen ausdrücklichen Tatbestand; das Modell sagt dann `none` (offen). -/
def wiedereinsetzung (k : Kalender) (a : Bescheid.Antrag) : Option Bescheid.Ausgang :=
  match a.grund with
  | .belehrungsmangel _ => none
  | .ereignis .. => some (Bescheid.entscheide k a)

/-- Beispiele: Der Bescheid wurde hinterlegt, ohne dass die Verständigung den Empfänger erreichte; das
    Hindernis (die Unkenntnis von der Zustellung) fiel am 4. Dezember 2026 weg; der Antrag am 18. Dezember samt nachgeholter Beschwerde wird
    bewilligt; ein Antrag auf den Belehrungsmangel allein bleibt offen. -/
example :
    wiedereinsetzung kalender2026
      { grund := .ereignis true true .keines, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja } = some .zuBewilligen ∧
    wiedereinsetzung kalender2026
      { grund := .belehrungsmangel .fehlt, wegfall := tagNr 2026 12 4,
        antragTag := tagNr 2026 12 18 } = none := by
  decide

end AustrianLawLean.VwGVG.Beschwerde
