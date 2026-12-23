import AustrianLawLean.EheG.UnterhaltBemessung
import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EheG.Verschuldensausspruch

/-!
# Unterhalt bei Scheidung aus anderen Gründen und bei Einvernehmen (§§ 69, 69a EheG)

Nach einer Scheidung ohne Verschulden hängt der Unterhalt davon ab, ob das Urteil einen Schuldausspruch hat, ob die Ehe wegen der
Trennung (§ 55) geschieden wurde und ob es eine Vereinbarung gibt.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 69 (`NOR40192571`), § 69a
(`NOR12041169`). § 69 gilt in dieser Fassung seit 1. Juli 2018 für Verfahren, deren Schriftsatz nach dem 30. Juni 2018 eingebracht
wurde (`Geltung.verfahren2018`), davor nennt Abs 1 die §§ 50 bis 53 (`NOR40112793`, seit 1. Jänner 2010; davor `NOR12024809`). Art
XXIII § 3 Abs 4 BGBl 280/1978: §§ 61 und 69 in der Fassung von 1978 gelten nicht, wenn das Scheidungsurteil auf der früheren Fassung
des § 55 beruht. § 69a gilt seit 1. Juli 1978 (Abs 2 seit 1. Jänner 2000).

Zitate:
* **§ 69 EheG** (`NOR40192571`): „(1) Ist die Ehe allein aus einem der in den §§ 50 und 52 bezeichneten Gründe geschieden und enthält das Urteil einen Schuldausspruch, so finden die Vorschriften der §§ 66 und 67 entsprechende Anwendung. (2) Ist die Ehe nach § 55 geschieden worden und enthält das Urteil den Ausspruch nach § 61 Abs. 3, so gilt für den Unterhaltsanspruch des beklagten Ehegatten auch nach der Scheidung der § 94 ABGB. Der Unterhaltsanspruch umfaßt jedenfalls auch den Ersatz der Beiträge zur freiwilligen Versicherung des beklagten Ehegatten in der gesetzlichen Krankenversicherung. Bei der Bemessung des Unterhaltsanspruchs ist die Unterhaltspflicht des Verpflichteten für einen neuen Ehegatten oder eingetragenen Partner nicht zu berücksichtigen, es sei denn, dies ist bei Abwägung aller Umstände, besonders des Lebensalters und der Gesundheit des früheren und des neuen Ehegatten oder eingetragenen Partners, der Dauer ihres gemeinsamen Haushalts mit dem Verpflichteten und des Wohles ihrer Kinder, aus Gründen der Billigkeit geboten. (3) Enthält das Urteil keinen Schuldausspruch, so hat der Ehegatte, der die Scheidung verlangt hat, dem anderen Unterhalt zu gewähren, wenn und soweit dies mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse der geschiedenen Ehegatten und der nach § 71 unterhaltspflichtigen Verwandten des Berechtigten der Billigkeit entspricht. § 67 Abs. 1 Satz 2 und Abs. 2 findet entsprechende Anwendung.“
* **§ 69a EheG** (`NOR12041169`): „(1) Der auf Grund einer Vereinbarung nach § 55a Abs. 2 geschuldete Unterhalt ist einem gesetzlichen Unterhalt gleichzuhalten, soweit er den Lebensverhältnissen der Ehegatten angemessen ist. (2) Mangels einer rechtswirksamen Vereinbarung über die unterhaltsrechtlichen Beziehungen der Ehegatten im Fall einer Scheidung im Einvernehmen hat ein Ehegatte dem anderen Unterhalt zu gewähren, soweit dies mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse der geschiedenen Ehegatten und der nach § 71 unterhaltspflichtigen Verwandten des Berechtigten der Billigkeit entspricht; § 67 Abs. 1 Satz 2 und Abs. 2 findet entsprechende Anwendung.“
* **§ 69 Abs 1 EheG alte Fassung** (`NOR40112793`): „(1) Ist die Ehe allein aus einem der in den §§ 50 bis 53 bezeichneten Gründe
  geschieden und enthält das Urteil einen Schuldausspruch, so finden die Vorschriften der §§ 66 und 67 entsprechende Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 69: 78 Treffer (30 gelesen), § 69a: 8 Treffer, alle gelesen; die übrigen zu § 69 sind nicht
