# Zweite semantische Prüfung: SeilbG 2003, Arten, Genehmigung, Betrieb, Strafen (28. 12. 2026)

Geprüft: `SeilbG/Anlage.lean`, `SeilbG/Genehmigung.lean`, `SeilbG/Betrieb.lean`, `SeilbG/Strafen.lean`, `Fragen/SeilbahnBetrieb.lean`, die
zwei Kopfzeilen in `SeilbG/Konzession.lean`. Zuerst die Fragen blind gegen den Gesetzestext beantwortet, dann der Code; die Änderungen
nach der ersten Prüfung (Geltungsbeginn in `Strafen.lean`, rückwärts gerechnete Antragsfrist, offen vor 2000) eigens angesehen. Quellen:
Gesamtfassung, gespeicherte Altfassungen, SeilbÜV 2013 (BGBl. II Nr. 375/2013), VwGH 30. 6. 2015, 2013/03/0045. Nicht gebaut, das RIS
nicht abgefragt; die Gegenbeispiele sind von Hand gerechnet.

## Klasse 1: falsches Ergebnis

### 1.1 Einstellen vor dem 3. Mai 2004 (`Strafen.einstellungStrafbarZum`)
`einstellungStrafbarZum true ⟨1995,1,1⟩ (some ⟨1996,1,1⟩) heute false` gibt `some false`. Damals galt nach § 122 Abs 1 nicht Abschnitt 20,
sondern das Eisenbahngesetz 1957 bzw. die Gewerbeordnung 1994; `strafrahmen` gibt für diese Tage deshalb `nichtModelliert`.
Vorschlag: Endet die Einstellung vor dem 3. Mai 2004 (`wiederaufnahme.getD heute`), `none`; Grenzbeispiel 2./3. Mai 2004.

### 1.2 SeilbÜV 2013 vor ihrem Inkrafttreten (`Betrieb.pruefstand`, `Betrieb.antragRechtzeitig`)
§ 7 SeilbÜV 2013: in Kraft ab 1. Jänner 2014, bis dahin SeilbÜV 1995. `pruefstand ⟨2010,6,1⟩ ⟨2011,6,1⟩ none none` gibt `einstellung`,
ebenso für Fälligkeiten vor 2000 (das `offen` greift nur im Zweig mit Antrag). Halbes Jahr und Vierwochenfrist standen damals nicht in
dieser Verordnung.
Vorschlag: eigener Ausgang `nichtModelliert` (bzw. `offen`) in `pruefstand` und `antragRechtzeitig` für `faellig` vor dem 1. Jänner 2014;
`antrag_vor_2000_offen` durch Grenzsätze 31. 12. 2013 / 1. 1. 2014 ersetzen.

### 1.3 Vierwochenfrist, wenn das halbe Jahr an einem Feiertag endet (`Betrieb.antragRechtzeitig`)
Das Modell lässt offen, ob das halbe Jahr an freien Tagen auf den nächsten Werktag rückt (`pruefstand`), zählt die vier Wochen aber nur vom
rechnerischen Tag zurück. Gegenbeispiel: fällig Dienstag, 8. 6. 2027; das halbe Jahr endet am Feiertag 8. 12. 2027, verschoben am 9. 12.
`pruefstand ⟨2027,6,8⟩ ⟨2027,12,9⟩ none none` ist `offen`. Antrag am 11. 11. 2027: Unter der Lesart mit Verschiebung ist er genau vier Wochen
vor Ablauf gestellt, `antragRechtzeitig` gibt aber `nein` (Termin 10. 11., ein Werktag) und `pruefstand` mit späterem Bericht `einstellung`.
Vorschlag: beide Lesarten rechnen (Termin von `plusMonate 6` und von `fristendeAvg33 (plusMonate 6)`, `Ende` vom früheren bis zum späteren),
mit diesem Beispiel als Satz. Am Wochenende fällt es nicht auf, weil `terminRueckwaerts` schon bis Montag offen lässt.

