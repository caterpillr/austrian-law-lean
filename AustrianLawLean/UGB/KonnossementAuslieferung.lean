import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.Ladeschein
import AustrianLawLean.UGB.WirkungenUebergabeLadescheins

/-!
# Seehandel: Wer die Güter bekommt, Konnossement als Order- und Traditionspapier (§§ 647 bis 654 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 647 (`NOR12022182`), § 648 (`NOR12022183`), § 649 (`NOR12022184`), § 650 (`NOR12022185`), § 651 (`NOR12022186`), § 652 (`NOR12022187`), § 653 (`NOR12022188`), § 654 (`NOR12022189`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘; Gegenstück zum Ladeschein der Landfracht (§§ 444 bis 450). §§ 647 bis 654 stehen laut RIS seit 1. 1. 1940 in Kraft (zuletzt geändert durch dRGBl. I S 2501/1939); eine frühere Fassung ist nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Wo der Text schweigt, ist das Ergebnis `offen`.

Zitate:
* **§ 647 UGB:**
  * § 647 Abs 1 Satz 1: „Auf Verlangen des Abladers ist das Konnossement, wenn nicht das Gegenteil vereinbart ist, an die Order des Empfängers oder lediglich an Order zu stellen.“
  * § 647 Abs 1 Satz 2: „Im letzteren Fall ist unter der Order die Order des Abladers zu verstehen.“
  * § 647 Abs 2: „Das Konnossement kann auch auf den Namen des Verfrachters oder des Schiffers als Empfängers lauten.“
* **§ 648 UGB:**
  * § 648 Abs 1: „Zur Empfangnahme der Güter legitimiert ist der, an den die Güter nach dem Konnossement abgeliefert werden sollen, oder auf den das Konnossement, wenn es an Order lautet, durch Indossament übertragen ist.“
  * § 648 Abs 2: „Sind mehrere Ausfertigungen des Konnossements ausgestellt, so sind die Güter an den legitimierten Inhaber auch nur einer Ausfertigung auszuliefern.“
* **§ 649 UGB:**
  * § 649 Abs 1: „Melden sich mehrere legitimierte Konnossementsinhaber, so ist der Schiffer verpflichtet, sie sämtlich zurückzuweisen, die Güter in einem öffentlichen Lagerhaus oder sonst in sicherer Weise zu hinterlegen und die Konnossementsinhaber, die sich gemeldet haben, unter Angabe der Gründe seines Verfahrens hiervon zu benachrichtigen.“
  * § 649 Abs 2: „Er ist befugt, über sein Verfahren und dessen Gründe eine öffentliche Urkunde errichten zu lassen und wegen der daraus entstehenden Kosten in gleicher Art wie wegen der Fracht sich an die Güter zu halten.“
* **§ 650 UGB:**
  * § 650: „Die Übergabe des Konnossements an den, der durch das Konnossement zur Empfangnahme legitimiert wird, hat, sobald die Güter von dem Schiffer oder einem anderen Vertreter des Verfrachters zur Beförderung übernommen sind, für den Erwerb von Rechten an den Gütern dieselben Wirkungen wie die Übergabe der Güter.“
* **§ 651 UGB:**
  * § 651: „Sind mehrere Ausfertigungen eines an Order lautenden Konnossements ausgestellt, so können von dem Inhaber der einen Ausfertigung die im § 650 bezeichneten Wirkungen der Übergabe des Konnossements nicht zum Nachteil dessen geltend gemacht werden, der auf Grund einer anderen Ausfertigung gemäß § 648 die Auslieferung der Güter von dem Schiffer erlangt hat, bevor der Anspruch auf Auslieferung von dem Inhaber der ersteren Ausfertigung erhoben worden ist.“
