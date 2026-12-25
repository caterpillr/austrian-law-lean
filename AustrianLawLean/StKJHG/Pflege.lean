import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Pflegeverhältnisse (§§ 33 bis 35)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Gesetzesnummer 20001012 (Kinder- und Jugendhilfegesetz, Steiermark,
Stammfassung LGBl. Nr. 138/2013). Dokumentnummern: § 3 `LST40014789`, § 33 `LST40014819` (ab 31. 12. 2013), § 34 `LST40031266` (ab 1. 8. 2023),
§ 35 `LST40022293` (ab 31. 1. 2018), § 50 `LST40014836`. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 3 Z 6: „Pflegekinder: Kinder und Jugendliche, die von anderen als den Eltern oder sonst mit Pflege und Erziehung betrauten
Personen nicht nur vorübergehend gepflegt und erzogen werden. Kinder und Jugendliche, die von nahen Angehörigen nicht nur
vorübergehend gepflegt und erzogen werden, gelten nur als Pflegekinder, wenn dies im Rahmen der vollen Erziehung (§ 28)
geschieht“

§ 33 Abs 3 (Auszug): „Der Kinder- und Jugendhilfeträger kann von dieser Verpflichtung zugunsten von nahen Angehörigen
ausnahmsweise absehen, wenn unter Berücksichtigung der spezifischen Situation fachliche Gründe nicht entgegenstehen.“

§ 33 Abs 5: „Für die Vermittlung darf ein Entgelt weder gegeben noch angenommen werden.“

§ 34 Abs 2 Z 2: „auf Antrag im Einzelfall ein Beitrag für zusätzlichen Sonderbedarf, sofern die Sonderbedarfspauschale gemäß Z 1
bereits verbraucht wurde.“

§ 34 Abs 4 Satz 2: „Von der Verpflichtung zur Rückerstattung kann abgesehen werden, wenn dies eine erhebliche Härte bedeuten würde
oder das Pflegekindergeld/die Sonderbedarfspauschale gutgläubig verbraucht wurde.“

§ 35 Abs 1: „Die nicht nur vorübergehende Pflege und Erziehung eines Pflegekindes bis zur Vollendung des 14. Lebensjahres, die
nicht im Rahmen der vollen Erziehung erfolgt, bedarf einer Bewilligung des Kinder- und Jugendhilfeträgers.“

§ 35 Abs 4 Satz 2 und 3: „Kinder, die das zehnte Lebensjahr vollendet haben, sind jedenfalls persönlich in geeigneter Weise zu
hören. Jüngere Kinder sind altersgerecht zu beteiligen.“

§ 35 Abs 5: „Pflegepersonen dürfen das Pflegekind erst nach Rechtskraft der Bewilligung übernehmen, es sei denn, das Wohl des
Kindes erfordert anderes. Im letzteren Fall ist der Antrag auf Erteilung der Bewilligung, wenn dies nicht schon geschehen ist,
längstens binnen drei Tagen nach der Aufnahme einzubringen.“

## Rechtsprechung

* VwGH Ra 2024/11/0149 (22. 10. 2025), ECLI:AT:VWGH:2025:RA2024110149.L01, zu § 34 Abs 2 Z 2: Der Anspruch auf den Beitrag für
  zusätzlichen Sonderbedarf besteht nur, wenn ein Sachaufwand vorliegt, der durch Pflegekindergeld und Erstausstattungspauschale
  nicht gedeckt ist, und die Sonderbedarfspauschale verbraucht ist, was im Antrag nachzuweisen ist (`zusatzbeitrag`).
* LVwG Steiermark 47.31-2562/2016 (17. 10. 2016), ECLI:AT:LVWGST:2016:LVwG.47.31.2562.2016 (Rechtssatz): Pflegekindergeld setzt
  voraus, dass die Pflegeperson das Kind im Rahmen der vollen Erziehung betreut; geht die Pflege und Erziehung auf sie über,
  liegen die Voraussetzungen nicht mehr vor (`pflegekindergeld`).
* Abfragen `StKJHG §35`, `StKJHG §34` (Vwgh, Lvwg, Justiz): 0 Treffer in den Rechtssätzen. Die Treffer oben stammen aus der
  Suche nach den Wörtern Pflegekindergeld Steiermark.

## Lesarten

