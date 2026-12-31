import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärnten, Landesrechnungshof: Amtszeit, Großvorhaben, Kosten, Stellungnahmen und Berichtsfristen (K-LRHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Kärntner Landesrechnungshofgesetz 1996 – K-LRHG, Gesetzesnummer `10000207`).
Gerechnet werden die Stellen in der Fassung, die je Stelle seit dem genannten Stichtag gilt (RIS-Dokumentnummern): § 3 `LKT40011565`
(seit 30. Juni 2017), § 10 `LKT40012153` (seit 21. Februar 2018; die Schwelle des Abs 3 gilt erstmals für den Landesvoranschlag 2019
nach § 21 Abs 10), § 11 `LKT40011567` (seit 1. April 2018), § 13 `LKT40011568` (seit 1. April 2018; Einwohnergrenze der Gemeinden),
§ 15 `LKT40016111` (seit 1. Jänner 2022), § 18 `LKT40012154` (seit 21. Februar 2018), § 19 `LKT40011572` (seit 30. Juni 2017).
Vor dem jeweiligen Stichtag antworten die Funktionen mit `offen`, nie mit `nein`. Die Einwohnergrenze des § 13 (`ausloeserGemeinde`) hat kein Datum im Modell: ihr Beginn ist im Text an die XXXII. Gesetzgebungsperiode gebunden (§ 21 Abs 9), ohne Datum.

Zitate (wörtlich, Normtext der Fassung):
* **§ 3 Abs 5:** „Die Amtsperiode des Leiters des Landesrechnungshofes beträgt zehn Jahre. Eine einmalige Wiederbestellung auf zehn weitere Jahre ist zulässig.“
* **§ 3 Abs 6 lit a:** „mit Ablauf des Jahres, in dem der Amtsinhaber das 65. Lebensjahr vollendet hat,“
* **§ 10 Abs 3:** „Von außergewöhnlicher finanzieller Bedeutung ist jedenfalls ein Vorhaben, dessen Gesamtkosten 2 Promille der Gesamtauszahlungen des Finanzierungshaushaltes des letztgültigen Landesvoranschlages übersteigen.“
* **§ 10 Abs 6 Satz 2:** „Der Landesrechnungshof hat innerhalb von drei Monaten nach der Übermittlung die Berechnungsunterlagen auf ihre ziffernmäßige Richtigkeit sowie auf ihre Nachvollziehbarkeit zu prüfen und in einem Bericht zusammenfassend darzustellen“
* **§ 11 Abs 2 Satz 1 und 2:** „Treten während der Durchführung von Großvorhaben bei einzelnen Durchführungsphasen Kostenüberschreitungen von mehr als 20 v. H. gegenüber den Soll-Kosten-Berechnungen auf oder ist mit Kostenüberschreitungen zumindest in dieser Höhe zu rechnen, sind … verpflichtet, diese Umstände umgehend dem Landesrechnungshof … zur Kenntnis zu bringen. Kostenüberschreitungen, die allein auf die Erhöhung des Baukostenindexes zurückzuführen sind, haben dabei unberücksichtigt zu bleiben.“
* **§ 13 Abs 2 und 3:** „Der Landesrechnungshof hat Überprüfungen gemäß § 8 Abs. 1 lit. g bis j und gemäß § 10 von Amts wegen durchzuführen“; „Der Landesrechnungshof hat Überprüfungen gemäß § 8 Abs. 1 lit. k bis n auf Beschluss des Landtages oder auf begründetes Ersuchen der Landesregierung durchzuführen.“
* **§ 15 Abs 2 Satz 1:** „… mit der Aufforderung bekannt zu geben, dazu innerhalb einer Frist von acht Wochen eine schriftliche Stellungnahme abzugeben.“ Abs 3 gleich für Gemeinden.
* **§ 18 Satz 3:** „Zu diesem Zweck hat die Landesregierung dem Landesrechnungshof jeweils spätestens bis 1. April einen vorläufigen Rechnungsabschluss zur Verfügung zu stellen.“
* **§ 19:** „… hat die Landesregierung dem Landtag innerhalb eines Jahres nach der Übermittlung des Berichtes an den Kontrollausschuss und die Landesregierung über die aufgrund des Berichtes getroffenen Maßnahmen schriftlich zu berichten.“

