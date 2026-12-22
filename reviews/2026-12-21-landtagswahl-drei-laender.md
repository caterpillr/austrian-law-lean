# Review: Landtagswahlordnungen Salzburg, Tirol, Kärnten (2026-12-21)

Geprüft: `LTWO/Ausschluss.lean`, `LTWO/Mandate.lean`, `SbgLTWO/Wahlrecht.lean`, `TirLTWO/Wahlrecht.lean`,
`KtnLWO/Wahlrecht.lean`, `Fragen/Landtagswahl.lean`, gegen die gespeicherten RIS-Texte (siehe Quellen). Nur gelesen, nichts gebaut.
Klassen: 1 = falsche Aussage oder falsches Modell, 2 = Prosa behauptet mehr als der Beweis, 3 = fehlende Lesart oder fehlendes Beispiel, 4 = Wortlaut.

## Befunde

### Klasse 1

1. **`Verurteilung` / `schliesstAus` (Ausschluss.lean): Vorsatz, Offizialdelikt, Rechtskraft, inländisches Gericht fehlen, ohne Annahme.**
   Salzburg § 37 Abs 1 Satz 2: „Nicht wählbar ist, wer durch ein inländisches Gericht wegen einer oder mehrerer mit Vorsatz begangener und von Amts wegen zu verfolgender gerichtlich strafbarer Handlungen rechtskräftig zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe … verurteilt wurde.“ (gleich Tirol § 4 Abs 3, Kärnten § 39 Abs 1).
   Der Dateikopf zitiert den Satz vollständig, aber weder „Annahmen“ noch „Nicht modelliert“ nennen diese Merkmale; `Verurteilung` trägt nur Art und Monate.
   Fehlerfall: Verurteilung wegen fahrlässiger Tötung zu sieben Monaten unbedingt, Frist läuft: `waehlbar (verurteiltPerson (.unbedingt 7)) = false`; nach dem Text ist die Person nicht ausgeschlossen (keine vorsätzliche Tat). Ebenso bei einem Privatanklagedelikt oder einem ausländischen Urteil. Die Tatbestandsmerkmale sind Eingaben oder ausdrückliche Annahmen (Regel „Voraussetzungen vollständig“).

2. **`wahlbarkeitsAusschluss` (Ausschluss.lean): ein einziges `noch` für die ganze Urteilsliste.**
   Salzburg § 37 Abs 1 Satz 3: „Der Ausschluss von der Wählbarkeit endet nach sechs Monaten.“ Die Frist läuft je Verurteilung (Beginn je Strafe, Satz 4).
   Das Modell rechnet `urteile.any schliesstAus && noch`. Fehlerfall: `[.unbedingt 7 (Ausschluss längst beendet), .unbedingt 2 (Strafe läuft)]` mit `noch = true` ergibt `true`; nach dem Text ist die 7-Monats-Strafe abgelaufen und die 2-Monats-Strafe schließt nicht aus, also nicht ausgeschlossen. Mit `noch = false` gilt das Umgekehrte für eine frische Verurteilung. Die Annahme (3) „ob der Ausschluss noch läuft, ist Tatsache“ macht daraus eine Tatsache je Person statt je Urteil. Abhilfe: `noch` je `Verurteilung`.

3. **`Verurteilung` (Monate als `Nat`): Strafen über der Grenze um Tage.**
   „sechs Monate übersteigenden Freiheitsstrafe“ (und „ein Jahr übersteigenden“): übersteigen heißt mehr als. Eine Freiheitsstrafe von sechs Monaten und einem Tag übersteigt sechs Monate.
   Annahme (2) „Die Monate sind ganze Zahlen“ kann das nicht ausdrücken: Eingabe 6 ergibt `false` (Gesetz: ausgeschlossen), Eingabe 7 wäre zu viel. Das widerspricht der Regel „Eingaben in der kleinsten Einheit“ (Tage). Dasselbe bei bedingt: ein Jahr und ein Tag. Die Grenzbeispiele `unbedingt_grenze` usw. liegen auf der gerundeten Grenze, nicht auf der des Textes.

