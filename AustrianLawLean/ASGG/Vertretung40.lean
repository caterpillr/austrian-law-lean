import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.Grundlagen.Datum

/-!
# Wer darf Sie beim Arbeits- und Sozialgericht vertreten? (§ 40 ASGG)

In der ersten Instanz brauchen Sie keinen Anwalt: Sie können selbst auftreten oder sich vertreten lassen, etwa von der
Arbeiterkammer, der Gewerkschaft, einer Person aus dem Betriebsrat oder einer anderen geeigneten Person. In der Berufung geht es
nur mehr mit Anwalt oder mit den ‚qualifizierten‘ Vertretern; vor dem Obersten Gerichtshof nur mit Anwalt.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 40 (`NOR40214643`).

Zum Stand 28. Dezember 2026 gelesen: § 27 Abs 1 ZPO (`NOR40106053`, Anwaltspflicht vor höheren Gerichten), § 220 Abs 1 ZPO
(`ZPO.Strafen220`), § 112 ZPO.

Zitate:
* **§ 40 Abs 1 ASGG** (`NOR40214643`): „Zur Vertretung vor den Gerichten erster und zweiter Instanz qualifizierte Personen sind“.
* **§ 40 Abs 1 ASGG** (`NOR40214643`): „die nach ihrem Wirkungsbereich für die Partei in Betracht kommt oder in Betracht käme, wenn diese noch berufstätig wäre oder ihren Aufenthalt im Inland hätte“.
* **§ 40 Abs 2 ASGG** (`NOR40214643`): „Vor den Gerichten erster Instanz dürfen sich die Parteien außer durch qualifizierte Personen noch vertreten lassen“.
* **§ 40 Abs 2 ASGG** (`NOR40214643`): „durch jede andere geeignete Person; über die Eignung hat der Vorsitzende durch unanfechtbaren Beschluß zu entscheiden.“
* **§ 40 Abs 3 ASGG** (`NOR40214643`): „Die mit der Vertretung durch einen Rechtsanwalt verbundenen Rechtsfolgen treten auch ein, wenn eine Partei durch eine andere qualifizierte Person vertreten wird.“
* **§ 40 Abs 5 ASGG** (`NOR40214643`): „so ersetzt ihre Berufung auf die ihr schriftlich erteilte Bevollmächtigung deren urkundlichen Nachweis.“
* **§ 40 Abs 6 ASGG** (`NOR40214643`): „ohne berechtigten Anlaß auf ihre Bevollmächtigung berufen“.
* **§ 40 Abs 7 ASGG** (`NOR40214643`): „die von der Person bis dahin als Bevollmächtigter vorgenommenen Vertretungshandlungen (Abs. 6 Z 3) bleiben hievon jedoch unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §40"`, Justiz, 20 Treffer, Rechtssätze gelesen; VwGH und VfGH nicht abgefragt).

* **RS0108295** (`ECLI:AT:OGH0002:1997:RS0108295`): »§ 40 ASGG enthält Sonderbestimmungen über die Vertretung vor den Gerichten erster und zweiter Instanz. Für die Vertretung vor dem Obersten Gerichtshof gelten mangels solcher Sonderbestimmungen die allgemeinen Bestimmungen der Zivilprozessordnung. Für das Verfahren vor dem Obersten Gerichtshof herrscht absoluter Anwaltszwang.«
* **RS0085610** (`ECLI:AT:OGH0002:1989:RS0085610`, 10ObS189/89): Rechtsanwaltsanwärter gehören nicht zum qualifizierten Kreis; in erster Instanz kann sie der Vorsitzende als geeignete Person zulassen (Abs 2 Z 4).
* **RS0085617** (`ECLI:AT:OGH0002:1989:RS0085617`, 9ObA317/88): Fehlt Funktionären oder Arbeitnehmern die Befugnis nach Abs 1 Z 2, ändert das nichts an der Wirksamkeit ihrer Handlungen.
* **RS0125512** (`ECLI:AT:OGH0002:2009:RS0125512`, 8ObA54/09p): Handelt ein nicht befugter Vertreter unbeanstandet, ist der Mangel geheilt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1 Z 2 verlangt nicht, dass die Partei Mitglied der Interessenvertretung ist, sondern dass diese nach ihrem Wirkungsbereich für sie in Betracht kommt; ob sie Nichtmitglieder vertritt, bestimmt die Vereinigung.
* Ob in der Berufung Anwaltspflicht besteht, sagt § 40 nicht selbst: Er lässt dort nur qualifizierte Personen als Vertreter zu; dass die Partei einen Vertreter braucht, folgt über § 2 Abs 1 ASGG aus § 27 Abs 1 ZPO. Das Modell liest es so (Lesart).

