import AustrianLawLean.SbgLVBG.Teilzeit
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Salzburger L-VBG 2000: Karenzurlaub, Bildungskarenz, Frühkarenz, Anrechnung und Pflegekarenz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 35 (`LSB40027289`, ab
8. 7. 2023), § 35a (`LSB40027959`, Abs 1 nach LGBl. Nr. 15/2024), § 35b (`LSB40027290`, ab 8. 7. 2023), § 36 (`LSB40020904`, ab 2. 2. 2018),
§ 37 (`LSB40009414`, ab 1. 6. 2008), § 38 (`LSB40020227`, ab 1. 11. 2017), Abruf vom 24. Dezember 2026. Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 35 Abs 3**: „Ein Karenzurlaub endet spätestens mit Ablauf des Kalendermonats, in dem er gemeinsam mit früheren
  Karenzurlauben eine Gesamtdauer von zehn Jahren erreicht.“
* **§ 35 Abs 4 Z 1**: Betreuung eines Kindes „längstens bis zum achten Lebensjahr des betreffenden Kindes“.
* **§ 35a Abs 1**: „Die Dauer der Bildungskarenz muss mindestens zwei Monate und darf höchstens ein Jahr betragen. Eine
  neuerliche Bildungskarenz kann erst drei Jahre nach der Rückkehr aus einer Bildungskarenz vereinbart werden.“
* **§ 35b Abs 1**: Frühkarenzurlaub „im Ausmaß von 28 bis zu 31 Tagen“, wenn der Vertragsbedienstete „mit der Mutter und dem Kind
  im gemeinsamen Haushalt lebt“. **Abs 2**: Bekanntgabe „spätestens zwei Monate vor dem voraussichtlichen Geburtstermin“.
* **§ 36 Abs 1**: „Die Zeit eines Karenzurlaubes ist, soweit im Folgenden nicht anderes bestimmt ist, für Rechte, die von der
  Dauer des Dienstverhältnisses abhängen, nicht zu berücksichtigen.“ **Abs 4 Z 2**: „für alle von Z 2 erfassten Karenzurlaube
  insgesamt drei Jahre.“
* **§ 37 Abs 1**: „bewirkt der Antritt eines mehr als sechs Monate dauernden Karenzurlaubs oder einer mehr als sechs Monate
  dauernden Karenz die Abberufung“.
* **§ 38 Abs 2**: „Ein Karenzurlaub gemäß Abs 1 Z 3 hat mindestens einen Monat und höchstens drei Monate zu dauern“.
  **Abs 4**: Meldung des Wegfalls „innerhalb von zwei Wochen“.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben vor dem Inkrafttreten der gelesenen Fassung und nach dem 30. 6. 2027 (§ 87 L-VBG, Außerkrafttreten)
`none`. `angerechneteMonate` (§ 36) hat keinen Stichtag und rechnet nur nach der gelesenen Fassung.

§ 35a Abs 1 in der Fassung LGBl. Nr. 15/2024 gilt nach § 87 Abs 28 Z 1 ab dem Monatsersten nach der Kundmachung; die Metadaten
des RIS nennen für das Dokument den 1. 3. 2023. Das Modell antwortet erst ab dem 1. 3. 2024.

## Lesarten

* **‚Bis zum achten Lebensjahr‘** (§ 35 Abs 4 Z 1): Ob die Ausnahme von der Zehnjahresgrenze mit dem siebenten oder dem achten
  Geburtstag endet, bleibt für das Alter sieben offen.
* **Rückkehr aus der Bildungskarenz**: Am dritten Jahrestag der Rückkehr ist offen, ob eine neue vereinbart werden kann.
* **§ 36 Abs 3** rechnet die Karenzurlaube nach § 35 Abs 4 und § 38 für die Vorrückung voll; für andere Rechte, die von der Dauer
  abhängen, gilt die Grundregel des Abs 1. Ein kraft Gesetzes eintretender Karenzurlaub zählt nach Abs 4 Z 1 für alle Rechte.
