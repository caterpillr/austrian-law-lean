import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EheG.Nichtigkeitsklage
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.EPG.Aufloesung
import AustrianLawLean.ABGB.VerjaehrungKlage

/-!
# Aufhebung der Ehe: Irrtum, Täuschung, Drohung, Klagefrist und Folgen (§§ 33, 34, 36 bis 42 EheG)

Anders als die Nichtigkeit („von Anfang an“) macht die Aufhebung die Ehe erst mit der Rechtskraft des Urteils zu Ende (§ 34).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 33 (`NOR40270606`), § 34
(`NOR12024761`), § 36 (`NOR12024765`), § 37 (`NOR12024767`), § 38 (`NOR12024769`), § 39 (`NOR12024771`), § 40 (`NOR40270607`),
§ 41 (`NOR40192566`), § 42 (`NOR40270608`); frühere Fassungen für Ehen vor dem 1. August 2025: § 35 (`NOR40192564`), § 40
(`NOR40192565`), § 42 (`NOR12024777`); § 33 bis 31. Juli 2025 (`NOR12024759`).

Zitate:
* **§ 33 EheG:** „Die Aufhebung einer Ehe kann nur in den Fällen der §§ 36 bis 39 und 44 dieses Gesetzes begehrt werden.“
* **§ 34 EheG:** „Die Ehe wird durch gerichtliches Urteil aufgehoben. Sie ist mit der Rechtskraft des Urteils aufgelöst.“
* **§ 35 EheG in der Fassung bis 31. Juli 2025** (`NOR40192564`): „Ein Ehegatte kann die Aufhebung der Ehe begehren, wenn er zur
  Zeit der Eheschließung minderjährig war und sein gesetzlicher Vertreter nicht die Zustimmung zur Eheschließung erteilt hat,
  außer es hat dieser oder der Ehegatte nach Erlangung der Volljährigkeit nachträglich zugestimmt oder das Gericht die
  verweigerte nachträgliche Zustimmung des gesetzlichen Vertreters ersetzt.“
* **§ 36 Abs 1 EheG:** „Ein Ehegatte kann Aufhebung der Ehe begehren, wenn er bei der Eheschließung nicht gewußt hat, daß es sich
  um eine Eheschließung handelt, oder wenn er dies zwar gewußt hat, aber eine Erklärung, die Ehe eingehen zu wollen, nicht hat
  abgeben wollen. Das gleiche gilt, wenn der Ehegatte sich in der Person des anderen Ehegatten geirrt hat.“
* **§ 36 Abs 2 EheG:** „Die Aufhebung ist ausgeschlossen, wenn der Ehegatte nach Entdeckung des Irrtums zu erkennen gegeben hat,
  daß er die Ehe fortsetzen will.“
* **§ 37 Abs 1 EheG:** „Ein Ehegatte kann Aufhebung der Ehe begehren, wenn er sich bei der Eheschließung über solche die Person
  des anderen Ehegatten betreffende Umstände geirrt hat, die ihn bei Kenntnis der Sachlage und bei richtiger Würdigung des Wesens
  der Ehe von der Eingehung der Ehe abgehalten hätten.“
* **§ 37 Abs 2 EheG:** „Die Aufhebung ist ausgeschlossen, wenn der Ehegatte nach Entdeckung des Irrtums zu erkennen gegeben hat,
  daß er die Ehe fortsetzen will, oder wenn sein Verlangen nach Aufhebung der Ehe mit Rücksicht auf die bisherige Gestaltung des
  ehelichen Lebens der Ehegatten sittlich nicht gerechtfertigt erscheint.“
* **§ 38 Abs 1 EheG:** „Ein Ehegatte kann Aufhebung der Ehe begehren, wenn er zur Eingehung der Ehe durch arglistige Täuschung über
  solche Umstände bestimmt worden ist, die ihn bei Kenntnis der Sachlage und bei richtiger Würdigung des Wesens der Ehe von der
  Eingehung der Ehe abgehalten hätten.“
* **§ 38 Abs 2 EheG:** „Die Aufhebung ist ausgeschlossen, wenn die Täuschung von einem Dritten ohne Wissen des anderen Ehegatten
  verübt worden ist, oder wenn der Ehegatte nach Entdeckung der Täuschung zu erkennen gegeben hat, daß er die Ehe fortsetzen
  will.“
