import AustrianLawLean.ZPO.Strafen220
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Wer darf Sie beim Arbeits- und Sozialgericht vertreten? (§ 40 ASGG)

In der ersten Instanz brauchen Sie keinen Anwalt: Sie können selbst auftreten oder sich vertreten lassen, etwa von der
Arbeiterkammer, der Gewerkschaft, einer Person aus dem Betriebsrat oder einer anderen Person, die das Gericht für geeignet hält. In
der Berufung geht es nur mehr mit Anwalt oder mit den ‚qualifizierten‘ Vertretern; vor dem Obersten Gerichtshof nur mit Anwalt.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 40 (`NOR40214643`).

§ 40 wurde zum 1. Jänner 2020 geändert (in der Fassung vom 31. Dezember 2019 stand ‚Hauptverband‘ statt ‚Dachverband‘). Frühere Zeiten beantwortet das
Modell mit `offen`.

Zum Stand 28. Dezember 2026 gelesen: § 59 Abs 1 Z 5 ASGG (`NOR40137610`, `ASGG.KostenVerfahren58`), § 27 Abs 1 ZPO (`NOR40106053`, Anwaltspflicht vor höheren Gerichten), § 220 Abs 1 ZPO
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
* **§ 59 Abs 1 Z 5 ASGG** (`NOR40137610`): „mit der Maßgabe, daß sich die Parteien im Verfahren vor der zweiten Instanz außer eines Rechtsanwaltes auch einer anderen qualifizierten Person bedienen können“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §40"`, Justiz, 20 Treffer, Rechtssätze gelesen; RS0125512 und RW0000624 auch einzeln im Wortlaut; VwGH und VfGH nicht abgefragt).

