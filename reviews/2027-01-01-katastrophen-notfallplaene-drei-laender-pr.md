# Review (PR): Notfallpläne Wien, Steiermark, NÖ; Unterkunft und Daten Wien (1. 1. 2027)

Gegenstand: `Grundlagen/LandesNotfallplan`, `WrKHG/{Notfallplaene,Unterkunft}`, `StmkKSG/Notfallplaene`, `NOeKHG/Notfallplaene`, `Fragen/NotfallplaeneLaender`. Klassen: 1 falsches Ergebnis, 2 irreführend/fehlende Voraussetzung, 3 klein, 4 Prosa. Zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit dem Modell, danach die Korrekturen des früheren Reviews. F1, F2, F4 und F5 mit `#eval` bestätigt; `tools/zitate.py` für die vier Module mit Zitaten: OK. RIS und Rechtsprechung nicht neu abgefragt. Keine Befunde der Klasse 1.

## Befunde

1. **(2) `LandesNotfallplan.auflageReicht`, `frage_noe_auflage`: 42 Tage sind ein glattes `ja`, beim Anschlag ist derselbe Grenzfall `offen`.** Auflage 7. Jänner bis 17. Februar 2027: `ja`. Nach der Wochenrechnung (§ 32 Abs 2 AVG), die `Unterkunft` für die sechs Wochen des Anschlags als zweite Lesart führt, liefe eine am 7. Jänner beginnende Frist erst mit Ablauf des 18. Februar ab. Der Text (§ 8 Abs 6 NÖ, ebenso Wien § 9 Abs 5, Stmk § 8 Abs 6) sagt nicht, wie gezählt wird. Vorschlag: genau 42 Tage `offen`, `ja` ab 43 Tagen (oder beide Lesarten im Kopf nennen und in der Antwort ausweisen, dass die Wochenrechnung einen Tag mehr verlangt).
2. **(3) `Unterkunft.anschlagAbnehmbar`: freier Tag nicht bedacht.** Anschlag Samstag 2. Jänner 2027: Das Modell sagt am Sonntag 14. und Montag 15. Februar `ja`. Nach der Wochenrechnung endet die Frist am Samstag 13. und rückt nach § 33 Abs 2 AVG auf Montag 15.; abnehmbar wäre erst ab 16. Alle anderen Fristen des Pakets lassen diesen Fall `offen`. Vorschlag: ebenso `offen`, oder die Gegenlesart unter „## Lesarten“ nennen.
3. **(3) `@key …/p8@…/abs1` in `StmkKSG.Notfallplaene.planNoetig` und `NOeKHG.Notfallplaene.planNoetig` deckt den ganzen Absatz.** Die Zweijahresfrist desselben Absatzes ist seit der Korrektur des früheren Reviews (Befund 1) nicht mehr modelliert; das steht nur in der Prosa. Vorschlag: den Tag auf den ersten Halbsatz beschränken, soweit die Schlüssel das zulassen, sonst die Lücke am Tag und unter „Stellen ohne Modell“ vermerken.
4. **(3) `LandesNotfallplan.ueberpruefungFaellig` antwortet vor dem Geltungsbeginn `ja`.** `NOeKHG.Notfallplaene.ueberpruefungFaellig ⟨2010,1,1⟩ ⟨2012,1,1⟩ .ja` ist `ja`, obwohl das Gesetz erst seit 2. September 2016 gilt; der Kopf verspricht `offen`. Vorschlag: `heute < ab` vorab auf `offen`.
5. **(4) Docstring `planRechtzeitig_grenze_beispiel` passt nicht zum Satz.** „Freitag als letzter Tag … am Samstag und am Montag `offen`“: Bei Ende Freitag 1. März 2030 ist der Samstag `nein`. Die `offen`-Fälle des Satzes gehören zu einem zweiten Beispiel mit Ende Samstag 2. März (dort Samstag `ja`, Montag `offen`, Dienstag `nein`).
6. **(4) „davor `offen`“ gilt nicht für alle Funktionen.** `planNoetig` (alle drei Länder und `LandesNotfallplan`) und `StmkKSG…nachbarInformieren` nehmen kein Datum und antworten auch für frühere Zeiträume `ja`/`nein`. Die Köpfe von `LandesNotfallplan` („Alle Funktionen nehmen den Geltungsbeginn“) und `StmkKSG.Notfallplaene` („davor `offen`“) sagen anderes. Vorschlag: auf die Fristfunktionen einschränken.
7. **(4) Kopf `StmkKSG.Notfallplaene`: „Die Mitteilungs- und Übermittlungspflichten bei … Absehen“ stehen unter „Nicht modelliert“**, `nachbarInformieren` modelliert aber die Information an Nachbarland oder -staat (§ 8 Abs 9 letzter Satz). Vorschlag: diese Pflicht ausnehmen.
8. **(4) Titel `WrKHG.Notfallplaene`: „externe und interne Notfallpläne (§§ 9, 9a)“.** Die internen Pläne sind herausgenommen (früheres Review, Befund 10). Vorschlag: „und interne“ streichen.
9. **(4) Überprüfungsfrist: Lesart fehlt.** `ueberpruefungInFrist` rechnet über `behoerdenfrist` (Ende am freien Tag `offen`, Verlängerung im Frühjahr 2020). Der Abschnitt „## Lesarten“ nennt beides nur für `planRechtzeitig`. Vorschlag: ergänzen.