* **§ 38 Abs 3 EheG:** „Auf Grund einer Täuschung über Vermögensverhältnisse kann die Aufhebung der Ehe nicht begehrt werden.“
* **§ 39 EheG:** „Ein Ehegatte kann Aufhebung der Ehe begehren, wenn er zur Eingehung der Ehe widerrechtlich durch Drohung bestimmt
  worden ist. Die Aufhebung ist ausgeschlossen, wenn der Ehegatte nach Aufhören der durch die Drohung begründeten Zwangslage zu
  erkennen gegeben hat, daß er die Ehe fortsetzen will.“
* **§ 40 Abs 1 EheG:** „Die Aufhebungsklage kann nur binnen eines Jahres erhoben werden.“
* **§ 40 Abs 2 EheG:** „Die Frist beginnt in den Fällen der §§ 36 bis 38 mit dem Bekanntwerden des Irrtums oder der Täuschung, im
  Fall des § 39 mit dem Ende der Zwangslage.“
* **§ 40 Abs 2 EheG in der Fassung bis 31. Juli 2025** (`NOR40192565`), Anfang: „Die Frist beginnt im Fall des § 35 mit dem
  Zeitpunkt, in welchem die Eingehung oder die Bestätigung der Ehe dem gesetzlichen Vertreter bekannt wird oder der Ehegatte
  entscheidungsfähig wird“.
* **§ 40 Abs 3 EheG:** „Der Lauf der Frist ist gehemmt, solange der klageberechtigte Ehegatte innerhalb der letzten sechs Monate der
  Klagefrist durch einen unabwendbaren Zufall an der Erhebung der Aufhebungsklage gehindert ist.“
* **§ 40 Abs 4 EheG:** „Hat ein klageberechtigter Ehegatte, der nicht entscheidungsfähig ist, keinen gesetzlichen Vertreter, so
  endet die Klagefrist nicht vor dem Ablauf von sechs Monaten nach dem Zeitpunkt, von dem an der Ehegatte die Aufhebungsklage
  selbständig erheben kann.“
* **§ 41 EheG:** „Hat der gesetzliche Vertreter eines nicht entscheidungsfähigen Ehegatten die Aufhebungsklage nicht rechtzeitig
  erhoben, so kann der Ehegatte selbst innerhalb von sechs Monaten seit dem Wegfall der Entscheidungsunfähigkeit die
  Aufhebungsklage erheben.“
* **§ 42 Abs 1 EheG:** „Die Folgen der Aufhebung einer Ehe bestimmen sich nach den Vorschriften über die Folgen der Scheidung.“
* **§ 42 Abs 2 EheG:** „In den Fällen der §§ 36 und 37 ist der Ehegatte als schuldig anzusehen, der den Aufhebungsgrund bei
  Eingehung der Ehe kannte, in den Fällen der §§ 38 und 39 der Ehegatte, von dem oder mit dessen Wissen die Täuschung oder die
  Drohung verübt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 33, § 34: 0; § 36: 1; § 37: 31 (30 gelesen); § 38: 17; § 39: 5; § 39a: 0; § 40: 4; § 41: 1;
§ 42: 6 Treffer.
* § 36, § 17, OGH **RS0056001** (`ECLI:AT:OGH0002:1969:RS0056001`, 6Ob232/69): »Scheinerklärungen und Mentalreservationen sind ohne
  Bedeutung, es gilt was vor dem Standesbeamten erklärt wurde ohne Rücksicht darauf, ob die Erklärung zum Schein erfolgte oder der
  Wille vom Erklärungsinhalt bewußt abwich.« Einordnung: in `aufhebbar36` (bewusster Vorbehalt ohne Bedeutung).
* § 37, OGH **RS0056272** (`ECLI:AT:OGH0002:1959:RS0056272`, 1Ob331/59): »Das Begehren auf Aufhebung der Ehe ist sittlich insbesondere
  dann nicht gerechtfertigt, wenn der Aufhebungsgrund im Laufe der Jahre seine Bedeutung verloren oder wenn er sich auf die
  Gestaltung der Ehe in keiner Weise ungünstig ausgewirkt hat. § 37 Abs 2 EheG stellt nicht auf den Ausgleich von Härten ab.«
  Einordnung: Beispiel für die Wertung `sittlichNichtGerechtfertigt`.
