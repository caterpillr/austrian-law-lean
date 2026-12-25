import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Pflichten21
import AustrianLawLean.AktG.Inkrafttreten262

/-!
# Aktiengesellschaft: Wettbewerbsverbot, Kredite, Berichte, Kontrollsystem und Verlust des halben Grundkapitals (§§ 79 bis 83 AktG)

Das Modul prüft, was ein Vorstandsmitglied ohne Einwilligung des Aufsichtsrats nicht darf und was die Gesellschaft bei einem Verstoß verlangen kann
(§ 79), wann die AG an Führungspersonen oder Angehörige Kredit geben darf und was bei Verstoß zurückzuzahlen ist (§ 80), welche Berichte der Vorstand
dem Aufsichtsrat schuldet (§ 81), dass ein Rechnungswesen und ein internes Kontrollsystem (Abläufe, die Fehler und Missbrauch verhindern sollen)
zu führen sind (§ 82) und wann wegen Verlusts die Hauptversammlung einzuberufen ist (§ 83). Die Verjährung rechnet dieselbe Frist wie
`GmbHG.Pflichten21`. Jede Funktion antwortet nur ab dem Beginn der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 79 (`NOR40167750`), § 80 (`NOR40109214`), § 81 (`NOR12039575`), § 82 (`NOR12039576`), § 83 (`NOR40109217`), § 262 (`NOR40279674`).

Zitate:
* **§ 79 AktG:**
  * § 79 Abs 1 Satz 1: „Die Vorstandsmitglieder dürfen ohne Einwilligung des Aufsichtsrats weder ein Unternehmen betreiben, noch Aufsichtsratsmandate in Unternehmen annehmen, die mit der Gesellschaft nicht konzernmäßig verbunden sind oder an denen die Gesellschaft nicht unternehmerisch beteiligt (§ 189a Z 2 UGB) ist, noch im Geschäftszweig der Gesellschaft für eigene oder fremde Rechnung Geschäfte machen.“
  * § 79 Abs 1 Satz 2: „Sie dürfen sich auch nicht an einer anderen unternehmerisch tätigen Gesellschaft als persönlich haftende Gesellschafter beteiligen.“
  * § 79 Abs 2: „Verstößt ein Vorstandsmitglied gegen dieses Verbot, so kann die Gesellschaft Schadenersatz fordern, sie kann statt dessen von dem Mitglied verlangen, daß es die für eigene Rechnung gemachten Geschäfte als für Rechnung der Gesellschaft eingegangen gelten lasse und die aus Geschäften für fremde Rechnung bezogene Vergütung herausgebe oder seinen Anspruch auf die Vergütung abtrete.“
  * § 79 Abs 3: „Die Ansprüche der Gesellschaft verjähren in drei Monaten seit dem Zeitpunkt, in dem die übrigen Mitglieder des Vorstands und des Aufsichtsrats von der zum Schadenersatz verpflichtenden Handlung Kenntnis erlangen; sie verjähren ohne Rücksicht auf diese Kenntnis in fünf Jahren seit ihrer Entstehung.“
* **§ 80 AktG:**
  * § 80 Abs 1 Satz 1: „Vorstandsmitgliedern und leitenden Angestellten der Gesellschaft darf Kredit nur mit ausdrücklicher Zustimmung des Aufsichtsrats gewährt werden.“
  * § 80 Abs 1 Satz 2: „Leitende Angestellte sind die Geschäftsführer und Betriebsleiter, die zur selbständigen Einstellung oder Entlassung der übrigen im Betrieb oder in der Betriebsabteilung Beschäftigten berechtigt sind oder denen Prokura oder Generalvollmacht erteilt ist.“
  * § 80 Abs 1 Satz 3: „Ebenso dürfen Kredite an gesetzliche Vertreter oder leitende Angestellte eines abhängigen oder herrschenden Unternehmens nur mit ausdrücklicher Zustimmung des Aufsichtsrats des herrschenden Unternehmens gewährt werden.“
  * § 80 Abs 1 Satz 4: „Die Zustimmung kann für gewisse Kreditgeschäfte oder Arten von Kreditgeschäften im voraus, jedoch nicht für länger als drei Monate erteilt werden.“
  * § 80 Abs 1 Satz 5: „Der Zustimmungsbeschluß hat auch die Verzinsung und Rückzahlung des Kredits zu regeln.“
  * § 80 Abs 1 Satz 6: „Der Gewährung eines Kredits steht die Gestattung einer Entnahme gleich, die über die dem Entnehmer zustehende Vergütung hinausgeht, namentlich auch die Gestattung der Entnahme von Vorschüssen auf Vergütungen.“
  * § 80 Abs 2: „Kredite, die ein Monatsgehalt nicht übersteigen, fallen nicht unter Abs. 1.“
  * § 80 Abs 3: „Diese Vorschriften gelten auch für Kredite an den Ehegatten oder an ein minderjähriges Kind eines Vorstandsmitglieds oder anderen gesetzlichen Vertretern oder eines leitenden Angestellten; sie gelten ferner für Kredite an einen Dritten, der für Rechnung einer Person handelt, an die nur mit Zustimmung des Aufsichtsrats Kredit gewährt werden darf.“
  * § 80 Abs 4: „Wird entgegen Abs. 1 bis 3 Kredit gewährt, so ist der Kredit ohne Rücksicht auf entgegenstehende Vereinbarungen sofort zurückzuzahlen, wenn nicht der Aufsichtsrat nachträglich zustimmt.“
