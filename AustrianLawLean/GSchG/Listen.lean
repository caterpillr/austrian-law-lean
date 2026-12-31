import AustrianLawLean.GSchG.Berufung
import AustrianLawLean.GRBG.Beschwerde
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Geschworene und Schöffen: Auslosung, Fristen, Dienstlisten, fünf Verhandlungstage und Ordnungsstrafe (§§ 5, 6, 10, 13, 14, 16 GSchG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (gelesen auf der RIS-Webseite; die Fassung vom 1. Jänner 2028 hat
denselben Text; eine abweichende künftige Fassung war am 11. Dezember 2026 nicht zu sehen), CC BY 4.0. Geschworenen- und Schöffengesetz 1990 – GSchG, BGBl. Nr. 256/1990 (Gesetzesnummer `10002954`): § 5
(`NOR12037617`), § 6 (`NOR12035409`), § 10 (`NOR40164069`), § 13 (`NOR40095564`), § 14 (`NOR40095565`), § 16 (`NOR40059312`),
§ 19 (`NOR12035422`). Strafprozeßordnung 1975 § 32 (`NOR40279850`, in Kraft seit 1. August 2026) und § 84 (`NOR40124598`,
zitiert nach `GRBG/Beschwerde.lean`). Personen und Befreiung stehen in `GSchG/Berufung.lean`.

Zitate:
* **§ 5 Abs 1 Satz 1 GSchG:** „Der Bürgermeister oder eine von ihm bestimmte oder sonst zu seiner Vertretung befugte Person hat
  jedes zweite Jahr die Namen von fünf (in Wien zehn) von tausend der in der Wählerevidenz (§ 1 des Wählerevidenzgesetzes 1973,
  BGBl. Nr. 601) enthaltenen Personen durch ein Zufallsverfahren zu ermitteln.“
* **§ 5 Abs 3 Satz 1 und Abs 4 GSchG:** „Der Bürgermeister hat ein fortlaufend numeriertes, alphabetisch geordnetes Verzeichnis
  der ausgelosten Personen in einem allgemein zugänglichen Raum der Gemeinde mindestens acht Tage lang zur öffentlichen Einsicht
  aufzulegen.“ „(4) Jedermann kann innerhalb der Auflegungsfrist wegen der Eintragung von Personen, die die persönlichen
  Voraussetzungen für das Amt eines Geschworenen oder Schöffen (§§ 1 bis 3) nicht erfüllen, schriftlich oder mündlich Einspruch
  erheben. Die eingetragenen Personen können überdies in gleicher Weise einen Befreiungsantrag (§ 4) stellen.“
* **§ 6 GSchG:** „Spätestens im September des Jahres der Auslosung hat der Bürgermeister das Verzeichnis unter Anschluß aller
  Schriftstücke, die sich auf Einsprüche, Befreiungsanträge und Bemerkungen beziehen, der Bezirksverwaltungsbehörde vorzulegen.“
* **§ 10 Abs 2 GSchG:** „Das Verwaltungsgericht entscheidet über die übermittelten Beschwerden spätestens bis zum 15. November des
  Jahres, in welchem das Verfahren gemäß § 5 Abs. 1 begonnen wurde. Fällt der 15. November auf einen Samstag oder Sonntag, so endet
  die Entscheidungsfrist am letzten Freitag vor dem 15. November.“
* **§ 13 Abs 1 GSchG:** „Vor Beginn der Geltungsdauer der Jahresliste bildet der Präsident des Landesgerichts spätestens in der
  ersten Dezemberwoche in öffentlicher, durch öffentlichen Anschlag kundzumachender Sitzung durch Auslosen (§ 5 Abs. 1) aus den
  Jahreslisten zunächst die Dienstlisten (Haupt- und Ergänzungsliste) der Geschworenen und sodann jene der Schöffen, die jeweils
  für das erste Jahresviertel der beiden folgenden Jahre gelten. Die Dienstlisten für die weiteren Jahresviertel sind entweder in
  derselben oder in weiteren Sitzungen, die spätestens vier Wochen vor Beginn des jeweiligen Jahresviertels des ersten Jahres der
  Geltungsdauer abzuhalten sind, durch Auslosen zu bilden.“
* **§ 13 Abs 5 Satz 1 und Abs 6 Satz 2 GSchG:** „In die Hauptdienstlisten sollen mindestens um die Hälfte mehr Personen
  aufgenommen werden als nach der voraussichtlichen Anzahl der Verhandlungstage erforderlich sind, wenn jeder Geschworene und
  Schöffe an fünf Verhandlungstagen im Jahr zum Dienst herangezogen wird.“ „Ist auch diese erschöpft, so sind die Geschworenen
  oder Schöffen nach der ursprünglichen Reihenfolge der Dienstliste neuerlich zum Dienst heranzuziehen.“
* **§ 14 Abs 2 Satz 1 und Abs 3 GSchG:** „Ladungen sind den Geschworenen und Schöffen zu eigenen Handen und tunlichst nicht später
  als vierzehn Tage vor der ersten Verhandlung zuzustellen.“ „(3) Die Geschworenen und Schöffen sind in jedem der beiden Jahre zum
  Dienst an höchstens fünf Verhandlungstagen heranzuziehen. Sie sind aber verpflichtet, ihre Tätigkeit nach Beginn einer
  Verhandlung ungeachtet der Geltungsdauer der Dienstliste bis zur Urteilsfällung fortzusetzen. § 13 Abs. 6 letzter Satz bleibt
  unberührt.“
* **§ 16 Abs 1 und 2 GSchG:** „(1) Über einen Geschworenen oder Schöffen, der einer Verhandlung fernbleibt oder sich in anderer
  Weise seinen Obliegenheiten entzieht, ohne ein unabwendbares Hindernis zu bescheinigen, verhängt der Vorsitzende eine
  Ordnungsstrafe bis zu 1 000 Euro, enthebt ihn seines Amtes und streicht ihn aus der Dienstliste. […] Eine Umwandlung der
  Geldstrafe in eine Ersatzfreiheitsstrafe im Falle der Uneinbringlichkeit findet nicht statt. (2) Gegen einen Beschluß nach
  Abs. 1 kann der Geschworene oder Schöffe binnen vierzehn Tagen beim Vorsitzenden Einspruch erheben […]“
* **§ 19 GSchG:** „Soweit in diesem Bundesgesetz nichts anderes bestimmt ist, sind auf das Verfahren der Verwaltungsbehörden nach
  diesem Bundesgesetz die Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1950, auf das gerichtliche Verfahren die
  Bestimmungen der Strafprozeßordnung 1975 anzuwenden.“
* **§ 32 Abs 1 StPO:** „Das Landesgericht als Geschworenengericht setzt sich aus dem Schwurgerichtshof und der Geschworenenbank
  zusammen. Der Schwurgerichtshof besteht aus drei Richtern, die Geschworenenbank ist mit acht Geschworenen besetzt. Das
  Landesgericht als Schöffengericht besteht – ausgenommen den Fall des Abs. 1a – aus einem Richter und zwei Schöffen.“ (Abs 1a:
  „aus zwei Richtern und zwei Schöffen“.)
* **§ 84 Abs 1 Z 5 StPO:** „Samstage, Sonntage, gesetzliche Feiertage und der Karfreitag sind ohne Einfluss auf Beginn und Lauf
  einer Frist; endet eine Frist an einem solchen Tag, so gilt der nächste Werktag als letzter Tag der Frist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen wie in `GSchG/Berufung.lean` (Justiz, VwGH und VfGH nach der Norm „GSchG“, 11. Dezember 2026, RIS-Webseite).

* **OGH 22. 11. 2007, 15 Os 95/07w, RS0122934** (ECLI:AT:OGH0002:2007:RS0122934): »Aus § 13 Abs 5 erster Satz wie auch aus § 14
  Abs 3 zweiter Satz GSchG ergibt sich, dass die Geltungsdauer der Dienstliste stets mit der Tätigkeit des Laienrichters korreliert. Bei der Berufung der Laienrichter gem § 14 Abs 1 GSchG ist stets jene Dienstliste heranzuziehen, die für den Zeitpunkt des Beginns der Hauptverhandlung gilt.« Im Fall war das Verfahren im Dezember 2006 beim Vorsitzenden angefallen, die Hauptverhandlung begann im April 2007; die Geschworenen kamen aus der Dienstliste des zweiten Viertels 2007. Der Beschwerdeführer hatte selbst geltend gemacht, dass »dem GSchG gar keine ausdrückliche Regelung zu entnehmen sei, welche von mehreren Dienstlisten
  heranzuziehen sei«. **Rechtsprechungssatz** `rs0122934_beginn_entscheidet`; dazu `jahreswechsel`.
* **OGH 23. 7. 2009, 13 Os 61/09h** (Volltext; zu dieser Entscheidung gehört auch der Beisatz T1 zu RS0119077, siehe `GSchG/Berufung.lean`) (`ECLI:AT:OGH0002:2009:0130OS00061.09H.0723.000`): »Bezugspunkt für die Beurteilung behaupteter Fehlbesetzung der
  Geschworenenbank iSd § 345 Abs 1 Z 1 StPO ist die nach § 13 Abs 1 GSchG zu bildende Dienstliste der Geschworenen.« Quelle; das
  Modell rechnet die Reihenfolge der Dienstliste nicht.
* **OGH RS0114836** (15 Os 139/00 u. a.): Die »Haupt(dienst)listen und Ergänzungs(dienst)listen« des GSchG sind nicht dasselbe wie
  „Geschworene“ und „Ersatzgeschworene“ nach § 300 StPO. Quelle; das Modell spricht nur von Dienstlisten.
* **VwGH 19. 12. 2000, 2000/19/0154** (siehe `GSchG/Berufung.lean`): Der Gesetzgeber nahm Nachteile in Kauf, »grundsätzlich in einem
  fünf Verhandlungstage pro Jahr nicht übersteigenden zeitlichen Ausmaß«; die Beschwerdeführerin verwies „zu Recht“ auf die Pflicht,
  eine begonnene Verhandlung bis zur Urteilsfällung fortzusetzen. Quelle für die Lesart des § 14 Abs 3.
* **VwGH 14. 10. 1992, 92/01/0049** (X03): „Die zeitlich begrenzte öffentliche Auflegung eines Verzeichnisses nach § 5 Abs 3 GSchG
  und die Öffentlichkeit der Sitzung nach § 13 Abs 1 GSchG führt jedoch nicht zur Offenkundigkeit der während dieser Zeit
  offenkundigen Daten.“ Quelle; Datenschutz ist nicht modelliert.

## Befunde

* **Die Entscheidungsfrist rückt vor, nie nach hinten (`entscheidungsfrist_werktag`, `entscheidungsfrist_lage`,
  `entscheidungsfrist_beispiele`, `entscheidungsfrist_vs_avg`):** Das Verwaltungsgericht entscheidet in jedem Jahr spätestens an
  einem Werktag zwischen dem 13. und 15. November; 2026 ist es Freitag, der 13. Eine Frist der Partei, die auf den 15. November
  2026 fiele, endete nach § 33 Abs 2 AVG erst am 16.
* **Fünf Tage begrenzen die Heranziehung, nicht die Verhandlung (`hoechstens_fuenf_verhandlungen`, `fuenf_tage_grenzen`,
  `fortsetzung_ohne_obergrenze` und `jahreswechsel`, diese ausgewiesen):** Ist die Jahresliste nicht erschöpft und jede
  Verhandlung auf mindestens einen Tag geladen, sind es höchstens fünf Verhandlungen im Jahr; aber eine begonnene Verhandlung ist
  bis zum Urteil fortzusetzen, auch über den Jahreswechsel (§ 14 Abs 3 Satz 2). Ob die Fortsetzungstage eine weitere Ladung
  ausschließen, ist offen (`neueLadungLesarten`); die Dienstliste ist die des Beginns der
  Hauptverhandlung (RS0122934). Dass die fünf Tage überschritten werden können, sagt auch LVwG Steiermark 9. 9. 2024,
  LVwG 41.40-3291/2024 (ECLI:AT:LVWGST:2024:LVwG.41.40.3291.2024): „von höchstens fünf Tagen im Jahr, die nur bei der äußerst
  seltenen Heranziehung bei besonderen Prozessen überschritten wird“; wie gezählt wird, entscheidet es nicht.
* **Wien lost doppelt so viele aus, bis auf eine Person (`wien_doppelt`, `auszulosen_grenzen`):** Fünf bzw. zehn von tausend;
  erst ab 200 (in Wien 100) Personen in der Wählerevidenz wird überhaupt jemand ausgelost (Lesart: abgerundet).
* **Beim Geschworenengericht genügt das Vierfache (`geschworene_viermal`, ausgewiesen: folgt aus 8 gegen 2, `viermal_nicht_minimal`, `hauptdienstliste_grenzen`,
  `lesarten_hauptdienstliste`, `hauptdienstliste_quartale`):** acht Geschworene gegen zwei Schöffen je Verhandlungstag (§ 32 Abs 1 StPO); was beim
  Schöffengericht genügt, genügt vervierfacht beim Geschworenengericht, die kleinste Zahl ist aber nicht immer das Vierfache.
  30 Verhandlungstage verlangen mindestens 72 bzw. 18 Personen in der Hauptdienstliste; ob man die erforderliche Zahl aufrundet,
  ändert das nur, wenn die Laienrichtertage nicht durch fünf teilbar sind. Je Vierteljahresliste gerechnet ist die Vorgabe
  strenger als an der Jahressumme (`jeVierteljahr_imJahr`): 72 Personen genügen im Jahr, auch wenn im ersten Viertel mit 20
  Tagen nur 47 statt 48 stehen.
* **Fristen beidseitig (`auflage_grenzen`, `vorlage_grenze`, `sitzung_grenzen`, `ladung_grenze`, `ordnungsstrafe_grenze`,
  `einspruchsfrist_beispiele`):** acht Tage Auflage, Vorlage bis Ende September, Sitzungen vier Wochen vor dem Jahresviertel,
  Ladung 14 Tage vorher, Ordnungsstrafe bis 1 000 Euro; der Einspruch binnen 14 Tagen endet nie früher als am 14. Tag
  (`einspruchsfrist_mindestens`), das Ende zeigen Beispiele (der 24. Dezember ist dabei nach der StPO kein freier Tag).

**Annahmen (Lesarten):** (1) Bruchteile bei der Auslosung werden abgerundet. (2) Tagesfristen zählen ganze Kalendertage:
„mindestens acht Tage“ Auflage heißt erster bis achter Tag; „spätestens vier Wochen vor“ heißt 28 Tage; „nicht später als vierzehn
Tage vor“ heißt Zustellung spätestens am 14. Tag vor der Verhandlung. „ersten Dezemberwoche“ heißt 1. bis 7. Dezember. (3) Die
fünf Verhandlungstage des § 14 Abs 3 Satz 1 sind die Tage, zu denen geladen wird; Fortsetzungstage einer begonnenen Verhandlung
zählen nicht dazu (gestützt auf VwGH 2000/19/0154, „grundsätzlich“ fünf Tage, und die Fortsetzungspflicht des Satzes 2). Für eine
weitere Ladung im selben Jahr ist offen, ob die geplanten oder die geleisteten Tage zählen (`neueLadungLesarten`). (6) Der
Zuschlag des § 13 Abs 5 kann je Vierteljahresliste (so die ErläutRV 1193 BlgNR XVII. GP S. 11 f) oder an der Jahressumme
gemessen werden (Wortlaut „im Jahr“, „Hauptdienstlisten“); wo die Ergebnisse verschieden sind, `offen`
(`hauptdienstlisteSollLesarten`). Die
erforderliche Personenzahl des § 13 Abs 5 wird als Bruch gerechnet (`lesarten_hauptdienstliste` vergleicht mit dem Aufrunden). (4) Die Einspruchsfrist des § 16 Abs 2 läuft ab der Zustellung des Beschlusses; ihre Berechnung folgt über
§ 19 GSchG mit der StPO (Tag der Zustellung zählt nicht, § 84 Abs 1 Z 5 StPO für das Ende), mit den freien Tagen aus
`Grundlagen.Fristende.werktagStPO` (Feiertage jedes Jahres). (5) Sollvorschriften (§ 13 Abs 5, § 14 Abs 2 „tunlichst“) ergeben `false` als
„Soll nicht erfüllt“, nicht als Unwirksamkeit.

## Nicht modelliert

* Das Zufallsverfahren selbst, die Kundmachung und Niederschrift (§ 5 Abs 1 Satz 2 und 3, Abs 2, 5, 6), Städte mit eigenem
  Statut und die Wiener Bezirksverzeichnisse (§ 11), die Prüfung und Streichung durch die Bezirksverwaltungsbehörde (§§ 7 bis 9),
  die Jahresergänzungsliste nach der Verordnung des § 12 und die Ergänzungsdienstlisten (§ 13 Abs 5 Satz 2 und 3).
* Die Reihenfolge der Dienstliste und die Vertretung durch Ergänzungsgeschworene (§ 14 Abs 1, 4), Einsprüche in der Sitzung und
  Streichung durch den Präsidenten (§ 13 Abs 2 bis 4, 6 Satz 1), die Höhe der Ordnungsstrafe im Einzelfall, der Kostenersatz und die
  Entscheidung über den Einspruch (§ 16 Abs 1 Satz 2, Abs 2 und 3), die Gebühren (§ 17, Gebührenanspruchsgesetz), Jugendstrafsachen
  (§ 18).
* Die Übersendung der Beschwerden und des Verzeichnisses und die Mitteilung der Entscheidungen an den Präsidenten des
  Gerichtshofs (§ 10 Abs 1 und 3).
* Inkrafttreten und Übergang (§ 20) und Vollziehung (§ 21): Die Stichtage des § 20 Abs 1 bis 1d liegen alle vor dem
  1. Jänner 2017; die Beispiele rechnen ab 2026 und damit nur mit der geltenden Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 10, 13, 14, 16, 19 GSchG, §§ 32, 84 StPO; OGH RS0122934 | `entscheidungsfrist_werktag`, `wien_doppelt`, `geschworene_viermal`, `hoechstens_fuenf_verhandlungen`, `rs0122934_beginn_entscheidet`

namespace AustrianLawLean.GSchG.Listen

open Grundlagen
open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr verschiebe maxVerschiebung kalender2026)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 5: Auslosung, Auflage und Einspruch in der Gemeinde -/