## Befunde

* **Ohne Anwalt bis zum ersten Urteil, nicht darüber hinaus (`asgg_instanzen40`).**
* **Die Schwester darf in erster Instanz sprechen, wenn das Gericht sie für geeignet hält (`asgg_schwester`).**

## Annahmen

* Der Wirkungsbereich der Vereinigung und die Eignung nach Abs 2 Z 4 sind Wertungen; ‚zuständiger Betriebsrat‘ und ‚besondere Umstände‘ gibt der Aufrufer.
* ‚Vertretung erlaubt‘ heißt: die Person kommt nach § 40 in Betracht; ob sie bevollmächtigt ist, ist gesondert (Abs 5).

## Nicht modelliert

* Die Vertretung Minderjähriger (§ 52 ASGG, `ASGG.Parteien51`), die Kosten der Vertretung (§§ 58, 58a, 77 ASGG) und die Verfahrenshilfe.
* Ob eine Vereinigung kollektivvertragsfähig ist und ihre Befugnis erteilt hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 40 ASGG (Vertretung vor den Arbeits- und Sozialgerichten), OGH RS0108295, RS0085610 | `asgg_instanzen40`, `asgg_schwester`, `asgg_abs6`, `asgg_abs7`

namespace AustrianLawLean.ASGG.Vertretung40

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Instanz. -/
inductive Instanz where
  | erste | zweite | oberster
  deriving DecidableEq, Repr

/-- Wer die Partei vertreten will. -/
inductive Person where
  | rechtsanwalt
  /-- Funktionär oder Arbeitnehmer einer gesetzlichen Interessenvertretung oder freiwilligen kollektivvertragsfähigen
      Berufsvereinigung (etwa Arbeiterkammer, Gewerkschaft); `wirkungsbereich`: sie kommt nach ihrem Wirkungsbereich für die Partei
      in Betracht (auch wenn diese nicht mehr berufstätig ist oder im Ausland lebt), `befugt`: die Vereinigung hat die Befugnis erteilt. -/
  | interessenvertretung (wirkungsbereich : Wertung) (befugt : Bool)
  /-- Arbeitnehmer, Prokurist oder Organmitglied eines Versicherungsträgers oder des Dachverbands. -/
  | sozialversicherungstraeger
  /-- Arbeitnehmer, Prokurist oder Geschäftsführer der IEF-Service GmbH. -/
  | iefService
  /-- Bediensteter eines Entscheidungsträgers nach § 22 Abs 1 Z 3 bis 8 BPGG. -/
  | bpggBediensteter
  /-- Eigener Arbeitnehmer, Prokurist oder Organmitglied des Arbeitgebers. -/
  | eigenerDesArbeitgebers
  /-- Mitglied des in Betracht kommenden Betriebsrats. -/
  | betriebsratsmitglied
  /-- Mitglied eines parteifähigen Organs der Arbeitnehmerschaft (§ 53 Abs 1). -/
  | organmitglied
  /-- Funktionär oder Arbeitnehmer eines Verbands im Bundesbehindertenbeirat (§ 9 Abs 1 Z 7 BBG), mit Befugnis. -/
  | behindertenverband (befugt : Bool)
  /-- Jede andere Person; `geeignet`: der Vorsitzende hält sie für geeignet. -/
  | andere (geeignet : Wertung)
  deriving DecidableEq, Repr

/-- Die Partei, die vertreten wird. -/
inductive ParteiArt where
  | arbeitnehmer | arbeitgeber | sozialversicherungstraeger | organDerArbeitnehmerschaft | versicherter
  deriving DecidableEq, Repr

