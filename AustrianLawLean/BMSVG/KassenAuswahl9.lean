import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ESAEG.Erstattung

/-!
# Auswahl, Beitritt und Wechsel der BV-Kasse (§§ 9 bis 13 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 9 (`NOR40094090`), § 10 (`NOR40094091`), § 11 (`NOR40263084`), § 12 (`NOR40227692`), § 13 (`NOR40094094`).

Zitate:
* **§ 9 BMSVG** (`NOR40094090`):
  * § 9 Abs 1: „Die Auswahl der BV-Kasse hat durch eine Betriebsvereinbarung nach § 97 Abs. 1 Z 1b ArbVG oder gleichartigen österreichischen Rechtsvorschriften rechtzeitig zu erfolgen, es sei denn, der Arbeitgeber war bereits zu einer Auswahl einer BV-Kasse nach § 53 Abs. 1 verpflichtet oder hat bereits eine BV-Kasse nach § 65 Abs. 1 ausgewählt und einen Beitrittsvertrag abgeschlossen.“
  * § 9 Abs 2 Satz 1: „Für Arbeitnehmer, die von keinem Betriebsrat vertreten sind, hat die Auswahl der BV-Kasse durch den Arbeitgeber rechtzeitig zu erfolgen, es sei denn, der Arbeitgeber war bereits zu einer Auswahl einer BV-Kasse nach § 53 Abs. 1 verpflichtet oder hat bereits eine BV-Kasse nach § 65 Abs. 1 ausgewählt und einen Beitrittsvertrag abgeschlossen.“
  * § 9 Abs 2 Satz 2: „Über die beabsichtigte Auswahl der BV-Kasse sind alle Arbeitnehmer binnen einer Woche schriftlich zu informieren.“
  * § 9 Abs 2 Satz 3: „Wenn mindestens ein Drittel der Arbeitnehmer binnen zwei Wochen gegen die beabsichtigte Auswahl schriftlich Einwände erhebt, muss der Arbeitgeber eine andere BV-Kasse vorschlagen.“
  * § 9 Abs 2 Satz 4: „Auf Verlangen dieser Arbeitnehmer ist eine kollektivvertragsfähige freiwillige Interessenvertretung der Arbeitnehmer zu den weiteren Beratungen über diesen Vorschlag bei zu ziehen.“
  * § 9 Abs 2 Satz 5: „Wird trotz Einbeziehung einer kollektivvertragsfähigen freiwilligen Interessenvertretung der Arbeitnehmer binnen zwei Wochen kein Einvernehmen über die Auswahl der BV-Kasse erzielt, hat über Antrag eines der beiden Streitteile die Schlichtungsstelle gemäß § 144 ArbVG oder gleichartigen österreichischen Rechtsvorschriften über die Auswahl der BV-Kasse zu entscheiden.“
  * § 9 Abs 2 Satz 6: „Streitteile im Sinne des § 144 ArbVG oder gleichartiger österreichischer Rechtsvorschriften in einem solchen Verfahren sind der Arbeitgeber einerseits und die kollektivvertragsfähige freiwillige Interessenvertretung der Arbeitnehmer andererseits.“
  * § 9 Abs 3: „Der Arbeitgeber hat die Einleitung eines Verfahrens bei der Schlichtungsstelle innerhalb der Frist nach § 10 Abs. 1 dem zuständigen Träger der Krankenversicherung unverzüglich zu melden.“
  * § 9 Abs 4: „Die Schlichtungsstelle hat die BV-Kasse und den zuständigen Träger der Krankenversicherung über die Entscheidung schriftlich zu informieren.“
  * § 9 Abs 5: „Sind bei Beendigung des Arbeitsverhältnisses noch Beiträge nach den §§ 6 und 7 samt Verzugszinsen nach einer Sozialversicherungsprüfung gemäß § 41a ASVG zu leisten, sind diese Beiträge samt Verzugszinsen vom jeweiligen Träger der Krankenversicherung an die BV-Kasse des bisherigen Arbeitgebers weiterzuleiten.“
  * § 9 Abs 6: „Beiträge, die mangels Auswahl einer BV-Kasse noch nicht weitergeleitet werden können, sind bis zur Weiterleitung an die BV-Kasse entsprechend § 446 ASVG zu veranlagen.“
