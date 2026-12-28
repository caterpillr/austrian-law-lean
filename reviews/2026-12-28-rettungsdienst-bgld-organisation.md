# Review: Bgld. Rettungsgesetz 2024, Anerkennung, Verträge, Beirat, Beitrag, Pflichten

Keine Rechtsauskunft.

Geprüft: `AustrianLawLean/BgldRDG/{Anerkennung,Besonderer,Vertraege,Beitrag,Beirat,Pflichten}.lean`,
`AustrianLawLean/Fragen/RettungsdienstBurgenland.lean` und die Änderungen in `Kosten.lean` und `Strafen.lean` gegen den
Wortlaut (Gesetzesnummer 20001447, §§ 1 bis 21, § 12 in allen drei Fassungen). Zuerst wurden eigene Antworten nur aus Text,
Fragen und Signaturen gebildet, dann der Code verglichen. Nicht gebaut, keine eigene RIS-Abfrage.

Klassen: 1 falsches Ergebnis; 2 Überbehauptung, ungekennzeichnete Lesart, fehlende Voraussetzung; 3 klein.

## Klasse 1

### 1. Frage zum 2. September 2025: „Darf“ ist nicht „rechtzeitig“
Die Frage in `Fragen/RettungsdienstBurgenland.lean` lautet, ob die Gemeinde den neuen Vertrag noch abschließen **darf**, die
Antwort ist „Nein“. § 6 Abs 5 gibt drei Monate Zeit, nennt aber keine Rechtsfolge und verbietet den späteren Abschluss
nicht. Die Gemeinde muss sich nach § 3 Abs 2 weiter einer anerkannten Organisation bedienen und nach § 6 Abs 1 mit ihr einen
Vertrag schließen. `Vertraege.neuerVertragRechtzeitig` sagt auch nur, ob die Frist gewahrt ist.
**Korrektur:** „Ist der Abschluss noch rechtzeitig?“ mit Antwort „Nein“, und: was bei Versäumung gilt, sagt das Gesetz nicht;
ein Verbot, später abzuschließen, enthält es nicht.

## Klasse 2

### 2. § 5 Abs 4 fehlt neben § 5 Abs 1
§ 5 Abs 4: „Die Anerkennung ist bei Vorliegen der Voraussetzungen des Abs. 1 für das gesamte Burgenland oder bestimmte Teile
des Landes (Abs. 1 Z 7) auszusprechen“. `Anerkennung.lean` führt Abs 4 nur als Verlautbarung unter „Nicht modelliert“ und
nennt „kann“ eine Befugnis, ohne Gegenlesart. Die Frage „Muss ihn die Landesregierung anerkennen?“ begründet „Offen“ allein
mit „kann“. Der Befund „Anspruch statt Ermessen“ in `Besonderer.lean` setzt das Ermessen als sicher voraus. Das Ergebnis
`anerkennungMoeglich` darf bleiben.
**Korrektur:** Unter „Spannungen“ oder „Lesarten“ als Wortlautfrage führen (Abs 1 „kann“, Abs 4 „ist … auszusprechen“; Abs 4
kann auch nur den räumlichen Umfang meinen), Abs 4 zitieren, Antwort und Befund anpassen. Der Vergleich mit 1995 sollte
sagen, dass dort beide Sätze „ist“ verwendeten und nur Abs 1 geändert ist.

### 3. `Stand.vertragVersaeumt`: künftiger Vertrag führt vor Fristende zum Widerruf
Der Docstring sagt „Vor dem Ende der Frist steht das nie fest“. Bei `some v` wird `v` nicht mit `heute` verglichen:
`{ musterStand with ersterGemeindevertrag := some ⟨2026, 3, 3⟩ }.widerruf ⟨2025, 6, 1⟩` gibt `zuWiderrufen`, obwohl die
Frist noch neun Monate läuft. `frist_vertrag_spaet` gilt ebenso für jedes `heute`.
**Korrektur:** Einen Vertrag nach `heute` wie `none` behandeln (oder `offen`), Beispiel ergänzen, Satz um die Voraussetzung
`v ≤ heute` erweitern.

### 4. Widerruf bei Anerkennung kraft Gesetzes
`Stand.widerruf` setzt für `kraftGesetzes = true` nur die Jahresfrist auf `offen`; „Voraussetzung weggefallen“ und
„Auflagen verletzt“ führen zu `zuWiderrufen`. Abs 8 lässt die drei Organisationen „gelten“; es gibt keine Erteilung, keine
Auflagen einer Anerkennungsentscheidung, und ob eine Verordnung eine gesetzliche Anerkennung beseitigen kann, sagt das
Gesetz nicht. Dasselbe gilt für § 10 Abs 4 (`Widerrufslage`).
**Korrektur:** Für gesetzlich Anerkannte höchstens `offen`, oder die Lesart mit Gegenlesart nennen.

