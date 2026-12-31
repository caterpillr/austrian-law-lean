# Markenschutzgesetz 1970, Paket 1: §§ 1 bis 28a (Zeichen, Wirkung, Übertragung, Anmeldung, Schutzdauer)

Erstes von vier Paketen zum MSchG (`10002180`, Kurzname im Stand `MSchG`, Ordner `AustrianLawLean/MarkSchG/`; `MSchG/` ist das Mutterschutzgesetz).

## Was dazukommt

* `MarkSchG/Eintragung.lean` (§§ 4 bis 7, 9): weitere Ausschlussgründe, befugt geführte Zeichen, Inverkehrsetzen mit vorgeschriebener Marke, Strafrahmen.
* `MarkSchG/Schranken.lean` (§§ 10, 12, 13): Transit, Kennzeichnungsmittel, Schranken der Markenrechte, fremde Namen, Nachschlagewerke.
* `MarkSchG/UebertragungLizenz.lean` (§§ 11, 14, 28, 28a): Übergang, Umschreibung, Lizenz und Klagerecht, Rang und Streitanmerkung (mit §§ 43, 45 PatG).
* `MarkSchG/Anmeldung.lean` (§§ 2, 16, 17, 20, 22 bis 27): Anmeldung, Prüfung, Recherche, Teilung, Priorität.
* `MarkSchG/Schutzdauer.lean` (§§ 19, 19a, 77d, PAG §§ 22, 24, 28): Schutzende, Erneuerung mit Nachfrist, Übergang alter Marken, Gebühren.
* `MarkSchG/Schutz.lean` und `Verletzung.lean`: nur `@key` und `@nicht-modelliert` ergänzt, auch für die dort schon gerechneten §§ 33a, 34, 51, 53, 58, weil `stellen.py --streng` eine Datei mit Schlüsseln ganz prüft.
* `Fragen/Marke.lean` (6 Fragen), je eine Zeile auf „Fristen“ (Nachfrist) und zwei auf „Beträge“, ein Befund (§ 77d).

## Verordnungen und Gebühren

* Titelsuche im RIS (Bundesrecht, 31. Dezember 2026) nach „Markenschutz*“, „Patentamt*“, „Marken*“, „PAV*“ und „Patentamtsverordnung“: keine Verordnung des Patentamtspräsidenten zu Anmeldung oder elektronischer Einbringung gefunden. `ris.py gesetz` zu „Patentamtsverordnung“, „Markenverordnung“ und „Markenanmeldeverordnung“ findet nichts.
* PAG § 31 Abs 3 erlaubt Anhebungen durch Verordnung im Patentblatt; eine solche steht nicht im RIS. Die Gebührenseite des Patentamts (abgerufen am 31. Dezember 2026) nennt die Gesetzesbeträge (dazu Schriftengebühren).
* Die PAG-Fassung zum 1. Jänner 2027 hat dieselben Dokumentnummern. Der Ministerialentwurf 83/ME XXVIII. GP schlägt höhere Gebühren vor; ob er Gesetz wird, ist offen.
* Zu § 9 MSchG (Verordnung über die Warenkennzeichnung) nicht eigens gesucht.

## Rechtsprechung

* Im Volltext gelesen: OGH 4Ob3/95 (Klagerecht vor der Umschreibung), OGH 4Ob199/24d Rz 20 bis 22 (Leerübertragung, Register nur deklarativ).
* Nur Rechtssätze gesichtet (je Paragraph bis zu zehn, Justiz): §§ 1 bis 28a. Darunter RS0066845 (Eintragung als prima-facie-Nachweis) und RS0066660 (Verkehrsgeltung), in den Modellen nicht gerechnet.
* OLG Wien, OPM und VwGH nicht eigens durchsucht; EU-Richtlinie 2015/2436 nicht gelesen und nicht zitiert.

## Zweifel, bitte beim Review ansehen

* **§ 77d:** Die erste Fälligkeit nach altem § 19 (Monatsende der Registrierung plus zehn Jahre) und die anschließende neue Fälligkeit (nach dem Anmeldetag) sind eine Lesart, gestützt auf den Wortlaut beider Fassungen und die Seite des Patentamts.
* **Klagerecht des Lizenznehmers:** Die ältere Rechtsprechung (4Ob3/95) spricht allgemein von einem Klagerecht; gerechnet ist § 14 Abs 3 ab 14. Jänner 2019.
* **Vorprüfung, `durchreichen`:** `markenrechtBesteht` und `loeschbarWegenBoesglaeubigkeit` (beide schon im Bestand) geben die Eingabe zurück und tragen jetzt `@key`. Die Stelle knüpft die Folge genau an diese Tatsache; ein `@nicht-modelliert` wäre auch vertretbar.
* **Vorprüfung, `uebersicht`:** `monatsFrist` (Prioritätsfristen von 2, 3 und 6 Monaten) steht auf keiner Übersichtsseite. Sie betreffen nur Anmelder mit früherer Anmeldung oder Ausstellung; nach dem Auftrag kam nur die Erneuerung auf die Fristen-Seite.
* **Zitate:** `zitate.py` meldet in `Verletzung.lean` (Zeilen 201, 234) zwei Anführungen, die schon auf `origin/main` so stehen (eigene Kopfzeilen, kein Gesetzestext).

## Prüfungen

Kein voller Bau, kein Gate.

* Gebaut mit `--wfail`: alle sieben Module in `MarkSchG/`, `Fragen/Marke`, die zwei Übersichtsmodule und die Importeure `Faelle/Sonnenbrot`, `UWG/HaftungUndFristen`, `Fragen/Wettbewerb`.
* Mutation (die fünf neuen Module): 555 gültige Mutanten, zuerst 56 überlebt. Nach neuen Grenzbeispielen überleben nur sieben gleichwertige: `fruehesteZahlung` (2, die Nachbarjahre eines Schaltjahrs haben gleich viele Februartage), `altesEnde` (4: ein Monatsende ist nie der 1. September; `letzterTagMonat` ignoriert den Tag), `naechstesNeuesEnde` (1: Liste um eins länger, gleicher Rückfallwert).
* `alle.sh MSchG`: 69 Prüfungen ohne Fehler. `tools/stellen.py --streng`: 0 Fehler beim MSchG.
* `tools/hinweise.py`: 0 Fehler, 0 Hinweise. `tools/vorpruefung.py`: drei Hinweise, oben begründet.
