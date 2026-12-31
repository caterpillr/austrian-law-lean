# Review vor dem PR: Wacheorgane in Salzburg, Gewässeraufsichtsorgane in der Steiermark, 31. 12. 2026

Gegenstand: `SbgWacheorganeG/Wacheorgane.lean`, `SbgBergNaturwachtV/Bestellung.lean`,
`StmkGewaesserAufsichtG/Bestellung.lean`, `Fragen/AufsichtsorganeSbgStmk.lean`. Methode: erst eigene Antworten und Grenzfälle aus
den Gesetzestexten, dann Vergleich mit dem Code. Zusätzlich gelesen: Salzburger Naturschutzgesetz 1999 § 56 (`LSB40023203`).
Der Build wurde nicht ausgeführt. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Die Schwellen (sechs Monate, ein Monat, zwei Bestrafungen, Hälfte, halbe Stunde) stimmen. Die
wesentlichen Funde: Das Salzburger Landes-Wacheorganegesetz gilt kraft § 56 Abs 2 NSchG auch für Naturschutzwacheorgane, das
Modell hält das für offen. Dazu eine missverständlich benannte Wertung, eine nicht im Text stehende Voraussetzung und eine zu
weit gefasste Frage.

## Funde

### Klasse 2

1. **`SbgBergNaturwachtV`: `Bewerber`, `voraussetzungen`, `untersagungMoeglich`, Dateikopf „Annahmen“; Befundtext zum Paket.**
   Das Modell sagt, die Verordnung übernehme § 2 Abs 2 des Landes-Wacheorganegesetzes nicht ausdrücklich, ob die Regel gelte,
   bleibe offen. § 56 Abs 2 des Salzburger Naturschutzgesetzes 1999 ordnet aber an, dass sich „Die Bestellung und Vereidigung
   sowie die organisationsrechtliche Stellung der Naturschutzwacheorgane“ sinngemäß nach den für öffentliche Wacheorgane
   geltenden Rechtsvorschriften richtet. § 1 des Landes-Wacheorganegesetzes nennt Wacheorgane für Natur- und Landschaftsschutz
   selbst. Gegenbeispiel: nicht getilgte Verurteilung wegen einer vorsätzlichen Tat mit zwölf Monaten Höchststrafe, alle
   Wertungen `ja`: `voraussetzungen` liefert `ja`, richtig ist `nein`. Ebenso ist `untersagungMoeglich false _ = nein` zu eng:
   Während eines Strafverfahrens nach § 2 Abs 2 erlaubt § 8 Abs 3 des Landes-Wacheorganegesetzes die vorläufige Untersagung
   auch ohne Enthebungsverfahren. § 56 Abs 2 nennt zudem die Volljährigkeit (durch `eigenberechtigt` praktisch erfasst).
   Vorschlag: `verurteilungen : List SbgWacheorganeG.Verurteilung` in `Bewerber`, bei `ausschlussFestgestellt` `nein`;
   Untersagung mit dem zweiten Weg (Strafverfahren, Notwendigkeit) ergänzen; Kopf und Befund berichtigen; § 56 als Quelle und
   im Stand führen; Satz und Gegenbeispiel dazu.
2. **`SbgWacheorganeG.Bewerber.weitereBestrafungen`.** `ja` bedeutet im Modell „steht der Bestellung nicht entgegen“
   (`musterBewerberJa`). Der Name und der Kommentar („Gesamtwürdigung der sonstigen Verurteilungen und Bestrafungen“) legen das
   Gegenteil nahe: Wer keine weiteren Bestrafungen hat und `nein` einsetzt, erhält `nein`. Außerdem ist die Vertrauenswürdigkeit
   aus anderen Gründen als Bestrafungen nirgends eine Eingabe (`eignung` schließt sie ausdrücklich aus), obwohl § 2 Abs 2
   Satz 2 sagt „auch danach“. Vorschlag: Feld `vertrauenswuerdigImUebrigen`, Kommentar: „`ja`: im Übrigen vertrauenswürdig,
   auch nach Würdigung der sonstigen Bestrafungen“.
3. **`SbgBergNaturwachtV.untersagungMoeglich`, Parameter `notwendig`.** § 23 Abs 3 der Verordnung verlangt keine
   Notwendigkeit („kann die Landesregierung … vorläufig untersagen“). Die Voraussetzung stammt aus § 8 Abs 3 des
   Landes-Wacheorganegesetzes. `untersagungMoeglich true nein = nein` behauptet, die Befugnis fehle. Vorschlag: während des
   Enthebungsverfahrens besteht die Befugnis (`ja`), die Ausübung des Ermessens getrennt benennen; die Notwendigkeit nur für
   den Weg über § 8 Abs 3 (Fund 1) verlangen.
4. **`Fragen.AufsichtsorganeSbgStmk.fr_aufs_frage_sbg_verurteilung`.** Die Frage lässt weg, dass die Tat „nicht nur auf
   Verlangen des Verletzten verfolgt wird“. Für ein Delikt mit Privatanklage und Strafdrohung bis zu zwölf Monaten ist die
   Antwort „Nein“ falsch; der Satz setzt `nurAufVerlangen := false` still voraus. Vorschlag: in die Frage aufnehmen: „… und die
   nicht nur auf Verlangen des Verletzten verfolgt wird“.

