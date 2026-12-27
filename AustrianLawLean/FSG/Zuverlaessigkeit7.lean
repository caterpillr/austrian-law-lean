import AustrianLawLean.FSG.Vormerksystem
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verkehrszuverlässigkeit: die bestimmten Tatsachen (§ 7 FSG)

Wann gilt jemand nicht als verkehrszuverlässig? Drei Stufen, die man nicht vermengen darf: eine bestimmte Tatsache steht fest (Abs 3), sie wird gewertet (Abs 4), und erst daraus folgt, was die Behörde
annehmen muss (Abs 1). Die Dauer einer Entziehung steht in `FSG/Entziehung`.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 7 (`NOR40236370`) FSG (in Kraft seit 1. September 2021), Gesetzesnummer `10012723`. `bestimmteTatsache` antwortet für Taten davor
`offen`, außer die Tat ist nach Abs 5 ohnehin keine bestimmte Tatsache mehr. Am selben Tag der Tat hängen auch Z 3 (in der heutigen Fassung seit 1. September 2021), die §§ 278b bis 278g in Z 10 (seit 1. August 2021) und die
Verständigung nach Abs 7 (seit 1. September 2019). Die übrigen Funktionen geben die gelesene Fassung wieder; für frühere Zeiten sagt das Modell nichts.

§ 7 Abs 1 FSG: „Als verkehrszuverlässig gilt eine Person, wenn nicht auf Grund erwiesener bestimmter Tatsachen (Abs. 3) und ihrer Wertung (Abs. 4) angenommen werden muss, dass sie wegen ihrer
Sinnesart beim Lenken von Kraftfahrzeugen 1. die Verkehrssicherheit insbesondere durch rücksichtsloses Verhalten im Straßenverkehr oder durch Trunkenheit oder einen durch Suchtmittel oder durch
Medikamente beeinträchtigten Zustand gefährden wird, oder 2. sich wegen der erleichternden Umstände, die beim Lenken von Kraftfahrzeugen gegeben sind, sonstiger schwerer strafbarer Handlungen
schuldig machen wird.“

§ 7 Abs 3 FSG (Auszug): „Als bestimmte Tatsache im Sinn des Abs. 1 hat insbesondere zu gelten, wenn jemand: 1. ein Kraftfahrzeug gelenkt oder in Betrieb genommen und hiebei eine Übertretung gemäß
§ 99 Abs. 1 bis 1b StVO 1960 begangen hat […] 3. als Lenker eines Kraftfahrzeuges durch Übertretung von Verkehrsvorschriften ein Verhalten setzt, das an sich geeignet ist, besonders gefährliche
Verhältnisse herbeizuführen, oder mit besonderer Rücksichtslosigkeit gegen die für das Lenken eines Kraftfahrzeuges maßgebenden Verkehrsvorschriften verstoßen hat […] 4. die jeweils zulässige
Höchstgeschwindigkeit im Ortsgebiet um mehr als 40 km/h oder außerhalb des Ortsgebiets um mehr als 50 km/h überschritten hat und diese Überschreitung mit einem technischen Hilfsmittel festgestellt
wurde; 5. es unterlassen hat, nach einem durch das Lenken eines Kraftfahrzeuges selbst verursachten Verkehrsunfall, bei dem eine Person verletzt wurde, sofort anzuhalten oder erforderliche Hilfe zu
leisten oder herbeizuholen; 6. ein Kraftfahrzeug lenkt; a) trotz entzogener Lenkberechtigung oder Lenkverbotes oder trotz vorläufig abgenommenen Führerscheines oder b) wiederholt ohne entsprechende
Lenkberechtigung für die betreffende Klasse; […] 12. die Auflage ärztlicher Kontrolluntersuchungen als Lenker eines Kraftfahrzeuges nicht eingehalten hat; 13. sonstige vorgeschriebene Auflagen als
Lenker eines Kraftfahrzeuges wiederholt nicht eingehalten hat; 14. wegen eines Deliktes gemäß § 30a Abs. 2 rechtskräftig bestraft wird und bereits zwei oder mehrere zu berücksichtigende Eintragungen
(§ 30a Abs. 4) vorgemerkt sind […]“

§ 7 Abs 4 FSG: „Für die Wertung der in Abs. 1 genannten und in Abs. 3 beispielsweise angeführten Tatsachen sind deren Verwerflichkeit, die Gefährlichkeit der Verhältnisse, unter denen sie begangen
wurden, die seither verstrichene Zeit und das Verhalten während dieser Zeit maßgebend, wobei bei den in Abs. 3 Z 14 und 15 genannten bestimmten Tatsachen die seither verstrichene Zeit und das
Verhalten während dieser Zeit nicht zu berücksichtigen ist.“

§ 7 Abs 5 FSG: „Strafbare Handlungen gelten jedoch dann nicht als bestimmte Tatsachen im Sinne des Abs. 1, wenn die strafbare Handlung vor mehr als fünf Jahren begangen wurde. Für die Frage der
Wertung bestimmter Tatsachen gemäß Abs. 3 sind jedoch strafbare Handlungen auch dann heranzuziehen, wenn sie vor mehr als fünf Jahren begangen wurden.“

