# Semantische Gegenprüfung: Wien UFG 1967, Versehrtenrente, Zusatzrente, Versehrtengeld (2. Jänner 2027)

Geprüft: `AustrianLawLean/WrUFG/Versehrtenrente.lean`, `AustrianLawLean/Fragen/UnfallfuersorgeWien.lean` gegen den Gesetzestext
(Gesetzesnummer 20000103, Fassung 2. Jänner 2027), §§ 7, 8, 10, 14, 15, 16, 25, 30, 31, 35, 37. Wiederholt: VwGH zu § 10 (0 Treffer),
LVwG zu § 16 (0 Treffer). In der Liste der seit 2. November 2026 kundgemachten Landesgesetzblätter steht nichts zum UFG. Nicht gebaut.
Keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Kein Fund. Die Stufen (§ 8 Abs 3: 15 bis 24 v.H. gehören zu 20) und die Brüche `stufe m · bgl / 150` und `/ 750` stimmen.

## Klasse 2 (sachlicher Widerspruch)

### 2.1 `zusatzrente` gibt bei Vorschäden einen zu niedrigen Betrag
`zusatzrente`, Frage `wien_ufg_frage_zusatzrente`.
§ 10 Abs 4: „Der Anspruch auf Zusatzrente nach Abs. 3 schließt den Anspruch auf Zusatzrente nach Abs. 2 aus.“ Abs 3 erfasst den
Schwerversehrten nach Abs 1 Z 2, dessen Vorschäden weniger als 50 v.H. ausmachen. Das kann zugleich jemand sein, der Z 1 erfüllt.
Beispiel: eigene Minderung 50 v.H., früherer Arbeitsunfall 30 v.H., gesamt 70 v.H., Bemessungsgrundlage 3 000 Euro. Nach Abs 3 sind es
20 v.H. der Grundrente, die bei 70 v.H. zustünde (1 400 Euro), also 280 Euro. `zusatzrente ja 300000 50` gibt 200 Euro. Die Funktion
fragt Vorschäden nicht ab, und die Frage setzt nicht voraus, dass es keine gibt. Der Hinweis „Abs 3 nicht modelliert“ deckt eine
ausgegebene Zahl nicht.
Vorschlag: Parameter `vorschaeden : Wertung` (nur `nein` gibt den Betrag, sonst `offen`; bei Vorschäden ab 50 v.H. gälte wieder Abs 2),
oder mindestens Annahme im Docstring und in der Frage („ohne frühere Schädigung im Sinn des § 7 Abs 2“).

### 2.2 Docstring von `schwelle` widerspricht `zusatzrente`
Der Docstring nennt „§ 10 Abs 1 Z 1: 50“ unter den Schwellen mit zwei Lesarten (zwischen `s - 5` und `s` offen). `zusatzrente` ruft
`schwelle` nicht auf und antwortet bei 45 bis 49 v.H. mit einem Betrag. Das lässt sich vertreten (die Grundrente wird nach der Stufe
bemessen, und § 10 Abs 1 Z 1 knüpft an die Grundrente an). Vorschlag: § 10 aus der Aufzählung streichen und diesen Grund nennen.

## Klasse 3 (überzogen, fehlende Fälle)

### 3.1 „Nein“ ohne den Fall des § 14
`wien_ufg_frage_grundrente_14` (ebenso `…_17`). § 14 Abs 1: Wer als Beamter neuerlich durch Dienstunfall oder Berufskrankheit
geschädigt wird, erhält die Rente nach der gesamten Minderung durch alle, wenn diese mindestens 20 v.H. beträgt. Mit einem früheren
Dienstunfall als Wiener Beamter kann ein neuer mit 14 v.H. also zur Rente führen. Die Frage schließt nur Schädigungen „im Sinn des § 7
Abs 2“ aus. VwGH 99/12/0321 (X02) weist selbst auf § 14 hin.
Vorschlag: In beiden Fragen ergänzen „und keinen früheren Dienstunfall und keine frühere Berufskrankheit als Wiener Beamter (§ 14)“.

### 3.2 Beträge ohne die Annahme zu § 16
`wien_ufg_frage_vollrente`, `wien_ufg_frage_zusatzrente`. § 16 Abs 1 Satz 2: Während des Versehrtengelds gebührt keine
Versehrtenrente. Nur die erste Frage setzt eine voraussichtliche Dauer über ein Jahr voraus. Bei kürzerer Prognose wären es im ersten
Beispiel 1 500 Euro Versehrtengeld statt 2 000 Euro Grundrente. Vorschlag: „Die Minderung wird voraussichtlich länger als ein Jahr
dauern“ in beide Fragen. Bei Frage 1 und 5 kann auch § 15 (vorläufige Versehrtenrente an Stelle der Versehrtenrente) genannt werden.

## Klasse 4 (kleinere Unschärfen)

* Modulkopf, `## Rechtsprechung`, 99/12/0321: „Der Anspruch auf Grundrente setzt »auch deren positive Feststellung … voraussetzt«“ hat
  das Verb doppelt. Vorschlag: „Der Anspruch auf Grundrente verlangt nach dem VwGH, dass er »auch deren positive Feststellung nach
  § 7 Abs. 6 leg. cit. voraussetzt«.“
* Modulkopf, `## Nicht modelliert`, Verordnungen: Behandlungsbeitrag (20000285) und Tuberkulose-Reihenuntersuchung (20000616) werden als
  „ob sie die Rentenhöhe berühren, ist offen“ geführt. Die Reihenuntersuchungsverordnung stützt sich nach ihrer Präambel auf das
  Tuberkulosegesetz, nicht auf das UFG. Der Behandlungsbeitrag steht in der Bibliothek unter `WrBehandlungsbeitrag` und betrifft
  Spitalspatienten. Vorschlag: Absatz streichen oder als „betrifft die Rente nicht“ mit diesem Grund führen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2: § 10 Abs 4 | `zusatzrente` hat die Eingabe `vorschaeden`; nur `nein` liefert einen Betrag. Frage ergänzt, Beispiel für `ja` und `offen`. |
| 2: Docstring `schwelle` | § 10 aus der Liste genommen und begründet. |
| 3.1: § 14 | Beide Fragen schließen frühere Dienstunfälle und Berufskrankheiten als Wiener Beamte aus. |
| 3.2: § 16 Abs 1 Satz 2 | Beide Betragsfragen nennen die voraussichtliche Dauer über ein Jahr. |
| 4: Satz zu 99/12/0321 | Satzbau berichtigt. |
| 4: Verordnungen | Nach dem Titel eingeordnet; die Texte sind nicht gelesen. |
| Zusatzrente unter Stufe 50 | Ohne Vorschäden jetzt „kein Anspruch“ statt `offen` (Nachtrag der Schlussdurchsicht). |
