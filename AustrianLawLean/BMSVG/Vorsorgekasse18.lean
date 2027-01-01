import AustrianLawLean.Grundlagen.Wertung

/-!
# Die Vorsorgekasse: Organisation, Eigenmittel und Zinsgarantie (§§ 18 bis 23, 24 Abs 2 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 18 (`NOR40210210`), § 19 (`NOR40094100`), § 20 (`NOR40155843`), § 21 (`NOR40094104`), § 22 (`NOR40263085`), § 23 (`NOR40094106`), § 24 (`NOR40263086`).

Zitate:
* **§ 18 BMSVG** (`NOR40210210`):
  * § 18 Abs 1: „Wer berechtigt ist, Abfertigungsbeiträge und Selbstständigenvorsorgebeiträge hereinzunehmen und zu veranlagen (§ 1 Abs. 1 Z 21 Bankwesengesetz – BWG, BGBl. Nr. 532/1993; Betriebliches Vorsorgekassengeschäft) ist eine Betriebliche Vorsorgekasse (BV-Kasse) und unterliegt den Vorschriften dieses Bundesgesetzes.“
  * § 18 Abs 2: „Die der BV-Kasse überwiesenen Abfertigungsbeiträge stehen im Eigentum der BV-Kasse, die diese treuhändig für die Anwartschaftsberechtigten hält und verwaltet (offene Verwaltungstreuhand).“
  * § 18 Abs 3: „Die gesetzliche Interessenvertretung der BV-Kassen hat für jede BV-Kasse eine MVK-Leitzahl zu vergeben und diese sowie die Firma der BV-Kasse und allfällige Änderungen dieser Daten dem Dachverband bekannt zu geben.“
* **§ 19 BMSVG** (`NOR40094100`):
  * § 19 Abs 1: „Das Betriebliche Vorsorgekassengeschäft darf nur von Aktiengesellschaften oder von Gesellschaften mit beschränkter Haftung betrieben werden.“
  * § 19 Abs 2: „BV-Kassen dürfen nur die in § 1 Abs. 1 Z 21 BWG angeführten Geschäftstätigkeiten ausüben.“
  * § 19 Abs 3: „BV-Kassen dürfen keine Beteiligungen an anderen Unternehmen halten, sofern diese Unternehmen nicht operative oder sonstige mit dem Betrieblichen Vorsorgekassengeschäft verbundene Aufgaben wahrnehmen.“
