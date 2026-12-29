# Review: K-KBBG Kärnten, Ausschluss, Kindergartenjahr, Versorgungsauftrag, Sprachstand, Kinderschutz

Geprüft gegen den RIS-Text im Zwischenspeicher und LKT40015028/LKT40011274 (29. 12. 2026). Keine RIS- oder Webabfrage;
Gegenbeispiele mit `#eval` über `tools/begrenzt.sh` (4G). Klasse 1: falsches Ergebnis. 2: irreführend/fehlende Bedingung.
3: Genauigkeit. 4: Wortlaut. Schritt 1 (eigene Antworten aus Text, Fragen, Signaturen) war nicht ganz unabhängig: Ein Teil der
Antworttexte erschien schon in der Ausgabe. Grenztage: aus dem Wortlaut (Lebensjahr vollendet mit Ablauf des Vortags), Wochentage
mit Python `datetime`, Ostern/Pfingsten von Hand (1./2. 9., 29. 2., Sa, So, 24. 12., Feiertag, Monatsletzter, Geltungsbeginn).

## Funde
1. **Klasse 1**, `KKBBG/Versorgung.lean`, `versorgung`: Es gibt keine obere Altersgrenze. `versorgung 2026 ⟨2010,1,1⟩ true false`
   = `auftragOhneAnspruch`, also Auftrag für einen Platz in Kita oder Kindergarten für ein 16-jähriges Kind. § 19a Abs 4 spricht
   von den „vom Versorgungsauftrag gemäß Abs. 1 erfassten Altersgrenzen“, § 1 Abs 2 lit d und i begrenzen die Einrichtungen.
   Die Grenze ist weder Eingabe noch unter „Nicht modelliert“.
2. **Klasse 1**, `Versorgung.lean`, `Erprobung.weitereAbweichungen`, `sonderformBewilligung`: Jede Abweichung außerhalb der §§ 5,
   10, 11 Abs 2 ergibt sicheres `nein`. § 17a Abs 3 sagt, die Sonderform dürfe „von den Bestimmungen der §§ 5, 10 und 11 Abs. 2
   nur insofern“ abweichen, als unbedingt erforderlich. Über andere Abweichungen sagt der Satz nichts (Umkehrschluss); Abs 1
   nennt auch ein abweichendes pädagogisches Konzept. Beispiel: `⟨true,.ja,.ja,.ja⟩` → `nein`; richtig wäre `offen`.
3. **Klasse 2**, `Jahr.lean`, `elternAufsichtZulaessig`: § 16a Abs 5 gilt nur „bei Veranstaltungen außerhalb der
   Kinderbildungs- und -betreuungseinrichtung und der dazu gehörigen Liegenschaften“. Der Ort ist keine Eingabe, `true true` = `true`
   auch im Haus. Umgekehrt folgt aus fehlender Information nur eine verletzte Pflicht, nicht ausdrücklich ein Einsatzverbot.
4. **Klasse 2**, `Ausschluss.lean`, `ausschluss`: Im Pflichtjahr liefert lit b/c mit vorübergehendem Grund immer
   `befristetGeboten`. Abs 3 erlaubt das „insgesamt höchstens im Ausmaß des zulässigen Fernbleibens“. Schon verhängte Tage
   sind keine Eingabe; nach 100 Ausschlusstagen lautet die Antwort weiter „geboten“. `gesamtdauerGedeckt` ist nicht angebunden.
5. **Klasse 2**, `Jahr.lean` („Nicht modelliert“: „Das Gesetz nennt keine Rechtsfolge“) und PRUEFBLATT (§§ 56, 57 „keine Strafe zu
   §§ 14a, 15, 16a, 19a“): § 57 Abs 1 lit a bestraft, wer eine Einrichtung „entgegen den Bestimmungen dieses Gesetzes oder
   der auf Grund dieses Gesetzes erlassenen Verordnungen, ohne die erforderlichen Bewilligungen, …“ betreibt (bis 5000 Euro).
   Nach dem Beistrich ist „entgegen den Bestimmungen“ als eigener Fall lesbar. Die Aussage streichen oder als offen führen.
6. **Klasse 2**, `Jahr.lean`, `Ausschluss.lean`, `Versorgung.lean`, Geltungsbeginn: Art II Abs 4 der Novelle LGBl 13/2023 fehlt.
   Für am 1. 9. 2023 genehmigte Kinderkrippen „gelten bis Ablauf des 31. August 2024 die bisherigen Bestimmungen“.
   `ferienErfuellt ⟨2024,1,1⟩ …` wendet dort trotzdem die neue Ferienregel an. Als Annahme nennen oder Eingabe.
7. **Klasse 2**, `Kinderschutz.lean`, `foerderungPflichtAbAlter`: § 3b Abs 1 fördert „bis zum Schuleintritt“ und in einer
   Einrichtung. `foerderungPflichtAbAlter ⟨2035,1,1⟩ ⟨2020,1,1⟩` = `true` (15 Jahre).
8. **Klasse 2**, `Kinderschutz.lean`: § 3b Abs 3 Satz 3 (letzte Sprachstandsfeststellung „am Ende des letzten
   Kindergartenjahres“) ist weder modelliert noch unter „Nicht modelliert“ genannt, obwohl er zitiert wird.
