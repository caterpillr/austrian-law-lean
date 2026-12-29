import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Eichschein, Änderungsanzeige und Untersuchung von Fahrzeugen (§§ 91, 92, 93, 105 und 109 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 29. Dezember 2026. § 91 (`NOR12158447`), § 92
(`NOR40064658`), § 93 (`NOR40272810`), § 105 (`NOR40208849`), § 109 (`NOR40272813`). CC BY 4.0, Quelle: Rechtsinformationssystem des
Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 91 Abs 1:** „Für den Einsatz von Fahrzeugen auf Wasserstraßen ist ein Eichschein erforderlich.“
* **§ 92 Abs 1 Z 2 und 3:** „Fahrzeuge, die der Güterbeförderung dienen, sofern ihre Tragfähigkeit nicht mehr als 20 Tonnen
  beträgt;“ und „Fahrzeuge, die nicht der Güterbeförderung dienen, ausgenommen schwimmende Geräte;“
* **§ 93 Abs 7:** „Die vorläufige Bescheinigung gilt als Eichschein gemäß § 91 Abs. 1 und ist höchstens sechs Monate gültig.“
* **§ 105 Abs 1:** „unter Beischluss der entsprechenden Nachweise und der Zulassung unverzüglich der Behörde anzuzeigen.“
* **§ 109 Abs 6:** „Eine Untersuchung kann unterbleiben, wenn eine neuerliche Zulassung des Fahrzeuges innerhalb des
  Zeitabstandes für die Nachuntersuchung (Abs. 2 Z 2) beantragt wird.“

## Geltungsbeginn

Jede Funktion rechnet ab dem Beginn der zitierten Fassung (`gueltigAb91`, `gueltigAb92`, `gueltigAb93`, `gueltigAb105`,
`gueltigAb109`) und gibt davor `none`.

## Rechtsprechung

* OGH 31. März 2009, 1 Ob 28/09p (RS0124674, ECLI:AT:OGH0002:2009:RS0124674): Die Zulassungsbestimmungen dienen nicht dazu, einem
  Zulassungsinhaber Ablösen für Schifffahrtslizenzen zu ermöglichen. Er betrifft keine der hier gerechneten Regeln.
* VwGH 24. Mai 2016, Ra 2016/03/0003 (ECLI:AT:VWGH:2016:RA2016030003.L01): § 105 Abs 1 erfasst nur eine seit der Zulassung
  eingetretene Änderung; ohne eine solche gibt er keinen Anspruch auf eine neue Zulassungsurkunde. `anzeigepflichtig` setzt die
  Änderung voraus.
* VwGH 21. Juni 2017, Ra 2017/03/0058 (ECLI:AT:VWGH:2017:RA2017030058.L01) zitiert § 109 und ist in `SchFG.Zulassung` geführt.

Abgefragt am 29. Dezember 2026 (Rechtssätze je Norm, VwGH und Justiz): § 92: Justiz RS0038230 (Haftung beim Zusammenstoß, ABGB)
und RS0103373 (deutscher BGH, nicht österreichisches Recht), VwGH keine; § 109: die beiden genannten; §§ 91 und 93: keine;
§ 105: die genannte.

**Frühjahr 2020:** Die sechs Monate der vorläufigen Bescheinigung sind eine Geltungsdauer, keine Frist für einen Antrag oder
eine Entscheidung; das COVID-19-Verwaltungsrechtliche Begleitgesetz verlängert sie nicht.

**Räumlich:** Vorausgesetzt ist ein Gewässer, für das der jeweilige Teil gilt (§§ 1, 90, 99). Die Regeln zur Zulassung (§§ 105, 109)
gelten nicht für den Bodensee und den Alten Rhein bis Rheineck-Gaißau (§ 1 Abs 4); das prüfen die Funktionen nicht.

## Befunde

* **Ein Fahrzeug ohne Güterbeförderung braucht keinen Eichschein, ein schwimmendes Gerät schon (§ 92 Abs 1 Z 3).**
* **Die 20 Tonnen sind eine Grenze nach oben: genau 20 Tonnen sind noch ausgenommen (§ 92 Abs 1 Z 2).**
* **Die vorläufige Bescheinigung endet spätestens sechs Monate nach der Ausstellung, auch wenn eine längere Befristung darin steht.**
* **Bei Änderung der Verfügungsberechtigung gibt es die Wahl einer anderen Behörde nach § 105 Abs 2 und 5 nicht.**

**Annahmen und Lesarten:** (1) Die sechs Monate des § 93 Abs 7 laufen ab dem Ausstellungstag (§ 902 Abs 2 ABGB, Jahrestag im Monat,
Lesart); der letzte Tag zählt. (2) Die Tragfähigkeit ist in Kilogramm angegeben. (3) Der Eichschein nach § 91 Abs 3 eines anderen
Staates ist Eingabe: Ob die Gegenseitigkeit besteht, wird nicht gerechnet.

## Nicht modelliert

* Mit dem Verlust der Verfügungsberechtigung erlischt die Zulassung (§ 106 Abs 1 Z 3); die Urkunde ist binnen zwei Wochen
  zurückzugeben (§ 106 Abs 3).
* Dass die vorläufige Bescheinigung als Eichschein gilt (§ 93 Abs 7), wird nicht gesondert gerechnet.
* @nicht-modelliert 10012703/p91/abs2: Verhältnis zum Maß- und Eichgesetz.
* @nicht-modelliert 10012703/p91/abs3: Anerkennung ausländischer Eichscheine nach zwischenstaatlichen Abkommen oder Gegenseitigkeit;
  `Eichfahrzeug.auslandEichscheinAnerkannt` ist Eingabe.
* @nicht-modelliert 10012703/p93/abs1: Antrag, Stellen und Kosten der Eichung.
* @nicht-modelliert 10012703/p93/abs2: Ausstellung befristeter Eichscheine und Verlängerung (Dauer nach Verordnung).
* @nicht-modelliert 10012703/p93/abs2a: Beschränkung der Ausstellung auf Fahrzeuge mit Registerbezug oder Inlandswohnsitz.
* @nicht-modelliert 10012703/p93/abs3: Zuteilung der Eichzeichen.
* @nicht-modelliert 10012703/p93/abs4: Eichverzeichnis.
* @nicht-modelliert 10012703/p93/abs5: Auskunft bei rechtlichem Interesse.
* @nicht-modelliert 10012703/p93/abs6: Zugang ausländischer Behörden.
* @nicht-modelliert 10012703/p93/abs8: Verordnungsermächtigung.
* @nicht-modelliert 10012703/p105/abs3: Vorlage ausländischer Unionszeugnisse bei der österreichischen Behörde.
* @nicht-modelliert 10012703/p105/abs4: Mitteilung der Änderung eines Unionszeugnisses an die ausstellende Behörde.
* @nicht-modelliert 10012703/p105/abs6: Mitteilung der Änderung einer Sportfahrzeug-Zulassung.
* @nicht-modelliert 10012703/p109/abs1: Zweck der Untersuchung.
* @nicht-modelliert 10012703/p109/abs2a: Uferstaatskontrolle bei Unionszeugnissen (Befugnis).
* @nicht-modelliert 10012703/p109/abs4: Vorschreibungen und Untersagung bei Mängeln (Ermessen).
* @nicht-modelliert 10012703/p109/abs7: Verordnungsermächtigung.
* @nicht-modelliert 10012703/p109/abs8: Verordnungsermächtigung.
* @nicht-modelliert 10012703/p109/abs9: Verbindlicherklärung von Normen.
* @nicht-modelliert 10012703/p109/abs10: Nachsicht von Verordnungsbestimmungen (Ermessen).
* Die Zeitabstände der wiederkehrenden Untersuchung (Verordnung) und die Untersuchungsstellen (§ 108).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91 Abs 1, 92, 93 Abs 7, 105, 109 Abs 2, 3, 5 und 6 SchFG | `eichschein_tragfaehigkeit`, `schfg_bescheinigung_grenzen`

namespace AustrianLawLean.SchFG.Untersuchung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Ab hier gilt die zitierte Fassung des § 91. -/
def gueltigAb91 : Datum := ⟨1997, 7, 1⟩

/-- Ab hier gilt die zitierte Fassung des § 92. -/
def gueltigAb92 : Datum := ⟨2005, 6, 10⟩

/-- Ab hier gilt die zitierte Fassung des § 93. -/
def gueltigAb93 : Datum := ⟨2025, 12, 13⟩

/-- Ab hier gilt die zitierte Fassung des § 105. -/
def gueltigAb105 : Datum := ⟨2018, 12, 1⟩

/-- Ab hier gilt die zitierte Fassung des § 109. -/
def gueltigAb109 : Datum := ⟨2025, 12, 13⟩

/-! ## Eichschein (§§ 91 und 92) -/

/-- Die Tatsachen zu einem Fahrzeug, die §§ 91 und 92 verlangen. -/
structure Eichfahrzeug where
  aufWasserstrasse : Bool
  dientGueterbefoerderung : Bool
  /-- Tragfähigkeit in Kilogramm. -/
  tragfaehigkeitKg : Nat
  schwimmendesGeraet : Bool
  /-- Mit Eichschein eines anderen Staates nach § 91 Abs 3, den Österreich anerkennt, im Ausland geeicht. -/
  auslandEichscheinAnerkannt : Bool
  /-- Fahrzeug der Schifffahrtsaufsicht, des öffentlichen Sicherheitsdienstes oder der Zollverwaltung (Z 4). -/
  aufsichtPolizeiZoll : Bool
  bundesheer : Bool
  oesterreichischesSeeschiff : Bool
  deriving DecidableEq, Repr

/-- § 92 Abs 1 SchFG: Nimmt eine der sechs Ziffern das Fahrzeug vom Eichschein aus?
@key 10012703/p92/abs1/z1
@key 10012703/p92/abs1/z2
@key 10012703/p92/abs1/z3
@key 10012703/p92/abs1/z4
@key 10012703/p92/abs1/z5
@key 10012703/p92/abs1/z6
@key 10012703/p92/abs1/satz1 -/
def ausgenommen (f : Eichfahrzeug) : Bool :=
  f.auslandEichscheinAnerkannt ||
  (f.dientGueterbefoerderung && decide (f.tragfaehigkeitKg ≤ 20000)) ||
  (!f.dientGueterbefoerderung && !f.schwimmendesGeraet) ||
  f.aufsichtPolizeiZoll || f.bundesheer || f.oesterreichischesSeeschiff

/-- § 91 Abs 1 mit § 92 Abs 1: Braucht der Einsatz des Fahrzeugs einen Eichschein? Außerhalb der Wasserstraßen nach § 91 nicht.
`none` vor der zitierten Fassung.
@key 10012703/p91/abs1 -/
def eichscheinErforderlich (stichtag : Datum) (f : Eichfahrzeug) : Option Bool :=
  if Datum.lt stichtag gueltigAb91 || Datum.lt stichtag gueltigAb92 then none
  else some (f.aufWasserstrasse && !ausgenommen f)

/-- Ein Güterschiff mit mehr als 20 t auf einer Wasserstraße, ohne Ausnahme. -/
def musterEichfahrzeug : Eichfahrzeug :=
  { aufWasserstrasse := true, dientGueterbefoerderung := true, tragfaehigkeitKg := 50000, schwimmendesGeraet := false,
    auslandEichscheinAnerkannt := false, aufsichtPolizeiZoll := false, bundesheer := false, oesterreichischesSeeschiff := false }

/-- § 92 Abs 1 Z 2 und 3: Bis 20 000 kg Tragfähigkeit ist das Güterschiff ausgenommen, mit einem Kilogramm mehr nicht; ein
Fahrzeug ohne Güterbeförderung ist ausgenommen, ein schwimmendes Gerät nicht. -/
theorem eichschein_tragfaehigkeit :
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with tragfaehigkeitKg := 20000 } = some false ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with tragfaehigkeitKg := 20001 } = some true ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with dientGueterbefoerderung := false } = some false ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩
      { musterEichfahrzeug with dientGueterbefoerderung := false, schwimmendesGeraet := true } = some true ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with aufWasserstrasse := false } = some false := by decide

