# Review: Notwegegesetz (`NWG/Notweg.lean`, `Fragen/HoefeNotwege.lean`), 28. 12. 2026

Zweite Runde. Gegen den Gesetzestext und den Zwischenspeicher gelesen, ohne Build und ohne RIS-Abfrage. Keine Rechtsauskunft.

## Klasse 1

1. **Falsche Aussage zur Rechtsprechung** (`NWG/Notweg.lean`, `## Befunde` letzter Punkt, `## Rechtsprechung`). „Rechtssätze: 0 Treffer“, „trägt die Auslegung nur am Rand“, „keine Entscheidung zur Fassung 2005“:
   Gesucht wurde nur nach „Notwegegesetz“, „Notweg“, „Nothweg“ und „NotwegG“, nie nach dem RIS-Kürzel `NWG`. `ABGB/DienstbarkeitKostenErhaltung.lean` zitiert selbst RS0038228 und RS0038236 (§ 6 NWG) und RS0112176 (§ 7 NWG).
   Die Entscheidungstext-Suche warnt zudem, dass neuere Texte fehlen. „Alle aus 1953 bis 1976“ stützt sich auf 10 gezeigte von 12 Treffern.
   Behebung: `judikatur` je Norm „NWG § 1“, „§ 2“, „§ 4“, „§ 14“, „§ 16“ abfragen, Rechtssätze lesen, gegen `nichtAusgeschlossenW`, `zulaessigW` und `ortW` prüfen und beide Abschnitte neu schreiben.
2. **§ 15 falsch beschrieben** (`## Nicht modelliert`: „§ 15 … Verfahrenshandlungen ohne eigene Frist“). § 15 ordnet die Eintragung des Notwegs erst nach Ablauf von vier Wochen nach Rechtskraft an, ohne bestimmte Entschädigung sogleich.
   Behebung: so nennen (oder modellieren). Auch das Prüfblatt (§ 15 „no effect“) ist hier falsch.

## Klasse 2

3. **Antwort nennt nicht alle Annahmen** (`frage_zufahrt`). Der Satz setzt auch: keine auffallende Sorglosigkeit, keinen eingefriedeten Garten, keine erhebliche Beeinträchtigung, keine entgegenstehenden öffentlichen Rücksichten.
   Die Antwort nennt keine davon, obwohl der Dateikopf die Sorglosigkeit „im Antwortsatz genannt“ sagt. Behebung: alle vier in die Antwort.
4. **§ 4 Abs 1 fehlt** (`ortW`, `begehrbarW`, `## Nicht modelliert`): Bedürfnis als Maßstab, geringstmögliche Belastung und Auslagen, Weganlagen möglichst einschränken.
   `ortW` antwortet auf „Ist die Führung … zulässig?“ mit `ja`, ohne das zu prüfen. Behebung: unter „Nicht modelliert“ aufnehmen und im Doc-Kommentar „nicht ausgeschlossen nach Abs 2 und 3“ sagen.

## Klasse 3

5. `frage_leistungsfrist` (und das `example` dazu): Antrag 1. März 2026, Rechtskraft 28. Februar 2026, also Rechtskraft vor dem Antrag. In `frage_verlaengerung` fallen beide auf denselben Tag. Behebung: Antragsdatum 2025 wählen.
6. `verlaengerungNichtAusgeschlossenW`: keine Untergrenze. Ein „verlängertes“ Ende vor dem Ablauf der vier Wochen, sogar vor der Rechtskraft, gibt `haerte`. Behebung: `ende` nach `vierWochenEnde` verlangen oder als Annahme nennen.
7. `## Befunde`, erster Punkt: „Ob der Verweis der Verlängerung auch § 16 erfasst … lässt die Frage offen“. Es gibt keinen Verweis, und `pfandrechtW` folgt dem klaren Wortlaut (vier Wochen), entscheidet also. § 15 stützt das.
   Behebung: „§ 16 nennt eine eigene Frist von vier Wochen und erwähnt die Verlängerung nicht; das Modell folgt dem Wortlaut.“
8. `Zulaessigkeit.kuerzer`: „dient einer kürzeren Wegeverbindung“ ist weiter als „Zur Erzielung einer kürzeren“. Wer eine unzulängliche Verbindung ersetzt und dabei abkürzt, fällt nicht schon darunter. Behebung: „bezweckt nur die Abkürzung“.