* **§ 20 BMSVG** (`NOR40155843`):
  * § 20 Abs 1: „Eine BV-Kasse muss jederzeit über anrechenbare Eigenmittel gemäß Teil 2 der Verordnung (EU) Nr. 575/2013 in Höhe von 0,25 vH der Gesamtsumme der Abfertigungsanwartschaften verfügen.“
  * § 20 Abs 2 Satz 1: „Zusätzlich zu Abs. 1 ist ein Betrag in Höhe von mindestens 0,1 vH der Gesamtsumme der Abfertigungsanwartschaften einer besonderen Rücklage zuzuführen, bis 1 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht sind.“
  * § 20 Abs 2 Satz 2: „Diese Rücklage darf nur zur Erfüllung der Kapitalgarantie (§ 24 Abs. 1) herangezogen werden.“
  * § 20 Abs 3 Satz 1: „Gewährt die BV-Kasse eine zusätzliche Zinsgarantie (§ 24 Abs. 2), so muss die BV-Kasse eine zusätzliche Rücklage in Höhe der mit dem Garantiefaktor multiplizierten Gesamtsumme der Abfertigungsanwartschaften bilden.“
  * § 20 Abs 3 Satz 2: „Der Garantiefaktor wird mit der Hälfte des Garantiezinssatzes festgesetzt.“
  * § 20 Abs 4 Satz 1: „Sichert die BV-Kasse die Erfüllung der Kapitalgarantie (§ 24 Abs. 1) und/oder der Zinsgarantie (§ 24 Abs. 2) vollständig durch ein Kreditinstitut gemäß § 1 Abs. 1 oder § 9 Abs. 1 BWG ab, entfällt die Pflicht zur Bildung von Rücklagen gemäß Abs. 2 und/oder Abs. 3.“
  * § 20 Abs 4 Satz 2: „Die Kosten dieser Absicherung dürfen nicht dem einer Veranlagungsgemeinschaft zugeordneten Vermögen angelastet werden.“
  * § 20 Abs 4 Satz 3: „Bei befristeten Absicherungen hat die Absicherung auch sicherzustellen, dass die BV-Kasse zeitgleich mit dem Auslaufen der Absicherung über Rücklagen gemäß Abs. 2 und/oder Abs. 3 verfügt, die nicht geringer sein dürfen, als diese Rücklagen zu diesem Zeitpunkt bei einer gesetzeskonformen Dotierung ohne Inanspruchnahme der Absicherungsmöglichkeit dieses Absatzes wären.“
  * § 20 Abs 4 Satz 4: „Die Vollständigkeit der Absicherung ist vom Bankprüfer der BV-Kasse zu prüfen und im bankaufsichtlichen Prüfungsbericht zu erläutern.“
  * § 20 Abs 5: „Sofern in der Bilanz der BV-Kasse ein Forderungsbetrag gemäß § 26 Abs. 3 Z 2 ausgewiesen wird, ist eine Ausschüttung nur in jenem Ausmaß zulässig, in dem die Summe aus freier Gewinnrücklage und Bilanzgewinn diesen Forderungsbetrag übersteigt.“
* **§ 21 BMSVG** (`NOR40094104`):
  * § 21 Abs 1: „Der Aufsichtsrat einer BV-Kasse besteht aus vier von der […]Hauptversammlung gewählten Vertretern des Nennkapitals und aus zwei von einer kollektivvertragsfähigen freiwilligen Interessenvertretung der Arbeitnehmer nominierten Arbeitnehmervertreter.“
  * § 21 Abs 2: „§ 110 ArbVG gilt mit der Maßgabe, dass der Betriebsrat (Betriebsausschuss, Zentralbetriebsrat) der BV-Kasse berechtigt ist, zusätzlich zu den in Abs. 1 festgelegten Aufsichtsratssitzen einen Vertreter in den Aufsichtsrat zu entsenden.“
  * § 21 Abs 3 Satz 1: „Neben den in § 95 Abs. 5 AktG geregelten Geschäften bedürfen folgende weitere Geschäfte der Zustimmung des Aufsichtsrates:“
  * § 21 Abs 3 Z 1: „die Veranlagungsbestimmungen,“
  * § 21 Abs 3 Z 2: „die Gewährung einer Zinsgarantie (§ 24 Abs. 2),“
  * § 21 Abs 3 Z 3 Satz 1: „der Abschluss eines Dienstleistungsvertrages (§ 27 Abs. 1).“
  * § 21 Abs 3 Z 3 Satz 2: „Die Satzung/Der Gesellschaftsvertrag kann darüber hinaus weitere Geschäfte der Zustimmung des Aufsichtsrates vorbehalten.“
  * § 21 Abs 4 Satz 1: „Die Arbeitnehmervertreter im Aufsichtsrat der BV-Kassen üben ihre Funktion ehrenamtlich aus.“
  * § 21 Abs 4 Satz 2: „Es darf ihnen daher nur Ersatz ihrer Barauslagen gewährt werden.“
  * § 21 Abs 4 Satz 3: „Den von der […]Hauptversammlung gewählten Aufsichtsratsmitgliedern in BV-Kassen darf neben dem Ersatz der Barauslagen ein angemessenes Entgelt für ihre Tätigkeit gewährt werden.“
  * § 21 Abs 4 Satz 4: „Die Höhe dieses Entgeltes ist in der […]Hauptversammlung festzulegen.“
  * § 21 Abs 5: „Der Aufsichtsrat hat sich regelmäßig hinsichtlich der die Veranlagungsgemeinschaften betreffenden Geschäfte zu informieren und sich gemeinsam mit dem Vorstand über die Veranlagungspolitik zu beraten.“
