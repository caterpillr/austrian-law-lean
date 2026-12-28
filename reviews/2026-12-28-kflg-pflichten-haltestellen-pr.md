# Review KflG §§ 8, 9, 10a, 12, 24, 27-29, 32b-35, 38-42, 47 (nur gelesen, nicht gebaut)

Pfade unter AustrianLawLean/KflG/. Ergebnis: 1x Klasse 1, 3x Klasse 2, 4x Klasse 3, 4x Klasse 4.

## Klasse 1
1. Pflichten.lean, `beschwerdeZulaessig`. § 32b Abs 2: „binnen drei Monaten nach Eingang ... keine endgültige Beantwortung“. Die Eingabe `beantwortet : Bool` hat
   keinen Tag. Wird erst nach 4 Monaten geantwortet (keine Einigung nicht gesondert als gescheitert erklärt), liefert das Modell am 1.9. `some .nein`; nach dem Text ist die
   Beschwerde zulässig, weil binnen drei Monaten nichts kam. Das Beispiel `... true false true ⟨2026,3,10⟩ ⟨2026,9,1⟩ = some .nein` legt das fest.
   Fix: `antwortAm : Option Datum`; die Alternative entfällt nur bei Antwort bis zum Fristende (zwischen rechnerischem und verschobenem Ende `offen`); Grenzsätze für
   Antwort am 10.6. / 11.6.; `beschwerde_grenzen` und Fragen nachziehen.

## Klasse 2
2. Berufszugang.lean, `befreiung`, Kopf, Überschrift „Befreiung“, Modultabelle. § 12 befreit von „den Erfordernissen des § 7 Abs. 1 Z 2 erster Satz“. Dieser Satz verlangt
   Staatsbürgerschaft UND Sitz des Unternehmens im Inland. Prosa sagt nur „Befreiung vom Erfordernis der Staatsbürgerschaft“. Fix: beide Erfordernisse nennen
   (die Überschrift des § 12 nennt nur die Staatsbürgerschaft, der Text ist weiter).
3. Erloeschen.lean, `weiterfuehrungOhneVerkehrsleiter`, `fortbetrieb_monatsende`. § 28 Abs 1: „Verlängerung dieser Frist um höchstens drei Monate“. Beginn 31.8.2026:
   6+3 gestaffelt = 28.5.2027, als Neunmonatsfrist (§ 902 Abs 2 ABGB) = 31.5.2027. Der Text entscheidet das nicht; das Modell gibt am 31.5. sicher `.nein`.
   Fix: Ende zwischen `(beginn+6)+m` und `beginn+(6+m)` als `Ende.offen`; Satz „28.5. ja, 31.5. offen, 1.6. nein“; Annahme und Doc anpassen.
4. Haltestellen.lean, `zeichenpflicht` (Zweig `voruebergehendEingestellt`). § 34 Abs 4: „zu entfernen, oder sie bei vorübergehender Betriebseinstellung als ungültig zu
   kennzeichnen“. Entfernen knüpft an Erlöschen und Auflassung, bei vorübergehender Einstellung an das Kennzeichnen. `entfernenOderKennzeichnen` stellt dort ein
   Wahlrecht als sicher hin. Fix: Konstruktor `kennzeichnen`, oder die Wahlmöglichkeit im Doc als Lesart mit Gegenlesart ausweisen (dann Klasse 3).

## Klasse 3
5. Berufszugang.lean, `ueberpruefungUeberfaellig`. § 8 Abs 2 („zumindest alle fünf Jahre zu überprüfen“): am Ende hängt eine Handlung. Letzte Prüfung 14.3.2021,
   Ende Sa 14.3.2026: am 16.3. sicher `some true`. AGENTS.md verlangt dort `offen` (nur bloßer Zeitablauf darf stehen bleiben). Fix: `Ende` wie in § 35 Abs 4.
