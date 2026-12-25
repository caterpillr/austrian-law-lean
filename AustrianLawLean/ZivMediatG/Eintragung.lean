import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Liste der Mediatoren: Eintragung, Aufrechterhaltung, Streichung (§§ 9, 10, 13, 14, 19, 20 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 9 (`NOR40041414`), § 10 (`NOR40041415`), § 13 (`NOR40041418`), § 14 (`NOR40041419`), § 19
(`NOR40041424`), § 20 (`NOR40223004`, ab 1. 1. 2022), alle ohne angekündigte künftige Fassung im RIS. § 902 Abs 2 ABGB
(`NOR12018626`) für die Fristrechnung.

Zitate:
* **§ 9 Abs 1 ZivMediatG:** „Anspruch auf Eintragung in die Liste der Mediatoren hat, wer nachweist, dass er 1. das 28.
  Lebensjahr vollendet hat, 2. fachlich qualifiziert ist, 3.vertrauenswürdig ist und 4. eine Haftpflichtversicherung nach
  § 19 abgeschlossen hat.“
* **§ 10 Abs 1 Satz 1 ZivMediatG:** „Fachlich qualifiziert ist, wer auf Grund einer entsprechenden Ausbildung (§ 29) über
  Kenntnisse und Fertigkeiten der Mediation verfügt sowie mit deren rechtlichen und psychosozialen Grundlagen vertraut ist.“
* **§ 13 Abs 1 ZivMediatG:** „Wer die Voraussetzungen der Eintragung in die Liste erfüllt, ist vom Bundesminister für Justiz
  für die Dauer von fünf Jahren, unter Anführung des Tages des Endes der Frist, einzutragen. Personen, die die
  Voraussetzungen nicht erfüllen, ist die Eintragung mit Bescheid zu versagen.“
* **§ 13 Abs 2 ZivMediatG:** „Der Mediator kann frühestens ein Jahr und spätestens drei Monate vor Ablauf der
  Eintragungsdauer schriftlich die Aufrechterhaltung der Eintragung für weitere zehn Jahre begehren. Er bleibt bis zur
  Entscheidung über den fristgerecht gestellten Antrag in die Liste eingetragen. Erneute Anträge, die Eintragung für jeweils
  weitere zehn Jahre aufrecht zu erhalten, sind zulässig.“
* **§ 13 Abs 3 Satz 2 ZivMediatG:** „Die Eintragung ist aufrechtzuerhalten, wenn die fachliche Qualifikation durch den
  Besuch von Fortbildungsveranstaltungen weiter gewährleistet ist und keine der übrigen Voraussetzungen nach § 14 vorliegt.“
* **§ 14 Abs 1 ZivMediatG:** „Der Bundesminister für Justiz hat, erforderlichenfalls nach Einholung eines Gutachtens des
  Ausschusses für Mediation, mit Bescheid den Mediator von der Liste zu streichen, wenn ihm zur Kenntnis gelangt, dass eine
  Voraussetzung nach § 9 weggefallen ist oder nicht bestanden hat, der Mediator seiner Pflicht nach § 20 nicht nachkommt oder
  er sonst gröblich oder trotz Mahnung wiederholt gegen seine Pflichten verstoßen hat.“
* **§ 14 Abs 2 ZivMediatG:** „Darüber hinaus ist der Mediator im Fall seines Verzichts, seines Todes oder wegen Ablaufs der
  Frist (§ 13) von der Liste zu streichen.“
* **§ 19 Abs 1 und 2 ZivMediatG:** „(1) Der Mediator hat zur Deckung der aus seiner Tätigkeit entstehenden
  Schadenersatzansprüche eine Haftpflichtversicherung bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer
  abzuschließen und diese während der Dauer seiner Eintragung in der Liste der Mediatoren aufrechtzuerhalten. (2) Für den
  Versicherungsvertrag muss Folgendes gelten: 1. auf ihn muss österreichisches Recht anwendbar sein; 2. die
  Mindestversicherungssumme hat 400 000 Euro für jeden Versicherungsfall zu betragen; 3. der Ausschluss oder eine zeitliche
  Begrenzung der Nachhaftung des Versicherers ist unzulässig.“
* **§ 20 ZivMediatG:** „Der Mediator hat sich angemessen, zumindest im Ausmaß von fünfzig Stunden innerhalb eines Zeitraums
  von fünf Jahren, fortzubilden und dies dem Bundesminister für Justiz alle fünf Jahre nachzuweisen.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der
  letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem
  der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

## Lesarten

* **Alter 28:** „das 28. Lebensjahr vollendet“ liest das Modell nach § 903 Satz 1 ABGB: Das Lebensjahr ist mit dem Beginn des
  28. Geburtstages vollendet (`Grundlagen.Datum.vollendetAmAnfang`; **Lesart**, das ZivMediatG sagt nichts anderes; die
  Ablaufregel des JGG gilt nicht).
* **Ende der Eintragung:** § 13 Abs 1 nennt „des Tages des Endes der Frist“ (in der Liste). Das Modell rechnet ihn nach § 902 Abs 2 ABGB vom Tag
  der Eintragung (`plusJahre`; **Lesart**: die Eintragung ist ein Ereignis, mit dem die Frist zu laufen beginnt; ob der
  Eintragungstag selbst mitzählt und das Ende deshalb einen Tag früher liegt, sagt das Gesetz nicht). Im Gesetz steht der Tag
  ohnehin in der Liste (§ 13 Abs 1), das Modell nimmt ihn als Eingabe `ende`.
* **Antragsfenster der Aufrechterhaltung:** „frühestens ein Jahr und spätestens drei Monate vor Ablauf“ ist eine
  Rückwärtsrechnung. Das Modell rechnet vorwärts vom Antragstag: Der Antrag ist rechtzeitig, wenn `Antragstag + 1 Jahr ≥ Ende`
  und `Antragstag + 3 Monate ≤ Ende` (`plusJahre`, `plusMonate` mit Klemmregel; **Lesart**; sie weicht von der Rückrechnung nur
  an Monatsenden ab). Ein Hinausschieben des letzten Tages auf den **nächsten** Werktag gibt es nach der Lesart des Modells bei dieser Rückwärtsfrist nicht: Art 1 Abs 1
  letzter Satz EuFrÜb nimmt zurückberechnete Fristen aus (Wortlaut in `Grundlagen/Fristende.lean`), und der Zweck der Frist spricht
  dagegen: VwGH Ra 2020/03/0048 (`ECLI:AT:VWGH:2020:RA2020030048.L01`): »Der Behörde soll demnach ein Zeitraum von zumindest drei
  Monaten zur Verfügung stehen«; ein späterer letzter Tag würde ihn verkürzen. Der Antrag geht an eine Verwaltungsbehörde (§ 13 Abs 1: Bundesminister für Justiz), darum stehen
  zwei Lesarten nebeneinander: der Antrag am rechnerisch letzten Tag (auch einem freien Tag) ist rechtzeitig (‚keine Wirkung‘;
  `antragRechtzeitig`), oder § 33 Abs 2 AVG wirkt spiegelbildlich und der letzte Tag ist der vorangehende Tag, der kein Samstag,
  Sonntag, Feiertag, Karfreitag oder 24. Dezember ist (`Fristfunktion.rueckwaertsBehoerde`, `Grundlagen.Fristende`, Annahme 11).
  Dazwischen antwortet `antragRechtzeitigW` mit `offen`. Ob die Frist verfahrens- oder materiellrechtlich ist (§ 33 Abs 2 AVG
  oder § 903 ABGB), wurde nicht geprüft. Im Beispiel `fenster_grenzen` fällt der letzte Tag (15. 3. 2031) auf einen Samstag:
  Der Antrag am Freitag, 14. 3., ist rechtzeitig, am Samstag, 15. 3., `offen`, am Sonntag, 16. 3. 2031, zu spät
  (`fenster_freier_tag`). Der Eingabetag `antrag` ist der Tag, an dem der Antrag bei der Behörde einlangt (**Annahme**); der
  Postlauf (§ 33 Abs 3 AVG) ist nicht modelliert.
* **Ende der Eintragung nach Ablauf:** „Ablauf der Frist“ nach § 14 Abs 2 ist der Tag nach dem Ende (`lt ende stichtag`); nach
  § 13 Abs 2 Satz 2 bleibt der Mediator trotzdem eingetragen, solange über einen fristgerechten Antrag nicht entschieden ist.
* **Wertungen:** Fachliche Qualifikation (§ 10), Vertrauenswürdigkeit (§ 9 Abs 1 Z 3, § 11 Abs 2 Satz 2), gröbliche oder
  wiederholte Pflichtverletzung (§ 14 Abs 1) und die Frage, ob die Qualifikation durch Fortbildung weiter gewährleistet ist
  (§ 13 Abs 3), sind unbestimmte Rechtsbegriffe und stehen als `Wertung` mit der Voreinstellung `offen`. „Nachweist“ (§ 9 Abs 1)
  und der Weg dahin (§ 11 Abs 2, § 12) sind nicht modelliert: Die Eingaben gelten als nachgewiesen.
* **Entscheidung:** Das Modell gibt die Entscheidung als `Wertung`: `ja` heißt „einzutragen“ (bzw. „aufrechtzuerhalten“, „zu
  streichen“), `nein` „zu versagen“ (bzw. „nicht aufrechtzuerhalten“, „nicht zu streichen“), `offen` „nicht entschieden“. Das Gesetz
  räumt für die Eintragung und die Streichung kein Ermessen ein („ist … einzutragen“, „ist … zu streichen“).

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "ZivMediatG 2003 §N"` bei VwGH für die §§ 9 (5 Rechtssätze), 13 (3), 14, 15, 16, 17, 18, 19, 20,
22, 31 und 32 (je 0 außer § 22 mit 1) und bei Justiz für `ZivMediatG` und `§9`, `§16`, `§18`, `§22` (je 0 Treffer); Volltextsuche ‚Mediator‘
bei Justiz (0), VwGH (4 Rechtssätze) und BVwG (99 Treffer, keiner zu §§ 9, 10, 13, 14, 19 oder 20 als Rechtsfrage, soweit die Titel
erkennbar sind). Alle unten genannten Rechtssätze sind im RIS im Wortlaut gelesen.

* **VwGH 2006/06/0220, 23. 6. 2010** (`ECLI:AT:VWGH:2010:2006060220.X04`; ZivMediatG §§ 10 Abs 2, 29, 34): »Aus § 10 Abs. 2
  ZivMediatG 2003 ergibt sich allgemein, dass Kenntnisse und Fertigkeiten von Angehörigen bestimmter Berufsgruppen, welche diese
  im Rahmen ihrer Ausbildung erworben haben, und die ihnen bei Ausübung der Mediation zustatten kommen, zu berücksichtigen
  sind. Daraus kann nicht abgeleitet werden, dass die Ausbildung zu einem solchen Beruf die Ausbildung zum Mediator gänzlich
  oder weitgehend ersetzen könnte.« Weiter: »… dass auch ein Angehöriger eines Quellberufes seine grundlegende Ausbildung in
  Mediation im Sinne des § 29 Abs. 2 leg. cit. angeführten Inhalte aufweisen muss.«
* **VwGH 2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X01`; ZivMediatG §§ 9, 13, 22): »Die Eintragung in die Liste der Mediatoren ist
  jedoch keine Voraussetzung für die Ausübung einer Tätigkeit als Mediator (vgl. die Regierungsvorlage 24 BlgNR 22. GP, 6, 14), nur
  die Bezeichnung "eingetragener Mediator" ist durch dieses Gesetz besonders geschützt.« (Das Modell zieht daraus keine Folge
  für die Eintragung; die Folgen für Hemmung und Bezeichnung stehen in `ZivMediatG.Hemmung` und `ZivMediatG.Pflichten`.)

