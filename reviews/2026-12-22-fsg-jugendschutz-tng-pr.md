# Semantische Prüfung: FSG-Fenster in Tagen, Grenzminute der Ausgehzeiten, TNG-Abgrenzung

Review durch Claude-Subagent nach `.agents/skills/semantische-pruefung/SKILL.md`.

Geprüft: `AustrianLawLean/FSG/VormerksystemFenster.lean`, `AustrianLawLean/Jugendschutz/AusgehzeitenGrenzminute.lean` (samt der geänderten
Zeile in `Jugendschutz/Ausgehzeiten.lean`), `AustrianLawLean/TNG/Abgrenzung.lean` (samt `TNG/Begriffe.lean`), die Fragen in
`Fragen/VormerkungenTage.lean`, `Fragen/JugendschutzGrenzminute.lean` und `Fragen/Teilzeitnutzung.lean` sowie die neuen Einträge in
`site/befunde.md`.

Quellen: nur offline. Normtexte `NOR40277414` (FSG § 30a), `NOR40279239` und `NOR40279250` (FAGG §§ 1, 3), `NOR40204682` (KSchG § 3),
`NOR40126614`, `NOR40126615`, `NOR40126617`, `NOR40182076` (TNG §§ 1, 2, 4, 19), Richtlinie 2008/122/EG (CELLAR-Zwischenspeicher) und die
gespeicherten RIS-Seiten zur VwGH-Abfrage „FSG § 30a“. Keine RIS-Abfrage. Lean wurde in diesem Review nicht gebaut. Die Gesetzestexte der
neun Jugendschutzgesetze wurden nicht neu gelesen (nur Modulköpfe und Definitionen).

## Ergebnis

Klasse 1: keine. Klasse 2: 2. Klasse 3: 5. Klasse 4: 8. Keine verdrehte Ungleichung; die Grenzen (einschließlich, ausschließlich) in
`binnen`, `abG`, `bisG`, `zeitG`, `gesamtende` und `kschgRecht` stimmen mit den genannten Lesarten überein. Alle Antworten der Fragen
beginnen mit „Ja“, „Nein“ oder „Offen“.

## Klasse 1

Keine.

## Klasse 2

**2.1 Zeitlicher Anwendungsbereich in `TNG/Abgrenzung.lean`** (`## Nicht modelliert`, Punkt „Der Zeitpunkt“; `z9_schliesst_fagg_aus`,
`z4_trifft_tng_nicht`, `kschg_und_tng_nebeneinander`, `ohne_information_kschg_laenger`). Der Kopf sagt, die Sätze gälten für Verträge ab
dem 23. Februar 2011. Das trägt nur § 19 TNG. Das FAGG ist BGBl. I Nr. 33/2014, kann also für Verträge von 2011 bis 2013 nicht gelten; die
zitierte Fassung von § 3 KSchG steht seit 1. Jänner 2019. Als Vorbehalt genannt ist nur die frühere Fassung von Abs 3 Z 4, nicht die des
Abs 1 (zwölf Monate und 14 Tage), auf der der Fristenvergleich beruht. `ohne_information_kschg_laenger` und der Eintrag in
`site/befunde.md` nennen „Abschluss ab 2000“, also auch Verträge vor dem TNG 2011. Das Inkrafttreten des FAGG und die Übergangsregel zu
§ 3 KSchG liegen offline nicht vor (nach Erinnerung 13. Juni 2014, nicht geprüft). Vorschlag: den Zeitraum auf Verträge nach Inkrafttreten
des FAGG beschränken (nach Prüfung im RIS) und im Kopf und im Befund sagen, dass „ab 2000“ nur die Rechnung betrifft.

**2.2 „sicher in den Geltungsbereich der Richtlinie“ (`faggAusgenommen`, Kopf „Die Frage“, Punkt 1).** Das Modell setzt für jeden Vertrag im
Anwendungsbereich des TNG `.ja`. § 2 Abs 1 Z 2 TNG verlangt für den Nutzungsvergünstigungsvertrag das Recht auf Preisnachlässe oder
Vergünstigungen „in Bezug auf ein oder mehrere Nutzungsobjekte“; Art 2 Abs 1 lit b der Richtlinie verlangt, dass der Verbraucher „in erster
Linie“ dieses Recht erwirbt, „in Bezug auf eine Unterkunft“. Das TNG ist hier dem Wortlaut nach weiter. Gegenbeispiel: ein Vertrag über
mehr als ein Jahr, dessen Hauptleistung eine andere ist und der nebenbei Nachlässe auf Unterkünfte gibt. Er kann unter das TNG fallen, ohne
dass Z 9 FAGG feststeht; `kschgRecht` gäbe dann `.ja`, wo Z 4 KSchG sperren kann. `Begriffe.Vertrag` hat dafür keine Eingabe. Vorschlag:
für `.nutzungsverguenstigung` die Wertung `rl` durchreichen, oder die Gleichsetzung als Annahme für diese Vertragsart ausweisen und
„sicher“ streichen.

