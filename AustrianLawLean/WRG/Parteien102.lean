import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.MuendlicheVerhandlung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.Grundlagen.Fristende

/-!
# Parteien, Beteiligte und mündliche Verhandlung im Wasserrecht (§§ 102, 107, 108 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 102 (`NOR40208952`), § 107 (`NOR40208954`), § 108 (`NOR40127572`); § 145 Abs 15 Satz 2 ist nur zitiert (nicht Teil dieses Pakets).

Zitate:
* **§ 102 WRG:**
  * § 102 Abs 1 Satz 1: „Parteien sind:“
  * § 102 Abs 1 lit a: „der Antragsteller;“
  * § 102 Abs 1 lit b: „diejenigen, die zu einer Leistung, Duldung oder Unterlassung verpflichtet werden sollen oder deren Rechte (§ 12 Abs. 2) sonst berührt werden, sowie die Fischereiberechtigten (§ 15 Abs. 1) und die Nutzungsberechtigten im Sinne des Grundsatzgesetzes 1951 über die Behandlung der Wald- und Weidenutzungsrechte sowie besonderer Felddienstbarkeiten, BGBl. Nr. 103, sowie diejenigen, die einen Widerstreit (§§ 17, 109) geltend machen; ferner“
  * § 102 Abs 1 lit c: „im Verfahren über die Auflassung von Wasseranlagen oder über das Erlöschen von Wasserrechten die im § 29 Abs. 1 und 3 genannten Personen;“
  * § 102 Abs 1 lit d: „Gemeinden im Verfahren nach § 111a, sonst nur zur Wahrung des ihnen nach § 13 Abs. 3 und § 31c Abs. 3 zustehenden Anspruches;“
  * § 102 Abs 1 lit e: „diejenigen, die als Mitglieder einer Wassergenossenschaft oder eines Wasserverbandes herangezogen werden sollen;“
  * § 102 Abs 1 lit f: „im Verfahren über die Auflösung von Wassergenossenschaften oder Wasserverbänden die im § 83 Abs. 3 genannten Personen und Stellen;“
  * § 102 Abs 1 lit g: „diejenigen, deren wasserwirtschaftliche Interessen durch ein Regionalprogramm (§ 55g Abs. 1 Z 1) als rechtliche Interessen anerkannt wurden;“
  * § 102 Abs 1 lit h: „das wasserwirtschaftliche Planungsorgan in Wahrnehmung der in § 55 Abs. 2 lit. a bis g genannten Aufgaben, nach Maßgabe des § 55 Abs. 5.“
  * § 102 Abs 2 Satz 1: „Beteiligte im Sinne des § 8 AVG. sind – nach Maßgabe des jeweiligen Verhandlungsgegenstandes und soweit ihnen nicht schon nach Abs. 1 Parteistellung zukommt – insbesondere die Interessenten am Gemeingebrauch, alle an berührten Liegenschaften dinglich Berechtigten, alle, die aus der Erhaltung oder Auflassung einer Anlage oder der Löschung eines Wasserrechtes Nutzen ziehen würden, und im Verfahren über den Widerstreit von Entwürfen (§ 109) alle, die bei Ausführung eines dieser Entwürfe als Partei (Abs. 1) anzusehen wären.“
  * § 102 Abs 2 Satz 2: „Beteiligte sind auch nach § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen im Rahmen ihrer örtlichen Anerkennung, um einen möglichen Verstoß gegen die Verpflichtung des § 104a zu verhindern, insbesondere dann, wenn erhebliche negative Auswirkungen auf den ökologischen, chemischen und/oder mengenmäßigen Zustand und/oder das ökologische Potential der betreffenden Gewässer im Sinne des § 104 Abs. 1 lit. b zu erwarten sind.“
  * § 102 Abs 3 Satz 1: „Die Beteiligten sind berechtigt, im Verfahren ihre Interessen darzulegen; in diesem Rahmen haben die nach § 19 Abs. 7 UVP-G 2000 anerkannten Umweltorganisationen auch die Möglichkeit, alle von ihr für das geplante Vorhaben als relevant erachteten Stellungnahmen, Informationen, Analysen oder Meinungen in Schriftform vorzulegen oder während einer mündlichen Verhandlung oder Untersuchung mit dem Antragsteller vorzutragen.“
  * § 102 Abs 3 Satz 2: „Diese sind bei der Entscheidung der Behörde angemessen zu berücksichtigen.“
  * § 102 Abs 3 Satz 3: „Die Erhebung von Einwendungen steht den Beteiligten jedoch nicht zu.“
  * § 102 Abs 4: „Im wasserrechtlichen Verfahren können sich Parteien und Beteiligte auch fachkundiger Beistände bedienen.“
  * § 102 Abs 5: „Eine nach § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisation ist im Rahmen ihrer örtlichen Anerkennung berechtigt, gegen Bescheide, die auf der Grundlage dieses Bundesgesetzes oder anderer Bundesgesetze, nach denen wasserrechtliche Bestimmungen mitangewendet werden, erlassen wurden, Beschwerde an das Verwaltungsgericht zu erheben, um einen möglichen Verstoß gegen die Verpflichtung des § 104a geltend zu machen.“
