# Gegenprüfung (PR): Oö. LVBG §§ 3, 11, 22, 25a, 25c, 48a, 51a, 64a, 88

Vorgehen nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Gesetzestext (`.ris-cache`, Gesamtfassung), Fragen und
Signaturen, eigene Antworten und Grenztage, danach Vergleich mit den Modulen. Keine Rechtsauskunft. Nicht gebaut, nichts geändert.

## Klasse 1: falsches Ergebnis

### 1.1 `OoeLVBG/Aufnahme.lean`, `vorrueckung`: sicheres `ja` trotz Karenzurlaub
`vorrueckung .bedienstete false ⟨2025,7,1⟩ ⟨2027,7,1⟩ = some .ja` (ebenso `.msl`) rechnet reine Kalenderzeit. § 48 Abs 2 Oö. LVBG:
„Die Zeit des Karenzurlaubes ist für Rechte, die von der Dauer des Dienstverhältnisses abhängen, nicht zu berücksichtigen.“
(Ausnahmen Abs 2a bis 4, Abs 4 nur zur Hälfte). Nach § 48a Abs 4 Satz 2 ist die Bildungskarenz einem Karenzurlaub nach § 48 Abs 1 und 2
gleichzuhalten. Gegenbeispiel: letzte Vorrückung 1. 7. 2025, ein Jahr Bildungskarenz im Jahr 2026: am 1. 7. 2027 ist die
Zweijahresfrist nach diesen Bestimmungen noch nicht erfüllt, das Modell sagt `ja`. Die Bedingung ist weder Eingabe noch unter
`## Nicht modelliert` genannt; das Prüfblatt führt § 48 nicht. (Dass die Vorrückung ein solches Recht ist, folgt aus dem Wortlaut und
§ 48 Abs 4; Rechtsprechung dazu wurde nicht gesucht.) Vorschlag: Eingabe für nicht zählende Zeiten oder, falls solche vorliegen, `none`;
mindestens die Annahme in Kopf und Docstring nennen. Bei Lehrkräften spricht § 22 Abs 2 zudem von ‚Treuezeit‘.

## Klasse 2: irreführend oder ungedeckt

### 2.1 `OoeLVBG/Zeitwertkonto.lean`, `auszuzahlen`: Konsumationsphase fehlt
Endet das Dienstverhältnis während der Konsumationsphase, ist nach § 25c Abs 9 nur der auf die unverbrauchte Zeit entfallende Teil
auszuzahlen. `auszuzahlen` hat dafür keine Eingabe; mit `z1Grund := true` (Z 1 lit d) und `dauerhaftUnmoeglich := .ja` antwortet es
`some .ja`, laut Docstring zum „Gesamtguthaben“. Auch beim vereinbarten Ende der Konsumation (Abs 4) wäre nichts mehr offen. Vorschlag:
Eingabe `inKonsumation` (dann `none`, Verweis auf `restAuszahlung`) oder ausdrückliche Annahme ‚Ansparphase‘.

### 2.2 `Fragen/VertragsbediensteteOoeZeit.lean`, `frage_vertragsbediensteteooezeit_aufnahme`
„Wer nach § 3 Abs 2 gleichgestellt ist, braucht diese Nachsicht nicht“ gilt nur auf nicht vorbehaltenen Arbeitsplätzen. Auf
vorbehaltenen braucht auch die gleichgestellte Person das Absehen nach § 3 Abs 4 und § 11 Abs 4; das Modell selbst gibt dort ohne
`absehensGrund` `ausgeschlossen`. Vorschlag: „auf einem nicht vorbehaltenen Arbeitsplatz“ im zweiten Satz wiederholen.

## Klasse 3: kleinere Punkte

1. `Teilzeit.lean` (`## Lesarten`, `karenzMeldung`, `kuendigungRechtzeitig`) und `Zeitwertkonto.lean` (`aenderungRechtzeitig`): Gerechnet
   wird mit `Regel.zivilrecht` (Art 5 EuFrÜb, Samstag frei). Der Kopf nennt für Samstag, Sonn- und Feiertag nur § 903 ABGB; dessen
   Verschiebung nennt den Samstag nicht. Fundstelle ergänzen.
2. `ooelvbg_aenderung_grenzen`: Der Docstring beschreibt den 31. 10. 2027 (Sonntag, 1. 11. Feiertag), kein Fall mit `jahr = 2028`
   prüft ihn. Die Werte mit `2027` betreffen den 31. 10. 2026.
3. `Zeitwertkonto.lean`, Befund „Vierzehn Monatsbezüge sind ein Jahr“: „genau vierzehn“ ist nicht bewiesen. Der Satz zeigt nur, dass
   vierzehn reichen; ein Cent weniger (Monatsbezug 4 000 Euro, 40 Stunden) ergibt 11 Monate und 30 Tage, also ebenfalls 12 × 30 Tage.
4. `vorrueckung` und `gewaehrbar` antworten am Jahrestag (zwei bzw. vier Jahre „nach“) sicher, während `alterErfuellt`/`karenzTag` den
   entsprechenden Tag `offen` lassen. Bei `vorrueckung` steht die Lesart im Kopf, beim Abstand des § 48a nur allgemein („bis zum Antritt“).
5. `Teilzeit.teilzeit`: Ein Stichtag vor der Geburt ergibt `zuGewaehren` (nicht abgefangene unmögliche Eingabe).
6. `frage_vertragsbediensteteooezeit_folgebeschaeftigung`: Die Antwort nennt nicht, dass der Einfluss in die zwölf Monate vor der
   Auflösung fallen muss (§ 51a Abs 1 Z 2).

## Geprüft ohne Fund

- § 25a: Altersgrenze 7/8 und Fassungen, Abs 6 vor Abs 3, Wochenfrist, Schutzende (28. 4. 2026, 6. 4. 2027), acht Wochen (26. 4. 2027).
- § 25c/§ 88: 2 bis 25 Punkte und Übergang 2021, Viertelgrenze, Rundung der Bezugswerte, 101,00/202,26, sechs Monate, Ende der
  Ansparphase, 15 bis 40 Stunden, Formel Abs 5, 4,33, Abs 8 Z 2 bis 4.
- § 48a, § 51a (alle fünf Ausnahmen, 30. 9. 2027, 17/30), § 3 und § 11, § 64a Dauern, 54 Monate. COVID 2020: keine modellierte Frist
  betroffen, die ich sehe.
- Als ‚ohne Wirkung‘ markiert, nachgelesen: §§ 73, 73a, 74: bestätigt.
- Judikatur wiederholt (nur Rechtssätze): ‚Oö. LVBG §22‘ VwGH 0 Treffer, ‚Oö. LVBG §25a‘ Justiz 0 Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1 (Vorrückung) | Eingabe `ohneNichtZaehlendeZeit`; sonst `none`; Beispiel. |
| Klasse 2 (Konsumationsphase) | Feld `konsumationBegonnen`; dann `none`. |
| Klasse 2 (Aufnahmefrage) | Antwort eingeschränkt. |
| Klasse 3 | Art 5 EuFrÜb für den Samstag genannt, Befund zu den vierzehn Bezügen als hinreichend formuliert. Die übrigen kleinen Punkte bleiben: die Jahrestage und der Stichtag vor der Geburt sind Randfälle, die keine Antwort einer Frage ändern. |