gelesen.
* **OGH RS0115545** (`ECLI:AT:OGH0002:2001:RS0115545`, 2Ob230/00p): »Hat die Unterhaltsberechtigte im Scheidungsverfahren einen Ausspruch nach § 61 Abs 3 EheG erwirkt, wonach der Unterhaltsschuldner die Zerrüttung der Ehe allein verschuldet hat, ist sie nach § 69 Abs 2 EheG so zu stellen, wie wenn die Ehe nicht geschieden wäre. Demnach ist bezüglich des Unterhaltes auf die tatsächlichen Verhältnisse im Scheidungszeitpunkt abzustellen. Zum Unterhalt gehört auch grundsätzlich das Wohnen dazu.«
* **OGH RS0057332** (`ECLI:AT:OGH0002:1982:RS0057332`, 1Ob577/82): »Genoss der nach § 69 Abs 2 EheG Unterhaltsberechtigte während aufrechter Ehe als Angehöriger des Unterhaltspflichtigen Krankenversicherungsschutz, so soll er auch nach der Scheidung, ohne dass ihm dadurch ein zusätzlicher Aufwand erwächst, in dieser Beziehung geschützt sein. Es handelt sich dabei nicht etwa um einen neben dem allgemeinen Unterhaltsanspruch geltend zu machenden gesonderten Unterhaltsanspruch. § 69 Abs 2 EheG ordnet vielmehr an, dass diese Beträge vom gesetzlichen Unterhaltsanspruch umfasst werden. Der Unterhaltspflichtige hat zwar dank seiner sozialversicherungsrechtlichen Parteistellung (§ 76 Abs 2 lit b ASVG ua) bei Änderung seiner wirtschaftlichen Verhältnisse die Möglichkeit, auch selbst eine Herabsetzung der Versicherungsbeiträge beim Krankenversicherungsträger zu erreichen. Bis dahin ist er aber grundsätzlich verpflichtet, dem freiwillig Versicherten die von ihm zu leistenden Beträge zu ersetzen, auch dies allerdings nur im Rahmen seiner sich aus § 94 ABGB ergebenden Verpflichtung.«
* **OGH RS0057266** (`ECLI:AT:OGH0002:1991:RS0057266`, 6Ob545/91): »Auch ein gemäß § 69 Abs 2 EheG geschuldeter Unterhalt unterliegt der Regelung nach § 72 EheG.«
* **OGH RS0114830** (`ECLI:AT:OGH0002:2001:RS0114830`, 6Ob9/01v): »Die für Unterhaltsansprüche nach § 68 EheG idF vor EheRÄG 1999 geltenden Grundsätze über das Verhältnis des Anspruches auf Billigkeitsunterhalt gegen den geschiedenen Ehegatten zum Unterhaltsanspruch gegenüber den in § 71 EheG genannten Verwandten können auch auf Unterhaltsansprüche nach § 69 Abs 3 EheG angewendet werden.«
* **OGH RS0114831** (`ECLI:AT:OGH0002:2001:RS0114831`, 6Ob9/01v): »Der Anspruch auf Unterhalt nach Billigkeit im Sinn des § 69 Abs 3 EheG steht gegen den geschiedenen Gatten nur insoweit zu, als keine unterhaltspflichtigen Verwandten vorhanden sind oder diese im Einzelfall keinen - oder keinen ausreichenden - Unterhalt schulden, sie somit den Unterhalt überhaupt nicht oder nur unter Gefährdung ihres eigenen angemessenen Unterhalts (unter Mitberücksichtigung ihrer sonstigen Sorgepflichten) gewähren könnten. Der Grundsatz der Subsidiarität der Unterhaltsverpflichtung des geschiedenen Ehegatten gilt dann nicht, wenn er nicht der Billigkeit entspricht. Dies ist dann der Fall, wenn der geschiedene Ehegatte über ein derart hohes Einkommen verfügt, das jenes der primär unterhaltspflichtigen Kinder um ein Vielfaches übersteigt.«
* **OGH RS0122991** (`ECLI:AT:OGH0002:2007:RS0122991`, 9Ob73/07m): »Die Parteien können in der gemäß § 69a Abs 1 EheG dem gesetzlichen Unterhalt gleichgehaltenen Unterhaltsvereinbarung nach § 55a Abs 2 EheG die Grundlagen und Grenzen der Wirksamkeit der vergleichsweisen Regelung festlegen. Ist die Vereinbarung wegen Wegfalls der vereinbarten Bedingung erloschen, bedarf es zur Erlangung des Billigkeitsunterhalts gemäß § 69a Abs 2 EheG der Schaffung eines neuen Titels, sodass einer auf das Erlöschen der im Vergleich vereinbarten Unterhaltspflicht gerichteten Feststellungsklage ohne Prüfung des Vorliegens der Voraussetzungen für den Billigkeitsunterhalt stattzugeben ist.«
* **OGH RS0109252** (`ECLI:AT:OGH0002:1997:RS0109252`, 1Ob122/97s): »Welcher Unterhalt den Lebensverhältnissen der Ehegatten im Sinne des § 69a EheG angemessen ist, ist nach § 94 ABGB zu beurteilen; somit ist auf das Unterhaltsniveau während aufrechter Ehe abzustellen. Da aber § 94 ABGB schon an sich erhebliche Wertungsspielräume offen lässt, ist auch bei der Beurteilung der Angemessenheit nach § 69a EheG kein "kleinlicher Maßstab", sondern eine "großzügige Betrachtungsweise" (SZ 60/31) am Platz.«

