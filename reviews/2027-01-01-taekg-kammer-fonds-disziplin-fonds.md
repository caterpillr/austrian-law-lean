# Review: TÄKG Wohlfahrtseinrichtungen (§§ 45 bis 59), zweite Hälfte

Keine Rechtsauskunft. Siehe README.

Gegenstand: `AustrianLawLean/TAeKG/Fonds.lean`, die Fondsfragen in `AustrianLawLean/Fragen/Tieraerztekammer.lean`, Stichproben im
Prüfblatt. Grundlage: Gesetzestext in der am 31. Dezember 2026 geltenden Fassung. Die eigenen Antworten wurden vor dem Lesen des
Moduls gebildet; das erste Review wurde nicht gelesen. Die genannten Ergebnisse sind mit `#eval` am Modell nachgerechnet.

## Fondsfragen

`frage_tk_29_tage`, `frage_tk_zwoelf_monate`, `frage_tk_jahrgang_1964` und `frage_tk_notstand` stimmen im Ergebnis mit der eigenen
Lösung überein. Zur Notstandsfrage siehe Fund 10.

## Klasse 1: falsches Ergebnis

### 1. `unmittelbarBeimKuratorium`: eine spätere Vorlage macht frühere Stichtage `offen`

§ 58 Abs 2: „Erfolgt die Vorlage nicht innerhalb dieser Frist, kann der Antrag unmittelbar beim Kuratorium gestellt werden.“
Bei `vorgelegtAm = some v` mit verspätetem `v` wird `tag` nicht gelesen. Einbringung 1. 3. 2027, Vorlage 1. 7. 2027:

* Stichtag 1. 4. 2027: `offen`. Die Frist läuft noch, richtig ist `nein` (so auch das Modell mit `none`).
* Stichtag 15. 6. 2027: `offen`. Die Frist ist abgelaufen und noch nicht vorgelegt, richtig ist `ja` (so auch mit `none`).

Offen ist nur der Fall `tag` ab `v`. Vorschlag: für `tag` vor `v` wie `none` rechnen, dazu beide Beispiele.

### 2. `vorzeitigBerechtigt`: die vorzeitige Unterstützung endet scheinbar mit dem Regelalter

§ 50 Abs 3 Satz 3: „Eine Erhöhung dieses Hundertsatzes nach Erreichung des in Abs. 1 bzw. Abs. 2 festgelegten Alters erfolgt
nicht.“ Die 50 vH laufen also weiter. Mann, geboren am 1. 1. 1967, Pension gewährt am 1. 1. 2027: am 1. 1. 2027 `some true`, am
1. 1. 2032 `some false`, und `altersanspruch` gibt dort `some true`. Wer beides liest, schließt auf die volle Altersunterstützung.
Das Beispiel mit Stichtag 2032 schreibt dieses Ergebnis fest. Der Doc-Kommentar von `altersanspruch` nennt die fehlende
Verknüpfung, die Funktionen antworten trotzdem falsch. Vorschlag: nach dem Regelalter bei früher gewährter Pension weiter
„vorzeitig (50 vH)“ ausgeben (eigener Ausgang) oder mindestens `none`.

## Klasse 2: zu weite Aussage, fehlende Bedingung, still entschiedene Lesart

### 3. `vorzeitigBerechtigt` ohne Beitragsmonate

§ 50 Abs 7: unter 13 Beitragsmonaten „kein Anspruch auf Kapitalabfindung oder aliquote Altersunterstützung“; § 45 Abs 5 verlangt
durch Beiträge erworbene Ansprüche. Die Funktion hat weder Beitragsmonate noch Fondszugehörigkeit und sagt für eine Person mit
0 oder 12 Monaten `some true`, während `altersleistung … 12 …` `.kein` ergibt.

### 4. `altersleistung`: `nachgezahlt` schlägt alles