* § 37, OGH **RS0056184** (`ECLI:AT:OGH0002:1957:RS0056184`): Zweifel über den wesentlichen Umstand schließen das Aufhebungsrecht aus.
  **RS0056197** (`ECLI:AT:OGH0002:1962:RS0056197`): Die beklagte Partei muss beweisen, dass auch bei Kenntnis geheiratet worden wäre.
  **RS0056242** (`ECLI:AT:OGH0002:1960:RS0056242`): Kausalität objektiv. Einordnung: Teil der Wertung `haetteAbgehalten`.
  **RS0056192** (`ECLI:AT:OGH0002:1977:RS0056192`), **RS0124092** (`ECLI:AT:OGH0002:2008:RS0124092`), **RS0056196**
  (`ECLI:AT:OGH0002:1975:RS0056196`), **RS0056201** (`ECLI:AT:OGH0002:1955:RS0056201`), **RS0116209**
  (`ECLI:AT:OGH0002:2002:RS0116209`), **RS0056241** (`ECLI:AT:OGH0002:1994:RS0056241`), **RS0056255**, **RS0056205**, **RS0056213**,
  **RS0056189**, **RS0056229**, **RS0056257**, **RS0056210**, **RS0056284**, **RS0056223**, **RS0056266**, **RS0056269**,
  **RS0103315**, **RS0056186**, **RS0056237**, **RS0056253**, **RS0044430**, **RS0105179**, **RS0056217**, **RS0056235**: Einzelfälle
  (Krankheit, Vorstrafen, Fortsetzungswille u. a.), Teil der Wertungen; nicht einzeln modelliert.
* § 38, OGH **RS0056302** (`ECLI:AT:OGH0002:1985:RS0056302`, 1Ob507/85): »Immer dann, wenn der Täuschende verhindern will, daß der
  Getäuschte durch Kenntnis der wahren Sachlage von der Eingehung der Ehe Abstand nimmt, ist die Täuschung arglistig;
  Schädigungsabsicht ist nicht erforderlich.« Einordnung: Teil der Eingabe `arglistig`. **RS0056293** (`ECLI:AT:OGH0002:1969:RS0056293`),
  **RS0056288** (`ECLI:AT:OGH0002:1985:RS0056288`), **RS0056303** (`ECLI:AT:OGH0002:1969:RS0056303`), **RS0056306**, **RS0056314**,
  **RS0056310**, **RS0103314**, **RS0105225**, **RS0105177**, **RS0105178**: Mitteilungspflichten, Fortsetzung, Rechtsmissbrauch;
  nicht gesondert gerechnet.
* § 39, OGH **RS0056315** (`ECLI:AT:OGH0002:1969:RS0056315`, 6Ob232/69): »Drohung ist nur dann ein Grund zur Aufhebung der Ehe, wenn
  der andere Eheteil oder auch ein Dritter für den Fall, daß es nicht zur Heirat kommen sollte, ein gewichtiges Übel in Aussicht
  gestellt hat. Eine durch andere Umstände herbeigeführte Furcht oder Zwangslage erfüllt die Voraussetzungen des § 39 nicht.«
  Einordnung: die Eingabe `drohung` meint eine Drohung in diesem Sinn. **RS0056320** (`ECLI:AT:OGH0002:1969:RS0056320`): weiter
  Begriff des Übels. **RS0056326**, **RS0056323**, **RS0105770** (Liechtenstein): nicht einschlägig bzw. Einzelfälle.
* § 40, OGH **RS0056339** (`ECLI:AT:OGH0002:1967:RS0056339`, 6Ob333/67): »Die Frist des § 40 EheG beginnt erst mit dem Zeitpunkt zu
  laufen, in dem der Ehegatte den Irrtum oder die Täuschung erkannte.« Einordnung: `bekannt` in `klageRechtzeitig`. **RS0056344**
  (`ECLI:AT:OGH0002:1955:RS0056344`): Fristengesetz 1952; nicht einschlägig.
