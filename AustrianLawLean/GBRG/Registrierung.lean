import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Registrierung im Gesundheitsberuferegister (Gesundheitsberuferegister-Gesetz, GBRG)

Gesetzesnummer `20009644`. Geltende Fassung am 29. Dezember 2026 (Gesamttext aus dem RIS, Stand des Textes: 29. 12. 2026).
Das Gesetz gilt nach seinem § 1 Abs 2 für Angehörige der Gesundheits- und Krankenpflegeberufe (GuKG), der gehobenen
medizinisch-therapeutisch-diagnostischen Gesundheitsberufe (MTDG) und der Operationstechnischen Assistenz nach dem MABG.
Die Masseure (MMHmG) und die Musiktherapie (MusThG) gehören nicht dazu.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 15 Abs 3:** „Die Nachweise dürfen zum Zeitpunkt des Antrags nicht älter als drei Monate sein.“
* **§ 15 Abs 4:** „Zum Nachweis der gesundheitlichen Eignung ist ein ärztliches Zeugnis vorzulegen, das zum Zeitpunkt des Antrags
  nicht älter als drei Monate sein darf.“
* **§ 15 Abs 9:** „... den Antrag ohne unnötigen Aufschub, spätestens innerhalb von drei Monaten nach vollständiger Vorlage der
  Unterlagen, zu erledigen.“
* **§ 15 Abs 10 Satz 3:** „Personen, die ihre Berufstätigkeit unmittelbar nach dem erfolgreichen Abschluss ihrer österreichischen
  Ausbildung aufnehmen wollen, können ihren Qualifikationsnachweis längstens binnen eines Monats nachreichen.“
* **§ 17 Abs 1:** „Angehörige eines Gesundheitsberufs gemäß § 1 Abs. 2, die in das Gesundheitsberuferegister eingetragen sind, haben
  folgende Änderungen binnen eines Monats zu melden:“
* **§ 18 Abs 1:** „Die Registrierung ist fünf Jahre gültig. Der Lauf der Frist beginnt mit dem Datum der erstmaligen Eintragung in das
  Gesundheitsberuferegister (Stichtag).“ Die Verlängerung „kann drei Monate vor dem Stichtag bis zum Ablauf des dritten darauffolgenden
  Monats ohne Auswirkung auf den Stichtag und die Berufsberechtigung beantragt werden (Toleranzfrist).“
* **§ 18 Abs 2:** „Erfolgt keine Verlängerung der Registrierung innerhalb der Toleranzfrist, ruht die Berufsberechtigung; ...“
* **§ 22 Abs 1a** (nicht wörtlich zitiert): Eine Berufseinstellung liegt auch dann vor, wenn die Gültigkeit drei Jahre nach Ablauf der
  Toleranzfrist nicht verlängert wurde (Z 1) und trotz Aufforderung keine Mitteilung über eine Berufseinstellung erfolgt ist (Z 2); die
  Registrierungsbehörde hat das dann mit Bescheid festzustellen.
* **§ 24 Abs 1:** „Die Berufsberechtigung von Berufsangehörigen ruht, solange durch den/die Berufsangehörige keine Verlängerung der
  Registrierung im Rahmen der Toleranzfrist erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Abs 3, 4, 9 und 10 des § 15 gelten in der Fassung ab 1. 7. 2022 (`fassung15Ab`), als Untergrenze gewählt: § 29 Abs 8 führt
die Änderungen von § 15 Abs 3 und 10 in der Fassung BGBl. I Nr. 49/2021 an, § 29 Abs 10 die Änderung von § 15 Abs 1 und 8a Z 2 in
der Fassung BGBl. I Nr. 15/2022 (in Kraft 1. 7. 2022). Für einen Antrag vor dem 1. 7. 2022 gibt das Modell `offen` aus; die früheren
Fassungen wurden nicht mit dem Wortlaut verglichen.
Die Abschnitte 4 und 5 (§§ 15 bis 25) gelten seit 1. 7. 2018 (§ 29 Abs 3); `fassung18Ab` gilt für § 17, § 18 und § 24. Davor gibt das
Modell `offen` aus. Dokumentnummern der geltenden Fassungen: § 15 `NOR40242671` (ab 1. 7. 2022), § 17 `NOR40186859`, § 18 `NOR40192686`
(ab 1. 7. 2018); § 24 `NOR40186866` (ab 1. 7. 2018).