## Klasse 3

**3.1 Befund zur Grenzminute weiter als die Sätze** (`site/befunde.md`: „Liest man in allen Ländern gleich, bleiben Monotonie im Alter und
die Ordnung der Länder erhalten“). Für `erlaubteZeitG` bewiesen sind die Gleichheit der Standardgruppe und die Teilmengenbeziehung von
Oberösterreich und Salzburg zu ihr. Echte Strenge, Unvergleichbarkeit der beiden und die drei Gruppen (`laender_gleich_gdw`) sind nicht
bewiesen; das sagt der Modulkopf selbst. Vorschlag: „die Gleichheit der sieben Länder, und was in Oberösterreich oder Salzburg erlaubt ist,
bleibt auch in ihnen erlaubt“.

**3.2 `Jugendschutz/Ausgehzeiten.lean`, neuer Halbsatz** („`Jugendschutz.AusgehzeitenGrenzminute` beweist beides für die Lesart als
Parameter“). Der Satz folgt auf die länderweise Lesart nach der Fassung. Diese ist dort kein Parameter, sondern `lesartFassung`, und
`laender_gleich_gdw` ist für sie nicht bewiesen (nur die Paare der Standardgruppe, `fassung_standard_gleich_gdw`, und
`ooe_strenger_als_standard_fassung`). Vorschlag: die bewiesenen Sätze einzeln nennen.

**3.3 `standard_gleichG` ist eine Entfaltung.** `erlaubteZeitG` hat für die sieben Länder einen einzigen Zweig (`| _ =>`), der Beweis ist
`rfl`. Gehalt hat die Gleichheit nur für die Lesart `.erlaubt` (über `erlaubteZeitG_erlaubt` und `standard_gleich`); für `.verboten` gilt
sie durch den Bau der Tabelle. Der Befund „Die Standardgruppe bleibt bei einheitlicher Lesart eine Gruppe“ braucht den Vermerk
„ausgewiesen“.

**3.4 `site/befunde.md`, Vormerksystem:** „nie strenger als der Kalender, bei genau 24 oder 36 Monaten aber großzügiger“. Bei genau 24
Monaten kann der Kalender auch `ja` sein (15. 1. 2025 und 10. 1. 2027, `monatsmodell_randtag_offen`). Vorschlag: „kann großzügiger sein“,
wie im Modulkopf.

**3.5 `klemmung_unterschied`** (Docstring „dieser Satz zeigt nur, dass die Wahl das Ergebnis ändert“). Der Satz zeigt das Ergebnis der
Klemmung und dass `plusJahre` nicht der 1. März ist; ein Ergebnis der anderen Lesart rechnet er nicht. Vorschlag: die Rollung als Beispiel
rechnen (etwa `binnen` mit Jahrestag 1. März) oder den Docstring auf das Bewiesene kürzen.

## Klasse 4

**4.1 `VormerksystemFenster.lean`, `## Rechtsprechung`:** „18 Treffer (9 Entscheidungen)“. Die gespeicherte Trefferliste enthält acht
Geschäftszahlen (Ro 2017/11/0010, Ra 2018/02/0001, Ra 2015/11/0069, Ro 2015/11/0012, Ra 2015/11/0055, 2013/11/0101, 2012/11/0014,
2009/11/0087); fünf gelesene und drei nicht gelesene ergeben ebenfalls acht. Außerdem ist zu 2009/11/0087 (drei Rechtssätze) und
2013/11/0101 (zwei) nur je der erste gespeichert; „die Rechtssätze“ ist für diese beiden offline nicht nachprüfbar.