* **RS0108295** (`ECLI:AT:OGH0002:1997:RS0108295`): »§ 40 ASGG enthält Sonderbestimmungen über die Vertretung vor den Gerichten erster und zweiter Instanz. Für die Vertretung vor dem Obersten Gerichtshof gelten mangels solcher Sonderbestimmungen die allgemeinen Bestimmungen der Zivilprozessordnung. Für das Verfahren vor dem Obersten Gerichtshof herrscht absoluter Anwaltszwang.«
* **RS0085610** (`ECLI:AT:OGH0002:1989:RS0085610`, 10ObS189/89): Rechtsanwaltsanwärter gehören nicht zum qualifizierten Kreis; in erster Instanz kann sie der Vorsitzende als geeignete Person zulassen (Abs 2 Z 4).
* **RS0085617** (`ECLI:AT:OGH0002:1989:RS0085617`, 9ObA317/88): Fehlt Funktionären oder Arbeitnehmern die Befugnis nach Abs 1 Z 2, ändert das nichts an der Wirksamkeit ihrer Handlungen.
* **RS0125512** (`ECLI:AT:OGH0002:2009:RS0125512`, 8ObA54/09p): »Jedenfalls dann, wenn - wie hier - der nicht durch einen ausdrücklichen Beschluss nach § 40 Abs 2 Z 4 ASGG zugelassene Parteienvertreter ungerügt verhandelt und in weiterer Folge auch ein qualifizierter Vertreter diesen allfälligen Mangel nicht gerügt hat, ist davon auszugehen, dass dieser Mangel saniert ist.« Die Heilung ist nicht gerechnet.
* **RW0000624** (`ECLI:AT:OLG0009:2004:RW0000624`, OLG Wien 9Rs173/03g): »Auf qualifizierte Vertreter nach § 40 Abs. 1 Z 2 ASGG sind gemäß § 2 ASGG die Bestimmungen des § 28 Abs. 1 ZPO analog anzuwenden.« Wer selbst nach Z 2 qualifiziert ist, braucht danach in der Berufung keine Vertretung (`vertretungNoetig`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1 Z 2 verlangt nicht, dass die Partei Mitglied der Interessenvertretung ist, sondern dass diese nach ihrem Wirkungsbereich für sie in Betracht kommt; ob sie Nichtmitglieder vertritt, bestimmt die Vereinigung.
* Ob in der Berufung Vertretungspflicht besteht, sagt § 40 nicht selbst: Er lässt dort nur qualifizierte Personen als Vertreter zu. Dass die Partei dort eine Vertretung braucht, stützt vor allem § 59 Abs 1 Z 5 ASGG (Belehrung über den Vertretungszwang in Rechtsmittelverfahren), dazu § 27 Abs 1 ZPO über § 2 Abs 1 ASGG (Lesart).

## Befunde

* **Befund:** Ohne Anwalt geht es bis zum ersten Urteil; in der Berufung braucht es Anwalt oder qualifizierte Person (`asgg_instanzen40`).
* **Befund:** Jede Person, die das Gericht für geeignet hält, darf in erster Instanz für Sie sprechen, in der Berufung nicht (`asgg_schwester`).

## Annahmen

* Der Wirkungsbereich der Vereinigung und die Eignung nach Abs 2 Z 4 sind Wertungen (ohne Beschluss `offen`); ‚zuständiger Betriebsrat‘ und ‚besondere Umstände‘ gibt der Aufrufer.
* Eine Partei kann mehrere Rollen zugleich haben (etwa versichert und Arbeitnehmer); die versicherte Person selbst ist für § 40 keine eigene Rolle.
* Das allgemeine Vertretungsverbot läuft ab der Kundmachung; sein letzter Tag ist der gleiche Tag nach der Zahl der Monate, ohne Verschiebung an freien Tagen (Lesart: bloßer Zeitablauf). § 40 sagt nicht, wann die Dauer beginnt.
* ‚Vertretung erlaubt‘ heißt: die Person kommt nach § 40 in Betracht; ob sie bevollmächtigt ist, ist gesondert (Abs 5).

## Nicht modelliert

* Die Vertretung Minderjähriger (§ 52 ASGG, `ASGG.Parteien51`), die Kosten der Vertretung (§§ 58, 58a, 77 ASGG) und die Verfahrenshilfe.
* Ob eine Vereinigung kollektivvertragsfähig ist und ihre Befugnis erteilt hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 40 ASGG (Vertretung vor den Arbeits- und Sozialgerichten), OGH RS0108295, RS0085610, OLG Wien RW0000624 | `asgg_instanzen40`, `asgg_schwester`, `asgg_stichtag40`, `asgg_abs6`, `asgg_abs7`

namespace AustrianLawLean.ASGG.Vertretung40

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 40 wird ab diesem Tag gerechnet (letzte Änderung des Wortlauts, zum 1. Jänner 2020); frühere Fassungen sind `offen`. -/
def fassung40Ab : Datum := ⟨2020, 1, 1⟩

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
  /-- Mitglied des zuständigen Betriebsrats. -/
  | betriebsratsmitglied
  /-- Mitglied eines parteifähigen Organs der Arbeitnehmerschaft (§ 53 Abs 1). -/
  | organmitglied
  /-- Funktionär oder Arbeitnehmer eines Verbands im Bundesbehindertenbeirat (§ 9 Abs 1 Z 7 BBG); `parteiMitglied`: die Partei
      gehört diesem Verband an, `befugt`: der Verband hat die Befugnis erteilt. -/
  | behindertenverband (parteiMitglied befugt : Bool)
  /-- Jede andere Person (etwa Verwandte, Freunde, Arbeitskollegen, Rechtsanwaltsanwärter). -/
  | andere
  deriving DecidableEq, Repr

/-- Sache und Stellung der Partei, mit dem Tag des Vertretungshandelns. Mehrere Rollen können zugleich gelten.
    `iefSacheUndBeklagt` und `bpggSacheUndBeklagt`: Rechtsstreitigkeit nach § 65 Abs 1 Z 7 (IEF) bzw. über Ansprüche nach dem BPGG,
    in der die Partei beklagt ist. -/
structure Lage where
  arbeitnehmer : Bool
  arbeitgeber : Bool
  sozialversicherungstraeger : Bool
  organDerArbeitnehmerschaft : Bool
  iefSacheUndBeklagt : Bool
  bpggSacheUndBeklagt : Bool
  tag : Datum

/-- § 40 Abs 1: Ist die Person eine qualifizierte Person für diese Lage? Vor 2020 `offen`.
    * @key 10000813/p40/abs1/satz1
    * @key 10000813/p40/abs1/z1
    * @key 10000813/p40/abs1/z2
    * @key 10000813/p40/abs1/z3
    * @key 10000813/p40/abs1/z4
    * @key 10000813/p40/abs1/z5 -/
def qualifiziert (l : Lage) (p : Person) : Wertung :=
  seit fassung40Ab l.tag <|
    match p with
    | .rechtsanwalt => .ja
    | .interessenvertretung w befugt => w.und (Wertung.ofBool befugt)
    | .sozialversicherungstraeger => Wertung.ofBool l.sozialversicherungstraeger
    | .iefService => Wertung.ofBool l.iefSacheUndBeklagt
    | .bpggBediensteter => Wertung.ofBool l.bpggSacheUndBeklagt
    | _ => .nein

/-- § 40 Abs 2 Z 1 bis 3a: Wer darf in erster Instanz ohne Beschluss über die Eignung vertreten? Vor 2020 `offen`.
    * @key 10000813/p40/abs2/satz1
    * @key 10000813/p40/abs2/z1
    * @key 10000813/p40/abs2/z2
    * @key 10000813/p40/abs2/z3
    * @key 10000813/p40/abs2/z3a -/
def ersteInstanzSonst (l : Lage) (p : Person) : Wertung :=
  seit fassung40Ab l.tag <|
    match p with
    | .eigenerDesArbeitgebers => Wertung.ofBool l.arbeitgeber
    | .betriebsratsmitglied => Wertung.ofBool l.arbeitnehmer
    | .organmitglied => Wertung.ofBool l.organDerArbeitnehmerschaft
    | .behindertenverband mitglied befugt => Wertung.ofBool (mitglied && befugt)
    | _ => .nein

/-- § 40: Darf diese Person die Partei in dieser Instanz vertreten? In erster Instanz genügt nach Abs 2 Z 4 auch jede Person, die der
    Vorsitzende für geeignet hält (`geeignet`, ohne Beschluss `offen`; `nein`, wenn er sie nicht für geeignet hält). Vor dem Obersten
    Gerichtshof gilt die ZPO: nur Rechtsanwälte (RS0108295). Ein Rechtsanwaltsanwärter ist `andere` (RS0085610).
    * @key 10000813/p40/abs2/z4 -/
def vertretungErlaubt (i : Instanz) (l : Lage) (p : Person) (geeignet : Wertung := .offen) : Wertung :=
  match i with
  | .erste => (qualifiziert l p).oder ((ersteInstanzSonst l p).oder (seit fassung40Ab l.tag geeignet))
  | .zweite => qualifiziert l p
  | .oberster => Wertung.ofBool (p = .rechtsanwalt)

/-- Braucht die Partei eine Vertretung? Erste Instanz: nein (§ 39 Abs 3 ASGG). Berufung: ja, durch Anwalt oder qualifizierte Person
    (§ 59 Abs 1 Z 5 ASGG, § 27 Abs 1 ZPO über § 2 Abs 1 ASGG, Lesart); wer selbst nach Abs 1 Z 2 qualifiziert ist
    (`selbstQualifiziertNachZ2`), braucht sie nach OLG Wien RW0000624 nicht. Oberster Gerichtshof: Anwalt (RS0108295). -/
def vertretungNoetig (i : Instanz) (selbstQualifiziertNachZ2 : Wertung) : Ausgang :=
  match i with
  | .erste => .ausgeschlossen
  | .zweite =>
      match selbstQualifiziertNachZ2 with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen
  | .oberster => .besteht

/-- Die Folgen, die an die Vertretung durch einen Rechtsanwalt geknüpft sind. -/
inductive Folge where
  | kostenersatzAnspruch | sonstige
  deriving DecidableEq, Repr

/-- § 40 Abs 3: Treten die Folgen der Anwaltsvertretung auch bei anderen qualifizierten Personen ein? Ja; für den Kostenersatzanspruch
    nicht; soweit anderes bestimmt ist, regelt es Abs 3 nicht. Bei nicht qualifizierten Personen regelt Abs 3 nichts. Vor 2020 `offen`.
    * @key 10000813/p40/abs3 -/
def anwaltsfolgeAuch (tag : Datum) (qualifiziertePerson : Bool) (f : Folge) (anderesBestimmt : Bool) : Ausgang :=
  if Datum.lt tag fassung40Ab then .offen
  else if !qualifiziertePerson then .nichtGeregelt
  else if f = .kostenersatzAnspruch then .ausgeschlossen
  else if anderesBestimmt then .nichtGeregelt
  else .besteht

/-- § 40 Abs 4: Dürfen die Vertreter Schriftsätze einander direkt zustellen (§ 112 ZPO sinngemäß)? Ja, wenn beide Parteien
    qualifiziert vertreten sind. Vor 2020 `offen`.
    * @key 10000813/p40/abs4 -/
def direktzustellung (tag : Datum) (klaegerQualifiziert beklagterQualifiziert : Bool) : Ausgang :=
  if Datum.lt tag fassung40Ab then .offen
  else if klaegerQualifiziert && beklagterQualifiziert then .besteht else .nichtGeregelt

/-- § 40 Abs 5: Genügt die Berufung auf die schriftliche Vollmacht? Ja bei Personen nach Abs 1 Z 2 bis 4, die in dieser Lage
    qualifiziert sind; hat das Gericht aus besonderen Umständen Zweifel, kann es den Nachweis verlangen (`offen`: der Vorsitzende
    entscheidet). Ist offen, ob die Person qualifiziert ist, ist es offen; für die anderen Personen sagt Abs 5 nichts (`none`).
    * @key 10000813/p40/abs5 -/
def berufungAufVollmachtGenuegt (l : Lage) (p : Person) (zweifelAusBesonderenUmstaenden : Bool) : Option Wertung :=
  match p with
  | .interessenvertretung .. | .sozialversicherungstraeger | .iefService =>
      match qualifiziert l p with
      | .ja => some (if zweifelAusBesonderenUmstaenden then .offen else .ja)
      | .offen => some .offen
      | .nein => none
  | _ => none

/-- § 40 Abs 6 Z 1: Höchstbetrag der Mutwillensstrafe in Cent: das Zweifache des Höchstbetrags nach § 220 Abs 1 ZPO. -/
def mutwillensstrafeHoechstbetragCent : Nat := 2 * AustrianLawLean.ZPO.Strafen220.mutwillensstrafeHoechstbetragCent

/-- Die Aussprüche nach Abs 6. -/
inductive Massnahme where
  | mutwillensstrafe (cent : Nat) | ausschlussImAnhaengigenVerfahren
  /-- Darüber hat das Gericht zu befinden; `monate = 0`: kein allgemeines Vertretungsverbot. -/
  | allgemeinesVertretungsverbot (monate : Nat)
  deriving DecidableEq, Repr

/-- § 40 Abs 6: Entspricht der Ausspruch dem Gesetz, wenn sich eine Person ‚ohne berechtigten Anlaß‘ auf ihre Bevollmächtigung
    berufen hat (`ohneAnlass`)? Strafe bis zum Höchstbetrag, Ausschluss im anhängigen Verfahren, Entscheidung über ein allgemeines
    Verbot von höchstens zwei Jahren. Ohne diese Voraussetzung sagt Abs 6 nichts (`nein`: auf Abs 6 nicht stützbar). `tag` ist der
    Tag der Berufung auf die Vollmacht; vor 2020 `offen`.
    * @key 10000813/p40/abs6/satz1
    * @key 10000813/p40/abs6/z1
    * @key 10000813/p40/abs6/z2
    * @key 10000813/p40/abs6/z3 -/
def ausspruchNachAbs6 (tag : Datum) (ohneAnlass : Wertung) (m : Massnahme) : Wertung :=
  seit fassung40Ab tag <|
    match m with
    | .mutwillensstrafe c => ohneAnlass.und (Wertung.ofBool (c ≤ mutwillensstrafeHoechstbetragCent))
    | .ausschlussImAnhaengigenVerfahren => ohneAnlass
    | .allgemeinesVertretungsverbot mo => ohneAnlass.und (Wertung.ofBool (mo ≤ 24))

/-- § 40 Abs 7: Ist ein rechtskräftiges allgemeines Vertretungsverbot für `monate` Monate (Abs 6 Z 3) gegen eine Handlung am Tag
    `handlung` wirksam? Nicht vor der Kundmachung, nicht bei `monate = 0`; ab der Kundmachung bis zum letzten Tag der Dauer (der Tag
    zählt noch, ohne Verschiebung an freien Tagen, Lesart), danach nicht mehr. Mehr als 24 Monate erlaubt Abs 6 Z 3 nicht: `offen`.
    Bei Kundmachung vor 2020 `offen`.
    * @key 10000813/p40/abs7 -/
def verbotWirktAuf (kundmachung : Datum) (monate : Nat) (handlung : Datum) : Wertung :=
  seit fassung40Ab kundmachung <|
    if Datum.lt handlung kundmachung || monate = 0 then .nein
    else if 24 < monate then .offen
    else Wertung.ofBool (Datum.le handlung (Datum.plusMonate kundmachung monate))

/-! ## Sätze und Beispiele -/

/-- Ein Arbeitnehmer, weder IEF noch Pflegegeld, im Jahr 2027. -/
def musterArbeitnehmer : Lage := ⟨true, false, false, false, false, false, ⟨2027, 1, 15⟩⟩

/-- Eine Lage mit einem Versicherungsträger als Partei. -/
def musterTraeger : Lage := ⟨false, false, true, false, false, false, ⟨2027, 1, 15⟩⟩

/-- **Satz (Instanzen):** Arbeiterkammer (mit Befugnis) in erster und zweiter Instanz, vor dem OGH nicht; Betriebsrat nur in erster;
    Anwalt überall; Vertretungspflicht erst ab der Berufung. -/
theorem asgg_instanzen40 :
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer (.interessenvertretung .ja true)) =
      [.ja, .ja, .nein] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer .betriebsratsmitglied) = [.ja, .nein, .nein] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungErlaubt · musterArbeitnehmer .rechtsanwalt) = [.ja, .ja, .ja] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungNoetig · .nein) = [.ausgeschlossen, .besteht, .besteht] ∧
    [Instanz.erste, .zweite, .oberster].map (vertretungNoetig · .ja) = [.ausgeschlossen, .ausgeschlossen, .besteht] ∧
    vertretungNoetig .zweite .offen = .offen ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.interessenvertretung .offen true) = .offen ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.interessenvertretung .ja false) = .nein := by decide

