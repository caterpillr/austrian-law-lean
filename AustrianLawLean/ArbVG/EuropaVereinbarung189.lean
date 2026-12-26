import AustrianLawLean.ArbVG.Verhandlungsgremium177
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Vereinbarung oder Europäischer Betriebsrat kraft Gesetzes (§§ 189 bis 193 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 189 (`NOR40123119`), § 190 (`NOR12112305`), § 191 (`NOR12112306`), § 192 (`NOR40123120`), § 193 (`NOR12112308`).

Zitate:
* **§ 188 ArbVG** (`NOR40123118`):
  * § 188 Abs 3: „Wenn das besondere Verhandlungsgremium einen Beschluß im Sinne von Abs. 1 faßt, finden die Bestimmungen des 3. Hauptstückes keine Anwendung.“
* **§ 189 ArbVG:**
  * § 189 Satz 1: „Wenn besonderes Verhandlungsgremium und zentrale Leitung die Errichtung eines Europäischen Betriebsrates vereinbaren, haben sie in dieser Vereinbarung jedenfalls“
  * § 189 Z 1: „die von der Vereinbarung erfaßten Betriebe und Unternehmen, einschließlich der in den Nichtmitgliedstaaten liegenden Betriebe bzw. Unternehmen, sofern diese in den Geltungsbereich einbezogen werden;“
  * § 189 Z 2: „die Zusammensetzung des Europäischen Betriebsrates, die Anzahl der Mitglieder, die Sitzverteilung – wobei so weit wie möglich eine ausgewogene Vertretung der Arbeitnehmer nach Tätigkeit, Arbeitnehmerkategorien und Geschlecht berücksichtigt werden soll – und die Mandatsdauer einschließlich der Auswirkungen von erheblichen Änderungen der Zahl der im Unternehmen bzw. in der Unternehmensgruppe Beschäftigten;“
  * § 189 Z 3: „die Befugnisse und das Unterrichtungs- und Anhörungsverfahren des Europäischen Betriebsrats sowie die Modalitäten für die Abstimmung zwischen der Unterrichtung und Anhörung des Europäischen Betriebsrats und der einzelstaatlichen Arbeitnehmervertretungen, wobei sicherzustellen ist, dass die Mitwirkungsrechte der einzelstaatlichen Arbeitnehmervertretungen nicht geschmälert werden;“
  * § 189 Z 4: „den Ort, die Häufigkeit und die Dauer der Sitzungen des Europäischen Betriebsrates;“
  * § 189 Z 5: „gegebenenfalls die Zusammensetzung, die Modalitäten für die Bestellung, die Befugnisse und die Sitzungsmodalitäten des innerhalb des Europäischen Betriebsrates eingesetzten engeren Ausschusses;“
  * § 189 Z 6: „die für den Europäischen Betriebsrat bereitzustellenden finanziellen und materiellen Mittel sowie“
  * § 189 Z 7: „das Datum des Inkrafttretens der Vereinbarung und ihre Laufzeit, die Modalitäten für die Änderung oder Kündigung der Vereinbarung und gegebenenfalls die Fälle, in denen eine Neuaushandlung erfolgt und das dabei anzuwendende Verfahren, insbesondere auch im Fall von Änderungen der Struktur des Unternehmens oder der Unternehmensgruppe“
  * § 189 Schlussteil: „festzulegen.“
* **§ 190 ArbVG:**
  * § 190 Abs 1: „Wenn besonderes Verhandlungsgremium und zentrale Leitung die Schaffung eines oder mehrerer Verfahren zur Unterrichtung und Anhörung der Arbeitnehmer vereinbaren, haben sie in dieser Vereinbarung jedenfalls festzulegen, unter welchen Voraussetzungen die Arbeitnehmervertreter das Recht haben, zu einem Meinungsaustausch über die ihnen übermittelten Informationen zusammenzutreten.“
  * § 190 Abs 2: „Die Vereinbarung hat außerdem die Verpflichtung der zentralen Leitung näher zu regeln, die Arbeitnehmervertreter insbesondere über alle länderübergreifenden Angelegenheiten zu informieren, die erhebliche Auswirkungen auf die Interessen der Arbeitnehmerschaft haben.“
* **§ 191 ArbVG:**
  * § 191 Abs 1 Satz 1: „Wenn“
  * § 191 Abs 1 Z 1: „zentrale Leitung und besonderes Verhandlungsgremium einen entsprechenden Beschluß fassen oder“
  * § 191 Abs 1 Z 2: „die zentrale Leitung die Aufnahme von Verhandlungen verweigert oder nicht binnen sechs Monaten nach dem ersten Antrag gemäß § 177 Abs. 1 aufnimmt oder“
  * § 191 Abs 1 Z 3: „binnen drei Jahren nach diesem Antrag oder dem Vorschlag der zentralen Leitung gemäß § 177 Abs. 1 keine Vereinbarung gemäß den §§ 189 oder 190 zustandekommt und das besondere Verhandlungsgremium keinen Beschluß gemäß § 188 Abs. 1 gefaßt hat,“
  * § 191 Abs 1 Schlussteil: „ist ein Europäischer Betriebsrat nach den Bestimmungen dieses Hauptstückes zu errichten.“
  * § 191 Abs 2: „Sofern in den Vereinbarungen gemäß den §§ 189 oder 190 nichts anderes bestimmt ist, gelten die Bestimmungen dieses Hauptstückes nicht für diese Vereinbarungen.“
* **§ 192 ArbVG:**
  * § 192 Satz 1: „Für jeden Anteil an in einem Mitgliedstaat beschäftigten Arbeitnehmern, der 10% der Gesamtzahl der in allen Mitgliedstaaten beschäftigten Arbeitnehmer des Unternehmens bzw. der Unternehmensgruppe oder einen Bruchteil davon beträgt, ist ein Mitglied aus diesem Mitgliedstaat in den Europäischen Betriebsrat zu entsenden.“
  * § 192 Satz 2: „§ 178 Abs. 2 ist sinngemäß anzuwenden.“
* **§ 193 ArbVG:**
  * § 193: „Die Entsendung der österreichischen Mitglieder des Europäischen Betriebsrates erfolgt gemäß den §§ 179 und 180; dies jedoch mit der Maßgabe, daß die Entsendung von Vertretern der zuständigen freiwilligen Berufsvereinigung oder gesetzlichen Interessenvertretung nur zulässig ist, sofern diese Betriebsratsmitglieder gemäß § 53 Abs. 4 sind.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Sitze und Entsendung bauen auf `ArbVG.Verhandlungsgremium177` auf. Fristen nach § 169 ArbVG mit §§ 32 und 33
AVG (`AVG.Fristen`); die bloße Fristdauer verschiebt nur das Fristende, nicht den Beginn.

## Rechtsprechung

Abfragen des RIS (Justiz, je Norm ‚ArbVG §189‘ bis ‚ArbVG §193‘) vom 26. Dezember 2026: 0 Treffer. VwGH und
VfGH nicht je Norm abgefragt.

## Spannungen

### Wer ohne Betriebsrat in den Europäischen Betriebsrat kommt (§ 193 mit § 180 Abs. 3a)

**Art:** Unionsrecht

**Wortlaut:** Ohne Betriebsrat in Österreich entsendet die gesetzliche Interessenvertretung (§ 193 mit § 180
Abs. 3a). § 193 lässt Vertreter der Interessenvertretung und der Berufsvereinigung nur zu, sofern sie
Betriebsratsmitglieder gemäß § 53 Abs. 4 sind, und Betriebsratsmitglieder gibt es dann nicht. Die Erläuterungen
zur Ergänzung des § 180 Abs. 3a (RV 901 BlgNR 24. GP) sprechen nur vom besonderen Verhandlungsgremium.

**Richtlinie:** Anhang I Nr. 1 lit. b der Richtlinie 2009/38/EG: ‚Der Europäische Betriebsrat setzt sich aus
Arbeitnehmern des gemeinschaftsweit operierenden Unternehmens oder der gemeinschaftsweit operierenden
Unternehmensgruppe zusammen, die von den Arbeitnehmervertretern aus ihrer Mitte oder, in Ermangelung solcher
Vertreter, von der Gesamtheit der Arbeitnehmer gewählt oder benannt werden.‘

**Modell:** `ArbVG.EuropaVereinbarung189.arbvgEntsendbar193` lässt ohne jeden Betriebsrat offen, wer entsendet
werden kann.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 191 Abs. 1 Z 2 nennt nur den Antrag, Z 3 auch den Vorschlag der zentralen Leitung. Die Sechsmonatsfrist der
  Z 2 läuft daher nur ab einem Antrag. Liegen Antrag und Vorschlag beide vor, sagt Z 3 nicht, welcher zählt:
  Dann gilt das Ergebnis nur, wenn beide Zählungen übereinstimmen.

## Befunde

* **Ohne Verhandlungen kommt der Betriebsrat kraft Gesetzes (`arbvg_kraft_gesetzes_fristen`).** Weigert sich die
  zentrale Leitung oder beginnt sie nicht binnen sechs Monaten nach dem ersten Antrag, ist er zu errichten.
* **Ohne Betriebsrat ist offen, wer kommt (`arbvg_193_ohne_betriebsrat`).** Beim Europäischen Betriebsrat kraft
  Gesetzes dürfen Gewerkschafter nur mit eigenem Betriebsratsmandat entsendet werden.

## Annahmen

* Die Verweigerung ist eine Eingabe; ohne Antrag und ohne Vorschlag ist ihre Folge offen. Die Fristen werden ab dem Tag des Antrags (Z 3: auch des Vorschlags)
  gerechnet; `stichtag` ist der Tag der Prüfung.
* Der Mindestinhalt der Vereinbarung ist eine Liste von Ja-Nein-Angaben; ob die Sitzverteilung „so weit wie
  möglich“ ausgewogen ist, prüft das Modell nicht.

## Nicht modelliert

Alles ab § 189 bis § 193 ist mit einem Schlüssel erfasst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 189 bis 193 ArbVG | `arbvg_vereinbarung_mindestinhalt`, `arbvg_kraft_gesetzes_fristen`, `arbvg_193_ohne_betriebsrat`, `arbvg_entsendbar193_faelle`

namespace AustrianLawLean.ArbVG.EuropaVereinbarung189

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen hiding Datum
open AustrianLawLean.ArbVG.Verhandlungsgremium177

/-! ## §§ 189 und 190: Mindestinhalt -/

/-- Die sieben Punkte, die eine Vereinbarung über einen Europäischen Betriebsrat jedenfalls festlegen muss. Bei
`befugnisse` gehört dazu, dass die Mitwirkungsrechte der einzelstaatlichen Vertretungen nicht geschmälert
werden. -/
structure Inhalt189 where
  betriebe : Bool
  zusammensetzung : Bool
  befugnisse : Bool
  sitzungen : Bool
  ausschuss : Bool
  mittel : Bool
  laufzeit : Bool
  deriving DecidableEq, Repr

/-- Die Nummern des § 189, die fehlen. Der engere Ausschuss (Z 5) ist nur zu regeln, wenn es einen gibt.
@key p189/t1/satz1 @key p189/z1 @key p189/z2 @key p189/z3 @key p189/z4 @key p189/z5
@key p189/z6 @key p189/z7 @key p189/s1 -/
def arbvgFehlendeNummern (i : Inhalt189) (mitAusschuss : Bool) : List Nat :=
  [(1, i.betriebe), (2, i.zusammensetzung), (3, i.befugnisse), (4, i.sitzungen),
    (5, i.ausschuss || !mitAusschuss), (6, i.mittel), (7, i.laufzeit)].filterMap
    (fun p => if p.2 then none else some p.1)

/-- Legt eine Vereinbarung über ein Verfahren das Nötige fest: wann die Vertreter zum Meinungsaustausch
zusammentreten dürfen und wie die Leitung über länderübergreifende Angelegenheiten informiert?
@key p190/abs1 @key p190/abs2 -/
def arbvgVerfahrenVollstaendig (voraussetzungenZusammentritt informationsPflicht : Bool) : Bool :=
  voraussetzungenZusammentritt && informationsPflicht

/-! ## § 191: Europäischer Betriebsrat kraft Gesetzes -/

/-- Der Verlauf bis zum Stichtag. `antrag`: Datum des ersten Antrags, `vorschlag`: Datum des Vorschlags der
zentralen Leitung. -/
structure Verlauf where
  antrag : Option Datum
  vorschlag : Option Datum
  einigungAufGesetz : Bool
  verweigert : Bool
  verhandlungsbeginn : Option Datum
  vereinbarung : Option Datum
  beschluss188 : Bool
  deriving DecidableEq, Repr

/-- Ist das Ereignis bis zum Tag `ende` nicht eingetreten? -/
def arbvgNichtBis (ereignis : Option Datum) (ende : Tag) : Bool :=
  (ereignis.map (fun d => decide (ende < d.toTag))).getD true

/-- Z 2, Fristfall: Sechs Monate nach dem Antrag sind abgelaufen, ohne dass Verhandlungen begonnen haben.
@key p191/abs1/z2 -/
def arbvgSechsMonateVersaeumt (k : Kalender) (v : Verlauf) (stichtag : Datum) : Bool :=
  match v.antrag with
  | some a =>
    let ende := fristEndeMonate k a 6
    decide (ende < stichtag.toTag) && arbvgNichtBis v.verhandlungsbeginn ende
  | none => false

/-- Z 3: Drei Jahre nach Antrag oder Vorschlag ohne Vereinbarung. Liegen beide vor und fallen die Zählungen
verschieden aus, `offen`.
@key p191/abs1/z3 -/
def arbvgDreiJahreOhneVereinbarung (k : Kalender) (v : Verlauf) (stichtag : Datum) : Wertung :=
  let faelle := ([v.antrag, v.vorschlag].filterMap id).map (fun a =>
    let ende := fristEndeMonate k a 36
    decide (ende < stichtag.toTag) && arbvgNichtBis v.vereinbarung ende)
  if !faelle.isEmpty && faelle.all id then ja else if faelle.any id then offen else nein

/-- Ist ein Europäischer Betriebsrat kraft Gesetzes zu errichten? Nicht nach einem Beschluss gemäß § 188 Abs. 1,
sonst bei gemeinsamem Beschluss, Verweigerung oder Versäumnis der sechs Monate oder ohne Vereinbarung nach drei
Jahren. Eine Verweigerung ohne Antrag und ohne Vorschlag lässt es `offen`.
@key p188/abs3 @key p191/abs1/satz1 @key p191/abs1/z1 @key p191/abs1/s1 -/
def arbvgBetriebsratKraftGesetzes (k : Kalender) (v : Verlauf) (stichtag : Datum) : Wertung :=
  if v.beschluss188 then nein
  else
    let anstoss := v.antrag.isSome || v.vorschlag.isSome
    oder (ofBool (v.einigungAufGesetz || (v.verweigert && anstoss) || arbvgSechsMonateVersaeumt k v stichtag))
      (oder (if v.verweigert && !anstoss then offen else nein) (arbvgDreiJahreOhneVereinbarung k v stichtag))

/-- Gilt das 3. Hauptstück? Für eine Vereinbarung nach §§ 189 oder 190 nur, wenn sie es vorsieht; ohne
Vereinbarung, wenn der Betriebsrat kraft Gesetzes entsteht.
@key p191/abs2 -/
def arbvgHauptstueck3Gilt (kraftGesetzes : Wertung) (mitVereinbarung vereinbarungSiehtVor : Bool) : Wertung :=
  if mitVereinbarung then ofBool vereinbarungSiehtVor else kraftGesetzes

/-! ## §§ 192 und 193: Zusammensetzung und Entsendung -/

/-- Größe des Europäischen Betriebsrats: dieselbe Rechnung wie beim Verhandlungsgremium (Sitze nach dem Anteil in
den Mitgliedstaaten).
@key p192/t1/satz1 -/
def arbvgBetriebsratGroesse (jeStaat : List Nat) : Nat := arbvgGremiumGroesse jeStaat

/-- Zusätzlich beigezogene Vertreter aus Nichtmitgliedstaaten: § 178 Abs. 2 gilt sinngemäß; sie zählen nicht
zur Größe.
@key p192/t1/satz2 -/
def arbvgBeigezogenBr (vereinbart : Bool) (nichtmitgliedVertreter : Nat) : Nat :=
  arbvgBeigezogen vereinbart nichtmitgliedVertreter

/-- Kann die Person in den Europäischen Betriebsrat entsendet werden? Die Beschränkung steht im 3. Hauptstück
(`hauptstueck3Gilt`); gilt es nicht oder ist es offen, kommt es auf die Vereinbarung an. Ohne jeden Betriebsrat in
Österreich ist offen, wer entsendet werden kann. Vertreter der Berufsvereinigung nur als Betriebsratsmitglieder
(§ 53 Abs. 4); bei Vertretern der gesetzlichen Interessenvertretung nennt § 53 Abs. 4 die Mitgliedschaft nicht.
@key p193/t1 -/
def arbvgEntsendbar193 (hauptstueck3Gilt : Wertung) (ohneBetriebsrat : Bool) (p : Person) : Wertung :=
  if hauptstueck3Gilt != ja || ohneBetriebsrat then offen
  else match p with
    | .betriebsratsmitglied => ja
    | .berufsvereinigung istMitglied => ofBool istMitglied
    | .interessenvertretung istMitglied => if istMitglied then offen else nein
    | .sonstige => nein

/-! ## Sätze -/

/-- Vollständig ist die Vereinbarung nur mit allen Punkten; Z 5 entfällt ohne engeren Ausschuss. -/
theorem arbvg_vereinbarung_mindestinhalt :
    arbvgFehlendeNummern ⟨true, true, true, true, true, true, true⟩ true = [] ∧
    arbvgFehlendeNummern ⟨false, false, false, false, false, false, false⟩ true = [1, 2, 3, 4, 5, 6, 7] ∧
    arbvgFehlendeNummern ⟨true, true, true, true, false, true, true⟩ false = [] ∧
    arbvgFehlendeNummern ⟨true, true, true, true, false, true, true⟩ true = [5] ∧
    arbvgFehlendeNummern ⟨false, true, true, true, true, true, true⟩ false = [1] ∧
    arbvgVerfahrenVollstaendig true true = true ∧ arbvgVerfahrenVollstaendig true false = false ∧
    arbvgVerfahrenVollstaendig false true = false := by decide

/-- Verweigerung und gemeinsamer Beschluss genügen; ein Beschluss nach § 188 Abs. 1 sperrt; eine Verweigerung ohne
Antrag und Vorschlag bleibt offen. -/
theorem arbvg_kraft_gesetzes_ohne_frist :
    let leer : Verlauf := ⟨none, none, false, false, none, none, false⟩
    let mit_ : Verlauf := ⟨some ⟨2026, 5, 1⟩, none, false, false, none, none, false⟩
    let t : Datum := ⟨2026, 6, 1⟩
    arbvgBetriebsratKraftGesetzes kalender2026 leer t = nein ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { leer with einigungAufGesetz := true } t = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { mit_ with verweigert := true } t = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { leer with verweigert := true } t = offen ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { mit_ with verweigert := true, beschluss188 := true } t = nein := by
  decide +kernel

/-- Antrag am 10. März 2026 ohne Verhandlungsbeginn: am 10. September noch nicht, am 11. September ja; ein
Beginn am letzten Tag wahrt die Frist. Ohne Vereinbarung entsteht er nach drei Jahren (Antrag 10. März 2023,
Ende 10. März 2026), auch nach einem bloßen Vorschlag der Leitung. Kam der Vorschlag früher als der Antrag, ist
der Tag zwischen den beiden Enden offen. -/
theorem arbvg_kraft_gesetzes_fristen :
    let ab (d : Datum) : Verlauf := ⟨some d, none, false, false, none, none, false⟩
    let begonnen : Verlauf := { ab ⟨2023, 3, 10⟩ with verhandlungsbeginn := some ⟨2023, 4, 1⟩ }
    arbvgBetriebsratKraftGesetzes kalender2026 (ab ⟨2026, 3, 10⟩) ⟨2026, 9, 10⟩ = nein ∧
    arbvgBetriebsratKraftGesetzes kalender2026 (ab ⟨2026, 3, 10⟩) ⟨2026, 9, 11⟩ = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026
      { ab ⟨2026, 3, 10⟩ with verhandlungsbeginn := some ⟨2026, 9, 10⟩ } ⟨2026, 9, 11⟩ = nein ∧
    arbvgBetriebsratKraftGesetzes kalender2026 begonnen ⟨2026, 3, 10⟩ = nein ∧
    arbvgBetriebsratKraftGesetzes kalender2026 begonnen ⟨2026, 3, 11⟩ = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { begonnen with vereinbarung := some ⟨2026, 3, 10⟩ }
      ⟨2026, 3, 11⟩ = nein ∧
    arbvgBetriebsratKraftGesetzes kalender2026
      ⟨none, some ⟨2023, 3, 10⟩, false, false, none, none, false⟩ ⟨2026, 3, 11⟩ = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026 { begonnen with vorschlag := some ⟨2023, 1, 10⟩ } ⟨2026, 2, 2⟩ =
      offen ∧
    arbvgDreiJahreOhneVereinbarung kalender2026 { begonnen with vorschlag := some ⟨2023, 1, 10⟩ } ⟨2026, 3, 11⟩ =
      ja ∧
    arbvgDreiJahreOhneVereinbarung kalender2026 begonnen ⟨2026, 3, 10⟩ = nein := by decide +kernel

/-- Eine Vereinbarung verdrängt das 3. Hauptstück, außer sie sieht es vor. -/
theorem arbvg_hauptstueck_bei_vereinbarung :
    arbvgHauptstueck3Gilt ja true false = nein ∧ arbvgHauptstueck3Gilt nein true true = ja ∧
    arbvgHauptstueck3Gilt ja false false = ja ∧ arbvgHauptstueck3Gilt nein false true = nein ∧
    arbvgHauptstueck3Gilt offen false false = offen := by decide

/-- Beim Europäischen Betriebsrat kraft Gesetzes kann ein Gewerkschafter ohne Mandat nicht entsendet werden, im
Verhandlungsgremium schon; gibt es eine Vereinbarung, ist es offen. -/
theorem arbvg_entsendbar193_faelle :
    arbvgEntsendbar193 ja false (.berufsvereinigung false) = nein ∧
    arbvgEntsendbar179 (.berufsvereinigung false) = true ∧
    arbvgEntsendbar193 ja false (.berufsvereinigung true) = ja ∧
    arbvgEntsendbar193 ja false (.interessenvertretung false) = nein ∧
    arbvgEntsendbar193 ja false (.interessenvertretung true) = offen ∧
    arbvgEntsendbar193 ja false .betriebsratsmitglied = ja ∧ arbvgEntsendbar193 ja false .sonstige = nein ∧
    arbvgEntsendbar193 nein false (.berufsvereinigung false) = offen ∧
    arbvgEntsendbar193 offen false .betriebsratsmitglied = offen := by decide

/-- Ohne jeden Betriebsrat in Österreich ist offen, wer entsendet werden kann, auch bei Vertretern der
gesetzlichen Interessenvertretung. -/
theorem arbvg_193_ohne_betriebsrat :
    arbvgEntsendbar193 ja true (.interessenvertretung false) = offen ∧
    arbvgEntsendbar193 ja true .sonstige = offen ∧
    arbvgEntsendbar193 ja true (.berufsvereinigung false) = offen := by decide

/-- Der Europäische Betriebsrat hat bei gleichen Zahlen dieselbe Größe wie das Verhandlungsgremium; Beigezogene aus
Nichtmitgliedstaaten ändern sie nicht. -/
theorem arbvg_betriebsrat_groesse :
    arbvgBetriebsratGroesse [500, 500] = 10 ∧ arbvgBetriebsratGroesse [999, 1] = 11 ∧
    arbvgBeigezogenBr true 2 = 2 ∧ arbvgBeigezogenBr false 2 = 0 := by decide

end AustrianLawLean.ArbVG.EuropaVereinbarung189