### 5. „allfällig“ in § 6 Abs 2 Z 7 und § 7 Abs 3 Z 7
`Inhalte.geldUndSachleistungen = false` macht den Vertrag unvollständig, `fehlender_inhalt_versagt` versagt die Genehmigung.
Z 7 verlangt Bestimmungen über die „allfällig zu erbringenden“ Leistungen: Sind keine zu erbringen, muss nach einer
naheliegenden Lesart nichts geregelt werden.
**Korrektur:** Feld als „geregelt, soweit solche Leistungen zu erbringen sind“ dokumentieren oder als Wertung führen.

### 6. Fristende an freien Tagen: allgemeines Recht nicht geprüft
§ 5 Abs 6, § 6 Abs 5, § 12 Abs 5 und § 16 Abs 5 geben zwischen rechnerischem und verschobenem Tag `offen`, begründet nur
mit „Das Gesetz sagt nicht“. Alle vier knüpfen an eine Handlung. Art 5 EuFrÜb (für gesetzliche Fristen, vor deren Ablauf
gehandelt werden muss) und § 903 ABGB stehen in `Grundlagen/Fristende.lean` mit Rechtsprechung; danach wäre etwa am Montag,
30. März 2026 (Ende Samstag, 28. März), oder am 2. November 2026 die Handlung rechtzeitig.
**Korrektur:** Entweder `Regel.art5` bzw. die Fristfunktion für Handlungen verwenden, oder im Modulkopf begründen, warum
Art 5 hier nicht oder nur als eine Lesart gilt.

### 7. § 16 Abs 5 Satz 2 wird wie Satz 1 gelesen, ohne Hinweis
Für den überörtlichen Dienst nennt der Text nur „der gleiche Anspruch auf Entschädigung“: weder den Schadenersatz noch die
vier Wochen ausdrücklich. `adressat` und `anspruchGewahrt` wenden beides an.
**Korrektur:** Als Lesart nennen; für Schadenersatz gegen das Land `offen` erwägen.

### 8. `Zeuge.pflicht`: Verständigung bei unmöglicher Rettung
Mit `moeglich = .nein` und `kannMitEigenenKraeften = .nein` (Nichtschwimmer) ist das Ergebnis `offen`. § 15 Abs 2 spricht
gerade von dem, der „nicht in der Lage“ ist, mit eigenen Kräften zu helfen. Liest man „Verpflichtete“ streng nach der
Bedingung „möglich und zumutbar“, bleibt für Abs 2 nur die teilweise mögliche Hilfe. Der Docstring nennt die
Gegenlesart nicht.
**Korrektur:** Beide Lesarten ausdrücklich nennen (Verständigung als Auffangpflicht gegen `offen`) und ein Beispiel mit
`moeglich := .nein` ergänzen. § 95 StGB bleibt daneben.

### 9. Fehlende Voraussetzungen unter „Nicht modelliert“
§ 5 Abs 11 (bei Abschluss nach §§ 6 und 7 Anerkennung der Disposition durch die LSZ und vorheriger Vertrag mit ihr) wird
nirgends genannt; `Gemeindevertrag.wirksamkeit` gibt ohne ihn `wirksam`. § 7 Abs 1 („sofern diese Rettungsorganisation die
Erfüllung dieser Aufgaben voraussichtlich gewährleistet“) fehlt in `Vertraege.lean` ebenfalls.
**Korrektur:** Beides eintragen oder als Eingabe führen.

### 10. `duldungspflicht` übergeht den Weg über § 17 Abs 2
`duldungspflicht true false true .nein = .nein`. Fordert der Einsatzleiter nach Rücksprache namens der Behörde auf, führt
`Beirat.einsatzleiterDarf` die Duldung aber als `offen`. Die beiden Module widersprechen sich, und nirgends steht, ob
`aufforderungBehoerde` eine solche Aufforderung umfasst (auch bei Hilfe und Beistellung).
**Korrektur:** Im Docstring festlegen; für die Duldung bei Rücksprache ohne Behördenorgan `offen`, oder die Funktion
ausdrücklich auf § 16 Abs 4 beschränken.

### 11. Frage zur Wertanpassung am 2. Jänner 2027
Die Antwort „Nein“ gilt für das Gesetz. Ob eine nach der früheren Fassung erlassene Verordnung selbst eine Anpassung enthält,
ist offen (die Verordnung wurde nicht abgerufen; `Beitrag.lean` sagt das im Geltungsbeginn selbst).
**Korrektur:** „Nach dem Gesetz nicht mehr; was die geltende Verordnung anordnet, ist nicht geprüft.“

## Klasse 3

12. **§ 17 Abs 2:** Der Verweisbefund trifft zu (Duldung steht in § 16 Abs 4, Abs 2 enthält nur Verbote). Die Aufzählung im
    Text nennt die Duldung aber ausdrücklich; die Lesart „der Wortlaut der Aufzählung geht vor“ (`ja`) sollte neben `offen`
    stehen.