**Zählweise (Lesart).** Monate und Jahre werden als Kalendermonate und -jahre gezählt (`Datum.plusJahre`, `Datum.plusMonate`); eine
Frist in Tagen (acht Wochen, sechs Wochen) zählt ab dem Tag nach der Bekanntgabe oder Übermittlung, der Tag selbst zählt nicht mit (Lesart).

**Frühjahr 2020 (Vorsichtsregel).** Berührt eine Frist den Zeitraum 22. März bis 30. April 2020, antworten die Funktionen `offen`
(`fruehjahr2020Beruehrt`). Die COVID-19-Gesetze sind für ein Kärntner Rechnungshof-Verfahren nicht unmittelbar geprüft (Lesart).

**Verschiebung (Lesart).** Ob ein Fristende auf einen Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG,
Art 5 EuFrÜb), sagt das Kärntner Gesetz nicht. Die Berichts- und Stellungnahmefristen rechnen deshalb beide Enden
(`Fristende.rechtzeitigMitOderOhneVerschiebung`): bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen `offen`.
Beim festen Tag 1. April sind ebenfalls beide Enden gerechnet: fällt er auf ein Wochenende oder einen Feiertag, ist die Zeit bis zum
nächsten Werktag `offen`.

**Beginn (Lesart).** § 19 zählt ab der Übermittlung des Berichtes; § 15 ab der Bekanntgabe des vorläufigen Ergebnisses.

**Amtsperiode (Lesart).** Die zehn Jahre laufen ab dem Amtsantritt; am Tag des Ablaufs der zehn Jahre ist die Antwort `offen`.

## Rechtsprechung

Abfrage im RIS am 30. Dezember 2026 (Begriffe „Landesrechnungshof“ und „Landesrechnungshofgesetz“, Vfgh, Vwgh, Lvwg): Die Suche nach
Suchworten in den Rechtssätzen des Vfgh ergibt zwei Treffer (KR1/2021 und G221/2022), beide zum Steiermärkischen Landesrechnungshof
(Prüfzuständigkeit kraft Vertrags); die gerechneten Stellen berühren sie nach den Rechtssätzen nicht. Sonst kein Treffer.
Eine Abfrage je Paragraph fehlt noch. Die Zählweisen und die Verschiebung sind Lesarten, keine Auslegung aus der Rechtsprechung.

## Geltungsbeginn

Die Stellen gelten seit den Stichtagen oben. `fassungStichtagAmt`, `erstesFinanzjahrGrossvorhaben` (Finanzjahr), `fassungStichtagKosten`, `fassungStichtagBerechnung`,
`fassungStichtagStellungnahme`, `fassungStichtagRechnungsabschluss` und `fassungStichtagBericht` sind die Stichtage im Modell.
Ein Ereignis vor dem Stichtag der Stelle ist `offen`.

## Befunde

* **Die Amtszeit endet auch mit dem Alter:** Der Leiter scheidet mit Ablauf des Jahres aus, in dem er 65 wird (§ 3 Abs 6 lit a).
  `amtNachAlterBeendet` prüft nur diesen Endgrund: bis zum 31. Dezember dieses Jahres `nein` (die Altersgrenze hat das Amt nicht beendet),
  ab dem 1. Jänner `ja`, wenn die zehn Jahre der Amtsperiode erst nach diesem 31. Dezember ablaufen. Läuft die Periode vorher ab, `nein`;
  fällt beides zusammen, `offen`.
* **Die Schwelle von 2 Promille ist hinreichend, nicht notwendig:** Ein Vorhaben über der Schwelle ist „jedenfalls“ von außergewöhnlicher Bedeutung
  (`ausserordentlicheBedeutung`: `ja`; nur das Merkmal lit b, einheitlicher Vorgang und Rechtsträger sind nicht geprüft). Darunter sagt der Text nichts, also `offen`, nie `nein`.
* **Der Baukostenindex wird abgezogen:** Eine Überschreitung, die allein auf den Baukostenindex zurückgeht, führt nicht zu `ja`
  (`kostenMeldepflicht`). Die Prognose („zumindest in dieser Höhe zu rechnen“) ist nicht gerechnet; ohne tatsächliche Überschreitung über 20 v. H. bleibt es bei `offen`.
