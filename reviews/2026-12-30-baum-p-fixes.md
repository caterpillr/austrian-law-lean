# Thema P: Nacharbeit zum Review (Wahlkarte, Demonstration)

Stand 30. Dezember 2026. Alle 24 Punkte und E1 bis E10 bearbeitet. Kein Eintrag in `CORRECTIONS.md`: Keine Aussage und kein Ergebnis auf `main` ändert sich
(`postZusage` ist neu in diesem Branch; in `Wahlen.Wahlkarte` kam nur ein Zitat dazu).

## Je Punkt

| Punkt | Erledigt durch |
| --- | --- |
| K1-1 | Graz-Satz ersetzt; Zitat in `Wahlen.Wahlkarte` um § 34 Abs 1 Satz 6 und 7 ergänzt |
| K1-2 | Bild 1 unterscheidet: Einsicht vorbei, liegt auf (Berichtigung vor Ablauf), noch nicht aufgelegt (Wählerevidenz, § 31 Abs 2) |
| K1-3 | `o-anstalt` und `a-spaet` nennen den Sprengel |
| K1-4 | Bild 6 fragt zuerst nach dem Ausland, dann nach Botschaft oder Truppe; `ausland_nie_abgeben` |
| K2-1 | neuer Kasten `k-duplikatunklar`; `karte_verneint_nur_ausdruecklich` |
| K2-2 | `r-abgeben`: vor dem Wahltag zur zuständigen Behörde, am Wahltag zu jeder, oder Wahllokal |
| K2-3 | Frage „voraussichtlich verhindert (z. B. …)“ |
| K2-4 | Frage nach § 38 Abs 2: Mobilität aus Krankheit, Alter oder anderem Grund, Haft |
| K2-5 | allgemein bewiesen (`anspruch_`, `duplikat_`, `post_`, `ort_`, `ausland_`, `waehrend_wie_modell`); reine Zahlen heißen `…_beispiele` |
| K3-1 | `k-nicht`: Ersatz nicht geregelt, ohne Karte vermutlich keine Stimme |
| K3-2 | `o-besuch`, `o-fragen`: Fristen in Bild 2, Haftbestätigung; Verzicht (§ 38 Abs 3) in `o-besuch` |
| K3-3 | `r-unfertig`: zurückschicken, Ankunft 17 Uhr |
| K3-4 | `v-prueft` nennt § 13 und dass der bloße Anzeigemangel laut Rechtsprechung nicht genügt |
| K3-5 | `v-eu`, `v-auslaender`: Veranstalter, Leiter und Ordner |
| K3-6 | Wortlaut „ihrem Wesen nach … Feststellung der Identität“ |
| K3-7 | Strafen in `w-vermummt`; Wiederholungsfall und § 19a in `w-gericht` |
| K3-8 | „während eine Wahl ausgeschrieben ist“ |
| K4-1 | `a-teilnehmer` neu gefasst |
| K4-2 | Seite nennt Post und Bote; `a-beide` trennt mündlich und schriftlich |
| K4-3 | Europawahl-Unterschiede genannt (§ 27 Abs 1 Satz 8, § 46 Abs 2 Satz 4, gelesen) |
| K4-4 | `r-botschaft`: Truppe nur 6. Tag, spätere Weiterleitung |
| K4-5 | ein Satz unter der Tabelle; Stelle je Land gelesen. Auch Oberösterreich hat die Regel (§ 44 Abs 3, § 48 Abs 3), anders als im Review vermutet; nur Salzburg nicht gefunden |
| K4-6 | `f-spontan` (keine Auflösung allein wegen der Anzeige, B2229/94; Melden als Rat), „hier nicht untersucht“, Stempelgebühr, Völkerrechtssubjekte, §§ 4, 5 in der Einleitung, `w-verlassen` mit Gericht und Fristbeginn |
| K4-7 | Docstrings gezählt; `postZusage` mit Eingang `imInland` |
| E1 | „schon abgeschickt?“ ist die erste Frage in Bild 4 |
| E2 | kein besonderer Sprengel „nein“ führt zur Frage nach § 38 Abs 2, „unklar“ zur Leitung |
| E3 | `a-spaet`: ausgestellte Karte bei der Gemeinde erfragen und mitnehmen |
| E4 | `k-keinduplikat` (Z 3, Z 4), Seite nennt § 60 Abs 3 ganz, `r-unfertig` Kuvert |
| E5 | `a-gaeste` und Seite: was trotzdem gilt |
| E6 | Waffenfrage nach dem Wortlaut des § 9a; `w-waffe` nur für anzeigepflichtige |
| E7 | eigene Frage und Kasten `v-dritt` (§ 6 Abs 2, § 16 Abs 2), Seite |
| E8 | `f-zuwoche`: Spontanität bei fremden Vertretern nicht geklärt |
| E9 | Frage nennt alle Körperschaften und Pausen; Kasten: Messung ab Außengrenze |
| E10 | Tabelle unten |