Fassung: RIS, Gesetzesnummer `20009644`: § 22 (`NOR40192688`).

## Rechtsprechung

Abgefragt am 29. Dezember 2026. Die Entscheidungen bestätigen nur den Wortlaut, sie sind hier Quelle, nicht Rechtsprechungssatz. Ein
Rechtssatz des VwGH zu Ra 2020/16/0001 nennt § 15 Abs 1a Z 4 (in einer Familienbeihilfensache); zu den Fristen wurde keiner gefunden:
* VwGH Ra 2020/16/0001 (29. 6. 2020): § 15 Abs 10 in einer älteren Fassung mit „binnen einer Woche“ (Fassung vor 2021; durch die
  Gültigkeitsgrenze des Moduls ausgeschlossen).
* LVwG Steiermark 48.11-2493/2023 (2. 1. 2024): § 15 Abs 10 „längstens binnen eines Monats“ (Fassung 15/2022).
* LVwG Tirol 2021/24/2757-2 (31. 3. 2022): § 17 Abs 1 im Wortlaut.
* OLG Linz 11 Rs 106/24y (27. 1. 2025): § 15 Abs 4 „nicht älter als drei Monate“.
* OGH 10 ObS 37/25a (24. 4. 2025): § 15 Abs 1a Z 6 und Abs 4 (gesundheitliche Eignung).
Zu § 18 (Gültigkeit, Toleranzfrist) und zu § 15 Abs 9 gibt es in den abgerufenen Entscheidungen keinen Text; die Norm-Suche
§ 18 ist offen. Die Modelle zu § 18 und § 24 beruhen deshalb auf dem Wortlaut.

## Lesarten

* **Stichtag und Ablauf (§ 18 Abs 1):** Der Stichtag ist der Tag der erstmaligen Eintragung; die fünf Jahre enden am gleich
  bezeichneten Tag fünf Jahre später (`gueltigBis`). Der Text nennt „Stichtag“ für beides; das Modell liest den Stichtag der
  Verlängerung als den Ablauf, weil sonst kein Stichtag für das Verlängerungsfenster bliebe.
* **Eine Periode:** Das Modell rechnet eine Periode, die der Aufrufer mit ihrem Stichtag nennt (Beginn der maßgeblichen Periode). Nach dem
  Wiederaufleben (§ 18 Abs 2 Satz 3) beginnt eine neue Periode; das Modell rechnet sie nur, wenn der Aufrufer ihren Stichtag nennt. Eine
  Verlängerung vor dem Fenster der Periode zählt nicht. Nach dem Ende der Toleranzfrist der folgenden Periode (nächster Stichtag: der
  Ablauf) sagt eine frühere Verlängerung nichts mehr (`offen`).
* **Toleranzfrist (§ 18 Abs 1):** Ende ist das Monatsende des dritten Monats nach dem Monat des Ablaufs (`toleranzEnde`). Das
  Verlängerungsfenster beginnt drei Monate vor dem Ablauf (`verlaengerungAb`, Monate mit Klemmregel, § 32 Abs 2 AVG).
* **Verlängerung als Antrag:** § 18 Abs 1 sagt „beantragt werden“. Das Modell nimmt den Tag der Antragstellung als Eingabe
  (`antrag`). Ob eine spätere Entscheidung zurückwirkt, sagt der Text nicht; das Modell rechnet nur die Antragstellung.
* **Ruhen (§ 18 Abs 2, § 24 Abs 1):** Während der Gültigkeit und bis zum rechnerischen Ende der Toleranzfrist ruht nichts (`nein`):
  das Ruhen beginnt erst, wenn die Frist ohne Verlängerung abgelaufen ist. Zwischen dem rechnerischen und dem verschobenen Ende
  `offen`, danach `ja`. Eine Antragstellung ab Fensterbeginn bis zum rechnerischen Ende der Toleranzfrist, die bis zum betrachteten Tag
  gestellt ist, verhindert das Ruhen (`nein`). Ein späterer Antrag ist noch keine Verlängerung: Die Berufsberechtigung lebt erst bei
  Verlängerung wieder auf (§ 18 Abs 2), deren Tag das Modell nicht kennt (`offen`).