## Grenztage (allein aus dem Text gerechnet)

| Fall | eigene Rechnung | Modell |
| --- | --- | --- |
| Unterkunft mit Bescheid, Ende 1.3.2027 | bis 1.9.2027 | gleich |
| Unterkunft ohne Verfahren | endet mit der Beendigung | gleich (Endtag `offen`) |
| Informationen, Start 15.6.2027 | 15.3.2027 | gleich |
| Überprüfung nach 1.3.2027 | 1.3.2030 | gleich |
| Auflage 7.1. bis 17.2.2027 | nach Tagen genug, nach Wochenrechnung offen | `ja` (F1) |
| Anschlag 2.1.2027 abnehmbar | offen bis 15.2.2027 | `ja` ab 14.2. (F2) |
| Löschung Empfänger, Beginn 1.3.2027 | 1.3.2030 | gleich |

## Gegenproben ohne Befund

Ausnahmen und Reichweite: Wien ohne Absehen für § 9a, keine Form in § 9 Abs 7; Stmk schriftlicher Bescheid (§ 8b Abs 4); Absehen bei Abfalleinrichtungen in Stmk und NÖ `offen`; dreijährige Löschfrist für Empfänger auch in der Fassung vor dem 1. Dezember 2018. Fassungen vor dem Stichtag bei der Informationsfrist: `offen`.

## Erledigung

| Befund | erledigt |
| --- | --- |
| 1 | `auflageReicht`: genau 42 Tage `offen`, ab 43 `ja`; Lesart im Kopf; Frage auf 7. Jänner bis 18. Februar geändert. |
| 2 | `anschlagAbnehmbar`: bis zum folgenden Werktag `offen`; Lesart und zwei Beispiele ergänzt. |
| 3 | Vermerk am Tag beider `planNoetig`, dass die Zweijahresfrist des Absatzes nicht modelliert ist (feinere Schlüssel gibt es nicht). |
| 4 | `ueberpruefungFaellig`: vor dem Geltungsbeginn `offen`, im Beispielsatz mitgeprüft. |
| 5 | Docstring berichtigt, Fall mit Ende am Freitag im Satz ergänzt. |
| 6 | „davor `offen`“ auf die Fristfunktionen eingeschränkt. |
| 7 | Information an Nachbarland oder -staat aus ‚Nicht modelliert‘ ausgenommen. |
| 8 | Titel ohne ‚interne‘. |
| 9 | Lesart zur Überprüfungsfrist ergänzt. |
