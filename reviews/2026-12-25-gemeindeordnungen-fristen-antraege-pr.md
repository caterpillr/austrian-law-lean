# Review vor dem PR: Gemeindeordnungen, Sitzungen (sieben Länder)

Gegenstand: die Module `AustrianLawLean/{NOeGO,TirGO,OoeGO,StmkGO,BgldGO,KtnAGO,SbgGO}/Sitzung.lean`,
`GemeindeOrdnung/Sitzungsfristen.lean`, `Fragen/GemeindeSitzung.lean` und die geänderten Zeilen der sieben
`<Land>GO/Gemeinderat.lean`. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gesetzestexte aus dem
Zwischenspeicher gelesen, die Erledigungen der beiden früheren Reviews mitgeprüft. Nicht gelaufen: Build, Gate, RIS-Abfragen.
Keine Rechtsauskunft.

Klassen: 1 falsches rechtliches Ergebnis, 2 Widerspruch oder zu weite Aussage, 3 fehlende Prüfung, 4 Text.
Kein Fund der Klasse 1.

## Klasse 2

### 1. Burgenland, frühere Fassung: eine offene Lesart ist fest verdrahtet und trägt den Schlüsselsatz

`AustrianLawLean/BgldGO/Sitzung.lean`: Zeilen 46–47, 54, 94–101, 147–151.

**Text (§ 36 Abs 2 bis 11. Dezember 2025, `LBG40018428`):** „Diese Sitzung ist spätestens innerhalb von weiteren acht Tagen
abzuhalten.“

Das Modell zählt die weiteren acht Tage ab der tatsächlichen Einberufung. Zusammen mit dem Vorlauf des Abs 3 (spätestens am
achten Tag vor der Sitzung) bleibt dann ohne Heilung durch Erscheinen genau ein zulässiger Sitzungstag. Nach der anderen Lesart
(weitere acht Tage nach Ablauf der ersten acht, zusammen 16 ab Einlangen) ist der zweite Teil von `neue_frist_weiter`
(Einlangen 3. März 2025, Einberufung 4. März, Sitzung 19. März) `ja` statt `nein`, und alte und neue Fassung gehen dort gleich
aus. Der Unterschied, den Satz, Befund und Modultabelle behaupten, hängt ganz an der Lesart. Sie steht nur unter „Lesarten“;
weder der Doc-Kommentar noch ein Satz zeigt den Unterschied (AGENTS.md 3.2, offene Lesarten).

**Vorschlag:** Im alten Zweig die Sitzungsfrist dreiwertig rechnen: `ja`, wenn sie innerhalb von acht Tagen ab der Einberufung
liegt, `nein` nach dem 16. Tag ab Einlangen (mit Verschiebung), sonst `offen`. Satz, Kommentar und Befund entsprechend ändern.

### 2. Steiermark: Befund „gilt nicht bei Misstrauensvoten“ ist zu weit

`AustrianLawLean/StmkGO/Sitzung.lean`: Zeile 48.

**Text (§ 58 Abs 4 Z 3):** „bei einem Misstrauensvotum gegen den Bürgermeister (§ 36) oder den Prüfungsausschussobmann (§ 86a)“.

Der Befund sagt allgemein „Wahlen, Misstrauensvoten und behördlichen Verfahren“. Die Einschränkung steht nur unter „Nicht
modelliert“. Auch die Abstimmung über die Befangenheit (Z 4) fehlt.

**Vorschlag:** „bei Wahlen, bei einem Misstrauensvotum gegen den Bürgermeister oder den Obmann des Prüfungsausschusses, bei der
Abstimmung über eine Befangenheit und in behördlichen Verfahren“.

### 3. Rückwärtsfrist ohne die Offen-Spanne, die die gemeinsame Lesart zusagt

`AustrianLawLean/StmkGO/Sitzung.lean`: Zeilen 108–113; `AustrianLawLean/BgldGO/Sitzung.lean`: Zeile 96;
`AustrianLawLean/GemeindeOrdnung/Sitzungsfristen.lean`: Zeile 20.