* **§ 107 WRG:**
  * § 107 Abs 1 Satz 1: „Das Verfahren ist nach Maßgabe der Bestimmungen des § 39 Abs. 2 AVG durch Anberaumung einer mündlichen Verhandlung fortzusetzen.“
  * § 107 Abs 1 Satz 2: „Zu dieser sind der Antragsteller und die Eigentümer jener Grundstücke, die durch die geplanten Anlagen oder durch Zwangsrechte (§ 60) in Anspruch genommen werden sollen, persönlich zu laden; dies gilt auch für jene im Wasserbuch eingetragenen Wasserberechtigten und Fischereiberechtigten, in deren Rechte durch das Vorhaben eingegriffen werden soll.“
  * § 107 Abs 1 Satz 3: „Wenn noch andere Personen als Beteiligte in Betracht kommen, ist die Verhandlung gemäß § 41 Abs. 1 zweiter Satz AVG kundzumachen und darüber hinaus auf sonstige geeignete Weise (insbesondere durch Verlautbarung in einer Gemeindezeitung oder Tageszeitung, Postwurfsendungen).“
  * § 107 Abs 1 Satz 4: „Wird das Verfahren bei wasserrechtlichen Vorhaben mit möglichen erheblichen negativen Auswirkungen auf den Zustand der Gewässer nicht durch Anberaumung einer mündlichen Verhandlung fortgesetzt, sind die gemäß § 41 Abs. 2 AVG notwendigen Angaben auf einer für nach § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen zugänglichen elektronischen Plattform für sechs Wochen zur Einsicht bereitzustellen.“
  * § 107 Abs 1 Satz 5: „Soll durch das Vorhaben in Nutzungsrechte im Sinne des Grundsatzgesetzes 1951 über die Behandlung der Wald- und Weidenutzungsrechte sowie besonderer Felddienstbarkeiten, BGBl. Nr. 103, eingegriffen werden, ist die zuständige Agrarbehörde von der Verhandlung zu verständigen.“
  * § 107 Abs 2: „Eine mündliche Verhandlung ist jedenfalls dann durchzuführen, wenn der Bewilligungswerber dies verlangt.“
  * § 107 Abs 3 Satz 1: „Bewilligungsbescheide betreffend wasserrechtliche Vorhaben mit Auswirkungen auf den Gewässerzustand gemäß § 104a sind auf einer für nach § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisationen zugänglichen elektronischen Plattform für sechs Wochen bereitzustellen.“
  * § 107 Abs 3 Satz 2: „Mit Ablauf von zwei Wochen nach der Bereitstellung auf der elektronischen Plattform gilt der Bescheid gegenüber einer zur Erhebung einer Beschwerde berechtigten Umweltorganisation (§ 102 Abs. 5) als zugestellt.“
  * § 107 Abs 3 Satz 3: „Ab dem Tag der Bereitstellung auf der elektronischen Plattform ist nach § 19 Abs. 7 UVP-G 2000 anerkannten Umweltorganisationen im Rahmen ihrer örtlichen Anerkennung Zugang zu den im Verwaltungsverfahren vorliegenden relevanten Informationen betreffend die Einhaltung der Umweltziele zu gewähren.“
* **§ 108 WRG:**
  * § 108 Abs 1 Satz 1: „Kommen bei Erteilung der Bewilligung Interessen der Denkmalpflege, der öffentlichen Eisenbahnen, der öffentlichen Förderungen nach Umweltförderungsgesetz oder Wasserbautenförderungsgesetz, der Elektrizitätswirtschaft, der Luftfahrt, des Naturschutzes, der Schiffahrt oder des Umweltschutzes in Betracht, so sind – unbeschadet der sonst erforderlichen besonderen Genehmigungen – die zur Wahrung dieser Interessen berufenen Amtsstellen sowie die mit der Wahrung dieser Interessen gesetzlich betrauten Stellen zu hören.“
  * § 108 Abs 1 Satz 2: „Dies gilt auch für die gemäß § 103 Abs. 1 lit. m bekanntgegebenen Behörden.“
  * § 108 Abs 2: „Die nach den landesgesetzlichen Bestimmungen zur Wahrnehmung der Fischereiinteressen berufenen Stellen (Fischereirevierausschüsse) sind allen Verfahren über Vorhaben mit möglicherweise nachteiligen Folgen für die Fischerei beizuziehen.“
  * § 108 Abs 3 Satz 1: „Die örtlich zuständigen Landwirtschaftskammern und Landeskammern der gewerblichen Wirtschaft können dem Verfahren beigezogen werden, wenn dies zur Aufklärung des Sachverhaltes oder zur Erzielung von Übereinkünften tunlich erscheint.“