4. **`frage_tir_auslaender_wahlrecht_ohne_wahlbarkeit` (Fragen/Landtagswahl.lean): Frage sagt Wien, Antwort wendet den Auslandsfall an.**
   Tirol § 2 Abs 1 lit b: „österreichische Staatsbürger, die vor der Verlegung ihres Hauptwohnsitzes in das Ausland diesen in Tirol hatten … für die Dauer ihres Aufenthaltes im Ausland“.
   Frage: „Eine Tirolerin lebt seit 24 Monaten in Wien, ihr Hauptwohnsitz in Tirol wurde vorher verlegt“. Wien ist Inland; lit b greift nicht, lit a verlangt den Hauptwohnsitz in Tirol. Nach dem Wortlaut ist sie nicht wahlberechtigt, die Antwort „Ja … (§ 2 Abs 1 lit b …)“ ist falsch. Der Beweis benutzt `auslandPerson 24` (Ausland), passt also nicht zum Fragetext. Frage auf „im Ausland (etwa Deutschland)“ ändern.

5. **`frage_huerde_fuenf_prozent` (Fragen) und `huerdeErfuellt`: „Ja, kommt in die Restmandatsverteilung“.**
   Tirol § 68 Abs 3: „Anspruch auf Restmandate haben nur Wählergruppen, die entweder …“; Kärnten § 82a Abs 1: „Einen Anspruch … haben nur jene wahlwerbenden Parteien, die einen Wahlvorschlag … gültig eingebracht haben und denen außerdem …“; Salzburg § 92: „nur dann, wenn sie mindestens einen Bezirkswahlvorschlag und einen Landeswahlvorschlag eingebracht und …“. „nur“ nennt eine notwendige Bedingung. Die Hürde zu erfüllen genügt nicht (Regel „nur … wenn“).
   Fehlerfall: Partei mit genau 5 Prozent, aber ohne gültigen Landeswahlvorschlag (Salzburg) oder ohne gültigen Wahlvorschlag (Kärnten): Antwort der Frage „Ja“, nach dem Text kein Anspruch. Die Antwort muss „Hürde erfüllt; weitere Voraussetzungen nicht geprüft“ lauten oder die Frage muss den Vorschlag als erfüllt nennen. Für Kärnten fehlt die Voraussetzung „Wahlvorschlag gültig eingebracht“ auch in „Nicht modelliert“ der Datei (dort steht nur Salzburgs Pflicht).

6. **`auslandWahlberechtigt` (Sbg, Tir): 120 ganze Monate lassen Tage über zehn Jahren zu.**
   Salzburg § 20 Abs 1: „längstens aber für zehn Jahre“; Tirol § 2 Abs 1 lit b: „längstens aber für zehn Jahre“.
   Eingabe `auslandMonate` in ganzen Monaten und `≤ 120`: wer seit zehn Jahren und 20 Tagen im Ausland lebt, hat `auslandMonate = 120` (abgerundet) und gilt als wahlberechtigt, obwohl die zehn Jahre überschritten sind. Dieselbe Regel wie in Befund 3 (kleinste Einheit; hier Tage oder das Datum der Verlegung). Zusätzlich ist der Beginn der Frist („seit der Verlegung“) Lesart, der Text sagt nur „längstens zehn Jahre“; er steht nur als Annahme (3), der Satz `auslandszeit_grenze` legt ihn fest.

7. **`wahlberechtigt` (Ktn) und `frage_ktn_wegzug_kein_wahlrecht`: Stichtag ignoriert.**
   Kärnten § 17 Abs 2: „Ob die Voraussetzungen nach Abs. 1 zutreffen, ist, abgesehen vom Wahlalter, nach dem Stichtag (§ 1 Abs. 2) zu beurteilen.“
   Der Befund sagt: „Nach dem Wortlaut verliert ein Kärntner mit dem Wegzug aus dem Hauptwohnsitz das Wahlrecht.“ Die Frage: „Ein Kärntner zieht im Jahr 2026 nach Wien … Darf er wählen? Nein“. Fehlerfall: Der Wegzug liegt nach dem Stichtag: der Hauptwohnsitz ist am Stichtag noch in Kärnten, also bleibt er wahlberechtigt. Die Antwort „Nein“ gilt nur für Wegzug vor dem Stichtag. Frage und Befund müssen den Stichtag nennen (das Feld `hauptwohnsitzKaernten` ist im Kopf der Person nicht als „am Stichtag“ ausgewiesen, anders als in Salzburg).

### Klasse 2

8. **Ausschluss.lean, Abschnitt „Befunde“: zwei genannte Sätze gibt es nicht.**
   `schliesstAus_grenze` und `ausschluss_nur_solange_noch` kommen in keiner Datei vor (vorhanden: `unbedingt_grenze`, `bedingt_grenze`, `paragraph304_grenze`, `beispiel_frist_beendet`). Der zweite Befund („wirkt nur, solange der Ausschluss noch nicht beendet ist“) ist nur die Entfaltung von `… && noch` und kein Satz. Der Bau löst Namen in Code-Schrift gegen die API auf und meldet beide.

