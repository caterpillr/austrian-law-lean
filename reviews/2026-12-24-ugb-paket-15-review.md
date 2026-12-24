# Review UGB Paket 15 (§§ 655 bis 709, Branch ugb-15, eab6ab357)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif**. Es gibt zwei Ergebnisse gegen den Text (B1, B2), beide eng begrenzt und behebbar. Nach deren Behebung und den Punkten der Klasse 2 wäre ‚nach kleinem Fix‘ erreicht.

Zahl je Klasse: Klasse 1: 2 · Klasse 2: 5 · Klasse 3: 4 · Klasse 4: 7.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 656 Abs 2 Z 2** (`p656/abs2/z2`), `UGB/KonnossementBeweisFrachtmenge.lean:129–137`, Beispiel Z. 153: Bei verpackten Gütern mit ‚Inhalt unbekannt‘ ergibt `vermutungUebernahme` für `.art`, `.masszahlGewicht` und `.wert` weiterhin `ja`. Art, Stückzahl oder Gewicht des Verpackten sind aber sein Inhalt (‚100 Kartons Batterien, Inhalt unbekannt‘: Die Vermutung für ‚Batterien‘ bleibt nach dem Modell bestehen), und Z 2 nimmt die Vermutung „hinsichtlich des Inhalts“ weg.
   Richtig: Die Angabe als ‚Inhalt‘ oder ‚Verpackung/Äußeres‘ unterscheiden; Art, Maß, Zahl, Gewicht und Wert, soweit sie den Inhalt betreffen, unter Z 2 nehmen (ist das unbekannt: `offen`). Das Beispiel Z. 153 und die Wortlautfrage im Kopf anpassen.

2. **§ 658 Abs 2** (`p658/abs2`), `UGB/ErsatzHoeheHoechstbetrag.lean:109`: `.nichtErreicht` gibt fest `(.reiseende, .ankunft)`. Abs 2 ersetzt nur den Ort; wird das Schiff am Ort des Reiseendes entlöscht, gilt nach Abs 1 der „Beginn der Löschung“, die Ankunft nur ohne Entlöschung. Der Kopf sagt das selbst richtig, der Code nicht.
   Richtig: Bei nicht erreichtem Bestimmungsort nach Entlöschung am Reiseende unterscheiden. `bezugKurs661` darf bei Ankunft bleiben.

### Klasse 2 (fehlende Voraussetzung, unehrlicher Ergebnistyp)

3. **§ 706 Z 4 Satz 1** (`p706/z4/satz1`), `UGB/HavereiEinordnung.lean:264`, Satz `nothafen_706`: `gemeinsameGefahr = nein` mit notwendiger Ausbesserung ergibt ‚grosse‘. Die Ausbesserung steht als „insbesondere“-Beispiel innerhalb des Tatbestands ‚Vermeidung einer gemeinsamen Gefahr‘; dass sie ohne diese Gefahr genügt, trägt der Wortlaut nicht.
   Richtig: in dieser Lage `offen`.

4. **§ 663 Abs 2 Z 4 mit § 663a** (`p663/abs2/z4`, `p663a/t1`), `UGB/FreizeichnungsverbotVerfrachter.lean:113–137`: `chartepartie = ja` schaltet das Verbot ohne Rücksicht darauf ab, wem gegenüber die Klausel wirken soll, auch gegenüber dem Dritten nach Begebung des Konnossements. § 663a lässt § 662 gerade ab dieser Begebung gelten; die Ausnahme ‚auf Chartepartien‘ betrifft die Urkunde zwischen den Vertragsparteien.
   Richtig: Eingabe ‚zwischen den Parteien der Chartepartie / gegenüber dem Konnossementinhaber‘; im zweiten Fall höchstens `offen`.

5. **§ 708** (`p708/t1/satz1`), `UGB/HavereiSchadensberechnung.lean:177–178`, Satz `ausser_708_gdw`: Außerhalb der großen Haverei ist das Ergebnis `nein` (‚bleibt nicht außer Ansatz‘), obwohl Docstring und Satzkommentar sagen, § 708 sage dort nichts.
   Richtig: `offen` oder ‚nicht geregelt‘.

6. **§ 706 Z 4 Satz 4** (`p706/z4/satz4`), `UGB/HavereiSchadensberechnung.lean:113–117`: `ausbesserungVollendbarIn = none` steht für ‚Grund ist keine Ausbesserung‘ und wird zwangsläufig auch für ‚Ausbesserung, vollendbare Zeit unbekannt‘ verwendet; dann werden alle Tage angerechnet.
   Richtig: die beiden Fälle trennen, bei unbekannter Zeit keine Zahl.

