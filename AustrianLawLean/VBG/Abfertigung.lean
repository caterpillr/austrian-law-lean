import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragsbedienstete des Bundes: Abfertigung alt und Mitarbeitervorsorge (§§ 35, 84 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 35 (`NOR40274521`), § 84 (`NOR40274561`), § 84a (`NOR40089044`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`), ergänzend gelesen:
§ 54 (`NOR40133938`). § 84 steht in den Übergangsbestimmungen; er ist die frühere Abfertigung und wird hier mit § 35
gerechnet, weil § 35 an ihn anschließt.
Personenkreis: Vertragsbedienstete des Bundes (auch die in § 84 Abs 1 genannten Gruppen, soweit sie hier nicht ausgenommen sind). Nicht
Beamtinnen und Beamte, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 35 Abs 1 VBG:** „Das Betriebliche Mitarbeiter- und Selbständigenvorsorgegesetz (BMSVG), BGBl. I Nr. 100/2002, ist mit folgenden Maßgaben anzuwenden:“
  „§ 10 und § 47 BMSVG sind nicht anzuwenden.“
* **§ 35 Abs 2 VBG:** „Abs. 1 ist abweichend von den Bestimmungen des § 1 auf alle vertraglich Bediensteten des Bundes anzuwenden.“
* **§ 84 Abs 1 Z 1 VBG:** „auf Vertragsbedienstete der Entlohnungsschemata v, h, I, II, k und der Entlohnungsgruppe u1, wenn ihr Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat,“
* **§ 84 Abs 1 Schlussteil VBG:** „Die Anwendbarkeit von Bestimmungen der Abs. 1a bis 8 schließt eine Anwendung des § 35 jedenfalls aus.“
* **§ 84 Abs 2 VBG:** „Der Anspruch auf Abfertigung besteht nicht, 1. wenn das Dienstverhältnis auf bestimmte Zeit eingegangen wurde (§ 4 Abs. 3) und durch Zeitablauf geendet hat, es sei denn, daß es sich um ein Dienstverhältnis zu Vertretungszwecken handelt; 2. wenn das Dienstverhältnis vom Dienstgeber nach § 32 Abs. 2 Z 1, 3 oder 6 gekündigt wurde; 3. wenn das Dienstverhältnis vom Dienstnehmer gekündigt wurde; 4. wenn den Dienstnehmer ein Verschulden an der Entlassung (§ 34 Abs. 2) trifft; 5. wenn der Dienstnehmer gemäß § 34 Abs. 3 oder 4 entlassen wurde; 6. wenn der Dienstnehmer ohne wichtigen Grund vorzeitig austritt (§ 34 Abs. 5); 7. wenn das Dienstverhältnis einverständlich aufgelöst wird und keine Vereinbarung über die Abfertigung zustande kommt; 8. wenn das Dienstverhältnis gemäß § 30 Abs. 1 Z 3 oder 4 endet.“
* **§ 84 Abs 4 VBG:** „Die Abfertigung beträgt nach einer Dauer des Dienstverhältnisses von 3 Jahren das Zweifache, 5 Jahren das Dreifache, 10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache des dem Vertragsbediensteten für den letzten Monat des Dienstverhältnisses gebührenden Monatsentgeltes.“
* **§ 84 Abs 6 Sätze 1 bis 4 VBG:** „Wird das Dienstverhältnis durch den Tod des Vertragsbediensteten gelöst, so tritt an die Stelle der Abfertigung ein Sterbekostenbeitrag. Dieser beträgt die Hälfte der Abfertigung. Hat das Dienstverhältnis noch nicht drei Jahre gedauert, so beträgt der Sterbekostenbeitrag das Einfache des dem Vertragsbediensteten für den letzten Monat des Dienstverhältnisses gebührenden Monatsentgeltes. Der Sterbekostenbeitrag gebührt nur den gesetzlichen Erben, zu deren Erhaltung der Erblasser gesetzlich verpflichtet war.“
* **§ 84 Abs 7 VBG:** „Wird ein Vertragsbediensteter, der gemäß Abs. 3 1. das Dienstverhältnis gekündigt oder 2. seinen vorzeitigen Austritt aus dem Dienstverhältnis erklärt hat, innerhalb von sechs Monaten nach Beendigung dieses Dienstverhältnisses in ein öffentlich-rechtliches Dienstverhältnis zu einer inländischen Gebietskörperschaft aufgenommen, so hat er dem Bund oder der Universität die Abfertigung, die er anlässlich der Beendigung des bisherigen Dienstverhältnisses bzw. Arbeitsverhältnisses erhalten hat, zurückzuerstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §35"` (27 Treffer, die ersten zehn gelesen) und `"VBG §84"` (3 Treffer), jeweils nur Justiz. Die Sätze zu
§ 35 betreffen meist die frühere Abfertigung, die heute § 84 regelt. VwGH und VfGH nicht abgefragt.

* **OGH RS0132710 (9 ObA 7/19y), zu § 84 Abs 3:** Die Selbstkündigung während einer Teilzeit nach § 20 VBG mit § 50b Abs 1 Z 1 BDG ist im Wege der Analogie abfertigungswahrend. § 84 Abs 3 Z 4 nennt heute die Herabsetzung nach § 50b Abs 1 bis 5 BDG ausdrücklich; Eingabe `waehrendTeilzeit`.
* **OGH RS0134908 (8 ObA 21/24g), zu § 84 Abs 4:** Dienstzeiten zu Gebietskörperschaften innerhalb der EU sind ohne Beschränkung auf inländische zuzurechnen. Der Wortlaut von Abs 5 sagt „inländischen“ (siehe Spannungen).
* **OGH RS0081688 (9 ObA 53/87 u. a.):** Für die Höhe ist die tatsächliche Dauer des Dienstverhältnisses maßgebend (Eingabe in Monaten).
* **OGH RS0037882, RS0116814, RS0081611, RS0081731:** Bemessungsgrundlage (Monatsentgelt mit Familienzulagen und Zuschlägen, ohne Sonderzahlungen) und deren Verfassungsmäßigkeit; Eingabe `monatsentgelt`.
* **OGH RS0081558 (4 Ob 88/77 u. a.) und RS0112171:** Die Abfertigungsregelung ist zwingend; ein Sondervertrag darf den Anspruch nicht beseitigen.
* **OGH RS0125131 (9 ObA 103/08z):** Bei Vertragsbediensteten, für die § 84 Abs 1 gilt, kommt § 35 nicht zum Tragen.
* **OGH RS0081552, RS0107192:** Nebentätigkeit ohne Belang; Vertragsassistenten und Präsenzdienst. Nicht modelliert.

## Spannungen

### § 84 Abs 5 und die Rechtsprechung
**Art:** Unionsrecht. **Wortlaut:** „Dienstverhältnissen zu einer inländischen Gebietskörperschaft“. **Rechtsprechung:** OGH RS0134908 rechnet
Zeiten zu Gebietskörperschaften innerhalb der Europäischen Union ebenso zu. **Modell:** die Eingabe zur Gebietskörperschaft
(Inland oder EU) folgt der Rechtsprechung.

* **Wortlaut:** § 84 Abs 3b Z 1 nennt feste Altersgrenzen (Männer 65, Frauen 60). Das Modell rechnet sie, wie sie im Text stehen.

## Befunde

* Wer das Dienstverhältnis selbst kündigt, bekommt keine Abfertigung, außer in den Fällen des § 84 Abs 3, 3b oder 3f (`vbg_selbstkuendigung_ohne_abfertigung`).
* Die alte Abfertigung beginnt erst nach drei Jahren (`vbg_abfertigung_ab_drei_jahren`).
* Für Vertragsbedienstete gilt § 47 BMSVG nicht: ein Übertritt in die neue Vorsorge ist nicht vorgesehen (`vbg_kein_uebertritt`).

## Annahmen

* § 84 Abs 3b: „gekündigt wird“ in Z 2 und die Altersgrenze der Z 1 beziehen sich auf die Kündigung durch die Bediensteten (**Lesart**; bei der Kündigung durch den Dienstgeber besteht der Anspruch ohnehin, außer bei Abs 2 Z 2).
* § 84 Abs 3f: „durch die Vertragsbedienstete oder den Vertragsbediensteten gelöst“ erfasst hier auch die einvernehmliche Lösung auf deren Wunsch (**Lesart**; die Klammer nimmt nur den Austritt ohne wichtigen Grund aus).
* „nach seiner Eheschließung“ und „nach der Geburt“ zählen ab dem Folgetag (**Lesart**): Die Kündigung am Tag des Ereignisses selbst wahrt den Anspruch im Modell nicht.
* § 84 Abs 4b: Das Monatsentgelt nach der durchschnittlichen Arbeitszeit der letzten fünf Jahre (ohne Karenzen) ist Eingabe; das Modell rechnet den Durchschnitt nicht.
* Die sechs Monate des Abs 3 und 7 zählen bis zum Tag mit derselben Zahl sechs Monate später; „zwei Monate vor Ablauf“ zählt vom letzten Tag der Karenz.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 145 Mutanten, 143 gültig, alle getötet; 2 ungültig. Jeder Satz hat einen brechenden Mutanten.

## Nicht modelliert

Die Gruppen Vertragslehrpersonen und Hochschulen (§ 91l), die Sonderregeln der §§ 54f und 58c (dazu `VBG.VertragsassistentenEntgelt` und `VBG.Vertragsprofessoren`), die Gleitpension (§ 253c ASVG ist aufgehoben),
die Rechenwerte nach dem BMSVG (`BMSVG.Abfertigung`), die Zinsen und die Fälligkeit.

@nicht-modelliert 10008115/p84/abs1/z2, 10008115/p84/abs1/z2a, 10008115/p84/abs1/z2b, 10008115/p84/abs1/z2c: Vertragslehrpersonen, Hochschullehrpersonen und die Schulgruppen haben eigene Stichtage und Ausnahmen; die Ausnahme des § 91l rechnet `VBG.LehramtAltDienst`, die Stichtage nicht; ob für sie alt gilt, bleibt offen. Die Ausnahmen für Universitätslehrer (§§ 49k, 49r, 54f, 58c) rechnen `VBG.Universitaetsprofessoren`, `VBG.AssistentenEntgelt`, `VBG.VertragsassistentenEntgelt` und `VBG.Vertragsprofessoren`.
@nicht-modelliert 10008115/p84/abs3c/satz1, 10008115/p84/abs3c/z1, 10008115/p84/abs3c/z2, 10008115/p84/abs3c/s1, 10008115/p84/abs3d, 10008115/p84/abs3e/satz1, 10008115/p84/abs3e/satz2, 10008115/p84/abs3e/z1, 10008115/p84/abs3e/z2, 10008115/p84/abs3e/s1: Die Gleitpension (§ 253c ASVG) ist aufgehoben; die Bestimmungen betreffen nur Altfälle, die das Modell nicht rechnet.
@nicht-modelliert 10008115/p84/abs3a/satz3, 10008115/p84/abs3a/satz4: Haben beide Ehepartner oder Elternteile im öffentlichen Dienst einen Anspruch aus demselben Anlass, geht der früher entstandene, bei Gleichzeitigkeit der des älteren Ehegatten oder der Mutter vor; das Modell fragt nur, ob der Anlass schon genutzt wurde, und kann bei gleichzeitigen Ansprüchen zwei bejahen.
@nicht-modelliert 10008115/p84/abs8: § 3a-Zeiten werden wie eine Abfertigung nach Abs 5 Z 3 behandelt; das Modell fragt die Zeit nicht ab und rechnet sie nicht aus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 84 VBG (Mitarbeitervorsorge, Abfertigung alt, Sterbekostenbeitrag, Rückerstattung), OGH RS0132710, RS0134908, RS0125131 | `vbg_selbstkuendigung_ohne_abfertigung`, `vbg_abfertigung_ab_drei_jahren`, `vbg_kein_uebertritt`, `vbg_rueckerstattung_beispiel`

namespace AustrianLawLean.VBG.Abfertigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open Grundlagen
open Grundlagen.Datum

/-! ## Welches System (§ 84 Abs 1, § 35) -/

/-- § 84 Abs 1 Z 1 und 5 und Schlussteil: Die alte Abfertigung gilt bei Beginn des Dienstverhältnisses vor dem 1. Jänner 2003 (Entlohnungsschemata
    v, h, I, II, k und u1) und, auch bei späterem Beginn, wenn Vordienstzeiten zu einer Gebietskörperschaft für die Vorrückung angerechnet werden,
    bei deren Ende keine Abfertigung gebührte oder diese rückerstattet wurde (Z 5). Für Universitätsprofessoren und -assistenten nach Abschnitt IIc
    (Z 3) und Universitätslehrer nach den Abschnitten III und IV (Z 4) nennt § 84 keinen Stichtag: auch dann alt. Dann gilt § 35 nicht; sonst
    gilt das BMSVG. Staff Scientists (Abschnitt IIc, 4. Unterabschnitt) fallen nicht unter Z 3, sondern als u1 unter Z 1.
    @key 10008115/p84/abs1/satz1 @key 10008115/p84/abs1/z1 @key 10008115/p84/abs1/z3 @key 10008115/p84/abs1/z4 @key 10008115/p84/abs1/z5/satz1 @key 10008115/p84/abs1/z5/satz2 @key 10008115/p84/abs1/s1 -/
def system (beginn : Datum) (anrechnungNachZ5 universitaetslehrerZ3oder4 : Bool) : BMSVG.Abfertigung.System :=
  if anrechnungNachZ5 || universitaetslehrerZ3oder4 then .abfertigungAlt else BMSVG.Abfertigung.systemFuer beginn.jahr

example : system ⟨2002, 12, 31⟩ false false = .abfertigungAlt ∧ system ⟨2003, 1, 1⟩ false false = .abfertigungNeu ∧
    system ⟨2010, 5, 1⟩ true false = .abfertigungAlt ∧ system ⟨2003, 5, 1⟩ false true = .abfertigungAlt := by
  decide

/-- § 84 Abs 1 Z 5 Satz 2: Zählt die frühere Zeit für die Anwendung der alten Abfertigung? Nicht, wenn die Abfertigung im früheren Verhältnis erloschen ist
    oder (bei Anwendung des Abs 2) erloschen wäre; sonst nur, wenn keine gebührte oder sie rückerstattet wurde. -/
def anrechnungNachZ5 (angerechnetFuerVorrueckung keineAbfertigungGebuehrt rueckerstattet anspruchErloschenOderWaere : Bool) : Bool :=
  angerechnetFuerVorrueckung && (keineAbfertigungGebuehrt || rueckerstattet) && !anspruchErloschenOderWaere

example : anrechnungNachZ5 true true false false = true ∧ anrechnungNachZ5 true false true false = true ∧
    anrechnungNachZ5 true false false false = false ∧ anrechnungNachZ5 true true false true = false ∧ anrechnungNachZ5 false true true false = false := by
  decide

/-- § 35 Abs 1 Z 1 und 2: Wer die Betriebliche Vorsorgekasse auswählt. -/
inductive Dienststelle where
  | parlamentsdirektion
  | rechnungshof
  | volksanwaltschaft
  | sonstige
  deriving DecidableEq, Repr

inductive Auswahlorgan where
  | bundeskanzler
  | praesidentNationalrat
  | praesidentRechnungshof
  | vorsitzVolksanwaltschaft
  deriving DecidableEq, Repr

/-- § 35 Abs 1 Z 1 und 2: Das Organ, das die Vorsorgekasse (nach Anhörung der Gewerkschaft Öffentlicher Dienst) auswählt.
    @key 10008115/p35/abs1/satz1 @key 10008115/p35/abs1/z1 @key 10008115/p35/abs1/z2 -/
def auswahlorgan : Dienststelle → Auswahlorgan
  | .parlamentsdirektion => .praesidentNationalrat
  | .rechnungshof => .praesidentRechnungshof
  | .volksanwaltschaft => .vorsitzVolksanwaltschaft
  | .sonstige => .bundeskanzler

example : auswahlorgan .sonstige = .bundeskanzler ∧ auswahlorgan .parlamentsdirektion = .praesidentNationalrat ∧
    auswahlorgan .rechnungshof = .praesidentRechnungshof ∧ auswahlorgan .volksanwaltschaft = .vorsitzVolksanwaltschaft := by decide

/-- § 35 Abs 1 Z 3 und Abs 2: Sind §§ 10 oder 47 BMSVG auf Vertragsbedienstete anzuwenden? Nein; andere Paragraphen gelten auch für alle, die § 1
    BMSVG sonst ausnähme. `true` heißt: der BMSVG-Paragraph gilt mit den Maßgaben.
    @key 10008115/p35/abs1/z3 @key 10008115/p35/abs2 -/
def bmsvgParagrafAnwendbar (nummer : Nat) : Bool := nummer != 10 && nummer != 47

/-- Befund: Für Vertragsbedienstete gilt § 47 BMSVG (Übertritt von der alten in die neue Abfertigung) nicht. -/
theorem vbg_kein_uebertritt : bmsvgParagrafAnwendbar 47 = false := by decide

example : bmsvgParagrafAnwendbar 10 = false ∧ bmsvgParagrafAnwendbar 14 = true ∧ bmsvgParagrafAnwendbar 1 = true := by decide

/-! ## Anspruch auf die alte Abfertigung (§ 84 Abs 2 bis 3f) -/

/-- Wie das Dienstverhältnis endet. -/
inductive Ende where
  /-- Befristung abgelaufen; `vertretung`: zu Vertretungszwecken. -/
  | zeitablaufBefristet (vertretung : Bool)
  /-- Kündigung durch den Dienstgeber; `ausgeschlossenerGrund`: Gründe des § 32 Abs 2 Z 1, 3 oder 6. -/
  | kuendigungDienstgeber (ausgeschlossenerGrund : Bool)
  | kuendigungBedienstete
  | entlassung (verschuldet : Bool)
  /-- Auflösung nach § 34 Abs 3 oder 4. -/
  | aufloesungNach34Abs3oder4
  | austritt (wichtigerGrund : Bool)
  | einvernehmlich (abfertigungVereinbart : Bool)
  | uebernahme
  /-- Ende nach § 30 Abs 1 Z 6 oder 7: kein Ausschluss im Abs 2. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 84 Abs 2 Z 1 bis 8: Schließt das Ende die Abfertigung aus? (Der Tod steht in Abs 6.)
    @key 10008115/p84/abs2/satz1 @key 10008115/p84/abs2/z1 @key 10008115/p84/abs2/z2 @key 10008115/p84/abs2/z3 @key 10008115/p84/abs2/z4 @key 10008115/p84/abs2/z5 @key 10008115/p84/abs2/z6 @key 10008115/p84/abs2/z7 @key 10008115/p84/abs2/z8 -/
def ausgeschlossen : Ende → Bool
  | .zeitablaufBefristet v => !v
  | .kuendigungDienstgeber g => g
  | .kuendigungBedienstete => true
  | .entlassung v => v
  | .aufloesungNach34Abs3oder4 => true
  | .austritt g => !g
  | .einvernehmlich v => !v
  | .uebernahme => true
  | .sonst => false

/-- Der Anlass, aus dem die Selbstkündigung nach Abs 3 abfertigungswahrend ist. -/
inductive Anlass where
  /-- Z 1: verheiratet, Kündigung innerhalb von sechs Monaten nach der Eheschließung. -/
  | eheschliessung (am : Datum)
  /-- Z 2 lit a bis c: Geburt, Adoption oder Pflege eines Kindes (bei b und c noch nicht zwei Jahre alt), das beim Ausscheiden lebt. -/
  | kind (ereignis : Datum) (geburt : Bool) (unterZwei : Bool) (lebtBeiAusscheiden : Bool)
  /-- Z 3: spätestens zwei Monate vor Ablauf einer Karenz nach MSchG oder VKG. -/
  | karenzEnde (letzterTag : Datum)
  /-- Z 4: während einer Teilzeit nach MSchG, VKG oder § 20 VBG mit § 50b Abs 1 bis 5 BDG (auch RS0132710). -/
  | waehrendTeilzeit
  deriving DecidableEq, Repr

/-- § 84 Abs 3 und 3a: Wahrt der Anlass die Abfertigung bei einer Kündigung durch die Bediensteten am `kuendigung`? Der Anspruch gebührt nicht, wenn
    zugleich ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft besteht oder der Anlass schon einmal genutzt wurde.
    @key 10008115/p84/abs3/satz1 @key 10008115/p84/abs3/z1 @key 10008115/p84/abs3/z2/satz1 @key 10008115/p84/abs3/z2/lita @key 10008115/p84/abs3/z2/litb @key 10008115/p84/abs3/z2/litc @key 10008115/p84/abs3/z3 @key 10008115/p84/abs3/z4 @key 10008115/p84/abs3/s1 @key 10008115/p84/abs3a/satz1 @key 10008115/p84/abs3a/satz2 @key 10008115/p84/abs3a/satz5 -/
def anlassWahrt (a : Anlass) (kuendigung : Datum) (weiteresDienstverhaeltnis schonGenutzt : Bool) : Bool :=
  !weiteresDienstverhaeltnis && !schonGenutzt &&
    match a with
    | .eheschliessung am => lt am kuendigung && le kuendigung (plusMonate am 6)
    | .kind e geburt unterZwei lebt => lt e kuendigung && le kuendigung (plusMonate e 6) && (geburt || unterZwei) && lebt
    | .karenzEnde l => le (plusMonate kuendigung 2) l
    | .waehrendTeilzeit => true

example : anlassWahrt (.eheschliessung ⟨2027, 1, 10⟩) ⟨2027, 7, 10⟩ false false = true ∧
    anlassWahrt (.eheschliessung ⟨2027, 1, 10⟩) ⟨2027, 7, 11⟩ false false = false ∧
    anlassWahrt (.eheschliessung ⟨2027, 1, 10⟩) ⟨2027, 1, 10⟩ false false = false ∧
    anlassWahrt (.eheschliessung ⟨2027, 1, 10⟩) ⟨2027, 2, 1⟩ true false = false ∧
    anlassWahrt (.eheschliessung ⟨2027, 1, 10⟩) ⟨2027, 2, 1⟩ false true = false ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ true false true) ⟨2027, 7, 10⟩ false false = true ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ true false true) ⟨2027, 7, 11⟩ false false = false ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ true false false) ⟨2027, 7, 10⟩ false false = false ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ false false true) ⟨2027, 2, 1⟩ false false = false ∧
    anlassWahrt (.kind ⟨2027, 1, 10⟩ false true true) ⟨2027, 2, 1⟩ false false = true ∧
    anlassWahrt (.karenzEnde ⟨2027, 12, 31⟩) ⟨2027, 10, 31⟩ false false = true ∧
    anlassWahrt (.karenzEnde ⟨2027, 12, 31⟩) ⟨2027, 11, 1⟩ false false = false ∧
    anlassWahrt .waehrendTeilzeit ⟨2027, 11, 1⟩ false false = true := by decide

