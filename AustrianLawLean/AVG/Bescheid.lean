import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Parteistellung, Bescheid, Rechtsmittelbelehrung und Wiedereinsetzung (§§ 8, 58, 61, 71 AVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. AVG § 8 (`NOR12062994`), § 58 (`NOR12063048`),
§ 61 (`NOR40148226`), § 71 (`NOR40254634`).

Zitate:
* **§ 8 AVG:** „Personen, die eine Tätigkeit der Behörde in Anspruch nehmen oder auf die sich die
  Tätigkeit der Behörde bezieht, sind Beteiligte und, insoweit sie an der Sache vermöge eines
  Rechtsanspruches oder eines rechtlichen Interesses beteiligt sind, Parteien.“
* **§ 58 Abs 1 und 2 AVG:** „Jeder Bescheid ist ausdrücklich als solcher zu bezeichnen und hat den
  Spruch und die Rechtsmittelbelehrung zu enthalten. […] Bescheide sind zu begründen, wenn dem
  Standpunkt der Partei nicht vollinhaltlich Rechnung getragen oder über Einwendungen oder Anträge von
  Beteiligten abgesprochen wird.“
* **§ 61 Abs 1 AVG:** „Die Rechtsmittelbelehrung hat anzugeben, ob gegen den Bescheid ein Rechtsmittel
  erhoben werden kann, bejahendenfalls welchen Inhalt und welche Form dieses Rechtsmittel haben muss
  und bei welcher Behörde und innerhalb welcher Frist es einzubringen ist.“
* **§ 61 Abs 2 AVG:** „Enthält ein Bescheid keine Rechtsmittelbelehrung oder fälschlich die
  Erklärung, daß kein Rechtsmittel zulässig sei oder ist keine oder eine kürzere als die gesetzliche
  Rechtsmittelfrist angegeben, so gilt das Rechtsmittel als rechtzeitig eingebracht, wenn es innerhalb
  der gesetzlichen Frist eingebracht wurde.“
* **§ 61 Abs 3 AVG:** „Ist in dem Bescheid eine längere als die gesetzliche Frist angegeben, so gilt das
  innerhalb der angegebenen Frist eingebrachte Rechtsmittel als rechtzeitig.“
* **§ 61 Abs 4 AVG:** „Enthält der Bescheid keine oder eine unrichtige Angabe über die Behörde, bei der
  das Rechtsmittel einzubringen ist, so ist das Rechtsmittel auch dann richtig eingebracht, wenn es bei
  der Behörde, die den Bescheid erlassen hat, oder bei der angegebenen Behörde eingebracht wurde.“
* **§ 71 Abs 1 AVG:** „Gegen die Versäumung einer Frist oder einer mündlichen Verhandlung ist auf
  Antrag der Partei, die durch die Versäumung einen Rechtsnachteil erleidet, die Wiedereinsetzung in den
  vorigen Stand zu bewilligen, wenn: 1. die Partei glaubhaft macht, daß sie durch ein unvorhergesehenes
  oder unabwendbares Ereignis verhindert war, die Frist einzuhalten oder an der ganzen Verhandlung
  teilzunehmen und sie kein Verschulden oder nur ein minderer Grad des Versehens trifft, oder 2. die
  Partei die Rechtsmittelfrist versäumt hat, weil der Bescheid keine Rechtsmittelbelehrung, keine
  Rechtsmittelfrist oder fälschlich die Angabe enthält, daß kein Rechtsmittel zulässig sei.“
* **§ 71 Abs 2, 3 und 5 AVG:** „Der Antrag auf Wiedereinsetzung muß binnen zwei Wochen nach dem Wegfall
  des Hindernisses oder nach dem Zeitpunkt, in dem die Partei von der Zulässigkeit des Rechtsmittels
  Kenntnis erlangt hat, gestellt werden. (3) Im Fall der Versäumung einer Frist hat die Partei die
  versäumte Handlung gleichzeitig mit dem Wiedereinsetzungsantrag nachzuholen. […] (5) Gegen die
  Versäumung der Frist zur Stellung des Wiedereinsetzungsantrages findet keine Wiedereinsetzung in den
  vorigen Stand statt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "AVG §33" --gericht Vwgh` und `ris.py judikatur "VwGVG §7" --gericht Vwgh`
(siehe auch `AVG/Fristen.lean`, `VwGVG/Beschwerde.lean`).
* **VwGH Ra 2025/10/0162:** „Die Frage der Verspätung eines Rechtsmittels ist unabhängig von
  einem bloß anhängigen, aber noch nicht bejahend entschiedenen Wiedereinsetzungsantrag sogleich auf
  Grund der Aktenlage zu entscheiden“ (ECLI:AT:VWGH:2025:RA2025100162.L01, zu § 71 AVG, § 33 VwGVG,
  § 7 Abs 4 VwGVG). Das Modell trennt deshalb die Rechtzeitigkeit des Rechtsmittels
  (`rechtzeitig`) von der Wiedereinsetzung (`entscheide`).
* Zur Parteistellung nach § 8 AVG und zu den Begriffen „unvorhergesehen“, „unabwendbar“ und „minderer
  Grad des Versehens“ wurde keine Rechtsprechung geprüft; sie sind Parameter.

## Befunde

* **Die Belehrung nützt nur, wenn sie zu lang ist (`belehrung_nie_schaedlich`,
  `belehrung_beispiele`).** Fehlt die Rechtsmittelbelehrung, nennt sie keine oder eine kürzere Frist, gilt
  die gesetzliche Frist; nennt sie eine längere, gilt die längere. Die wirksame Frist ist also nie kürzer
  als die gesetzliche.
* **Kürzere Frist, aber kein Wiedereinsetzungsgrund (`wiedereinsetzung_grund_z2`).** § 71 Abs 1 Z 2 AVG
  nennt fehlende Belehrung, fehlende Frist und die falsche Erklärung „kein Rechtsmittel“, nicht aber eine
  zu kurz angegebene Frist; dort hilft schon § 61 Abs 2.
* **Grobes Verschulden schließt Z 1 aus, nicht Z 2 (`grobes_verschulden_schliesst_z1_aus`,
  `z2_ohne_verschuldenspruefung`).**
* **Zwei Wochen ab Wegfall des Hindernisses (Abs 2, `antrag_nach_frist_abgewiesen`):** Ein Antrag nach
  Ablauf der Frist wird nie bewilligt. **Gegen die Versäumung der Wiedereinsetzungsfrist selbst gibt es
  keine Wiedereinsetzung (Abs 5, `keine_wiedereinsetzung_gegen_wiedereinsetzungsfrist`):** Das zeigt das
  Feld `versaeumteFristIstWiedereinsetzungsfrist` des Antrags; der Antrag muss außerdem die Handlung
  nachholen (`ohne_nachholen_keine_wiedereinsetzung`).
* **Parteistellung (`partei_ist_beteiligter`):** Wer Partei ist, ist Beteiligter. Ohne Tätigkeit der
  Behörde, die den Menschen betrifft, gibt es keine Stellung.

**Annahmen:** Rechtsmittelfristen in Wochen. Die Belehrung ist eine Auswahl (fehlt, „kein Rechtsmittel“,
ohne Frist, mit Frist). Für die Beschwerde an das Verwaltungsgericht gilt statt § 71 AVG der § 33 VwGVG
(Frist ebenfalls zwei Wochen, dort Abs 3; Z 2 von § 71 Abs 1 hat in § 33 Abs 1 VwGVG kein ausdrückliches
Gegenstück); das Modell nutzt die Funktion für beide und wendet für Beschwerden nur den Grund
„Ereignis“ an (Anwendung, nicht Wortlaut).

## Wertung Rechtsnachteil (AP 177)

Ob die Partei durch die Versäumung einen Rechtsnachteil erleidet (§ 71 Abs 1), ist seit AP 177 eine `Grundlagen.Wertung.Wertung`
(`ja`, `nein`, `offen`), früher `Bool := true`; die Voreinstellung ist `offen`. `entscheide` meldet bei `offen`, wenn alle anderen
Voraussetzungen erfüllt sind, den Ausgang `rechtsnachteilOffen` (weder zu bewilligen noch abzuweisen). Fehlt eine andere
Voraussetzung (Frist, Nachholen, Grund), steht der Ausgang schon bei offener Wertung fest und bleibt bei `ja` gleich
(`entscheide_offen_ja_bleibt`). Bei `nein` bleibt der Antrag ebenfalls abgewiesen und wird nie bewilligt (`entscheide_offen_bleibt`),
aber der gemeldete Mangel kann ein anderer sein: `entscheide` prüft den Rechtsnachteil vor dem Nachholen und dem Grund, ein
fehlendes Nachholen oder ein nicht tragender Grund wird bei `nein` also als `keinRechtsnachteil` gemeldet.

## Nicht modelliert

* Unbestimmte Rechtsbegriffe: unvorhergesehen, unabwendbar, minderer Grad des Versehens, rechtliches
  Interesse (Parameter). Der Wegfall des Hindernisses und die Glaubhaftmachung sind Eingaben.
* Zuständigkeit für die Entscheidung über den Antrag (§ 71 Abs 4), aufschiebende Wirkung des Antrags
  (Abs 6), Verbot, früher abgelehnte Umstände zu verwenden (Abs 7), Wiedereinsetzung gegen die
  Versäumung einer Verhandlung, Rechtsmittelverzicht, Spruch- und Begründungsinhalt (§ 58 Abs 3,
  § 18 Abs 4), Verkündung, Mehrparteienverfahren (Beteiligung durch Dritte, Legalparteien), Vertretung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AVG.Bescheid

open AustrianLawLean.AVG.Fristen

/-! ## Parteistellung (§ 8 AVG) -/

/-- Die Stellung eines Menschen im Verfahren. -/
inductive Stellung where
  /-- Die Tätigkeit der Behörde bezieht sich nicht auf ihn und er nimmt sie nicht in Anspruch. -/
  | keinBeteiligter
  /-- Beteiligter (§ 8 Halbsatz 1), aber ohne Rechtsanspruch und rechtliches Interesse. -/
  | beteiligter
  /-- Partei (§ 8 Halbsatz 2). -/
  | partei
  deriving DecidableEq, Repr

/-- § 8 AVG: Wer die Tätigkeit der Behörde in Anspruch nimmt oder auf wen sie sich bezieht, ist
    Beteiligter; Partei ist er, soweit er an der Sache durch einen Rechtsanspruch oder ein rechtliches
    Interesse beteiligt ist. Die Eingaben sind Parameter (bloß wirtschaftliches oder faktisches
    Interesse ist kein rechtliches Interesse und zählt hier nicht). -/
def stellung (taetigkeitBetrifft rechtsanspruch rechtlichesInteresse : Bool) : Stellung :=
  if taetigkeitBetrifft then
    if rechtsanspruch || rechtlichesInteresse then .partei else .beteiligter
  else .keinBeteiligter

/-- Befund: Wer Partei ist, ist Beteiligter, also ist die Behörde in seiner Sache tätig. -/
theorem partei_ist_beteiligter (t a i : Bool) (h : stellung t a i = .partei) : t = true := by
  cases t <;> simp [stellung] at h ⊢

/-- Nicht-Leerheit: Alle drei Stellungen kommen vor. -/
example :
    stellung true true false = .partei ∧ stellung true false false = .beteiligter ∧
    stellung false true true = .keinBeteiligter := by
  decide

/-! ## Bescheid und Rechtsmittelbelehrung (§§ 58, 61 AVG) -/

/-- Was ein Bescheid zur Rechtsmittelbelehrung sagt. -/
inductive Belehrung where
  /-- Keine Rechtsmittelbelehrung. -/
  | fehlt
  /-- Die Erklärung, dass kein Rechtsmittel zulässig sei. -/
  | keinRechtsmittel
  /-- Eine Belehrung ohne Angabe der Frist. -/
  | ohneFrist
  /-- Eine Belehrung mit Frist (in Wochen). -/
  | mitFrist (wochen : Nat)
  deriving DecidableEq, Repr

/-- § 61 Abs 2 und 3 AVG: Die für die Rechtzeitigkeit maßgebende Frist in Wochen. Fehlt die Belehrung,
    wird fälschlich „kein Rechtsmittel“ erklärt oder ist keine oder eine kürzere Frist angegeben, gilt
    die gesetzliche Frist; ist eine längere angegeben, gilt die angegebene. -/
def wirksameFrist (gesetzlich : Nat) : Belehrung → Nat
  | .mitFrist w => max gesetzlich w
  | _ => gesetzlich

/-- Befund: Die wirksame Frist ist nie kürzer als die gesetzliche. -/
theorem belehrung_nie_schaedlich (g : Nat) (b : Belehrung) : g ≤ wirksameFrist g b := by
  cases b <;> simp [wirksameFrist, Nat.le_max_left]

/-- Beispiele für § 61 Abs 2 und 3 mit gesetzlich vier Wochen. -/
theorem belehrung_beispiele :
    wirksameFrist 4 .fehlt = 4 ∧ wirksameFrist 4 .keinRechtsmittel = 4 ∧
    wirksameFrist 4 .ohneFrist = 4 ∧ wirksameFrist 4 (.mitFrist 2) = 4 ∧
    wirksameFrist 4 (.mitFrist 4) = 4 ∧ wirksameFrist 4 (.mitFrist 6) = 6 := by
  decide

/-- § 61 Abs 2 und 3 AVG: Ein Rechtsmittel ist rechtzeitig, wenn es am Endtag der wirksamen Frist
    (ab Zustellung, § 32 Abs 2, § 33 Abs 2 AVG) eingebracht ist. -/
def rechtzeitig (k : Kalender) (gesetzlich : Nat) (b : Belehrung) (zustellung eingebracht : Tag) : Bool :=
  decide (eingebracht ≤ fristEndeWochen k zustellung (wirksameFrist gesetzlich b))

/-- § 58 Abs 1 und § 61 Abs 1 AVG: Die Belehrung ist richtig, wenn sie vorhanden ist, nicht fälschlich
    „kein Rechtsmittel“ sagt (oder dies zutrifft) und die gesetzliche Frist nennt. -/
def belehrungRichtig (gesetzlich : Nat) (rechtsmittelZulaessig : Bool) : Belehrung → Bool
  | .fehlt => false
  | .keinRechtsmittel => !rechtsmittelZulaessig
  | .ohneFrist => false
  | .mitFrist w => rechtsmittelZulaessig && w == gesetzlich

/-- § 58 Abs 1 AVG: Der Bescheid ist ausdrücklich als solcher zu bezeichnen und hat Spruch und
    Rechtsmittelbelehrung zu enthalten. -/
structure Bescheid where
  /-- Ausdrücklich als Bescheid bezeichnet. -/
  bezeichnet : Bool
  /-- Enthält einen Spruch. -/
  spruch : Bool
  /-- Die Rechtsmittelbelehrung. -/
  belehrung : Belehrung
  deriving DecidableEq, Repr

/-- § 58 Abs 1 AVG: Der Bescheid hat die geforderte Form (bezeichnet, Spruch, richtige Belehrung). -/
def formgerecht (gesetzlich : Nat) (zulaessig : Bool) (b : Bescheid) : Bool :=
  b.bezeichnet && b.spruch && belehrungRichtig gesetzlich zulaessig b.belehrung

/-- § 58 Abs 2 AVG: Der Bescheid ist zu begründen, wenn dem Standpunkt der Partei nicht vollinhaltlich
    Rechnung getragen oder über Einwendungen oder Anträge von Beteiligten abgesprochen wird. -/
def begruendungspflichtig (vollinhaltlichRechnungGetragen abgesprochenUeberEinwendungen : Bool) : Bool :=
  !vollinhaltlichRechnungGetragen || abgesprochenUeberEinwendungen

/-- § 61 Abs 4 AVG: Das Rechtsmittel ist richtig eingebracht, wenn es bei der Behörde, die den Bescheid
    erlassen hat, oder bei der angegebenen Behörde eingebracht wurde (Behörden als Zahlen). Eine richtige
    Angabe ist die Erlassbehörde. -/
def richtigEingebracht (erlassbehoerde : Nat) (angegeben : Option Nat) (eingebrachtBei : Nat) : Bool :=
  eingebrachtBei == erlassbehoerde || angegeben == some eingebrachtBei

/-- Beispiele (Nicht-Leerheit der Entscheidungsfunktionen): vollständiger Bescheid, Bescheid ohne
    Belehrung, Begründungspflicht, Einbringung bei der falsch angegebenen Behörde. -/
example :
    formgerecht 4 true ⟨true, true, .mitFrist 4⟩ = true ∧
    formgerecht 4 true ⟨true, true, .fehlt⟩ = false ∧
    formgerecht 4 true ⟨false, true, .mitFrist 4⟩ = false ∧
    formgerecht 4 true ⟨true, true, .mitFrist 2⟩ = false ∧
    formgerecht 4 false ⟨true, true, .keinRechtsmittel⟩ = true ∧
    formgerecht 4 true ⟨true, true, .keinRechtsmittel⟩ = false ∧
    begruendungspflichtig true false = false ∧ begruendungspflichtig false false = true ∧
    begruendungspflichtig true true = true ∧
    richtigEingebracht 1 (some 2) 1 = true ∧ richtigEingebracht 1 (some 2) 2 = true ∧
    richtigEingebracht 1 (some 2) 3 = false := by
  decide

/-- Beispiel: Zustellung am Freitag 4. Dezember 2026. Mit richtiger Belehrung ist das Rechtsmittel am
    Montag 4. Jänner 2027 rechtzeitig, am 5. Jänner nicht mehr. Ohne Belehrung gilt dasselbe (gesetzliche
    Frist); mit einer irrtümlich auf sechs Wochen verlängerten Belehrung ist es am 5. Jänner noch
    rechtzeitig (§ 61 Abs 3). -/
example :
    rechtzeitig kalender2026 4 (.mitFrist 4) (tagNr 2026 12 4) (tagNr 2027 1 4) = true ∧
    rechtzeitig kalender2026 4 (.mitFrist 4) (tagNr 2026 12 4) (tagNr 2027 1 5) = false ∧
    rechtzeitig kalender2026 4 .fehlt (tagNr 2026 12 4) (tagNr 2027 1 5) = false ∧
    rechtzeitig kalender2026 4 (.mitFrist 6) (tagNr 2026 12 4) (tagNr 2027 1 5) = true := by
  decide

/-! ## Wiedereinsetzung in den vorigen Stand (§ 71 AVG) -/

/-- Der Grad des Verschuldens. -/
inductive Verschulden where
  /-- Kein Verschulden. -/
  | keines
  /-- Nur ein minderer Grad des Versehens. -/
  | mindererGrad
  /-- Mehr als ein minderer Grad des Versehens. -/
  | grob
  deriving DecidableEq, Repr

/-- Der geltend gemachte Wiedereinsetzungsgrund. -/
inductive Grund where
  /-- § 71 Abs 1 Z 1: glaubhaft gemachtes unvorhergesehenes oder unabwendbares Ereignis, das die Frist
      einzuhalten verhinderte, mit dem gegebenen Verschulden. Parameter: glaubhaft gemacht, Ereignis
      unvorhergesehen oder unabwendbar. -/
  | ereignis (glaubhaft unvorhergesehenOderUnabwendbar : Bool) (verschulden : Verschulden)
  /-- § 71 Abs 1 Z 2: Die Rechtsmittelfrist wurde versäumt, weil die Belehrung des Bescheids
      mangelhaft war (Parameter: die Belehrung, wie sie im Bescheid steht). -/
  | belehrungsmangel (belehrung : Belehrung)
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Z 1 und 2 AVG: Trägt der Grund die Wiedereinsetzung? Z 1: glaubhaft, unvorhergesehen oder
    unabwendbar und höchstens minderer Grad des Versehens. Z 2: keine Belehrung, keine Frist oder die
    falsche Erklärung „kein Rechtsmittel“ (eine zu kurz angegebene Frist gehört nicht dazu). -/
def grundTraegt : Grund → Bool
  | .ereignis g u v => g && u && decide (v ≠ .grob)
  | .belehrungsmangel .fehlt => true
  | .belehrungsmangel .keinRechtsmittel => true
  | .belehrungsmangel .ohneFrist => true
  | .belehrungsmangel (.mitFrist _) => false

/-- Der Antrag auf Wiedereinsetzung. -/
structure Antrag where
  /-- Die Partei erleidet durch die Versäumung einen Rechtsnachteil (Abs 1; Wertung; seit AP 177 `Wertung`, Voreinstellung `offen`,
      früher `Bool := true`). -/
  rechtsnachteil : Grundlagen.Wertung.Wertung := .offen
  /-- Der Grund. -/
  grund : Grund
  /-- Tag des Wegfalls des Hindernisses (Abs 2), bzw. der Kenntnis von der Zulässigkeit des Rechtsmittels. -/
  wegfall : Tag
  /-- Tag der Antragstellung. -/
  antragTag : Tag
  /-- Die versäumte Handlung wurde gleichzeitig nachgeholt (Abs 3). -/
  nachgeholt : Bool := true
  /-- Die versäumte Frist ist die Frist zur Stellung des Wiedereinsetzungsantrags selbst (Abs 5). -/
  versaeumteFristIstWiedereinsetzungsfrist : Bool := false
  deriving Repr

/-- Entscheidung über den Antrag, soweit das Gesetz sie bindet. -/
inductive Ausgang where
  /-- Alle Voraussetzungen erfüllt: die Wiedereinsetzung ist zu bewilligen. -/
  | zuBewilligen
  /-- Der Antrag kam nach Ablauf der Frist von zwei Wochen (Abs 2). -/
  | verspaetet
  /-- Die versäumte Frist war selbst die Frist zur Stellung eines Wiedereinsetzungsantrags: dagegen
      findet keine Wiedereinsetzung statt (Abs 5). -/
  | keineWiedereinsetzungGegenWiedereinsetzungsfrist
  /-- Kein Rechtsnachteil (Abs 1). -/
  | keinRechtsnachteil
  /-- Die versäumte Handlung wurde nicht nachgeholt (Abs 3). -/
  | nichtNachgeholt
  /-- Der Grund trägt nicht (Abs 1 Z 1 oder 2). -/
  | keinGrund
  /-- Alle anderen Voraussetzungen sind erfüllt, aber ob die Partei einen Rechtsnachteil erleidet (Abs 1), ist nicht entschieden
      (AP 177): weder zu bewilligen noch abzuweisen. -/
  | rechtsnachteilOffen
  deriving DecidableEq, Repr

/-- § 71 Abs 1, 2, 3 und 5 AVG: Entscheidung über den Antrag (Abs 5: gegen die Versäumung der
    Wiedereinsetzungsfrist selbst keine Wiedereinsetzung). Die Reihenfolge der Prüfung ist keine
    gesetzliche Vorgabe; sie bestimmt nur, welcher Mangel gemeldet wird. Der Rechtsnachteil ist seit AP 177 eine `Wertung`: `nein`
    meldet `keinRechtsnachteil`; bei `offen` entscheiden zuerst die anderen Voraussetzungen, und nur wenn sonst alles vorliegt, ist
    der Ausgang `rechtsnachteilOffen`. -/
def entscheide (k : Kalender) (a : Antrag) : Ausgang :=
  if a.versaeumteFristIstWiedereinsetzungsfrist then .keineWiedereinsetzungGegenWiedereinsetzungsfrist
  else if a.antragTag > fristEndeWochen k a.wegfall 2 then .verspaetet
  else if a.rechtsnachteil = .nein then .keinRechtsnachteil
  else if !a.nachgeholt then .nichtNachgeholt
  else if !grundTraegt a.grund then .keinGrund
  else if a.rechtsnachteil = .offen then .rechtsnachteilOffen
  else .zuBewilligen

/-- Befund (Abs 2): Ein Antrag nach Ablauf der zwei Wochen wird nie bewilligt, wie gut der Grund auch
    sein mag (bei einer anderen versäumten Frist als der Wiedereinsetzungsfrist; sonst gilt Abs 5). -/
theorem antrag_nach_frist_abgewiesen (k : Kalender) (a : Antrag)
    (h : fristEndeWochen k a.wegfall 2 < a.antragTag)
    (h5 : a.versaeumteFristIstWiedereinsetzungsfrist = false) : entscheide k a = .verspaetet := by
  simp [entscheide, h, h5]

/-- Befund (Abs 5): Gegen die Versäumung der Frist zur Stellung des Wiedereinsetzungsantrags wird nie
    bewilligt, wie gut der Grund auch sein mag. -/
theorem keine_wiedereinsetzung_gegen_wiedereinsetzungsfrist (k : Kalender) (a : Antrag)
    (h : a.versaeumteFristIstWiedereinsetzungsfrist = true) : entscheide k a ≠ .zuBewilligen := by
  simp [entscheide, h]

/-- Befund (Abs 3): Ohne gleichzeitiges Nachholen der Handlung keine Wiedereinsetzung. -/
theorem ohne_nachholen_keine_wiedereinsetzung (k : Kalender) (a : Antrag)
    (h : a.nachgeholt = false) : entscheide k a ≠ .zuBewilligen := by
  unfold entscheide
  by_cases h0 : a.versaeumteFristIstWiedereinsetzungsfrist = true
  · simp [h0]
  · by_cases h1 : fristEndeWochen k a.wegfall 2 < a.antragTag <;>
      cases h2 : a.rechtsnachteil <;> simp [h, h0, h1]

/-- **Satz (offene Wertung, AP 177), Zweig `ja`:** Ist die Wiedereinsetzung bei offenem Rechtsnachteil schon aus einem anderen Grund
    abzuweisen (Ausgang nicht `rechtsnachteilOffen`; bei offener Wertung heißt das: verspätet, Wiedereinsetzungsfrist, nicht nachgeholt oder
    kein Grund), so bleibt derselbe Ausgang, wenn die Wertung mit `ja` entschieden wird. -/
theorem entscheide_offen_ja_bleibt (k : Kalender) (a : Antrag)
    (h : a.rechtsnachteil = .offen) (hb : entscheide k a ≠ .rechtsnachteilOffen) :
    entscheide k { a with rechtsnachteil := .ja } = entscheide k a := by
  unfold entscheide at hb ⊢
  simp only [h] at hb
  by_cases h0 : a.versaeumteFristIstWiedereinsetzungsfrist = true
  · simp [h0]
  · by_cases h1 : a.antragTag > fristEndeWochen k a.wegfall 2
    · simp [h0, h1]
    · have h1' : ¬ (fristEndeWochen k a.wegfall 2 < a.antragTag) := h1
      by_cases h3 : a.nachgeholt = true
      · by_cases h4 : grundTraegt a.grund = true
        · simp [h0, h1, h3, h4] at hb
        · simp [h, h0, h1', h3, h4]
      · have h3' : a.nachgeholt = false := by simpa using h3
        simp [h, h0, h1', h3']

/-- **Satz (offene Wertung, AP 177), Zweig `nein` und beliebig:** Ist die Wiedereinsetzung bei offenem Rechtsnachteil schon aus einem
    anderen Grund abzuweisen (Ausgang nicht `rechtsnachteilOffen`), so wird sie bei jeder Entscheidung der Wertung nie bewilligt und
    der Ausgang ist nie `rechtsnachteilOffen`. Bei `nein` kann der gemeldete Mangel ein anderer sein (`keinRechtsnachteil`, weil der
    Rechtsnachteil vor Nachholen und Grund geprüft wird); gleich bleibt er nur bei `ja` (`entscheide_offen_ja_bleibt`). -/
theorem entscheide_offen_bleibt (k : Kalender) (a : Antrag) (w : Grundlagen.Wertung.Wertung)
    (h : a.rechtsnachteil = .offen) (hb : entscheide k a ≠ .rechtsnachteilOffen) :
    entscheide k { a with rechtsnachteil := w } ≠ .zuBewilligen ∧
    entscheide k { a with rechtsnachteil := w } ≠ .rechtsnachteilOffen := by
  unfold entscheide at hb ⊢
  simp only [h] at hb
  by_cases h0 : a.versaeumteFristIstWiedereinsetzungsfrist = true
  · cases w <;> simp [h0]
  · by_cases h1 : a.antragTag > fristEndeWochen k a.wegfall 2
    · cases w <;> simp [h0, h1]
    · by_cases h3 : a.nachgeholt = true
      · by_cases h4 : grundTraegt a.grund = true
        · simp [h0, h1, h3, h4] at hb
        · cases w <;> simp [h0, h1, h3, h4]
      · have h1' : ¬ (fristEndeWochen k a.wegfall 2 < a.antragTag) := h1
        have h3' : a.nachgeholt = false := by simpa using h3
        cases w <;> simp [h0, h1', h3']

/-- Befund (Abs 1 Z 1): Bei grobem Verschulden trägt das Ereignis die Wiedereinsetzung nicht. -/
theorem grobes_verschulden_schliesst_z1_aus (g u : Bool) :
    grundTraegt (.ereignis g u .grob) = false := by
  simp [grundTraegt]

/-- Befund (Abs 1 Z 2): Bei fehlender Belehrung ist keine Prüfung des Verschuldens vorgesehen; der Grund
    trägt in jedem Fall. -/
theorem z2_ohne_verschuldenspruefung :
    grundTraegt (.belehrungsmangel .fehlt) = true := by
  decide

/-- Befund: Eine zu kurz angegebene Frist trägt die Wiedereinsetzung nach Z 2 nicht (dort hilft § 61
    Abs 2); Z 2 trägt bei fehlender Belehrung, fehlender Frist und falscher Erklärung. -/
theorem wiedereinsetzung_grund_z2 :
    grundTraegt (.belehrungsmangel (.mitFrist 2)) = false ∧
    grundTraegt (.belehrungsmangel .ohneFrist) = true ∧
    grundTraegt (.belehrungsmangel .keinRechtsmittel) = true := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang kommt vor. Der Hinderungsgrund fiel am Freitag 4. Dezember 2026 weg;
    zwei Wochen später, am Freitag 18. Dezember, endet die Frist. -/
example :
    let a : Antrag := { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                        antragTag := tagNr 2026 12 18, rechtsnachteil := .ja }
    entscheide kalender2026 a = .zuBewilligen ∧
    entscheide kalender2026 { a with antragTag := tagNr 2026 12 19 } = .verspaetet ∧
    entscheide kalender2026 { a with rechtsnachteil := .nein } = .keinRechtsnachteil ∧
    entscheide kalender2026 { a with versaeumteFristIstWiedereinsetzungsfrist := true }
      = .keineWiedereinsetzungGegenWiedereinsetzungsfrist ∧
    entscheide kalender2026 { a with nachgeholt := false } = .nichtNachgeholt ∧
    entscheide kalender2026 { a with grund := .ereignis true true .grob } = .keinGrund ∧
    entscheide kalender2026 { a with rechtsnachteil := .offen } = .rechtsnachteilOffen := by
  decide

/-- **Beispiel (was bei offener Wertung feststeht, AP 177):** Der Antrag kommt einen Tag zu spät. Gleich, ob der Rechtsnachteil
    offen, `ja` oder `nein` ist: Der Ausgang ist `verspaetet`, die Wiedereinsetzung wird nie bewilligt (`entscheide_offen_bleibt`).
    Fehlt dagegen das Nachholen, bleibt der Ausgang `nichtNachgeholt` bei `offen` und `ja`, bei `nein` wird er `keinRechtsnachteil`.
    Ist dagegen alles andere in Ordnung, hängt der Ausgang an der Wertung: `rechtsnachteilOffen` bei `offen`, `zuBewilligen` bei `ja`,
    `keinRechtsnachteil` bei `nein`. -/
theorem beispiele_rechtsnachteil_offen :
    let a : Antrag := { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                        antragTag := tagNr 2026 12 19 }
    entscheide kalender2026 a = .verspaetet ∧
    entscheide kalender2026 { a with rechtsnachteil := .ja } = .verspaetet ∧
    entscheide kalender2026 { a with rechtsnachteil := .nein } = .verspaetet ∧
    entscheide kalender2026 { a with antragTag := tagNr 2026 12 18 } = .rechtsnachteilOffen ∧
    entscheide kalender2026 { a with antragTag := tagNr 2026 12 18, rechtsnachteil := .ja } = .zuBewilligen ∧
    entscheide kalender2026 { a with antragTag := tagNr 2026 12 18, rechtsnachteil := .nein } = .keinRechtsnachteil := by
  decide

/-- Das Beispiel: nicht nachgeholt. Bei `offen` und `ja` derselbe Ausgang, bei `nein` ein anderer Mangel. -/
theorem beispiel_nicht_nachgeholt :
    let a : Antrag := { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                        antragTag := tagNr 2026 12 18, nachgeholt := false }
    entscheide kalender2026 a = .nichtNachgeholt ∧
    entscheide kalender2026 { a with rechtsnachteil := .ja } = .nichtNachgeholt ∧
    entscheide kalender2026 { a with rechtsnachteil := .nein } = .keinRechtsnachteil := by
  decide

/-- `entscheide_offen_ja_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Ausgang nicht `rechtsnachteilOffen`). -/
example : entscheide kalender2026 { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                                    antragTag := tagNr 2026 12 18, nachgeholt := false, rechtsnachteil := .ja } =
    entscheide kalender2026 { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                              antragTag := tagNr 2026 12 18, nachgeholt := false } :=
  entscheide_offen_ja_bleibt kalender2026 { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                                            antragTag := tagNr 2026 12 18, nachgeholt := false } rfl (by decide)

/-- `entscheide_offen_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Ausgang nicht `rechtsnachteilOffen`). -/
example : entscheide kalender2026 { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                                    antragTag := tagNr 2026 12 19, rechtsnachteil := .ja } ≠ .zuBewilligen :=
  (entscheide_offen_bleibt kalender2026 { grund := .ereignis true true .mindererGrad, wegfall := tagNr 2026 12 4,
                                          antragTag := tagNr 2026 12 19 } .ja rfl (by decide)).1

end AustrianLawLean.AVG.Bescheid
