import AustrianLawLean.ArbVG.Wahlverfahren51
import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Steiermärkische Gemeindeordnung 1967: Mandate, Vorstandssitze, Wahl des Bürgermeisters, Mandatsverlust und Karenz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, abgerufen am
27. Dezember 2026: § 15 (`LST40034818`, seit 1. September 2025), § 20 (`LST40003420`, seit 25. September 2010), § 22 (`LST40003422`, seit
1. Februar 1999), § 23 (`LST40003423`, seit 1. Mai 2010), § 24 (`LST40024924`, seit 3. Dezember 2019), § 29
(`LST40033285`), § 31 (`LST40033286`), § 32a (`LST40033289`), alle drei seit 15. November 2024. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 15 Abs 1:** „Der Gemeinderat besteht aus 9 Mitgliedern, in Gemeinden mit über 1000 Einwohnern aus 15, in Gemeinden mit
  über 3000 Einwohnern aus 21, in Gemeinden mit über 5000 Einwohnern aus 25 und in Gemeinden mit über 10 000 Einwohnern aus
  31 Mitgliedern.“
* **§ 20 Abs 1 und 3:** „Die neugewählten Mitglieder des Gemeinderates sind zur konstituierenden Sitzung durch den im Amt
  befindlichen Bürgermeister binnen einer Woche nach Rechtskraft der Wahl mit dem Hinweis darauf einzuberufen, daß das
  unentschuldigte Nichterscheinen oder das unentschuldigte Entfernen vor Beendigung der Gemeindevorstandswahl den
  Mandatsverlust zur Folge hat. Die konstituierende Sitzung hat innerhalb von 2 Wochen nach der Einberufung
  stattzufinden.“ „Sofern nicht mindestens drei Viertel der Mitglieder des Gemeinderates zur konstituierenden Sitzung
  erschienen sind (ein sich hiebei ergebender Bruchteil ist nach oben aufzurunden), ist binnen einer Woche neuerlich die
  konstituierende Sitzung einzuberufen“.
* **§ 22 Abs 2 und 3:** „Als Wahlzahl gilt bei drei zu vergebenden Gemeindevorstandssitzen die drittgrößte Zahl, bei fünf zu
  vergebenden Gemeindevorstandssitzen die fünftgrößte Zahl und bei sieben zu vergebenden Gemeindevorstandssitzen die
  siebentgrößte Zahl der so angeschriebenen Zahlen.“ „Jede im Gemeinderat vertretene Wahlpartei erhält so viele
  Gemeindevorstandssitze, als die Wahlzahl in ihrer Parteisumme enthalten ist.“
* **§ 22 Abs 6:** „Wenn alle Gemeinderatssitze einer Wahlpartei zugefallen sind, so fallen auch die zu vergebenden
  Gemeindevorstandssitze der betreffenden Wahlpartei zu.“
* **§ 23 Abs 1:** „Der Bürgermeister ist vom Gemeinderat auf Grund von schriftlichen Wahlvorschlägen mittels Stimmzettel mit
  absoluter Mehrheit zu wählen.“
* **§ 23 Abs 4:** „Bei der engeren Wahl ist jener der beiden Bewerber zum Bürgermeister gewählt, der mehr Stimmen erhält.
  Ergibt sich bei der engeren Wahl Stimmengleichheit, so entscheidet wieder das Los.“
* **§ 24 Abs 2:** „Jeder Wahlvorschlag muss von mehr als der Hälfte der Gemeinderatsmitglieder der betreffenden Wahlparteien
  unterschrieben sein.“
* **§ 29 Abs 1 lit g und Abs 2:** „Als Weigerung, das Mandat auszuüben, gilt ein dreimaliges, aufeinanderfolgendes,
  unentschuldigtes Fernbleiben (vorzeitiges Entfernen) von ordnungsgemäß einberufenen Sitzungen des Gemeinderates und des
  Gemeindevorstandes.“ „Der Mandatsverlust nach Abs. 1 lit. a wird mit dem Zeitpunkt des Einlangens der schriftlichen
  Verzichtserklärung beim Gemeindeamt wirksam, außer in der Erklärung wird ein späterer Zeitpunkt angegeben.“