* **§ 145 WRG** (`NOR40208955`; Übergang zum Aarhus-Beteiligungsgesetz 2018, BGBl. I Nr. 73/2018, ausgegeben am 22. November 2018):
  * § 145 Abs 15 Satz 2: „Für Vorhaben, für die ein Bewilligungsbescheid vor Ablauf des Tages der Kundmachung des Bundesgesetzes BGBl. I Nr. 73/2018 zwar schon erlassen, aber noch nicht in Rechtskraft erwachsen war, beginnt die Beschwerdefrist für eine nach § 19 Abs. 7 UVP-G 2000 anerkannte Umweltorganisation, um einen möglichen Verstoß gegen die Verpflichtung des § 104a zu verhindern, vier Wochen nach dem auf die Kundmachung des genannten Bundesgesetzes folgenden Tag zu laufen.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz und VwGH, Normsuche); gelesen:
* VwGH Ra 2022/07/0189 (`ECLI:AT:VWGH:2024:RA2022070189.L01`): »Zu einer Leistung, Duldung oder Unterlassung« nach § 102 Abs 1 lit b wird nur verpflichtet, wessen Inanspruchnahme projektsgemäß vorgesehen ist; bloß mittelbare Wirkungen zählen dafür nicht.
* VwGH 97/07/0014 (`ECLI:AT:VWGH:1998:1997070014.X03`): Wer als Eigentümer flussabwärts eine Verschlechterung des Grundwassers behauptet, behauptet die Verletzung eines Rechts; schon die Möglichkeit der Berührung genügt für die Parteistellung.
* VwGH Ra 2025/04/0245 (`ECLI:AT:VWGH:2026:RA2025040245.L01`): Fischereiberechtigte haben eingeschränkte Parteistellung (Maßnahmen zum Schutz der Fischerei).
* VwGH Ra 2026/07/0009 (`ECLI:AT:VWGH:2026:RA2026070009.L02`): Für die Präklusion nach § 42 AVG ist keine persönliche Verständigung nötig, wenn richtig kundgemacht wurde.
* VwGH Ra 2025/07/0239 (`ECLI:AT:VWGH:2025:RA2025070239.L01`): Präklusion tritt nur für den kundgemachten Gegenstand ein.
* VwGH Ra 2019/07/0116 (`ECLI:AT:VWGH:2022:RA2019070116.L04`): zur Stellung anerkannter Umweltorganisationen in diesen Verfahren.
* OGH, RS0049932: übergangene Partei und § 26 Abs 2 WRG.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz:**
* § 102 Abs 1 lit d nennt Gemeinden »im Verfahren nach § 111a«, sonst nur zur Wahrung bestimmter Ansprüche; als Grundeigentümerin kann eine Gemeinde zusätzlich nach lit b Partei sein.
* § 102 Abs 2 sagt »insbesondere«: Die Liste der Beteiligten ist nicht abschließend.
* § 107 Abs 3 Satz 2 knüpft die Zustellung an den bloßen Ablauf von zwei Wochen. Ob ein freier Tag am Ende die Fiktion auf den nächsten Werktag rückt, sagt der Text nicht: Lesart mit beiden Enden, dazwischen `offen` (`WRG.Parteien102.alsZugestelltAm`).

## Annahmen

* Ob Rechte berührt sein können, gibt der Aufrufer als Wertung an; die Tatsachenfrage der Beeinträchtigung entscheidet das Verfahren.
* Kalender: Für die Fristen nach § 107 Abs 3 gilt § 33 AVG (Wochenende, Feiertage) des mitgegebenen Kalenders.
* Bereitstellung bis 22. November 2018 (Übergang nach § 145 Abs 15) und Fristen, die das Frühjahr 2020 (22. März bis 30. April) berühren, sind nach dem rechnerischen Ende `offen`; die Unterbrechung nach dem COVID-19-VwBG wird nicht gerechnet.
* Die Bewilligung des Planungsorgans nach § 55 Abs 5 ist Eingabe (siehe `WRG.Planungsorgan55`); Fristen und Parteistellung nach § 42 AVG siehe `AVG.MuendlicheVerhandlung`, Haftung übergangener Parteien nach § 26 Abs 2 siehe `WRG.Haftung26`.

## Befunde

* **Befund in Alltagssprache (`wrg_nachbar_allein`):** Nachbar zu sein, macht allein nicht zur Partei; es kommt darauf an, dass Rechte berührt werden können (oder eine der anderen Gruppen zutrifft).
* **Befund in Alltagssprache (`wrg_beteiligte_keine_einwendungen`):** Beteiligte dürfen ihre Interessen darlegen (§ 102 Abs 3), aber keine Einwendungen erheben.
* **Befund in Alltagssprache (`wrg_umwelt_bescheid_zwei_wochen`):** Für eine anerkannte Umweltorganisation gilt der auf der Plattform bereitgestellte Bescheid nach zwei Wochen als zugestellt; dann laufen vier Wochen für die Beschwerde.
* **Befund in Alltagssprache (`wrg_umwelt_bescheid_karfreitag`):** Endet die Zwei-Wochen-Zeit auf einem freien Tag, ist der letzte Tag der Beschwerde nicht eindeutig; wer sicher gehen will, rechnet mit dem früheren.