* **VwGH Ra 2020/03/0048, 16. 6. 2020** (`ECLI:AT:VWGH:2020:RA2020030048.L01`; ZivMediatG § 13 Abs 2 und 3, § 7): »Die Frist nach § 13
  Abs. 2 ZivMediatG 2003 wurde vom Gesetzgeber mit der Überlegung vorgesehen, dass es der Behörde möglich sein soll, rechtzeitig vor
  dem Ende der Eintragung über die Verlängerung zu entscheiden […]. Der Behörde soll demnach ein Zeitraum von zumindest drei Monaten
  zur Verfügung stehen, um das Vorliegen der Voraussetzungen prüfen zu können«. Das nennt den Zweck der Grenze „spätestens drei Monate vor Ablauf“; eine Folge für die Rechnung des Modells
  (`fenster_grenzen`) zieht der Rechtssatz nicht.
* **VwGH Ra 2020/03/0048** (`ECLI:AT:VWGH:2020:RA2020030048.L02`; ZivMediatG § 11, § 13 Abs 2 und 3, AVG § 13 Abs 3): »Ein unzulässiger -
  weil verspäteter - Antrag auf Aufrechterhaltung der Neueintragung ist daher auch keinem Verbesserungsauftrag im Sinne des § 13
  Abs. 3 AVG zugänglich, durch den im Ergebnis die Sache des Verfahrens auf ein Neueintragungsverfahren umgestellt würde.« Das Modell
  nimmt daraus: Ein Antrag außerhalb des Fensters ist unzulässig (`antragZulaessig`); dass die Behörde ihn zurückweist und der
  Antragsteller einen neuen Antrag auf Eintragung stellen muss, ist die Folge, die das Modell nicht weiter rechnet (Anwendung).
* **VwGH 2007/06/0316, 15. 9. 2009** (`ECLI:AT:VWGH:2009:2007060316.X01`; §§ 9, 34) und **2006/06/0220** (`ECLI:AT:VWGH:2010:2006060220.X06`):
  Mitwirkungspflicht des Antragstellers bei der Beurteilung der fachlichen Qualifikation (zum Stichtag des § 34); das Modell nimmt
  die Qualifikation als nachgewiesen an (siehe „Nicht modelliert“).

## Befunde