* **COVID-19-Hemmung (22. 3. bis 30. 4. 2020):** Berührt ein Verlängerungsfenster diesen Zeitraum, gibt das Modell `offen`.
* **Verschiebung am Wochenende und Feiertag:** Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt,
  sagt das Gesetz nicht. Die Funktionen mit einer Frist des Berufsangehörigen rechnen die Regeln des § 33 Abs 2 AVG und des Art 5
  EuFrÜb (`rechtzeitigAvgOderArt5`); beide rücken ein Sonntagsende auf den Montag. Die Entscheidungsfrist des § 15 Abs 9 ist eine
  Höchstfrist der Behörde (ohne Verschiebung nach dem Wortlaut, `rechtzeitigMitOderOhneVerschiebung`): zwischen dem rechnerischen und dem
  verschobenen Ende `offen`. Ruhen und Toleranzfrist rechnen wie die Behörde (`offen` zwischen den Enden).
* **Fristen in Monaten (§ 15 Abs 9, 10, § 17 Abs 1):** „innerhalb von drei Monaten nach …“ und „binnen eines Monats“ zählen ab dem Tag
  der Vorlage bzw. der Änderung über `plusMonate` (Klemmregel am Monatsende, § 32 Abs 2 AVG).
* **Nachreichen (§ 15 Abs 10 Satz 3):** Der Text nennt keinen Beginn. Das Modell zählt ab dem Abschluss der österreichischen Ausbildung (der
  Antrag folgt ihm, Annahme) und gibt danach `offen`, nicht `nein`: Beginnt die Frist erst mit dem Antrag, endet sie später.
  Die Nachfrist gilt nur für Personen, die unmittelbar nach dem Abschluss arbeiten wollen. Für alle anderen sagt der Text nichts zu einer
  Nachfrist; das Modell gibt `offen` aus, nicht `nein`.
* **Alter der Nachweise (§ 15 Abs 3, 4):** Der Text nennt keine Zählrichtung. Das Modell zählt zwei Richtungen: rückwärts vom Antrag
  (Ausstellung nicht vor dem Tag, der drei Monate vor dem Antrag liegt) und vorwärts vom Ausstellungstag (Antrag nicht nach dem Tag, der drei
  Monate nach der Ausstellung liegt). Sind beide erfüllt, `ja`; sind beide verletzt, `nein`; widersprechen sie einander, `offen`. Am
  Monatsende (31. 5. gegen 28. 2.) liegt der Unterschied. Ausstellung nach dem Antrag: `offen` (unmöglich).

## Befunde

* **Während der Gültigkeit und bis zum Ende der Toleranzfrist ruht nichts (`ruhtW`, Beispiele 2024 und 30. 4. 2025):** Das Ruhen beginnt erst
  nach dem Ablauf ohne Verlängerung.
* **Eine rechtzeitige Antragstellung verhindert das Ruhen (`gbrg_ruht_nicht_nach_verlaengerung`):** Der Satz gilt für einen Antrag ab
  Fensterbeginn bis zum rechnerischen Ende der Toleranzfrist, und nur bis zum Ende der Toleranzfrist der folgenden Periode.
* **Ein Ende am Wochenende zeigt zwischen den beiden Enden `offen` (`gbrg_wochenende_offen`):** Das Modell schiebt die Entscheidungsfrist nicht still.

## Nicht modelliert

@nicht-modelliert 20009644/p15/abs3/satz1: welche Nachweise vorzulegen sind (Aufenthalt von mehr als sechs Monaten in den letzten fünf Jahren; Eingabe).
@nicht-modelliert 20009644/p15/abs10/satz1: Eintragung, wenn die Erfordernisse erfüllt sind (keine Prüfung der Erfordernisse im Modell).
@nicht-modelliert 20009644/p15/abs10/satz2: Beginn der Tätigkeit schon mit Antrag und vollständigen Unterlagen (keine Funktion).
@nicht-modelliert 20009644/p18/abs2/satz2: neuer Stichtag am Tag des Wiederauflebens (den Tag nennt der Aufrufer als Stichtag).
@nicht-modelliert 20009644/p22/abs1a/satz1: die Berufseinstellung selbst (nur der Zeitablauf der Z 1 ist gerechnet).
@nicht-modelliert 20009644/p22/abs1a/s1: Feststellung der Berufseinstellung mit Bescheid (Verfahren).
@nicht-modelliert 20009644/p22/abs1a/z2: Aufforderung der Behörde ohne Mitteilung (Tatsache, nicht gerechnet).