## Nicht modelliert

@nicht-modelliert 10010290/p102/abs3/satz1: Recht der Beteiligten, Interessen darzulegen, ohne Bedingung
@nicht-modelliert 10010290/p102/abs3/satz2: angemessene Berücksichtigung, Programmsatz
@nicht-modelliert 10010290/p102/abs4: fachkundige Beistände, reines Verfahrensrecht ohne Bedingung
@nicht-modelliert 10010290/p107/abs1/satz5: Verständigung der Agrarbehörde, reine Anordnung bei Eingriff
@nicht-modelliert 10010290/p108/abs1/satz1: Kreis der anzuhörenden Stellen, reine Aufzählung der Interessen
@nicht-modelliert 10010290/p108/abs1/satz2: Verweis auf die nach § 103 Abs 1 lit m genannten Behörden
@nicht-modelliert 10010290/p108/abs3/satz1: Ermessen (Kann) zur Beiziehung der Kammern
@nicht-modelliert 10010290/p108/abs3/satz2: Aufhebungsanmerkungen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102, 107, 108 WRG: Parteien, Verhandlung, Umweltorganisationen | `wrg_nachbar_allein`, `wrg_beteiligte_keine_einwendungen`, `wrg_umwelt_bescheid_zwei_wochen`

set_option autoImplicit false

namespace AustrianLawLean.WRG.Parteien102

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Art des Verfahrens, soweit § 102 danach unterscheidet. -/
inductive Verfahren where
  | bewilligung
  | auflassungOderErloeschen
  | grundsatz111a
  | aufloesungVerband
  deriving DecidableEq, Repr

/-- Was auf eine Person zutrifft. -/
structure Person where
  /-- lit a. -/
  antragsteller : Wertung
  /-- lit b: soll zu einer Leistung, Duldung oder Unterlassung verpflichtet werden. -/
  sollVerpflichtetWerden : Wertung
  /-- lit b: Rechte (§ 12 Abs 2) können sonst berührt werden. -/
  rechteBeruehrt : Wertung
  /-- lit b: fischereiberechtigt (§ 15 Abs 1). -/
  fischereiberechtigt : Wertung
  /-- lit b: nutzungsberechtigt nach dem Grundsatzgesetz 1951 (Wald- und Weidenutzung). -/
  nutzungsberechtigt : Wertung
  /-- lit b: macht einen Widerstreit (§§ 17, 109) geltend. -/
  widerstreitGeltend : Wertung
  /-- lit c: in § 29 Abs 1 oder 3 genannt. -/
  inParagraph29 : Wertung
  /-- lit d: Gemeinde. -/
  gemeinde : Wertung
  /-- lit d: Die Gemeinde wahrt einen Anspruch nach § 13 Abs 3 oder § 31c Abs 3. -/
  wahrtGemeindeAnspruch : Wertung
  /-- lit e: soll als Mitglied einer Genossenschaft oder eines Verbandes herangezogen werden. -/
  sollMitglied : Wertung
  /-- lit f: in § 83 Abs 3 genannt. -/
  inParagraph83 : Wertung
  /-- lit g: Interessen durch ein Regionalprogramm als rechtliche anerkannt. -/
  regionalprogrammInteresse : Wertung
  /-- lit h: wasserwirtschaftliches Planungsorgan nach Maßgabe des § 55 Abs 5. -/
  planungsorganNach55 : Wertung

/-- Eine Person, auf die nichts zutrifft. -/
def Person.niemand : Person :=
  { antragsteller := .nein, sollVerpflichtetWerden := .nein, rechteBeruehrt := .nein, fischereiberechtigt := .nein, nutzungsberechtigt := .nein,
    widerstreitGeltend := .nein, inParagraph29 := .nein, gemeinde := .nein, wahrtGemeindeAnspruch := .nein, sollMitglied := .nein,
    inParagraph83 := .nein, regionalprogrammInteresse := .nein, planungsorganNach55 := .nein }

/-- **§ 102 Abs 1:** Ist die Person Partei? `nein` heißt: nicht nach Abs 1. Die Fischereiberechtigten sind nur eingeschränkt Partei (siehe Rechtsprechung).
    @key p102/abs1/satz1
    @key p102/abs1/lita
    @key p102/abs1/litb
    @key p102/abs1/litc
    @key p102/abs1/litd
    @key p102/abs1/lite
    @key p102/abs1/litf
    @key p102/abs1/litg
    @key p102/abs1/lith -/
def partei (p : Person) (v : Verfahren) : Wertung :=
  oder p.antragsteller (oder p.sollVerpflichtetWerden (oder p.rechteBeruehrt (oder p.fischereiberechtigt (oder p.nutzungsberechtigt
    (oder p.widerstreitGeltend
    (oder (und (ofBool (v == .auflassungOderErloeschen)) p.inParagraph29)
    (oder (und p.gemeinde (oder (ofBool (v == .grundsatz111a)) p.wahrtGemeindeAnspruch))
    (oder p.sollMitglied
    (oder (und (ofBool (v == .aufloesungVerband)) p.inParagraph83)
    (oder p.regionalprogrammInteresse p.planungsorganNach55))))))))))

