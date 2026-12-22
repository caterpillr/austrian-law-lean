import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GBG.Grundbuchsfristen
import AustrianLawLean.GBG.Streitanmerkung
import AustrianLawLean.GBG.Loeschungsklage
import AustrianLawLean.GBG.Bereinigung

/-!
# Löschungsverfahren bei gegenstandslosen Eintragungen und Wiederherstellung (GBG §§ 133 bis 135)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 133 (`NOR12025648`), § 134 (`NOR40047040`), § 135 (`NOR12025650`).

Zitate:
* **§ 133 GBG:**
  * § 133 Abs 1 Satz 1: „Voraussetzung für die Löschung ist, daß“
  * § 133 Abs 1 lit a: „die Gegenstandslosigkeit der Eintragung offenkundig oder durch öffentliche oder gerichtlich oder notariell beglaubigte Urkunden nachgewiesen ist, oder daß, falls dies nicht zutrifft,“
  * § 133 Abs 1 lit b: „dem Betroffenen eine Löschungsankündigung unter kurzer Bekanntgabe des Grundes zugestellt ist und er nicht binnen einer vom Grundbuchsgericht zugleich zu bestimmenden Frist Widerspruch erhoben hat, oder daß, falls auch nach lit. b nicht verfahren werden kann, insbesondere wenn Widerspruch erhoben ist,“
  * § 133 Abs 1 lit c: „durch einen mit Gründen versehenen Beschluß rechtskräftig festgestellt ist, daß die Eintragung gegenstandslos ist.“
  * § 133 Abs 2 Satz 1: „Kann die Löschung nicht sogleich angeordnet werden, so ist die Einleitung des Verfahrens im Grundbuch anzumerken.“
  * § 133 Abs 2 Satz 2: „Die Anmerkung hat die Wirkung, daß spätere Eintragungen die Löschung nicht hindern.“
  * § 133 Abs 2 Satz 3: „Sie ist zu löschen, wenn die gegenstandslose Eintragung gelöscht oder von der Fortsetzung des Verfahrens Abstand genommen wird.“
  * § 133 Abs 2 Satz 4: „Einer Verständigung der Beteiligten von der Anordnung dieser Anmerkung und ihrer Löschung bedarf es nicht.“
  * § 133 Abs 2 Satz 5: „Gegen diese Anordnungen ist ein Rechtsmittel nicht zulässig.“
* **§ 134 GBG:**
  * § 134 Satz 1: „Für das Verfahren gelten sinngemäß die Vorschriften des dritten Hauptstückes.“
  * § 134 Satz 2: „Dabei gilt folgendes:“
  * § 134 lit b: „die Löschungsankündigung (§ 133 Abs. 1 lit. b) kann nicht durch öffentliche Bekanntmachung zugestellt werden;“
  * § 134 lit c: „ist die Person des Beteiligten, dem zugestellt werden soll, unbekannt, so sind die Vorschriften über die Zustellung durch öffentliche Bekanntmachung sinngemäß anzuwenden;“
  * § 134 lit d Satz 1: „die Rechtsmittel gegen die Entscheidungen des Grundbuchsgerichtes, mit denen die Löschung gegenstandslos gewordener Eintragungen angeordnet wird, richten sich nach dem siebenten Abschnitt des dritten Hauptstückes; im übrigen gelten für die Anfechtung von Entscheidungen die Vorschriften über das Verfahren außer Streitsachen.“
  * § 134 lit d Satz 2: „Gegen die Löschungsankündigung (§ 133 Abs. 1 lit. b) ist kein Rechtsmittel gegeben.“
* **§ 135 GBG:**
  * § 135 Satz 1: „Ist ein Beteiligter durch eine nach den §§ 131 ff. bewilligte Löschung in seinem bücherlichen Rechte verletzt, so kann er im Prozeßwege die Wiederherstellung des vorigen bücherlichen Standes begehren.“
  * § 135 Satz 2: „Die Vorschriften der §§ 61 ff. sind sinngemäß anzuwenden.“

