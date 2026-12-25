# Review vor dem PR: Straßenpflichten Kärnten und Vorarlberg (25. 12. 2026)

Inoffiziell, keine Rechtsauskunft.

Geprüft: `KtnStrG/{Benuetzung,Pflichten,Anrainer,Bauabstand}`, `VbgStrG/{Benuetzung,Pflichten,Wegefreiheit,Bauabstand}`,
`Fragen/StrassenKtnVbg`, `site/befunde.md`. Gegen den RIS-Text; die Korrekturen des ersten Reviews und die späteren Änderungen
(Tag bei Wintersperre und Verlegung). Die Antworten der Fragen standen beim Lesen der Fragen schon dabei, der blinde Durchgang war daher
nur teilweise blind. Kein Build und kein Gate in diesem Durchgang.

Nachgeprüft ohne Fund: Grenztage der Verlegung (15. 6. 2026 minus 42 Tage ist der 4. 5.) und der Wintersperre (30. 6. 2023 `none`);
`frage_ktn_ersitzung` (§ 2 Abs 4 K-StrG 1991, Fassung 1. 6. 2016, ist gleichlautend); Ktn §§ 43, 44, 60 und Vbg § 61 ohne Wirkung auf die
neuen Ergebnisse; VwGH-Abfrage zu § 4 Vorarlberger Straßengesetz (10 Treffer wie angegeben); Satznamen eindeutig;
`tools/stellen.py --streng` über die acht Module ohne Fehler und Warnungen.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `site/befunde.md`, Ende der Datei (Abschnitt „Neu, noch nicht eingeordnet“): Der Beitrag löscht sechs veröffentlichte Befunde anderer
   Pakete (Europawahl, Wiener Kleingarten, Heimarbeit, Fischen in Kärnten, Psychotherapie, Bienen-Belegstellen). Außerdem ersetzt der
   Eintrag zu den Straßen den zuvor angefügten Eintrag „Wiener Garagen“ desselben Bündels. Behebung: die Datei vom Ausgangsstand
   wiederherstellen und beide neuen Einträge anfügen; die Ursache im Integrationsschritt klären und die anderen Integrationsdateien prüfen.
2. `KtnStrG/Pflichten.lean:132-136`, `heckeZulaessig` (§ 51 Abs 1): `some (some true)` allein aus Satz 2. Gegenbeispiel: eine Hecke 1 m vom
   Straßenrand ohne Zustimmung, nicht überragend, ist „zulässig“, während `pflanzung … 100` `zustimmungFehlt` liefert. Behebung: umbenennen
   (etwa `heckeUeberhangEingehalten`) und im Kommentar sagen, dass `true` nur Satz 2 betrifft.
3. `KtnStrG/Pflichten.lean:218-221` und `VbgStrG/Pflichten.lean:113-116`, `vorschreibbar`: „erst nach“ der Herstellung bzw. dem Bau ist nur
   eine notwendige Bedingung; die Funktion antwortet `true`, ohne dass eine Verordnung besteht. Behebung: nach Fristablauf `offen` bzw.
   Umbenennen in eine Funktion, die nur die Zeitschranke nennt (`herstellungAbgewartet`), mit entsprechendem Kommentar.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `site/befunde.md`, Eintrag „Straßen in Kärnten und Vorarlberg“: nennt nur `KtnStrG.Benuetzung.ersitzung_ausgeschlossen`, der die
   Vorarlberger 30 % nicht beweist (`VbgStrG.Pflichten.gehsteigbeitraege_hoechstens` fehlt); „Pflichten der Anrainer“ in der Überschrift
   trägt keine der beiden Aussagen.