* **Ein Quellberuf ersetzt die Mediationsausbildung nicht allein (Rechtssatz X04), das Modell führt ihn aber nicht als Feld.** § 10 Abs 2 verlangt, Kenntnisse aus einem
  Quellberuf zu berücksichtigen; der Rechtssatz X04 sagt dazu, die Ausbildung zu einem solchen Beruf könne die Ausbildung zum Mediator nicht »gänzlich oder weitgehend ersetzen«, und dass auch
  ein Angehöriger eines Quellberufs eine grundlegende Ausbildung in Mediation aufweisen muss, begründet der VwGH mit »§ 34 iVm § 29« (Stichtagsfall; die Übertragung auf § 9 und § 10
  insgesamt ist eine **Analogie**). Das Modell hat dafür kein eigenes Feld (ein Feld, das nichts liest, wäre ein Scheinparameter): Die fachliche Qualifikation ist die Wertung der
  Ausbildung in Mediation (`Qualifikation.fachlich`); die Kenntnisse aus einem Quellberuf rechnet der Aufrufer in diese Wertung ein. Das Modell prüft nicht, ob er sie nach X04 gewürdigt hat.
  Der Satz `fachlich_ist_ausbildung` ist ausgewiesen, er folgt aus der Definition und zeigt nur, dass es kein weiteres Feld gibt, das die Qualifikation auf `ja` hebt.
* **Zahlen der Eintragung beidseitig (`alter_grenze`, `haftpflicht_grenzen`, `fortbildung_grenzen`).** 28 Jahre ab dem Beginn des
  28. Geburtstages, 400 000 Euro Versicherungssumme je Versicherungsfall, 50 Fortbildungsstunden in fünf Jahren: jeweils der
  letzte Wert, der genügt, und der erste, der nicht genügt.
* **Feststehend schlägt offen (`tatsache_fehlt_dann_nein`, `unter_fuenfzig_streichung_ja`).** Fehlt eine Tatsache des § 9 Abs 1
  (Alter, Haftpflichtversicherung), ist der Antrag zu versagen, auch wenn Qualifikation und Vertrauenswürdigkeit noch offen sind;
  sind nach Ablauf des Fünfjahreszeitraums unter 50 Stunden Fortbildung nachgewiesen, ist die Streichung `ja`, auch wenn die Frage
  der gröblichen Pflichtverletzung offen ist (vor Ablauf des Zeitraums ist die Pflicht noch nicht verletzt).
* **Das Antragsfenster liegt immer vor dem Ende (`fenster_vor_ende`).** Wer im Fenster des § 13 Abs 2 (nach der Lesart des
  Modells) rechtzeitig beantragt, beantragt für jeden Antragstag vor dem Ende der Eintragung; die Grenzen des Fensters stehen in
  `fenster_grenzen`.

**§ 13 Abs 3 Satz 2** (`Eingetragen.aufrechterhaltung`): „wenn“ nennt eine hinreichende Bedingung. Eine verneinte Gewährleistung allein
ergibt `offen`; `nein` folgt aus einem feststehenden übrigen Grund nach § 14, oder wenn Qualifikation und Gewährleistung
beide verneint sind (`aufrechterhaltung_nein_gdw`). „Der übrigen
Voraussetzungen“ liest das Modell als die Gründe des § 14 Abs 1 ohne die fachliche Qualifikation (**Lesart**). Für `ja` muss außerdem die
Qualifikation nach § 9 (Feld `person`) bejaht sein: Ist sie offen, oder verneint bei nicht verneinter Gewährleistung, bleibt das Ergebnis `offen`, weil § 14 Abs 1 bei einer
weggefallenen Voraussetzung streicht (**Lesart**).

## Nicht modelliert

* Antrag, Beilagen, Prüfung, Aufforderung und Ladung (§§ 8, 9 Abs 2, 11, 12) stehen in `ZivMediatG.Antrag`; die Ausbildung nach § 29 samt
  Verordnung und die Übergangsregel des § 34 in `ZivMediatG.Ausbildung`; die Ausbildungseinrichtungen (§§ 23 bis 28) in
  `ZivMediatG.Ausbildungseinrichtung`; Beirat und Ausschuss (§§ 4 bis 7) in `ZivMediatG.Gremien`.
* Die Mitteilungspflicht (§ 21); ihre Verletzung ist eine Verwaltungsübertretung in `ZivMediatG.Pflichten`.
* Die Fortbildungsstunden werden nur als Gesamtzahl je Fünfjahreszeitraum gezählt; welche Veranstaltung „angemessen“ ist, bleibt
  offen. Der Fortbildungszeitraum ist nicht an die Eintragungsdauer gebunden; die Verlängerung von 2020 (§ 20 zweiter Satz) rechnet
  `ZivMediatG.Antrag.zeitraumEnde`, das Feld `fortbildungszeitraumAbgelaufen` bleibt hier eine Eingabe.
* Die Rechtsfolgen der Streichung (§ 14 Abs 3: Eintrag „in Evidenz“) und der Bescheid; die Zurückweisung eines verspäteten Antrags und die
  Mitwirkungspflicht des Antragstellers (VwGH 2007/06/0316).
* § 35 (die Gewerbeordnung 1994 ist auf die Tätigkeit eingetragener Mediatoren nicht anzuwenden; Verweise sind dynamisch) und § 36
  (Vollziehung): ohne Einfluss auf die hier gerechneten Voraussetzungen und Fristen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 13, 14, 19, 20 ZivMediatG, VwGH 2006/06/0220, Ra 2020/03/0048 | `alter_grenze`, `haftpflicht_grenzen`, `tatsache_fehlt_dann_nein`, `unter_fuenfzig_streichung_ja`, `fenster_vor_ende`, `fenster_freier_tag`

namespace AustrianLawLean.ZivMediatG.Eintragung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Haftpflichtversicherung (§ 19 Abs 1 und 2) -/

/-- Die Haftpflichtversicherung des Mediators, soweit § 19 sie regelt. Alle Felder sind Tatsachen (Pflichtfelder). -/
structure Haftpflicht where
  /-- § 19 Abs 1: Der Versicherer ist zum Geschäftsbetrieb in Österreich berechtigt. -/
  versichererBerechtigt : Bool
  /-- § 19 Abs 2 Z 1: Auf den Versicherungsvertrag ist österreichisches Recht anwendbar. -/
  oesterreichischesRecht : Bool
  /-- § 19 Abs 2 Z 2: Versicherungssumme je Versicherungsfall in Euro. -/
  summeEuro : Nat
  /-- § 19 Abs 2 Z 3: Die Nachhaftung des Versicherers ist ausgeschlossen oder zeitlich begrenzt. -/
  nachhaftungBegrenzt : Bool
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2: Die Versicherung genügt dem Gesetz: berechtigter Versicherer, österreichisches Recht, mindestens
    400 000 Euro je Versicherungsfall, Nachhaftung weder ausgeschlossen noch zeitlich begrenzt. -/
def Haftpflicht.genuegt (h : Haftpflicht) : Bool :=
  h.versichererBerechtigt && h.oesterreichischesRecht && decide (400000 ≤ h.summeEuro) && !h.nachhaftungBegrenzt

/-- Eine Versicherung, die genau die Mindestanforderungen erfüllt (Annahme des Beispiels). -/
def musterHaftpflicht : Haftpflicht :=
  { versichererBerechtigt := true, oesterreichischesRecht := true, summeEuro := 400000, nachhaftungBegrenzt := false }

/-- **Grenzen (beidseitig):** 400 000 Euro genügen, 399 999 nicht; jede der drei anderen Anforderungen ist für sich
    notwendig (nicht berechtigter Versicherer, fremdes Recht, begrenzte Nachhaftung). -/
