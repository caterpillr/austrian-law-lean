# Review vom 12. Dezember 2026: FreiwG, § 12c ZDG und § 2 Abs 1 lit l FLAG (Lean-Aussagen gegen Prosa)

Gegenprüfung der Lean-Aussagen gegen ihre Prosa nach `AGENTS.md`, Abschnitt 3.2. Gegenstand: alle `theorem`, `example`,
Docstrings sowie die Abschnitte `## Befunde` und `## Lesarten` in `FreiwG/Dienste.lean`, `FreiwG/Sozialjahr.lean`,
`FreiwG/Traeger.lean`, `ZDG/Freiwilligendienst.lean`, `FLAG/Freiwilligendienst.lean`, `Fragen/Freiwilligendienst.lean` und
`Faelle/Freiwilligenjahr.lean`. Nicht geprüft: Wortlaut, Rechtsprechung, Materialien (dafür das semantische Review
`reviews/2026-12-12-freiwg-freiwilligendienste-pr.md`). Zahlenbeispiele von Hand nachgerechnet; nichts gebaut.

## Gesamturteil

Die Kernlogik-Regeln sind eingehalten (keine `Bool := true/false`-Voreinstellungen, keine `Wertung := .ja/.nein` in Feldern,
keine Projektion einer Wertung auf `Bool`). Die Zahlen stimmen. Hauptprobleme: (1) das ZDG-Modul liest das Feld `dienst`
nicht; (2) Freifahrt und Taschengeld lassen unzulässige Kombinationen von Dienst und Ort zu, der Befund „genau für …“ ist
nur in einer Richtung bewiesen; (3) die Wochenstunden gehen nicht in die Teilnahme ein; (4) mehrere „nie/immer/jedes“-Aussagen
sind nur an Einzelfällen belegt, und viele allgemeine Sätze haben kein Beispiel mit konkreten Daten.

| Klasse | Zahl |
|---|---|
| 1 | 1 |
| 2 | 4 |
| 3 | 19 |
| 4 | 3 |

## Klasse 1

**1.1 `ZDG/Freiwilligendienst.lean`: `Nachweis`, `befreit`, `Vereinbarung`, `Vereinbarung.wirktNach`, `Vereinbarung.wirkt`.**
Das Feld `dienst` wird nirgends gelesen; `befreit` gibt für einen Friedens- oder Sozialdienst im Inland `true`, obwohl § 12c
Abs 1 Z 1 ZDG den Dienst „im Ausland“ verlangt. Der Kopf sagt zugleich, das Modell lese „im Ausland“ beim Friedens- und
Sozialdienst, und es prüfe den Einsatzort nicht.

## Klasse 2

**2.1 `FreiwG/Dienste.lean`: `freifahrt`, `freifahrt_gdw`, Befund „Freifahrt genau für zulässige Einsätze im Inland“.**
`freifahrt .sozialjahr .ausland false = true`, obwohl `ortZulaessig` das ausschließt; `freifahrt_gdw` gilt nur unter
`ortZulaessig`, die Richtung „Freifahrt ⇒ zulässig“ ist nicht bewiesen.

**2.2 `FreiwG/Dienste.lean`: `untergrenzeProzent`, `taschengeldZulaessig`, `inland_zulaessig_dann_ausland`.** Die Funktionen
nehmen nur den Ort; `taschengeldZulaessig .ausland …` gilt damit auch für ein Sozialjahr im Ausland, das es nicht gibt.
`frage_taschengeld_400` beantwortet eine Frage zum Sozialjahr mit dem Ausland-Konjunkt.

**2.3 `FreiwG/Sozialjahr.lean`: `Bewerbung.teilnahme`.** Die 34 Wochenstunden (§ 7 Satz 3) gehen nicht ein; der Kopf erweckt
den Eindruck, sie würden geprüft.

**2.4 Nicht-Leerheit und Ausgänge.** (a) Die Annahme von `freifahrt_gdw` wird in keinem Beispiel erfüllt; (b) die Annahme
von `widerruf_wenn_einsatzstellen_fehlen` auch nicht; (c) der Ausgang `.offen` von `nichtHeranzuziehenAbs1` wird nie erreicht.

## Klasse 3