**Text:** § 51 Abs 5 Stmk „spätestens eine Woche vor dem Tag des Sitzungstermins“; § 36 Abs 3 Bgld „spätestens am achten Tag vor
der Sitzung“.

`Sitzungsfristen` sagt, bei solchen Fristen würden beide Enden gerechnet und dazwischen gelte `offen`.
`einberufungAusschuss` (`7 ≤ tage`) und `fristGewahrt` (`Datum.le`) antworten am rechnerischen Tag auch dann mit `ja`, wenn er
ein Sonntag ist (Beispiel: `fristGewahrt ⟨2027,3,1⟩ ⟨2027,3,7⟩ ⟨2027,3,15⟩ false`; der 7. März 2027 ist ein Sonntag). Für das
Burgenland steht die Annahme „ohne Verschiebung“ in `BgldGO/Gemeinderat.lean`, im neuen Modul nicht; für die Steiermark steht
sie nirgends.

**Vorschlag:** In beiden Modulköpfen unter „Lesarten“ ausdrücklich nennen, dass diese Frist am rechnerischen Tag endet (mit der
Gegenlesart), oder mit `vorDemTagRueckwaerts` rechnen.

## Klasse 3

### 4. Tirol: die Vorstandslesart stützt sich auf eine seither geänderte Bestimmung

`AustrianLawLean/TirGO/Sitzung.lean`: Zeilen 55 und 168–170; `Fragen/GemeindeSitzung.lean`, `frage_tirol_vorstand_haelfte`.

Der Rechtssatz zu Ra 2014/06/0024 (2015) leitet die Beschlussunfähigkeit aus „§ 48 Abs. 6 Tir GdO 2001“ her. § 48 gilt seit dem
14. November 2026 in neuer Fassung (`LTI40056175`, Bestimmungsliste des RIS). Diese Fassung liegt nicht im Zwischenspeicher und
ist im Modul nicht genannt. `vorstandUnfaehig` antwortet trotzdem für Stichtage nach der Änderung mit `ja`.

**Vorschlag:** § 48 in der geltenden Fassung lesen und im Kopf nennen, ob Abs 6 unverändert ist. Wenn nicht, nach AGENTS.md 3.2
ab dem 14. November 2026 den Wortlaut als Hauptantwort führen und bei Abweichung `offen`.

### 5. Burgenland: Sitzung vor der Einberufung gilt bei Erscheinen als fristgerecht

`AustrianLawLean/BgldGO/Sitzung.lean`: Zeilen 94–99.

`fristGewahrt ⟨2027,3,1⟩ ⟨2027,3,10⟩ ⟨2027,3,5⟩ true` ergibt `some .ja`: Die Sitzung liegt fünf Tage vor dem Zukommen der
Einberufung. Im neuen Zweig wird die Reihenfolge nicht geprüft.

**Vorschlag:** `sitzung < einberufen` ergibt `offen`.

### 6. Steiermark: Lesart zur Bevollmächtigung nicht genannt

`AustrianLawLean/StmkGO/Sitzung.lean`: Zeilen 52–59 und 164.

**Text (§ 58 Abs 3):** „Eine Befangenheit liegt nicht vor, wenn die im Abs. 1 genannten Organe … lediglich als Angehörige einer
Berufsgruppe … beteiligt sind“.

Das Modell nimmt die Bevollmächtigung nach Z 2 von der Ausnahme aus. NÖ, Tirol, OÖ und Salzburg nennen das als Lesart, die
Steiermark weder im Kopf noch im Doc-Kommentar.

**Vorschlag:** Den Satz aus `TirGO.Sitzung.befangen` übernehmen.

### 7. Nicht ausgewiesene Auslassungen

* `AustrianLawLean/SbgGO/Sitzung.lean`, Zeile 64: § 32 Abs 4 (Ersatzmitglieder und neue Sitzung bei Beschlussunfähigkeit wegen
  Befangenheit) wird im Kopf zitiert, ist nach dem Streichen von `neueSitzungMitErsatz` nicht mehr modelliert und steht nicht
  unter „Nicht modelliert“. Vorschlag: dort nennen.