* **Alter.** Das Lebensjahr ist mit Beginn des Geburtstags vollendet (§ 903 Satz 1 ABGB).
* **Dreitagesfrist (§ 35 Abs 5).** Der Tag der Aufnahme zählt nicht mit; das Ende ist der dritte Tag danach. Ob § 33 Abs 2 AVG
  (Verfahrensfrist) oder Art 5 EuFrÜb gilt, entscheidet das Gesetz nicht (`rechtzeitigAvgOderArt5`).
* **Frühjahr 2020.** Ob die Unterbrechung der Fristen für verfahrenseinleitende Anträge (§ 2 des
  COVID-19-Verwaltungsverfahrensgesetzes, BGBl. I Nr. 16/2020 in der Fassung BGBl. I Nr. 24/2020; hier nicht gelesen) diese
  Frist erfasst, prüft das Modell nicht: Endet die (verschobene) Frist am oder nach dem 22. 3. 2020 und lag die Aufnahme bis
  zum 30. 4. 2020, ist die Antwort für einen Antrag nach der Aufnahme `offen`.
* **Härte.** `kann abgesehen werden` ist Ermessen: Das Ergebnis `nachsichtMoeglich` heißt nicht, dass abgesehen wird.
* **Nachweis (§ 34 Abs 2).** Ist die Pauschale verbraucht, aber der Nachweis fehlt, ist die Antwort `offen` (Verbesserung des
  Antrags ist möglich).

## Befunde

* § 34 Abs 4 nennt den gutgläubigen Verbrauch nur für Pflegekindergeld und Sonderbedarfspauschale, nicht für die
  Erstausstattungspauschale und nicht für den Zusatzbeitrag: Dort bleibt nur die erhebliche Härte
  (`stkjhg_erstausstattung_gutglaeubig_kein_grund`, nach dem Wortlaut).

## Geltungsbeginn

Das RIS nennt: § 33 seit 31. 12. 2013, § 35 seit 31. 1. 2018 (RIS; § 51a Abs 2 Z 1 setzt mit LGBl. Nr. 12/2018 nur § 35 Abs 3 in Kraft), § 34 seit 1. 8. 2023 (§ 51a
Abs 4). Frühere Fassungen wurden nicht gelesen: Vor diesen Tagen geben die Funktionen `offen`. § 50 Abs 2: Bewilligungen nach
§ 23 Abs 1 StJWG 1991 gelten als Bewilligungen nach § 35; sie zählen zur Eingabe `bewilligt`.

## Nicht modelliert

* § 34 Abs 3 Z 3 (abweichende Leistungen bei besonderen Formen der Unterbringung; die Eingabe `besondereForm` ergibt `none`).
* § 33 Abs 1, 2, 4 und 6: Eignungsfeststellung und ihre Kriterien (Verordnung), jährliche Aufsicht, Werbeverbot (Strafe in `Strafen`).
* § 34 Abs 3 und 5: Höhe durch Verordnung, sozialversicherungsrechtliche Absicherung.
* § 35 Abs 2 (Anzeigen), Abs 4 Satz 1 (Parteistellung), Abs 6 Satz 1 und 2 (Aufsicht, Mängelbehebung), Abs 7 (Mitwirkung), Zahl der
  Pflegekinder (Verordnung).
-/

-- Modultabelle: §§ 33 bis 35 StKJHG | `stkjhg_erstausstattung_gutglaeubig_kein_grund`, `stkjhg_ab_14_keine_bewilligung`

namespace AustrianLawLean.StKJHG.Pflege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 35: Private Pflegeverhältnisse -/

/-- Lage eines Pflegekindes an einem Tag der Pflege. -/
structure PflegeLage where
  /-- Geburtsdatum des Kindes. -/
  geburt : Datum
  /-- § 35 Abs 1: Die Pflege ist „nicht nur vorübergehend“ (Wertung). -/
  dauerhaft : Wertung
  /-- Die Pflege erfolgt im Rahmen der vollen Erziehung (§ 28). -/
  volleErziehung : Bool
  /-- § 3 Z 3, 5 und 6: Die Pflegenden sind Eltern oder sonst mit Pflege und Erziehung betraut. -/
  elternOderBetraut : Bool
  /-- § 3 Z 8: Die Pflegenden sind nahe Angehörige (bis zum dritten Grad verwandt oder verschwägert oder Partner eines
  Elternteils). -/
  naheAngehoerige : Bool

/-- § 3 Z 6: Ist das Kind ein Pflegekind? Nicht bei Eltern oder mit Pflege und Erziehung Betrauten; bei nahen Angehörigen nur
im Rahmen der vollen Erziehung; sonst entscheidet, ob die Pflege nicht nur vorübergehend ist. -/
def pflegekind (l : PflegeLage) : Wertung :=
  if l.elternOderBetraut || (l.naheAngehoerige && !l.volleErziehung) then .nein else l.dauerhaft

