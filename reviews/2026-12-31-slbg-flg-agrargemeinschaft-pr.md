# Zweites Review: Salzburger Flurverfassungs-Landesgesetz 1973, §§ 37 bis 40 (31. Dezember 2026)

M = `AustrianLawLean/SbgFLG/Agrargemeinschaft.lean`, F = `AustrianLawLean/Fragen/FlurverfassungSalzburg.lean`.

Vorgehen: Verglichen mit dem Gesetzestext in der geltenden Fassung, mit den Vorfassungen der §§ 37 bis 40, mit § 1 AgrVG 1950 und § 33 AVG und
mit den VwGH-Rechtssätzen zu „FlVfLG Slbg 1973 §38“ (10 Treffer) und „§40“ (15 Treffer). Grenztage von Hand gerechnet; Lean und Gate wurden
nicht ausgeführt. Die Unabhängigkeit ist eingeschränkt: Der Diff mit Modell und Antworten lag schon vor der eigenen Lösung offen.
Klassen nach dem Prüfskill: 1 verdrehte Ungleichung oder Rundung, 2 Widerspruch zum Rechtstext, 3 überzogene Behauptung oder Lücke,
4 kleinere Unschärfe.

Kein Fund der Klasse 1. Die Flächengrenzen (10 000 und 10 001 m²), die 20 Jahre und die Wochentage der Beispiele stimmen. § 40 Abs 6 ist in der
alten und der neuen Fassung wortgleich.

## Klasse 2

1. **F `frage_beschwerde_zwei_wochen`: Die Antwort verlangt Teilnahme und Gegenstimme von jedem Mitglied.** „Ein Beschluss der Vollversammlung
   hat eine andere Frist und setzt voraus, dass Sie anwesend oder vertreten waren und dagegen gestimmt haben.“ § 40 Abs 6 vierter Satz verlangt
   das nur von ordnungsgemäß geladenen Mitgliedern. Gegenbeispiel: Wer nicht geladen war und deshalb fehlte, hat drei Monate und darf
   beschwerdeführen (M `beschwerdebefugt .vollversammlungNichtGeladen false false = true`). Nach der Antwort gäbe er auf.
   Vorschlag: „Bei einem Beschluss der Vollversammlung gilt: Wer ordnungsgemäß geladen war, hat zwei Wochen ab Beschlussfassung und darf nur
   beschwerdeführen, wenn er anwesend oder vertreten war und dagegen gestimmt hat. Sonst beträgt die Frist drei Monate.“ In der Frage statt
   „außerhalb der Vollversammlung bekannt“ (das kann auch heißen: außerhalb davon erfahren) „ein Beschluss des Ausschusses (nicht der
   Vollversammlung)“.

2. **M Abschnitt „Lesarten“, Punkt „Postlauf“; `fristRechtzeitig`, `beschwerdeRechtzeitig`, `mitteilungRechtzeitig`: Der Postlauf wird zu
   Unrecht eingerechnet.** „Maßgeblich ist der Tag, an dem die Eingabe bei der Behörde einlangt.“ Vor der Agrarbehörde gilt das AVG mit Ausnahme
   des § 78 (§ 1 AgrVG 1950). Nach § 33 Abs 3 AVG werden der Postlauf (Z 1) und die Zeit zwischen Versendung und Einlangen im elektronischen
   Verkehr (Z 2) nicht eingerechnet. Gegenbeispiel: Bekanntwerden 5. 1. 2027, Postaufgabe 19. 1., Einlangen 21. 1. Die Beschwerde ist rechtzeitig,
   das Modell sagt bei `tag` = 21. 1. `nein`. Das erste Review (Fund 6) wurde nur durch diesen Lesartensatz erledigt.
   Vorschlag: `tag` als „Tag der Übergabe an den Zustelldienst an die Agrarbehörde bzw. der elektronischen Versendung, sonst Tag des Einlangens“
   beschreiben (Kopf, Doc-Kommentare, F).