Einordnung: RS0115545 (§ 69 Abs 2 stellt wie bei aufrechter Ehe; Wohnen gehört dazu) und RS0057332 (Krankenversicherung) betreffen
`unterhalt94MitBeitraegen`; RS0057266: auch dieser Unterhalt unterliegt § 72 (`UnterhaltVergangenheit`); RS0114830 und RS0114831:
der Billigkeitsunterhalt nach Abs 3 ist gegenüber den Verwandten nachrangig (im Billigkeitsbetrag). RS0122991: ist eine Vereinbarung
wegen Wegfalls ihrer Bedingung erloschen, braucht der Billigkeitsunterhalt nach § 69a Abs 2 einen neuen Titel (Verfahren, nicht
gerechnet). RS0109252: die Angemessenheit nach § 69a Abs 1 richtet sich nach dem Niveau der Ehe (Eingabe `angemessen`).

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

## Annahmen

* Beträge sind Monatsbeträge in Cent.
* § 69a Abs 2 gibt es seit 1. Jänner 2000 (BGBl I 125/1999); die frühere Fassung (`NOR12024810`) enthält nur den heutigen Abs 1.
  Art VII BGBl I 125/1999 (`NOR12160385`) nennt für Abs 2 keine Übergangsregel (Z 4 nennt nur §§ 68a und 69b). Ob der Absatz für
  frühere Scheidungen gilt, lässt das Modell offen (`none`), außer das Ergebnis ist so oder so null; `schluss` ist der Schluss der
  mündlichen Verhandlung erster Instanz.

## Nicht modelliert

* Was billig ist, die Höhe nach § 94 ABGB (`ABGB.Unterhalt`), die Krankenversicherungsbeiträge und die Abwägung nach § 69 Abs 2 Satz 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 69a EheG (andere Scheidungsgründe, § 55 mit Ausspruch, Billigkeit, Vereinbarung) | `ehegAlleinAus50Und52`, `ehegAltes55KeinUnterhaltNach94`, `ehegNurAngemessenesIstGesetzlich`