* **§ 22 BMSVG** (`NOR40263085`):
  * § 22 Abs 1: „Die Bezeichnungen „Betriebliche Vorsorgekasse“, „BV-Kasse“ oder Wortverbindungen, die diese Bezeichnungen enthalten, dürfen im Firmenwortlaut, im Geschäftsverkehr und in der Werbung nur von BV-Kassen oder von an diesen mittelbar oder unmittelbar beteiligten Unternehmen zum Zweck der Vermittlung von Betriebliche Vorsorgekassengeschäften verwendet werden.“
  * § 22 Abs 2: „Die Werbung, die in irreführender Weise den Anschein erweckt, dass eine BV-Kasse betrieben wird, ist verboten.“
  * § 22 Abs 3: „Werbung einer BV-Kasse muss eindeutig als solche erkennbar, redlich sowie eindeutig sein und darf nicht irreführend sein.“
* **§ 23 BMSVG** (`NOR40094106`):
  * § 23 Satz 1: „Geschäftsleiter oder Mitglieder des Aufsichtsrates einer BV-Kasse dürfen weder Vermögenswerte aus dem einer Veranlagungsgemeinschaft zugeordneten Vermögen erwerben, noch der BV-Kasse Vermögenswerte, die dem Vermögen einer Veranlagungsgemeinschaft zugeordnet werden sollen, verkaufen.“
  * § 23 Satz 2: „Gleiches gilt für die Depotbank sowie deren Geschäftsleiter oder Mitglieder des Aufsichtsrates.“
* **§ 24 Abs 2 BMSVG** (`NOR40263086`):
  * § 24 Abs 2 Satz 1: „Die BV-Kasse kann eine über das Mindestausmaß gemäß Abs. 1 hinausgehende Zinsgarantie gewähren.“
  * § 24 Abs 2 Schlussteil Satz 2: „Der Zinssatz (Z 5) muss für alle Anwartschaftsberechtigten gleich sein und darf nur für ein folgendes Geschäftsjahr geändert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln und Ausblick

* BGBl. I Nr. 88/2026 (ab 1. Jänner 2028, § 73 Abs 43) fasst § 18 Abs 1 und § 19 Abs 1 und 2 neu
  (Vorsorgekassengeschäft nur mehr von Aktiengesellschaften; Gesellschaften mit beschränkter
  Haftung, die es bis Ende 2027 betreiben, dürfen es weiter: neuer § 19 Abs 4), ändert § 21 Abs 5
  und fügt § 21 Abs 6 und 7 an. Die Funktionen dieses Moduls haben kein Datum und rechnen das
  Recht bis 31. Dezember 2027; ab 2028 sagen sie nichts.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Normsuchen `BMSVG §18` bis `§23`: je 0 Treffer;
Volltextsuche `Kapitalgarantie Vorsorgekasse`: 0 Treffer.

## Spannungen

## Befunde

* **Eigenmittel und Rücklage werden aufgerundet (`bmsvg_mindestbetraege_aufgerundet`):** Ein
  Mindestbetrag darf durch Rundung nicht kleiner werden.
* **Keine Zinsgarantie ohne Zusage (`bmsvg_zinsgarantie_keine_pflicht`):** Das Gesetz erlaubt sie,
  verlangt sie nicht.
* **Rücklage bis 1 vH (`bmsvg_ruecklage_deckel`).**

**Annahmen:** Beträge in Cent; Mindestbeträge (Eigenmittel, Zuführung, Deckel) aufgerundet, sonst
abgerundet; Zinssätze in Basispunkten. Ob die Zuführung zur Rücklage
jährlich erfolgt, sagt § 20 Abs 2 nicht; `zufuehrungCent` rechnet eine Zuführung.

## Nicht modelliert