/-- **Befund (Eignung, `asgg_schwester`):** Jede Person, etwa die Schwester, ein Kollege oder ein Funktionär ohne Befugnis, darf in
    erster Instanz vertreten, wenn das Gericht sie für geeignet hält; ohne Beschluss ist es offen, in der Berufung hilft die Eignung
    nicht. -/
theorem asgg_schwester :
    vertretungErlaubt .erste musterArbeitnehmer .andere .ja = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .andere = .offen ∧
    vertretungErlaubt .erste musterArbeitnehmer .andere .nein = .nein ∧
    vertretungErlaubt .zweite musterArbeitnehmer .andere .ja = .nein ∧
    vertretungErlaubt .erste musterArbeitnehmer (.interessenvertretung .ja false) .ja = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .eigenerDesArbeitgebers .ja = .ja ∧
    vertretungErlaubt .erste { musterArbeitnehmer with arbeitnehmer := false, arbeitgeber := true } .betriebsratsmitglied .ja = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .betriebsratsmitglied .nein = .ja := by decide

/-- **Satz (Seiten):** Träger-, IEF-, Pflegegeld-Bedienstete, Firmenleute, Organe und Verbände ohne Beschluss nur in ihrer Lage; ein
    versicherter Arbeitnehmer behält die Rolle als Arbeitnehmer. -/