* **3.1** Ohne Beispiel mit konkreten Daten: `liegtVor_monoton`, `neu_strenger_als_alt`, `inland_zulaessig_dann_ausland`;
  `abschnitt4_milder`, `anerkennung_monoton`, `widerruf_monoton`, `widerruf_wenn_einsatzstellen_fehlen`;
  `teilnahme_monoton`, `freistellung_monoton`, `freistellung_aufgerundet`; `nicht_anerkannt_zaehlt_nicht`,
  `restdienst_monoton`, `jeder_monat_ueber_zwei`; `kein_loch_bis_24`.
* **3.2** Folgen allein aus der Definition, ohne Kennzeichnung: `entgelt_schliesst_aus`, `tatsache_fehlt_dann_nein`,
  `rueckerstattung_immer_mangel`, `zahl_fehlt_dann_nein`, `wirkt_offen_gdw`, `nicht_anerkannt_zaehlt_nicht`,
  `zwei_monate_zaehlen_nie`; bei `nicht_anerkannt_zaehlt_nicht` ist die Zuschreibung an BVwG W213 2194699-1 zu stark.
* **3.3** `friedensdienst_freifahrt_nur_im_notstand`: Die Prosa („nur bei Fortsetzung im Inland“) geht weiter als
  `freifahrt d o false = false`.
* **3.4** Befund zur Novelle 2023: „Jedes heute zulässige Taschengeld“ gilt nur im Inland.
* **3.5** `ehrenamt_keine_besondere_form`: Annahme ungenutzt; Befund verallgemeinert eine Entscheidung zu § 52b StudFG.
* **3.6** „Wer noch dort arbeitet, ist immer gesperrt“: nur ein Einzelfall.
* **3.7** Befund „Feststehendes schlägt die Wertung“ nennt die Erwerbssperre, der Satz deckt nur `tatsachen`.
* **3.8** `verstoss14_ausgaenge`: „ab 18 … ohne Wertung“ nur für `.offen` gezeigt.
* **3.9** `freizeit_und_strafe_grenzen`: geprüft wird nur die Konstante `hoechststrafe14`.
* **3.10** `widerruf_z4_grenzen`: „genügen nie“ nur an zwei Einzelfällen.
* **3.11** Befund „15 unabhängige Einsatzstellen“: Die Unabhängigkeit wird nicht geprüft.
* **3.12** Befund „wer zehn Monate durchhält, keinen“: `befreit` verlangt zusätzlich Zertifikat, Anerkennung, Alter.
* **3.13** `abs2_grenze_30`: „neun Monate genügen nie“ nur an einem Fall.
* **3.14** `abs2_ohne_zuweisungsbescheid`: Docstring stellt ein Beispiel als Beleg dar.
* **3.15** Fall, Variante: BVwG W208 2251847-1 ohne den Vorbehalt „nicht tragend“, den die Spannung im ZDG-Modul nennt.
* **3.16** Fall: Trägeranerkennung als Bool angenommen, Alter 18 eingesetzt statt aus dem Geburtsdatum gerechnet.
* **3.17** `alterW`: ohne Untergrenze auch für sehr junge Kinder `ja` bei bejahter Eignung; Schul- und andere
  Mindestalter nicht modelliert.
* **3.18** Sechs Fragen statt zwei bis vier.
* **3.19** `Vereinbarung.mangelBehoben`: „rechtzeitig“ im Docstring, die Frist wird nicht geprüft.

## Klasse 4

