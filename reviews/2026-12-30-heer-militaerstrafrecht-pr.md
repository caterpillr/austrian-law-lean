# Zweitreview Militärstrafgesetz (§§ 6, 7, 8, 9, 12, 14, 17)

Dateien: `AustrianLawLean/MilStG/Strafrahmen.lean` (S), `AustrianLawLean/Fragen/HeerStrafrecht.lean` (F). Zitate-Lauf (`tools/zitate.py` auf S): OK. Kein Build.

## Klasse 1 (falsches Rechtsergebnis)

1. Alter fehlt (`einberufungRahmen`, `abwesenheitRahmen`, `desertionRahmen`, `ungehorsamRahmen`, `wirkungen`). JGG (NOR40250209, NOR40261199): § 5 Z 4 halbiert bei Jugendlichen das Höchstmaß und streicht das Mindestmaß; § 19 Abs 1 verweist fürs Mindestmaß bei unter 21 darauf. § 9 Abs 1 und § 14 sind also für die typischen Grundwehrdiener nicht „6 bis 60“, sondern ohne Mindestmaß (unter 18: bis 30; § 12: bis 12). § 5 Z 10: bei Jugendstraftaten treten die Rechtsfolgen nicht ein, `wirkungen` sagt trotzdem `ja` (§ 19 Abs 2 übernimmt Z 10 nicht). Der Kopf nennt „JGG“ nur beim „Ja bei § 6“. Fix: Alter zur Tatzeit als Eingabe (mindestens „unter 21“ → anderer Ausgang/`offen`).
2. `desertionRahmen`: § 9 Abs 1 verlangt „auf die im § 8 angeführte Weise“ (Verlassen oder Fernbleiben). Keine Eingabe, nicht im Docstring: die bloße Absicht ergibt `.vonBis 6 60`. Fix: Eingabe `verlassen` wie bei § 8.
3. `abwesenheitRahmen`: kein Vorsatz. „wenn auch nur fahrlässig“ betrifft nur das Sich-Entziehen; Verlassen/Fernbleiben braucht Vorsatz (§ 1 MilStG, § 7 Abs 1 StGB). Fahrlässiges Fernbleiben (verschlafen, Termin verwechselt) ergibt `.bisZu 6`. § 7 hat die Eingabe `vorsaetzlich`, § 8 nicht.
4. `einberufungRahmen`, `zugestellt` („der Einberufungsbefehl ist zugestellt“): Nach § 24 Abs 2 WG 2001 (NOR40262473) kann durch allgemeine Bekanntmachung einberufen werden; nach § 23a Abs 2 (NOR40218187) gelten Betroffene mit der Verfügung als zum Aufschubpräsenzdienst einberufen. Ohne Zustellung liefert das Modell `.keinTatbestand`. RS0049628 (1972) betrifft nur den Einberufungsbefehl. Fix: Eingabe „Einberufung wirksam“, die drei Wege nennen.

## Klasse 2 (irreführend)

5. `desertionRahmen` `ohneEinsatzBezug` (Docstring, `## Befunde`, F `frage_desertion_privileg`): § 9 Abs 2 schließt nur den Einsatz nach § 2 Abs 1 **lit a** WG aus. Wer bei einem Einsatz nach lit b desertiert, würde `false` eingeben und das Privileg verlieren. „lit a“ in Name oder Docstring.
6. `ungehorsamFestgestellt` verlangt keinen Vorsatz. Fahrlässige Nichtbefolgung mit Gefahr ist § 13 (bis 1 Jahr, nicht modelliert), das Modell gäbe `.bisZu 24` bzw. `.vonBis 6 60`. Vorsatz in den Docstring oder als Eingabe.
7. `wirkungen`: Teilbedingte Strafe (z. B. 12 Monate, davon 8 unbedingt) lässt sich nur als `unbedingt := false` eingeben und ergibt sicher `nein`, obwohl mehr als sechs Monate nicht bedingt nachgesehen sind. Fix: unbedingten Teil in Monaten eingeben.
8. `wirkungen`: § 44 Abs 2 StGB (NOR12039037) erlaubt die bedingte Nachsicht der Rechtsfolgen. Das Modell sagt `ja`, „nicht geprüft“ steht nur im Kopf. Eingabe `rechtsfolgeNachgesehen` oder Annahme im Docstring.
9. S `## Nicht modelliert`: „§ 15 (… Abs 2 mit erheblichem Nachteil)“: § 15 hat keine Absätze und keinen Nachteil; er stellt die zweckbeeinträchtigende verspätete oder mangelhafte Befolgung gleich.
10. S: „RS0087351 beschreibt die Lesart der Täuschung; nicht gelesen“: Inhaltsangabe eines ungelesenen Rechtssatzes. Streichen.