theorem asgg_lagen40 :
    vertretungErlaubt .zweite musterTraeger .sozialversicherungstraeger = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer .sozialversicherungstraeger = .nein ∧
    vertretungErlaubt .zweite { musterTraeger with iefSacheUndBeklagt := true } .iefService = .ja ∧
    vertretungErlaubt .zweite musterTraeger .iefService = .nein ∧
    vertretungErlaubt .zweite { musterTraeger with bpggSacheUndBeklagt := true } .bpggBediensteter = .ja ∧
    vertretungErlaubt .zweite musterTraeger .bpggBediensteter = .nein ∧
    vertretungErlaubt .erste { musterTraeger with arbeitgeber := true } .eigenerDesArbeitgebers .nein = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .eigenerDesArbeitgebers .nein = .nein ∧
    vertretungErlaubt .zweite { musterArbeitnehmer with arbeitgeber := true } .eigenerDesArbeitgebers = .nein ∧
    vertretungErlaubt .erste { musterTraeger with organDerArbeitnehmerschaft := true } .organmitglied .nein = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .organmitglied .nein = .nein ∧
    vertretungErlaubt .erste musterArbeitnehmer (.behindertenverband true true) .nein = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer (.behindertenverband false true) .nein = .nein ∧
    vertretungErlaubt .erste musterArbeitnehmer (.behindertenverband true false) .nein = .nein ∧
    vertretungErlaubt .erste musterArbeitnehmer (.behindertenverband false true) = .offen := by decide