* **§ 10 BMSVG** (`NOR40094091`):
  * § 10 Abs 1: „Hat der Arbeitgeber nicht spätestens nach sechs Monaten ab dem Beginn des Arbeitsverhältnisses des Arbeitnehmers, für den der Arbeitgeber erstmalig Beiträge nach den §§ 6 oder 7 zu leisten hat, mit einer BV-Kasse einen Beitrittsvertrag nach § 11 abgeschlossen, ist das Zuweisungsverfahren nach § 27a einzuleiten.“
  * § 10 Abs 2 Satz 1: „Wird binnen der Frist nach Abs. 1 ein Antrag nach § 97 Abs. 2 ArbVG, § 9 Abs. 2 oder gleichartigen österreichischen Rechtsvorschriften über die Auswahl der BV-Kasse bei der Schlichtungsstelle nach § 144 ArbVG oder gleichartigen österreichischen Rechtsvorschriften eingebracht, wird der Ablauf dieser Frist für die Dauer des Verfahrens bei der Schlichtungsstelle gehemmt.“
  * § 10 Abs 2 Satz 2: „Die Hemmung beginnt mit dem Tag der Antragstellung.“
  * § 10 Abs 3: „Schließt der Arbeitgeber nicht binnen 14 Tagen nach Zugang des Beschlusses der Schlichtungsstelle oder, sofern die verbliebene Frist nach Abs. 1 länger ist, nicht innerhalb dieser Frist einen Beitrittsvertrag mit der ausgewählten BV-Kasse ab, findet § 27a Abs. 6 und 7 Anwendung.“
* **§ 11 BMSVG** (`NOR40263084`):
  * § 11 Abs 1: „Der Beitrittsvertrag ist zwischen der BV-Kasse und dem beitretenden Arbeitgeber abzuschließen.“
  * § 11 Abs 2 Satz 1: „Der Beitrittsvertrag hat insbesondere zu enthalten:“
  * § 11 Abs 2 Z 1: „die ausgewählte BV-Kasse;“
  * § 11 Abs 2 Z 2: „Grundsätze der Veranlagungspolitik;“
  * § 11 Abs 2 Z 3: „die näheren Voraussetzungen für die Kündigung des Beitrittsvertrages;“
  * § 11 Abs 2 Z 4: „die Höhe der Verwaltungskosten gemäß § 29 Abs. 2 Z 5;“
  * § 11 Abs 2 Z 5: „die Meldepflichten des Arbeitgebers gegenüber der BV-Kasse;“
  * § 11 Abs 2 Z 6: „eine allfällige Zinsgarantie einschließlich eines Hinweises auf die Angaben in den Veranlagungsbestimmungen gemäß § 24 Abs. 2;“
  * § 11 Abs 2 Z 7: „alle Dienstgeberkontonummern des beitretenden Arbeitgebers;“
  * § 11 Abs 2 Z 8: „Art und Berechnungsweise der Barauslagen, die die BV-Kasse gemäß § 26 Abs. 3 Z 1 verrechnen darf.“
  * § 11 Abs 3: „Lehnt die BV-Kasse ein gesetzesgemäßes Anbot eines Arbeitgebers zum Abschluss eines Beitrittvertrages ab, hat sie trotzdem, sofern der Arbeitgeber schriftlich auf einem Vertragsabschluss besteht, das Anbot anzunehmen (Kontrahierungszwang), und zwar zu den gleichen Bedingungen wie für ihre sonst üblicherweise abgeschlossenen Beitrittsverträge mit anderen Arbeitgebern, insbesondere zu den gleichen Verwaltungskosten gemäß § 29 Abs. 2 Z 5.“
  * § 11 Abs 4 Satz 1: „Ist die BV-Kasse in einem Fall der Inanspruchnahme des Kontrahierungszwangs durch einen Arbeitgeber gemäß Abs. 3 der Ansicht, dass die Verwaltungskosten gemäß § 29 Abs. 2 Z 5 und/oder sonstige Vertragsbedingungen aus kaufmännischen Gründen bei diesem Arbeitgeber nicht angemessen sind, kann sie innerhalb eines halben Jahres nach erfolgtem Vertragsabschluss die Angemessenheit der Verwaltungskosten oder die sonstigen Vertragsbedingungen im Einzelfall beim örtlich zuständigen Gerichtshof in Arbeits- und Sozialrechtssachen überprüfen lassen.“
  * § 11 Abs 4 Satz 2: „Der Gerichtshof hat im Einzelfall die Verwaltungskosten auf einen von der BV-Kasse nachzuweisenden angemessenen Prozentsatz und/oder angemessene Vertragsbedingungen festzusetzen.“
  * § 11 Abs 4 Satz 3: „Die Differenz zwischen den vom Gerichtshof festgesetzten höheren Verwaltungskosten zu den Verwaltungskosten der BV-Kasse gemäß § 29 Abs. 2 Z 5 ist vom Arbeitgeber zu tragen.“