Über das Review hinaus: Kästen, die auch nach „unklar“ erreicht werden (`f-zuwoche`, `f-zuspaet`, `w-gericht`, `w-waffe`, `w-vermummt`), sind als Bedingung
oder Regel formuliert. Bild 4 der Wahlkarte ist geteilt (sonst breiter als 800 pt).

## Bilder

Wahlkarte 6 (Anspruch, Termine, nicht ins Wahllokal, Karte weg oder nicht da, Karte beschädigt, Rückweg), Demonstration 5. Alle unter 800 pt, als PNG angesehen.

## Pflichttabelle (entwarnende, erlaubende, verneinende Blätter)

| Blatt | Stelle | Merkmale vorher gefragt oder genannt |
| --- | --- | --- |
| `a-kein` | § 38 Abs 1 | im Verzeichnis, Verhinderung ausdrücklich nein; Abs 2 fällt unter „krank, Haft“ (Bild 3) |
| `a-nicht` | §§ 25, 28 | nicht im Verzeichnis, Einsicht ausdrücklich vorbei; laufende Verfahren, offenkundige Fehler genannt |
| `a-spaet` | § 39 Abs 1 | beide Termine; Sprengel und ausgestellte Karte genannt |
| `o-anstalt` („dort wählen“) | §§ 72, 74 | Einrichtung, Sprengel vorhanden; Eintragung genannt |
| `o-gewoehnlich` | § 38 | nur bei ausdrücklich möglichem Weg |
| `k-gewaehlt` | § 60 | abgeschickt; Einlangen genannt |
| `k-duplikat` | § 39 Abs 7 | unbrauchbar, weder zugeklebt noch unterschrieben, Rückgabe |
| `k-keinduplikat` | § 39 Abs 7 | beide Merkmale ausdrücklich ja |
| `r-lokal` | §§ 56, 70 | Karte unbenützt, Ausweis, Öffnungszeit |
| `r-post` | § 60 Abs 4 | fertig, Inland, vor Samstag 9 Uhr; Einlangen genannt |
| `a-keine`, `a-wahl`, `a-brauch`, `a-gaeste` | §§ 2, 4, 5 | ausdrückliche Antwort; bei Gästen genannt, was weiter gilt |
| `a-teilnehmer` | §§ 2, 19 | nicht Veranstalter; Auflösung genannt |
| `v-weiter` | § 8 | ausdrücklich nein |
| `w-teilnehmen` | §§ 9, 9a, 14 | nicht aufgelöst, keine Waffe, keine Vermummung, je ausdrücklich |
| Verbote (`f-zuspaet`, `v-auslaender`, `v-bann`, `v-schutz`, `w-*`) | §§ 2, 7, 7a, 8, 9, 9a, 19, 19a | je die Voraussetzung gefragt oder im Satz genannt |

## Fünf Personen je Bild

Durchgegangen (im Kopf, nach den Bäumen): im Ausland, im Spital, Karte abgeschickt, in Haft, überall „unklar“; bei der Demonstration Drittstaatsangehörige als Leitung,
EU-Bürger, geladene Gäste, spontan, überall „unklar“.

| Bild | Ergebnis |
| --- | --- |
| Anspruch | „unklar“ endet bei „Gemeinde fragen“, sonst Bild 2 |
| Termine | Spital und Haft ohne rechtzeitigen Antrag: „Wahllokal Ihres Sprengels“, das sie womöglich nicht erreichen; „unklar“ nie „zu spät“ |
| Ort | Spital mit und ohne Sprengel und Haft getrennt; „unklar“ beim Ausland liest den Auslandskasten (nur ein Antrag zu viel) |
| Karte weg, beschädigt | abgeschickt endet bei „zählt nur, wenn sie einlangt“; „unklar“ nie bei einer Verneinung |
| Rückweg | im Ausland nie „ins Wahllokal abgeben“ als Schlussrat; `r-unfertig` nennt Wahllokal und Zurückschicken |
| Demonstration 1 bis 5 | „unklar“ führt zur Anzeige, zu strengeren Kästen oder zu „Offen“ |