§ 7 Abs 6 FSG: „Für die Beurteilung, ob eine strafbare Handlung gemäß Abs. 3 Z 6 lit. b, 7, 9 letzter Fall oder 13 wiederholt begangen wurde, sind vorher begangene Handlungen der gleichen Art selbst
dann heranzuziehen, wenn sie bereits einmal zur Begründung des Mangels der Verkehrszuverlässigkeit herangezogen worden sind, es sei denn, die zuletzt begangene Tat liegt länger als zehn Jahre
zurück. Die Auflage der ärztlichen Kontrolluntersuchungen gemäß Abs. 3 Z 12 gilt als nicht eingehalten, wenn der Befund oder das ärztliche Gutachten nicht innerhalb einer Woche nach Ablauf der
festgesetzten Frist der Behörde vorgelegt wird.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze zu § 7 FSG (Abs 5 147 Treffer, Z 3 75, Z 5 23, Z 6 13, Abs 6 4, Z 9 4 am 27. Dezember 2026; gelesen, was hier zitiert ist). VfGH „FührerscheinG §7“ 7 Treffer.

* **VwGH Ra 2025/11/0136** (28. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110136.L01`): Die Aufzählung in Z 3 ist »lediglich eine demonstrative«. Darum ist im Modell ein nicht aufgezähltes Verhalten nie ein `nein` der
  ganzen Frage.
* **VwGH Ra 2023/11/0128** (14. Oktober 2025, `ECLI:AT:VWGH:2025:RA2023110128.L02`): Unabdingbare Voraussetzung der Z 3 ist »die "Übertretung von Verkehrsvorschriften"«.
* **VwGH Ra 2024/11/0204** (11. Juli 2025, `ECLI:AT:VWGH:2025:RA2024110204.L03`): Das Fahren gegen die Fahrtrichtung auf anderen Straßen mit baulich getrennten Richtungsfahrbahnen ist »grundsätzlich mit der
  Gefährlichkeit eines solchen Verhaltens auf Autobahnen vergleichbar«. Im Modell Teil der offenen Würdigung, nicht von lit e.
* **VwGH Ro 2025/11/0005** (16. Dezember 2025, `ECLI:AT:VWGH:2025:RO2025110005.J02`): Wird der Mandatsbescheid später nur für die Zukunft aufgehoben, ändert das an Z 6 lit a nichts.
* **VwGH 2011/11/0016** (23. Mai 2013, `ECLI:AT:VWGH:2013:2011110016.X01`): Wurde die Entziehung für den Zeitraum des Lenkens aufgehoben, ist eine Bestrafung wegen des Lenkens ohne Berechtigung
  rechtswidrig. Deshalb verlangt `z6a` eine aufrechte Maßnahme.
* **VwGH Ro 2024/11/0011** (11. November 2025, `ECLI:AT:VWGH:2025:RO2024110011.J04`): Von der Wochenfrist des Abs 6 Satz 2 gibt es keine Ausnahmen für bestimmte Konstellationen.
* **VwGH Ra 2021/11/0059** (17. März 2022, `ECLI:AT:VWGH:2022:RA2021110059.L06`): Ein Alkoholdelikt, das mehr als fünf Jahre zurückliegt, hat in der Wertung nicht mehr dasselbe Gewicht wie ein
  rezentes; mehrere Delikte zählen aber zu Lasten.
* **VwGH Ra 2022/11/0171** (9. April 2024, `ECLI:AT:VWGH:2024:RA2022110171.L01`): Wertung und Prognose sind im Einzelfall vorzunehmen, nicht schematisch übertragbar.

## Befunde

**Befund:** Die Liste des Abs 3 ist nicht abschließend. Wer in keiner Ziffer vorkommt, ist damit nicht schon verkehrszuverlässig.

**Befund:** Für die fünf Jahre des Abs 5 zählt nur die Tat als bestimmte Tatsache nicht mehr; in die Wertung darf sie weiter eingehen.

## Annahmen

* **Lesart** zu Z 5: Wer weder anhält noch hilft, erfüllt die Ziffer; wer beides tut, nicht. Wird nur eines unterlassen, bleibt es offen.
* **Lesart** zu Abs 6 Satz 1: „die zuletzt begangene Tat“ kann die jüngste überhaupt (also die neue) oder die jüngste frühere sein. Nur wo beide Lesarten dasselbe ergeben, antwortet das Modell.
* **Lesart** zu Z 8: „§§ 201 bis 207“ umfasst die eingeschobenen Paragraphen dazwischen; ob §§ 207a, 207b dazugehören, bleibt offen.
* Frühere Taten nach Abs 6 sind nur solche, die vor der neuen begangen wurden; eine am selben Tag lässt es offen, ebenso eine neue Tat, die nach dem Tag der Beurteilung liegt.
* Welche Tat eine „strafbare Handlung“ im Sinne des Abs 5 ist (auch eine Verwaltungsübertretung), ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10012723/p7/abs2: Auslandstaten sind nach inländischem Recht zu beurteilen; die Eingaben der Ziffern sind diese inländische Beurteilung.
* @nicht-modelliert 10012723/p7/abs5/satz2: Ältere Taten bleiben für die Wertung beachtlich; die Wertung selbst ist Eingabe.
* @nicht-modelliert 10012723/p7/abs8: Zuständig für die Beurteilung ist die verfahrensführende Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 FSG (bestimmte Tatsachen Z 1 bis 15, fünf Jahre, Wiederholung, Kontrollbefund, Verständigung) | `fsg_tempo_grenzen`, `fsg_abs5_fuenf_jahre`, `fsg_wiederholt_reihenfolge`, `fsg_kontrollbefund_grenzen`, `fsg_nicht_aufgezaehlt_offen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Zuverlaessigkeit7

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- § 7 Abs 1: Verkehrszuverlässig ist, wem nicht wegen erwiesener bestimmter Tatsachen und ihrer Wertung eine Gefährdung der Verkehrssicherheit oder schwere strafbare Handlungen zugetraut werden
    müssen.

* @key 10012723/p7/abs1/satz1
* @key 10012723/p7/abs1/z1
* @key 10012723/p7/abs1/z2 -/
def verkehrszuverlaessig (tatsacheErwiesen gefaehrdung schwereStraftaten : Wertung) : Wertung :=
  nicht (und tatsacheErwiesen (oder gefaehrdung schwereStraftaten))

/-- § 7 Abs 3 Z 1: gelenkt oder in Betrieb genommen und dabei eine Übertretung nach § 99 Abs 1 bis 1b StVO begangen.

* @key 10012723/p7/abs3/z1 -/
def z1 (lenktOderNimmtInBetrieb uebertretung99 : Bool) : Bool := lenktOderNimmtInBetrieb && uebertretung99

/-- § 7 Abs 3 Z 2: beeinträchtigt gelenkt, dabei ein gerichtlich strafbarer Tatbestand, deshalb keine Verwaltungsstrafe (§ 99 Abs 6 lit c StVO).

* @key 10012723/p7/abs3/z2 -/
def z2 (lenktBeeintraechtigt gerichtlichStrafbar nachStVOSubsidiaer : Bool) : Bool := lenktBeeintraechtigt && gerichtlichStrafbar && nachStVOSubsidiaer

/-- Umstände für § 7 Abs 3 Z 3. -/
structure Fahrverhalten where
  /-- Als Lenker eine Verkehrsvorschrift übertreten. -/
  uebertretung : Bool
  /-- Überschreitung der zulässigen Geschwindigkeit in km/h. -/
  ueberKmh : Nat
  ortsgebiet : Bool
  /-- Vor Schule, Kindergarten oder Ähnlichem, auf Schutzweg oder Radfahrerüberfahrt. -/
  anSensiblerStelle : Bool
  /-- War die Überschreitung dort erheblich? -/
  erheblich : Wertung
  /-- Zeitlicher Abstand zum Vordermann in Millisekunden. -/
  abstandMs : Nat
  mitMessgeraet : Bool
  imUeberholverbot : Bool
  /-- Besonders schlechte oder bei weitem nicht ausreichende Sicht. -/
  sichtSchlecht : Wertung
  strassenrennen : Bool
  geisterfahrtAutobahn : Bool
  /-- Sonst geeignet, besonders gefährliche Verhältnisse herbeizuführen, oder besonders rücksichtslos. -/
  sonstGefaehrlich : Wertung

/-- § 7 Abs 3 Z 3 lit a: erheblich zu schnell an sensiblen Stellen, jedenfalls mehr als 80 km/h im Ortsgebiet oder 90 km/h außerhalb.

* @key 10012723/p7/abs3/z3/lita -/
def z3a (tat : Datum) (v : Fahrverhalten) : Wertung :=
  FSG.Stichtag.seit ⟨2021, 9, 1⟩ tat
    (oder (und (ofBool (v.anSensiblerStelle && 0 < v.ueberKmh)) v.erheblich) (ofBool (if v.ortsgebiet then 80 < v.ueberKmh else 90 < v.ueberKmh)))

/-- § 7 Abs 3 Z 3 lit b: weniger als 0,2 Sekunden Abstand, mit technischem Messgerät festgestellt.

* @key 10012723/p7/abs3/z3/litb -/
def z3b (v : Fahrverhalten) : Bool := v.abstandMs < 200 && v.mitMessgeraet

/-- § 7 Abs 3 Z 3 lit c: Überholverbot übertreten bei besonders schlechter Sicht.

* @key 10012723/p7/abs3/z3/litc -/
def z3c (v : Fahrverhalten) : Wertung := und (ofBool v.imUeberholverbot) v.sichtSchlecht

/-- § 7 Abs 3 Z 3 lit d: Beteiligung an einem unerlaubten Straßenrennen.

* @key 10012723/p7/abs3/z3/litd -/
def z3d (tat : Datum) (v : Fahrverhalten) : Wertung := FSG.Stichtag.seit ⟨2021, 9, 1⟩ tat (ofBool v.strassenrennen)

/-- § 7 Abs 3 Z 3 lit e: gegen die Fahrtrichtung auf der Autobahn.

* @key 10012723/p7/abs3/z3/lite -/
def z3e (v : Fahrverhalten) : Bool := v.geisterfahrtAutobahn

/-- § 7 Abs 3 Z 3: Die Übertretung ist Voraussetzung; dazu genügt jeder der Fälle oder ein anderes besonders gefährliches oder rücksichtsloses Verhalten.

* @key 10012723/p7/abs3/z3/satz1 -/
def z3 (tat : Datum) (v : Fahrverhalten) : Wertung :=
  FSG.Stichtag.seit ⟨2021, 9, 1⟩ tat
    (und (ofBool v.uebertretung) (oder (z3a tat v) (oder (ofBool (z3b v)) (oder (z3c v) (oder (z3d tat v) (oder (ofBool (z3e v)) v.sonstGefaehrlich))))))

/-- § 7 Abs 3 Z 4: mehr als 40 km/h im Ortsgebiet oder 50 km/h außerhalb, mit technischem Hilfsmittel festgestellt.

* @key 10012723/p7/abs3/z4 -/
def z4 (ueberKmh : Nat) (ortsgebiet technischFestgestellt : Bool) : Bool :=
  technischFestgestellt && (if ortsgebiet then 40 < ueberKmh else 50 < ueberKmh)

/-- § 7 Abs 3 Z 5: nach einem selbst verursachten Unfall mit Verletzten nicht sofort angehalten oder nicht geholfen.

* @key 10012723/p7/abs3/z5 -/
def z5 (selbstVerursacht personVerletzt sofortAngehalten geholfen : Bool) : Wertung :=
  if !(selbstVerursacht && personVerletzt) then .nein
  else if sofortAngehalten && geholfen then .nein
  else if !sofortAngehalten && !geholfen then .ja
  else .offen

/-- § 7 Abs 3 Z 6 lit a: trotz aufrechter Entziehung, Lenkverbot oder vorläufiger Abnahme gelenkt.

* @key 10012723/p7/abs3/z6/satz1
* @key 10012723/p7/abs3/z6/lita -/
def z6a (lenkt entzogen lenkverbot abgenommen : Bool) : Bool := lenkt && (entzogen || lenkverbot || abgenommen)

/-- § 7 Abs 3 Z 6 lit b: wiederholt ohne Lenkberechtigung für die Klasse gelenkt (`wiederholt` nach Abs 6).

* @key 10012723/p7/abs3/z6/litb -/
def z6b (lenktOhneKlasse : Bool) (wiederholt : Wertung) : Wertung := und (ofBool lenktOhneKlasse) wiederholt

/-- § 7 Abs 3 Z 7: wiederholt im die Zurechnungsfähigkeit ausschließenden Rausch eine strafbare Handlung.

* @key 10012723/p7/abs3/z7 -/
def z7 (tatImRausch : Bool) (wiederholt : Wertung) : Wertung := und (ofBool tatImRausch) wiederholt

/-- Ein Paragraph des StGB, mit dem Buchstaben eines eingeschobenen Paragraphen. -/
structure Paragraf where
  nummer : Nat
  buchstabe : Option Char
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 8: §§ 201 bis 207 oder 217 StGB.

* @key 10012723/p7/abs3/z8 -/
def z8 (p : Paragraf) : Wertung :=
  if 201 ≤ p.nummer && p.nummer < 207 then .ja
  else if p.nummer == 207 then (if p.buchstabe.isNone then .ja else .offen)
  else ofBool (p.nummer == 217 && p.buchstabe.isNone)

/-- § 7 Abs 3 Z 9: §§ 75, 76, 84 bis 87 StGB, oder wiederholt § 83 StGB.

* @key 10012723/p7/abs3/z9 -/
def z9 (p : Paragraf) (wiederholt : Wertung) : Wertung :=
  if p.buchstabe.isSome then .nein
  else if p.nummer == 83 then wiederholt
  else ofBool ([75, 76, 84, 85, 86, 87].contains p.nummer)

/-- § 7 Abs 3 Z 10: §§ 102, 131, 142, 143 oder 278b bis 278g StGB.

* @key 10012723/p7/abs3/z10 -/
def z10 (tat : Datum) (p : Paragraf) : Wertung :=
  match p.buchstabe with
  | none => ofBool ([102, 131, 142, 143].contains p.nummer)
  | some c =>
    if p.nummer == 278 && ['b', 'c', 'd', 'e', 'f', 'g'].contains c then FSG.Stichtag.seit ⟨2021, 8, 1⟩ tat .ja else .nein

/-- § 7 Abs 3 Z 11: § 28a oder § 31a Abs 2 bis 4 Suchtmittelgesetz (Paragraph, Buchstabe, Absatz).

* @key 10012723/p7/abs3/z11 -/
def z11 (p : Paragraf) (absatz : Nat) : Bool :=
  p == ⟨28, some 'a'⟩ || (p == ⟨31, some 'a'⟩ && 2 ≤ absatz && absatz ≤ 4)

/-- § 7 Abs 6 Satz 2: Kalender für die Woche nach Ablauf der Frist; ob sich ihr Ende über Wochenende und Feiertage verschiebt, bleibt offen. -/
def befundRechtzeitig (fristEnde tag : Datum) : Wertung :=
  Grundlagen.MaterielleFrist.inFristVerschiebungOffen (Grundlagen.Fristende.argKalender) (Datum.plusTage fristEnde 7) tag

/-- § 7 Abs 3 Z 12 mit Abs 6 Satz 2: Die Auflage der Kontrolluntersuchung gilt als nicht eingehalten, wenn der Befund nicht binnen einer Woche nach Fristablauf vorliegt (`vorgelegt`: Tag der Vorlage,
    sonst zählt der Tag der Beurteilung `heute`).

* @key 10012723/p7/abs3/z12
* @key 10012723/p7/abs6/satz2 -/
def z12 (alsLenker : Bool) (fristEnde : Datum) (vorgelegt : Option Datum) (heute : Datum) : Wertung :=
  und (ofBool alsLenker) (nicht (befundRechtzeitig fristEnde (vorgelegt.getD heute)))

/-- § 7 Abs 3 Z 13: sonstige Auflagen wiederholt nicht eingehalten.

* @key 10012723/p7/abs3/z13 -/
def z13 (alsLenkerNichtEingehalten : Bool) (wiederholt : Wertung) : Wertung := und (ofBool alsLenkerNichtEingehalten) wiederholt

/-- § 7 Abs 3 Z 14 und 15: aus dem Vormerkregister (`FSG.Vormerksystem.bestimmteTatsacheW`).

* @key 10012723/p7/abs3/z14
* @key 10012723/p7/abs3/z15 -/
def z14oder15 (r : Vormerksystem.Register) (d : Vormerksystem.NeuesDelikt) : Wertung := Vormerksystem.bestimmteTatsacheW r d

/-- § 7 Abs 5 Satz 1 mit Abs 3: Ist die erfüllte Ziffer (`erfuellt`) eine bestimmte Tatsache? Eine strafbare Handlung von vor mehr als fünf Jahren nicht; vor dem 1. 9. 2021 sonst offen. Die Liste ist
    beispielhaft („insbesondere“): Trifft keine Ziffer zu, bleibt es offen.

* @key 10012723/p7/abs3/satz1
* @key 10012723/p7/abs5/satz1 -/
def bestimmteTatsache (erfuellt : Wertung) (strafbareHandlung : Bool) (tat heute : Datum) : Wertung :=
  if strafbareHandlung && Datum.lt (Datum.plusJahre tat 5) heute then .nein
  else FSG.Stichtag.seit ⟨2021, 9, 1⟩ tat (match erfuellt with | .ja => .ja | _ => .offen)

/-- § 7 Abs 4: Zählen die seither verstrichene Zeit und das Verhalten? Nicht bei den Vormerkdelikten der Z 14 und 15.

* @key 10012723/p7/abs4 -/
def zeitUndVerhaltenZaehlen (vormerkTatsache : Bool) : Bool := !vormerkTatsache

/-- § 7 Abs 6 Satz 1: Wurde wiederholt begangen? Vor der neuen begangene Taten gleicher Art (`fruehere`, Reihenfolge egal) zählen, außer die zuletzt begangene Tat liegt mehr als zehn Jahre zurück; welche das ist,
    ist nicht klar. Liegt die neue Tat nach dem Tag der Beurteilung oder ist eine andere nur vom selben Tag, ist es `offen`.

* @key 10012723/p7/abs6/satz1 -/
def wiederholt (fruehere : List Datum) (neu heute : Datum) : Wertung :=
  let vorher := fruehere.filter (fun d => Datum.lt d neu)
  if Datum.lt heute neu then .offen
  else if vorher.isEmpty then (if fruehere.any (fun d => d == neu) then .offen else .nein)
  else
    let innerhalb := fun d => !Datum.lt (Datum.plusJahre d 10) heute
    let lesartNeu := innerhalb neu
    let lesartFrueher := vorher.any innerhalb
    if lesartNeu == lesartFrueher then ofBool lesartNeu else .offen

/-- § 7 Abs 7 Satz 1 und 2: Bei den Z 1 bis 13 verständigt die Behörde des Tatorts die Wohnsitzbehörde, die ins Führerscheinregister einträgt. Vor dem 1. September 2019 (Tag der Tat) `offen`.

* @key 10012723/p7/abs7/satz1
* @key 10012723/p7/abs7/satz2 -/
def verstaendigungNoetig (tat : Datum) (ziffer : Nat) : Wertung := FSG.Stichtag.seit ⟨2019, 9, 1⟩ tat (ofBool (1 ≤ ziffer && ziffer ≤ 13))

/-- § 7 Abs 7 Satz 3: Eine zu Unrecht erfolgte Eintragung ist zu löschen.

* @key 10012723/p7/abs7/satz3 -/
def eintragungBleibt (tat : Datum) (zuUnrecht : Wertung) : Wertung := FSG.Stichtag.seit ⟨2019, 9, 1⟩ tat (nicht zuUnrecht)

/-- § 7 Abs 7 Satz 4: Für jede einzelne angezeigte Tat verständigen? Bei Z 6 lit b, 7, 9 (§ 83 StGB) und 13. `litBoder83`: bei Z 6 die lit b, bei Z 9 eine Tat nach § 83.

* @key 10012723/p7/abs7/satz4 -/
def jedeEinzelneTat (tat : Datum) (ziffer : Nat) (litBoder83 : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tat (ofBool (ziffer == 7 || ziffer == 13 || ((ziffer == 6 || ziffer == 9) && litBoder83)))

/-- Zuverlässig bleibt, wem keine Tatsache nachgewiesen ist oder wem weder Gefährdung noch schwere Straftaten zuzutrauen sind. -/
theorem fsg_zuverlaessig_faelle :
    verkehrszuverlaessig .nein .ja .ja = .ja ∧ verkehrszuverlaessig .ja .nein .nein = .ja ∧ verkehrszuverlaessig .ja .ja .nein = .nein ∧
    verkehrszuverlaessig .ja .nein .ja = .nein ∧ verkehrszuverlaessig .ja .offen .nein = .offen := by
  decide

/-- Z 1 und Z 2 brauchen jedes Merkmal. -/
theorem fsg_z1_z2 :
    z1 true true = true ∧ z1 false true = false ∧ z1 true false = false ∧
    z2 true true true = true ∧ z2 false true true = false ∧ z2 true false true = false ∧ z2 true true false = false := by
  decide

/-- Ein Lenker im Ortsgebiet ohne sonstige Umstände, mit `kmh` zu viel. -/
def nurTempo (kmh : Nat) (ortsgebiet uebertretung : Bool) : Fahrverhalten :=
  ⟨uebertretung, kmh, ortsgebiet, false, .nein, 1000, false, false, .nein, false, false, .nein⟩

/-- Tempo: Z 4 ab 41 km/h (Ortsgebiet) und 51 km/h (außerhalb) mit Messgerät; Z 3 lit a jedenfalls ab 81 und 91; ohne Übertretung nie Z 3. -/
theorem fsg_tempo_grenzen :
    z4 40 true true = false ∧ z4 41 true true = true ∧ z4 50 false true = false ∧ z4 51 false true = true ∧ z4 80 true false = false ∧
    z3 ⟨2026, 1, 1⟩ (nurTempo 80 true true) = .nein ∧ z3 ⟨2026, 1, 1⟩ (nurTempo 81 true true) = .ja ∧
    z3 ⟨2026, 1, 1⟩ (nurTempo 90 false true) = .nein ∧ z3 ⟨2026, 1, 1⟩ (nurTempo 91 false true) = .ja ∧ z3 ⟨2026, 1, 1⟩ (nurTempo 91 false false) = .nein := by
  decide

/-- Abstand: erst unter 0,2 Sekunden und nur mit Messgerät; jeder andere Fall der Z 3 genügt für sich. -/
theorem fsg_z3_faelle :
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with abstandMs := 199, mitMessgeraet := true } = .ja ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with abstandMs := 200, mitMessgeraet := true } = .nein ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with abstandMs := 100 } = .nein ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with imUeberholverbot := true, sichtSchlecht := .ja } = .ja ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with strassenrennen := true } = .ja ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 0 false true with geisterfahrtAutobahn := true } = .ja ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 20 true true with anSensiblerStelle := true, erheblich := .ja } = .ja ∧
    z3 ⟨2026, 1, 1⟩ { nurTempo 20 true true with sonstGefaehrlich := .offen } = .offen := by
  decide