* **§ 12 BMSVG** (`NOR40227692`):
  * § 12 Abs 1 Satz 1: „Eine Kündigung des Beitrittsvertrages durch den Arbeitgeber oder durch die BV-Kasse oder einvernehmliche Beendigung des Beitrittsvertrages ist nur rechtswirksam, wenn die Übertragung der Abfertigungsanwartschaften auf eine andere BV-Kasse sichergestellt ist.“
  * § 12 Abs 1 Satz 2: „Die Kündigung oder einvernehmliche Beendigung des Beitrittsvertrages kann rechtswirksam nur für alle von diesem Beitrittsvertrag erfassten Anwartschaftsberechtigten gemeinsam erfolgen.“
  * § 12 Abs 2 Satz 1: „Die Kündigung oder einvernehmliche Beendigung des Beitrittsvertrages darf nur mit Wirksamkeit zum Bilanzstichtag der BV-Kasse ausgesprochen werden.“
  * § 12 Abs 2 Satz 2: „Die Frist für die Kündigung des Beitrittsvertrages beträgt sechs Monate.“
  * § 12 Abs 2 Satz 3: „Die einvernehmliche Beendigung des Beitrittsvertrages wird frühestens zu dem Bilanzstichtag der BV-Kasse wirksam, der zumindest drei Monate nach der Vereinbarung der einvernehmlichen Beendigung des Beitrittsvertrages liegt.“
  * § 12 Abs 3 Satz 1: „Die Übertragung der Abfertigungsanwartschaften auf die neue BV-Kasse hat binnen fünf Bankarbeitstagen nach Ende des zweiten Monats nach dem Bilanzstichtag der BV-Kasse zu erfolgen, wobei zu diesem Monatsende eine Ergebniszuweisung unter Berücksichtigung einer allfälligen Garantieleistung gemäß § 24 vorzunehmen ist.“
  * § 12 Abs 3 Satz 2: „Nach Übertragung hervorkommende, noch zu diesen Abfertigungsanwartschaften gehörige Beträge sind als Nachtragsüberweisung unverzüglich auf die neue BV-Kasse zu übertragen.“
  * § 12 Abs 3 Satz 3: „Ab dem Bilanzstichtag sind die Abfertigungsbeiträge unabhängig davon, ob sie noch vor dem Bilanzstichtag gelegene Monate betreffen, an die neue BV-Kasse zu überweisen.“
  * § 12 Abs 4: „§ 9 Abs. 1 und 2 ist auf einen Wechsel der BV-Kasse (Abs. 1), der auf Verlangen des Arbeitgebers, des Betriebsrates oder in Betrieben ohne Betriebsrat eines Drittels der Arbeitnehmer erfolgt, anzuwenden.“
* **§ 13 BMSVG** (`NOR40094094`):
  * § 13: „Die Arbeitgeber sowie die Anwartschaftsberechtigten sind verpflichtet, den BV-Kassen über alle für das Vertragsverhältnis und für die Verwaltung der Anwartschaft sowie für die Prüfung von Auszahlungsansprüchen maßgebenden Umstände unverzüglich wahrheitsgemäß Auskunft zu erteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln

* § 73 Abs 4: §§ 9 und 10 in der Fassung BGBl. I Nr. 36/2005 ab 1. Juli 2005.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Normsuchen `BMSVG §9`, `§10`, `§11`, `§12`, `§13`:
je 0 Treffer. Suche `BMVG` (Justiz 4, VwGH 5 Treffer): keine Entscheidung zu diesen
Paragraphen. Die 26 Treffer der VwGH-Suche `BMSVG` und die 4 beim VfGH wurden nicht auf diese
Paragraphen geprüft.

## Spannungen

## Befunde

* **Ein Drittel heißt „mindestens“ (`bmsvg_drittel_grenze`):** Bei neun Arbeitnehmern reichen drei
  Einwände, zwei nicht.