## Aufzählungen (E10)

| Stelle | wo |
| --- | --- |
| § 38 Abs 1, 2, 3 | Bild 1; Bild 3; `o-besuch` |
| § 39 Abs 1 | Bild 2 (Fristen, Vertreter, Telefon), Seite (Identität, Haft) |
| § 39 Abs 7, 8 | Bild 4 und 5; `k-nicht` |
| § 60 Abs 2, 3 | Bild 6; Seite (alle Nichtigkeitsgründe) |
| §§ 70, 72, 73, 74 | `r-lokal`; Bild 3 |
| §§ 2, 4, 5 VersG | Bild 1 und 2 |
| §§ 6, 7, 7a | Bild 4 |
| § 8 | Bild 3 |
| §§ 9, 9a, 14, 19, 19a | Bild 5 (§ 9 Abs 2, Festnahme, nicht genannt) |
| § 13 | `v-prueft`; Seite (Abs 2) |

## Zweifel

* Ob nach einer nie angekommenen Karte ein Duplikat möglich ist („abhanden gekommen“), und ob ohne Karte gewählt werden darf.
* Ob §§ 7 bis 9, 13 und 14 VersG für Versammlungen mit geladenen Gästen gelten: Wortlaut, keine gelesene Entscheidung.
* Ob eine beschädigte Karte im Wahllokal angenommen wird, sagt § 60 nicht; der Baum verweist an die Gemeinde.

## Ungeprüft und nicht gelaufen

* Die neuen Aussagen zum VersG stützen sich auf Gesetzestext und Module; VfGH E102/2025 und G271/2018 nur über das Modul.
* § 25, § 28 und § 31 NRWO gelten laut Liste zum 1. Jänner 2027 unverändert; WEviG § 3 nicht gelesen.
* BPräsWG nicht neu gelesen. Rückgabe der Karten in den Ländern nicht verglichen.
* Kein Vollbau, Gate, npm-Bau, keine Browser-Ansicht. Schnappschüsse: keine Prüfungsseite importiert die geänderten Module.

## Prüfungen

* `lake build --wfail` über die geänderten Module, ihre Importeure und alle Ziele des Bildexports: grün. `tools/dot_export.sh --pruefen`: stimmt.
* Mutation (`-j 1`) `NRWO.Wahlkarte:postZusage`: 15 von 15 gültigen Mutanten getötet, 1 ungültig.
* `alle.sh`: 69 Prüfungen; `stellen` 0 Fehler, 217 Warnungen, keine in den geänderten Modulen.
* `vorpruefung.py --gegen origin/main`: 4 Hinweise. Gleichlautende Satznamen (übliche Namen der Baum-Module); keine Fristenübersicht verlinkt
  `VersG.DiagrammDemonstration` und `Wahlen.Wahlkarte` (die Ländertabelle steht auf der Wahlkarten-Seite).

## Nachtrag: Kontrolle des Koordinators

* Alle elf Bilder als Kästen und Pfeile und beide Seiten gelesen, verglichen mit §§ 25, 28, 31, 38 bis 40, 60, 70, 72 bis 74 NRWO und §§ 2 bis 19a VersG.
  Keine falsche Entwarnung oder Verneinung gefunden.
* Der Satz unter der Ländertabelle (schriftlicher Antrag bis zum mündlichen Termin bei persönlicher Übergabe) stimmt für jedes Land mit dem Wortlaut überein, auch für Graz.
* „Die Behörde löst sie auf“ (Bannmeile) bleibt: VfGH B1495/94 verlangt dafür keine weiteren Gründe (Zitat in `VersG.Ordnung`).
* Behoben: drei Beschreibungen in `NRWO.DiagrammWahlkarte` nannten die Bildnummern vor der Teilung.
* `main` danach ohne Konflikt eingemischt (ASVG Paket 25).
* Auf dem gemischten Stand: `lake build --wfail` (Module des Bildexports, geänderte Module, Importeure) und `dot_export.sh --pruefen` fehlerfrei; alle 69 Prüfungen
  ohne Lean fehlerfrei, `stellen` 0 Fehler und 217 Warnungen.