* **§ 29 Abs 2a:** „Ein Mitglied des Gemeinderates kann zur Betreuung eines Kindes bis zum vollendeten dritten Lebensjahr sowie zur
  Pflege und Betreuung von Personen gemäß § 20 Abs. 7, auf die Ausübung seines Mandates für die Dauer von drei Monaten bis zu
  einem Jahr verzichten. Der befristete Mandatsverzicht ist gegenüber dem Bürgermeister schriftlich zu erklären; dies gilt
  sinngemäß für einen schriftlichen Widerruf der Erklärung.“
* **§ 31 Abs 1:** „Die Berufung ist wirksam, wenn sie nicht innerhalb von 3 Tagen nach der Kundmachung abgelehnt wird.“
* **§ 31 Abs 4:** „Ist der Bürgermeister vom Gemeinderat gemäß § 55 Abs. 3 länger als drei Monate freigestellt oder hat ein
  Bürgermeister gemäß § 32a auf sein Mandat länger als drei Monate verzichtet, so ist für die Zeit seiner Abwesenheit
  vorübergehend ein Bürgermeister nach den Bestimmungen des § 23 zu wählen.“
* **§ 32a Abs 1 und 2:** „für die Dauer von einem Monat bis zu einem Jahr verzichten“; „Die Erklärung wird mit Einlangen im
  Gemeindeamt rechtswirksam; dies gilt sinngemäß für einen schriftlichen Widerruf der Erklärung.“; „gilt die Erklärung gemäß Abs. 1
  gleichzeitig als Erklärung gemäß § 29 Abs. 2a.“

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag (Tag der Handlung oder der Beurteilung) und gibt vor dem Beginn der gelesenen Fassung
`none`. Frühere Fassungen sind nicht gelesen. § 15 Abs 2 und 2a gelten nach § 108 Abs 6 ab der Wahlausschreibung der nächsten
allgemeinen Gemeinderatswahl nach der Novelle 2013; die Einwohnerzahl ist eine Eingabe.

## Lesarten

* **Wahlzahl.** Das Verfahren des § 22 Abs 2 ist das d'Hondtsche; die Verteilung rechnet `ArbVG.Wahlverfahren51.arbvgVerteilung`
  mit unbegrenzter Wahlwerberzahl. Bei gleichem Anspruch entscheidet das Los (§ 22 Abs 4), dann gibt das Modell nur die sicheren
  Sitze und die Anwärter an.
* **Absolute Mehrheit (§ 23).** Der Text sagt nicht, ob der anwesenden Mitglieder oder der abgegebenen Stimmen. Mehr als die
  Hälfte der Anwesenden: gewählt; nicht mehr als die Hälfte der abgegebenen: nicht gewählt; dazwischen `offen`.
* **Alter des Kindes.** ‚Bis zum vollendeten dritten Lebensjahr‘: Endet der Verzicht vor dem dritten Geburtstag, ja; beginnt er
  am oder nach diesem Tag, nein; reicht er darüber hinaus, `offen` (der Text sagt nicht, ob das Alter beim Beginn oder während des
  ganzen Verzichts gilt).
* **Zeiträume.** Ob der letzte Tag eines Verzichts noch zählt, sagt der Text nicht. Ein Zeitraum, bei dem die beiden
  Lesarten verschieden ausgehen, ist `offen`.
* **Mandat und Funktion.** § 31 Abs 4 spricht vom Verzicht ‚auf sein Mandat‘ nach § 32a, der den Verzicht auf die
  Ausübung der Funktion regelt; `vertretungsbuergermeisterWaehlen` liest beides als denselben Verzicht.
* **Drei Fernbleiben.** § 29 Abs 1 lit g zählt Sitzungen des Gemeinderates und des Gemeindevorstandes; die Zahl ist eine Eingabe.
  Weniger als drei schließt eine Weigerung aus anderen Gründen nicht aus (`offen`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Stmk 1967‘ §§ 22, 23, 24, 29, 31):
* VfGH 27. 11. 1995, WII-1/94 (ECLI:AT:VFGH:1995:WII1.1994): zur früheren lit b (gesundheitliche Eignung), die entfallen ist.
* VfGH 23. 9. 2014, G41/2014 ua (ECLI:AT:VFGH:2014:G41.2014): Bürgermeister werden in der Steiermark ausschließlich vom
  Gemeinderat gewählt; nichts zur Mehrheit des § 23.