`altersleistung 53000 0 360 true = some (.voll 53000)`. § 49 Abs 3 Satz 1 stellt Mindestbeitragsmonate oder Nachzahlung
nebeneinander, § 50 Abs 7 Satz 1 vermindert aber den Anspruch, wenn „weniger als die Mindestbeitragsmonate geleistet“ sind. Wer
die Eintrittslücke nachzahlt und nach wenigen Jahren ausscheidet, bekommt im Modell die volle Leistung. Diese Lesart steht nicht
unter den Annahmen und hat keine Gegenlesart (`offen`). Auch `nachzahlungZulaessig` (Eintritt nach 55: keine Nachzahlung) ist
nicht verknüpft.

### 5. `ausschluss`: Altrückstände der Leistungsbezieher und § 46 Abs 2 letzter Satz

§ 49 Abs 2 befreit „für diesen Zeitraum“. Die Funktion gibt bei laufendem Bezug für jeden Rückstand `nein`, auch für einen aus
der Zeit vor dem Bezug; das Argument `rueckstand` trägt keinen Zeitraum, und der Doc-Kommentar („Bezugszeit“) wird durch keine
Eingabe erzwungen. Außerdem fehlt „Abs. 5 gilt sinngemäß“ (Zweijahresgrenze) ganz, ohne `@nicht-modelliert`, obwohl
`@key 20007942/p46/abs2` den ganzen Absatz beansprucht.

### 6. § 46 Abs 6 und § 59 Abs 2: der Notstandsfonds fehlt

§ 46 Abs 6 nennt „Sterbekasse und … Notstandsfonds“, § 59 Abs 2 sagt, für den Rest des Jahres „können Anträge … aus dem
Notstandsfonds gestellt werden“. `nachAustritt` behandelt nur die Sterbekasse, `notstandsbeitrag` nur den Beitrag. Dieselbe
Spannung wie bei der Sterbekasse besteht beim Notstandsfonds, steht aber weder in `## Spannungen` noch im Modell, und beide
Absätze sind als abgedeckt markiert.

### 7. § 56 Abs 1: nur Satz 1 ist gerechnet

`@key 20007942/p56/abs1` steht an `halbjahresbeitrag` (6 Euro je Sterbefall). Die 24 Beiträge im Kalenderjahr, die Abrechnung
im Folgejahr und die Beitragspflicht für den Rest des Austrittsjahres fehlen und sind nicht als nicht modelliert genannt.

### 8. § 48 Abs 1 Z 4 ist keine bloße Aufzählung

Ansprüche ehemaliger Mitglieder bestehen nur, „sofern … keine einmalige Abfindung … erfolgt ist“. Das ist eine Rechtsfolge.
`altersleistung` hat keine Eingabe dafür: nach erfolgter Abfindung (13 bis 119 Monate) gibt das Modell weiter einen Anspruch. Im
Prüfblatt steht § 48 als „no effect: Katalog“, im Modulkopf als nicht modellierter Leistungskatalog.

### 9. § 53 und die Entbindung: still entschiedene Zählweisen

* `beruecksichtigteTage 59 0 false = 59`. Ob nach „Weniger als 30 Tage … bleiben unberücksichtigt“ ein Rest über volle 30 Tage
  zählt (Höchstdauer „zwölfmal 30 Tage“), ist nicht als Annahme genannt.
* Gemischte Zeiten: `beruecksichtigteTage 28 336 true = 0`, aber `beruecksichtigteTage 30 336 false = 24`. `verbraucht` mischt
  Tage beider Einheiten; dass der Kurdeckel von 336 auch durch gewöhnliche Tage verbraucht wird, sagt der Text nicht.
* `entbindungsfenster ⟨2027, 4, 29⟩ ⟨2027, 2, 28⟩ = false` (auch für Entbindung am 30. 4.). Die Funktion rechnet vorwärts vom
  Stichtag. Rückwärts von der Entbindung mit Monatsende ist der 28. 2. der Tag zwei Monate davor. Die Grenze gehört auf
  `offen` oder als Lesart benannt.

### 10. Notstandsfrage: „Mitglied der Tierärztekammer“

§ 57 erfasst nur ordentliche Mitglieder. Die Antwort „Der Fonds kann helfen“ gilt für ein außerordentliches Mitglied nicht (der
Theoremwert `berechtigtenKreis = true` setzt das still voraus). Vorschlag: in der Frage „ordentliches Mitglied“.

