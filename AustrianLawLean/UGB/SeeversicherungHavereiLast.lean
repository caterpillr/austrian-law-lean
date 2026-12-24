import AustrianLawLean.UGB.HavereiSicherheitDispache
import AustrianLawLean.UGB.SeeversicherungAbrechnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Seeversicherung und Haverei: was der Versicherer trägt, Dispache, Anfechtung und Ausfall (§§ 834 bis 839 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 834 (`NOR12022371`), § 835 (`NOR12022372`), § 836 (`NOR12022373`), § 837 (`NOR12022374`), § 838 (`NOR12022375`), § 839 (`NOR12022376`).

Weiter zitiert (nicht Gegenstand dieses Moduls), in den geltenden Fassungen: § 635 (`NOR12022169`), § 732 (`NOR12022269`), § 819 (`NOR12022356`), § 840 (`NOR12022377`), § 843 (`NOR12022380`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt, Sechster Titel. Laut RIS in Kraft seit 1. März 1939 (je eine Fassung). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Haverei in Kürze.** ‚Große Haverei‘ ist ein absichtlich zur Rettung von Schiff und Ladung herbeigeführter Schaden, den alle Beteiligten anteilig tragen; ‚besondere Haverei‘ ist jeder andere Schaden, den der Betroffene selbst trägt. Die ‚Dispache‘ ist die Abrechnung, wer wie viel zahlt. Die Grundsätze stehen in HavereiEinordnung, HavereiVerteilung und HavereiSicherheitDispache.

**Lesarten.**
* § 835 Abs 1 Satz 2 sagt, der Versicherer hafte für den ganzen Betrag ohne Rücksicht auf den Versicherungswert. Ob die Versicherungssumme des § 840 Abs 1 und bei Unterversicherung das Verhältnis des § 843 ihn trotzdem kürzen, sagt der Satz nicht; das Modell gibt den kleineren und den größeren Betrag (`SeeversicherungAbrechnung.eigenschaden835`). Bei voller Versicherung und einem Betrag bis zur Summe ist er fest.
* § 835 Abs 1 Satz 1 mit § 837 Abs 1: Weicht die Dispache vom Recht am Ort der Aufmachung zum Nachteil des Versicherten ab und kann der Versicherer sie deshalb nach § 837 Abs 1 nicht anfechten, bleibt sie maßgebend (`anspruch835Cent`). Die Anfechtung nach § 837 Abs 3 bleibt daneben (`anfechtung837`).
* § 838: Ist der Rechtsweg gangbar und nicht beschritten, ist die Vergütung nicht ‚auch im Rechtswege‘ ausgefallen; der Versicherer haftet dann noch nicht.

Zitate:
* **§ 834 UGB:**
  * § 834 Satz 1: „Dem Versicherer fallen zur Last:“
  * § 834 Z 1: „die Beiträge zur großen Haverei mit Einschluß derjenigen, welche der Versicherte selbst wegen eines von ihm erlittenen Schadens zu tragen hat; die in Gemäßheit der §§ 635, 732 nach den Grundsätzen der großen Haverei zu beurteilenden Beiträge werden den Beiträgen zur großen Haverei gleichgeachtet;“
  * § 834 Z 2: „die Aufopferungen, welche zur großen Haverei gehören würden, wenn das Schiff Güter, und zwar andere als Güter des Reeders, an Bord gehabt hätte;“
  * § 834 Z 3: „die sonstigen zur Rettung sowie zur Abwendung größerer Nachteile notwendig oder zweckmäßig aufgewendeten Kosten (§ 819), selbst wenn die ergriffenen Maßregeln erfolglos geblieben sind;“
  * § 834 Z 4: „die zur Ermittelung und Feststellung des dem Versicherer zur Last fallenden Schadens erforderlichen Kosten, insbesondere die Kosten der Besichtigung, der Abschätzung, des Verkaufs und der Anfertigung der Dispache.“
* **§ 835 UGB:**
  * § 835 Abs 1 Satz 1: „In Ansehung der Beiträge zur großen Haverei und der nach den Grundsätzen der großen Haverei zu beurteilenden Beiträge bestimmen sich die Verpflichtungen des Versicherers nach der am gehörigen Orte im Inland oder im Ausland, im Einklange mit dem am Orte der Aufmachung geltenden Rechte aufgemachten Dispache.“
  * § 835 Abs 1 Satz 2: „Insbesondere ist der Versicherte, der einen zur großen Haverei gehörenden Schaden erlitten hat, nicht berechtigt, von dem Versicherer mehr als den Betrag zu fordern, zu welchem der Schaden in der Dispache berechnet ist; andererseits haftet der Versicherer für diesen ganzen Betrag, ohne daß namentlich der Versicherungswert maßgebend ist.“
  * § 835 Abs 2: „Auch kann der Versicherte, wenn der Schaden nach dem am Orte der Aufmachung geltenden Rechte als große Haverei nicht anzusehen ist, den Ersatz des Schadens von dem Versicherer nicht aus dem Grunde fordern, weil der Schaden nach einem anderen Rechte, insbesondere nach dem Rechte des Versicherungsorts, große Haverei sei.“
* **§ 836 UGB:**
  * § 836: „Der Versicherer haftet jedoch für die im § 835 erwähnten Beiträge nicht, soweit sie sich auf einen Unfall gründen, für den der Versicherer nach dem Versicherungsvertrage nicht haftet.“
* **§ 837 UGB:**
  * § 837 Abs 1: „Ist die Dispache von einer durch Gesetz oder Gebrauch dazu berufenen Person aufgemacht worden, so kann der Versicherer sie wegen Nichtübereinstimmung mit dem am Orte der Aufmachung geltenden Rechte und der dadurch bewirkten Benachteiligung des Versicherten nicht anfechten, es sei denn, daß der Versicherte durch mangelhafte Wahrnehmung seiner Rechte die Benachteiligung verschuldet hat.“
  * § 837 Abs 2: „Dem Versicherten liegt jedoch ob, die Ansprüche gegen die zu seinem Nachteile Begünstigten dem Versicherer abzutreten.“
  * § 837 Abs 3: „Dagegen ist der Versicherer befugt, in allen Fällen die Dispache dem Versicherten gegenüber insoweit anzufechten, als ein von dem Versicherten selbst erlittener Schaden, für den ihm nach dem am Orte der Aufmachung der Dispache geltenden Rechte eine Vergütung nicht gebührt hätte, gleichwohl als große Haverei behandelt worden ist.“
* **§ 838 UGB:**
  * § 838: „Wegen eines von dem Versicherten erlittenen, zur großen Haverei gehörenden oder nach den Grundsätzen der letzteren zu beurteilenden Schadens haftet der Versicherer, wenn die Einleitung des die Feststellung und Verteilung des Schadens bezweckenden ordnungsmäßigen Verfahrens stattgefunden hat, in Ansehung der Beiträge, welche dem Versicherten zu entrichten sind, nur insoweit, als der Versicherte die ihm gebührende Vergütung auch im Rechtswege, sofern er diesen füglich betreten konnte, nicht erhalten hat.“
* **§ 839 UGB:**
  * § 839: „Ist die Einleitung des Verfahrens ohne Verschulden des Versicherten unterblieben, so kann er den Versicherer wegen des ganzen Schadens nach Maßgabe des Versicherungsvertrags unmittelbar in Anspruch nehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): Justiz-Rechtssätze je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen 815 bis 849; Treffer nur zu ‚HGB §821‘ (zwei Rechtssätze aus 7Ob16/91). Wortsuchen in Rechtssätzen und Entscheidungstexten von Justiz, VwGH und VfGH: ‚Seeversicherung‘ (Justiz 0 Rechtssätze, 2 Entscheidungstexte: 6Ob590/88 und 1Ob517/52), ‚Transportversicherung Seegefahr‘ (1 Entscheidungstext, 7Ob116/17k), ‚Dispache‘ (1 Entscheidungstext, 7Ob42/88), ‚Kriegsklausel‘ (3 Justiz-Rechtssätze, 2 Entscheidungstexte); ‚große Haverei‘, ‚besondere Haverei‘, ‚Haverei UND Versicherer‘, ‚Franchise UND Seeversicherung‘, ‚Abandon UND Versicherung‘, ‚Kriegsmolest‘, ‚frei von Kriegsmolest‘ und ‚nur für Seegefahr‘: keine Treffer. VwGH und VfGH zu keinem dieser Suchworte.

Zu den Paragraphen dieses Moduls ergab sich nichts Einschlägiges. 7Ob42/88 (15. Dezember 1988) nennt eine Dispache in Versicherungsbedingungen für die Binnentransportversicherung (AÖB 1965) und betrifft die Seeversicherung nicht.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 837 Abs 1 sagt nicht, auf welchen Betrag die Dispache bei einer zulässigen Anfechtung berichtigt wird.
* § 839 nennt nur das Unterbleiben ohne Verschulden des Versicherten; bei Verschulden sagt er nichts.

## Befunde

* **Befund:** Der Versicherer trägt die Beiträge zur großen Haverei, gleichgestellte Verluste, Aufopferungen, notwendige oder zweckmäßige Rettungskosten auch ohne Erfolg und die Kosten der Feststellung (`traegt_834`).
* **Befund:** Die Abrechnung (‚Dispache‘) legt fest, was der Versicherte höchstens verlangen kann, auch wenn das über dem Versicherungswert liegt; bei zu niedriger Versicherung ist offen, ob er nur den Anteil bekommt. Kann der Versicherer eine fehlerhafte Abrechnung nicht anfechten, gilt sie (`dispache_835`, `dispache_bleibt_837`).
* **Befund:** Der Versicherer kann eine Abrechnung nur in engen Fällen angreifen, etwa wenn ein eigener Schaden des Versicherten zu Unrecht als große Haverei behandelt wurde (`anfechtung_837`).
* **Befund:** Bei einem eigenen Havereischaden zahlt der Versicherer nach dem ordnungsgemäßen Verfahren nur den Ausfall; unterblieb das Verfahren ohne Schuld des Versicherten, direkt den ganzen Schaden (`ausfall_838`, `unmittelbar_839`).

## Nicht modelliert

* Das für die Dispache geltende Recht und die zur Aufmachung berufene Person (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 834 bis 839 UGB (Seeversicherung: Haverei, Dispache, Anfechtung, Ausfall) | `traegt_834`, `dispache_835`, `dispache_bleibt_837`, `anfechtung_837`, `ausfall_838`, `unmittelbar_839`

namespace AustrianLawLean.UGB.SeeversicherungHavereiLast

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Was dem Versicherer zur Last fällt (§ 834) -/

/-- Die Posten des § 834. -/
inductive Posten834 where
  /-- Z 1: Beiträge zur großen Haverei, auch die der Versicherte wegen eines eigenen Schadens trägt. -/
  | beitragGrosseHaverei (wegenEigenenSchadens : Bool)
  /-- Z 1: Beiträge nach § 635 (Aufenthaltskosten). -/
  | beitrag635
  /-- Z 1: Beiträge nach § 732; `nachGrundsaetzen`: `HavereiSicherheitDispache.nachHavereiGrundsaetzenZuTragen`. -/
  | beitrag732 (nachGrundsaetzen : Wertung)
  /-- Z 2: Aufopferung, die große Haverei wäre, wären andere Güter als die des Reeders an Bord gewesen. -/
  | aufopferungOhneLadung (waereGrosse : Wertung)
  /-- Z 3: Kosten der Rettung und Abwendung größerer Nachteile (§ 819). -/
  | rettungskosten (notwendig zweckmaessig : Wertung) (erfolgreich : Bool)
  /-- Z 4: Kosten der Ermittlung und Feststellung des Schadens (Besichtigung, Abschätzung, Verkauf, Dispache). -/
  | ermittlungskosten (erforderlich : Wertung)
  deriving DecidableEq, Repr

/-- § 834: Fällt der Posten dem Versicherer zur Last? Die Aufzählung nennt, was er trägt; was sie nicht nennt, ist offen. Der Erfolg der Rettung ist gleichgültig.

@key 10001702/p834/t1/satz1
@key 10001702/p834/z1
@key 10001702/p834/z2
@key 10001702/p834/z3
@key 10001702/p834/z4 -/
def traegt834 : Posten834 → Wertung
  | .beitragGrosseHaverei _ | .beitrag635 => .ja
  | .beitrag732 w | .aufopferungOhneLadung w => if w = .ja then .ja else .offen
  | .rettungskosten n z _ => if Wertung.oder n z = .ja then .ja else .offen
  | .ermittlungskosten e => if e = .ja then .ja else .offen

/-! ## Anfechtung der Dispache (§ 837) -/

/-- Worauf der Versicherer die Anfechtung stützt. -/
inductive Grund837 where
  /-- Abs 1: Die Dispache weicht vom Recht am Ort der Aufmachung ab und benachteiligt den Versicherten; `verschuldetVomVersicherten`: durch mangelhafte Wahrnehmung seiner Rechte. -/
  | abweichungZumNachteil (verschuldetVomVersicherten : Wertung)
  /-- Abs 3: Ein eigener Schaden des Versicherten, für den ihm nach diesem Recht keine Vergütung gebührt hätte, wurde als große Haverei behandelt; Betrag in Cent. -/
  | eigenerSchadenZuUnrechtGrosse (betragCent : Nat)
  deriving DecidableEq, Repr

/-- Das Ergebnis der Anfechtungsprüfung. -/
structure Anfechtung837 where
  kann : Wertung
  insoweitCent : Option Nat
  /-- Abs 2: Abtretung der Ansprüche gegen die zum Nachteil des Versicherten Begünstigten. -/
  abtretungGeschuldet : Wertung
  deriving DecidableEq, Repr

/-- § 837: Wurde die Dispache von einer berufenen Person aufgemacht, kann der Versicherer sie nicht wegen Abweichung und Benachteiligung anfechten, außer der Versicherte hat diese verschuldet (Abs 1); dann hat der Versicherte die Ansprüche gegen die Begünstigten abzutreten (Abs 2). Wegen eines zu Unrecht als große Haverei behandelten eigenen Schadens kann er immer anfechten (Abs 3).

@key 10001702/p837/abs1
@key 10001702/p837/abs2
@key 10001702/p837/abs3 -/
def anfechtung837 (vonBerufenerPerson : Wertung) : Grund837 → Anfechtung837
  | .eigenerSchadenZuUnrechtGrosse b => ⟨.ja, some b, .offen⟩
  | .abweichungZumNachteil v =>
    if vonBerufenerPerson = .ja then
      match v with
      | .ja => ⟨.ja, none, .offen⟩
      | .nein => ⟨.nein, some 0, .ja⟩
      | .offen => ⟨.offen, none, .offen⟩
    else ⟨.offen, none, .offen⟩

/-! ## Die Dispache (§§ 835, 836) -/

/-- Ergebnis des § 835 Abs 1. -/
inductive Anspruch835 where
  /-- Höchstens dieser Betrag. -/
  | bis (cent : Nat)
  /-- Die Dispache ist nicht am gehörigen Ort oder nicht nach dem dortigen Recht aufgemacht und angreifbar: der Absatz bindet nicht. -/
  | keineBindung
  | offen
  deriving DecidableEq, Repr

/-- § 835 Abs 1 mit § 837 Abs 1: Nach der am gehörigen Ort und nach dem dort geltenden Recht aufgemachten Dispache bestimmt sich die Verpflichtung. Weicht sie zum Nachteil des Versicherten ab, kann der Versicherer sie aber nach § 837 Abs 1 nicht anfechten, bleibt sie maßgebend. Der Versicherte kann für seinen eigenen Havereischaden nicht mehr verlangen als den dort berechneten Betrag; für diesen ganzen Betrag haftet der Versicherer, ohne Rücksicht auf den Versicherungswert. Zu den Grenzen der §§ 840, 843 siehe `SeeversicherungAbrechnung.eigenschaden835`.

`benachteiligtVersicherten`, `vonBerufenerPerson`, `verschuldetVomVersicherten`: die Voraussetzungen des § 837 Abs 1; ohne Abweichung vom Recht ohne Bedeutung.

@key 10001702/p835/abs1/satz1
@key 10001702/p835/abs1/satz2 -/
def anspruch835Cent (amGehoerigenOrt nachRechtDerAufmachung benachteiligtVersicherten vonBerufenerPerson verschuldetVomVersicherten : Wertung)
    (forderungCent dispacheCent : Nat) : Anspruch835 :=
  let unanfechtbar := Wertung.und benachteiligtVersicherten
    (anfechtung837 vonBerufenerPerson (.abweichungZumNachteil verschuldetVomVersicherten)).kann.nicht
  match Wertung.und amGehoerigenOrt (Wertung.oder nachRechtDerAufmachung unanfechtbar) with
  | .ja => .bis (min forderungCent dispacheCent)
  | .nein => .keineBindung
  | .offen => .offen

/-- Was der Versicherer für den eigenen Havereischaden nach der Dispache zahlt, mit den Grenzen der §§ 840, 843 (kleinerer und größerer Betrag). ‚none‘: keine bindende Dispache oder offen.

@key 10001702/p835/abs1/satz2 -/
def haftung835Cent (a : Anspruch835) (summeCent wertCent : Nat) : Option SeeversicherungEntschaedigung.Spanne :=
  match a with
  | .bis x => some (SeeversicherungAbrechnung.eigenschaden835 summeCent wertCent x)
  | .keineBindung | .offen => none

/-- § 835 Abs 2: Kann der Ersatz auf die große Haverei nach einem anderen Recht (etwa dem des Versicherungsorts) gestützt werden? Ist es nach dem Recht am Ort der Aufmachung keine große Haverei, nein, was immer das andere Recht sagt; sonst sagt der Absatz nichts.

@key 10001702/p835/abs2 -/
def anderesRechtHilft835 (grosseNachRechtDerAufmachung _grosseNachAnderemRecht : Wertung) : Wertung :=
  if grosseNachRechtDerAufmachung = .nein then .nein else .offen

/-- § 836: Für die Beiträge des § 835 haftet der Versicherer nicht, soweit sie sich auf einen Unfall gründen, für den er nach dem Vertrag nicht haftet.

@key 10001702/p836/t1 -/
def beitragNach836Cent (beitragCent ausNichtGetragenemUnfallCent : Nat) : Nat := beitragCent - ausNichtGetragenemUnfallCent

/-! ## Eigener Havereischaden (§§ 838, 839) -/

/-- § 838: Wurde das Verfahren eingeleitet (sonst ‚none‘: § 839), haftet der Versicherer für die Beiträge an den Versicherten nur, soweit dieser seine Vergütung auch im Rechtsweg (sofern er ihn füglich betreten konnte) nicht erhalten hat. `gebuehrtCent` und `erhaltenCent`: die dem Versicherten gebührende und die erhaltene Vergütung.

@key 10001702/p838/t1 -/
def ausfall838Cent (verfahrenEingeleitet : Bool) (rechtswegFueglich : Wertung) (rechtswegBeschritten : Bool) (gebuehrtCent erhaltenCent : Nat) : Option Nat :=
  let rest := gebuehrtCent - erhaltenCent
  if !verfahrenEingeleitet then none
  else if rechtswegBeschritten then some rest
  else match rechtswegFueglich with
    | .nein => some rest
    | .ja => some 0
    | .offen => if rest = 0 then some 0 else none

/-- Ergebnis des § 839. -/
inductive Unmittelbar839 where
  /-- Unmittelbarer Anspruch auf den ganzen Schaden nach dem Vertrag. -/
  | anspruch (cent : Nat)
  /-- Das Verfahren wurde eingeleitet: es gilt § 838. -/
  | verfahrenNachParagraph838
  /-- Unterbliebenes Verfahren durch Verschulden des Versicherten: dafür sagt § 839 nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 839: Unterblieb die Einleitung des Verfahrens ohne Verschulden des Versicherten, kann er den ganzen Schaden nach dem Vertrag unmittelbar fordern.

@key 10001702/p839/t1 -/
def unmittelbar839 (verfahrenEingeleitet : Bool) (versichertenVerschulden : Wertung) (schadenCent : Nat) : Unmittelbar839 :=
  if verfahrenEingeleitet then .verfahrenNachParagraph838
  else match versichertenVerschulden with
    | .nein => .anspruch schadenCent
    | .ja => .nichtGeregelt
    | .offen => .offen

/-! ## Sätze -/

/-- **Befund (§ 834):** Die Posten; die gleichgestellten Verluste des § 732 nach `HavereiSicherheitDispache`; Rettungskosten auch erfolglos. -/
theorem traegt_834 :
    traegt834 (.beitragGrosseHaverei true) = .ja ∧ traegt834 (.beitragGrosseHaverei false) = .ja ∧ traegt834 .beitrag635 = .ja ∧
      traegt834 (.beitrag732 (HavereiSicherheitDispache.nachHavereiGrundsaetzenZuTragen .ja .ja .ja)) = .ja ∧
      traegt834 (.beitrag732 (HavereiSicherheitDispache.nachHavereiGrundsaetzenZuTragen .ja .nein .ja)) = .offen ∧
      traegt834 (.aufopferungOhneLadung .ja) = .ja ∧ traegt834 (.aufopferungOhneLadung .offen) = .offen ∧
      traegt834 (.rettungskosten .ja .nein false) = .ja ∧ traegt834 (.rettungskosten .nein .ja false) = .ja ∧
      traegt834 (.rettungskosten .nein .nein true) = .offen ∧ traegt834 (.ermittlungskosten .ja) = .ja ∧
      traegt834 (.ermittlungskosten .nein) = .offen := by decide

/-- **Befund (§ 834 Z 1):** Auch die Beiträge wegen eines eigenen Schadens. -/
theorem eigener_beitrag_834 :
    traegt834 (.beitragGrosseHaverei true) = traegt834 (.beitragGrosseHaverei false) ∧ traegt834 (.beitragGrosseHaverei true) = .ja :=
  ⟨rfl, rfl⟩

/-- **Befund (§ 834 Z 3):** Der Erfolg ist unerheblich. -/
theorem erfolg_unerheblich_834 (n z : Wertung) :
    traegt834 (.rettungskosten n z true) = traegt834 (.rettungskosten n z false) ∧ traegt834 (.rettungskosten .ja .nein false) = .ja :=
  ⟨rfl, rfl⟩

/-- **Befund (§ 835 Abs 1):** Der Dispachebetrag, auch über dem Versicherungswert; mehr nicht. Bei Unterversicherung oder über der Summe gibt es einen kleineren und einen größeren Betrag, sonst einen festen. -/
theorem dispache_835 :
    anspruch835Cent .ja .ja .nein .ja .nein 2000 1500 = .bis 1500 ∧ anspruch835Cent .ja .ja .ja .nein .ja 1000 1500 = .bis 1000 ∧
      anspruch835Cent .nein .ja .nein .ja .nein 2000 1500 = .keineBindung ∧ anspruch835Cent .ja .offen .nein .ja .nein 2000 1500 = .offen ∧
      anspruch835Cent .ja .nein .nein .ja .nein 2000 1500 = .keineBindung ∧ anspruch835Cent .ja .nein .ja .ja .nein 2000 1500 = .bis 1500 ∧
      anspruch835Cent .ja .nein .ja .ja .ja 2000 1500 = .keineBindung ∧ anspruch835Cent .ja .nein .offen .ja .ja 2000 1500 = .keineBindung ∧
      anspruch835Cent .ja .nein .offen .ja .nein 2000 1500 = .offen ∧ anspruch835Cent .ja .nein .ja .nein .nein 2000 1500 = .offen ∧
      anspruch835Cent .ja .offen .ja .ja .nein 2000 1500 = .bis 1500 ∧ anspruch835Cent .offen .ja .nein .ja .nein 2000 1500 = .offen ∧
      haftung835Cent (.bis 3000) 5000 10000 = some ⟨1500, 3000⟩ ∧ haftung835Cent (.bis 3000) 10000 10000 = some ⟨3000, 3000⟩ ∧
      haftung835Cent (.bis 1500) 1000 1000 = some ⟨1000, 1500⟩ ∧ haftung835Cent (.bis 800) 1000 1000 = some ⟨800, 800⟩ ∧
      haftung835Cent .keineBindung 1000 1000 = none ∧ haftung835Cent .offen 1000 1000 = none := by decide

/-- **Befund (§§ 835, 837 Abs 1):** Ist die Anfechtung wegen der benachteiligenden Abweichung ausgeschlossen, bleibt die Dispache maßgebend. -/
theorem dispache_bleibt_837 (berufen verschuldet : Wertung) (f d : Nat)
    (h : (anfechtung837 berufen (.abweichungZumNachteil verschuldet)).kann = .nein) :
    anspruch835Cent .ja .nein .ja berufen verschuldet f d = .bis (min f d) := by
  simp [anspruch835Cent, h, Wertung.nicht, Wertung.und, Wertung.oder]

/-- **Befund (§ 835 Abs 1 Satz 2):** Nie mehr als der in der Dispache berechnete Betrag. -/
theorem nie_mehr_als_dispache_835 (a b c e g : Wertung) (f d x : Nat) (h : anspruch835Cent a b c e g f d = .bis x) : x ≤ d ∧ x ≤ f := by
  unfold anspruch835Cent at h
  simp only at h
  split at h
  · simp at h; omega
  · simp at h
  · simp at h

/-- **Befund (§ 835 Abs 2):** Ein anderes Recht hilft nicht. -/
theorem anderes_recht_835 (w : Wertung) : anderesRechtHilft835 .nein w = .nein ∧ anderesRechtHilft835 .ja w = .offen := ⟨rfl, rfl⟩

/-- **Befund (§ 836):** Soweit der Unfall nicht getragen ist, entfällt der Beitrag. -/
theorem beitraege_836 : beitragNach836Cent 1000 400 = 600 ∧ beitragNach836Cent 1000 1000 = 0 ∧ beitragNach836Cent 1000 0 = 1000 := by decide

/-- **Befund (§ 837):** Ausschluss, Ausnahme, Abtretung; Abs 3 in allen Fällen. -/
theorem anfechtung_837 :
    anfechtung837 .ja (.abweichungZumNachteil .nein) = ⟨.nein, some 0, .ja⟩ ∧
      anfechtung837 .ja (.abweichungZumNachteil .ja) = ⟨.ja, none, .offen⟩ ∧
      anfechtung837 .ja (.abweichungZumNachteil .offen) = ⟨.offen, none, .offen⟩ ∧
      anfechtung837 .nein (.abweichungZumNachteil .nein) = ⟨.offen, none, .offen⟩ ∧
      anfechtung837 .ja (.eigenerSchadenZuUnrechtGrosse 70) = ⟨.ja, some 70, .offen⟩ ∧
      anfechtung837 .nein (.eigenerSchadenZuUnrechtGrosse 70) = ⟨.ja, some 70, .offen⟩ := by decide

/-- **Befund (§ 838):** Nur der Ausfall, auch nach dem Rechtsweg. -/
theorem ausfall_838 :
    ausfall838Cent true .ja true 1000 700 = some 300 ∧ ausfall838Cent true .ja false 1000 700 = some 0 ∧
      ausfall838Cent true .nein false 1000 700 = some 300 ∧ ausfall838Cent true .offen false 1000 700 = none ∧
      ausfall838Cent true .offen false 1000 1000 = some 0 ∧ ausfall838Cent true .offen true 1000 700 = some 300 ∧
      ausfall838Cent true .nein false 1000 1200 = some 0 ∧ ausfall838Cent false .nein false 1000 700 = none := by decide

/-- **Befund (§ 838):** Nie mehr als die gebührende Vergütung. -/
theorem ausfall_hoechstens_838 (v : Bool) (w : Wertung) (b : Bool) (g e x : Nat) (h : ausfall838Cent v w b g e = some x) : x ≤ g := by
  unfold ausfall838Cent at h
  cases v with
  | false => simp at h
  | true =>
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
  split at h
  · simp at h; omega
  · cases w with
    | ja => simp at h; omega
    | nein => simp at h; omega
    | offen =>
      simp only at h
      split at h
      · simp at h; omega
      · simp at h

/-- **Befund (§ 839):** Ohne Verfahren und Verschulden der ganze Schaden. -/
theorem unmittelbar_839 :
    unmittelbar839 false .nein 500 = .anspruch 500 ∧ unmittelbar839 false .ja 500 = .nichtGeregelt ∧
      unmittelbar839 false .offen 500 = .offen ∧ unmittelbar839 true .nein 500 = .verfahrenNachParagraph838 := by decide

end AustrianLawLean.UGB.SeeversicherungHavereiLast