## Klasse 2: falsche oder nicht gedeckte Aussage

### 2.1 „Vor 2000 kennt die Tageszählung keine Tage“ (`Betrieb.antragRechtzeitig`, Docstring)
`Grundlagen.Datum.toTag` zählt seit Dezember 2026 ab dem 1. 1. 1600. Die Begründung ist falsch. Mit 1.2 entfällt der Satz; sonst als
Annahme formulieren (wie `Konzession.lean`: Fristenden ab 2000).

### 2.2 „Die nächste Fälligkeit hängt nicht davon ab, wann geprüft wurde“ (`Betrieb.naechste_frist_unveraendert`)
§ 3 Abs 7 sagt das nur für Über- oder Unterschreitungen „bis zu einem halben Jahr“. Wer zwei Jahre früher prüfen lässt und am alten
Termin plus fünf Jahre festhält, hat sieben Jahre Abstand, gegen § 49 Abs 1 („zumindest fünfjährig“) und § 3 Abs 1. Der Satz rechnet außerdem
nur zwei Daten und beweist keine Unabhängigkeit.
Vorschlag: „Innerhalb des halben Jahres vor oder nach der Fälligkeit verschiebt der Prüfungstag die nächste Frist nicht; frühere Prüfungen
sind nicht modelliert. Ausgewiesen: Zahlenbeispiel.“

## Klasse 3: überzogen oder unvollständig

### 3.1 Einstellen „strafbar“ nur nach § 114 Abs 2 (`Strafen.einstellung_strafbar_gdw`, `einstellungStrafbarZum`, `rahmenAlt`)
`false` heißt nur: kein Tatbestand des § 114 Abs 2. Organe und Bedienstete öffentlicher Bahnen können nach § 113 Abs 2 strafbar sein (§ 99:
zu „betreiben“; behördliche Anordnungen), auch vor Ablauf eines halben Jahres und, nach Ermahnung, vor 2018. Der Docstring „genau dann
strafbar“ und `keinTatbestand` („Das Gesetz nannte damals keinen Tatbestand dafür“) sagen mehr.
Vorschlag: „nach § 114 Abs 2“ in beide Docstrings; unter „Nicht modelliert“ § 113 Abs 2 in Verbindung mit § 99 nennen.

### 3.2 Baugenehmigung der Sesselbahn (`Fragen.frage_sesselbahn_baugenehmigung`)
Die Antwort „Nein“ gilt für die gesetzliche Zuständigkeit bei öffentlichen Bahnen. Nach § 14 Abs 4 kann der Bundesminister den
Landeshauptmann ermächtigen; bei einer Sesselbahn mit Werksverkehr oder beschränkt öffentlichem Verkehr ist er nach der Lesart des Moduls
selbst zuständig. Beides steht im Modulkopf, nicht in der Frage.
Vorschlag: „Für eine neue öffentliche Sesselbahn … Nein, nach dem Gesetz der Bundesminister (er kann den Landeshauptmann ermächtigen,
§ 14 Abs 4).“

## Klasse 4: Text und Ränder

* `Fragen.frage_strafe_alt`: Die Frage klingt nach einer heute drohenden Strafe. Ergänzen: „Verjährung (§ 31 VStG) ist nicht geprüft.“
* `Fragen.frage_ueberpruefung_spaet`: „Die Überprüfung“ als „wiederkehrende Überprüfung“; der Spielraum gilt nicht für den Brandschutz (§ 51).
* `Betrieb`, Befund „Ein halbes Jahr Spielraum“: „Danach ist der Betrieb einzustellen“ lässt den rechtzeitigen, unerledigten Antrag aus
  (`antragOhneErstreckung`): „Ohne Überprüfung und ohne rechtzeitigen Antrag …“.
