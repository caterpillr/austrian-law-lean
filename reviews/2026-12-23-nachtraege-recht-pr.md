# Zweites Review: Nachträge zu BauRG §§ 1, 3, 7, DHG § 6 und SchBG § 18 Abs 3

Stand 23. Dezember 2026. Zuerst Gesetzestext, Fragentexte und Signaturen gelesen und eigene Antworten notiert, dann Modell
und Materialien. Kein `lake`-Lauf. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1. Ein Fund der Klasse 2, ein Fund der Klasse 3, zwei der Klasse 4.

Die eigenen Antworten stimmen mit dem Modell überein bei: Bestimmtheit des Bauzinses (offen; bei Grundwertbindung nein),
Annuitäten alle zwei Jahre (offen; gleichmäßige Raten nein), Vergütung bei entschuldbarer Fehlleistung (Frist nur als Lesart),
Fristende 15. Juli 2027, Antrag im Jänner (sechs Zehntel, 1 137 Euro). Abweichend nur Fund 1 und 2.

**Quellen:** Die geprüften Zitate aus AB 653 und RV 631 BlgNR X. GP, RV 1280 BlgNR XV. GP und ErläutRV 350 BlgNR XIII. GP
stehen in den gescannten Originalen (Texterkennung), die Aussage zu RV 831 ebenso. Das Beispiel in ErläutRV 350 (Antrag
Anfang November) widerspricht dem Mitzählen des Antragsmonats nicht. RS0055087, RS0034575 und RS0034629 stimmen mit den
gespeicherten Rechtssätzen überein.

**Prüfblätter:** Nachgelesen wurden drei Punkte zum DHG: § 1 (nur Geltungsbereich, trägt), § 5 (nennt nur die Rechte aus den
§§ 2 bis 4, trägt für die Frist mit dem Vorbehalt aus Fund 2) und Art II 1965 (Abs 1 im Abschnitt `## Geltungsbeginn`, Abs 2
in der Annahme). Die Abfragen der Judikatur zu § 7 BauRG wurden **nicht wiederholt** (der erlaubte Zugang nimmt sie nicht an);
die Trefferzahlen und 1 Ob 239/53 sind hier ungeprüft.

## Klasse 2

1. **Vereinbarung am Tag der Erhebbarkeit gilt als „während des Laufes“** (`DHG/Fristen.lean`, `ausgangVerlaengert`,
   Zeile 208; `beispiel_verlaengerung`, Zeilen 238 und 244). § 6 DHG lässt die sechs Monate „nach Ablauf des Tages, an dem sie
   erhoben werden können“, laufen. Am 15. Jänner 2027 läuft die Frist also noch nicht. Die Bedingung
   `v.vereinbartAm.toTag < erhebbar.toTag` behandelt diesen Tag dennoch wie den Lauf: Vereinbarung am 15. Jänner bis
   30. September, Klage am 30. September ergibt `bestehtNachParagraph6`, für den 14. Jänner und eine Klage am 1. September
   dagegen `none`. Nach der eigenen Regel des Modells (vor Beginn des Laufes ist die Wirkung nicht geregelt) müsste auch der
   15. Jänner `none` ergeben.
   Vorschlag: `≤` statt `<`, das Beispiel auf den 16. Jänner als ersten Tag umstellen und den 15. Jänner mit `none` zeigen;
   Annahme „Verlängerung“ („vom Tag der Erhebbarkeit“) und Docstrings anpassen.

## Klasse 3

2. **Offen gelassene Frage wird im Ergebnis entschieden** (`DHG/Fristen.lean`, Annahme „Verlängerung“, Zeile 87;
   `ausgangVerlaengert`; `Fragen/Dienstnehmerhaftung.lean`, `frage_frist_verlaengern`, Zeile 60). Die Annahme sagt, ob § 5 DHG
   oder Art II Abs 2 eine Verlängerung zulasten des Dienstnehmers hindert, sei offen. Die Funktion kennt aber nicht, wessen
   Anspruch verlängert wird, und liefert auch für eine Forderung des Dienstgebers ein festes `bestehtNachParagraph6`. Die
   Frage „Kann mein Chef die Frist mit mir verlängern?“ antwortet ohne Vorbehalt mit Ja, obwohl gerade diese Wortwahl den Fall
   einschließt, dass der Chef etwas vom Dienstnehmer will. Außerdem ist „die Quellen zu § 6 sagen dazu nichts“ zu knapp:
   RS0032716 (Normen DHG §§ 5 und 6) lässt nach Schadenseintritt Vergleich und konstitutives Anerkenntnis trotz § 5 zu und
   sagt, § 6 stehe einer gütlichen Einigung nicht im Wege. Über eine Verlängerung der Frist entscheidet er nicht.
   Vorschlag: Entweder die Anspruchsrichtung als Eingabe führen (Forderung gegen den Dienstnehmer nach dem gesetzlichen Ende
   `none`), oder den Vorbehalt in den Docstring der Funktion und in die Antwort der Frage setzen; RS0032716 in der Annahme
   nennen.

## Klasse 4

3. **„Monotonie in beiden Wertungen“** (`BauRG/Bestellung.lean`, `## Befunde`, Zeile 137). `zulaessig_monoton` und
   `entschieden` führen jetzt fünf Wertungen.
   Vorschlag: „Monotonie in allen Wertungen der Bestellung“.
4. **Rundung der Monate nicht festgelegt** (`BauRG/Erloeschen.lean`, `Tilgungsart`, `tilgungsartPasst`, Zeilen 182 und 192).
   „`0` steht für kürzer als einen Monat“ legt nahe, dass volle Monate gezählt werden. Dann wäre ein Abstand von zwölf Monaten
   und zwei Wochen `12` und damit `ja`, obwohl er länger als ein Jahr ist.
   Vorschlag: „angefangene Monate“ schreiben (kürzer als ein Monat ist dann `1`).

## Ohne Fund

Die Sätze in `BauRG/Bestellung.lean` passen zu ihren Docstrings; ihre Voraussetzungen sind durch `muster` und
`bauzins_offen` erfüllbar. Der Befund „schadet dem Anspruchsteller nie“ ist auf geregelte Fälle und echte Verlängerungen
gedeckt. Die Änderung am SchBG betrifft nur Text; er sagt nicht mehr, als die Materialien zur Fassung 1972 tragen, und nennt
den nicht gelesenen Ausschussbericht.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| Klasse 2: Verlängerung am Tag der Erhebbarkeit | behoben: Der Lauf beginnt am Tag danach (`ausgangVerlaengert`), Beispiel und Annahme angepasst |
| Klasse 3: § 5 DHG und Anspruchsrichtung | Vorbehalt in Annahme, Docstring von `ausgangVerlaengert` und Antwort der Frage; keine neue Eingabe |
| Klasse 4: „beide Wertungen“ in `BauRG/Bestellung.lean` | behoben |
| Klasse 4: ganze statt angefangene Monate in `BauRG/Erloeschen.lean` | behoben |