/-- § 5 Abs 1 Satz 1: „fünf (in Wien zehn) von tausend“ der in der Wählerevidenz enthaltenen Personen. -/
def promille (wien : Bool) : Nat := if wien then 10 else 5

/-- § 5 Abs 1 Satz 1: Zahl der auszulosenden Personen bei `personen` Personen in der Wählerevidenz. Lesart: abgerundet (das
    Gesetz sagt nicht, wie ein Bruchteil zu behandeln ist). -/
def auszulosen (wien : Bool) (personen : Nat) : Nat := personen * promille wien / 1000

/-- **Grenzen beidseitig (§ 5 Abs 1):** Außerhalb Wiens ergeben 199 Personen in der Wählerevidenz niemanden, 200 eine Person;
    in Wien ergeben 99 Personen niemanden, 100 eine Person. Eine Gemeinde mit 3 400 Personen lost 17 aus. -/
theorem auszulosen_grenzen :
    auszulosen false 199 = 0 ∧ auszulosen false 200 = 1 ∧ auszulosen true 99 = 0 ∧ auszulosen true 100 = 1 ∧
    auszulosen false 3400 = 17 := by
  decide

/-- **Satz (Wien lost doppelt so viele aus, bis auf eine Person):** Bei gleicher Zahl von Personen ergibt die Wiener Quote
    mindestens das Doppelte und höchstens das Doppelte plus eins der Quote außerhalb Wiens; die eine Person Unterschied kommt
    aus der Abrundung (Lesart). -/
