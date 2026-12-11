# Review: Lean-Aussagen zum Bauträgervertrag (BTVG Ratenplan, Rücktritt, Fragen, Fall)

## Geprüft

Geprüft wurden nur die Theoreme und Beispiele (`theorem`, `example`) samt Docstrings und die Befunde im Dateikopf
dieser Dateien:

* `AustrianLawLean/BTVG/Ratenplan.lean`
* `AustrianLawLean/BTVG/Ruecktritt.lean`
* `AustrianLawLean/Fragen/Bautraeger.lean`
* `AustrianLawLean/Faelle/Neubauwohnung.lean`

Prüfkriterien (a) bis (f) wie beauftragt: Quantoren und Ungleichungsrichtungen, Erfüllbarkeit der Voraussetzungen,
Befunde, die nur aus einer Definition folgen, Prosa, die mehr verspricht als die Aussage, erreichte Ausgänge aller
Entscheidungsfunktionen, Voreinstellungen von `Wertung` und `Bool`.

Werkzeuge: `AustrianLawLean.BTVG.Ruecktritt` wurde mit dem vorgegebenen Befehl gebaut (erfolgreich). Ratenplan wurde nicht
neu gebaut; die Auswertung lief gegen den vorhandenen Build-Stand. Eine Testdatei `paket/tmp-review3/Test.lean` wurde
ausgewertet (`#eval` für Garantie-Grenzfälle). Es wurde kein RIS und kein Internet benutzt; die Rechtsquellen wurden nur
an den Zitaten in den Dateiköpfen gegengelesen. Es wurden keine anderen Dateien geändert und nichts committet.

Ergebnis in Kürze: Die meisten Aussagen sind korrekt und die Grenzen beidseitig getestet. Ein echter Fehler im
Modell (Garantie-Fall) wurde mit der Testdatei bestätigt. Die übrigen Funde betreffen Prosa, nicht bestätigte
Befunde und Lücken.

## Befunde

### 1. (Klasse 1) `AustrianLawLean/BTVG/Ratenplan.lean`, `pruefen`, Zweig `some k` mit Garantie

Die Lesart im Dateikopf (Lesarten, „Rest bei Garantie“) sagt: Bei Garantie bindet § 10 Abs 2 lit g den Rest nicht an
die drei Jahre; nach der Gesamtanlage „sagt es nur, was sicher ist: bis 98 % eingehalten, über 100 % überschritten,
dazwischen `Ergebnis.offen`“. Der Code prüft die Garantie-Lücke aber nur für `k = gesamtanlage`. Für
`k = dreiJahreNachUebergabe` ist `kumuliert` schon 100 % (inklusive Rest), und die Zahlung bis 100 % ergibt
`eingehalten`. Test (`paket/tmp-review3/Test.lean`, Plan B, 400 000 €, Garantie an):

* 39 200 001 ct (98 % + 1 ct), `erreicht := dreiJahreNachUebergabe`: `eingehalten` (soll laut Lesart `offen`)
* 40 000 001 ct, gleicher Stand: `ueberschritten` (richtig)
* Plan A, 39 200 001 ct, gleicher Stand: `eingehalten` (soll `offen`)

Die Theoreme `garantie_rest_offen` decken nur den Abschnitt `gesamtanlage` ab. Der Fehler fällt deshalb nicht auf.

Fix: Den Garantie-Zweig für alle Abschnitte ab `gesamtanlage` (Rang 5 und 6) gleich behandeln und dabei den Vergleich
gegen `kumuliert p gesamtanlage` (98 %) statt gegen den kumulierten Wert mit Rest führen. Danach `offen` bis
`kumuliert p gesamtanlage + rest p`, sonst `ueberschritten`. Testfälle für `dreiJahreNachUebergabe` mit Garantie in
`garantie_rest_offen` ergänzen (beide Kanten: 98 % und 100 %).

### 2. (Klasse 2) `AustrianLawLean/BTVG/Ruecktritt.lean`, `nie_nach_sechs_wochen`, Docstring

Der Docstring sagt: „Nach Tag 42 ist jeder Rücktritt nach Abs 1 und 2 verspätet oder es gab kein Recht.“ Das stimmt
für Tag 43 bis 46 nicht: dort ist das Ergebnis `offen` (siehe `ohne_info_sechs_wochen`, Tag 43 und 46 `offen`). Die
Aussage des Theorems selbst (`rechtzeitig` impliziert `t ≤ 42`) ist richtig; nur der Satz darüber geht zu weit.