/-- **Satz (Stichtag 2020):** Vor dem 1. Jänner 2020 ist jede Antwort zu § 40 offen. -/
theorem asgg_stichtag40 :
    let alt : Lage := { musterArbeitnehmer with tag := ⟨2019, 12, 31⟩ }
    let neu : Lage := { musterArbeitnehmer with tag := ⟨2020, 1, 1⟩ }
    vertretungErlaubt .erste alt .rechtsanwalt = .offen ∧ vertretungErlaubt .zweite alt .rechtsanwalt = .offen ∧
    vertretungErlaubt .erste alt .andere .nein = .offen ∧ vertretungErlaubt .erste neu .andere .nein = .nein ∧
    vertretungErlaubt .zweite neu .rechtsanwalt = .ja ∧
    anwaltsfolgeAuch ⟨2019, 12, 31⟩ true .sonstige false = .offen ∧ anwaltsfolgeAuch ⟨2020, 1, 1⟩ true .sonstige false = .besteht ∧
    direktzustellung ⟨2019, 12, 31⟩ true true = .offen ∧ direktzustellung ⟨2020, 1, 1⟩ true true = .besteht ∧
    ausspruchNachAbs6 ⟨2019, 12, 31⟩ .ja .ausschlussImAnhaengigenVerfahren = .offen ∧
    verbotWirktAuf ⟨2019, 12, 31⟩ 6 ⟨2020, 1, 1⟩ = .offen ∧ verbotWirktAuf ⟨2020, 1, 1⟩ 6 ⟨2020, 1, 1⟩ = .ja ∧
    berufungAufVollmachtGenuegt alt (.interessenvertretung .ja true) false = some .offen := by decide