/-- Weitere Ausnahmen vom Ausschluss (Abs 3b, 3c, 3f) bei Kündigung durch die Bediensteten. -/
structure Selbstkuendigung where
  /-- Anlass nach Abs 3, der wahrt (`anlassWahrt`). -/
  anlassWahrt : Bool
  /-- Dauer des Dienstverhältnisses in ganzen Monaten. -/
  dauerMonate : Nat
  /-- Abs 3b Z 1: nach Vollendung des 65. (Männer) oder 60. (Frauen) Lebensjahres gekündigt. -/
  altersgrenzeErreicht : Bool
  /-- Abs 3b Z 2: wegen Inanspruchnahme einer Pension aus einer gesetzlichen Pensionsversicherung. -/
  wegenPension : Bool
  /-- Abs 3f: um bei einem anderen Dienstgeber eine Teilpension nach § 4a APG in Anspruch zu nehmen. -/
  wegenTeilpensionAnderswo : Bool

/-- § 84 Abs 2, 3, 3b und 3f: Besteht der Anspruch auf die alte Abfertigung? Die Selbstkündigung und der Austritt ohne wichtigen Grund bleiben
    ausgeschlossen, wenn keine Ausnahme greift; Abs 3f nimmt den Austritt ohne wichtigen Grund ausdrücklich aus.
    @key 10008115/p84/abs1a @key 10008115/p84/abs3b/satz1 @key 10008115/p84/abs3b/z1 @key 10008115/p84/abs3b/z2 @key 10008115/p84/abs3b/s1 @key 10008115/p84/abs3f -/
