# Review: Vorarlberger Schulerhaltungsgesetz, Schulerhaltungsbeiträge (§§ 20 bis 22)

Geprüft: `VlbgSchulerhaltungsG/Beitraege.lean`, `VlbgSchulerhaltungsG/Verfahren.lean`, `Fragen/VlbgSchulerhaltung.lean`,
der Befund in `site/beitraege/befunde/`, das Prüfblatt. Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst
Gesetz, Fragen und Signaturen mit eigenen Antworten, dann der Code. Keine Rechtsauskunft.

Klassen: 1 = falsches Ergebnis für eine Person, 2 = falsche Behauptung in Kopf oder Kommentar, 3 = Formulierung oder Kleines.

## Funde

### 1. Klasse 1: `investitionsanteil` liefert „null Euro“, wo das Modell nicht rechnen darf

Gibt `rateFaellt` `nein`, antwortet `investitionsanteil` mit `some ⟨0, 1⟩`, ohne Vereinbarung, Erhalter und Abrechnungsjahr
anzusehen. Nachgerechnet (jeweils Entstehung 2010, Abrechnung sonst wie `muster`):

* rechtsgültige schriftliche Vereinbarung (`vereinbarung := .schriftlich .ja`): `some ⟨0, 1⟩`. Nach § 20 Abs 7 ist die
  Vereinbarung maßgebend; sie kann die Investition über mehr als 15 Jahre verteilen. Die Gemeinde läse „nichts zu zahlen“.
* Schule des Landes (`erhalter := .land`): `some ⟨0, 1⟩`, obwohl der Kopf sagt, für solche Schulen rechne das Modell keinen
  Anteil (`none`).
* Ebenso für Abrechnungsjahre vor 2019 (im Kopf: nicht gelesen).

Das widerspricht auch `betriebsanteil` für dieselbe Gemeinde (`none`), dem Docstring von `kopfquote` und dem Befund im Kopf
(bei Vereinbarung rechnet §§ 21 und 22 nicht).

**Vorschlag:** vor `rateFaellt` dieselben Sperren wie in `kopfquote`: `a.jahr < 2019`, `a.erhalter == .land` oder
`nachGesetz a.vereinbarung != .ja` ergeben `none`. Je ein Beispiel mit Entstehung 2010.

### 2. Klasse 2: „jede Funktion nimmt die Vereinbarung als Eingabe“ stimmt nicht

Kopf von `Verfahren.lean`. Nur `anspruchVerfallen` und `faellig` haben die Vereinbarung. `bekanntgabeRechtzeitig`,
`einwendungenRechtzeitig` und `antragMoeglich` haben sie nicht und antworten auch dort mit `ja` oder `nein`, wo nach § 20
Abs 7 die Vereinbarung maßgebend ist.

**Vorschlag:** Satz ändern („`anspruchVerfallen` und `faellig` nehmen die Vereinbarung als Eingabe; die übrigen Funktionen
setzen voraus, dass keine rechtsgültige Vereinbarung besteht“) und das in den drei Docstrings sagen.

### 3. Klasse 2: Dem Rechtssatz wird eine „Zahlungspraxis“ zugeschrieben

`Beitraege.lean`, erster Befund: „Nach dem Rechtssatz des LVwG genügt eine jahrelange Zahlungspraxis ohne ausdrückliche
Zustimmung nicht.“ Der Rechtssatz (LVwG-339-1/2020-R9, Zitat im Kopf wortgleich geprüft) spricht von der behördlich
„gelebten Praxis“ des Nichterteilens, nicht von Zahlungen. Dass auch eine frühere Zahlung der Gemeinde nichts ändert, steht
in der Begründung des Erkenntnisses (Punkt 7).

**Vorschlag:** „Nach dem Rechtssatz genügt eine behördliche Praxis ohne ausdrückliche Zustimmung nicht; nach der Begründung
(Punkt 7) ändert auch eine frühere Zahlung der Gemeinde daran nichts.“ Im Befund der Webseite ergänzen, dass die Revision
zugelassen wurde und eine Entscheidung des VwGH nicht gefunden ist.

