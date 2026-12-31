# Review: K-SGAG, Ausspielbewilligung, Spielerschutz im Salon, Beschlagnahme und Strafen (§§ 9, 14, 25-27, 34, 34a, 34c)

Datum: 2026-12-30. Gutachter: ein zweiter Claude-Agent, in zwei Schritten: zuerst nur Gesetzestext (ganzes Gesetz mit § 38 und
Anlagen), Signaturen und Fragen ohne Antworten, dann Vergleich mit dem Modell. Keine Rechtsauskunft.

## Eigene Antworten (vor dem Lesen des Modells)

1. 17 Jahre, nur zusehen: nein (§ 14 Abs 2). 2. Uniform nach Dienst: nein, außer die Geschäftsleitung gestattet es im Einzelfall.
3. Verlust 5. 5. 2025, Klage 5. 5. 2028 (Freitag): rechtzeitig. 4. Offensichtlich falsche Angaben: Wortlaut zweideutig, offen.
5. 80 000 / 16 000 Euro für zehn Automaten: genügt, soweit es um Kapital und Sicherstellung geht. 6. Fünfzehn Jahre: nein.
7. Bestraft vor drei Jahren: keine Herausgabe. 8. 500 Euro: 300 Abgaben, 200 Strafe, nichts zurück. 9. 15 000 Euro: nein.

Grenztage: Die Höchst- und Mindestbeträge, 32/80 und 8/16 Stunden, fünf Jahre Aufbewahrung, fünf und drei Jahre in § 27 und der
Beginn am 10. 12. 2024 stimmen mit dem Modell überein. Abweichungen stehen unten. Die Zitate in „…“ stehen (an den Auslassungen
geteilt) wörtlich im Gesetzestext. Lean wurde nicht gebaut; die Ergebnisse unten sind aus den Definitionen gelesen.

## Funde

### Klasse 1: falsches Ergebnis

* **1.1 `Salon.klageRechtzeitig`: `offen`, wo das Ende feststehend rückt.** `klageRechtzeitig (argKalender .offen) ⟨2025,1,16⟩
  ⟨2028,1,17⟩` gibt `offen` (16. 1. 2028 ist ein Sonntag); ebenso `⟨2025,5,6⟩ ⟨2028,5,8⟩` (Samstag). § 903 Satz 3 ABGB und Art 5
  EuFrÜb gelten für die Klagefrist (RS0017550, so im Kopf von `Grundlagen/Fristende`; „nicht mehr als Lesart zu führen“), und
  `GSpG.Spielbank` rechnet die gleichlautende Frist mit dem nächsten Werktag. Richtig ist `ja`; offen bleibt nur der Karfreitag.
  Behebung: `Regel.zivilrecht.ende` ohne `Ende.aus` mit dem rechnerischen Tag; Lesart im Kopf, Docstring und Beispiel anpassen.
* **1.2 `Strafen.verfolgungsverjaehrt` und `strafbarkeitVerjaehrt`: für Abschlüsse vor dem 1. 5. 2020 für immer `offen`.**
  `verfolgungsverjaehrt k ⟨2019,12,17⟩ ⟨2026,1,1⟩ .nein` gibt `offen`, ebenso `⟨2020,1,10⟩ ⟨2030,1,1⟩`;
  `strafbarkeitVerjaehrt ⟨2020,1,10⟩ ⟨2030,1,1⟩ .nein` gibt `offen`. Die Zeit vom 22. 3. bis 30. 4. 2020 sind höchstens
  40 Tage; danach (samt Verschiebung auf einen Werktag) ist sicher verjährt. `offen` nur bis zum um 40 Tage verlängerten Ende.
* **1.3 `Massnahmen.beruehrt2020`: verschobenes Ende übersehen (Randtag).** Vorläufige Beschlagnahme am 22. 2. 2020: plus 28 Tage
  ist Samstag, 21. 3.; die Frist endet damit erst am 23. 3. und lief am 22. 3. noch. `beruehrt2020` prüft den unverschobenen Tag;
  `Lage.selbstaendigErkennbar ⟨⟨2020,2,22⟩, false, false, false, .ja⟩ ⟨2020,3,24⟩` gibt sicher `ja`. Richtig wäre `none`.

### Klasse 2: irreführend oder überzogen

* **2.1 Befund in `Salon`: „Mit gültiger Spielerkarte und Ausweis steht § 14 dem Spiel nicht entgegen“.** Das ist nicht bewiesen
  und falsch: Minderjährige mit Ausweis, Uniform ohne Ausnahme und vor allem nach § 14 Abs 10 lit d oder Abs 15 Gesperrte haben
  Ausweis und Karte. `Besucher` hat keine Eingabe zur Sperre; `spielNichtEntgegen` gibt für eine gesperrte Person `ja`.
  Behebung: Sperre als Eingabe oder im Docstring und unter „Nicht modelliert“ nennen; den Befund auf den Satz beschränken.
* **2.2 `Ausspielbewilligung.Verstoss.massnahme`: Entzug beim ersten Verstoß.** `⟨true, false, false, .ja⟩` gibt `entzug`, obwohl
  § 9 Abs 7 „in nachstehender Reihenfolge“ verlangt und der Kopf sagt: „Der erste Verstoß führt zum Auftrag“. Ob lit d die
  Stufen a bis c überspringen darf, ist eine Lesart; sie muss als solche dastehen (oder `none`).