* **Acht Wochen sind 56 Tage, und ein Samstags- oder Feiertagsende ist offen:** `stellungnahmeRechtzeitig` zeigt die Lesart an, nicht die Antwort.
* **Die Berichtsfristen haben keine Folge:** Der Text nennt für die Fristen keine Rechtsfolge; die Funktionen antworten nur, ob die Frist eingehalten ist.

## Nicht modelliert

* § 1, § 2 Abs 1 bis 3, § 4, § 5 (entfällt), § 6, § 7, § 9: Organisation, Dienststellung, Verantwortung, Unvereinbarkeit ohne Frist,
  Meinungsverschiedenheiten (Verfassungsgerichtshof).
* § 3 Abs 1 bis 4 und Abs 6 lit b bis e: Wahlmehrheit, Ausschreibung, Wählbarkeit (Liste mit fünf Jahren Karenz in lit f; Tatsachenfragen
  über Funktionen, nicht gerechnet), Gelöbnis, Verzicht, Abberufung, Verfassungsgerichtshof.
* § 8: die Zuständigkeiten nach Gebarung und Beteiligung (Abs 1 lit a bis f, Abs 2, Abs 3). Die Einwohnergrenze der Gemeinden ist in
  `ausloeserGemeinde` gerechnet.
* § 13 Abs 3 Satz 3 (weitere Voraussetzung: auffällige Entwicklung bei Schulden oder Haftungen).
* § 13 Abs 3 Satz 2: die Zahl von zwei Anträgen je Jahr. Der Beginn dieser Fassung ist im § 21 Abs 9 an den Beginn der XXXII.
  Gesetzgebungsperiode gebunden, ein Datum steht im Text nicht. Ohne dieses Datum wird nichts gezählt.
* § 13 Abs 4 bis 6: Form, Anzahl der Verlangen der Kontrollausschuss-Mitglieder (höchstens zweimal im Jahr), Zurücknahme.
* § 10 Abs 4, 5: Kreis der Rechtsträger und Ersteller der Unterlagen (Zuständigkeit, Tatsachen).
* § 11 Abs 1, Abs 3, § 12, § 14, § 15 Abs 1, 4, 5, § 16, § 17: Befugnisse, Berichte an Ausschuss und Landtag, Vertraulichkeit, Koordination.
  § 15 Abs 3 Satz 3 („innerhalb von drei Monaten mitzuteilen“): der Beginn der Frist steht nicht im Text (Lesart nötig), darum nicht gerechnet.
* § 18 Satz 1: der Bericht des Landesrechnungshofs über den Rechnungsabschluss „innerhalb einer angemessenen, sechs Wochen nicht
  übersteigenden Frist“ (Beginn der Frist steht an der Stelle nicht).
* § 19a: die Stellungnahme für Untersuchungsausschüsse „nach Möglichkeit“ in sechs Wochen ist keine verbindliche Frist.
* § 19b, § 19c: Kann-Befugnisse ohne Frist. § 20: Zuständigkeit des Rechnungshofes unberührt. § 21: Übergangsbestimmungen (nur soweit oben
  als Stichtag genannt).


## Stellen