namespace AustrianLawLean.EheG.UnterhaltAndereGruende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.UnterhaltBemessung (Angehoeriger billigBefreit)

/-- § 69 Abs 1: Gelten §§ 66 und 67 entsprechend? `gruende`: die Gründe, aus denen geschieden wurde (nur §§ 50 und 52, vor dem 1.
    Juli 2018 §§ 50 bis 53, und keiner sonst: „allein“); `schuldausspruch`: das Urteil enthält einen.
    * @key 10001871/p69/abs1 -/
def gelten6667 (schriftsatz : Datum) (gruende : List Nat) (schuldausspruch : Bool) : Bool :=
  let zulaessig : List Nat := if Geltung.verfahren2018 schriftsatz then [50, 52] else [50, 51, 52, 53]
  !gruende.isEmpty && gruende.all (fun g => zulaessig.contains g) && schuldausspruch

/-- § 69 Abs 2 Satz 1: Gilt für den beklagten Ehegatten auch nach der Scheidung § 94 ABGB? Bei Scheidung nach § 55 mit dem
    Ausspruch nach § 61 Abs 3; nicht, wenn das Urteil auf der früheren Fassung des § 55 beruht (Art XXIII § 3 Abs 4 BGBl 280/1978).
    `false` heißt dann nur, dass die Fassung 1978 nicht gilt; was das bisherige Recht gibt, sagen die Folgefunktionen nicht.
    * @key 10001871/p69/abs2/satz1 -/
def gilt94 (nach55 ausspruch613 beklagter urteilAlt55 : Bool) : Bool :=
  nach55 && ausspruch613 && beklagter && !urteilAlt55

/-- § 69 Abs 2 Satz 2: Der Unterhalt nach § 94 ABGB samt den Beiträgen zur freiwilligen gesetzlichen Krankenversicherung des
    beklagten Ehegatten (Monatsbeträge in Cent). `none` auch bei einem Urteil nach altem § 55 (`urteilAlt55`): § 69 in der
    Fassung 1978 gilt dann nicht (Art XXIII § 3 Abs 4 BGBl 280/1978), das bisherige Recht ist nicht gelesen.
    * @key 10001871/p69/abs2/satz2 -/
def unterhalt94MitBeitraegen (urteilAlt55 gilt : Bool) (unterhalt94 beitraege : Option Nat) : Option Nat :=
  if urteilAlt55 then none
  else if !gilt then some 0
  else unterhalt94.bind (fun u => beitraege.map (u + ·))

/-- § 69 Abs 2 Satz 3: Ist die Unterhaltspflicht für diese Person bei der Bemessung zu berücksichtigen? Ein neuer Ehegatte oder
    eingetragener Partner nur, wenn es aus Gründen der Billigkeit geboten ist. Bei einem Urteil nach altem § 55 `offen`
    (Art XXIII § 3 Abs 4 BGBl 280/1978).
    * @key 10001871/p69/abs2/satz3 -/
def beiBemessung69 (urteilAlt55 : Bool) (a : Angehoeriger) (billigGeboten : Wertung) : Wertung :=
  if urteilAlt55 then .offen else
  match a with
  | .neuerEhegatte => billigGeboten
  | .eingetragenerPartner => billigGeboten
  | _ => .ja

/-- § 69 Abs 3: Enthält das Urteil keinen Schuldausspruch, schuldet Unterhalt, wer die Scheidung verlangt hat, wenn und soweit
    es billig ist; ganz befreit nach § 67 Abs 2 (Gefährdung und Vermögensstamm). Bei einem Urteil nach altem § 55 `none`
    (Art XXIII § 3 Abs 4 BGBl 280/1978: das bisherige Recht ist nicht gelesen).
    * @key 10001871/p69/abs3/satz1
    * @key 10001871/p69/abs3/satz2 -/