7. **§ 706 Z 5 Satz 2** (`p706/z5/satz2`), `UGB/HavereiEinordnung.lean:200–203`: `.belohnung` ist ohne Bedingung ‚grosse‘. Der Satzbau „falls eine Person der Schiffsbesatzung … verwundet oder getötet wird, die Heilungs- und Begräbniskosten sowie die … Belohnungen“ stellt auch die Belohnungen unter die Bedingung; § 553b Abs 2 und § 554 Abs 2 geben sie nur bei Schaden oder Tod. Außerdem sagt der Kopf ‚Das Modell rechnet keine Belohnung‘, die Funktion ordnet sie aber ein.
   Richtig: dieselbe Bedingung wie bei Heilung und Begräbnis, mindestens `offen` ohne sie; Kopfsatz auf ‚keine Höhe‘ ändern.

### Klasse 3 (schwacher Satz, Lücke in der Verkettung)

8. **§§ 667, 669** `UGB/UeberfahrtsgeldRuecktritt.lean:130–137` und 222–230: `ruecktrittsrecht669` gibt nie `nein`. Verkettet (`ueberfahrtsgeld z (.ruecktritt (ruecktrittsrecht669 .reisende beispielRuhig))`) ist der gewöhnliche Rücktritt `offen`, obwohl kein Umstand des § 669 vorliegt; der Kopf sagt, dann gelte § 667. Ebenso ist `.verfrachterTrittZurueck .nein` so nie erreichbar. Richtig: die Eingabe als ‚Rücktritt nach § 669 / nicht nach § 669‘ fassen, wobei feststehend fehlende Fälle zu ‚nicht nach § 669‘ führen.
9. **§§ 666, 667** Z. 224: Die im Kopf behauptete Lesart (§ 667 Abs 1 geht bei Krankheit oder Zufall in der Person vor) steht nicht im Code. `nichtRechtzeitigAnBord` hat keinen Grund als Eingabe; wer krank zurückbleibt, bekommt je nach gewähltem Konstruktor ‚voll‘ oder ‚halb‘, kein Satz hält den Vorrang fest. Richtig: Grund als Eingabe oder Konstruktor als ‚ohne Grund des § 667‘ beschreiben und den Vorrang als Satz zeigen.
10. **§ 709 Abs 1 Satz 4** `UGB/HavereiSchadensberechnung.lean:196–201`: `taxe = none` heißt laut Docstring ‚Aufnahme nicht ausführbar‘; eine bloß unbekannte Taxe lässt sich nicht eingeben und würde durch die Kosten ersetzt. Richtig: eigener Wert für ‚unbekannt‘ oder im Docstring ausschließen.
11. **§ 657 Abs 1** `UGB/KonnossementBeweisFrachtmenge.lean:170–188`: `Abweichung657` kennt kein ‚unbekannt‘; ob eine abweichende Bestimmung vorliegt, ist Auslegungsfrage. Richtig: vierter Wert mit Ergebnis `offen`.

### Klasse 4 (Prosa)

12. Köpfe `ErsatzHoeheHoechstbetrag`, `FreizeichnungsverbotVerfrachter` (auch die anderen Module und der Paketbericht): ‚formell geltendes Recht ohne praktischen Anwendungsfall‘ ist sachlich falsch. 7Ob116/17k (20. 4. 2018, OGH) wendet § 662 und § 663 Abs 2 Z 2 UGB an, in 7Ob212/10t (29. 6. 2011, OGH) sprachen die Vorinstanzen nach § 660 zu, und 6Ob295/98w (25. 3. 1999, OGH) nennt die §§ 664 ff das anzuwendende österreichische Seehandelsrecht. Richtig: ‚selten angewendet‘ mit diesen Belegen.
13. Kopf `UeberfahrtsgeldRuecktritt`, Rechtsprechung: ‚Im Volltext der Entscheidung kommen die §§ 666 bis 670 nicht vor‘ ist falsch; 6Ob295/98w nennt »Überfahrtsgeld (§ 666 HGB)« (ohne Auslegung).
14. Hamburger Regeln in drei Köpfen ohne Fundstelle und Tag. Laut RIS: ‚Übereinkommen der Vereinten Nationen von 1978 über die Beförderung von Gütern auf See‘, BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994. Der Hinweis gehört auch in die Konnossement-Köpfe auf main (§§ 642 bis 654; Teil IV des Übereinkommens regelt Beförderungsurkunden).
15. Zitierzeichen: Unionsrechtswortlaut (Art. 14 VO 974/98) und das Entscheidungszitat ‚10.000 ATS = 726,73 EUR‘ stehen in ‚…‘ statt in „…“ bzw. »…«.
16. § 704: Der Befund am Satz `beitrag_704_gdw` sagt ‚entfällt genau beim …‘, ohne die Lesart zu nennen (nur unter ‚Wortlautfragen‘ genannt).
17. § 702 Abs 3: Die Beschränkung der Reederhaftung nach § 486 („nach Maßgabe der §§ 485, 486“) wird weder gerechnet noch als nicht gerechnet genannt.
18. `hoechstbetragCent`/`ersatzJeEinheitCent`: Welcher Tag `tag` ist (Schaden, Zahlung, Urteil), sagt kein Docstring.