theorem haftpflicht_grenzen :
    musterHaftpflicht.genuegt = true ∧ { musterHaftpflicht with summeEuro := 399999 }.genuegt = false ∧
    { musterHaftpflicht with versichererBerechtigt := false }.genuegt = false ∧
    { musterHaftpflicht with oesterreichischesRecht := false }.genuegt = false ∧
    { musterHaftpflicht with nachhaftungBegrenzt := true }.genuegt = false := by
  decide

/-! ## Voraussetzungen der Eintragung (§ 9 Abs 1, § 10) -/

/-- Qualifikation nach § 10, soweit das Modell sie unterscheidet. -/
structure Qualifikation where
  /-- § 10 Abs 1 iVm § 29: Der Bewerber verfügt auf Grund einer entsprechenden Ausbildung in Mediation über die
      Kenntnisse und Fertigkeiten und ist mit den rechtlichen und psychosozialen Grundlagen vertraut (Wertung). Die
      Kenntnisse aus einem Quellberuf nach Abs 2 sind dabei zu berücksichtigen, ersetzen die Ausbildung aber nicht allein
      (VwGH 2006/06/0220, Rechtssatz X04: »nicht … gänzlich oder weitgehend ersetzen«); der Aufrufer fasst sie in diese Wertung. -/
  mediationsausbildung : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 1 (mit VwGH 2006/06/0220, Rechtssatz X04): fachlich qualifiziert ist, wer die Mediationsausbildung
    hat; ein Quellberuf wird nicht gesondert gelesen (siehe Befunde). -/
def Qualifikation.fachlich (q : Qualifikation) : Wertung := q.mediationsausbildung

/-- **Satz (ausgewiesen, folgt aus der Definition):** Die fachliche Qualifikation ist genau die Wertung der Ausbildung in Mediation; es gibt kein weiteres Feld, das sie auf `ja` hebt. -/
theorem fachlich_ist_ausbildung (m : Wertung) : ({ mediationsausbildung := m } : Qualifikation).fachlich = m := rfl

/-- Ohne die Entscheidung über die Ausbildung bleibt die Qualifikation `offen`; ist sie verneint, `nein`; bejaht `ja`. -/
example :
    ({ mediationsausbildung := .nein } : Qualifikation).fachlich = .nein ∧
    ({ mediationsausbildung := .ja } : Qualifikation).fachlich = .ja ∧
    ({} : Qualifikation).fachlich = .offen := by decide

