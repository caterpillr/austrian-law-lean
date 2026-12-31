# Review: Patientenentschädigung NÖ, Vorarlberg, Burgenland (29. 12. 2026)

Gegenprüfung: zuerst der Gesetzestext (blind), dann die Module und Fragen. Beträge (NÖ 30 000 Euro mit sozialem Härtefall; Vlbg 5 000/45 000 Euro; Bgld 25 000 Euro mit Härtefall), die Jahresfrist samt Jahrestag, Tag danach und 29. Februar, der Dreijahresverfall und die Schadensstichtage stimmen mit der Blindlösung überein. Die „…“-Zitate der Module passen zum Text (Sichtvergleich).

## F1 (Klasse 1): neues Begehren nach Verfall fehlt
`NOePPAG/Entschaedigung.lean`, `befassungMoeglich`, `antragsfrist`.
§ 11 Abs 4 Satz 2: „Ein neuerliches Begehren nach Abs. 3 kann in derselben Sache nicht mehr gestellt werden.“
Modell: keine Eingabe. War eine Entschädigung zuerkannt und verfallen, liefert `befassungMoeglich` weiter `ja`, ebenso `antragsfrist` (etwa nach einem später rechtskräftig beendeten Zivilverfahren). Auch „Nicht modelliert“ nennt den Satz nicht.
Vorschlag: Tatsache `bereitsVerfallen : Bool` in `befassungMoeglich` (dann `nein`), dazu ein Beispiel.

## F2 (Klasse 2): Befund kehrt die Frist um
`site/beitraege/befunde/APneu.md`.
§ 11 Abs 3: „innerhalb eines Jahres nach Abschluss der außergerichtlichen Abklärung“.
Befund: „Der Fonds ist nach einem Jahr ab Abschluss … zu befassen“. Das liest sich als Wartefrist.
Vorschlag: „Das Begehren ist binnen eines Jahres ab Abschluss … zu stellen“. Bei 30 000 und 25 000 Euro die Härtefall-Ausnahme dazusetzen.

## F3 (Klasse 2): Befund sagt, die Kundmachung sei offen
`site/beitraege/befunde/APneu.md`, gegen `BgldPatAnwG/Entschaedigung.lean` (Kopf, „Kundmachung“).
§ 10 Abs 3: „… treten mit 1. Jänner 2024 in Kraft.“ LGBl. Nr. 61/2025 ist am 30. Juli 2025 ausgegeben (Kopf des Moduls, im RIS bestätigt).
Befund: „ihre Kundmachung ist offen“. Vorschlag: „rückwirkend, kundgemacht am 30. Juli 2025“.

## F4 (Klasse 2): Vorfassungen „im Stand verzeichnet“
`VlbgPKSG/Entschaedigung.lean`, Kopf, „Fassung“.
Modell: „Die Vorfassungen von § 5a (2003 bis 2013) sind im Stand verzeichnet, aber nicht gelesen“. `stand/Vlbg-PKSG-20000393.json` hat für § 5a nur `LVB40005522`, keinen Eintrag zu Vorfassungen.
Vorschlag: „sind nicht gelesen“. Außerdem ist „§ 14 der Novelle LGBl. Nr. 44/2013“ ungenau: Es ist § 14 des Gesetzes (Inkrafttretensbestimmung zu dieser Novelle).

## F5 (Klasse 2): Antwort setzt eine nicht genannte Voraussetzung
`Fragen/PatientenEntschaedigungAnwaltschaften.lean`, `frage_vlbg_voraussetzung`.
§ 5a Abs 1: „in einer öffentlichen oder privaten gemeinnützigen Krankenanstalt“.
Die Frage sagt nur „in einem Krankenhaus in Vorarlberg“, die Antwort sagt „Die Voraussetzungen … sind aber erfüllt“ (der Satz setzt `anstaltZulaessig = true`).
Vorschlag: „in einem öffentlichen Krankenhaus“.

## F6 (Klasse 3): NÖ-Stichtag bindet nicht die alten Ereignisse
`NOePPAG/Entschaedigung.lean`, `antragsfrist`, `entgegennahmeFrist`.
§ 18 Abs 1: „Dieses Gesetz tritt am 1. Jänner 2020 in Kraft“.
Nur `stichtag` wird geprüft. Ein Eingang oder eine Entgegennahme vor 2020 wird mit heutigem Stichtag nach dem neuen Gesetz beurteilt (`ja`/`nein`), obwohl der Kopf sagt, die Vorfassung sei nicht gelesen.
Vorschlag: auch bei `eingang` bzw. `entgegen` vor 2020 `offen`.

## F7 (Klasse 3): Vorarlberg, Zahlung durch den Rechtsträger
`VlbgPKSG/Entschaedigung.lean`, `rueckzahlungCent`.
§ 5a Abs 5: „vom ordentlichen Gericht zuerkannt oder von der Haftpflichtversicherung des Rechtsträgers der Krankenanstalt geleistet“.
Anders als in NÖ (§ 12 Abs 1) und Bgld (§ 6i Abs 1) fehlt die Leistung des Rechtsträgers selbst. Der Parameter `schadenersatzCent` sagt nicht, welche Quellen zählen; „Nicht modelliert“ schweigt dazu.
Vorschlag: im Docstring festhalten, dass nur diese zwei Quellen zählen und der Text zur Direktzahlung oder zum Vergleich ohne Versicherung schweigt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 (NÖ Verfall) | behoben: `befassungMoeglich` hat die Tatsache `bereitsVerfallen`; Beispiel `beispiel_noe_verfallen` |
| F2 (Befund Frist) | behoben: Befund im Modul-Beitrag („binnen eines Jahres … zu stellen“) |
| F3 (Befund Kundmachung) | behoben: Kundmachung 30. Juli 2025 aus dem Landesgesetzblatt (RIS-Abruf) |
| F4 (Vorfassungen, Novelle) | behoben: Kopf „nicht gelesen“; § 14 als Inkrafttretensbestimmung benannt |
| F5 (Vlbg Krankenanstalt) | behoben: Frage nennt das öffentliche Krankenhaus |
| F6 (NÖ Stichtag vor 2020) | behoben: Eingang und Entgegennahme vor 2020 sind `offen` |
| F7 (Vlbg Quellen) | behoben: Docstring nennt die zwei Quellen des § 5a Abs 5 |