Frühere Fassung (am RIS gelesen): § 134 lit a verwies bis 31. Dezember 2004 (`NOR12025649`) ergänzend auf das Außerstreitgesetz und enthielt keine Verweisung auf den Rechtsweg.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 133 zwei Treffer, § 134 sechs, § 135 keiner. VwGH (Rechtssätze) und VfGH: keine Treffer zu §§ 133 bis 135.

* § 134, OGH **RS0060911** (`ECLI:AT:OGH0002:1975:RS0060911`): Die Rechtsmittel gegen die Löschung unzulässiger Eintragungen (§ 130) richten sich nach dem Grundbuchsrecht (in `rechtsmittel134`). »§ 134 lit d GBG bezieht sich nicht auf das Verfahren zur Löschung unzulässiger Eintragungen (§ 130 GBG); daher sind nur die grundbuchsrechtlichen Rechtsmittelbestimmungen anzuwenden (Ablehnung der gegenteiligen Ansicht Feils).«
* § 134, OGH **RS0060942** (`ECLI:AT:OGH0002:1975:RS0060942`): Löschungsanordnung: Rechtsmittel des GBG; sonstige Entscheidungen: AußStrG (in `rechtsmittel134`). »Bezüglich der verfügten Löschung einer gegenstandslos gewordenen Eintragung sind nach § 134 lit d GBG die Rechtsmittelbestimmungen des GBG anzuwenden (zB bei Beschlüssen nach § 133 Abs 1 lit c GBG). - Die erweiterten Rechtsmittelmöglichkeiten des AußStrG sind auf sonstige Entscheidungen im Verfahren wegen Löschung gegenstandloser Eintragungen anzuwenden.«
* § 134, OGH **RS0060986** (`ECLI:AT:OGH0002:1957:RS0060986`): Aufhebung eines Löschungsbeschlusses durch das Rekursgericht ist unanfechtbar (in `rechtsmittel134`). »Die vom Rekursgericht verfügte Aufhebung eines amtswegigen Löschungsbeschlusses kann nicht angefochten werden.«
* § 134, OGH **RS0084558** (`ECLI:AT:OGH0002:1951:RS0084558`): Zur GBNov 1942, nur zitiert. »Im Verfahren nach der GBNov 1942 sind die verfahrensrechtlichen Vorschriften der §§ 126 ff GBG anzuwenden. § 16 AußStrG ist unanwendbar.«
* § 133, OGH **RS0062313** (`ECLI:AT:OGH0002:1995:RS0062313`): Verbotsanmerkung nach Übereignung, nur zitiert. »Eine einstweilige Verfügung bleibt zwar aufrecht, solange sie nicht vom erlassenden Gericht aufgehoben wird (oder aus anderen Gründen außer Kraft tritt); richtet sich jedoch das einstweilige Veräußerungsverbot und Belastungsverbot zufolge einer unbedingt rechtswirksamen Übereignung der verbotsbetroffenen Liegenschaft nicht mehr gegen den Liegenschaftseigentümer (sondern ausschließlich gegen dessen Vormann), steht der den Grundbuchstand berichtigenden Löschung der Verbotsanmerkung gemäß § 57 Abs 1 GBG nichts im Wege. Die in 5 Ob 16/94 zum Ausdruck gebrachte Rechtsmeinung, eine derartige Anmerkung habe bis zur Aufhebung der einstweiligen Verfügung durch das sie erlassende Gericht im Grundbuch zu bleiben, kann nicht aufrechterhalten werden.«
* § 133, OGH **RS0060947** (`ECLI:AT:OGH0002:1954:RS0060947`): Zur GBGNov 1942 (Verständigung), nur zitiert. »(Zur GBGNov 1942) Selbst wenn das Erstgericht sich im Sinne der §§ 2, 4 Abs 1 lit a GBGNov 1942 im Recht für befugt halten konnte, Belastungen nicht zu übertragen, so hätte es doch die infolge der Eintragung Berechtigten, allenfalls einen Kurator, von der lastenfreien Übertragung verständigen und ihnen damit Gelegenheit geben sollen, die lastenfreie Abschreibung zu bekämpfen.«

