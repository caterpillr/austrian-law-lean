import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Steiermark: Prüfintervalle, Sicherheitsprüfung, Nachrüstung und Genehmigungsfiktion (Steiermärkisches Hebeanlagengesetz 2015 – StHebAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Landesrecht, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Steiermärkisches
Hebeanlagengesetz 2015 (Gesetzesnummer 20001290): § 2 Abs 2 (`LST40019635`, seit 1. Mai 2016), § 8 Abs 2 (`LST40019641`, seit 1. Mai 2016),
§ 9 (`LST40019642`, seit 1. Mai 2016, unverändert), § 18 (`LST40019651`), § 20 (`LST40019653`), § 21 (`LST40019654`), § 26 Abs 1 (`LST40019659`, Inkrafttreten: 1. Mai 2016).

Zitate:
* **§ 9 Abs 1:** „Bei Aufzügen, Hebeeinrichtungen für Personen und Hubtischen für die Beförderung von Personen, betretbaren
  Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich durchzuführen.“
* **§ 9 Abs 2:** „Bei überwachungsbedürftigen Hebeanlagen gemäß § 2 Abs. 2 Z. 1 und Z. 2, deren Lastträger nur an einem Tragmittel
  hängt, ist die regelmäßige Überprüfung zumindest alle 6 Monate durchzuführen.“
* **§ 9 Abs 3:** „Bei nicht betretbaren Güteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich
  jedoch um einen Kleingüteraufzug handelt, zumindest einmal alle drei Jahre durchzuführen.“
* **§ 9 Abs 4:** „Die festgelegten Fristen in Abs. 1 und 2 dürfen um höchstens drei Monate überschritten werden, wobei jedoch der
  Stichtag für die regelmäßige Überprüfung, der sich nach der mängelfreien Abnahmeprüfung (§ 6) richtet, unberührt bleibt.“
* **§ 8 Abs 2 Satz 3:** „Wird binnen sechs Monaten nach der ersten positiven Abnahmeprüfung keine Inspektionsstelle angezeigt, hat
  die Behörde auf Kosten der Betreiberin/des Betreibers eine Inspektionsstelle mit der regelmäßigen Überprüfung zu betrauen.“
* **§ 18 Abs 1:** „In Verfahren nach § 17 Abs. 2 gilt die Genehmigung eines Antrages von Gesetzes wegen als erteilt, wenn die Behörde
  nicht innerhalb der Entscheidungsfrist von drei Monaten entschieden hat.“
* **§ 18 Abs 4 Satz 2:** „Die in Abs. 1 geregelte Frist beginnt erst mit Einlangen eines mängelfreien Antrages.“
* **§ 18 Abs 5 Satz 3:** „Sie hat das Recht, binnen vier Wochen nach Zustellung dieser Mitteilung einen Bescheid über den Eintritt der
  Genehmigung gemäß Abs. 1 zu begehren.“
* **§ 20 Abs 2 (Tabelle):** „bis 1966“: „innerhalb eines Jahres ab Inkrafttreten dieses Gesetzes“; „1967 bis 1976“: „innerhalb von zwei
  Jahren ab Inkrafttreten dieses Gesetzes“; „1977 bis 1999 und Aufzüge“ (umgebaut nach ÖNORM B 2454): „innerhalb von drei Jahren ab
  Inkrafttreten dieses Gesetzes“.
* **§ 20 Abs 5 (Auszug):** Risikostufe „hoch": „spätestens 5 Jahre nach durchgeführter Sicherheitsprüfung“; Risikostufe „mittel":
  „spätestens 7 Jahre nach durchgeführter Sicherheitsprüfung“; Risikostufe „niedrig": „im Zuge der nächsten Modernisierung“.
* **§ 20 Abs 7 Satz 2:** „Bei Nichteinhaltung der Fristen bzw. bei unzureichend durchgeführten Nachrüstungsmaßnahmen hat die
  Inspektionsstelle, nach Setzung einer Nachfrist von zwei Monaten, die Behörde schriftlich zu verständigen.“
* **§ 23 Abs 1 Z 6** (`LST40019656`, Strafbestimmung): „als Betreiberin/Betreiber einer überwachungsbedürftigen Hebeanlage nicht die in § 9 festgelegten Prüfintervalle einhält“.
* **§ 26 Abs 1** (`LST40019659`): „Dieses Gesetz tritt mit dem dritten der Kundmachung folgenden Monatsersten, das ist der 1. Mai
  2016, in Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Mai 2016 (§ 26 Abs 1). Vor diesem Tag ist jedes Ergebnis `offen`. Ob es schon vor seiner Kundmachung
gilt, ist nicht geprüft (das Kundmachungsdatum wurde nicht gelesen). Übergangsbestimmungen: § 25 Abs 1 lässt am 1. Mai 2016
anhängige Verfahren nach dem alten Recht zu Ende führen (nicht modelliert), Abs 2 und 3 betreffen die Aufzugsprüfer; die Fristen in
§§ 8 und 9 nennt § 25 nicht.
Frühjahr 2020: Die Überprüfungsfristen sind Pflichten des Betreibers, keine Verfahrens- oder Gerichtsfristen. Ob die COVID-19-Hemmungen
auf Stichtage im März und April 2020 wirken, ist nicht geprüft; das Modell rechnet ohne Hemmung, und das ist eine Lesart, die im
Paket offen benannt ist.
Anwendungsbereich: § 1 Abs 2 nimmt Anlagen aus, die dem Bundesrecht unterliegen. Das Modell nimmt an, dass die geprüfte Anlage
keine solche ist (Annahme, keine Eingabe).

## Lesarten

* **Stichtag (Lesart).** Der Stichtag ist der Tag, an dem die regelmäßige Überprüfung fällig wird; der Text sagt nur, dass er sich
  nach der mängelfreien Abnahmeprüfung richtet. Das Modell nimmt ihn als Eingabe und rechnet die Folgestichtage vom ersten an.
* **Zwei Sätze mit „zumindest“ (§ 9 Abs 1 und Abs 2).** Ein Aufzug mit dem Lastträger an nur einem Tragmittel muss nach beiden
  Sätzen überprüft werden. Sechs Monate erfüllen beide; das Modell gibt deshalb den kürzeren Abstand. Das folgt aus dem Wortlaut
  und ist keine Auslegung.
* **Dreimonatsfrist (§ 9 Abs 4).** Sie gilt nur für die Fristen in Abs 1 und 2. Für nichtbetretbare Güteraufzüge (Abs 3) gibt es keine
  Verlängerung; nach dem Stichtag (und dem verschobenen Ende, siehe unten) ist die Überprüfung verspätet (`nein`). Das folgt aus
  § 9 Abs 4 und der Strafnorm § 23 Abs 1 Z 6.
* **Verschiebung des rechnerischen Endes.** Die gemeinsame Regel der Aufzugsmodule (`Grundlagen/Pruefabstand`, `Grundlagen/Fristende`)
  verschiebt ein Ende, das auf einen Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag, mit § 33 Abs 2 AVG als
  Maßstab. Der Text dieses Gesetzes sagt dazu nichts; zwischen rechnerischem und verschobenem Ende ist das Ergebnis `offen`.
* **Kleingüteraufzug (§ 9 Abs 3, Eingabe `kleingueter`).** § 2 Abs 2 Z 4 knüpft den Begriff an Maße und Ausführung des Lastträgers.
  Das Modell kennt diese nicht und übernimmt die Einstufung als Eingabe.
* **Güteraufzüge (§ 2 Abs 2 Z 3 und 4).** Ein Güteraufzug nach Z 3 hat seine Steuereinrichtungen nicht im Lastträger; über die
  Betretbarkeit sagt Z 3 nichts. Ist der Lastträger betretbar, gilt § 9 Abs 1 (jährlich, `betretbarerGueteraufzug`); die
  Halbjahresfrist des Abs 2 erfasst nur Z 1 und Z 2. Nicht betretbare fallen unter Abs 3, die Kleingüteraufzüge (Z 4) mit drei
  Jahren. Betretbarkeit und Einstufung sind Eingaben.
* **Genehmigungsfiktion (§ 18).** Die Behörde kann die Frist einmal angemessen verlängern (Abs 3); das verlängerte Ende ist Eingabe
  und verkürzt die drei Monate nie. Ein freies Fristende verschiebt sich nach § 33 Abs 2 AVG (Lesart; der Text schweigt), dazwischen
  `offen`. Berührt die Frist die COVID-Fristenregeln (22. März bis 30. April 2020), ist nach dem Ende `offen`. Ohne inländische
  Abgabestelle gilt die Fiktion nur mit einer der vier Alternativen des Abs 2.
* **Erstprüfung und Nachrüstung (§ 20).** `erfasst` ist wahr, wenn die Anlage ein bestehender, in Betrieb befindlicher Aufzug oder
  eine Hebeeinrichtung für Personen ist und nicht nach den in Abs 1 genannten Verordnungen in Verkehr gebracht wurde; sonst `offen`.
  Der Umbau wird wie in der Salzburger Verordnung in zwei Lesarten gerechnet. Die Jahre der Zeilen sind anders als dort (1967 bis 1976,
  1977 bis 1999).
* **Anzeige (§ 8 Abs 2 Satz 3).** Der Satz verpflichtet den Betreiber zu keiner Frist. Er löst nur aus, dass die Behörde eine
  Inspektionsstelle betrauen muss, wenn bis zum Ende der sechs Monate nichts angezeigt ist (`behoerdeMussBetrauen`).

## Rechtsprechung

Abfrage am 29. 12. 2026 (`ris.py judikatur`, ‚StHebAG § 9‘, je Gericht Justiz, VwGH, LVwG, VfGH): je 0 Treffer; die Titelsuche im
Zwischenspeicher ergab ebenfalls nichts. Keine Rechtssätze zitiert. Für § 8 Abs 2 nicht eigens abgefragt (offen im Paketbericht).

## Befunde

* **Für nichtbetretbare Güteraufzüge gibt es keine Verlängerung:** Die Dreimonatsfrist des § 9 Abs 4 erfasst Abs 3
  nicht. Ihr Ende ist der Stichtag, nur ein freier Tag verschiebt es (Lesart); danach ist die Antwort „nein“.
* **Hubtisch nur für Güter ohne Frist:** § 9 nennt Hubtische nur für die Beförderung von Personen. Für Güter-Hubtische gibt es in diesem
  Gesetz keine regelmäßige Frist (`offen`).
* **Die kürzere Frist bei einem Tragmittel:** Ein Aufzug mit einem Tragmittel braucht eine Überprüfung im Abstand von sechs Monaten; die
  Dreimonatsfrist gilt dann von diesem Stichtag an.

## Nicht modelliert

* Treppenschrägaufzüge: § 9 Abs 1 nennt sie nicht. Sie können unter § 2 Abs 2 Z 1 (Aufzug, auch über den Schlussteil zu Z 1 für eine
  räumlich festgelegte Bahn) oder unter Z 2 (Hebeeinrichtung für Personen) fallen. Diese Einordnung ist offen und nicht eingegeben.
* § 2 Abs 2 Z 1 bis 13 (Begriffe, außer den genannten Gruppen), § 3 bis § 7 (Einbau, Abnahme, Bewilligung, Unterlagen,
  Aufzugsbuch), § 8 Abs 1 und Abs 3 bis 7 (Prüfbescheinigung, Mängel, außerordentliche Überprüfung; die Mängelfrist des Abs 4 setzt
  die Inspektionsstelle), § 10 bis § 16 und § 19, § 21 bis § 25a (Pflichten, Betriebskontrolle, Außerbetriebnahme, Wärter,
  Betreuungsunternehmen, Bestand, Verweise, EU-Recht).
* @nicht-modelliert 20001290/p18/abs2: Zustellung ohne inländische Abgabestelle (Eingabe `zustellbar`), elektronische Zustellung
* @nicht-modelliert 20001290/p18/abs3: Verlängerung durch die Behörde (Eingabe `verlaengertBis`)
* @nicht-modelliert 20001290/p18/abs4/satz1: Schriftform
* @nicht-modelliert 20001290/p18/abs4/satz3: Hinweis im Mängelbehebungsauftrag
* @nicht-modelliert 20001290/p18/abs5/satz1-2: Bestätigung und Zustellung durch die Behörde (ohne Termin)
* @nicht-modelliert 20001290/p18/abs6: sinngemäße Anwendung der §§ 68 bis 70 AVG
* @nicht-modelliert 20001290/p20/abs1: Anlagenkreis und zugelassene Prüfstellen (Eingabe `erfasst`)
* @nicht-modelliert 20001290/p20/abs2/satz1: Maßstab der Sicherheitsprüfung
* @nicht-modelliert 20001290/p20/abs3: Prüfbericht
* @nicht-modelliert 20001290/p20/abs4: Verbot der Mehrfachbeauftragung
* @nicht-modelliert 20001290/p20/abs6: Verantwortung des Betreibers (in den Fristfunktionen vorausgesetzt)
* @nicht-modelliert 20001290/p20/abs7/satz1: Überwachung durch die Inspektionsstelle
* @nicht-modelliert 20001290/p20/abs7/satz3: Gutachten über die Nachrüstung
* @nicht-modelliert 20001290/p21: Behörden (Landesregierung im Verfahren nach §§ 17 und 18)
* @nicht-modelliert 20001290/p8/abs1: Pflicht zur regelmäßigen Überprüfung (Abstand siehe `intervallMonate`)
* @nicht-modelliert 20001290/p8/abs2/satz1-2: Betrauung und Anzeige ohne Frist im Satz
* @nicht-modelliert 20001290/p8/abs2/satz4: Vertretung bei Verhinderung
* @nicht-modelliert 20001290/p8/abs3-7: Prüfbescheinigung, Mängel (Frist setzt die Inspektionsstelle), außerordentliche Überprüfung
* @nicht-modelliert 20001290/p26: Inkrafttreten (`fassungAb`)
* § 23 (Geldstrafen bis 20.000 und 10.000 Euro), § 17 (Inspektionsstellen, Akkreditierung).
-/
-- Modultabelle: §§ 8, 9, 18, 20, 26 StHebAG (Prüfintervalle, Anzeige, Genehmigungsfiktion, Sicherheitsprüfung, Nachrüstung, Inkrafttreten) | `nicht_betretbar_ohne_verlaengerung`, `stmk_hubtisch_nur_gueter_offen`, `fiktion_grenze_drei_monate`, `stmk_erstpruefung_zeilen`

namespace AustrianLawLean.StmkHebAG.Pruefintervalle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand
open AustrianLawLean.Grundlagen.Fristende

/-- Die Gruppen nach § 9 und die Lücken des Gesetzes. Der Lastträger an einem Tragmittel betrifft nur Aufzüge und Hebeeinrichtungen
    für Personen (§ 9 Abs 2). -/
inductive Anlage where
  /-- Aufzug nach § 2 Abs 2 Z 1 (auch nur zur Güterbeförderung nach lit c): jährlich, mit einem Tragmittel alle sechs Monate. -/
  | aufzug (einTragmittel : Bool)
  /-- Betretbarer Güteraufzug nach § 2 Abs 2 Z 3 (§ 9 Abs 1): jährlich; § 9 Abs 2 erfasst ihn nicht. -/
  | betretbarerGueteraufzug
  /-- Hebeeinrichtung für Personen nach § 2 Abs 2 Z 2: wie Aufzug. -/
  | hebeeinrichtungPersonen (einTragmittel : Bool)
  /-- Hubtisch für die Beförderung von Personen (§ 9 Abs 1): jährlich. -/
  | hubtischPersonen
  /-- Fahrtreppe nach § 2 Abs 2 Z 5 oder Fahrsteig nach Z 7 (§ 9 Abs 1): jährlich. -/
  | fahrtreppeOderFahrsteig
  /-- Nichtbetretbarer Güteraufzug (§ 9 Abs 3): alle zwei Jahre, Kleingüteraufzug alle drei Jahre. Die Einstufung ist eine Eingabe. -/
  | gueterNichtBetretbar (kleingueter : Bool)
  /-- Hubtisch nur für Güter: keine Gruppe des § 9. -/
  | hubtischNurGueter
  deriving DecidableEq, Repr

/-- Fassung ab dem Inkrafttreten (§ 26 Abs 1). -/
def fassungAb : Datum := ⟨2016, 5, 1⟩

/-- Abstand der regelmäßigen Überprüfung in Monaten nach § 9; `none`: keine Gruppe des Paragraphen. -/
def intervallMonate : Anlage → Option Nat
  | .aufzug e | .hebeeinrichtungPersonen e => some (if e then 6 else 12)
  | .betretbarerGueteraufzug | .hubtischPersonen | .fahrtreppeOderFahrsteig => some 12
  | .gueterNichtBetretbar k => some (if k then 36 else 24)
  | .hubtischNurGueter => none

/-- Ist die regelmäßige Überprüfung am Tag `tag` zum Stichtag `stichtag` rechtzeitig? Vor dem Inkrafttreten `offen`; Hubtische nur
    für Güter `offen`; nichtbetretbare Güteraufzüge: keine Verlängerung (§ 9 Abs 4 gilt für sie nicht), Ende ist der Stichtag, mit derselben Verschiebung;
    sonst bis drei Monate nach dem Stichtag „ja“, nach dem rechnerischen Ende „nein“ und dazwischen `offen` (Verschiebung).
    @key 20001290/p9/abs1
    @key 20001290/p9/abs2
    @key 20001290/p9/abs3
    @key 20001290/p9/abs4 -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb || tag.lt fassungAb then .offen
  else match anlage with
    | .hubtischNurGueter => .offen
    | .gueterNichtBetretbar _ => rechtzeitigMitOderOhneVerschiebung stichtag tag
    | _ => rechtzeitigZumStichtag stichtag tag

/-- Der `k`-te Folgestichtag, vom ersten Stichtag an gerechnet (der Stichtag bleibt unberührt). -/
def folgeStichtag (anlage : Anlage) (erster : Datum) (k : Nat) : Option Datum :=
  (intervallMonate anlage).map fun m => naechsterStichtag erster m k

/-- Muss die Behörde nach § 8 Abs 2 Satz 3 eine Inspektionsstelle betrauen? `angezeigt`: die Anzeige ist innerhalb von sechs Monaten
    nach der ersten positiven Abnahmeprüfung erfolgt. Vor dem Inkrafttreten `offen`. Es ist eine Pflicht der Behörde, keine Frist des
    Betreibers. Bis zum Ende der sechs Monate „nein“ (noch nicht fällig), danach „ja“, dazwischen `offen` (Verschiebung).
    @key 20001290/p8/abs2/satz3 -/
def behoerdeMussBetrauen (abnahme tag : Datum) (angezeigt : Bool) : Wertung :=
  if abnahme.lt fassungAb || tag.lt fassungAb then .offen
  else if angezeigt then .nein
  else match rechtzeitigMitOderOhneVerschiebung (abnahme.plusMonate 6) tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja

/-! ## § 18: Genehmigungsfiktion -/

/-- Berührt eine Frist von `beginn` bis `ende` die COVID-Fristenregeln vom 22. März bis 30. April 2020? -/
def covidBeruehrt (beginn ende : Datum) : Bool := beginn.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- **§ 18 Abs 1 und 4 Satz 2** (mit Abs 2 und 3): Gilt die Genehmigung im Verfahren nach § 17 Abs 2 am Tag `tag` als erteilt?
    `eingelangt`: Tag des Einlangens des mängelfreien Antrags; `entschieden`: die Behörde hat innerhalb der (verlängerten) Frist
    entschieden; `verlaengertBis`: wirksam verlängertes Ende; `zustellbar`: inländische Abgabestelle oder eine Alternative des Abs 2.
    Vor dem Inkrafttreten `offen`. Ohne Zustellbarkeit `nein`, ebenso nach einer Entscheidung in der Frist.
    @key 20001290/p18/abs1
    @key 20001290/p18/abs4/satz2 -/
def genehmigungFingiert (eingelangt tag : Datum) (entschieden zustellbar : Bool) (verlaengertBis : Option Datum) : Wertung :=
  if eingelangt.lt fassungAb then .offen
  else if !zustellbar || entschieden then .nein
  else
    let ende := eingelangt.plusMonate 3
    let ende := match verlaengertBis with
      | some v => if ende.le v then v else ende
      | none => ende
    match rechtzeitigMitOderOhneVerschiebung ende tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => if covidBeruehrt eingelangt ende then .offen else .ja

/-- **§ 18 Abs 5 Satz 3**: Wird der Feststellungsbescheid binnen vier Wochen nach Zustellung der Mitteilung rechtzeitig begehrt?
    @key 20001290/p18/abs5/satz3 -/
def feststellungsbescheidRechtzeitig (zugestellt begehrt : Datum) : Wertung :=
  if zugestellt.lt fassungAb || begehrt.lt zugestellt then .offen
  else
    let ende := zugestellt.plusTage 28
    match rechtzeitigMitOderOhneVerschiebung ende begehrt with
    | .nein => if covidBeruehrt zugestellt ende then .offen else .nein
    | w => w

/-! ## § 20: Sicherheitsprüfung und Nachrüstung -/

/-- Frist der Baujahr-Zeile von § 20 Abs 2 ab dem Inkrafttreten; `none` bei Baujahr ab 2000. -/
def fristBaujahr (baujahr : Nat) : Option Datum :=
  if baujahr ≤ 1966 then some (fassungAb.plusJahre 1)
  else if baujahr ≤ 1976 then some (fassungAb.plusJahre 2)
  else if baujahr ≤ 1999 then some (fassungAb.plusJahre 3)
  else none

/-- **§ 20 Abs 2**: Ist die Sicherheitsprüfung am Tag `tag` rechtzeitig? `erfasst` (Abs 1), `umgebaut` (ÖNORM-Umbau, drei Jahre). Stimmen
    die Lesarten nicht überein, `offen`; vor dem Inkrafttreten und ohne Zeile `offen`.
    @key 20001290/p20/abs2/satz2 -/
def erstpruefungRechtzeitig (baujahr : Nat) (umgebaut erfasst : Bool) (tag : Datum) : Wertung :=
  if !erfasst || tag.lt fassungAb then .offen
  else if umgebaut then
    let b := rechtzeitigMitOderOhneVerschiebung (fassungAb.plusJahre 3) tag
    match fristBaujahr baujahr with
    | none => b
    | some f => if rechtzeitigMitOderOhneVerschiebung f tag = b then b else .offen
  else match fristBaujahr baujahr with
    | none => .offen
    | some f => rechtzeitigMitOderOhneVerschiebung f tag

/-- Risikostufen des Prüfberichts (§ 20 Abs 3 und 5). -/
inductive Risiko where
  | hoch
  | mittel
  | niedrig
  deriving DecidableEq, Repr

/-- **§ 20 Abs 5**: Ist die Nachrüstung am Tag `tag` rechtzeitig, wenn die Sicherheitsprüfung am Tag `pruefung` durchgeführt wurde?
    Hoch fünf, mittel sieben Jahre; niedrig hängt an der nächsten Modernisierung (`offen`).
    @key 20001290/p20/abs5 -/
def nachruestungRechtzeitig (risiko : Risiko) (pruefung tag : Datum) : Wertung :=
  if pruefung.lt fassungAb || tag.lt pruefung then .offen
  else match risiko with
    | .hoch => rechtzeitigMitOderOhneVerschiebung (pruefung.plusJahre 5) tag
    | .mittel => rechtzeitigMitOderOhneVerschiebung (pruefung.plusJahre 7) tag
    | .niedrig => .offen

/-- **§ 20 Abs 7 Satz 2**: Muss die Inspektionsstelle die Behörde verständigen? Nach einer Nachfrist von zwei Monaten ab `gesetzt`, wenn
    die Maßnahme nicht erfüllt ist. Vor dem Ablauf `nein`.
    @key 20001290/p20/abs7/satz2 -/
def verstaendigungFaellig (gesetzt tag : Datum) (erfuellt : Bool) : Wertung :=
  if gesetzt.lt fassungAb || tag.lt gesetzt then .offen
  else if erfuellt then .nein
  else match rechtzeitigMitOderOhneVerschiebung (gesetzt.plusMonate 2) tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja

/-! ## Sätze und Beispiele -/

/-- Fiktion: Antrag am 2. März 2026, Ende der drei Monate 2. Juni 2026; ab dem 3. Juni gilt die Genehmigung, am 2. Juni noch nicht. -/
theorem fiktion_grenze_drei_monate :
    genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false true none = .nein ∧
      genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false true none = .ja := by decide +kernel

example : genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true true none = .nein ∧
    genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false false none = .nein ∧
    genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false true (some ⟨2026, 7, 2⟩) = .nein ∧
    genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ false true (some ⟨2026, 7, 2⟩) = .ja ∧
    genehmigungFingiert ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false true (some ⟨2026, 4, 2⟩) = .ja ∧
    genehmigungFingiert ⟨2016, 4, 30⟩ ⟨2016, 9, 1⟩ false true none = .offen ∧
    genehmigungFingiert ⟨2020, 2, 3⟩ ⟨2020, 6, 1⟩ false true none = .offen := by decide +kernel

/-- Feststellungsbescheid: Zustellung 2. März 2026, vier Wochen bis 30. März 2026. -/
example : feststellungsbescheidRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = .ja ∧
    feststellungsbescheidRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = .nein ∧
    feststellungsbescheidRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧
    feststellungsbescheidRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ = .offen := by decide +kernel

/-- Zeilen von § 20 Abs 2: Baujahr 1966 (bis 2. Mai 2017, weil der 1. Mai 2017 ein Feiertag war), 1976 und 1977 (2018 und 2019). -/
theorem stmk_erstpruefung_zeilen :
    erstpruefungRechtzeitig 1966 false true ⟨2017, 5, 1⟩ = .ja ∧ erstpruefungRechtzeitig 1966 false true ⟨2017, 5, 3⟩ = .nein ∧
      erstpruefungRechtzeitig 1976 false true ⟨2018, 5, 2⟩ ≠ .ja ∧ erstpruefungRechtzeitig 1977 false true ⟨2018, 5, 2⟩ = .ja ∧
      erstpruefungRechtzeitig 1999 false true ⟨2019, 5, 3⟩ = .nein ∧ erstpruefungRechtzeitig 2000 false true ⟨2019, 5, 3⟩ = .offen := by
  decide +kernel

example : erstpruefungRechtzeitig 1966 false false ⟨2017, 1, 1⟩ = .offen ∧ erstpruefungRechtzeitig 1966 true true ⟨2018, 5, 3⟩ = .offen ∧
    erstpruefungRechtzeitig 2005 true true ⟨2019, 5, 1⟩ = .ja ∧ erstpruefungRechtzeitig 1966 false true ⟨2016, 4, 30⟩ = .offen := by
  decide +kernel

/-- Nachrüstung: Prüfung am 2. März 2021, hoch bis 2. März 2026, mittel bis 2. März 2028. -/
example : nachruestungRechtzeitig .hoch ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    nachruestungRechtzeitig .hoch ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    nachruestungRechtzeitig .mittel ⟨2021, 3, 2⟩ ⟨2028, 3, 2⟩ = .ja ∧
    nachruestungRechtzeitig .mittel ⟨2021, 3, 2⟩ ⟨2028, 3, 3⟩ = .nein ∧
    nachruestungRechtzeitig .niedrig ⟨2021, 3, 2⟩ ⟨2030, 3, 2⟩ = .offen ∧
    nachruestungRechtzeitig .hoch ⟨2021, 3, 2⟩ ⟨2021, 3, 1⟩ = .offen := by decide +kernel

/-- Nachfrist zwei Monate. -/
example : verstaendigungFaellig ⟨2026, 4, 2⟩ ⟨2026, 6, 2⟩ false = .nein ∧ verstaendigungFaellig ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ false = .ja ∧
    verstaendigungFaellig ⟨2026, 4, 2⟩ ⟨2026, 6, 3⟩ true = .nein ∧ verstaendigungFaellig ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ false = .offen := by
  decide +kernel


/-- Keine Verlängerung für nichtbetretbare Güteraufzüge: Ihr Ende ist der Stichtag selbst, nur mit der Verschiebung eines freien Tages. -/
theorem nicht_betretbar_ohne_verlaengerung (k : Bool) (s t : Datum) (hs : s.lt fassungAb = false) (ht : t.lt fassungAb = false) :
    rechtzeitig (.gueterNichtBetretbar k) s t = rechtzeitigMitOderOhneVerschiebung s t := by
  unfold rechtzeitig
  simp [hs, ht]

/-- Ohne Frist im Text (Hubtisch nur für Güter) ist nie etwas „nein“. -/
theorem stmk_hubtisch_nur_gueter_offen (s t : Datum) : rechtzeitig .hubtischNurGueter s t = .offen := by
  unfold rechtzeitig
  split <;> simp

/-- Aufzug mit einem Tragmittel: Stichtag 10. August 2026 (Montag), Dreimonatsfrist bis 10. November 2026 (Dienstag). -/
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel
example : intervallMonate (.aufzug true) = some 6 := by decide

/-- Beispiel jährlich, dieselbe Dreimonatsfrist. -/
example : rechtzeitig (.aufzug false) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel Verschiebung: Stichtag 20. November 2026 (Freitag), rechnerisches Ende Samstag 20. Februar 2027, verschoben auf Montag
    22. Februar. -/
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 20⟩ = .ja := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .offen := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Nichtbetretbarer Güteraufzug: am Stichtag „ja“, am folgenden Tag „nein“ (keine Verlängerung im Text). -/
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by decide +kernel

/-- Kleingüteraufzug (drei Jahre): Stichtag 10. August 2026, Ende am 11. August 2026 ist verspätet. -/
example : intervallMonate (.gueterNichtBetretbar true) = some 36 := by decide
example : rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by decide +kernel

/-- Stichtag Samstag, 15. August 2026 (Feiertag): am Stichtag „ja“, am Montag, 17. August, `offen`, am Dienstag „nein“. -/
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 15⟩ = .ja ∧
    rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 17⟩ = .offen ∧
    rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 18⟩ = .nein := by decide +kernel

/-- Betretbarer Güteraufzug nach Z 3: jährlich. -/
example : intervallMonate .betretbarerGueteraufzug = some 12 := by decide

/-- Der erste Folgestichtag bei einem Tragmittel liegt sechs Monate nach dem ersten. -/
example : folgeStichtag (.aufzug true) ⟨2026, 8, 10⟩ 1 = some ⟨2027, 2, 10⟩ := by decide +kernel

/-- Ein Prüftag vor dem Inkrafttreten ist nicht entschieden, auch bei späterem Stichtag. -/
example : rechtzeitig (.aufzug false) ⟨2016, 6, 1⟩ ⟨2016, 4, 1⟩ = .offen := by decide +kernel

/-- Vor dem Inkrafttreten ist nichts entschieden. -/
example : rechtzeitig (.aufzug false) ⟨2016, 4, 30⟩ ⟨2016, 4, 30⟩ = .offen := by decide +kernel

/-- Behörde: Abnahme 10. August 2026, sechs Monate bis Mittwoch 10. Februar 2027. Ist nichts angezeigt, ist die Betrauung ab dem
    11. Februar 2027 fällig; vorher nicht. -/
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 10⟩ false = .nein := by decide +kernel
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 11⟩ false = .ja := by decide +kernel
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 11⟩ true = .nein := by decide +kernel

/-- Ränder der COVID-Regeln und der Baujahr-Zeilen. -/
example : covidBeruehrt ⟨2020, 4, 30⟩ ⟨2020, 7, 30⟩ = true ∧ covidBeruehrt ⟨2020, 5, 1⟩ ⟨2020, 8, 1⟩ = false ∧
    covidBeruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 22⟩ = true ∧ covidBeruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 21⟩ = false ∧
    fristBaujahr 1966 = some ⟨2017, 5, 1⟩ ∧ fristBaujahr 1967 = some ⟨2018, 5, 1⟩ ∧ fristBaujahr 1976 = some ⟨2018, 5, 1⟩ ∧
    fristBaujahr 1977 = some ⟨2019, 5, 1⟩ ∧ fristBaujahr 2000 = none ∧
    erstpruefungRechtzeitig 2005 true true ⟨2019, 5, 3⟩ = .nein := by decide +kernel
/-- Fristende am Sonntag, Folgetag: `offen`. Ein Tag vor dem 1. Mai 2016 genügt für `offen`. -/
example : behoerdeMussBetrauen ⟨2026, 3, 13⟩ ⟨2026, 9, 14⟩ false = .offen ∧
    behoerdeMussBetrauen ⟨2016, 4, 30⟩ ⟨2017, 1, 2⟩ false = .offen ∧ behoerdeMussBetrauen ⟨2016, 6, 1⟩ ⟨2016, 4, 1⟩ false = .offen ∧
    genehmigungFingiert ⟨2026, 3, 13⟩ ⟨2026, 6, 15⟩ false true none = .offen ∧
    verstaendigungFaellig ⟨2026, 7, 13⟩ ⟨2026, 9, 14⟩ false = .offen := by decide +kernel

end AustrianLawLean.StmkHebAG.Pruefintervalle