@nicht-modelliert 10000207/p3/abs1: Bestellung durch den Landtag, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs2: Ausschreibung und Anhörung, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs3: Bestellungsvoraussetzungen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs4: Gelöbnis vor Amtsantritt, ohne eigene Rechtsfolge in diesem Paket
@nicht-modelliert 10000207/p3/abs5/satz2: einmalige Wiederbestellung, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs6/litb: anderer Endgrund als das Alter, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs6/litc: anderer Endgrund als das Alter, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs6/litd: anderer Endgrund als das Alter, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p3/abs6/lite: anderer Endgrund als das Alter, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p10/abs1: Aufgabenzuweisung an den Landesrechnungshof
@nicht-modelliert 10000207/p10/abs2: Begriff des Großvorhabens; hier nur das Merkmal des Abs 3 geprüft
@nicht-modelliert 10000207/p10/abs4: unterliegende Rechtsträger, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p10/abs5: Inhalt und Ersteller der Berechnungsunterlagen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p10/abs6/satz1: Übermittlung vor der Beschlussfassung, kein Zeitpunkt als Eingabe
@nicht-modelliert 10000207/p10/abs6/satz3: Empfänger des Berichts
@nicht-modelliert 10000207/p11/abs1: Aufgabenzuweisung an den Landesrechnungshof
@nicht-modelliert 10000207/p11/abs3: Empfänger des Berichts
@nicht-modelliert 10000207/p13/abs1: Verlangen auf Prüfung und Berechtigte, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p13/abs3/satz2-3: je zwei Anträge und Ersuchen im Jahr, nur bei auffälliger Entwicklung; nicht ausgearbeitet
@nicht-modelliert 10000207/p13/abs4: Form und Weg der Verlangen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p13/abs5: Inhalt der Verlangen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p13/abs6: Zurücknahme nur durch den Antragsteller, nicht ausgearbeitet
@nicht-modelliert 10000207/p15/abs1: Information des Kontrollausschusses, ohne Frist mit Zahl
@nicht-modelliert 10000207/p15/abs2/satz2: Begründung bei neuerlichen Mängeln in der Stellungnahme
@nicht-modelliert 10000207/p15/abs3/satz2: Begründung bei neuerlichen Mängeln in der Stellungnahme
@nicht-modelliert 10000207/p15/abs3/satz3: Mitteilung getroffener Maßnahmen binnen drei Monaten, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p15/abs4: Vertraulichkeit
@nicht-modelliert 10000207/p15/abs5: Umgang des Landesrechnungshofs mit Stellungnahmen im Bericht
@nicht-modelliert 10000207/p18/t1/satz1: Bericht zum Rechnungsabschluss binnen höchstens sechs Wochen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 10000207/p18/t1/satz2: Inhalt dieses Berichts
@nicht-modelliert 10000207/p19/t1/satz2: Begründung abweichender Umsetzung im Bericht
-/

-- Modultabelle: § 3 Abs 5 und 6 (Amtszeit, Altersende), § 10 Abs 3 und 6 (Großvorhaben, Berechnungsunterlagen), § 11 Abs 2 (Kostenüberschreitung), § 13 (Einwohnergrenze), § 15 Abs 2 und 3 (acht Wochen), § 18 und § 19 (Rechnungsabschluss, Bericht der Landesregierung) des K-LRHG | `beispiel_krnt_amt_alter`, `beispiel_krnt_amtsperiode`, `beispiel_krnt_grossvorhaben`, `beispiel_krnt_kosten`, `beispiel_krnt_stellungnahme`, `beispiel_krnt_berichte`

namespace AustrianLawLean.KrntLRH.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Stichtag des § 3 (`LKT40011565`, seit 30. Juni 2017). -/
def fassungStichtagAmt : Datum := ⟨2017, 6, 30⟩

/-- Erstes Finanzjahr, für dessen Landesvoranschlag die Schwelle des § 10 Abs 3 gilt (§ 21 Abs 10: erstmals für 2019). -/
def erstesFinanzjahrGrossvorhaben : Nat := 2019

/-- Stichtag des § 10 Abs 6 (`LKT40012153`, seit 21. Februar 2018). -/
def fassungStichtagBerechnung : Datum := ⟨2018, 2, 21⟩

/-- Stichtag des § 11 (`LKT40011567`, seit 1. April 2018). -/
def fassungStichtagKosten : Datum := ⟨2018, 4, 1⟩

/-- Stichtag des § 15 (`LKT40016111`, seit 1. Jänner 2022). -/
def fassungStichtagStellungnahme : Datum := ⟨2022, 1, 1⟩

/-- Stichtag des § 18 (`LKT40012154`, seit 21. Februar 2018). -/
def fassungStichtagRechnungsabschluss : Datum := ⟨2018, 2, 21⟩

/-- Stichtag des § 19 (`LKT40011572`, seit 30. Juni 2017). -/
def fassungStichtagBericht : Datum := ⟨2017, 6, 30⟩

/-- Frist-Hemmung im Frühjahr 2020 (22. März bis 30. April 2020): berührt eine Frist diesen Zeitraum, ist die Antwort `offen`
(vorsorglich; die COVID-19-Gesetze sind hier nicht unmittelbar geprüft, siehe Kopf). -/
def fruehjahr2020Beruehrt (anfang ende : Datum) : Bool :=
  Datum.le anfang ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 3 Abs 6 lit a: Das Amt endet „mit Ablauf des Jahres, in dem der Amtsinhaber das 65. Lebensjahr vollendet hat“. Das Ergebnis `ja`