def anspruch (e : Ende) (s : Selbstkuendigung) : Bool :=
  if !ausgeschlossen e then true
  else match e with
    | .kuendigungBedienstete =>
      s.anlassWahrt || (decide (120 ≤ s.dauerMonate) && s.altersgrenzeErreicht) || s.wegenPension || s.wegenTeilpensionAnderswo
    | .einvernehmlich _ => s.wegenTeilpensionAnderswo
    | _ => false

/-- Ein Muster ohne jede Ausnahme. -/
def selbstkuendigungMuster : Selbstkuendigung :=
  { anlassWahrt := false, dauerMonate := 240, altersgrenzeErreicht := false, wegenPension := false, wegenTeilpensionAnderswo := false }

/-- Befund: Eine Kündigung durch die Bediensteten ohne Anlass der Abs 3 bis 3f bringt keine Abfertigung, auch nach zwanzig Jahren. -/
theorem vbg_selbstkuendigung_ohne_abfertigung :
    selbstkuendigungMuster.dauerMonate = 20 * 12 ∧ anspruch .kuendigungBedienstete selbstkuendigungMuster = false := by decide

example : anspruch .kuendigungBedienstete { selbstkuendigungMuster with anlassWahrt := true } = true ∧
    anspruch .kuendigungBedienstete { selbstkuendigungMuster with dauerMonate := 120, altersgrenzeErreicht := true } = true ∧
    anspruch .kuendigungBedienstete { selbstkuendigungMuster with dauerMonate := 119, altersgrenzeErreicht := true } = false ∧
    anspruch .kuendigungBedienstete { selbstkuendigungMuster with wegenPension := true } = true ∧
    anspruch .kuendigungBedienstete { selbstkuendigungMuster with wegenTeilpensionAnderswo := true } = true ∧
    anspruch (.kuendigungDienstgeber false) selbstkuendigungMuster = true ∧
    anspruch (.kuendigungDienstgeber true) { selbstkuendigungMuster with wegenPension := true } = false ∧
    anspruch (.zeitablaufBefristet true) selbstkuendigungMuster = true ∧ anspruch (.zeitablaufBefristet false) selbstkuendigungMuster = false ∧
    anspruch (.entlassung false) selbstkuendigungMuster = true ∧ anspruch (.entlassung true) selbstkuendigungMuster = false ∧
    anspruch .aufloesungNach34Abs3oder4 selbstkuendigungMuster = false ∧ anspruch (.austritt true) selbstkuendigungMuster = true ∧
    anspruch (.austritt false) { selbstkuendigungMuster with wegenTeilpensionAnderswo := true } = false ∧
    anspruch (.einvernehmlich true) selbstkuendigungMuster = true ∧ anspruch (.einvernehmlich false) selbstkuendigungMuster = false ∧
    anspruch (.einvernehmlich false) { selbstkuendigungMuster with wegenTeilpensionAnderswo := true } = true ∧
    anspruch .uebernahme selbstkuendigungMuster = false ∧ anspruch .sonst selbstkuendigungMuster = true := by decide