Fix: Im Docstring „Nach Tag 42 ist ein Rücktritt nie rechtzeitig“ schreiben und die Lücke bis Tag 46 als `offen`
nennen.

### 3. (Klasse 2) `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf, Befund „Spätestens nach sechs Wochen ist Schluss“ und `nie_nach_tag_46`

Der Kopf sagt: „nach Tag 46 ist er in jedem Fall verspätet (`nie_nach_tag_46`)“. Das Theorem sagt
`keinRecht ∨ verspaetet`. Ohne Recht (etwa bei zu früher Information, Abs 1) ist der Rücktritt nicht „verspätet“.

Fix: Im Kopf „nach Tag 46 ist er nie rechtzeitig und nie offen: entweder kein Recht oder verspätet“ schreiben.

### 4. (Klasse 2) `AustrianLawLean/BTVG/Ruecktritt.lean`, Befunde ohne Kennzeichnung „ausgewiesen“

Diese als „Befund“ bezeichneten Sätze folgen nur aus der Definition von `letzterTag` (min/max mit 42 und 14) und
der Konstante `verschiebungHoechstens`; sie sind Entfaltungen, keine Erkenntnisse aus dem Gesetz:

* `nie_nach_sechs_wochen`
* `nie_nach_tag_46`
* `kappe_ab_tag_28`
* `spaetere_info_nie_kuerzer`

Fix: Die Docstrings mit „**Ausgewiesen:** entfaltet die Definition von `letzterTag`“ kennzeichnen (so wie
`rechtsprechung_nach_faelligkeit_nur_zinsen` es schon tut), oder die Befund-Überschrift im Kopf auf „Folgerung aus der
Modellierung“ umstellen.

### 5. (Klasse 2) `AustrianLawLean/BTVG/Ratenplan.lean`, Befunde ohne Kennzeichnung „ausgewiesen“

Diese Sätze sind Entscheidungen über endliche Tabellen (`rate`, `kumuliert`) oder Entfaltungen von `innerhalb`
bzw. `anwendbar`; sie sind als „Befund“ bezeichnet, ohne dass dies gesagt wird:

* `rest_zwei_prozent` (Summe 98 und Rest 2)
* `b_nie_mehr_als_a` (Fallunterscheidung über `Abschnitt`)
* `vorsprung_a_hoechstens_zehn` (ebenso)
* `anwendbar_monoton` (`omega` über `>`)
* `konform_b_dann_konform_a` (Folgerung aus `b_nie_mehr_als_a` und der Definition von `pruefen`)

Die Aussagen sind richtig. Sie sind aber Vergleiche der Zahlen des Modells, keine Befunde über das Gesetz. Fix: „Ausgewiesen“
oder „Beobachtung an den Zahlen“ vermerken (wie `rest_gleich_mindesthaftruecklass` es tut).

### 6. (Klasse 2) `AustrianLawLean/BTVG/Ratenplan.lean`, `zusatzsicherheit_deckt_vorsprung`

Name und Befund („Die Mindesthöhe der Zusatzsicherheit (10 %) deckt in jedem Abschnitt den Vorsprung“) sprechen von
der Zusatzsicherheit. Das Theorem nennt die Funktion `zusatzsicherheit` nicht. Es ist eine Umbenennung von
`vorsprung_a_hoechstens_zehn` mit `zusatzMindestProzent` ausgerechnet als 10. Die Bedingung „Plan A und dringendes
Wohnbedürfnis“ fehlt im Satz.

Fix: Den Satz umbenennen (etwa `vorsprung_bis_zehn_prozent`) und die Prosa auf den Zahlenvergleich beschränken. Wer
die Zusatzsicherheit meint, braucht einen Satz über `zusatzsicherheit .a .ja = .erforderlich` mit dem Mindestbetrag.

### 7. (Klasse 2) `AustrianLawLean/BTVG/Ratenplan.lean`, Kopf, Befund „Fällig heißt nicht: jetzt zu zahlen“