9. **`wahlzahlInJedemFall_gt` (Mandate.lean): Docstring „Das ist der Grund, warum die Mandate eines Wahlkreises nie mehr als `M` ergeben“.**
   Bewiesen ist nur `S < M · W`. Dass die Summe der `sitze` aller Parteien höchstens `M` ist, folgt daraus erst mit einer Summenüberlegung über die Parteisummen und steht nicht als Satz da. Entweder den Satz beweisen (Summe der `stimmen_i / W` ≤ `S / W` < `M`) oder den Docstring auf die Ungleichung beschränken. Ebenso „Mehr Stimmen schaden nie“ (`huerde_mono`): richtig, aber nur bei gleichem `g`.

10. **Mandate.lean, Befund „Der Wortlaut ‚in jedem Fall‘ (`lesarten_verschieden`)“: „welche gilt, ist offen“.**
    Salzburg § 87 Abs 2 und Kärnten § 81 Abs 2 sagen ausdrücklich „in jedem Fall auf die nächstfolgende ganze Zahl zu erhöhen“; offen ist dort nichts. Die Gegenlesart `wahlzahlBruchzahl` ist der Tiroler Wortlaut („bei Bruchzahlen“) und wird von `wahlzahlTirol` bereits (als Aufrundung) verwendet; `wahlzahlBruchzahl` selbst wird nur im Satz `lesarten_verschieden` benutzt. Der Befund und Annahme (1) („Offen“) behaupten eine Unsicherheit, die der Text nicht hat. Besser: zwei Wortlaute, beide getrennt modelliert, keine „offene Lesart“.

11. **`auslaender_wahlberechtigt_nicht_waehlbar` (Sbg Befund): „Wer … im Ausland lebt, bleibt wahlberechtigt, ist aber … nicht wählbar“.**
    Der Satz beweist ein Beispiel (`auslandPerson 24`). Der Allsatz „nicht wählbar“ folgt aus `ohne_wohnsitz_nicht_waehlbar`, wird im Befund aber nicht auf ihn gestützt; „wahlberechtigt“ gilt nur bis 120 Monate (eigener Satz) und nur ohne Ausschluss. Formulierung „zum Beispiel“ oder Allsatz mit den Voraussetzungen beweisen. Gleiches bei Tirol `tirol_auslaender_wahlberechtigt`.

12. **`frage_tirol_wahlzahl_ein_mandat` (Fragen): Antwort behauptet Salzburg und Kärnten (334, kein Mandat).**
    Der Satz beweist nur `sitze 290 (wahlzahlTirol 1000 3) = 1`. Der andere Teil steht in `tirol_mehr_mandate` (Mandate.lean); die Frage sollte diesen Satz verwenden oder den Zusatz streichen. Auch `frage_huerde_fuenf_prozent` nennt „99 Stimmen wären es nein“, ohne Beweis in dieser Aussage (Beweis in `huerde_grenze`).

### Klasse 3

13. **Teilbedingte Freiheitsstrafe fehlt (`Verurteilung`).**
    „zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe oder zu einer bedingt nachgesehenen ein Jahr übersteigenden Freiheitsstrafe“. Bei einer teilbedingt nachgesehenen Strafe (Teil unbedingt, Teil bedingt) sagt der Text nicht, an welchem Teil gemessen wird. Das Modell zwingt zu `.unbedingt` oder `.bedingt` und entscheidet die Lesart im Aufruf. Offene Lesart: eigener Konstruktor mit Ausgang `offen` oder beide Lesarten als Eingabe mit Voreinstellung `.offen`.

14. **`wahlzahlInJedemFall`, `wahlzahlBruchzahl`, `wahlzahlTirol`, `sitze`: Mandatszahl 0 und Wahlzahl 0 liefern stille Zahlen.**
    `wahlzahlInJedemFall S 0 = 1` (Lean: Division durch 0 ist 0), `sitze s 0 = 0`; eine „Partei“ in einem Wahlkreis mit 0 Mandaten bekäme nach `sitze s (wahlzahlInJedemFall s 0)` genau `s` Mandate. Unmögliche Eingaben werden nicht abgefangen (Regel „Unmögliche Eingaben fängt das Modell ab“). Der Satz `wahlzahlInJedemFall_gt` hat die Hypothese `0 < mandate`, die Definitionen nicht.