**4.2 `monatsmodell` ist nicht mit `FSG.Vormerksystem` verbunden.** Die Sätze `binnenW_monatsabstand` und `monatsmodell_zu_grosszuegig`
sprechen über die hier neu definierte Funktion; Kopf und Befund nennen sie das Monatsmodell des Grundmoduls. Die Bedingung entspricht
`zweiteImFenster`, ein Satz dazu fehlt. Für die Z 14-Kette ist der Bezug bewiesen (`dritteImFenster`).

**4.3 `VormerksystemFenster.lean`, Punkt „Zählweise“:** Die Klammer hinter der Klemmregel des § 902 Abs 2 ABGB spricht von Verschiebung
(das ist eine andere Frage). „Wird nicht verschoben“ steht als Festlegung, nicht als Lesart, und fehlt unter `## Nicht modelliert`; ein
Beispiel für den Unterschied gibt es nicht, obwohl die Fragen den 15. Jänner 2028 verwenden, einen Samstag.

**4.4 Entfaltungen als Schlüsselsätze:** `binnenW_offen_gdw` (im Wesentlichen die Definition von `binnenW`), `gesamtende_monoton` und
`gesamtende_exakt` stehen ohne Vermerk in der Modultabelle; `z9_schliesst_fagg_aus` (entfaltet `faggAusgenommen`) steht ohne Vermerk in
`## Befunde` und `site/befunde.md`.

**4.5 `TNG/Abgrenzung.lean`, Modultabelle:** „keine Rechtsprechung im RIS“ ist weiter als `## Rechtsprechung` („Stand der Suche …
teilweise“). Besser: „keine Entscheidung gefunden“.

**4.6 `Jugendschutz/AusgehzeitenGrenzminute.lean`, Befunde:** „Oberösterreich und Salzburg bleiben strenger als sie“; bewiesen ist „nie
großzügiger“ (`ooe_strenger_als_standardG`, `salzburg_strenger_als_standardG`), eine echte Strenge für `.verboten` nicht.

**4.7 `site/befunde.md`, Timesharing:** „Fehlen die Informationen … und eine Urkunde“ lässt weg, dass die Urkunde nie ausgefolgt wird und
die Informationen beim Fristbeginn fehlen bzw. im Satz nie ankommen (`hi`, `kschgEnde f none`), und dass die Gleichsetzung TNG-Vertrag und
Richtlinienvertrag eine Anwendung ist.

**4.8 29. Februar in `## Rechnung (Lesarten)` und `kschgEnde`:** „liegt `kschgEnde` einen Tag vor dem Ende im Kalender“ gilt nicht für jede
Lesart der Reihenfolge (`KSchG.Ruecktritt.LesartReihenfolge`): Bei Abschluss am 20. Februar 2028 und den 14 Tagen zuerst endet die Frist am
selben Tag wie im Tagesmodell. Die Untergrenze 273 bleibt richtig.

## Je Gesetz: Übergangsrecht, Fristende, Reichweite, Entfaltungen

**§ 30a Abs 4 FSG.**
* Übergang und Inkrafttreten: §§ 41 und 43 FSG liegen offline nicht vor, nicht geprüft. Das Vormerksystem geht auf BGBl. I Nr. 15/2005
  zurück (RS zu 2013/11/0101); die Beispiele liegen ab 2024, die Sätze gelten rechnerisch für jedes Datum, was der Kopf nicht als
  zeitliche Geltung behaupten sollte.
* Fristende: Randtag offen geführt; Klemmregel und Nicht-Verschiebung siehe 3.5 und 4.3.
* Reichweite: nur die Kette der Z 14; § 25 Abs 3, § 30b und Abs 4 Satz 3 und 4 stehen unter „Nicht modelliert“. Tateinheit ist genannt.
* Entfaltungen: 4.4.

**Ausgehzeiten der neun Jugendschutzgesetze.**
* Übergang: Die Sätze betreffen die geltenden Fassungen der Ländermodule; eine Übergangsregel zur Grenzminute ist nicht ersichtlich (die
  Gesetzestexte wurden nicht neu gelesen).
* Fristende: keine Fristen; § 903 ABGB ist ohne Bedeutung. Die Grenzminute ist durchgehend als Lesart bezeichnet, die Zuordnung je Land als
  Eingabe.
* Reichweite: ohne Begleitung, Heimweg und Ausnahmen; genannt.
* Entfaltungen: `erlaubteZeitG_iff` ist ausgewiesen; 3.3. `fassung_standard_gleich_gdw` und `wien_tirol_grenzminute` hängen ganz an
  `lesartFassung`.