/-- **Satz (Nachbar):** Ohne eines der Merkmale ist man nicht Partei; schon eine mögliche Rechtsberührung genügt. -/
theorem wrg_nachbar_allein :
    partei Person.niemand .bewilligung = .nein ∧
    partei { Person.niemand with rechteBeruehrt := .ja } .bewilligung = .ja ∧
    partei { Person.niemand with rechteBeruehrt := .offen } .bewilligung = .offen := by decide

/-- **Satz (Gemeinde und Verfahrensart):** Die Gemeinde ist im Grundsatzverfahren Partei, sonst nur zur Wahrung ihres Anspruchs; die Personen des § 29
    nur bei Auflassung oder Erlöschen. -/
theorem wrg_gemeinde_und_auflassung :
    partei { Person.niemand with gemeinde := .ja } .grundsatz111a = .ja ∧
    partei { Person.niemand with gemeinde := .ja } .bewilligung = .nein ∧
    partei { Person.niemand with gemeinde := .ja, wahrtGemeindeAnspruch := .ja } .bewilligung = .ja ∧
    partei { Person.niemand with inParagraph29 := .ja } .bewilligung = .nein ∧
    partei { Person.niemand with inParagraph29 := .ja } .auflassungOderErloeschen = .ja ∧
    partei { Person.niemand with inParagraph83 := .ja } .aufloesungVerband = .ja ∧
    partei { Person.niemand with inParagraph83 := .ja } .bewilligung = .nein := by decide

/-- Umstände, die einen Beteiligten nach § 102 Abs 2 ausmachen. -/
structure Interesse where
  gemeingebrauch : Wertung
  dinglichBerechtigt : Wertung
  nutzenAusErhaltungOderLoeschung : Wertung
  /-- Im Widerstreitverfahren: wäre bei Ausführung eines der Entwürfe Partei. -/
  parteiEinesEntwurfs : Wertung

/-- Welche Stellung jemand im Verfahren hat. -/
inductive Stellung where
  | partei
  /-- Partei nur als Fischereiberechtigte: Sie kann nur Maßnahmen zum Schutz der Fischerei begehren (§ 15 Abs 1). -/
  | parteiEingeschraenkt
  | beteiligter
  deriving DecidableEq, Repr

/-- **§ 102 Abs 1 und 2:** Stellung im Verfahren. `none`: nicht bestimmbar (die Aufzählung der Beteiligten ist mit „insbesondere“ nicht abschließend).
    Beteiligter ist nur, wer nicht schon Partei ist. Wer außer als Fischereiberechtigter durch nichts Partei ist, hat die eingeschränkte Stellung.
    @key p102/abs2/satz1 -/
def stellung (p : Person) (v : Verfahren) (i : Interesse) : Option Stellung :=
  match partei { p with fischereiberechtigt := .nein } v with
  | .ja => some .partei
  | .offen => none
  | .nein =>
    match p.fischereiberechtigt with
    | .ja => some .parteiEingeschraenkt
    | .offen => none
    | .nein =>
      match oder i.gemeingebrauch (oder i.dinglichBerechtigt (oder i.nutzenAusErhaltungOderLoeschung i.parteiEinesEntwurfs)) with
      | .ja => some .beteiligter
      | _ => none

/-- Was eine Person im Verfahren einwenden oder begehren kann. -/
inductive Einwendungsrecht where
  | alle
  /-- Nur Maßnahmen zum Schutz der Fischerei; die Bewilligung eines anderen kann sie nicht verhindern (§ 15 Abs 1). -/
  | nurFischereischutz
  | keine
  deriving DecidableEq, Repr

/-- **§ 102 Abs 3 Satz 3 und § 15 Abs 1:** Beteiligte erheben keine Einwendungen; Fischereiberechtigte nur im Umfang des § 15 Abs 1.
    @key p102/abs3/satz3 -/
def einwendungsrecht : Stellung → Einwendungsrecht
  | .partei => .alle
  | .parteiEingeschraenkt => .nurFischereischutz
  | .beteiligter => .keine

/-- **Satz (Beteiligte und Fischerei):** Beteiligte dürfen nicht einwenden; wer nur fischereiberechtigt ist, nur zum Schutz der Fischerei; mit berührtem
    Recht gibt es die volle Stellung. -/