* VwGH 30. 5. 1988, 87/12/0046 (ECLI:AT:VWGH:1988:1987120046.X01): Für den Ruhebezug des
  Bürgermeisters ist gleich, ob er nach § 19 oder § 29 ausgeschieden ist; nichts zur Auslegung des § 29.

## Befunde

* **Die absolute Mehrheit hat zwei mögliche Bezugsgrößen.** § 23 Abs 1 sagt nicht, ob der Anwesenden oder der abgegebenen
  Stimmen. Das Modell antwortet nur dort, wo beide Lesarten gleich ausgehen.
* **Fünf Sitze nach d'Hondt** (`vorstandssitze_beispiel`): 600, 400 und 100 Stimmen ergeben 3, 2 und 0 Sitze.

## Nicht modelliert

* § 20 Abs 2, aus Abs 3 die neuerliche Einberufung binnen einer Woche, Abs 8 (Ausschluss der Öffentlichkeit macht die Wahlen
  ungültig); § 23 Abs 1 Satz 2 (Wahlvorschlag nur von Wahlparteien mit Anspruch auf einen Vorstandssitz).
* § 29 Abs 1 lit g, zweite Alternative: die Weigerung, das angenommene Amt fortzuführen.
* § 22 Abs 5 (Losziehung), § 23 Abs 1 Satz 3 und Abs 5, 6 (Zurückziehen, Losziehung, Anrechnung), § 24 Abs 1, 3 und 4
  (Zuteilung der Vizebürgermeister, Wahl ohne Vorschlag).
* § 29 Abs 1 lit c bis f und Abs 3 (Wählbarkeit, konstituierende Sitzung, Angelobung, nicht dem Gemeinderat angehörender
  Bürgermeister).
* Die Folgen eines Widerrufs nach § 29 Abs 2a und § 32a Abs 1 (etwa die Rückkehr ins Mandat): Der Text regelt sie nicht; gerechnet
  ist nur die Form bzw. das Wirksamwerden.
* § 20 Abs 7 (Verwandte, Verschwägerte und Partner sind in den Vorstand nicht wählbar).
* § 31 Abs 2, 3, 5 und 6, § 32 (Vertretung), Befristete Sonderregeln zu Fristen und Sitzungen während der COVID-19-Pandemie.
-/

-- Modultabelle: §§ 15, 20, 22, 23, 24, 29, 31, 32a StmkGO (Steiermark) | `vorstandssitze_beispiel`, `engere_wahl_gleichstand`, `verzicht_grenzen`

namespace AustrianLawLean.StmkGO.Mandate

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ArbVG.Wahlverfahren51
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der gelesenen Fassung des § 15. -/
def beginn15 : Datum := ⟨2025, 9, 1⟩

/-- Beginn der gelesenen Fassung des § 20. -/
def beginn20 : Datum := ⟨2010, 9, 25⟩

/-- Beginn der gelesenen Fassung des § 22. -/
def beginn22 : Datum := ⟨1999, 2, 1⟩

/-- Beginn der gelesenen Fassung des § 23. -/
def beginn23 : Datum := ⟨2010, 5, 1⟩

/-- Beginn der gelesenen Fassung des § 24. -/
def beginn24 : Datum := ⟨2019, 12, 3⟩

/-- Beginn der gelesenen Fassung der §§ 29, 31 und 32a. -/
def beginn29 : Datum := ⟨2024, 11, 15⟩

/-! ## § 15: Zahl der Gemeinderäte -/

/-- § 15 Abs 1: Zahl der Gemeinderatsmitglieder nach der Einwohnerzahl des § 15 Abs 2. -/
def gemeinderaete (stichtag : Datum) (einwohner : Nat) : Option Nat :=
  seit beginn15 stichtag
    (if 10000 < einwohner then 31 else if 5000 < einwohner then 25 else if 3000 < einwohner then 21
     else if 1000 < einwohner then 15 else 9)

/-! ## § 20: konstituierende Sitzung -/

/-- § 20 Abs 1: Einberufung binnen einer Woche nach Rechtskraft der Wahl. -/
def einberufungRechtzeitig (rechtskraft einberufung : Datum) : Option Wertung :=
  seit beginn20 rechtskraft (binnenTagen rechtskraft einberufung 7)