* **§ 81 AktG:**
  * § 81 Abs 1 Satz 1: „Der Vorstand hat dem Aufsichtsrat mindestens einmal jährlich über grundsätzliche Fragen der künftigen Geschäftspolitik des Unternehmens zu berichten sowie die künftige Entwicklung der Vermögens-, Finanz- und Ertragslage anhand einer Vorschaurechnung darzustellen (Jahresbericht).“
  * § 81 Abs 1 Satz 2: „Der Vorstand hat weiters dem Aufsichtsrat regelmäßig, mindestens vierteljährlich, über den Gang der Geschäfte und die Lage des Unternehmens im Vergleich zur Vorschaurechnung unter Berücksichtigung der künftigen Entwicklung zu berichten (Quartalsbericht).“
  * § 81 Abs 1 Satz 3: „Bei wichtigem Anlaß ist dem Vorsitzenden des Aufsichtsrats unverzüglich zu berichten; ferner ist über Umstände, die für die Rentabilität oder Liquidität der Gesellschaft von erheblicher Bedeutung sind, dem Aufsichtsrat unverzüglich zu berichten (Sonderbericht).“
  * § 81 Abs 2 Satz 1: „Der Jahresbericht und die Quartalsberichte sind schriftlich zu erstatten und auf Verlangen des Aufsichtsrats mündlich zu erläutern; sie sind jedem Aufsichtsratsmitglied auszuhändigen.“
  * § 81 Abs 2 Satz 2: „Die Sonderberichte sind schriftlich oder mündlich zu erstatten. '“
* **§ 82 AktG:**
  * § 82: „Der Vorstand hat dafür zu sorgen, daß ein Rechnungswesen und ein internes Kontrollsystem geführt werden, die den Anforderungen des Unternehmens entsprechen.“
* **§ 83 AktG:**
  * § 83: „Ergibt sich bei Aufstellung der Jahresbilanz oder einer Zwischenbilanz oder ist anzunehmen, daß ein Verlust in der Höhe des halben Grundkapitals besteht, so hat der Vorstand unverzüglich die Hauptversammlung einzuberufen und dieser davon Anzeige zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 79 zwei Treffer, § 80 keine, § 81 zwei, § 82 ein, § 83 fünf. Suche nach
Rechtssätzen zu ‚Wettbewerbsverbot, Vorstandsmitglied‘ null Treffer.

* **OGH RS0049423** (`ECLI:AT:OGH0002:1985:RS0049423`), zu §§ 79 AktG, 24 GmbHG: »Bei der Beurteilung eines Verstoßes gegen das Wettbewerbsverbot ist nicht nur eine rein formale, sondern eine wirtschaftliche Betrachtungsweise anzuwenden.«
  Im Modell: ‚im Geschäftszweig‘ ist eine Wertung.
* **OGH RS0049436** (3Ob555/85, `ECLI:AT:OGH0002:1985:RS0049436`), zu § 79 Abs 1 AktG: »Die Einwilligung der übrigen Gesellschafter oder der zuständigen Organe zur Konkurrenztätigkeit eines Geschäftsführers kann konkludent erteilt werden.«
  Im Modell: die Einwilligung ist eine Wertung.
* **OGH RS0049357** (3Ob536/77, `ECLI:AT:OGH0002:1978:RS0049357`), zu §§ 70, 83 AktG: »Bestimmte Aufgaben und Handlungen des Vorstandes sind unübertragbar und immer vom Gesamtvorstand zu verantworten.«
  Weiter: »Zu diesen "Mindestzuständigkeiten" gehören auch die Pflichten des Vorstandes bei Verlust, Überschuldung oder Zahlungsunfähigkeit der Gesellschaft; sie obliegen allen Vorstandsmitgliedern.«
  Im Modell: die Pflicht nach § 83 trifft alle Vorstandsmitglieder, nicht nur eines Ressorts (siehe Befunde).
* **OGH RS0049365** (3Ob536/77, `ECLI:AT:OGH0002:1978:RS0049365`), zu §§ 70, 81 AktG, betrifft die gegenseitige Aufsicht bei Geschäftsverteilung, nicht die Berichte; nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 79 Abs 1: Wörtlich träfe ‚nicht konzernmäßig verbunden sind oder an denen die Gesellschaft nicht unternehmerisch beteiligt (§ 189a Z 2 UGB) ist‘ das Mandat schon, wenn eine der beiden Verbindungen fehlt; gemeint ist wohl, dass eine genügt. Liegt genau eine vor, gibt `verstoss79` `offen`.
* § 80 Abs 1 Satz 2: ‚die … berechtigt sind oder denen … erteilt ist‘ liest `leitenderAngestellter80` auf Geschäftsführer und Betriebsleiter: Prokura allein macht noch keinen leitenden Angestellten im Sinn des § 80.

## Befunde

* **Verbot mit genauer Ausnahme (`wettbewerb79_beispiele`):** Ein Unternehmen betreiben oder Geschäfte in der Branche der AG machen darf ein Vorstand ohne Einwilligung nie; die Ausnahme für verbundene und beteiligte Unternehmen gilt nur für Aufsichtsratsmandate.
* **Strenger als bei der GmbH:** Als persönlich haftender Gesellschafter darf er sich an keiner anderen unternehmerisch tätigen Gesellschaft beteiligen, egal in welcher Branche (bei der GmbH nur im gleichen Geschäftszweig, § 24 GmbHG).
* **Schadenersatz oder Herausgabe (`anspruch79_beispiele`):** Die AG wählt: Schadenersatz oder, statt dessen, das Geschäft an sich ziehen bzw. die Vergütung verlangen; beides nebeneinander geht nicht.
* **Verjährung (`verjaehrung79_beispiele`):** Drei Monate ab Kenntnis aller übrigen Vorstands- und Aufsichtsratsmitglieder, jedenfalls fünf Jahre ab der Handlung.
* **Kredite (`kredit80_beispiele`):** Vorstand, leitende Angestellte und ihre Angehörigen bekommen Kredit nur mit ausdrücklicher Zustimmung des Aufsichtsrats, außer höchstens ein Monatsgehalt. Eine im Voraus erteilte Zustimmung trägt höchstens drei Monate (`kredit80_vorauszustimmung`). Ohne Zustimmung ist sofort zurückzuzahlen, außer der Aufsichtsrat stimmt nachträglich zu.
* **Berichte (`berichte81_beispiele`):** Einmal im Jahr (mit Vorschau), jedes Quartal und sofort bei wichtigen Ereignissen. Ob ‚vierteljährlich‘ das Kalender- oder das Geschäftsjahr meint, sagt § 81 nicht: Gehen die Rechnungen auseinander, ist es offen (`quartale81_lesarten`).
* **Erst ab Geschäftsjahr 2016 (`wettbewerb79_geschaeftsjahr`):** Das heutige Wettbewerbsverbot gilt für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen.
* **Halbes Kapital verloren (`verlust83_beispiele`):** Schon genau die Hälfte zählt, und schon die begründete Annahme reicht; dann ist sofort die Hauptversammlung einzuberufen. Ob daneben eine Sanierung nach dem Unternehmensreorganisationsgesetz (URG) oder ein Insolvenzantrag nötig ist, regelt § 83 nicht.