heißt: die Altersgrenze hat das Amt am Tag `tag` beendet. Bis zum 31. Dezember des Jahres der Vollendung des 65. Lebensjahres antwortet die
Funktion `nein` (nicht durch Alter beendet; andere Endgründe sind nicht geprüft), ab dem 1. Jänner danach `ja`. Das Jahr ist das der Vollendung des 65. Lebensjahres, also des Vortags vor dem 65. Geburtstag (`Datum.vortag`; Lesart nach der Zählweise des Lebensalters). `antritt` ist der Beginn der laufenden Amtsperiode: Der Satz gilt „vor Ablauf der Amtsperiode“. Läuft die Periode vor dem 31. Dezember
ab, hat nicht das Alter das Amt beendet (`nein`); fällt beides zusammen, `offen`. Vor dem Stichtag (auch für den Antritt), vor der
Geburt und vor dem Antritt `offen`. Stelle: § 3 Abs 6 lit a.
@key 10000207/p3/abs6/satz1
@key 10000207/p3/abs6/lita -/
def amtNachAlterBeendet (geburt antritt tag : Datum) : Wertung :=
  if Datum.lt tag fassungStichtagAmt || Datum.lt tag geburt || Datum.lt antritt fassungStichtagAmt || Datum.lt tag antritt then .offen
  else
    let ende : Datum := ⟨(geburt.plusJahre 65).vortag.jahr, 12, 31⟩
    let periodenEnde := antritt.plusJahre 10
    if Datum.le tag ende then .nein
    else if Datum.lt ende periodenEnde.vortag then .ja
    else if Datum.lt periodenEnde ende then .nein
    else .offen

/-- § 3 Abs 5: Die Amtsperiode beträgt zehn Jahre ab dem Amtsantritt (`antritt`, Lesart). `ja`: die Periode läuft am Tag `tag` noch;
`nein`: sie ist abgelaufen; am Tag des Ablaufs `offen` (Zählweise, Lesart). Stelle: § 3 Abs 5 Satz 1.
@key 10000207/p3/abs5/satz1 -/
def amtsperiodeLaeuft (antritt tag : Datum) : Wertung :=
  if Datum.lt antritt fassungStichtagAmt || Datum.lt tag antritt then .offen
  else
    let ende := antritt.plusJahre 10
    if Datum.lt tag ende then .ja
    else if Datum.lt ende tag then .nein
    else .offen

/-- § 10 Abs 3 (Merkmal ‚außergewöhnliche finanzielle Bedeutung‘, lit b des Abs 2): Ein Vorhaben, dessen Gesamtkosten (`gesamtkostenCent`) 2 Promille der Gesamtauszahlungen (`auszahlungenCent`) des
letztgültigen Landesvoranschlags übersteigen, ist „jedenfalls“ von außergewöhnlicher finanzieller Bedeutung: `ja`. Darunter sagt der Text
nichts, also `offen`. Beträge in Cent. `finanzjahr` ist das Finanzjahr des letztgültigen Voranschlags; die Schwelle gilt erstmals für
den Voranschlag 2019 (§ 21 Abs 10), für frühere Jahre `offen`. Stelle: § 10 Abs 3, § 21 Abs 10.
@key 10000207/p10/abs3 -/
def ausserordentlicheBedeutung (gesamtkostenCent auszahlungenCent finanzjahr : Nat) : Wertung :=
  if finanzjahr < erstesFinanzjahrGrossvorhaben then .offen
  else if auszahlungenCent * 2 < gesamtkostenCent * 1000 then .ja
  else .offen

/-- § 10 Abs 6 Satz 2: Der Landesrechnungshof prüft die Berechnungsunterlagen „innerhalb von drei Monaten nach der Übermittlung“ (`uebermittlung`).
Die Frist endet am Tag, der drei Kalendermonate später liegt, mit der Verschiebung als Lesart (`tag` ist der Tag der Erledigung).
Stelle: § 10 Abs 6 Satz 2.
@key 10000207/p10/abs6/satz2 -/
def berechnungsbericht (uebermittlung tag : Datum) : Wertung :=
  let rechnerisch := uebermittlung.plusMonate 3
  if Datum.lt uebermittlung fassungStichtagBerechnung || Datum.lt tag uebermittlung
      || fruehjahr2020Beruehrt uebermittlung rechnerisch then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung rechnerisch tag