* **Die Schlichtungsstelle hält die Frist an (`bmsvg_hemmung_beispiel`):** Danach bleiben mindestens
  14 Tage nach Zugang des Beschlusses; ein freier letzter Tag rückt sie.
* **Wechsel nur zum Bilanzstichtag (`bmsvg_kuendigung_sechs_monate`).**

**Annahmen:** Die Frist zur Information (§ 9 Abs 2 Satz 2) zählt ab dem Tag, an dem die beabsichtigte
Wahl feststeht; der Wortlaut nennt keinen Beginn. Die Frist des § 10 Abs 1 läuft ab dem Beginn des
ersten beitragspflichtigen Arbeitsverhältnisses; die Hemmung umfasst den Tag der Antragstellung und
den Tag des Verfahrensendes. Für freie Dienstverhältnisse gelten § 9 Abs 2 Satz 4 bis 6, Abs 3 und 4
und § 10 Abs 2 und 3 nicht (§ 1 Abs 1a Z 2, `BMSVG.GeltungBegriffe2.anwendbar`); `vertretungBeizuziehen`,
`meldepflichtSchlichtung`, `ablaufNachHemmung` und `vertragNachBeschlussRechtzeitig` rechnen nur für
Arbeitsverhältnisse. Bankarbeitstage sind Montag bis Freitag ohne die eingegebenen Feiertage.

## Nicht modelliert

* @nicht-modelliert p9/abs4: Verständigung durch die Schlichtungsstelle.
* @nicht-modelliert p13/t1: Auskunftspflicht von Arbeitgeber und Anwartschaftsberechtigten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 13 BMSVG | `bmsvg_drittel_grenze`, `bmsvg_hemmung_beispiel`, `bmsvg_kuendigung_sechs_monate`

namespace AustrianLawLean.BMSVG.KassenAuswahl9

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Auf welchem Weg die BV-Kasse gewählt wird. -/
inductive Weg where
  | betriebsvereinbarung
  | arbeitgeberwahl
  | keineNeueWahl
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und Abs 2 Satz 1: mit Betriebsrat durch Betriebsvereinbarung (§ 97 Abs 1 Z 1b ArbVG),
    ohne durch den Arbeitgeber; keine neue Wahl, wenn er schon zur Wahl verpflichtet war oder eine
    Kasse gewählt und den Beitrittsvertrag abgeschlossen hat.
    @key p9/abs1
    @key p9/abs2/satz1 -/
def auswahlweg (mitBetriebsrat bereitsGebunden : Bool) : Weg :=
  if bereitsGebunden then .keineNeueWahl
  else if mitBetriebsrat then .betriebsvereinbarung else .arbeitgeberwahl

/-- § 9 Abs 2 Satz 2: schriftlich informiert binnen einer Woche.
    @key p9/abs2/satz2 -/
def informationRechtzeitig (k : Fristkalender) (absichtSteht informiert : Datum) : Wertung :=
  inFrist k (absichtSteht.plusTage 7) informiert

/-- § 9 Abs 2 Satz 3: Einwände binnen zwei Wochen.
    @key p9/abs2/satz3 -/
def einwandRechtzeitig (k : Fristkalender) (informiert einwand : Datum) : Wertung :=
  inFrist k (informiert.plusTage 14) einwand

/-- § 9 Abs 2 Satz 3: mindestens ein Drittel der Arbeitnehmer.
    @key p9/abs2/satz3 -/
def drittelErreicht (einwender arbeitnehmer : Nat) : Bool :=
  decide (0 < arbeitnehmer ∧ arbeitnehmer ≤ 3 * einwender)

/-- § 9 Abs 2 Satz 4: Auf Verlangen dieser Arbeitnehmer ist eine freiwillige Interessenvertretung
    beizuziehen.
    @key p9/abs2/satz4 -/
def vertretungBeizuziehen (drittel verlangt : Bool) : Wertung :=
  if drittel && verlangt then .ja else .offen

/-- § 9 Abs 2 Satz 5: Entscheidet die Schlichtungsstelle? Ja, wenn trotz Beiziehung der Vertretung
    binnen zwei Wochen kein Einvernehmen besteht und ein Streitteil den Antrag stellt; bei
    Einvernehmen nein.
    @key p9/abs2/satz5 -/
def schlichtungsstelleEntscheidet (beigezogen einvernehmen zweiWochenVorbei antrag : Bool) : Wertung :=
  if einvernehmen then .nein
  else if beigezogen && zweiWochenVorbei && antrag then .ja else .offen