## Zusatzfragen

**1. §§ 656, 657.** Empfänger: Konnossement; Befrachter: Frachtvertrag; andere: nicht geregelt. Stimmt. Vermutung nur gegenüber dem Empfänger (sonst `offen`), stimmt. Z 1 nimmt sie ganz weg (Wortlaut; der Zusatz nach § 646 knüpft an § 645 Abs 2 an, Z 1 unterscheidet aber nicht nach Angaben). Z 2: ‚verpackt laut Konnossement‘ und ‚Inhalt unbekannt‘, Verknüpfung stimmt, Reichweite falsch (B1). ‚insbesondere‘: andere Angaben `offen`, stimmt. Abs 3 ist gewahrt. Anschluss an §§ 645, 646 auf main: kein Widerspruch (dort nur die Befugnis zum Zusatz). Frachtmenge: Voraussetzungen und Satz 2 stimmen (B11).

**2. §§ 658, 659.** Lage → Ort/Zeit: erreicht und entlöscht (Bestimmungsort, Löschungsbeginn) ✓; nicht entlöscht (Bestimmungsort, Ankunft) ✓; Reise endet anderswo (Reiseende, Ankunft) nur halb, B2; Schiffsverlust (Ort der Sicherheit, offen) vertretbar. Abzüge: Verlust mit Fracht, Beschädigung ohne ✓. Untergrenze null: Folge von ‚erspart … kommt in Abzug‘, im Kopf genannt. Spanne bei zwei Werten: vertretbar, der Text sagt ‚oder‘ ohne Rang. Eigene Zahlen (Cent): Verlust, Handelswert 120 000, gemeiner Wert 100 000, Zölle 5 000, Fracht 20 000 → (75 000; 95 000) ✓. Beschädigung 100 000/90 000, Verkaufswert 30 000, Zölle 5 000 → (55 000; 65 000) ✓.

**3. § 660/661.** Rechnung: 10 000 / 13,7603 = 726,7283… → 726,73 € ✓; Rundungsgrenzen 1 837 → 133 und 135 766 → 9 867 nachgerechnet ✓. Art. 14 VO 974/98 (gilt ab Ende der Übergangszeit, 31. 12. 2001 laut Art. 1) im Text gelesen ✓; Kurs (VO 2866/98) und Rundung (VO 1103/97) entsprechen dem bekannten Stand, ihr Text wurde nicht abgerufen. § 660 im RIS unverändert in Schilling; § 906 (gelesener Anfang) und § 907 enthalten keine Umrechnung; das 1. Euro-JuBeG wurde nicht gelesen (Titelsuche nicht eindeutig). 7Ob212/10t im Volltext: trägt den Kopf (Vorinstanzen 726,73 € nach § 660; OGH nur zu den Hamburger Regeln). Deckel je Packung oder Einheit, Schaden darunter ganz ✓; Ausnahme: Art **und** Wert, vor der Einladung, im Konnossement ✓ (die drei Merkmale vollständig). § 661: Ort und Zeit nicht umgedeutet; die §-244-Verweisung bleibt ungerechnet.

**4. §§ 662 bis 663b.**