theorem wien_doppelt (n : Nat) :
    2 * auszulosen false n ≤ auszulosen true n ∧ auszulosen true n ≤ 2 * auszulosen false n + 1 := by
  show 2 * (n * 5 / 1000) ≤ n * 10 / 1000 ∧ n * 10 / 1000 ≤ 2 * (n * 5 / 1000) + 1
  omega

/-- Beispiel zu `wien_doppelt`, beide Schranken erreicht: Bei 200 Personen lost eine Gemeinde außerhalb Wiens eine Person
    aus, Wien zwei; bei 300 eine gegen drei. -/
theorem wien_doppelt_beispiel :
    auszulosen false 200 = 1 ∧ auszulosen true 200 = 2 ∧ auszulosen false 300 = 1 ∧ auszulosen true 300 = 3 := by decide

/-- § 5 Abs 3 Satz 1: Das Verzeichnis liegt „mindestens acht Tage lang“ auf, vom Tag `beginn` bis zum Tag `ende` (Tageszahlen).
    Lesart: Erster und letzter Tag zählen mit, acht Tage sind also `beginn` bis `beginn + 7`. -/
def auflageGenuegt (beginn ende : Tag) : Bool := decide (beginn + 7 ≤ ende)

/-- § 5 Abs 4: Einspruch und Befreiungsantrag „innerhalb der Auflegungsfrist“, also an einem Tag von `beginn` bis `ende`. -/
def einspruchRechtzeitig (beginn ende einspruch : Tag) : Bool := decide (beginn ≤ einspruch) && decide (einspruch ≤ ende)

/-- **Grenzen beidseitig (§ 5 Abs 3 und 4):** Eine Auflage vom 1. bis 8. Juni 2026 genügt, vom 1. bis 7. Juni nicht; bei einer
    Auflage vom 1. bis 8. Juni ist ein Einspruch am 1. und am 8. Juni rechtzeitig, am 9. Juni nicht. -/
theorem auflage_grenzen :
    auflageGenuegt (tagNr 2026 6 1) (tagNr 2026 6 8) = true ∧ auflageGenuegt (tagNr 2026 6 1) (tagNr 2026 6 7) = false ∧
    einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 1) = true ∧
    einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 8) = true ∧
    einspruchRechtzeitig (tagNr 2026 6 1) (tagNr 2026 6 8) (tagNr 2026 6 9) = false := by
  decide

/-- § 6: Der Bürgermeister legt das Verzeichnis „Spätestens im September des Jahres der Auslosung“ vor. `d` ist der Tag der
    Vorlage; eine Vorlage in einem früheren Jahr ist rechtzeitig. -/