/-! ## Höhe (§ 84 Abs 4 bis 5) -/

/-- § 84 Abs 4: Das Vielfache des letzten Monatsentgelts nach der Dauer in ganzen Monaten; `none` unter drei Jahren (die Staffel beginnt bei drei).
    @key 10008115/p84/abs4 -/
def vielfaches (dauerMonate : Nat) : Option Nat :=
  if 300 ≤ dauerMonate then some 12 else if 240 ≤ dauerMonate then some 9 else if 180 ≤ dauerMonate then some 6
  else if 120 ≤ dauerMonate then some 4 else if 60 ≤ dauerMonate then some 3 else if 36 ≤ dauerMonate then some 2 else none

/-- § 84 Abs 4: Der Betrag in Cent (nur bei Anspruch). -/
def betrag (monatsentgelt dauerMonate : Nat) : Option Nat := (vielfaches dauerMonate).map (· * monatsentgelt)

/-- Befund: Die Staffel beginnt erst nach drei Jahren. -/
theorem vbg_abfertigung_ab_drei_jahren : vielfaches 35 = none ∧ vielfaches 36 = some 2 := by decide

example : vielfaches 59 = some 2 ∧ vielfaches 60 = some 3 ∧ vielfaches 119 = some 3 ∧ vielfaches 120 = some 4 ∧ vielfaches 179 = some 4 ∧
    vielfaches 180 = some 6 ∧ vielfaches 239 = some 6 ∧ vielfaches 240 = some 9 ∧ vielfaches 299 = some 9 ∧ vielfaches 300 = some 12 ∧
    betrag 300000 120 = some 1200000 ∧ betrag 300000 12 = none := by decide