def unterhaltOhneSchuld (urteilAlt55 schuldausspruch verlangtVomPflichtigen : Bool) (billig : Option Nat)
    (gefaehrdet stamm : Wertung) : Option Nat :=
  if urteilAlt55 then none
  else if schuldausspruch || !verlangtVomPflichtigen then some 0
  else billigBefreit billig gefaehrdet stamm

/-- § 69a Abs 1: Der Teil des nach § 55a Abs 2 vereinbarten Unterhalts, der einem gesetzlichen gleichsteht (soweit angemessen).
    * @key 10001871/p69a/abs1 -/
def gesetzlicherTeil (vereinbart angemessen : Nat) : Nat := Nat.min vereinbart angemessen

/-- Der darüber hinausgehende Teil ist rein vertraglich (RS0057522 zu § 80).
    * @key 10001871/p69a/abs1 -/
def vertraglicherTeil (vereinbart angemessen : Nat) : Nat := vereinbart - angemessen

/-- § 69a Abs 2: Ohne wirksame Vereinbarung bei einvernehmlicher Scheidung Unterhalt nach Billigkeit; § 67 Abs 2 gilt
    entsprechend. `schluss`: Schluss der mündlichen Verhandlung erster Instanz; vor dem 1. Jänner 2000 gab es den Absatz nicht
    und eine Übergangsregel fehlt (`none`, außer null).
    * @key 10001871/p69a/abs2 -/
def unterhaltOhneVereinbarung (schluss : Datum) (vereinbarungWirksam : Wertung) (billig : Option Nat)
    (gefaehrdet stamm : Wertung) : Option Nat :=
  let ohne : Option Nat := billigBefreit billig gefaehrdet stamm
  let neu : Option Nat := match vereinbarungWirksam with
    | .ja => some 0
    | .nein => ohne
    | .offen => if ohne = some 0 then some 0 else none
  if Geltung.unterhalt1999 schluss || neu = some 0 then neu else none

/-- Die Grundsatzregel gilt nur, wenn allein die genannten Gründe zur Scheidung geführt haben und ein Schuldausspruch da ist;
    vor dem 1. Juli 2018 zählt auch § 51. -/
theorem ehegAlleinAus50Und52 :
    gelten6667 ⟨2020, 1, 1⟩ [50] true = true ∧ gelten6667 ⟨2020, 1, 1⟩ [50, 52] true = true ∧
    gelten6667 ⟨2020, 1, 1⟩ [52] false = false ∧ gelten6667 ⟨2020, 1, 1⟩ [50, 49] true = false ∧
    gelten6667 ⟨2020, 1, 1⟩ [51] true = false ∧ gelten6667 ⟨2018, 6, 30⟩ [51] true = true ∧
    gelten6667 ⟨2020, 1, 1⟩ [] true = false ∧
    gelten6667 ⟨2018, 6, 30⟩ [50] true = true ∧ gelten6667 ⟨2018, 6, 30⟩ [52] true = true ∧
    gelten6667 ⟨2018, 6, 30⟩ [53] true = true ∧ gelten6667 ⟨2018, 6, 30⟩ [49] true = false ∧
    gelten6667 ⟨2018, 6, 30⟩ [54] true = false ∧ gelten6667 ⟨2020, 1, 1⟩ [53] true = false ∧
    gelten6667 ⟨2020, 1, 1⟩ [49] true = false := by decide

/-- § 94 ABGB gilt nur für den beklagten Ehegatten mit Ausspruch nach § 61 Abs 3, nicht bei einem Urteil nach altem § 55. -/
theorem ehegAltes55KeinUnterhaltNach94 :
    gilt94 true true true false = true ∧ gilt94 true true true true = false ∧ gilt94 true false true false = false ∧
    gilt94 true true false false = false ∧ gilt94 false true true false = false ∧
    unterhalt94MitBeitraegen false true (some 90000) (some 8000) = some 98000 ∧ unterhalt94MitBeitraegen false true (some 90000) none = none ∧
    unterhalt94MitBeitraegen false false (some 90000) (some 8000) = some 0 ∧
    unterhalt94MitBeitraegen true false (some 90000) (some 8000) = none ∧
    unterhalt94MitBeitraegen true true (some 90000) (some 8000) = none := by decide