/-- § 92 Abs 1 Z 1, 4 bis 6: Jede der übrigen Ausnahmen genügt allein. -/
theorem eichschein_weitere_ausnahmen :
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with auslandEichscheinAnerkannt := true } = some false ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with aufsichtPolizeiZoll := true } = some false ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with bundesheer := true } = some false ∧
    eichscheinErforderlich ⟨2026, 7, 1⟩ { musterEichfahrzeug with oesterreichischesSeeschiff := true } = some false := by decide

/-- § 92 Abs 2 SchFG: Ein nicht eichpflichtiges Fahrzeug kann auf Antrag geeicht werden (`ja`). Zu eichpflichtigen Fahrzeugen
sagt dieser Absatz nichts (`offen`; sie werden nach § 93 auf Antrag geeicht). `none` wie `eichscheinErforderlich`.
@key 10012703/p92/abs2 -/
def eichungNachAbs2 (stichtag : Datum) (f : Eichfahrzeug) : Option Wertung :=
  (eichscheinErforderlich stichtag f).map (fun pflichtig => if pflichtig then .offen else .ja)

/-- § 92 Abs 2: Beispiel zur freiwilligen Eichung. -/
example : eichungNachAbs2 ⟨2026, 7, 1⟩ { musterEichfahrzeug with tragfaehigkeitKg := 100 } = some .ja ∧
    eichungNachAbs2 ⟨2026, 7, 1⟩ musterEichfahrzeug = some .offen := by decide

