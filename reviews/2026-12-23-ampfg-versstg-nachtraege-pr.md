# Review: Nachträge zu AMPFG § 11 Abs 6 und VersStG § 6 Abs 3 (PR, 23. 12. 2026)

Unabhängige Gegenprüfung: zuerst eigene Antworten aus `NOR40280212`, `NOR40227682`, `NOR40257466` und `NOR40268817`, danach Vergleich mit den
Änderungen. Ohne Lean-Build und ohne RIS-Abfragen. Materialien nur in den gespeicherten Fassungen (ErläutRV 523 Erläuterungen, AB 561).

## Vergleich der Antworten

Klasse 1 und 2: keine Funde. Voller Satz: bestehende Dienstverhältnisse Stufe 1/2/3 ab 2032/2030/2028, neue ab 2029/2028/2027 (Stufe 3 neu nur
als Lesart, Fund 1). § 6: Höchstbetrag ab 134 kW, Mindestbetrag bis 34 kW; 190 kW monatlich 79,20 Euro; der Zuschlag folgt auf den Höchstbetrag.
Die neuen Sätze sagen nicht mehr als ihre Docstrings (Grenzen beidseitig richtig). Die Zitate aus ErläutRV (zu Art 66 Z 4), AB (zu Art 66 Z 5)
und KfzBStR 2021 Rz 1695/1697 stehen wörtlich in den gespeicherten Texten bzw. im Register; auch das Beispiel 91 kW (44,08 gegen 44,07) stimmt.

## Funde

1. **Klasse 3**, `AMPFG/Arbeitslosenversicherung.lean`, Annahme (7): „für neue Dienstverhältnisse, aus den Worten ‚noch für das Jahr 2027‘
   gefolgert“ trägt nicht für die dritte Stufe. Die Worte betreffen nur Z 2. Zu Z 3 bei neuen Dienstverhältnissen nennen weder § 11 Abs 6 noch
   AB 561 etwas; nach dem Wortlaut („§ 2a Abs. 1 bis 4 und 7 ist … weiterhin … anzuwenden“) lässt sich dort 2 vH statt 2,95 vH vertreten, schon
   2027 (`anteilDnUebergang .neu .drei 2027`). Vorschlag: sagen, dass für neue Dienstverhältnisse der dritten Stufe nur der Zweck der Regel bleibt.
2. **Klasse 3**, `Fragen/Kfzsteuern.lean`, `frage_lieferwagen_deckel`: „Für rein elektrische Fahrzeuge gelten andere Werte (höchstens 76 Euro, ohne
   Zuschlag)“. Die 76 Euro stehen nur in § 6 Abs 1 Z 3 lit a; elektrische Pkw (Z 2 lit a) haben keinen Höchstbetrag. Der Satz der Frage beweist
   diesen Teil auch nicht. Vorschlag: „Für rein elektrische Lieferwagen …“.
3. **Klasse 4**, `site/befunde.md` (Sprungstellen): „die die Erläuterungen stützen (ErläutRV 523 …)“ steht vor „2032 bzw. 2029“. Die Regel für neue
   Dienstverhältnisse fügte erst der Ausschuss ein; die Regierungsvorlage kann 2029 nicht stützen und nennt das volle Jahr nur für die unterste
   Stufe. Vorschlag: „Materialien (ErläutRV 523 und AB 561), ausdrücklich nur für die unterste Stufe bestehender Dienstverhältnisse“.
4. **Klasse 4**, `Fragen/Arbeitslosenversicherung.lean`, `frage_teilzeit_2030`: „eine Entscheidung dazu fand die Abfrage im RIS nicht“. Belegt ist
   nur eine VwGH-Abfrage. Vorschlag: „beim VwGH“.
5. **Klasse 4**, Annahme (8): Von den als gelesen oder durchsucht genannten Dokumenten liegen nur die Erläuterungen der RV 523 und AB 561 im
   Arbeitsverzeichnis. ME 116, Vorblatt und WFA, AAA 49, AB 563, AA 80, AA 81 und der Beschluss sind nicht gespeichert, die Angabe ist daraus nicht
   nachprüfbar. Für die zwei gespeicherten Texte stimmt sie. Vorschlag: Texte oder Suchprotokoll ablegen, sonst die Liste kürzen.
6. **Klasse 4**, `voller_satz_gdw`, `materialien_unterste_stufe`: Beide lesen die von Hand geschriebene Tabelle ab (`ersteVollJahr` stammt aus
   derselben Tabelle). Sie stehen als „Befund“ in der Modultabelle, ohne „ausgewiesen“ (AGENTS.md, Abschnitt 3.2). Vorschlag: so kennzeichnen.

## Arbeitsunterlagen (nicht im Repo): drei als unberührt geführte Punkte

* VersStG, Abs 4 unverändert: bestätigt, er nennt Z 2 lit b und Z 3 lit b sublit aa, nicht sublit bb.
* VersStG, keine Fassungs- oder Datumslogik berührt: bestätigt. § 6 in der gelesenen Fassung gilt bis 31. 12. 2026; die Fassung ab 2027
  (`NOR40273612`) ändert im Vergleich beider Texte nur Krafträder, nicht Z 3 und Abs 3.
* AMPFG, keine Fristen, Strafen oder Gebühren in § 11 Abs 6: bestätigt.
* Nicht nachprüfbar: die VwGH-Abfragen (RIS-Fenster zu) und die Aussage zu § 10 Abs 87 (Text nicht im Zwischenspeicher).

## Außerhalb der Änderung (schon vorher so)

§ 11 Abs 6 spricht vom ‚zum 31. Dezember 2026 geltenden Beitragssatz‘; ob die Stufe am Stichtag festgehalten wird, führt das Modell nicht als Annahme.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Annahme (7): für Z 3 neuer Dienstverhältnisse steht jetzt, dass nur der Zweck der Regel bleibt. |
| 2 | Frage: „Für rein elektrische Lieferwagen gelten andere Werte.“, ohne Betrag. |
| 3 | `site/befunde.md` nennt ErläutRV 523 und AB 561 und die Reichweite der ausdrücklichen Aussage. |
| 4 | „Abfrage beim VwGH“. |
| 5 | Suchstand auf die zwei gespeicherten Texte (RV 523 Erläuterungen, AB 561) gekürzt. |
| 6 | Beide Sätze als „Ausgewiesen“ gekennzeichnet und aus der Modultabelle genommen. |
| Außerhalb | Nicht geändert (bestand schon vorher). |
