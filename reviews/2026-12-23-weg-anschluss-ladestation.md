# Review: § 16 Abs 2 Z 2 WEG 2002, Anschlussbedingung bei Langsamladen und Balkon-Photovoltaik (Issue #871)

Stand 23. Dezember 2026, unkommitteter Stand des Zweigs `weg-anschluss-ladestation`. Zuerst wurden nur der Gesetzeswortlaut
(Zitate im Modulkopf) und die beiden Materialienauszüge gelesen und eigene Antworten notiert, dann der Diff. Kein Abruf aus
dem RIS. RIS-Volltext und Rechtsprechung zur Frage lagen nicht vor. Keine Rechtsauskunft.

## Ergebnis

Die Logik stimmt mit den eigenen Antworten überein; kein Fund der Klasse 1.

| Fall | erwartet und im Modell |
|---|---|
| Langsamladen, allgemeine Teile, Anschluss möglich und zumutbar, niemand widerspricht | Fiktion nach Abs 5 (ohne Anschlussbedingung), bei ordnungsgemäßer Verständigung |
| ebenso, ein Widerspruch | kein „jedenfalls“; Ersetzung nur bei Übung des Verkehrs oder wichtigem Interesse, sonst nicht |
| ebenso, keine Einrichtung | „jedenfalls“; Z 1 und Z 3 bleiben |
| Balkon-PV mit Gemeinschaftsanlage | wie beim Laden; Fiktion nur für die steckerfertige Anlage |
| Schnellladen | weder „jedenfalls“ noch Fiktion |
| Rundfunk | wie bisher |
| Barrierefreiheit, Leitungen mit bestehender Einrichtung | „jedenfalls“ ohne Vorbehalt |

`lake build AustrianLawLean --wfail` ist grün. `verify/kernlogik.py` meldet 0 harte Verstöße.

## Befunde

### Klasse 2: wesentlich

1. **Zustimmungsfiktion auch für nicht steckerfertige Balkon-PV behauptet** (`site/befunde.md`, Eintrag „Wallbox: Gibt es schon
   eine Ladeanlage im Haus …“; `WEG/Aenderung.lean`, Befund „Kein Vorrang beim Gericht …“). Beide nennen die
   „Photovoltaikanlage am Balkon“ und sagen dann, wer schweige, gelte trotzdem als zustimmend. Abs 5 nennt nur die
   steckerfertige Kleinsterzeugungsanlage, `fiktionsfaehig .pvAnlageBalkon` ist `false`: Eine Probe mit `ausgang` und
   Schweigen ergibt `zustimmungFehlt`. Außerdem fehlt in `site/befunde.md` die Bedingung der ordnungsgemäßen Verständigung und
   der Frist. Die Überschrift dort sagt zudem, schon das Vorhandensein einer Ladeanlage genüge; nötig ist, dass der Anschluss
   möglich und zumutbar ist (die Begründung 2024 sagt „kann … ausnehmen“).
   Vorschlag: „Wer bei einer Ladevorrichtung zum Langsamladen oder einer steckerfertigen Balkonanlage trotz ordnungsgemäßer
   Verständigung nicht binnen zwei Monaten widerspricht, gilt dennoch als zustimmend“; Überschrift „Kann man an eine
   bestehende Ladeanlage anschließen …“.

### Klasse 3: kleiner

2. **Falsche Fundstelle in den Materialien** (`WEG/Aenderung.lean`, `## Materialien`): „ErläutRV 1174 …, Allgemeiner Teil,
   ‚Zu § 16 Abs. 2 Z 2‘“. Der Auszug ist nicht der Allgemeine Teil: Er verweist selbst in Punkt 6 auf „Punkt C.5 des
   Allgemeinen Teils“. Richtig wohl „Besonderer Teil“ oder nur „zu § 16 Abs 2 Z 2, Punkte 2 und 4“.
3. **Zitat nicht wortgleich** (ebenda): ‚erforderliche Anforderungen (Langsamladen, …)‘. Die Quelle hat „erforderlichen
   Anforderungen (…)“. Die übrigen Zitate des Abschnitts stimmen wörtlich.
4. **Gate rot: `site/module.md` veraltet.** `python3 tools/module_erzeugen.py --pruefen` meldet FEHLER (neue Zeile
   `-- Modultabelle` in `WEG/Aenderung.lean`). Erzeuger laufen lassen.
5. **Verweis auf gelöschten Satz** (`WEG/Aenderung.lean`, Modulkopf, Absatz zum wichtigen Interesse): „wo das wichtige
   Interesse entschieden ist, rechnet alles wie bisher (`z2Wertung_wie_bisher`)“. Den Satz gibt es nicht mehr; der Bau der
   Webseite löst den Namen nicht auf. Der Absatz nennt außerdem noch die „jedenfalls“-Änderung als Teil der Tatsachenseite;
   sie ist jetzt selbst eine Wertung.