| Lage | Text | Funktion |
|---|---|---|
| kein Konnossement, Ausschluss | Verbot greift nicht | nicht erfasst ✓ |
| Stückgut mit Konnossement, im Voraus, Verpflichtung der Aufzählung | unwirksam | ✓ |
| nachträglich | nicht erfasst | ✓ |
| andere Verpflichtung | nicht erfasst | ✓ |
| Schiffsgläubigerrecht daraus / Versicherungsabtretung | wie Ausschluss | ✓ |
| Raumverfrachtung, nicht begeben | § 662 noch nicht | ✓ |
| Raumverfrachtung, begeben | § 662 gilt | ✓ |
| Erweiterung ohne Aufnahme, mit Konnossement | unwirksam | ✓ |
| Erweiterung ohne Konnossement | Text unklar | `offen` ✓ |
| große Haverei; Z 1 (Tiere **oder** bezeichnet **und** befördert); Z 2 | Ausnahme | ✓ |
| Z 3 (nicht handelsüblich, gerechtfertigt, im Konnossement, ‚nicht an Order‘) | alle vier | ✓ |
| Z 4 Chartepartie, gegenüber Drittem nach Begebung | § 662 gilt (§ 663a) | nicht erfasst, B4 |

Folge: nur ‚diese Vereinbarung unwirksam‘, nichts hinzuerfunden. RS0132093 / 7Ob116/17k im Volltext: Zitat und Einordnung tragen (Verkürzung der Verjährung nach § 64 AÖSp im Anwendungsbereich des § 662 unzulässig, für die Zeit nach der Ausladung zulässig).

**5. §§ 664 bis 671.** Eigene Tabelle:

| Ereignis | vor Antritt: Text / Modell | nach Antritt: Text / Modell |
|---|---|---|
| nicht an Bord, Schiffer wartet nicht | voll / voll ✓ | voll / voll ✓ |
| nicht an Bord, Schiffer wartet | — / nicht geregelt ✓ | — / nicht geregelt ✓ |
| Rücktritt ohne § 669 | halb / halb ✓ | voll / voll ✓ |
| Tod, Krankheit, Zufall | halb / halb ✓ | voll / voll ✓ |
| Rücktritt nach § 669 (Reisender) | keines (Lesart) / keines | anteilig / anteilig ✓ |
| Rücktritt nach § 669 Abs 2 (Verfrachter) | keines (Lesart) / keines | anteilig / anteilig ✓ |
| Schiffsverlust (§ 668) | keines (Lesart) / keines | anteilig / anteilig ✓ |
| Ausbesserung (§ 671 Abs 1 Satz 1), abwartend oder nicht | — / nicht geregelt ✓ | voll / voll ✓ |

§§ 666/667 nebeneinander: B9. Die Lesart ‚vor Antritt nichts‘ ist tragfähig (Abs 2 „jedoch“, Umschluss aus der Auflösung) und im Kopf genannt, im Ergebnis selbst aber nicht erkennbar. § 669: Reisender in den zwei Fällen des Abs 1, Verfrachter bei Aufgabe in diesen Fällen oder beim Güterschiff, Begründung aus Abs 2 ✓ (B8). Hälfte als Spanne ab-/aufgerundet (10 001 → 5 000/5 001) ✓, Untergrenze 0 ✓, Anteil über 1 ohne Zahl ✓.

**6. §§ 672 bis 674.** Übernommen: §§ 606 bis 608 als Eingabe, Wertsachen nur mit Angabe von Art **oder** Wert ✓; nicht übernommen: `offen` ✓. `p673/abs1` und `abs3`: reine Weiterverweisungen ohne eigene Rechtsfolge, Grund trägt. Pfandrecht: nur solange zurückbehalten oder hinterlegt ✓ (‚Forderung offen‘ als Zusatz sachgerecht). § 676 (Verweis mit Wertungsvorbehalt) und § 678 (Vorbehalt für Landesrecht): zu Recht nicht modelliert.

**7. EU-Recht und Hamburger Regeln.** VO 392/2009 Art. 2 und 12 und VO 1177/2010 Art. 2 und 31 gelesen (CELLAR): Die Aussagen im Kopf stimmen; bei 1177/2010 deckt ‚vor allem‘ die weggelassenen Fälle (Ausschiffung mit Unionsbeförderer, Kreuzfahrt). Art. 2 der Hamburger Regeln gelesen: ‚gehen vor, wo sie gelten‘ passt; sie gelten nur zwischen zwei Staaten und nicht für Charterverträge. Fundstelle und Tag: B14, auch für Paket 14 bzw. die Konnossement-Module.