2. `VbgStrG/Benuetzung.lean:43-45`, Befunde: (a) „Eine alte Zustimmung reicht“ ohne „noch aufrechte“ (Widerruf, Befristung, § 63 Abs 6).
   (b) „zwei Grenzen … § 39 Abs 4 (`fussweg_keine_gefahrenpflicht`)“: Der Satz beweist nichts über Gehsteige, und § 39 Abs 3 hat mit der
   wirtschaftlichen Leistungsfähigkeit eine weitere Grenze. Behebung: nur die Aussage zu § 7 Abs 4 an den Satz hängen.
3. `KtnStrG/Benuetzung.lean:49`: „braucht alle vier Voraussetzungen“ beweist `unter_dreissig_jahren_keine_widmung` nicht (nur die 30 Jahre).
   `KtnStrG/Pflichten.lean:45`: „muss weg“ und der Ausschluss überregionaler Radwege fehlen bzw. sind nicht bewiesen; der Satz zeigt nur
   „keine Entschädigung“.
4. `Fragen/StrassenKtnVbg.lean`, `frage_vbg_wasser`: „Müssen Sie das Regenwasser … abfließen lassen? Nein“ sagt mehr als § 46 Abs 1 lit b;
   andere Pflichten (etwa Wasserrecht) sind ungeprüft. Behebung: „Verpflichtet Sie § 46 dazu?“ oder „andere Pflichten bleiben ungeprüft“.

## Klasse 4: kleinere Unschärfen

1. `VbgStrG/Pflichten.lean:51` nennt `strafbar`; die Funktion heißt `hoechststrafeCent`.
2. `KtnStrG/Benuetzung.lean:55`: „§ 57 … Abs 2 … nicht modelliert“, doch `vereinbarungspartnerZulaessig` modelliert Abs 2.
3. `VbgStrG/Bauabstand.lean`, „Nicht modelliert“: verweist für die Entschädigung nach § 44 auf `VbgStrG/Pflichten`, wo sie ausdrücklich
   nicht modelliert ist.
4. `VbgStrG/Wegefreiheit.lean`, `bodensee_ohne_gemeindebeschraenkung`: Der Satz beweist nur „zu Fuß bis 10 m gedeckt“; dass § 37 nicht wirkt,
   folgt aus der fehlenden Eingabe. Im Befund so sagen.
5. `KtnStrG/Pflichten.lean`, `bausperreGilt`: Das Detailprojekt für die Verlängerung ist weder Eingabe noch genannte Annahme.
6. `KtnStrG/Benuetzung.lean`, `wintersperreMoeglich`: ohne Straßengruppe, antwortet auch für Eisenbahnzufahrtsstraßen, die § 35 Abs 1 nicht
   nennt.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2.1 (`site/befunde.md`) | Datei aus dem Stand von `main` neu aufgebaut, beide neuen Einträge angehängt; nichts entfällt. |
| K2.2 | In `heckeUeberhangEingehalten` umbenannt, Doc-Kommentar: nur Satz 2. |
| K2.3 | In `zeitlichFruehestensVorschreibbar` umbenannt (beide Länder), Doc-Kommentar: nur die zeitliche Voraussetzung. |
| Klasse 3 | Befunde, Überschriften und die Antwort zu § 46 eingeschränkt; zweiter Satzname im Eintrag der Befunde. |
| Klasse 4 | Verweise berichtigt, Satz in `bodensee_zu_fuss_gedeckt` umbenannt, Doc-Kommentare zu `bausperreGilt` und `wintersperreMoeglich` ergänzt. |

## Abschließende Durchsicht

Ein weiterer Durchgang (KI-Agent) hat alle Definitionen und Sätze noch einmal mit dem Text der Bestimmungen verglichen und zwei Stellen berichtigt:

* `VbgStrG.Wegefreiheit.verlegungRechtzeitigAngekuendigt`: Die sechs Wochen stehen in § 33 Abs 6 Satz 2, nicht in Satz 3; Zuordnung getauscht.
* `frage_ktn_ersitzung`: 30 statt 40 Jahre. Nachgelesen ist nur, dass § 2 Abs 4 schon im K-StrG 1991 gleich lautete, nicht das Recht davor.