def vorlageRechtzeitig (jahrDerAuslosung : Nat) (d : Datum) : Bool :=
  decide (d.jahr < jahrDerAuslosung) || (d.jahr == jahrDerAuslosung && decide (d.monat ≤ 9))

/-- **Grenze beidseitig (§ 6):** Vorlage am 30. September 2026 rechtzeitig, am 1. Oktober 2026 nicht; im Jahr davor
    rechtzeitig, im Jahr danach nicht. -/
theorem vorlage_grenze :
    vorlageRechtzeitig 2026 ⟨2026, 9, 30⟩ = true ∧ vorlageRechtzeitig 2026 ⟨2026, 10, 1⟩ = false ∧
    vorlageRechtzeitig 2026 ⟨2025, 12, 1⟩ = true ∧ vorlageRechtzeitig 2026 ⟨2027, 1, 1⟩ = false := by
  decide

/-! ## § 10 Abs 2: Entscheidungsfrist des Verwaltungsgerichts -/

/-- § 10 Abs 2: Das Verwaltungsgericht entscheidet „spätestens bis zum 15. November“ des Jahres, in dem das Verfahren nach § 5
    Abs 1 begonnen wurde; fällt der 15. November auf einen Samstag oder Sonntag, endet die Frist „am letzten Freitag vor dem
    15. November“, also am 14. bzw. 13. Wochentag nach `Datum.wochentag` (0 Montag bis 6 Sonntag, `Grundlagen.Datum`). -/
def entscheidungsfristEnde (jahr : Nat) : Datum :=
  if Datum.wochentag ⟨jahr, 11, 15⟩ = 5 then ⟨jahr, 11, 14⟩
  else if Datum.wochentag ⟨jahr, 11, 15⟩ = 6 then ⟨jahr, 11, 13⟩
  else ⟨jahr, 11, 15⟩

/-- Ausgewiesen: Zwischen dem 13., 14. und 15. November liegt je ein Tag (Tageszählung). -/
theorem toTag_november (jahr : Nat) : Datum.toTag ⟨jahr, 11, 15⟩ = Datum.toTag ⟨jahr, 11, 13⟩ + 2 ∧
    Datum.toTag ⟨jahr, 11, 14⟩ = Datum.toTag ⟨jahr, 11, 13⟩ + 1 := by
  simp only [Datum.toTag]
  omega

/-- **Satz (die Frist endet nie am Wochenende):** In jedem Jahr endet die Entscheidungsfrist an einem Tag von Montag bis Freitag;
    fällt der 15. November auf einen Samstag oder Sonntag, ist es ein Freitag. Feiertage verschieben sie nicht (das Gesetz nennt
    nur Samstag und Sonntag). Der Satz gilt für die Tageszählung des Modells in jedem Jahr; kalendarisch belegt ist sie für Jahre ab 2000. -/
theorem entscheidungsfrist_werktag (jahr : Nat) :
    Datum.wochentag (entscheidungsfristEnde jahr) ≤ 4 ∧
    (Datum.wochentag ⟨jahr, 11, 15⟩ ≥ 5 → Datum.wochentag (entscheidungsfristEnde jahr) = 4) := by
  have h := toTag_november jahr
  have hw15 : Datum.wochentag ⟨jahr, 11, 15⟩ = (Datum.toTag ⟨jahr, 11, 13⟩ + 7) % 7 := by
    simp only [Datum.wochentag]; rw [h.1]
  have hw14 : Datum.wochentag ⟨jahr, 11, 14⟩ = (Datum.toTag ⟨jahr, 11, 13⟩ + 6) % 7 := by
    simp only [Datum.wochentag]; rw [h.2]
  have hw13 : Datum.wochentag ⟨jahr, 11, 13⟩ = (Datum.toTag ⟨jahr, 11, 13⟩ + 5) % 7 := rfl
  generalize Datum.toTag ⟨jahr, 11, 13⟩ = x at hw15 hw14 hw13
  unfold entscheidungsfristEnde
  split
  · rename_i hc; rw [hw14]; omega
  · split
    · rename_i hc hc'; rw [hw13]; omega
    · rename_i hc hc'; omega

/-- **Satz (nie nach dem 15. November):** Die Frist endet am 13., 14. oder 15. November desselben Jahres. Anders als die Fristen
    der Parteien nach § 33 Abs 2 AVG und § 84 Abs 1 Z 5 StPO rückt sie vor, nicht nach hinten (`entscheidungsfrist_vs_avg`). -/
theorem entscheidungsfrist_lage (jahr : Nat) :
    entscheidungsfristEnde jahr = ⟨jahr, 11, 13⟩ ∨ entscheidungsfristEnde jahr = ⟨jahr, 11, 14⟩ ∨
      entscheidungsfristEnde jahr = ⟨jahr, 11, 15⟩ := by
  unfold entscheidungsfristEnde
  split
  · exact Or.inr (Or.inl rfl)
  · split
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)

/-- **Beispiele (§ 10 Abs 2):** 2024 fiel der 15. November auf einen Freitag (Frist bis 15. November), 2025 auf einen Samstag
    (bis Freitag, 14. November), 2026 auf einen Sonntag (bis Freitag, 13. November). -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfristEnde 2024 = ⟨2024, 11, 15⟩ ∧ entscheidungsfristEnde 2025 = ⟨2025, 11, 14⟩ ∧
    entscheidungsfristEnde 2026 = ⟨2026, 11, 13⟩ ∧ Datum.wochentag ⟨2026, 11, 15⟩ = 6 ∧
    Datum.wochentag ⟨2026, 11, 13⟩ = 4 := by
  decide

/-- **Satz (Vergleich mit dem AVG, Beispiel 2026):** Die Entscheidungsfrist des § 10 Abs 2 endet am Freitag, 13. November 2026;
    eine Frist, die am Sonntag, 15. November 2026 endet, verschiebt § 33 Abs 2 AVG auf Montag, 16. November. -/
theorem entscheidungsfrist_vs_avg :
    entscheidungsfristEnde 2026 = ⟨2026, 11, 13⟩ ∧
    verschiebe kalender2026 maxVerschiebung (tagNr 2026 11 15) = tagNr 2026 11 16 := by
  decide

/-! ## § 13: Dienstlisten -/

/-- § 13 Abs 1 Satz 1: Die Dienstlisten für das erste Jahresviertel bildet der Präsident des Landesgerichts „spätestens in
    der ersten Dezemberwoche“ vor Beginn der Geltungsdauer. Lesart: spätestens am 7. Dezember des Vorjahres. -/
def ersteSitzungRechtzeitig (erstesJahr : Nat) (sitzung : Tag) : Bool :=
  decide (sitzung ≤ tagNr (erstesJahr - 1) 12 7)

/-- Die weiteren Jahresviertel des § 13 Abs 1 Satz 2. -/
inductive WeiteresViertel where
  /-- Zweites Jahresviertel, ab 1. April. -/
  | zweites
  /-- Drittes Jahresviertel, ab 1. Juli. -/
  | drittes
  /-- Viertes Jahresviertel, ab 1. Oktober. -/
  | viertes
  deriving DecidableEq, Repr

/-- Erster Monat des Jahresviertels. -/
def WeiteresViertel.ersterMonat : WeiteresViertel → Nat
  | .zweites => 4
  | .drittes => 7
  | .viertes => 10

/-- § 13 Abs 1 Satz 2: Die Sitzung für ein weiteres Jahresviertel `q` des ersten Jahres ist „spätestens vier Wochen vor Beginn
    des jeweiligen Jahresviertels“ abzuhalten. Lesart: vier Wochen sind 28 Tage, die Sitzung darf am 28. Tag vor dem ersten Tag
    des Jahresviertels stattfinden. -/