* **2.3 `strafbarkeitVerjaehrt`: keine Verschiebung an freien Tagen, entgegen dem Kopf.** Der Kopf sagt für die Verjährung, an
  einem freien Jahrestag sei die Verschiebung offen; nur `verfolgungsverjaehrt` rechnet so. `strafbarkeitVerjaehrt ⟨2022,3,6⟩
  ⟨2027,3,8⟩ .nein` gibt sicher `ja` (6. 3. 2027 ist ein Samstag).
* **2.4 Frage `siebzehn_nur_zuschauen`: Die Person ist 16.** Geburtstag 1. 6. 2009, Besuch 31. 5. 2026. Tag auf den 1. 6. 2026
  oder später setzen.

### Klasse 3

* **3.1 `angabenHindernNicht`.** Bei richtigen Angaben und ohne Befragung `ja`, gegen den bloßen Wortlaut: als Lesart benannt, aber
  kein Satz zeigt den Unterschied, und ein Abschnitt `## Spannungen` mit der Wortlautfrage fehlt. „Unvollständige“ Angaben haben
  keinen Konstruktor (`richtigUndVollstaendig`, sonst nur „unrichtig…“).
* **3.2 `vertiefungGenuegt`.** Weniger als 8 bzw. 16 Stunden in einer Schulung gibt sicher `nein`; der Text verlangt das Ausmaß je
  Zeitraum, 4 und 4 Stunden können genügen. `stunden` als Summe beschreiben oder `offen`.
* **3.3 `geldwaescheStrafeZulaessig`.** `true (some 100000) 2200000` gibt `offen`: Für den schweren Verstoß wäre weniger zulässig
  als für den einfachen nach Abs 1 (22 000 Euro). Bis 22 000 Euro `ja`. Zur Lesart auch Art 59 Abs 2 lit e der
  Richtlinie (EU) 2015/849 bedenken (§ 37 lit e): Höchstmaß mindestens das Zweifache „oder“ mindestens 1 Million Euro (nicht
  nachgelesen).
* **3.4 `rahmen`.** Kein Satz und kein Beispiel liest `ersatzWochen`; Mutanten (3 oder 6 Wochen geändert) überleben.
* **3.5 `vernichtenBis`.** An der Frist hängt eine Handlung der Behörde; nach AGENTS.md wäre ein freier letzter Tag `offen`.

### Klasse 4

* § 25 Abs 2 Satz 1 (vorläufige Beschlagnahme) ist weder modelliert noch unter „Nicht modelliert“ genannt.
* `Lage.selbstaendigErkennbar` nimmt einen Tag vor der Beschlagnahme an (bei unbekanntem Aufenthalt `ja`).
* `geldstrafeZulaessig`: unter 1 000 Euro (§ 20 VStG erlaubt höchstens die Hälfte) könnte `nein` stehen statt `offen`.
* `krnt_klagefrist_je_verlust` sind zwei Zahlenbeispiele; der Docstring von `krnt_grundschulung_besonders` sagt mehr
  („32 Stunden genügen ihnen nicht“) als der Satz.
* `spielNichtEntgegen` prüft auch § 14 Abs 5, der Docstring nennt nur Abs 4.
* Die Übergangsregel für Einzelaufstellungen bis 30. 10. 2025 (Anlage, Art II zu LGBl. Nr. 88/2024) ist nicht erwähnt.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1.1 Klagefrist nach freiem Tag `offen` | Behoben: das Ende rückt auf den nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb, RS0017550), Karfreitag bleibt offen; Lesart, Beispiel und Übersichtszeile nachgezogen. |
| 1.2 Verjährung bei Altfällen für immer `offen` | Behoben: `offen` nur bis 40 Tage nach dem rechnerischen Ende (und dem nächsten Werktag), danach `ja`. |
| 1.3 Frühjahr 2020 mit unverschobenem Ende | Behoben: `beruehrt2020` rechnet mit dem verschobenen Ende. |
| 2.1 Spielsperre fehlt | Behoben: Eingabe `spielsperre` (§ 14 Abs 10 lit d, Abs 15); Befund neu gefasst. |
| 2.2 Entzug beim ersten Verstoß | Behoben: ohne die früheren Stufen `none`; Lesart genannt. |
| 2.3 Strafbarkeitsverjährung nach freiem Tag sicher `ja` | Behoben: bis zum nächsten Werktag `offen`. |
| 2.4 Besuchsdatum in der Frage | Behoben: 1. Juni 2026. |
| 3.1 „unvollständige“ Angaben, Wortlautfrage zu Abs 14 Satz 2 | Docstring ergänzt, Abschnitt `## Spannungen` mit der Wortlautfrage. Kein eigener Satz: Die Lesart steht in den Ausgängen `offen`. |
| 3.2 Stunden der Vertiefung | Docstring: alle Stunden des Zeitraums. |
| 3.3 Geldwäsche bei kleinem Nutzen | Behoben: bis 22 000 Euro `ja`; Voraussetzung des Satzes angepasst. |
| 3.4 Ersatzfreiheitsstrafe ohne Beispiel | Beispiel ergänzt. |
| 3.5 Vernichtungsfrist | Behoben: `vernichtungInFrist`, nach freiem Jahrestag `offen`. |
| 4 Kleinigkeiten | § 25 Abs 2 und die Übergangsregel zur Einzelaufstellung unter „Nicht modelliert“; Tag vor der Beschlagnahme `none`; Docstrings gekürzt. „Unter der halben Mindeststrafe“ bleibt `offen`. |
