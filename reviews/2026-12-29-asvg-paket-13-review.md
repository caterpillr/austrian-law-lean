# Review ASVG Paket 13 (§§ 315 bis 337), Commit 09412f9a7

**Funde: K1: 1 · K2: 6 · K3: 5 · K4: 4**

Inoffiziell, keine Rechtsauskunft. Pfade relativ zu `AustrianLawLean/`.

## K1: falsches Rechtsergebnis

### K1.1 `ersatzBehandlung` erstattet den ganzen Aufwand (ASVG/ErsatzVersicherungstraeger315.lean:127)
Bei eingetretener Arbeitsunfähigkeit liefert die Funktion `aufwandCent` (Beispiel: `ersatzBehandlung true 7000 = 7000`).
§ 317 Abs 1: „Als Ersatz nach § 315 und § 316 Abs. 1 ist für jeden Kalendertag der Behandlungszeit zu leisten“ (½, 1½, 1¾ Krankengeld; Aufwendungen nur bei Anstaltspflege ohne Krankengeldanspruch). Abs 2 ordnet nur den Wegfall an. Außerdem gibt `ersatzJeTag .keine` das halbe Krankengeld auch dann, wenn nie Arbeitsunfähigkeit eintrat: zwei Antworten auf dieselbe Frage.
**Vorschlag:** `ersatzJeTag` erhält `arbeitsunfaehigkeitEingetreten` (ohne: 0); `ersatzBehandlung` streichen oder nur den Wegfall ausgeben (`none` bei Eintritt); Satz und Beispiel anpassen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 `ersatzAus` verliert den Rückfall auf die Pension (ASVG/Sozialhilfeersatz324.lean:231)
`.wegenKrankheit → krankenversicherung`, `.bestattung → unfallversicherung`, ohne Rücksicht darauf, ob dort ein Anspruch besteht. § 327: „Ersatz für jede Leistung der Sozialhilfe im Sinne des § 324, für die nicht schon ein Ersatzanspruch nach § 325 oder nach § 326 besteht“; § 326 Abs 1 verlangt für die Unfallversicherung den Arbeitsunfall. Wer ohne Krankengeldanspruch wegen Krankheit unterstützt wird, oder die Bestattung nach einem Nicht-Arbeitsunfall, fällt unter § 327.
**Vorschlag:** Eingabe „Anspruch nach § 325 bzw. § 326 besteht“; sonst Pensionsversicherung.

### K2.2 `traegtAmEnde`/`ersetzt` gelten auch zwischen ÖGK und AUVA (ErsatzVersicherungstraeger315.lean:90, 93)
`ersetzt .krankenversicherung 29 = some .unfallversicherung`. § 319a Abs 1: „zwischen diesen Versicherungsträgern sind die §§ 315 bis 319 nicht anzuwenden.“ Das ist der Regelfall; `einzelnZuVerrechnen` sagt dazu das Gegenteil.
**Vorschlag:** `oegkUndAuva` als Eingabe (dann `none` bzw. eigene Ausgabe „Pauschbetrag“), ebenso bei § 317 Abs 2.

### K2.3 Kopf zu § 332: Verzicht falsch dargestellt (ASVG/Legalzession332.lean:62)
„RS0084950 behandelt ihn nur zur deutschen Vorläuferbestimmung“ legt nahe, zu § 332 gebe es nichts. RS0083656 (7Ob16/95, Norm ASVG § 332): »Ein vor dem schädigenden Ereignis gegenüber dem Schädiger abgegebener Verzicht des Sozialversicherten auf alle seine Schadenersatzansprüche ist gegenüber dem Sozialversicherer nicht wirksam.« (Suche »Verzicht«, 6 Treffer; nur Rechtssätze.)
**Vorschlag:** Satz ersetzen, Fall rechnen (Verzicht vor dem Ereignis wirkt nicht) oder unter „Nicht modelliert“ nennen.

