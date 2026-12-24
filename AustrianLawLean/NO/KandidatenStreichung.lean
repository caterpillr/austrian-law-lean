import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Notariatskandidaten: Verwendung, Vertretung des Notars und Streichung (§§ 118, 118a NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 118 (`NOR40097925`) seit 1. Juli 2008, § 118a (`NOR40156007`) seit 1. Jänner 2014.
Die Funktionen zu § 118 antworten ab 1. Juli 2008, die zu § 118a für Stichtage ab 1. Jänner 2014 (davor führte die Berufung über § 138); davor `none`.

Zitate:
* **§ 118 NO:**
  * § 118 Abs 1: „Der Notariatskandidat ist in allen Bereichen der notariellen Tätigkeit zu verwenden.“
  * § 118 Abs 2 Satz 1: „Nach einer praktischen Verwendung als Notariatskandidat im Ausmaß von einem Jahr und sechs Monaten sowie nach Ablegung der ersten Teilprüfung der Notariatsprüfung oder der Ergänzungsprüfung nach dem Berufsprüfungs-Anrechnungsgesetz, BGBl. Nr. 523/1987, kann der Notariatskandidat im Auftrag und unter Verantwortung sowie im Rahmen des Wirkungsbereichs des Notars“
  * § 118 Abs 2 lit a: „diesen in Geschäften nach § 5 Abs. 1 und 2 sowie § 5a vertreten und“
  * § 118 Abs 2 lit b: „für ihn solche Geschäfte besorgen, die den im § 56 Abs. 1 und 2 des Gerichtsorganisationsgesetzes aufgezählten Amtshandlungen entsprechen; alle diesbezüglichen Urkunden bedürfen jedoch zu ihrer Rechtswirksamkeit der Unterfertigung durch den Notar.“
  * § 118 Abs 3: „Die Praxis bei dem Notare muß eine ausschließliche sein; es ist dem Candidaten nicht gestattet, sich gleichzeitig in der Rechtsanwalts- oder Gerichtspraxis, oder in einem anderen die Ausschließlichkeit der Notariatspraxis beeinträchtigenden Staats- oder Privatdienste zu verwenden.“
  * § 118 Abs 4: „Die Kammer und insbesondere der Präsident derselben haben darüber zu wachen, daß die Notariatscandidaten sich auch wirklich bei dem Notare der Praxis in der gesetzlich vorgeschriebenen Weise widmen.“
  * § 118 Abs 5: „Die Zeugnisse über die zurückgelegte Praxis werden vom Notare ausgestellt und sind von der Notariatskammer allenfalls nach vorläufiger Erhebung der Umstände zu bestätigen.“
* **§ 118a NO:**
  * § 118a Abs 1 Satz 1: „Der Notariatskandidat ist von der Notariatskammer aus dem Verzeichnis der Notariatskandidaten zu streichen,“
  * § 118a Abs 1 lit a: „wenn sein Austritt oder die Unterbrechung seiner praktischen Verwendung nach § 117 Abs. 4 angezeigt wird,“
  * § 118a Abs 1 lit b: „wenn die Notariatskammer in Ausübung ihrer Überwachungspflicht nach § 118 Abs. 4 feststellt, daß der Notariatskandidat nicht in der gesetzlich vorgeschriebenen Weise verwendet wird,“
  * § 118a Abs 1 lit c: „wenn er die Staatsangehörigkeit zu einem der in § 117a Abs. 2 erster Satz genannten Staaten verliert,“
  * § 118a Abs 1 lit d: „wenn er die freie Vermögensverwaltung verliert,“
  * § 118a Abs 1 lit e: „wenn er das 70. Lebensjahr vollendet hat,“
  * § 118a Abs 1 lit f: „wenn er durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt worden ist,“
  * § 118a Abs 1 lit g: „wenn er wegen körperlicher oder geistiger Gebrechen zur Verwendung als Notariatskandidat dauernd unfähig ist (§§ 183, 185),“
  * § 118a Abs 1 lit h: „wenn er zur Disziplinarstrafe der Streichung aus dem Verzeichnis der Notariatskandidaten (§ 158 Abs. 3) verurteilt worden ist,“
  * § 118a Abs 1 lit i: „wenn er eine fünfjährige praktische Verwendung als Notariatskandidat zurückgelegt hat, ohne bis dahin die erste Teilprüfung der Notariatsprüfung bestanden zu haben, oder wenn er eine zehnjährige praktische Verwendung als Notariatskandidat zurückgelegt hat, ohne bis dahin auch die zweite Teilprüfung der Notariatsprüfung bestanden zu haben,“
  * § 118a Abs 1 lit j: „im Fall des § 119 Abs. 4 mit dem Ende der Substitution,“
  * § 118a Abs 1 lit k: „wenn sich nachträglich herausstellt, daß die Voraussetzungen für die Eintragung nach § 117a Abs. 2 oder 3 nicht gegeben gewesen sind.“
  * § 118a Abs 1a: „Die mit dem Verlust der Staatsangehörigkeit verbundenen Rechtsfolgen treten nicht ein, wenn der Notariatskandidat Staatsangehöriger eines der in § 117a Abs. 2 erster Satz genannten Staaten bleibt.“
  * § 118a Abs 2: „Die Streichung ist mit dem Zeitpunkt zu verfügen, in dem der für die Streichung maßgebende Umstand eingetreten ist.“
  * § 118a Abs 3 Satz 1: „Vor der Streichung ist der Notariatskandidat, in den Fällen des Abs. 1 Buchstaben b und k auch der Notar, zu hören.“
  * § 118a Abs 3 Satz 2: „Gegen die Streichung steht den Anhörungsberechtigten die Berufung an das Oberlandesgericht als Dienstgericht (§ 183 Abs. 3) zu.“
  * § 118a Abs 3 Satz 3: „Wird der Austritt eines Notariatskandidaten angezeigt, der zum Dauersubstituten des Notars bestellt gewesen ist, und wird diese Anzeige vom Notariatskandidaten nicht mitunterschrieben, so hat die Notariatskammer im Sinn des § 134 Abs. 2 Z 3 zu vermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §118` (Justiz, 4 Rechtssätze), `NO §118a` (Justiz 1, VwGH 4, Rechtssätze). Volltextsuche Justiz ‚Notariatskandidat UND Streichung‘: 0 Treffer.
* **RS0070846** (`ECLI:AT:OGH0002:1974:RS0070846`): »Auf Streichung aus der Verzeichnis der Notariatskandidaten wegen eines Disziplinardeliktes kann nur dann erkannt werden, wenn dieses annähernd so schwer wiegt, wie eine strafgerichtliche Verurteilung im Sinne des § 118 a Abs 1 lit f NO oder ein Sachverhalt, der das Dienstgericht zu einem Beschluß im Sinne der §§ 118 a Abs 1 lit h, 169 Abs 2, 170 a NO veranlassen müßte.« Betrifft die Disziplinarstrafe (lit h); wird nicht gerechnet.
* VwGH 99/10/0024 (`ECLI:AT:VWGH:1999:1999100024.X01`): eine Wiederaufnahme der praktischen Verwendung »beseitigt den Streichungsgrund des § 118a Abs 1 lit a NO nicht rückwirkend«, sondern begründet bei Vorliegen der sonstigen Voraussetzungen die neuerliche Eintragung. Dazu `streichung118a` (lit a: die Anzeige genügt).
* VwGH 99/10/0024 (`ECLI:AT:VWGH:1999:1999100024.X02`): maßgeblich für ‚praktische Verwendung‘ ist die tatsächliche Tätigkeit in Eingliederung in die Kanzlei.
* VwGH 0457/67 (`ECLI:AT:VWGH:1967:1967000457.X02`): wer sich nur die Möglichkeit eines Berufswechsels vorbehält, aber tatsächlich und ausschließlich im Notariat arbeitet, ist nicht wegen Scheinpraxis zu streichen. Ergangen zur früheren Fassung.
* RS0105746, RS0105749, RS0105750, RS0105748 (§ 118, ergangen 1949 bis 1959): betreffen die Eintragung nach der damaligen Fassung des § 118, heute § 117a; nicht angewandt. RS0105750: »Das Alter der Notariatskandidaten von 46 Jahren allein kann die Verweigerung der Eintragung nicht rechtfertigen.« Die heutige Altersgrenze steht in § 117a.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* lit k nennt den Umstand ‚nachträglich herausstellt‘, ohne einen Tag zu bestimmen; Abs 2 verlangt die Verfügung zum Zeitpunkt des maßgebenden Umstands. Der Zeitpunkt bleibt offen.
* lit e: Vollendung des 70. Lebensjahres hat zwei Lesarten (`Grundlagen/Vollendung`), die verschiedene Tage ergeben; der Zeitpunkt der Streichung bleibt offen (`none`).

## Befunde

* Die Vertretung des Notars setzt ein Jahr und sechs Monate praktische Verwendung und eine bestandene erste Teilprüfung oder Ergänzungsprüfung voraus; bei Geschäften wie den Amtshandlungen nach § 56 Abs 1 und 2 GOG braucht die Urkunde die Unterschrift des Notars (`vertretung_grenze_118`).
* Zwei Prüfungsfristen mit Streichungsfolge: fünf Jahre ohne erste, zehn Jahre ohne zweite Teilprüfung (`pruefungsfrist_118a`).

## Annahmen

* Zeiten der praktischen Verwendung werden in vollen Monaten gezählt; 18, 60 und 120 Monate.
* **Lesart:** Bei lit a ist der für die Streichung maßgebende Umstand (Abs 2) der Tag, an dem Austritt oder Unterbrechung angezeigt wird.
* Die ‚fünfjährige praktische Verwendung‘ der lit i ist erreicht, wenn 60 Monate zurückgelegt sind; eine Prüfung, die bis zum Ablauf bestanden war, zählt.

## Nicht modelliert

* @nicht-modelliert 10001677/p118/abs1: Verwendungsgebot (‚in allen Bereichen‘) ohne Maß; eine nicht gesetzmäßige Verwendung trifft über die Feststellung der Kammer lit b des § 118a.
* @nicht-modelliert 10001677/p118/abs4: Überwachungspflicht der Kammer ohne eigenen Tatbestand.
* @nicht-modelliert 10001677/p118/abs5: Zeugnisse des Notars und Bestätigung durch die Kammer (‚allenfalls nach vorläufiger Erhebung‘); keine Voraussetzung, Frist oder Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 118a NO (Vertretung durch den Kandidaten, Ausschließlichkeit der Praxis, Streichungsgründe lit a bis k, Anhörung, Vermittlung) | `vertretung_grenze_118`, `pruefungsfrist_118a`, `staatsangehoerigkeit_118a`

namespace AustrianLawLean.NO.KandidatenStreichung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Art des Geschäfts, das der Kandidat für den Notar besorgt. -/
inductive Geschaeft118 where
  /-- Geschäfte nach § 5 Abs 1 und 2 sowie § 5a (lit a: Vertretung). -/
  | nach5
  /-- Geschäfte wie die Amtshandlungen nach § 56 Abs 1 und 2 GOG (lit b). -/
  | wie56gog
  /-- Ein anderes Geschäft. -/
  | anderes
  deriving DecidableEq, Repr

/-- Angaben für § 118 Abs 2. -/
structure Vertretung118 where
  /-- Praktische Verwendung als Notariatskandidat in Monaten. -/
  monate : Nat
  ersteTeilpruefung : Bool
  ergaenzungspruefung : Bool
  /-- Im Auftrag des Notars. -/
  imAuftrag : Bool
  /-- Unter Verantwortung des Notars. -/
  unterVerantwortung : Bool
  imWirkungsbereich : Bool
  geschaeft : Geschaeft118

/-- Ergebnis des § 118 Abs 2. -/
inductive Befugnis118 where
  /-- Vertretung oder Besorgung möglich. -/
  | befugt
  /-- Möglich, aber die Urkunden brauchen die Unterschrift des Notars (lit b). -/
  | befugtMitUnterschrift
  /-- Diese Befugnis ist nicht eröffnet (der Text räumt sie nur unter den Voraussetzungen ein). -/
  | nichtEroeffnet
  deriving DecidableEq, Repr

/-- § 118 Abs 2 NO: Darf der Kandidat für den Notar handeln?
    @key 10001677/p118/abs2/satz1
    @key 10001677/p118/abs2/lita
    @key 10001677/p118/abs2/litb -/
def vertretung118 (stichtag : Datum) (v : Vertretung118) : Option Befugnis118 :=
  if Datum.lt stichtag ⟨2008, 7, 1⟩ then none
  else some (
    if 18 ≤ v.monate && (v.ersteTeilpruefung || v.ergaenzungspruefung) && v.imAuftrag && v.unterVerantwortung && v.imWirkungsbereich then
      match v.geschaeft with
      | .nach5 => .befugt
      | .wie56gog => .befugtMitUnterschrift
      | .anderes => .nichtEroeffnet
    else .nichtEroeffnet)

/-- § 118 Abs 2 lit b NO: Die Urkunde aus einem solchen Geschäft ist ohne Unterschrift des Notars nicht rechtswirksam; vorausgesetzt ist die Befugnis nach Abs 2.
    Mit ihr sagt die Stelle nichts über die
    Wirksamkeit (`offen`); ebenso für andere Geschäfte (`offen`).
    @key 10001677/p118/abs2/litb -/
def urkundeWirksam118 (g : Geschaeft118) (unterschriftNotar : Bool) : Wertung :=
  match g with
  | .wie56gog => if unterschriftNotar then .offen else .nein
  | _ => .offen

/-- Eine Nebentätigkeit des Kandidaten. -/
inductive Nebentaetigkeit118 where
  | rechtsanwaltspraxis
  | gerichtspraxis
  /-- Staats- oder Privatdienst, mit der Wertung, ob er die Ausschließlichkeit beeinträchtigt. -/
  | dienst (beeintraechtigt : Wertung)

/-- § 118 Abs 3 NO: Ist dem Kandidaten die gleichzeitige Tätigkeit untersagt? `nein` heißt nur: nicht nach Abs 3.
    @key 10001677/p118/abs3 -/
def untersagt118 : Nebentaetigkeit118 → Wertung
  | .rechtsanwaltspraxis => .ja
  | .gerichtspraxis => .ja
  | .dienst b => b

/-- Die Streichungsgründe des § 118a Abs 1, mit dem Tag des maßgebenden Umstands, wo er einen hat. -/
inductive Grund118a where
  /-- lit a: Anzeige des Austritts oder der Unterbrechung nach § 117 Abs 4. -/
  | austrittAngezeigt (tag : Datum)
  /-- lit b: Feststellung der Kammer, dass nicht gesetzmäßig verwendet wird. -/
  | nichtGesetzmaessigVerwendet (tag : Datum)
  /-- lit c, Abs 1a: Verlust einer Staatsangehörigkeit; `bleibtStaat` sagt, ob die Person Angehörige eines der genannten Staaten bleibt. -/
  | staatsangehoerigkeitVerloren (tag : Datum) (bleibtStaat : Bool)
  /-- lit d -/
  | vermoegensverwaltungVerloren (tag : Datum)
  /-- lit e: 70. Lebensjahr vollendet. -/
  | alter70 (geburt : Datum)
  /-- lit f: inländisches Gericht, Vorsatz, Freiheitsstrafe in Monaten. -/
  | verurteilung (tag : Datum) (inlaendisch vorsatz : Bool) (monate : Nat)
  /-- lit g: dauernd unfähig. -/
  | dauerndUnfaehig (tag : Datum) (unfaehig : Wertung)
  /-- lit h: Disziplinarstrafe der Streichung. -/
  | disziplinarstrafe (tag : Datum)
  /-- lit i: Verwendungsmonate und bestandene Teilprüfungen bis zum Ablauf. -/
  | pruefungsfrist (tag : Datum) (monate : Nat) (erste zweite : Bool)
  /-- lit j: Ende der Substitution im Fall des § 119 Abs 4. -/
  | substitutionsende (tag : Datum)
  /-- lit k: nachträglich herausgestellt, dass die Voraussetzungen nach § 117a Abs 2 oder 3 fehlten. -/
  | voraussetzungenFehlten (festgestellt : Wertung)

/-- § 118a Abs 1 und 2 NO: Ist zu streichen, und mit welchem Zeitpunkt? Der Zeitpunkt ist der Tag des Umstands (Abs 2), sonst `none`. -/
structure Streichung118a where
  streichen : Wertung
  zeitpunkt : Option Datum
  deriving DecidableEq, Repr

/-- § 118a Abs 1, 1a und 2 NO. Für Umstände vor 2014 `none`; bei Alter und nachträglicher Feststellung ohne Tag des Umstands ebenso.
    @key 10001677/p118a/abs1/satz1
    @key 10001677/p118a/abs1/lita
    @key 10001677/p118a/abs1/litb
    @key 10001677/p118a/abs1/litc
    @key 10001677/p118a/abs1/litd
    @key 10001677/p118a/abs1/lite
    @key 10001677/p118a/abs1/litf
    @key 10001677/p118a/abs1/litg
    @key 10001677/p118a/abs1/lith
    @key 10001677/p118a/abs1/liti
    @key 10001677/p118a/abs1/litj
    @key 10001677/p118a/abs1/litk
    @key 10001677/p118a/abs1a
    @key 10001677/p118a/abs2 -/
def streichung118a (stichtag : Datum) (g : Grund118a) : Option Streichung118a :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else
    let am (b : Bool) (t : Datum) : Option Streichung118a := some ⟨.ofBool b, if b then some t else none⟩
    let ws (w : Wertung) (t : Datum) : Option Streichung118a := some ⟨w, if w = .ja then some t else none⟩
    match g with
    | .austrittAngezeigt t => am true t
    | .nichtGesetzmaessigVerwendet t => am true t
    | .staatsangehoerigkeitVerloren t bleibt => am (!bleibt) t
    | .vermoegensverwaltungVerloren t => am true t
    | .alter70 geb =>
      let v := Vollendung.einig (fun l => Datum.le (Vollendung.tag l geb 70) stichtag)
      some ⟨v, none⟩
    | .verurteilung t inl vor m => am (inl && vor && decide (12 < m)) t
    | .dauerndUnfaehig t w => ws w t
    | .disziplinarstrafe t => am true t
    | .pruefungsfrist t m e z => am ((decide (60 ≤ m) && !e) || (decide (120 ≤ m) && !z)) t
    | .substitutionsende t => am true t
    | .voraussetzungenFehlten w => some ⟨w, none⟩

/-- § 118a Abs 3 Satz 1 NO: Wer ist vor der Streichung zu hören? Die Pflicht hängt am Grund, nicht am Ergebnis.
    @key 10001677/p118a/abs3/satz1 -/
def anzuhoeren118a : Grund118a → List String
  | .nichtGesetzmaessigVerwendet _ => ["Kandidat", "Notar"]
  | .voraussetzungenFehlten _ => ["Kandidat", "Notar"]
  | _ => ["Kandidat"]

/-- § 118a Abs 3 Satz 3 NO: Muss die Kammer vermitteln? Nur beim angezeigten Austritt eines Dauersubstituten ohne dessen Mitunterschrift.
    @key 10001677/p118a/abs3/satz3 -/
def vermittlungPflicht118a (austrittAngezeigt warDauersubstitut mitunterschrieben : Bool) : Bool :=
  austrittAngezeigt && warDauersubstitut && !mitunterschrieben

/-- 18 Monate und Teilprüfung: ein Monat weniger oder keine Prüfung genügen nicht; lit b braucht die Unterschrift. -/
theorem vertretung_grenze_118 :
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, true, false, true, true, true, .nach5⟩ = some .befugt ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨17, true, false, true, true, true, .nach5⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨40, false, false, true, true, true, .nach5⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, false, true, true, true, true, .wie56gog⟩ = some .befugtMitUnterschrift ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, true, false, false, true, true, .nach5⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, true, false, true, false, true, .nach5⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, true, false, true, true, false, .nach5⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2026, 1, 1⟩ ⟨18, true, false, true, true, true, .anderes⟩ = some .nichtEroeffnet ∧
    vertretung118 ⟨2008, 6, 30⟩ ⟨18, true, false, true, true, true, .nach5⟩ = none ∧
    vertretung118 ⟨2008, 7, 1⟩ ⟨18, true, false, true, true, true, .nach5⟩ = some .befugt := by
  decide

/-- Urkunden nach lit b ohne Unterschrift des Notars sind nicht wirksam; für andere Geschäfte sagt die Stelle nichts. Rechtsanwalts- und Gerichtspraxis sind daneben untersagt. -/
theorem urkunde_und_nebentaetigkeit_118 :
    urkundeWirksam118 .wie56gog false = .nein ∧ urkundeWirksam118 .wie56gog true = .offen ∧ urkundeWirksam118 .nach5 false = .offen ∧
    untersagt118 .rechtsanwaltspraxis = .ja ∧ untersagt118 .gerichtspraxis = .ja ∧ untersagt118 (.dienst .nein) = .nein ∧ untersagt118 (.dienst .offen) = .offen := by
  decide

/-- Fünf Jahre ohne erste, zehn Jahre ohne zweite Teilprüfung; eine vorher bestandene Prüfung verhindert die Streichung. -/
theorem pruefungsfrist_118a :
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 60 false false) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 59 false false) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 60 true false) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 119 true false) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 120 true false) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.pruefungsfrist ⟨2025, 3, 1⟩ 120 true true) = some ⟨.nein, none⟩ := by
  decide

/-- Wer eine Staatsangehörigkeit verliert, aber Angehöriger eines genannten Staates bleibt, wird nicht gestrichen (Abs 1a). -/
theorem staatsangehoerigkeit_118a :
    streichung118a ⟨2026, 1, 1⟩ (.staatsangehoerigkeitVerloren ⟨2025, 3, 1⟩ true) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.staatsangehoerigkeitVerloren ⟨2025, 3, 1⟩ false) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2013, 12, 31⟩ (.austrittAngezeigt ⟨2013, 12, 31⟩) = none := by
  decide

/-- Verurteilung: erst mehr als ein Jahr, nur inländisch und bei Vorsatz. -/
theorem verurteilung_118a :
    streichung118a ⟨2026, 1, 1⟩ (.verurteilung ⟨2025, 3, 1⟩ true true 13) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.verurteilung ⟨2025, 3, 1⟩ true true 12) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.verurteilung ⟨2025, 3, 1⟩ false true 24) = some ⟨.nein, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.verurteilung ⟨2025, 3, 1⟩ true false 24) = some ⟨.nein, none⟩ := by
  decide

/-- Vollendung des 70. Lebensjahres: ab dem Geburtstag sicher, am Vortag offen. -/
theorem alter70_118a :
    streichung118a ⟨2030, 6, 1⟩ (.alter70 ⟨1960, 6, 1⟩) = some ⟨.ja, none⟩ ∧
    (streichung118a ⟨2030, 5, 31⟩ (.alter70 ⟨1960, 6, 1⟩)).map (·.streichen) = some .offen ∧
    streichung118a ⟨2030, 5, 30⟩ (.alter70 ⟨1960, 6, 1⟩) = some ⟨.nein, none⟩ := by
  decide

/-- Unfähigkeit und nachträglich fehlende Voraussetzungen sind Wertungen; Anhörung des Notars nur bei lit b und k; Vermittlung nur ohne Mitunterschrift. -/
theorem sonstige_gruende_118a :
    streichung118a ⟨2026, 1, 1⟩ (.dauerndUnfaehig ⟨2025, 3, 1⟩ .offen) = some ⟨.offen, none⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.dauerndUnfaehig ⟨2025, 3, 1⟩ .ja) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.voraussetzungenFehlten .ja) = some ⟨.ja, none⟩ ∧
    (streichung118a ⟨2026, 1, 1⟩ (.substitutionsende ⟨2025, 3, 1⟩)).map (·.zeitpunkt) = some (some ⟨2025, 3, 1⟩) ∧
    streichung118a ⟨2026, 1, 1⟩ (.disziplinarstrafe ⟨2025, 3, 1⟩) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.vermoegensverwaltungVerloren ⟨2025, 3, 1⟩) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    streichung118a ⟨2026, 1, 1⟩ (.nichtGesetzmaessigVerwendet ⟨2025, 3, 1⟩) = some ⟨.ja, some ⟨2025, 3, 1⟩⟩ ∧
    anzuhoeren118a (.nichtGesetzmaessigVerwendet ⟨2025, 3, 1⟩) = ["Kandidat", "Notar"] ∧ anzuhoeren118a (.voraussetzungenFehlten .offen) = ["Kandidat", "Notar"] ∧
    anzuhoeren118a (.austrittAngezeigt ⟨2025, 3, 1⟩) = ["Kandidat"] ∧
    vermittlungPflicht118a true true false = true ∧ vermittlungPflicht118a true true true = false ∧ vermittlungPflicht118a true false false = false ∧
    vermittlungPflicht118a false true false = false := by
  decide

/-- Die Streichung wird erst ab 2014 beantwortet; der angezeigte Austritt führt am Tag der Anzeige zur Streichung. -/
theorem stichtag_und_austritt_118a :
    streichung118a ⟨2013, 12, 31⟩ (.austrittAngezeigt ⟨2013, 12, 1⟩) = none ∧
    (streichung118a ⟨2014, 1, 1⟩ (.austrittAngezeigt ⟨2013, 12, 1⟩)).map (fun s => (s.streichen, s.zeitpunkt)) = some (.ja, some ⟨2013, 12, 1⟩) := by
  decide

end AustrianLawLean.NO.KandidatenStreichung