/-- **Satz (Abs 3 bis 5):** Anwaltsfolgen außer Kostenersatz; Direktzustellung nur beiderseits; die Vollmacht ersetzt den Nachweis
    nur bei einer Person, die in dieser Lage qualifiziert ist. -/
theorem asgg_abs3bis5 :
    anwaltsfolgeAuch ⟨2027, 1, 1⟩ true .sonstige false = .besteht ∧
    anwaltsfolgeAuch ⟨2027, 1, 1⟩ true .kostenersatzAnspruch false = .ausgeschlossen ∧
    anwaltsfolgeAuch ⟨2027, 1, 1⟩ true .sonstige true = .nichtGeregelt ∧
    anwaltsfolgeAuch ⟨2027, 1, 1⟩ false .sonstige false = .nichtGeregelt ∧
    anwaltsfolgeAuch ⟨2027, 1, 1⟩ false .kostenersatzAnspruch false = .nichtGeregelt ∧
    direktzustellung ⟨2027, 1, 1⟩ true true = .besteht ∧ direktzustellung ⟨2027, 1, 1⟩ true false = .nichtGeregelt ∧
    direktzustellung ⟨2027, 1, 1⟩ false true = .nichtGeregelt ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer (.interessenvertretung .ja true) false = some .ja ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer (.interessenvertretung .ja true) true = some .offen ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer (.interessenvertretung .offen true) false = some .offen ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer (.interessenvertretung .nein false) false = none ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer .sozialversicherungstraeger false = none ∧
    berufungAufVollmachtGenuegt musterTraeger .sozialversicherungstraeger false = some .ja ∧
    berufungAufVollmachtGenuegt musterTraeger .iefService false = none ∧
    berufungAufVollmachtGenuegt { musterTraeger with iefSacheUndBeklagt := true } .iefService false = some .ja ∧
    berufungAufVollmachtGenuegt musterArbeitnehmer .rechtsanwalt false = none ∧
    berufungAufVollmachtGenuegt { musterArbeitnehmer with bpggSacheUndBeklagt := true } .bpggBediensteter false = none := by decide

