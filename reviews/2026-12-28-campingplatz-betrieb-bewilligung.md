# Review: Campingplatzgesetze Salzburg, Vorarlberg, Tirol (Betrieb, Bewilligung, Übergang), 28. 12. 2026

Geprüft: `SbgCampG/{Uebergang,Bewilligung,Betrieb,Wohnmobil}.lean`, `VbgCampG/{Errichtung,Betrieb}.lean`, `TirCampG/Betrieb.lean`, `Fragen/CampingplatzBetrieb.lean`, die geänderten Dateiköpfe und das Prüfblatt. Zuerst Gesetzestexte, Fragen und Grenztage für sich gelesen, dann die Modelle; frühere Fassungen verglichen. Nicht mit Lean nachgerechnet. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`VbgCampG.Betrieb.ordnungGenuegt`, `platzordnung_ohne_vorbehalt`.** Der Auflösungsvorbehalt (§ 8 Abs 3) gehört zum Vertrag mit den Benützern („Er hat sich … vorzubehalten“), nicht zum Inhalt der Platzordnung. Eine vollständige Platzordnung ohne ihn ergibt `some false`. Umgekehrt fehlt der Inhalt nach Abs 1 (melde-, abgaben-, jugendschutz-, sicherheits- und feuerpolizeiliche Vorschriften): ohne ihn `some true`. Vorschlag: Vorbehalt eigens führen, Abs 1 als Merkmal aufnehmen.
2. **`VbgCampG.Betrieb.auflageFestzusetzen`, Frage `frage_vbg_auflage`.** § 1 Abs 4: § 11 gilt nicht für Plätze unter den gewerberechtlichen Vorschriften. Die Funktion hat dafür keine Eingabe; `auflageFestzusetzen t .ja .ja .nein = some .ja` auch für einen gewerblichen Platz. Die Antwort nennt die Ausnahme nicht.
3. **`VbgCampG.Errichtung`, Befund zu `gewerbe_nur_nachbarn`.** Er nennt § 2 Abs 2 lit c den „Nachbarschutz bei der Lage“. Lit c ist Naturschutz und Landschaftsentwicklung, der Nachbarschutz steht in lit b. Bis 10. 7. 2026 war lit c die Nachbarregel; LGBl 34/2026 hat die alte lit b gestrichen und die Verweise in § 1 Abs 4, § 4 Abs 4 und § 11 nicht angepasst. Mutmaßlicher Textfehler: nach AGENTS 8a Seite in `site/fehler/` (und Issue-Vormerkung), Befund, Satzname und Docstring von `nachbarRechtsanspruch` berichtigen, Lesarten getrennt führen.

## Klasse 2: wichtige Lücke oder überzogene Aussage