## Klasse 4

9. `Wegebedarf.fehlt`: Nach § 1 Satz 2 zählt auch eine Weggerechtigkeit ohne Weg als Wegeverbindung; im Doc-Kommentar nennen.
10. `pfandrechtW`: nachzuweisen ist die Entschädigung „samt Zinsen“; im Doc-Kommentar ergänzen. `nachweisRechtzeitig` ist eine Tatsache mit Datum, nicht an `vierWochenEnde` gebunden.
11. `frage_leistungsfrist`: „Ja, bis Montag“ auf „Bis wann“; „Ja“ streichen.
12. `kuerzer_schliesst_aus` und `verlaengerung_ueber_drei_jahre` entfalten nur die Definition; so kennzeichnen.
13. `## Rechtsprechung`: Das Zitat »…« zu 5 Ob 77/67 steht nicht auf der Zeile mit der ECLI.

## Geprüft ohne Befund

§ 2 (drei Ausschlüsse, Gleichstand von Vorteil und Nachteil, Stichtag der Sorglosigkeit), § 4 Abs 2 und 3, § 14 Satz 1 und 2 (vier Wochen, Antrag, drei Jahre einschließlich), § 29 Abs 2 (31. 12. 2004 / 1. 1. 2005), die Tage 30. März und 3./7. April 2026.
Prüfblatt: § 3 und § 24 („no effect“) bestätigt, § 15 nicht (Punkt 2).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Rechtssätze nach Norm abgefragt (`NWG §1`, `§2`, `§4`, `§14`, `§16`); `## Befunde` und `## Rechtsprechung` neu. Zwei Schranken der Rechtsprechung zu § 1 als Eingaben (`selbstvorsorgeMoeglich`, RS0071033; `nutzungRechtlichMoeglich`, RS0070989), Rechtsprechungssatz `selbstvorsorge_schliesst_aus`. |
| 2 | § 15 unter „Nicht modelliert“ richtig beschrieben, Prüfblatt berichtigt. |
| 3, 11 | `frage_zufahrt` nennt alle Annahmen; `frage_leistungsfrist` neu gefragt, Antrag 2025. |
| 4 | § 4 Abs 1 unter „Nicht modelliert“ und im Kopf der `Fuehrung`. |
| 5 | Antragsdatum im Beispiel und in der Frage 2025; `frage_verlaengerung` (gleicher Tag) unverändert. |
| 6 | Als Annahme genannt. |
| 7, 8, 9, 10, 12 | Texte nachgezogen; die beiden Sätze sind als ausgewiesen gekennzeichnet. |
| 13 | Das wörtliche Zitat ist durch eine Wiedergabe ersetzt. |

Aus der Prüfung der Aussagen: Beispiele für Hof und Garten, für `offen` bei `begehrbarW` und für die frühere Fassung bei `pfandrechtW` ergänzt; `nachweisRechtzeitig` als Tatsache bezeichnet.

## Nachrechnung ohne Modell

Ein zweiter Agent beantwortete die vier Fragen allein aus dem Gesetzestext. Zufahrt: „offen“, weil er die Ausschlüsse nicht gesetzt hatte (im Modell „ja“ nur unter den genannten Annahmen).
Fristende 28. 2. 2026: rechnerisch 28. 3., Verschiebung aus diesen Texten allein offen; das Modell nennt Art 5 EuFrÜb als Lesart. Karfreitag: gleich (3. bis 7. April).
Verlängerung: gleich.

Keine Rechtsauskunft.

## Nachprüfung der neuen Eingaben aus der Rechtsprechung

Eine weitere Gegenprüfung der Eingaben zu RS0071033 und RS0070989 und des Abschnitts „Rechtsprechung“ fand keine Klasse 1. Behoben: RS0142727
betrifft den Rechtsmissbrauch, nicht die Sorglosigkeit; RS0071202 gestrichen (kein Rechtssatz zur Sache); Widmungsänderung nur, wenn sie dem
öffentlichen Recht nicht widerspricht; RS0071074 ergänzt; vier Formulierungen.
