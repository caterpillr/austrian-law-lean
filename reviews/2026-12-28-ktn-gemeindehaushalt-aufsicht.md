# Review: Kärntner Gemeindehaushalt und Gemeindeaufsicht (K-GHG, K-AGO)

Stand 28. Dezember 2026. Zuerst nur Gesetzestext und Signaturen, dann Vergleich mit dem Modell. Keine Rechtsauskunft.

## A. Fehler im Modell

1. **45 Prozent gelten im Modell schon ab 1. Jänner 2020** (`KtnGHG/Kasse.lean`, `kontokorrentProzent`, `kontokorrentBasis`; Anlage Art. V Abs 4).
   Die Urfassung (LGBl. 80/2019, in der K-AGO-Gesamtfassung bei den Übergangsbestimmungen abgedruckt) deckelt 2020 und 2021 mit dem
   Gesamtausmaß nach § 35 Abs 2 Satz 2 K-GHO für 2019. Die 45 Prozent stehen erst in der Anlage ab 1. August 2020 (LGBl. 66/2020, ohne
   Rückwirkung). Gegenbeispiel: 1. März 2020 ergibt 45 Prozent der Einnahmen 2019. Der Dateikopf schreibt das Zitat LGBl. 80/2019 zu.
2. **Voranschlagsprovisorium 2020 nach dem falschen Recht** (`Voranschlag.lean`, `monatsZwoelftel`, `provisoriumAuszahlung`; Art. V Abs 7).
   War der Voranschlag 2020 zu Jahresbeginn nicht beschlossen, gilt bis zum Beschluss § 16 K-GHO mit § 89 K-AGO alt, nicht § 10 K-GHG.
   Gegenbeispiel: `monatsZwoelftel .gemeinde 2020 1200 101 0 = some .nein`; richtig `none`.
3. **Drei Jahre bei Zustellung vor 2000 „offen“** (`Aufsicht.lean`, `innerhalbDreiJahre`; § 100 Abs 2 und 3). `binnenMonaten` gibt vor 2000 `.offen`. Gegenbeispiel: `nichtigerklaerbar .ja ⟨1999,1,10⟩ ⟨2027,1,10⟩ = some .offen`; die Frist ist seit 2002 abgelaufen. Ebenso
   `bescheidAufhebbar .zustaendigkeitOderZusammensetzung`.
4. **Beliebig hohe Beträge bleiben „offen“** (`verfuegungsmittelRichtig`, `verstaerkungsmittelRichtig`; §§ 11, 14 Abs 2, Art. V Abs 3).
   Abgaben 1 000 000 Euro, Verfügungsmittel 2019 12 000 Euro, veranschlagt 990 000 Euro: `some .offen`; ebenso Verstärkungsmittel mit
   2019 = 30 000 Euro. Art. V gibt nur eine Untergrenze. Über dem Größeren aus Prozentsatz und Betrag 2019 trägt keine Lesart: `nein`.
5. **Rückwirkendes Inkrafttreten gilt als rechtzeitig** (`rechtzeitigBeschlossen`, `nachtragRechtzeitig`; §§ 6 Abs 1, 8 Abs 2). Beide lesen
   nur den Tag des Inkrafttretens. Beschluss am 15. März 2027 „in Kraft mit 1. Jänner 2027“ ergibt `ja`, obwohl so spät beschlossen nichts
   „mit Beginn des Finanzjahres wirksam werden kann“. Beschlusstag aufnehmen oder die Annahme nennen.
6. **Offene Lesart still entschieden** (`deckungsfaehig`; § 14 Abs 1). Das Modell verlangt denselben Abschnitt. „Für Abschnitte … darf …
   beschlossen werden, dass gegenseitige Deckungsfähigkeit besteht“ lässt auch Deckung zwischen Abschnitten lesen. Unter „Lesarten“ fehlt das.

## B. Fehler im Text

7. `KtnAGO/Genehmigung.lean`, Kopf „Nicht modelliert“: Abs 1a laufe über die Eingabe `aenderungWesentlich`. Diese gehört zu `.gesellschaft`
   (Abs 1 lit d). Abs 1a (Zinshöhe, Betrag, Laufzeit, Vertragspartner bei Darlehen und Leasing) ist gar nicht modelliert; das Prüfblatt
   führt Abs 1 bis 5 als modelliert.
8. `Aufsicht.lean`, Kopf, VwGH 2005/05/0161 X04: „wegen geringfügiger Rechtswidrigkeit darf nicht … eingegriffen werden“ verschärft den
   Satz. Dort steht, das Ermessen dürfe nicht so geübt werden, dass »wegen jeder auch noch so geringfügigen Rechtswidrigkeit« eingegriffen wird.
9. Frage `provisorium_zehntel`: „Zahlungen mit festem Termin zählen nicht mit.“ Modell und Abschnitt „Lesarten“ lassen genau das offen
   (`monatsZwoelftel … 100 1 = some .offen`).
