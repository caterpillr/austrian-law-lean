# Review: NÖ Straßengesetz (Bewilligung, Parteien, Baugebiet, Lärm, Wintersperre, Tunnel), 31. 12. 2026

## Methode
Zuerst nur Gesetzestext und Einzeldokumente, die Fragen ohne Antworten und die Funktionssignaturen gelesen, dann selbst gerechnet; erst danach Modelle, Antworten und Prüfblatt. Kein Lean-Lauf.
Eigene Ergebnisse: § 12: Antrag 31. 12. 2025 alt, 1. 1. 2026 nach § 27 Abs 3 "anhängig" (offen vertretbar), 2. 1. 2026 neu. Zustellung 1. 6. 2026: letzter Tag 15. 6.; 6. 6.: 22. 6.
Anschlag: Verhandlung 15. 6.: spätestens 1. 6.; Verhandlung 20. 6.: rechnerisch 6. 6. (Samstag), dort offen. § 13a Abs 2: Rechtskraft 1. 3. 2023: ab 2. 3. 2026; 29. 2. 2024: ab 1. 3. 2027.
§ 22: Auflage ab 1. 3. 2027 sicher bis 12. 4.; Anhörung 4 Wochen bis 29. 3. (Ostermontag, ggf. 30. 3.). § 8a: Stunde 72 noch, danach nicht (außer Abs 6).
Alle diese Grenztage gibt das Modell ebenso aus (laut Beispielen und Sätzen). Die genannten Lesarten (1. 1. 2026, freier Tag, 41/42 Tage, Anschlag nur mit Kundmachung, keine Verschiebung in § 13a) sind ausgewiesen.
Gegenlesart zu § 13a (Verschiebung nach § 33 Abs 2 AVG, 1. 3. 2026 ist Sonntag) wird im Kopf nicht benannt, nur "nicht verschoben".