* **§ 652 UGB:**
  * § 652 Abs 1: „Hat der Schiffer die Güter noch nicht ausgeliefert, so geht unter mehreren sich meldenden Konnossementsinhabern, soweit die von ihnen auf Grund der Konnossementsübergabe an den Gütern geltend gemachten Rechte einander entgegenstehen, der vor, dessen Ausfertigung von dem gemeinschaftlichen Vormann, der mehrere Konnossementsausfertigungen an verschiedene Personen übertragen hat, zuerst der einen dieser Personen so übergeben worden ist, daß sie zur Empfangnahme der Güter legitimiert wurde.“
  * § 652 Abs 2: „Bei der nach einem anderen Ort übersandten Ausfertigung wird die Zeit der Übergabe durch den Zeitpunkt der Absendung bestimmt.“
* **§ 653 UGB:**
  * § 653: „Die Güter brauchen nur gegen Rückgabe einer Ausfertigung des Konnossements, auf der ihre Ablieferung bescheinigt ist, ausgeliefert zu werden.“
* **§ 654 UGB:**
  * § 654 Abs 1: „Ist ein an Order lautendes Konnossement ausgestellt, so darf der Schiffer den Anweisungen des Abladers wegen Rückgabe oder Auslieferung der Güter nur dann Folge leisten, wenn ihm die sämtlichen Ausfertigungen des Konnossements zurückgegeben werden.“
  * § 654 Abs 2: „Dasselbe gilt, wenn ein Konnossementsinhaber die Auslieferung der Güter verlangt, bevor das Schiff den Bestimmungshafen erreicht hat.“
  * § 654 Abs 3: „Handelt der Schiffer diesen Vorschriften entgegen, so bleibt der Verfrachter dem rechtmäßigen Inhaber des Konnossements verpflichtet.“
  * § 654 Abs 4 Satz 1: „Lautet das Konnossement nicht an Order, so sind die Güter, auch wenn keine Ausfertigung des Konnossements beigebracht wird, zurückzugeben oder auszuliefern, wenn der Ablader und der im Konnossement bezeichnete Empfänger damit einverstanden sind.“
  * § 654 Abs 4 Satz 2: „Werden jedoch nicht sämtliche Ausfertigungen des Konnossements zurückgegeben, so kann der Verfrachter verlangen, daß ihm wegen der deshalb zu besorgenden Nachteile zuvor Sicherheit geleistet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §N‘ und ‚HGB §N‘ für N = 647 bis 654 (je 0 Treffer) und das Suchwort ‚Konnossement‘ in Rechtssätzen und Entscheidungstexten.
* OGH 3 Ob 168/11v (18. 1. 2012, eigene Begründung): Das Konnossement ist ein Wertpapier des Seefrachtrechts, in Österreich in den §§ 642 ff. UGB geregelt; als Orderpapier ist es Traditionspapier (Wirkung nach § 650). Die Bank hatte mit der Übergabe der Dokumente den Besitz erlangt (unstrittig).
* OGH 3 Ob 519/92 (29. 4. 1992, RS0062426, Norm § 363 HGB): Das FIATA Combined Transport Bill of Lading ist mit den in § 363 HGB genannten Wertpapieren eng verwandt und in Analogie zu Konnossement und Ladeschein ein Orderpapier. § 648 wird dort nur in der wiedergegebenen Begründung der zweiten Instanz genannt.

VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 654 Abs 2 sagt ‚dasselbe gilt‘ für das Verlangen eines Inhabers vor dem Bestimmungshafen; das Modell liest mit Abs 1 ein an Order lautendes Konnossement mit.
* § 652 Abs 1 setzt voraus, dass die Rechte einander entgegenstehen und ein gemeinschaftlicher Vormann die Ausfertigungen an verschiedene Personen übertragen hat; werden sie am selben Tag übergeben oder abgesandt, nennt der Text keinen Vorrang.
* § 653 sagt, die Güter ‚brauchen‘ nur gegen Rückgabe einer quittierten Ausfertigung ausgeliefert zu werden; ob eine Auslieferung ohne sie erlaubt ist, sagt der Satz nicht.

## Befunde