/-- Wer vor der Schlichtungsstelle auftreten könnte. -/
inductive Beteiligter where
  | arbeitgeber
  | interessenvertretung
  | betriebsrat
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- § 9 Abs 2 Satz 6: Streitteile sind der Arbeitgeber und die freiwillige Interessenvertretung der
    Arbeitnehmer, sonst niemand. Für freie Dienstverhältnisse gilt der Satz nicht (§ 1 Abs 1a Z 2).
    @key p9/abs2/satz6 -/
def istStreitteil : Beteiligter → Bool
  | .arbeitgeber | .interessenvertretung => true
  | .betriebsrat | .arbeitnehmer => false

/-- § 9 Abs 3: Das Verfahren ist dem Träger der Krankenversicherung unverzüglich zu melden.
    @key p9/abs3 -/
def meldepflichtSchlichtung (verfahrenEingeleitet : Bool) : Wertung :=
  if verfahrenEingeleitet then .ja else .offen

/-- § 9 Abs 5: Nach einer Sozialversicherungsprüfung bei Ende des Arbeitsverhältnisses noch
    geschuldete Beiträge gehen an die Kasse des bisherigen Arbeitgebers.
    @key p9/abs5 -/
def nachzahlungAnBisherigeKasse (beiEndeNochOffen : Bool) : Wertung :=
  if beiEndeNochOffen then .ja else .offen

/-- § 9 Abs 6: Ohne gewählte Kasse werden Beiträge bis zur Weiterleitung nach § 446 ASVG veranlagt.
    @key p9/abs6 -/
def zwischenveranlagung (kasseGewaehlt : Bool) : Wertung :=
  if kasseGewaehlt then .offen else .ja

/-- § 10 Abs 1: Ende der sechs Monate ab dem Beginn des ersten beitragspflichtigen
    Arbeitsverhältnisses.
    @key p10/abs1 -/
def beitrittsfristEnde (beginn : Datum) : Datum := beginn.plusMonate 6

/-- § 10 Abs 1: Ist das Zuweisungsverfahren nach § 27a einzuleiten? `vertrag`: Tag des
    Beitrittsvertrags (`none`: noch keiner), `heute` der Tag der Prüfung. Ohne Verfahren vor der
    Schlichtungsstelle (siehe `ablaufNachHemmung`).
    @key p10/abs1 -/
def zuweisungEinzuleiten (k : Fristkalender) (beginn heute : Datum) (vertrag : Option Datum) : Wertung :=
  Wertung.nicht (inFrist k (beitrittsfristEnde beginn) (vertrag.getD heute))

/-- § 10 Abs 2 Satz 1 und 2: Antrag an die Schlichtungsstelle innerhalb der Frist hemmt ihren Ablauf
    ab dem Antragstag für die Dauer des Verfahrens: Der bei Antrag noch offene Rest (mit dem
    Antragstag) läuft nach dem Verfahrensende weiter. Ein Antrag nach Fristende hemmt nicht.
    @key p10/abs2/satz1
    @key p10/abs2/satz2 -/
def ablaufNachHemmung (altesEnde antrag verfahrensende : Datum) : Datum :=
  if Datum.le antrag altesEnde then
    verfahrensende.plusTage (altesEnde.toTag - antrag.toTag + 1)
  else altesEnde

/-- § 10 Abs 3: Ist der Beitrittsvertrag rechtzeitig? Frist: 14 Tage ab Zugang des Beschlusses oder,
    wenn länger, die verbliebene Frist nach Abs 1 (`verbliebenBis`); ein freier letzter Tag rückt
    (`inFrist`). Ohne Vertrag bis dahin gilt § 27a Abs 6 und 7.
    @key p10/abs3 -/
def vertragNachBeschlussRechtzeitig (k : Fristkalender) (zugang verbliebenBis abschluss : Datum) : Wertung :=
  Wertung.oder (inFrist k (zugang.plusTage 14) abschluss) (inFrist k verbliebenBis abschluss)

/-- Wer als Partei eines Beitrittsvertrags in Frage kommt. -/
inductive Vertragspartei where
  | bvKasse
  | arbeitgeber
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Der Beitrittsvertrag ist zwischen BV-Kasse und beitretendem Arbeitgeber zu schließen.
    @key p11/abs1 -/