6. Haltestellen.lean, `zusammenzufassen`. § 33 Abs 3 endet mit „und jedenfalls einheitlich zu bezeichnen“: gilt auch, wenn betrieblich mehrere Bereiche nötig sind.
   Weder modelliert noch unter „Nicht modelliert“. Fix: eigene Funktion oder Eintrag.
7. Pflichten.lean, `pruefungVorInbetriebnahme`. `some false` gilt nur nach Abs 3; die Quartalsprüfung nach § 40 Abs 1 bleibt. Die Voraussetzung „vorübergehend außer
   Verkehr gesetzt“ steht nur im Doc. Fix: Doc „nur Abs 3“ ergänzen oder Eingabe aufnehmen.
8. Berufszugang.lean, `gleichgestellt false false = some false`: § 12 Satz 2 nennt nur den Weg über die Reziprozität (Staatsverträge nicht geprüft). Fix: im Doc
   „nach § 12 nicht gleichgestellt“ sagen oder `none`.

## Klasse 4
9. Erloeschen.lean, „Nicht modelliert“: § 29 Abs 2 Satz 2 (Rechte nach § 7 Abs 1 Z 4 lit b, c, e bleiben unberührt) fehlt. Berufszugang.lean: § 10a Abs 2
   (alte Betriebsleiter gelten als Verkehrsleiter) fehlt.
10. Pflichten.lean, Befund „nur ausnahmsweise Linienfahrzeug (`taxi_nur_mit_bewilligung`)“: Der Satz zeigt nur „ohne besondere Bewilligung nicht“. Titel anpassen.
11. Rechtsprechungsabschnitte: „Normsuche fand keinen Rechtssatz“. Laut RIS-WEB.md Abschnitt 4 trifft die Norm-Suche der Webseite keine Paragraphen; die Wortsuche
    fand z. B. § 8: 6, § 28: 10, § 34: 5, § 39: 10 Treffer (ungelesen). PRUEFBLATT nennt für § 8 dagegen 0. Fix: Suchweg (API oder Web) und ungelesene Treffer nennen.
12. Haltestellen.lean, `gemeinde_ohne_rechtliches_interesse`: entfaltet nur die Definition; laut AGENTS.md so ausweisen.

## Nicht prüfbar
- Die VwGH-Aussagen und »…«-Zitate (2006/03/0014, 2012/03/0128, 2011/03/0102, 2002/03/0157 X01/X02, Ra 2016/03/0116): In den gespeicherten Quellen und im
  .ris-cache liegen nur Trefferlisten, keine Rechtssatztexte. Vor dem PR Texte speichern und vergleichen (`tools/hinweise.py` braucht sie im Zwischenspeicher).

## Ohne Befund
- Als „ohne Wirkung“ markiert und nachgelesen: § 26, § 35 Abs 1-3 (abgelaufen), § 8a (Muster, Seriennummern): bestätigt.
- Grenzen §§ 9, 34, 35 Abs 4, 39, 40, 41, 42 Abs 1 und 3, 47 und die Docstrings der übrigen Sätze: kein Fehler gefunden.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Beschwerde nach verspäteter Antwort | `beschwerdeZulaessig` nimmt den Tag der Antwort; Grenzsätze und Fragen angepasst |
| 2 § 12 | Docstring und Modultabelle nennen Staatsbürgerschaft und Inlandssitz |
| 3 Monatsende bei § 28 | zwischen beiden Rechenweisen `offen` |
| 4 Vorübergehende Einstellung | Konstruktor `kennzeichnen`, Lesart im Docstring |
| 5 Fünfjahresfrist am Wochenende | `offen`, mit Beispiel |
| 6 bis 9 | Docstrings und „Nicht modelliert“ ergänzt |
| 10, 12 | Befund berichtigt, Sätze als ausgewiesen gekennzeichnet |
| 11 Rechtsprechung | Grenze der Normsuche genannt. Die angeführten VwGH-Rechtssätze wurden nach dem Review erneut aus dem RIS abgerufen und gegen die Module gelesen |