## Funde
| Nr | Kl. | Datei, Deklaration | Was das Gesetz sagt und was das Modell tut | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Bewilligung.parteistellungErloschen`; `Fragen.frage_noe_einwendungen` | § 12 Abs 3 verlangt Information und Aufforderung "unter ausdrücklichem Hinweis auf den Verlust" der Parteistellung. Keine Eingabe dafür: auch ohne Hinweis liefert das Modell `ja`. Die Frage nennt weder den Hinweis noch den Antrag ab 2026 (Beweis setzt 1. 3. 2026). | Eingabe `aufforderungMitHinweis` (fehlt sie: nicht `ja`); Frage ergänzen. |
| 2 | 2 | `Laerm.lean` Befund "Karten vor der Feststellung", `noe_karte_vor_feststellung`, `Aufgabe`/`ersterTermin` | § 19 Abs 1 und 2: "Diese Feststellung ist bis 31. Mai 2010 (2013) ... zu aktualisieren". Nicht "erst bis 2013 zu erfolgen": Der Text setzt eine frühere Feststellung voraus. Der Befund ist falsch. | Befund, Satz und Docstring streichen (auch Modultabelle); Termine als Aktualisierungstermine bezeichnen. |
| 3 | 1 | `Umgebung.einloesungErlaubt` | § 10 Abs 2 knüpft an die Vorsorge nach Abs 1 an (nur Landesstraßen). Kein Straßenparameter: für eine Gemeindestraße kann `some ja` herauskommen, während `darfGesetztWerden` dort `none` gibt. | `landesstrasse` als Eingabe, sonst `none`. |
| 4 | 1 | `Umgebung.verweigerung`; `noe_verweigerung_wie_gesetzt` | Die Fiktion gilt nur für Baumaßnahmen nach Abs 1 (Landesstraße, unzumutbare Beeinträchtigung, geeignet). Die Funktion liest nur `verweigert` (Identität, AGENTS "keine Scheinparameter") und gilt so auch für Gemeindestraßen. | `Massnahme` übergeben; `none`/`offen`, wo Abs 1 nicht greift. |
| 5 | 3 | `Laerm.stellungnahmeZuBeruecksichtigen` | Endet die Auflage an einem freien Tag (1. 3. bis 17. 4. 2027, Samstag) und langt die Stellungnahme am 19. 4. ein, gibt das Modell `nein`. Ob § 33 Abs 2 AVG verschiebt, sagt § 22 nicht; still nicht verschoben. | Kalender/Regel, zwischen beiden Enden `offen`. |
| 6 | 3 | `Laerm.meldungBis` | Fristende ohne Kalender (AGENTS "Fristen nie von Hand"): `meldungBis .laermkarte 0` = 30. 6. 2012, ein Samstag, als festes Datum. | Als rechnerischen Tag benennen oder `Ende` mit Regel. |
| 7 | 3 | `Betrieb.ueberwachungZulaessig` | § 8a Abs 9 erlaubt die Übertragung an Dritte. Für den beauftragten Dritten ergibt `strassenerhalterLandesstrasse = false` ein `nein`; Docstring "Nur der Straßenerhalter". | Eingabe `beauftragtNachAbs9` oder Docstring auf "der Straßenerhalter (selbst oder durch Dritte)". |
| 8 | 3 | `Bewilligung.anschlagWirkt` | Abs 3 verlangt auch einen "mit dem Datum des Anbringens versehenen" Anschlag an zugänglicher Stelle; beides fehlt, `anschlagWirkt 5 true = true`. Auch der Fristbeginn beim Anschlag ist nicht gesagt. | Zwei Eingaben oder als Annahme ausweisen. |
| 9 | 3 | `Bewilligung.Rechte.zumutbarerAndererZugang` | "Zumutbar, annähernd entsprechend" ist eine Wertung, hier `Bool`; "auf der Straße" (§ 13 Abs 2 Z 3) fehlt im Feldkommentar. | Typ `Wertung`. |
| 10 | 3 | `Bewilligung.lean` Kopf | VwGH Ra 2023/06/0216 (ebenso LVwG-AV-1018/001-2024): Eigentümer nach § 13 Abs 1 Z 2 sind nicht auf Abs 2 beschränkt, können Notwendigkeit und Variante bestreiten; § 12a ist kein subjektives Recht. Das Modell widerspricht dem nicht (`parteistellung` = `ja`), erwähnt es aber nirgends; nur das Prüfblatt. | Unter Rechtsprechung und Befunde aufnehmen. |
| 11 | 3 | `Umgebung.einloesungsAnspruch` | § 13a gilt nur für "betroffene" Grundeigentümer im Landesstraßenbaugebiet; weder Eingabe noch ausgewiesene Annahme (Gemeindestraße, Grund außerhalb). | Annahme im Docstring oder Eingabe. |
| 12 | 4 | `Betrieb.aufzeichnung`, `noe_speicher_72_stunden` | `stunden : Nat` sagt nicht, ob vollendete oder angefangene Stunden; 72 h 30 min abgerundet auf 72 ergäbe `darfBleiben`. | "angefangene Stunden" festlegen oder Minuten. |
| 13 | 4 | Köpfe `Umgebung.lean`, `Betrieb.lean` | "Die Funktionen nehmen einen Stichtag" stimmt nicht für `verweigerung`, `verboten`, `zustimmungspflicht`, `zustaendig`, `verarbeitungZulaessig` u. a. In `Umgebung` steht § 11 Abs 3 bis 6 zweimal unter "Nicht modelliert". | Wortlaut anpassen, Doppel streichen. |
| 14 | 4 | `Umgebung.behoerdeAnrufbar` | Antwortet ab 1. 1. 2015, `Anrainer.behoerdeAnrufbar` zum selben § 6 Abs 4 erst ab 9. 6. 2015 (Fassung `LNO40014565`). | Beginn angleichen oder alte Fassung lesen und nennen. |

## Rechtsprechung (gegen `rspr.txt`)
Die Zitate zu Ra 2016/06/0055, LVwG-AV-576/001-2015, LVwG-AV-2/001-2025, LVwG-AV-1018/001-2024 und 2005/05/0311 decken die Aussagen; die Analogien sind gekennzeichnet.
Alte Fassungen: §§ 8, 8a, 10 und die Schwellen in § 4 stimmen mit den Angaben in den Köpfen überein (`LNO40007533`, `…534`, `…536`, `…529`, `LNO40014563`).

## Prüfblatt
* § 2 ("no effect", nennt die Behörde): bestätigt.
* § 23 ("no effect", SUP der Aktionspläne): bestätigt.
* § 26 ("no effect ... die Funktionen sagen vor 2015 nichts"): Begründung zu knapp. Abs 4 (gilt als nach § 12 bewilligt) und Abs 5 (Bewilligung erforderlich) wirken nicht nur vor 2015; Abs 5 kann der Ausnahme des § 12 Abs 1 vorgehen. Selten; in `Bewilligung.lean` unter "Nicht modelliert" nennen (dort nur Abs 1).
* Abfrage wiederholt (`judikatur "LStG NÖ 1999 §13" --gericht Vwgh`, über `ris_gate.py`): 41 Treffer, wie im Prüfblatt.

## Erledigung
| Nr | getan |
|---|---|
| 1 | `parteistellungErloschen` hat die Eingabe `hinweisAufVerlust`; ohne Hinweis `offen`, rechtzeitige Einwendungen erhalten die Parteistellung. Frage ergänzt. |
| 2 | Befund und `noe_karte_vor_feststellung` gestrichen; Termine als im Text genannte Termine bezeichnet. |
| 3 | `einloesungErlaubt` hat die Eingabe `landesstrasse`, sonst `none`. |
| 4 | `verweigerung` ersetzt durch `wieGesetztZuBehandeln` über `Massnahme`; die übrigen Voraussetzungen als Lesart genannt. |
| 5 | `stellungnahmeZuBeruecksichtigen` mit Regel und Kalender; zwischen Fristende und nächstem Werktag `offen`. |
| 6 | `meldungBis` gibt ein `Ende`; Beispiel zum Samstag 30. 6. 2012. |
| 7 | Docstring: Die Eingabe meint den Straßenerhalter auch bei Übertragung nach Abs 9. |
| 8 | `anschlagWirkt` verlangt Datum und zugängliche Stelle. Der Fristbeginn beim Anschlag bleibt offen (der Text nennt die Zustellung). |
| 9 | `zumutbarerAndererZugang` ist eine `Wertung`. |
| 10 | Ra 2023/06/0216 unter Rechtsprechung aufgenommen. |
| 11 | `Erteilt.betroffen` ergänzt. |
| 12 | `aufzeichnung`: angefangene Stunden festgelegt. |
| 13 | Köpfe berichtigt, doppelter Punkt gestrichen. |
| 14 | `behoerdeAnrufbar` beginnt wie `Anrainer` am 9. 6. 2015. |
| Prüfblatt § 26 | Abs 4 und 5 in `Bewilligung` unter „Nicht modelliert“ genannt, Prüfblatt ergänzt. |
| Methode, § 13a | Zur Verschiebung des Dreijahresendes bleibt die Lesart „nicht verschoben“ im Kopf von `Umgebung`. |

Nach dem Gutachten zusätzlich: `stellungnahmeZuBeruecksichtigen` gibt für Auflegungen, die den 22. 3. bis 30. 4. 2020 berühren, statt
`nein` `offen` (Hinweis der Prüfwerkzeuge zur COVID-19-Aussetzung).