/-- § 20 Abs 1: Sitzung innerhalb von zwei Wochen nach der Einberufung. -/
def sitzungRechtzeitig (einberufung sitzung : Datum) : Option Wertung :=
  seit beginn20 einberufung (binnenTagen einberufung sitzung 14)

/-- § 20 Abs 3: mindestens drei Viertel der Mitglieder erschienen (Bruchteile aufgerundet); in der neuerlichen Sitzung
ohne Rücksicht auf die Zahl. -/
def konstituierendBeschlussfaehig (stichtag : Datum) (erschienen mitglieder : Nat) (neuerlich : Bool) : Option Wertung :=
  seit beginn20 stichtag (pruefeZahl erschienen mitglieder (neuerlich || decide (3 * mitglieder ≤ 4 * erschienen)))

/-! ## § 22: Verteilung der Vorstandssitze -/

/-- § 22 Abs 2, 3, 4 und 6: Verteilung der sitze Vorstandssitze auf die Parteisummen. Hat die Wahlpartei mit dem Index
alleSitze alle Gemeinderatssitze, erhält sie alle Vorstandssitze (Abs 6). Eine Wahlzahl kennt Abs 2 nur bei drei, fünf und
sieben Sitzen; andere Zahlen sind `ungueltigeEingabe`. -/
def vorstandssitze (stichtag : Datum) (parteisummen : List Nat) (sitze : Nat) (alleSitze : Option Nat) : Option Verteilung :=
  seit beginn22 stichtag
    (if sitze ≠ 3 ∧ sitze ≠ 5 ∧ sitze ≠ 7 then .ungueltigeEingabe else
     match alleSitze with
     | some i =>
       if i < parteisummen.length then .eindeutig ((List.range parteisummen.length).map (fun j => if j = i then sitze else 0))
       else .ungueltigeEingabe
     | none => arbvgVerteilung parteisummen (List.replicate parteisummen.length sitze) sitze)

/-! ## § 23: Wahl des Bürgermeisters -/

/-- § 23 Abs 1, 3: absolute Mehrheit für eine Person (*Lesart* zur Bezugsgröße, siehe Kopf). -/
def absoluteMehrheit (stichtag : Datum) (stimmen abgegeben anwesend : Nat) : Option Wertung :=
  seit beginn23 stichtag
    (if anwesend < abgegeben ∨ abgegeben < stimmen ∨ anwesend = 0 then .offen
     else if mehrAlsHaelfte stimmen anwesend then .ja
     else if mehrAlsHaelfte stimmen abgegeben then .offen else .nein)

/-- § 23 Abs 4: Ausgang der engeren Wahl zwischen zwei Bewerbern. -/
inductive EngereWahl where
  | ersterGewaehlt
  | zweiterGewaehlt
  | los
  deriving DecidableEq, Repr

/-- § 23 Abs 4: Wer mehr Stimmen erhält, ist gewählt; bei Gleichstand das Los. -/
def engereWahl (stichtag : Datum) (erster zweiter : Nat) : Option EngereWahl :=
  seit beginn23 stichtag (if zweiter < erster then .ersterGewaehlt else if erster < zweiter then .zweiterGewaehlt else .los)

/-- § 23 Abs 2: Muss die Wahlpartei mit absoluter Mehrheit in der konstituierenden Sitzung ihre Listenerste vorschlagen?
Nur, ‚sofern‘ diese die österreichische Staatsbürgerschaft besitzt. Für spätere Wahlen (§ 31 Abs 3 verweist auf § 23) ist
offen, ob der Satz gilt. -/
def pflichtvorschlag (stichtag : Datum) (konstituierendeSitzung : Bool) (parteiMandate mandate : Nat)
    (listenersteOesterreichisch : Bool) : Option Wertung :=
  seit beginn23 stichtag
    (if mandate = 0 ∨ mandate < parteiMandate then .offen
     else if !mehrAlsHaelfte parteiMandate mandate then .nein
     else if !listenersteOesterreichisch then .nein
     else if konstituierendeSitzung then .ja else .offen)

/-! ## § 24: Wahlvorschlag der übrigen Vorstandsmitglieder -/

/-- § 24 Abs 2: Unterschriften von mehr als der Hälfte der Gemeinderatsmitglieder der Wahlpartei. -/
def unterschriftenGenuegen (stichtag : Datum) (unterschriften parteiMandate : Nat) : Option Wertung :=
  seit beginn24 stichtag
    (pruefeZahl unterschriften parteiMandate (mehrAlsHaelfte unterschriften parteiMandate))

