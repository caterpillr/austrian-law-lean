# Semantisches Review vom 25. Dezember 2026: ZDG Bezüge, Pflichten und Vertrauensperson

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

Alle neu: `AustrianLawLean/ZDG/Bezuege.lean`, `AustrianLawLean/ZDG/Pflichten.lean`, `AustrianLawLean/ZDG/Vertretung.lean`,
`AustrianLawLean/Fragen/ZivildienstBezuege.lean`.

## Prüfumfang

* Zuerst nur Normtext, Fragen und Signaturen; eigene Antworten und Grenztage notiert, dann mit dem Modell verglichen. Gleich sind die
  Grenztage zu § 22 Abs 1a (1. 10. / 2. 10. 2026), § 31 Abs 5 (5. 6. 2026), § 31 Abs 4 ab 10. 1. 2026, § 76b Abs 8 (30. 9. 2026) und
  § 37 Abs 1a (Ende am 2. 6. 2026). Abweichungen stehen unten.
* Die Wortlaut-Zitate „…“ der drei Modulköpfe stehen wörtlich im Normtext.
* Rechtsprechung: Rechtssätze zu §§ 22, 27, 28, 31, 32, 34 gelesen bzw. durchgesehen, die Abfrage ‚ZDG §31‘ (VwGH) wiederholt (wieder 8 Treffer).
  § 55 HGG 2001 im RIS nachgelesen.
* Kein `lake build`, kein `#eval`: Die Gegenbeispiele sind von Hand nachgerechnet.

## Gesamturteil

Zitate, Beträge, Prozentsätze und die meisten Grenzwerte stimmen. Nicht fertig: § 22 Abs 1a und Abs 2 Satz 3 sind bereits in anderen
Modulen formalisiert und kommen hier mit anderem Ergebnis ein zweites Mal; die Einstellung nach § 31 Abs 4 ist bei Abwesenheit ab einem
Monatsersten falsch; eine Spannung beruht darauf, dass § 55 HGG 2001 nicht gelesen wurde.

**Funde: Klasse 1: 3, Klasse 2: 11, Klasse 3: 6, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 1.1 | `ZDG/Bezuege.lean`, `einstellung` (Z. 298) | Ob die Abwesenheit länger als ein Monat ist, wird mit Fristende am Tag vor `ablauf` geprüft (Rückkehr am gleichbezeichneten Tag ist genau ein Monat), der folgende Monatserste aber aus dem Monat von `ablauf` gebildet. Beginn 1. 1. 2026: Die Frist endet mit dem 31. 1., einzustellen ist ab 1. 2. Das Modell beginnt am 1. 3. `einstellung ⟨2026,1,1⟩ ⟨2026,2,15⟩` = `none` (richtig: Februar), Rückkehr 3. 3.: nur März (richtig: Februar und März). Auch der Kopf (‚bis zum gleichbezeichneten Tag‘) passt nicht zur Rechnung. | Den letzten Tag der Frist (`ablauf` minus 1 Tag) bilden und daraus den folgenden Monatsersten; wer die Zählweise für offen hält, gibt beim Monatsersten `offen` aus. Beispiel mit Beginn am Monatsersten. |
| 1.2 | `ZDG/Pflichten.lean`, `bescheidBeheben`, `weisungAblehnbar`; gegen `ZDG/Zuweisung.lean`, `zuBeheben`, und `ZDG/Strafen.lean`, `ablehnenDarf` | Beide Sätze sind schon modelliert (samt `@key p22/abs1a/satz1` und `p22/abs2/satz3`), und die Ergebnisse widersprechen sich. Antritt vorgesehen 1. 4. 2027, erfolgt 3. 5.: `zuBeheben` gibt `offen`, `bescheidBeheben .art5` gibt `nein`. Weisung ohne Bezug zum Zivildienst oder nur verwaltungsstrafrechtlich verboten: `ablehnenDarf` gibt `offen`, die neue Funktion kennt den Fall nicht und gibt bei `strafgesetzwidrig = .nein` ein `nein`. Auch der Stichtag weicht ab (1. 11. 2010 gegen 1. 1. 2019). | Beide neuen Definitionen samt Sätzen und `frage_weisung` streichen oder auf die vorhandenen Funktionen setzen; im Kopf auf `ZDG.Zuweisung` und `ZDG.Strafen` verweisen. Prüfblatt berichtigen. |
| 1.3 | `ZDG/Vertretung.lean`, `rangfolge` (Z. 87); `Fragen/ZivildienstBezuege.lean`, `frage_wahl` | § 37b Abs 1 sieht Vertrauenspersonen erst ab fünf Zivildienstleistenden vor (das Modul selbst: `unter_fuenf`). `frage_wahl` bestellt bei zwei Personen eine Vertrauensperson und einen Stellvertreter; `rangfolge` kennt weder die Schwelle noch die Zahl aus `stellvertreterZahl`. | `rangfolge` über `stellvertreterZahl am leute.length` führen (`none` unter fünf); die Frage mit mindestens fünf Personen stellen. |