13. `einwohnerzahlWirktAb`: § 12 Abs 7 gilt „ab dem Jahr 2025“; die Funktion nennt das nicht.
14. `rateRechtzeitig`: „Für 2024 gilt Abs 8 (keine Termine)“ ist zu stark; Abs 8 Z 2 verweist für Juli bis Dezember auf
    „die Bestimmungen dieses Gesetzes“, also womöglich auch auf den 31. Oktober. Nur `offen` begründen.
15. `standortZulaessig`: „können bei Bedarf“ ist eine Befugnis; dass schon die zweite Organisation Bedarf braucht, als
    Lesart nennen (der Docstring spricht nur von drei).
16. Frage zum 31. März: „bei der Gemeinde“ setzt den örtlichen Rettungsdienst voraus; beim überörtlichen ist das Land
    Adressat. In der Antwort ergänzen.
17. `rueckwirkendZulaessig` für ein früheres Jahr: Ob Verordnungen ohne gesetzliche Ermächtigung überhaupt rückwirken
    dürfen (allgemeines Verfassungsrecht), wurde nicht geprüft; als Grund für die offene Antwort vermerken.
18. „Rechtsprechung“ in `Pflichten`, `Beirat`, `Vertraege`, `Besonderer`: Die drei Suchen zielen nicht auf §§ 11, 14, 15 oder
    17; „in diesen Suchen keine Entscheidung“ schreiben.
19. Zitatform: Eigene Wörter stehen in „…“ (Suchwörter, „Beginn an einem beliebigen Tag ab dem Einsatz“, „Offen“); nach
    Hausstil ‚…‘.

## Ohne Befund

Die Normzitate in „…“ stimmen wörtlich. Die Fassungsgrenzen (30. 6./1. 7. 2024, 24./25. 10. 2025, 22./23. 12. 2026), die
Rückwirkung für 2026, die Sitzzahl des Beirats, § 4 Abs 2 und 3 und § 10 Abs 1 (Anspruch) stimmen mit der eigenen Lösung
überein. Die Grenztage: Anerkennung am 1. März 2025 (Ende Sonntag, 1. März 2026), Vertragsende 31. Mai 2025 (31. August) und
30. November 2024 (28. Februar 2025), Termine 2026 (30. April, 31. Oktober), Beginn 2. März (30. März) und 28. Februar 2026
(28. März); zur Verschiebung siehe Fund 6.

Prüfblatt, stichprobenweise: § 8 (Verordnungsauftrag) und § 19 (Daten) zu Recht ohne Wirkung auf die modellierten
Ergebnisse; bei „§ 5 Abs 2 bis 5 nicht“ ist Abs 4 und Abs 11 zu beachten (Funde 2 und 9), ebenso § 7 Abs 1 (Fund 9).
Die gespeicherte VwGH-Suche „Rettungsorganisation Anerkennung Burgenland“ zeigt wie angegeben drei Treffer zu 2000/11/0190
(Erkenntnis, zwei Rechtssätze); die gespeicherte LVwG-Burgenland-Suche keinen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Frage zum 2. September 2025 fragt nun nach der Rechtzeitigkeit; kein Verbot des späteren Abschlusses. |
| 2 | § 5 Abs 4 im Kopf von `BgldRDG/Anerkennung` zitiert, beide Lesarten genannt; Frage, Befund in `BgldRDG/Besonderer` und Vergleich mit 1995 angepasst. |
| 3 | `Stand.vertragVersaeumt` zählt einen nach dem Prüfungstag liegenden Vertrag nicht; `frist_vertrag_spaet` verlangt `v ≤ heute`; Beispiel ergänzt. |
| 4 | Bei Anerkennung kraft Gesetzes (§ 5 Abs 8, § 10 Abs 4) ergibt ein festgestellter Grund `offen`. |
| 5 | Feld `geldUndSachleistungen` als „geregelt, soweit zu erbringen“ dokumentiert. |
| 6 | Die vier Handlungsfristen verwenden `rechtzeitigAvgOderArt5`; `offen` nur, wo Art 5 EuFrÜb und § 33 AVG auseinandergehen. Beispiele angepasst. |
| 7 | Lesart zu § 16 Abs 5 Satz 2 im Kopf von `BgldRDG/Pflichten`. |
| 8 | Beide Lesarten zu § 15 Abs 2 im Docstring von `Zeuge.pflicht`, Beispiel ergänzt. |
| 9 | § 5 Abs 11 und § 7 Abs 1 unter „Nicht modelliert“. |
| 10 | Docstring von `duldungspflicht` grenzt § 17 Abs 2 ab. |
| 11 | Frage auf „nach dem Gesetz“ eingeschränkt, Verordnung als nicht geprüft genannt. |
| 12 bis 19 | Gegenlesart zu § 17 Abs 2, „ab dem Jahr 2025“, Begründung für 2024, Lesart zum Bedarf, Land als Adressat, Verfassungsrecht nicht geprüft, Reichweite der Suchen, Zitatformen: in Docstrings, Köpfen und Antworten ergänzt. |

Keine Rechtsauskunft.