def vierteljahresSitzungRechtzeitig (erstesJahr : Nat) (q : WeiteresViertel) (sitzung : Tag) : Bool :=
  decide (sitzung + 28 ≤ tagNr erstesJahr q.ersterMonat 1)

/-- **Grenzen beidseitig (§ 13 Abs 1), erstes Jahr 2027:** erste Sitzung am 7. Dezember 2026 rechtzeitig, am 8. nicht; für das
    zweite Jahresviertel (ab 1. April) am 4. März 2027 rechtzeitig, am 5. März nicht; für das dritte (ab 1. Juli) am 3. Juni,
    nicht am 4. Juni; für das vierte (ab 1. Oktober) am 3. September, nicht am 4. September. -/
theorem sitzung_grenzen :
    ersteSitzungRechtzeitig 2027 (tagNr 2026 12 7) = true ∧ ersteSitzungRechtzeitig 2027 (tagNr 2026 12 8) = false ∧
    vierteljahresSitzungRechtzeitig 2027 .zweites (tagNr 2027 3 4) = true ∧
    vierteljahresSitzungRechtzeitig 2027 .zweites (tagNr 2027 3 5) = false ∧
    vierteljahresSitzungRechtzeitig 2027 .drittes (tagNr 2027 6 3) = true ∧
    vierteljahresSitzungRechtzeitig 2027 .drittes (tagNr 2027 6 4) = false ∧
    vierteljahresSitzungRechtzeitig 2027 .viertes (tagNr 2027 9 3) = true ∧
    vierteljahresSitzungRechtzeitig 2027 .viertes (tagNr 2027 9 4) = false := by
  decide

/-- Art des Gerichts, für das eine Dienstliste gebildet wird. -/
inductive Gericht where
  /-- Landesgericht als Geschworenengericht. -/
  | geschworenengericht
  /-- Landesgericht als Schöffengericht. -/
  | schoeffengericht
  deriving DecidableEq, Repr

/-- § 32 Abs 1 StPO: Die Geschworenenbank „ist mit acht Geschworenen besetzt“; das Schöffengericht besteht (auch im Fall des
    Abs 1a) aus zwei Schöffen und einem bzw. zwei Richtern. Laienrichter je Verhandlungstag. -/
def laienrichter : Gericht → Nat
  | .geschworenengericht => 8
  | .schoeffengericht => 2

/-- § 13 Abs 5 Satz 1: In die Hauptdienstlisten „sollen mindestens um die Hälfte mehr Personen aufgenommen werden als nach der
    voraussichtlichen Anzahl der Verhandlungstage erforderlich sind, wenn jeder Geschworene und Schöffe an fünf Verhandlungstagen
    im Jahr zum Dienst herangezogen wird“. Erforderlich sind `laienrichter g * tage / 5` Personen; die Hauptdienstliste mit
    `personen` Personen genügt, wenn `personen ≥ 3/2 · erforderlich`, ganzzahlig `3 · laienrichter g · tage ≤ 10 · personen`.
    Lesart: „erforderlich“ als Bruch, ohne Aufrunden auf ganze Personen (die andere Lesart ist
    `hauptdienstlisteSollErfuelltGerundet`). Eine Sollvorschrift: `false` heißt „Soll nicht erfüllt“, nicht „Liste
    ungültig“. -/
def hauptdienstlisteSollErfuellt (g : Gericht) (tage personen : Nat) : Bool :=
  decide (3 * (laienrichter g * tage) ≤ 10 * personen)

/-- **Bezugszeitraum (Klarstellung aus dem Review zu PR 845):** § 13 Abs 5 spricht von den „Hauptdienstlisten“ im Plural (je
    Jahresviertel eine Liste, jede Person nur in einer Liste). `tage` und `personen` müssen sich daher auf dieselben Listen
    beziehen: die Verhandlungstage im Jahr und alle Personen der Hauptdienstlisten des Jahres, oder die Verhandlungstage eines
    Jahresviertels und die Personen seiner Liste. Die Formel gilt für beide Zuschnitte gleich; welcher gilt, wenn sie
    bei ungleicher Verteilung der Tage auseinandergehen, ist offen (`hauptdienstlisteSollLesarten`).

    **Grenzen beidseitig (§ 13 Abs 5 mit § 32 Abs 1 StPO):** 30 Verhandlungstage eines Geschworenengerichts brauchen 240
    Laienrichtertage, also 48 Personen bei fünf Tagen je Person, und die Hauptdienstliste soll mindestens 72 Personen haben (71
    sind zu wenig); 30 Tage eines Schöffengerichts brauchen 12 Personen, die Liste mindestens 18 (17 sind zu wenig). -/
theorem hauptdienstliste_grenzen :
    hauptdienstlisteSollErfuellt .geschworenengericht 30 72 = true ∧
    hauptdienstlisteSollErfuellt .geschworenengericht 30 71 = false ∧
    hauptdienstlisteSollErfuellt .schoeffengericht 30 18 = true ∧
    hauptdienstlisteSollErfuellt .schoeffengericht 30 17 = false := by
  decide

/-- **Satz (ausgewiesen: folgt aus den Zahlen 8 und 2 in `laienrichter`):** Bei gleich vielen Verhandlungstagen genügt beim
    Geschworenengericht das Vierfache einer Liste, die beim
    Schöffengericht genügt, und umgekehrt: `p` genügt beim Schöffengericht genau dann, wenn `4 · p` beim Geschworenengericht
    genügt. Die kleinste genügende Zahl ist wegen der Ganzzahligkeit nicht immer das Vierfache (`viermal_nicht_minimal`). -/
theorem geschworene_viermal (tage p : Nat) :
    hauptdienstlisteSollErfuellt .schoeffengericht tage p = hauptdienstlisteSollErfuellt .geschworenengericht tage (4 * p) := by
  simp only [hauptdienstlisteSollErfuellt, laienrichter]
  apply decide_eq_decide.mpr
  omega

/-- Gegenbeispiel zu einer zu starken Lesart von `geschworene_viermal`: Bei einem Verhandlungstag genügt beim Schöffengericht
    eine Person, beim Geschworenengericht genügen drei (nicht vier); bei zwei Tagen zwei und fünf. -/
theorem viermal_nicht_minimal :
    hauptdienstlisteSollErfuellt .schoeffengericht 1 1 = true ∧ hauptdienstlisteSollErfuellt .schoeffengericht 1 0 = false ∧
    hauptdienstlisteSollErfuellt .geschworenengericht 1 3 = true ∧ hauptdienstlisteSollErfuellt .geschworenengericht 1 2 = false ∧
    hauptdienstlisteSollErfuellt .schoeffengericht 2 2 = true ∧ hauptdienstlisteSollErfuellt .geschworenengericht 2 5 = true ∧
    hauptdienstlisteSollErfuellt .geschworenengericht 2 4 = false := by
  decide

/-- § 13 Abs 5 Satz 1, andere Lesart: Die erforderliche Personenzahl wird auf ganze Personen aufgerundet
    (`⌈laienrichter g · tage / 5⌉`), und die Liste genügt, wenn `2 · personen ≥ 3 · erforderlich`. -/
def hauptdienstlisteSollErfuelltGerundet (g : Gericht) (tage personen : Nat) : Bool :=
  decide (3 * ((laienrichter g * tage + 4) / 5) ≤ 2 * personen)

