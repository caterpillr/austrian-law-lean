# Zweites Review: Wiener Kleingartengesetz, Anlagen, Altbestand, Gemeinschaft, Fristen (25. 12. 2026)

Gegenstand: `WKlG/Anlagen`, `WKlG/Altbestand`, `WKlG/Gemeinschaft`, `WKlG/Fristen`, `Fragen/KleingartenAnlagen` sowie die
Änderungen an `WKlG/Bebauung` und `WKlG/Verfahren`. Zuerst eigene Antworten und Grenzfälle aus dem RIS-Text, dann Vergleich
mit dem Code, danach das erste Review. Inoffiziell, keine Rechtsauskunft.

Bestätigt:
* Die drei Rechtssätze zum Keller unter der Terrasse (`ECLI:AT:VWGH:2014:2013050169.X07` und `.X08`,
  `ECLI:AT:VWGH:2008:2005050316.X02`) stehen Wort für Wort so im Rechtssatztext. Die Eingaben `terrasseGenehmigt` und
  `ausgegraben` in `kellerOhneAnrechnung` sind davon gedeckt.
* Die Aussage zum alten § 15 Abs 2 (Nebengebäude gar nicht erfasst) gegen die Fassung zum 1. 1. 2017 (`LWI40010075`).
* Die Grenzwerte beidseitig (1,00 m, 1,20 m, 7 m², halber Umfang, 2 m, 3,50 m und 2,50 m, 3 m, 30 m, 35 m, 3 und 6 m³,
  250 m³, 5,50 m, 20 cm, 265 m³), die Fristenden und die Stichtagssperren.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `AustrianLawLean/WKlG/Anlagen.lean`, `dach` (§ 12 Abs 5): Über 1,20 m Ausladung oder 7 m² gibt die Funktion fest
   `unzulaessig`, obwohl ihr Docstring die Gegenlesart ausdrücklich offen nennt. Satz 2 lautet „Werden diese Maße
   überschritten, sind diese Bauteile im Ausmaß der Überschreitung der bebauten Fläche des Kleingartens zuzurechnen.“ Die
   offene Lesart ist damit im Code entschieden (AGENTS.md, „Offene Lesarten nicht im Code entscheiden“).
   Vorschlag: Über den Maßen ein offener Ausgang (etwa `ungeregelt` mit angepasstem Docstring des Konstruktors oder ein
   eigener Konstruktor); die beiden Lesarten bleiben als Vergleichsfunktionen mit Satz. `dach_waende_grenzen` und
   `dach_ueber_maß_lesarten` nachziehen.

## Klasse 3: überzogen

1. `Anlagen.lean`, `senkgrubeZulaessig`, `balkoneZulaessig`, `grenzwandZulaessig`; `Gemeinschaft.lean`, `flugdachZulaessig`,
   `befahrbarZulaessig`: `some true` unter dem Namen „zulässig“ prüft nur notwendige Bedingungen.
   * Senkgrube: 3 m³ und 35 m ergeben `true`, auch wenn nach § 6 Abs 2 in den Kanal eingeleitet werden muss (§ 6 Abs 4:
     Senkgrube nur, wenn keine Verpflichtung besteht).
   * Grenzwand: § 14 Abs 3 („Gebäude dürfen nur an eine Nachbargrenze angebaut werden“) wird nicht geprüft.
   * Flugdach: Ob der Stellplatz darunter bewilligt oder zulässig ist, steht nur in Klammern im Docstring (§ 7 Abs 3;
     VwGH 2008/05/0133).

   Vorschlag: In `…Eingehalten` umbenennen (Muster `gemeinschaftsmasseEingehalten`) und im Docstring sagen, dass `true`
   nur diesen Satz meint; beim Flugdach zusätzlich eine Eingabe für den zulässigen Stellplatz.
2. `AustrianLawLean/Fragen/KleingartenAnlagen.lean`, `frage_altbau`: „Darf es ohne dessen Zustimmung bleiben? Nein.“ § 23
   Abs 4 ist eine Erlaubnis („sind … auch dann zulässig“, mit Zustimmung). Er nimmt einem Haus, das aus anderem Grund
   rechtmäßig ist (etwa nach seiner Baubewilligung), diesen Stand nicht erkennbar weg. Auch die Widmung als
   Kleingartengebiet fehlt in Frage und Antwort.
   Vorschlag: „Nein, nach der Übergangsregel für Altbauten nicht. In einem Wiener Kleingartengebiet … braucht es die
   Zustimmung; ob das Haus aus anderem Grund bewilligt ist, prüft das Modell nicht.“

## Klasse 4: kleinere Unschärfen

1. `Fragen/KleingartenAnlagen.lean`, `frage_weg`, `frage_altbau`, `frage_kanal`, `frage_unzustellbar`: Die Frage selbst nennt
   Wien nicht, bei `frage_weg` und `frage_unzustellbar` auch keinen Kleingarten. Vorschlag: „in meinem Wiener Kleingarten“.
2. `frage_kanal`: Die Antwort „Ja“ gilt nur in den beiden Kleingartengebieten (`entsorgung` gibt für vorübergehend genutzte
   Flächen `none`). Vorschlag: Widmung nennen.
3. `Anlagen.lean`, `abstandStrasse`, `abstandWeg`: festes `nein` ohne Hinweis, dass § 23 Abs 1 Satz 3, Abs 4 und Abs 9 vom
   Abstand befreien. Vorschlag: ein Satz in beiden Docstrings mit Verweis auf `WKlG.Altbestand`.
4. `Altbestand.lean`, `bestandsschutz`: § 23 Abs 4 nennt den Abstand zu öffentlichen Verkehrsflächen (§ 14 Abs 1) nicht.
   `zulaessig` heißt also nur „trotz der genannten Abweichungen“. Vorschlag: im Docstring von `Bestandsschutz` sagen.
5. `Fristen.lean`, `einwendungNachtraeglich`: Was `einwendung` misst, steht nicht da. Bei Postaufgabe zählt der Postlauf
   nicht in die Frist (§ 33 Abs 3 AVG). Vorschlag: „Tag des Einlangens oder, bei Postaufgabe, Tag der Aufgabe“; dasselbe
   gilt für `Verfahren.einwendungRechtzeitigW`.

## Prüfblatt

Von den als wirkungslos markierten Bestimmungen neu gelesen: §§ 9, 10 und 24. § 24 hat keine eigene Rechtsfolge. § 10
(Baueinstellung) ist als nicht modelliert genannt. § 9 Abs 1 enthält eine Pflicht (Pläne und statische Unterlagen auf der
Baustelle auflegen), ist also nicht wirkungslos; das Modell behauptet dazu nichts.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 2: Dach über den Maßen | Neuer Ausgang `offen` statt unzulässig. |
| Nur notwendige Bedingungen | Fünf Funktionen heißen `…Eingehalten`, Reichweite im Docstring; beim Flugdach ist der zulässige Stellplatz als vorausgesetzt genannt. |
| Frage Altbau | Antwort auf die Übergangsregel beschränkt. |
| Fragen ohne Wien bzw. Widmung | Ergänzt. |
| Abstände, Bestandsschutz, Einwendungstag | In den Docstrings genannt. |