def istVertragspartei : Vertragspartei → Bool
  | .bvKasse | .arbeitgeber => true
  | .arbeitnehmer => false

/-- § 11 Abs 2 Z 1 bis 8: die Mindestangaben. -/
inductive Angabe where
  | kasse
  | veranlagungsgrundsaetze
  | kuendigungsvoraussetzungen
  | verwaltungskosten
  | meldepflichten
  | zinsgarantie
  | dienstgeberkontonummern
  | barauslagen
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Was der Vertrag „insbesondere“ zu enthalten hat (nicht abschließend); die
    Zinsgarantie (Z 6) nur, wenn es eine gibt.
    @key p11/abs2/satz1
    @key p11/abs2/z1
    @key p11/abs2/z2
    @key p11/abs2/z3
    @key p11/abs2/z4
    @key p11/abs2/z5
    @key p11/abs2/z6
    @key p11/abs2/z7
    @key p11/abs2/z8 -/
def pflichtangaben (mitZinsgarantie : Bool) : List Angabe :=
  [.kasse, .veranlagungsgrundsaetze, .kuendigungsvoraussetzungen, .verwaltungskosten,
    .meldepflichten] ++ (if mitZinsgarantie then [.zinsgarantie] else []) ++
    [.dienstgeberkontonummern, .barauslagen]

/-- Fehlende Mindestangaben. -/
def fehlendeAngaben (enthalten : List Angabe) (mitZinsgarantie : Bool) : List Angabe :=
  (pflichtangaben mitZinsgarantie).filter (fun a => !enthalten.contains a)

/-- § 11 Abs 3: Kontrahierungszwang, wenn die Kasse ein gesetzesgemäßes Anbot ablehnt und der
    Arbeitgeber schriftlich auf dem Abschluss besteht; zu den sonst üblichen Bedingungen.
    @key p11/abs3 -/
def kontrahierungszwang (abgelehnt gesetzesgemaess schriftlichBestanden : Bool) : Wertung :=
  if abgelehnt && gesetzesgemaess && schriftlichBestanden then .ja
  else if abgelehnt then .nein else .offen

/-- § 11 Abs 4 Satz 1: Die Kasse kann binnen einem halben Jahr ab Vertragsabschluss die
    Angemessenheit beim Gerichtshof in Arbeits- und Sozialrechtssachen prüfen lassen.
    @key p11/abs4/satz1
    @key p11/abs4/satz2 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (abschluss antrag : Datum) : Wertung :=
  inFrist k (abschluss.plusMonate 6) antrag

/-- § 11 Abs 4 Satz 3: Die Differenz zu höheren, vom Gerichtshof festgesetzten Kosten trägt der
    Arbeitgeber (in Zehntelprozent).
    @key p11/abs4/satz3 -/
def differenzArbeitgeber (gerichtlich ueblich : Nat) : Nat := gerichtlich - ueblich

/-- Art der Beendigung des Beitrittsvertrags. -/
inductive Beendigungsart where
  | kuendigung
  | einvernehmlich
  deriving DecidableEq, Repr