/-- **Satz (die beiden Lesarten stimmen überein, wenn die Laienrichtertage durch fünf teilbar sind):** Dann ist die erforderliche
    Zahl ganz, und Aufrunden ändert nichts. Sonst können sie verschieden ausgehen: Ein Verhandlungstag eines Schöffengerichts
    braucht nach der Bruch-Lesart eine Person, nach der Aufrundung zwei. -/
theorem lesarten_hauptdienstliste (g : Gericht) (tage personen : Nat) (h : (laienrichter g * tage) % 5 = 0) :
    hauptdienstlisteSollErfuellt g tage personen = hauptdienstlisteSollErfuelltGerundet g tage personen := by
  simp only [hauptdienstlisteSollErfuellt, hauptdienstlisteSollErfuelltGerundet]
  apply decide_eq_decide.mpr
  omega

/-- Beispiel zu `lesarten_hauptdienstliste`: 30 Tage eines Geschworenengerichts (teilbar): beide Lesarten verlangen 72; ein Tag
    eines Schöffengerichts: die Bruch-Lesart lässt eine Person genügen, die Aufrundung nicht. -/
theorem lesarten_beispiel :
    hauptdienstlisteSollErfuelltGerundet .geschworenengericht 30 72 = true ∧
    hauptdienstlisteSollErfuelltGerundet .geschworenengericht 30 71 = false ∧
    hauptdienstlisteSollErfuellt .schoeffengericht 1 1 = true ∧ hauptdienstlisteSollErfuelltGerundet .schoeffengericht 1 1 = false := by
  decide

/-- Zweite Seite des Aufrundens (Ergänzung aus dem Review zu PR 845): Zwei Verhandlungstage eines Geschworenengerichts brauchen
    16 Laienrichtertage, das sind 3,2 Personen; die Bruch-Lesart verlangt 1,5 mal 3,2 = 4,8, also fünf Personen, die Aufrundung auf
    vier Personen verlangt sechs. Fünf Personen genügen daher nur nach der Bruch-Lesart, sechs nach beiden, vier nach keiner. -/
theorem lesarten_aufrunden_beispiel :
    hauptdienstlisteSollErfuellt .geschworenengericht 2 5 = true ∧ hauptdienstlisteSollErfuelltGerundet .geschworenengericht 2 5 = false ∧
    hauptdienstlisteSollErfuellt .geschworenengericht 2 6 = true ∧ hauptdienstlisteSollErfuelltGerundet .geschworenengericht 2 6 = true ∧
    hauptdienstlisteSollErfuellt .geschworenengericht 2 4 = false ∧ hauptdienstlisteSollErfuelltGerundet .geschworenengericht 2 4 = false := by
  decide

/-- Voraussichtliche Verhandlungstage eines Jahresviertels und Zahl der Personen in dessen Hauptdienstliste. -/
structure Quartal where
  /-- Voraussichtliche Verhandlungstage im Jahresviertel. -/
  tage : Nat
  /-- Personen in der Hauptdienstliste des Jahresviertels. -/
  personen : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 5 Satz 1, Lesart **je Vierteljahresliste**: Jede der vier Listen eines Jahres erreicht den Zuschlag für die
    Verhandlungstage ihres Viertels. Dafür sprechen die ErläutRV 1193 BlgNR XVII. GP S. 11 (‚Zu § 13‘: der Zuschlag rechnet damit,
    dass jede Person ‚in einem Vierteljahr an fünf Verhandlungstagen tätig wird‘) und S. 12 (‚Zu § 14‘: Einsatz ‚in einem
    Vierteljahr des ersten und sodann neuerlich im gleichen Vierteljahr des zweiten Jahres‘). Bruch-Lesart wie
    `hauptdienstlisteSollErfuellt`; Prognose eines der beiden Jahre. -/
def hauptdienstlisteSollJeVierteljahr (g : Gericht) (q1 q2 q3 q4 : Quartal) : Bool :=
  hauptdienstlisteSollErfuellt g q1.tage q1.personen && hauptdienstlisteSollErfuellt g q2.tage q2.personen &&
  hauptdienstlisteSollErfuellt g q3.tage q3.personen && hauptdienstlisteSollErfuellt g q4.tage q4.personen

/-- § 13 Abs 5 Satz 1, Lesart **Jahressumme**: Der Zuschlag wird an allen Verhandlungstagen und allen Personen der
    Hauptdienstlisten eines Jahres gemessen („an fünf Verhandlungstagen im Jahr“; „Hauptdienstlisten“ in der Mehrzahl). -/
def hauptdienstlisteSollImJahr (g : Gericht) (q1 q2 q3 q4 : Quartal) : Bool :=
  hauptdienstlisteSollErfuellt g (q1.tage + q2.tage + q3.tage + q4.tage) (q1.personen + q2.personen + q3.personen + q4.personen)

/-- Beide Lesarten zusammen: `ja`, wenn beide erfüllt sind, `nein`, wenn schon die Jahressumme fehlt, sonst `offen`
    (Jahressumme genügt, mindestens eine Vierteljahresliste nicht). -/
def hauptdienstlisteSollLesarten (g : Gericht) (q1 q2 q3 q4 : Quartal) : Wertung :=
  if hauptdienstlisteSollJeVierteljahr g q1 q2 q3 q4 then .ja
  else if hauptdienstlisteSollImJahr g q1 q2 q3 q4 then .offen
  else .nein

/-- **Satz (die Lesart je Vierteljahr ist die strengere):** Erreicht jede Vierteljahresliste den Zuschlag, erreicht ihn auch
    die Jahressumme. Umgekehrt nicht (`hauptdienstliste_quartale`). -/
theorem jeVierteljahr_imJahr (g : Gericht) (q1 q2 q3 q4 : Quartal)
    (h : hauptdienstlisteSollJeVierteljahr g q1 q2 q3 q4 = true) : hauptdienstlisteSollImJahr g q1 q2 q3 q4 = true := by
  simp only [hauptdienstlisteSollJeVierteljahr, hauptdienstlisteSollImJahr, hauptdienstlisteSollErfuellt,
    Bool.and_eq_true, decide_eq_true_eq, Nat.mul_add] at h ⊢
  omega

/-- **Beispiel (47/48 und 71/72), Geschworenengericht mit 30 Verhandlungstagen im Jahr, 20 davon im ersten Vierteljahr:** Mit
    72 Personen im Jahr, davon 47 im ersten Viertel, genügt die Jahressumme, die erste Liste (Soll 48) aber nicht: `offen`.
    Mit 48 im ersten Viertel genügen beide: `ja`. Mit 71 im Jahr fehlt schon die Jahressumme: `nein`. -/
theorem hauptdienstliste_quartale :
    hauptdienstlisteSollLesarten .geschworenengericht ⟨20, 47⟩ ⟨10, 25⟩ ⟨0, 0⟩ ⟨0, 0⟩ = .offen ∧
    hauptdienstlisteSollLesarten .geschworenengericht ⟨20, 48⟩ ⟨10, 24⟩ ⟨0, 0⟩ ⟨0, 0⟩ = .ja ∧
    hauptdienstlisteSollLesarten .geschworenengericht ⟨20, 47⟩ ⟨10, 24⟩ ⟨0, 0⟩ ⟨0, 0⟩ = .nein := by
  decide

/-! ## § 14: Ladung und höchstens fünf Verhandlungstage -/

/-- § 14 Abs 2 Satz 1: Ladungen sind „tunlichst nicht später als vierzehn Tage vor der ersten Verhandlung zuzustellen“. Lesart:
    die Zustellung am 14. Tag vor der Verhandlung genügt. Eine Sollvorschrift („tunlichst“). -/