@nicht-modelliert 20009644/p15/abs1a: Vorlage der Personal- und Ausbildungsnachweise (Eingaben; nur Alter und Frist der Nachweise sind modelliert).
@nicht-modelliert 20009644/p15/abs1: Antrag auf dem Formular, Stelle der Einbringung (Verfahren, keine Frist im Modell).
@nicht-modelliert 20009644/p15/abs2: eigenhändige Unterschrift oder elektronische Signatur des Antrags (Form).
@nicht-modelliert 20009644/p15/abs5: Kenntnisse der deutschen Sprache (Eingabe, keine Frist und keine Rechtsfolge im Modell).
@nicht-modelliert 20009644/p15/abs6: Original oder beglaubigte Abschrift der Nachweise (Form).
@nicht-modelliert 20009644/p15/abs7: Abfrage des Zentralen Melderegisters statt Nachweis (Verfahren).
@nicht-modelliert 20009644/p15/abs8: Entfall des Nachweises bei Abfrage innerstaatlicher Register (Verfahren).
@nicht-modelliert 20009644/p15/abs8a: elektronische Übermittlung der Qualifikationsnachweise durch Ausbildungsstätten (Verfahren; kein Ausschlussgrund).
@nicht-modelliert 20009644/p17/abs2: Form der Änderungsmeldung (Eingabe in das Register oder schriftlich).
@nicht-modelliert 20009644/p17/abs3: Mitteilung der Eintragungsänderung durch die Registrierungsbehörde (Verwaltung).
@nicht-modelliert 20009644/p18/abs3: Information des Berufsangehörigen und des Dienstgebers vor Beginn der Toleranzfrist (kein Fristende im Text).
@nicht-modelliert 20009644/p22/abs1: Mitteilung der Berufseinstellung; für diese Mitteilung ist keine Frist gesetzt.
@nicht-modelliert 20009644/p22/abs2: Streichung aus dem Register und Einzug des Berufsausweises (Verwaltung).
@nicht-modelliert 20009644/p24/abs2: Vermerk des Ruhens im Register (Verwaltung).

Weitere Bestimmungen, nicht modelliert:
* § 1 (Geltungsbereich: die drei Berufsgruppen; MMHmG und MusThG sind nicht erfasst), §§ 2 und 3 (Verweisungen, Unionsrecht).
* §§ 4 bis 14 (Registrierungsbehörden, Gesundheit Österreich GmbH, Datenverarbeitung, Geheimhaltung, Beirat). Darin stehen Aufbewahrungsfristen
  (§ 12 Abs 5: spätestens zwei Jahre nach der Übermittlung; § 6 Abs 5: zehn Jahre nach der Streichung). Es sind Datenschutzfristen ohne
  Bezug zur Berufsberechtigung; das Modell rechnet sie nicht. Ebenso die Meldefrist von drei Tagen in § 10 Abs 5.
