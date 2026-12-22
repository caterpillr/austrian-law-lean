import AustrianLawLean.EO.Rang215
import AustrianLawLean.EO.Edikt167
import AustrianLawLean.EO.Verwaltung188
import AustrianLawLean.EO.Versteigerung84a
import AustrianLawLean.ZustG.Empfaenger

/-!
# Exekution auf Bergwerkseigentum (§§ 241 bis 247 EO)

Was beim Bergbau in Zwangsverwaltung, Zwangsversteigerung und Verteilung anders gilt: zusätzliche Auslagen des Verwalters nach § 120 (§ 241, über `Ertraege113.unmittelbarNach120`), Beilagen des Antrags und Inhalt der Bekanntmachung (§ 242), Fristen, deren Einhaltung nicht erforderlich ist (§ 243, über `Einstellung148.sperre148`, `Verwaltung188.weitererTermin188`, `Schaetzung140.vorAblauf140`, `Edikt167.rahmen167` und `Edikt167.dreiMonate167`), das geringste Gebot von einem Drittel statt der Hälfte nach § 85 Abs 2 (§ 244, `Versteigerung84a.geringstesHoechstens85`), der Ausrufspreis beim stillgelegten Bergbau (§ 245), die Rangordnung vor § 216 Abs 1 Z 4 (§ 246, über `Rang215.stufen216` und `Verteilung122.stufen124`) und Zustellungen an den Bevollmächtigten (§ 247, über `ZustG.Empfaenger.adressat`).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 241 (`NOR40237111`), § 242 (`NOR40233753`), § 243 (`NOR40233754`), § 244 (`NOR40233755`), § 245 (`NOR40233756`), § 246 (`NOR40233757`), § 247 (`NOR40237112`).

Frühere Fassungen, nur für die Einordnung der Rechtsprechung gelesen (gleiche Gesetzesnummer), jeweils bis 30. 6. 2021 und mit anderem Inhalt: § 241 (`NOR12021164`), § 242 (`NOR12021165`, andere Beilagen, Zitat unten), § 243 (`NOR12021166`, Bergbaudienstbarkeiten ohne Anrechnung, ganz anderer Inhalt), § 244 (`NOR12021167`, ein Drittel ohne die Gegenstände des § 146 MinroG), § 245 (`NOR12021168`, mit Abs 1 Satz 2 und Abs 2, Zitat unten), § 246 (`NOR12021169`, andere Ziffern), § 247 (`NOR12021170`).

Fremde Normen (Eingaben, nicht gerechnet): die Gegenstände nach § 146 MinroG (Gesetzesnummer 10008040, `NOR12091460`) stecken im Wert von `geringstesHoechstens244`; die Zustellung an eine andere Person nach § 13 ZustG (Gesetzesnummer 10005522, `NOR40096028`) rechnet `ZustG.Empfaenger.adressat` in `zustellung247`.

Zitate:
* **§ 241 EO:**
  * § 241 Satz 1: „Zu den nach § 120 vom Verwalter aus den Erträgnissen unmittelbar zu berichtigenden Auslagen gehören insbesondere auch:“
  * § 241 Z 1: „die während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahr vor Bewilligung der Zwangsverwaltung rückständigen Beträge an Revierstollengebühren und an jährlichen Leistungen an den Besitzer der Oberfläche;“
  * § 241 Z 2: „die während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahre vor Bewilligung der Zwangsverwaltung rückständigen Beträge an Lohn und anderen Arbeitseinkommen der beim Betriebe des Bergbaues verwendeten Personen.“
* **§ 242 EO:**
  * § 242 Abs 1: „Dem Antrag auf Bewilligung der Zwangsversteigerung sind eine Abschrift aus dem Bergbuch und die Verleihungsurkunde sowie Angaben zu allfälligen Hilfsbaukonzessionen und Revierstollenkonzessionen anzuschließen.“
  * § 242 Abs 2: „In der Bekanntmachung des Versteigerungstermins sind der Name des Bergbaus, die sich darauf beziehenden Grubenmaße (Grubenfelder) und Überscharen, die Größe des Grubenfeldes, die mineralischen Rohstoffe, die in diesem Bergbau gewonnen werden oder wurden, und die dem Bergbau zunächst gelegene Eisenbahn- oder Schifffahrtsstation anzugeben.“
* **§ 243 EO:**
  * § 243: „Die Einhaltung der in § 148 Z 2 und § 188 Abs. 4 vorgesehenen Fristen sowie der in § 140 Abs. 1 und § 167 Abs. 2 bestimmten Zwischenfristen ist nicht erforderlich.“
* **§ 244 EO:**
  * § 244 Abs 1: „Bei Versteigerung von Gegenständen des Bergwerkseigentums beträgt das geringste zulässige Gebot ein Drittel des der Versteigerung zugrunde gelegten Werts der Bergwerksberechtigung samt den in § 146 MinroG genannten Gegenständen.“
  * § 244 Abs 2: „Entstehen während der Zwangsversteigerung Zweifel über Art, Menge und Zuordnung der in § 146 MinroG genannten Gegenstände, so hat die Bundesministerin für Landwirtschaft, Regionen und Tourismus als Montanbehörde darüber zu entscheiden.“
* **§ 245 EO:**
  * § 245: „Wird die Zwangsversteigerung eines außer Betrieb befindlichen und unfahrbaren Bergbaues beantragt, so ist der Betrag der Forderung, zu Gunsten deren Exekution geführt wird, der Versteigerung als Ausrufspreis zugrunde zu legen.“
* **§ 246 EO:**
  * § 246 Satz 1: „Bei Verteilung des durch die Versteigerung einer Bergwerksberechtigung oder eines anderen Gegenstandes des Bergwerkseigentums samt den in § 146 MinroG genannten Gegenständen erzielten Erlöses sind vor den in § 216 Abs. 1 Z 4 bezeichneten Forderungen aus der Masse in der hier bezeichneten Ordnung zu bezahlen:“
  * § 246 Z 1: „die aus dem letzten Jahr vor dem Tag der Erteilung des Zuschlags rückständigen Beträge an Lohn und anderen Arbeitseinkommen der beim Betrieb des versteigerten Bergbauobjekts tätigen Personen;“
  * § 246 Z 2 Satz 1: „die aus dem letzten Jahr vor dem Tag der Erteilung des Zuschlags rückständigen Beträge an Revierstollengebühren und an jährlichen Leistungen an den Besitzer der Oberfläche.“
  * § 246 Z 2 Satz 2: „Sind diese Forderungen, Abgaben und Gebühren länger als ein Jahr rückständig, so sind sie nach den in § 217 Abs. 1 Z 2 bezeichneten Ansprüchen aus der Verteilungsmasse zu tilgen;“
  * § 246 Z 3: „die Kosten der Schätzung der Bergwerksberechtigung oder eines anderen Gegenstandes des Bergwerkseigentums und der in § 146 MinroG genannten Gegenstände.“
* **§ 247 EO:**
  * § 247: „Mit Ausnahme des eine Exekution bewilligenden Beschlusses können alle Zustellungen an Bergbauunternehmer oder Bergbauberechtigte, welche im Laufe einer auf Gegenstände des Bergwerkseigentums geführten Exekution vorkommen, an den zur Besorgung der Verwaltung des Bergbaues bestellten Bevollmächtigten bewirkt werden.“
* **Frühere Fassung:**
  * § 242 Abs 2 idF bis 30. 6. 2021 (`NOR12021165`): „In der Bekanntmachung des Versteigerungstermines ist der Name des Bergwerkes oder Feldes, die Größe des Feldes, die Mineralien, auf deren Aufschluss die Verleihung erfolgt ist, und die dem Werke zunächst gelegene Eisenbahn- oder Schiffahrtsstation anzugeben.“
  * § 245 Abs 2 idF bis 30. 6. 2021 (`NOR12021168`): „Die Bekanntmachung der Versteigerung hat die Mittheilung zu enthalten, dass das zur Versteigerung gelangende Object auch unter dem gleichzeitig bekanntzugebenden Schätzungs- oder Ausrufspreise hintangegeben wird.“
