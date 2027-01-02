# Review: Landesrechnungshof Tirol und NÖ Volksanwaltschaft (`TirLRHG`, `NOeVAZ`, `Fragen/RechnungshofAnwalt`)

## Ergebnis

Nicht abnahmereif: 3 Funde der Klasse 1 (falsches Ergebnis), 5 der Klasse 2, 5 der Klasse 3. Gelesen gegen `Tir-20000274.txt`, `NÖ-20000020.txt` und die Fassungsdokumente; nicht gebaut.

## Funde

1. **Klasse 1.** `TirLRHG/Zustaendigkeit.lean`, `unternehmenPruefbar` (`@key p1/abs1/lite`).
   Text § 1 Abs 1 lit e: „… beteiligt ist **oder die das Land Tirol oder eine Gemeinde … allein oder gemeinsam mit anderen solchen Rechtsträgern betreibt**“.
   Lean kennt nur die Kapitalquote; ein vom Land betriebenes Unternehmen ohne 50 % ergibt `unternehmenPruefbarAm = .nein`. Auch nicht als nicht modelliert genannt.
   Vorschlag: Eingabe „wird betrieben“ als zweite Alternative (oder Ergebnis `.offen` statt `.nein`), Beispiel dazu.
2. **Klasse 1.** Ebenda. Text: „an denen **das Land Tirol oder eine Gemeinde mit weniger als 10.000 Einwohnern** allein oder gemeinsam mit anderen Rechtsträgern … beteiligt ist“.
   Lean summiert alle prüfbaren Beteiligten: `[(.andererRechtstraeger true, 60)] 100` ist `true`, ohne Land oder Kleingemeinde.
   Vorschlag: zusätzlich verlangen, dass `.land` oder eine Gemeinde unter 10.000 mit Anteil > 0 beteiligt ist (weitere Stufen sind ohnehin nicht gerechnet).
3. **Klasse 1.** `TirLRHG/Direktor.lean`, `ausAltersGrund`/`monatsEnde`, Satz `tirLRH_direktor_lesarten_offen`.
   Text § 9 Abs 7 lit d: „mit dem Ablauf des Monats, in dem der Direktor sein 65. Lebensjahr vollendet“.
   Geboren 1. Mai 1960 ergibt für jeden Stichtag `.offen`. Am 1. Juni 2025 ist die Funktion aber nach beiden Lesarten (April, Mai) beendet, im Jahr 2024 nach beiden nicht.
   Vorschlag: je Lesart Monatsende und Vergleich rechnen, dann `Vollendung.einig`; `.offen` nur vom 1. bis 31. Mai 2025. Satz und Grenzbeispiele (30. 4./1. 5./31. 5./1. 6.) anpassen.
4. **Klasse 2.** `Zustaendigkeit.lean`, `sonderpruefungAuftrag` (`@key p3/abs4/satz1`) und `verlangenWirksam`.
   Text § 3 Abs 4 Satz 1: „… schriftlich erfolgen **und haben den Gegenstand und den Umfang der begehrten Prüfung möglichst genau anzugeben**“; Abs 3: „Eine Sonderprüfung **aus dem Bereich des Landes**“.
   Die zweite Hälfte von Satz 1 und die Beschränkung auf den Landesbereich fehlen als Eingabe und als Annahme; das Ergebnis ist `ja` auch für eine Gemeindeprüfung oder einen Auftrag ohne Gegenstand.
   Vorschlag: beides als Eingabe (Genauigkeit als `Wertung`) oder im Docstring und unter „Nicht modelliert“ ausweisen.
5. **Klasse 2.** `Berichte.lean`, `rechtzeitigBis`; `Zustaendigkeit.lean`, `uebersichtRechtzeitig`; `NOeVAZ/Beschwerde.lean`, `antwortRechtzeitig`; Sätze `…_nie_sicher_verspaetet`.
   Text etwa § 7 Abs 1: „innerhalb von zwei Monaten“. Auch ein Eingang Jahre später ist `.offen`. Offen ist nur die Verschiebung auf den nächsten Werktag (bzw. die genannte Hemmung 2020), nicht jeder spätere Tag.
   Vorschlag: `.offen` nur im möglichen Verschiebungsfenster (`Grundlagen/Fristende`), danach `.nein`; „nie“-Sätze ersetzen.
6. **Klasse 2.** `antwortRechtzeitig` und `vorigeMitgliedschaftFrist` haben keine Fassungsgrenze. Der Kopf von `NOeVAZ/Beschwerde.lean` sagt: „Die Funktionen sagen für Vorgänge vor dem 1. Jänner 1981 `offen`“; `antwortRechtzeitig` sagt dort `.ja`.
   Vorschlag: Grenze einbauen (bzw. Satz im Kopf einschränken), je ein Beispiel davor.
7. **Klasse 2.** `Fragen/RechnungshofAnwalt.lean`, `frage_tirLRH_bericht_jahresende`, und `Berichte.lean`, `gemeindeBerichtRechtzeitig`.
   Text § 7 Abs 4: „dem Gemeinderat der betreffenden Gemeinde **sowie der Landesregierung** vorzulegen“. Die Antwort sagt „Ja“, wenn der Bericht nur dem Gemeinderat vorliegt.
   Vorschlag: beide Empfänger in Frage und Docstring nennen (oder zwei Eingangsdaten).