* **4.1** `frage_mit_sechzehn`: „keine Untergrenze von 16 Jahren mehr“ ist unklar.
* **4.2** Befund „mit einer über zehn nicht“: doppeldeutig.
* **4.3** Befund zum Taschengeld: „Beide Grenzen sind beidseitig gesichert“ ist ungenau.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Kein Fehler des Modells (wie F1 im semantischen Review): Nach § 27 Z 1 FreiwG finden Friedens- und Sozialdienst stets an Einsatzstellen im Ausland statt, im Inland nur als Fortsetzung nach einem Notstand (§ 27 Z 2). Die Begründung steht jetzt im Kopf; „prüft den Einsatzort nicht“ folgt aus ihr. |
| 2.1 | `freifahrt` verlangt jetzt `ortZulaessig`; neu `freifahrt_nur_zulaessig_inland` (Gegenrichtung) und ein Beispiel `freifahrt .sozialjahr .ausland false = false`. |
| 2.2 | `untergrenzeProzent` und `taschengeldZulaessig` nehmen jetzt Dienst und Ort; 10 % nur für Abschnitt 4 im Ausland, an unzulässigem Ort nie zulässig. `taschengeld_grenzen_2026`, `neu_strenger_als_alt`, `inland_zulaessig_dann_ausland`, `fuenfzig_prozent_nicht_mehr_genug`, `zuwendung_nur_bei_vollem_taschengeld`, die Frage und der Fall nachgezogen; das Ausland-Konjunkt der Frage nennt jetzt den Gedenkdienst. |
| 2.3 | Kopf sagt jetzt ausdrücklich: § 7 Satz 3 begrenzt den Einsatz und ist keine Voraussetzung der Teilnahme. |
| 2.4 | (a) Beispiel wendet `freifahrt_gdw` auf Gedenkdienst in Mauthausen und in Israel an; (b) Beispiel mit 14 Einsatzstellen; (c) Beispiel mit Vorlage im Beschwerdeverfahren ergibt `.offen`. |
| 3.1 | Je Modul ein `example`, das jeden genannten allgemeinen Satz auf konkrete Daten anwendet. |
| 3.2 | Die genannten Sätze heißen im Docstring jetzt „ausgewiesen, folgt aus der Definition“; `nicht_anerkannt_zaehlt_nicht` heißt „Anwendung von BVwG W213 2194699-1“. |
| 3.3 | Satz verstärkt: `friedensdienst_freifahrt_nur_im_notstand` beweist jetzt `freifahrt d o n = true → n = true ∧ o = .inland`. |
| 3.4 | Befund nennt „im Inland“; Satz und Docstring ebenso. |
| 3.5 | Befund auf § 52b StudFG beschränkt, Übertragung als Analogie gekennzeichnet; der Satz bleibt ausgewiesen. |
| 3.6 | Neu `erwerbstaetig_sperrt` (für jedes Ende und jeden Abschluss). |
| 3.7 | Neu `sperre_dann_nein`; der Befund nennt ihn. |
| 3.8 | Neu `verstoss14_ab_18` (für jede Wertung und jede Freizeit unter 36 Stunden). |
| 3.9 | Keine Änderung: Der Strafrahmen ist eine Konstante des Gesetzes; der Satz prüft den Vergleich mit ihr auf beiden Seiten. |
| 3.10 | Neu `widerruf_z4_allgemein` (weniger als drei Feststellungen oder nur eine Stelle: nie). |
| 3.11 | Befund nennt, dass die Zahl so gezählt wird, wie der Antragsteller sie angibt. |
| 3.12 | Befund nennt Zertifikat, anerkannten Träger und Altersgrenze. |
| 3.13 | Neu `weniger_als_zehn_nie` (jedes Zertifikat unter zehn Monaten). |
| 3.14 | Docstring nennt die Aussage eine Eigenschaft des Typs und die Konjunkte ein Beispiel. |
| 3.15 | Fall nennt den Vorbehalt („nicht tragende Passage“). |
| 3.16 | Keine Änderung: Der Fall nimmt Anerkennung und Alter als Sachverhalt an (Annahmen im Kopf); die Anerkennung prüft `FreiwG.Traeger` an `musterFSJ`. |
| 3.17 | Befund im Sozialjahr-Modul sagt jetzt „nach § 7“ und dass Schulpflicht und Ausbildungspflicht nicht geprüft sind. |
| 3.18 | Keine Änderung: Bei einem neuen Gesetz mit drei Diensten und zwei Folgegesetzen sind sechs kurze Fragen angemessen; frühere neue Gesetze hatten ebenso viele. |
| 3.19 | Docstring: „ob in der Frist, prüft das Modell nicht“. |
| 4.1 | Antwort umformuliert („bis 31. August 2023 erst ab 16 Jahren, seither keine Untergrenze“). |
| 4.2 | Befund umformuliert („mindestens zehn Monate“). |
| 4.3 | Befund nennt die gesicherten Grenzen einzeln. |