/-- § 84 Abs 4a bis 4c: Welches Monatsentgelt maßgebend ist. Bei Kündigung durch den Dienstgeber, unverschuldeter Entlassung, begründetem Austritt
    oder einvernehmlicher Lösung während einer Teilzeit nach MSchG, VKG, § 20 mit § 50e BDG oder § 20c zählt das frühere Ausmaß
    (`vorTeilzeit`); bei eigener Kündigung nach Abs 3 Z 4 der Durchschnitt der letzten fünf Jahre (`durchschnittFuenfJahre`); bei einer Teilpension
    nach § 4a APG immer das Ausmaß davor (`vorTeilpension`; schließt sie unmittelbar an eine solche Teilzeit an, das Ausmaß vor der Teilzeit).
    @key 10008115/p84/abs4a @key 10008115/p84/abs4b @key 10008115/p84/abs4c/satz1 @key 10008115/p84/abs4c/satz2 -/
def massgebendesEntgelt (e : Ende) (inTeilzeit nachAbs3Z4 teilpension : Bool)
    (aktuell vorTeilzeit durchschnittFuenfJahre vorTeilpension : Nat) : Nat :=
  if teilpension then vorTeilpension
  else if e = .kuendigungBedienstete && nachAbs3Z4 then durchschnittFuenfJahre
  else if inTeilzeit then
    match e with
    | .kuendigungDienstgeber _ | .entlassung false | .austritt true | .einvernehmlich _ => vorTeilzeit
    | _ => aktuell
  else aktuell