**8. §§ 700 bis 703, 706, 707.** § 706: Z 1 ✓; Z 2 mit Satz 3 ✓; Z 3 Satz 1, 2, 4 ✓ (ungewollte Abbringungsschäden bei unfreiwilliger Strandung `offen`, vertretbar), Satz 3 nur Verteilung und nur bei Untergangsabwendung und ‚reparaturunfähig‘ ✓; Z 4 Kostenarten und Bedingungen ✓, Grund B3, Dauer B6, Satz 5 ✓; Z 5 B7; Z 6 ✓; Z 7 beide Alternativen und Prämienpaar ✓. § 707 Z 1 bis 3 ✓, gehen § 700 vor ✓. Fehlt die gemeinsame Gefahr, greift ein Fall des § 706 nicht, soweit die Nummer sie nicht selbst ersetzt (über die Eingabe ‚Erfordernisse‘, ‚namentlich‘ ändert daran nichts). § 700 Abs 1 (Vorsatz nur bei Schäden, nicht bei Kosten) ✓; § 701 ✓; § 702: keine Vergütung **und** Haftung für den schuldigen Beteiligten ✓, Dritter `offen` ✓, Reeder nach § 485 ✓ (B17). § 703 ‚beide, je ganz oder teilweise‘ ✓.

**9. §§ 704, 705, 708, 709.**
* § 704, Entscheidung: Die Lesart **trägt**. ‚Nur dann … vollständig aufgehoben, wenn … ganz verloren‘ setzt den Totalverlust als den einen Fall vollständiger Aufhebung voraus; andernfalls gäbe es keinen. Als Lesart kenntlich machen (B16).
* § 706 Z 4, Entscheidung: Die Lesart **trägt nicht** → `offen` (B3).
* § 705: aufgehoben = min(‚hätte auch getroffen‘, Anspruch − Aufwendungen) ✓; 100 000 / 30 000 / 40 000 → verbleibt 70 000 ✓.
* § 708: drei Ziffern mit Rückausnahme Küstenschifffahrt nur für Z 1 ✓; Rahmen B5.
* § 709 von Hand: während der Reise, Taxe 100, Kosten 80 → 80; Taxe 100, Kosten 130 → 100; keine Taxe, Kosten 7 → 7; nicht während der Reise, Taxe 100 → 100, ohne Taxe keine Zahl. Zwei Posten (100/80, 100/130): je Posten 180, in Summe min(200, 210) = 200 ✓. Ohne Taxe und ohne Ausbesserung während der Reise ist ‚keine Zahl‘ wegen Abs 2 vertretbar und im Kopf genannt.

**10. Rechenprobe je Modul.** Fracht 120 Cent × 500 = 60 000 ✓; Ersatz und Deckel siehe 2 und 3; Verbot: Raumverfrachtung nicht begeben → nicht erfasst ✓; Überfahrtsgeld: 2/3 von 10 000 → (6 666; 6 667) ✓; Reisegut: Wertsache, nur Wert angegeben, Haftung ja → ja ✓; Einordnung: unfreiwillige Strandung, Abbringungskosten → große, Strandungsschaden → nicht große ✓; Schadensberechnung siehe 9.

**11. Nicht modellierte Stellen.** `p655/t1`: Erstreckung des § 654 auf die Auflösung; § 654 auf main verlangt keine Fortdauer des Vertrags, Grund vertretbar. `p663b/t1`: Ausnahme für die Reichspost, ohne heutigen Adressaten, vertretbar. `p665/t1`: bloße Befolgungspflicht, keine Frist oder Folge. `p673/abs1`, `abs3`, `p676/t1`, `p678/t1`: siehe 6. `p709/abs1/satz2`: Inhaltserfordernis der Taxe ohne Folge, trägt.

**12. Ergebnistypen.** Ausgeschlossen statt nicht geregelt: B5. `none` doppelt belegt: B6, B10. Fehlendes ‚unbekannt‘: B11. `Bool`: `schaetzort`, `massgebendCent`, `gegenueberLadungsbeteiligten` (aus § 485 übernommen), jeweils Tatsachenfragen, nicht beanstandet. Umkehrschluss: §§ 664, 672, 673 Abs 2, 669 sauber. Funktionen, die im Kern die Eingabe durchreichen: `.ueberBordOderKappen` (§ 706 Z 1) und `.leichtern` mit `.nein`, wegen der Gliederung nach Nummern hingenommen. `imVoraus` wird bei der Erweiterung bewusst nicht verwendet (dokumentiert).

**13. @key.** An allen Stellen wird gerechnet oder zugeordnet. Nur gebündelt: `p706/z1/satz2`, `z2/satz2`, `z6/satz2` (Postenlisten nicht unterschieden), `p670/abs3` (Anteil nach § 631 ist Eingabe).

**14. Rechtsprechung.**

| Nummer | Einordnung im Modul | passt? |
|---|---|---|
| RS0132093 (7Ob116/17k) | § 662 / § 663 Abs 2 Z 2 | passt |
| 7Ob212/10t | § 660 und Hamburger Regeln | passt |
| RS0111821 (6Ob295/98w) | Abgrenzung zur Miete, nicht gerechnet | passt; Nebensatz zum Volltext falsch (B13) |

