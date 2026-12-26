# Review: Vergaberechtsschutz der Länder, Gebühren, Gebührenersatz, Mutwillensstrafe (26. 12. 2026)

Gegenstand: `KtnVergRSG/Gebuehren`, `SbgVergKG/Gebuehren`, `BgldVergRSG/Gebuehren`, `StmkVergRSG/Gebuehren`, `VbgVergNG/Gebuehren`,
`LandesVergabe/Gebuehren` und `Fragen/VergabeGebuehren`. Die Fragen und Randfälle wurden zuerst allein aus den RIS-Texten im
Zwischenspeicher und den Rechtssätzen zu VwGH Ro 2021/04/0036 beantwortet, danach mit Code und Antworten verglichen. Inoffiziell,
keine Rechtsauskunft.

Nachgerechnet und bestätigt: die Gebührenstufen in Kärnten (samt stufenweiser Rundung) und Salzburg (vor und nach der Kundmachung, weiterer
Antrag, einstweilige Verfügung), die Höchstgrenzen der Mutwillensstrafe und ihre Verfahren, die zweite Voraussetzung beim Eilantrag
(„abzuweisen gewesen wäre“ nur in Kärnten und Salzburg), die Hälfteregeln in Vorarlberg, die Rückerstattung im Burgenland, die
Grenztage des Geltungsbeginns. Die Antworten der Fragen stimmen mit der eigenen Lösung überein. Eine wiederholte Abfrage beim VwGH
(‚LVergRG Stmk 2018 §31‘ und ‚LVergRG Bgld 2006 §23‘) ergab wie im Prüfblatt keine Treffer. Ein Build lief im Review nicht.

## Klasse 1: falsches Rechtsergebnis

1. `VbgVergNG/Gebuehren.lean`, `gebuehrenpflichtig` (§ 23 Abs 1): `.feststellung => none` („nicht geregelt“), dazu das Beispiel
   `gebuehrenpflichtig .feststellung = none`. In Vorarlberg ist das Feststellungsverfahren aber eine Art des Nachprüfungsverfahrens
   (§ 4 Abs 1: „Die Nachprüfungsverfahren beim Landesverwaltungsgericht sind Nichtigerklärungsverfahren (Abs. 2) oder
   Feststellungsverfahren (Abs. 3).“). „Nachprüfungsanträge“ in § 23 Abs 1 umfassen also Feststellungsanträge; sie sind
   gebührenpflichtig. Behebung: `.feststellung => some true`, Beispiel anpassen, im Kopf § 4 Abs 1 nennen (und bei § 24 Abs 4, dass der
   „Nachprüfungsantrag“ auch der Feststellungsantrag ist). Das Prüfblatt führt §§ 4 bis 21 als ohne Wirkung.

## Klasse 2: irreführende Aussage oder fehlende Bedingung

1. `KtnVergRSG/Gebuehren.lean`, Kopf, Modultabelle und `mutwillenHoechst`: Die Mutwillensstrafe im Nachprüfungsverfahren steht in
   **§ 21** K-VergRG 2018 (`LKT40012403`), nicht in § 19. § 19 (`LKT40012401`) ist die Nichtigerklärung von Entscheidungen. Falsch sind
   damit auch der Eintrag § 19 in `stand/K-VergRG-2018-20000328.json` (mit Hash und Notiz), die Übergabe und das Prüfblatt, das §§ 20
   bis 23 als ohne Wirkung führt. Der Wert (20.000 Euro, § 24 Abs 3 für die einstweilige Verfügung) stimmt. Behebung: überall § 21,
   Standeintrag § 19 entfernen, beim bestehenden Eintrag § 21 die Datei ergänzen.
2. `BgldVergRSG/Gebuehren.lean`, Befund „**Der Auftraggeber kann mehr als die Gebühr tragen müssen**“: Das ist falsch und wird vom
   eigenen Satz widerlegt. `ersatzBetragNachRueckzug` gibt höchstens die ganze Gebühr. Mehr als die Gebühr kann allenfalls der
   **Antragsteller zurückbekommen** (Hälfte vom Gericht, dazu Ersatz bis zur ganzen Gebühr). Behebung: Befund so fassen („offen, ob der
   Antragsteller zusammen mehr als die Gebühr zurückerhält“).
3. `BgldVergRSG/Gebuehren.lean`, `ersatzBetragNachRueckzug`: Die Funktion heißt „bei Zurückziehung nach Klaglosstellung“, hat aber
   weder die Klaglosstellung noch die Notwendigkeit als Eingabe. Sie gibt immer mindestens die halbe Gebühr als Ersatz aus, obwohl
   `ersatz` bei offener Notwendigkeit ‚offen‘ liefert. Behebung: `Erfolg` als Eingabe; ohne Klaglosstellung und Obsiegen kein Ersatz,
   bei nicht festgestellter Notwendigkeit keine Untergrenze (`none` oder eigener Ausgang), oder die Funktion streichen.
4. `VbgVergNG/Gebuehren.lean`, Lesarten: „Die Übertragung der Salzburger Rechtsprechung zur Klaglosstellung ist eine **Analogie**.“
   Das Modul überträgt sie nicht: `Lage` hat keine Notwendigkeit, `ersatz` gibt bei `klaglos` immer die Hälfte, auch bei offenkundig
   unzulässigem Antrag. In Kärnten, dem Burgenland und der Steiermark heißt derselbe Fall ‚offen‘. Behebung: entweder die Notwendigkeit
   wie dort führen (dreiwertiges Ergebnis) oder den Satz durch „nicht übertragen; das Modell folgt dem Wortlaut des § 24 Abs 2“
   ersetzen und den Unterschied nennen.