* § 42, OGH **RS0119589** (`ECLI:AT:OGH0002:2004:RS0119589`, 7Ob199/04x): »Für den Verschuldensausspruch nach § 42 Abs 2 EheG ist
  positive Kenntnis des Aufhebungsgrundes zum Zeitpunkt der Eheschließung erforderlich, wobei für die Zurechenbarkeit eines
  Verschuldens die eheliche Verschuldensfähigkeit Voraussetzung ist.« Einordnung: die Eingabe `kenntnis` ist positive Kenntnis.
  **RS0056348** (`ECLI:AT:OGH0002:1959:RS0056348`), **RS0056356**, **RS0038077**, **RS0105180**: Schuldausspruch und
  Rechtsschutzinteresse; nicht gesondert gerechnet.
* § 42, OGH 7Ob199/04x, 15. Dezember 2004 (Entscheidungstext, am 23. Dezember 2026 gelesen; ein Fall des § 35 alt):
  (`JJT_20041215_OGH0002_0070OB00199_04X0000_000`): »Entscheidend für die eherechtliche Verschuldensfähigkeit ist also nicht nur die Kenntnis des Aufhebungsgrundes im Zeitpunkt der Eheschließung, die Person muss außerdem in der Lage sein, dieser Einsicht gemäß zu handeln« Einordnung: `verschuldensfaehig` in `alsSchuldig` für die §§ 35 bis 37. Für die §§ 38 und 39 sagt die
  Entscheidung nichts; dort gilt der Wortlaut.

## Spannungen

### Der neue § 33 nennt § 35 nicht, für ältere Ehen gilt § 35 aber weiter

**Art:** Ergänzung
**Wortlaut:** § 33 (seit 2025): „nur in den Fällen der §§ 36 bis 39 und 44“; § 131 Abs 2 Z 2 wendet § 35 alt auf Ehen vor dem
1. August 2025 an, § 33 ist dort nicht genannt.
**Rechtsprechung:** nichts gefunden (nicht eigens gesucht).
**Modell:** `grundZulaessig` lässt § 35 für Ehen vor dem 1. August 2025 zu.

### Bewusster Vorbehalt und § 36

**Art:** Einschränkung
**Wortlaut:** § 36 Abs 1 nennt auch, „eine Erklärung, die Ehe eingehen zu wollen, nicht hat abgeben wollen“.
**Rechtsprechung:** RS0056001: Scheinerklärungen und Mentalreservationen sind ohne Bedeutung.
**Modell:** Ein bewusster Vorbehalt begründet keine Aufhebung.

## Annahmen

* „Binnen eines Jahres“ läuft bis zum Ablauf des Jahrestags des Fristbeginns; die Klage ist eine Handlung, das Ende rückt an
  freien Tagen (§ 903 ABGB); wie in `EPG.Aufloesung`.
* `haetteAbgehalten`, `sittlichNichtGerechtfertigt` und `Fortsetzung` sind Wertungen bzw. Tatsachen als Eingaben.
* Am Tag der Rechtskraft selbst ist offen, ob die Ehe noch besteht.
* §§ 40, 41: Die Regel zur Entscheidungsunfähigkeit ist die Fassung seit 1. Juli 2018; davor stellt das Gesetz auf die
  Geschäftsunfähigkeit ab (bei § 40 Abs 4 mit einem weiteren Anfang, dann `offen`).

## Nicht modelliert

* § 44 (Todeserklärung), siehe `Wiederverheiratung`.
* § 35 im Übrigen: Zustimmung des Gerichts, Bestätigung der Ehe; nur der Kern (minderjährig, ohne Zustimmung).
* Die Folgen der Scheidung selbst (§§ 66 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34, 36 bis 42 EheG (Aufhebungsgründe, Ausschluss, Jahresfrist, Versäumung, Schuldausspruch) | `ehegTaeuschungUeberVermoegenZaehltNicht`, `ehegAufhebungsfristWieEPG`, `ehegFristGrenze`, `ehegDritteTaeuschungOhneWissen`, `ehegIrrtumsfaelle`, `ehegFristOhneVertreter`

namespace AustrianLawLean.EheG.Aufhebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung neinWirdOffen)
open AustrianLawLean.EheG.Geltung (Ehefassung)
open AustrianLawLean.EPG.Nichtigkeit (Partner)

/-! ## Zulässige Gründe (§ 33) und Auflösung (§ 34) -/