* § 16 (Versagung der Eintragung durch Bescheid; Verfahren, keine Frist).
* § 19 (Berufsausweis: Inhalt und Ausstellung, keine Frist).
* §§ 20 und 21 (Bescheinigungen für Dienstleistungen im EWR und Europäischer Berufsausweis).
* § 22 Abs 1a Z 2 und der Bescheid nach Satz 2 (Aufforderung ohne Mitteilung): nicht modelliert; `zeitablaufAb` ist nur der frühestmögliche Tag.
* § 23 (Höherqualifizierung in der Pflege: Streichung, keine Frist im Modell).
* § 25 (Streichung bei Entziehung der Berufsberechtigung: das Modell führt keine Entziehung).
* § 26 (Bestandsregistrierung), § 26a (Entscheidungsfrist von sechs Monaten für Anträge, die bis 30. 6. 2019 eingebracht wurden: Übergangsrecht, erledigt).
* § 27 (Bestandsmeldung durch Dienstgeber), § 28 (Geldstrafe bis 3 000 Euro für Verstöße gegen die Geheimhaltung, § 8 Abs 1),
  § 28a (Gebührenbefreiung), § 29 Abs 11 (Übergang für Personen mit partieller Anerkennung in der Pflege im Operationsbereich),
  § 29 im Übrigen nur als Datum (siehe ‚Geltungsbeginn‘), § 30 (Vollziehung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 15, 17, 18, 22, 24 Gesundheitsberuferegister-Gesetz | `ruhtW`, `entscheidungRechtzeitigW`, `nachweisAktuellW`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.GBRG.Registrierung

/-- Fassung der Bestimmungen zu § 15 (Fassung ab 1. 7. 2022, als Untergrenze). -/
def fassung15Ab : Datum := ⟨2022, 7, 1⟩

/-- Fassung der Bestimmungen zu § 17, § 18 und § 24 (Fassung ab 1. 7. 2018). -/
def fassung18Ab : Datum := ⟨2018, 7, 1⟩

/-- @key 20009644/p18/abs1
Der Ablauf der fünf Jahre: fünf Jahre nach dem Stichtag der erstmaligen Eintragung (Lesart: der Jahrestag, siehe Kopf). -/
def gueltigBis (stichtag : Datum) : Datum := stichtag.plusJahre 5

/-- @key 20009644/p18/abs1
Das Ende der Toleranzfrist: Monatsende des dritten Monats nach dem Monat des Ablaufs der Gültigkeit (Lesart, siehe Kopf). -/
def toleranzEnde (stichtag : Datum) : Datum :=
  AustrianLawLean.Grundlagen.Kuendigungstermin.monatsende ((gueltigBis stichtag).plusMonate 3)

/-- @key 20009644/p18/abs1
Beginn des Verlängerungsfensters: drei Monate vor dem Ablauf der Gültigkeit. -/
def verlaengerungAb (stichtag : Datum) : Datum :=
  AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck (gueltigBis stichtag) 3

/-- Beginn des Ablaufs der COVID-19-Hemmung (Lesart, siehe Kopf). -/
def covidBeginn : Datum := ⟨2020, 3, 22⟩

/-- Ende der COVID-19-Hemmung (Lesart, siehe Kopf). -/
def covidEnde : Datum := ⟨2020, 4, 30⟩

/-- Ob das Verlängerungsfenster der Periode ab `stichtag` den Zeitraum der COVID-19-Hemmung berührt. Für Eintragungen ab 1. 7. 2018
liegt das Fenster nach 2023 und berührt die Hemmung nicht; die Schranke greift nur bei einem früheren Stichtag. -/
def covidBerueht (stichtag : Datum) : Bool :=
  Datum.le (verlaengerungAb stichtag) covidEnde && Datum.le covidBeginn (toleranzEnde stichtag)

/-- @key 20009644/p18/abs1
Verlängerung mit Antragstag `antrag` in der Periode ab `stichtag`: Antrag oder Stichtag vor dem 1. 7. 2018 `offen`; im Zeitraum der COVID-19-Hemmung `offen`;
vor dem Fenster `offen`; im Fenster bis zum rechnerischen Ende der Toleranzfrist `ja`, nach dem verschobenen `nein`, dazwischen `offen`. -/
def verlaengerungRechtzeitigW (stichtag antrag : Datum) : Wertung :=
  if Datum.lt antrag fassung18Ab || Datum.lt stichtag fassung18Ab then offen
  else if covidBerueht stichtag then offen
  else if Datum.lt antrag (verlaengerungAb stichtag) then offen
  else rechtzeitigMitOderOhneVerschiebung (toleranzEnde stichtag) antrag

/-- @key 20009644/p18/abs2
Ruhen ohne wirksame Verlängerung am Tag `heute`: bis zum rechnerischen Ende der Toleranzfrist `nein` (noch nicht ruhend), dazwischen
`offen`, danach `ja`. Im Zeitraum der COVID-19-Hemmung `offen`. -/
def ruhtOhneVerlaengerungW (stichtag heute : Datum) : Wertung :=
  if covidBerueht stichtag then offen
  else if Datum.le heute (toleranzEnde stichtag) then nein
  else if Datum.le heute (fristendeAvg33 (toleranzEnde stichtag)) then offen
  else ja

/-- @key 20009644/p18/abs2/satz1
@key 20009644/p24/abs1
Ruhen der Berufsberechtigung am Tag `heute` für die Periode ab `stichtag`. `verlaengertAm` ist der Tag der Antragstellung (`none`: keine,
Eingabe). Eine Antragstellung ab Fensterbeginn bis zum rechnerischen Ende der Toleranzfrist, die bis `heute` vorliegt, ergibt `nein`, bis
die Toleranzfrist der folgenden Periode endet (danach `offen`). Ein zu früher oder zu später Antrag ändert bis zum Ende der Toleranzfrist
nichts (`nein`), danach `offen`. Vor dem 1. 7. 2018 oder vor dem Stichtag `offen`. -/
def ruhtW (stichtag : Datum) (verlaengertAm : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt stichtag fassung18Ab || Datum.lt heute stichtag then offen
  else match verlaengertAm with
    | some v =>
      if Datum.le v heute then
        if Datum.le (verlaengerungAb stichtag) v && Datum.le v (toleranzEnde stichtag) then
          (if Datum.le heute (toleranzEnde (gueltigBis stichtag)) then nein else offen)
        else if Datum.le heute (toleranzEnde stichtag) then ruhtOhneVerlaengerungW stichtag heute
        else offen
      else ruhtOhneVerlaengerungW stichtag heute
    | none => ruhtOhneVerlaengerungW stichtag heute

/-- @key 20009644/p22/abs1a/z1
Der früheste Tag, an dem Z 1 des § 22 Abs 1a feststeht: der Tag nach dem rechnerischen Ablauf von drei Jahren ab dem Ende der
Toleranzfrist. Z 2 (Aufforderung ohne Mitteilung) und der Bescheid sind nicht modelliert; die Berufseinstellung tritt an diesem Tag also
nicht allein ein. -/
def zeitablaufAb (stichtag : Datum) : Datum :=
  ((toleranzEnde stichtag).plusJahre 3).plusTage 1

set_option maxRecDepth 8192 in
/-- Toleranzfrist bis 30. 4. 2025: drei Jahre ohne Verlängerung stehen am 1. 5. 2028 fest. -/
example : zeitablaufAb ⟨2020, 1, 2⟩ = ⟨2028, 5, 1⟩ := by decide +kernel

/-- @key 20009644/p15/abs9
Entscheidung über den Antrag: spätestens drei Monate nach vollständiger Vorlage. Höchstfrist der Behörde, ohne Verschiebung nach dem
Wortlaut; ein Ende am Wochenende zeigt zwischen den Enden `offen`. Vor dem 1. 7. 2022 `offen`. -/
def entscheidungRechtzeitigW (vollstaendig entscheidung : Datum) : Wertung :=
  if Datum.lt vollstaendig fassung15Ab then offen
  else rechtzeitigMitOderOhneVerschiebung (vollstaendig.plusMonate 3) entscheidung

/-- @key 20009644/p15/abs10/satz3
Nachreichen des Qualifikationsnachweises binnen eines Monats nach dem Abschluss der österreichischen Ausbildung. Nur für Personen, die
unmittelbar nach dem Abschluss arbeiten wollen (`unmittelbarNachAbschluss`); sonst `offen` (keine Nachfrist im Text). Der Text nennt
keinen Beginn der Frist: Nach einem Monat ab dem Abschluss ist das Ergebnis deshalb `offen`, nie `nein`; sie könnte erst mit dem Antrag beginnen. -/
def nachreichenRechtzeitigW (unmittelbarNachAbschluss : Bool) (abschluss nachreichung : Datum) : Wertung :=
  if unmittelbarNachAbschluss then
    (if Datum.lt abschluss fassung15Ab then offen
     else match rechtzeitigAvgOderArt5 (abschluss.plusMonate 1) nachreichung with
      | .ja => ja
      | _ => offen)
  else offen

/-- @key 20009644/p17/abs1
Änderungsmeldung binnen eines Monats nach der Änderung. Frist der Person: § 33 Abs 2 AVG oder Art 5 EuFrÜb (`rechtzeitigAvgOderArt5`). -/
def meldungRechtzeitigW (aenderung meldung : Datum) : Wertung :=
  if Datum.lt aenderung fassung18Ab then offen
  else rechtzeitigAvgOderArt5 (aenderung.plusMonate 1) meldung

/-- @key 20009644/p15/abs3
@key 20009644/p15/abs4
Der Nachweis (Strafregister oder ärztliches Zeugnis), ausgestellt am `ausgestellt`, ist zum Zeitpunkt des Antrags am `antrag` nicht
älter als drei Monate. Zwei Zählrichtungen (siehe Kopf): `ja`, wenn beide erfüllt sind; `nein`, wenn beide verletzt sind; sonst `offen`.
Ausstellung nach dem Antrag ist unmöglich: `offen`. Vor dem 1. 7. 2022 `offen`. -/
def nachweisAktuellW (ausgestellt antrag : Datum) : Wertung :=
  if Datum.lt antrag fassung15Ab then offen
  else if Datum.lt antrag ausgestellt then offen
  else
    let rueckwaerts := Datum.le (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck antrag 3) ausgestellt
    let vorwaerts := Datum.le antrag (ausgestellt.plusMonate 3)
    if rueckwaerts && vorwaerts then ja
    else if !rueckwaerts && !vorwaerts then nein
    else offen

/-! ## Beispiele und Sätze -/

/-- Eintragung am 2. 1. 2020: Ablauf am 2. 1. 2025, Toleranzfrist bis 30. 4. 2025. -/
example : toleranzEnde ⟨2020, 1, 2⟩ = ⟨2025, 4, 30⟩ := by decide

/-- Das Verlängerungsfenster beginnt am 2. 10. 2024. -/
example : verlaengerungRechtzeitigW ⟨2020, 1, 2⟩ ⟨2024, 10, 1⟩ = offen := by decide
example : verlaengerungRechtzeitigW ⟨2020, 1, 2⟩ ⟨2025, 3, 15⟩ = ja := by decide
example : verlaengerungRechtzeitigW ⟨2020, 1, 2⟩ ⟨2025, 5, 15⟩ = nein := by decide

/-- Während der Gültigkeit ruht nichts; bis zum Ende der Toleranzfrist (30. 4. 2025) auch nicht; danach ruht die Berufsberechtigung ohne Verlängerung. -/
example : ruhtW ⟨2020, 1, 2⟩ none ⟨2024, 1, 1⟩ = nein := by decide
example : ruhtW ⟨2020, 1, 2⟩ none ⟨2025, 4, 30⟩ = nein := by decide
example : ruhtW ⟨2020, 1, 2⟩ none ⟨2025, 5, 1⟩ = ja := by decide
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 3, 15⟩) ⟨2025, 5, 1⟩ = nein := by decide
/-- Eine Antragstellung am 1. 6. 2025 nach dem Ende: am 1. 5. ruht sie, am 2. 6. ist offen, ob schon verlängert ist. -/
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 6, 1⟩) ⟨2025, 5, 1⟩ = ja := by decide
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 6, 1⟩) ⟨2025, 6, 2⟩ = offen := by decide
/-- Nach der Toleranzfrist der folgenden Periode (30. 4. 2030) sagt die Verlängerung von 2025 nichts mehr. -/
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 3, 15⟩) ⟨2030, 4, 30⟩ = nein := by decide
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 3, 15⟩) ⟨2030, 5, 1⟩ = offen := by decide
/-- Ein Antrag vor dem Fenster (2019) zählt nicht: während der Gültigkeit ruht nichts, danach `offen`. -/
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2019, 1, 1⟩) ⟨2022, 1, 1⟩ = nein := by decide
example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2019, 1, 1⟩) ⟨2025, 5, 1⟩ = offen := by decide
/-- Vor dem Stichtag 1. 7. 2018 gibt das Modell kein Ergebnis zum Ruhen aus. -/
example : ruhtW ⟨2010, 1, 2⟩ none ⟨2017, 1, 1⟩ = offen := by decide