/-! ## Vorläufige Bescheinigung (§ 93 Abs 7) -/

/-- § 93 Abs 7 SchFG: Gilt die vorläufige Bescheinigung am Stichtag? Sie ist befristet (`befristetBis`) und höchstens sechs
Monate ab der Ausstellung gültig. `none` vor der zitierten Fassung.
@key 10012703/p93/abs7 -/
def bescheinigungGilt (stichtag ausgestellt befristetBis : Datum) : Option Bool :=
  if Datum.lt ausgestellt gueltigAb93 then none
  else some (Datum.le ausgestellt stichtag && Datum.le stichtag befristetBis && Datum.le stichtag (ausgestellt.plusMonate 6))

/-- § 93 Abs 7: Die Sechsmonatsgrenze gilt auch, wenn die Bescheinigung länger befristet ist; die kürzere Befristung gilt. -/
theorem schfg_bescheinigung_grenzen :
    bescheinigungGilt ⟨2027, 1, 1⟩ ⟨2026, 7, 1⟩ ⟨2027, 12, 31⟩ = some true ∧
    bescheinigungGilt ⟨2027, 1, 2⟩ ⟨2026, 7, 1⟩ ⟨2027, 12, 31⟩ = some false ∧
    bescheinigungGilt ⟨2026, 9, 30⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 30⟩ = some true ∧
    bescheinigungGilt ⟨2026, 10, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 30⟩ = some false ∧
    bescheinigungGilt ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 30⟩ = some false := by decide