/-- Der Bewerber um die Eintragung (§ 9 Abs 1). -/
structure Bewerber where
  /-- Geburtsdatum (Z 1; Tatsache). -/
  geburtsdatum : Datum
  /-- Z 2: fachliche Qualifikation (§ 10). -/
  qualifikation : Qualifikation
  /-- Z 3: Vertrauenswürdigkeit (Wertung; Hinweise gibt die Strafregisterbescheinigung, § 11 Abs 2 Satz 2). -/
  vertrauenswuerdig : Wertung := .offen
  /-- Z 4: die abgeschlossene Haftpflichtversicherung (`none`: keine). -/
  haftpflicht : Option Haftpflicht
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Z 1: Das 28. Lebensjahr ist am `stichtag` vollendet (Beginn des 28. Geburtstages, § 903 Satz 1 ABGB; Lesart). -/
def Bewerber.alterErreicht (b : Bewerber) (stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang b.geburtsdatum stichtag 28

/-- § 9 Abs 1 Z 4: Es besteht eine Haftpflichtversicherung, die § 19 genügt. -/
def Bewerber.versichert (b : Bewerber) : Bool :=
  match b.haftpflicht with
  | none => false
  | some h => h.genuegt

/-- Die Tatsachen des § 9 Abs 1: Alter (Z 1) und Haftpflichtversicherung (Z 4). -/
def Bewerber.tatsachen (b : Bewerber) (stichtag : Datum) : Bool :=
  b.alterErreicht stichtag && b.versichert

/-- § 9 Abs 1: Sind die Voraussetzungen der Eintragung am `stichtag` erfüllt? Kleene-`und` aus den Tatsachen (Z 1, Z 4) und den
    Wertungen (Z 2, Z 3). Fehlt eine Tatsache, ist das Ergebnis `nein` (auch bei offenen Wertungen); sind alle Tatsachen
    erfüllt und eine Wertung offen, bleibt es `offen`, nie „erfüllt“. -/
def Bewerber.voraussetzungen (b : Bewerber) (stichtag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (b.tatsachen stichtag)) (Wertung.und b.qualifikation.fachlich b.vertrauenswuerdig)

/-- § 13 Abs 1: Entscheidung über den Antrag. `ja`: einzutragen; `nein`: Eintragung mit Bescheid zu versagen; `offen`: nicht
    entschieden. Gebundene Entscheidung, kein Ermessen (Lesart: „ist … einzutragen“). -/
def Bewerber.eintragung (b : Bewerber) (stichtag : Datum) : Wertung := b.voraussetzungen stichtag

/-- Ein Bewerber, der genau die Mindestwerte erfüllt: am 14. Dezember 2026 ist der 28. Geburtstag (14. 12. 1998) erreicht;
    Versicherung genau an der Grenze; Qualifikation und Vertrauenswürdigkeit entschieden (Annahmen des Beispiels). -/
def musterBewerber : Bewerber :=
  { geburtsdatum := ⟨1998, 12, 14⟩, qualifikation := { mediationsausbildung := .ja },
    vertrauenswuerdig := .ja, haftpflicht := some musterHaftpflicht }

/-- **Grenze des Alters (beidseitig):** Am 28. Geburtstag (14. 12. 2026) ist das 28. Lebensjahr vollendet, am Tag davor nicht.
    Wer am 29. 2. 1996 geboren ist, hat den 28. Geburtstag 2024 am 29. 2. (2024 ist ein Schaltjahr): am 29. 2. 2024 ist das
    Lebensjahr vollendet, am 28. 2. 2024 nicht. -/
theorem alter_grenze :
    musterBewerber.alterErreicht ⟨2026, 12, 14⟩ = true ∧ musterBewerber.alterErreicht ⟨2026, 12, 13⟩ = false ∧
    { musterBewerber with geburtsdatum := ⟨1996, 2, 29⟩ }.alterErreicht ⟨2024, 2, 29⟩ = true ∧
    { musterBewerber with geburtsdatum := ⟨1996, 2, 29⟩ }.alterErreicht ⟨2024, 2, 28⟩ = false := by
  decide

/-- **Klemmregel (§ 902 Abs 2 ABGB):** Wer am 29. 2. 1996 geboren ist, hat den 27. Geburtstag im Nicht-Schaltjahr 2023 am 28. 2. (nicht am
    1. 3.): am 28. 2. 2023 ist das 27. Lebensjahr vollendet, am 27. 2. 2023 nicht. -/
theorem klemmregel_beispiele :
    Datum.vollendetAmAnfang ⟨1996, 2, 29⟩ ⟨2023, 2, 28⟩ 27 = true ∧ Datum.vollendetAmAnfang ⟨1996, 2, 29⟩ ⟨2023, 2, 27⟩ 27 = false := by
  decide

/-- **Nicht-Leerheit und Ausgänge der Entscheidung:** Das Muster ist einzutragen; ist die Vertrauenswürdigkeit nicht
    entschieden, bleibt es offen; ist sie verneint, ist zu versagen; ohne Haftpflichtversicherung oder am Tag vor dem 28.
    Geburtstag ist zu versagen, auch bei offener Vertrauenswürdigkeit. -/
theorem eintragung_ausgaenge :
    musterBewerber.eintragung ⟨2026, 12, 14⟩ = .ja ∧
    { musterBewerber with vertrauenswuerdig := .offen }.eintragung ⟨2026, 12, 14⟩ = .offen ∧
    { musterBewerber with vertrauenswuerdig := .nein }.eintragung ⟨2026, 12, 14⟩ = .nein ∧
    { musterBewerber with haftpflicht := none, vertrauenswuerdig := .offen }.eintragung ⟨2026, 12, 14⟩ = .nein ∧
    musterBewerber.eintragung ⟨2026, 12, 13⟩ = .nein ∧
    { musterBewerber with haftpflicht := some { musterHaftpflicht with summeEuro := 399999 } }.eintragung ⟨2026, 12, 14⟩ = .nein ∧
    { musterBewerber with qualifikation := { mediationsausbildung := .nein } }.eintragung ⟨2026, 12, 14⟩ = .nein := by
  decide

/-- **Satz (feststehend schlägt offen; ausgewiesen, folgt aus dem Kleene-`und` der Definition):** Fehlt eine Tatsache des
    § 9 Abs 1 Z 1 oder Z 4, ist die Eintragung zu versagen, wie immer die Wertungen ausfallen. -/
theorem tatsache_fehlt_dann_nein (b : Bewerber) (stichtag : Datum) (h : b.tatsachen stichtag = false) :
    b.eintragung stichtag = .nein := by
  unfold Bewerber.eintragung Bewerber.voraussetzungen; rw [h]; rfl

/-- **Satz (Monotonie):** Wird eine offene Wertung entschieden (Qualifikation oder Vertrauenswürdigkeit), ändert sich keine
    schon entschiedene Antwort. -/
theorem eintragung_monoton (b : Bewerber) (stichtag : Datum) (q q' v v' : Wertung) (hq : q ⊑ q') (hv : v ⊑ v') :
    ({ b with qualifikation := { b.qualifikation with mediationsausbildung := q }, vertrauenswuerdig := v } : Bewerber).eintragung stichtag ⊑
    ({ b with qualifikation := { b.qualifikation with mediationsausbildung := q' }, vertrauenswuerdig := v' } : Bewerber).eintragung stichtag :=
  und_mono (verfeinert_refl _) (und_mono hq hv)

/-! ## Dauer der Eintragung und Aufrechterhaltung (§ 13 Abs 1 und 2) -/

/-- § 13 Abs 1 iVm § 902 Abs 2 ABGB: Der Tag des Endes der fünfjährigen Eintragung, gerechnet vom Tag der Eintragung
    (**Lesart**, siehe Dateikopf). -/
def eintragungsEnde (eintragungstag : Datum) : Datum := Datum.plusJahre eintragungstag 5

/-- § 13 Abs 2 iVm § 902 Abs 2 ABGB: Ende nach einer Aufrechterhaltung für weitere zehn Jahre, gerechnet vom bisherigen Ende
    (**Lesart**: die Verlängerung schließt an das Ende an). -/
def verlaengerungsEnde (bisherigesEnde : Datum) : Datum := Datum.plusJahre bisherigesEnde 10

/-- § 13 Abs 2 Satz 1: Ist ein Antrag auf Aufrechterhaltung am `antrag` rechtzeitig, wenn die Eintragung am `ende` abläuft?
    Frühestens ein Jahr (`ende ≤ antrag + 1 Jahr`), spätestens drei Monate vor Ablauf (`antrag + 3 Monate ≤ ende`); die Rückrechnung
    ist als Vorwärtsrechnung vom Antragstag gelesen (**Lesart**, siehe Dateikopf). Ein freier Tag am Fristende wirkt hier nicht (Lesart ‚keine
    Wirkung‘; mit beiden Lesarten: `antragRechtzeitigW`). -/
def antragRechtzeitig (ende antrag : Datum) : Bool :=
  Datum.le ende (Datum.plusJahre antrag 1) && Datum.le (Datum.plusMonate antrag 3) ende

/-- Ein Antrag auf Aufrechterhaltung ist zulässig, wenn er im Fenster des § 13 Abs 2 liegt; ein verspäteter oder zu früher Antrag
    ist unzulässig (der zu frühe nach dem Wortlaut „frühestens“, der verspätete auch nach VwGH Ra 2020/03/0048, Rechtssatz L02: nicht in
    einen Antrag auf Neueintragung zu verbessern; die Zurückweisung und der neue Antrag sind nicht modelliert). Ausgewiesen: gleichbedeutend mit
    `antragRechtzeitig`, also ohne Wirkung eines freien Tags am Fristende (siehe `antragRechtzeitigW`). -/
def antragZulaessig (ende antrag : Datum) : Bool := antragRechtzeitig ende antrag

/-- Der rechnerisch letzte Antragstag (Tageszahl): der späteste Tag, dessen drei Monate (`Datum.plusMonate`) nicht nach dem `ende` enden; von hinten gesucht (höchstens 400 Tage). -/
def spaetesterAntragSuche (ende : Datum) : Nat → Nat → Nat
  | 0, t => t
  | n + 1, t => if Datum.le (Datum.plusMonate (Datum.ofTag t) 3) ende then t else spaetesterAntragSuche ende n (t - 1)

/-- Das Ende der Frist, bis zu der der Antrag spätestens gestellt sein muss (rückgerechnet, `Fristfunktion.rueckwaertsBehoerde`): zwischen dem rechnerisch letzten Tag
    und dem vorangehenden Tag, der nach § 33 Abs 2 AVG nicht frei ist (**Lesart**); der nächste Werktag ist keine Lesart (Art 1 Abs 1 letzter Satz EuFrÜb). -/
def antragSpaetEnde (ende : Datum) : Fristende.Ende :=
  Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) (spaetesterAntragSuche ende 400 ende.toTag)

/-- Wie `antragRechtzeitig`, mit beiden Lesarten zum letzten Tag: `ja` bis zum vorangehenden nicht freien Tag, `offen` nach ihm bis zum rechnerisch letzten Tag, wenn dieser ein Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember ist, `nein` danach; zu früh (mehr als ein Jahr vor dem Ende) ist `nein`.
    Endet die Eintragung vor dem 1. Jänner 2001 (dann kann der Antrag vor dem 1. Jänner 2000 liegen), bleibt die Antwort `offen`: Die Tageszählung des Modells beginnt erst 2000. -/
def antragRechtzeitigW (ende antrag : Datum) : Wertung :=
  if Datum.lt ende ⟨2001, 1, 1⟩ then .offen
  else if Datum.le ende (Datum.plusJahre antrag 1) then (antragSpaetEnde ende).rechtzeitig antrag.toTag else .nein

/-- **Freier Tag am Ende des Fensters** (§ 13 Abs 2). Endet die Eintragung am 15. 6. 2031, ist der letzte Antragstag rechnerisch
    Samstag, 15. 3. 2031: Antrag am Freitag, 14. 3. `ja`, am Samstag `offen`, am Sonntag und am Montag, 17. 3. `nein` (der nächste
    Werktag ist keine Lesart); zu früh (14. 6. 2030) `nein`. Ist der letzte Tag ein Werktag (Ende 15. 6. 2032, letzter Tag
    Montag, 15. 3. 2032), rückt nichts. Ein Sonntag (Ende 15. 6. 2026): Freitag, 13. 3. `ja`, Samstag und Sonntag `offen`, Montag,
    16. 3. `nein`. -/
theorem fenster_freier_tag :
    antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2031, 3, 14⟩ = .ja ∧ antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2031, 3, 15⟩ = .offen ∧
    antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2031, 3, 16⟩ = .nein ∧ antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2031, 3, 17⟩ = .nein ∧
    antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2030, 6, 14⟩ = .nein ∧ antragRechtzeitigW ⟨2031, 6, 15⟩ ⟨2030, 6, 15⟩ = .ja ∧
    antragRechtzeitigW ⟨2032, 6, 15⟩ ⟨2032, 3, 15⟩ = .ja ∧ antragRechtzeitigW ⟨2032, 6, 15⟩ ⟨2032, 3, 16⟩ = .nein ∧
    antragRechtzeitigW ⟨2026, 6, 15⟩ ⟨2026, 3, 13⟩ = .ja ∧ antragRechtzeitigW ⟨2026, 6, 15⟩ ⟨2026, 3, 14⟩ = .offen ∧
    antragRechtzeitigW ⟨2026, 6, 15⟩ ⟨2026, 3, 15⟩ = .offen ∧ antragRechtzeitigW ⟨2026, 6, 15⟩ ⟨2026, 3, 16⟩ = .nein := by
  decide +kernel

/-- **Karfreitag und 24. Dezember am Ende des Fensters** (Lesart wie oben): Endet die Eintragung am 26. 6. 2027, ist der rechnerisch
    letzte Tag Karfreitag, 26. 3. 2027: am 25. 3. `ja`, am 26. 3. `offen`, am 27. 3. `nein`. Endet sie am 24. 3. 2028, ist er der 24. 12. 2027 (ein
    Freitag): am 23. 12. `ja`, am 24. 12. `offen`, am 25. 12. `nein`. -/
theorem fenster_karfreitag_heiligabend :
    antragRechtzeitigW ⟨2027, 6, 26⟩ ⟨2027, 3, 25⟩ = .ja ∧ antragRechtzeitigW ⟨2027, 6, 26⟩ ⟨2027, 3, 26⟩ = .offen ∧
    antragRechtzeitigW ⟨2027, 6, 26⟩ ⟨2027, 3, 27⟩ = .nein ∧
    antragRechtzeitigW ⟨2028, 3, 24⟩ ⟨2027, 12, 23⟩ = .ja ∧ antragRechtzeitigW ⟨2028, 3, 24⟩ ⟨2027, 12, 24⟩ = .offen ∧
    antragRechtzeitigW ⟨2028, 3, 24⟩ ⟨2027, 12, 25⟩ = .nein := by
  decide +kernel

/-- **Grenze der Zählung:** Ein Ende am 31. 12. 2000 bleibt `offen`, ein Ende ab dem 1. 1. 2001 wird gerechnet. -/
theorem fenster_vor_2001_offen :
    antragRechtzeitigW ⟨2000, 12, 31⟩ ⟨2000, 3, 1⟩ = .offen ∧ antragRechtzeitigW ⟨2001, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧
    antragRechtzeitigW ⟨2001, 1, 1⟩ ⟨1999, 12, 31⟩ = .nein := by
  decide +kernel

/-- **Fristen im Beispiel:** Eintragung am 14. 12. 2026 endet am 14. 12. 2031; eingetragen am 29. 2. 2024 endet die Frist am
    28. 2. 2029 (der 29. fehlt im Februar 2029); weitere zehn Jahre ab 14. 12. 2031 enden am 14. 12. 2041, ab 29. 2. 2032 am 28. 2. 2042 (Klemmregel). -/
theorem ende_beispiele :
    eintragungsEnde ⟨2026, 12, 14⟩ = ⟨2031, 12, 14⟩ ∧ eintragungsEnde ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧
    verlaengerungsEnde ⟨2031, 12, 14⟩ = ⟨2041, 12, 14⟩ ∧ verlaengerungsEnde ⟨2032, 2, 29⟩ = ⟨2042, 2, 28⟩ := by
  decide

/-- **Grenzen des Fensters (beidseitig):** Endet die Eintragung am 15. 6. 2031, ist ein Antrag am 15. 6. 2030 (ein Jahr vor dem
    Ende) rechtzeitig, am 14. 6. 2030 zu früh; am 15. 3. 2031 (drei Monate vor dem Ende, ein Samstag) rechtzeitig, am 16. 3. 2031 zu spät
    (Lesart ‚keine Wirkung‘ des freien Tags, siehe Dateikopf; mit beiden Lesarten: `antragRechtzeitigW`). -/
theorem fenster_grenzen :
    antragRechtzeitig ⟨2031, 6, 15⟩ ⟨2030, 6, 15⟩ = true ∧ antragRechtzeitig ⟨2031, 6, 15⟩ ⟨2030, 6, 14⟩ = false ∧
    antragRechtzeitig ⟨2031, 6, 15⟩ ⟨2031, 3, 15⟩ = true ∧ antragRechtzeitig ⟨2031, 6, 15⟩ ⟨2031, 3, 16⟩ = false := by
  decide

/-- **Zulässigkeit (beidseitig):** Der Antrag am letzten Tag des Fensters (15. 3. 2031) ist zulässig, der am nächsten Tag unzulässig; der
    Antrag am ersten Tag des Fensters (15. 6. 2030) ist zulässig, der am Tag davor unzulässig (ausgewiesen: wie `fenster_grenzen`; Lesart
    ‚keine Wirkung‘ des freien Tags, mit beiden Lesarten ist der Samstag, 15. 3. 2031, `offen`). -/
theorem antrag_zulaessig_grenzen :
    antragZulaessig ⟨2031, 6, 15⟩ ⟨2031, 3, 15⟩ = true ∧ antragZulaessig ⟨2031, 6, 15⟩ ⟨2031, 3, 16⟩ = false ∧
    antragZulaessig ⟨2031, 6, 15⟩ ⟨2030, 6, 15⟩ = true ∧ antragZulaessig ⟨2031, 6, 15⟩ ⟨2030, 6, 14⟩ = false := by
  decide

/-- **Satz (das Fenster liegt vor dem Ende):** Ein rechtzeitiger Antrag liegt kalendarisch vor dem Tag des Endes der
    Eintragung (nach der Lesart des Modells). -/
theorem fenster_vor_ende (ende antrag : Datum) (h : antragRechtzeitig ende antrag = true) :
    Datum.lt antrag ende = true := by
  simp only [antragRechtzeitig, Bool.and_eq_true] at h
  obtain ⟨_, h2⟩ := h
  simp [Datum.le, Datum.lt, Datum.plusMonate] at h2 ⊢
  rcases h2 with h | ⟨h, h'⟩
  · have := of_decide_eq_true h; omega
  · rcases h' with h' | ⟨h', _⟩
    · have := of_decide_eq_true h'; omega
    · omega

/-! ## Fortbildung und Streichung (§ 14, § 20) -/

/-- § 20: Die Fortbildungspflicht ist erfüllt: mindestens fünfzig Stunden in fünf Jahren und der Nachweis gegenüber dem
    Bundesminister für Justiz (die Angemessenheit der Fortbildung bleibt außer Betracht). -/
def fortbildungErfuellt (stunden : Nat) (nachgewiesen : Bool) : Bool := decide (50 ≤ stunden) && nachgewiesen

/-- **Grenzen (beidseitig):** 50 Stunden genügen (mit Nachweis), 49 nicht; ohne Nachweis genügen auch 50 nicht. -/
theorem fortbildung_grenzen :
    fortbildungErfuellt 50 true = true ∧ fortbildungErfuellt 49 true = false ∧ fortbildungErfuellt 50 false = false := by
  decide

/-- Ein eingetragener Mediator, soweit § 14 und § 13 Abs 3 an ihn anknüpfen. -/
structure Eingetragen where
  /-- Die Person (Voraussetzungen nach § 9, die fortbestehen müssen). -/
  person : Bewerber
  /-- Fortbildungsstunden im Fünfjahreszeitraum (§ 20). -/
  fortbildungsstunden : Nat
  /-- Die Fortbildung ist dem Bundesminister für Justiz nachgewiesen (§ 20). -/
  fortbildungNachgewiesen : Bool
  /-- § 20: Der Fünfjahreszeitraum der Fortbildung ist abgelaufen (Tatsache); vorher ist die Pflicht noch nicht verletzt. -/
  fortbildungszeitraumAbgelaufen : Bool
  /-- § 14 Abs 1 letzter Fall: gröblicher oder trotz Mahnung wiederholter Verstoß gegen Pflichten (Wertung). -/
  verstoss : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 20 und § 14 Abs 1: Die Pflicht zur Fortbildung ist verletzt, wenn der Fünfjahreszeitraum abgelaufen ist und weniger als fünfzig
    Stunden oder kein Nachweis vorliegen. Vor Ablauf des Zeitraums ist sie nicht verletzt (Lesart: Nachweis und Stundenzahl sind erst am Ende
    des Zeitraums fällig). -/
def Eingetragen.fortbildungVerletzt (e : Eingetragen) : Bool :=
  e.fortbildungszeitraumAbgelaufen && !fortbildungErfuellt e.fortbildungsstunden e.fortbildungNachgewiesen

/-- § 14 Abs 1: Ist der Mediator mit Bescheid von der Liste zu streichen? Kleene-`oder` der drei Gründe: Wegfall oder Fehlen einer
    Voraussetzung nach § 9 (die Verneinung von `voraussetzungen`), Verletzung der Pflicht nach § 20, gröblicher oder wiederholter
    Verstoß. Steht ein Grund fest, ist das Ergebnis `ja`, auch wenn ein anderer offen ist. -/
def Eingetragen.streichungNachAbs1 (e : Eingetragen) (stichtag : Datum) : Wertung :=
  Wertung.oder (Wertung.nicht (e.person.voraussetzungen stichtag))
    (Wertung.oder (Wertung.ofBool (e.fortbildungVerletzt)) e.verstoss)

/-- § 14 Abs 2: Verzicht, Tod oder Ablauf der Frist (§ 13): Der Tag nach dem `ende` ist der Ablauf; ein fristgerecht gestellter,
    noch nicht entschiedener Antrag auf Aufrechterhaltung verhindert die Streichung (§ 13 Abs 2 Satz 2). -/
def streichungNachAbs2 (verzicht tod : Bool) (ende stichtag : Datum) (antragUnentschieden : Bool) : Bool :=
  verzicht || tod || (Datum.lt ende stichtag && !antragUnentschieden)

/-- § 14: Ist der Mediator zu streichen (Abs 2 zwingend, sonst Abs 1)? -/
def Eingetragen.streichung (e : Eingetragen) (stichtag : Datum) (verzicht tod : Bool) (ende : Datum)
    (antragUnentschieden : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool (streichungNachAbs2 verzicht tod ende stichtag antragUnentschieden))
    (e.streichungNachAbs1 stichtag)

/-- § 13 Abs 3 Satz 2 („der übrigen Voraussetzungen nach § 14“): die Gründe des § 14 Abs 1 ohne die fachliche Qualifikation, die
    Abs 3 eigens nennt: eine andere Voraussetzung nach § 9 fehlt (Alter, Haftpflichtversicherung, Vertrauenswürdigkeit), die Pflicht nach
    § 20 ist verletzt, oder ein gröblicher oder wiederholter Verstoß (**Lesart** des Wortes „übrigen“). -/
def Eingetragen.uebrigeGruende (e : Eingetragen) (stichtag : Datum) : Wertung :=
  Wertung.oder
    (Wertung.nicht (Wertung.und (Wertung.ofBool (e.person.tatsachen stichtag)) e.person.vertrauenswuerdig))
    (Wertung.oder (Wertung.ofBool (e.fortbildungVerletzt)) e.verstoss)

/-- § 13 Abs 3 Satz 2: Ist die Eintragung aufrechtzuerhalten? Der Satz nennt eine hinreichende Bedingung („ist aufrechtzuerhalten,
    wenn“): `ja`, wenn die Qualifikation durch Fortbildung weiter gewährleistet ist (Wertung `qualifikationGewaehrleistet`), feststeht,
    dass kein übriger Grund vorliegt, und die Qualifikation nach § 9 (Feld `person`) bejaht ist (**Lesart**). `nein`, wenn ein übriger Grund nach § 14 feststeht, oder wenn die Qualifikation nach § 9 und die
    Gewährleistung beide verneint sind; dann ist der Mediator nach § 14 Abs 1 zu
    streichen. Sonst `offen`: Ist nur die Gewährleistung verneint, sagt Satz 2 nichts. Fehlt die Qualifikation nach § 9 (Feld `person`),
    während die Fortbildung sie gewährleisten soll, gehen § 13 Abs 3 und § 14 Abs 1 auseinander, ebenfalls `offen`. -/
def Eingetragen.aufrechterhaltung (e : Eingetragen) (stichtag : Datum) (qualifikationGewaehrleistet : Wertung) : Wertung :=
  if e.uebrigeGruende stichtag = .ja then .nein
  else if e.person.qualifikation.fachlich = .nein ∧ qualifikationGewaehrleistet = .nein then .nein
  else if Wertung.und qualifikationGewaehrleistet
      (Wertung.und (Wertung.nicht (e.uebrigeGruende stichtag)) e.person.qualifikation.fachlich) = .ja then .ja
  else .offen

/-- **Satz:** `nein` gibt Abs 3 im Modell genau dann, wenn ein übriger Grund nach § 14 feststeht oder die
    Qualifikation nach § 9 und ihre Gewährleistung beide verneint sind; die verneinte Gewährleistung allein
    macht kein `nein`. -/
theorem aufrechterhaltung_nein_gdw (e : Eingetragen) (stichtag : Datum) (q : Wertung) :
    e.aufrechterhaltung stichtag q = .nein ↔
      e.uebrigeGruende stichtag = .ja ∨ (e.person.qualifikation.fachlich = .nein ∧ q = .nein) := by
  unfold Eingetragen.aufrechterhaltung
  by_cases h : e.uebrigeGruende stichtag = .ja
  · simp [h]
  · by_cases hf : e.person.qualifikation.fachlich = .nein ∧ q = .nein
    · simp [h, hf]
    · simp only [h, hf, ite_false, or_self, iff_false]
      split <;> simp

/-- **Satz:** Wird nach dem Modell aufrechterhalten, ist nach § 14 Abs 1 nicht zu streichen. -/
theorem aufrechterhaltung_ja_keine_streichung (e : Eingetragen) (stichtag : Datum) (q : Wertung)
    (h : e.aufrechterhaltung stichtag q = .ja) : e.streichungNachAbs1 stichtag = .nein := by
  unfold Eingetragen.aufrechterhaltung at h
  unfold Eingetragen.streichungNachAbs1 Bewerber.voraussetzungen
  unfold Eingetragen.uebrigeGruende at h
  revert h
  cases q <;> cases e.person.tatsachen stichtag <;> cases e.person.qualifikation.fachlich <;>
    cases e.person.vertrauenswuerdig <;> cases e.fortbildungVerletzt <;> cases e.verstoss <;> decide

/-- Ein eingetragener Mediator ohne Auffälligkeit (Annahmen des Beispiels: 50 Stunden Fortbildung nachgewiesen, kein
    Verstoß, Bewerberwerte wie im Muster). -/
def musterEingetragen : Eingetragen :=
  { person := musterBewerber, fortbildungsstunden := 50, fortbildungNachgewiesen := true, fortbildungszeitraumAbgelaufen := true,
    verstoss := .nein }

/-- **Satz (feststehend schlägt offen):** Ist der Fünfjahreszeitraum abgelaufen und sind es unter 50 Stunden Fortbildung, ist die Streichung nach § 14 Abs 1 `ja`, auch wenn die
    Frage der gröblichen Pflichtverletzung und alle Wertungen der Voraussetzungen offen sind; die Aufrechterhaltung ist dann
    ausgeschlossen. -/
theorem unter_fuenfzig_streichung_ja (e : Eingetragen) (stichtag : Datum) (h : e.fortbildungsstunden < 50) (hz : e.fortbildungszeitraumAbgelaufen = true) :
    e.streichungNachAbs1 stichtag = .ja ∧ ∀ w, e.aufrechterhaltung stichtag w = .nein := by
  have hf : e.fortbildungVerletzt = true := by
    simp [Eingetragen.fortbildungVerletzt, fortbildungErfuellt, hz]; omega
  have hs : e.streichungNachAbs1 stichtag = .ja := by
    unfold Eingetragen.streichungNachAbs1; rw [hf]
    cases (Wertung.nicht (e.person.voraussetzungen stichtag)) <;> cases e.verstoss <;> rfl
  refine ⟨hs, fun w => ?_⟩
  have hu : e.uebrigeGruende stichtag = .ja := by
    unfold Eingetragen.uebrigeGruende; rw [hf]
    cases (Wertung.nicht (Wertung.und (Wertung.ofBool (e.person.tatsachen stichtag)) e.person.vertrauenswuerdig)) <;>
      cases e.verstoss <;> rfl
  exact (aufrechterhaltung_nein_gdw e stichtag w).2 (Or.inl hu)

/-- **Ausgänge der Streichung und Aufrechterhaltung:** Das Muster ist nicht zu streichen und aufrechtzuerhalten, wenn die
    Qualifikation gewährleistet ist; bei offener oder verneinter Gewährleistung bleibt die Aufrechterhaltung offen (Satz 2 ist nur hinreichend);
    ein gröblicher Verstoß gibt `nein`; fehlt die Qualifikation nach § 9, während die Fortbildung sie gewährleisten soll, bleibt es offen; mit 49 Stunden ist zu
    streichen; mit offenem Verstoß bleibt die Streichung offen; ein gröblicher Verstoß (`ja`) lässt zu streichen. -/
theorem streichung_ausgaenge :
    musterEingetragen.streichungNachAbs1 ⟨2026, 12, 14⟩ = .nein ∧
    musterEingetragen.aufrechterhaltung ⟨2026, 12, 14⟩ .ja = .ja ∧
    musterEingetragen.aufrechterhaltung ⟨2026, 12, 14⟩ .offen = .offen ∧
    musterEingetragen.aufrechterhaltung ⟨2026, 12, 14⟩ .nein = .offen ∧
    { musterEingetragen with person := { musterBewerber with qualifikation := { mediationsausbildung := .nein } } }.aufrechterhaltung ⟨2026, 12, 14⟩ .nein = .nein ∧
    { musterEingetragen with verstoss := .ja }.aufrechterhaltung ⟨2026, 12, 14⟩ .ja = .nein ∧
    { musterEingetragen with person := { musterBewerber with qualifikation := { mediationsausbildung := .nein } } }.aufrechterhaltung ⟨2026, 12, 14⟩ .ja = .offen ∧
    { musterEingetragen with person := { musterBewerber with qualifikation := {} } }.aufrechterhaltung ⟨2026, 12, 14⟩ .ja = .offen ∧
    { musterEingetragen with fortbildungsstunden := 49 }.streichungNachAbs1 ⟨2026, 12, 14⟩ = .ja ∧
    { musterEingetragen with fortbildungsstunden := 49, fortbildungszeitraumAbgelaufen := false }.streichungNachAbs1 ⟨2026, 12, 14⟩ = .nein ∧
    { musterEingetragen with verstoss := .offen }.streichungNachAbs1 ⟨2026, 12, 14⟩ = .offen ∧
    { musterEingetragen with verstoss := .ja }.streichungNachAbs1 ⟨2026, 12, 14⟩ = .ja ∧
    { musterEingetragen with person := { musterBewerber with haftpflicht := none } }.streichungNachAbs1 ⟨2026, 12, 14⟩ = .ja := by
  decide

/-- **Grenzen der Streichung nach Abs 2 (beidseitig):** Am Tag des Endes der Eintragung (15. 6. 2031) ist noch nicht
    zu streichen, am Tag danach schon; mit einem fristgerecht gestellten, unentschiedenen Antrag nicht; Verzicht und Tod
    zwingen zur Streichung zu jedem Zeitpunkt. -/
theorem streichung_abs2_grenzen :
    streichungNachAbs2 false false ⟨2031, 6, 15⟩ ⟨2031, 6, 15⟩ false = false ∧
    streichungNachAbs2 false false ⟨2031, 6, 15⟩ ⟨2031, 6, 16⟩ false = true ∧
    streichungNachAbs2 false false ⟨2031, 6, 15⟩ ⟨2031, 6, 16⟩ true = false ∧
    streichungNachAbs2 true false ⟨2031, 6, 15⟩ ⟨2026, 12, 14⟩ false = true ∧
    streichungNachAbs2 false true ⟨2031, 6, 15⟩ ⟨2026, 12, 14⟩ true = true := by
  decide

/-- **Satz (Abs 2 schlägt jede offene Wertung):** Ein Verzicht, der Tod oder der Fristablauf macht die Streichung `ja`, wie immer
    die Wertungen nach Abs 1 ausfallen. -/
theorem abs2_zwingend (e : Eingetragen) (stichtag ende : Datum) (verzicht tod antrag : Bool)
    (h : streichungNachAbs2 verzicht tod ende stichtag antrag = true) :
    e.streichung stichtag verzicht tod ende antrag = .ja := by
  unfold Eingetragen.streichung; rw [h]; rfl

end AustrianLawLean.ZivMediatG.Eintragung