/-- Der Aufhebungsgrund. -/
inductive Grund where
  /-- § 36 (Irrtum über die Eheschließung, die Erklärung oder die Person). -/
  | irrtumErklaerung
  /-- § 37 (Irrtum über Umstände der Person). -/
  | irrtumUmstaende
  /-- § 38 (arglistige Täuschung). -/
  | taeuschung
  /-- § 39 (Drohung). -/
  | drohung
  /-- § 35 alt (minderjährig ohne Zustimmung), nur für Ehen vor dem 1. August 2025. -/
  | ohneZustimmungVertreter
  deriving DecidableEq, Repr

/-- § 33 mit § 131 Abs 2 Z 2.
    * @key 10001871/p33/t1 -/
def grundZulaessig (f : Ehefassung) : Grund → Bool
  | .ohneZustimmungVertreter => f == .vor2025
  | _ => true

/-- § 34: Besteht die Ehe am `tag` noch? `rechtskraft`: Rechtskraft des Aufhebungsurteils, `none`: es gibt keines.
    * @key 10001871/p34/t1/satz1
    * @key 10001871/p34/t1/satz2 -/
def eheBesteht (rechtskraft : Option Datum) (tag : Datum) : Wertung :=
  match rechtskraft with
  | none => .ja
  | some r => if Datum.lt tag r then .ja else if tag = r then .offen else .nein

/-! ## Die Gründe (§§ 36 bis 39) -/

/-- § 36: `wusste`: er wusste, dass es eine Eheschließung ist; `wollteErklaeren`: er wollte die Erklärung abgeben;
    `bewussterVorbehalt`: er wich bewusst ab (RS0056001: ohne Bedeutung); `irrtumPerson`: Irrtum in der Person;
    `fortsetzungGezeigt`: Abs 2.
    * @key 10001871/p36/abs1/satz1
    * @key 10001871/p36/abs1/satz2
    * @key 10001871/p36/abs2 -/
def aufhebbar36 (wusste wollteErklaeren bewussterVorbehalt irrtumPerson fortsetzungGezeigt : Bool) : Bool :=
  (!wusste || (!wollteErklaeren && !bewussterVorbehalt) || irrtumPerson) && !fortsetzungGezeigt

/-- § 37. `irrtum`: über Umstände, die die Person des anderen betreffen; `haetteAbgehalten`: bei Kenntnis und richtiger
    Würdigung nicht geheiratet; `sittlichNichtGerechtfertigt`: mit Rücksicht auf das bisherige eheliche Leben.
    * @key 10001871/p37/abs1
    * @key 10001871/p37/abs2 -/
def aufhebbar37 (irrtum : Bool) (haetteAbgehalten : Wertung) (fortsetzungGezeigt : Bool)
    (sittlichNichtGerechtfertigt : Wertung) : Wertung :=
  Wertung.und (Wertung.und (.ofBool (irrtum && !fortsetzungGezeigt)) haetteAbgehalten) sittlichNichtGerechtfertigt.nicht

/-- Wer getäuscht hat. -/
inductive Taeuscher where
  /-- Der andere Ehegatte. -/
  | ehegatte
  /-- Ein Dritter, mit Wissen des anderen Ehegatten. -/
  | dritterMitWissen
  /-- Ein Dritter ohne Wissen des anderen Ehegatten. -/
  | dritterOhneWissen
  deriving DecidableEq, Repr

/-- § 38. `arglistig`: durch arglistige Täuschung zur Eingehung bestimmt; `vermoegen`: die Täuschung betrifft die
    Vermögensverhältnisse.
    * @key 10001871/p38/abs1
    * @key 10001871/p38/abs2
    * @key 10001871/p38/abs3 -/
def aufhebbar38 (arglistig : Bool) (haetteAbgehalten : Wertung) (t : Taeuscher) (vermoegen fortsetzungGezeigt : Bool) :
    Wertung :=
  Wertung.und (.ofBool (arglistig && t != .dritterOhneWissen && !vermoegen && !fortsetzungGezeigt)) haetteAbgehalten

/-- § 39. `drohung`: widerrechtlich durch Drohung zur Eingehung bestimmt (RS0056315); `fortsetzungGezeigt`: nach Ende der
    Zwangslage.
    * @key 10001871/p39/abs1
    * @key 10001871/p39/abs2 -/
def aufhebbar39 (drohung fortsetzungGezeigt : Bool) : Bool := drohung && !fortsetzungGezeigt

/-! ## Klagefrist (§§ 40, 41) -/