**Annahmen:** (1) Beträge in Cent. (2) Eintritt in Geschäfte nur für Geschäfte für eigene Rechnung, Herausgabe und Abtretung der Vergütung nur für Geschäfte für fremde Rechnung. (3) Beim Kredit an Angehörige zählt das Monatsgehalt der Person, deretwegen die Zustimmung nötig ist.
(4) Quartalsberichte: je Quartal eines Jahres mindestens einer; die Berichtsmonate werden sowohl dem Kalenderjahr als auch dem Geschäftsjahr (Beginn im angegebenen Monat) zugeordnet.

## Nicht modelliert

* Die Zulässigkeit der Berichte nach Inhalt, die Folgen fehlerhafter Berichte, der Insolvenzantrag und das Verfahren nach dem URG.
* Frühere Fassungen (§ 79 vor 20. Juli 2015, § 81 vor 1. Oktober 1997, § 82 vor 1. Juli 1998, sonst vor 1. August 2009): `none`. § 79 ist auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen (§ 262 Abs 34).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 80, 81, 82, 83 AktG, OGH RS0049423, RS0049436, RS0049357 | `wettbewerb79_beispiele`, `kredit80_beispiele`, `verjaehrung79_beispiele`, `verlust83_beispiele`

namespace AustrianLawLean.AktG.VorstandPflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.GmbHG.Pflichten21 (kenntnisSaemtlicher24 erloeschensfrist24)

/-- Beginn der Fassung 2015 des § 79. -/
def beginn79 : Datum := AktG.Inkrafttreten262.inKraftAb262 .abs34

/-- **§ 262 Abs 34:** § 79 in der Fassung 2015 ist nur auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen; davor gilt die alte
    Fassung, die das Modul nicht kennt (`none`).
    * @key p262/abs34/satz1
    * @key p262/abs34/satz2 -/
def gilt79 {α : Type} (tag gjBeginn : Datum) (x : α) : Option α :=
  if AktG.Inkrafttreten262.anwendbarNach262 .abs34Satz1 gjBeginn = .besteht then giltAb beginn79 tag x else none

/-- Beginn der Fassungen der §§ 80 und 83 (AktRÄG 2009): 1. August 2009, nach den RIS-Metadaten zu §§ 80 (`NOR40109214`) und 83
    (`NOR40109217`); § 262 Abs 15 nennt diese Paragrafen nicht. -/
def beginn80 : Datum := ⟨2009, 8, 1⟩

/-- Beginn der Fassung des § 81. -/
def beginn81 : Datum := ⟨1997, 10, 1⟩

/-- Beginn der Fassung des § 82. -/
def beginn82 : Datum := ⟨1998, 7, 1⟩

/-! ## Wettbewerbsverbot (§ 79) -/

/-- Die Tätigkeit eines Vorstandsmitglieds. -/
inductive Taetigkeit79 where
  /-- Ein Unternehmen betreiben. -/
  | unternehmenBetreiben
  /-- Aufsichtsratsmandat annehmen; `verbunden`: konzernmäßig mit der AG verbunden, `beteiligt`: die AG ist unternehmerisch daran beteiligt (§ 189a Z 2 UGB). -/
  | aufsichtsratsmandat (verbunden beteiligt : Bool)
  /-- Geschäfte im Geschäftszweig der AG für eigene Rechnung. -/
  | geschaefteEigeneRechnung
  /-- Geschäfte im Geschäftszweig für fremde Rechnung. -/
  | geschaefteFremdeRechnung
  /-- Sich an einer anderen unternehmerisch tätigen Gesellschaft als persönlich haftender Gesellschafter beteiligen. -/
  | persoenlichHaftend
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 79 Abs 1:** Verstößt die Tätigkeit gegen das Verbot? Ohne Einwilligung des Aufsichtsrats (Wertung; auch konkludent) ist verboten: ein Unternehmen
    betreiben, Geschäfte im Geschäftszweig (`imGeschaeftszweig`, Wertung) für eigene oder fremde Rechnung, sich als persönlich haftender Gesellschafter
    beteiligen (ohne Rücksicht auf den Zweig) und Aufsichtsratsmandate in nicht verbundenen und nicht beteiligten Unternehmen; liegt nur eine der beiden
    Verbindungen vor, `offen`. `besteht`: Verstoß.
    * @key p79/abs1/satz1
    * @key p79/abs1/satz2 -/
def verstoss79 (tag gjBeginn : Datum) (t : Taetigkeit79) (imGeschaeftszweig einwilligung : Wertung) : Option Ausgang :=
  gilt79 tag gjBeginn
    (match t with
     | .andere => .nichtGeregelt
     | .aufsichtsratsmandat v b =>
       if v && b then .nichtGeregelt
       else if einwilligung = .ja then .ausgeschlossen
       else if v || b then .offen
       else folgeWenn (Wertung.nicht einwilligung)
     | .unternehmenBetreiben | .persoenlichHaftend =>
       if einwilligung = .ja then .ausgeschlossen else folgeWenn (Wertung.nicht einwilligung)
     | .geschaefteEigeneRechnung | .geschaefteFremdeRechnung =>
       if einwilligung = .ja then .ausgeschlossen else folgeWenn (Wertung.und imGeschaeftszweig (Wertung.nicht einwilligung)))

/-- Die Ansprüche der Gesellschaft. -/
inductive Anspruch79 where
  /-- Schadenersatz. -/
  | schadenersatz
  /-- Die Geschäfte für eigene Rechnung als für Rechnung der Gesellschaft gelten lassen. -/
  | eintritt
  /-- Herausgabe der Vergütung aus Geschäften für fremde Rechnung. -/
  | herausgabe
  /-- Abtretung des Anspruchs auf diese Vergütung. -/
  | abtretung
  deriving DecidableEq, Repr