* **Orderklausel (`order_647_gdw`):** Auf Verlangen des Abladers ist das Konnossement an die Order des Empfängers oder lediglich an Order zu stellen; lediglich an Order heißt an die Order des Abladers.
* **Wer empfängt (`auslieferung_648_649_beispiele`, `legitimation_648`):** Ein legitimierter Inhaber auch nur einer Ausfertigung bekommt die Güter; melden sich mehrere, werden alle zurückgewiesen und die Güter hinterlegt. Zur Empfangnahme ist der im Konnossement Bestimmte oder der durch Indossament Berechtigte legitimiert.
* **Übergabe (`uebergabe_650`):** Die Übergabe an den Legitimierten wirkt wie die Übergabe der Güter, sobald der Schiffer oder ein anderer Vertreter des Verfrachters die Güter übernommen hat.
* **Vorrang (`vorrang_652_beispiele`, `vorrang_651_gdw`):** Die bereits erlangte Auslieferung geht vor; sonst die frühere Übergabe oder Absendung durch den gemeinschaftlichen Vormann.
* **Anweisungen (`anweisung_654_beispiele`, `bestimmungshafen_648_654`):** Bei Order-Konnossement folgt der Schiffer dem Ablader oder einem Inhaber vor dem Bestimmungshafen nur gegen alle Ausfertigungen; am Bestimmungshafen genügt eine (§ 648 Abs 2); sonst bei Einverständnis von Ablader und benanntem Empfänger auch ohne sie, gegen Sicherheit.

**Annahmen:**
* Dass die Güter noch nicht ausgeliefert sind und wer sich meldet, gibt der Aufrufer an.

## Nicht modelliert

* Form des Indossaments, Verfahren der Hinterlegung und der öffentlichen Urkunde, Höhe der Kosten und der Sicherheit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 647 bis 654 UGB (Seehandel: Orderklausel, Legitimation, mehrere Inhaber und Hinterlegung, Traditionswirkung, Vorrang bei mehreren Ausfertigungen, Rückgabe, Anweisungen des Abladers) | `order_647_gdw`, `auslieferung_648_649_beispiele`, `legitimation_648`, `uebergabe_650`, `vorrang_651_gdw`, `vorrang_652_beispiele`, `anweisung_654_beispiele`, `bestimmungshafen_648_654`

namespace AustrianLawLean.UGB.KonnossementAuslieferung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## § 647: Order und Namen -/

/-- Wie ein Orderkonnossement gestellt ist. -/
inductive Orderform where
  | anOrderDesEmpfaengers
  | lediglichAnOrder
  deriving DecidableEq, Repr

/-- Wessen Order gemeint ist. -/
inductive Orderberechtigter where
  | empfaenger
  | ablader
  deriving DecidableEq, Repr

/-- § 647 Abs 1 Satz 1: Auf Verlangen des Abladers ist das Konnossement, wenn nicht das Gegenteil vereinbart ist, an die Order des Empfängers oder lediglich an Order zu stellen: geschuldet (`ja`), nicht geschuldet nach diesem Satz (`nein`), wenn das Verlangen fehlt oder das Gegenteil vereinbart ist.
    @key p647/abs1/satz1 -/
def orderklauselGeschuldet (abladerVerlangt gegenteilVereinbart : Wertung) : Wertung :=
  Wertung.und abladerVerlangt (Wertung.nicht gegenteilVereinbart)

/-- § 647 Abs 1 Satz 2: Lediglich an Order heißt an die Order des Abladers.
    @key p647/abs1/satz2 -/
def orderBedeutet (f : Orderform) : Orderberechtigter :=
  match f with
  | .anOrderDesEmpfaengers => .empfaenger
  | .lediglichAnOrder => .ablader

/-- Wer im Konnossement als Empfänger benannt werden soll. -/
inductive AlsEmpfaenger where
  | verfrachter
  | schiffer
  | andere
  deriving DecidableEq, Repr

/-- § 647 Abs 2: Das Konnossement kann auch auf den Namen des Verfrachters oder des Schiffers als Empfängers lauten; zu anderen sagt der Absatz nichts.
    @key p647/abs2 -/