example : massgebendesEntgelt (.kuendigungDienstgeber false) true false false 200000 300000 250000 320000 = 300000 ∧
    massgebendesEntgelt (.entlassung false) true false false 200000 300000 250000 320000 = 300000 ∧
    massgebendesEntgelt (.austritt true) true false false 200000 300000 250000 320000 = 300000 ∧
    massgebendesEntgelt (.einvernehmlich true) true false false 200000 300000 250000 320000 = 300000 ∧
    massgebendesEntgelt .kuendigungBedienstete true false false 200000 300000 250000 320000 = 200000 ∧
    massgebendesEntgelt (.kuendigungDienstgeber false) false false false 200000 300000 250000 320000 = 200000 ∧
    massgebendesEntgelt .kuendigungBedienstete true true false 200000 300000 250000 320000 = 250000 ∧
    massgebendesEntgelt (.kuendigungDienstgeber false) true true false 200000 300000 250000 320000 = 300000 ∧
    massgebendesEntgelt .kuendigungBedienstete true true true 200000 300000 250000 320000 = 320000 := by decide

/-- § 84 Abs 5: Die zurechenbaren Monate eines früheren Dienstverhältnisses zu einer Gebietskörperschaft (auch innerhalb der EU, RS0134908).
    Ausgeschlossen, soweit für den Ruhegenuss angerechnet (Z 1), bei andauerndem Verhältnis oder erloschenem Anspruch (Z 2, außer nach dem
    letzten Satz: einvernehmlich allein zum unmittelbaren Eintritt beim Bund) und soweit eine Abfertigung nicht rückerstattet wurde (Z 3).
    `erhalten` und `rueckerstattet` sind Cent; eine Rückerstattung nach § 27 Abs 4 GehG gilt als vollständig.
    @key 10008115/p84/abs5/satz1 @key 10008115/p84/abs5/satz2 @key 10008115/p84/abs5/z1 @key 10008115/p84/abs5/z2/satz1 @key 10008115/p84/abs5/z2/lita @key 10008115/p84/abs5/z2/litb @key 10008115/p84/abs5/z3 @key 10008115/p84/abs5/s1 -/