### K2.4 `Regress.unbegrenzt` für jeden Nicht-Kollegen (Legalzession332.lean:184)
`regressKollege false .keines false 0 = .unbegrenzt`. § 332 Abs 5 beschränkt nur Kollegen (Abs 6 Mitschüler); für andere sagt er nichts, ohne Verschulden oder Gefährdungshaftung besteht oft gar kein Anspruch, und eine Gefährdungshaftung kann Höchstbeträge haben.
**Vorschlag:** Ausgang `.keineBeschraenkungNachAbs5`.

### K2.5 Frage „Holt sich die Krankenkasse das Geld …“: unbedingtes „Ja“ (Fragen/PensionImHeimUndRegress.lean:41)
Die Frage setzt nur „Jemand hat Sie verletzt“ voraus. Kein Übergang bzw. kein Regress beim Anspruch nach § 333 (§ 332 Abs 3), beim leicht fahrlässigen Kollegen ohne Verkehrsmittel (Abs 5) oder ohne Haftung. Der Satz zeigt nur ein Zahlenbeispiel. Zudem unverständlich: „wird der gekürzte Schaden zuerst an die Versicherung verteilt“.
**Vorschlag:** „Ja, soweit Sie Ersatz verlangen können und die Versicherung leisten muss; beim Arbeitskollegen und Dienstgeber gelten Grenzen. Haben Sie Mitschuld, bekommt die Versicherung ihre Leistungen zuerst aus dem gekürzten Ersatz.“

### K2.6 Frage zur 13./14. Pension: „Ja“ aus einer Bedingung, die der Satz nicht trägt (PensionImHeimUndRegress.lean:33)
§ 105 Abs 2: „so werden die Sonderzahlungen nur geleistet, wenn sie dem Berechtigten ungeschmälert zukommen.“ Der Satz beweist `true → s`, `false → 0`, also gerade, dass auch nichts gezahlt werden kann. Das „Ja“ ist als Auslegung vertretbar (RS0107691 erwähnt den 20-%-Anteil „plus Sonderzahlung“), steht aber weder im Modul noch im Satz.
**Vorschlag:** „Sie gehen nicht auf die Sozialhilfe über; ausgezahlt werden sie nur, wenn sie ungeschmälert bei Ihnen ankommen.“ RS0107691 lesen und im Kopf nennen. Ob Ländergesetze die Sonderzahlungen beim Kostenbeitrag heranziehen, ist nicht geprüft.

## K3: fehlende Prüfung

* **K3.1** `uebergang324` (Sozialhilfeersatz324.lean:140): § 324 Abs 3 Satz 3 vergleicht je Angehörigem („dem unterhaltsberechtigten Angehörigen verbleibende Teil“) mit dem Richtsatz. Bei zwei Angehörigen gleicht eine Summeneingabe den Fehlbetrag des einen mit dem Überschuss des anderen aus. Liste je Angehörigem oder als Annahme/„Nicht modelliert“.
* **K3.2** `geltendmachungRechtzeitig` (ErsatzVersicherungstraeger315.lean:173): „ohne sein Verschulden“ ist `Bool`; nach PAKET.md `Wertung`.
* **K3.3** Frühjahr 2020 weder bei §§ 319, 320b, 330 noch bei § 337 genannt; bei § 320b (sechs Jahre ab letzter Leistung 2020) noch heute erheblich. Mindestens unter „Nicht modelliert“.
* **K3.4** `haftet334` (DienstgeberRegress334.lean:86): kein Merkmal „Arbeitsunfall oder Berufskrankheit“ und keine ausgewiesene Annahme dazu.
* **K3.5** § 332: Der Zeitpunkt des Übergangs ist weder gerechnet noch als nicht modelliert genannt; er entscheidet über Vergleich und Verzicht (vgl. K2.3).

## K4: Text