9. **Klasse 2**, `Versorgung.lean`, `sonderformBewilligung`: Die Bewilligung ist nach § 17a Abs 2 „vor Aufnahme des Betriebes …
   zu beantragen“. Ohne Antragseingabe lautet das Ergebnis „zu erteilen“ (bei Abs 3a ist der Antrag Eingabe).
10. **Klasse 3**, `erhebungRechtzeitig`, `konzeptRechtzeitig`, `meldungRechtzeitig`: keine untere Grenze.
    `erhebungRechtzeitig 2026 ⟨2025,3,1⟩` = `ja`, obwohl „des laufenden Kindergartenjahres“; `meldungRechtzeitig ⟨2026,9,10⟩
    ⟨2026,9,1⟩` = `ja` (Meldung vor der Mahnung).
11. **Klasse 3**, `einladungRechtzeitig`: Die Formprüfung steht vor dem Geltungsbeginn; `⟨2020,1,1⟩ ⟨2020,3,1⟩ false false`
    = `nein` statt `offen`.
12. **Klasse 3**, `ferienErfuellt`, `gesamtdauerGedeckt`: Dass die Ausnahme auch den Zweiwochenblock erfasst, ist fest
    entschieden; kein Satz zeigt den Unterschied der Lesarten (AGENTS.md, offene Lesarten). `gesamtdauerGedeckt 35` = `ja`,
    obwohl offen bleibt, ob verbrauchter Urlaub zählt.
13. **Klasse 4**, `Jahr.lean`, Befund 1: „§ 16a nennt § 49 nicht“ ist verdreht; gemeint ist: § 49 nennt § 16a nicht.
14. **Klasse 4**, `Ausschluss.lean`, Befund 3: Für lit a (Behinderung) im Pflichtjahr steht kein Satz oder Beispiel;
    `pflichtjahr_beitraege_dauerhaft` zeigt lit d und c.
15. **Klasse 4**, `Fragen/KinderbildungKaernten.lean`: (a) Krippenplatz: „ab dem auf den ersten Geburtstag folgenden
    Kindergartenjahr“ ist für am 1. 9. Geborene falsch; § 19a knüpft an die Vollendung (31. 8.), das Modell rechnet richtig.
    (b) Ferien: „nur im notwendigen Ausmaß“ fehlt in der Antwort.
16. **Klasse 4**, `sprachfoerderungPflicht` (Identität) und `bedarfsZeitraumJahre` (Konstante) sind laut AGENTS.md kein Modell.

## Stimmt
* Zitate in „…“ der vier Module wortgleich (Auslassungen mit … abgesehen). § 14a Abs 1 bis 4 gleich wie LKT40015028,
  Abs 5 dort ohne Frist; § 15 Abs 2 vor 2023 Hauptferienbetreuung.
* 1./2. 9. und 29. 2. in `ersterAnspruch`; 31. 3. 2027, 15. 5. 2027 (Samstag, Pfingstmontag, offen bis 18. 5.); Mahnung
  21. 12. 2026 (24. 12. frei, bis 28. 12. offen); Mittagessen ab 13:01; Fortbildung im dritten Jahr.
* Eigene Antworten zu den sieben Fragen decken sich im Ergebnis.
* PRUEFBLATT, „ohne Wirkung“ nachgelesen: §§ 14, 18, 56/57. §§ 14 und 18 ändern kein Ergebnis (§ 14 Abs 2 lit d füllt die
  Informationspflicht nur inhaltlich). Die geprüfte Behauptung zu § 57 hält so nicht (Fund 5).

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `versorgung` hat die Eingabe `schulpflichtig`; Ergebnis `obereGrenzeOffen`, weil Abs 1 keine obere Grenze nennt. |
| 2 | Abweichungen außerhalb der §§ 5, 10, 11 Abs 2 ergeben `offen` statt `nein`. |
| 3 | `elternAufsichtZulaessig` fragt nach der Veranstaltung außerhalb (sonst `offen`); die Information steht in `informationspflichtErfuellt`. |
| 4 | `Lage.bisherigeTage`: Im Pflichtjahr ist der befristete Ausschluss nur bis 35 Tage Gesamtdauer `befristetGeboten`, danach `offen`. |
| 5 | Kopf von `Jahr.lean`: Ob § 57 Abs 1 lit a Verstöße gegen §§ 15, 16a erfasst, ist offen. |
| 6 | Art II Abs 4 LGBl. Nr. 13/2023 als Eingabe `krippeAlt` in `ferienErfuellt` und `einladungRechtzeitig`. |
| 7 | `foerderungPflichtAbAlter` mit Einrichtung und Schuleintritt. |
| 8 | § 3b Abs 3 Satz 3 unter „Nicht modelliert“ mit Grund. |
| 9 | Eingabe `antragVorBetrieb` (§ 17a Abs 2). |
| 10 | Erhebung und Konzept vor Beginn des Kindergartenjahres `offen`. Die Meldung vor der Mahnung bleibt `ja` (Meldefrist „binnen drei Tagen“ ist eine Höchstfrist). |
| 11 | Geltungsbeginn wird vor der Form geprüft. |
| 12 | Verkürzung ohne Zweiwochenblock `offen`; Anrechnung verbrauchten Urlaubs als Lesart im Docstring. |
| 13, 15 | Wortlaut berichtigt (Befund zu § 49, Antworten zu Krippenplatz und Ferien). |
| 14 | Beispiel für lit a im Pflichtjahr ergänzt. |
| 16 | `sprachfoerderungPflicht` und `bedarfsZeitraumJahre` entfernt. |