* @nicht-modelliert p18/abs2: Wem die Beiträge gehören (Eigentum der BV-Kasse als offene
  Verwaltungstreuhand); ein Tatbestand mit Rechtsfolge ist an der Stelle nicht genannt.
* @nicht-modelliert p18/abs3: MVK-Leitzahl und Meldung an den Dachverband.
* @nicht-modelliert p20/abs4/satz4: Prüfung der Absicherung durch den Bankprüfer.
* @nicht-modelliert p21/abs2: Mitbestimmung nach § 110 ArbVG über den Betriebsrat (nur die Sitzzahl
  in `aufsichtsratSitze`).
* @nicht-modelliert p21/abs5: Information und Beratung über die Veranlagungspolitik.
* @nicht-modelliert p22a/abs1-2: Offenlegung nach den Nachhaltigkeits-Verordnungen der EU
  (2019/2088 und 2020/852); Unionsrecht außerhalb des Pakets.
* @nicht-modelliert p22a/abs3: Veröffentlichung der Informationen auf der Website (österreichisches
  Recht); im Paket noch nicht gerechnet.
* @nicht-modelliert p22a/abs4: Aufsicht der FMA samt ihren Befugnissen nach dem BWG (österreichisches
  Recht); im Paket noch nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 23, 24 Abs 2 BMSVG | `bmsvg_ruecklage_deckel`, `bmsvg_zinsgarantie_keine_pflicht`, `bmsvg_mindestbetraege_aufgerundet`

namespace AustrianLawLean.BMSVG.Vorsorgekasse18

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 18 Abs 1: Wer das Betriebliche Vorsorgekassengeschäft betreiben darf, ist eine BV-Kasse.
    @key p18/abs1 -/
def istBvKasse (berechtigtZumVorsorgekassengeschaeft : Bool) : Wertung :=
  Wertung.ofBool berechtigtZumVorsorgekassengeschaeft

/-- § 19 Abs 1: Rechtsformen. -/
inductive Rechtsform where
  | aktiengesellschaft
  | gmbh
  | sonstige
  deriving DecidableEq, Repr

/-- @key p19/abs1 -/
def rechtsformZulaessig : Rechtsform → Bool
  | .sonstige => false
  | _ => true

/-- § 19 Abs 2: Nur die Geschäfte des § 1 Abs 1 Z 21 BWG.
    @key p19/abs2 -/
def geschaeftZulaessig (vorsorgekassengeschaeft : Bool) : Wertung := Wertung.ofBool vorsorgekassengeschaeft

/-- § 19 Abs 3: Beteiligungen nur an Unternehmen mit operativen oder verbundenen Aufgaben.
    @key p19/abs3 -/
def beteiligungZulaessig (operativOderVerbunden : Bool) : Wertung := Wertung.ofBool operativOderVerbunden

/-- § 20 Abs 1: Eigenmittel 0,25 vH der Summe der Anwartschaften (auf Cent aufgerundet).
    @key p20/abs1 -/
def eigenmittelMindestCent (summeAnwartschaften : Nat) : Nat := (summeAnwartschaften * 25 + 9999) / 10000

/-- § 20 Abs 2 Satz 1: Zuführung von mindestens 0,1 vH, bis 1 vH erreicht ist (beides auf Cent
    aufgerundet).
    @key p20/abs2/satz1 -/
def zufuehrungCent (summeAnwartschaften vorhanden : Nat) : Nat :=
  min ((summeAnwartschaften + 999) / 1000) ((summeAnwartschaften + 99) / 100 - vorhanden)

/-- § 20 Abs 2 Satz 2: Diese Rücklage nur für die Kapitalgarantie.
    @key p20/abs2/satz2 -/
def ruecklageVerwendbar (fuerKapitalgarantie : Bool) : Wertung := Wertung.ofBool fuerKapitalgarantie

