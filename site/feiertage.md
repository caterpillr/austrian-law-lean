# Feiertage: Welches Gesetz sagt was?

Eine einheitliche Liste ‚aller Feiertage‘ gibt es in Österreich nicht: Jedes Gesetz bestimmt für seinen Zweck, welche Tage zählen
und was daraus folgt. Die bekannten dreizehn gesetzlichen Feiertage stehen im [Arbeitsruhegesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213419/NOR40213419.html) und im
[Feiertagsruhegesetz 1957](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213432/NOR40213432.html). Der Karfreitag und der 24. Dezember gehören nicht dazu; für manche
Fristen und für die Schule zählen sie trotzdem, der 24. Dezember auch für die Geschäfte.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 24. Dezember 2026. Verbindlich ist nur der kundgemachte Text. Kollektivverträge,
Betriebsvereinbarungen und Verordnungen können mehr vorsehen.
</div>

## Wie bestimmt das Gesetz die Tage?

| Feiertag | bestimmt durch | 2027 |
|---|---|---|
| Neujahr | festes Datum | 1. Jänner |
| Heilige Drei Könige | festes Datum | 6. Jänner |
| Ostermontag | Ostern + 1 Tag | 29. März |
| Staatsfeiertag | festes Datum | 1. Mai |
| Christi Himmelfahrt | Ostern + 39 Tage | 6. Mai |
| Pfingstmontag | Ostern + 50 Tage | 17. Mai |
| Fronleichnam | Ostern + 60 Tage | 27. Mai |
| Mariä Himmelfahrt | festes Datum | 15. August |
| Nationalfeiertag | festes Datum | 26. Oktober |
| Allerheiligen | festes Datum | 1. November |
| Mariä Empfängnis | festes Datum | 8. Dezember |
| Weihnachten | festes Datum | 25. Dezember |
| Stephanstag | festes Datum | 26. Dezember |

Wann Ostern ist, erklären die Gesetze nicht ([Rechnung im Modell](AustrianLawLean/ARG/Feiertage.lean)). Fällt ein Feiertag auf einen
Sonntag, gibt es keinen Ersatztag ([§ 7 Abs 7 Arbeitsruhegesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213419/NOR40213419.html)). Den 26. Oktober
erklärt seit 1967 ein eigenes Gesetz zum [Nationalfeiertag](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12006733/NOR12006733.html).

Ob am Feiertag gearbeitet werden darf, hängt von der Branche ab (Arbeitsruhegesetz-Verordnung); [Beispiele](fragen/sonntagsarbeit-je-branche.html).

## Die umstrittenen Tage

In den mittleren Spalten geht es darum, ob ein Fristende weiterrückt.

| Tag | Arbeit frei | Schule frei | Behörde | Prozess | Wechsel, Scheck | Vertrag | Geschäfte |
|---|---|---|---|---|---|---|---|
| Karfreitag | nein | ja | ja | ja | ja | offen | kein Feiertag |
| Samstag | nein | je Schule | ja | ja | ja | je Regel | – |
| 24. Dezember | nein | ja | ja | nein¹ | ja | nein | bis 14 Uhr |
| 31. Dezember | nein | ja | nein | nein¹ | nein | nein | bis 17 Uhr |
| 8. Dezember | ja | ja | ja | ja | ja | ja | nur mit Verordnung |
| Landespatron | nein | ja | nicht genannt | nein | nein | nicht genannt | kein Feiertag |

¹ **Rechtsmittelfristen** im Zivilprozess (etwa Berufung) ruhen vom 24. Dezember bis 6. Jänner ([§ 222 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124564/NOR40124564.html)):
Eine Berufungsfrist, die am 24. Dezember 2026 abliefe, endet erst am 7. Jänner 2027, eine zum 31. erst am 14. Jänner. Ausnahmen
gibt es etwa bei Versäumungsurteilen. Im Außerstreitverfahren ruht nichts ([§ 23 AußStrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124990/NOR40124990.html)).
([Vergleich](AustrianLawLean/FeiertagsruheG/Vergleich.lean))