Die Rechtssätze RS0060962 und RS0060928 (Unanfechtbarkeit der Ablehnung) stehen in `GBG.Bereinigung`; `rechtsmittel134` führt die Entscheidungen nach § 132 Abs 2 und
die Anmerkungsanordnungen nach § 133 Abs 2 deshalb als eigene Fälle ohne Rechtsmittel (`rechtsmittel_wie_132_und_133`).

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* § 135 verweist „sinngemäß“ auf die §§ 61 ff. Gelesen wird: Statt der Klage wegen Ungültigkeit steht die Klage auf Wiederherstellung; die übrigen Voraussetzungen der
  Streitanmerkung gelten (`streitanmerkung135`). Die Fristen der §§ 63 und 64 gegen Dritte gelten ebenso (`wiederherstellungsklage135`); § 64 läuft ab dem Ansuchen
  um die angefochtene Einverleibung, ein solches gibt es bei der amtswegigen Löschung nicht. Welcher Tag an seine Stelle tritt, sagt das Gesetz nicht (Eingabe
  `tagStattAnsuchen64`, ohne sie offen).
* § 133 Abs 1 lit b: Ob der Endtag der vom Gericht gesetzten Widerspruchsfrist auf den Werktag rückt, hängt davon ab, ob die Frist kalendermäßig festgesetzt ist;
  gerechnet wird wie bei anderen Fristen (`fristGB`).

## Befunde

* **Schweigen löscht (`loeschung133_beispiele`):** Wer auf die zugestellte Löschungsankündigung nicht oder verspätet widerspricht, verliert nach Ablauf die Eintragung.
* **Öffentliche Bekanntmachung (`zustellung134_beispiele`):** Die Löschungsankündigung kann nie durch Bekanntmachung zugestellt werden, auch nicht an Unbekannte.

## Annahmen

* Die gerichtlich bestimmte Widerspruchsfrist ist durch ihren letzten Tag angegeben.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen: `rechtsmittel134`, `wiederherstellungsklage135`, 14 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 2 ungültig.

## Nicht modelliert

Die Vorschriften des dritten Hauptstückes, auf die § 134 sinngemäß verweist, und die übrigen Einzelheiten der Wiederherstellungsklage nach §§ 61 ff (die
Verjährung gegen die unmittelbar begünstigte Person, § 62).


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133 bis 135 GBG, OGH RS0060911, RS0060942, RS0060986 | `loeschung133_beispiele`, `rechtsmittel134_beispiele`, `wiederherstellung135_beispiele`

namespace AustrianLawLean.GBG.Loeschungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GBG.Grundbuchsfristen (fristGB)
open AustrianLawLean.GBG.Streitanmerkung (streitanmerkung61)
open AustrianLawLean.GBG.Loeschungsklage (Klagerecht klagerecht63)
open AustrianLawLean.GBG.Bereinigung (anfechtbar132)

/-! ## § 133 Abs 1 -/

/-- Der Stand der Löschungsankündigung. -/
inductive Ankuendigung133 where
  | nichtZugestellt
  /-- Zugestellt; `fristEnde` ist der letzte Tag der Widerspruchsfrist, `widerspruch` der Tag des Einlangens eines Widerspruches, `heute` der Prüfungstag. -/
  | zugestellt (fristEnde : Datum) (widerspruch : Option Datum) (heute : Datum)
  deriving DecidableEq, Repr