## Klasse 3 (gering)

11. F `frage_abwesenheit_stunden` beginnt nicht mit Ja/Nein/Offen (W-Frage).
12. `stunden` in ganzen Stunden: 24 h 30 min ist „länger als 24 Stunden“, abgerundet `.keinTatbestand`. Rundungsannahme fehlt (oder Minuten).
13. F `frage_einberufung_31_tage`: „im Grundwehrdienst … bleiben einer Einberufung fern“ ist schief; „Grund, der die Einberufung aufhebt“ unklar. Zustellung/Vorsatz stehen nur im Dateikopf.
14. `einberufungHoechstMonate`: Satz „die Analogie für Abs 2 gegen RS0087167 gilt nur für Übungen“ ist unverständlich. „Eigene Tatbestände (RS0087163)“ gilt laut Rechtssatz nur für Abs 2. RS0087167 erging zur alten Fassung (Truppenübung unter der 30-Tage-Schwelle, heute Abs 3).
15. Kopf: Art. 12 und 24 sind Übergangsbestimmungen der Novellen BGBl I 130/2001 (§§ 2, 32) und 112/2007 (§§ 3, 5, 6, 7), nicht „zu BGBl 344/1970“. „Der erste Satz“ von § 8: § 8 hat nur einen Satz. Klammer beim Zitat § 7 Abs 1 ist sinnlos.
16. Kopf `## Nicht modelliert`: die Punkte „§ 5 und § 6 Abs 2 im Verhältnis zu Verwaltungsverfahren“ (§ 6 Abs 2 ist modelliert) und „COVID-19 … ohne Frist betroffen“ sind unverständlich. Bei der Judikaturzählung fehlt § 9 (15 Treffer, 10 angezeigt).
17. `gemeinschaftOderEinsatz` lädt zur Eingabe „Einsatz“ ein; dort kann § 38 den Rahmen auf bis zu 10 Jahre heben (im Kopf ausgewiesen, im Docstring nicht). § 39 StGB (Rückfall) ist nirgends erwähnt.

## Geprüft ohne Befund

Schwellen und Rahmen der §§ 7 bis 9, 12, 14 (30/31 Tage, 8/9 Tage, 24 h, 192 h), § 6 Abs 1 (mehr als 12 Monate; unbedingt mehr als 6; § 212) und Abs 2, alle sechs Ziffern § 17. RS0087207, RS0087167, RS0087176 sagen, was S behauptet; ebenso RS0087170, RS0087163, RS0049628, RS0087218, RS0087248, RS0087180, RS0082607.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | behoben: Eingabe `unter21` in allen Rahmen und in der Verurteilung, Ergebnis `offen` |
| 2, 3 | behoben: Eingaben `aufWeiseDesParagraph8` (§ 9) und `vorsaetzlich` (§ 8) |
| 4 | behoben: Eingabe `wirksam` statt Zustellung |
| 5, 6 | behoben: Docstrings (lit a; Vorsatz beim Ungehorsam) |
| 7, 8 | behoben: Eingaben `teilbedingt` und `rechtsfolgenNachgesehen`, Ergebnis `offen` |
| 9, 10 | behoben: Text zu § 15, Satz zu RS0087351 gestrichen |
| Klasse 3 | Fragen und Docstrings berichtigt; die ganzen Stunden bei § 8 sind im Kopf genannt |