/-- **Satz (Abs 6):** Höchstens 8.000 Euro Strafe und zwei Jahre Verbot, nur bei Berufung auf die Vollmacht ohne berechtigten Anlass. -/
theorem asgg_abs6 :
    mutwillensstrafeHoechstbetragCent = 800000 ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .ja (.mutwillensstrafe 800000) = .ja ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .ja (.mutwillensstrafe 800001) = .nein ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .nein .ausschlussImAnhaengigenVerfahren = .nein ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .offen .ausschlussImAnhaengigenVerfahren = .offen ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .ja (.allgemeinesVertretungsverbot 24) = .ja ∧
    ausspruchNachAbs6 ⟨2027, 1, 1⟩ .ja (.allgemeinesVertretungsverbot 25) = .nein := by decide

/-- **Befund (Ende des Verbots, `asgg_abs7`):** Ein Vertretungsverbot für 12 Monate ab 1. März 2027 wirkt bis einschließlich 1. März
    2028, am Tag danach und vor der Kundmachung nicht. -/
theorem asgg_abs7 :
    verbotWirktAuf ⟨2027, 3, 1⟩ 12 ⟨2027, 2, 28⟩ = .nein ∧ verbotWirktAuf ⟨2027, 3, 1⟩ 12 ⟨2027, 3, 1⟩ = .ja ∧
    verbotWirktAuf ⟨2027, 3, 1⟩ 12 ⟨2028, 3, 1⟩ = .ja ∧ verbotWirktAuf ⟨2027, 3, 1⟩ 12 ⟨2028, 3, 2⟩ = .nein ∧
    verbotWirktAuf ⟨2027, 3, 1⟩ 0 ⟨2027, 3, 1⟩ = .nein ∧ verbotWirktAuf ⟨2027, 3, 1⟩ 24 ⟨2029, 3, 1⟩ = .ja ∧
    verbotWirktAuf ⟨2027, 3, 1⟩ 25 ⟨2027, 3, 1⟩ = .offen := by decide

end AustrianLawLean.ASGG.Vertretung40