/-! ## § 29: Mandatsverlust und befristeter Verzicht -/

/-- § 29 Abs 1 lit g: `ja` heißt, der Verlustgrund ist über die Fiktion erfüllt: Aufforderung und mindestens drei
aufeinanderfolgende unentschuldigte Fernbleiben (Gemeinderat, Vorstand), die als Weigerung gelten.
Die Fiktion selbst setzt keine Aufforderung voraus, der Grund verlangt aber eine Weigerung ‚trotz Aufforderung‘: ohne
Aufforderung nein. Weniger als drei lässt eine Weigerung aus anderen Gründen offen. -/
def weigerungFingiert (stichtag : Datum) (aufgefordert : Bool) (fernbleiben : Nat) : Option Wertung :=
  seit beginn29 stichtag (if !aufgefordert then .nein else if 3 ≤ fernbleiben then .ja else .offen)

/-- § 29 Abs 2: Tag, an dem der Mandatsverlust durch Verzicht wirksam wird. -/
def verzichtWirksamAb (eingelangt : Datum) (angegeben : Option Datum) : Option Datum :=
  seit beginn29 eingelangt
    (match angegeben with
     | some d => if Datum.lt eingelangt d then d else eingelangt
     | none => eingelangt)

/-- Dauer mindestens monate Monate, von beginn bis ende: ja, wenn ende den Tag monate Monate nach beginn erreicht; offen
am Vortag (ob der letzte Tag zählt, ist nicht gesagt); sonst nein. -/
def dauerMindestens (beginn ende : Datum) (monate : Nat) : Wertung :=
  if beginn.jahr < 2000 ∨ ende.jahr < 2000 then .offen
  else
    let t := (beginn.plusMonate monate).toTag
    if t ≤ ende.toTag then .ja else if ende.toTag + 1 = t then .offen else .nein

/-- Dauer höchstens monate Monate: ja vor dem Tag monate Monate nach beginn, offen an ihm, danach nein. -/
def dauerHoechstens (beginn ende : Datum) (monate : Nat) : Wertung :=
  if beginn.jahr < 2000 ∨ ende.jahr < 2000 then .offen
  else
    let t := (beginn.plusMonate monate).toTag
    if ende.toTag < t then .ja else if ende.toTag = t then .offen else .nein

/-- § 29 Abs 2a und § 32a Abs 1: wozu verzichtet wird. -/
inductive Zweck where
  /-- Betreuung eines Kindes; Tag der Geburt. -/
  | kind (geburt : Datum)
  /-- Pflege und Betreuung einer Person des § 20 Abs 7. -/
  | pflege
  | sonstiger
  deriving DecidableEq, Repr

/-- Trägt der Zweck den Verzicht vom `beginn` bis zum `ende`? Beim Kind `ja`, wenn das Ende vor dem dritten Geburtstag liegt,
`nein`, wenn der Verzicht am oder nach diesem Tag beginnt, sonst `offen` (Lesart, siehe Kopf). -/
def zweckTraegt (beginn ende : Datum) : Zweck → Wertung
  | .kind geburt =>
    let dritter := Datum.plusJahre geburt 3
    if Datum.lt ende dritter then .ja else if Datum.le dritter beginn then .nein else .offen
  | .pflege => .ja
  | .sonstiger => .nein

/-- § 29 Abs 2a: befristeter Mandatsverzicht von drei Monaten bis zu einem Jahr zu einem der genannten Zwecke. -/
def verzichtZulaessig (stichtag beginn ende : Datum) (zweck : Zweck) : Option Wertung :=
  seit beginn29 stichtag
    (Wertung.und (zweckTraegt beginn ende zweck) (Wertung.und (dauerMindestens beginn ende 3) (dauerHoechstens beginn ende 12)))

/-- § 29 Abs 2a Satz 2: Der Widerruf ist wie der Verzicht schriftlich gegenüber dem Bürgermeister zu erklären. -/
def verzichtWiderrufFormgerecht (stichtag : Datum) (schriftlich gegenueberBuergermeister : Bool) : Option Bool :=
  seit beginn29 stichtag (schriftlich && gegenueberBuergermeister)