/-- Sache und Stellung: in einer Rechtsstreitigkeit nach § 65 Abs 1 Z 7 (IEF) und in Ansprüchen nach dem BPGG auf der Beklagtenseite. -/
structure Lage where
  partei : ParteiArt
  iefSacheUndBeklagt : Bool
  bpggSacheUndBeklagt : Bool

/-- § 40 Abs 1: Ist die Person eine qualifizierte Person für diese Lage?
    * @key 10000813/p40/abs1/satz1
    * @key 10000813/p40/abs1/z1
    * @key 10000813/p40/abs1/z2
    * @key 10000813/p40/abs1/z3
    * @key 10000813/p40/abs1/z4
    * @key 10000813/p40/abs1/z5 -/
def qualifiziert (l : Lage) : Person → Wertung
  | .rechtsanwalt => .ja
  | .interessenvertretung w befugt => w.und (Wertung.ofBool befugt)
  | .sozialversicherungstraeger => Wertung.ofBool (l.partei = .sozialversicherungstraeger)
  | .iefService => Wertung.ofBool l.iefSacheUndBeklagt
  | .bpggBediensteter => Wertung.ofBool l.bpggSacheUndBeklagt
  | _ => .nein

/-- § 40 Abs 2: Wer darf in erster Instanz sonst vertreten?
    * @key 10000813/p40/abs2/satz1
    * @key 10000813/p40/abs2/z1
    * @key 10000813/p40/abs2/z2
    * @key 10000813/p40/abs2/z3
    * @key 10000813/p40/abs2/z3a
    * @key 10000813/p40/abs2/z4 -/
def ersteInstanzSonst (l : Lage) : Person → Wertung
  | .eigenerDesArbeitgebers => Wertung.ofBool (l.partei = .arbeitgeber)
  | .betriebsratsmitglied => Wertung.ofBool (l.partei = .arbeitnehmer)
  | .organmitglied => Wertung.ofBool (l.partei = .organDerArbeitnehmerschaft)
  | .behindertenverband befugt => Wertung.ofBool befugt
  | .andere geeignet => geeignet
  | _ => .nein

/-- § 40: Darf diese Person die Partei in dieser Instanz vertreten? Vor dem Obersten Gerichtshof gilt die ZPO: nur Rechtsanwälte
    (RS0108295). Ein Rechtsanwaltsanwärter ist `andere` (RS0085610).
    * @key 10000813/p40/abs1/satz1 -/
def vertretungErlaubt (i : Instanz) (l : Lage) (p : Person) : Wertung :=
  match i with
  | .erste => (qualifiziert l p).oder (ersteInstanzSonst l p)
  | .zweite => qualifiziert l p
  | .oberster => Wertung.ofBool (p = .rechtsanwalt)

/-- Braucht die Partei eine Vertretung? Erste Instanz: nein (§ 39 Abs 3 ASGG). Berufung: ja, durch Anwalt oder qualifizierte Person
    (§ 27 Abs 1 ZPO über § 2 Abs 1 ASGG, Lesart). Oberster Gerichtshof: Anwalt (RS0108295). -/
def vertretungNoetig : Instanz → Ausgang
  | .erste => .ausgeschlossen
  | .zweite | .oberster => .besteht

/-- Die Folgen, die an die Vertretung durch einen Rechtsanwalt geknüpft sind. -/
inductive Folge where
  | kostenersatzAnspruch | sonstige
  deriving DecidableEq, Repr

/-- § 40 Abs 3: Treten die Folgen der Anwaltsvertretung auch bei anderen qualifizierten Personen ein? Ja, außer beim Kostenersatz
    und soweit anderes bestimmt ist. Bei nicht qualifizierten Personen regelt Abs 3 nichts.
    * @key 10000813/p40/abs3 -/
def anwaltsfolgeAuch (qualifiziertePerson : Bool) (f : Folge) (anderesBestimmt : Bool) : Ausgang :=
  if !qualifiziertePerson then .nichtGeregelt
  else if f = .kostenersatzAnspruch || anderesBestimmt then .nichtGeregelt
  else .besteht

/-- § 40 Abs 4: Dürfen die Vertreter Schriftsätze einander direkt zustellen (§ 112 ZPO sinngemäß)? Ja, wenn beide Parteien
    qualifiziert vertreten sind.
    * @key 10000813/p40/abs4 -/
