import AustrianLawLean.SchUG.Widerspruch

/-!
# Wie lange Schule, Behörde und Gericht Zeit haben, und die Beschwerde (§ 70 Abs 3, § 73 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 70 (`NOR40264633`), § 73 (`NOR40273733`). Frühere Fassung des § 73 bis 20. April 2023 (`NOR40150927`), Inkrafttreten § 82 (`NOR40282004`). Die §§ 71 und 74 stehen in `SchUG.Widerspruch`.

Der erste Schritt ist der Widerspruch bei der Schule binnen fünf Tagen (`SchUG.Widerspruch`). Dieses Modul rechnet, was davor und danach kommt.

* **Beschwerde beim Verwaltungsgericht:** vier Wochen ab der Zustellung des Bescheides. Zwei Wochen sind es, wenn man nicht aufsteigen darf, die letzte Klasse der Schule nicht geschafft hat (das ist nicht die Matura) oder die Jahresprüfung nach häuslichem Unterricht nicht bestanden hat. **Nach einer Wiederholungsprüfung sind es nur fünf Tage.** Bei Postaufgabe zählt der Tag der Aufgabe (§ 74 Abs 5). Man bringt sie bei der Behörde ein, die den Bescheid erlassen hat, nicht beim Gericht. Gegen einen Mandatsbescheid, etwa bei einer Suspendierung, gibt es zuerst nur die Vorstellung binnen zwei Wochen (`SchUG.Suspendierung`).
* **Weiter in die nächste Klasse:** Geht es um das Aufsteigen oder den häuslichen Unterricht, darf der Schüler die nächste Schulstufe besuchen, solange ein Widerspruch oder eine Beschwerde läuft.
* **Schule:** vier Wochen für ein Ansuchen, zwei Wochen für die Aufnahme. In den Ferien steht die Frist still, in den Herbstferien nicht.
* **Schulbehörde:** zwei Tage für eine Suspendierung, zwei oder drei Wochen für einen Widerspruch gegen Noten und Prüfungen, sonst drei Monate.
* **Gericht:** drei Monate, beim Aufsteigen vier Wochen, nach einer Wiederholungsprüfung drei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §73` und `SchUG 1986 §73` beim VwGH, `SchulunterrichtsG §73` beim VfGH, `SchUG §73` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): beim VwGH 4 und 2 Treffer, beim VfGH 2, beim BVwG 26. Gelesen sind die hier genannten.

* **BVwG W203 2304098-1, 8. 1. 2025** (`ECLI:AT:BVWG:2025:W203.2304098.1.00`): Fünf Tage nach der Zustellung am Freitag, 11. Oktober 2024, war am Mittwoch, 16. Oktober, Schluss. Eine E-Mail um 18.46 Uhr war zu spät, weil die Behörde nur bis 15.30 Uhr Amtsstunden hatte und das kundgemacht war.
* **BVwG W203 2261471-1, 2. 2. 2023** (`ECLI:AT:BVWG:2023:W203.2261471.1.00`): Die Behörde kann die Frist nicht verlängern. Sie kann »auch nicht verändert – insbesondere nicht erstreckt – werden«.
* **BVwG W227 2260459-1, 19. 5. 2023** (`ECLI:AT:BVWG:2023:W227.2260459.1.00`): War der Widerspruch von vornherein unzulässig, etwa gegen eine Schulnachricht, gelten vier Wochen. Nennt der Bescheid eine kürzere Frist als das Gesetz, gilt die gesetzliche.
* **BVwG I421 2286374-1, 11. 3. 2024** (`ECLI:AT:BVWG:2024:I421.2286374.1.00`) und **W227 2318658-1, 11. 9. 2025** (`ECLI:AT:BVWG:2025:W227.2318658.1.00`): Zwei Wochen beim Nichtaufsteigen. Ein Tag zu spät ist zu spät, auch in den Sommerferien.
* **BVwG W227 2212574-2, 28. 2. 2019** (`ECLI:AT:BVWG:2019:W227.2212574.2.00`): Der Bescheid betraf das Nichtaufsteigen und die Verlängerung der Höchstdauer. Behörde und Gericht rechneten mit vier Wochen, nicht mit den zwei Wochen für das Nichtaufsteigen. Warum, sagt die Entscheidung nicht. Die Beschwerde war auch nach vier Wochen verspätet, daher kam es darauf nicht an. Dass sie zuerst irrtümlich an das Gericht ging, half nicht.
* **VwGH Ra 2023/10/0027, 6. 4. 2023** (`ECLI:AT:VWGH:2023:RA2023100027.L01`): Mit der Entscheidung des Gerichts endet das Recht, die nächste Schulstufe zu besuchen. Es lebt wieder auf, wenn der VwGH einer Revision aufschiebende Wirkung gibt.
* **VfGH G 224/2023, 21. 9. 2023** (`ECLI:AT:VFGH:2023:G224.2023`): Ein Antrag gegen Teile der §§ 42 und 73 hatte keine Aussicht auf Erfolg.

## Zweifel

* **Ältere Fälle:** Die Beschwerde beim Verwaltungsgericht gibt es seit 1. Jänner 2014, davor war es die Berufung. Für die Prüfung nach häuslichem Unterricht gelten die zwei Wochen und das Recht auf die nächste Schulstufe seit 21. April 2023. Für frühere Tage ist das Ergebnis `offen` oder `none`.
* **Ein Bescheid über mehrere Fragen,** etwa Nichtaufsteigen und Höchstdauer: Sicher ist nur die kürzere Frist (siehe BVwG W227 2212574-2).
* **Welche Regeln für das Fristende gelten:** Das BVwG rechnet teils nach § 74 SchUG, teils nach dem AVG. Unterschiede gibt es nur am 24. Dezember und am Karfreitag. Dort ist das Ende `offen`.
* **Schriftliche Ausfertigung (§ 70 Abs 3, § 71 Abs 3):** Man kann sie binnen einer Woche verlangen. Ob die fünf Tage für den Widerspruch dann mit ihrer Zustellung neu beginnen, sagt das Gesetz nicht klar. Sicher ist nur die Frist ab der mündlichen Verkündung.
* **Zwischen Bescheid und Beschwerde (Abs 4 und 5):** Das Gesetz erlaubt den Besuch der nächsten Schulstufe bis zum Bescheid und dann im Beschwerdeverfahren. Ob das auch in den Tagen dazwischen gilt, ist `offen`.
* **Letzter Tag an einem Wochenende:** Ob auch Schule und Behörde bis zum nächsten Werktag Zeit haben, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p70/abs1: Liste der Entscheidungen; das rechnet `SchUG.Widerspruch`.
* @nicht-modelliert 10009600/p70/abs2: Die Schule muss den Sachverhalt klären und den Schüler anhören.
* @nicht-modelliert 10009600/p70/abs2a: Erleichterungen bei einer Behinderung.
* @nicht-modelliert 10009600/p70/abs3/satz1: Entscheidungen sind mündlich oder schriftlich möglich.
* @nicht-modelliert 10009600/p70/abs4: Inhalt der schriftlichen Ausfertigung; sie muss auch über den Widerspruch belehren.
* @nicht-modelliert 10009600/p73/abs1/satz3: Wo das Verlangen einzubringen ist; es ist eine Eingabe in `behoerdeEntscheidet`.
* Die Säumnisbeschwerde, wenn die Behörde zu lange braucht (§ 8 VwGVG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 70 Abs 3, § 73 SchUG: Beschwerdefrist (fünf Tage, zwei, vier Wochen), Fristen der Schule, der Behörde und des Gerichts, Besuch der nächsten Schulstufe | `beschwerde_nach_wiederholungspruefung`, `beschwerde_der_gerichte`, `kurze_frist_und_naechste_stufe`, `herbstferien_hemmen_nicht`, `naechste_stufe_stand`

namespace AustrianLawLean.SchUG.Entscheidungsfristen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.Fristende (Ende Regel argKalender endeAvgOderArt5 fristendeAvg33 rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.SchUG.Widerspruch (Entscheidung)

/-- Eine Frist in Tagen, Wochen oder Monaten. -/
inductive Dauer where
  | tage (n : Nat)
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 74 Abs 1 und 2: Der letzte Tag der Frist ab dem Tag `d`, der selbst nicht mitzählt; ohne Rücksicht auf Wochenenden. -/
def Dauer.ab : Dauer → Datum → Datum
  | .tage n, d => d.plusTage n
  | .wochen n, d => d.plusTage (7 * n)
  | .monate n, d => d.plusMonate n

/-- Worüber gestritten wird. -/
inductive Sache where
  /-- Das Ergebnis der Prüfung nach häuslichem Unterricht (§ 11 Abs 4 SchPflG). -/
  | haeuslicherUnterricht
  /-- Eine andere Entscheidung der Schule. -/
  | schule (e : Entscheidung)
  deriving DecidableEq, Repr

/-- § 82 Abs 5w und 24: Seit wann § 73 für diese Sache so gilt. Der 21. April 2023 ist der Tag nach der Kundmachung von BGBl. I Nr. 37/2023. -/
def giltSeit : Sache → Datum
  | .haeuslicherUnterricht => ⟨2023, 4, 21⟩
  | .schule _ => ⟨2014, 1, 1⟩

/-- Gilt § 73 für diese Sache am Tag `tag` schon in dieser Form? -/
def gilt (s : Sache) (tag : Datum) : Bool := Datum.le (giltSeit s) tag

/-- § 71 Abs 2 lit c oder häuslicher Unterricht. Zu lit c gehört auch, wer die letzte Stufe der Schule nicht erfolgreich abgeschlossen hat, ohne dass es um die abschließende Prüfung geht. Für diese Fälle gelten die kurzen Fristen und das Recht auf die nächste Schulstufe. -/
def aufsteigenOderHaeuslich : Sache → Bool
  | .haeuslicherUnterricht => true
  | .schule e => [Entscheidung.nichtAufsteigenKonferenz, .nichtAufsteigenNachWH, .nichtAufsteigenNachSemesterpruefung, .nichtAufsteigenNachAusgleichspruefung].contains e

/-! ### Beschwerde beim Verwaltungsgericht (Abs 5) -/

/-- Abs 5 Satz 1 und 2: Die Frist für die Beschwerde ab der Zustellung des Bescheides. Voraussetzung ist ein Bescheid über einen zulässigen Widerspruch, zugestellt ab dem Tag `giltSeit`.
    * @key 10009600/p73/abs5/satz1
    * @key 10009600/p73/abs5/satz2 -/
def beschwerdefrist (s : Sache) : Dauer :=
  if s = .schule .nichtAufsteigenNachWH then .tage 5 else if aufsteigenOderHaeuslich s then .wochen 2 else .wochen 4

/-- Abs 5 mit § 74 SchUG oder § 33 AVG: Der letzte Tag für die Beschwerde. An einem Wochenende oder Feiertag ist es der nächste Werktag. `none`: Zustellung vor dem Tag `giltSeit`. -/
def beschwerdeBis (s : Sache) (zustellung : Datum) : Option Ende := if gilt s zustellung then some (endeAvgOderArt5 ((beschwerdefrist s).ab zustellung)) else none

/-- Ist die Beschwerde rechtzeitig? `tag`: der Tag, an dem sie bei der Behörde einlangt oder an diese zur Post gegeben wird; der Postlauf zählt nicht (§ 74 Abs 5). Wird sie an die falsche Stelle geschickt, zählt erst der Tag der Weiterleitung. -/
def beschwerdeRechtzeitig (s : Sache) (zustellung tag : Datum) : Wertung :=
  if gilt s zustellung then rechtzeitigAvgOderArt5 ((beschwerdefrist s).ab zustellung) tag else .offen

/-! ### Besuch der nächsten Schulstufe (Abs 4 und 5) -/

/-- Wie weit das Verfahren ist. -/
inductive Stand where
  | keinWiderspruch
  | widerspruchLaeuft
  /-- Der Bescheid ist zugestellt, die Beschwerde noch möglich, aber nicht erhoben. -/
  | beschwerdeNochMoeglich
  | beschwerdeLaeuft
  /-- Das Gericht hat gegen den Schüler entschieden. `aufschiebendeWirkung`: Der VwGH hat einer Revision aufschiebende Wirkung gegeben. -/
  | gerichtGegenSchueler (aufschiebendeWirkung : Bool)
  /-- Das Gericht hat entschieden, dass der Schüler aufsteigen darf. -/
  | gerichtFuerSchueler
  deriving DecidableEq, Repr

/-- Abs 4 Satz 3 und Abs 5 Satz 5: Darf der Schüler trotz der Entscheidung der Schule am Tag `heute` die nächste Schulstufe besuchen? Vor dem Tag `giltSeit` ist es `offen`.
    * @key 10009600/p73/abs4/satz3
    * @key 10009600/p73/abs5/satz5 -/
def naechsteStufeVorlaeufig (s : Sache) (heute : Datum) (st : Stand) : Wertung :=
  if !gilt s heute then .offen else if aufsteigenOderHaeuslich s then
    match st with
    | .keinWiderspruch => .nein
    | .widerspruchLaeuft | .beschwerdeLaeuft | .gerichtFuerSchueler => .ja
    | .beschwerdeNochMoeglich => .offen
    | .gerichtGegenSchueler a => ofBool a
  else .nein

/-! ### Fristen der Behörde und des Gerichts (Abs 3 bis 5) -/

/-- Worüber die Schulbehörde entscheiden muss. -/
inductive Antrag where
  /-- Antrag der Schulleitung, einen Schüler zu suspendieren. -/
  | suspendierung
  | widerspruch (s : Sache)
  /-- Ein Ansuchen des Schülers an die Behörde. -/
  | ansuchen
  deriving DecidableEq, Repr

/-- § 71 Abs 2: die Entscheidungen über Prüfungen, Aufsteigen und Schulstufe. Die übrigen anfechtbaren stehen in § 70 Abs 1. -/
def nachP71Abs2 (e : Entscheidung) : Bool :=
  [Entscheidung.nichtAufsteigenKonferenz, .nichtAufsteigenNachWH, .nichtAufsteigenNachSemesterpruefung, .nichtAufsteigenNachAusgleichspruefung, .aufnahmspruefungNichtBestanden,
    .stufenwechsel, .aufnahmspruefungLeistungsniveau, .anderesLeistungsniveau, .ueberspringen, .letzteAusgleichspruefung, .abschlusspruefungNichtBestanden].contains e

/-- Abs 3, 3a und 4 Satz 1 und 2: Wie lange die Schulbehörde Zeit hat, ab dem Einlangen. Gilt ab dem Tag in `giltSeit`; den Tag rechnet `behoerdeBis`.
    * @key 10009600/p73/abs3
    * @key 10009600/p73/abs3a
    * @key 10009600/p73/abs4/satz1
    * @key 10009600/p73/abs4/satz2 -/
def behoerdenfrist : Antrag → Dauer
  | .suspendierung => .tage 2
  | .ansuchen => .monate 3
  | .widerspruch .haeuslicherUnterricht => .wochen 2
  | .widerspruch (.schule e) => if aufsteigenOderHaeuslich (.schule e) then .wochen 2 else if nachP71Abs2 e then .wochen 3 else .monate 3

/-- Abs 5 Satz 3 und 4: Wie lange das Verwaltungsgericht Zeit hat, ab dem Tag, an dem es die Beschwerde von der Behörde bekommt. Den Tag rechnet `gerichtBis`.
    * @key 10009600/p73/abs5/satz3
    * @key 10009600/p73/abs5/satz4 -/
def gerichtsfrist (s : Sache) : Dauer :=
  if s = .schule .nichtAufsteigenNachWH then .wochen 3 else if aufsteigenOderHaeuslich s then .wochen 4 else .monate 3

/-- Seit wann die Frist für diesen Antrag gilt. -/
def antragGiltSeit : Antrag → Datum
  | .widerspruch s => giltSeit s
  | .suspendierung | .ansuchen => ⟨2014, 1, 1⟩

/-- Der letzte Tag der Schulbehörde, ohne Rücksicht auf freie Tage (siehe `ueberschritten`). `none`: vor dem Tag, ab dem die Frist gilt. -/
def behoerdeBis (a : Antrag) (einlangen : Datum) : Option Datum := if Datum.le (antragGiltSeit a) einlangen then some ((behoerdenfrist a).ab einlangen) else none

/-- Der letzte Tag des Gerichts, ohne Rücksicht auf freie Tage. `none`: vor dem Tag `giltSeit`. -/
def gerichtBis (s : Sache) (vorlage : Datum) : Option Datum := if gilt s vorlage then some ((gerichtsfrist s).ab vorlage) else none

/-- Ist die Frist, deren letzter Tag `letzter` ist, am Tag `heute` überschritten? An einem freien letzten Tag ist es bis zum nächsten Werktag `offen`. -/
def ueberschritten (letzter heute : Datum) : Wertung := nicht (rechtzeitigMitOderOhneVerschiebung letzter heute)

/-! ### Frist der Schule (Abs 1 und 2) -/

/-- Ferien im Schuljahr. -/
inductive Ferien where
  | hauptferien | weihnachten | semester | ostern | pfingsten | herbst
  deriving DecidableEq, Repr

/-- Abs 2: In diesen Ferien steht die Frist der Schule still. Die Herbstferien nennt das Gesetz nicht.
    * @key 10009600/p73/abs2 -/
def hemmt (f : Ferien) : Bool := f != .herbst

/-- Abs 1 Satz 1 mit Abs 2: Der letzte Tag der Schule für ihre Entscheidung. `aufnahme`: Es geht um Aufnahme oder Übertritt (§ 70 Abs 1 lit a); dann zählt `beginn` ab dem Tag, an dem alle Voraussetzungen erfüllt sind, sonst ab dem Einlangen des Ansuchens. Fällt er auf einen freien Tag, ist bis zum nächsten Werktag `offen`, ob die Schule noch Zeit hat. `none`: nicht innerhalb von 400 Tagen oder `beginn` vor 2014.
    * @key 10009600/p73/abs1/satz1 -/
def schuleBis (ferien : Datum → Option Ferien) (aufnahme : Bool) (beginn : Datum) : Option Ende :=
  if Datum.lt beginn ⟨2014, 1, 1⟩ then none else
  (((List.range 400).map fun i => beginn.plusTage (i + 1)).filter fun d => !(ferien d).any hemmt)[(if aufnahme then 14 else 28) - 1]?.map fun d => Ende.aus d.toTag (fristendeAvg33 d).toTag

/-- Abs 1 Satz 2 und 4: Entscheidet statt der Schule die Schulbehörde? Nur auf schriftliches Verlangen direkt bei ihr, und nur, wenn allein die Schule an der Verzögerung schuld ist.
    * @key 10009600/p73/abs1/satz2
    * @key 10009600/p73/abs1/satz4 -/
def behoerdeEntscheidet (fristDerSchuleVorbei : Wertung) (schriftlichBeiDerBehoerde : Bool) (alleinSchuldDerSchule : Wertung) : Wertung :=
  und fristDerSchuleVorbei (und (ofBool schriftlichBeiDerBehoerde) alleinSchuldDerSchule)

/-! ### Schriftliche Ausfertigung (§ 70 Abs 3) -/

/-- § 70 Abs 3 Satz 2 mit § 74: Bis wann man eine schriftliche Ausfertigung verlangen kann, wenn das Ansuchen nicht ganz bewilligt wurde.
    * @key 10009600/p70/abs3/satz2 -/
def ausfertigungBis (entscheidung : Datum) : Ende := Regel.art5.ende argKalender ((Dauer.wochen 1).ab entscheidung).toTag

/-- § 71 Abs 3: Ist der Widerspruch rechtzeitig, wenn mündlich verkündet und später schriftlich zugestellt wurde? Sicher nur binnen fünf Tagen ab der Verkündung. -/
def widerspruchNachAusfertigung (verkuendet zugestellt eingang : Datum) : Wertung :=
  oder ((Widerspruch.fristende verkuendet).rechtzeitig eingang.toTag) (und .offen ((Widerspruch.fristende zugestellt).rechtzeitig eingang.toTag))

/-! ### Sätze -/

/-- **Fünf Tage nach einer Wiederholungsprüfung:** Wird der Bescheid am Montag, 27. September 2027, zugestellt, ist Montag, 4. Oktober, der letzte Tag für die Beschwerde, weil der fünfte Tag ein Samstag ist. Ohne Wiederholungsprüfung hat man bis 11. Oktober Zeit, bei der Matura bis 25. Oktober. -/
theorem beschwerde_nach_wiederholungspruefung :
    beschwerdeBis (.schule .nichtAufsteigenNachWH) ⟨2027, 9, 27⟩ = some (.am (Datum.toTag ⟨2027, 10, 4⟩)) ∧
    beschwerdeBis (.schule .nichtAufsteigenKonferenz) ⟨2027, 9, 27⟩ = some (.am (Datum.toTag ⟨2027, 10, 11⟩)) ∧
    beschwerdeBis (.schule .abschlusspruefungNichtBestanden) ⟨2027, 9, 27⟩ = some (.am (Datum.toTag ⟨2027, 10, 25⟩)) := by decide +kernel

/-- **Welche Frist wann gilt:** nach der Klassenkonferenz, einer Semester- oder Ausgleichsprüfung und nach häuslichem Unterricht zwei Wochen, bei Matura, Aufnahme und allem anderen vier. -/
theorem beschwerdefrist_faelle :
    beschwerdefrist .haeuslicherUnterricht = .wochen 2 ∧ beschwerdefrist (.schule .nichtAufsteigenKonferenz) = .wochen 2 ∧
    beschwerdefrist (.schule .nichtAufsteigenNachSemesterpruefung) = .wochen 2 ∧ beschwerdefrist (.schule .nichtAufsteigenNachAusgleichspruefung) = .wochen 2 ∧
    beschwerdefrist (.schule .nichtAufsteigenNachWH) = .tage 5 ∧ beschwerdefrist (.schule .abschlusspruefungNichtBestanden) = .wochen 4 ∧
    beschwerdefrist (.schule .aufnahme) = .wochen 4 ∧ beschwerdefrist (.schule .sonstige) = .wochen 4 := by decide

/-- **So rechnen die Gerichte:** fünf Tage ab 11. Oktober 2024 bis 16. Oktober; zwei Wochen ab 22. Jänner 2024 bis 5. Februar und ab 7. August 2025 bis 21. August. -/
theorem beschwerde_der_gerichte :
    beschwerdeRechtzeitig (.schule .nichtAufsteigenNachWH) ⟨2024, 10, 11⟩ ⟨2024, 10, 16⟩ = .ja ∧ beschwerdeRechtzeitig (.schule .nichtAufsteigenNachWH) ⟨2024, 10, 11⟩ ⟨2024, 10, 17⟩ = .nein ∧
    beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2024, 1, 22⟩ ⟨2024, 2, 5⟩ = .ja ∧ beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2024, 1, 22⟩ ⟨2024, 2, 6⟩ = .nein ∧
    beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2025, 8, 7⟩ ⟨2025, 8, 21⟩ = .ja ∧ beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2025, 8, 7⟩ ⟨2025, 8, 22⟩ = .nein := by decide +kernel

/-- **Ältere Bescheide:** Für häuslichen Unterricht rechnet das Modell erst ab 21. April 2023, sonst ab 2014. Davor ist alles offen. -/
theorem beschwerde_stichtage :
    beschwerdeRechtzeitig .haeuslicherUnterricht ⟨2022, 7, 1⟩ ⟨2022, 7, 25⟩ = .offen ∧ beschwerdeBis .haeuslicherUnterricht ⟨2023, 4, 20⟩ = none ∧ beschwerdeRechtzeitig .haeuslicherUnterricht ⟨2023, 4, 21⟩ ⟨2023, 5, 5⟩ = .ja ∧
    beschwerdeRechtzeitig .haeuslicherUnterricht ⟨2023, 4, 21⟩ ⟨2023, 5, 8⟩ = .nein ∧ beschwerdeRechtzeitig (.schule .sonstige) ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧ beschwerdeRechtzeitig (.schule .sonstige) ⟨2014, 1, 1⟩ ⟨2014, 1, 29⟩ = .ja ∧
    naechsteStufeVorlaeufig .haeuslicherUnterricht ⟨2022, 9, 12⟩ .beschwerdeLaeuft = .offen ∧ naechsteStufeVorlaeufig (.schule .aufnahme) ⟨2013, 9, 9⟩ .beschwerdeLaeuft = .offen := by decide +kernel

/-- **24. Dezember:** Endet die Frist am Donnerstag, 24. Dezember 2026, ist offen, ob auch noch Montag, 28. Dezember, reicht. -/
theorem beschwerde_heiligabend :
    beschwerdeBis (.schule .nichtAufsteigenKonferenz) ⟨2026, 12, 10⟩ = some (.offen (Datum.toTag ⟨2026, 12, 24⟩) (Datum.toTag ⟨2026, 12, 28⟩)) := by decide +kernel

/-- **Kurze Frist, dafür weiter in der nächsten Klasse:** Genau dort, wo man nur zwei Wochen oder fünf Tage hat, darf der Schüler während der Beschwerde die nächste Schulstufe besuchen. -/
theorem kurze_frist_und_naechste_stufe (s : Sache) (heute : Datum) (hg : gilt s heute = true) : naechsteStufeVorlaeufig s heute .beschwerdeLaeuft = .ja ↔ beschwerdefrist s ≠ .wochen 4 := by
  simp only [naechsteStufeVorlaeufig, hg]
  cases s with
  | haeuslicherUnterricht => decide
  | schule e => cases e <;> decide

/-- **Nächste Schulstufe:** während Widerspruch und Beschwerde ja, ohne Widerspruch und nach einer Niederlage beim Gericht nein. Bei der Matura gibt es dieses Recht nicht. -/
theorem naechste_stufe_stand :
    naechsteStufeVorlaeufig (.schule .nichtAufsteigenNachWH) ⟨2026, 9, 14⟩ .widerspruchLaeuft = .ja ∧ naechsteStufeVorlaeufig (.schule .nichtAufsteigenNachWH) ⟨2026, 9, 14⟩ .beschwerdeNochMoeglich = .offen ∧
    naechsteStufeVorlaeufig .haeuslicherUnterricht ⟨2026, 9, 14⟩ .beschwerdeLaeuft = .ja ∧ naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 14⟩ .keinWiderspruch = .nein ∧
    naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 14⟩ (.gerichtGegenSchueler false) = .nein ∧
    naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 14⟩ (.gerichtGegenSchueler true) = .ja ∧
    naechsteStufeVorlaeufig (.schule .abschlusspruefungNichtBestanden) ⟨2026, 9, 14⟩ .widerspruchLaeuft = .nein ∧ naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 14⟩ .gerichtFuerSchueler = .ja := by decide

/-- **Schulbehörde:** zwei Tage bei der Suspendierung, zwei Wochen beim Aufsteigen und im häuslichen Unterricht, drei Wochen bei Matura, Aufnahmsprüfung und Wechsel der Schulstufe, drei Monate bei Aufnahme und Befreiung. -/
theorem behoerdenfrist_faelle :
    behoerdenfrist .suspendierung = .tage 2 ∧ behoerdenfrist .ansuchen = .monate 3 ∧ behoerdenfrist (.widerspruch .haeuslicherUnterricht) = .wochen 2 ∧
    behoerdenfrist (.widerspruch (.schule .nichtAufsteigenNachWH)) = .wochen 2 ∧ behoerdenfrist (.widerspruch (.schule .abschlusspruefungNichtBestanden)) = .wochen 3 ∧
    behoerdenfrist (.widerspruch (.schule .aufnahmspruefungNichtBestanden)) = .wochen 3 ∧ behoerdenfrist (.widerspruch (.schule .stufenwechsel)) = .wochen 3 ∧
    behoerdenfrist (.widerspruch (.schule .aufnahmspruefungLeistungsniveau)) = .wochen 3 ∧ behoerdenfrist (.widerspruch (.schule .anderesLeistungsniveau)) = .wochen 3 ∧
    behoerdenfrist (.widerspruch (.schule .ueberspringen)) = .wochen 3 ∧ behoerdenfrist (.widerspruch (.schule .letzteAusgleichspruefung)) = .wochen 3 ∧
    behoerdenfrist (.widerspruch (.schule .aufnahme)) = .monate 3 ∧ behoerdenfrist (.widerspruch (.schule .gegenstaende)) = .monate 3 := by decide

/-- **Gericht:** drei Wochen nach einer Wiederholungsprüfung, vier Wochen in den anderen Fällen des Aufsteigens, sonst drei Monate. -/
theorem gerichtsfrist_faelle :
    gerichtsfrist (.schule .nichtAufsteigenNachWH) = .wochen 3 ∧ gerichtsfrist (.schule .nichtAufsteigenKonferenz) = .wochen 4 ∧ gerichtsfrist .haeuslicherUnterricht = .wochen 4 ∧
    gerichtsfrist (.schule .abschlusspruefungNichtBestanden) = .monate 3 := by decide

/-- **Überschritten:** Ein Widerspruch vom 7. September 2026 gegen das Nichtaufsteigen ist bis Montag, 21. September, zu entscheiden. Endet die Frist an einem Samstag, ist der Montag offen. -/
theorem ueberschritten_beispiele :
    behoerdeBis (.widerspruch (.schule .nichtAufsteigenKonferenz)) ⟨2026, 9, 7⟩ = some ⟨2026, 9, 21⟩ ∧ (Dauer.monate 3).ab ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    ueberschritten ⟨2026, 9, 21⟩ ⟨2026, 9, 21⟩ = .nein ∧ ueberschritten ⟨2026, 9, 21⟩ ⟨2026, 9, 22⟩ = .ja ∧ ueberschritten ⟨2026, 9, 19⟩ ⟨2026, 9, 21⟩ = .offen := by decide +kernel

/-- **Letzter Tag der Behörde und des Gerichts,** und keine Antwort für Zeiten, in denen die Frist noch nicht galt. -/
theorem behoerde_und_gericht_bis :
    gerichtBis (.schule .nichtAufsteigenNachWH) ⟨2026, 10, 5⟩ = some ⟨2026, 10, 26⟩ ∧ gerichtBis .haeuslicherUnterricht ⟨2023, 4, 20⟩ = none ∧ gerichtBis .haeuslicherUnterricht ⟨2023, 4, 21⟩ = some ⟨2023, 5, 19⟩ ∧
    behoerdeBis (.widerspruch .haeuslicherUnterricht) ⟨2023, 4, 20⟩ = none ∧ behoerdeBis (.widerspruch .haeuslicherUnterricht) ⟨2023, 4, 21⟩ = some ⟨2023, 5, 5⟩ ∧
    behoerdeBis .suspendierung ⟨2013, 12, 31⟩ = none ∧ behoerdeBis .suspendierung ⟨2026, 9, 7⟩ = some ⟨2026, 9, 9⟩ ∧ behoerdeBis .ansuchen ⟨2014, 1, 1⟩ = some ⟨2014, 4, 1⟩ := by decide +kernel

/-- **Herbstferien hemmen nicht:** Ein Ansuchen vom 12. Oktober 2026 ist bis 9. November zu erledigen, auch wenn dazwischen Herbstferien sind (27. bis 31. Oktober). Wären es Semesterferien, kämen die fünf Tage dazu; das Ende fiele auf Samstag, 14. November, und der Montag wäre offen. Bei der Aufnahme sind es zwei Wochen. -/
theorem herbstferien_hemmen_nicht :
    let ferien (f : Ferien) (d : Datum) : Option Ferien := if Datum.le ⟨2026, 10, 27⟩ d && Datum.le d ⟨2026, 10, 31⟩ then some f else none
    schuleBis (ferien .herbst) false ⟨2026, 10, 12⟩ = some (.am (Datum.toTag ⟨2026, 11, 9⟩)) ∧ schuleBis (ferien .semester) false ⟨2026, 10, 12⟩ = some (.offen (Datum.toTag ⟨2026, 11, 14⟩) (Datum.toTag ⟨2026, 11, 16⟩)) ∧
    schuleBis (ferien .herbst) true ⟨2026, 10, 5⟩ = some (.am (Datum.toTag ⟨2026, 10, 19⟩)) ∧ schuleBis (fun _ => some .hauptferien) true ⟨2026, 10, 12⟩ = none ∧ schuleBis (ferien .herbst) false ⟨2013, 12, 31⟩ = none ∧
    schuleBis (fun _ => none) false ⟨2014, 1, 1⟩ = some (.am (Datum.toTag ⟨2014, 1, 29⟩)) := by decide +kernel

/-- In allen anderen Ferien steht die Frist still. -/
theorem ferien_hemmen : [Ferien.hauptferien, .weihnachten, .semester, .ostern, .pfingsten].all hemmt = true ∧ hemmt .herbst = false := by decide

/-- **Die Schule antwortet nicht:** Die Schulbehörde entscheidet, wenn man es bei ihr schriftlich verlangt und die Schule allein schuld ist. Fehlt eines davon, bleibt es bei der Schule. -/
theorem behoerde_statt_schule :
    behoerdeEntscheidet .ja true .ja = .ja ∧ behoerdeEntscheidet .ja true .nein = .nein ∧ behoerdeEntscheidet .ja false .ja = .nein ∧ behoerdeEntscheidet .nein true .ja = .nein ∧
    behoerdeEntscheidet .ja true .offen = .offen := by decide

/-- **Schriftliche Ausfertigung:** Nach einer Entscheidung am Montag, 7. September 2026, kann man sie bis 14. September verlangen. Kommt sie am 21. September, ist ein Widerspruch am 25. September nur vielleicht rechtzeitig, am 10. September sicher, am 29. September sicher nicht mehr. -/
theorem schriftliche_ausfertigung_woche :
    ausfertigungBis ⟨2026, 9, 7⟩ = .am (Datum.toTag ⟨2026, 9, 14⟩) ∧ widerspruchNachAusfertigung ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ ⟨2026, 9, 25⟩ = .offen ∧
    widerspruchNachAusfertigung ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ ⟨2026, 9, 10⟩ = .ja ∧ widerspruchNachAusfertigung ⟨2026, 9, 7⟩ ⟨2026, 9, 21⟩ ⟨2026, 9, 29⟩ = .nein := by decide +kernel

end AustrianLawLean.SchUG.Entscheidungsfristen