/-- Fahrerflucht und Lenken trotz Entziehung. -/
theorem fsg_z5_z6 :
    z5 true true false false = .ja ∧ z5 true true true true = .nein ∧ z5 true true true false = .offen ∧ z5 false true false false = .nein ∧
    z5 true false false false = .nein ∧ z6a true true false false = true ∧ z6a true false true false = true ∧ z6a true false false true = true ∧
    z6a false true true true = false ∧ z6a true false false false = false ∧ z6b true .ja = .ja ∧ z6b true .nein = .nein ∧ z7 true .ja = .ja ∧
    z13 true .offen = .offen := by
  decide

/-- Die Kataloge des Strafgesetzbuches und des Suchtmittelgesetzes an ihren Rändern. -/
theorem fsg_delikte :
    z8 ⟨201, none⟩ = .ja ∧ z8 ⟨205, some 'a'⟩ = .ja ∧ z8 ⟨207, none⟩ = .ja ∧ z8 ⟨207, some 'a'⟩ = .offen ∧ z8 ⟨217, none⟩ = .ja ∧ z8 ⟨208, none⟩ = .nein ∧
    z9 ⟨75, none⟩ .nein = .ja ∧ z9 ⟨87, none⟩ .nein = .ja ∧ z9 ⟨83, none⟩ .nein = .nein ∧ z9 ⟨83, none⟩ .ja = .ja ∧ z9 ⟨88, none⟩ .ja = .nein ∧
    z10 ⟨2026, 1, 1⟩ ⟨142, none⟩ = .ja ∧ z10 ⟨2026, 1, 1⟩ ⟨278, some 'b'⟩ = .ja ∧ z10 ⟨2026, 1, 1⟩ ⟨278, some 'a'⟩ = .nein ∧ z10 ⟨2026, 1, 1⟩ ⟨278, none⟩ = .nein ∧
    z11 ⟨28, some 'a'⟩ 1 = true ∧ z11 ⟨28, none⟩ 1 = false ∧ z11 ⟨31, some 'a'⟩ 1 = false ∧ z11 ⟨31, some 'a'⟩ 4 = true ∧ z11 ⟨31, some 'a'⟩ 5 = false := by
  decide