* **§ 146 MinroG:**
  * § 146: „Die zur Ausübung der Bergbauberechtigung erforderlichen Bergbauanlagen, das erforderliche Bergbauzubehör (Betriebsfahrzeuge, Tagbaugeräte, Betriebseinrichtungen, wie Apparate, Maschinen u. dgl., Werkzeuge und sonstige Betriebsmittel, Gegenstände von Schutzausrüstungen sowie Arbeitsstoffe, wie Sprengmittel, Hydraulikflüssigkeiten u. dgl.), das die Bergbauberechtigung betreffende Karten- und Unterlagenmaterial sowie die beim Bergbaubetrieb befindlichen noch nicht verkaufsfähigen mineralischen Rohstoffe sind als solches einer abgesonderten Exekution entzogen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 241 (0 Treffer), § 242 (1 Treffer), § 243 (0 Treffer), § 244 (0 Treffer), § 245 (0 Treffer), § 246 (0 Treffer), § 247 (0 Treffer). Null Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 242, OGH **RS0003397** (`ECLI:AT:OGH0002:1971:RS0003397`, 3Ob102/71; 1971-11-10): »Im Gesellschaftseigentum stehende Pfandsachen können nicht in gleicher Weise auch den Eigentümern der Betriebsliegenschaft gehören und von diesen als Zubehör der Liegenschaft gewidmet werden.« Einordnung: Rechtssatz zu früherer Fassung (§ 242 idF bis 30. 6. 2021, `NOR12021165`), anderer Inhalt: Zubehöreigenschaft, nicht Beilagen oder Bekanntmachung; nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt (zur geltenden Fassung gibt es keinen Rechtssatz).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zwischenfristen‘ des § 167 Abs 2 (§ 243):** Satz 2 nennt einen Mindestzeitraum zwischen Bewilligung und Termin; Satz 1 einen Rahmen von ein bis zwei Monaten ab der Anberaumung. Ob beide gemeint sind, ist offen (`Lesart243`; `erforderlich243` gibt für den Rahmen `offen`, `rahmen243`).
* **‚nicht erforderlich‘ (§ 243):** heißt nicht ‚unzulässig‘: Das Gericht darf die Fristen einhalten, muss es aber nicht. Das Modell nimmt den Fristen beim Bergwerk ihre Wirkung (`sperre243`, `weitererTermin243`, `schaetzung243`, `dreiMonate243`).
* **Wert samt den Gegenständen des § 146 MinroG (§ 244 Abs 1):** Was dazugehört, ist Eingabe (Wert in `geringstesHoechstens244`); entscheidet bei Zweifeln die Montanbehörde (§ 244 Abs 2, `zweifel244`).
* **Geringstes Gebot beim Ausrufspreis (§ 245):** Bis 30. 6. 2021 schloss Abs 1 Satz 2 das geringste Gebot aus und Abs 2 erlaubte den Zuschlag unter dem Ausrufspreis; beides ist gestrichen. Ob jetzt ein Drittel des Ausrufspreises (§ 244 Abs 1) oder der ganze Ausrufspreis gilt, sagt der Text nicht (`Lesart245`, `gebot245`).
* **Stellung der Stufen (§ 246 Satz 1):** ‚vor den in § 216 Abs. 1 Z 4 bezeichneten Forderungen‘ sagt nicht, ob vor oder nach § 216 Abs 1 Z 1 bis 3 (`Stellung246`). Die beiden Lesarten verteilen verschieden, sobald die Masse nicht alle Stufen vor Z 4 deckt.
* **‚diese Forderungen, Abgaben und Gebühren‘ (§ 246 Z 2 Satz 2):** steht in Z 2, nennt aber ‚Forderungen‘; ob der Lohn der Z 1 mitgemeint ist, ist offen (`Lesart246`).
* **Bevollmächtigter (§ 247):** Ob ‚können … bewirkt werden‘ eine Anordnung des Gerichts nach § 13 ZustG ist oder dem Zustellrecht vorgeht, sagt § 247 nicht; das Modell liest sie als Anordnung (Tatsache) und rechnet mit beiden Lesarten von `ZustG.Empfaenger.Lesart` (`zustellung247_beispiele`).

## Befunde

* **§ 241 wie § 120 (`unmittelbar241_wie_120`):** Für alle Einleitungen, Enden, Fälligkeiten und beide Sichten sind die Auslagen des § 241 so zu berichtigen wie der Lohn beim Personal eines Grundstücks oder Wohnhauses nach § 120 Abs 2 Z 3. Ohne § 241 wäre der Lohn der Bergleute nach `Ertraege113.unmittelbarNach120` ‚nicht geregelt‘ (`unmittelbar241_beispiele`).
* **§ 243 über alle Eingaben (`sperre243_nur_ohne_bergwerk`, `weitererTermin243_wie_188`, `schaetzung243_und_dreiMonate243`):** Beim Bergwerk schließt die Sperre des § 148 Z 2 nie aus, ein Antrag auf einen weiteren Termin zählt immer wie am Tag des Termins, die Sollfrist des § 140 Abs 1 und die drei Monate des § 167 Abs 2 stehen nie entgegen; ohne Bergwerk gelten die Paragraphen unverändert. Grenzen am Feiertag 8. 12. 2026 in `sperre243_feiertag`, Antrag drei Jahre nach dem Termin in `weitererTermin243_beispiel`.
* **§ 244 gegen § 85 Abs 2 (`geringstes244_unter_85`):** Für alle Werte und Beträge genügt nach § 244, was nach § 85 Abs 2 genügt; umgekehrt nicht (300 000 zu 100 000 Cent, `geringstes244_beispiele`). Das aufgerundete Drittel ist das kleinste ausreichende Gebot (`geringstes244_grenzen`).
* **§ 245 (`gebot245_lesarten`):** Wer den ganzen Ausrufspreis bietet, erreicht auch das Drittel.
* **§ 246 (`verteilung246_hoechstens`, `verteilung246_ohne_bergwerk`):** Für alle Stellungen, Rundungen, Massen und Ordnungen übersteigen Zuweisungen und Rest nie den Erlös, kein Anspruch erhält mehr als seinen Gesamtbetrag; ohne Forderungen des § 246 verteilt das Modell genau wie `Rang215.verteilung216`. Grenze am Jahrestag in `stelle246_grenze`.
* **§ 247 (`zustellung247_bewilligung`):** Für alle Lesarten und Arten geht der Bewilligungsbeschluss nie an den Bevollmächtigten.