/-- § 11 Abs 2 Satz 1 und 2: Eine Kostenüberschreitung von mehr als 20 v. H. gegenüber den Soll-Kosten (`sollCent`) einer Durchführungsphase
(`istCent`, tatsächlich angefallen) ist dem Landesrechnungshof anzuzeigen. Abgezogen wird der Anteil, der allein auf den Baukostenindex
zurückgeht (`baukostenindexCent`). `ja`: die Überschreitung ohne Index liegt über 120 v. H. des Soll (100 · ohne > 120 · soll). Sonst
`offen`: die Prognose („zumindest in dieser Höhe zu rechnen“) ist nicht gerechnet. Unmögliche Eingaben (Index größer als Ist, kein Soll) sind
`offen`. Am Tag `tag` vor dem Stichtag `offen`. Die Anzeigepflicht trifft nur Großvorhaben (§ 10 Abs 2): Die Funktion setzt das voraus
und prüft es nicht. Stelle: § 11 Abs 2.
@key 10000207/p11/abs2 -/
def kostenMeldepflicht (tag : Datum) (sollCent istCent baukostenindexCent : Nat) : Wertung :=
  if Datum.lt tag fassungStichtagKosten || baukostenindexCent > istCent || sollCent = 0 then .offen
  else
    let ohneIndex := istCent - baukostenindexCent
    if sollCent * 120 < ohneIndex * 100 then .ja else .offen

/-- § 15 Abs 2 Satz 1 und Abs 3 Satz 1: Die Stellungnahme ist „innerhalb einer Frist von acht Wochen“ abzugeben. Gerechnet werden acht Wochen
(56 Tage) ab der Bekanntgabe `bekanntgabe`; der Tag der Bekanntgabe zählt nicht mit (Lesart). Ob ein Samstags-, Sonntags- oder Feiertagsende
verschoben wird, ist offen (siehe Kopf). Am Eingang `eingang`: `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`.
Vor dem Stichtag `offen`. Bei Überprüfungen nach §§ 10, 11 und bei Berichten nach § 18 im Bereich des Landes (`ausgenommen`) gilt § 15 Abs 2 nicht: `offen`. Stelle: § 15 Abs 2, 3.
@key 10000207/p15/abs2/satz1
@key 10000207/p15/abs3/satz1 -/
def stellungnahmeRechtzeitig (bekanntgabe eingang : Datum) (ausgenommen : Bool) : Wertung :=
  let rechnerisch := bekanntgabe.plusTage 56
  if ausgenommen || Datum.lt bekanntgabe fassungStichtagStellungnahme || Datum.lt eingang bekanntgabe
      || fruehjahr2020Beruehrt bekanntgabe rechnerisch then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung rechnerisch eingang

/-- § 18 Satz 3: Die Landesregierung stellt den vorläufigen Rechnungsabschluss „spätestens bis 1. April“ zur Verfügung. Ein fester Tag
(`jahr`); ob er auf den nächsten Werktag rückt, sagt der Text nicht, darum beide Enden: `ja` bis 1. April, `nein` nach dem verschobenen
Tag, dazwischen `offen`. Für 2020 `offen` (Frühjahr 2020). Stelle: § 18 Satz 3.
@key 10000207/p18/t1/satz3 -/
def rechnungsabschlussRechtzeitig (jahr : Nat) (tag : Datum) : Wertung :=
  if Datum.lt tag fassungStichtagRechnungsabschluss || fruehjahr2020Beruehrt ⟨jahr, 1, 1⟩ ⟨jahr, 4, 1⟩ then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 1⟩ tag

/-- § 19: Die Landesregierung berichtet dem Landtag „innerhalb eines Jahres nach der Übermittlung des Berichtes“ (`uebermittlung`). Ein Jahr
ist `plusJahre 1`; Verschiebung als Lesart (siehe Kopf). Die Pflicht besteht nur, wenn der Bericht „Beanstandungen oder Vorschläge für
die Beseitigung von Mängeln, die die Landesregierung zu vertreten hat“, enthält (`beanstandungen`); sonst bzw. wenn das offen ist, `offen`.
Stelle: § 19 erster Satz.
@key 10000207/p19/t1/satz1 -/
def berichtRegierungRechtzeitig (beanstandungen : Wertung) (uebermittlung tag : Datum) : Wertung :=
  let rechnerisch := uebermittlung.plusJahre 1
  if Datum.lt uebermittlung fassungStichtagBericht || Datum.lt tag uebermittlung
      || beanstandungen != .ja || fruehjahr2020Beruehrt uebermittlung rechnerisch then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung rechnerisch tag