/-- Mehr als fünf Jahre alt ist eine strafbare Handlung keine bestimmte Tatsache mehr, genau fünf Jahre schon noch. -/
theorem fsg_abs5_fuenf_jahre :
    bestimmteTatsache .ja true ⟨2021, 12, 27⟩ ⟨2026, 12, 27⟩ = .ja ∧ bestimmteTatsache .ja true ⟨2021, 12, 26⟩ ⟨2026, 12, 27⟩ = .nein ∧
    bestimmteTatsache .ja true ⟨2021, 8, 31⟩ ⟨2026, 8, 31⟩ = .offen ∧ bestimmteTatsache .ja false ⟨2021, 8, 31⟩ ⟨2026, 12, 27⟩ = .offen := by
  decide

/-- Was in keiner Ziffer steht, bleibt offen, nie `nein`. -/
theorem fsg_nicht_aufgezaehlt_offen :
    bestimmteTatsache .nein true ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen ∧ bestimmteTatsache .offen false ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-- Wiederholung: Die Reihenfolge der früheren Taten ist egal; liegt nur nach einer Lesart alles länger zurück, bleibt es offen. -/
theorem fsg_wiederholt_reihenfolge :
    wiederholt [] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .nein ∧
    wiederholt [⟨2010, 1, 1⟩, ⟨2025, 1, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .ja ∧
    wiederholt [⟨2025, 1, 1⟩, ⟨2010, 1, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .ja ∧
    wiederholt [⟨2010, 1, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .offen := by
  decide

/-- Frist bis Mittwoch, 4. 3. 2026: Mittwoch der Folgewoche genügt, Donnerstag nicht; ohne Vorlage kommt es auf den Tag der Beurteilung an. -/
theorem fsg_kontrollbefund_grenzen :
    z12 true ⟨2026, 3, 4⟩ (some ⟨2026, 3, 11⟩) ⟨2026, 4, 1⟩ = .nein ∧ z12 true ⟨2026, 3, 4⟩ (some ⟨2026, 3, 12⟩) ⟨2026, 4, 1⟩ = .ja ∧
    z12 true ⟨2026, 3, 4⟩ none ⟨2026, 3, 5⟩ = .nein ∧ z12 true ⟨2026, 3, 4⟩ none ⟨2026, 3, 12⟩ = .ja ∧
    z12 false ⟨2026, 3, 4⟩ none ⟨2026, 4, 1⟩ = .nein := by
  decide

/-- Wer wird wann verständigt, und was zählt bei den Vormerkdelikten nicht. -/
theorem fsg_verstaendigung :
    verstaendigungNoetig ⟨2026, 1, 1⟩ 1 = .ja ∧ verstaendigungNoetig ⟨2026, 1, 1⟩ 13 = .ja ∧ verstaendigungNoetig ⟨2026, 1, 1⟩ 14 = .nein ∧ verstaendigungNoetig ⟨2026, 1, 1⟩ 0 = .nein ∧
    jedeEinzelneTat ⟨2026, 1, 1⟩ 7 false = .ja ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 6 true = .ja ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 6 false = .nein ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 9 true = .ja ∧
    jedeEinzelneTat ⟨2026, 1, 1⟩ 1 true = .nein ∧ zeitUndVerhaltenZaehlen true = false ∧ zeitUndVerhaltenZaehlen false = true ∧
    eintragungBleibt ⟨2026, 1, 1⟩ .ja = .nein ∧ eintragungBleibt ⟨2026, 1, 1⟩ .nein = .ja := by
  decide

/-- Jedes Merkmal der lit a und lit c und der Z 7 ist nötig. -/
theorem fsg_merkmale_einzeln :
    z3a ⟨2026, 1, 1⟩ { nurTempo 0 true true with anSensiblerStelle := true, erheblich := .ja } = .nein ∧
    z3a ⟨2026, 1, 1⟩ { nurTempo 1 true true with anSensiblerStelle := true, erheblich := .ja } = .ja ∧
    z3a ⟨2026, 1, 1⟩ { nurTempo 10 true true with erheblich := .ja } = .nein ∧
    z3c { nurTempo 0 true true with imUeberholverbot := true } = .nein ∧ z3c { nurTempo 0 true true with sichtSchlecht := .ja } = .nein ∧
    z3c { nurTempo 0 true true with imUeberholverbot := true, sichtSchlecht := .ja } = .ja ∧
    z7 false .ja = .nein ∧ z7 true .nein = .nein ∧ z7 true .ja = .ja ∧ z3 ⟨2026, 1, 1⟩ (nurTempo 10 true true) = .nein := by
  decide

/-- Jede Nummer der Kataloge und ihre Nachbarn. -/
theorem fsg_kataloge_vollstaendig :
    z8 ⟨200, none⟩ = .nein ∧ z8 ⟨206, none⟩ = .ja ∧ z9 ⟨83, some 'a'⟩ .ja = .nein ∧
    ([74, 75, 76, 77, 84, 85, 86, 87, 88].map fun n => z9 ⟨n, none⟩ .nein) = [.nein, .ja, .ja, .nein, .ja, .ja, .ja, .ja, .nein] ∧
    ([101, 102, 103, 130, 131, 132, 142, 143, 144].map fun n => z10 ⟨2026, 1, 1⟩ ⟨n, none⟩) = [.nein, .ja, .nein, .nein, .ja, .nein, .ja, .ja, .nein] ∧
    (['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h'].map fun c => z10 ⟨2026, 1, 1⟩ ⟨278, some c⟩) = [.nein, .ja, .ja, .ja, .ja, .ja, .ja, .nein] ∧
    z11 ⟨31, some 'a'⟩ 2 = true := by
  decide

/-- Stichtag 1. 9. 2021, die zehn Jahre des Abs 6 am Tag genau und einen Tag danach, die Ziffern der Einzelverständigung. -/
theorem fsg_zeitraender :
    bestimmteTatsache .ja false ⟨2021, 9, 1⟩ ⟨2026, 12, 27⟩ = .ja ∧
    wiederholt [⟨2016, 6, 1⟩] ⟨2016, 6, 2⟩ ⟨2026, 6, 1⟩ = .ja ∧ wiederholt [⟨2016, 5, 30⟩] ⟨2016, 5, 31⟩ ⟨2026, 6, 1⟩ = .nein ∧
    jedeEinzelneTat ⟨2026, 1, 1⟩ 7 false = .ja ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 13 false = .ja ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 12 true = .nein ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 14 true = .nein ∧
    jedeEinzelneTat ⟨2026, 1, 1⟩ 8 true = .nein ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 6 true = .ja ∧ jedeEinzelneTat ⟨2026, 1, 1⟩ 6 false = .nein := by
  decide +kernel

/-- Die Fassungen vor den Stichtagen: 85 km/h im Ortsgebiet, §§ 278b StGB, Straßenrennen und die Verständigung am Tag davor offen; § 142 schon immer in Z 10. -/
theorem fsg_alte_fassungen_offen :
    z3a ⟨2021, 8, 31⟩ (nurTempo 85 true true) = .offen ∧ z3a ⟨2021, 9, 1⟩ (nurTempo 85 true true) = .ja ∧
    z3 ⟨2021, 8, 31⟩ (nurTempo 85 true true) = .offen ∧ z3d ⟨2021, 8, 31⟩ { nurTempo 0 true true with strassenrennen := true } = .offen ∧
    z10 ⟨2021, 7, 31⟩ ⟨278, some 'b'⟩ = .offen ∧ z10 ⟨2021, 8, 1⟩ ⟨278, some 'b'⟩ = .ja ∧ z10 ⟨2000, 1, 1⟩ ⟨142, none⟩ = .ja ∧
    verstaendigungNoetig ⟨2019, 8, 31⟩ 1 = .offen ∧ verstaendigungNoetig ⟨2019, 9, 1⟩ 1 = .ja ∧
    jedeEinzelneTat ⟨2019, 8, 31⟩ 7 false = .offen ∧ eintragungBleibt ⟨2019, 8, 31⟩ .ja = .offen := by
  decide +kernel

/-- Spätere Taten zählen nicht als frühere; eine neue Tat nach dem Tag der Beurteilung oder eine zweite nur vom selben Tag bleibt offen. -/
theorem fsg_wiederholt_nur_vorher :
    wiederholt [⟨2026, 3, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .nein ∧
    wiederholt [⟨2026, 1, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .offen ∧
    wiederholt [⟨2025, 1, 1⟩] ⟨2027, 1, 1⟩ ⟨2026, 6, 1⟩ = .offen ∧
    wiederholt [⟨2025, 1, 1⟩, ⟨2026, 3, 1⟩] ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = .ja := by
  decide +kernel

/-- Der erste Tag jeder Fassung: ohne Übertretung vorher offen, danach nein; die übrigen Funktionen antworten ab diesem Tag.
    Eine Beurteilung am Tag der neuen Tat ist möglich. -/
theorem fsg_stichtage_erster_tag :
    z3 ⟨2021, 8, 31⟩ (nurTempo 0 true false) = .offen ∧ z3 ⟨2021, 9, 1⟩ (nurTempo 0 true false) = .nein ∧
    z3d ⟨2021, 9, 1⟩ { nurTempo 0 true true with strassenrennen := true } = .ja ∧
    eintragungBleibt ⟨2019, 9, 1⟩ .nein = .ja ∧ jedeEinzelneTat ⟨2019, 9, 1⟩ 7 false = .ja ∧
    wiederholt [⟨2026, 1, 1⟩] ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.FSG.Zuverlaessigkeit7