### 4. Klasse 2: § 33 ist nicht „ohne Wirkung“; AVG als offene Lesart

Das Prüfblatt führt § 33 als ohne Wirkung und wendet §§ 32, 33 AVG nicht an, weil die Fristen gegenüber dem Schulerhalter
laufen; der Kopf von `Verfahren.lean` sagt „beim Schulerhalter, nicht bei einer Behörde“. § 33 nimmt aber gerade die Aufgaben
des Schulerhalters nach § 22 vom eigenen Wirkungsbereich aus. Das spricht dafür, dass er dabei hoheitlich handeln könnte (dazu
passt der Rückstandsausweis und die Eintreibung im Verwaltungsweg, § 22 Abs 5). Dann wären Wochenende am Fristende und
Postlauf nach dem AVG zu beurteilen: Eine am 15. März 2027 aufgegebene, später einlangende Einwendung wäre rechtzeitig. Wer
als `tag` den Tag des Einlangens eingibt, bekäme dafür `nein`. Die Antwort auf die Frage (Einwendungen erst am 16. März)
bleibt richtig.

**Vorschlag:** die Behauptung „nicht bei einer Behörde“ durch eine offene Lesart ersetzen (AVG anwendbar oder nicht, mit
Hinweis auf § 33) und im Docstring von `einwendungenRechtzeitig` sagen, dass `tag` der Tag des Einlangens ist und eine
frühere Postaufgabe nicht beurteilt wird (oder dann `offen`).

### 5. Klasse 3: `faellig` nach Einigung oder Entscheidung ohne deren Inhalt

`Ausgang.entscheidung` und `.einigung` tragen nur den Tag. Stellt die Bildungsdirektion fest, dass nichts geschuldet wird
(so im Ergebnis das zitierte Erkenntnis), meldet `faellig` sechs Wochen nach Rechtskraft trotzdem `ja`.
**Vorschlag:** im Docstring die Annahme nennen, dass Einigung oder Entscheidung einen Beitrag bestehen lassen.

### 6. Klasse 3: Fälligkeit am Tag nach einem freien Fristende ist fest entschieden

Zustellung 15. Februar 2027: Die sechs Wochen enden am Ostermontag. `faellig` sagt am 30. März `ja`, der Kopf nennt selbst die
Gegenlesart (Verschiebung, fällig erst ab 31. März). An der Fälligkeit hängt eine Zahlung; nach AGENTS.md bleibt so ein Tag
dann `offen`. **Vorschlag:** diesen einen Tag `offen` lassen.

### 7. Klasse 3: Kopf zu § 32 Abs 2 zu eng

„§ 20 Abs 5 bis 7 und § 22 gelten sinngemäß für Schülerheime“: § 32 Abs 2 nennt §§ 20 und 22 ganz.

### 8. Klasse 3: Voraussetzungen, die nicht genannt sind

* Frage zum Viertel des Betriebsaufwands: Die Antwort „Ja“ setzt rechtzeitige Bekanntgabe voraus (§ 22 Abs 2). Ergänzen:
  „… und die Zahlungsaufforderung ist rechtzeitig gekommen“.
* `einwendungenRechtzeitig` setzt eine ordnungsgemäße schriftliche Zahlungsaufforderung voraus. Fehlt etwa die Belehrung, ist
  `bekanntgabeRechtzeitig` `offen`, die verspätete Einwendung aber fest `nein`. Annahme im Docstring nennen.
* `beitragspflichtig` hat keine Eingabe für Schulen außerhalb des Landes (§ 20 Abs 8). Im Docstring sagen, dass die Schule in
  Vorarlberg liegt.
* `rateFaellt` gibt auch für Aufwand vor 1998 `nein` (etwa 1990, Jahr 2019), obwohl dafür nach § 36 Abs 1 die nicht gelesene
  alte Fassung gilt. `investitionsanteil` fängt das ab; im Docstring von `rateFaellt` nennen.

### 9. Klasse 3: Stand und Rechtsprechungssatz

* `stand/judikatur-allgemein.json`: neuer Eintrag mit leerem `gesichtet`, obwohl die Entscheidung gelesen ist; die gesehenen
  Dokumente eintragen.