theorem wrg_beteiligte_keine_einwendungen :
    stellung Person.niemand .bewilligung ⟨.ja, .nein, .nein, .nein⟩ = some .beteiligter ∧
    einwendungsrecht .beteiligter = .keine ∧ einwendungsrecht .partei = .alle ∧ einwendungsrecht .parteiEingeschraenkt = .nurFischereischutz ∧
    stellung { Person.niemand with antragsteller := .ja } .bewilligung ⟨.ja, .nein, .nein, .nein⟩ = some .partei ∧
    stellung { Person.niemand with fischereiberechtigt := .ja } .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = some .parteiEingeschraenkt ∧
    stellung { Person.niemand with fischereiberechtigt := .ja, rechteBeruehrt := .ja } .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = some .partei ∧
    stellung { Person.niemand with fischereiberechtigt := .offen } .bewilligung ⟨.ja, .nein, .nein, .nein⟩ = none ∧
    stellung { Person.niemand with fischereiberechtigt := .ja, rechteBeruehrt := .offen } .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = none ∧
    stellung Person.niemand .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = none := by decide

/-- **§ 102 Abs 2 Satz 2:** Anerkannte Umweltorganisationen sind Beteiligte, im Rahmen ihrer örtlichen Anerkennung, um einen möglichen Verstoß gegen
    § 104a zu verhindern. `nein`: nicht nach diesem Satz.
    @key p102/abs2/satz2 -/
def umweltOrgBeteiligt (anerkannt innerhalbOertlich moeglicherVerstoss104a : Wertung) : Wertung :=
  und anerkannt (und innerhalbOertlich moeglicherVerstoss104a)

/-- **§ 102 Abs 5:** Beschwerderecht an das Verwaltungsgericht gegen Bescheide auf Grund des WRG oder anderer Gesetze mit mitangewendetem Wasserrecht,
    um einen möglichen Verstoß gegen § 104a geltend zu machen. Nur dafür. Für Bescheide, die bis 22. November 2018 erlassen wurden, gelten eigene
    Übergangsregeln (§ 145 Abs 15): dort `offen`, soweit nichts feststehend dagegen spricht.
    @key p102/abs5 -/
def umweltOrgBeschwerderecht (anerkannt innerhalbOertlich wasserrechtlicherBescheid ruegtVerstoss104a : Wertung) (bescheidErlassen : Datum) : Wertung :=
  let b := und anerkannt (und innerhalbOertlich (und wasserrechtlicherBescheid ruegtVerstoss104a))
  if Datum.le bescheidErlassen ⟨2018, 11, 22⟩ then und b .offen else b

/-- **Satz (Umweltorganisation):** Außerhalb der örtlichen Anerkennung oder ohne § 104a-Bezug gibt es weder Beteiligung noch Beschwerde nach diesen Sätzen. -/
theorem wrg_umweltorg :
    umweltOrgBeteiligt .ja .ja .ja = .ja ∧ umweltOrgBeteiligt .ja .nein .ja = .nein ∧
    umweltOrgBeschwerderecht .ja .ja .ja .ja ⟨2018, 11, 23⟩ = .ja ∧ umweltOrgBeschwerderecht .ja .ja .ja .nein ⟨2026, 3, 5⟩ = .nein ∧
    umweltOrgBeschwerderecht .ja .ja .ja .ja ⟨2018, 11, 22⟩ = .offen ∧ umweltOrgBeschwerderecht .nein .ja .ja .ja ⟨2018, 11, 22⟩ = .nein := by decide

/-- **§ 107 Abs 1 Satz 2:** Jedenfalls persönlich zu laden sind der Antragsteller, die Eigentümer der beanspruchten Grundstücke und die im Wasserbuch
    eingetragenen Wasser- und Fischereiberechtigten, in deren Rechte eingegriffen werden soll. Andere bekannte Beteiligte: `offen`, denn § 41 Abs 1
    Satz 1 AVG verlangt die persönliche Verständigung der bekannten Beteiligten, der Satz 2 schließt sie nicht aus. `nein`: weder das eine noch das
    andere.
    @key p107/abs1/satz2 -/
def persoenlichZuLaden (antragsteller grundstueckBeansprucht imWasserbuch eingriff bekannterBeteiligter : Wertung) : Wertung :=
  oder antragsteller (oder grundstueckBeansprucht (oder (und imWasserbuch eingriff) (und bekannterBeteiligter .offen)))

/-- Die Kundmachung der Verhandlung. -/
structure Kundmachungsart where
  /-- Anschlag an der Amtstafel der Gemeinde oder Verlautbarung nach § 41 Abs 1 zweiter Satz AVG. -/
  nach41 : Wertung
  /-- Zusätzlich auf sonstige geeignete Weise (Gemeinde- oder Tageszeitung, Postwurfsendung). -/
  sonstGeeignet : Wertung

/-- **§ 107 Abs 1 Satz 3:** Verletzt die Kundmachung diesen Satz? Ja, wenn weitere Beteiligte in Betracht kommen und nicht doppelt kundgemacht wurde. `nein`
    heißt nur: nicht nach diesem Satz verletzt.
    @key p107/abs1/satz3 -/
def satz3Verletzt (weitereMoeglich : Wertung) (k : Kundmachungsart) : Wertung :=
  und weitereMoeglich (nicht (und k.nach41 k.sonstGeeignet))