def alsEmpfaengerMoeglich (p : AlsEmpfaenger) : Wertung :=
  match p with
  | .andere => .offen
  | _ => .ja

/-! ## §§ 648, 649 und 653: Auslieferung -/

/-- § 648 Abs 1: Zur Empfangnahme der Güter legitimiert ist, an wen nach dem Konnossement abzuliefern ist oder auf wen ein an Order lautendes Konnossement durch Indossament übertragen ist (`ja`); für andere `offen`. Dieselbe Entscheidung wie beim Ladeschein (§ 447 Abs 1).
    @key p648/abs1 -/
def legitimiertZumEmpfang648 (nachKonnossementAbzuliefern lautetAnOrder durchIndossamentUebertragen : Bool) : Wertung :=
  AustrianLawLean.UGB.Ladeschein.legitimiert nachKonnossementAbzuliefern lautetAnOrder durchIndossamentUebertragen

/-! ## § 650: Übergabe -/

/-- Wer die Güter zur Beförderung übernommen hat. -/
inductive Uebernahme650 where
  | durchSchiffer
  | durchAnderenVertreterDesVerfrachters
  /-- Durch jemand, der den Verfrachter nicht vertritt. -/
  | durchSonstige
  | nochNicht
  deriving DecidableEq, Repr

/-- § 650: Die Übergabe des Konnossements an den Legitimierten wirkt für den Erwerb von Rechten an den Gütern wie die Übergabe der Güter (`ja`), sobald Schiffer oder ein anderer Vertreter des Verfrachters sie zur Beförderung übernommen haben; sonst sagt § 650 nichts (`offen`). Dieselbe Entscheidung wie beim Ladeschein (§ 450).
    @key p650/t1 -/
def uebergabeWirktWieGueteruebergabe650 (empfaengerLegitimiert : Wertung) (uebernahme : Uebernahme650) : Wertung :=
  AustrianLawLean.UGB.WirkungenUebergabeLadescheins.scheinuebergabeGleichgestellt empfaengerLegitimiert
    (match uebernahme with
     | .durchSchiffer | .durchAnderenVertreterDesVerfrachters => true
     | .durchSonstige | .nochNicht => false)

/-- Was der Schiffer tut, wenn sich legitimierte Inhaber melden. -/
inductive Verhalten649 where
  | auslieferungAnDenInhaber
  | alleZurueckweisenHinterlegenBenachrichtigen
  | offen
  deriving DecidableEq, Repr

/-- § 648 Abs 2 und § 649 Abs 1: Meldet sich genau ein legitimierter Inhaber, auch nur einer von mehreren Ausfertigungen, ist an ihn auszuliefern; melden sich mehrere, sind sie alle zurückzuweisen, die Güter zu hinterlegen und die Gemeldeten unter Angabe der Gründe zu benachrichtigen. Ohne legitimierten Inhaber sagen die Absätze nichts.
    @key p648/abs2, p649/abs1 -/
def verhaltenBeiMeldung (legitimierteInhaber : Nat) : Verhalten649 :=
  match legitimierteInhaber with
  | 0 => .offen
  | 1 => .auslieferungAnDenInhaber
  | _ => .alleZurueckweisenHinterlegenBenachrichtigen

/-- § 649 Abs 2: Der Schiffer darf über sein Verfahren eine öffentliche Urkunde errichten lassen (erster Wert) und sich wegen der Kosten wie wegen der Fracht an die Güter halten (zweiter Wert), wenn sich mehrere legitimierte Inhaber gemeldet haben.
    @key p649/abs2 -/
def urkundeUndKostenhaftung649 (legitimierteInhaber : Nat) : Wertung × Wertung :=
  if 2 ≤ legitimierteInhaber then (.ja, .ja) else (.offen, .offen)

/-- § 653: Die Güter brauchen nur gegen Rückgabe einer Ausfertigung, auf der die Ablieferung bescheinigt ist, ausgeliefert zu werden: ohne eine solche Rückgabe besteht keine Pflicht (`ja` für die Weigerung).
    @key p653/t1 -/