**TNG 2011, § 1 Abs 2 Z 9 FAGG, § 3 KSchG.**
* Übergang: § 19 TNG im Kopf genannt; FAGG und KSchG siehe 2.1.
* Fristende: Alle Vergleiche stehen vor jeder Verschiebung, das ist gesagt. Die in der Frage genannten Enden (15. September 2028 und
  15. Juni 2029) sind Freitage.
* Reichweite: Z 9 siehe 2.2; der Vorbehalt des § 8 Abs 4 FAGG ist genannt und offline nicht prüfbar; die Verdrängung und die Richtlinie
  sind offen geführt. Die Zitate der Spannung aus Erwägungsgrund 3, Art 1 Abs 2 und Art 6 Abs 3 lit b decken sich mit dem gespeicherten
  Text.
* Entfaltungen: `feststehend_schlaegt_offen`, `gesamtende_offen_gdw` und `gesamtende_nie_vor_tng` sind ausgewiesen; 4.4.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Zeitraum im Kopf und im Befund eingeschränkt: zitierte geltende Fassungen, § 3 KSchG seit 1. Jänner 2019; Geltungsbeginn FAGG und frühere Fassungen als nicht geprüft benannt; „ab 2000“ nur als Rechengrenze. |
| 2.2 | `faggAusgenommen` gibt für den Nutzungsvergünstigungsvertrag die Wertung `rl` weiter; die vier Sätze haben die Voraussetzung `v.art ≠ .nutzungsverguenstigung`; „sicher“ gestrichen; Beispiel ergänzt. |
| 3.1 | Befund auf die bewiesenen Aussagen verengt. |
| 3.2 | Verweis nennt die bewiesenen Sätze und was fehlt. |
| 3.3 | `standard_gleichG` als ausgewiesen gekennzeichnet (Docstring, Kopf, Befund). |
| 3.4 | „kann großzügiger sein“. |
| 3.5 | Docstring auf das Bewiesene gekürzt. |
| 4.1 | Acht Entscheidungen; Grenze des Gelesenen genannt. |
| 4.2 | Kein Satz ergänzt: die Bedingung von `monatsmodell` entspricht `zweiteImFenster`; für die Z 14-Kette ist der Bezug bewiesen. |
| 4.3 | Klammer entfernt, Nicht-Verschiebung als Lesart und unter „Nicht modelliert“. |
| 4.4 | `binnenW_offen_gdw`, `gesamtende_monoton`, `gesamtende_exakt` aus der Modultabelle genommen, `z9_schliesst_fagg_aus` als ausgewiesen gekennzeichnet. |
| 4.5 | „keine Entscheidung gefunden“. |
| 4.6 | „nie großzügiger“. |
| 4.7 | Befund um „nie“, „nicht ausgefolgt“ und die Anwendung ergänzt. |
| 4.8 | Als „je nach Lesart der Reihenfolge“ eingeschränkt. |

### Nachtrag zu 2.1 und zum Übergangsrecht (Schlussdurchsicht, 22. 12. 2026)

* **FAGG:** § 20 FAGG (`NOR40279262`) liegt in der gespeicherten Gesamtfassung vom 18. 12. 2026 vor und wurde gelesen. Abs 5: § 1 in der
  zitierten Fassung gilt für Verträge nach dem 30. September 2026; Abs 2: das FAGG gilt für Verträge ab 13. Juni 2014. Kopf, Befund und
  Frage nennen das jetzt; frühere Fassungen bleiben ungeprüft. § 8 Abs 4 FAGG nennt nur § 1 Abs 2 Z 2, 3 und 8, der Vorbehalt berührt Z 9 nicht.
* **FSG:** § 30a steht in der zitierten Fassung seit 1. September 2026, die Beispiele begannen aber 2025. Weil §§ 41 und 43 FSG nicht gelesen
  sind, liegen alle Beispiele und Fragen jetzt danach (um zwei, beim 29. Februar um vier Jahre verschoben; die Abstände sind gleich). Die
  Daten in `reviews/2026-12-18-fsg-vormerkung-fenster-tage.md` sind die früheren.
* **Vermittlungsvertrag:** Die Gleichsetzung mit der Richtlinie ist auch beim Vermittlungsvertrag eine Annahme, wenn ein
  Nutzungsvergünstigungsvertrag vermittelt wird, der nicht unter die Richtlinie fällt; im Kopf genannt.

Keine Rechtsauskunft. Siehe README.