/-! ## Änderungen (§ 105) -/

/-- Die Änderungen, die § 105 Abs 1 nennt. -/
inductive Aenderung where
  | nameDesBerechtigten
  | hauptwohnsitzOderSitz
  | verfuegungsberechtigung
  /-- Wesentliche technische oder bauliche Änderung des Fahrzeugs. -/
  | technischBaulich
  | verwendungszweck
  | nameDesFahrzeugs
  /-- Jede andere Änderung, die § 105 Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 105 Abs 1 SchFG: Muss der Verfügungsberechtigte eines zugelassenen Fahrzeugs die Änderung unverzüglich anzeigen (mit
Nachweisen und Zulassung)? `none` vor der zitierten Fassung. Die Verletzung ist eine Verwaltungsübertretung (§ 114 Abs 2 Z 9,
Strafsatz in `SchFG/Strafen.lean`).
@key 10012703/p105/abs1 -/
def anzeigepflichtig (stichtag : Datum) : Aenderung → Option Bool :=
  fun a => if Datum.lt stichtag gueltigAb105 then none else some (decide (a ≠ .andere))

/-- § 105 Abs 1: Alle genannten Änderungen sind anzuzeigen, andere nach diesem Absatz nicht. -/
theorem schfg_anzeige_grenzen :
    anzeigepflichtig ⟨2026, 7, 1⟩ .nameDesBerechtigten = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .hauptwohnsitzOderSitz = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .verfuegungsberechtigung = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .technischBaulich = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .verwendungszweck = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .nameDesFahrzeugs = some true ∧
    anzeigepflichtig ⟨2026, 7, 1⟩ .andere = some false := by decide

/-- § 105 Abs 2 und 5 SchFG: Darf statt der ausstellenden Behörde eine andere zur Eintragung der Änderung oder zur Verlängerung
angegangen werden? Bei Unionszeugnissen jede zuständige Behörde eines Mitgliedstaates (Abs 2), bei Urkunden für Klein- und
Sportfahrzeuge die Behörde des ständigen Liegeplatzes (Abs 5); beides nie bei Änderung der Verfügungsberechtigung. Andere
Urkunden: `some false` (nach diesen Absätzen nicht). `none` vor der zitierten Fassung.
@key 10012703/p105/abs2
@key 10012703/p105/abs5 -/
def andereBehoerdeMoeglich (stichtag : Datum) (unionszeugnis kleinOderSport : Bool) (a : Aenderung) : Option Bool :=
  if Datum.lt stichtag gueltigAb105 then none
  else some ((unionszeugnis || kleinOderSport) && decide (a ≠ .verfuegungsberechtigung))