/-- Was nach § 133 Abs 1 möglich ist. -/
inductive Loeschung133 where
  | loeschen
  | abwarten
  /-- Weder Nachweis noch erfolgreiche Ankündigung: es braucht den begründeten, rechtskräftigen Beschluss (lit c). -/
  | beschlussNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 133 Abs 1 lit a bis c: Offenkundigkeit, Urkunde oder rechtskräftiger Beschluss erlauben die Löschung; sonst die zugestellte Ankündigung ohne rechtzeitigen
    Widerspruch nach Fristablauf.
    @key 10001941/p133/abs1/satz1
    @key 10001941/p133/abs1/lita
    @key 10001941/p133/abs1/litb
    @key 10001941/p133/abs1/litc -/
def loeschung133 (offenkundigOderUrkundlichNachgewiesen rechtskraeftigFestgestellt : Bool) (ankuendigung : Ankuendigung133) : Loeschung133 :=
  if offenkundigOderUrkundlichNachgewiesen || rechtskraeftigFestgestellt then .loeschen
  else match ankuendigung with
    | .nichtZugestellt => .beschlussNoetig
    | .zugestellt ende widerspruch heute =>
      let eingewendet : Wertung := match widerspruch with
        | some w => fristGB ende w
        | none => .nein
      match eingewendet, fristGB ende heute with
      | .ja, _ => .beschlussNoetig
      | .offen, _ => .offen
      | .nein, .ja => .abwarten
      | .nein, .nein => .loeschen
      | .nein, .offen => .offen

/-! ## § 133 Abs 2 -/

/-- § 133 Abs 2 Satz 1: Ist die Einleitung anzumerken? Wenn die Löschung nicht sogleich angeordnet werden kann; sonst sagt Satz 1 nichts.
    @key 10001941/p133/abs2/satz1 -/
def einleitungAnmerken133 (sogleichAnordenbar : Bool) : Wertung := if sogleichAnordenbar then .offen else .ja

/-- § 133 Abs 2 Satz 2: Hindert eine spätere Eintragung die Löschung? Wenn die Einleitung angemerkt ist, nein; sonst nicht geregelt.
    @key 10001941/p133/abs2/satz2 -/
def spaetereEintragungHindert133 (angemerkt : Bool) : Wertung := if angemerkt then .nein else .offen

/-- § 133 Abs 2 Satz 3: Ist die Anmerkung zu löschen? Wenn die Eintragung gelöscht oder vom Verfahren Abstand genommen ist; sonst nicht geregelt.
    @key 10001941/p133/abs2/satz3 -/
def anmerkungLoeschen133 (eintragungGeloescht abstandGenommen : Bool) : Wertung := if eintragungGeloescht || abstandGenommen then .ja else .offen

/-- § 133 Abs 2 Satz 4 und 5: Sind die Beteiligten zu verständigen, ist ein Rechtsmittel gegen die Anordnung der Anmerkung oder ihrer Löschung zulässig? Beides nein.
    @key 10001941/p133/abs2/satz4
    @key 10001941/p133/abs2/satz5 -/
def anmerkungsanordnung133 (anordnungOderLoeschungDerAnmerkung : Bool) : Wertung × Wertung :=
  if anordnungOderLoeschungDerAnmerkung then (.nein, .nein) else (.offen, .offen)

/-! ## § 134 -/

/-- § 134 lit b und c: Kann durch öffentliche Bekanntmachung zugestellt werden? Die Löschungsankündigung nie; anderes an eine unbekannte Person ja.
    @key 10001941/p134/litb
    @key 10001941/p134/litc
    @nicht-modelliert 10001941/p134/t1/satz1: Verweisung auf das dritte Hauptstück („sinngemäß“).
    @nicht-modelliert 10001941/p134/t1/satz2: Einleitungssatz der lit b bis d ohne eigenen Inhalt. -/
def bekanntmachungZulaessig134 (loeschungsankuendigung personUnbekannt : Bool) : Wertung :=
  if loeschungsankuendigung then .nein else if personUnbekannt then .ja else .offen