VfGH (Haverei, Konnossement, Überfahrtsgeld; Rechtssätze und Texte): 0 Treffer. VwGH: nur ‚Konnossement‘ in Texten, 3 Treffer (Ro 2017/15/0022, 2002/17/0009, 98/17/0260) zu Abgaben- und Marktordnungsrecht, in Ausschnitten gesichtet; kein Ergebnis ändert sich.

**15. Widersprüche.** Zu den geprüften Seehandelsmodulen (Haftung §§ 606 bis 609 als Eingabe, § 485, § 556, §§ 645/646, § 654) keiner gefunden. § 674 ist eigenständig gegenüber den anderen Pfandrechtsmodulen; Ladeschein und Wertpapier-Pfandrecht wurden nicht gelesen.

## Werkzeuge
* `stellen --streng`: 69/69 Absätze, 98/98 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise; 2 Rechtssatz-Zitate geprüft.
* `zitate_gate`: keine Zeile zu den sieben Modulen (1 516 Fehlzitate, Bestand 1 581).
* `kernlogik`: die zwei Warnungen stammen aus anderen Dateien.
* `doppelte-saetze`, `spannung-namen`: ohne Ausgabe. Keine Spannungen geführt, daher keine ‚Art‘ zu prüfen. Jeder Kopf hat ‚Befunde‘.
* Mutation: nicht neu gelaufen (VM-Last); die Zahlen des Paketberichts sind nicht nachgeprüft.
* Grenztests: § 660 vorhanden; `anrechenbareAufenthaltstage` hat nur Schranken-Sätze, kein Zahlenbeispiel; Sätze namens `_gdw` sind teils keine Äquivalenzen (`ersatz_verlust_gdw`, `ersatz_beschaedigung_gdw`).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `massgebendeGrundlage` | § 656 Abs 1, 3 | stimmt |
| `vermutungUebernahme` | § 656 Abs 2 | Abweichung B1 |
| `uebernahmeWieBeschrieben` | § 656 Abs 2 Satz 1 | stimmt (Widerlegung `offen`) |
| `mengeEntscheidend`, `frachtNachKonnossementCent` | § 657 Abs 1 | stimmt, B11 |
| `einbegriffen657` | § 657 Abs 2 | stimmt |
| `bezug658` | § 658 Abs 1, 2 | Abweichung B2 |
| `bezugKurs661` | § 661 | stimmt |
| `wertSpanne`, `ersatzVerlustCent` | § 658 Abs 1 | stimmt |
| `ersatzBeschaedigungCent` | § 659 | stimmt |
| `centAusGroschen`, `hoechstbetragCent` | § 660 | stimmt, B18 |
| `ausnahme660`, `ersatzJeEinheitCent` | § 660 | stimmt |
| `verbotenNachArt`, `anwendbarLage662`, `pruefung662` | §§ 662, 663a | stimmt |
| `ausnahmeZ1`, `ausnahmeZ3`, `ausnahme663` | § 663 | Z 1 bis 3 stimmen; Z 4 B4 |
| `abtretungsbefugnis` | § 664 | stimmt |
| `fall669`, `ruecktrittsrecht669` | § 669 | stimmt, B8 |
| `aufgeloest`, `gewoehnlich`, `ueberfahrtsgeld` | §§ 666 bis 671 | stimmt, B9 |
| `betragCent` | §§ 667, 670 | stimmt |
| `ueberfahrtsgeldZaehltAlsFracht` | § 677 | stimmt |
| `anspruchVerloren671`, `wohnungsanspruch`, `bekoestigungsanspruch` | § 671 | stimmt |
| `entgeltReisegut` | § 672 | stimmt |
| `haftungReisegut` | § 673 Abs 2 | stimmt |
| `pfandrechtUeberfahrtsgeld` | § 674 | stimmt |
| `grundtatbestand700`, `einordnen` | §§ 700, 701, 706, 707 | B3 |
| `strandungEinordnung` | § 706 Z 3 | stimmt |
| `nothafenBedingung`, `geldBedingung` | § 706 Z 4, 7 | stimmt |
| `verteidigungBedingung` | § 706 Z 5 | Abweichung B7 |
| `lasten` | §§ 700 Abs 2, 701 Abs 2 | stimmt |
| `verteilungTrittEin` | §§ 703, 706 Z 3 Satz 3 | stimmt |
| `folgen702` | § 702 | stimmt, B17 |
| `beitragspflichtEntfaelltGanz` | § 704 | stimmt (Lesart, B16) |
| `aufgehobenCent`, `verbleibtCent` | § 705 | stimmt |
| `anrechenbareAufenthaltstage` | § 706 Z 4 Sätze 3, 4 | B6 |
| `ausbesserungInGrosseCent` | § 706 Z 4 Satz 5 | stimmt |
| `ausserZ1` bis `ausserZ3`, `ausserAnsatz` | § 708 | Ziffern stimmen; B5 |
| `schaetzort`, `massgebendCent`, `summeJePosten`, `summeSpanne` | § 709 | stimmt, B10 |