## Klasse 2: Irreführend oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 2.1 | `ZDG/Bezuege.lean`, Spannung ‚Rückforderung nur ohne guten Glauben‘ (Z. 76), `uebergenussErsatz`; `frage_guter_glaube` | Die Spannung besteht nicht. § 55 Abs 1 HGG 2001 (`NOR40218296`), den § 32 Abs 5 Satz 2 ausdrücklich für anwendbar erklärt, lautet: „Zu Unrecht empfangene Beträge (Übergenüsse) sind, soweit sie nicht im guten Glauben empfangen worden sind, dem Bund zu ersetzen.“ Es braucht keine Analogie zur Vorgängerbestimmung. Die Antwort ‚Nein‘ stimmt, ihre Begründung nicht. | Spannung streichen; § 55 Abs 1 im Kopf zitieren, VwGH 96/11/0136 nur als Bestätigung; Docstring der Frage auf § 32 Abs 5 Satz 2 stützen. |
| 2.2 | `ZDG/Bezuege.lean`, `fahrtkostenZ7`, `erloschen`, `monatsfahrten`; `## Nicht modelliert` (Z. 96) | § 31 Abs 1 letzter Satz: Mit der bundesweiten Netzkarte gilt der Ersatz als abgegolten. Der Kopf sagt ‚Netzkarte; nur als Eingabe‘, eine solche Eingabe gibt es in keiner Funktion. `fahrtkostenZ7 120 .nein = .ja` gilt also auch für jemanden mit KlimaTicket, der nichts bekommt. | Eingabe `netzkarte : Bool` für den Ersatz (Abs 7 bleibt nach dem Text unberührt), mit Beispiel; bis dahin als Annahme nennen. |
| 2.3 | `ZDG/Bezuege.lean`, `rueckreise_ohne_nachweisfrist`, `erloschen`, Befund; `frage_heimreise_beleg` | § 31 Abs 7 (als nicht modelliert geführt, ändert aber ein Ergebnis): In schlecht versorgten Gebieten gibt es Ersatz auch für Z 2, und „Die Frist für die Geltendmachung eines derartigen Anspruches richtet sich nach den Bestimmungen des Abs. 5.“ Ob die drei Tage dort für die Rückreise gelten, ist offen. ‚kann daran nicht scheitern‘ gilt für alle Eingaben nicht. | Befund, Satz und Frage auf Reisen außerhalb des Abs 7 einschränken oder Eingabe `ohneVerkehrsanbindung` mit Ergebnis `offen` für Z 2. |
| 2.4 | `ZDG/Bezuege.lean`, `fahrtkostenZ7`, `unterbringung_oder_fahrtkosten` | Der Docstring sagt ‚über Abs 1 Z 2 sagt Abs 2 nichts‘, der Code gibt bei `artErfordert = .ja` trotzdem `nein`. Nach dem Wortlaut von Abs 2 (an Abs 1 Z 1 geknüpft) ist das Zusammentreffen von kurzer Fahrt und erforderlicher Unterbringung eine offene Lesart. | Bei `.ja` und höchstens 120 Minuten `offen`, oder die Lesart ausdrücklich nennen und mit Gegenlesart zeigen. |
| 2.5 | `ZDG/Pflichten.lean`, `haftung`; `frage_schaden_bund` | Alle drei Absätze des § 24 setzen „bei Erbringung der Dienstleistung“ voraus. Weder Eingabe noch Annahme: Für einen Schaden in der Freizeit liefert das Modell Organhaftpflicht. | Eingabe `beiDienstleistung : Wertung` (ohne sie `none`) oder Annahme im Docstring, in Befund und Frage. |
| 2.6 | `ZDG/Pflichten.lean`, `geheimzuhalten` | § 23 Abs 2 Satz 1 erfasst nur Tatsachen, die „ausschließlich aus ihrer Dienstleistung“ bekannt wurden; die Voraussetzung fehlt, anderweitig Bekanntes gilt als geheim zu halten. Satz 2 (Dienst- und Betriebsgeheimnisse auch nach dem Ausscheiden) fehlt und steht nicht unter `## Nicht modelliert`. | Eingabe `nurAusDienst`; Satz 2 modellieren oder ausweisen. |
| 2.7 | `ZDG/Vertretung.lean`, `stellvertreterZahl`, Kopfzitat, `abstimmungNoetig` | §§ 37b ff gelten nach § 37b Abs 1 für „Zivildienstpflichtige, die einen ordentlichen Zivildienst leisten“. Diese Voraussetzung fehlt in Code und Kopf; das Zitat beginnt erst danach. | Eingabe oder ausdrückliche Annahme; Zitat ergänzen. |
| 2.8 | `ZDG/Bezuege.lean`, `anspruchRechtzeitig` | Eine Verjährungsfrist wird mit der Regel `regel` still verschoben oder nicht; Docstring und Kopf nennen keine Lesart. `AGENTS.md` 3.2 verlangt bei Verjährungsfristen `offen` zwischen beiden Enden (so auch `HGG.Verjaehrung.fristEnde`). Beispiel: Dienstende 15. 2. 2026, Ende rechnerisch Samstag, 15. 8. 2026, `.art5` gibt am 17. 8. `ja`. | `Ende` zwischen rechnerischem und verschobenem Tag. |
| 2.9 | `ZDG/Pflichten.lean`, `beschwerdeRechtzeitig` | Ebenso die Höchstfrist ‚jedenfalls aber zwei Jahre‘: Sie wird wie die Jahresfrist verschoben, ohne Gegenlesart. | Die zweite Grenze zwischen beiden Enden `offen`. |
| 2.10 | `ZDG/Bezuege.lean`, `auszahlungSpaetestens` | § 32 Abs 8 (als nicht modelliert geführt, ändert aber ein Ergebnis): Im Einsatz nach § 21 Abs 1 darf von den Auszahlungsfristen abgewichen werden. Die Funktion nennt den Monatsersten ohne diese Einschränkung. | Parameter `Dienst` (bei `.einsatz21` `none`) oder Annahme im Docstring. |
| 2.11 | `ZDG/Bezuege.lean`, `einstellung` | Die Lesart, Satz 2 gelte auch bei Krankheit und Freistellung (etwa vier Wochen nach § 23a Abs 6 samt weiterer Abwesenheit), ist fest verdrahtet; der Grund der Abwesenheit ist keine Eingabe, und kein Satz zeigt die Gegenlesart (Satz 1 als Ausnahme). | Eingabe für den Grund, bei Krankheit oder Freistellung `offen`. |