* `AustrianLawLean/KtnAGO/Sitzung.lean`, Zeile 59: § 35 Abs 1 letzter Satz („Der Bürgermeister hat die vorgeschlagenen
  Tagesordnungspunkte jedenfalls in die Tagesordnung aufzunehmen“) ist weder modelliert noch genannt, obwohl die Modultabelle
  § 35 Abs 1 führt. Vorschlag: unter „Nicht modelliert“ nennen.

## Klasse 4

8. `KtnAGO/Sitzung.lean`, Zeilen 60–62: § 40 Abs 5 steht zweimal unter „Nicht modelliert“; Zeile 61 nennt § 42 Abs 3 als nicht
   modelliert, `dringlichkeit` bildet ihn aber ab (Zeile 119). Vorschlag: zusammenziehen, Abs 3 streichen.
9. `KtnAGO/Sitzung.lean`, Zeile 182: `finanzantrag_nie_dringlich` beweist nur den einstimmigen, beschlussfähigen Fall. Für
   „nie“ über alle `beschlussfaehig`, `dafuer`, `anwesend` quantifizieren (der Beweis bleibt derselbe).
10. `OoeGO/Sitzung.lean`, Zeile 180: „15 reichen nie“ folgt aus einem Zahlenbeispiel mit festen Daten. Vorschlag: „15 reichen
    nicht“.
11. `NOeGO/Sitzung.lean`, Zeile 61: „rückt dieser auf keinen Werktag, ist der Tag danach …“ ist unverständlich. Vorschlag:
    „fällt der rechnerische Tag auf keinen Werktag, ist die Zeit nach dem vorangehenden Werktag bis zu ihm offen“.
12. Die Sätze der Modultabellen (`eine_gegenstimme_reicht`, `deckung_noetig`, `misstrauen_zwei_drittel`,
    `lebensgemeinschaft_beendet_offen` und die übrigen) sind Auswertungen einzelner Werte per `decide`. Nach AGENTS.md 3.2 im
    Doc-Kommentar als Beispiel bzw. ausgewiesen kennzeichnen.

## Ohne Befund

* Schwellen, Fristlängen, Richtung der Fristen und Ausnahmen je Land gegen den Wortlaut.
* Übergang Burgenland (12. Dezember 2025) und Salzburg § 30 (23. Dezember 2026): Die modellierten Stellen lauten in beiden
  Fassungen wie angegeben.
* Alle Fragen tragen **Frage:** und **Antwort:**, beginnen mit Ja, Nein oder Offen und passen zu ihrem Satz.
* Die Anführungen in den Modulköpfen finden sich in den Gesetzestexten (nicht gefunden nur Abfragenamen, Lesartwörter und das
  Zitat der früheren NÖ-Fassung).

## Erledigung

1. Behoben: Die frühere Fassung des § 36 Abs 2 Bgld ist dreiwertig (bis acht Tage nach der Einberufung `ja`, nach dem 16. Tag ab
   Einlangen `nein`, dazwischen `offen`); Satz, Kommentar, Lesarten und Befund angepasst.
2. Behoben: Der steirische Befund nennt die Voten und die Abstimmung über die Befangenheit einzeln.
3. Nach dem zweiten Vorschlag: In beiden Modulköpfen und in `Sitzungsfristen` steht, dass der Einberufungsvorlauf wie in den
   bestehenden Modulen `Gemeinderat.lean` ohne Verschiebung rechnet, mit Gegenlesart. So antworten beide Module eines Landes gleich.
4. § 48 TGO in der Fassung `LTI40056175` gelesen (25. Dezember 2026): Die Beschlussfähigkeit steht jetzt in Abs 7 Satz 1 mit
   derselben Schwelle (mehr als die Hälfte). Im Modulkopf vermerkt; die Antwort bleibt.
5. Behoben: Eine Sitzung vor der Einberufung ist `offen`, mit Beispiel.
6. Lesart im Kopf und im Doc-Kommentar genannt.
7. Beide Auslassungen stehen unter „Nicht modelliert“.
8. bis 11. Behoben (`finanzantrag_nie_dringlich` gilt jetzt für alle Zahlen und beide Werte der Beschlussfähigkeit).
12. Die Sätze mit festen Werten sind im Doc-Kommentar so gekennzeichnet.