/-- **§ 107 Abs 1 Satz 1 und Abs 2:** Das Verfahren wird mit mündlicher Verhandlung fortgesetzt nach Maßgabe des § 39 Abs 2 AVG; verlangt der
    Bewilligungswerber eine Verhandlung, ist sie jedenfalls durchzuführen. Sonst `offen` (Ermessen nach AVG).
    @key p107/abs1/satz1
    @key p107/abs2 -/
def verhandlungPflicht (bewilligungswerberVerlangt : Wertung) : Wertung :=
  match bewilligungswerberVerlangt with
  | .ja => .ja
  | _ => .offen

/-- **§ 107 Abs 1 Satz 4:** Ohne Verhandlung bei möglichen erheblichen Auswirkungen sind die Angaben sechs Wochen auf der Plattform bereitzustellen.
    @key p107/abs1/satz4 -/
def bereitstellungOhneVerhandlung (verhandlungAnberaumt moeglicheErheblicheAuswirkung : Wertung) : Wertung :=
  und (nicht verhandlungAnberaumt) moeglicheErheblicheAuswirkung

/-- **§ 107 Abs 3 Satz 1:** Bereitstellung des Bewilligungsbescheides für sechs Wochen bei Vorhaben mit Auswirkungen nach § 104a.
    @key p107/abs3/satz1 -/
def bescheidBereitzustellen (bewilligungsbescheid auswirkungNach104a : Wertung) : Wertung := und bewilligungsbescheid auswirkungNach104a

/-- **§ 107 Abs 3 Satz 2:** Zustellfiktion zwei Wochen nach der Bereitstellung. Ein bloßer Zeitablauf: Fällt das Ende auf einen freien Tag, stehen
    beide Lesarten (rechnerischer Tag oder nächster Werktag, § 33 Abs 2 AVG) nebeneinander.
    @key p107/abs3/satz2 -/
def alsZugestelltAm (k : Kalender) (bereitgestellt : Tag) : Ende :=
  Ende.aus (bereitgestellt + 14) (fristEndeWochen k bereitgestellt 2)

/-- **§ 107 Abs 3 Satz 2 mit § 7 Abs 4 VwGVG:** Ende der vier Wochen Beschwerdefrist, aus beiden Zustelltagen. -/
def umweltBeschwerdeEnde (k : Kalender) (bereitgestellt : Tag) : Ende :=
  let z := alsZugestelltAm k bereitgestellt
  Ende.aus (AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid z.frueh)
    (AustrianLawLean.VwGVG.Beschwerde.beschwerdefristEnde k .bescheid z.spaet)

/-- Ist die Beschwerde einer Umweltorganisation am Tag `tag` noch rechtzeitig? Bis zum früheren Ende ja. Danach `offen`, wenn die Frist das Frühjahr 2020
    berührt; sonst zwischen den beiden Enden `offen`, danach nein. Für Bereitstellungen bis 22. November 2018 (§ 145 Abs 15) `offen`. -/
def umweltBeschwerdeRechtzeitig (k : Kalender) (bereitgestellt tag : Tag) : Wertung :=
  let e := umweltBeschwerdeEnde k bereitgestellt
  if bereitgestellt ≤ tagNr 2018 11 22 then .offen
  else match e.rechtzeitig tag with
    | .ja => .ja
    | w => if bereitgestellt ≤ tagNr 2020 4 30 && tagNr 2020 3 22 ≤ e.spaet then .offen else w

open AustrianLawLean.AVG.Fristen (kalender2026)

/-- **Satz (Fristen ab Bereitstellung):** Bereitstellung am 5. März 2026: zugestellt mit 19. März, Beschwerdeende 16. April 2026. -/
theorem wrg_umwelt_bescheid_zwei_wochen :
    alsZugestelltAm kalender2026 (tagNr 2026 3 5) = .am (tagNr 2026 3 19) ∧
    umweltBeschwerdeEnde kalender2026 (tagNr 2026 3 5) = .am (tagNr 2026 4 16) := by decide +kernel

/-- **Satz (Karfreitag):** Bereitstellung am 20. März 2026: Die zwei Wochen enden am Karfreitag, 3. April. Zustellung 3. oder 7. April, Beschwerde bis
    4. Mai sicher rechtzeitig, am 5. Mai `offen`, ab 6. Mai nicht mehr. -/
theorem wrg_umwelt_bescheid_karfreitag :
    alsZugestelltAm kalender2026 (tagNr 2026 3 20) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2026 3 20) (tagNr 2026 5 4) = .ja ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2026 3 20) (tagNr 2026 5 5) = .offen ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2026 3 20) (tagNr 2026 5 6) = .nein := by decide +kernel