/-- § 20 Abs 3 Satz 1 und 2: Bei einer Zinsgarantie eine zusätzliche Rücklage in Höhe der Summe mal
    Garantiefaktor (Hälfte des Garantiezinssatzes).
    @key p20/abs3/satz1
    @key p20/abs3/satz2 -/
def zinsgarantieRuecklageCent (summeAnwartschaften zinssatzBp : Nat) : Nat :=
  summeAnwartschaften * zinssatzBp / 20000

/-- § 20 Abs 4 Satz 1 bis 3: Eine vollständige Absicherung durch ein Kreditinstitut ersetzt die
    Rücklagen; die Kosten dürfen nicht der Veranlagungsgemeinschaft angelastet werden; läuft eine
    befristete Absicherung aus, müssen die Rücklagen dann schon vorhanden sein.
    @key p20/abs4/satz1
    @key p20/abs4/satz2
    @key p20/abs4/satz3 -/
def ruecklagePflicht (vollstaendigAbgesichert : Bool) : Wertung :=
  Wertung.ofBool (!vollstaendigAbgesichert)

/-- § 20 Abs 5: Bei einem Forderungsbetrag nach § 26 Abs 3 Z 2 darf nur ausgeschüttet werden, was
    freie Gewinnrücklage und Bilanzgewinn darüber hinaus ergeben (Cent).
    @key p20/abs5 -/
def ausschuettbarCent (freieRuecklagePlusGewinn forderungsbetrag : Nat) : Nat :=
  freieRuecklagePlusGewinn - forderungsbetrag

/-- § 21 Abs 1 und 2: vier Vertreter des Nennkapitals, zwei der Interessenvertretung der
    Arbeitnehmer und, wenn entsendet, einer des Betriebsrats der Kasse.
    @key p21/abs1 -/
def aufsichtsratSitze (betriebsratEntsendet : Bool) : Nat := 4 + 2 + if betriebsratEntsendet then 1 else 0

/-- § 21 Abs 3 Z 1 bis 3: zusätzliche zustimmungspflichtige Geschäfte; die Satzung kann weitere
    vorsehen. -/
inductive Zustimmungsgeschaeft where
  | veranlagungsbestimmungen
  | zinsgarantie
  | dienstleistungsvertrag
  | sonstiges
  deriving DecidableEq, Repr

/-- § 21 Abs 3: Braucht das Geschäft die Zustimmung des Aufsichtsrats? Für die drei genannten `ja`,
    für andere `offen` (§ 95 Abs 5 AktG und die Satzung können sie verlangen).
    @key p21/abs3/satz1
    @key p21/abs3/z1
    @key p21/abs3/z2
    @key p21/abs3/z3/satz1
    @key p21/abs3/z3/satz2 -/
def brauchtZustimmung : Zustimmungsgeschaeft → Wertung
  | .veranlagungsbestimmungen | .zinsgarantie | .dienstleistungsvertrag => .ja
  | .sonstiges => .offen

/-- § 21 Abs 4: Arbeitnehmervertreter ehrenamtlich, nur Barauslagen; die von der Versammlung
    Gewählten dürfen zusätzlich ein angemessenes, von ihr festgelegtes Entgelt bekommen.
    @key p21/abs4/satz1
    @key p21/abs4/satz2
    @key p21/abs4/satz3
    @key p21/abs4/satz4 -/
def entgeltZulaessig (arbeitnehmervertreter : Bool) : Wertung :=
  Wertung.ofBool (!arbeitnehmervertreter)

/-- § 22 Abs 1: Die geschützten Bezeichnungen nur für BV-Kassen und beteiligte Unternehmen zur
    Vermittlung des Geschäfts.
    @key p22/abs1 -/
def bezeichnungZulaessig (bvKasse beteiligtUndVermittelt : Bool) : Wertung :=
  Wertung.ofBool (bvKasse || beteiligtUndVermittelt)

/-- § 22 Abs 2 und 3: Werbung mit irreführendem Anschein ist verboten; Werbung einer Kasse muss
    erkennbar, redlich und eindeutig sein und darf nicht irreführen.
    @key p22/abs2
    @key p22/abs3 -/