/-- Entscheidungen im Bereinigungsverfahren. -/
inductive Entscheidung134 where
  | loeschungsanordnungGegenstandslos
  | loeschungUnzulaessig130
  | loeschungsankuendigung
  | aufhebungEinesLoeschungsbeschlussesDurchRekursgericht
  /-- Ob das Löschungsverfahren einzuleiten und durchzuführen ist (§ 132 Abs 2). -/
  | einleitungOderDurchfuehrung132
  /-- Anordnung der Anmerkung der Einleitung oder ihrer Löschung (§ 133 Abs 2). -/
  | anmerkungsanordnung133
  /-- Alle übrigen Entscheidungen im Verfahren. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Welche Rechtsmittelvorschriften gelten. -/
inductive Rechtsmittel134 where
  | grundbuchsrecht
  | ausserstreitrecht
  | keines
  deriving DecidableEq, Repr

/-- § 134 lit d: Anordnungen der Löschung gegenstandsloser (und, RS0060911, unzulässiger) Eintragungen nach dem Grundbuchsrecht, die Ankündigung ohne Rechtsmittel,
    die Aufhebung eines Löschungsbeschlusses durch das Rekursgericht unanfechtbar (RS0060986), die Entscheidung über Einleitung und Durchführung (§ 132 Abs 2) und die
    Anmerkungsanordnungen (§ 133 Abs 2 Satz 5) ohne Rechtsmittel, alle übrigen nach dem Außerstreitrecht (RS0060942).
    @key 10001941/p134/litd/satz1
    @key 10001941/p134/litd/satz2 -/
def rechtsmittel134 : Entscheidung134 → Rechtsmittel134
  | .loeschungsanordnungGegenstandslos => .grundbuchsrecht
  | .loeschungUnzulaessig130 => .grundbuchsrecht
  | .loeschungsankuendigung => .keines
  | .aufhebungEinesLoeschungsbeschlussesDurchRekursgericht => .keines
  | .einleitungOderDurchfuehrung132 => .keines
  | .anmerkungsanordnung133 => .keines
  | .sonstige => .ausserstreitrecht

/-! ## § 135 -/

/-- Die Lage gegen eine dritte Person, die nach der Löschung weitere bücherliche Rechte erworben hat (Eingaben wie bei `klagerecht63`, §§ 63 und 64 sinngemäß). -/
structure Dritter135 where
  /-- Vor der Streitanmerkung erworben. -/
  erworbenVorStreitanmerkung : Bool
  /-- Von der Löschung vorschriftsmäßig verständigt. -/
  verstaendigt : Bool
  /-- Ende der Rekursfrist gegen die Löschung (bei Verständigung). -/
  rekursfristEnde : Datum
  /-- Einlangen des Gesuches um Streitanmerkung; `none`: keines. -/
  anmerkungsgesuch : Option Datum
  /-- Der Tag, der bei § 64 an die Stelle des Ansuchens um die Eintragung tritt (ohne Verständigung); `none`: nicht bestimmt. -/
  tagStattAnsuchen64 : Option Datum
  /-- Tag der Klage. -/
  klage : Datum
  /-- Guter Glaube der dritten Person. -/
  guterGlaube : Wertung
  deriving DecidableEq, Repr

/-- § 135 Satz 1 und 2: Steht die Klage auf Wiederherstellung noch offen? Sagt Satz 1 nichts (kein bücherliches Recht verletzt), offen. Ohne Dritte keine Frist der
    §§ 63 und 64 (`nichtVerfristet`); gegen Dritte gelten sie sinngemäß. Fehlt bei unterbliebener Verständigung der Tag, ab dem die drei Jahre laufen, bleibt es offen
    (gegen schlechtgläubige Dritte läuft keine Frist).
    @key 10001941/p135/t1/satz1
    @key 10001941/p135/t1/satz2 -/