Der Befund sagt: „Eine Rate innerhalb des Ratenplans darf ein Verbraucher nach OGH RS0129938 bei unbehobenen Mängeln
trotzdem zurückhalten.“ RS0129938 spricht nur von der letzten, bei Fertigstellung der Gesamtanlage fälligen Rate. Für
frühere Raten sagt RS0134756 „kann sich auch […] erstrecken“, und das Modell lässt sie offen (`Verlangbar.offen`).
Der Befund verallgemeinert also über die Rechtsprechung hinaus.

Fix: „Die letzte, bei Fertigstellung der Gesamtanlage fällige Rate (lit f) darf ein Verbraucher …“ schreiben; die
früheren Raten als `offen` nennen.

### 8. (Klasse 2) `AustrianLawLean/BTVG/Ratenplan.lean`, `rechtsprechung_faellig_heisst_nicht_zahlen`

Das ist als „Rechtsprechungssatz“ bezeichnet, ist aber eine Auswertung von `zahlungVerlangbar` mit allen Argumenten
`true` (`letzteRate`, `maengelUnbehoben`, `verbraucher`) und `pruefen` für einen festen Stand. Es ist eine Entfaltung
der Definition, kein Beleg, dass die Definition das Urteil umsetzt. Die Kennzeichnung „Ausgewiesen“ fehlt.

Fix: Als „Ausgewiesen: Instanz der Definition von `zahlungVerlangbar` für den Musterfall“ kennzeichnen oder den
Satz als Konsistenzbeispiel bezeichnen. Die Rechtsprechung bleibt in den Kopf- und Docstring-Quellen.

### 9. (Klasse 2) `AustrianLawLean/Fragen/Bautraeger.lean`, `frage_letzte_rate_maengel`, Antwort „Nein“

Die Antwort sagt ohne Einschränkung „Nein“ auf die Frage, ob die Rate bei unbehobenen Mängeln zu zahlen ist. Die
Faelle-Datei führt aber als nicht modelliert auf, ob die Mängel wesentlich sind und wie viel zurückbehalten werden darf.
Die Antwort zur Frage nennt diese Bedingung nicht.

Fix: In der Antwort „wenn die vorhandenen Mängel nicht behoben sind (ob sie wesentlich sind, ist im Modell nicht
geprüft)“ ergänzen.

### 10. (Klasse 3) `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf, Befund „Die 14 Tage laufen frühestens ab Vertragsschluss“ (verweist auf `frist_grenze`)

Der Kopf sagt, eine Information vor dem Vertrag, aber zu spät, ergebe das Ende an Tag 14 (`frist_grenze`). Das
Theorem `frist_grenze` nutzt nur `infoTag = some 0`. Für negative Tage prüft nur `info_vor_vertrag_wie_bei_vertrag`
das Ende in `letzterTag`, nicht das Ergebnis von `pruefen`. Die Lücke: Kein Test auf Ebene von `pruefen` für
`infoTag < 0` bei `vorlauf < 7`.

Fix: `pruefen (some 2) (some (-5)) 14 = .rechtzeitig` (und Tag 15 `offen`) in `frist_grenze` aufnehmen, oder den
Kopf auf `info_vor_vertrag_wie_bei_vertrag` verweisen.

### 11. (Klasse 4) `AustrianLawLean/BTVG/Ruecktritt.lean`, Beispiel zu `nie_nach_sechs_wochen`; `AustrianLawLean/BTVG/Ratenplan.lean`, Beispiel zu `foerderung_nie_nach_sechs_wochen`

Beide Beispiele haben die Aussage `42 ≤ 42` (oder `(42 : Int) ≤ 42`). Das ist eine Tautologie und zeigt nichts; die
Voraussetzung wird nur erfüllt. Die Beschreibung „also liegt Tag 42 nicht nach Tag 42“ ist unklar.

Fix: Beispiel so formulieren, dass der Ausgang an Tag 43 `offen` und Tag 47 `verspaetet` ist, oder das Beispiel
streichen.

### 12. (Klasse 4) `AustrianLawLean/BTVG/Ratenplan.lean`, `ohne_sicherung_nichts_faellig`

Der Docstring sagt „Ohne Sicherung ist selbst die erste Rate verfrüht.“ Das Theorem prüft nur 1 Cent
(`muster .b 1`). Die Aussage gilt nach der Definition für jeden Betrag über 0, das Theorem sagt es aber nicht.