/-- Ob der Landesrechnungshof einen Überprüfungs-Auftrag von Amts wegen durchführt oder nur auf Beschluss des Landtages oder Ersuchen der Landesregierung. § 13 Abs 2 (Gemeinden
mit weniger als 10 000 Einwohnern) und Abs 3 (ab 10 000). Die Einwohnerzahl ist eine Tatsache. Stelle: § 13 Abs 2 und 3, § 8 Abs 1 lit g bis n.
@key 10000207/p13/abs2
@key 10000207/p13/abs3/satz1 -/
inductive Ausloeser where
  | vonAmtsWegen
  | aufBeschluss
  deriving DecidableEq, Repr

/-- Die Einwohnergrenze des § 13: unter 10 000 Einwohnern von Amts wegen, sonst auf Beschluss des Landtages oder Ersuchen der Landesregierung (ohne Stichtag, siehe Kopf). -/
def ausloeserGemeinde (einwohner : Nat) : Ausloeser :=
  if einwohner < 10000 then .vonAmtsWegen else .aufBeschluss

/-! ## Beispiele -/

/-- **Beispiel (Altersende):** Geboren am 15. Juni 1961, 65 im Jahr 2026. Am 31. Dezember 2026 ist der Leiter noch im Amt, ab 1. Jänner 2027 nicht mehr.
Wer am 1. Jänner 1961 geboren ist, vollendet das 65. Lebensjahr am 31. Dezember 2025: Das Amt endet am 31. Dezember 2025. Geboren am 2. Jänner 1961:
Vollendung am 1. Jänner 2026, das Amt endet am 31. Dezember 2026. -/
theorem beispiel_krnt_amt_alter :
    amtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2020, 3, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
      amtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2020, 3, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
      amtNachAlterBeendet ⟨1961, 1, 1⟩ ⟨2020, 3, 1⟩ ⟨2025, 12, 31⟩ = .nein ∧
      amtNachAlterBeendet ⟨1961, 1, 1⟩ ⟨2020, 3, 1⟩ ⟨2026, 1, 1⟩ = .ja ∧
      amtNachAlterBeendet ⟨1961, 1, 2⟩ ⟨2020, 3, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
      amtNachAlterBeendet ⟨1961, 1, 2⟩ ⟨2020, 3, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
      -- Die Amtsperiode endet vorher, gleichzeitig oder danach (Antritt am 1. März 2018, 1. Jänner 2018, 2. Jänner 2018).
      amtNachAlterBeendet ⟨1970, 6, 15⟩ ⟨2018, 3, 1⟩ ⟨2036, 1, 1⟩ = .nein ∧
      amtNachAlterBeendet ⟨1962, 6, 15⟩ ⟨2018, 1, 1⟩ ⟨2028, 1, 1⟩ = .offen ∧
      amtNachAlterBeendet ⟨1962, 6, 15⟩ ⟨2018, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja ∧
      amtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2017, 6, 29⟩ ⟨2027, 1, 1⟩ = .offen := by
  decide +kernel

/-- Grenzen der Stellungnahme: erster Tag der Fassung, davor, Eingang am Tag der Bekanntgabe und davor. -/
example : stellungnahmeRechtzeitig ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ false = .ja ∧
    stellungnahmeRechtzeitig ⟨2021, 6, 1⟩ ⟨2021, 6, 5⟩ false = .offen ∧
    stellungnahmeRechtzeitig ⟨2023, 3, 1⟩ ⟨2023, 2, 28⟩ false = .offen := by decide +kernel

/-- Grenzen: erster Tag der Fassung, und Periodenende am 31. Dezember des Altersjahres (beides fällt zusammen). -/
example : amtNachAlterBeendet ⟨1960, 5, 1⟩ ⟨2017, 6, 30⟩ ⟨2017, 6, 30⟩ = .nein ∧
    amtNachAlterBeendet ⟨1963, 5, 1⟩ ⟨2018, 12, 31⟩ ⟨2029, 1, 15⟩ = .offen := by decide +kernel