* **§ 38 Abs 1 Z 3**: Ob ‚gemäß Z 2‘ auch die gänzliche Beanspruchung in häuslicher Umgebung verlangt, bleibt offen: Fehlt sie, ist die
  Antwort `offen`.
* **Zurückberechnete Fristen** (§ 35b Abs 2, § 38 Abs 2 letzter Satz): Fällt der letzte Tag auf einen Sonntag oder Feiertag, ist
  offen, ob schon der vorangehende Werktag der letzte ist.
  Eine Rechtsfolge des Versäumnisses nennt das Gesetz nicht; ob der Anspruch zum gewünschten Beginn bleibt, ist offen. Die
  Anspruchsfunktionen prüfen die Fristen nicht.

## Rechtsprechung

Gesucht am 28. Dezember 2026 im RIS (VwGH, VfGH, LVwG und OGH mit der Norm ‚L-VBG Slbg 2000‘ oder ‚LVBG Slbg 2000‘; VwGH
zusätzlich mit dem Gesetzestitel als Suchwort, allein und mit ‚Karenzurlaub‘ und ‚Vorrückung‘): keine Entscheidung zu den §§ 35 bis 38 gefunden. Die gefundenen
Entscheidungen zum Gesetz (VwGH Ra 2016/11/0017, Ra 2017/12/0106, Ra 2017/12/0131, 2019/12/0063, Ro 2014/11/0096; LVwG
Salzburg 30. 10. 2015, LVwG-4/2256/9-2015) betreffen nach Textsuche andere Bestimmungen (§§ 1, 4, 16, 54, 85). Nach den einzelnen
Paragraphen wurde nicht gesondert gesucht. Deshalb steht hier kein Rechtsprechungssatz.

## Befunde

* Die Zehnjahresgrenze des Karenzurlaubs endet mit dem Monatsletzten (`karenz_zehn_jahre`); die Zeiten nach § 36 Abs 4 Z 2 zählen
  zusammen höchstens drei Jahre (`anrechnung_hoechstens_drei_jahre`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 35 Abs 1 (Gewährungsermessen ‚kann‘): nicht modelliert (die Eingabe `zwingendeGruende` gehört zu § 35a), Abs 2 (Organ einer zwischenstaatlichen
  Einrichtung: als kraft Gesetzes eintretender Urlaub zu übergeben), § 36 Abs 5 nur als Eingabe `angesucht`.
* § 35b Abs 1 letzter Satz (vorzeitiges Ende bei Aufhebung des gemeinsamen Haushalts) und Abs 2 letzter Satz (unverzügliche
  Mitteilung).
* § 37 Abs 2 gilt nur für Karenz nach dem MSchG oder VKG; das MSchG und das VKG selbst (§ 72 L-VBG) sind nicht modelliert.
* § 38 Abs 1 Satz über den vorübergehenden Aufenthalt außerhalb des Haushalts (Teil der Eingabe `imHaushalt`), Abs 2 letzter Satz
  nur als `zweiMonateRechtzeitig`.
-/

-- Modultabelle: §§ 35, 35a, 35b, 36, 37, 38 L-VBG 2000 (Karenzurlaub und Anrechnung) | `karenz_zehn_jahre`, `anrechnung_hoechstens_drei_jahre`, `pflegekarenz_grenzen`, `sbglvbg_karenz_bis_juni_2027`

namespace AustrianLawLean.SbgLVBG.Karenz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgLVBG.Teilzeit (inFassung)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)

