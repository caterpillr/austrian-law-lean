# Gegenprüfung: Straßengesetze (Bausperre, Rückerstattung, Zufahrten, Veräußerungsverbot, Behördenfrist)
Inoffiziell, keine Rechtsauskunft.

Geprüft: Diff gegen die gespeicherten RIS-Texte; nichts gebaut, keine Lean-Datei geändert. Keine verdrehte Ungleichung oder Frist gefunden (Klasse 1: nichts).
Pfade unter `AustrianLawLean/`.

## Klasse 2: Widerspruch zum Text

1. `TirStrG/Bausperre.lean:96-99` (`antragsberechtigt`, `zuVerordnen`). § 60 Abs 2: „Besteht bei einem geplanten **Neubau** einer öffentlichen
   Interessentenstraße noch keine Straßeninteressentschaft“. Das Modell lässt die Gemeinde auch beim Ausbau zu (`ja`). Vorschlag: Eingabe
   `neubau : Bool`, Gemeinde nur bei `neubau`; Gegenbeispiel Ausbau.
2. `NOeStrG/Wiederherstellung.lean:157` (`beseitigungAnzuordnen`). § 13b trägt die Überschrift „Bauten an Landesstraßen“. Abs 5 wird mit
   Berufung darauf nur für Landesstraßen beantwortet (sonst `none`), Abs 4 gibt dagegen ohne Straßenart `some ja`. Vorschlag: Abs 4 ebenso
   mit `landesstrasse`, sonst `none`.

## Klasse 3: überzogen oder unvollständig

3. `Fragen/StrassengesetzeAnrainer.lean:41` und `:81`. Zwei Fragen samt Antworten nennen das Land nicht: die Frage zu den erloschenen Rechten
   (nur Tirol, § 73 Abs 2) und die Frage zur Ersitzung (nur NÖ, § 13b Abs 5; die Antwort „Nein“ gilt so für jede Landesstraße).
   Vorschlag: „in Tirol“ bzw. „in Niederösterreich“ in Frage und Antwort.
4. `Fragen/StrassengesetzeAnrainer.lean:100` (sechs Wochen). § 18 Abs 1 verlangt die Zustimmung nur „innerhalb eines Bereichs von acht Metern
   neben dem Straßenrand“ (§ 40a: 15 m), „soweit der Bebauungsplan nichts anderes festlegt“; Radwege u. a. sind ausgenommen. „Zaun neben der
   Straße“ und „Ja“ setzen das stillschweigend voraus. Vorschlag: Annahme in die Antwort („innerhalb der 8 bzw. 15 m, kein abweichender
   Bebauungsplan“).
5. `Fragen/StrassengesetzeAnrainer.lean:22` (Zubau in der Bausperre). „Darf ich trotzdem anbauen? Ja, aber erst nach der Bewilligung einer
   Ausnahme.“ Die Ausnahme hebt nur das Verbot des § 60 Abs 4 auf. Vorschlag: „Baubewilligung, Abstände und andere Vorschriften bleiben
   zusätzlich zu beachten.“
6. `TirStrG/Bausperre.lean:222` und `:246` (`vorherBegonnen`). Letzter Satz des Abs 4: „vor der Erlassung einer **Verordnung** über eine Bausperre“.
   Für die Anlage-3-Trasse (keine Verordnung) nennt der Doc-Kommentar die Anwendung selbst **Analogie**, das Modell antwortet trotzdem sicher
   `nichtErfasst`. (Für Abs 8 trägt „gelten die Abs. 4 bis 6 … sinngemäß“ die Anwendung.) Vorschlag: Grundlage der Sperre als Eingabe,
   bei Anlage 3 `offen`.
7. `TirStrG/Enteignung.lean:174` (`rueckerstattung`). § 73 Abs 1 erlaubt die Aufhebung auch nur für den „betreffende[n] Teil“ (geringerer Umfang);
   das Ergebnis ist stets die volle Summe `verguetung1a + verguetung2b`. Wie der Teilbetrag zu rechnen ist, sagt Abs 3 nicht. Vorschlag: die
   Felder als „auf den rückübereigneten Teil entfallende Vergütung“ beschreiben (Annahme, unter `## Nicht modelliert`) oder Teilfall `offen`.

## Klasse 4: Unschärfen

8. `SbgStrG/Anrainer.lean:54`: Abs 2 Satz 5 steht zugleich unter „nicht modelliert“ („Satz 1 und 5“) und unter „stehen in
   `SbgStrG.Einmuendungen`“. Nicht modelliert sind Satz 1, 3 und 6 (so auch der Kopf von `Einmuendungen`).
9. `SbgStrG/Anrainer.lean:59-60`: Satz verstümmelt („prüft den Inhalt, ob die Straße erfasst ist, prüft …“). Vorschlag: „… prüft nur den Inhalt;
   ob die Straße erfasst ist, prüft `…brauchtZustimmung`.“
10. `SbgStrG/Einmuendungen.lean:130` (`beginnZulaessig`): § 16 Abs 1 Satz 1 bewilligt nur „für eine bestimmte … Frist“; `ja` prüft die Frist nicht.
    Vorschlag: `bewilligt` als „bewilligt und Frist läuft“ beschreiben.
11. `TirStrG/Enteignung.lean:176`: „Außerhalb der lit a spielen Wertänderungen keine Rolle.“ Abs 3 Satz 2 ordnet die Berücksichtigung für lit a an und
    sagt zu lit b und c nichts. Vorschlag: „Im Modell ändern Wertänderungen außerhalb der lit a nichts (Abs 3 Satz 2 nennt nur lit a).“
12. `Fragen/StrassengesetzeAnrainer.lean:91` (Zaun): „völlig neu gebaut“ lässt das Merkmal weg, das der Modulkopf von `OoeStrG.Bauabstand` zu
    VwGH 2006/05/0060 X01 nennt (Ausführung oberhalb des Sockels zur Gänze **geändert**). Vorschlag: „oberhalb des Sockels ganz anders neu gebaut“.
    Der Wortlaut des Rechtssatzes liegt nicht gespeichert vor (nur die Trefferliste) und wurde hier nicht nachgeprüft.

## Ohne Befund

Fünfjahresgrenze und Jahrestag, Abs 8 und 9, § 59, § 75a, § 73 Abs 2, § 11a Abs 4, 5 und 7, § 18 Abs 2 und 3 samt 42-Tage-Rechnung, §§ 26 und 42,
§ 16 Abs 2 Satz 5 und Abs 3; VwGH 96/06/0102 X04 trägt die Zuschreibung; Trefferzahlen der Listen passen.

## Erledigung

Alle Funde bearbeitet: 1 (`neubau` als Eingabe), 2 (`landesstrasse` bei § 13b Abs 4), 3 bis 5 und 12 (Fragen nennen Land,
Schutzbereich und weitere Bewilligungen), 6 (`durchVerordnung`; sonst `offen`), 7 (Vergütung des betroffenen Teils), 8 bis 11
(Kopf- und Docstring-Texte).