* `ersatzGebuehrt` (Sozialhilfeersatz324.lean:92) prüft nur die Schranke des § 324 Abs 2; der Name verspricht „gebührt“ (`true` allein aus dem Fehlen eines Hindernisses). Umbenennen.
* Sozialhilfeersatz324.lean:35: RS0125165 betrifft § 327; die Verwendung für `pension` in § 324 Abs 3 als Analogie kennzeichnen (dort trägt „Zulagen“ der Wortlaut).
* Befund 1: „bleibt ein Teil der Pension und die Sonderzahlungen“ → „bleiben“.
* `bestimmterInhaltGilt`, `einzelnZuVerrechnen`, `leistungserbringer` geben im Kern ihre Eingabe zurück und tragen `@key` (vom Autor teils begründet); vertretbar, aber schwach.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `traegtAmEnde`, `ersetzt` | §§ 315, 316 Abs 1 | Tagesgrenze stimmt; § 319a fehlt (K2.2) |
| `ersatzOhneArbeitsunfall` | § 316 Abs 2 | stimmt |
| `ersatzJeTag`, `bemessungKrankengeld` | § 317 Abs 1, 5 | Faktoren stimmen; Abs 2 nicht verbunden (K1.1) |
| `ersatzBehandlung` | § 317 Abs 2 | falsch (K1.1) |
| `ministeriumBestimmt` | § 318 Abs 1 | stimmt |
| `geltendmachungRechtzeitig` | § 319 | Fristen stimmen (K3.2) |
| `pauschbetrag319a` | § 319a Abs 2 | stimmt; 2027 wie 2026 Eingabe (Festsetzung nicht gesucht) |
| `rechtzeitig320b` | § 320b | stimmt (K3.3) |
| `uebergangVorRichtsatz`, `grenzeProzent` | § 324 Abs 3 S. 1, 2 | 80/50/je 10 stimmt, zwei Lesarten offen ausgewiesen |
| `uebergang324` | S. 3 | K3.1 |
| `empfaenger` | § 324 Abs 3, 4 | stimmt |
| `ersatzAus` | §§ 325 bis 327 | Abweichung (K2.1) |
| `abzug329`, `geldErsatzRechtzeitig`, `sachErsatzRechtzeitig` | §§ 329, 330 | stimmt |
| `uebergang` | § 332 Abs 1, 3 | stimmt |
| `regressKollege` | § 332 Abs 5, 6 | Kollegenfall stimmt; Restfall K2.4 |
| `anteil336` | § 336 | stimmt |
| `haftet334`, `ersatz334`, `geschuldet334`, `renteForderung`, `verzichtMoeglich` | § 334 | stimmt (K3.4) |
| `zurechnung335`, `haftetPersoenlich`, `traegerStehtDienstgeberGleich` | § 335 | stimmt; Repräsentant als Rechtsprechung ausgewiesen |
| `rechtzeitig337`, `verjaehrung337Abs2` | § 337 | stimmt; „übrige“ ist eine Lesart von „Im übrigen“ |

**Fristenzeile** § 337 Abs 1: drei Jahre ab erster rechtskräftiger Feststellung, freies Ende offen: stimmt.
**§§ 330a, 330b:** kein Widerspruch zu den Sozialhilfemodulen gefunden (Vermögen, nicht Einkommen).
**Werkzeuge:** `stellen.py --streng` (vier Module) 0 Fehler, 0 Warnungen; `zitate.py` OK; `vorpruefung.py` (gegen den Vorgänger-Commit) 5 Hinweise, vom Autor begründet.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate. §§ 321 bis 322b nur überflogen. Ländergesetze zu Sonderzahlungen im Heim nur für Salzburg angesehen. VwGH, VfGH, Entscheidungstexte nicht abgefragt. `hinweise.py`, `kernlogik.py`, Stichprobe früherer Reviewfunde (keine mitgeliefert) nicht durchgeführt. Festsetzung des Pauschbetrags 2026/2027 nicht gesucht.