## Klasse 3: Prosa und Ungenauigkeit

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `neuesAbzeichenKostenlos`, `zuteilungZulaessig` | „nur dann“ und „nur mit Zustimmung“ sind notwendige Bedingungen; das Modell gibt bei Erfüllung `ja` (`AGENTS.md` 3.2: dann nicht schon ‚ja‘). | `offen` statt `ja`, oder die Lesart begründen. |
| 3.2 | `ZDG/Vertretung.lean` und `ZDG/Pflichten.lean`, `## Geltungsbeginn` | ‚seit 19. Juli 2024 (§ 76c Abs 39)‘: Abs 39 nennt im RIS-Text kein Datum, sondern „tritt mit XX. XXXX 202X in Kraft“. Der 19. 7. 2024 stammt aus den RIS-Metadaten. Außerdem sagt der Kopf, die Funktionen gäben für früher `none`; `rangfolge` und `erlischt` haben keinen Stichtag. | Quelle des Datums nennen; den Platzhalter als Kandidaten für `site/fehler/` prüfen (Kundmachung BGBl. I Nr. 104/2024 ansehen); Satz einschränken. |
| 3.3 | `ZDG/Pflichten.lean`, Befund ‚Die Jahresfrist wird durch den späten Wegfall nicht verlängert‘, `beschwerde_zwei_jahre` | Die Überschrift passt nicht: Gezeigt wird, dass die Zweijahresgrenze eine noch laufende Jahresfrist abschneidet. Der Beleg ist ein Zahlenbeispiel, kein Allsatz; ‚Kenntnis erst danach‘ (nach Ablauf) kommt darin nicht vor. | Überschrift ändern; Allsatz beweisen oder ‚zum Beispiel‘ schreiben. |
| 3.4 | `haftung`, Fall `.dritter .nein` | Das Ergebnis `dienstnehmerhaftpflicht` betrifft nur das Verhältnis zum Rechtsträger, nicht den Anspruch des Dritten; der Ergebnistyp unterscheidet das nicht. | Eigener Konstruktor für das Innenverhältnis. |
| 3.5 | `bestattungTraegtBund` | Identität; `nein` folgt nur aus dem Schweigen des § 36. | Streichen oder `nein` als ‚nicht geregelt‘ führen und die weiteren Merkmale (notwendige Kosten, Ort im Inland) aufnehmen. |
| 3.6 | `kostentraeger` | Docstring nennt die Reisen der Vertrauensperson; `Reise` hat dafür keinen Konstruktor. Damit ist auch die sinngemäße Dreitagefrist nach § 31 Abs 8 nicht abfragbar. | Konstruktor ergänzen oder Docstring kürzen. |