/-- Ende des Monats, `monate` nach dem Monat von `d`. -/
def monatsEndeNach (d : Datum) (monate : Nat) : Datum :=
  let m := (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate monate
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- § 12 Abs 1 und 2: Ist die Beendigung zum `stichtag` wirksam? Nötig sind gesicherte Übertragung,
    Erfassung aller gemeinsam, Wirksamkeit zum Bilanzstichtag (`stichtag` ist ein solcher) und bei
    Kündigung sechs, bei Einvernehmen mindestens drei Monate Abstand. `erklaert`: Zugang der
    Kündigung oder Tag der Vereinbarung.
    @key p12/abs1/satz1
    @key p12/abs1/satz2
    @key p12/abs2/satz1
    @key p12/abs2/satz2
    @key p12/abs2/satz3 -/
def beendigungWirksam (art : Beendigungsart) (uebertragungGesichert alleGemeinsam istBilanzstichtag : Bool)
    (erklaert stichtag : Datum) : Wertung :=
  let abstand := match art with
    | .kuendigung => 6
    | .einvernehmlich => 3
  Wertung.ofBool (uebertragungGesichert && alleGemeinsam && istBilanzstichtag &&
    Datum.le (erklaert.plusMonate abstand) stichtag)

/-- § 12 Abs 3 Satz 1: Die Anwartschaften sind binnen fünf Bankarbeitstagen nach dem Ende des
    zweiten Monats nach dem Bilanzstichtag zu übertragen.
    @key p12/abs3/satz1 -/
def uebertragungBis (feiertage : List Datum) (stichtag : Datum) : Datum :=
  ESAEG.Erstattung.plusArbeitstage feiertage 5 (monatsEndeNach stichtag 2)

/-- § 12 Abs 3 Satz 2: Später hervorkommende Beträge sind unverzüglich nachzuüberweisen.
    @key p12/abs3/satz2 -/
def nachtragsueberweisung (spaeterHervorgekommen : Bool) : Wertung :=
  if spaeterHervorgekommen then .ja else .offen

/-- Welche Kasse die Beiträge bekommt. -/
inductive Kasse where
  | alte
  | neue
  deriving DecidableEq, Repr

/-- § 12 Abs 3 Satz 3: Ab dem Bilanzstichtag an die neue Kasse, auch für Monate davor.
    @key p12/abs3/satz3 -/
def beitragsKasse (zahltag stichtag : Datum) : Kasse :=
  if Datum.le stichtag zahltag then .neue else .alte

/-- § 12 Abs 4: Bei einem Wechsel auf Verlangen des Arbeitgebers, des Betriebsrats oder, ohne
    Betriebsrat, eines Drittels der Arbeitnehmer gilt § 9 Abs 1 und 2.
    @key p12/abs4 -/
def wechselAufVerlangen (arbeitgeber betriebsrat : Bool) (mitBetriebsrat : Bool)
    (verlangende arbeitnehmer : Nat) : Bool :=
  arbeitgeber || (mitBetriebsrat && betriebsrat) || (!mitBetriebsrat && drittelErreicht verlangende arbeitnehmer)

/-! ## Sätze und Beispiele -/

/-- Mindestens ein Drittel: bei neun Arbeitnehmern drei, nicht zwei. -/
theorem bmsvg_drittel_grenze :
    drittelErreicht 3 9 = true ∧ drittelErreicht 2 9 = false ∧ drittelErreicht 0 0 = false := by decide

/-- Antrag einen Monat vor Fristende, Verfahren bis 1. September: Der Rest läuft danach weiter. -/
theorem bmsvg_hemmung_beispiel :
    ablaufNachHemmung ⟨2026, 7, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ = ⟨2026, 10, 2⟩ ∧
    ablaufNachHemmung ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ ⟨2026, 9, 1⟩ = ⟨2026, 7, 1⟩ ∧
    vertragNachBeschlussRechtzeitig argKalender ⟨2026, 9, 1⟩ ⟨2026, 10, 2⟩ ⟨2026, 10, 2⟩ = .ja ∧
    vertragNachBeschlussRechtzeitig argKalender ⟨2026, 9, 1⟩ ⟨2026, 9, 3⟩ ⟨2026, 9, 15⟩ = .ja ∧
    vertragNachBeschlussRechtzeitig argKalender ⟨2026, 9, 1⟩ ⟨2026, 9, 3⟩ ⟨2026, 9, 16⟩ = .nein := by decide +kernel

/-- Kündigung zum 31. Dezember: Sie muss spätestens am 30. Juni zugehen. -/
theorem bmsvg_kuendigung_sechs_monate :
    beendigungWirksam .kuendigung true true true ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    beendigungWirksam .kuendigung true true true ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    beendigungWirksam .einvernehmlich true true true ⟨2026, 9, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧
    beendigungWirksam .einvernehmlich false true true ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = .nein := by
  decide +kernel

example :
    auswahlweg true false = .betriebsvereinbarung ∧ auswahlweg false false = .arbeitgeberwahl ∧
    auswahlweg true true = .keineNeueWahl ∧ vertretungBeizuziehen true true = .ja ∧
    schlichtungsstelleEntscheidet true false true true = .ja ∧
    schlichtungsstelleEntscheidet true true true true = .nein ∧ istStreitteil .arbeitgeber = true ∧
    istStreitteil .interessenvertretung = true ∧
    meldepflichtSchlichtung true = .ja ∧ nachzahlungAnBisherigeKasse true = .ja ∧
    zwischenveranlagung false = .ja ∧ istVertragspartei .bvKasse = true ∧ istVertragspartei .arbeitgeber = true ∧
    (pflichtangaben false).length = 7 ∧ (pflichtangaben true).length = 8 ∧
    fehlendeAngaben [.kasse] false ≠ [] ∧ kontrahierungszwang true true true = .ja ∧
    kontrahierungszwang true true false = .nein ∧ differenzArbeitgeber 20 15 = 5 ∧
    differenzArbeitgeber 10 15 = 0 ∧ nachtragsueberweisung true = .ja ∧
    beitragsKasse ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .neue ∧
    beitragsKasse ⟨2026, 12, 30⟩ ⟨2026, 12, 31⟩ = .alte ∧
    wechselAufVerlangen false false false 3 9 = true ∧ wechselAufVerlangen false true true 0 9 = true := by
  decide +kernel

example :
    monatsEndeNach ⟨2026, 12, 31⟩ 2 = ⟨2027, 2, 28⟩ ∧
    uebertragungBis [] ⟨2026, 12, 31⟩ = ⟨2027, 3, 5⟩ ∧
    informationRechtzeitig argKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = .ja ∧
    einwandRechtzeitig argKalender ⟨2026, 6, 8⟩ ⟨2026, 6, 23⟩ = .nein ∧
    ueberpruefungRechtzeitig argKalender ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = .ja ∧
    zuweisungEinzuleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ none = .ja ∧
    zuweisungEinzuleiten argKalender ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 7, 1⟩) = .nein := by
  decide +kernel