## Klasse 3

3. **M `fristRechtzeitig`, Befund `sbg_beschwerde_wochenende`: Die Verschiebung ist nicht offen.** Wegen § 1 AgrVG 1950 gilt § 33 Abs 2 AVG.
   Bekanntwerden 2. 1. 2027: Die Beschwerde am Montag, 18. 1., ist rechtzeitig; das Modell sagt `offen`. Vorschlag: für die Beschwerdefristen und
   die Mitteilung nach § 38 Abs 1a das verschobene Ende als Ende verwenden, Satz und Befund anpassen.

4. **M „Nicht modelliert“ ist unvollständig.** Es fehlen § 38 Abs 6 letzter Satz (nach Veräußerung eines walzenden Anteils ist die Bindung an
   eine Stammsitzliegenschaft durchzuführen), § 38 Abs 7 (Parteien), § 38 Abs 8 vierter bis siebenter Satz (Übertragung auf die Trennfläche nur
   bei gesicherter Ausübung; Abs 5 gilt sinngemäß; Parteien; Abs 4 bei Vereinigung) und § 40 Abs 6 fünfter bis letzter Satz, darunter die
   **Zweiwochenfrist für das Bescheidbegehren** nach Ablehnung der Beschwerde. „§ 40 Abs 2 bis 5 und 7“ deckt Abs 6 nicht. Die Erledigung des
   ersten Reviews (Fund 5: „in Nicht modelliert genannt“) trifft nicht zu. Vorschlag: die Punkte dort eintragen.

5. **M „Rechtsprechung“, F `frage_beschwerde_zwei_wochen`: Die Verwaltungssatzungen können eine Stufe vorschalten.** VwGH Ra 2023/07/0071,
   21. 12. 2023 (ECLI:AT:VWGH:2023:RA2023070071.L03): Die gesetzlichen Bestimmungen stehen einer Satzungsregel „nicht von Vornherein entgegen“,
   nach der Beschlüsse des Ausschusses zunächst mit Beschwerde an die Vollversammlung zu bekämpfen sind. Der Modulkopf beschreibt diesen
   Rechtssatz nur als Frage der Parteistellung und Zuständigkeit und zieht nichts daraus. Die Antwort „Ja, … endet die Frist am 19. Jänner“ gilt
   dann nicht ohne Weiteres. Vorschlag: Eintrag unter `## Spannungen` (Art: Ergänzung) und in F der Vorbehalt „wenn die Verwaltungssatzungen
   nicht zuerst die Anrufung der Vollversammlung vorsehen“.

6. **M `beschwerdeRechtzeitig .vollversammlungNichtGeladen`: Die offene Lesart ist fest verdrahtet.** Der Beginn der drei Monate ist nach dem Kopf
   eine Lesart (ab Beschlussfassung). Bei Beginn mit Bekanntwerden wäre die Antwort eine andere: Beschluss 5. 1. 2027, bekannt am 1. 3., Tag
   1. 6.; das Modell sagt `nein`. Kein Satz zeigt den Unterschied. Vorschlag: nach dem Ende ab Beschlussfassung `offen`, oder die Gegenlesart am
   Doc-Kommentar mit diesem Beispiel nennen.

7. **M Befund „Beschwerdefrist von zwei Wochen nach Bekanntwerden“, F `frage_teilung_nein`: Die Bedingung fehlt in der Prosa.** „Ein Mitglied, das
   am 5. Jänner 2027 vom Beschluss erfährt, muss bis zum 19. Jänner …“ gilt nur für Beschlüsse und Verfügungen außerhalb der Vollversammlung.
   Die Teilungsfrage spricht von „meinem Grundstück“; § 38 Abs 8 betrifft die Teilung einer **Stammsitzliegenschaft** und die Genehmigung der
   Regelung über die Mitgliedschaft. Vorschlag: beides ergänzen.

## Klasse 4