* `konkludente_zustimmung_genuegt_nicht` ist der Rechtsprechungssatz, nennt aber die ECLI nicht im Docstring.

## Nachgeprüft ohne Fund

* Rechtssatz wortgleich; eine wiederholte Suche (LVwG) ergibt dieselbe eine Entscheidung mit Text und Rechtssatz. Zu §§ 21
  und 22 leitet das Modell daraus nichts ab. Die Suchen bei OGH, VwGH und VfGH sind nicht wiederholt.
* Frühere Fassungen von §§ 20, 21, 22: Die Angaben zu den Unterschieden stimmen.
* Selbst nachgelesene Stellen ohne Wirkung: § 12 (Umfang der Erhaltung, Zuordnung ist Eingabe), § 16 (Entgelte sind
  Einnahmen), § 23 (Aufsicht, keine Beitragsregel). Dazu § 18a Abs 4 (verweist nur auf § 20 Abs 5 lit b). Anders § 33, Fund 4.
* `verwandt.py`: keine verwandte Norm.
* Formel der Jahresraten (zwei Drittel, 15 Raten, Kopfquote) und das Zahlenbeispiel stimmen; keine Rundung.

## Eigene Antworten (vor dem Code) gegen das Modell

| Fall | eigene Antwort | Modell |
| --- | --- | --- |
| Viertel von 10 000 Euro | ja, 2 500 Euro, wenn rechtzeitig bekannt gegeben | gleich, Voraussetzung nicht genannt (Fund 8) |
| sprengelfremd, nie ausdrücklich zugestimmt | nicht beitragspflichtig | gleich |
| Aufforderung für 2026 am 2. März 2027 | verfallen | gleich |
| Aufforderung am 1. März 2027 | hängt an der Verschiebung | `offen` |
| Einwendungen am 16. März, Zustellung 15. Februar | verspätet | gleich |
| letzter Tag der Bekanntgabe für 2026 / 2027 | 28. Februar (Sonntag, 1. März strittig) / 29. Februar 2028 | gleich |
| letzter Tag Einwendungen, Zustellung 15. / 7. Februar 2027 | 15. März / 7. März (Sonntag), 8. März je nach Verschiebung | gleich |
| erster Fälligkeitstag, Zustellung 15. Februar 2027 | 30. März, wegen Ostermontag allenfalls 31. März | 30. März fest (Fund 6) |
| Jahresraten, Aufwand 2010 | 2011 bis 2024 sicher, 2010 oder 2025 je nach Zählung | gleich |
| Zustimmung ohne Bescheid, Jahr 2020 / 2021 / 2022 | genügt / Übergang unklar / alte Zustimmung unklar, neue genügt nicht | `ja` / `offen` / `offen` bzw. `nein` |

Gesucht nach einem überraschenden Fall: Er liegt bei der Vereinbarung und den Schulen des Landes im Investitionsanteil
(Fund 1) und bei § 33 (Fund 4). Am Rand: Für das Abrechnungsjahr 2020 gibt `zustimmungGenuegt` bei einer ausdrücklichen
Zustimmung ohne Bescheid, die erst nach dem 31. August 2021 erteilt wurde, `nein`, obwohl damals eine Zustimmung ohne
Bescheid genügte; praktisch dürfte das kaum vorkommen.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | Behoben: `investitionsanteil` prüft Jahr, Erhalter und Vereinbarung vor der Rate; zwei Beispiele. |
| 2 | Behoben: Satz im Kopf berichtigt, Annahme in den Docstrings. |
| 3 | Behoben: Befund neu gefasst. |
| 4 | Behoben: AVG als offen ausgewiesen, `tag` als Zugang. |
| 5 | Behoben: Annahme bei `faellig`. |
| 6 | Behoben: `sechsWochenUm` ist am freien Tag `offen`; Beispiele 30. und 31. März. |
| 7 | Behoben. |
| 8 | Behoben: Annahmen genannt; `rateFaellt` vor 1998 `offen`. |
| 9 | ECLI im Satz ergänzt; `gesichtet` bleibt leer (Feld wird von der Stand-Pflege geführt). |