/-- § 40 Abs 1 und 2: Ende der Jahresfrist. `beginn`: Bekanntwerden des Irrtums oder der Täuschung (§§ 36 bis 38), Ende der
    Zwangslage (§ 39), bei § 35 alt Bekanntwerden beim gesetzlichen Vertreter oder Entscheidungsfähigkeit.
    * @key 10001871/p40/abs1
    * @key 10001871/p40/abs2 -/
def jahresfristEnde (beginn : Datum) : Datum := beginn.plusJahre 1

/-- Lage nach § 40 Abs 4: Ist der Ehegatte entscheidungsunfähig und ohne gesetzlichen Vertreter? -/
inductive OhneVertreter where
  /-- Kein solcher Fall: Er ist entscheidungsfähig oder hat einen Vertreter. -/
  | nichtDerFall
  /-- Er ist es, und er kann noch nicht selbst klagen. -/
  | dauertAn
  /-- Er war es; seit diesem Tag kann er die Klage selbst erheben. -/
  | selbstAb (tag : Datum)
  deriving DecidableEq, Repr

/-- § 40 Abs 3 und 4: Ist die Klage rechtzeitig? `schriftsatz`: Tag des verfahrenseinleitenden Schriftsatzes;
    `hemmungBehauptet`: unabwendbarer Zufall in den letzten sechs Monaten; `lage`: Abs 4. Die Frist endet dort nicht vor sechs
    Monaten, nachdem er selbst klagen kann; solange das nicht möglich ist, ist sie nicht abgelaufen (ob er klagen darf, sagt
    `Klagevertretung.wer`). In der Fassung bis 30. Juni 2018 (Geschäftsunfähigkeit) kam dort auch das Ende des
    Vertretungsmangels als Anfang in Betracht; das rechnet das Modell nicht, dann ist ein sonst verspätetes Ergebnis `offen`.
    * @key 10001871/p40/abs3
    * @key 10001871/p40/abs4 -/
def klageRechtzeitig (k : Fristkalender) (schriftsatz beginn klage : Datum) (hemmungBehauptet : Bool)
    (lage : OhneVertreter) : Wertung :=
  let regel := neinWirdOffen (AustrianLawLean.ABGB.VerjaehrungKlage.inKlagefrist k beginn (jahresfristEnde beginn) klage) hemmungBehauptet
  match lage with
  | .nichtDerFall => regel
  | .dauertAn => .ja
  | .selbstAb s =>
    neinWirdOffen (Wertung.oder regel (AustrianLawLean.ABGB.VerjaehrungKlage.inKlagefrist k s (s.plusMonate 6) klage)) (!Geltung.verfahren2018 schriftsatz)

/-- § 41: Hat der gesetzliche Vertreter die Frist versäumt, kann der Ehegatte selbst binnen sechs Monaten nach Wegfall der
    Entscheidungsunfähigkeit klagen; davor kann er es nicht (§ 39a). `versaeumt`: der Vertreter eines nicht
    entscheidungsfähigen Ehegatten hat nicht rechtzeitig geklagt; `wegfall`: `none`, solange die Unfähigkeit andauert. In der
    Fassung bis 30. Juni 2018 ist es die Geschäftsunfähigkeit; die Rechnung ist dieselbe.
    * @key 10001871/p41/t1 -/
def klageNachVersaeumnis (k : Fristkalender) (versaeumt : Bool) (wegfall : Option Datum) (klage : Datum) : Wertung :=
  match wegfall with
  | none => .nein
  | some w => Wertung.und (.ofBool (versaeumt && !Datum.lt klage w)) (AustrianLawLean.ABGB.VerjaehrungKlage.inKlagefrist k w (w.plusMonate 6) klage)

/-! ## Folgen (§ 42) -/

/-- § 42 Abs 2: Wird `p` als schuldig angesehen? Bei Irrtum (§§ 36, 37; alt auch § 35) zählt die positive Kenntnis des Grundes
    bei der Eheschließung und die eherechtliche Verschuldensfähigkeit (`verschuldensfaehig`, OGH 7Ob199/04x, RS0119589: die
    Person muss auch in der Lage sein, dieser Einsicht gemäß zu handeln); bei Täuschung und Drohung, ob sie von `p` oder mit
    dessen Wissen verübt wurde (der Wortlaut; dazu sagt die Entscheidung nichts). Die Folgen sind die der Scheidung (Abs 1).
    * @key 10001871/p42/abs1
    * @key 10001871/p42/abs2 -/