### Klasse 3

5. **`StmkGewaesserAufsichtG`, § 9 Abs 2.** Bei der Wiederbestellung früherer bundesrechtlich bestellter Organe kann vom
   Kenntnisnachweis abgesehen werden. Die Möglichkeit ist nicht befristet; „Der Stichtag liegt vor dem Geltungsbeginn; kein
   Rechenschritt“ trifft nur den Funktionsverlust. `kenntnisNachweis` und damit `voraussetzungen` können `nein` liefern, wo das
   Gesetz ein Absehen erlaubt. Vorschlag: Eingabe (frühere Bestellung, Ermessen) oder unter „Nicht modelliert“ richtig nennen.
6. **„Organisation“ als Grund trotz Zahlen (`SbgBergNaturwachtV`, „Nicht modelliert“).** § 6 Abs 3 (Schild „Einsatzleiter“ ab
   fünf beteiligten Organen), §§ 14, 15, 17, 18 (Mindestzahl der Einberufungen, bis zu vier gewählte Mitglieder, drei Jahre),
   §§ 19 und 21 (drei Jahre) sind rechenbar. § 7 Abs 2 enthält bedingte Befugnisse, nicht nur Ermessen; sie stehen heute in
   § 56 Abs 3 NSchG teils anders. Gleiches gilt für die Strafbeträge (§ 10 Landes-Wacheorganegesetz, § 24 der Verordnung).
   Vorschlag: als „noch nicht modelliert“ führen statt als ohne Rechenregel.

### Klasse 4

7. **Dateikopf `StmkGewaesserAufsichtG`.** „§ 3 (ohne Stand-Eintrag, seit 27. Mai 1987)“ ist eine Arbeitsnotiz; § 3 ist in
   `kenntnisNachweis` modelliert. Vorschlag: Dokumentnummer `LST40014606` nennen, Stand-Eintrag anlegen, `@key` für § 3 Abs 2
   setzen. Unter „Nicht modelliert“ steht bei § 2 Abs 1 ein einzelnes schließendes Anführungszeichen.
8. **Dateikopf `SbgWacheorganeG`.** „die vier Voraussetzungen Z 2 bis Z 4“ sind drei.
9. **`SbgBergNaturwachtV.bnw_zwei_ausfaelle_enthebung`.** Der Kommentar „sobald vor dem 1. September 2017 nicht gerechnet
   wird“ ist unverständlich; gemeint ist „für Stichtage ab dem 1. September 2017“. Der Satz trägt nur die Zahl 2.
10. **Fragen.** `fr_aufs_frage_sbg_schulungen`: § 23 Abs 2 sagt „ist … zu entheben“, die Antwort sagt nur „rechtfertigt“; dass
    zwei Versäumnisse als „wiederholt“ gelten, ist eine Lesart und sollte dort stehen. `fr_aufs_frage_sbg_enthebung_wegfall`:
    „Sie seines Amtes entheben“ → „Sie Ihres Amtes entheben“.
11. **Fehlende Grenzsätze.** Kein Beispiel für `eigenberechtigt := false` (alle drei Module), `rechtskraeftig := false`,
    `vorsaetzlich := false`, `geldstrafeEntsprechend := true`, ungerade Mitgliederzahl in `beschlussfaehig` (2 und 3 von 5) und
    den 15./16. September 2006 bei `voraussetzungen` der Verordnung.
12. **Hinweis zum Gesetzestext.** § 10 Abs 3 des Landes-Wacheorganegesetzes verweist für das Tragen des Dienstabzeichens auf
    „§ 4 Abs. 2“; das Tragen regelt § 4 Abs 4. Vor einem Eintrag unter „Fehler“ wären die Fassungen des § 4 zu lesen.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | § 56 Abs 2 Salzburger Naturschutzgesetz im RIS gelesen: Ausschluss nach § 2 Abs 2 Landes-Wacheorganegesetz und Untersagung im Strafverfahren in der Verordnung ergänzt (Lesart mit Gegenlesart), Norm im Stand. |
| 2 | Feld in `vertrauenswuerdigImUebrigen` umbenannt. |
| 3 | Untersagung im Enthebungsverfahren ohne Notwendigkeitsprüfung. |
| 4 | Frage ergänzt. |
| 5 | Kopf berichtigt: für früher bundesrechtlich Bestellte ist `kenntnisse` nicht mit `nein` einzugeben. |
| 6 | Als noch nicht modelliert geführt. |
| 7 bis 10 | Berichtigt; Stand-Eintrag für § 3 angelegt. |
| 11 | Ein Beispiel zum Ausschluss ergänzt; die übrigen Grenzfälle bleiben ohne eigenes Beispiel. |
| 12 | Nicht als Fehler geführt; die Fassungen des § 4 sind nicht gelesen. |