10. `bescheid_nach_drei_jahren_unzustaendig` beweist ein einziges Datumspaar, Name und Docstring sagen es allgemein.
    `ersatzvornahme_ohne_notwendigkeit` und der Befund „ohne Dringlichkeit nie“ decken nur Bescheide mit allen vier Gründen `.nein`,
    nicht Verordnungen (§ 101 Abs 4) und nicht jedes `n` mit `unbedingtNotwendig n = .nein`.
11. Die Köpfe sagen, die Funktionen gäben für frühe Jahre und Klagenfurt/Villach `none`. Ohne diese Sperre sind unter anderem `anteilRichtig`,
    `deckungsfaehig`, `zustimmungNoetig`, `ausscheidbar`, `inventarPflicht`, `beginnBedingungen`; `kontokorrentProzent` gibt auch für 2019 45.

## C. Kleinigkeiten

12. `ratenBewilligbar` ist die Identität und damit kein Modell.
13. `zustimmungNoetig` nennt den Vorbehalt „§ 73 K-AGO bleibt unberührt“ (§ 13 Abs 1) nicht. `zuVersagen .haftung` kennt die Haftungsform
    (§ 104 Abs 3a Satz 1: Ausfallsbürge, Bürge, Bürge und Zahler) nicht; eine Garantie ist nicht ausdrückbar.
14. Frage `vorhaben_genehmigung`: „auch das Darlehen selbst braucht sie“ ist nicht mitbewiesen und übergeht das Förderdarlehen (Abs 2 lit a).
15. `kontokorrent_2027_sinkt` rechnet an beiden Tagen mit derselben Basis; am 1. Jänner 2027 wechselt sie von den Abgaben 2024 auf 2025.
16. Docstring `inventurAbstandGewahrt`: „ob schon im sechsten, sagt der Text nicht anders“ ist unverständlich.
17. Prüfblatt: §§ 29 bis 50 laufen weithin als „Verfahren“. § 30 Abs 3 und 4 sind Unvereinbarkeiten (mit Übergangsfristen), also
    Regelungsgehalt; „nicht modelliert“ stimmt, die Einordnung nicht. Art. V Abs 7 fehlt (Fund 2).

## Geprüft und nicht geprüft

* Die 13 Fragen: meine vorab notierten Antworten decken sich mit dem Modell, bis auf den Zusatz in Fund 9.
* § 37 Abs 2: 33 Prozent am 1. März 2020, 50 ab 18. November 2023, mit Art. VII Abs 5 ab 1. Jänner 2027 wieder 33. Das RIS zeigt zum 2. Jänner 2027 noch 50; die Lesart ist offengelegt und trägt.
* § 39: Fassungszeiträume laut RIS stimmen (2022 nur investive Vorhaben). § 15: 400 Euro in der alten Fassung bestätigt.
* Prüfblatt: §§ 5, 7 und 30 selbst gelesen (§ 5 lit b und § 7 Abs 3 haben eigene Rechtsfolgen, stehen aber als nicht modelliert da). VwGH zu § 100 K-AGO erneut abgefragt: vier Rechtssätze wie angegeben.
* Die neuen Module bauen mit `--wfail`, die Wortlautzitate bestehen die Zitatprüfung; die Gegenbeispiele zu Fund 2 bis 5 sind ausgewertet, ebenso der 45-Prozent-Wert aus Fund 1.
* Nicht geprüft: volles Gate und Webseite; die Urfassung der K-GHG-Anlage als eigenes Dokument (Beleg: Abdruck in der K-AGO und Fassungsdaten des RIS); übrige Rechtsprechungsabfragen; alte Fassungen der K-AGO außer § 104.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `kontokorrentZulaessig` gibt vor dem 1. August 2020 `none`; Zitat LGBl. 66/2020 zugeschrieben. |
| 2 | `monatsZwoelftel` und `provisoriumAuszahlung` geben für 2020 `none`; Art. V Abs 7 im Kopf. |
| 3 | `innerhalbDreiJahre`: Zustellung vor 2000 ab dem vierten Folgejahr `nein`. |
| 4 | Über dem Betrag von 2019 (bzw. neben Prozentsatz oder Höchstgrenze) `offen` (Lesart im Kopf), darunter `nein`, wenn es nicht der Prozentsatz ist. |
| 5 | Beschlusstag als Argument bei Voranschlag und Nachtrag. |
| 6 | `deckungsfaehig` gibt über Abschnitte hinweg `offen`; Lesart im Kopf. |
| 7 | Kopf berichtigt: Abs 1a nicht modelliert. |
| 8 | Rechtssatz wörtlich mit seiner Herkunft. |
| 9, 14 | Fragetexte berichtigt. |
| 10 | Beide Sätze allgemein bewiesen. |
| 11 | Köpfe nennen die Funktionen ohne Sperre. |
| 12 | `ratenBewilligbar` entfernt. |
| 13 | § 73 K-AGO und Haftungsform als Annahme genannt. |
| 15, 16 | Docstrings berichtigt. |
| 17 | Prüfblatt ergänzt. |