def alsSchuldig (g : Grund) (kenntnis veranlasstOderGewusst : Partner → Bool) (verschuldensfaehig : Partner → Wertung)
    (p : Partner) : Wertung :=
  match g with
  | .irrtumErklaerung | .irrtumUmstaende | .ohneZustimmungVertreter =>
    Wertung.und (.ofBool (kenntnis p)) (verschuldensfaehig p)
  | .taeuschung | .drohung => .ofBool (veranlasstOderGewusst p)

/-! ## Sätze -/

/-- Die Jahresfrist endet wie bei der eingetragenen Partnerschaft am Jahrestag. -/
theorem ehegAufhebungsfristWieEPG (b : Datum) : jahresfristEnde b = EPG.Aufloesung.klagefristEnde b := rfl

/-- Am Jahrestag ist die Klage noch rechtzeitig, am Tag danach nicht mehr, außer eine Hemmung wird behauptet (dann offen). -/
theorem ehegFristGrenze :
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ false .nichtDerFall = .ja ∧
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ false .nichtDerFall = .nein ∧
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ true .nichtDerFall = .offen ∧
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ false (.selbstAb ⟨2028, 1, 1⟩) = .ja := by decide +kernel

/-- § 41: Nach versäumter Frist hat der Ehegatte sechs Monate ab Wegfall der Unfähigkeit; ohne Versäumnis des Vertreters,
    solange die Unfähigkeit andauert oder vor ihrem Wegfall gibt es diese Klage nicht, am Tag des Wegfalls schon. -/