def direktzustellung (klaegerQualifiziert beklagterQualifiziert : Bool) : Ausgang :=
  if klaegerQualifiziert && beklagterQualifiziert then .besteht else .nichtGeregelt

/-- § 40 Abs 5: Genügt die Berufung auf die schriftliche Vollmacht? Ja bei Personen nach Abs 1 Z 2 bis 4; hat das Gericht aus
    besonderen Umständen Zweifel, kann es den Nachweis verlangen (`offen`: der Vorsitzende entscheidet). Für die anderen Personen sagt
    Abs 5 nichts.
    * @key 10000813/p40/abs5 -/
def berufungAufVollmachtGenuegt (p : Person) (zweifelAusBesonderenUmstaenden : Bool) : Option Wertung :=
  match p with
  | .interessenvertretung .. | .sozialversicherungstraeger | .iefService =>
      some (if zweifelAusBesonderenUmstaenden then .offen else .ja)
  | _ => none

/-- § 40 Abs 6 Z 1: Höchstbetrag der Mutwillensstrafe in Cent: das Zweifache des Höchstbetrags nach § 220 Abs 1 ZPO.
    * @key 10000813/p40/abs6/z1 -/
def mutwillensstrafeHoechstbetragCent : Nat := 2 * AustrianLawLean.ZPO.Strafen220.mutwillensstrafeHoechstbetragCent

/-- Die Aussprüche nach Abs 6. -/
inductive Massnahme where
  | mutwillensstrafe (cent : Nat) | ausschlussImAnhaengigenVerfahren
  /-- Darüber hat das Gericht zu befinden; `monate = 0`: kein allgemeines Vertretungsverbot. -/
  | allgemeinesVertretungsverbot (monate : Nat)
  deriving DecidableEq, Repr

/-- § 40 Abs 6: Entspricht der Ausspruch dem Gesetz, wenn sich eine Person ‚ohne berechtigten Anlaß‘ auf ihre Bevollmächtigung
    berufen hat (`ohneAnlass`)? Strafe bis zum Höchstbetrag, Ausschluss im anhängigen Verfahren, Entscheidung über ein allgemeines
    Verbot von höchstens zwei Jahren. Ohne diese Voraussetzung sagt Abs 6 nichts (`nein`: auf Abs 6 nicht stützbar).
    * @key 10000813/p40/abs6/satz1
    * @key 10000813/p40/abs6/z2
    * @key 10000813/p40/abs6/z3 -/
def ausspruchNachAbs6 (ohneAnlass : Wertung) : Massnahme → Wertung
  | .mutwillensstrafe c => ohneAnlass.und (Wertung.ofBool (c ≤ mutwillensstrafeHoechstbetragCent))
  | .ausschlussImAnhaengigenVerfahren => ohneAnlass
  | .allgemeinesVertretungsverbot m => ohneAnlass.und (Wertung.ofBool (m ≤ 24))

/-- § 40 Abs 7: Ist ein rechtskräftiges generelles Verbot gegen eine Handlung am Tag `handlung` wirksam? Erst ab der Kundmachung
    (im Amtsblatt, nach Rechtskraft); frühere Handlungen bleiben unberührt. Das Ende des Verbots prüft die Funktion nicht.
    * @key 10000813/p40/abs7 -/
def verbotWirktAuf (kundmachung handlung : Datum) : Bool := !Datum.lt handlung kundmachung

/-! ## Sätze und Beispiele -/

/-- Ein Arbeitnehmer, weder IEF noch Pflegegeld. -/
def musterArbeitnehmer : Lage := ⟨.arbeitnehmer, false, false⟩

/-- **Satz (Instanzen):** Arbeiterkammer (mit Befugnis) in erster und zweiter Instanz, vor dem OGH nicht; Betriebsrat nur in erster;
    Anwalt überall; Vertretungspflicht erst ab der Berufung. -/
theorem asgg_instanzen40 :
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer (.interessenvertretung .ja true)) =
      [.ja, .ja, .nein] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer .betriebsratsmitglied) = [.ja, .nein, .nein] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer .rechtsanwalt) = [.ja, .ja, .ja] ∧
    [Instanz.erste, .zweite, .oberster].map vertretungNoetig = [.ausgeschlossen, .besteht, .besteht] ∧
    vertretungErlaubt .erste musterArbeitnehmer (.interessenvertretung .ja false) = .nein ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.interessenvertretung .offen true) = .offen := by decide