Fix: Im Satz „für alle `z > 0`: `pruefen { muster p z with sicherungLiegtVor := false } = .ueberschritten`“ schreiben.

### 13. (Klasse 4) `AustrianLawLean/BTVG/Ratenplan.lean`, `vorsprung_genau_zehn` (Docstring) und Kopf „ab der Gesamtanlage null“

Der Docstring nennt Rohbau, Rohinstallationen und Fassade (10 Punkte) und sagt, der Vorsprung „verschwindet ab der
Gesamtanlage“. Zwischen Fassade und Gesamtanlage liegt die Bezugsfertigstellung; dort beträgt der Vorsprung 5 Punkte
(94 gegen 89). Das ist nicht erwähnt und nicht getestet.

Fix: `kumuliert .a .bezugsfertig = kumuliert .b .bezugsfertig + 5` in das Theorem aufnehmen und im Docstring nennen.

### 14. (Klasse 4) `AustrianLawLean/BTVG/Ratenplan.lean`, `anwendbar` (Docstring)

Der Docstring nennt „samt Sonder- und Zusatzleistungen (Satz 2)“. Der Kopf zitiert nur Satz 1 von § 1 Abs 1 BTVG; Satz 2
ist dort nicht wörtlich belegt.

Fix: Satz 2 im Kopf mit RIS-Wortlaut zitieren oder die Angabe „(Satz 2)“ entfernen.

### 15. (Klasse 4) `AustrianLawLean/BTVG/Ruecktritt.lean`, `frist_grenze` (Docstring)

Der Docstring sagt „Information und Belehrung bei Vertragsschluss“. Das Theorem nutzt `vorlauf = some 2` (Information zwei
Tage vor der Erklärung) und nur die Belehrung am Tag 0. Der Docstring beschreibt die Eingabe ungenau.

Fix: „Belehrung bei Vertragsschluss (Tag 0), Information zwei Tage vor der Erklärung“.

### 16. (Klasse 4) `AustrianLawLean/BTVG/Ratenplan.lean`, `rechtsprechung_nach_faelligkeit_nur_zinsen`

Das Theorem ist als „Rechtsprechungssatz“ bezeichnet, entfaltet aber die Definition `rueckforderung` (Fall
`faelligAb = some f`, `f ≤ heute`). Es ist korrekt als „Ausgewiesen“ gekennzeichnet; die Bezeichnung
„Rechtsprechungssatz“ ist für eine Entfaltung der eigenen Definition irreführend, weil sie wie ein Beleg wirkt.

Fix: Bezeichnung „Umsetzung von RS0129152 in `rueckforderung`“ verwenden.

### 17. (Klasse 4) `AustrianLawLean/Fragen/Bautraeger.lean`, `frage_anzahlung_unter_schwelle`, Antwort „Nein“

Die Antwort sagt „Nein“, rechnet aber nur die Schwelle des § 1 Abs 1 Satz 1. Das Modell zählt alle Zahlungen vor der
Fertigstellung als `zahlungenCent`. Die Antwort sollte erwähnen, dass alle Zahlungen vor der Fertigstellung (auch
Sonder- und Zusatzleistungen) mitzuzählen sind.

Fix: Hinweis in der Antwort ergänzen.

### 18. (Klasse 4) `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf, Befund zur Wohnbauförderung

Der Kopf sagt, dass eine Belehrung vor der Information „ausgewiesen im Eingabetyp“ nicht zählt. Der Typ `Option Nat`
schließt das aber nicht aus: Eine frühere Belehrung wird als Tag 0 eingegeben. Das ist eine Konvention des Eingabe-
werts, keine Eigenschaft des Typs.

Fix: „durch Konvention: eine frühere Belehrung wird als Tag 0 eingegeben“ schreiben.

## Geprüfte Punkte ohne Fund

* Quantoren: „für alle“-Aussagen (`vor_zustandekommen_rechtzeitig`, `nie_nach_tag_46`, `spaetere_info_nie_kuerzer`,
  `kappe_ab_tag_28`, `foerderung_nie_nach_sechs_wochen`, `kumuliert_monoton`, `b_nie_mehr_als_a`, `konform_b_dann_konform_a`)
  sind als ∀ formuliert. Richtungen der Ungleichungen stimmen (z. B. spätere Information nie kürzer bis zum Ende).