/-- Die Entscheidungsfrist: vollständig am 1. 3. 2027 endet am 1. 6. 2027 (Dienstag, Werktag); am 2. 6. 2027 zu spät. -/
example : entscheidungRechtzeitigW ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = ja := by decide
example : entscheidungRechtzeitigW ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = nein := by decide

/-- Änderung am 14. 1. 2027 (Donnerstag): das Ende fällt auf Sonntag, 14. 2. 2027. Beide Regeln (§ 33 Abs 2 AVG und Art 5 EuFrÜb)
rücken es auf Montag, 15. 2.; dort ist die Meldung noch rechtzeitig, am 16. 2. nicht mehr. -/
example : meldungRechtzeitigW ⟨2027, 1, 14⟩ ⟨2027, 2, 14⟩ = ja := by decide
example : meldungRechtzeitigW ⟨2027, 1, 14⟩ ⟨2027, 2, 15⟩ = ja := by decide
example : meldungRechtzeitigW ⟨2027, 1, 14⟩ ⟨2027, 2, 16⟩ = nein := by decide

/-- Nachreichen nur für den unmittelbaren Berufseinstieg; ein anderer Weg hat keine Nachfrist im Text (`offen`). -/
example : nachreichenRechtzeitigW true ⟨2027, 1, 14⟩ ⟨2027, 2, 14⟩ = ja := by decide
/-- Mehr als einen Monat nach dem Abschluss: `offen`, weil der Text den Beginn der Frist nicht nennt. -/
example : nachreichenRechtzeitigW true ⟨2027, 1, 14⟩ ⟨2027, 2, 16⟩ = offen := by decide
example : nachreichenRechtzeitigW false ⟨2027, 1, 14⟩ ⟨2027, 2, 14⟩ = offen := by decide

