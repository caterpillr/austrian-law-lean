# Review: Ausnahmen bei Gruppengröße und Besuchspflicht, Tirol (TKBG §§ 10, 26, 48) und Vorarlberg (§§ 26, 27, 29, 46)

Gegenstand: `TKBG/GruppenAusnahmen.lean`, `TKBG/Besuchsausnahmen.lean`, `VbgKBBG/Besuchsausnahmen.lean`, der Tirol- und
Vorarlberg-Teil von `Fragen/KinderbildungAusnahmen.lean`. Zuerst aus Text und Signaturen beantwortet, dann verglichen. Die vier
Module bauen mit `--wfail`; Funde 2 bis 4 mit `#eval` nachgestellt. Gesetzeszitate in „…“ stimmen mit dem Text, die beiden »…« stehen
in den zwischengespeicherten Entscheidungstexten (aber siehe Fund 1). Kärnten nicht geprüft.

## Funde
### Klasse 1
1. **Die Spannung zur Anzeigefrist gibt es so nicht; Vorbringen der Partei steht als Ansicht des Gerichts.** `TKBG/Besuchsausnahmen`,
   `## Spannungen`, `Lesart`, `folgeVerspaetung`, `verspaetung_offen`, Kopf `## Lesart`. Das Zitat »Die Beachtung der Frist zählt nicht zu
   den Voraussetzungen …« und »ohne Verständigung nicht beachtlich« stehen in LVwG-2021/27/1335-1 unter ‚III. Begründung‘ der
   Beschwerde. Die Erwägungen sagen das Gegenteil: materiell-rechtliche Frist, »davon unabhängig mit Ende Februar geregelt«, auch ohne
   Verständigung; Beschwerde abgewiesen. Ebenso LVwG-2021/32/1336-1, 2021/32/2114-1, 2020/32/1462-1; LVwG-2021/27/2990-1 verwirft die
   ‚Ordnungsfrist‘ ausdrücklich. Die Lesarten `ordnungsfrist` und `verstaendigung` haben keinen Beleg, „Art: Gerichte“ ist falsch und
   erschiene auf der Webseite. Abhilfe: Spannung und die drei Lesarten streichen; verspätet heißt zurückzuweisen (LVwG, mit Fundstellen).
   Die Zeile „Anzeigefrist uneinheitlich“ im Prüfblatt ist ebenso zu berichtigen.
2. **`teilungZulaessig` lässt Integrationsgruppen durch.** Der Zweig `| _ => .ja` erfasst `integrationKindergartenHort`. Nach § 2 Abs 6
   sind das Kindergarten- oder Hortgruppen, also gelten § 10 Abs 2 Satz 2 und 3. Beispiel: Integrationsgruppe, Kindergartenjahr, 8 Uhr,
   100 Angemeldete: `.ja`. Richtig: Kindergarten `.nein`, Hort über 40 `.nein`; da der Konstruktor beide zusammenfasst, braucht es
   die Unterscheidung als Eingabe oder `.offen`.
3. **Integrationsgruppen bei der Überschreitung: `none` mit falschem Grund.** Kopf: „Abs 4 nennt nur Kinderkrippen-, Kindergarten- und
   Hortgruppen.“ § 2 Abs 6: Integrationsgruppen **sind** solche Gruppen; § 48 Abs 1 lit b Z 1 knüpft an jede Höchstzahl des Abs 1.
   `hoechstUeberschreitung` sollte 1 (Krippe) bzw. 2 geben; ob die Teilgrenze von drei Kindern mitwächst, kann offen bleiben.

### Klasse 2
4. **`ausnahmeStand` kennt die Ende-Februar-Frist nicht.** `ausnahmeStand ⟨2027,9,6⟩ none ⟨2027,11,1⟩ = .genehmigt`: eine im September
   eingebrachte Anzeige führt zur Fiktion. Nach Fund 1 ist sie zurückzuweisen (2021/27/1657-5 behandelt sie wie eine unvollständige:
   keine Sechswochenfrist). Rechtzeitigkeit als Eingabe ergänzen (`.nein` sperrt, `.offen` am freien Tag).

### Klasse 3
5. **Vollständigkeit.** „Ordnungsvorschriften ohne genannte Rechtsfolge“ (§ 26 Abs 5 Satz 2 und 3) übergeht LVwG-2021/27/1657-5
   (ohne Sprachstandsnachweis zurückgewiesen) und 2022/17/1410-2 (vollständig bis Ende Februar; eine dennoch gewährte Nachfrist
   schadet nicht). `elternErklaerung` ohne Nachweis ergibt `.ja`, `anzeigeRechtzeitig` fragt nur den Eingangstag.