* Grenzen beidseitig getestet: `vorlauf_grenze` (6/7), `frist_grenze` (14/19), `kappe_grenze` (27/28/29),
  `anwendbar_grenze` (Cent), `haftruecklass_grenze`, `ratenplan_grenze`, `garantie_rest_offen` (98 %, 100 %),
  `vor_baubeginn`, `foerderung_grenze`.
* Erfüllbarkeit: Alle Voraussetzungen sind durch die Beispiele erfüllt; keine leeren Voraussetzungen gefunden.
* Entscheidungsfunktionen: Alle Ausgänge werden erreicht: `Ruecktritt.Ergebnis` (keinRecht, rechtzeitig, verspaetet,
  offen), `pruefenFoerderung`, `Ratenplan.Ergebnis` (eingehalten, ueberschritten, offen), `Zusatz`, `Verlangbar`
  (ja, nichtFaellig, zurueckbehaltung, offen), `hoechstProzentVorBaubeginn` (some, none). Der Garantie-Zweig mit
  `offen` ist durch `garantie_rest_offen` erreicht, aber nur für `gesamtanlage` (siehe Fund 1).
* Voreinstellungen (f): Nur `hoherWertReicht : Wertung := .offen` in `Stand`. Das ist zulässig. Keine `Bool := true/false`
  für Wertungen gefunden.
* Die Kleene-Verknüpfung `Wertung.und` in `Grundlagen/Wertung.lean` gibt bei `offen` und `nein` `nein` zurück, wie
  `pruefenFoerderung` es braucht.
* Keine Namen von Privatpersonen in den Dateien.

## Zählung

* Klasse 1: 1 (Fund 1)
* Klasse 2: 8 (Funde 2 bis 9)
* Klasse 3: 1 (Fund 10)
* Klasse 4: 8 (Funde 11 bis 18)

Gesamt: 18 Funde.

## Kurzliste