/-! ## §§ 31 und 32a: Ersatzmitglieder und Karenz -/

/-- § 31 Abs 1: Die Berufung eines Ersatzmannes wird wirksam, wenn sie nicht binnen drei Tagen nach der Kundmachung
abgelehnt wird; `ja` heißt: diese Ablehnung ist rechtzeitig. -/
def ablehnungRechtzeitig (kundmachung ablehnung : Datum) : Option Wertung :=
  seit beginn29 kundmachung (binnenTagen kundmachung ablehnung 3)

/-- § 32a Abs 1: Funktionsverzicht des Bürgermeisters von einem Monat bis zu einem Jahr zu einem der genannten Zwecke. -/
def karenzZulaessig (stichtag beginn ende : Datum) (zweck : Zweck) : Option Wertung :=
  seit beginn29 stichtag
    (Wertung.und (zweckTraegt beginn ende zweck) (Wertung.und (dauerMindestens beginn ende 1) (dauerHoechstens beginn ende 12)))

/-- § 32a Abs 1 Satz 4: Ist ein Widerruf der Karenz am `stichtag` wirksam? Er muss schriftlich sein und wird mit dem Einlangen
im Gemeindeamt wirksam. -/
def karenzWiderrufWirksam (schriftlich : Bool) (eingelangt stichtag : Datum) : Option Bool :=
  seit beginn29 eingelangt (schriftlich && Datum.le eingelangt stichtag)

/-- Länger als monate Monate: nein vor dem Tag monate Monate nach beginn, offen an ihm, ja danach. -/
def laengerAls (beginn ende : Datum) (monate : Nat) : Wertung :=
  if beginn.jahr < 2000 ∨ ende.jahr < 2000 then .offen
  else
    let t := (beginn.plusMonate monate).toTag
    if t < ende.toTag then .ja else if ende.toTag = t then .offen else .nein

/-- § 32a Abs 2: Gilt die Karenzerklärung zugleich als befristeter Mandatsverzicht nach § 29 Abs 2a? Nur für einen
Bürgermeister, der auch Mitglied des Gemeinderates ist und länger als drei Monate verzichtet. -/
def karenzAlsMandatsverzicht (stichtag : Datum) (mitgliedDesGemeinderates : Bool) (beginn ende : Datum) : Option Wertung :=
  seit beginn29 stichtag (Wertung.und (Wertung.ofBool mitgliedDesGemeinderates) (laengerAls beginn ende 3))

/-- § 31 Abs 4: Wird vorübergehend ein Bürgermeister gewählt? Bei einer Karenz länger als drei Monate (§ 32a) ja; die
Freistellung nach § 55 Abs 3 ist derselbe Satz mit derselben Grenze. -/
def vertretungsbuergermeisterWaehlen (stichtag beginn ende : Datum) : Option Wertung :=
  seit beginn29 stichtag (laengerAls beginn ende 3)

/-! ## Sätze -/

/-- § 15 Abs 1: die Grenzen 1000, 3000, 5000 und 10000 Einwohner, je beide Seiten. -/
theorem gemeinderaete_grenzen :
    gemeinderaete ⟨2026, 3, 1⟩ 1000 = some 9 ∧ gemeinderaete ⟨2026, 3, 1⟩ 1001 = some 15 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 3000 = some 15 ∧ gemeinderaete ⟨2026, 3, 1⟩ 3001 = some 21 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 5000 = some 21 ∧ gemeinderaete ⟨2026, 3, 1⟩ 5001 = some 25 ∧
    gemeinderaete ⟨2026, 3, 1⟩ 10000 = some 25 ∧ gemeinderaete ⟨2026, 3, 1⟩ 10001 = some 31 := by decide +kernel

/-- § 22: 600, 400 und 100 Stimmen bei fünf Sitzen: Wahlzahl 200, also 3, 2 und 0 Sitze. -/
theorem vorstandssitze_beispiel :
    vorstandssitze ⟨2026, 3, 1⟩ [600, 400, 100] 5 none = some (.eindeutig [3, 2, 0]) := by decide +kernel

/-- § 22 Abs 4: Bei gleichen Parteisummen und drei Sitzen entscheidet über den dritten das Los. -/
theorem vorstandssitze_los :
    vorstandssitze ⟨2026, 3, 1⟩ [500, 500] 3 none = some (.los [1, 1] [0, 1] 1) := by decide +kernel

