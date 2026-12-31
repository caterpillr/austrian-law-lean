import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anfechtung, Einsicht und Antrittszahl bei Prüfungen (§§ 46, 73, 76a, 79, 84 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 46
(`NOR40282509`), § 73
(`NOR40261573`), § 76a (`NOR40232372`), § 79 (`NOR40261575`), § 84 (`NOR40196485`).

Zitate:
* **§ 73 Abs 2 UG:** „Die Prüfung, deren Beurteilung für nichtig erklärt wurde, ist auf die Gesamtzahl der
  Wiederholungen anzurechnen.“
* **§ 76a UG (Auszug):** „Bei technischen Problemen, die ohne Verschulden der oder des Studierenden auftreten, ist die
  Prüfung abzubrechen und nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“
* **§ 79 Abs 1 UG:** „Gegen die Beurteilung einer Prüfung ist kein Rechtsmittel zulässig. Wenn die Durchführung einer
  negativ beurteilten Prüfung einen schweren Mangel aufweist, hat das für die studienrechtlichen Angelegenheiten
  zuständige Organ diese Prüfung auf Antrag der oder des Studierenden bzw. einer Person, deren Zulassung gemäß § 68
  Abs. 1 Z 3 erloschen ist, mit Bescheid aufzuheben. Der Antrag ist innerhalb von vier Wochen ab der Bekanntgabe der
  Beurteilung einzubringen und der schwere Mangel ist glaubhaft zu machen. Der Antritt zu einer Prüfung, die
  aufgehoben wurde, ist nicht auf die zulässige Zahl der Prüfungsantritte anzurechnen.“
* **§ 79 Abs 3 UG:** „Wenn die Beurteilungsunterlagen (insbesondere Gutachten, Korrekturen schriftlicher Prüfungen und
  Prüfungsarbeiten) den Studierenden nicht ausgehändigt werden, ist sicherzustellen, dass diese mindestens sechs Monate
  ab der Bekanntgabe der Beurteilung aufbewahrt werden.“
* **§ 79 Abs 5 UG:** „Der oder dem Studierenden ist Einsicht in die Beurteilungsunterlagen und in die
  Prüfungsprotokolle zu gewähren, wenn sie oder er dies innerhalb von sechs Monaten ab Bekanntgabe der Beurteilung
  verlangt. Die Beurteilungsunterlagen umfassen auch die bei der betreffenden Prüfung gestellten Prüfungsfragen. Die
  oder der Studierende ist berechtigt, diese Unterlagen zu vervielfältigen. Vom Recht auf Vervielfältigung und einer
  Einsichtnahme mit Mitteln der elektronischen Kommunikation ausgenommen sind Multiple Choice-Fragen sowie Fragen von
  strukturierten mündlichen Prüfungen inklusive der jeweiligen Antwortmöglichkeiten.“
* **§ 84 Abs 2 UG:** „Der oder dem Studierenden ist Einsicht in die Beurteilungsunterlagen zu gewähren, wenn sie oder
  er dies innerhalb von sechs Monaten ab Bekanntgabe der Beurteilung beantragt. Die oder der Studierende ist
  berechtigt, diese Unterlagen zu vervielfältigen.“

* **§ 46 Abs 2 Satz 1 UG:** „Beschwerden in Studienangelegenheiten sind bei dem Organ einzubringen, das den Bescheid
  erlassen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Nach § 143 Abs 80 UG gelten §§ 76, 76a und 79 Abs 2, 4 und 5 in der Fassung BGBl. I Nr. 93/2021 für
Lehrveranstaltungen und Prüfungen ab dem Wintersemester 2021/22. Die übrigen studienrechtlichen Bestimmungen dieses
Gesetzes, auch § 79 Abs 1, gelten ab dem Studienjahr 2022/23 (§ 143 Abs 76: „ab dem Studienjahr 2022/23 … anzuwenden“).
§ 79 Abs 5 in der heutigen Fassung trat mit Ablauf des Tages der Kundmachung von BGBl. I Nr. 50/2024 in Kraft (§ 143
Abs 95 Z 1); das RIS führt die Fassung ab 1. Mai 2024. Vorher (`NOR40232370`) waren vom Vervielfältigen nur
Multiple-Choice-Fragen ausgenommen, strukturierte mündliche Prüfungen nicht; die Einsicht (sechs Monate) war dieselbe.
`einsicht`, `darfVervielfaeltigen` und `elektronischeEinsicht` rechnen für Prüfungen ab dem Wintersemester 2021/22,
davor `offen`. § 84 Abs 2 (`NOR40196485`) ist seit 1. Oktober 2017 unverändert (BGBl. I Nr. 129/2017, § 143 Abs 47).

Für die Frist des § 79 Abs 1 zählt der **Prüfungstag**: Prüfungen vor dem 1. Oktober 2022 bleiben bei der Fassung
BGBl. I Nr. 129/2017 (`NOR40196480`, seit 1. Oktober 2017, § 143 Abs 47) mit zwei Wochen ab Bekanntgabe. Davor und für
Fristen, die in die Fristenunterbrechung im Frühjahr 2020 reichen, `offen`. In dem vom BVwG entschiedenen Fall lagen
Prüfung und Bekanntgabe im selben Studienjahr; dass auch eine Prüfung im September mit Bekanntgabe im Oktober die alte
Frist hat, folgt aus der Formulierung „abgelegt wurde“ und ist nicht entschieden.

## Rechtsprechung

VwGH, Rechtssätze (31. Dezember 2026):
* RS 2009/10/0191 (21. 5. 2012): § 79 Abs 1 ermöglicht eine Kontrolle im Hinblick auf »Exzesse«; als Kriterium für
  Verfahrensmängel gilt, ob der Mangel das Prüfungsergebnis beeinflussen konnte.
* RS 2013/10/0266 (30. 1. 2014): Ein schwerer Mangel liegt etwa vor, wenn bei einer kommissionellen mündlichen
  Prüfung der Senat nicht durchgehend anwesend ist, wenn ein prüfungsunfähiger Kandidat beurteilt oder Zuständigkeits-
  oder Verfahrensvorschriften verletzt werden. Eine durch Anspannung hervorgerufene Beeinträchtigung genügt in der
  Regel nicht. Prüfungsunfähig ist nur, wer am Prüfungsgeschehen überhaupt nicht mehr teilnehmen kann.
* RS 2007/10/0187 (31. 3. 2009): Fehlende Begründung im Protokoll und Protokollführung durch ein anderes
  Kommissionsmitglied sind kein schwerer Mangel.
* RS Ro 2014/10/0061 (24. 2. 2016): § 79 Abs 1 »stellt seinem Wortlaut nach auf Prüfungen, nicht aber auf
  wissenschaftliche Arbeiten ab.«
* RS Ro 2020/10/0025 (20. 8. 2021): Mängel sind rechtlich irrelevant, führen zur Entfernung der Beurteilung oder
  machen die Prüfung absolut nichtig; letzteres bei Mängeln jenseits der Schwelle des schweren Mangels. Dass § 73
  Abs 3 nicht der einzige Fall absoluter Nichtigkeit ist, rechnet das Modell nicht.

Die Rechtssätze 2009 bis 2021 betreffen auch die frühere Frist von zwei Wochen; die Aussagen zum schweren Mangel
hängen nicht an ihr.

BVwG (Volltext), Entscheidung W227 2297002-1 vom 11. Februar 2025 (ECLI:AT:BVWG:2025:W227.2297002.1.00, mit
W227 2297002-2 eine Entscheidung): § 79 in der Fassung BGBl. I Nr. 129/2017 für eine Prüfung aus dem Studienjahr
2021/22 (mit Hinweis auf VwGH Ro 2022/10/0021), und die Frist des § 79 Abs 1 ist materiell-rechtlich, eine
Wiedereinsetzung in den vorigen Stand daher unzulässig. Eine Entscheidung des VwGH zur Rechtsnatur der Frist des § 79
wurde nicht gefunden. Weiter gelesen: W129 2333109-1 (Mangel nicht glaubhaft gemacht) und W203 2245667-1 (Aufhebung
wegen fehlender Identitätskontrolle bei einer elektronischen Prüfung, Revision zugelassen).

## Befunde

* **Nur gegen eine negative Note (`positive_nicht_anfechtbar`):** Gegen die Note selbst gibt es kein Rechtsmittel.
  Aufgehoben wird nur eine negativ beurteilte Prüfung, und zwar wegen eines schweren Mangels in der Durchführung.
* **Vier Wochen (`antrag_nach_vier_wochen`):** Nach Ablauf der Frist gibt es die Aufhebung nicht mehr, so schwer der
  Mangel auch war.
* **Aufhebung und Abbruch zählen nicht als Antritt, die Nichtigkeit wegen Erschleichens schon
  (`antritt_zaehlt_tabelle`).**
* **Sechs Monate Einsicht (`einsicht_sechs_monate_frist`):** Wer später kommt, hat auf Einsicht keinen Anspruch aus § 79 Abs 5 oder
  § 84 Abs 2.

## Annahmen

* Ob der Antrag an einem Samstag, Sonntag oder Feiertag nach dem rechnerischen Fristende noch rechtzeitig ist, sagt das
  UG nicht. § 33 Abs 2 AVG betrifft Verfahrensfristen; ob bei einer materiell-rechtlichen Frist § 903 ABGB (Sonntag,
  Feiertag) hilft, ist nicht entschieden, und zum Wochenende sagt die Entscheidung des BVwG nichts. Das Modell rechnet
  beide Lesarten und antwortet dazwischen `offen`.
* Ob ein Mangel schwer ist und ob er glaubhaft gemacht wurde, sind Wertungen; die Rechtsprechung dazu steht oben.

## Nicht modelliert

* @nicht-modelliert 20002128/p46/abs1: Anwendung des AVG in behördlichen Angelegenheiten, Verfahrensregel ohne eigene Rechtsfolge im Modell.
* @nicht-modelliert 20002128/p46/abs2/satz2: Vorlage der Beschwerde an den Senat, Pflicht des Organs.
* @nicht-modelliert 20002128/p46/abs2/satz3: Gutachten des Senats, Ermessen.
* @nicht-modelliert 20002128/p46/abs2/satz4: Bindung der Beschwerdevorentscheidung an ein Gutachten, Verfahrensregel.
* @nicht-modelliert 20002128/p46/abs2/satz5: Anschluss des Gutachtens bei Vorlage an das Gericht, Verfahrensregel.
* @nicht-modelliert 20002128/p46/abs2/satz6: Entscheidungsfrist von vier Monaten über die Beschwerde, nicht gerechnet.
* @nicht-modelliert 20002128/p46/abs3: Rechtsmittelbefugnis der Studierendenvertretung nach dem HSG, nicht Teil dieses Moduls.
* @nicht-modelliert 20002128/p46/abs4: Revisionsrecht der Universitätsorgane.
* @nicht-modelliert 20002128/p46/abs5: Verfahrensfähigkeit ab 16 Jahren, nicht gerechnet.
* @nicht-modelliert 20002128/p46/abs6: Amtshilfe der Universitäten.
* @nicht-modelliert 20002128/p76a/t1/satz1: Gewährleistung der ordnungsgemäßen Durchführung als Zielvorgabe; die Mindesterfordernisse stehen in Z 1 bis 3.
* @nicht-modelliert 20002128/p76a/z1: Bekanntgabe technischer Standards vor Semesterbeginn, Pflicht der Universität.
* @nicht-modelliert 20002128/p76a/z2: Maßnahmen zur eigenständigen Erbringung, Pflicht der Universität.
* @nicht-modelliert 20002128/p79/abs2/satz3: Anwesenheit aller Kommissionsmitglieder, Verfahrenspflicht; ob ihre Verletzung ein schwerer Mangel ist, ist eine Wertung.
* @nicht-modelliert 20002128/p79/abs2/satz4: Bekanntgabe des Ergebnisses unmittelbar nach der mündlichen Prüfung, Verhaltenspflicht ohne eigene Folge.
* @nicht-modelliert 20002128/p79/abs2/satz5: Erläuterung der Gründe bei negativer mündlicher Prüfung, Verhaltenspflicht ohne eigene Folge.
* @nicht-modelliert 20002128/p79/abs4/satz1: Ordnung und Protokoll, Pflicht der Prüfenden.
* @nicht-modelliert 20002128/p79/abs4/satz2: Inhalt des Protokolls, Formvorschrift.
* @nicht-modelliert 20002128/p79/abs5/satz2: Die Prüfungsfragen gehören zu den Unterlagen; das Modell unterscheidet die Unterlagen nur nach der Art der Fragen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46, 73, 76a, 79, 84 UG | `positive_nicht_anfechtbar`, `antrag_nach_vier_wochen`, `antritt_zaehlt_tabelle`, `einsicht_sechs_monate_frist`

namespace AustrianLawLean.UG.Pruefungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Anfechtung (§ 79 Abs 1) -/

/-- Wie weit ein Antrag auf Aufhebung trägt. -/
inductive Aufhebung where
  /-- § 79 Abs 1 Satz 1: Gegen die Beurteilung gibt es kein Rechtsmittel; eine positive Prüfung wird nach Satz 2
      nicht aufgehoben. -/
  | keinWeg
  /-- Frist versäumt oder die Person ist nicht antragsberechtigt. -/
  | unzulaessig
  /-- Kein schwerer Mangel oder nicht glaubhaft gemacht. -/
  | abzuweisen
  /-- Das Organ hat die Prüfung mit Bescheid aufzuheben. -/
  | aufzuheben
  /-- Frist, Mangel oder Glaubhaftmachung sind noch nicht feststellbar. -/
  | offen
  deriving DecidableEq, Repr

/-- Ab dem Studienjahr 2022/23 gilt die Fassung BGBl. I Nr. 93/2021 des § 79 Abs 1 (§ 143 Abs 76): vier Wochen. -/
def fassungAbs1 : Datum := ⟨2022, 10, 1⟩

/-- Beginn der Fassung BGBl. I Nr. 129/2017 (§ 143 Abs 47): zwei Wochen. -/
def fassungAbs1Alt : Datum := ⟨2017, 10, 1⟩

/-- Reicht eine zweiwöchige Frist ab `bekanntgabe` in die Fristenunterbrechung im Frühjahr 2020? Grob: Bekanntgaben vom
    2. März bis 30. April 2020. -/
def fruehjahr2020 (bekanntgabe : Datum) : Bool := Datum.le ⟨2020, 3, 2⟩ bekanntgabe && Datum.le bekanntgabe ⟨2020, 4, 30⟩

/-- § 79 Abs 1 Satz 3: rechtzeitig innerhalb der Frist ab Bekanntgabe der Beurteilung. `ablegung` ist der Prüfungstag;
    danach richtet sich die Fassung: ab dem Studienjahr 2022/23 vier Wochen (28. Tag), davor zwei Wochen (BVwG
    W227 2297002-1). `antrag` ist der Tag, an dem der Antrag bei der Universität einlangt. Bis zum
    letzten Tag `ja`, bei Ende an einem freien Tag danach `offen`, dann `nein`. Für Prüfungen vor dem 1. Oktober 2017,
    für die Frist in die Unterbrechung 2020 hinein und bei unmöglicher Reihenfolge `offen`.
    * @key 20002128/p79/abs1/satz3 -/
def antragFrist (ablegung bekanntgabe antrag : Datum) : Wertung :=
  if Datum.lt bekanntgabe ablegung || Datum.lt antrag bekanntgabe || Datum.lt ablegung fassungAbs1Alt then .offen
  else if Datum.lt ablegung fassungAbs1 then
    if fruehjahr2020 bekanntgabe then .offen
    else rechtzeitigMitOderOhneVerschiebung (bekanntgabe.plusTage 14) antrag
  else rechtzeitigMitOderOhneVerschiebung (bekanntgabe.plusTage 28) antrag

/-- § 79 Abs 1 Satz 1 und 2: Aufhebung einer Prüfung. `pruefung`: es geht um eine Prüfung, nicht um eine
    wissenschaftliche oder künstlerische Arbeit (VwGH Ro 2014/10/0061: ‚stellt seinem Wortlaut nach auf Prüfungen‘).
    `antragsberechtigt`: Studierende oder Studierender, oder die Zulassung ist nach § 68 Abs 1 Z 3 erloschen (bei
    Prüfungen vor dem Studienjahr 2022/23 nennt die alte Fassung nur Studierende).
    * @key 20002128/p79/abs1/satz1
    * @key 20002128/p79/abs1/satz2 -/
def aufhebung (pruefung negativ antragsberechtigt : Bool) (fristgerecht schwererMangel glaubhaft : Wertung) : Aufhebung :=
  if !pruefung || !negativ then .keinWeg
  else if !antragsberechtigt || fristgerecht = .nein then .unzulaessig
  else match Wertung.und fristgerecht (Wertung.und schwererMangel glaubhaft) with
    | .ja => .aufzuheben
    | .nein => .abzuweisen
    | .offen => .offen

/-- § 46 Abs 2 Satz 1: Eine Beschwerde in Studienangelegenheiten, auch gegen den Bescheid über den Antrag nach § 79
    Abs 1, ist bei dem Organ einzubringen, das den Bescheid erlassen hat. Außerhalb der Studienangelegenheiten sagt
    Abs 2 nichts (`offen`).
    * @key 20002128/p46/abs2/satz1 -/
def beschwerdeBeimBescheidorgan (studienangelegenheit : Bool) : Wertung :=
  if studienangelegenheit then .ja else .offen

/-! ## Zählt der Antritt? -/

/-- Arten eines Antritts, die das Gesetz unterschiedlich zählt. -/
inductive Antrittsart where
  /-- Gewöhnlicher Antritt. -/
  | regulaer
  /-- Nach § 79 Abs 1 aufgehobene Prüfung. -/
  | aufgehoben
  /-- Nach § 76a Z 3 abgebrochene elektronische Prüfung (technisches Problem ohne Verschulden). -/
  | technischAbgebrochen
  /-- Nach § 73 Abs 1 für nichtig erklärte Beurteilung (erschlichen). -/
  | nichtigErschlichen
  /-- Nach § 73 Abs 3 absolut nichtig: außerhalb des Wirkungsbereiches einer Fortsetzungsmeldung. -/
  | ausserhalbFortsetzung
  deriving DecidableEq, Repr

/-- Ob ein Antritt auf die zulässige Zahl der Prüfungsantritte anzurechnen ist.
    * @key 20002128/p73/abs2
    * @key 20002128/p73/abs3/satz2
    * @key 20002128/p79/abs1/satz4 -/
def antrittZaehlt : Antrittsart → Bool
  | .regulaer => true
  | .aufgehoben => false
  | .technischAbgebrochen => false
  | .nichtigErschlichen => true
  | .ausserhalbFortsetzung => false

/-- § 76a Z 3: Eine elektronische Prüfung ist abzubrechen, wenn ein technisches Problem ohne Verschulden der oder des
    Studierenden auftritt. Sonst ergibt sich aus Z 3 keine Abbruchpflicht (`offen`).
    * @key 20002128/p76a/z3 -/
def abzubrechen (technischesProblem : Bool) (verschulden : Wertung) : Wertung :=
  if !technischesProblem then .offen
  else match verschulden with
    | .nein => .ja
    | _ => .offen

/-! ## Mündliche Prüfungen (§ 79 Abs 2) -/

/-- § 79 Abs 2 Satz 1 und 2: Wie viele Zuhörerinnen und Zuhörer jedenfalls Zutritt haben, wenn `interessierte` kommen und
    der Raum `raumfassung` fasst. Die Beschränkung ist nur auf eine den räumlichen Verhältnissen entsprechende Zahl
    zulässig.
    * @key 20002128/p79/abs2/satz1
    * @key 20002128/p79/abs2/satz2 -/
def zutrittMindestens (interessierte raumfassung : Nat) : Nat := min interessierte raumfassung

/-! ## Unterlagen und Protokoll (§ 79 Abs 3 bis 5, § 84) -/

/-- § 79 Abs 3, § 84 Abs 1: Sind die Unterlagen nicht ausgehändigt, sind sie mindestens sechs Monate ab der Bekanntgabe
    aufzubewahren. `tag` ist der Tag, an dem man nachfragt. Sind sie ausgehändigt, sagt Abs 3 nichts (`offen`); nach
    Ablauf der sechs Monate bleibt offen, ob länger aufbewahrt wird.
    * @key 20002128/p79/abs3
    * @key 20002128/p84/abs1 -/
def aufbewahrungPflicht (ausgehaendigt : Bool) (bekanntgabe tag : Datum) : Wertung :=
  if ausgehaendigt || Datum.lt tag bekanntgabe then .offen
  else if Datum.le tag (bekanntgabe.plusMonate 6) then .ja
  else .offen

/-- § 79 Abs 4 Satz 4: Das Prüfungsprotokoll ist mindestens sechs Monate ab der Bekanntgabe aufzubewahren.
    * @key 20002128/p79/abs4/satz4 -/
def protokollAufzubewahren (bekanntgabe tag : Datum) : Wertung :=
  aufbewahrungPflicht false bekanntgabe tag

/-- § 79 Abs 4 Satz 3: Die Gründe für die negative Beurteilung sind auf Antrag schriftlich mitzuteilen.
    * @key 20002128/p79/abs4/satz3 -/
def gruendeSchriftlich (negativ antrag : Bool) : Wertung :=
  if negativ && antrag then .ja else .offen

/-- Beginn des Wintersemesters 2021/22: ab dort gelten § 79 Abs 2, 4 und 5 in der Fassung BGBl. I Nr. 93/2021 (§ 143
    Abs 80). -/
def fassungAbs5 : Datum := ⟨2021, 10, 1⟩

/-- Ab der Kundmachung von BGBl. I Nr. 50/2024 sind auch Fragen strukturierter mündlicher Prüfungen ausgenommen. -/
def fassungSmp : Datum := ⟨2024, 5, 1⟩

/-- § 79 Abs 5 Satz 1 (Prüfungen) und § 84 Abs 2 Satz 1 (Beurteilung wissenschaftlicher und künstlerischer Arbeiten):
    Einsicht, wenn sie innerhalb von sechs Monaten ab Bekanntgabe verlangt oder beantragt wird. Bis zum letzten Tag `ja`,
    am Wochenende danach `offen`, dann `nein`. Bei Bekanntgabe vor dem Wintersemester 2021/22 und vor der Bekanntgabe
    `offen`.
    * @key 20002128/p79/abs5/satz1
    * @key 20002128/p84/abs2/satz1 -/
def einsicht (bekanntgabe verlangt : Datum) : Wertung :=
  if Datum.lt bekanntgabe fassungAbs5 || Datum.lt verlangt bekanntgabe then .offen
  else rechtzeitigMitOderOhneVerschiebung (bekanntgabe.plusMonate 6) verlangt

/-- Art der Unterlagen, auf die sich das Vervielfältigen und die Einsicht beziehen. -/
inductive Unterlagen where
  /-- Gewöhnliche Fragen einer Prüfung. -/
  | gewoehnlich
  | multipleChoice
  | strukturiertMuendlich
  /-- Unterlagen zur Beurteilung einer wissenschaftlichen oder künstlerischen Arbeit (§ 84 Abs 2). -/
  | arbeit
  deriving DecidableEq, Repr

/-- § 79 Abs 5 Satz 3 und 4, § 84 Abs 2 Satz 2: Darf man die Unterlagen vervielfältigen? `tag` ist der Tag, an dem man
    es will; vor dem Wintersemester 2021/22 `offen`. Ausgenommen sind Multiple-Choice-Fragen und, seit Mai 2024, Fragen
    strukturierter mündlicher Prüfungen samt Antwortmöglichkeiten.
    * @key 20002128/p79/abs5/satz3
    * @key 20002128/p79/abs5/satz4
    * @key 20002128/p84/abs2/satz2 -/
def darfVervielfaeltigen (tag : Datum) (u : Unterlagen) : Wertung :=
  if Datum.lt tag fassungAbs5 then .offen
  else match u with
    | .gewoehnlich => .ja
    | .arbeit => .ja
    | .multipleChoice => .nein
    | .strukturiertMuendlich => if Datum.lt tag fassungSmp then .ja else .nein

/-- § 79 Abs 5 Satz 4: Einsicht mit Mitteln der elektronischen Kommunikation ist bei Multiple-Choice-Fragen und (seit Mai
    2024) bei Fragen strukturierter mündlicher Prüfungen ausgenommen; im Übrigen regelt Abs 5 die Form der Einsicht
    nicht (`offen`).
    * @key 20002128/p79/abs5/satz4 -/
def elektronischeEinsicht (tag : Datum) (u : Unterlagen) : Wertung :=
  if Datum.lt tag fassungAbs5 then .offen
  else match u with
    | .gewoehnlich => .offen
    | .arbeit => .offen
    | .multipleChoice => .nein
    | .strukturiertMuendlich => if Datum.lt tag fassungSmp then .offen else .nein

/-! ## Sätze und Beispiele -/

/-- Befund: Eine positiv beurteilte Prüfung wird nach § 79 Abs 1 nie aufgehoben. -/
theorem positive_nicht_anfechtbar (p a : Bool) (f m g : Wertung) : aufhebung p false a f m g = .keinWeg := by
  simp [aufhebung]

/-- Befund: Für wissenschaftliche und künstlerische Arbeiten gibt es die Aufhebung nach § 79 Abs 1 nicht. -/
theorem arbeit_nicht_anfechtbar (n a : Bool) (f m g : Wertung) : aufhebung false n a f m g = .keinWeg := by
  simp [aufhebung]

/-- Befund: Ist die Frist versäumt, hilft auch ein schwerer Mangel nichts. -/
theorem antrag_nach_vier_wochen (m g : Wertung) : aufhebung true true true .nein m g = .unzulaessig := by
  simp [aufhebung]

/-- Befund: Aufzuheben ist nur, wenn Frist, Mangel und Glaubhaftmachung alle feststehen. -/
theorem aufzuheben_gdw (f m g : Wertung) :
    aufhebung true true true f m g = .aufzuheben ↔ f = .ja ∧ m = .ja ∧ g = .ja := by
  cases f <;> cases m <;> cases g <;> decide

/-- Befund: Die Antrittsarten und ihre Anrechnung. -/
theorem antritt_zaehlt_tabelle :
    antrittZaehlt .regulaer = true ∧ antrittZaehlt .aufgehoben = false ∧ antrittZaehlt .technischAbgebrochen = false ∧
    antrittZaehlt .nichtigErschlichen = true ∧ antrittZaehlt .ausserhalbFortsetzung = false := by
  decide

/-- Befund: Nach Ablauf der sechs Monate (und der Verschiebung) gibt es keine Einsicht mehr. -/
theorem einsicht_sechs_monate_frist :
    einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 12⟩ = .ja ∧ einsicht ⟨2027, 1, 12⟩ ⟨2027, 7, 13⟩ = .nein := by
  decide +kernel

/-- Beispiele zur Vier-Wochen-Frist: Bekanntgabe Montag 1. März 2027, der 28. Tag ist Montag 29. März (Ostermontag,
    deshalb bis 30. März offen). -/
example :
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    antragFrist ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ ⟨2027, 3, 2⟩ = .offen ∧
    antragFrist ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧
    antragFrist ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- Beispiele zum Übergang: Prüfung am 20. September 2022, Bekanntgabe am 5. Oktober 2022, Antrag am 2. November 2022
    ist verspätet; ab der Prüfung am 1. Oktober 2022 gelten vier Wochen. Unter der alten Fassung zwei Wochen. -/
example :
    antragFrist ⟨2022, 9, 20⟩ ⟨2022, 10, 5⟩ ⟨2022, 11, 2⟩ = .nein ∧
    antragFrist ⟨2022, 9, 30⟩ ⟨2022, 10, 5⟩ ⟨2022, 11, 2⟩ = .nein ∧
    antragFrist ⟨2022, 10, 1⟩ ⟨2022, 10, 5⟩ ⟨2022, 11, 2⟩ = .ja ∧
    antragFrist ⟨2021, 10, 4⟩ ⟨2021, 11, 3⟩ ⟨2021, 11, 17⟩ = .ja ∧
    antragFrist ⟨2021, 10, 4⟩ ⟨2021, 11, 3⟩ ⟨2021, 11, 18⟩ = .nein ∧
    antragFrist ⟨2017, 9, 30⟩ ⟨2017, 10, 2⟩ ⟨2017, 10, 3⟩ = .offen ∧
    antragFrist ⟨2017, 10, 1⟩ ⟨2017, 10, 2⟩ ⟨2017, 10, 3⟩ = .ja ∧
    antragFrist ⟨2020, 3, 1⟩ ⟨2020, 3, 1⟩ ⟨2020, 3, 3⟩ = .ja ∧
    antragFrist ⟨2020, 3, 2⟩ ⟨2020, 3, 2⟩ ⟨2020, 3, 3⟩ = .offen ∧
    antragFrist ⟨2020, 4, 30⟩ ⟨2020, 4, 30⟩ ⟨2020, 5, 4⟩ = .offen ∧
    antragFrist ⟨2020, 5, 1⟩ ⟨2020, 5, 1⟩ ⟨2020, 5, 4⟩ = .ja := by
  decide +kernel

/-- Beispiele zur Aufhebung: jeder Ausgang. -/
example :
    aufhebung true true true .ja .ja .ja = .aufzuheben ∧ aufhebung true true true .ja .nein .ja = .abzuweisen ∧
    aufhebung true true true .ja .ja .nein = .abzuweisen ∧ aufhebung true true false .ja .ja .ja = .unzulaessig ∧
    aufhebung true true true .offen .ja .ja = .offen ∧ aufhebung true true true .ja .offen .ja = .offen ∧
    aufhebung true false true .ja .ja .ja = .keinWeg ∧ aufhebung false true true .ja .ja .ja = .keinWeg := by
  decide

/-- Beispiele für den Abbruch, den Zutritt und die schriftlichen Gründe. -/
example :
    abzubrechen true .nein = .ja ∧ abzubrechen true .ja = .offen ∧ abzubrechen true .offen = .offen ∧
    abzubrechen false .nein = .offen ∧ zutrittMindestens 30 12 = 12 ∧ zutrittMindestens 5 12 = 5 ∧
    beschwerdeBeimBescheidorgan true = .ja ∧ beschwerdeBeimBescheidorgan false = .offen ∧
    gruendeSchriftlich true true = .ja ∧ gruendeSchriftlich true false = .offen ∧ gruendeSchriftlich false true = .offen := by
  decide

/-- Beispiele für Aufbewahrung: sechs Monate ab Bekanntgabe am 11. Jänner 2027. -/
example :
    aufbewahrungPflicht false ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ = .ja ∧ aufbewahrungPflicht false ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ = .offen ∧
    aufbewahrungPflicht false ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen ∧ aufbewahrungPflicht false ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja ∧
    aufbewahrungPflicht true ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ = .offen ∧ protokollAufzubewahren ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ = .ja := by
  decide +kernel

/-- Beispiele zur Einsicht: vor der Fassung `offen`, am ersten Tag der Fassung gerechnet; vor der Bekanntgabe `offen`;
    Ende am Sonntag (11. Juli 2027) bis Montag offen. -/
example :
    einsicht ⟨2021, 9, 30⟩ ⟨2021, 11, 1⟩ = .offen ∧ einsicht ⟨2021, 10, 1⟩ ⟨2021, 11, 1⟩ = .ja ∧
    einsicht ⟨2024, 4, 30⟩ ⟨2024, 8, 1⟩ = .ja ∧
    einsicht ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ = .offen ∧ einsicht ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ = .ja := by
  decide +kernel

/-- Beispiele zum Vervielfältigen und zur elektronischen Einsicht, vor und nach Mai 2024. -/
example :
    darfVervielfaeltigen ⟨2027, 1, 1⟩ .gewoehnlich = .ja ∧ darfVervielfaeltigen ⟨2027, 1, 1⟩ .arbeit = .ja ∧
    darfVervielfaeltigen ⟨2027, 1, 1⟩ .multipleChoice = .nein ∧
    darfVervielfaeltigen ⟨2024, 4, 30⟩ .strukturiertMuendlich = .ja ∧
    darfVervielfaeltigen ⟨2024, 5, 1⟩ .strukturiertMuendlich = .nein ∧
    darfVervielfaeltigen ⟨2021, 9, 30⟩ .gewoehnlich = .offen ∧ darfVervielfaeltigen ⟨2021, 10, 1⟩ .gewoehnlich = .ja ∧
    elektronischeEinsicht ⟨2027, 1, 1⟩ .gewoehnlich = .offen ∧ elektronischeEinsicht ⟨2027, 1, 1⟩ .arbeit = .offen ∧
    elektronischeEinsicht ⟨2027, 1, 1⟩ .multipleChoice = .nein ∧
    elektronischeEinsicht ⟨2024, 4, 30⟩ .strukturiertMuendlich = .offen ∧
    elektronischeEinsicht ⟨2024, 5, 1⟩ .strukturiertMuendlich = .nein ∧
    elektronischeEinsicht ⟨2021, 9, 30⟩ .multipleChoice = .offen ∧ elektronischeEinsicht ⟨2021, 10, 1⟩ .multipleChoice = .nein := by
  decide +kernel

/-- Randbeispiel: Einsicht schon am Tag der Bekanntgabe. -/
example : einsicht ⟨2027, 1, 12⟩ ⟨2027, 1, 12⟩ = .ja := by
  decide +kernel

end AustrianLawLean.UG.Pruefungsverfahren