## Satz für Satz
In Ordnung: §§ 655, 657, 659, 660, 661, 662, 664, 665, 668, 670, 671, 672, 673, 674, 676, 677, 678, 700, 701, 703, 705, 707, 709 (kleine Punkte B10, B11, B18).
Mit Befund: §§ 656 (B1), 658 (B2), 663/663a (B4), 666/667/669 (B8, B9), 702 (B17), 704 (B16), 706 (B3, B6, B7), 708 (B5).

## Eigene Mutanten
Keine (laut Auftrag).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
* Kein Build, keine Mutation, kein Gate; Verhalten der Sätze nur gelesen.
* 1. Euro-JuBeG, Texte der VO 1103/97 und 2866/98, die Geltung der §-244-Verweisung in Österreich (etwa nach der 4. EVHGB).
* Die übrigen Entscheidungen aus den Wortsuchen (darunter 3 Ob 168/11v zum Konnossement als Beweisurkunde) und die 70 Normabfragen des Paketberichts.
* § 906 UGB nur am Anfang gelesen.

RIS-Schreibfehler (nur genannt, Hamburger Regeln): Art. 1 Z 7 „Person der an Order“, Art. 4 Abs 2 „übernommene hat“.

## Je Befund eine Zeile
1. K1 § 656 Abs 2 Z 2: Vermutung für Art/Menge des Verpackten bleibt trotz ‚Inhalt unbekannt‘.
2. K1 § 658 Abs 2: am Reiseende fest ‚Ankunft‘ statt Löschungsbeginn.
3. K2 § 706 Z 4: Ausbesserung ohne gemeinsame Gefahr → `offen`.
4. K2 § 663 Abs 2 Z 4: Chartepartie-Ausnahme auch gegenüber Dritten.
5. K2 § 708: `nein` außerhalb der großen Haverei.
6. K2 § 706 Z 4 Satz 4: `none` doppelt belegt.
7. K2 § 706 Z 5: Belohnung ohne die Bedingung.
8. K3 § 669: Verkettung liefert für gewöhnlichen Rücktritt `offen`.
9. K3 §§ 666/667: Vorrang-Lesart nicht im Code.
10. K3 § 709: unbekannte Taxe nicht darstellbar.
11. K3 § 657: keine unbekannte Abweichung.
12. K4 ‚ohne praktischen Anwendungsfall‘ widerspricht der Rechtsprechung.
13. K4 ‚§§ 666 bis 670 kommen nicht vor‘ falsch.
14. K4 Hamburger Regeln ohne BGBl. und Tag; fehlt in den Konnossement-Köpfen auf main.
15. K4 Zitierzeichen.
16. K4 § 704 Lesart im Satzbefund nicht genannt.
17. K4 § 486-Beschränkung unerwähnt.
18. K4 Bedeutung von `tag` undokumentiert.

Urteil: **nicht reif**.

## Erledigung

Jeden Befund am Normtext geprüft; alle tragen. `main` (mit Paket 14) ist eingemischt, die sieben Module bauten damit unverändert.