/-- Nachweis zum Antrag am 15. 3. 2027: am 15. 12. 2026 ausgestellt `ja`, am 14. 12. 2026 `nein`. Antrag am 31. 5. 2027, Ausstellung am
28. 2. 2027: die Zählrichtungen widersprechen sich (`offen`); am 28. 5. 2027 `ja`; am 27. 2. `nein`. -/
example : nachweisAktuellW ⟨2026, 12, 15⟩ ⟨2027, 3, 15⟩ = ja := by decide
example : nachweisAktuellW ⟨2026, 12, 14⟩ ⟨2027, 3, 15⟩ = nein := by decide
example : nachweisAktuellW ⟨2027, 2, 28⟩ ⟨2027, 5, 31⟩ = offen := by decide
example : nachweisAktuellW ⟨2027, 2, 28⟩ ⟨2027, 5, 28⟩ = ja := by decide
example : nachweisAktuellW ⟨2027, 2, 27⟩ ⟨2027, 5, 31⟩ = nein := by decide
example : nachweisAktuellW ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ = offen := by decide

/-- Ausgewiesen (folgt aus der Definition): Eine Antragstellung ab Fensterbeginn bis zum rechnerischen Ende der Toleranzfrist, die bis
`heute` vorliegt, verhindert das Ruhen, solange `heute` nicht nach der Toleranzfrist der folgenden Periode liegt. -/
theorem gbrg_ruht_nicht_nach_verlaengerung (stichtag heute v : Datum)
    (hs : (Datum.lt stichtag fassung18Ab || Datum.lt heute stichtag) = false)
    (hf : Datum.le (verlaengerungAb stichtag) v = true) (hr : Datum.le v (toleranzEnde stichtag) = true)
    (h : Datum.le v heute = true) (hn : Datum.le heute (toleranzEnde (gueltigBis stichtag)) = true) :
    ruhtW stichtag (some v) heute = nein := by
  simp [ruhtW, hs, hf, hr, h, hn]

example : ruhtW ⟨2020, 1, 2⟩ (some ⟨2025, 3, 15⟩) ⟨2028, 1, 1⟩ = nein :=
  gbrg_ruht_nicht_nach_verlaengerung _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

set_option maxRecDepth 8192 in
/-- Vollständig am 10. 4. 2027: die drei Monate enden am Samstag, 10. 7. 2027. Am Sonntag, 11. 7., zeigt das Modell `offen`, nicht `nein`. -/
theorem gbrg_wochenende_offen : entscheidungRechtzeitigW ⟨2027, 4, 10⟩ ⟨2027, 7, 11⟩ = offen := by decide +kernel

end AustrianLawLean.GBRG.Registrierung
