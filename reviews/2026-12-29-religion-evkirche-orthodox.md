# Review: Evangelische Kirche (10009255) und Orientalisch-orthodoxes Kirchengesetz (20002664), 29. 12. 2026

## Prüfumfang
`EvKircheG/Rechtspersoenlichkeit.lean`, `EvKircheG/Zuschuss.lean`, `OrientOrthodoxG/Kirchenrecht.lean`, `Fragen/ReligionsgesellschaftenRest.lean` gegen die Volltexte (Fassung 29. 12. 2026), BGBl. I Nr. 166/2020, BGBl. II Nr. 327/2023 und die Vorfassung des § 20.

## Schritt 1 (blind): Ergebnisse
- EvKircheG § 3: bestehende Gemeinden sind Körperschaften; § 4/§ 5: Wirkung mit Einlangen der von der Kirchenleitung ausgefertigten Anzeige; § 4 nur für Gemeinden und für Einrichtungen, die nach kirchlichem Recht rechtspersönlich sind; § 7 Abs 2: Meldepflicht, die Stellung folgt der Kirchenverfassung.
- § 20: ab 2018 lit a 1 335 600 Euro (ab 1. 10. 2022: 1 602 720) plus lit b; die Zahlung (beides) in vier Teilbeträgen; Nachzahlung 2018 bis 2020 binnen zwei Monaten.
- OrientKG: § 2 Abs 3 einstimmig; § 4 Pflichtinhalte und Genehmigung; § 5 Monatsfrist, Sperre bei mehr als einem Jahr wegen Vorsatz, Wirkung am Folgetag, Ablehnung nach Abs 5; § 6 Wirkung mit Einlangen.
- Das Modell darf nicht: „nein“ sagen, wo der Text schweigt; „ja“ sagen, wo eine Voraussetzung feststehend fehlt; „offen“ sagen, wo eine Frist sicher versäumt ist.