/-- **§ 79 Abs 2:** Hat die Gesellschaft bei dieser Tätigkeit den Anspruch (Verstoß vorausgesetzt)? Schadenersatz immer; Eintritt nur bei Geschäften für
    eigene Rechnung, Herausgabe und Abtretung nur bei Geschäften für fremde Rechnung.
    * @key p79/abs2 -/
def anspruch79 (tag gjBeginn : Datum) (verstoss : Ausgang) (t : Taetigkeit79) (a : Anspruch79) : Option Ausgang :=
  gilt79 tag gjBeginn
    (let passt : Bool := match a with
       | .schadenersatz => true
       | .eintritt => t == .geschaefteEigeneRechnung
       | .herausgabe | .abtretung => t == .geschaefteFremdeRechnung
     if !passt then .nichtGeregelt
     else match verstoss with
       | .besteht => .besteht
       | .offen => .offen
       | _ => .nichtGeregelt)

/-- **§ 79 Abs 2 (Wahl):** Schadenersatz und die anderen Ansprüche schließen einander aus (‚statt dessen‘); die anderen nebeneinander regelt der
    Absatz nicht.
    * @key p79/abs2 -/
def nebeneinander79 (tag gjBeginn : Datum) (a b : Anspruch79) : Option Ausgang :=
  gilt79 tag gjBeginn (if a != b && (a == .schadenersatz || b == .schadenersatz) then .ausgeschlossen else .nichtGeregelt)

/-- **§ 79 Abs 3:** Ende der Verjährungsfrist: drei Monate ab der Kenntnis aller übrigen Mitglieder von Vorstand und Aufsichtsrat (`none` in der Liste:
    noch keine Kenntnis), jedenfalls fünf Jahre ab dem Entstehen. Berechnung mit dem Rahmen an freien Tagen wie `GmbHG.Pflichten21.erloeschensfrist24`.
    * @key p79/abs3 -/
def verjaehrung79 (k : Fristkalender) (entstehen gjBeginn : Datum) (uebrigeVorstaende aufsichtsraete : List (Option Datum)) : Option Ende :=
  if (gilt79 entstehen gjBeginn ()).isNone then none
  else erloeschensfrist24 k entstehen (kenntnisSaemtlicher24 (uebrigeVorstaende ++ aufsichtsraete))

/-! ## Kredite (§ 80) -/

/-- **§ 80 Abs 1 Satz 2:** Leitender Angestellter ist ein Geschäftsführer oder Betriebsleiter, der selbständig einstellen oder entlassen darf oder dem
    Prokura oder Generalvollmacht erteilt ist.
    * @key p80/abs1/satz2 -/
def leitenderAngestellter80 (geschaeftsfuehrerOderBetriebsleiter darfEinstellenOderEntlassen prokuraOderGeneralvollmacht : Bool) : Bool :=
  geschaeftsfuehrerOderBetriebsleiter && (darfEinstellenOderEntlassen || prokuraOderGeneralvollmacht)

/-- Wer den Kredit erhält. -/
inductive Empfaenger80 where
  /-- Vorstandsmitglied. -/
  | vorstandsmitglied
  /-- Leitender Angestellter der Gesellschaft. -/
  | leitenderAngestellter
  /-- Gesetzlicher Vertreter oder leitender Angestellter eines abhängigen oder herrschenden Unternehmens. -/
  | verbundenesUnternehmen
  /-- Ehegatte oder minderjähriges Kind einer dieser Personen (außer beim verbundenen Unternehmen gleich behandelt). -/
  | ehegatteOderKind
  /-- Ein Dritter, der für Rechnung einer dieser Personen handelt. -/
  | dritterFuerRechnung
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- Welcher Aufsichtsrat zustimmen muss. -/
inductive Organ80 where
  /-- Der eigene Aufsichtsrat. -/
  | eigener
  /-- Der Aufsichtsrat des herrschenden Unternehmens. -/
  | herrschend
  /-- Keiner. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 80 Abs 1 Satz 1 und 3, Abs 3:** Wessen Zustimmung ist nötig?
    * @key p80/abs1/satz1
    * @key p80/abs1/satz3
    * @key p80/abs3 -/
def zustimmungsorgan80 (tag : Datum) (e : Empfaenger80) : Option Organ80 :=
  giltAb beginn80 tag
    (match e with
     | .vorstandsmitglied | .leitenderAngestellter | .ehegatteOderKind | .dritterFuerRechnung => .eigener
     | .verbundenesUnternehmen => .herrschend
     | .andere => .keiner)

/-- Wie der Aufsichtsrat zugestimmt hat. -/
inductive Zustimmung80 where
  /-- Nicht ausdrücklich. -/
  | keine
  /-- Ausdrücklich für diesen Kredit. -/
  | beimKredit
  /-- Ausdrücklich im Voraus für gewisse Kreditgeschäfte oder Arten; `erteiltAm` Tag der Zustimmung, `gewaehrtAm` Tag des Kredits. -/
  | imVoraus (erteiltAm gewaehrtAm : Datum)
  deriving DecidableEq, Repr

/-- **§ 80 Abs 1 Satz 4:** Innerhalb von drei Monaten ab Erteilung (reiner Zeitablauf, ohne Verschiebung), nicht vor der Erteilung. -/
def vorausTraegt80 (erteiltAm gewaehrtAm : Datum) : Bool :=
  !Datum.lt gewaehrtAm erteiltAm && !Datum.lt (erteiltAm.plusMonate 3) gewaehrtAm

/-- Trägt die Zustimmung den Kredit? Eine im Voraus erteilte höchstens drei Monate. -/
def zustimmungTraegt80 : Zustimmung80 → Bool
  | .keine => false
  | .beimKredit => true
  | .imVoraus e g => vorausTraegt80 e g

/-- Ein Kredit (oder eine gleichgestellte Entnahme). -/
structure Kredit80 where
  empfaenger : Empfaenger80
  /-- Kredit, oder Entnahme über die zustehende Vergütung hinaus (auch Vorschüsse). -/
  kreditOderUebermaessigeEntnahme : Bool
  /-- Betrag in Cent. -/
  betrag : Nat
  /-- Monatsgehalt in Cent (`none`: unbekannt). -/
  monatsgehalt : Option Nat
  /-- Die ausdrückliche Zustimmung des Aufsichtsrats. -/
  zustimmung : Zustimmung80
  deriving DecidableEq, Repr