def wiederherstellungsklage135 (imBuecherlichenRechtVerletztDurchLoeschung : Bool) (gegenDritten : Option Dritter135) : Klagerecht :=
  if !imBuecherlichenRechtVerletztDurchLoeschung then .offen
  else match gegenDritten with
    | none => .nichtVerfristet
    | some d =>
      if d.erworbenVorStreitanmerkung && !d.verstaendigt && d.tagStattAnsuchen64.isNone then
        (if d.guterGlaube = .nein then .nichtVerfristetGegenSchlechtglaeubige else .offen)
      else klagerecht63 d.erworbenVorStreitanmerkung d.verstaendigt d.rekursfristEnde d.anmerkungsgesuch (d.tagStattAnsuchen64.getD d.klage) d.klage d.guterGlaube

/-- § 135 Satz 2: Die Streitanmerkung nach §§ 61 ff für diese Klage, wie bei § 61, aber mit der Wiederherstellung an Stelle der Ungültigkeit.
    @key 10001941/p135/t1/satz2 -/
def streitanmerkung135 (verletzt wiederherstellungBegehrt klageSpaetestensMitAnsuchen rechtDesBeklagtenEingetragen : Bool) : Wertung :=
  streitanmerkung61 verletzt true wiederherstellungBegehrt klageSpaetestensMitAnsuchen rechtDesBeklagtenEingetragen

/-! ## Sätze -/

/-- § 133 Abs 1: Nachweis, Schweigen, rechtzeitiger und verspäteter Widerspruch (Frist bis Samstag, den 2. März 2024). -/
theorem loeschung133_beispiele :
    loeschung133 true false .nichtZugestellt = .loeschen ∧ loeschung133 false true .nichtZugestellt = .loeschen ∧
      loeschung133 false false .nichtZugestellt = .beschlussNoetig ∧
      loeschung133 false false (.zugestellt ⟨2024, 3, 2⟩ none ⟨2024, 3, 4⟩) = .abwarten ∧
      loeschung133 false false (.zugestellt ⟨2024, 3, 2⟩ none ⟨2024, 3, 5⟩) = .loeschen ∧
      loeschung133 false false (.zugestellt ⟨2024, 3, 2⟩ (some ⟨2024, 3, 4⟩) ⟨2024, 3, 5⟩) = .beschlussNoetig ∧
      loeschung133 false false (.zugestellt ⟨2024, 3, 2⟩ (some ⟨2024, 3, 5⟩) ⟨2024, 3, 6⟩) = .loeschen ∧
      loeschung133 false false (.zugestellt ⟨1980, 6, 7⟩ (some ⟨1980, 6, 9⟩) ⟨1980, 7, 1⟩) = .offen := by decide

/-- § 133 Abs 2. -/
theorem anmerkung133_beispiele :
    einleitungAnmerken133 false = .ja ∧ einleitungAnmerken133 true = .offen ∧ spaetereEintragungHindert133 true = .nein ∧
      spaetereEintragungHindert133 false = .offen ∧ anmerkungLoeschen133 true false = .ja ∧ anmerkungLoeschen133 false true = .ja ∧
      anmerkungLoeschen133 false false = .offen ∧ anmerkungsanordnung133 true = (.nein, .nein) ∧ anmerkungsanordnung133 false = (.offen, .offen) := by decide

/-- § 134 lit b und c. -/
theorem zustellung134_beispiele :
    bekanntmachungZulaessig134 true true = .nein ∧ bekanntmachungZulaessig134 false true = .ja ∧ bekanntmachungZulaessig134 false false = .offen := by decide