def auslieferungVerweigerbar653 (bescheinigteAusfertigungZurueckgegeben : Wertung) : Wertung :=
  nurJa (Wertung.nicht bescheinigteAusfertigungZurueckgegeben)

/-! ## §§ 651 und 652: Vorrang -/

/-- § 651: Bei mehreren Ausfertigungen eines Orderkonnossements kann der Inhaber einer Ausfertigung die Wirkungen des § 650 nicht zum Nachteil dessen geltend machen, der auf Grund einer anderen Ausfertigung die Auslieferung erlangt hat, bevor er sie selbst verlangt hat (`ja` für die Sperre).
    @key p651/t1 -/
def sperreNachAuslieferung651 (orderKonnossement mehrereAusfertigungen andererHatAuslieferungErlangt bevorDerAnspruchErhobenWurde : Wertung) : Wertung :=
  nurJa (Wertung.und orderKonnossement (Wertung.und mehrereAusfertigungen (Wertung.und andererHatAuslieferungErlangt bevorDerAnspruchErhobenWurde)))

/-- Welcher Inhaber vorgeht. -/
inductive Vorrang652 where
  | ersterInhaber
  | zweiterInhaber
  | keinGegensatz
  | offen
  deriving DecidableEq, Repr

/-- § 652 Abs 2: Der für den Vorrang maßgebende Tag einer Ausfertigung: bei Übersendung nach einem anderen Ort der Tag der Absendung, sonst der Tag der Übergabe.
    @key p652/abs2 -/
def massgeblicherTag652 (nachAnderemOrtUebersandt : Bool) (tagDerUebergabe tagDerAbsendung : Option Datum) : Option Datum :=
  if nachAnderemOrtUebersandt then tagDerAbsendung else tagDerUebergabe

/-- § 652 Abs 1: Sind die Güter noch nicht ausgeliefert und stehen die Rechte mehrerer Inhaber aus Ausfertigungen eines gemeinschaftlichen Vormanns einander entgegen, geht der vor, dessen Ausfertigung zuerst so übergeben wurde, dass er zur Empfangnahme legitimiert wurde. Gleicher Tag oder unbekannter Tag: `offen`; stehen die Rechte nicht entgegen, besteht kein Gegensatz.
    @key p652/abs1 -/
def vorrangNach652 (nochNichtAusgeliefert gemeinschaftlicherVormann rechteStehenEntgegen : Wertung) (erster zweiter : Option Datum) : Vorrang652 :=
  match rechteStehenEntgegen with
  | .nein => .keinGegensatz
  | .offen => .offen
  | .ja =>
    if Wertung.und nochNichtAusgeliefert gemeinschaftlicherVormann ≠ .ja then .offen
    else
      match erster, zweiter with
      | some a, some b => if Datum.lt a b then .ersterInhaber else if Datum.lt b a then .zweiterInhaber else .offen
      | _, _ => .offen

/-! ## § 654: Anweisungen und Rückgabe -/

/-- Wer vom Schiffer die Rückgabe oder Auslieferung verlangt (§ 654 Abs 1 und 2). -/
inductive Anlass654 where
  /-- Eine Anweisung des Abladers (Abs 1). -/
  | anweisungDesAbladers
  /-- Das Verlangen eines Konnossementsinhabers (Abs 2): ob das Schiff den Bestimmungshafen noch nicht erreicht hat. -/
  | verlangenEinesInhabers (schiffHatBestimmungshafenNochNichtErreicht : Wertung)
  deriving DecidableEq, Repr

/-- § 654 Abs 1 und 2: Bei einem Orderkonnossement darf der Schiffer einer Anweisung des Abladers, und ebenso (Abs 2) dem Verlangen eines Inhabers vor dem Bestimmungshafen, nur folgen, wenn alle Ausfertigungen zurückgegeben werden: verboten (`ja`), wenn nicht alle zurückgegeben werden. Am Bestimmungshafen sagt § 654 nichts (`offen`); dort gilt § 648 Abs 2.
    @key p654/abs1, p654/abs2 -/