/-- **§ 80 Abs 2:** Fällt der Kredit unter Abs 1? Nicht, wenn er ein Monatsgehalt nicht übersteigt; ohne Angabe des Gehalts `offen`.
    * @key p80/abs2 -/
def uebersteigtMonatsgehalt80 (betrag : Nat) (monatsgehalt : Option Nat) : Wertung :=
  match monatsgehalt with
  | none => .offen
  | some m => Wertung.ofBool (decide (m < betrag))

/-- **§ 80 Abs 1 bis 3:** Braucht der Kredit die Zustimmung? Nur für die genannten Empfänger, nur Kredit oder gleichgestellte Entnahme, nur über ein
    Monatsgehalt.
    * @key p80/abs1/satz6 -/
def zustimmungNoetig80 (k : Kredit80) : Wertung :=
  Wertung.und (Wertung.ofBool (k.kreditOderUebermaessigeEntnahme && k.empfaenger != .andere)) (uebersteigtMonatsgehalt80 k.betrag k.monatsgehalt)

/-- **§ 80 Abs 1:** Zulässigkeit: ohne nötige ausdrückliche Zustimmung (auch eine im Voraus erteilte nach mehr als drei Monaten) `ausgeschlossen`;
    sonst folgt aus § 80 nichts.
    * @key p80/abs1/satz1 -/
def kreditZulaessig80 (tag : Datum) (k : Kredit80) : Option Ausgang :=
  giltAb beginn80 tag
    (if zustimmungTraegt80 k.zustimmung then .nichtGeregelt
     else match zustimmungNoetig80 k with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen)

/-- **§ 80 Abs 4:** Wurde entgegen Abs 1 bis 3 Kredit gewährt, ist er ohne Rücksicht auf Vereinbarungen sofort zurückzuzahlen, außer der Aufsichtsrat
    stimmt nachträglich zu.
    * @key p80/abs4 -/
def sofortZurueckzuzahlen80 (tag : Datum) (k : Kredit80) (nachtraeglicheZustimmung : Bool) : Option Ausgang :=
  (kreditZulaessig80 tag k).map (fun a =>
    match a with
    | .ausgeschlossen => if nachtraeglicheZustimmung then .ausgeschlossen else .besteht
    | .offen => if nachtraeglicheZustimmung then .ausgeschlossen else .offen
    | _ => .nichtGeregelt)

/-- **§ 80 Abs 1 Satz 4:** Trägt eine im Voraus erteilte Zustimmung den Kredit? Nur innerhalb von drei Monaten ab Erteilung (reiner Zeitablauf, ohne
    Verschiebung).
    * @key p80/abs1/satz4 -/
def vorausZustimmungTraegt80 (tag erteiltAm gewaehrtAm : Datum) : Option Bool :=
  giltAb beginn80 tag (vorausTraegt80 erteiltAm gewaehrtAm)

/-- Was dem Zustimmungsbeschluss fehlt. -/
inductive Mangel80 where
  /-- Verzinsung nicht geregelt. -/
  | verzinsung
  /-- Rückzahlung nicht geregelt. -/
  | rueckzahlung
  deriving DecidableEq, Repr

/-- **§ 80 Abs 1 Satz 5:** Der Beschluss hat auch Verzinsung und Rückzahlung zu regeln.
    * @key p80/abs1/satz5 -/
def maengelZustimmung80 (tag : Datum) (verzinsung rueckzahlung : Bool) : Option (List Mangel80) :=
  giltAb beginn80 tag ((if verzinsung then [] else [.verzinsung]) ++ (if rueckzahlung then [] else [.rueckzahlung]))

/-! ## Berichte, Kontrollsystem, Verlust (§§ 81 bis 83) -/

/-- Anlass eines Berichts. -/
inductive Anlass81 where
  /-- Jahresbericht. -/
  | jahresbericht
  /-- Quartalsbericht. -/
  | quartalsbericht
  /-- Wichtiger Anlass. -/
  | wichtigerAnlass
  /-- Umstand von erheblicher Bedeutung für Rentabilität oder Liquidität. -/
  | rentabilitaetOderLiquiditaet
  deriving DecidableEq, Repr

/-- Empfänger eines Berichts. -/
inductive An81 where
  /-- Der Aufsichtsrat. -/
  | aufsichtsrat
  /-- Der Vorsitzende des Aufsichtsrats. -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- **§ 81 Abs 1:** An wen? Bei wichtigem Anlass an den Vorsitzenden, sonst an den Aufsichtsrat.
    * @key p81/abs1/satz1
    * @key p81/abs1/satz2
    * @key p81/abs1/satz3 -/
def empfaenger81 (tag : Datum) (a : Anlass81) : Option An81 :=
  giltAb beginn81 tag (match a with | .wichtigerAnlass => .vorsitzender | _ => .aufsichtsrat)

/-- **§ 81 Abs 1 Satz 3:** Ist unverzüglich zu berichten? Nur beim wichtigen Anlass und bei Umständen für Rentabilität oder Liquidität.
    * @key p81/abs1/satz3 -/
def unverzueglich81 (tag : Datum) (a : Anlass81) : Option Bool :=
  giltAb beginn81 tag (a == .wichtigerAnlass || a == .rentabilitaetOderLiquiditaet)

/-- Was an der Form fehlt. -/
inductive Mangel81 where
  /-- Nicht schriftlich. -/
  | nichtSchriftlich
  /-- Trotz Verlangens nicht mündlich erläutert. -/
  | nichtErlaeutert
  /-- Nicht jedem Aufsichtsratsmitglied ausgehändigt. -/
  | nichtAnAlle
  deriving DecidableEq, Repr

/-- **§ 81 Abs 2:** Jahres- und Quartalsberichte schriftlich, auf Verlangen mündlich zu erläutern, jedem Mitglied auszuhändigen; Sonderberichte
    schriftlich oder mündlich (dann keine Mängel).
    * @key p81/abs2/satz1
    * @key p81/abs2/satz2 -/