6. **Kein Satz hält die Grenze des Vorbehalts fest** (`Art.anschlussVorbehalt`). Drei Mutanten überleben die Übersetzung von
   `WEG/Aenderung.lean`: `.barrierefrei => true` ergänzt, `.leitungenOderHeizung => true` ergänzt, `.pvAnlageBalkon => true`
   entfernt. Vorschlag: ein `decide`-Satz mit `ladePvAnschlussUnmoeglich := .nein`, `anschlussUnzumutbar := .nein`, Übung und
   Interesse `.nein`: Barrierefreiheit und Leitungen `erforderlichErsetzbar`, `pvAnlageBalkon` `erforderlichVerweigerbar`,
   dazu `ausgang` mit Schweigen `zustimmungFehlt` (deckt auch Fund 1).

### Klasse 4: Prosa

7. **`Faelle/Wallbox.lean`, Kopf:** „kein Anschluss an eine bestehende Einrichtung möglich ist“ lässt „oder nicht zumutbar“
   weg. In der Variante steht „an die Lena möglicherweise und zumutbar anschließen kann“; gemeint ist „an die ein Anschluss
   möglich und zumutbar ist“.
8. **`lenasWallbox`:** Der Doc-Kommentar nennt die angenommenen Wertungen, aber nicht die neue Annahme
   `ladePvAnschlussUnmoeglich := .ja` (sie steht nur im Modulkopf).
9. **`CORRECTIONS.md`:** „Ohne Angabe zum Anschluss ist das Ergebnis offen“ gilt nur bei allgemeinen Teilen und wenn weder
   Übung des Verkehrs noch wichtiges Interesse feststehen.
10. **Ladevorrichtung als „Stromleitung“ nicht erwähnt** (`Art.leitungenOderHeizung`, ohne Vorbehalt). Die ErläutRV nennen
    OGH 5 Ob 173/19f (zur früheren Fassung): Leitung samt Wallbox als privilegierte Stromleitung. Das Modell lässt für das
    Laden den Schlusssatz vorgehen. Das ist naheliegend, aber eine Lesart; ein Satz im Doc-Kommentar oder unter „Nicht
    modelliert“ genügt.

## Prüfblatt und offene Punkte

* Die Grenzfalltabelle in `PRUEFBLATT.md` (Abschnitt 4) stimmt mit dem Modell überein (die Zeile „unbekannt“ setzt voraus,
  dass Übung und Interesse nicht feststehen).
* Abschnitt 3 verweist auf `RIS-WEB.md`; diese Datei gibt es nicht, `RIS-WANT.md` ist offen. Die Abfrage zu Ladestationen und
  Photovoltaik seit 2022, der Abgleich des Dokuments `NOR40263403` und `tools/zitate.py` für beide Dateien stehen aus. Der
  Abschnitt `## Rechtsprechung` ist unverändert; vor der Fertigmeldung nachholen.
* Die Nummer „BGBl. I Nr. 92/2024“ steht nicht im Materialienauszug („xxx/2024“), ist aber durch das Zitat des § 58h in
  `WEG/UebergangNovellen2015bis2024.lean` gedeckt.
* Nicht gelaufen: `verify/check_sources.sh` als Ganzes, Webseitenbau, Negativkontrollen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `site/befunde.md` und der Befund in `WEG/Aenderung.lean` nennen die Fiktion nur für Langsamladen und steckerfertige Anlage, mit Verständigung und Frist; Überschrift berichtigt. |
| 2 | „Allgemeiner Teil“ durch „Erläuterungen“ ersetzt. |
| 3 | Zitat wortgleich (‚erforderlichen Anforderungen …‘). |
| 4 | `tools/module_erzeugen.py` ausgeführt. |
| 5 | Verweis auf `z2Wertung_wie_bisher` und ‚Tatsachenseite‘ im Modulkopf berichtigt. |
| 6 | Satz `vorbehalt_grenzen` ergänzt. |
| 7, 8 | Kopf von `Faelle/Wallbox.lean` und Doc-Kommentar von `lenasWallbox` berichtigt. |
| 9 | `CORRECTIONS.md` eingeschränkt. |
| 10 | Lesart zu OGH 5 Ob 173/19f (Stromleitung) im Abschnitt „Materialien“ genannt. |

## Nachtrag nach dem Review: Rechtsprechung

Nach dem Review am 23. 12. 2026 im RIS gelesen (Volltextsuche Justiz): OGH 5 Ob 158/23f (ECLI:AT:OGH0002:2023:0050OB00158.23F.1109.000,
Rn 8) zum Anschlussvorbehalt bei der Wallbox und OGH 5 Ob 152/23y (ECLI:AT:OGH0002:2023:0050OB00152.23Y.1019.000, Rn 11) zum
Langsamladen. Beide stehen jetzt im Abschnitt „Rechtsprechung“ von `WEG/Aenderung.lean`; neu sind `anschlussNichtMoeglich` und
`beschlossene_anlage_hindert_nicht`. Vier eigene Wörter in „…“ stehen jetzt in ‚…‘. Die Entscheidung 5 Ob 114/24m (Treffer zu
‚Photovoltaikanlage‘) wurde nicht gelesen. Dieser Nachtrag hatte keine eigene unabhängige Durchsicht.