1. (1) Ratenplan.lean, `pruefen`/`garantie_rest_offen`: Garantie nach `dreiJahreNachUebergabe` gibt 98 bis 100 % als `eingehalten` statt `offen`.
2. (2) Ruecktritt.lean, `nie_nach_sechs_wochen`: Docstring „verspätet oder kein Recht“ falsch für Tag 43 bis 46 (`offen`).
3. (2) Ruecktritt.lean, Kopf, `nie_nach_tag_46`: „in jedem Fall verspätet“ gilt nicht, wenn kein Recht besteht.
4. (2) Ruecktritt.lean, `nie_nach_sechs_wochen`, `nie_nach_tag_46`, `kappe_ab_tag_28`, `spaetere_info_nie_kuerzer`: Entfaltungen als Befund, nicht ausgewiesen.
5. (2) Ratenplan.lean, `rest_zwei_prozent`, `b_nie_mehr_als_a`, `vorsprung_a_hoechstens_zehn`, `anwendbar_monoton`, `konform_b_dann_konform_a`: Zahlenvergleiche und Entfaltungen als Befund, nicht ausgewiesen.
6. (2) Ratenplan.lean, `zusatzsicherheit_deckt_vorsprung`: Name und Befund sprechen von der Zusatzsicherheit, das Theorem nicht.
7. (2) Ratenplan.lean, Kopf, „Fällig heißt nicht“: Befund verallgemeinert RS0129938 auf alle Raten.
8. (2) Ratenplan.lean, `rechtsprechung_faellig_heisst_nicht_zahlen`: Entfaltung der Definition als „Rechtsprechungssatz“, nicht ausgewiesen.
9. (2) Fragen/Bautraeger.lean, `frage_letzte_rate_maengel`: Antwort „Nein“ ohne Caveat zu unmodellierter Wesentlichkeit.
10. (3) Ruecktritt.lean, Kopf, „vor dem Vertrag, aber zu spät“ (`frist_grenze`): Theorem testet nur Tag 0, nicht negative Informationstage auf Ebene von `pruefen`.
11. (4) Ruecktritt.lean und Ratenplan.lean, Beispiele zu `nie_nach_sechs_wochen` und `foerderung_nie_nach_sechs_wochen`: Tautologie `42 ≤ 42`.
12. (4) Ratenplan.lean, `ohne_sicherung_nichts_faellig`: Docstring „erste Rate“, getestet nur mit 1 Cent.
13. (4) Ratenplan.lean, `vorsprung_genau_zehn`: Bezugsfertigstellung (5 Punkte) fehlt.
14. (4) Ratenplan.lean, `anwendbar`: „(Satz 2)“ ist im Kopf nicht zitiert.
15. (4) Ruecktritt.lean, `frist_grenze` (Docstring): „Information … bei Vertragsschluss“ stimmt nicht mit `vorlauf = some 2`.
16. (4) Ratenplan.lean, `rechtsprechung_nach_faelligkeit_nur_zinsen`: Bezeichnung „Rechtsprechungssatz“ für eine Entfaltung, obwohl ausgewiesen.
17. (4) Fragen/Bautraeger.lean, `frage_anzahlung_unter_schwelle`: Antwort „Nein“ ohne Hinweis auf Mitrechnung aller Zahlungen.
18. (4) Ruecktritt.lean, Kopf, Wohnbauförderung: „ausgewiesen im Eingabetyp“ ist eine Konvention, kein Typ-Merkmal.

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | Nicht als Fehler übernommen, aber ausdrücklich gemacht (gleich Fund 2 im semantischen Review `reviews/2026-12-11-btvg-ratenplan-ruecktritt-pr.md`): nach Ablauf der drei Jahre ist der ganze Preis auch mit Garantie eingehalten (Lesart im Kopf), Satz `garantie_nach_drei_jahren` mit beiden Kanten. |
| 2 | Docstring von `nie_nach_sechs_wochen`: nur bis Tag 42 rechtzeitig, danach offen, verspätet oder kein Recht. |
| 3 | Kopf: nach Tag 46 verspätet, wenn das Recht überhaupt bestand. |
| 4 | `nie_nach_sechs_wochen`, `nie_nach_tag_46`, `kappe_ab_tag_28`, `spaetere_info_nie_kuerzer` als ausgewiesen gekennzeichnet. |
| 5 | Kopf von `BTVG/Ratenplan.lean`: die Sätze zum Vergleich der Pläne rechnen die Tabelle nach (ausgewiesen). `anwendbar_monoton` und `konform_b_dann_konform_a` bleiben Befunde: Sie gelten für alle Beträge und Preise. |
| 6 | Docstring von `zusatzsicherheit_deckt_vorsprung` ausgewiesen; er sagt nichts über die Wirkung der Sicherheit. |
| 7 | Befund auf die bei Fertigstellung der Gesamtanlage fällige Rate beschränkt. |
| 8 | Docstring von `rechtsprechung_faellig_heisst_nicht_zahlen`: der zweite Teil ist ausgewiesen. |
| 9 | Antwort von `frage_letzte_rate_maengel` nennt, dass die Höhe der Zurückbehaltung nicht gerechnet wird. |
| 10 | Befund verweist jetzt auf `info_vor_vertrag_wie_bei_vertrag` (für alle Tage vor dem Vertrag) und beschreibt `frist_grenze` als den gleichen Fall wie Information am Tag des Vertragsschlusses. |
| 11 | Beide Beispiele zeigen jetzt mit dem Satz, dass ein Rücktritt an Tag 43 nicht rechtzeitig ist. |
| 12 | Docstring von `ohne_sicherung_nichts_faellig`: „schon ein Cent zu viel“. |
| 13 | Bezugsfertigstellung (Vorsprung 5) in `vorsprung_genau_zehn` und im Kopf. |
| 14 | Docstring von `anwendbar` ohne Verweis auf Satz 2; was mitzählt, ist als nicht modelliert genannt. |
| 15 | Docstring von `frist_grenze` nennt den Vorlauf von zwei Tagen und Information und Belehrung am Tag des Vertragsschlusses. |
| 16 | Nicht geändert: Der Docstring sagt bereits „Ausgewiesen: Der Satz entfaltet die Definition von `rueckforderung`“. |
| 17 | Antwort von `frage_anzahlung_unter_schwelle`: alle vor der Fertigstellung vereinbarten Zahlungen zählen mit. |
| 18 | Kopf: „das Modell zählt den Tag der Belehrung ab Tag 0 der Information (eine frühere Belehrung ist nicht einzugeben)“. |