def maengelBericht81 (tag : Datum) (a : Anlass81) (schriftlich erlaeuterungVerlangt erlaeutert anAlleAusgehaendigt : Bool) : Option (List Mangel81) :=
  giltAb beginn81 tag
    (if a == .wichtigerAnlass || a == .rentabilitaetOderLiquiditaet then []
     else (if schriftlich then [] else [.nichtSchriftlich])
       ++ (if erlaeuterungVerlangt && !erlaeutert then [.nichtErlaeutert] else [])
       ++ (if anAlleAusgehaendigt then [] else [.nichtAnAlle]))

/-- Welche Quartale (1 bis 4) eines Jahres, das im Monat `startMonat` beginnt, haben keinen Bericht? `berichtsMonate`: Monate 1 bis 12. -/
def fehlendeQuartale81 (startMonat : Nat) (berichtsMonate : List Nat) : List Nat :=
  [1, 2, 3, 4].filter (fun q => !berichtsMonate.any (fun m => decide (1 ≤ m ∧ m ≤ 12) && (m + 12 - startMonat) % 12 / 3 + 1 == q))

/-- **§ 81 Abs 1 Satz 2:** Ist mindestens vierteljährlich berichtet? Ob die Quartale des Kalender- oder des Geschäftsjahres gemeint sind, sagt der Satz
    nicht: Sind beide Rechnungen gleich, steht das Ergebnis fest, sonst `offen`. `gjBeginnMonat` außerhalb 1 bis 12: `none`.
    * @key p81/abs1/satz2 -/
def quartalsberichte81 (tag : Datum) (gjBeginnMonat : Nat) (berichtsMonate : List Nat) : Option Wertung :=
  if gjBeginnMonat < 1 || 12 < gjBeginnMonat then none
  else giltAb beginn81 tag
    (let kalender := (fehlendeQuartale81 1 berichtsMonate).isEmpty
     let geschaeftsjahr := (fehlendeQuartale81 gjBeginnMonat berichtsMonate).isEmpty
     if kalender == geschaeftsjahr then Wertung.ofBool kalender else .offen)

/-- **§ 82:** Rechnungswesen und internes Kontrollsystem, die den Anforderungen entsprechen, sind zu führen. Wertung je Teil.
    * @key p82/t1 -/
def pflichtErfuellt82 (tag : Datum) (rechnungswesenEntspricht kontrollsystemEntspricht : Wertung) : Option Wertung :=
  giltAb beginn82 tag (Wertung.und rechnungswesenEntspricht kontrollsystemEntspricht)

/-- Verlust in Höhe von mindestens dem halben Grundkapital (genau die Hälfte zählt). -/
def halbesKapital83 (verlust grundkapital : Nat) : Bool := decide (grundkapital ≤ 2 * verlust)

/-- **§ 83:** Zeigt eine Jahres- oder Zwischenbilanz oder ist anzunehmen, dass ein Verlust in Höhe des halben Grundkapitals besteht, ist unverzüglich
    die Hauptversammlung einzuberufen und ihr davon Anzeige zu machen. `verlustLautBilanz`: `none`, wenn keine Bilanz ihn ausweist.
    * @key p83/t1 -/
def einberufungspflicht83 (tag : Datum) (verlustLautBilanz : Option Nat) (grundkapital : Nat) (verlustAnzunehmen : Wertung) : Option Ausgang :=
  giltAb beginn80 tag
    (let bilanz : Wertung := match verlustLautBilanz with
       | some v => Wertung.ofBool (halbesKapital83 v grundkapital)
       | none => .nein
     folgeWenn (Wertung.oder bilanz verlustAnzunehmen))

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩
private def gj : Datum := ⟨2026, 1, 1⟩

/-- Verbote und Ausnahme: nur das Mandat hat die Ausnahme. -/
theorem wettbewerb79_beispiele :
    verstoss79 heute gj .unternehmenBetreiben .nein .nein = some .besteht ∧
    verstoss79 heute gj .unternehmenBetreiben .ja .ja = some .ausgeschlossen ∧
    verstoss79 heute gj .geschaefteEigeneRechnung .ja .nein = some .besteht ∧
    verstoss79 heute gj .geschaefteFremdeRechnung .ja .nein = some .besteht ∧
    verstoss79 heute gj .geschaefteEigeneRechnung .nein .nein = some .nichtGeregelt ∧
    verstoss79 heute gj .geschaefteEigeneRechnung .offen .nein = some .offen ∧
    verstoss79 heute gj .persoenlichHaftend .nein .nein = some .besteht ∧
    verstoss79 heute gj (.aufsichtsratsmandat false false) .nein .nein = some .besteht ∧
    verstoss79 heute gj (.aufsichtsratsmandat true true) .nein .nein = some .nichtGeregelt ∧
    verstoss79 heute gj (.aufsichtsratsmandat true false) .nein .nein = some .offen ∧
    verstoss79 heute gj (.aufsichtsratsmandat false true) .nein .nein = some .offen ∧
    verstoss79 heute gj (.aufsichtsratsmandat false false) .nein .ja = some .ausgeschlossen ∧
    verstoss79 heute gj .andere .ja .nein = some .nichtGeregelt ∧
    verstoss79 heute gj .unternehmenBetreiben .nein .offen = some .offen ∧
    verstoss79 ⟨2015, 7, 19⟩ gj .unternehmenBetreiben .nein .nein = none := by decide