**Annahmen:**
* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Ein Jahr ‚vor Bewilligung‘ (§ 241) und ‚vor dem Tag der Erteilung des Zuschlags‘ (§ 246) wird wie in `Ertraege113.zeitraum120` und `Rang215.rueckstand216` gezählt; der Jahrestag ist `offen`.
* § 242 schreibt für fehlende Beilagen oder Angaben keine Folge vor; `fehlend242` und `fehlendeAngaben242` zählen nur auf.
* Geldbeträge in Cent; das Drittel des § 244 wird ohne Rundung verglichen, ein Betrag nach `Rundung244`.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Bergwerk241`. Erster Lauf: 129 Mutanten, 114 gültig, 104 getötet, 10 überlebt, 15 ungültig. Danach neue Fälle in `fehlend242_beispiele` (nur die Bergbuchsabschrift fehlt) und `stelle246_grenze` (Z 2 und § 217 Abs 1 Z 2 je in beide Richtungen, Lohn in Z 2 und Z 3); der nie erreichte Zweig von `rahmen243` ist entfernt. Zweiter, voller Lauf: 128 Mutanten, 112 gültig, 108 getötet, 4 überlebt, 16 ungültig. Die vier Überlebenden sind gleichwertig:

* `erforderlich243` mit vertauschten Lesarten: `beide5b` ist symmetrisch.
* `sperre243`, `weitererTermin243` und `dreiMonate243` mit einer anderen Frist als `Frist243`-Argument: `erforderlich243` behandelt alle Fristen außer `Frist243.rahmen167` gleich.

`verteilung246` hat keinen gültigen Werkzeug-Mutanten; von Hand geprüft (Rest gleich Masse, erste Stufe weggelassen, nur Kapital statt Gesamtbetrag): alle getötet. Ebenso von Hand getötet: zwei Jahre statt einem in `unmittelbar241`, Anordnung in `zustellung247` ohne Rücksicht auf `bevollmaechtigter247`.

## Nicht modelliert

Alle Stellen der §§ 241 bis 247 sind mit `@key` abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 241, 242, 243, 244, 245, 246, 247 EO, § 146 MinroG | `unmittelbar241_wie_120`, `sperre243_nur_ohne_bergwerk`, `weitererTermin243_wie_188`, `geringstes244_unter_85`, `verteilung246_hoechstens`, `verteilung246_ohne_bergwerk`, `zustellung247_bewilligung`, `sperre243_feiertag`, `stelle246_grenze`

namespace AustrianLawLean.EO.Bergwerk241

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Einleitung97)
open AustrianLawLean.EO.Versteigerung133 (Einleitung133)
open AustrianLawLean.EO.Termin177 (Termin177)
open AustrianLawLean.EO.Verteilung122 (Rundung125 stufen124 rest126)
open AustrianLawLean.EO.Rang215 (Anspruch216 Ordnung216 gesamt216 stufen216 verteilung216 rueckstand216 aelter217)
open AustrianLawLean.EO.Ertraege113 (Posten120 zeitraum120 unmittelbarNach120)
open AustrianLawLean.EO.Edikt167 (Art167)

/-! ## Zwangsverwaltung (§ 241) -/

/-- **§ 241 Satz 1, Z 1 und 2 mit § 120:** Ist eine Auslage des Bergbaus (Revierstollengebühren und jährliche Leistungen an den Besitzer der Oberfläche nach Z 1, Lohn und anderes Arbeitseinkommen der beim Betrieb des Bergbaus verwendeten Personen nach Z 2; Tag der Fälligkeit) vom Verwalter ‚nach § 120 … aus den Erträgnissen unmittelbar zu berichtigen‘? Beide Ziffern: ‚die während der Zwangsverwaltung fällig werdenden und die aus dem letzten Jahr vor Bewilligung der Zwangsverwaltung rückständigen Beträge‘: gezählt wie § 120 Abs 2 Z 3 mit `Ertraege113.zeitraum120` und einem Jahr (`ja`: `besteht`, am Jahrestag `offen`); sonst sagt § 241 nichts (‚insbesondere‘). Ende der Zwangsverwaltung vor der Bewilligung: `none` (wie `Ertraege113.unmittelbarNach120`).
    * @key p241/t1/satz1
    * @key p241/z1
    * @key p241/z2 -/
def unmittelbar241 (ein : Einleitung97) (ende : Option KalenderTag) (faellig : KalenderTag) : Option Ausgang :=
  let unmoeglich : Bool := match ende with
    | some x => decide (x.val.toTag < ein.bewilligung.val.toTag)
    | none => false
  if unmoeglich then none else some (folgeWenn (zeitraum120 ein ende 1 faellig))

/-! ## Zwangsversteigerung: Antrag und Bekanntmachung (§ 242) -/

/-- Was dem Antrag auf Bewilligung der Zwangsversteigerung anzuschließen ist (§ 242 Abs 1). -/
inductive Beilage242 where
  /-- Eine Abschrift aus dem Bergbuch. -/
  | bergbuch
  /-- Die Verleihungsurkunde. -/
  | verleihungsurkunde
  /-- Angaben zu allfälligen Hilfsbaukonzessionen. -/
  | hilfsbau
  /-- Angaben zu allfälligen Revierstollenkonzessionen. -/
  | revierstollen
  deriving DecidableEq, Repr

/-- **§ 242 Abs 1:** Was fehlt dem Antrag (angeschlossene Beilagen)? ‚sind … anzuschließen‘: eine Abschrift aus dem Bergbuch, die Verleihungsurkunde und Angaben zu allfälligen Hilfsbau- und Revierstollenkonzessionen (auch ohne solche Konzessionen ist eine Angabe zu machen; Annahme). Welche Folge ein Fehlen hat, sagt Abs 1 nicht (keine Abweisung vorgeschrieben).
    * @key p242/abs1 -/
def fehlend242 (angeschlossen : List Beilage242) : List Beilage242 :=
  [Beilage242.bergbuch, .verleihungsurkunde, .hilfsbau, .revierstollen].filter fun b => !angeschlossen.contains b

/-- Was die Bekanntmachung des Versteigerungstermins anzugeben hat (§ 242 Abs 2). -/
inductive Angabe242 where
  /-- Der Name des Bergbaus. -/
  | name
  /-- Die sich darauf beziehenden Grubenmaße (Grubenfelder) und Überscharen. -/
  | grubenmasse
  /-- Die Größe des Grubenfeldes. -/
  | groesse
  /-- Die mineralischen Rohstoffe, die gewonnen werden oder wurden. -/
  | rohstoffe
  /-- Die dem Bergbau zunächst gelegene Eisenbahn- oder Schifffahrtsstation. -/
  | station
  deriving DecidableEq, Repr

/-- **§ 242 Abs 2:** Welche Angaben fehlen der Bekanntmachung des Versteigerungstermins (enthaltene Angaben)? ‚sind … anzugeben‘: alle fünf Angaben von `Angabe242`, zusätzlich zum Inhalt nach § 170.
    * @key p242/abs2 -/
def fehlendeAngaben242 (enthalten : List Angabe242) : List Angabe242 :=
  [Angabe242.name, .grubenmasse, .groesse, .rohstoffe, .station].filter fun a => !enthalten.contains a

/-! ## Fristen (§ 243) -/

/-- Die Fristen und Zwischenfristen, die § 243 nennt. -/
inductive Frist243 where
  /-- § 148 Z 2: das halbe Jahr, vor dessen Ablauf keine neue Versteigerung beantragt werden kann (`Einstellung148.sperre148`). -/
  | sperre148
  /-- § 188 Abs 4: die zwei Jahre für den Antrag auf einen weiteren Termin (`Verwaltung188.weitererTermin188`). -/
  | weitererTermin188
  /-- § 140 Abs 1: die drei Wochen vor der Schätzung (`Schaetzung140.vorAblauf140`). -/
  | schaetzung140
  /-- § 167 Abs 2 Satz 1: ein bis zwei Monate zwischen Anberaumung und Termin (`Edikt167.rahmen167`). -/
  | rahmen167
  /-- § 167 Abs 2 Satz 2: mindestens drei Monate zwischen Bewilligung und Termin (`Edikt167.dreiMonate167`). -/
  | dreiMonate167
  deriving DecidableEq, Repr

/-- Was ‚die in … § 167 Abs. 2 bestimmten Zwischenfristen‘ umfasst (Lesart, keine Voreinstellung). -/
inductive Lesart243 where
  /-- Nur den Mindestzeitraum des Satzes 2 (der Rahmen des Satzes 1 ist keine Frist zwischen zwei Handlungen der Parteien, sondern eine Weisung für die Anberaumung). -/
  | nurMindestzeitraum
  /-- Beide Sätze (Plural ‚Zwischenfristen‘). -/
  | beideSaetze
  deriving DecidableEq, Repr

/-- **§ 243 (je Lesart):** Ist die Einhaltung der Frist bei einem Gegenstand des Bergwerkseigentums (Tatsache) erforderlich? ‚ist nicht erforderlich‘: ausdrücklich verneint, `ausgeschlossen`, für § 148 Z 2, § 188 Abs 4, § 140 Abs 1 und den Mindestzeitraum des § 167 Abs 2 Satz 2; den Rahmen des § 167 Abs 2 Satz 1 je nach `Lesart243`. Bei anderen Gegenständen sagt § 243 nichts (die Fristen gelten nach ihren eigenen Paragraphen).
    * @key p243/t1 -/
def erforderlichNach243 (l : Lesart243) (bergwerk : Bool) (f : Frist243) : Ausgang :=
  if !bergwerk then .nichtGeregelt
  else match f with
    | .rahmen167 => if l = .beideSaetze then .ausgeschlossen else .nichtGeregelt
    | _ => .ausgeschlossen

/-- **§ 243 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p243/t1 -/
def erforderlich243 (bergwerk : Bool) (f : Frist243) : Ausgang :=
  beide5b (erforderlichNach243 .nurMindestzeitraum bergwerk f) (erforderlichNach243 .beideSaetze bergwerk f)

/-- **§ 243 mit § 148 Z 2:** Ist die neue Versteigerung wegen der Sperre des halben Jahres ausgeschlossen (Eingaben wie `Einstellung148.sperre148`)? Ist die Einhaltung der Frist nicht erforderlich (`erforderlich243`), sagt die Sperre nichts (‚nicht geregelt‘); sonst der Ausgang von `Einstellung148.sperre148`. `none` wie dort.
    * @key p243/t1 -/
def sperre243 (bergwerk : Bool) (k : Fristkalender) (einstellungsantrag neuerAntrag beschluss : KalenderTag)
    (dieselbeForderung dieselbeLiegenschaft : Bool) : Option Ausgang :=
  (Einstellung148.sperre148 k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbeLiegenschaft).map fun a =>
    if erforderlich243 bergwerk .sperre148 = .ausgeschlossen then .nichtGeregelt else a

/-- **§ 243 mit § 188 Abs 4 Satz 1:** Ist auf den Antrag ein weiterer Versteigerungstermin anzuberaumen (Eingaben wie `Verwaltung188.weitererTermin188`)? Ist die Einhaltung der zwei Jahre nicht erforderlich (`erforderlich243`), zählt jeder Antrag nach dem Termin als rechtzeitig; sonst `Verwaltung188.weitererTermin188`. Ein Antrag vor dem Termin ist unmöglich: `none` (wie dort).
    * @key p243/t1 -/
def weitererTermin243 (bergwerk : Bool) (k : Fristkalender) (t : Termin177) (gebote : List Nat) (geringstesGebot : Nat)
    (antrag : KalenderTag) : Option Ausgang :=
  if antrag.val.toTag < t.tag.val.toTag then none
  else Verwaltung188.weitererTermin188 k t gebote geringstesGebot
    (if erforderlich243 bergwerk .weitererTermin188 = .ausgeschlossen then t.tag else antrag)

/-- **§ 243 mit § 140 Abs 1:** Läge eine Schätzung am Tag entgegen der Sollfrist von drei Wochen? Ist die Einhaltung nicht erforderlich (`erforderlich243`): `nein`; sonst `Schaetzung140.vorAblauf140`.
    * @key p243/t1 -/
def schaetzung243 (bergwerk : Bool) (e : Einleitung133) (tag : KalenderTag) : Wertung :=
  if erforderlich243 bergwerk .schaetzung140 = .ausgeschlossen then .nein else Schaetzung140.vorAblauf140 e tag

/-- **§ 243 mit § 167 Abs 2 Satz 2:** Steht der Mindestzeitraum von drei Monaten dem Termin entgegen? Ist die Einhaltung nicht erforderlich (`erforderlich243`): ‚nicht geregelt‘; sonst `Edikt167.dreiMonate167`.
    * @key p243/t1 -/
def dreiMonate243 (bergwerk : Bool) (a : Art167) (t : Termin177) : Ausgang :=
  if erforderlich243 bergwerk .dreiMonate167 = .ausgeschlossen then .nichtGeregelt else Edikt167.dreiMonate167 a t

/-- **§ 243 mit § 167 Abs 2 Satz 1:** Ist der Termin zulässig, gemessen am Rahmen von ein bis zwei Monaten ab der Anberaumung? Beim Bergwerk weichen die Lesarten von `Lesart243` ab (`erforderlich243` gibt `offen`): innerhalb des Rahmens `ja`, sonst `offen`; ohne Bergwerk `ja` oder `nein` nach `Edikt167.rahmen167`. Ein Termin vor der Anberaumung: `none` (wie dort).
    * @key p243/t1 -/
def rahmen243 (bergwerk : Bool) (anberaumung termin : KalenderTag) : Option Wertung :=
  (Edikt167.rahmen167 anberaumung termin).map fun b =>
    if erforderlich243 bergwerk .rahmen167 = .offen then (if b then .ja else .offen) else Wertung.ofBool b

/-! ## Geringstes Gebot und Ausrufspreis (§§ 244 und 245) -/

/-- **§ 244 Abs 1:** Ist das geringste Gebot höchstens der gegebene Betrag (Cent)? ‚ein Drittel des der Versteigerung zugrunde gelegten Werts der Bergwerksberechtigung samt den in § 146 MinroG genannten Gegenständen‘ (Wert in Cent; ohne Rundung verglichen: Wert höchstens das Dreifache des Betrags, wie `Versteigerung84a.geringstesHoechstens85` mit der Hälfte).
    * @key p244/abs1 -/
def geringstesHoechstens244 (wert betrag : Nat) : Bool :=
  decide (wert ≤ 3 * betrag)

/-- Wie das Drittel auf ganze Cent gebracht wird, wenn ein Betrag gebraucht wird (Lesart, keine Voreinstellung). -/
inductive Rundung244 where
  /-- Aufgerundet: das kleinste Gebot in Cent, das das Drittel erreicht. -/
  | auf
  /-- Abgerundet. -/
  | ab
  deriving DecidableEq, Repr

/-- **§ 244 Abs 1 (je Rundung):** Das geringste Gebot in Cent (etwa für `Verwaltung188.weitererTermin188`): ein Drittel des Werts, auf- oder abgerundet.
    * @key p244/abs1 -/
def geringstes244 (r : Rundung244) (wert : Nat) : Nat :=
  match r with
  | .auf => (wert + 2) / 3
  | .ab => wert / 3

/-- Wer über Zweifel nach § 244 Abs 2 entscheidet. -/
inductive Stelle244 where
  /-- Die Bundesministerin für Landwirtschaft, Regionen und Tourismus als Montanbehörde. -/
  | montanbehoerde
  /-- Das Exekutionsgericht. -/
  | exekutionsgericht
  deriving DecidableEq, Repr

/-- **§ 244 Abs 2:** Hat die Stelle über Zweifel über Art, Menge und Zuordnung der in § 146 MinroG genannten Gegenstände zu entscheiden? ‚Entstehen während der Zwangsversteigerung Zweifel‘ (Tatsache): die Montanbehörde ‚hat … zu entscheiden‘ (`besteht`); zum Exekutionsgericht sagt Abs 2 nichts (kein ‚nur‘). Ohne Zweifel sagt Abs 2 nichts.
    * @key p244/abs2 -/
def zweifel244 (zweifel : Bool) : Stelle244 → Ausgang
  | .montanbehoerde => if zweifel then .besteht else .nichtGeregelt
  | .exekutionsgericht => .nichtGeregelt

/-- **§ 245:** Ist der Betrag (Cent) der Versteigerung als Ausrufspreis zugrunde zu legen? ‚Wird die Zwangsversteigerung eines außer Betrieb befindlichen und unfahrbaren Bergbaues beantragt‘ (beides Tatsachen): ‚der Betrag der Forderung, zu Gunsten deren Exekution geführt wird‘ (Cent): genau dieser `besteht`, ein anderer `ausgeschlossen`. Sonst sagt § 245 nichts.
    * @key p245/t1 -/
def ausrufspreis245 (ausserBetrieb unfahrbar : Bool) (forderung betrag : Nat) : Ausgang :=
  if ausserBetrieb && unfahrbar then (if betrag = forderung then .besteht else .ausgeschlossen) else .nichtGeregelt

/-- Welches geringste Gebot beim Ausrufspreis des § 245 gilt (Lesart, keine Voreinstellung). -/
inductive Lesart245 where
  /-- Ein Drittel des Ausrufspreises: er ist der ‚der Versteigerung zugrunde gelegte Wert‘ des § 244 Abs 1. -/
  | drittel
  /-- Der ganze Ausrufspreis. -/
  | ganz
  deriving DecidableEq, Repr

/-- **§ 245 mit § 244 Abs 1 (je Lesart):** Erreicht das Gebot (Cent) das geringste Gebot, wenn die Forderung (Cent) Ausrufspreis ist? `Lesart245.drittel` über `geringstesHoechstens244`, `Lesart245.ganz` mindestens die Forderung.
    * @key p245/t1 -/
def gebotNach245 (l : Lesart245) (forderung gebot : Nat) : Bool :=
  match l with
  | .drittel => geringstesHoechstens244 forderung gebot
  | .ganz => decide (forderung ≤ gebot)

/-- **§ 245 mit § 244 Abs 1 (beide Lesarten):** Ist das Gebot beim außer Betrieb befindlichen und unfahrbaren Bergbau zu berücksichtigen? Notwendige Bedingung: erreicht es das geringste Gebot nach beiden Lesarten nicht, `ausgeschlossen`; nach beiden ‚nicht geregelt‘; sonst `offen`. Bei anderen Bergbauen sagt § 245 nichts.
    * @key p245/t1 -/
def gebot245 (ausserBetrieb unfahrbar : Bool) (forderung gebot : Nat) : Ausgang :=
  if ausserBetrieb && unfahrbar then
    let a := gebotNach245 .drittel forderung gebot
    let b := gebotNach245 .ganz forderung gebot
    notwendigeBedingung (if a = b then Wertung.ofBool a else .offen)
  else .nichtGeregelt

/-! ## Verteilung (§ 246) -/

/-- Eine Forderung, die § 246 ordnet. -/
inductive Forderung246 where
  /-- Z 1: Lohn und anderes Arbeitseinkommen der beim Betrieb des versteigerten Bergbauobjekts tätigen Personen. -/
  | lohn
  /-- Z 2: Revierstollengebühren. -/
  | revierstollen
  /-- Z 2: jährliche Leistungen an den Besitzer der Oberfläche. -/
  | oberflaeche
  /-- Z 3: Kosten der Schätzung. -/
  | schaetzung
  deriving DecidableEq, Repr

/-- Die Stellen, an die § 246 eine Forderung setzt. -/
inductive Stelle246 where
  /-- Z 1. -/
  | z1
  /-- Z 2 Satz 1. -/
  | z2
  /-- Z 3. -/
  | z3
  /-- Z 2 Satz 2: nach den Ansprüchen des § 217 Abs 1 Z 2. -/
  | nachZinsen217
  deriving DecidableEq, Repr

/-- Worauf sich ‚diese Forderungen, Abgaben und Gebühren‘ in § 246 Z 2 Satz 2 beziehen (Lesart, keine Voreinstellung). -/
inductive Lesart246 where
  /-- Nur auf die Beträge der Z 2 Satz 1. -/
  | nurZ2
  /-- Auch auf den Lohn der Z 1 (‚Forderungen‘). -/
  | auchZ1
  deriving DecidableEq, Repr

/-- **§ 246 Z 1 bis 3 (je Lesart):** Gehört die Forderung (Tag der Fälligkeit, Tag des Zuschlags) an diese Stelle? Z 1 und Z 2 Satz 1: ‚aus dem letzten Jahr vor dem Tag der Erteilung des Zuschlags rückständig‘ (`Rang215.rueckstand216` mit einem Jahr). Z 2 Satz 2: ‚länger als ein Jahr rückständig‘ (`Rang215.aelter217` mit einem Jahr), für den Lohn nur nach `Lesart246.auchZ1`. Z 3: die Schätzungskosten ohne Zeitraum.
    * @key p246/z1
    * @key p246/z2/satz1
    * @key p246/z2/satz2
    * @key p246/z3 -/
def stelle246 (l : Lesart246) (f : Forderung246) (faellig zuschlag : KalenderTag) : Stelle246 → Wertung
  | .z1 => if f = .lohn then rueckstand216 1 faellig zuschlag else .nein
  | .z2 => if f = .revierstollen || f = .oberflaeche then rueckstand216 1 faellig zuschlag else .nein
  | .z3 => if f = .schaetzung then .ja else .nein
  | .nachZinsen217 =>
    match f with
    | .revierstollen | .oberflaeche => aelter217 1 faellig zuschlag
    | .lohn => if l = .auchZ1 then aelter217 1 faellig zuschlag else .nein
    | .schaetzung => .nein

/-- Wo die Stufen der Z 1 bis 3 im Verhältnis zu § 216 Abs 1 Z 1 bis 3 stehen (Lesart, keine Voreinstellung): § 246 sagt nur ‚vor den in § 216 Abs. 1 Z 4 bezeichneten Forderungen‘. -/
inductive Stellung246 where
  /-- Vor § 216 Abs 1 Z 1. -/
  | vorZ1
  /-- Nach § 216 Abs 1 Z 3, unmittelbar vor Z 4. -/
  | nachZ3
  deriving DecidableEq, Repr

/-- Die Ansprüche bei der Verteilung des Erlöses aus einem Gegenstand des Bergwerkseigentums: die Ordnung nach §§ 216 und 217 und die Stufen des § 246. -/
structure Ordnung246 where
  /-- Die Ordnung nach §§ 216 und 217 (`Rang215.Ordnung216`). -/
  basis : Ordnung216
  /-- § 246 Z 1. -/
  z1 : List Anspruch216
  /-- § 246 Z 2 Satz 1. -/
  z2 : List Anspruch216
  /-- § 246 Z 3. -/
  z3 : List Anspruch216
  /-- § 246 Z 2 Satz 2 (länger als ein Jahr rückständig). -/
  spaet : List Anspruch216
  deriving Repr

/-- **§ 246 Satz 1 und Z 2 Satz 2 (je Stellung):** In welcher Reihenfolge sind die Stufen zu berichtigen? ‚vor den in § 216 Abs. 1 Z 4 bezeichneten Forderungen … in der hier bezeichneten Ordnung‘: Z 1, Z 2, Z 3 vor Z 4 (vor oder nach § 216 Abs 1 Z 1 bis 3 nach `Stellung246`); die länger als ein Jahr rückständigen Beträge ‚nach den in § 217 Abs. 1 Z 2 bezeichneten Ansprüchen‘, also zuletzt. `none` wie `Rang215.stufen216`.
    * @key p246/t1/satz1
    * @key p246/z2/satz2 -/
def stufen246 (s : Stellung246) (o : Ordnung246) : Option (List (List Anspruch216)) :=
  (stufen216 o.basis).map fun st =>
    match s with
    | .vorZ1 => [o.z1, o.z2, o.z3] ++ st ++ [o.spaet]
    | .nachZ3 => st.take 3 ++ [o.z1, o.z2, o.z3] ++ st.drop 3 ++ [o.spaet]

/-- **§ 246 mit § 218 (je Stellung und Rundung):** Wie viel (Cent) erhält jeder Anspruch aus dem Erlös, und welcher Rest bleibt für den Verpflichteten? Die Stufen von `stufen246` wie `Rang215.verteilung216` über `Verteilung122.stufen124` und `Verteilung122.rest126`. `none` wie `stufen246`.
    * @key p246/t1/satz1 -/
def verteilung246 (s : Stellung246) (r : Rundung125) (masse : Nat) (o : Ordnung246) : Option (List (List Nat) × Nat) :=
  (stufen246 s o).map fun st =>
    let g := st.map (·.map gesamt216)
    (stufen124 r masse g, rest126 masse g)

/-! ## Zustellung (§ 247) -/

/-- Was zugestellt wird (§ 247). -/
inductive Schriftstueck247 where
  /-- Der eine Exekution bewilligende Beschluss. -/
  | bewilligung
  /-- Jede andere Zustellung im Lauf der Exekution. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 247:** Kann die Zustellung an einen Bergbauunternehmer oder Bergbauberechtigten im Lauf einer Exekution auf Gegenstände des Bergwerkseigentums (Tatsache) an den zur Besorgung der Verwaltung des Bergbaus bestellten Bevollmächtigten (bestellt: Tatsache) bewirkt werden? ‚können … bewirkt werden‘: Befugnis (`besteht`); ‚Mit Ausnahme des eine Exekution bewilligenden Beschlusses‘: für ihn gilt § 247 nicht (‚nicht geregelt‘, es bleibt beim Zustellrecht). Ohne Bevollmächtigten oder außerhalb einer solchen Exekution sagt § 247 nichts.
    * @key p247/t1 -/
def bevollmaechtigter247 (bergwerk bestellt : Bool) (s : Schriftstueck247) : Ausgang :=
  if bergwerk && bestellt then
    match s with
    | .bewilligung => .nichtGeregelt
    | .anderes => .besteht
  else .nichtGeregelt

/-- **§ 247 mit § 13 Abs 1 Satz 2 und Abs 3 ZustG (je Lesart des ZustG):** An wen ist zuzustellen (`ZustG.Empfaenger.Adressat`)? Empfänger ist der Bergbauunternehmer (natürliche Person oder nicht, `ZustG.Empfaenger.Art`); macht das Gericht von der Befugnis nach `bevollmaechtigter247` Gebrauch (Tatsache), ist das eine Anordnung, an eine andere Person zuzustellen, nämlich an den Bevollmächtigten (seine Art). Das Ergebnis nach `ZustG.Empfaenger.adressat`. -/
def zustellung247 (l : ZustG.Empfaenger.Lesart) (bergwerk bestellt angeordnet : Bool) (s : Schriftstueck247)
    (unternehmer bevollmaechtigter : ZustG.Empfaenger.Art) : ZustG.Empfaenger.Adressat :=
  ZustG.Empfaenger.adressat l
    ⟨unternehmer, if angeordnet && bevollmaechtigter247 bergwerk bestellt s = .besteht then some bevollmaechtigter else none⟩

/-! ## Sätze -/

/-- **§ 241 mit § 120 Abs 2 Z 3 (für alle Einleitungen, Enden, Fälligkeiten und Beträge, beide Sichten):** Lohn und die Beträge der Z 1 sind beim Bergbau so unmittelbar zu berichtigen wie der Lohn beim Personal eines Grundstücks oder Wohnhauses nach § 120 Abs 2 Z 3 (`Ertraege113.unmittelbarNach120`). -/
theorem unmittelbar241_wie_120 (s : Zustaendigkeit5b.Sicht5b) (ein : Einleitung97) (ende : Option KalenderTag)
    (f : KalenderTag) (b : Nat) :
    unmittelbar241 ein ende f = unmittelbarNach120 s ein ende ⟨.lohn .grundstueckOderWohnhaus, f, b⟩ := by
  unfold unmittelbar241 unmittelbarNach120
  cases ende <;> rfl

/-- **§ 241 Z 2 ergänzt § 120 (Beispiele):** Bewilligung der Zwangsverwaltung am 1. 12. 2026. Lohn der Bergleute, fällig am 2. 12. 2025: unmittelbar zu berichtigen; nach § 120 allein (anderes Personal) sagt § 120 nichts. Fällig am 1. 12. 2025 (Jahrestag): `offen`; am 30. 11. 2025: nicht mehr erfasst. Fällig während der Verwaltung: erfasst. Ende vor der Bewilligung: unmöglich. -/
theorem unmittelbar241_beispiele :
    unmittelbar241 Zwangsverwaltung97.musterEinleitung97 none (kt 2025 12 2) = some .besteht ∧
    unmittelbarNach120 .wortlaut Zwangsverwaltung97.musterEinleitung97 none ⟨.lohn .anderes, kt 2025 12 2, 100⟩ =
      some .nichtGeregelt ∧
    unmittelbar241 Zwangsverwaltung97.musterEinleitung97 none (kt 2025 12 1) = some .offen ∧
    unmittelbar241 Zwangsverwaltung97.musterEinleitung97 none (kt 2025 11 30) = some .nichtGeregelt ∧
    unmittelbar241 Zwangsverwaltung97.musterEinleitung97 none (kt 2027 3 1) = some .besteht ∧
    unmittelbar241 Zwangsverwaltung97.musterEinleitung97 (some (kt 2026 11 30)) (kt 2026 11 1) = none := by
  decide +kernel

/-- **§ 242 (Beispiele):** Antrag nur mit Bergbuchsabschrift: es fehlen Verleihungsurkunde und die beiden Angaben; alles angeschlossen: nichts; alles außer der Bergbuchsabschrift: sie fehlt. Bekanntmachung ohne Station: sie fehlt. -/
theorem fehlend242_beispiele :
    fehlend242 [.bergbuch] = [.verleihungsurkunde, .hilfsbau, .revierstollen] ∧
    fehlend242 [.revierstollen, .hilfsbau, .verleihungsurkunde, .bergbuch] = [] ∧
    fehlend242 [.verleihungsurkunde, .hilfsbau, .revierstollen] = [.bergbuch] ∧
    fehlendeAngaben242 [.name, .grubenmasse, .groesse, .rohstoffe] = [.station] ∧
    fehlendeAngaben242 [] = [.name, .grubenmasse, .groesse, .rohstoffe, .station] := by decide

/-- **§ 243 (Beispiele je Frist):** Beim Bergwerk ist die Einhaltung der Sperre, der zwei Jahre, der Sollfrist und der drei Monate nicht erforderlich; beim Rahmen von ein bis zwei Monaten hängt es an der Lesart (`offen`). Bei anderen Gegenständen sagt § 243 nichts. -/
theorem erforderlich243_beispiele :
    erforderlich243 true .sperre148 = .ausgeschlossen ∧ erforderlich243 true .weitererTermin188 = .ausgeschlossen ∧
    erforderlich243 true .schaetzung140 = .ausgeschlossen ∧ erforderlich243 true .dreiMonate167 = .ausgeschlossen ∧
    erforderlichNach243 .beideSaetze true .rahmen167 = .ausgeschlossen ∧
    erforderlichNach243 .nurMindestzeitraum true .rahmen167 = .nichtGeregelt ∧
    erforderlich243 true .rahmen167 = .offen ∧
    erforderlich243 false .sperre148 = .nichtGeregelt ∧ erforderlich243 false .rahmen167 = .nichtGeregelt := by decide

/-- **§ 243 mit § 148 Z 2 (für alle Eingaben):** Die Sperre schließt eine neue Versteigerung nur dann aus, wenn kein Bergwerk betroffen ist und `Einstellung148.sperre148` sie ausschließt; beim Bergwerk ist sie nie offen. -/
theorem sperre243_nur_ohne_bergwerk (b : Bool) (k : Fristkalender) (e n s : KalenderTag) (df dl : Bool) :
    (sperre243 b k e n s df dl = some .ausgeschlossen →
      b = false ∧ Einstellung148.sperre148 k e n s df dl = some .ausgeschlossen) ∧
    sperre243 true k e n s df dl ≠ some .offen := by
  cases b <;> cases h : Einstellung148.sperre148 k e n s df dl <;>
    simp [sperre243, h, erforderlich243, erforderlichNach243, beide5b]

/-- **§ 243 mit § 148 Z 2, Fristende am Feiertag:** Antrag auf Einstellung am 8. 6. 2026; das halbe Jahr endet am Dienstag, 8. 12. 2026 (Feiertag), und rückt nicht (`Einstellung148.sperrEnde148`). Neuer Antrag wegen derselben Forderung am 8. 12.: bei einer Liegenschaft ausgeschlossen, beim Bergwerk nicht; am 9. 12. steht auch bei der Liegenschaft nichts entgegen. -/
theorem sperre243_feiertag :
    sperre243 false kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true true = some .ausgeschlossen ∧
    sperre243 true kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true true = some .nichtGeregelt ∧
    sperre243 false kalender2026 (kt 2026 6 8) (kt 2026 12 9) (kt 2026 12 9) true true = some .nichtGeregelt ∧
    sperre243 true kalender2026 (kt 2026 6 8) (kt 2026 12 9) (kt 2026 12 9) true true = some .nichtGeregelt := by
  decide +kernel

/-- **§ 243 mit § 188 Abs 4 (für alle Eingaben):** Ohne Bergwerk gilt `Verwaltung188.weitererTermin188` unverändert; beim Bergwerk zählt ein Antrag nach dem Termin wie ein Antrag am Tag des Termins. -/
theorem weitererTermin243_wie_188 (k : Fristkalender) (t : Termin177) (g : List Nat) (gg : Nat) (a : KalenderTag)
    (h : t.tag.val.toTag ≤ a.val.toTag) :
    weitererTermin243 false k t g gg a = Verwaltung188.weitererTermin188 k t g gg a ∧
    weitererTermin243 true k t g gg a = Verwaltung188.weitererTermin188 k t g gg t.tag := by
  have h' : ¬ a.val.toTag < t.tag.val.toTag := Nat.not_lt.mpr h
  simp [weitererTermin243, h', erforderlich243, erforderlichNach243, beide5b]

/-- **§ 243 mit § 188 Abs 4 und § 244 (Beispiel):** Termin am 6. 5. 2025, Wert 6 000 Euro, geringstes Gebot ein Drittel (2 000 Euro, `geringstes244`), einziges Gebot 1 500 Euro. Antrag am 6. 5. 2027: in beiden Fällen ein weiterer Termin; am 1. 6. 2028: bei der Liegenschaft sagt § 188 Abs 4 nichts mehr, beim Bergwerk ist er anzuberaumen. Antrag vor dem Termin: unmöglich. -/
theorem weitererTermin243_beispiel :
    geringstes244 .auf 600000 = 200000 ∧
    weitererTermin243 false kalender2026 Verwaltung188.termin188 [150000] (geringstes244 .auf 600000) (kt 2027 5 6) =
      some .besteht ∧
    weitererTermin243 false kalender2026 Verwaltung188.termin188 [150000] (geringstes244 .auf 600000) (kt 2028 6 1) =
      some .nichtGeregelt ∧
    weitererTermin243 true kalender2026 Verwaltung188.termin188 [150000] (geringstes244 .auf 600000) (kt 2028 6 1) =
      some .besteht ∧
    weitererTermin243 true kalender2026 Verwaltung188.termin188 [150000] (geringstes244 .auf 600000) (kt 2025 5 5) =
      none := by
  decide +kernel

/-- **§ 243 mit § 140 Abs 1 und § 167 Abs 2 Satz 2 (für alle Eingaben):** Sollfrist und Mindestzeitraum stehen nur ohne Bergwerk entgegen, und dann genau nach `Schaetzung140.vorAblauf140` und `Edikt167.dreiMonate167`. -/
theorem schaetzung243_und_dreiMonate243 (b : Bool) (e : Einleitung133) (tag : KalenderTag) (a : Art167) (t : Termin177) :
    (schaetzung243 b e tag ≠ .nein → b = false ∧ schaetzung243 b e tag = Schaetzung140.vorAblauf140 e tag) ∧
    (dreiMonate243 b a t ≠ .nichtGeregelt → b = false ∧ dreiMonate243 b a t = Edikt167.dreiMonate167 a t) := by
  cases b <;> simp [schaetzung243, dreiMonate243, erforderlich243, erforderlichNach243, beide5b]

/-- **§ 243 mit § 140 Abs 1 und § 167 Abs 2 (Grenzen):** Bewilligung am 1. 12. 2026: Schätzung am 22. 12. läge bei der Liegenschaft vor dem Ablauf der drei Wochen, am 23. 12. nicht; beim Bergwerk nie. Bewilligung am 8. 9. 2026, Termin am 7. 12.: bei der Liegenschaft fehlen die drei Monate (ausgeschlossen), beim Bergwerk nichts entgegen. Anberaumung am 1. 12. 2026, Termin am 15. 12.: außerhalb des Rahmens (Liegenschaft `nein`, Bergwerk `offen`); am 1. 1. 2027 innerhalb (`ja`); Termin vor der Anberaumung: unmöglich. -/
theorem fristen243_grenzen :
    schaetzung243 false Versteigerung133.musterEinleitung133 (kt 2026 12 22) = .ja ∧
    schaetzung243 false Versteigerung133.musterEinleitung133 (kt 2026 12 23) = .nein ∧
    schaetzung243 true Versteigerung133.musterEinleitung133 (kt 2026 12 22) = .nein ∧
    dreiMonate243 false .gewoehnlich (Edikt167.musterTermin167 (kt 2026 12 7)) = .ausgeschlossen ∧
    dreiMonate243 true .gewoehnlich (Edikt167.musterTermin167 (kt 2026 12 7)) = .nichtGeregelt ∧
    rahmen243 false (kt 2026 12 1) (kt 2026 12 15) = some .nein ∧
    rahmen243 true (kt 2026 12 1) (kt 2026 12 15) = some .offen ∧
    rahmen243 false (kt 2026 12 1) (kt 2027 1 1) = some .ja ∧
    rahmen243 true (kt 2026 12 1) (kt 2027 1 1) = some .ja ∧
    rahmen243 true (kt 2026 12 1) (kt 2026 11 30) = none := by
  decide +kernel

/-- **§ 244 Abs 1 mit § 85 Abs 2 (für alle Werte und Beträge):** Wer die Hälfte erreicht, erreicht das Drittel: Was nach § 85 Abs 2 (`Versteigerung84a.geringstesHoechstens85`) genügt, genügt nach § 244 Abs 1. -/
theorem geringstes244_unter_85 (w b : Nat) (h : Versteigerung84a.geringstesHoechstens85 .sonstige w b = true) :
    geringstesHoechstens244 w b = true := by
  unfold Versteigerung84a.geringstesHoechstens85 at h
  simp only [Bool.and_true, decide_eq_true_eq] at h
  simp only [geringstesHoechstens244, decide_eq_true_eq]
  omega

/-- **§ 244 Abs 1 (für alle Werte):** Das aufgerundete Drittel ist das kleinste Gebot, das das geringste Gebot erreicht; das abgerundete liegt höchstens einen Cent darunter. -/
theorem geringstes244_grenzen (w : Nat) :
    geringstesHoechstens244 w (geringstes244 .auf w) = true ∧
    (∀ b, b < geringstes244 .auf w → geringstesHoechstens244 w b = false) ∧
    geringstes244 .ab w ≤ geringstes244 .auf w ∧ geringstes244 .auf w ≤ geringstes244 .ab w + 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp only [geringstesHoechstens244, geringstes244]
    exact decide_eq_true (by omega)
  · intro b hb
    simp only [geringstesHoechstens244, geringstes244, decide_eq_false_iff_not] at hb ⊢
    omega
  · simp only [geringstes244]
    omega
  · simp only [geringstes244]
    omega

/-- **§ 244 (Beispiele):** Wert 3 000 Euro: 1 000 Euro genügen nach § 244, nach § 85 Abs 2 nicht; 999,99 Euro genügen nicht. Wert 10 Euro: aufgerundet 3,34 Euro, abgerundet 3,33 Euro. Zweifel über die Gegenstände: die Montanbehörde entscheidet; zum Gericht sagt Abs 2 nichts. -/
theorem geringstes244_beispiele :
    geringstesHoechstens244 300000 100000 = true ∧ Versteigerung84a.geringstesHoechstens85 .sonstige 300000 100000 = false ∧
    geringstesHoechstens244 300000 99999 = false ∧
    geringstes244 .auf 1000 = 334 ∧ geringstes244 .ab 1000 = 333 ∧
    zweifel244 true .montanbehoerde = .besteht ∧ zweifel244 false .montanbehoerde = .nichtGeregelt ∧
    zweifel244 true .exekutionsgericht = .nichtGeregelt := by decide

/-- **§ 245 (für alle Forderungen und Gebote):** Was den ganzen Ausrufspreis erreicht, erreicht auch das Drittel; die Lesart `Lesart245.ganz` ist enger. -/
theorem gebot245_lesarten (f g : Nat) (h : gebotNach245 .ganz f g = true) : gebotNach245 .drittel f g = true := by
  simp [gebotNach245, geringstesHoechstens244] at h ⊢
  omega

/-- **§ 245 (Beispiele):** Außer Betrieb und unfahrbar, Forderung 9 000 Euro: Ausrufspreis genau 9 000 Euro; 10 000 Euro nicht. Gebot 9 000 Euro: in beiden Lesarten genug; 3 000 Euro: nur nach dem Drittel (`offen`); 2 999,99 Euro: in keiner (ausgeschlossen). Bergbau in Betrieb: § 245 sagt nichts. -/
theorem ausrufspreis245_beispiele :
    ausrufspreis245 true true 900000 900000 = .besteht ∧ ausrufspreis245 true true 900000 1000000 = .ausgeschlossen ∧
    ausrufspreis245 false true 900000 900000 = .nichtGeregelt ∧ ausrufspreis245 true false 900000 900000 = .nichtGeregelt ∧
    gebot245 true true 900000 900000 = .nichtGeregelt ∧ gebot245 true true 900000 300000 = .offen ∧
    gebot245 true true 900000 299999 = .ausgeschlossen ∧ gebot245 false true 900000 0 = .nichtGeregelt := by decide

/-- **§ 246 Z 1 bis 3 (Grenze und Lesarten):** Zuschlag am 8. 12. 2026. Lohn fällig am 9. 12. 2025: Z 1; am 8. 12. 2025 (Jahrestag): `offen`; am 7. 12. 2025: nach § 246 Z 2 Satz 2 nur nach `Lesart246.auchZ1`. Revierstollengebühr fällig am 7. 12. 2025: nach § 217 Abs 1 Z 2, nicht mehr Z 2 Satz 1; fällig am 7. 1. 2026: umgekehrt. Lohn nie in Z 2 oder Z 3. Schätzungskosten: Z 3. Fällig am Tag des Zuschlags: kein Rückstand. -/
theorem stelle246_grenze :
    stelle246 .nurZ2 .lohn (kt 2025 12 9) (kt 2026 12 8) .z1 = .ja ∧
    stelle246 .nurZ2 .lohn (kt 2025 12 8) (kt 2026 12 8) .z1 = .offen ∧
    stelle246 .nurZ2 .lohn (kt 2025 12 7) (kt 2026 12 8) .z1 = .nein ∧
    stelle246 .nurZ2 .lohn (kt 2025 12 7) (kt 2026 12 8) .nachZinsen217 = .nein ∧
    stelle246 .auchZ1 .lohn (kt 2025 12 7) (kt 2026 12 8) .nachZinsen217 = .ja ∧
    stelle246 .nurZ2 .revierstollen (kt 2025 12 7) (kt 2026 12 8) .nachZinsen217 = .ja ∧
    stelle246 .nurZ2 .oberflaeche (kt 2026 1 7) (kt 2026 12 8) .z2 = .ja ∧
    stelle246 .nurZ2 .oberflaeche (kt 2026 1 7) (kt 2026 12 8) .z1 = .nein ∧
    stelle246 .nurZ2 .revierstollen (kt 2025 12 7) (kt 2026 12 8) .z2 = .nein ∧
    stelle246 .nurZ2 .revierstollen (kt 2026 1 7) (kt 2026 12 8) .nachZinsen217 = .nein ∧
    stelle246 .nurZ2 .lohn (kt 2026 1 7) (kt 2026 12 8) .z2 = .nein ∧
    stelle246 .nurZ2 .lohn (kt 2026 1 7) (kt 2026 12 8) .z3 = .nein ∧
    stelle246 .nurZ2 .schaetzung (kt 2020 1 1) (kt 2026 12 8) .z3 = .ja ∧
    stelle246 .nurZ2 .schaetzung (kt 2020 1 1) (kt 2026 12 8) .nachZinsen217 = .nein ∧
    stelle246 .nurZ2 .lohn (kt 2026 12 8) (kt 2026 12 8) .z1 = .nein ∧
    stelle246 .auchZ1 .lohn (kt 2026 12 8) (kt 2026 12 8) .nachZinsen217 = .nein := by
  decide +kernel

/-- **§ 246 mit § 218 (für alle Stellungen, Rundungen, Massen und Ordnungen):** Zuweisungen und Rest übersteigen nie den Erlös, und kein Anspruch erhält mehr als seinen Gesamtbetrag samt Nebengebühren. -/
theorem verteilung246_hoechstens (s : Stellung246) (r : Rundung125) (m : Nat) (o : Ordnung246) (x : List (List Nat) × Nat)
    (h : verteilung246 s r m o = some x) :
    (x.1.map List.sum).sum + x.2 ≤ m ∧
    ∃ st, stufen246 s o = some st ∧ ∀ p ∈ x.1.zip (st.map (·.map gesamt216)), ∀ q ∈ p.1.zip p.2, q.1 ≤ q.2 := by
  unfold verteilung246 at h
  cases hs : stufen246 s o with
  | none => simp [hs] at h
  | some st =>
    simp only [hs, Option.map_some, Option.some.injEq] at h
    subst h
    exact ⟨(Verteilung122.stufen124_erhaltung r m _).1, st, rfl, (Verteilung122.stufen124_je r m _).2⟩

/-- Leere Stufen ändern den Rest nicht. -/
theorem rest_ohne_leere246 : ∀ (u : Nat) (ls : List (List Nat)),
    rest126 u ls = rest126 u (ls.filter fun l => !l.isEmpty)
  | _, [] => rfl
  | u, [] :: ls => by
    simp only [rest126, List.sum_nil, Nat.zero_le, ↓reduceIte, Nat.sub_zero, List.filter_cons, List.isEmpty_nil,
      Bool.not_true, Bool.false_eq_true]
    exact rest_ohne_leere246 u ls
  | u, (a :: as) :: ls => by
    simp only [List.filter_cons, List.isEmpty_cons, Bool.not_false, ↓reduceIte, rest126]
    rw [rest_ohne_leere246 (u - (a :: as).sum) ls]

/-- Leere Stufen ändern nichts an den Nullen nach einer ungedeckten Stufe. -/
theorem nullen_ohne_leere246 : ∀ ls : List (List Nat),
    (ls.map fun m => m.map fun _ => (0 : Nat)).flatten =
      ((ls.filter fun l => !l.isEmpty).map fun m => m.map fun _ => (0 : Nat)).flatten
  | [] => rfl
  | [] :: ls => by simpa using nullen_ohne_leere246 ls
  | (a :: as) :: ls => by
    simp only [List.filter_cons, List.isEmpty_cons, Bool.not_false, ↓reduceIte, List.map_cons, List.flatten_cons]
    rw [nullen_ohne_leere246 ls]

/-- Leere Stufen ändern die Zuweisungen nicht (der Reihe nach gelesen). -/
theorem stufen_ohne_leere246 (r : Rundung125) : ∀ (u : Nat) (ls : List (List Nat)),
    (stufen124 r u ls).flatten = (stufen124 r u (ls.filter fun l => !l.isEmpty)).flatten
  | _, [] => rfl
  | u, [] :: ls => by
    simp only [stufen124, List.sum_nil, Nat.zero_le, ↓reduceIte, Nat.sub_zero, List.filter_cons, List.isEmpty_nil,
      Bool.not_true, Bool.false_eq_true, List.flatten_cons, List.nil_append]
    exact stufen_ohne_leere246 r u ls
  | u, (a :: as) :: ls => by
    simp only [List.filter_cons, List.isEmpty_cons, Bool.not_false, ↓reduceIte]
    by_cases h : (a :: as).sum ≤ u
    · simp only [stufen124, h, ↓reduceIte, List.flatten_cons]
      rw [stufen_ohne_leere246 r (u - (a :: as).sum) ls]
    · simp only [stufen124, h, ↓reduceIte, List.flatten_cons]
      rw [nullen_ohne_leere246 ls]

/-- **§ 246 mit §§ 216 bis 218 (für alle Stellungen, Rundungen, Massen und Ordnungen):** Ohne Forderungen des § 246 verteilt `verteilung246` wie `Rang215.verteilung216`: dieselben Zuweisungen der Reihe nach und derselbe Rest. -/
theorem verteilung246_ohne_bergwerk (s : Stellung246) (r : Rundung125) (m : Nat) (o : Ordnung216) :
    (verteilung246 s r m ⟨o, [], [], [], []⟩).map (fun x => (x.1.flatten, x.2)) =
      (verteilung216 r m o).map (fun x => (x.1.flatten, x.2)) := by
  unfold verteilung246 verteilung216 stufen246
  cases hs : stufen216 o with
  | none => simp
  | some st =>
    simp only [Option.map_some, Option.some.injEq, Prod.mk.injEq]
    constructor
    · rw [stufen_ohne_leere246 r m]
      conv => rhs; rw [stufen_ohne_leere246 r m]
      cases s
      · simp [List.filter_append]
      · simp [List.filter_append]
        rw [← List.filter_append, List.take_append_drop]
    · rw [rest_ohne_leere246 m]
      conv => rhs; rw [rest_ohne_leere246 m]
      cases s
      · simp [List.filter_append]
      · simp [List.filter_append]
        rw [← List.filter_append, List.take_append_drop]

/-- **§ 246 (Beispiel, beide Stellungen):** Erlös 100 000 Euro; § 216 Z 1 Verwaltungskosten 10 000 Euro, Z 4 eine Hypothek von 80 000 Euro (betreibend); § 246 Z 1 Löhne 15 000 Euro, Z 3 Schätzungskosten 5 000 Euro, ältere Revierstollengebühren 3 000 Euro. Vor § 216 Z 1 und nach § 216 Z 3 gleich: Löhne, Schätzung und Verwaltung voll, die Hypothek erhält 70 000 Euro, die älteren Gebühren nichts. Erlös 120 000 Euro: auch die Hypothek und die älteren Gebühren voll, Rest 7 000 Euro. -/
theorem verteilung246_beispiel :
    (let o : Ordnung246 := ⟨⟨[⟨0, 1000000⟩], [], [], [[⟨0, 8000000⟩]], 0, [], [], []⟩,
        [⟨0, 1500000⟩], [], [⟨0, 500000⟩], [⟨0, 300000⟩]⟩
     verteilung246 .vorZ1 .abwaerts 10000000 o =
       some ([[1500000], [], [500000], [1000000], [], [], [7000000], [], [], [0]], 0) ∧
     verteilung246 .nachZ3 .abwaerts 10000000 o =
       some ([[1000000], [], [], [1500000], [], [500000], [7000000], [], [], [0]], 0) ∧
     verteilung246 .nachZ3 .abwaerts 12000000 o =
       some ([[1000000], [], [], [1500000], [], [500000], [8000000], [], [], [300000]], 700000)) := by
  decide

/-- **§ 247 (Beispiele):** Bergwerk mit bestelltem Bevollmächtigten: andere Zustellungen an ihn möglich, der Bewilligungsbeschluss nicht nach § 247. Ohne Bevollmächtigten: nichts. -/
theorem bevollmaechtigter247_beispiele :
    bevollmaechtigter247 true true .anderes = .besteht ∧ bevollmaechtigter247 true true .bewilligung = .nichtGeregelt ∧
    bevollmaechtigter247 true false .anderes = .nichtGeregelt ∧
    bevollmaechtigter247 false true .anderes = .nichtGeregelt := by decide

/-- **§ 247 mit § 13 ZustG (für alle Lesarten, Tatsachen und Arten):** Der Bewilligungsbeschluss geht nie an den Bevollmächtigten oder dessen Vertreter, sondern an den Unternehmer selbst oder dessen Vertreter. -/
theorem zustellung247_bewilligung (l : ZustG.Empfaenger.Lesart) (b be an : Bool) (u v : ZustG.Empfaenger.Art) :
    zustellung247 l b be an .bewilligung u v = .empfaengerSelbst ∨
      zustellung247 l b be an .bewilligung u v = .vertreterDesEmpfaengers := by
  cases l <;> cases u <;> simp [zustellung247, bevollmaechtigter247, ZustG.Empfaenger.adressat]

/-- **§ 247 mit § 13 ZustG (Beispiele):** Natürlicher Unternehmer und natürlicher Bevollmächtigter: nach beiden Lesarten an den Bevollmächtigten selbst. Bergbau-GmbH: nach `ZustG.Empfaenger.Lesart.ersetzungZuerst` an den Bevollmächtigten, nach `ZustG.Empfaenger.Lesart.empfaengerZuerst` an den Vertreter der GmbH. Ohne Anordnung: an den Unternehmer. -/
theorem zustellung247_beispiele :
    zustellung247 .ersetzungZuerst true true true .anderes .natuerlich .natuerlich = .angeordneteSelbst ∧
    zustellung247 .empfaengerZuerst true true true .anderes .natuerlich .natuerlich = .angeordneteSelbst ∧
    zustellung247 .ersetzungZuerst true true true .anderes .nichtNatuerlich .natuerlich = .angeordneteSelbst ∧
    zustellung247 .empfaengerZuerst true true true .anderes .nichtNatuerlich .natuerlich = .vertreterDesEmpfaengers ∧
    zustellung247 .ersetzungZuerst true true true .anderes .natuerlich .nichtNatuerlich = .vertreterDerAngeordneten ∧
    zustellung247 .ersetzungZuerst true true false .anderes .natuerlich .natuerlich = .empfaengerSelbst := by decide

end AustrianLawLean.EO.Bergwerk241