/-- § 105 Abs 2 und 5: Die Verfügungsberechtigung bleibt bei der ausstellenden Behörde; ohne Unionszeugnis und bei größeren
Fahrzeugen gibt es die Wahl nicht. -/
theorem andere_behoerde_grenzen :
    andereBehoerdeMoeglich ⟨2026, 7, 1⟩ true false .hauptwohnsitzOderSitz = some true ∧
    andereBehoerdeMoeglich ⟨2026, 7, 1⟩ false true .hauptwohnsitzOderSitz = some true ∧
    andereBehoerdeMoeglich ⟨2026, 7, 1⟩ true true .verfuegungsberechtigung = some false ∧
    andereBehoerdeMoeglich ⟨2026, 7, 1⟩ false false .hauptwohnsitzOderSitz = some false := by decide

/-! ## Untersuchung (§ 109) -/

/-- Die Untersuchungen des § 109 Abs 2. -/
inductive Untersuchung where
  | erst
  | wiederkehrend
  | sonder
  | vonAmtsWegen
  | freiwillig
  deriving DecidableEq, Repr

/-- Die Anlässe, die § 109 Abs 2 nennt. -/
inductive Anlass where
  /-- Vor der erstmaligen Zulassung (Z 1). -/
  | vorErstzulassung
  /-- Die durch Verordnung bestimmte Frist nach der Zulassung läuft ab (Z 2). -/
  | zeitabstand
  /-- Nach wesentlichen Havarien (Z 3). -/
  | wesentlicheHavarie
  /-- Nach Reparaturen oder Umbauten, die die Festigkeit oder wesentliche technische Merkmale ändern (Z 3). -/
  | umbauMitAenderung
  /-- Änderung des Verwendungszwecks oder der Gewässereinschränkung der Zulassung (Z 3). -/
  | zweckOderGewaesserAendert
  /-- Anordnung der Behörde bei Verdacht der Fahruntauglichkeit (Z 4). -/
  | verdacht
  /-- Antrag des Verfügungsberechtigten (Z 5). -/
  | antrag
  deriving DecidableEq, Repr

/-- § 109 Abs 2 SchFG: Welche Untersuchung ist aus diesem Anlass durchzuführen? `none` vor der zitierten Fassung.
@key 10012703/p109/abs2 -/
def untersuchungsart (stichtag : Datum) : Anlass → Option Untersuchung :=
  fun a => if Datum.lt stichtag gueltigAb109 then none else some (
    match a with
    | .vorErstzulassung => .erst
    | .zeitabstand => .wiederkehrend
    | .wesentlicheHavarie | .umbauMitAenderung | .zweckOderGewaesserAendert => .sonder
    | .verdacht => .vonAmtsWegen
    | .antrag => .freiwillig)

/-- § 109 Abs 2: Die fünf Arten und ihre Anlässe. -/
theorem untersuchungsarten :
    untersuchungsart ⟨2026, 7, 1⟩ .vorErstzulassung = some .erst ∧
    untersuchungsart ⟨2026, 7, 1⟩ .zeitabstand = some .wiederkehrend ∧
    untersuchungsart ⟨2026, 7, 1⟩ .wesentlicheHavarie = some .sonder ∧
    untersuchungsart ⟨2026, 7, 1⟩ .umbauMitAenderung = some .sonder ∧
    untersuchungsart ⟨2026, 7, 1⟩ .zweckOderGewaesserAendert = some .sonder ∧
    untersuchungsart ⟨2026, 7, 1⟩ .verdacht = some .vonAmtsWegen ∧
    untersuchungsart ⟨2026, 7, 1⟩ .antrag = some .freiwillig := by decide

/-- Ergebnis zur Frage, ob die Erstuntersuchung durch die Behörde gebraucht wird. -/
inductive Erstpflicht where
  /-- Die CE-Kennzeichnung ersetzt die Erstuntersuchung. -/
  | ersetztDurchCE
  /-- Für Bauteile außerhalb der Sportboot-Richtlinie bestimmt die Verordnung den Umfang. -/
  | teilweiseNachVerordnung
  | erforderlich
  deriving DecidableEq, Repr

