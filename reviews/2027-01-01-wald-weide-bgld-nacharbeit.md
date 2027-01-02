# Review 1. 1. 2027: Burgenländisches Forstausführungsgesetz (10000196)

Geprüft: `AustrianLawLean/BgldForstAusfG/{Waldteilung,Windschutz,Errichtung,Strafe}.lean` und `AustrianLawLean/Fragen/WaldWeideBgldKrnt.lean`
gegen den Gesamttext in Kraft am 2. 1. 2027. Zwei Durchgänge durch unabhängige Agenten.

## Erster Durchgang (früherer Stand ohne `Errichtung.lean`)

| Befund | Erledigung |
|---|---|
| Kl. 1: § 1 Z 1 und Z 2 mit „und“ verknüpft, obwohl der Text weder „und“ noch „oder“ hat | `Waldteilung.pruefen`: beide → gestattet, keine → nach § 2, genau eine → offen oder Ausnahme |
| Kl. 2: sieben mal nein ergab `offen` | § 2 als abschließende Aufzählung gelesen (Lesart), alle nein → `nein` |
| Kl. 2: „§ 2 Abs 2“ gibt es nicht | berichtigt |
| Kl. 2: Verweis auf eine Datei außerhalb des Pakets | gestrichen |
| Kl. 2: Fristen ohne Rücksicht auf freie Tage | `anmeldungRechtzeitig` rückwärts mit offenem Zwischenraum, `wiederbewaldungRechtzeitig` mit offener Verschiebung |
| Kl. 2: Anmeldung vor der Fassung beantwortet; Hemmung 2020 unbelegt | an `fassungAb` gebunden, Sonderfall gestrichen |
| Kl. 2: Höhe ohne Etappenpflicht beantwortet | `Nutzungsregeln.hoeheFuerZweitenTeil = none` |
| Kl. 2: § 3 Abs 3 lit b und § 5 zu Unrecht ohne Wirkung | neu in `Errichtung.lean` |
| Kl. 3: Strafe, Befund und Satzzuordnung; § 15 Abs 2; Beispiele und Fragen der Waldteilung | berichtigt bzw. unter „Nicht modelliert“ |

## Zweiter Durchgang

Klasse 1: kein Fund. Ungleichungen (1 ha, 50 m, 20 m, 3 m, zwei Drittel) und Zitate ohne Fund.

| Befund | Erledigung |
|---|---|
| Kl. 2.1: `frage_bgld_rodung_fehlt` setzte eine Lesart als Tatsache | Antwort neu: es fehlt beides |
| Kl. 2.2: „§ 2 Abs 2“ in `Waldteilung.lean` | berichtigt |
| Kl. 2.3: Anmeldung ohne Postlauf | Eingabe `perPost`, verspätet per Post `offen` (`anmeldung_post`) |
| Kl. 2.4: Angaben zur Rechtsprechung in `Windschutz.lean` veraltet | berichtigt |
| Kl. 2.5, 2.6: Angaben in Begleittexten | berichtigt |
| Kl. 3.1, 3.4 bis 3.7: Wortlaut der Beschreibungen | berichtigt |
| Kl. 3.2: Frage zur verspäteten Anmeldung lag auf einem strittigen Tag | Frage auf den 11. Jänner 2027 gelegt |
| Kl. 3.3: Annahme zur Stellungnahme unvollständig | Lesart ohne Verschiebung genannt |