4. **`SbgCampG.Uebergang.anteil` (`Anteil.erhoeht`) und Prüfblatt Abschnitt 4.** „Erhöhung schon ab 1. 10. 2022 strafbar (§ 15 Abs 1 Z 2)“ ist falsch: In der Fassung bis 31. 7. 2026 ist Z 2 das vorzeitige Aufnehmen des Betriebs; den Tatbestand der Erhöhung gibt es erst seit 1. 8. 2026 (LGBl 64/2026).
5. **`SbgCampG.Uebergang.auskunftNoetig`.** Der Docstring sagt „nur für Plätze nach § 16 Abs 8“, es gibt dafür aber keine Eingabe und kein Fristende. Ein neuer Platz mit 90 von 100 bekommt `some .ja`, ebenso jeder Platz 2033, obwohl § 7c Abs 5 an „noch immer überschritten“ und „innerhalb der Übergangsfrist“ anknüpft.
6. **`SbgCampG.Betrieb.erreichbar`.** § 9 Abs 2 verlangt eine „verlässliche, für die Aufrechterhaltung eines geordneten Betriebes verantwortliche Person“; die Verlässlichkeit fehlt (`erreichbar false true = true`). In Vorarlberg ist das Gegenstück als Wertung modelliert.
7. **`TirCampG.Betrieb.massnahme`.** § 8 Abs 2 setzt voraus, dass der Inhaber der Pflicht „nicht nach“kommt. `behoben = false` gilt sofort als Säumnis: ein eben aufgetretener Mangel ergibt `behoerdeTraegtMitFristAuf`. Der Ausgang `Massnahme.inhaberMussBeheben` wird nie erreicht. Außerdem behauptet `massnahme false false true = .keine` bei unmittelbarer Gefahr „nichts“, obwohl Abs 3 nur an die Gefahr anknüpft.
8. **Köpfe behaupten Modelliertes, das fehlt.** `SbgCampG.Betrieb` (Titel, Modultabelle „§ 11 Abs 2 und 4 bis 6“) und `SbgCampG.Verfahren` („Mängelaufträge (§§ 8 bis 11) in Betrieb“): für § 11 Abs 2 und 4 gibt es keine Definition. § 9 Abs 3 sei „als Wertung geführt“: es gibt keine. `SbgCampG.Bewilligung` nennt § 7b Abs 1 (Ortsbeweglichkeit) in Titel, Zitat und Tabelle, ohne Definition; aus „Nicht modelliert“ in `Stellplatz` ist er zugleich verschwunden. `TirCampG.Bewilligung` („§ 6 Abs 3, § 7 in Betrieb“) und `Verfahren` („§§ 7, 8, 11“): § 6 Abs 3 und § 7 Abs 3 bis 5 stehen dort nicht.
9. **Prüfblatt, falsche oder unbegründete Zuordnungen.** Vbg § 17 („o: Behörden, Polizei“) gibt jederzeit Zutritt und Auskunftsanspruch, eine eigene Regel im Gegensatz zu Sbg § 11 Abs 1 und Tir § 7. Vbg § 18 („o“) ist Zwangsgewalt nur bei unmittelbar drohender Gefahr samt Kostenersatz. Sbg § 1 Abs 2 („o, schon Nicht modelliert“) sind echte Ausnahmen; das Vorarlberger Gegenstück ist modelliert. Tir § 5 Abs 1 und § 6 Abs 3 stehen als „m Betrieb“, `TirCampG.Betrieb` führt beide unter „Nicht modelliert“ mit einem Grund, der nach AGENTS 3d nicht trägt. Vbg § 17 modellieren, die übrigen nachholen oder ehrlich begründen.

## Klasse 3: klein

10. `SbgCampG.Betrieb.beseitigungPflicht`: Identität mit Scheinparameter `_auftragErteilt` (AGENTS: kein Modell).
11. `SbgCampG.Bewilligung.belegungZulaessig`: dass das Wohnmobil nicht das „eine Kraftfahrzeug“ (§ 7a Z 5) ist, ist fest verdrahtet; kein Satz zeigt die Gegenlesart, kein `offen`. `anlageErlaubt`: der Satz legt `.unterbauImVorzelt .vorzelt = nein` fest, obwohl der Unterbau gerade im Vorzelt steht (Einheit meint das Fahrzeug).
12. `SbgCampG.Bewilligung.istPartei`: für beim 1. 8. 2026 anhängige Verfahren bleibt die Landesumweltanwaltschaft Partei (§ 16 Abs 11); der Stichtag sagt das nicht. `some false` heißt nur „nicht nach § 4 Abs 3“.
13. `TirCampG.Betrieb.errichtungZulaessig`: `.ja` ohne die Flächengrenze 45/60 m² (§ 6 Abs 1 Schlusssatz), ohne Hinweis auf `mobilheimGroesseOk`. `pflichtenBleiben false true = false`: zu nicht anlagenbezogenen Entscheidungen schweigt § 11.
14. Frage `frage_salzburg_verkauf`: „Über fünf eigene Stellplätze hinaus“ klingt, als wären fünf frei verkäuflich; wer mehr als fünf hat, ist bei allen beschränkt.
15. Rechtsprechung: ungelesen sind gerade LVwG Salzburg 405-1/28/1/12-2016 und 405-1/29/1/11-2016 (Wohnwagen oder Mobilheim, zu § 16 Abs 4), 405-3/113/1/8-2017 (An- und Überbauten, § 7b) und LVwG Vorarlberg 1-1016/2024 (Mobilheime und Bungalows).
16. `VbgCampG.Errichtung`, Fassungszeile: zu § 3 fehlt die Dokumentnummer.

## Klasse 4: Prosa