## Klasse 3: Qualität

11. **Verweis in § 48 Abs 1 Z 4:** Der Text nennt „einmalige Abfindung (§ 50 Abs. 6)“. § 50 Abs 6 regelt die Zusatzleistung, die
    Abfindung steht in Abs 7. Kandidat für Issue und `site/fehler/` (AGENTS 8a), nach Prüfung der Fassungsgeschichte.
12. **`neuerAnspruchMoeglich` gegen `beruecksichtigteTage`:** für dieselbe Person nach Ausschöpfung im 36-Monats-Zeitraum
    `neuerAnspruchMoeglich true 12 = true`, aber `beruecksichtigteTage 30 360 false = 0`. Der Name sagt mehr als Satz 1 allein.
13. **Prüfblatt, §§ 41 bis 44 „no effect: Organisation und Mittel“:** § 42 Abs 3 ordnet für die Verfahren des Kuratoriums das
    AVG an. Das ist für die Fristen der §§ 45 und 46 erheblich (Verschiebung, Postlauf nach § 33 Abs 3 AVG) und gehört in
    Annahme (2); bei `leistungsbeginn` ist auch nicht gesagt, ob `antrag` der Tag der Postaufgabe oder des Einlangens ist. Die
    anderen Stichproben: § 17 ohne Befund, § 48 siehe Fund 8.
14. **Geltungsbeginn:** Nur `regelalter` und was darauf aufbaut gibt vor dem 15. 8. 2012 `none`; die Fristfunktionen rechnen
    auch frühere Tage, obwohl der Kopf sagt, Altfälle würden nicht gerechnet.

## Nachgeprüft ohne Befund

`judikatur "TierärztekammerG 2012" --gericht Lvwg`: 12 Treffer wie im Prüfblatt (10 angezeigt, darunter LVwG-AV-565/001-2020 zu
§ 45 Abs 4 und LVwG-AV-1464/001-2019 zu § 58). Die Volltexte wurden nicht erneut gelesen. Die Altersgrenzen der Tabelle,
Monatserste nach § 45 Abs 7, die Anteile des § 52 Abs 4, die Reihenfolge des § 55 und die Rundung des § 50 Abs 7 stimmen mit der
eigenen Lösung überein.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Bei später Vorlage zählt jetzt auch der Tag der unmittelbaren Stellung: innerhalb der Frist `nein`, nach der Frist vor der Vorlage `ja`, danach `offen`. |
| 2 | Vorzeitige Unterstützung bleibt nach dem Regelalter `ja`; maßgeblich ist das Alter bei Gewährung. Beispiel berichtigt. |
| 3 | Eingaben `beitragsmonate` und `nachgezahlt`; unter 13 Monaten `nein` bzw. `none`. |
| 4 | Weniger als 13 Monate trotz Nachzahlung: `none`; Docstring verweist auf `nachzahlungZulaessig` als Voraussetzung. |
| 5 | Eingabe `rueckstandVonDavor` (`offen`); `@key` nur noch Satz 1, Satz 2 (mit dem Verweis auf Abs 5) als nicht modelliert begründet. |
| 6 | `notstandsantragNachAustritt` und Wortlautfrage ergänzt. |
| 7 | `sterbekassenAbrechnung` (24 Beiträge) und `beitragNachEnde` ergänzt. |
| 8 | `anspruchEhemaliger`; Prüfblatt berichtigt. |
| 9 | Zählweise des § 53 Abs 3 als Annahme 9; `entbindungsfenster` gibt am Monatsende `offen`, wo die Zählrichtungen abweichen. |
| 10 | Frage nennt das ordentliche Mitglied. |
| 11 | Als Wortlautfrage im Kopf festgehalten; kein Eintrag unter `site/fehler/` (braucht ein Issue). |
| 12 | Docstring: `true` heißt nur, dass Satz 1 nicht entgegensteht. |
| 13 | Prüfblatt: § 42 eigene Zeile; Annahme 10 zum maßgeblichen Antragstag. |
| 14 | Fristen mit Beginn vor dem 15. August 2012 geben `offen` bzw. `none`. |