def werbungZulaessig (erkennbar redlich eindeutig irrefuehrend : Bool) : Wertung :=
  Wertung.ofBool (erkennbar && redlich && eindeutig && !irrefuehrend)

/-- § 23: Wer unter das Verbot fällt. -/
inductive Rolle where
  | geschaeftsleiterOderAufsichtsratKasse
  | depotbankOderDeren
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Satz 1 und 2: kein Erwerb aus dem Vermögen einer Veranlagungsgemeinschaft und kein Verkauf
    an die Kasse für dieses Vermögen.
    @key p23/t1/satz1
    @key p23/t1/satz2 -/
def erwerbOderVerkaufErlaubt (r : Rolle) (mitVeranlagungsvermoegen : Bool) : Wertung :=
  match r with
  | .sonstige => .offen
  | _ => if mitVeranlagungsvermoegen then .nein else .offen

/-- § 24 Abs 2 Satz 1: Eine Zinsgarantie ist erlaubt, nicht vorgeschrieben.
    @key p24/abs2/satz1 -/
def zinsgarantiePflicht : Wertung := .nein

/-- § 24 Abs 2 Z 1 bis 7 samt Beispielrechnung: Angaben zur Zinsgarantie in den
    Veranlagungsbestimmungen. -/
inductive Zinsangabe where
  | berechnungsbasis
  | berechnungsmethode
  | verbuchungszeitpunkt
  | auszahlungsvoraussetzungen
  | zinssatz
  | hinweisNegativ
  | einstellung
  | beispielrechnung
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Was „insbesondere“ (nicht abschließend) anzugeben ist. Die Voraussetzungen der
    Auszahlung (Z 4) nur, wenn es welche gibt; der Hinweis (Z 6) nur, wenn die Garantie negativ werden
    kann.
    @key p24/abs2/satz2
    @key p24/abs2/z1
    @key p24/abs2/z2
    @key p24/abs2/z3
    @key p24/abs2/z4
    @key p24/abs2/z5
    @key p24/abs2/z6
    @key p24/abs2/z7
    @key p24/abs2/s1/satz1 -/
def zinsgarantiePflichtangaben (mitVoraussetzungen kannNegativ : Bool) : List Zinsangabe :=
  [.berechnungsbasis, .berechnungsmethode, .verbuchungszeitpunkt] ++
    (if mitVoraussetzungen then [.auszahlungsvoraussetzungen] else []) ++ [.zinssatz] ++
    (if kannNegativ then [.hinweisNegativ] else []) ++ [.einstellung, .beispielrechnung]

/-- Fehlende Angaben. -/
def fehlendeZinsangaben (enthalten : List Zinsangabe) (mitVoraussetzungen kannNegativ : Bool) :
    List Zinsangabe :=
  (zinsgarantiePflichtangaben mitVoraussetzungen kannNegativ).filter (fun a => !enthalten.contains a)

/-- § 24 Abs 2 Schlussteil Satz 2: gleicher Zinssatz für alle, Änderung nur für ein folgendes
    Geschäftsjahr.
    @key p24/abs2/s1/satz2 -/
def zinsaenderungZulaessig (gleichFuerAlle : Bool) (neuFuerJahr laufendesJahr : Nat) : Wertung :=
  Wertung.ofBool (gleichFuerAlle && decide (laufendesJahr < neuFuerJahr))

/-! ## Sätze und Beispiele -/

/-- Die Rücklage wächst höchstens bis 1 vH. -/
theorem bmsvg_ruecklage_deckel :
    zufuehrungCent 1000000 0 = 1000 ∧ zufuehrungCent 1000000 9500 = 500 ∧
    zufuehrungCent 1000000 10000 = 0 := by decide

/-- Eine Zinsgarantie ist keine Pflicht. -/
theorem bmsvg_zinsgarantie_keine_pflicht : zinsgarantiePflicht = .nein := rfl