def zurechenbareMonate (monate : Nat) (gebietskoerperschaftInlandOderEu ruhegenussAngerechnet dauertAn anspruchErloschen
    nurZumBundeintrittEinvernehmlich gehG27Abs4 : Bool) (erhalten rueckerstattet : Nat) : Nat :=
  if !gebietskoerperschaftInlandOderEu || ruhegenussAngerechnet || dauertAn || (anspruchErloschen && !nurZumBundeintrittEinvernehmlich) then 0
  else if erhalten = 0 || gehG27Abs4 then monate
  else monate * min rueckerstattet erhalten / erhalten

example : zurechenbareMonate 60 true false false false false false 0 0 = 60 ∧ zurechenbareMonate 60 true false false false false false 100 50 = 30 ∧
    zurechenbareMonate 60 true false false false false true 100 0 = 60 ∧ zurechenbareMonate 60 true false false false false false 100 0 = 0 ∧
    zurechenbareMonate 60 true false false false false false 100 200 = 60 ∧ zurechenbareMonate 60 false false false false false false 0 0 = 0 ∧
    zurechenbareMonate 60 true true false false false false 0 0 = 0 ∧ zurechenbareMonate 60 true false true false false false 0 0 = 0 ∧
    zurechenbareMonate 60 true false false true false false 0 0 = 0 ∧ zurechenbareMonate 60 true false false true true false 0 0 = 60 := by decide