8. **Klasse 2.** `unternehmenPruefbar`, `verlangenWirksam`: Unmögliche Eingaben ergeben `true` (Anteile über dem Gesamtkapital; mehr Abgeordnete als `gesamt`; `gesamt = 0` mit `.drittel 0`). Vorschlag: abfangen.
9. **Klasse 3.** Kopf `Zustaendigkeit.lean`, Lesart zu lit d: Die „andere“ Lesart („ein Viertel aller Abgeordneten, und alle aus solchen Gruppen“) ist dieselbe wie die gewählte und nicht strenger.
   Vorschlag: den echten Unterschied formulieren (etwa Viertel der oppositionellen Abgeordneten) oder den Satz streichen.
10. **Klasse 3.** Fragen: `frage_tirLRH_bericht_jahresende` nennt weder Tirol noch das Gesetz; in `frage_tirLRH_direktor_alter` ist der Satz „Ist das Ende nur aus der Altersregel, …“ unverständlich;
    in `frage_noeVAZ_rechtsmittel_offen` ist „Nach Ablauf des Rechtsmittels ist die Beschwerde möglich“ durch den zitierten Satz nicht gedeckt. Vorschlag: umformulieren bzw. Satz ergänzen.
11. **Klasse 3.** Begründungen der Marken: `p9/abs2/lite` nennt nur die Kontrollunterworfenen, nicht „sonstiger auf Gewinn gerichteter Unternehmen“; `p3/abs6` („nur aufgrund eines Auftrages des Landtages“) und `p3/abs4/satz2` („nur vom Auftraggeber schriftlich“) sind Bedingungen mit Eingaben, nicht bloß „ohne Rechenergebnis“.
    Vorschlag: ergänzen bzw. modellieren.
12. **Klasse 3.** Kopf `NOeVAZ/Beschwerde.lean`: Der Vermerk in § 4 Abs 2 sagt nicht, dass LGBl. Nr. 63/2025 „nur Abs 4 ändert“; er regelt nur dessen Inkrafttreten. Der Vergleich mit `LNO40000134` zeigt Abs 1 bis 3 gleich; so schreiben.
13. **Klasse 3.** Lesarten und Namen: `buergermeisterRechtzeitig` bezieht die drei Monate ohne Hinweis auch auf die Stellungnahme (Satzbau lässt beides zu); `p3/abs2/satz2` (NÖ) wird wegen fehlenden Fristbeginns nicht gerechnet, Abs 1 trotz desselben Mangels schon;
    `Massnahmenfrist.offen` heißt laut Docstring „der Text sagt nichts“, steht aber auch für die ungelesene Vorfassung; `vorigeMitgliedschaftFrist` sagt im Namen nicht, dass `ja` „kein Hindernis“ bedeutet. Vorschlag: Docstrings und Namen nachziehen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (betreibt fehlt) | behoben: `unternehmenPruefbar` nimmt `betrieben` als Tatsache auf; `tirLRH_betrieben_pruefbar` |
| 2 (ohne Land oder Kleingemeinde) | behoben: `landOderKleinBeteiligt` verlangt Land oder Gemeinde unter 10.000 mit Anteil über 0; `tirLRH_ohne_land_nicht_pruefbar` |
| 3 (1. Mai 1960 offen für jeden Stichtag) | behoben: `ausAltersGrund` rechnet das früheste und das späteste Monatsende; `ja` nach dem späteren, `nein` bis zum früheren, sonst `offen`; `tirLRH_direktor_lesarten_offen` angepasst |
| 4 (Gegenstand und Umfang, Landesbereich) | behoben: `sonderpruefungAuftrag` nimmt `gegenstandUmfang` als Eingabe; der Landesbereich ist Teil der Eingabe `v` (Kopf) |
| 5 (`offen` ohne Ende) | teilweise: bis sieben Tage nach dem Ende `offen`, danach `nein`; in einem COVID-Zeitraum (2020 bis Mitte 2021) bleibt `offen`, weil die Hemmung nicht gelesen ist; `tirLRH_aeusserung_nein_nach_fenster`, `noeVAZ_antwort_nein_nach_fenster` ersetzen die „nie nein“-Sätze. Die sieben Tage sind eine Annahme (Kopf). |
| 6 (Fassungsgrenze NÖ, Direktor) | behoben: `antwortRechtzeitig` gibt `offen` vor dem 1. Jänner 1981; `vorigeMitgliedschaftFrist` `offen` vor dem 24. Mai 2013; `noeVAZ_antwort_vor_1981`, `tirLRH_mitgliedschaft_vor_2013` |
| 7 (Gemeinderat und Landesregierung) | behoben: Frage nennt beide Empfänger, Tirol und das Gesetz |
| 8 (unmögliche Eingaben) | behoben: `eingabeMoeglich` (Kapital über 0, Summe aller Anteile höchstens das Kapital), `verlangenWirksam` mit `0 < gesamt` und `n ≤ gesamt`; `tirLRH_unmoegliche_eingabe`, `tirLRH_drittel_unmoeglich` |
| 9 (Lesart lit d) | behoben: der falsche „strengere“ Satz ist gestrichen; die Lesart steht als Eingabe |
| 10 (Fragen) | behoben: Fragen und Antworten umformuliert; Satz zu § 2 Abs 1 mit dem Wortlaut |
| 11 (Begründungen der Marken) | behoben: `p9/abs2/lite` nennt alle Unternehmensarten; `p3/abs4/satz2` und `p3/abs6` als Bedingungen mit Eingabe |
| 12 (Vermerk § 4 Abs 2) | behoben: Kopf schreibt den Vermerk wörtlich zu |
| 13 (Lesarten, Namen) | teilweise: Kopf zur Bürgermeister-Frist (eine Lesart für Stellungnahme und Mitteilung); `Massnahmenfrist.offen` nennt die ungelesene Fassung; Namen unverändert (`vorigeMitgliedschaftFrist` erklärt `ja` im Docstring) |