/-- Warum ein Karenzurlaub oder eine Karenz gewährt wurde. -/
inductive Art where
  /-- Karenz nach MSchG oder VKG, dazu der Frühkarenzurlaub (§ 35b Abs 3). -/
  | mschgVkg
  /-- Karenzurlaub nach § 35 Abs 4: Z 1 Kinderbetreuung bis längstens zum achten Lebensjahr, oder Z 2 Rechtsanspruch (zwei
  verschiedene Fälle; Z 1 gibt keinen Rechtsanspruch). -/
  | abs4
  /-- Pflegekarenzurlaub nach § 38. -/
  | pflege38
  /-- Gänzliche Dienstfreistellung zur Familienhospiz: § 41b Abs 2 Satz 3 ordnet § 36 Abs 2 und § 38 Abs 6 an. -/
  | hospizFrei
  /-- Kraft Gesetzes eintretender Karenzurlaub. -/
  | kraftGesetz
  /-- § 36 Abs 4 Z 2 lit a: Entwicklungshelfer. -/
  | entwicklungshilfe
  /-- § 36 Abs 4 Z 2 lit b: Einrichtung der Europäischen Union oder zwischenstaatliche Einrichtung. -/
  | zwischenstaatlich
  /-- § 36 Abs 4 Z 2 lit c: Ausbildung für die dienstliche Verwendung. -/
  | ausbildung
  | sonstig
  deriving DecidableEq

/-- § 35 Abs 4 Z 1 bis 3: Zählt der Urlaub nicht zur Zehnjahresgrenze? `kindAlter` in vollendeten Lebensjahren am Ende des
Urlaubs, nur für `abs4` als Kinderbetreuung; `rechtsanspruch` und `kraftGesetz` genügen allein. -/
def zehnJahreAusgenommen (rechtsanspruch kraftGesetz kindbetreuung : Bool) (kindAlter : Nat) : Wertung :=
  if rechtsanspruch || kraftGesetz then .ja
  else if !kindbetreuung || 8 ≤ kindAlter then .nein
  else if kindAlter ≤ 6 then .ja else .offen

/-- § 35 Abs 3: letzter Tag, bis zu dem ein am `beginn` angetretener Karenzurlaub höchstens dauert, wenn `fruehereMonate` schon
angerechnet sind: der letzte Tag des Kalendermonats, in dem zusammen zehn Jahre erreicht werden. `none`, wenn die Grenze schon
erreicht ist, ein angebrochener früherer Monat vorliegt (`fruehereResttage`) oder der `beginn` außerhalb der Fassung liegt. Ausgenommene Urlaube (Abs 4) sind nicht zu übergeben. -/
def spaetestesEnde (beginn : Datum) (fruehereMonate fruehereResttage : Nat) : Option Datum :=
  if !inFassung ⟨2023, 7, 8⟩ beginn then none
  else if 120 ≤ fruehereMonate || fruehereResttage ≠ 0 then none
  else
    let t := Datum.vortag (Datum.plusMonate beginn (120 - fruehereMonate))
    some ⟨t.jahr, t.monat, Datum.tageImMonat t.jahr t.monat⟩

/-- § 35a: Sachverhalt. -/
structure Bildungskarenz where
  dienstMonate : Nat
  /-- § 35a Abs 1: Stehen zwingende dienstliche Gründe entgegen? -/
  zwingendeGruende : Wertung
  dauerMonate : Nat
  letzteRueckkehr : Option Datum
  /-- Tag der Vereinbarung. -/
  vereinbartAm : Datum
  beginn : Datum