def ladungTunlichstRechtzeitig (zustellung verhandlung : Tag) : Bool := decide (zustellung + 14 ≤ verhandlung)

/-- **Grenze beidseitig (§ 14 Abs 2):** Für eine erste Verhandlung am Montag, 11. Jänner 2027 genügt eine Zustellung am
    28. Dezember 2026, am 29. Dezember nicht mehr. -/
theorem ladung_grenze :
    ladungTunlichstRechtzeitig (tagNr 2026 12 28) (tagNr 2027 1 11) = true ∧
    ladungTunlichstRechtzeitig (tagNr 2026 12 29) (tagNr 2027 1 11) = false := by
  decide

/-- Eine Heranziehung zu einer Verhandlung in einem Jahr: die Verhandlungstage, zu denen geladen wird (`geplant`), und die,
    die die Verhandlung bis zur Urteilsfällung tatsächlich dauert (`tatsaechlich`). -/
structure Heranziehung where
  /-- Verhandlungstage, zu denen die Person herangezogen wird. -/
  geplant : Nat
  /-- Tatsächliche Verhandlungstage bis zur Urteilsfällung. -/
  tatsaechlich : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 3 Satz 1: „in jedem der beiden Jahre zum Dienst an höchstens fünf Verhandlungstagen heranzuziehen“. Lesart: Die
    geplanten Tage eines Jahres zusammen höchstens fünf (zur zweiten Lesart für eine weitere Ladung siehe
    `neueLadungLesarten`). Ausnahme § 14 Abs 3 Satz 3 mit § 13 Abs 6 Satz 2: Ist die Jahresliste
    erschöpft, werden die Personen „neuerlich zum Dienst“ herangezogen (`erschoepft`). -/
def heranziehungZulaessig (erschoepft : Bool) (hs : List Heranziehung) : Bool :=
  erschoepft || decide ((hs.map Heranziehung.geplant).sum ≤ 5)

/-- § 14 Abs 3 Satz 2: tatsächliche Diensttage im Jahr. Die Pflicht, eine begonnene Verhandlung „ungeachtet der Geltungsdauer
    der Dienstliste bis zur Urteilsfällung fortzusetzen“, kennt keine Obergrenze. -/
def diensttage (hs : List Heranziehung) : Nat := (hs.map Heranziehung.tatsaechlich).sum

/-- § 14 Abs 3 Satz 1: eine **weitere Ladung** im selben Jahr zu `neu` geplanten Tagen nach abgeschlossenen Verhandlungen
    `frueher`. Ob dafür deren geplante Tage zählen (`heranziehungZulaessig`) oder die tatsächlich geleisteten (`diensttage`,
    also samt Fortsetzungstagen), sagt der Text nicht; VwGH und OGH haben es, soweit gesucht, nicht entschieden. `ja` oder
    `nein` nur, wenn beide Lesarten übereinstimmen. Ist die Jahresliste erschöpft (§ 13 Abs 6 Satz 2), gilt die Grenze nicht. -/
def neueLadungLesarten (erschoepft : Bool) (frueher : List Heranziehung) (neu : Nat) : Wertung :=
  let geplant := heranziehungZulaessig erschoepft (⟨neu, neu⟩ :: frueher)
  let geleistet := erschoepft || decide (diensttage frueher + neu ≤ 5)
  if geplant && geleistet then .ja
  else if geplant || geleistet then .offen
  else .nein

/-- **Beispiele:** Nach einer auf zwei Tage geplanten, neun Tage dauernden Verhandlung ist eine Ladung zu einem weiteren Tag
    nach den geplanten Tagen zulässig (2 + 1), nach den geleisteten nicht (9 + 1): `offen`. Dauerte sie zwei Tage: `ja`. Drei
    geplante und geleistete Tage und drei weitere: `nein`. War sie auf fünf Tage geplant und endete nach zwei, ist es umgekehrt:
    `offen`. Bei erschöpfter Jahresliste: `ja`. Genau fünf geleistete Tage halten die Grenze noch. -/
theorem neue_ladung_beispiele :
    neueLadungLesarten false [⟨2, 9⟩] 1 = .offen ∧ neueLadungLesarten false [⟨2, 2⟩] 1 = .ja ∧
    neueLadungLesarten false [⟨3, 3⟩] 3 = .nein ∧ neueLadungLesarten false [⟨5, 2⟩] 1 = .offen ∧
    neueLadungLesarten true [⟨3, 3⟩] 3 = .ja ∧ neueLadungLesarten false [⟨5, 3⟩] 2 = .offen := by
  decide

/-- **Satz (höchstens fünf Verhandlungen im Jahr):** Ist die Heranziehung zulässig, die Jahresliste nicht erschöpft und jede
    Verhandlung auf mindestens einen Tag geladen, wird eine Person in einem Jahr zu höchstens fünf Verhandlungen herangezogen. -/
theorem hoechstens_fuenf_verhandlungen (hs : List Heranziehung) (hz : heranziehungZulaessig false hs = true)
    (h1 : ∀ h ∈ hs, 1 ≤ h.geplant) : hs.length ≤ 5 := by
  have hsum : hs.length ≤ (hs.map Heranziehung.geplant).sum := by
    clear hz
    induction hs with
    | nil => simp
    | cons h t ih =>
      have := h1 h (List.Mem.head _)
      have ht := ih (fun x hx => h1 x (List.Mem.tail _ hx))
      simp only [List.length_cons, List.map_cons, List.sum_cons]
      omega
  simp only [heranziehungZulaessig, Bool.false_or, decide_eq_true_eq] at hz
  omega

/-- **Satz (fünf Tage sind keine Obergrenze für die Dauer):** Wer zu einer auf zwei Tage geplanten Verhandlung herangezogen wird,
    die neun Tage bis zum Urteil dauert, wurde zulässig herangezogen und hat neun Diensttage. Grenze beidseitig: fünf geplante
    Tage sind zulässig, sechs (zwei Verhandlungen zu je drei) nicht, außer bei erschöpfter Jahresliste. -/
theorem fuenf_tage_grenzen :
    heranziehungZulaessig false [⟨2, 9⟩] = true ∧ diensttage [⟨2, 9⟩] = 9 ∧
    heranziehungZulaessig false [⟨5, 5⟩] = true ∧
    heranziehungZulaessig false [⟨3, 3⟩, ⟨3, 3⟩] = false ∧
    heranziehungZulaessig true [⟨3, 3⟩, ⟨3, 3⟩] = true := by
  decide

/-- § 14 Abs 3 Satz 2: Wer an einer Verhandlung mitwirkt, die begonnen hat, ist „verpflichtet, ihre Tätigkeit nach Beginn einer
    Verhandlung ungeachtet der Geltungsdauer der Dienstliste bis zur Urteilsfällung fortzusetzen“. Ob die Dienstliste noch gilt
    und wie viele Tage die Person im Jahr schon gedient hat, spielt keine Rolle (Parameter `listeAbgelaufen`, `tageBisher`). -/
def mussFortsetzen (begonnen urteilGefaellt _listeAbgelaufen : Bool) (_tageBisher : Nat) : Bool :=
  begonnen && !urteilGefaellt

/-- **Satz (Fortsetzung ohne Obergrenze; ausgewiesen: folgt aus der Definition):** Nach Beginn und vor dem Urteil besteht die
    Pflicht, gleich ob die Dienstliste abgelaufen ist und wie viele Tage schon gedient sind. Zum Vergleich: Eine neue Heranziehung
    zu neun Tagen wäre nach Satz 1 unzulässig. -/