8. **M `anerkennung`:** Bei `nichtVerfuegt = .nein` ist das Recht bereits konkret bezeichnet. „der Anteil ist einfach nicht anerkannt“ liest sich
   als Verlust; besser „§ 37 Abs 3 ist nicht anwendbar“. In F ist „(etwa keine Absicht, den Anteil aus anderen Gründen zu erwerben)“ schwer
   verständlich; auch lit c (keine Verbesserung eines land- oder forstwirtschaftlichen Betriebs) sollte genannt werden.
9. **M „Geltungsbeginn“, „Nicht modelliert“:** Die Übergangsbestimmung zur Novelle LGBl Nr 93/2026 steht in § 124 Abs 7 und wird nicht genannt.
   Nach ihr sind § 38 Abs 3, 5 und 6 und § 40 Abs 6 nicht geändert; die Sperre vor dem 1. November 2026 ist dort vorsichtiger als nötig. Die
   Vorfassungen weichen bei den Zahlen deutlich ab (§ 39: 5 000 m², auch Belastung; § 38 Abs 8: 2 000 m²; § 37 Abs 3 gab es nicht). Ein Satz dazu
   hilft, weil viele die alten Werte kennen.
10. **M `absonderungZulaessig`:** Ist eine Vollversammlung vorgesehen, genügt nach § 38 Abs 4 lit c die Mehrheit der Anwesenden. Der
    Doc-Kommentar von `mehrheitZustimmt` nennt nur die Mehrheit der Mitglieder.
11. **M „Rechtsprechung“, LVwG Salzburg 2014:** „Quelle für die Miteigentümer-Agrargemeinschaft“ sagt nicht, was das Erkenntnis entscheidet; die
    Stelle zur „Miteigentümeragrargemeinschaft“ liest sich wie Parteivorbringen. Vorschlag: Aussage belegen oder streichen.
12. **Grenzsätze einseitig:** `beschwerde_drei_monate` hat keinen ersten verspäteten Tag (6. 4. 2027), `sbg_mitteilung_beispiel` weder den letzten
    Tag (1. 3. 2027) noch den ersten verspäteten (2. 3.), und `sbg_beschwerde_wochenende` prüft den 18. 1. nicht.
13. **`site/beitraege/befunde`, Eintrag „Salzburger Agrargemeinschaften“:** „Die Teilung bis 10 000 m²“ meint die Teilung einer
    Stammsitzliegenschaft; die zwei Wochen laufen bei Beschlüssen der Vollversammlung ab Beschlussfassung.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Behoben: Frage und Antwort unterscheiden Ausschuss und Vollversammlung sowie geladen und nicht geladen. |
| 2 | Behoben: `tag` ist bei Postaufgabe oder elektronischer Übermittlung der Versendungstag (Kopf, Frage); § 33 Abs 3 AVG im RIS nachgelesen. |
| 3 | Behoben: verschobenes Ende nach § 33 Abs 2 AVG, anwendbar nach § 1 Agrarverfahrensgesetz; Satz und Befund angepasst. |
| 4 | Behoben: die genannten Sätze stehen unter „Nicht modelliert“. |
| 5 | Behoben: Eintrag unter „Spannungen“ mit wörtlichem Rechtssatz, Vorbehalt in der Antwort. Die Satzung ist keine Eingabe. |
| 6 | Behoben: nach drei Monaten ab Beschlussfassung `offen`. |
| 7 | Behoben: Befund und Teilungsfrage nennen die Bedingung. |
| 8, 10, 11 | Behoben: Doc-Kommentare und Antwort; die LVwG-Zeile ist entfallen. |
| 9 | Behoben: § 124 Abs 7 und die früheren Flächengrenzen stehen unter „Geltungsbeginn“. Die Sperre vor dem 1. November 2026 bleibt. |
| 12 | Behoben: Grenztage für Mitteilung, drei Monate und Wochenende. |
| 13 | Behoben: Befundtext der Webseite. |