/-! ### Grenzfälle -/

example :
    informationRechtzeitig argKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = .nein ∧
    informationRechtzeitig argKalender ⟨2026, 6, 2⟩ ⟨2026, 6, 9⟩ = .ja ∧
    einwandRechtzeitig argKalender ⟨2026, 6, 8⟩ ⟨2026, 6, 22⟩ = .ja ∧
    drittelErreicht 1 1 = true ∧ drittelErreicht 2 7 = false ∧ drittelErreicht 3 7 = true ∧
    vertretungBeizuziehen true false = .offen ∧ vertretungBeizuziehen false true = .offen ∧
    schlichtungsstelleEntscheidet false false true true = .offen ∧
    schlichtungsstelleEntscheidet true false false true = .offen ∧
    schlichtungsstelleEntscheidet true false true false = .offen ∧
    istStreitteil .betriebsrat = false ∧ istStreitteil .arbeitnehmer = false ∧ istVertragspartei .arbeitnehmer = false ∧
    meldepflichtSchlichtung false = .offen ∧ nachzahlungAnBisherigeKasse false = .offen ∧
    zwischenveranlagung true = .offen ∧ nachtragsueberweisung false = .offen ∧
    pflichtangaben true = [.kasse, .veranlagungsgrundsaetze, .kuendigungsvoraussetzungen, .verwaltungskosten,
      .meldepflichten, .zinsgarantie, .dienstgeberkontonummern, .barauslagen] ∧
    fehlendeAngaben (pflichtangaben false) false = [] ∧ fehlendeAngaben (pflichtangaben false) true = [.zinsgarantie] ∧
    kontrahierungszwang false true true = .offen := by
  decide +kernel

example :
    ablaufNachHemmung ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ ⟨2026, 9, 1⟩ = ⟨2026, 9, 2⟩ ∧
    -- Zugang am 19. September: 14 Tage enden am Samstag, 3. Oktober, also am Montag, 5. Oktober.
    vertragNachBeschlussRechtzeitig argKalender ⟨2026, 9, 19⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ = .ja ∧
    vertragNachBeschlussRechtzeitig argKalender ⟨2026, 9, 19⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 6⟩ = .nein ∧
    ueberpruefungRechtzeitig argKalender ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = .nein ∧
    monatsEndeNach ⟨2024, 1, 31⟩ 1 = ⟨2024, 2, 29⟩ ∧
    beendigungWirksam .einvernehmlich true true true ⟨2026, 10, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
    beendigungWirksam .kuendigung true true true ⟨2026, 6, 30⟩ ⟨2026, 12, 30⟩ = .ja ∧
    wechselAufVerlangen true false false 0 9 = true ∧ wechselAufVerlangen false false true 0 9 = false ∧
    wechselAufVerlangen false true false 3 9 = true ∧ wechselAufVerlangen false false false 2 9 = false ∧
    wechselAufVerlangen false false true 3 9 = false := by
  decide +kernel

end AustrianLawLean.BMSVG.KassenAuswahl9