theorem ehegVersaeumnisSechsMonate :
    klageNachVersaeumnis argKalender true (some ⟨2027, 3, 1⟩) ⟨2027, 9, 1⟩ = .ja ∧
    klageNachVersaeumnis argKalender true (some ⟨2027, 3, 1⟩) ⟨2027, 9, 2⟩ = .nein ∧
    klageNachVersaeumnis argKalender false (some ⟨2027, 3, 1⟩) ⟨2027, 9, 1⟩ = .nein ∧
    klageNachVersaeumnis argKalender true none ⟨2027, 9, 1⟩ = .nein ∧
    klageNachVersaeumnis argKalender true (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = .nein ∧
    klageNachVersaeumnis argKalender true (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-- § 42 Abs 2: Beim Irrtum zählt, wer den Grund kannte, bei Täuschung und Drohung, wer sie verübte oder davon wusste. -/
theorem ehegSchuldJeNachGrund :
    alsSchuldig .irrtumUmstaende (fun p => p == .a) (fun p => p == .b) (fun _ => .ja) .a = .ja ∧
    alsSchuldig .irrtumUmstaende (fun p => p == .a) (fun p => p == .b) (fun _ => .ja) .b = .nein ∧
    alsSchuldig .taeuschung (fun p => p == .a) (fun p => p == .b) (fun _ => .ja) .b = .ja ∧
    alsSchuldig .drohung (fun p => p == .a) (fun p => p == .b) (fun _ => .ja) .a = .nein := by decide

/-- § 42 Abs 2: Beim Irrtum (auch § 35 alt) hindert fehlende Verschuldensfähigkeit den Schuldausspruch, offene lässt ihn offen;
    wer den Grund nicht kannte, ist nie schuldig. -/
theorem ehegSchuldBrauchtFaehigkeit :
    alsSchuldig .irrtumErklaerung (fun _ => true) (fun _ => true) (fun _ => .nein) .a = .nein ∧
    alsSchuldig .irrtumUmstaende (fun _ => true) (fun _ => true) (fun _ => .offen) .a = .offen ∧
    alsSchuldig .ohneZustimmungVertreter (fun _ => true) (fun _ => true) (fun _ => .nein) .a = .nein ∧
    alsSchuldig .irrtumUmstaende (fun _ => false) (fun _ => true) (fun _ => .offen) .a = .nein ∧
    alsSchuldig .taeuschung (fun _ => true) (fun _ => true) (fun _ => .nein) .a = .ja := by decide

/-- § 38 Abs 3: Über Vermögen getäuscht worden zu sein, reicht nie. -/
theorem ehegTaeuschungUeberVermoegenZaehltNicht (a : Bool) (h : Wertung) (t : Taeuscher) (f : Bool) :
    aufhebbar38 a h t true f = .nein := by
  cases a <;> cases t <;> cases h <;> rfl

/-- § 38 Abs 2: Täuscht ein Dritter ohne Wissen des anderen, gibt es keine Aufhebung; mit dessen Wissen schon. -/
theorem ehegDritteTaeuschungOhneWissen :
    aufhebbar38 true .ja .dritterOhneWissen false false = .nein ∧
    aufhebbar38 true .ja .dritterMitWissen false false = .ja := by decide

/-- Nach gezeigtem Fortsetzungswillen gibt es keine Aufhebung aus §§ 36 bis 39. -/
theorem ehegFortsetzungSchliesstAus (w c v p : Bool) (h : Wertung) (s : Wertung) (t : Taeuscher) :
    aufhebbar36 w c v p true = false ∧ aufhebbar37 true h true s = .nein ∧ aufhebbar38 true h t false true = .nein ∧
    aufhebbar39 true true = false := by
  refine ⟨?_, ?_, ?_, rfl⟩
  · simp [aufhebbar36]
  · cases h <;> cases s <;> rfl
  · cases h <;> cases t <;> rfl

/-- § 35 alt gibt es nur für Ehen vor dem 1. August 2025. -/
theorem ehegMinderjaehrigeNurAlteEhen :
    grundZulaessig .vor2025 .ohneZustimmungVertreter = true ∧ grundZulaessig .ab2025 .ohneZustimmungVertreter = false := by
  decide

/-- § 33: Die Gründe der §§ 36 bis 39 gelten unabhängig vom Tag der Eheschließung. -/
theorem ehegGruendeImmerZulaessig :
    grundZulaessig .ab2025 .drohung = true ∧ grundZulaessig .ab2025 .irrtumUmstaende = true := by decide

/-- § 34: Bis zur Rechtskraft besteht die Ehe, danach nicht mehr; am Tag selbst ist es offen. -/
theorem ehegAufloesungMitRechtskraft :
    eheBesteht none ⟨2027, 1, 1⟩ = .ja ∧ eheBesteht (some ⟨2027, 5, 10⟩) ⟨2027, 5, 9⟩ = .ja ∧
    eheBesteht (some ⟨2027, 5, 10⟩) ⟨2027, 5, 10⟩ = .offen ∧ eheBesteht (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = .nein := by decide

/-- § 36: Jeder der drei Irrtümer genügt für sich; ohne Irrtum und beim bewussten Vorbehalt gibt es keine Aufhebung. -/
theorem ehegIrrtumsfaelle :
    aufhebbar36 false true false false false = true ∧ aufhebbar36 true false false false false = true ∧
    aufhebbar36 true true false true false = true ∧ aufhebbar36 true true false false false = false ∧
    aufhebbar36 true false true false false = false ∧ aufhebbar36 true true true false false = false := by decide

/-- §§ 37, 39: Ohne Irrtum oder Drohung nichts; liegen sie vor, hängt § 37 an der Kausalität und an der sittlichen
    Rechtfertigung. -/
theorem ehegUmstaendeUndDrohung :
    aufhebbar37 true .ja false .nein = .ja ∧ aufhebbar37 false .ja false .nein = .nein ∧ aufhebbar37 true .ja false .ja = .nein ∧
    aufhebbar39 true false = true ∧ aufhebbar39 false false = false := by decide

/-- § 40 Abs 4: Ohne Vertreter endet die Frist nicht vor sechs Monaten, nachdem der Ehegatte selbst klagen kann, und solange er
    es nicht kann, ist sie nicht abgelaufen. -/
theorem ehegFristOhneVertreter :
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 7, 3⟩ false (.selbstAb ⟨2028, 1, 3⟩) = .ja ∧
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 7, 4⟩ false (.selbstAb ⟨2028, 1, 3⟩) = .nein ∧
    klageRechtzeitig argKalender ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ false .dauertAn = .ja ∧
    klageRechtzeitig argKalender ⟨2018, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2028, 7, 4⟩ false (.selbstAb ⟨2028, 1, 3⟩) = .offen ∧
    klageRechtzeitig argKalender ⟨2018, 7, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 7, 4⟩ false (.selbstAb ⟨2028, 1, 3⟩) = .nein := by
  decide +kernel

end AustrianLawLean.EheG.Aufhebung