/-- § 134 lit d. -/
theorem rechtsmittel134_beispiele :
    rechtsmittel134 .loeschungsanordnungGegenstandslos = .grundbuchsrecht ∧ rechtsmittel134 .loeschungUnzulaessig130 = .grundbuchsrecht ∧
      rechtsmittel134 .loeschungsankuendigung = .keines ∧ rechtsmittel134 .aufhebungEinesLoeschungsbeschlussesDurchRekursgericht = .keines ∧
      rechtsmittel134 .einleitungOderDurchfuehrung132 = .keines ∧ rechtsmittel134 .anmerkungsanordnung133 = .keines ∧
      rechtsmittel134 .sonstige = .ausserstreitrecht := by decide

/-- `rechtsmittel134`, `anfechtbar132` und `anmerkungsanordnung133` beantworten dieselbe Frage nicht verschieden: Gegen die Entscheidung über Einleitung und
    Durchführung und gegen die Anordnung der Anmerkung oder ihrer Löschung gibt es kein Rechtsmittel. -/
theorem rechtsmittel_wie_132_und_133 :
    (rechtsmittel134 .einleitungOderDurchfuehrung132 = .keines ∧ anfechtbar132 true = .nein) ∧
      (rechtsmittel134 .anmerkungsanordnung133 = .keines ∧ (anmerkungsanordnung133 true).2 = .nein) := by decide

/-- § 135: beide Bedingungen der Streitanmerkung werden geprüft. -/
theorem wiederherstellung135_beispiele :
    streitanmerkung135 true true true true = .ja ∧
      streitanmerkung135 false true true true = .nein ∧ streitanmerkung135 true false true true = .nein ∧
      streitanmerkung135 true true false true = .nein ∧ streitanmerkung135 true true true false = .nein := by decide

/-- § 135 Satz 2 mit §§ 63 und 64: ohne Dritte keine Frist; gegen eine verständigte dritte Person nur mit rechtzeitiger Anmerkung; ohne Verständigung und ohne
    bestimmten Tag offen, gegen Schlechtgläubige nicht verfristet; mit dem Tag drei Jahre. -/
theorem wiederherstellungsklage135_beispiele :
    wiederherstellungsklage135 false none = .offen ∧ wiederherstellungsklage135 true none = .nichtVerfristet ∧
      wiederherstellungsklage135 true (some ⟨true, true, ⟨2026, 3, 31⟩, some ⟨2026, 3, 31⟩, none, ⟨2026, 4, 1⟩, .ja⟩) = .nichtVerfristet ∧
      wiederherstellungsklage135 true (some ⟨true, true, ⟨2026, 3, 31⟩, none, none, ⟨2026, 4, 1⟩, .ja⟩) = .erloschen ∧
      wiederherstellungsklage135 true (some ⟨false, true, ⟨2026, 3, 31⟩, none, none, ⟨2026, 4, 1⟩, .ja⟩) = .streitanmerkungWirkt ∧
      wiederherstellungsklage135 true (some ⟨true, false, ⟨2026, 3, 31⟩, none, none, ⟨2026, 4, 1⟩, .ja⟩) = .offen ∧
      wiederherstellungsklage135 true (some ⟨true, false, ⟨2026, 3, 31⟩, none, none, ⟨2026, 4, 1⟩, .nein⟩) = .nichtVerfristetGegenSchlechtglaeubige ∧
      wiederherstellungsklage135 true (some ⟨false, false, ⟨2026, 3, 31⟩, none, none, ⟨2026, 4, 1⟩, .ja⟩) = .streitanmerkungWirkt ∧
      wiederherstellungsklage135 true (some ⟨true, false, ⟨2026, 3, 31⟩, none, some ⟨2023, 3, 1⟩, ⟨2026, 3, 1⟩, .ja⟩) = .nichtVerfristet ∧
      wiederherstellungsklage135 true (some ⟨true, false, ⟨2026, 3, 31⟩, none, some ⟨2023, 3, 1⟩, ⟨2026, 3, 3⟩, .ja⟩) = .erloschen := by decide

end AustrianLawLean.GBG.Loeschungsverfahren