/-- § 35 Abs 1: Bedarf die Pflege am Tag `stichtag` einer Bewilligung? Volle Erziehung und vollendetes 14. Lebensjahr stehen fest
(„nein“), sonst entscheidet, ob das Kind ein Pflegekind ist (§ 3 Z 6). Vor dem 31. 1. 2018 `offen`. -/
def bewilligungNoetig (stichtag : Datum) (l : PflegeLage) : Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 31⟩ then .offen
  else if l.volleErziehung || Datum.vollendetAmAnfang l.geburt stichtag 14 then .nein
  else pflegekind l

/-- § 35 Abs 6 letzter Satz: Die Bewilligung „ist zu widerrufen“, wenn die Eignungsvoraussetzungen nicht mehr vorliegen. -/
def widerrufPflicht (stichtag : Datum) (nochGeeignet : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 31⟩ then .offen else Wertung.nicht nochGeeignet

/-- Wie ein Kind im Bewilligungsverfahren gehört wird (§ 35 Abs 4). -/
inductive Anhoerung where
  /-- „persönlich in geeigneter Weise zu hören“. -/
  | persoenlich
  /-- „altersgerecht zu beteiligen“. -/
  | altersgerecht
  deriving DecidableEq, Repr

/-- § 35 Abs 4 Satz 2 und 3: ab vollendetem 10. Lebensjahr persönlich, jünger altersgerecht. `none` vor dem 31. 1. 2018. -/
def anhoerung (stichtag geburt : Datum) : Option Anhoerung :=
  if Datum.lt stichtag ⟨2018, 1, 31⟩ then none
  else if Datum.vollendetAmAnfang geburt stichtag 10 then some .persoenlich else some .altersgerecht

/-- § 35 Abs 5 Satz 1: Darf das Kind am Tag `stichtag` übernommen werden, wenn die Bewilligung nötig ist? Mit rechtskräftiger
Bewilligung ja; sonst nur, wenn das Kindeswohl es erfordert. -/
def uebernahmeZulaessig (stichtag : Datum) (rechtskraeftig : Bool) (kindeswohlErfordert : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 31⟩ then .offen
  else if rechtskraeftig then .ja else kindeswohlErfordert

/-- § 35 Abs 5 Satz 2: Wurde nach einer Aufnahme ohne Bewilligung der Antrag rechtzeitig gestellt? Ein Antrag bis zum Tag
der Aufnahme genügt („wenn dies nicht schon geschehen ist“); sonst binnen drei Tagen. Reicht die (nach § 33 Abs 2 AVG
verschobene) Frist in die Zeit ab 22. 3. 2020 und liegt die Aufnahme nicht nach dem 30. 4. 2020 (COVID-19-Fristenunterbrechung),
ist ein danach gestellter Antrag nicht nach dieser Frist zu beurteilen: `offen`. Ein in der Frist gestellter Antrag ist immer
rechtzeitig. -/
def antragRechtzeitig (aufnahme antrag : Datum) : Wertung :=
  if Datum.lt aufnahme ⟨2018, 1, 31⟩ then .offen
  else if Datum.le antrag aufnahme then .ja
  else
    let r := Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage aufnahme 3) antrag
    if r = .ja then .ja
    else if Datum.le ⟨2020, 3, 22⟩ (Fristende.fristendeAvg33 (Datum.plusTage aufnahme 3)) && Datum.le aufnahme ⟨2020, 4, 30⟩ then .offen
    else r

/-! ## § 33 Abs 3 und 5: Qualifizierung und Entgeltverbot -/

/-- § 33 Abs 3: Muss die Pflegeperson an der Qualifizierungsmaßnahme teilnehmen? § 33 regelt nur Pflegeverhältnisse im Rahmen
der vollen Erziehung; sonst `offen` (hier nicht geregelt). In der vollen Erziehung: Nicht, wenn keine angeboten wird; der Träger
kann nur „zugunsten von nahen Angehörigen“ absehen, und nur, wenn fachliche Gründe nicht entgegenstehen. -/
def qualifizierungPflicht (stichtag : Datum) (volleErziehung angeboten naheAngehoerige traegerSiehtAb : Bool) (gruendeEntgegen : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 12, 31⟩ || !volleErziehung then .offen
  else if !angeboten then .nein
  else if !(naheAngehoerige && traegerSiehtAb) then .ja
  else gruendeEntgegen

/-- § 33 Abs 5: Ein Entgelt für die Vermittlung darf weder gegeben noch angenommen werden. `false` heißt: das Verbot greift. -/
def vermittlungsEntgeltZulaessig (entgeltCent : Nat) : Bool := entgeltCent == 0

/-! ## § 34: Pflegekindergeld, Pauschalen, Rückerstattung -/

/-- § 34 Abs 1: Pflegekindergeld gebührt Pflegepersonen, die das Kind im Rahmen der vollen Erziehung betreuen. Bei besonderen Formen der
Unterbringung (§ 3 Z 7 lit. a bis c) kann die Verordnung nach § 34 Abs 3 Z 3 anderes vorsehen: `offen`. -/
def pflegekindergeld (stichtag : Datum) (volleErziehung besondereForm : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2023, 8, 1⟩ || (volleErziehung && besondereForm) then .offen else Wertung.ofBool volleErziehung

/-- Leistungen nach § 34 Abs 2 Z 1. -/
structure Pauschalen where
  /-- Erstausstattungspauschale. -/
  erstausstattung : Bool
  /-- Sonderbedarfspauschale. -/
  sonderbedarf : Bool
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Z 1: von Amts wegen bei der Erstaufnahme beide Pauschalen, in der Folge jährlich die Sonderbedarfspauschale.
`none` vor dem 1. 8. 2023, ohne volle Erziehung (die Regel nennt nur Pflegepersonen, die ein Kind im Rahmen der vollen
Erziehung aufnehmen) oder bei besonderen Formen der Unterbringung (§ 3 Z 7 lit. a bis c), für die die Verordnung nach § 34
Abs 3 Z 3 andere Leistungen oder Ausnahmen vorsehen kann. -/
def pauschalen (stichtag : Datum) (volleErziehung erstaufnahme besondereForm : Bool) : Option Pauschalen :=
  if Datum.lt stichtag ⟨2023, 8, 1⟩ || !volleErziehung || besondereForm then none
  else some { erstausstattung := erstaufnahme, sonderbedarf := true }

/-- § 34 Abs 2 Z 2 mit VwGH Ra 2024/11/0149: Beitrag für zusätzlichen Sonderbedarf auf Antrag. Er setzt ungedeckten
Sonderbedarf und die verbrauchte Sonderbedarfspauschale voraus; fehlt nur der Nachweis, ist es `offen`, ebenso bei besonderen Formen der
Unterbringung (§ 34 Abs 3 Z 3). -/
def zusatzbeitrag (stichtag : Datum) (volleErziehung besondereForm : Bool) (sonderbedarf : Wertung) (verbraucht nachgewiesen : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2023, 8, 1⟩ then .offen
  else if !volleErziehung || !verbraucht then .nein
  else if besondereForm then .offen
  else Wertung.und sonderbedarf (if nachgewiesen then .ja else .offen)

/-- Welche Leistung zu Unrecht empfangen wurde (§ 34 Abs 4). -/
inductive Leistung where
  | pflegekindergeld
  | erstausstattung
  | sonderbedarfspauschale
  /-- Beitrag für zusätzlichen Sonderbedarf (Abs 2 Z 2). -/
  | zusatzbeitrag
  deriving DecidableEq, Repr

/-- Rechtsfolge eines zu Unrecht empfangenen Betrags. -/
inductive Rueckerstattung where
  /-- Zurückzuerstatten. -/
  | pflicht
  /-- „Von der Verpflichtung zur Rückerstattung kann abgesehen werden“ (Ermessen). -/
  | nachsichtMoeglich
  /-- Ob ein Nachsichtsgrund vorliegt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 4: gutgläubiger Verbrauch zählt nach dem Wortlaut nur beim Pflegekindergeld und bei der
Sonderbedarfspauschale. -/
def gutglaubenZaehlt : Leistung → Bool
  | .pflegekindergeld | .sonderbedarfspauschale => true
  | .erstausstattung | .zusatzbeitrag => false

/-- § 34 Abs 4: Rückerstattung zu Unrecht empfangener Leistungen, mit den beiden Gründen der Nachsicht. `none` vor dem
1. 8. 2023 (Fassung des Abs 4 davor nicht gelesen). -/
def rueckerstattung (stichtag : Datum) (l : Leistung) (haerte : Wertung) (gutglaeubigVerbraucht : Bool) : Option Rueckerstattung :=
  if Datum.lt stichtag ⟨2023, 8, 1⟩ then none
  else some (match Wertung.oder haerte (Wertung.ofBool (gutglaubenZaehlt l && gutglaeubigVerbraucht)) with
    | .ja => .nachsichtMoeglich
    | .nein => .pflicht
    | .offen => .offen)

/-! ## Sätze und Beispiele -/

/-- Ab vollendetem 14. Lebensjahr braucht die private Pflege keine Bewilligung, gleich wie lange sie dauert. -/
theorem stkjhg_ab_14_keine_bewilligung (stichtag : Datum) (l : PflegeLage) (h : Datum.lt stichtag ⟨2018, 1, 31⟩ = false)
    (h14 : Datum.vollendetAmAnfang l.geburt stichtag 14 = true) : bewilligungNoetig stichtag l = .nein := by
  simp [bewilligungNoetig, h, h14]

/-- Grenztage: Kind geboren am 15. 6. 2012, der 14. Geburtstag ist der 15. 6. 2026. -/
example :
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .ja, false, false, false⟩ = .ja ∧
    bewilligungNoetig ⟨2026, 6, 15⟩ ⟨⟨2012, 6, 15⟩, .ja, false, false, false⟩ = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .ja, true, false, false⟩ = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .nein, false, false, false⟩ = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .offen, false, false, false⟩ = .offen ∧
    bewilligungNoetig ⟨2018, 1, 30⟩ ⟨⟨2012, 6, 15⟩, .ja, false, false, false⟩ = .offen ∧
    bewilligungNoetig ⟨2018, 1, 31⟩ ⟨⟨2012, 6, 15⟩, .ja, false, false, false⟩ = .ja ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .ja, false, true, false⟩ = .nein ∧
    bewilligungNoetig ⟨2026, 6, 14⟩ ⟨⟨2012, 6, 15⟩, .ja, false, false, true⟩ = .nein ∧
    pflegekind ⟨⟨2012, 6, 15⟩, .ja, true, false, true⟩ = .ja ∧
    pauschalen ⟨2026, 1, 1⟩ true true true = none := by decide +kernel

example :
    anhoerung ⟨2022, 6, 14⟩ ⟨2012, 6, 15⟩ = some .altersgerecht ∧
    anhoerung ⟨2022, 6, 15⟩ ⟨2012, 6, 15⟩ = some .persoenlich ∧
    anhoerung ⟨2017, 1, 1⟩ ⟨2002, 6, 15⟩ = none := by decide +kernel

/-- Ohne Bewilligung und ohne Kindeswohlgrund ist die Übernahme unzulässig; die Rechtskraft genügt für sich. -/
theorem stkjhg_uebernahme_ohne_grund (stichtag : Datum) (h : Datum.lt stichtag ⟨2018, 1, 31⟩ = false) :
    uebernahmeZulaessig stichtag false .nein = .nein ∧ uebernahmeZulaessig stichtag true .nein = .ja := by
  simp [uebernahmeZulaessig, h]

example : uebernahmeZulaessig ⟨2026, 3, 1⟩ false .nein = .nein ∧ uebernahmeZulaessig ⟨2026, 3, 1⟩ false .ja = .ja := by
  decide

/-- Aufnahme am Montag, 2. 3. 2026: Der dritte Tag danach ist Donnerstag, 5. 3.; einen Tag später ist es zu spät.
Aufnahme am Mittwoch, 4. 3.: Der dritte Tag ist ein Samstag, das Ende rückt auf Montag, 9. 3. -/
example :
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = .nein ∧
    antragRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 3, 9⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 3, 10⟩ = .nein ∧
    antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 2, 27⟩ = .ja ∧
    antragRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 3, 19⟩ = .ja ∧
    antragRechtzeitig ⟨2020, 4, 1⟩ ⟨2020, 4, 3⟩ = .ja ∧
    antragRechtzeitig ⟨2020, 3, 18⟩ ⟨2020, 5, 4⟩ = .offen ∧
    antragRechtzeitig ⟨2020, 3, 19⟩ ⟨2020, 5, 4⟩ = .offen ∧
    antragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 5, 20⟩ = .offen ∧
    antragRechtzeitig ⟨2017, 3, 2⟩ ⟨2017, 3, 3⟩ = .offen := by decide +kernel

example :
    qualifizierungPflicht ⟨2026, 1, 1⟩ true false false false .nein = .nein ∧
    qualifizierungPflicht ⟨2026, 1, 1⟩ true true false true .nein = .ja ∧
    qualifizierungPflicht ⟨2026, 1, 1⟩ true true true false .nein = .ja ∧
    qualifizierungPflicht ⟨2026, 1, 1⟩ true true true true .nein = .nein ∧
    qualifizierungPflicht ⟨2026, 1, 1⟩ true true true true .ja = .ja ∧
    qualifizierungPflicht ⟨2026, 1, 1⟩ false true false false .nein = .offen ∧
    qualifizierungPflicht ⟨2013, 12, 30⟩ true true true true .ja = .offen := by decide +kernel

example : vermittlungsEntgeltZulaessig 0 = true ∧ vermittlungsEntgeltZulaessig 1 = false := by decide +kernel

example :
    pflegekindergeld ⟨2026, 1, 1⟩ true false = .ja ∧ pflegekindergeld ⟨2026, 1, 1⟩ false false = .nein ∧
    pflegekindergeld ⟨2023, 7, 31⟩ true false = .offen ∧ pflegekindergeld ⟨2023, 8, 1⟩ true false = .ja ∧
    pflegekindergeld ⟨2026, 1, 1⟩ true true = .offen ∧
    pauschalen ⟨2026, 1, 1⟩ true true false = some ⟨true, true⟩ ∧
    pauschalen ⟨2026, 1, 1⟩ true false false = some ⟨false, true⟩ ∧
    pauschalen ⟨2026, 1, 1⟩ false true false = none ∧
    pauschalen ⟨2023, 7, 31⟩ true true false = none := by decide +kernel

/-- Vor dem Verbrauch der Sonderbedarfspauschale gibt es keinen Zusatzbeitrag, gleich wie der Sonderbedarf bewertet wird. -/
theorem stkjhg_zusatzbeitrag_erst_nach_verbrauch (stichtag : Datum) (h : Datum.lt stichtag ⟨2023, 8, 1⟩ = false) (v f n : Bool)
    (s : Wertung) : zusatzbeitrag stichtag v f s false n = .nein := by
  simp [zusatzbeitrag, h]

example :
    zusatzbeitrag ⟨2026, 1, 1⟩ true false .ja true true = .ja ∧
    zusatzbeitrag ⟨2026, 1, 1⟩ true false .ja true false = .offen ∧
    zusatzbeitrag ⟨2026, 1, 1⟩ true false .nein true false = .nein ∧
    zusatzbeitrag ⟨2026, 1, 1⟩ true false .ja false true = .nein ∧
    zusatzbeitrag ⟨2026, 1, 1⟩ false false .ja true true = .nein ∧
    zusatzbeitrag ⟨2026, 1, 1⟩ true true .ja true true = .offen ∧
    zusatzbeitrag ⟨2023, 7, 31⟩ true false .ja true true = .offen := by decide +kernel

/-- **Befund:** Bei der Erstausstattungspauschale und beim Zusatzbeitrag hilft der gutgläubige Verbrauch nicht; ohne
erhebliche Härte ist zurückzuerstatten. -/
theorem stkjhg_erstausstattung_gutglaeubig_kein_grund (stichtag : Datum) (h : Datum.lt stichtag ⟨2023, 8, 1⟩ = false) (g : Bool) :
    rueckerstattung stichtag .erstausstattung .nein g = some .pflicht ∧
    rueckerstattung stichtag .zusatzbeitrag .nein g = some .pflicht := by
  simp [rueckerstattung, h, gutglaubenZaehlt, Wertung.ofBool, Wertung.oder]

example :
    rueckerstattung ⟨2026, 1, 1⟩ .pflegekindergeld .nein true = some .nachsichtMoeglich ∧
    rueckerstattung ⟨2026, 1, 1⟩ .sonderbedarfspauschale .nein true = some .nachsichtMoeglich ∧
    rueckerstattung ⟨2026, 1, 1⟩ .pflegekindergeld .nein false = some .pflicht ∧
    rueckerstattung ⟨2026, 1, 1⟩ .erstausstattung .ja false = some .nachsichtMoeglich ∧
    rueckerstattung ⟨2026, 1, 1⟩ .erstausstattung .offen false = some .offen ∧
    rueckerstattung ⟨2023, 7, 31⟩ .pflegekindergeld .ja true = none := by decide +kernel

example : widerrufPflicht ⟨2026, 1, 1⟩ .nein = .ja ∧ widerrufPflicht ⟨2026, 1, 1⟩ .ja = .nein ∧
    widerrufPflicht ⟨2018, 1, 30⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.StKJHG.Pflege