def befolgenVerboten654 (anlass : Anlass654) (orderKonnossement alleAusfertigungenZurueckgegeben : Wertung) : Wertung :=
  let erfasst : Wertung :=
    match anlass with
    | .anweisungDesAbladers => .ja
    | .verlangenEinesInhabers vorHafen => vorHafen
  nurJa (Wertung.und erfasst (Wertung.und orderKonnossement (Wertung.nicht alleAusfertigungenZurueckgegeben)))

/-- § 654 Abs 3: Handelt der Schiffer dem zuwider, bleibt der Verfrachter dem rechtmäßigen Inhaber verpflichtet.
    @key p654/abs3 -/
def verfrachterBleibtVerpflichtet654 (verstossDesSchiffers : Wertung) : Wertung := nurJa verstossDesSchiffers

/-- § 654 Abs 4: Lautet das Konnossement nicht an Order, sind die Güter auch ohne jede Ausfertigung zurückzugeben oder auszuliefern, wenn Ablader und benannter Empfänger einverstanden sind (erster Wert); werden nicht alle Ausfertigungen zurückgegeben, kann der Verfrachter vorher Sicherheit verlangen (zweiter Wert).
    @key p654/abs4/satz1, p654/abs4/satz2 -/
def herausgabeOhneAusfertigung654 (orderKonnossement abladerUndEmpfaengerEinverstanden alleAusfertigungenZurueckgegeben : Wertung) : Wertung × Wertung :=
  let pflicht := nurJa (Wertung.und (Wertung.nicht orderKonnossement) abladerUndEmpfaengerEinverstanden)
  (pflicht, nurJa (Wertung.und (if pflicht = .ja then .ja else .offen) (Wertung.nicht alleAusfertigungenZurueckgegeben)))

/-! ## Sätze -/

theorem order_647_gdw (v g : Wertung) :
    (orderklauselGeschuldet v g = .ja ↔ v = .ja ∧ g = .nein) ∧ (orderklauselGeschuldet v g = .nein ↔ v = .nein ∨ g = .ja) ∧
    orderBedeutet .lediglichAnOrder = .ablader ∧ orderBedeutet .anOrderDesEmpfaengers = .empfaenger ∧
    alsEmpfaengerMoeglich .verfrachter = .ja ∧ alsEmpfaengerMoeglich .schiffer = .ja ∧ alsEmpfaengerMoeglich .andere = .offen := by
  cases v <;> cases g <;> decide

theorem auslieferung_648_649_beispiele :
    verhaltenBeiMeldung 0 = .offen ∧ verhaltenBeiMeldung 1 = .auslieferungAnDenInhaber ∧
    verhaltenBeiMeldung 2 = .alleZurueckweisenHinterlegenBenachrichtigen ∧ verhaltenBeiMeldung 3 = .alleZurueckweisenHinterlegenBenachrichtigen ∧
    urkundeUndKostenhaftung649 1 = (.offen, .offen) ∧ urkundeUndKostenhaftung649 2 = (.ja, .ja) ∧
    auslieferungVerweigerbar653 .nein = .ja ∧ auslieferungVerweigerbar653 .ja = .offen ∧ auslieferungVerweigerbar653 .offen = .offen := by decide

/-- **Befund (§ 648 Abs 1):** Legitimiert ist, an wen nach dem Konnossement abzuliefern ist; bei Order auch der durch Indossament Berechtigte; Order oder Indossament allein genügen nicht.
    @key p648/abs1 -/
theorem legitimation_648 :
    legitimiertZumEmpfang648 true false false = .ja ∧ legitimiertZumEmpfang648 false true true = .ja ∧
    legitimiertZumEmpfang648 false true false = .offen ∧ legitimiertZumEmpfang648 false false true = .offen := by decide

/-- **Befund (§ 650):** Die Übergabe wirkt wie die Güterübergabe nur an den Legitimierten und nur, wenn der Schiffer oder ein anderer Vertreter des Verfrachters die Güter übernommen hat.
    @key p650/t1 -/