/-- **Satz (Übergang und Frühjahr 2020):** Bis 22. November 2018 und nach dem Ende einer Frist, die das Frühjahr 2020 berührt, ist nichts entschieden. -/
theorem wrg_umwelt_bescheid_uebergang :
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2018 11 22) (tagNr 2018 11 23) = .offen ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2018 11 23) (tagNr 2018 11 23) = .ja ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2020 3 5) (tagNr 2020 3 6) = .ja ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2020 3 5) (tagNr 2020 6 30) = .offen ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2020 4 30) (tagNr 2020 7 30) = .offen ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2020 5 1) (tagNr 2020 7 30) = .nein ∧
    umweltBeschwerdeRechtzeitig kalender2026 (tagNr 2020 1 20) (tagNr 2020 3 30) = .nein := by decide +kernel

/-- **§ 107 Abs 3 Satz 3:** Zugang zu den Informationen ab der Bereitstellung.
    @key p107/abs3/satz3 -/
def informationszugang (anerkannt innerhalbOertlich : Wertung) (bereitgestellt tag : Nat) : Wertung :=
  und (und anerkannt innerhalbOertlich) (ofBool (decide (bereitgestellt ≤ tag)))

/-- **§ 108 Abs 2:** Die Fischereirevierausschüsse sind allen Verfahren über Vorhaben mit möglicherweise nachteiligen Folgen für die Fischerei beizuziehen.
    `nein` heißt nur: nicht nach diesem Absatz.
    @key p108/abs2 -/
def fischereiStellenBeiziehen (verfahrenUeberVorhaben moeglicheNachteile : Wertung) : Wertung := und verfahrenUeberVorhaben moeglicheNachteile

/-- **Satz (Ladung, Kundmachung, Verhandlung):** Ein nur im Recht berührter, nicht im Wasserbuch eingetragener Dritter ist nach § 107 Abs 1 Satz 2
    nicht jedenfalls zu laden, als bekannter Beteiligter bleibt seine Verständigung offen; für weitere Beteiligte genügt die Amtstafel allein nicht. -/
theorem wrg_ladung_und_kundmachung :
    persoenlichZuLaden .nein .nein .nein .ja .ja = .offen ∧ persoenlichZuLaden .nein .nein .nein .ja .nein = .nein ∧
    persoenlichZuLaden .nein .nein .ja .ja .nein = .ja ∧ persoenlichZuLaden .nein .ja .nein .nein .nein = .ja ∧
    persoenlichZuLaden .ja .nein .nein .nein .nein = .ja ∧
    fischereiStellenBeiziehen .ja .ja = .ja ∧ fischereiStellenBeiziehen .ja .nein = .nein ∧ fischereiStellenBeiziehen .nein .ja = .nein ∧
    satz3Verletzt .ja ⟨.ja, .nein⟩ = .ja ∧ satz3Verletzt .ja ⟨.ja, .ja⟩ = .nein ∧ satz3Verletzt .nein ⟨.nein, .nein⟩ = .nein ∧
    verhandlungPflicht .ja = .ja ∧ verhandlungPflicht .nein = .offen ∧
    bereitstellungOhneVerhandlung .nein .ja = .ja ∧ bereitstellungOhneVerhandlung .ja .ja = .nein ∧
    bescheidBereitzustellen .ja .nein = .nein ∧
    informationszugang .ja .ja 10 9 = .nein ∧ informationszugang .ja .ja 10 10 = .ja := by decide

/-- **Satz (Präklusion nach AVG):** Wurde die Verhandlung kundgemacht und erhebt die Partei keine Einwendung, verliert sie ihre Stellung (Anwendung von
    `AVG.MuendlicheVerhandlung` mit dessen Musterfall). -/
theorem wrg_praeklusion_musterfall :
    AustrianLawLean.AVG.MuendlicheVerhandlung.parteistellungBleibt
      AustrianLawLean.AVG.MuendlicheVerhandlung.musterKundmachung
      AustrianLawLean.AVG.MuendlicheVerhandlung.musterBeteiligter 10 = .nein := by decide +kernel

/-- **Satz (Einzelmerkmale):** Jedes Merkmal der lit g und h und jeder Umstand des Abs 2 genügt für sich; ohne Merkmal auch in den anderen Verfahren nicht
    Partei; für den Informationszugang braucht es Anerkennung und örtlichen Bezug. -/
theorem wrg_parteien_einzeln :
    partei { Person.niemand with regionalprogrammInteresse := .ja } .bewilligung = .ja ∧
    partei { Person.niemand with planungsorganNach55 := .ja } .bewilligung = .ja ∧
    partei Person.niemand .grundsatz111a = .nein ∧ partei Person.niemand .auflassungOderErloeschen = .nein ∧ partei Person.niemand .aufloesungVerband = .nein ∧
    stellung Person.niemand .bewilligung ⟨.nein, .ja, .nein, .nein⟩ = some .beteiligter ∧
    stellung Person.niemand .bewilligung ⟨.nein, .nein, .ja, .nein⟩ = some .beteiligter ∧
    stellung Person.niemand .bewilligung ⟨.nein, .nein, .nein, .ja⟩ = some .beteiligter ∧
    informationszugang .nein .ja 1 2 = .nein ∧ informationszugang .ja .nein 1 2 = .nein := by decide

end AustrianLawLean.WRG.Parteien102