‚Arbeit frei‘ meint den Feiertag nach dem Arbeitsruhegesetz, den allein auch das
[Öffnungszeitengesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40090391/NOR40090391.html) kennt. ‚Vertrag‘: Fristen aus Verträgen ohne andere Vereinbarung; ‚je Regel‘ heißt
nach dem ABGB nein, nach dem Europäischen Fristenübereinkommen ja. ‚–‘: hier nicht behandelt.

Am 24. und 31. Dezember gelten eigene Uhrzeiten ([§ 6](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40090395/NOR40090395.html)): Süßwaren und Blumen am 24. bis 18 Uhr (Christbäume bis 20 Uhr), am 31.
bis 20 Uhr, Lebensmittel dann bis 18 Uhr. Am 8. Dezember darf Personal werktags arbeiten und kann ablehnen
([§ 13a Arbeitsruhegesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40042425/NOR40042425.html)). Offen halten erlaubt das Öffnungszeitengesetz aber nicht selbst: Es braucht eine
Verordnung des Landeshauptmanns ([§ 5](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40090394/NOR40090394.html)).

## Bund

### Arbeit

- **Arbeitsruhegesetz:** Feiertage sind 1. und 6. Jänner, Ostermontag, 1. Mai, Christi Himmelfahrt, Pfingstmontag, Fronleichnam,
  15. August, 26. Oktober, 1. November, 8. Dezember, 25. und 26. Dezember ([§ 7 Abs 2](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213419/NOR40213419.html)). Es gibt mindestens
  24 Stunden Ruhe und das Entgelt läuft weiter; wer trotzdem arbeitet, bekommt zusätzlich das Entgelt für die Arbeit, außer bei Zeitausgleich
  ([§ 9](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40243257/NOR40243257.html)). ([Modell](AustrianLawLean/ARG/Feiertage.lean))
- **Feiertagsruhegesetz 1957:** dieselben dreizehn Tage ([§ 1](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213432/NOR40213432.html)). Es gilt auch für öffentlich Bedienstete nach
  Bundesrecht, etwa Landeslehrpersonen; auch sie haben den persönlichen Feiertag. ([Modell](AustrianLawLean/FeiertagsruheG/Feiertage.lean))
- **Persönlicher Feiertag:** Einmal im Urlaubsjahr legen Sie einen Urlaubstag selbst fest, spätestens drei Monate vorher
  schriftlich (seit 2019). Zu spät heißt: Es gelten die allgemeinen Urlaubsregeln. Arbeiten Sie auf Ersuchen doch, behalten Sie den Urlaubstag und bekommen das doppelte Entgelt
  ([§ 7a Arbeitsruhegesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213425/NOR40213425.html)). ([Modell](AustrianLawLean/FeiertagsruheG/Feiertage.lean))