15. **Wahlalter: Grenzbeispiele und Gegenlesart.**
    (a) Die Sätze `wahlalter_am_wahltag` (alle drei Länder) prüfen nur die Grenze 16; die Grenze 18 der Wählbarkeit hat nur Kärnten (`siebzehnjaehrige_nicht_waehlbar`, am 17. Geburtstag) und die Musterpersonen am 18. Geburtstag (Boundary „gerade erreicht“); es fehlt in Salzburg und Tirol je ein Satz „am Vortag des 18. Geburtstags nicht wählbar“.
    (b) „spätestens am Tag der Wahl … vollendet“ legt die Module auf `vollendetAmAnfang` fest. Die Annahme (1) und der Dateikopf von `Grundlagen/Lebensalter` nennen die Gegenlesart (Ende des Geburtstags); ein Satz, der den Unterschied am Beispiel zeigt (Geburtstag = Wahltag), steht in den drei Modulen nicht (Regel „Offene Lesarten nicht im Code entscheiden“: Lesart nennen und Beispiel). Das Ergebnis für `Wahltag = Geburtstag` ist unter „Ablauf des Geburtstags“ wegen „spätestens am Tag der Wahl“ nicht ohne weiteres anders; das müsste der Satz klären.

### Klasse 4

16. **SbgLTWO/Wahlrecht.lean, Kopf: falsche Paragraphenangabe.**
    „Für § 4 (Wahlrecht, Ausschluss) und § 21 keine Dokumentnummer abgerufen.“ § 4 ist der Stichtag (§ 20 Abs 2 verweist auf ihn); der Ausschluss vom Wahlrecht steht in § 22 („Wahlausschließung wegen gerichtlicher Verurteilung“: „Vom Wahlrecht ist ausgeschlossen, wer durch ein inländisches Gericht nach § 446a StPO vom Wahlrecht zum Nationalrat ausgeschlossen worden ist.“). Der Abschnitt „Nicht modelliert“ sagt, die Ausschlussnorm sei „nicht abgerufen“; sie steht im gespeicherten Gesamttext (Abs 1 und 2).

17. **TirLTWO/Wahlrecht.lean, Befund „Auslandsfall anders als in Salzburg“.** Der Text darunter sagt „Wie in Salzburg“; Titel und Text widersprechen sich. Außerdem zitiert `Ausschluss.lean` unter „Tirol § 4 Abs 4 Satz 1“ zwei Sätze (Satz 1 und 2).

18. **`LTWO/Ausschluss.lean`, „Nicht modelliert“:** nennt Salzburg § 37 Abs 2 Satz 1 und Tirol § 4 Abs 4 letzter Satz, aber nicht Kärnten § 39 Abs 2 (Satz 1 „Ist nach anderen gesetzlichen Bestimmungen der Eintritt von Rechtsfolgen ausgeschlossen …“ und Satz 2 Widerruf der bedingten Nachsicht). Auch `KtnLWO/Wahlrecht.lean` führt Abs 2 weder im Kopf noch unter „Nicht modelliert“.

19. **KtnLWO/Wahlrecht.lean, Titel:** „Kärntner Landtagswahlordnung 1974“; die Gesamtfassung heißt „Kärntner Landtagswahlordnung – K-LTWO“ (Gesetz vom 2. 7. 1974, LGBl Nr 191/1974). Der Titel „1974“ ist keine amtliche Kurzbezeichnung.

20. **`frage_sbg_wahlalter_am_wahltag` (Fragen): Frage zirkulär und unvollständig.** „ist am 15. März 2026 Landtagswahl-Wahlberechtigter … Darf er wählen?“ setzt die Antwort voraus; Staatsbürgerschaft und fehlender Ausschluss (Pflichtfelder von `mustPerson`) stehen nicht im Text. Auch `frage_sbg_sieben_monate_nicht_waehlbar` nennt weder Vorsatz noch Offizialdelikt (siehe Befund 1).

21. **Satzname `lesarten_verschieden`** (Mandate.lean) kommt im Projekt mehrfach in anderen Namensräumen vor (u. a. `EStG`, `BRPG`); die Regel „Satznamen sind im ganzen Projekt eindeutig“ verlangt einen eigenen Namen (`wahlzahl_lesarten_verschieden`). Ebenso Befund-Titel „Drei Wahlzahlen für denselben Fall“: Es sind zwei verschiedene Werte (286 und 334); `wahlzahlBruchzahl` ergibt für 1000 : 3 ebenfalls 334.