1. § 656 Abs 2 Z 2: Art, Maß/Zahl/Gewicht und Wert sagen jetzt, ob sie den Inhalt betreffen; verpackt mit ‚Inhalt unbekannt‘ nimmt die Vermutung nur dafür weg, die Zahl der Packungen bleibt, unbekannter Bezug ist `offen` (`inhalt_unbekannt_656`). Beispiele und Wortlautfrage berichtigt.
2. § 658 Abs 2: Ort (`ort658`) und Zeit (`zeit658`) getrennt; am Ort des Reiseendes gilt der Beginn der Löschung, ohne Entlöschung die Ankunft (`bezug_658_beispiele`).
3. § 706 Z 4: Ohne feststehende gemeinsame Gefahr ist der Nothafen wegen Ausbesserung `offen` (`nothafenGrund`); fehlen Gefahr und Ausbesserung, bleibt es bei keiner großen Haverei.
4. § 663 Abs 2 Z 4: neue Eingabe, ob die Klausel zwischen den Parteien der Chartepartie wirken soll; gegenüber dem Dritten nach Begebung gilt § 662 (`chartepartie_663a`).
5. § 708: außerhalb der großen Haverei `nichtGeregelt` (eigener Ergebnistyp `Ansatz708`).
6. § 706 Z 4 Satz 4: Grund in der Ausbesserung und vollendbare Zeit sind zwei Eingaben; bei unbekannter Zeit oder offenem Grund keine Zahl.
7. § 706 Z 5 Satz 2: Belohnungen unter derselben Bedingung wie Heilung und Begräbnis; Kopf sagt ‚keine Höhe‘.
8. § 669: `ruecktrittsrecht669` gibt `nein`, wenn feststehend kein Fall vorliegt; die Kette führt dann zu § 667 (`kette_669_667`).
9. §§ 666, 667: Grund des Ausbleibens ist Eingabe, Vorrang als Satz (`vorrang_667_vor_666`); die Lesart ‚vor Antritt nichts‘ heißt `keinesNachLesart`.
10. § 709: Taxe mit drei Werten (veranschlagt, nicht ausführbar, unbekannt); unbekannt gibt keine Zahl.
11. § 657: vierter Wert `unbekannt` mit Ergebnis `offen`.
12. Kopfsatz in allen 39 Seehandelsmodulen mit dem alten Satz ersetzt: selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. In den 32 älteren Modulen ist nur dieser Satz (und der Vorrang, siehe 14) geändert; kein Ergebnis ändert sich, daher keine Zeile in CORRECTIONS.md.
13. Satz zum Volltext von 6Ob295/98w berichtigt (§ 666 kommt als »Überfahrtsgeld (§ 666 HGB)« vor, ohne Auslegung).
14. Hamburger Regeln mit BGBl. Nr. 836/1993 und Inkrafttreten 1. 8. 1994 (RIS, Art. 2 nachgelesen) in den Modulen zur Güterbeförderung.
15. Das Entscheidungszitat steht in »…«; der Unionswortlaut bleibt in ‚…‘, weil das Zitat-Gate „…“ dort nicht prüfen kann.
16. § 704: Die Lesart steht am Satz.
17. § 486 als nicht gerechnet genannt.
18. Docstrings zu `tag`: Welcher Tag gilt, sagt § 660 nicht.

Außerdem: Sätze mit `_gdw` ohne Äquivalenz umbenannt (`ersatz_verlust_wert`, `ersatz_beschaedigung_wert`, `ausnahme_663_faelle`, `ausser_708_faelle`, `entgelt_666_667`); `vermutung_656_gdw` ist jetzt eine Äquivalenz. Doppeltes zu Paket 14: `betragCent` rechnet den Anteil mit `distanzfrachtCent`; die Berührungen mit §§ 621, 628, 645, 646 und 654 bleiben Eingaben, weil die dortigen Funktionen andere Fragen entscheiden.

### Geänderte Signaturen (für Paket 16)

- `Angabe656`: `art`, `masszahlGewicht`, `wert` haben das Argument `betrifftInhalt`; `inhaltVerpackterGueter` entfällt; neu `ausgenommenZ2`.
- `Abweichung657`: neu `unbekannt`.
- `Reiseverlauf658`: `bestimmungsortErreicht`, `nichtErreicht`, `schiffsverlust`; `bezug658 r entloescht`; neu `ort658`, `zeit658`.
- `Ausnahmen663`: neues Feld `zwischenParteienDerChartepartie` (letztes); neu `ausnahmeZ4`.
- `Ereignis.nichtRechtzeitigAnBord ohneZuWarten wegenKrankheitOderZufall`; `Geld.keines` heißt `keinesNachLesart`; neu `saeumig666`.
- `Verteidigungsposten.belohnung` hat ein Argument wie `heilungUndBegraebnis`; neu `nothafenGrund`.
- `anrechenbareAufenthaltstage a g grundInAusbesserung vollendbarInTagen : Option Nat`.
- `ausserAnsatz` liefert `Ansatz708`.
- `Position709.taxe : Taxe709`.

### Mutation

352 Mutanten, 293 gültig, 258 getötet, 35 überlebt, alle gleichwertig (32 vertauschte Argumente von `und`/`oder`, 3 Rundungsfälle). Einzelheiten im Paketbericht.

### Offen

Gate, Vollbau und Linkprüfung der Webseite.