## Befunde
1. **Klasse 1.** Zuschuss.lean, `teilbetrag`, `evk_teilbetrag_2019/2023`; Fragen `frage_evk_teilbetrag_2019`. § 20 Abs 2: „Die Zahlung ist jeweils in vier gleichen Teilbeträgen“ zu leisten; die Zahlung umfasst lit a **und** lit b (81 Bezüge). Das Modell viertelt nur lit a und antwortet „333 900 Euro je Teilbetrag“. Jeder Teilbetrag ist um ein Viertel von lit b höher. Abhilfe: nur „Anteil aus lit a“ nennen oder lit b als Eingabe führen.
2. **Klasse 1.** Fragen `frage_evk_teilbetrag_2019` („die erste bis 31. Mai“) und `zahlungRechtzeitig` für 2018 bis 2020. Der Betrag 1 335 600 wurde erst mit BGBl. I Nr. 166/2020 (kundgemacht 31. 12. 2020) eingesetzt; bis 31. 5. 2019 war er nicht fällig. Für diese Jahre regelt Abs 3 die Differenz („innerhalb von zwei Monaten nach Inkrafttreten“).
3. **Klasse 1.** Rechtspersoenlichkeit.lean, `paragraph4`/`wirksamMitEinlangen`; Kirchenrecht.lean, `gemeindeNeu`. § 4 Abs 1 / § 6 Abs 2: „mit dem Tage des Einlangens der von … ausgefertigten Anzeige“. `ausgefertigt = false` ergibt `offen` statt `nein` (Beispiel „Ohne Ausfertigung … offen“; `gemeindeNeu (some d) d false = .offen`). Das widerspricht dem eigenen Kopf („ist eine Voraussetzung“). Inhaltsmängel und Ausfertigung trennen.
4. **Klasse 1.** Rechtspersoenlichkeit.lean, `paragraph5`. § 5 verlangt dieselbe ausgefertigte Anzeige; es gibt keine solche Eingabe. Eine nicht von der Kirchenleitung ausgefertigte Auflösungsanzeige mit erkennbarem Inhalt ergibt `ja`.
5. **Klasse 1.** Rechtspersoenlichkeit.lean, `paragraph4`. Fehlende Voraussetzung: „nach kirchlichem Recht mit Rechtspersönlichkeit ausgestattete Einrichtungen“. Eine Einrichtung ohne kirchliche Rechtspersönlichkeit erhält mit vollständiger Anzeige `ja`. Ebenso setzt `paragraph5` eine bestehende öffentlich-rechtliche Rechtsperson nicht voraus (weder Eingabe noch Annahme).
6. **Klasse 1.** Kirchenrecht.lean, `bestellungWirksam`; `frage_oo_bestellung`. `ja` allein aus dem Datum: auch für eine nach § 5 Abs 2 gesperrte Person („können … nicht … bestellt werden“) oder eine nach Abs 5 mit Bescheid abgelehnte Anzeige. Sperre und Ablehnung als Eingaben führen oder das Ergebnis ausdrücklich nur als „Zeitpunkt, falls wirksam bestellt“ benennen.
7. **Klasse 1.** `zahlungRechtzeitig`, `differenzRechtzeitig`, `anzeigeRechtzeitig` geben nie `nein`. Fall: Zahlung 1. 6. 2023 (Frist Mittwoch, 31. 5.), Differenz am 2. 3. 2021 (Frist Montag, 1. 3.), Anzeige ein Jahr nach der Veränderung: alles `offen`, obwohl „bis längstens“ / „innerhalb“ sicher versäumt ist. Die fehlende Rechtsfolge macht die Rechtzeitigkeit nicht offen; offen ist höchstens die Verschiebung am Wochenende oder Feiertag (§ 903 ABGB, § 33 Abs 2 AVG). Hausregel: Fristenden über `Grundlagen/Fristende.lean`, nicht `plusMonate`.
8. **Klasse 1.** Rechtspersoenlichkeit.lean, `paragraph7Kirchenleitung`. § 7 Abs 2 ordnet die Mitteilung an („hat … mitzuteilen. Es wird … angesehen“), macht die Stellung aber nicht ausdrücklich von ihr abhängig. „Keine Mitteilung: `nein`“ ist ein Umkehrschluss und steht nicht unter den Lesarten; `offen`.
9. **Klasse 2.** Kirchenrecht.lean, `ablehnungGeboten`. § 5 Abs 5 unterscheidet Gesetzesmangel der Anzeige und **schwer wiegenden** innerkirchlichen Mangel (andere Person wäre bestellt worden oder hätte es werden können). `mangel : Bool` und der Docstring („nach einem Mangel“) verlieren diese Voraussetzung: ein leichter Verfahrensfehler führt bei Fristablauf zu `true`.
10. **Klasse 2.** `gemeindeNeu`. Die Satzung „unterliegt der Genehmigung“ (§ 4 Schlussteil). Dass die Rechtspersönlichkeit schon ohne Genehmigung mit dem Einlangen entsteht, ist eine Lesart; der Kopf behandelt nur das Anschließen.
11. **Klasse 3.** Fragen `frage_oo_einstimmig`, Beispiele zu `kommissionEinstimmig`. § 1 und § 2 Abs 1: drei anerkannte Kirchen zu je zwei Vertretern, also mindestens sechs Mitglieder. „Bei zwei Mitgliedern … ist das gegeben“ ist ein unmöglicher Fall.
12. **Klasse 3.** Zuschuss.lean, Beispiele zu `differenzRechtzeitig` mit Inkrafttreten 1. 12. 2020: vor der Kundmachung (31. 12. 2020), nicht als erfunden gekennzeichnet. Aus der Vorfassung (außer Kraft 31. 12. 2020) und dem Kopf selbst folgt der 1. 1. 2021; „der gelesene Text enthält es nicht“ anpassen.
13. **Klasse 3.** Kirchenrecht.lean: Docstring `gemeindeNeu` „Satz 2 wird mit `true` übergeben“ (es gibt keinen solchen Parameter); Kopf „Die Aufforderung mit Nachfrist geht jedem Ablehnen voraus“ widerspricht „offenbare Aussichtslosigkeit“; Dokumentnummern der modellierten §§ 2, 4, 5 fehlen (`NOR40040442`, `…444`, `…445`).
14. **Klasse 3.** Köpfe „keinen Rechtssatz“: die gespeicherte Volltextsuche (`7-vwgh-evkirche-aeussere-rv`) listet VfGH-Rechtssätze (z. B. B1168/2012, B1220/11, V11/59; Einschlägigkeit nicht geprüft). Aussage auf die Art der Suche einschränken. „RIS-WANT Nr. …“, „Reader-Lauf“, `state/topics/…` sind interne Vermerke und gehören nicht in Modulköpfe.
15. **Klasse 3.** EvKircheG: §§ 1, 2, 9 bis 19 und 21 bis 24 stehen weder im Modell noch unter „Nicht modelliert“, darunter Berechenbares (§ 12 Abs 3 Grenze 1000 S, § 17 Abs 3 und § 18 Abs 2 Ende der Funktion); OrientKG § 3 verweist darauf.

## Grenzfälle
| Fall (nur aus dem Wortlaut) | Meine Antwort | Modell |
| --- | --- | --- |
| Anzeige eingelangt 4. 5. 2020: Stand 4. 5. / 3. 5. | ja / nein | stimmt überein |
| Organanzeige eingelangt 31. 12. 2024: Stand 31. 12. / 1. 1. 2025 | nein / ja | stimmt überein |
| Veränderung 31. 1. 2025, Einlangen 28. 2. / 1. 3. 2025 | rechtzeitig / verspätet (28. 2. ist Freitag) | weicht ab: 1. 3. ist `offen` |
| Freiheitsstrafe 12 Monate / 12 Monate und 1 Tag, Vorsatz, nicht getilgt | keine Sperre / Sperre | stimmt überein |
| Differenz § 20 Abs 3, Inkrafttreten 1. 1. 2021: Zahlung 1. 3. / 2. 3. 2021 | rechtzeitig / verspätet | weicht ab: 2. 3. ist `offen` |

## Nicht geprüft
Lean nicht gebaut und Zitatwerkzeuge nicht gelaufen; keine eigene RIS-Abfrage; Rechtsprechung inhaltlich nicht gelesen; Tilgungsgesetz; Kirchenverfassung; Verordnungen nach § 20 Abs 3a nach 2023; Gehaltsansatz zu lit b; Dokumentnummern nur gegen das Abrufverzeichnis verglichen.