/-- § 22 Abs 2: vier Vorstandssitze kennt das Gesetz nicht. -/
example : vorstandssitze ⟨2026, 3, 1⟩ [600, 400] 4 none = some .ungueltigeEingabe := by decide +kernel

/-- § 22 Abs 6: Alle Gemeinderatssitze bei einer Partei heißt alle Vorstandssitze, auch wenn die Stimmen es anders ergäben. -/
example : vorstandssitze ⟨2026, 3, 1⟩ [600, 400] 5 (some 0) = some (.eindeutig [5, 0]) ∧
    vorstandssitze ⟨2026, 3, 1⟩ [600, 400] 5 none = some (.eindeutig [3, 2]) := by decide +kernel

/-- § 23: 8 von 15 Anwesenden sind absolute Mehrheit, 7 bei 13 abgegebenen Stimmen offen, 7 von 14 nicht. -/
example : absoluteMehrheit ⟨2026, 3, 1⟩ 8 15 15 = some .ja ∧ absoluteMehrheit ⟨2026, 3, 1⟩ 7 13 15 = some .offen ∧
    absoluteMehrheit ⟨2026, 3, 1⟩ 7 14 15 = some .nein := by decide +kernel

/-- § 23 Abs 4: bei Gleichstand in der engeren Wahl entscheidet das Los. -/
theorem engere_wahl_gleichstand :
    engereWahl ⟨2026, 3, 1⟩ 7 7 = some .los ∧ engereWahl ⟨2026, 3, 1⟩ 8 7 = some .ersterGewaehlt ∧
    engereWahl ⟨2026, 3, 1⟩ 7 8 = some .zweiterGewaehlt := by decide +kernel

/-- § 23 Abs 2: 8 von 15 Mandaten verpflichten zum Vorschlag, 7 nicht. -/
example : pflichtvorschlag ⟨2026, 3, 1⟩ true 8 15 true = some .ja ∧ pflichtvorschlag ⟨2026, 3, 1⟩ true 7 15 true = some .nein ∧
    pflichtvorschlag ⟨2026, 3, 1⟩ true 8 15 false = some .nein ∧
    pflichtvorschlag ⟨2026, 3, 1⟩ false 8 15 true = some .offen := by decide +kernel

/-- § 24 Abs 2: bei 6 Mandaten reichen 4 Unterschriften, 3 nicht. -/
example : unterschriftenGenuegen ⟨2026, 3, 1⟩ 4 6 = some .ja ∧ unterschriftenGenuegen ⟨2026, 3, 1⟩ 3 6 = some .nein := by
  decide +kernel

/-- § 20 Abs 3: bei 15 Mitgliedern sind 12 Erschienene nötig (11,25 aufgerundet). -/
example : konstituierendBeschlussfaehig ⟨2026, 4, 1⟩ 12 15 false = some .ja ∧
    konstituierendBeschlussfaehig ⟨2026, 4, 1⟩ 11 15 false = some .nein ∧
    konstituierendBeschlussfaehig ⟨2026, 4, 1⟩ 11 15 true = some .ja := by decide +kernel

/-- § 20 Abs 1: eine Woche nach Rechtskraft am Montag, dem 4. Jänner 2027, und zwei Wochen nach der Einberufung. -/
example : einberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = some .nein := by decide +kernel

/-- § 29: drei Fernbleiben gelten als Weigerung, zwei lassen die Frage offen. -/
example : weigerungFingiert ⟨2026, 3, 1⟩ true 3 = some .ja ∧ weigerungFingiert ⟨2026, 3, 1⟩ true 2 = some .offen ∧
    weigerungFingiert ⟨2026, 3, 1⟩ false 3 = some .nein := by decide +kernel

/-- § 29 Abs 2: Ein späterer Zeitpunkt in der Erklärung gilt, ein früherer nicht. -/
example : verzichtWirksamAb ⟨2026, 3, 10⟩ (some ⟨2026, 4, 1⟩) = some ⟨2026, 4, 1⟩ ∧
    verzichtWirksamAb ⟨2026, 3, 10⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 3, 10⟩ ∧
    verzichtWirksamAb ⟨2026, 3, 10⟩ none = some ⟨2026, 3, 10⟩ := by decide +kernel