- **Karfreitag:** Bis 2019 war er nur für Angehörige bestimmter Kirchen frei; der EU-Gerichtshof sah darin eine Benachteiligung der
  anderen ([C-193/17](https://eur-lex.europa.eu/legal-content/DE/TXT/?uri=CELEX:62017CJ0193)). Solche Sonderregeln in
  Kollektivverträgen oder Betriebsvereinbarungen sind unwirksam ([§ 33a Abs 28](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40269392/NOR40269392.html)).
- **Jugendliche:** an Sonn- und Feiertagen grundsätzlich keine Arbeit, Ausnahmen etwa im Gastgewerbe und in der Krankenpflege
  ([§ 18 KJBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12103108/NOR12103108.html)); am 8. Dezember kann ein Kollektivvertrag Arbeit im Handel zulassen ([§ 18a](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40122535/NOR40122535.html)).
- **Werdende und stillende Mütter:** an Sonn- und Feiertagen grundsätzlich keine Arbeit ([§ 7 Mutterschutzgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40196035/NOR40196035.html)).
- **Hausangestellte:** an Feiertagen höchstens 6 Stunden ([§ 6 Hausgehilfen- und Hausangestelltengesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12094859/NOR12094859.html)).
- **Bäckereien:** eigene Regeln mit denselben dreizehn Tagen und dem persönlichen Feiertag
  ([§ 14](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213433/NOR40213433.html), [§ 14a](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40213434/NOR40213434.html) Bäckereiarbeiter/innengesetz 1996).
- **Heimarbeit:** Feiertagsentgelt als Zuschlag von 4 %; für Angehörige der Evangelischen Kirchen, Altkatholiken und
  Evangelisch-Methodisten 4 1/3 % ([§ 18 Heimarbeitsgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108516/NOR40108516.html)). ([Modell](AustrianLawLean/HeimarbG/Entgelt.lean))
- **Land- und Forstwirtschaft:** dreizehn Feiertage, dazu in manchen Bundesländern weitere Tage (in Salzburg, Tirol und Wien keine)
  ([§ 163 Landarbeitsgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40232782/NOR40232782.html)). ([Modell](AustrianLawLean/LAG/Ruhezeit.lean))

### Schule und Dienst

- **Bundesschulen:** schulfrei sind Sonntage, gesetzliche Feiertage, Allerseelen, der Tag des Landespatrons, ein arbeitsfreier
  Landesfeiertag sowie die Weihnachts-, Semester-, Oster-, Pfingst-, Herbst- und Hauptferien; Samstage je nach Schulart
  ([§ 2 Schulzeitgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40244978/NOR40244978.html)). ([Vergleich](AustrianLawLean/FeiertagsruheG/Vergleich.lean))
- **Bundesbedienstete:** Sonntage, gesetzliche Feiertage und Samstage sind dienstfrei zu halten, soweit nicht zwingende Interessen
  entgegenstehen ([§ 48 Abs 2a BDG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274164/NOR40274164.html), für Vertragsbedienstete [§ 20 VBG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40212490/NOR40212490.html)).
- **Landeslehrpersonen:** 24. und 31. Dezember und der Karfreitag sind als dienstfreie Tage zu berücksichtigen ([§ 43 LDG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40277180/NOR40277180.html)).

### Fristen und Gerichte

- **Verwaltungsverfahren:** Endet eine Frist an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, gilt der nächste
  Tag, der keiner davon ist ([§ 33 Abs 2 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254631/NOR40254631.html)). ([Modell](AustrianLawLean/Grundlagen/Fristende.lean))
- **Abgaben:** dieselben Tage für Fristen ([§ 108 Abs 3](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12043881/NOR12043881.html)) und Fälligkeit
  ([§ 210 Abs 3 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40013957/NOR40013957.html)).
- **Zivilprozess:** Fristende rückt an Samstag, Sonntag, Feiertag und Karfreitag, nicht am 24. Dezember
  ([§ 126 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138482/NOR40138482.html)); Rechtsmittelfristen sind rund um Weihnachten aber gehemmt (siehe oben). Verhandlungen finden an Samstagen, Sonntagen und Feiertagen nicht statt
  ([§ 221](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40125514/NOR40125514.html), [Modell](AustrianLawLean/ZPO/Feiertagsruhe221.lean)).
- **Zustellung und Exekution:** An Samstagen, Sonn- und Feiertagen wird außerhalb der Post nur mit gerichtlicher Erlaubnis
  zugestellt ([§ 100 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020233/NOR12020233.html)) und nur in dringenden Fällen oder nach erfolglosem Versuch vollstreckt
  ([§ 30 EO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40041557/NOR40041557.html)). Welche Feiertage gemeint sind, sagt die
  [Geschäftsordnung der Gerichte](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40159490/NOR40159490.html): die des Feiertagsruhegesetzes.
- **Strafprozess:** Fristende rückt an Samstag, Sonntag, Feiertag und Karfreitag
  ([§ 84 Abs 1 Z 5 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124598/NOR40124598.html)).
- **Privatrecht:** Fällt der letzte Tag für eine Erklärung oder Leistung auf einen Sonntag oder anerkannten Feiertag, gilt der nächste
  Werktag, wenn nichts anderes vereinbart ist ([§ 903 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12018627/NOR12018627.html)). Für manche Fristen gilt zusätzlich das Europäische
  Fristenübereinkommen mit dem Samstag; ob der Karfreitag dort noch zählt, ist offen. ([Modell](AustrianLawLean/Grundlagen/Fristende.lean))
- **Wechsel und Scheck:** Samstage, Karfreitag und 24. Dezember stehen den Feiertagen gleich
  ([Art 72 Wechselgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12025884/NOR12025884.html), [Art 55 Scheckgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12025970/NOR12025970.html)).
- **Nationalratswahl:** Fristen verschieben sich nicht ([§ 123 Nationalrats-Wahlordnung](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40137000/NOR40137000.html)).
- **Strafende:** Endet die Strafe am Karfreitag, am 2. November (wenn Freitag), am 24. oder 31. Dezember, wird am letzten
  Amtstag davor entlassen ([§ 148 Abs 2 Strafvollzugsgesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40269742/NOR40269742.html)).

### Geschäfte, Verkehr und Rundfunk

- **Lastwagen:** Fahrverbot für schwere Lastwagen samstags von 15 bis 24 Uhr und an Sonn- und Feiertagen von 0 bis 22 Uhr,
  mit Ausnahmen ([§ 42 StVO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40276972/NOR40276972.html)).
- **Werbung im ORF:** keine Werbesendezeiten am Karfreitag, 1. November und 24. Dezember
  ([§ 14 Abs 3 ORF-Gesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40271864/NOR40271864.html)).

### Kirchen und Religionsgesellschaften

Diese Regeln geben keinen allgemeinen freien Tag.

- **Katholische Kirche:** Die Republik anerkennt Sonntage, Neujahr, 6. Jänner, Christi Himmelfahrt, Fronleichnam, 29. Juni,
  15. August, 1. November, 8. und 25. Dezember als Feiertage ([Art IX Konkordat](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40040755/NOR40040755.html)). Der 29. Juni ist kein Feiertag
  nach dem Arbeitsruhegesetz.
- **Israelitische Religionsgesellschaft:** Schabbat und jüdische Feiertage stehen unter dem Schutz des Staates; in der Nähe von
  Synagogen sind vermeidbarer Lärm, der die Feier stören könnte, sowie öffentliche Versammlungen, Auf- und Umzüge untersagt ([§ 10 Israelitengesetz](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138607/NOR40138607.html)).
- **Islam:** Freitagsgebet, Ramadanfest, Opferfest und Aschura sind ebenso geschützt ([§ 13 Islamgesetz 2015](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40169814/NOR40169814.html)).

## Bundesländer

Nur die Niederösterreichische [Landesverfassung](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40000235/LNO40000235.html)
nennt ausdrücklich einen Landesfeiertag (15. November, Heiliger Leopold). Arbeitsfrei macht das niemanden; was der Tag bewirkt, steht
im Schul-, Dienst- oder Landarbeitsrecht.

### Schulfreie Landestage an Pflichtschulen

| Land | Tag | Gesetz | Weiterer Feiertag in der Landarbeit |
|---|---|---|---|
| Burgenland | 11. November | [§ 48 Pflichtschulgesetz 1995](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40024839/LBG40024839.html) | 11. November |
| Kärnten | 19. März und 10. Oktober | [§ 74 Schulgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40016992/LKT40016992.html) | 19. März und 10. Oktober |
| Niederösterreich | 15. November | [§ 83 Pflichtschulgesetz 2018](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40062503/LNO40062503.html) | 15. November |
| Oberösterreich | 4. Mai | [§ 2 Schulzeitgesetz 1976](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LOO40023614/LOO40023614.html) | 29. Juni |
| Salzburg | 24. September | [§ 2 Schulzeit-Ausführungsgesetz 2018](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40025996/LSB40025996.html) | keiner |
| Steiermark | 19. März | [§ 2 Schulzeit-Ausführungsgesetz 1999](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40029542/LST40029542.html) | 19. März und 29. Juni |
| Tirol | 19. März | [§ 110 Schulorganisationsgesetz 1991](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LTI40047584/LTI40047584.html) | keiner |
| Vorarlberg | 19. März | [§ 3 Pflichtschulzeitgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40042855/LVB40042855.html) | Fest des örtlichen Kirchenpatrons |
| Wien | 15. November | [§ 56 Schulgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40015345/LWI40015345.html) | keiner |

Salzburg: auch der 25. September ist frei, wenn er auf einen Samstag fällt. Die Schultage sind im
[Vergleich](AustrianLawLean/FeiertagsruheG/Vergleich.lean) abgebildet, die Landarbeit in der
[Ruhezeit der Landarbeit](AustrianLawLean/LAG/Ruhezeit.lean).

### Öffentlicher Dienst

- **Burgenland:** Für Bedienstete nach dem Landesbedienstetengesetz 2020 zählen auch Karfreitag und 11. November als Feiertag
  ([§ 11 Landesbedienstetengesetz 2020](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40021758/LBG40021758.html)); für Gemeindebedienstete im neuen Schema zusätzlich 24. und
  31. Dezember ([§ 133b Gemeindebedienstetengesetz 2014](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG40023300/LBG40023300.html)).
- **Niederösterreich:** Für Landes- und Gemeindebedienstete ist der 15. November Feiertag; am 24. und 31. Dezember wird nur gearbeitet,
  wenn es nötig ist, am Karfreitag und Allerseelentag vier Stunden; Evangelische haben am Reformationsfest frei
  ([§ 33 Landes-Bedienstetengesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40070818/LNO40070818.html); Gemeinden: [§ 4b](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40072029/LNO40072029.html), [§ 26](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40071886/LNO40071886.html);
  ältere Dienstrechte: [§ 30a DPL](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40071086/LNO40071086.html), [§ 14a LVBG](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40071248/LNO40071248.html), [§ 32a GBDO](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40071553/LNO40071553.html)).
- **Salzburg:** Betreuungspersonal in Gemeinde-Kindereinrichtungen hat vom 24. Dezember bis 6. Jänner und am Karfreitag frei
  ([§ 38a Gemeinde-Vertragsbedienstetengesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40031447/LSB40031447.html)).
- **Vorarlberg:** Für Betreuungspersonal in Gemeinden sind unter anderem 19. März, die Weihnachts- und die Osterferien
  dienstfrei ([§ 84 Gemeindeangestelltengesetz 2005](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LVB40044277/LVB40044277.html)).
- **Steiermark:** Lehrpersonen der Musikschulen müssen am 19. März und am Allerseelentag keinen Dienst leisten
  ([§ 11 Musiklehrergesetz 2014](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LST40027360/LST40027360.html)).
- **Kärnten, Oberösterreich, Tirol, Wien:** Wir haben keine eigene Regel im Dienstrecht gefunden.

### Veranstaltungen

- **Burgenland:** Am Karfreitag und 24. Dezember sind Veranstaltungen verboten, die den Charakter des Tages stören oder
  religiöse Gefühle verletzen ([§ 16 Veranstaltungsgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LBG12005145/LBG12005145.html)).
- **Kärnten:** Am 24. Dezember sind Veranstaltungen verboten, am Karsamstag dürfen sie erst ab 14 Uhr beginnen; am Karfreitag
  sind öffentlich wahrnehmbare störende Veranstaltungen verboten ([§ 8 Veranstaltungsgesetz 2010](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LKT40020972/LKT40020972.html)).
- **Niederösterreich:** störende Veranstaltungen am Karfreitag und 24. Dezember verboten
  ([§ 2 Veranstaltungsgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LNO40005244/LNO40005244.html)).
- **Salzburg:** ebenso am Karfreitag und 24. Dezember ([§ 23 Veranstaltungsgesetz](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LSB40030567/LSB40030567.html)).
- **Oberösterreich, Steiermark, Tirol, Vorarlberg, Wien:** Wir haben kein solches Verbot für diese Tage gefunden.

## Was die Seite nicht zeigt

Sie ist kein Kalender. Nicht behandelt sind Kollektivverträge, Öffnungszeitenverordnungen der Länder, Feiertage anderer
Kirchen außerhalb der genannten Gesetze und Universitäten.