## Klasse 4: Stil

| Nr. | Stelle | Fund |
|---|---|---|
| 4.1 | `rangfolge`, `abberufen`, `dreissigstelAntritt` | Unmögliche Eingaben werden still gerechnet (ungeordnete Liste, mehr Ja-Stimmen als Teilnehmende, Antritt am 31. bei 28 Tagen). |
| 4.2 | `antritt_grenzen` | Zweimal in diesem Paket (`Bezuege`, `Pflichten`). Weitere neue Satznamen kommen schon anderswo im Projekt vor (`einstellung_grenzen`, `verjaehrung_grenze`, `nachweis_grenze`, `abberufung_grenzen`, `aufrunden_grenzen`, `frage_guter_glaube`); `AGENTS.md` verlangt eindeutige Namen. |
| 4.3 | `frage_grundverguetung_september` | ‚ab dem 6. oder später‘ ist doppelt. |
| 4.4 | `frage_schaden_bund` | ‚bei Erbringung der Dienstleistung‘ ergänzen (siehe 2.5). |

## Prüfblatt

Drei als nicht modelliert oder wirkungslos geführte Stellen nachgelesen: § 31 Abs 7 ändert ein Ergebnis (2.3), § 32 Abs 8 ändert ein Ergebnis
(2.10), § 33 (Kranken- und Unfallversicherung) ändert keines. Falsch ist außerdem, dass § 22 nur in diesem Paket modelliert sei (1.2).

## Erledigung

| Fund | Entscheidung |
|---|---|
| 1.1 | Behoben: beide Monatsenden gerechnet (gleichbezeichneter Tag und Vortag), bei Abweichung `offen`; Beispiel 1. Jänner bis 15. Februar. |
| 1.2 | Behoben: eigene Funktionen zu § 22, ihre Sätze, Frage und Schlüssel entfernt; es gelten `ZDG.Zuweisung.zuBeheben` und `ZDG.Strafen.ablehnenDarf`. |
| 1.3 | Behoben: `rangfolge` hängt an `stellvertreterZahl`, unter fünf Personen `none`; Frage mit fünf Personen. |
| 2.1 | Behoben: Spannung gestrichen, Frage und Rechtsprechungsteil nennen § 55 Abs 1 HGG 2001. |
| 2.2 | Behoben: `ersatzAbgegolten` (Netzkarte, schlecht angebundene Gebiete). |
| 2.3 | Behoben: Eingabe `unterversorgt`; Rückreise dort `offen`, Befund und Frage eingeschränkt. |
| 2.4 | Behoben: `offen`, wenn die Art des Dienstes die Unterbringung erfordert. |
| 2.5 | Behoben: Eingabe `beiDienstleistung`, sonst `none`. |
| 2.6 | Behoben: Eingabe `nurAusDienst`; Satz 2 als nicht modelliert geführt. |
| 2.7 | Behoben: Zitat und Kommentar nennen den ordentlichen Zivildienst; die gezählten Personen sind als solche beschrieben. |
| 2.8, 2.9 | Behoben: beide Enden (rechnerisch und verschoben), dazwischen `offen`; Beispiele. |
| 2.10 | Behoben: Parameter `Dienst`, im Einsatz nach § 21 Abs 1 `none`. |
| 2.11 | Behoben: bei Krankheit oder Dienstfreistellung `offen`. |
| 3.1 | Behoben: notwendige Bedingung erfüllt ergibt `offen`. |
| 3.2 | Annahme zum 19. Juli 2024 im Kopf genannt; `erlischt` hat den Stichtag, `rangfolge` ebenso. Keine Seite unter `site/fehler/` angelegt. |
| 3.3 | Behoben: Überschrift des Befunds an den Satz angepasst. |
| 3.4 | Behoben: eigener Ausgang `dienstnehmerhaftpflichtInnen`. |
| 3.5 | Behoben: außerhalb des Tatbestands `offen`. |
| 3.6 | Behoben: Konstruktor `vertrauensperson`. |
| 4.1 | `abberufen` gibt bei unmöglichen Zahlen `none`; `rangfolge` zählt die Liste selbst; `dreissigstelAntritt` nimmt den Tag im Monat unverändert (Eingabe aus einem Datum). |
| 4.2 | Behoben: Satznamen umbenannt. |
| 4.3, 4.4 | Behoben. |

Nachträglich (Datumsprüfung im Gate): Die fallbezogenen Funktionen haben jetzt einen Stichtag nach dem Beginn der jeweiligen Fassung
(Kopfzeile des RIS-Dokuments) und geben davor `none` oder `offen`, mit Grenzbeispielen (`vor_geltungsbeginn` und die Beispiele in
`ZDG.Pflichten`). Diese Änderung entstand nach der Durchsicht.