/-- **Beispiel (Amtsperiode):** Amtsantritt am 1. März 2020. Am 28. Februar 2030 läuft die Periode noch, am 1. März 2030 ist es offen
(Zählweise), am 2. März 2030 ist sie abgelaufen. -/
theorem beispiel_krnt_amtsperiode :
    amtsperiodeLaeuft ⟨2020, 3, 1⟩ ⟨2030, 2, 28⟩ = .ja ∧
      amtsperiodeLaeuft ⟨2020, 3, 1⟩ ⟨2030, 3, 1⟩ = .offen ∧
      amtsperiodeLaeuft ⟨2020, 3, 1⟩ ⟨2030, 3, 2⟩ = .nein := by
  decide +kernel

/-- **Beispiel (Großvorhaben):** Der letztgültige Voranschlag hat 10 Millionen Euro Auszahlungen (1 000 000 000 Cent), 2 Promille sind
2 000 000 Cent. Über 2 000 000 Cent ist es `ja`; bei genau 2 000 000 Cent `offen`. Für den Voranschlag 2018 gilt die Schwelle noch nicht. -/
theorem beispiel_krnt_grossvorhaben :
    ausserordentlicheBedeutung 2000001 1000000000 2019 = .ja ∧
      ausserordentlicheBedeutung 2000000 1000000000 2019 = .offen ∧
      ausserordentlicheBedeutung 2000001 1000000000 2018 = .offen := by
  decide +kernel

/-- **Beispiel (Kostenüberschreitung):** Soll 10 000 Euro (1 000 000 Cent), Ist 12 000,01 Euro: über 20 v. H., `ja`. Bei genau 12 000 Euro
`offen`. Ist eine Überschreitung von 3 000 Euro, davon 1 000 Euro Baukostenindex, bleiben 2 000 Euro (20 v. H. nicht überschritten): `offen`. -/
theorem beispiel_krnt_kosten :
    kostenMeldepflicht ⟨2026, 6, 1⟩ 1000000 1200001 0 = .ja ∧
      kostenMeldepflicht ⟨2026, 6, 1⟩ 1000000 1200000 0 = .offen ∧
      kostenMeldepflicht ⟨2026, 6, 1⟩ 1000000 1300000 100000 = .offen := by
  decide +kernel

/-- **Beispiel (Stellungnahme, Verschiebung offen):** Bekanntgabe am Montag, 2. März 2026; die acht Wochen enden am Montag, 27. April 2026.
Am 28. April ist es zu spät. Bei Bekanntgabe am Samstag, 7. März 2026, enden die acht Wochen am Samstag, 2. Mai; am Montag, 4. Mai, ist es
offen. -/
theorem beispiel_krnt_stellungnahme :
    stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ false = .ja ∧
      stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ false = .nein ∧
      stellungnahmeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 5, 4⟩ false = .offen ∧
      stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ true = .offen := by
  decide +kernel

/-- **Beispiel (Berichte):** Übermittlung der Berechnungsunterlagen am 10. März 2026: die drei Monate enden am 10. Juni 2026. Der vorläufige
Rechnungsabschluss 2025 ist am 1. April 2026 rechtzeitig; 2028 fällt der 1. April auf einen Samstag, am 3. April ist es offen. Die
Landesregierung berichtet bis 10. März 2027 rechtzeitig, wenn es Beanstandungen gibt; ohne sie bleibt es offen. -/
theorem beispiel_krnt_berichte :
    berechnungsbericht ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = .ja ∧
      berechnungsbericht ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = .nein ∧
      rechnungsabschlussRechtzeitig 2026 ⟨2026, 4, 1⟩ = .ja ∧
      rechnungsabschlussRechtzeitig 2026 ⟨2026, 4, 2⟩ = .nein ∧
      rechnungsabschlussRechtzeitig 2028 ⟨2028, 4, 3⟩ = .offen ∧
      berichtRegierungRechtzeitig .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
      berichtRegierungRechtzeitig .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
      berichtRegierungRechtzeitig .nein ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .offen ∧
      ausloeserGemeinde 9999 = .vonAmtsWegen ∧ ausloeserGemeinde 10000 = .aufBeschluss := by
  decide +kernel

end AustrianLawLean.KrntLRH.Pruefung