## Klasse 3: kleinere Lücken

1. `KtnVergRSG/Gebuehren.lean` und `SbgVergKG/Gebuehren.lean`, „Geltungsbeginn“: „kein Ergebnis (§ 33 Abs 2 bzw. § 30 Abs 2; Lesart)“.
   Beide Absätze regeln nur anhängige Verfahren und bereits beendete Vergabeverfahren. Für ein vor dem Stichtag begonnenes, noch
   laufendes Vergabeverfahren mit späterem Antrag sagen sie nichts vom alten Recht (anders Burgenland § 25 Abs 4, Steiermark § 36,
   Vorarlberg § 25 Abs 11). `none` ist vorsichtig, sollte aber so begründet werden und nicht mit dem Absatz.
2. `BgldVergRSG/Gebuehren.lean`, Kopf: Als Übergangsbestimmung ist § 26 Abs 4 genannt. Die Übergangsregel ist § 25 Abs 4; § 26 Abs 4
   regelt nur das Inkrafttreten (so auch richtig in `BgldVergRSG/Nachpruefung`). Ebenso im Prüfblatt.
3. `LandesVergabe/Gebuehren.lean`, `Erfolg.notwendig`: Eine Wertung für zwei Merkmale (Ursächlichkeit für das Vorgehen des
   Auftraggebers und Notwendigkeit zur Rechtsverfolgung, J02). Behebung: zwei Felder oder im Feldkommentar als zusammengefasst
   ausweisen (er nennt beide, das Feld heißt nur nach einem).
4. Die Gebührenfolge der Nichtentrichtung (Antrag unzulässig, wenn er trotz Aufforderung nicht vergebührt wird: etwa K §§ 16, 22, 26,
   S § 20 Abs 7, Vbg § 10) fehlt in den Gebührenmodulen und steht dort nicht unter „Nicht modelliert“. Für Feststellungsanträge
   ist sie in `LandesVergabe.Feststellung` erfasst; ein Verweis genügt.
5. `KtnVergRSG/Gebuehren.lean`, „Rechtsprechung“: Die 4, 5 und 10 Entscheidungen des LVwG wurden laut Prüfblatt nur nach Stichworten
   angesehen. Das sollte im Kopf stehen („nicht gelesen“).
6. `site/befunde.md`: „Wer obsiegt, bekommt ... in Vorarlberg nur zur Hälfte“ lässt die Bedingung des § 24 Abs 4 weg (keine
   Feststellung, dass keine echte Chance auf den Zuschlag bestand).

## Klasse 4: Stil

1. `KtnVergRSG/Gebuehren.lean` und `SbgVergKG/Gebuehren.lean`: Die Lesart zur zurückgezogenen einstweiligen Verfügung (Ermäßigung auf die
   schon halbierte Gebühr) ist fest verdrahtet und benannt, aber kein Satz zeigt den Unterschied zur Gegenlesart.

## Erledigung

| Fund | Erledigt |
|---|---|
| Kl. 1 Nr. 1 (Vorarlberg, Feststellung) | `VbgVergNG.Gebuehren.gebuehrenpflichtig` gibt `some true`; § 4 Abs 1 im Kopf zitiert, Beispiel angepasst. |
| Kl. 2 Nr. 1 (Kärnten § 21) | Kopf, Modultabelle, Docstring, Verweis in `KtnVergRSG.Nachpruefung` und Stand auf § 21 (`LKT40012403`); Eintrag § 19 entfernt. |
| Kl. 2 Nr. 2 (Befund Burgenland) | Befund neu gefasst: offen ist, ob der Antragsteller zusammen mehr als die Gebühr zurückbekommt. |
| Kl. 2 Nr. 3 (`ersatzBetragNachRueckzug`) | Nimmt `Erfolg`; ohne Anspruch 0, bei offenem Anspruch Spanne ab 0. |
| Kl. 2 Nr. 4 (Vorarlberg, Analogie) | Analogie jetzt umgesetzt: `ersatzWertung` ist dreiwertig, `Lage` führt Ursächlichkeit und Notwendigkeit. |
| Kl. 3 Nr. 1 (Übergang K, Sbg) | Als vorsichtige Lesart benannt, mit dem, was § 33 Abs 2 bzw. § 30 Abs 2 regeln. |
| Kl. 3 Nr. 2 (Bgld § 25 Abs 4) | Berichtigt. |
| Kl. 3 Nr. 3 (eine Wertung für zwei Merkmale) | `ursaechlich` und `notwendig` getrennt. |
| Kl. 3 Nr. 4 (Nichtentrichtung) | In allen fünf Modulen unter „Nicht modelliert“. |
| Kl. 3 Nr. 5 (LVwG Kärnten) | Im Kopf gesagt, dass nur nach Stichworten durchsucht wurde. |
| Kl. 3 Nr. 6 (Befund Vorarlberg) | Bedingung ergänzt. |
| Kl. 4 Nr. 1 (Gegenlesart Eilantrag) | Beispiele in `KtnVergRSG.Gebuehren` und `SbgVergKG.Gebuehren`. |