* `Betrieb`, Geltungsbeginn: § 110 Abs 2 ist nur in der Fassung ab 14. 11. 2007 gelesen; „im Ergebnis gleich“ entsprechend einschränken.
* `Genehmigung.stellungnahmefristZulaessig`: prüft nur die Höchstdauer, nicht die Angemessenheit (`0` ist „zulässig“). Name etwa
  `stellungnahmefristBisDreiWochen`.
* `Genehmigung.konzessionZuErteilen`: Dass die Zuverlässigkeitsbedenken auch den ersten Fall („nicht entgegenstehen“) ausschließen, ist
  eine Lesart des Satzbaus des § 23 Abs 1; nennen.
* `Strafen`: Die zuständige Behörde (§§ 14b, 14c) fehlt unter „Nicht modelliert“.

## Ohne Befund

`nichtOeffentlich`, `zulassung`, `ausgenommen`, `neueZulassungNoetig`, `behoerde`, `genehmigungsfrei`, `sicherheitsbauteilFrei`,
`erfuelltP20`, `bedenken`, `bescheinigungAktuell`, `auflageAusreichend`, `baubeginnZulaessig`, `bauverbot`, `gefaehrdungsbereichZum`,
`faelligkeit` (vorsichtige Lesart genannt), `prueferZulaessig`, `mindestbestellungenZum`, `unfallmeldepflicht`, `erloschenOhneBetrieb`,
`erloschenDurchUnterbrechung`, `strafrahmen` (Beträge und Stichtage gegen die Altfassungen), Geltungsbeginn in `Strafen.lean`,
Zitat aus 2013/03/0045. Übrige Fragen wie blind beantwortet. Prüfblatt stichprobenweise (§§ 12b, 14b/14c, 117 „kein Effekt“): für die
Ergebnisse bestätigt; § 12b Abs 3 (Teilabtragung als Zu- oder Umbau) und Abs 4 (Änderung der Nutzung) bestimmen nur, was der Aufrufer als
Eingabe einordnet, §§ 14b/14c nur die Strafbehörde.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1.1 | `einstellungStrafbarZum` gibt für Einstellungen, die vor dem 3. Mai 2004 endeten, `none`; Grenzbeispiel 2./3. Mai. |
| 1.2 | `pruefstand` hat den Ausgang `nichtModelliert` für Fälligkeiten vor 2014, `antragRechtzeitig` gibt dort `offen`. |
| 1.3 | `antragRechtzeitig` rechnet auch vom verschobenen Ende des halben Jahres zurück; dazwischen `offen`; `antrag_grenzen`. |
| 2.1 | Der Satz über die Tageszählung ist entfallen. |
| 2.2 | Docstring auf das halbe Jahr beschränkt und als Zahlenbeispiel ausgewiesen; frühere Prüfungen unter „Nicht modelliert“. |
| 3.1 | Docstrings auf § 114 Abs 2 beschränkt; § 113 Abs 2 unter „Nicht modelliert“. |
| 3.2 | Frage und Befund nennen die öffentliche Sesselbahn und die Ermächtigung. |
| 4 | Verjährung in der Frage genannt, „wiederkehrende“ ergänzt, Befund zur Einstellung präzisiert, § 110 Abs 2 im Geltungsbeginn, Funktion in `stellungnahmefristBisDreiWochen` umbenannt, Lesart bei `konzessionZuErteilen`, §§ 14b/14c genannt. |
| Nachprüfung vor dem PR, 1 | `neueZulassungNoetig`: Wird aus einem Schlepplift ein anderes System, ist die Antwort jetzt `offen` statt `nein` (§ 16 Abs 1 bleibt zu prüfen). |
| Nachprüfung vor dem PR, 2 | `pruefstand` und `antragRechtzeitig`: Fristen, die in die Hemmung nach § 121 fallen können, ergeben kein Ergebnis mehr (bisher etwa `einstellung` bei Fälligkeit im Juni 2020). |