17. `Uebergang`: „Die Abs 4 ist“. `Wohnmobil`, dritter Befund: „Ob § 9 gilt, folgt aus …“ sagt das Ergebnis nicht. `TirCampG.Betrieb`, Nicht modelliert: „Anzeige … außer der Anzeige“.
18. `VbgCampG.Betrieb.meldePflicht .ruht = some false` ist ein Umkehrschluss (als Lesart genannt).

Ohne Fund: Fristen und Grenztage nach § 16 Abs 7 und 8, die Monatsfrist des § 7c Abs 1a, 50 m, fünf Stellplätze, zwölf Stellplätze, Untersagungsgründe und Ausnahmenliste des § 12a, die Zitate der sieben neuen Dateiköpfe (Zeichenvergleich ohne Leerraum).

## Erledigung

| Nr. | Erledigt wie |
|---|---|
| 1 | `ordnungGenuegt` führt jetzt § 8 Abs 1 statt des Auflösungsvorbehalts; Satz `platzordnung_ohne_vorschriften`. Der Vorbehalt (Abs 3) steht unter „Nicht modelliert“ (eine Klausel, eine Folge). |
| 2 | `auflageFestzusetzen` hat die Eingabe `gewerblich` (§ 1 Abs 4); Frage und Antwort nennen die Ausnahme. |
| 3 | `giltFuerPlatz` dreiwertig (lit c und § 11 `nein` nach Wortlaut, lit b `offen`), `nachbarRechtsanspruch` je Interesse; Befund berichtigt, Wortlautfrage unter „Spannungen“. Keine Seite in `site/fehler/`: sie braucht eine Issue-Nummer, und ein Issue legt dieser Beitrag nicht an; Vorschlag an den Maintainer in der PR-Beschreibung. |
| 4 | `anteil` gibt `.erhoeht` erst ab 1. 8. 2026, davor `.offen`; Prüfblatt berichtigt. |
| 5 | `auskunftNoetig` hat die Eingabe `altPlatz` und das Ende der Übergangsfrist. |
| 6 | `erreichbar` hat die Wertung zur Verlässlichkeit. |
| 7 | `massnahme` hat die Eingabe `saeumig`; unmittelbare Gefahr wird unabhängig vom Einfluss auf § 5 Abs 2 beurteilt; `inhaberMussBeheben` wird erreicht. |
| 8 | § 9 Abs 3 und § 11 Abs 2 Satz 1 (mit § 10 Satz 1) modelliert; § 11 Abs 4 und § 7b Abs 1 aus Titel und Tabelle genommen und unter „Nicht modelliert“; Verweise in `Stellplatz`, `Verfahren` und den Tiroler Modulen berichtigt. |
| 9 | Vbg §§ 17 und 18, Sbg § 1 Abs 2, Tir § 6 Abs 3 und § 7 Abs 4 lit b modelliert; Tir § 5 Abs 1 und § 7 Abs 3 mit Begründung als nicht modelliert; Prüfblatt berichtigt. |
| 10 | `beseitigungPflicht` entfernt; § 10 Satz 2 unter „Nicht modelliert“. |
| 11 | `belegungZulaessig` dreiwertig (Wohnmobil und Auto `offen`); Unterbau mit `.vorzelt` ist `offen`. |
| 12 | Docstrings von `istPartei` und `unterlagen` sagen, welcher Tag der Stichtag ist, und was `false` heißt. |
| 13 | Docstring von `errichtungZulaessig` nennt die Flächengrenzen und `mobilheimGroesseOk`; `pflichtenBleiben` gibt für andere Entscheidungen `offen`. |
| 14 | Antwort umformuliert. |
| 15 | Nicht gelesen; bleibt offen und steht in der PR-Beschreibung. |
| 16 | Dokumentnummern aus dem RIS nachgetragen (§ 3 Vorarlberg, § 7 Tirol, §§ 17 und 18 Vorarlberg). |
| 17 | Drei Stellen berichtigt. |
| 18 | `meldePflicht` gibt beim Ruhen `offen`. |

Nachtrag nach der Datumsprüfung: Die neuen Module haben jetzt den Abschnitt `## Geltungsbeginn`; `beilagen`, `standplatzzahlImBescheid`, `nachbarRechtsanspruch`, `anzeigePflichtig` (Vorarlberg), `herstellungAufzutragen` und `pflichtenBleiben` (Tirol) nehmen einen Stichtag. Diese Änderungen sind nach dem Review entstanden und von keinem zweiten Durchgang geprüft.