/-- § 35a Abs 1 Satz 3: Sind seit der letzten Rückkehr drei Jahre vergangen? Maßgebend ist der Tag der Vereinbarung. Am Jahrestag offen; `none` als letzte Rückkehr heißt,
dass es noch keine Bildungskarenz gab. Vereinbarungen nach dem 30. 6. 2027: `offen`. -/
def abstandEingehalten (rueckkehr : Option Datum) (vereinbarung : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ vereinbarung then .offen
  else match rueckkehr with
  | none => .ja
  | some r =>
    if Datum.lt vereinbarung (Datum.plusJahre r 3) then .nein
    else if vereinbarung = Datum.plusJahre r 3 then .offen else .ja

/-- § 35a Abs 1: Darf eine Bildungskarenz vereinbart werden? Ein Anspruch folgt nicht. `none` außerhalb der Fassung. -/
def bildungskarenzVereinbar (b : Bildungskarenz) : Option Wertung :=
  if !inFassung ⟨2024, 3, 1⟩ b.beginn then none
  else some <|
    if !(decide (36 ≤ b.dienstMonate) && decide (2 ≤ b.dauerMonate) && decide (b.dauerMonate ≤ 12)) || b.zwingendeGruende = .ja || abstandEingehalten b.letzteRueckkehr b.vereinbartAm = .nein then .nein
    else if b.zwingendeGruende = .offen || abstandEingehalten b.letzteRueckkehr b.vereinbartAm = .offen then .offen
    else .ja

/-- § 35a Abs 2: Die Vereinbarung ist nur für die Dauer eines in die Bildungskarenz fallenden Beschäftigungsverbots, einer Karenz
oder eines Präsenz-, Ausbildungs- oder Zivildienstes unwirksam. `inSolcherZeit`: liegt der betrachtete Tag darin? -/
def bildungskarenzWirksamAnDiesemTag (inSolcherZeit : Bool) : Bool := !inSolcherZeit

/-- § 35b Abs 1: Hat der Vater (oder die betreffende Person) Anspruch auf den Frühkarenzurlaub vom `beginn` bis zum
`letzterTag`? `endeVerbot`: letzter Tag des Beschäftigungsverbots der Mutter nach § 5 Abs 1 und 2 MSchG (oder der sinngemäß
gerechnete). `none` außerhalb der Fassung. -/
def fruehkarenzAnspruch (angesucht gemeinsamerHaushalt : Bool) (geburt endeVerbot beginn letzterTag : Datum) : Option Bool :=
  if !inFassung ⟨2023, 7, 8⟩ beginn then none
  else
    let tage := Datum.toTag letzterTag + 1 - Datum.toTag beginn
    some (angesucht && gemeinsamerHaushalt && Datum.le geburt beginn && Datum.le letzterTag endeVerbot &&
      decide (28 ≤ tage) && decide (tage ≤ 31))

/-- § 35b Abs 2 und § 38 Abs 2 letzter Satz: spätestens zwei Monate vor dem `termin` (zurückgerechnet, am Monatsende geklemmt).
Fällt dieser Tag auf einen Sonntag oder Feiertag, ist offen, ob schon der vorangehende Werktag der letzte ist
(`Fristfunktion.rueckwaerts`); der nächste Werktag genügt nie. Liegt der Eingang nach dem 30. 6. 2027, `offen`. -/
def zweiMonateRechtzeitig (termin eingang : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ eingang then .offen
  else (Fristfunktion.rueckwaerts.ende argKalender (monateZurueck termin 2).toTag).rechtzeitig eingang.toTag

/-- § 36: welche Monate eines Karenzurlaubs für ein zeitabhängiges Recht zählen. `vorrueckung`: die Vorrückung in höhere
Entlohnungsstufen (§ 53). `angesucht` nach Abs 5, `bisherAngerechnet` die nach Abs 6 auf die drei
Jahre anzurechnenden früheren Monate (alle berücksichtigten außer kraft Gesetzes eingetretenen und solchen mit Rechtsanspruch). -/
def angerechneteMonate (art : Art) (vorrueckung angesucht : Bool) (monate bisherAngerechnet : Nat) : Nat :=
  match art with
  | .mschgVkg | .kraftGesetz | .hospizFrei => monate
  | .abs4 | .pflege38 => if vorrueckung then monate else 0
  | .entwicklungshilfe | .zwischenstaatlich | .ausbildung =>
    if angesucht then min monate (36 - bisherAngerechnet) else 0
  | .sonstig => 0

/-- § 37 Abs 1: Wird die Bedienstete oder der Bedienstete vom Arbeitsplatz abberufen? `monate` und `resttage` sind die Summe des
anzutretenden Urlaubs und der Karenzzeiten der letzten zwölf Monate. `none`, wenn gesetzlich anderes bestimmt ist oder außerhalb
der Fassung. -/
def abberufung (stichtag : Datum) (andereRegelung : Bool) (monate resttage : Nat) : Option Bool :=
  if !inFassung ⟨2008, 6, 1⟩ stichtag || andereRegelung then none
  else some (decide (6 < monate) || (decide (monate = 6) && decide (0 < resttage)))

/-- Wohin nach einer Karenz (§ 37 Abs 2). -/
inductive Arbeitsplatz where
  | alter
  | gleichwertigInDerDienststelle
  | gleichwertigAndereDienststelle
  deriving DecidableEq

/-- § 37 Abs 2 Z 1 bis 3: nur für eine Karenz nach MSchG oder VKG (sonst `none`). -/
def rueckkehrArbeitsplatz (art : Art) (alterBesteht gleichwertigVorhanden : Bool) : Option Arbeitsplatz :=
  if art ≠ .mschgVkg then none
  else some (if alterBesteht then .alter
    else if gleichwertigVorhanden then .gleichwertigInDerDienststelle else .gleichwertigAndereDienststelle)

/-- § 38 Abs 3: in welchem Abschnitt sich das Kind befindet. -/
inductive Schulphase where
  | vorSchulpflicht
  | waehrendSchulpflicht
  | nachSchulpflicht
  deriving DecidableEq

/-- § 38 Abs 3 Z 1 bis 3: Ist die Arbeitskraft gänzlich beansprucht? -/
def ganzBeansprucht (p : Schulphase) (staendigePflege schulbefreit dauerndBettlaegerig : Bool) : Bool :=
  match p with
  | .vorSchulpflicht => staendigePflege
  | .waehrendSchulpflicht => schulbefreit || staendigePflege
  | .nachSchulpflicht => dauerndBettlaegerig || staendigePflege

/-- § 38 Abs 1 Z 1: Pflege eines Kindes mit Behinderung. `alter` in vollendeten Lebensjahren. `none` außerhalb der Fassung. -/
def anspruchKind (stichtag : Datum) (angesucht imHaushalt erhoehteFamilienbeihilfe : Bool) (alter : Nat) (p : Schulphase)
    (staendigePflege schulbefreit dauerndBettlaegerig : Bool) : Option Bool :=
  if !inFassung ⟨2017, 11, 1⟩ stichtag then none
  else some (angesucht && imHaushalt && erhoehteFamilienbeihilfe && decide (alter < 40) &&
    ganzBeansprucht p staendigePflege schulbefreit dauerndBettlaegerig)

/-- § 38 Abs 2 Sätze 1 und 2: Dauer und Häufigkeit des Karenzurlaubs nach Abs 1 Z 3. `bisherige` zählt die schon gewährten für
diese Person, `stufeGestiegen` ist eine Erhöhung des Pflegebedarfs um mindestens eine Stufe. -/
def pflegeDauerZulaessig (monate bisherige : Nat) (stufeGestiegen : Bool) : Bool :=
  decide (1 ≤ monate) && decide (monate ≤ 3) && (decide (bisherige = 0) || (decide (bisherige = 1) && stufeGestiegen))

/-- § 38 Abs 1 Z 2 und 3, Abs 2: Pflege einer nahen Person (§ 41b Abs 1) mit Pflegegeld. `ganzeArbeitskraft`: gänzliche
Beanspruchung in häuslicher Umgebung. Z 2 (Stufe 3 aufwärts) verlangt sie; Z 3 (Demenz oder Minderjährige ab Stufe 1) verweist auf
‚gemäß Z 2‘, ob auch sie nötig ist, bleibt ohne sie offen. Für Z 3 gelten Dauer und Häufigkeit des Abs 2 (`monate`, `bisherige`,
`stufeGestiegen`). `none` außerhalb der Fassung. -/
def anspruchAngehoerige (stichtag : Datum) (angesucht angehoeriger ganzeArbeitskraft demenzOderMinderjaehrig : Bool)
    (pflegegeldStufe monate bisherige : Nat) (stufeGestiegen : Bool) : Option Wertung :=
  if !inFassung ⟨2017, 11, 1⟩ stichtag then none
  else some <|
    if !(angesucht && angehoeriger) then .nein
    else if ganzeArbeitskraft && decide (3 ≤ pflegegeldStufe) then .ja
    else if demenzOderMinderjaehrig && decide (1 ≤ pflegegeldStufe) &&
        pflegeDauerZulaessig monate bisherige stufeGestiegen then
      (if ganzeArbeitskraft then .ja else .offen)
    else .nein

/-- § 38 Abs 4: Meldung des Wegfalls binnen zwei Wochen. Lesart: Endet die Frist an einem freien Tag, ist zwischen diesem und dem
nächsten Werktag offen. Liegt der Wegfall nach dem 30. 6. 2027, `offen`. -/
def meldungRechtzeitig (wegfall meldung : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ wegfall then .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage wegfall 14) meldung

/-- § 38 Abs 6: Kann der Karenzurlaub vorzeitig beendet werden? Alle drei Voraussetzungen; ein Anspruch folgt aus ‚kann‘ nicht. -/
def vorzeitigeBeendigungMoeglich (beantragt grundWeggefallen haerte : Bool) (dienstlicheInteressen : Wertung) : Wertung :=
  if !(beantragt && grundWeggefallen && haerte) then .nein
  else match dienstlicheInteressen with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- § 35 Abs 3 und 4: Ein am 15. 2. 2026 angetretener Urlaub mit 108 früheren Monaten endet spätestens am 28. 2. 2027; mit 119
Monaten am 31. 3. 2026; mit 120 gibt es keinen. Bis sechs Jahre ausgenommen, bei sieben offen, ab acht nicht. -/
theorem karenz_zehn_jahre :
    spaetestesEnde ⟨2026, 2, 15⟩ 108 0 = some ⟨2027, 2, 28⟩ ∧ spaetestesEnde ⟨2026, 2, 15⟩ 119 0 = some ⟨2026, 3, 31⟩ ∧
    spaetestesEnde ⟨2026, 3, 1⟩ 119 0 = some ⟨2026, 3, 31⟩ ∧ spaetestesEnde ⟨2026, 2, 15⟩ 120 0 = none ∧
    spaetestesEnde ⟨2023, 7, 7⟩ 0 0 = none ∧ spaetestesEnde ⟨2026, 2, 15⟩ 108 20 = none ∧
    zehnJahreAusgenommen false false true 6 = .ja ∧ zehnJahreAusgenommen false false true 7 = .offen ∧
    zehnJahreAusgenommen false false true 8 = .nein ∧ zehnJahreAusgenommen false false false 3 = .nein ∧
    zehnJahreAusgenommen true false false 12 = .ja ∧ zehnJahreAusgenommen false true false 12 = .ja := by
  decide +kernel

/-- § 35a: zwei Monate und ein Jahr sind die Grenzen; drei Jahre Dienst; am dritten Jahrestag der Rückkehr offen; ein fester
Mangel geht vor. -/
theorem bildungskarenz_grenzen :
    let b : Bildungskarenz := ⟨36, .nein, 2, none, ⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩⟩
    bildungskarenzVereinbar b = some .ja ∧ bildungskarenzVereinbar { b with dauerMonate := 12 } = some .ja ∧
    bildungskarenzVereinbar { b with dauerMonate := 13 } = some .nein ∧
    bildungskarenzVereinbar { b with dauerMonate := 1 } = some .nein ∧
    bildungskarenzVereinbar { b with dienstMonate := 35 } = some .nein ∧
    bildungskarenzVereinbar { b with letzteRueckkehr := some ⟨2023, 3, 1⟩ } = some .offen ∧
    bildungskarenzVereinbar { b with letzteRueckkehr := some ⟨2023, 3, 2⟩ } = some .nein ∧
    bildungskarenzVereinbar { b with letzteRueckkehr := some ⟨2023, 2, 28⟩ } = some .ja ∧
    bildungskarenzVereinbar { b with zwingendeGruende := .offen } = some .offen ∧
    bildungskarenzVereinbar { b with zwingendeGruende := .offen, dienstMonate := 1 } = some .nein ∧
    bildungskarenzWirksamAnDiesemTag true = false ∧ bildungskarenzWirksamAnDiesemTag false = true ∧
    bildungskarenzVereinbar { b with beginn := ⟨2024, 2, 29⟩ } = none ∧
    bildungskarenzVereinbar { b with beginn := ⟨2027, 7, 1⟩ } = none := by
  decide +kernel

/-- § 35b: 28 und 31 Tage, nur ab der Geburt, bis zum Ende des Verbots, mit gemeinsamem Haushalt. -/
theorem fruehkarenz_tage :
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ = some true ∧
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 27⟩ = some false ∧
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = some true ∧
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = some false ∧
    fruehkarenzAnspruch true true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 28⟩ = some false ∧
    fruehkarenzAnspruch true false ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ = some false ∧
    fruehkarenzAnspruch false true ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ = some false := by
  decide +kernel

/-- § 35b Abs 2: Geburtstermin 30. 4. 2026, zwei Monate davor ist der Samstag, 28. 2.: bis dahin gewahrt, am 1. 3. versäumt.
Geburtstermin 3. 5. 2026: der Dienstag, 3. 3., ist der letzte Tag. Geburtstermin 1. 5. 2026: zwei Monate davor ist der Sonntag,
1. 3., dort ist offen. -/
theorem bekanntgabe_zwei_monate :
    zweiMonateRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 2, 28⟩ = .ja ∧ zweiMonateRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 3, 1⟩ = .nein ∧
    zweiMonateRechtzeitig ⟨2026, 5, 3⟩ ⟨2026, 3, 3⟩ = .ja ∧ zweiMonateRechtzeitig ⟨2026, 5, 3⟩ ⟨2026, 3, 4⟩ = .nein ∧
    zweiMonateRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 2, 28⟩ = .ja ∧ zweiMonateRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 3, 1⟩ = .offen := by
  decide +kernel

/-- § 36 Abs 4 Z 2 und Abs 6: die erfassten Urlaube zählen zusammen höchstens drei Jahre. -/
theorem anrechnung_hoechstens_drei_jahre (vorrueckung angesucht : Bool) (monate bisher : Nat) (art : Art)
    (h : art = .entwicklungshilfe ∨ art = .zwischenstaatlich ∨ art = .ausbildung) (hb : bisher ≤ 36) :
    bisher + angerechneteMonate art vorrueckung angesucht monate bisher ≤ 36 := by
  rcases h with h | h | h <;> subst h <;> cases angesucht <;> simp [angerechneteMonate] <;> omega

/-- Beispiel zu `anrechnung_hoechstens_drei_jahre`. -/
example : 30 + angerechneteMonate .ausbildung true true 12 30 ≤ 36 :=
  anrechnung_hoechstens_drei_jahre true true 12 30 .ausbildung (Or.inr (Or.inr rfl)) (by decide)

/-- § 36: Ausbildung nach Ansuchen höchstens drei Jahre, ohne Ansuchen nichts; Pflege und § 35 Abs 4 voll für die Vorrückung,
nicht für andere Rechte; ein sonstiger Urlaub zählt nie. -/
theorem anrechnung_beispiele :
    angerechneteMonate .ausbildung true true 48 0 = 36 ∧ angerechneteMonate .ausbildung true true 12 30 = 6 ∧
    angerechneteMonate .ausbildung true false 12 0 = 0 ∧ angerechneteMonate .pflege38 true false 12 0 = 12 ∧
    angerechneteMonate .pflege38 false false 12 0 = 0 ∧ angerechneteMonate .abs4 true false 24 0 = 24 ∧
    angerechneteMonate .mschgVkg false false 24 0 = 24 ∧ angerechneteMonate .kraftGesetz false false 6 0 = 6 ∧
    angerechneteMonate .entwicklungshilfe false true 12 0 = 12 ∧ angerechneteMonate .zwischenstaatlich false true 40 0 = 36 ∧
    angerechneteMonate .sonstig true true 12 0 = 0 ∧
    angerechneteMonate .hospizFrei false false 6 0 = 6 := by
  decide

/-- § 37: erst mehr als sechs Monate führen zur Abberufung; nach einer Karenz führt der Weg zum alten Arbeitsplatz, sonst zum
gleichwertigen. -/
theorem abberufung_grenze :
    abberufung ⟨2026, 3, 1⟩ false 6 0 = some false ∧ abberufung ⟨2026, 3, 1⟩ false 6 1 = some true ∧
    abberufung ⟨2026, 3, 1⟩ false 7 0 = some true ∧ abberufung ⟨2026, 3, 1⟩ true 12 0 = none ∧
    rueckkehrArbeitsplatz .mschgVkg true false = some .alter ∧
    rueckkehrArbeitsplatz .mschgVkg false true = some .gleichwertigInDerDienststelle ∧
    rueckkehrArbeitsplatz .mschgVkg false false = some .gleichwertigAndereDienststelle ∧
    rueckkehrArbeitsplatz .abs4 true true = none := by
  decide +kernel

/-- § 38: unter 40 Jahren, je nach Schulphase; Angehörige ab Pflegegeldstufe 3, Demenz oder Minderjährige ab Stufe 1; die
Karenz nach Z 3 einen bis drei Monate, ein zweites Mal nur bei höherer Stufe. -/
theorem pflegekarenz_grenzen :
    anspruchKind ⟨2026, 3, 1⟩ true true true 39 .nachSchulpflicht true false false = some true ∧
    anspruchKind ⟨2026, 3, 1⟩ true true true 40 .nachSchulpflicht true false false = some false ∧
    anspruchKind ⟨2026, 3, 1⟩ true true true 12 .waehrendSchulpflicht false true false = some true ∧
    anspruchKind ⟨2026, 3, 1⟩ true true true 3 .vorSchulpflicht false true true = some false ∧
    anspruchKind ⟨2026, 3, 1⟩ true true false 3 .vorSchulpflicht true false false = some false ∧
    anspruchKind ⟨2026, 3, 1⟩ true true true 25 .nachSchulpflicht false false true = some true ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true true false 3 12 0 false = some .ja ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true true false 2 2 0 false = some .nein ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true true true 1 2 0 false = some .ja ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true false true 1 2 0 false = some .offen ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true true true 1 4 0 false = some .nein ∧
    anspruchAngehoerige ⟨2026, 3, 1⟩ true true true true 0 2 0 false = some .nein ∧
    pflegeDauerZulaessig 3 0 false = true ∧ pflegeDauerZulaessig 4 0 false = false ∧
    pflegeDauerZulaessig 1 1 false = false ∧ pflegeDauerZulaessig 1 1 true = true ∧
    pflegeDauerZulaessig 1 2 true = false ∧ pflegeDauerZulaessig 0 0 false = false := by
  decide +kernel

/-- § 38 Abs 4 und 6: zwei Wochen ab dem 2. 3. 2026 ist der 16. 3.; die vorzeitige Beendigung braucht alle drei Voraussetzungen. -/
theorem pflege_meldung_und_ende :
    meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    vorzeitigeBeendigungMoeglich true true true .nein = .ja ∧ vorzeitigeBeendigungMoeglich true true false .nein = .nein ∧
    vorzeitigeBeendigungMoeglich true true true .ja = .nein ∧ vorzeitigeBeendigungMoeglich true true true .offen = .offen := by
  decide +kernel

/-- Ab 1. Juli 2027 gibt keine dieser Fristfragen mehr eine Antwort aus dem alten Recht. -/
theorem sbglvbg_karenz_bis_juni_2027 :
    abstandEingehalten none ⟨2027, 6, 30⟩ = .ja ∧ abstandEingehalten none ⟨2027, 7, 1⟩ = .offen ∧
    zweiMonateRechtzeitig ⟨2027, 10, 1⟩ ⟨2027, 6, 30⟩ = .ja ∧ zweiMonateRechtzeitig ⟨2027, 10, 1⟩ ⟨2027, 7, 1⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 7, 2⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 2⟩ = .offen := by
  decide +kernel

end AustrianLawLean.SbgLVBG.Karenz