/-- Aufgerundet: Bei 9 999 Cent Anwartschaften sind 25 Cent Eigenmittel nötig, nicht 24. -/
theorem bmsvg_mindestbetraege_aufgerundet :
    eigenmittelMindestCent 9999 = 25 ∧ eigenmittelMindestCent 10000 = 25 ∧
    zufuehrungCent 1001 0 = 2 ∧ zufuehrungCent 1001 11 = 0 ∧ zufuehrungCent 1001 10 = 1 := by decide

example :
    istBvKasse true = .ja ∧ rechtsformZulaessig .gmbh = true ∧
    rechtsformZulaessig .sonstige = false ∧ geschaeftZulaessig false = .nein ∧
    beteiligungZulaessig true = .ja ∧ eigenmittelMindestCent 1000000 = 2500 ∧
    ruecklageVerwendbar false = .nein ∧ zinsgarantieRuecklageCent 1000000 100 = 5000 ∧
    ruecklagePflicht true = .nein ∧ ausschuettbarCent 100 40 = 60 ∧ ausschuettbarCent 30 40 = 0 ∧
    aufsichtsratSitze false = 6 ∧ aufsichtsratSitze true = 7 ∧ brauchtZustimmung .zinsgarantie = .ja ∧
    brauchtZustimmung .sonstiges = .offen ∧
    entgeltZulaessig true = .nein ∧ entgeltZulaessig false = .ja ∧
    bezeichnungZulaessig false false = .nein ∧ werbungZulaessig true true true true = .nein ∧
    erwerbOderVerkaufErlaubt .depotbankOderDeren true = .nein ∧
    erwerbOderVerkaufErlaubt .sonstige true = .offen ∧ (zinsgarantiePflichtangaben true true).length = 8 ∧
    (zinsgarantiePflichtangaben false false).length = 6 ∧
    zinsaenderungZulaessig true 2027 2026 = .ja ∧ zinsaenderungZulaessig true 2026 2026 = .nein := by
  decide

/-! ### Grenzfälle -/

example :
    eigenmittelMindestCent 1 = 1 ∧ eigenmittelMindestCent 0 = 0 ∧
    zinsgarantieRuecklageCent 19999 1 = 0 ∧ zinsgarantieRuecklageCent 20000 1 = 1 ∧
    brauchtZustimmung .veranlagungsbestimmungen = .ja ∧ brauchtZustimmung .dienstleistungsvertrag = .ja ∧
    fehlendeZinsangaben (zinsgarantiePflichtangaben true true) true true = [] ∧
    fehlendeZinsangaben (zinsgarantiePflichtangaben false false) true true =
      [.auszahlungsvoraussetzungen, .hinweisNegativ] ∧
    bezeichnungZulaessig true false = .ja ∧ bezeichnungZulaessig false true = .ja ∧
    werbungZulaessig true true true false = .ja ∧ werbungZulaessig false true true false = .nein ∧
    werbungZulaessig true false true false = .nein ∧ werbungZulaessig true true false false = .nein ∧
    erwerbOderVerkaufErlaubt .geschaeftsleiterOderAufsichtsratKasse false = .offen := by
  decide

/-- Die Aufrundung auch bei großen Summen; die Pflichtangaben in voller Liste. -/
example :
    eigenmittelMindestCent 4000000 = 10000 ∧
    zinsgarantiePflichtangaben true true =
      [.berechnungsbasis, .berechnungsmethode, .verbuchungszeitpunkt, .auszahlungsvoraussetzungen,
       .zinssatz, .hinweisNegativ, .einstellung, .beispielrechnung] ∧
    fehlendeZinsangaben [] true false =
      [.berechnungsbasis, .berechnungsmethode, .verbuchungszeitpunkt, .auszahlungsvoraussetzungen,
       .zinssatz, .einstellung, .beispielrechnung] := by
  decide

end AustrianLawLean.BMSVG.Vorsorgekasse18