/-- § 29 Abs 2a: ab 1. März 2026 sind 3 Monate mindestens und 12 Monate höchstens; die Tage am Rand sind offen. -/
theorem verzicht_grenzen :
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 30⟩ .pflege = some .nein ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ .pflege = some .offen ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .pflege = some .ja ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ .pflege = some .ja ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .pflege = some .offen ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ .pflege = some .nein := by decide +kernel

/-- § 29 Abs 2a: Das Kind muss unter drei sein; reicht der Verzicht über den dritten Geburtstag hinaus, ist es offen. -/
example : verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2024, 1, 15⟩) = some .ja ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2022, 1, 15⟩) = some .nein ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2023, 3, 1⟩) = some .nein ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2023, 6, 2⟩) = some .ja ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (.kind ⟨2023, 6, 1⟩) = some .offen ∧
    verzichtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ .sonstiger = some .nein := by decide +kernel

/-- § 32a: Die Karenz darf schon ab einem Monat, und erst über drei Monate gilt sie auch als Mandatsverzicht. -/
example : karenzZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ .pflege = some .ja ∧
    karenzZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (.kind ⟨2022, 1, 1⟩) = some .nein ∧
    karenzAlsMandatsverzicht ⟨2026, 3, 1⟩ true ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    karenzAlsMandatsverzicht ⟨2026, 3, 1⟩ true ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = some .nein ∧
    karenzAlsMandatsverzicht ⟨2026, 3, 1⟩ false ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some .nein ∧
    vertretungsbuergermeisterWaehlen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some .offen := by decide +kernel

/-- § 29 Abs 2a und § 32a: Widerruf nur schriftlich; der Karenzwiderruf wirkt ab dem Einlangen. -/
example : verzichtWiderrufFormgerecht ⟨2026, 3, 1⟩ true true = some true ∧
    verzichtWiderrufFormgerecht ⟨2026, 3, 1⟩ false true = some false ∧
    verzichtWiderrufFormgerecht ⟨2026, 3, 1⟩ true false = some false ∧
    karenzWiderrufWirksam true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    karenzWiderrufWirksam true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = some false ∧
    karenzWiderrufWirksam false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some false ∧
    karenzWiderrufWirksam true ⟨2024, 11, 14⟩ ⟨2025, 1, 1⟩ = none := by decide +kernel

/-- § 31 Abs 1: Ablehnung binnen drei Tagen nach der Kundmachung am Montag, dem 4. Jänner 2027. -/
example : ablehnungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 7⟩ = some .ja ∧
    ablehnungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 8⟩ = some .nein := by decide +kernel

/-- Zeiträume vor 2000 rechnet das Modell nicht. -/
example : dauerMindestens ⟨1999, 1, 1⟩ ⟨1999, 12, 1⟩ 3 = .offen ∧ dauerHoechstens ⟨1999, 1, 1⟩ ⟨1999, 2, 1⟩ 3 = .offen ∧
    laengerAls ⟨1999, 1, 1⟩ ⟨1999, 12, 1⟩ 3 = .offen := by decide +kernel

/-- §§ 29 Abs 2a und 32a Abs 1: Die gelesene Fassung gilt ab 15. November 2024; die Karenz dauert einen Monat bis ein Jahr, der
befristete Verzicht mindestens drei Monate. -/
theorem karenz_verzicht_grenzen :
    verzichtZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ .pflege = some .nein ∧
    karenzZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ .pflege = some .ja ∧
    karenzZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ .pflege = some .nein ∧
    karenzZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ .pflege = some .ja ∧
    karenzZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ .pflege = some .offen ∧
    karenzZulaessig beginn29 ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ .pflege = some .nein ∧
    verzichtWiderrufFormgerecht beginn29 true true = some true ∧
    karenzWiderrufWirksam true beginn29 beginn29 = some true := by decide +kernel

/-- Vor dem Beginn der gelesenen Fassung sagt das Modell nichts. -/
example : gemeinderaete ⟨2025, 8, 31⟩ 500 = none ∧ verzichtZulaessig ⟨2024, 11, 14⟩ ⟨2024, 11, 14⟩ ⟨2025, 3, 1⟩ .pflege = none := by
  decide +kernel

end AustrianLawLean.StmkGO.Mandate