theorem fortsetzung_ohne_obergrenze (abgelaufen : Bool) (tage : Nat) :
    mussFortsetzen true false abgelaufen tage = true ∧ mussFortsetzen true true abgelaufen tage = false ∧
    heranziehungZulaessig false [⟨9, 9⟩] = false := by
  refine ⟨?_, ?_, by decide⟩ <;> simp [mussFortsetzen]

/-- Jahresviertel eines Tages: Jahr und Viertel 1 bis 4. -/
def jahresviertel (d : Datum) : Nat × Nat := (d.jahr, (d.monat + 2) / 3)

/-- OGH RS0122934 (15 Os 95/07w): Für die Berufung der Laienrichter nach § 14 Abs 1 ist „stets jene Dienstliste heranzuziehen,
    die für den Zeitpunkt des Beginns der Hauptverhandlung gilt“. Das Modell gibt das Jahresviertel der Dienstliste aus dem Tag,
    an dem das Verfahren beim Vorsitzenden anfällt (`anfall`), und dem Beginn der Hauptverhandlung (`beginn`); der Anfall ist
    nach dem Rechtssatz ohne Bedeutung. -/
def massgeblicheDienstliste (_anfall beginn : Datum) : Nat × Nat := jahresviertel beginn

/-- **Rechtsprechungssatz (OGH 22. 11. 2007, 15 Os 95/07w, RS0122934):** Fällt ein Verfahren in einem Jahresviertel an und
    beginnt die Hauptverhandlung in einem späteren, gilt die Liste des Beginns der Hauptverhandlung. Der Beschwerdeführer hatte
    geltend gemacht, dem GSchG sei nicht zu entnehmen, welche Dienstliste heranzuziehen sei; der OGH leitet aus § 13 Abs 5
    Satz 1 und § 14 Abs 3 Satz 2 ab, dass die Geltungsdauer der Dienstliste „stets mit der Tätigkeit des Laienrichters
    korreliert“. Im Fall: Anfall beim Vorsitzenden im Dezember 2006, Beginn der
    Hauptverhandlung im April 2007: Liste des zweiten Viertels 2007, nicht des vierten Viertels 2006. Das dritte Glied (die
    Liste hängt nie vom Anfall ab) ist ausgewiesen: Es folgt aus der Definition, die das „stets“ des Rechtssatzes umsetzt. -/
theorem rs0122934_beginn_entscheidet :
    massgeblicheDienstliste ⟨2006, 12, 15⟩ ⟨2007, 4, 16⟩ = (2007, 2) ∧
    massgeblicheDienstliste ⟨2006, 12, 15⟩ ⟨2007, 4, 16⟩ ≠ jahresviertel ⟨2006, 12, 15⟩ ∧
    ∀ a1 a2 b : Datum, massgeblicheDienstliste a1 b = massgeblicheDienstliste a2 b := by
  refine ⟨by decide, by decide, fun _ _ _ => rfl⟩

/-- **Satz (eine Verhandlung über den Jahreswechsel):** Beginnt eine Hauptverhandlung am 14. Dezember 2026 und dauert sie bis in
    den Jänner 2027, gilt die Dienstliste des vierten Viertels 2026 (RS0122934), und die Laienrichter setzen die Verhandlung nach
    § 14 Abs 3 Satz 2 fort, obwohl ab 1. Jänner 2027 neue Listen gelten. Ausgewiesen: Der Satz rechnet die Definitionen an
    einem Beispiel aus (eine Heranziehung zu drei geplanten von acht tatsächlichen Tagen ist zulässig, die Fortsetzung Pflicht);
    dass Fortsetzungstage nicht zu den fünf Tagen zählen, ist die Lesart in `heranziehungZulaessig`. -/
theorem jahreswechsel :
    massgeblicheDienstliste ⟨2026, 12, 1⟩ ⟨2026, 12, 14⟩ = (2026, 4) ∧
    jahresviertel ⟨2027, 1, 12⟩ = (2027, 1) ∧
    heranziehungZulaessig false [⟨3, 8⟩] = true ∧ mussFortsetzen true false true 3 = true := by
  decide

/-! ## § 16: Ordnungsstrafe und Einspruch -/

/-- § 16 Abs 1 Satz 1: Ordnungsstrafe „bis zu 1 000 Euro“, in Cent. -/
def ordnungsstrafeZulaessig (cent : Nat) : Bool := decide (cent ≤ 100000)

/-- **Grenze beidseitig (§ 16 Abs 1):** 1 000 Euro sind zulässig, 1 000,01 Euro nicht. -/
theorem ordnungsstrafe_grenze : ordnungsstrafeZulaessig 100000 = true ∧ ordnungsstrafeZulaessig 100001 = false := by
  decide

/-- Folge der Uneinbringlichkeit einer Ordnungsstrafe nach § 16 Abs 1 Satz 3. -/
inductive Uneinbringlich where
  /-- Ersatzfreiheitsstrafe (wie bei Geldstrafen sonst). -/
  | ersatzfreiheitsstrafe
  /-- Keine Ersatzfreiheitsstrafe: „Eine Umwandlung der Geldstrafe in eine Ersatzfreiheitsstrafe im Falle der
      Uneinbringlichkeit findet nicht statt.“ -/
  | keineUmwandlung
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 3: Bei Uneinbringlichkeit findet keine Umwandlung statt (ausgewiesen). -/
def beiUneinbringlichkeit : Uneinbringlich := .keineUmwandlung

/-- § 16 Abs 2 mit § 19 und § 84 Abs 1 Z 5 StPO: Der Einspruch gegen den Beschluss ist „binnen vierzehn Tagen“ zu erheben. Lesart:
    ab der Zustellung des Beschlusses, der Tag der Zustellung zählt nicht; endet die Frist an einem Samstag, Sonntag, gesetzlichen
    Feiertag oder Karfreitag, ist der nächste Werktag der letzte Tag. Werktag nach der StPO aus `Grundlagen.Fristende.werktagStPO`
    (Feiertage jedes Jahres nach § 7 Abs 2 ARG). -/
def einspruchsfristEnde (zustellung : Tag) : Tag :=
  AustrianLawLean.Grundlagen.Fristende.werktagStPO (zustellung + 14)

/-- **Satz (nie kürzer als 14 Tage; ausgewiesen: folgt aus `Grundlagen.Fristende.werktagStPO_nie_frueher`):** Die Einspruchsfrist endet nie vor dem 14. Tag nach der Zustellung. -/
theorem einspruchsfrist_mindestens (zustellung : Tag) : zustellung + 14 ≤ einspruchsfristEnde zustellung :=
  AustrianLawLean.Grundlagen.Fristende.werktagStPO_nie_frueher _

/-- **Beispiele (§ 16 Abs 2):** Zustellung am Donnerstag, 10. Dezember 2026: Ende am Donnerstag, 24. Dezember (der 24. Dezember
    ist nach der StPO kein freier Tag). Zustellung am Samstag, 12. Dezember 2026: Der 26. Dezember ist Samstag und Feiertag, der
    27. Sonntag, Ende am Montag, 28. Dezember. -/
theorem einspruchsfrist_beispiele :
    einspruchsfristEnde (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    einspruchsfristEnde (tagNr 2026 12 12) = tagNr 2026 12 28 := by
  decide

/-- Auch nach 2027 zählen die Feiertage: Zustellung am 17. April 2028, der 14. Tag ist der 1. Mai (Feiertag); Ende am 2. Mai. -/
example : einspruchsfristEnde (tagNr 2028 4 17) = tagNr 2028 5 2 := by decide

end AustrianLawLean.GSchG.Listen