6. **Kleingruppen (§ 10 Abs 7) und Abs 4.** Nicht gesagt, ob die Überschreitung für sie gilt; `ueberschreitungZulaessig .kindergarten`
   gibt einer Kleinkindergartengruppe `.ja` für zwei. § 48 Abs 1 lit b Z 4 straft deren Höchstzahl ohne Anzeigevorbehalt. Als offen führen.
7. **Zustimmung nach Untersagung.** `zustimmung_genehmigt` entscheidet, dass eine spätere schriftliche Zustimmung einen
   Untersagungsbescheid überholt. Der Text trägt das nicht (§ 68 AVG): bei beidem `.offen`.
8. **`TKBG…hoechststrafe` presst `.offen` in `none`** (`fernbleiben == .nein`), dasselbe Ergebnis wie „gerechtfertigt“.
9. **Informationsfristen ohne Verschiebung.** 31.12.2028 ist ein Sonntag, 1.4.2028 ein Samstag; beide Funktionen sagen am Folgetag
   `false`. Am Ende hängt eine Handlung: offen führen. Vorarlberg nennt die Lesart ohne Gegenbeispiel, Tirol gar nicht.
10. **Fehlt unter „Nicht modelliert“:** Vbg § 26 Abs 3 „ganz oder teilweise“ (nur ganze Ausnahme); Tirol § 24 Suspendierung eines
    besuchspflichtigen Kindes (`fernbleibenGerechtfertigt` kennt sie nur als `sonstiger`).

### Klasse 4
11. „Fünf Wochen sind 35 Kalendertage“, der Parameter heißt aber nur „Urlaubstage“: 30 Öffnungstage (sechs Wochen) ergeben `.ja`.
    „Kalendertage“ in den Doc-Kommentar beider Länder.
12. Teilung: „ab 11.30 Uhr ausschließlich (ab 11.31)“ neben „11.30 ist `offen`“ widerspricht sich.
13. `TKBG.Besuchsausnahmen.modellBeginn` verwendet keine Funktion. `widerrufGeboten` unterscheidet „nachträglich weggefallen“ nicht
    von „nie vorgelegen“; der Parameter sollte das sagen.

## Prüfblatt und Suche
* § 2 TKBG als „kein Einfluss“: **falsch**, Abs 6 (Funde 2, 3) und Abs 17 (Kindergartenjahr) greifen ein.
* § 24 TKBG: am Rand mit Einfluss (Fund 10). § 25 TKBG (Aufenthaltsdauer): „kein Einfluss“ bestätigt.
* Wiederholt: VwGH, Entscheidungstexte, ‚Kindergartengruppe UND Besuchspflicht‘: 1 Treffer (Ro 2019/10/0031), wie angegeben.

## Ohne Fund
Antworten der fünf Tirol- und Vorarlberg-Fragen; Grenztage Ende Februar 2027/2028, Ende Mai 2026, sechs Wochen, zwei Monate, 14 Tage,
Kleingruppen-Spannen, Höchststrafen 440 Euro, Ausschluss bei Alterserweiterung und Waldkindergarten, Vbg `ausnahmegrund`.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Gegen den Entscheidungstext geprüft, bestätigt. Spannung, Lesarten, `folgeVerspaetung`, `verspaetung_offen` gestrichen; Rechtsprechung nennt die materiell-rechtliche Frist; neuer Ausgang `verspaetet`. Prüfblatt berichtigt. |
| 2 | `teilungZulaessig`: Integrationsgruppe Kindergarten/Hort antwortet nur bei Übereinstimmung beider Regeln, sonst `offen` (`teilung_integration`). |
| 3 | Integrationsgruppen erhalten die Zahlen ihrer Art (§ 2 Abs 6, Lesart); Teilgrenze im Kopf als nicht modelliert. |
| 4 | `ausnahmeStand` nimmt Kindergartenjahr, Eingang und Vollständigkeit (`verspaetet_nie_genehmigt`). |
| 5 | `unvollstaendig` ohne Frist, Vervollständigung nach Ende Februar `offen`; Entscheidungen im Kopf genannt (`unvollstaendig_keine_fiktion`). |
| 6 | `Gruppenform.kleingruppe`: Überschreitung und Anzeige `offen`. |
| 7 | Zustimmung nach rechtzeitiger Untersagung `offen`. |
| 8 | Ergebnistyp `Strafe` mit `offen`. |
| 9 | Informationsfristen (Tirol, Vorarlberg) als `Wertung` mit offenem Folgewerktag. |
| 10 | Unter „Nicht modelliert“ ergänzt. |
| 11 | „Kalendertage“ am Parameter. |
| 12 | Wortlaut im Kopf berichtigt. |
| 13 | `modellBeginn` wird von `ausnahmeStand` benutzt; Parameter des Widerrufs erklärt. |
| Prüfblatt | §§ 2 und 24 TKBG umgestuft. |