/-- § 109 Abs 3 SchFG: Ersetzt die CE-Kennzeichnung die Erstuntersuchung? Nur bei Sportfahrzeugen mit CE-Kennzeichnung nach der
Sportboot-Richtlinie; sicherheitsrelevante Bauteile außerhalb der Richtlinie bleiben Sache der Verordnung. `none` vor der
zitierten Fassung.
@key 10012703/p109/abs3 -/
def erstuntersuchung (stichtag : Datum) (sportfahrzeug ceKennzeichnung bauteileAusserhalbRichtlinie : Bool) : Option Erstpflicht :=
  if Datum.lt stichtag gueltigAb109 then none
  else some (
    if sportfahrzeug && ceKennzeichnung then
      (if bauteileAusserhalbRichtlinie then .teilweiseNachVerordnung else .ersetztDurchCE)
    else .erforderlich)

/-- § 109 Abs 3: Die CE-Kennzeichnung hilft nur Sportfahrzeugen. -/
theorem ce_ersetzt :
    erstuntersuchung ⟨2026, 7, 1⟩ true true false = some .ersetztDurchCE ∧
    erstuntersuchung ⟨2026, 7, 1⟩ true true true = some .teilweiseNachVerordnung ∧
    erstuntersuchung ⟨2026, 7, 1⟩ true false false = some .erforderlich ∧
    erstuntersuchung ⟨2026, 7, 1⟩ false true false = some .erforderlich := by decide

/-- § 109 Abs 5 SchFG: Ist die Fahrtauglichkeit nicht wiederherstellbar, ist die Zulassung zu widerrufen oder, bei nicht
zulassungspflichtigen Fahrzeugen, die Verwendung auf Dauer zu verbieten. -/
inductive Folge where
  | zulassungWiderrufen
  | verwendungVerboten
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 109 Abs 5 SchFG: Die Folge nach der Wertung, ob eine Wiederherstellung möglich ist. `none` vor der zitierten Fassung.
@key 10012703/p109/abs5 -/
def folgeUntauglich (stichtag : Datum) (wiederherstellbar : Wertung) (zulassungspflichtig : Bool) : Option Folge :=
  if Datum.lt stichtag gueltigAb109 then none
  else some (match wiederherstellbar with
    | .ja => .keine
    | .offen => .offen
    | .nein => if zulassungspflichtig then .zulassungWiderrufen else .verwendungVerboten)

/-- § 109 Abs 5: Beide Folgen, die keine und die offene. -/
theorem folgen_untauglich :
    folgeUntauglich ⟨2026, 7, 1⟩ .nein true = some .zulassungWiderrufen ∧
    folgeUntauglich ⟨2026, 7, 1⟩ .nein false = some .verwendungVerboten ∧
    folgeUntauglich ⟨2026, 7, 1⟩ .ja true = some .keine ∧
    folgeUntauglich ⟨2026, 7, 1⟩ .offen true = some .offen := by decide

/-- § 109 Abs 6 SchFG: Darf die Untersuchung unterbleiben? Wird eine neuerliche Zulassung innerhalb des Zeitabstandes für die
Nachuntersuchung beantragt, kann sie unterbleiben (Befugnis, kein Anspruch). `zeitabstandEndet` ist der nach der Verordnung
bestimmte letzte Tag; ist er ein Samstag, Sonntag oder Feiertag, bleibt der folgende Werktag offen (ob das Ende rückt, sagt der
Text nicht). `.offen`: möglich; `.nein`: nach diesem Absatz nicht. `none` vor der zitierten Fassung.
@key 10012703/p109/abs6 -/
def unterbleibenDarf (antragstag zeitabstandEndet : Datum) : Option Wertung :=
  if Datum.lt antragstag gueltigAb109 then none
  else some (if (Regel.avg33.ende {} zeitabstandEndet.toTag).rechtzeitig antragstag.toTag != .nein then .offen else .nein)

/-- § 109 Abs 6: Am letzten Tag des Zeitabstands darf die Behörde noch absehen, am Tag danach nach diesem Absatz nicht. -/
theorem unterbleiben_grenzen :
    unterbleibenDarf ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ = some .offen ∧
    unterbleibenDarf ⟨2026, 10, 1⟩ ⟨2026, 9, 30⟩ = some .nein ∧
    unterbleibenDarf ⟨2026, 10, 5⟩ ⟨2026, 10, 3⟩ = some .offen ∧
    unterbleibenDarf ⟨2026, 10, 6⟩ ⟨2026, 10, 3⟩ = some .nein := by decide

end AustrianLawLean.SchFG.Untersuchung