/-- **Satz (Schwester):** In erster Instanz nach Eignung, in der Berufung nicht. -/
theorem asgg_schwester :
    vertretungErlaubt .erste musterArbeitnehmer (.andere .ja) = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer (.andere .offen) = .offen ∧
    vertretungErlaubt .erste musterArbeitnehmer (.andere .nein) = .nein ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.andere .ja) = .nein := by decide

/-- **Satz (Seiten):** Träger-, IEF-, Pflegegeld-Bedienstete, Firmenleute, Organe und Verbände nur in ihrer Lage. -/
theorem asgg_lagen40 :
    vertretungErlaubt .zweite ⟨.sozialversicherungstraeger, false, false⟩ .sozialversicherungstraeger = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer .sozialversicherungstraeger = .nein ∧
    vertretungErlaubt .zweite ⟨.sozialversicherungstraeger, true, false⟩ .iefService = .ja ∧
    vertretungErlaubt .zweite ⟨.sozialversicherungstraeger, false, false⟩ .iefService = .nein ∧
    vertretungErlaubt .zweite ⟨.sozialversicherungstraeger, false, true⟩ .bpggBediensteter = .ja ∧
    vertretungErlaubt .erste ⟨.arbeitgeber, false, false⟩ .eigenerDesArbeitgebers = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .eigenerDesArbeitgebers = .nein ∧
    vertretungErlaubt .zweite ⟨.arbeitgeber, false, false⟩ .eigenerDesArbeitgebers = .nein ∧
    vertretungErlaubt .erste ⟨.organDerArbeitnehmerschaft, false, false⟩ .organmitglied = .ja ∧
    vertretungErlaubt .erste ⟨.versicherter, false, false⟩ (.behindertenverband true) = .ja ∧
    vertretungErlaubt .erste ⟨.versicherter, false, false⟩ (.behindertenverband false) = .nein := by decide

/-- **Satz (Abs 3 bis 5):** Anwaltsfolgen außer Kostenersatz; Direktzustellung nur beiderseits; Berufung auf die Vollmacht. -/
theorem asgg_abs3bis5 :
    anwaltsfolgeAuch true .sonstige false = .besteht ∧ anwaltsfolgeAuch true .kostenersatzAnspruch false = .nichtGeregelt ∧
    anwaltsfolgeAuch true .sonstige true = .nichtGeregelt ∧ anwaltsfolgeAuch false .sonstige false = .nichtGeregelt ∧
    direktzustellung true true = .besteht ∧ direktzustellung true false = .nichtGeregelt ∧
    berufungAufVollmachtGenuegt (.interessenvertretung .ja true) false = some .ja ∧
    berufungAufVollmachtGenuegt .iefService true = some .offen ∧ berufungAufVollmachtGenuegt .rechtsanwalt false = none ∧
    berufungAufVollmachtGenuegt .bpggBediensteter false = none := by decide

/-- **Satz (Abs 6):** Höchstens 8.000 Euro Strafe und zwei Jahre Verbot, nur bei Berufung auf die Vollmacht ohne berechtigten Anlass. -/
theorem asgg_abs6 :
    mutwillensstrafeHoechstbetragCent = 800000 ∧
    ausspruchNachAbs6 .ja (.mutwillensstrafe 800000) = .ja ∧ ausspruchNachAbs6 .ja (.mutwillensstrafe 800001) = .nein ∧
    ausspruchNachAbs6 .nein .ausschlussImAnhaengigenVerfahren = .nein ∧
    ausspruchNachAbs6 .offen .ausschlussImAnhaengigenVerfahren = .offen ∧
    ausspruchNachAbs6 .ja (.allgemeinesVertretungsverbot 24) = .ja ∧
    ausspruchNachAbs6 .ja (.allgemeinesVertretungsverbot 25) = .nein := by decide

/-- **Satz (Abs 7):** Das Verbot wirkt ab der Kundmachung. -/
theorem asgg_abs7 :
    verbotWirktAuf ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false ∧ verbotWirktAuf ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true := by decide

end AustrianLawLean.ASGG.Vertretung40