/-- Ansprüche: Schadenersatz immer, der Rest nach der Rechnung; nebeneinander mit Schadenersatz ausgeschlossen. -/
theorem anspruch79_beispiele :
    anspruch79 heute gj .besteht .unternehmenBetreiben .schadenersatz = some .besteht ∧
    anspruch79 heute gj .besteht .geschaefteEigeneRechnung .eintritt = some .besteht ∧
    anspruch79 heute gj .besteht .geschaefteFremdeRechnung .eintritt = some .nichtGeregelt ∧
    anspruch79 heute gj .besteht .geschaefteFremdeRechnung .herausgabe = some .besteht ∧
    anspruch79 heute gj .besteht .geschaefteFremdeRechnung .abtretung = some .besteht ∧
    anspruch79 heute gj .besteht .geschaefteEigeneRechnung .herausgabe = some .nichtGeregelt ∧
    anspruch79 heute gj .offen .persoenlichHaftend .schadenersatz = some .offen ∧
    anspruch79 heute gj .ausgeschlossen .persoenlichHaftend .schadenersatz = some .nichtGeregelt ∧
    nebeneinander79 heute gj .schadenersatz .eintritt = some .ausgeschlossen ∧
    nebeneinander79 heute gj .herausgabe .schadenersatz = some .ausgeschlossen ∧
    nebeneinander79 heute gj .eintritt .herausgabe = some .nichtGeregelt ∧
    nebeneinander79 heute gj .schadenersatz .schadenersatz = some .nichtGeregelt := by decide

/-- Verjährung: Fristende an Werktag, an Samstag (offen), an Feiertag (Mariä Himmelfahrt), ohne vollständige Kenntnis fünf Jahre. -/
theorem verjaehrung79_beispiele :
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ gj [some ⟨2026, 5, 7⟩] [some ⟨2026, 4, 1⟩] = some (.am ((⟨2026, 8, 7⟩ : Datum).toTag)) ∧
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ gj [some ⟨2026, 5, 8⟩] [some ⟨2026, 4, 1⟩] = some (.offen (⟨2026, 8, 8⟩ : Datum).toTag (⟨2026, 8, 10⟩ : Datum).toTag) ∧
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ gj [some ⟨2026, 5, 15⟩] [] = some (.am ((⟨2026, 8, 17⟩ : Datum).toTag)) ∧
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ gj [some ⟨2026, 5, 9⟩] [] = some (.am ((⟨2026, 8, 10⟩ : Datum).toTag)) ∧
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ gj [some ⟨2026, 5, 7⟩] [none] = some (.am ((⟨2031, 1, 15⟩ : Datum).toTag)) := by decide

/-- Kredite: Personen, Monatsgehalt genau, Zustimmung, Rückzahlung, Vorauszustimmung. -/
theorem kredit80_beispiele :
    zustimmungsorgan80 heute .vorstandsmitglied = some .eigener ∧
    zustimmungsorgan80 heute .ehegatteOderKind = some .eigener ∧
    zustimmungsorgan80 heute .dritterFuerRechnung = some .eigener ∧
    zustimmungsorgan80 heute .leitenderAngestellter = some .eigener ∧
    zustimmungsorgan80 heute .verbundenesUnternehmen = some .herrschend ∧
    zustimmungsorgan80 heute .andere = some .keiner ∧
    leitenderAngestellter80 true true false = true ∧
    leitenderAngestellter80 true false true = true ∧
    leitenderAngestellter80 false false true = false ∧
    leitenderAngestellter80 true false false = false ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500000, some 500000, .keine⟩ = some .nichtGeregelt ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .keine⟩ = some .ausgeschlossen ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .beimKredit⟩ = some .nichtGeregelt ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, none, .keine⟩ = some .offen ∧
    kreditZulaessig80 heute ⟨.andere, true, 500001, some 500000, .keine⟩ = some .nichtGeregelt ∧
    kreditZulaessig80 heute ⟨.ehegatteOderKind, false, 500001, some 500000, .keine⟩ = some .nichtGeregelt ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .keine⟩ false = some .besteht ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .keine⟩ true = some .ausgeschlossen ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 100, some 500000, .keine⟩ false = some .nichtGeregelt ∧
    vorausZustimmungTraegt80 heute ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = some true ∧
    vorausZustimmungTraegt80 heute ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = some false ∧
    vorausZustimmungTraegt80 heute ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = some false ∧
    maengelZustimmung80 heute true false = some [.rueckzahlung] ∧
    maengelZustimmung80 heute false true = some [.verzinsung] := by decide

/-- Berichte: Empfänger, Eile, Form, Quartale. -/
theorem berichte81_beispiele :
    empfaenger81 heute .wichtigerAnlass = some .vorsitzender ∧
    empfaenger81 heute .rentabilitaetOderLiquiditaet = some .aufsichtsrat ∧
    empfaenger81 heute .jahresbericht = some .aufsichtsrat ∧
    unverzueglich81 heute .wichtigerAnlass = some true ∧
    unverzueglich81 heute .rentabilitaetOderLiquiditaet = some true ∧
    unverzueglich81 heute .quartalsbericht = some false ∧
    maengelBericht81 heute .jahresbericht false true false false = some [.nichtSchriftlich, .nichtErlaeutert, .nichtAnAlle] ∧
    maengelBericht81 heute .quartalsbericht true false false true = some [] ∧
    maengelBericht81 heute .wichtigerAnlass false true false false = some [] ∧
    fehlendeQuartale81 1 [2, 5, 8, 11] = [] ∧
    fehlendeQuartale81 1 [1, 2, 3, 12] = [2, 3] ∧
    pflichtErfuellt82 heute .ja .nein = some .nein ∧
    pflichtErfuellt82 heute .ja .offen = some .offen := by decide

/-- Halbes Grundkapital: genau die Hälfte zählt, ein Cent weniger nicht; die Annahme genügt. -/
theorem verlust83_beispiele :
    einberufungspflicht83 heute (some 3500000) 7000000 .nein = some .besteht ∧
    einberufungspflicht83 heute (some 3499999) 7000000 .nein = some .nichtGeregelt ∧
    einberufungspflicht83 heute none 7000000 .ja = some .besteht ∧
    einberufungspflicht83 heute (some 0) 7000000 .ja = some .besteht ∧
    einberufungspflicht83 heute none 7000000 .offen = some .offen ∧
    einberufungspflicht83 ⟨2009, 7, 31⟩ none 7000000 .ja = none := by decide

/-! ## Grenztage und Grenzfälle -/