## Geprüft ohne Befund

* Zitate im Kopf von `Ausschluss.lean` (Salzburg § 37 Abs 1 Satz 2 und 3, Abs 2 Z 3, Tirol § 4 Abs 4 Satz 1): wörtlich gleich dem Text; Z 3 wortgleich in Tirol lit c und Kärnten Z 3.
* `schliesstAus`: Grenzen `6 < m` (unbedingt), `12 < m` (bedingt), `6 < m` (§§ 304 bis 307b StGB) entsprechen „übersteigenden“ (strikt), soweit die Eingabe ganze Monate sind.
* `unbedingt_grenze`, `bedingt_grenze`, `paragraph304_grenze`, `bedingt_sieben_kein_ausschluss`, `unbedingt_mono`, `beispiel_ausgeschlossen`, `beispiel_frist_beendet`, `beispiel_sechs_monate_frei`: Aussagen und Docstrings stimmen; Grenzbeispiele liegen auf den modellierten Grenzen.
* Zitate in `Mandate.lean`: Salzburg § 87 Abs 2 Satz 2 und 3, Kärnten § 81 Abs 2 Satz 1 und 2, Tirol § 65 Abs 1 Satz 2 und 3, Tirol § 68 Abs 3, Salzburg § 92 Z 1 und 2, Kärnten § 82a Abs 1: wörtlich gleich (Kärntens § 82a-Zitat beginnt mitten im Satz, ohne Auslassungszeichen, aber ohne Textabweichung).
* `wahlzahlInJedemFall` (`⌊S/M⌋ + 1`) und `wahlzahlTirol` (`⌈2S/(2M+1)⌉`): rechnen den Text richtig; Tirol 1 000 : 3,5 = 285,7 ergibt 286, Salzburg und Kärnten 333,3 ergibt 334.
* `lesarten_verschieden` (300 : 3 = 101 gegen 100), `tirol_mehr_mandate`, `huerde_grenze` (5 · 2000 ≤ 100 · 100, 99 nicht), `grundmandat_genuegt`, `huerde_mono`, `sitze`: richtig und Beispiele nicht leer.
* `huerdeErfuellt`: „mindestens 5 Prozent“ als `5 G ≤ 100 p` (nicht strikt) richtig; Tirol „entweder Grundmandat oder, sofern nicht zugefallen, 5 v. H.“ ist mit `||` gleichwertig.
* Zitate und Dokumentnummern in `SbgLTWO/Wahlrecht.lean` (§ 20 Abs 1, 2, § 37 Abs 1 Satz 1; NOR 20, 37), `TirLTWO/Wahlrecht.lean` (§ 2, § 3; NOR § 2, § 3, § 4), `KtnLWO/Wahlrecht.lean` (§ 17 Abs 1, 2, § 18 Abs 1, § 39 Abs 1 Satz 1; NOR § 17, § 18): wörtlich bzw. gleich der Liste; alle genannten Dokumentnummern der drei Listen stehen zu ihrem Paragraphen.
* `wahlberechtigt` und `waehlbar` in allen drei Ländern: Alter 16 beziehungsweise 18 am Wahltag (`vollendetAmAnfang`, nicht strikt), Staatsbürgerschaft, Hauptwohnsitz, Ausschluss; Wählbarkeit verlangt den Hauptwohnsitz im Land auch bei Auslandsfall (Text von Salzburg § 37, Tirol § 3).
* `auslandszeit_grenze` (Sbg, Tir): Grenze 120 gegen 121 Monate stimmt mit der Modelleingabe (Vorbehalt Befund 6).
* `muster_wahlberechtigt_und_waehlbar` (alle drei): Grenzbeispiel 18. Geburtstag, nicht leer; `siebzehnjaehrige_nicht_waehlbar` (Ktn): Grenzbeispiel richtig.
* `ohne_wohnsitz_kein_wahlrecht`, `ohne_wohnsitz_nicht_waehlbar`, `ohne_hauptwohnsitz_kein_wahlrecht`: Allsätze mit ausgewiesenen Voraussetzungen; Kärnten hat keinen Auslandsfall in § 17 (im gespeicherten Text kein „Ausland“ außer in einer Wahlkartenregel, Zeile 621).
* `ausschluss_beispiel` (je Land): Beispiel richtig im Rahmen von Befund 1 bis 3.
* `frage_sbg_wahlalter_am_wahltag`, `frage_sbg_sieben_monate_nicht_waehlbar`: Beweise stimmen mit den Modellen überein (Vorbehalt Befund 1, 20).