theorem uebergabe_650 :
    uebergabeWirktWieGueteruebergabe650 (legitimiertZumEmpfang648 true false false) .durchSchiffer = .ja ∧
    uebergabeWirktWieGueteruebergabe650 .ja .durchAnderenVertreterDesVerfrachters = .ja ∧
    uebergabeWirktWieGueteruebergabe650 .ja .durchSonstige = .offen ∧ uebergabeWirktWieGueteruebergabe650 .ja .nochNicht = .offen ∧
    uebergabeWirktWieGueteruebergabe650 (legitimiertZumEmpfang648 false true false) .durchSchiffer = .offen ∧
    uebergabeWirktWieGueteruebergabe650 .offen .durchSchiffer = .offen := by decide

theorem vorrang_651_gdw (o m a b : Wertung) :
    (sperreNachAuslieferung651 o m a b = .ja ↔ o = .ja ∧ m = .ja ∧ a = .ja ∧ b = .ja) ∧ sperreNachAuslieferung651 o m a b ≠ .nein := by
  cases o <;> cases m <;> cases a <;> cases b <;> decide

theorem vorrang_652_beispiele :
    vorrangNach652 .ja .ja .ja (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .ersterInhaber ∧
    vorrangNach652 .ja .ja .ja (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 1⟩) = .zweiterInhaber ∧
    vorrangNach652 .ja .ja .ja (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 1⟩) = .offen ∧
    vorrangNach652 .ja .ja .ja (some ⟨2026, 3, 1⟩) none = .offen ∧
    vorrangNach652 .ja .ja .nein (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .keinGegensatz ∧
    vorrangNach652 .ja .ja .offen (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .offen ∧
    vorrangNach652 .nein .ja .ja (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .offen ∧
    vorrangNach652 .ja .offen .ja (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .offen ∧
    massgeblicherTag652 true (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 1⟩ ∧
    massgeblicherTag652 false (some ⟨2026, 3, 5⟩) (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 5⟩ := by decide +kernel

theorem anweisung_654_beispiele :
    befolgenVerboten654 .anweisungDesAbladers .ja .nein = .ja ∧ befolgenVerboten654 .anweisungDesAbladers .ja .ja = .offen ∧
    befolgenVerboten654 .anweisungDesAbladers .nein .nein = .offen ∧
    befolgenVerboten654 (.verlangenEinesInhabers .ja) .ja .nein = .ja ∧ befolgenVerboten654 (.verlangenEinesInhabers .nein) .ja .nein = .offen ∧
    befolgenVerboten654 (.verlangenEinesInhabers .offen) .ja .nein = .offen ∧
    verfrachterBleibtVerpflichtet654 .ja = .ja ∧ verfrachterBleibtVerpflichtet654 .nein = .offen ∧
    herausgabeOhneAusfertigung654 .nein .ja .nein = (.ja, .ja) ∧ herausgabeOhneAusfertigung654 .nein .ja .ja = (.ja, .offen) ∧
    herausgabeOhneAusfertigung654 .nein .nein .nein = (.offen, .offen) ∧ herausgabeOhneAusfertigung654 .ja .ja .nein = (.offen, .offen) ∧
    herausgabeOhneAusfertigung654 .offen .ja .nein = (.offen, .offen) := by decide

/-- **Befund (§§ 648 Abs 2, 654 Abs 2):** Hat das Schiff den Bestimmungshafen erreicht, sperrt § 654 den Inhaber mit nur einer Ausfertigung nicht, und § 648 Abs 2 verlangt die Auslieferung an den einzigen Legitimierten. -/
theorem bestimmungshafen_648_654 (o a : Wertung) :
    befolgenVerboten654 (.verlangenEinesInhabers .nein) o a ≠ .ja ∧ verhaltenBeiMeldung 1 = .auslieferungAnDenInhaber := by
  cases o <;> cases a <;> decide

end AustrianLawLean.UGB.KonnossementAuslieferung