/-! ## Sterbekostenbeitrag und Rückerstattung (§ 84 Abs 6 und 7) -/

/-- Ergebnis beim Tod. -/
inductive Sterbekosten where
  | gebuehrt (cent : Nat)
  /-- Kann ganz oder zum Teil gewährt werden (an Begräbnisträger oder Pflegende). -/
  | kann (hoechstens : Nat)
  deriving DecidableEq, Repr

/-- § 84 Abs 6: Beim Tod tritt an die Stelle der Abfertigung ein Sterbekostenbeitrag: die Hälfte der Abfertigung, unter drei Jahren ein Monatsentgelt.
    Er gebührt nur gesetzlichen Erben, für deren Erhaltung der Erblasser sorgen musste; gibt es keine, kann er anderen gewährt werden.
    @key 10008115/p84/abs6/satz1 @key 10008115/p84/abs6/satz2 @key 10008115/p84/abs6/satz3 @key 10008115/p84/abs6/satz4 @key 10008115/p84/abs6/satz5 -/
def sterbekostenbeitrag (monatsentgelt dauerMonate : Nat) (unterhaltsberechtigteErben : Bool) : Sterbekosten :=
  let b := match betrag monatsentgelt dauerMonate with
    | some x => x / 2
    | none => monatsentgelt
  if unterhaltsberechtigteErben then .gebuehrt b else .kann b

example : sterbekostenbeitrag 300000 35 true = .gebuehrt 300000 ∧ sterbekostenbeitrag 300000 36 true = .gebuehrt 300000 ∧
    sterbekostenbeitrag 300000 60 true = .gebuehrt 450000 ∧ sterbekostenbeitrag 300000 300 true = .gebuehrt 1800000 ∧
    sterbekostenbeitrag 300000 60 false = .kann 450000 := by decide

/-- § 84 Abs 7: Muss die Abfertigung zurückerstattet werden? Nur wer nach Abs 3 selbst gekündigt oder den Austritt erklärt und innerhalb von sechs
    Monaten nach dem Ende in ein öffentlich-rechtliches Dienstverhältnis zu einer inländischen Gebietskörperschaft aufgenommen wird.
    @key 10008115/p84/abs7/satz1 @key 10008115/p84/abs7/z1 @key 10008115/p84/abs7/z2 @key 10008115/p84/abs7/s1 -/
def rueckerstattungspflicht (nachAbs3GekuendigtOderAusgetreten : Bool) (ende aufnahme : Datum) (oeffentlichrechtlich inlaendisch : Bool) : Bool :=
  nachAbs3GekuendigtOderAusgetreten && oeffentlichrechtlich && inlaendisch && lt ende aufnahme && le aufnahme (plusMonate ende 6)

/-- Befund: Wer nach Abs 3 gegangen ist und sechs Monate später als Beamtin eintritt, erstattet zurück, einen Tag später nicht mehr. -/
theorem vbg_rueckerstattung_beispiel :
    rueckerstattungspflicht true ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ true true = true ∧
    rueckerstattungspflicht true ⟨2027, 3, 31⟩ ⟨2027, 10, 1⟩ true true = false := by decide

example : rueckerstattungspflicht false ⟨2027, 3, 31⟩ ⟨2027, 6, 1⟩ true true = false ∧
    rueckerstattungspflicht true ⟨2027, 3, 31⟩ ⟨2027, 6, 1⟩ false true = false ∧
    rueckerstattungspflicht true ⟨2027, 3, 31⟩ ⟨2027, 6, 1⟩ true false = false ∧
    rueckerstattungspflicht true ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ true true = false := by decide

/-! ## Erstattung einer Abfertigung nach § 54 Abs 3 GehG (§ 84a) -/

/-- § 84a VBG: Ist § 54 Abs 3 GehG (Erstattung der Abfertigung eines ehemaligen Universitätsassistenten, der binnen vier Jahren wieder in den Bundesdienst
    aufgenommen wird) anzuwenden? Bei Aufnahme nach dem 30. Juni 2007 in ein Dienstverhältnis zum Bund, auf das das VBG anzuwenden ist: nein.
    Sonst sagt § 84a nichts (`offen`); § 54 GehG ist nicht formalisiert.
    @key 10008115/p84a/t1 -/
def erstattungNach54Abs3 (vbgAnwendbar : Bool) (aufnahme : Datum) : Wertung :=
  if vbgAnwendbar && lt ⟨2007, 6, 30⟩ aufnahme then .nein else .offen

example : erstattungNach54Abs3 true ⟨2007, 7, 1⟩ = .nein ∧ erstattungNach54Abs3 true ⟨2007, 6, 30⟩ = .offen ∧
    erstattungNach54Abs3 false ⟨2027, 1, 1⟩ = .offen := by decide

end AustrianLawLean.VBG.Abfertigung