## Quellen

* `fleet/state/ris-web/landtagswahl-drei-laender/P2-sbg-ltwo-gesamt.html.txt`: Zeilen 531 bis 560 (§ 20 bis § 22), 736 bis 746 (§ 37), 1326 bis 1334 (§ 87), 1380 bis 1420 (§ 92, § 93).
* `…/P4-tir-ltwo-gesamt.html.txt`: Zeilen 255 bis 283 (§ 2 bis § 4), 978 bis 985 (§ 65), 1020 bis 1031 (§ 68).
* `…/P6-ktn-ltwo-gesamt.html.txt`: Zeilen 482 bis 496 (§ 17, § 18), 659 bis 672 (§ 39), 1221 bis 1252 (§ 81, § 82a), 310 bis 318 (§ 2b), dazu Zeile 621 und die Treffer für „Ausland“.
* `…/P1-sbg-ltwo-liste.html.txt`, `…/P3-tir-ltwo-liste.html.txt`, `…/P5-ktn-ltwo-liste.html.txt`: Zuordnung der genannten NOR-Nummern zu den Paragraphen.
* `AustrianLawLean/Grundlagen/Lebensalter.lean` (Kopf, `vollendetAmAnfang`).
* Nicht bestätigt: die Angaben zu Tirol § 1 Abs 3 und zur Entscheidung G 266/94 im Kopf von `Mandate.lean` wurden nicht gegen die Quelle geprüft; Kärntens § 39 und § 82a stehen im gespeicherten Gesamttext und sind bestätigt.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Merkmale (Vorsatz, Offizialdelikt, inländisches Gericht, Rechtskraft) als Eingabe ausgewiesen (Annahme 1 in `LTWO/Ausschluss.lean`, Feldkommentare der drei Wahlrecht-Strukturen). |
| 2 | Behoben: jedes Urteil trägt seine eigene Tatsache „Ausschluss läuft noch“; `wahlbarkeitsAusschluss` nimmt Paare. Beispiel `beispiel_altes_urteil_frisches_urteil`. |
| 3 | Nicht behoben, dokumentiert: Monate in ganzen Zahlen; „sechs Monate und ein Tag“ nicht darstellbar (Annahme 3, Nicht modelliert). |
| 4 | Behoben: Frage nennt Deutschland, nicht Wien. |
| 5 | Behoben: Frage fragt nur nach der Hürde; weitere Voraussetzungen als nicht geprüft benannt. |
| 6 | Dokumentiert (Annahme 3); Tage nicht modelliert. |
| 7 | Behoben: Frage und Feldkommentar nennen den Stichtag. |
| 8 | Behoben: Befundnamen an die vorhandenen Sätze angepasst. |
| 9 | Behoben: Docstring auf die Ungleichung beschränkt. |
| 10 | Behoben: keine „offene Lesart“ mehr; zwei Wortlaute, zwei Formeln. |
| 11 | Behoben: Befund nennt das Beispiel und den Allsatz getrennt. |
| 12 | Behoben: Frage beweist beide Seiten (`tirol_mehr_mandate`-Aussage). |
| 13 | Dokumentiert: teilbedingte Strafe in Nicht modelliert. |
| 14 | Dokumentiert: `M = 0` als Eingabe ausgeschlossen (Annahme 4). |
| 15 | Behoben: 18er-Grenzbeispiele in Salzburg und Tirol. Gegenlesart des Geburtstags bleibt als Annahme 1. |
| 16 | Behoben: § 22 Abs 1 statt § 4 und § 21 (geprüft gegen den Text). |
| 17 | Behoben: Befundtitel und Text stimmen überein; § 4 Abs 4 Satz 1 und 2. |
| 18 | Behoben: Kärnten § 39 Abs 2 in Nicht modelliert. |
| 19 | Behoben: Titel „K-LTWO“. |
| 20 | Behoben: Frage nennt Staatsbürgerschaft und Hauptwohnsitz. |
| 21 | Behoben: Satz `wahlzahl_lesarten_verschieden`; Befundtitel angepasst. |

Nicht bestätigt im Review (Tirol § 1 Abs 3, G 266/94) wurden entfernt beziehungsweise neutral formuliert.