/-- Neue Ehegatten zählen nur, wenn die Billigkeit es gebietet; Kinder immer. -/
theorem ehegNeuerEhegatteNurAusBilligkeit :
    beiBemessung69 false .neuerEhegatte .nein = .nein ∧ beiBemessung69 false .eingetragenerPartner .ja = .ja ∧
    beiBemessung69 false .neuerEhegatte .offen = .offen ∧ beiBemessung69 false (.kind true false) .nein = .ja ∧
    beiBemessung69 false .sonstige .nein = .ja ∧
    beiBemessung69 true (.kind true false) .ja = .offen ∧ beiBemessung69 true .neuerEhegatte .nein = .offen := by decide

/-- Ohne Schuldausspruch zahlt nur, wer die Scheidung verlangt hat. -/
theorem ehegBilligkeitNurVomVerlangenden :
    unterhaltOhneSchuld false false true (some 30000) .nein .nein = some 30000 ∧
    unterhaltOhneSchuld false false false (some 30000) .nein .nein = some 0 ∧
    unterhaltOhneSchuld false true true (some 30000) .nein .nein = some 0 ∧
    unterhaltOhneSchuld false false true (some 30000) .ja .ja = some 0 ∧
    unterhaltOhneSchuld false false true (some 30000) .ja .offen = none ∧
    unterhaltOhneSchuld false false true none .nein .nein = none ∧
    unterhaltOhneSchuld false false true (some 0) .ja .offen = some 0 ∧ unterhaltOhneSchuld false false true (some 1) .ja .offen = none ∧
    unterhaltOhneSchuld false false true none .ja .offen = none ∧
    unterhaltOhneSchuld true false true (some 30000) .nein .nein = none ∧
    unterhaltOhneSchuld true true true (some 30000) .nein .nein = none := by decide

/-- Der vereinbarte Unterhalt steht nur bis zur Angemessenheit dem gesetzlichen gleich. -/
theorem ehegNurAngemessenesIstGesetzlich (v a : Nat) : gesetzlicherTeil v a + vertraglicherTeil v a = v := by
  simp [gesetzlicherTeil, vertraglicherTeil, Nat.min_def]; split <;> omega

/-- Ohne wirksame Vereinbarung Billigkeit, mit wirksamer nichts aus § 69a Abs 2. -/
theorem ehegBilligkeitOhneVereinbarung :
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .nein (some 40000) .nein .nein = some 40000 ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .ja (some 40000) .nein .nein = some 0 ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .offen (some 40000) .nein .nein = none ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .nein (some 40000) .ja .ja = some 0 ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .offen (some 0) .nein .nein = some 0 ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .offen (some 1) .nein .nein = none ∧ unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .offen none .nein .nein = none ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .nein (some 0) .ja .offen = some 0 ∧ unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .nein (some 1) .ja .offen = none ∧
    unterhaltOhneVereinbarung ⟨2020, 1, 1⟩ .nein none .ja .offen = none ∧
    unterhaltOhneVereinbarung ⟨1999, 12, 31⟩ .nein (some 40000) .nein .nein = none ∧
    unterhaltOhneVereinbarung ⟨2000, 1, 1⟩ .nein (some 40000) .nein .nein = some 40000 ∧
    unterhaltOhneVereinbarung ⟨1999, 12, 31⟩ .ja (some 40000) .nein .nein = some 0 ∧
    unterhaltOhneVereinbarung ⟨1999, 12, 31⟩ .nein (some 0) .nein .nein = some 0 := by decide

end AustrianLawLean.EheG.UnterhaltAndereGruende