set_option maxRecDepth 40000 in
/-- Beginn der gelesenen Fassungen der §§ 79 bis 83. -/
theorem grenztage79_bis_83 :
    (anspruch79 ⟨2015, 7, 19⟩ gj .ausgeschlossen .unternehmenBetreiben .schadenersatz).isNone ∧
    (anspruch79 ⟨2015, 7, 20⟩ gj .ausgeschlossen .unternehmenBetreiben .schadenersatz).isSome ∧
    (nebeneinander79 ⟨2015, 7, 19⟩ gj .schadenersatz .eintritt).isNone ∧
    (nebeneinander79 ⟨2015, 7, 20⟩ gj .schadenersatz .eintritt).isSome ∧
    (zustimmungsorgan80 ⟨2009, 7, 31⟩ .vorstandsmitglied).isNone ∧
    (zustimmungsorgan80 ⟨2009, 8, 1⟩ .vorstandsmitglied).isSome ∧
    (kreditZulaessig80 ⟨2009, 7, 31⟩ ⟨.vorstandsmitglied, true, 100, some 10, .keine⟩).isNone ∧
    (kreditZulaessig80 ⟨2009, 8, 1⟩ ⟨.vorstandsmitglied, true, 100, some 10, .keine⟩).isSome ∧
    (vorausZustimmungTraegt80 ⟨2009, 7, 31⟩ ⟨2009, 8, 1⟩ ⟨2009, 9, 1⟩).isNone ∧
    (vorausZustimmungTraegt80 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩ ⟨2009, 9, 1⟩).isSome ∧
    (maengelZustimmung80 ⟨2009, 7, 31⟩ true true).isNone ∧
    (maengelZustimmung80 ⟨2009, 8, 1⟩ true true).isSome ∧
    (einberufungspflicht83 ⟨2009, 7, 31⟩ none 100 .ja).isNone ∧
    (einberufungspflicht83 ⟨2009, 8, 1⟩ none 100 .ja).isSome ∧
    (empfaenger81 ⟨1997, 9, 30⟩ .wichtigerAnlass).isNone ∧
    (empfaenger81 ⟨1997, 10, 1⟩ .wichtigerAnlass).isSome ∧
    (unverzueglich81 ⟨1997, 9, 30⟩ .wichtigerAnlass).isNone ∧
    (unverzueglich81 ⟨1997, 10, 1⟩ .wichtigerAnlass).isSome ∧
    (maengelBericht81 ⟨1997, 9, 30⟩ .jahresbericht true true true true).isNone ∧
    (maengelBericht81 ⟨1997, 10, 1⟩ .jahresbericht true true true true).isSome ∧
    (quartalsberichte81 ⟨1997, 9, 30⟩ 1 []).isNone ∧
    (quartalsberichte81 ⟨1997, 10, 1⟩ 1 []).isSome ∧
    (pflichtErfuellt82 ⟨1998, 6, 30⟩ .ja .ja).isNone ∧
    (pflichtErfuellt82 ⟨1998, 7, 1⟩ .ja .ja).isSome ∧
    (verjaehrung79 argKalender ⟨2015, 7, 19⟩ gj [] []).isNone ∧
    (verjaehrung79 argKalender ⟨2015, 7, 20⟩ gj [] []).isSome := by decide

/-- Fehlende Quartale, Monat 1 und 12 zählen; offene Zustimmung und fehlende Bilanz. -/
theorem quartale81_und_offene_faelle :
    fehlendeQuartale81 1 [] = [1, 2, 3, 4] ∧
    fehlendeQuartale81 1 [1] = [2, 3, 4] ∧
    fehlendeQuartale81 1 [12] = [1, 2, 3] ∧
    fehlendeQuartale81 1 [13, 0] = [1, 2, 3, 4] ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 100, none, .keine⟩ true = some .ausgeschlossen ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 100, none, .keine⟩ false = some .offen ∧
    einberufungspflicht83 heute none 100 .nein = some .nichtGeregelt := by decide

/-- Zustimmung und Kredit am selben Tag tragen; ein Bericht im April deckt das zweite Quartal. -/
theorem vorauszustimmung80_selber_tag :
    vorausZustimmungTraegt80 heute ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    fehlendeQuartale81 1 [4] = [1, 3, 4] := by decide

/-- Kalender- oder Geschäftsjahr (Beginn im Februar): gleiche Rechnung steht fest, verschiedene ist offen. -/
theorem quartale81_lesarten :
    quartalsberichte81 heute 1 [3, 4, 7, 10] = some .ja ∧
    quartalsberichte81 heute 2 [1, 4, 7, 10] = some .ja ∧
    quartalsberichte81 heute 2 [3, 4, 7, 10] = some .offen ∧
    quartalsberichte81 heute 2 [1, 2, 7, 10] = some .offen ∧
    quartalsberichte81 heute 2 [] = some .nein ∧
    quartalsberichte81 heute 0 [] = none ∧
    quartalsberichte81 heute 12 [1, 4, 7, 10] = some .ja ∧
    quartalsberichte81 heute 13 [] = none := by decide

/-- Geschäftsjahr 2015 oder früher: keine Antwort; das erste nach dem 31. Dezember 2015 schon. -/
theorem wettbewerb79_geschaeftsjahr :
    verstoss79 heute ⟨2015, 12, 31⟩ .unternehmenBetreiben .nein .nein = none ∧
    verstoss79 heute ⟨2016, 1, 1⟩ .unternehmenBetreiben .nein .nein = some .besteht ∧
    anspruch79 heute ⟨2015, 1, 1⟩ .besteht .unternehmenBetreiben .schadenersatz = none ∧
    nebeneinander79 heute ⟨2015, 1, 1⟩ .schadenersatz .eintritt = none ∧
    verjaehrung79 argKalender ⟨2026, 1, 15⟩ ⟨2015, 1, 1⟩ [] [] = none := by decide

/-- Eine im Voraus erteilte Zustimmung trägt höchstens drei Monate. -/
theorem kredit80_vorauszustimmung :
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .imVoraus ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩⟩ = some .nichtGeregelt ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .imVoraus ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩⟩ = some .ausgeschlossen ∧
    kreditZulaessig80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .imVoraus ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩⟩ = some .ausgeschlossen ∧
    sofortZurueckzuzahlen80 heute ⟨.vorstandsmitglied, true, 500001, some 500000, .imVoraus ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩⟩ false = some .besteht := by decide

end AustrianLawLean.AktG.VorstandPflichten
