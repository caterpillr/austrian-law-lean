Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.

# Semantische Gegenprüfung: Gemeinderatswahl Salzburg, Burgenland, Steiermark

**Geprüft:** `AustrianLawLean/SbgGWO/{Wahlrecht,Wahlvorschlag}.lean`, `AustrianLawLean/BgldGWO/{Wahlrecht,Wahlvorschlag}.lean`, `AustrianLawLean/StmkGWO/{Wahlrecht,Wahlvorschlag}.lean`, `AustrianLawLean/Fragen/Gemeindewahl.lean`. Zusätzlich die Hilfsmodule `Grundlagen/Lebensalter.lean` (`vollendetBisAblauf`, `vollendetAmAnfang`, `lebensalter`) und `Grundlagen/Datum.lean` (`ofTag`, `toTag`, `lt`, `le`).

**Methode:** Nur Lesen und Rechnen, kein `lake`-Lauf. Alle Normzitate gegen `.ris-cache/` (LSB40006350, LSB40027475, LSB40027476, LSB40014278, LSB40005415, LST40017924, LST40024698, LST40024699, LST40031842, LST40031843, LBG40024267, LBG40002783, LBG40027742, LBG40024269, LBG40027743, LBG40018466, LBG40027753; Gesamtfassungen GF_LrSbg_10001108, GF_LrStmk_20000769). Datumsarithmetik und Stufen mit Python (`datetime`) nachgerechnet. Die Beweise (`decide`, `decide +kernel`) sind nicht nachgelaufen; geprüft sind Aussage und Werte, nicht ob der Beweis durchgeht.

**Ergebnis:** Die Rechnungen sind durchweg korrekt. Alle Fristen, Stufen, Stichtag-Grenzen und Verurteilungsgrenzen stimmen mit Lean und Wortlaut überein, sofern nicht unten anders vermerkt. Die Fehler liegen in der Modellierung der Verurteilungen (Bgld), in einer ungenannten Gegenlesart beim Wahlalter (Sbg/Stmk) und in einigen Befund-Sätzen.

---

## Befunde nach Klasse

### Klasse 1: falsche Aussage zum Recht (oder Lesart, die die Antwort trägt, aber nicht ausgewiesen ist)

#### F1. Burgenland: § 19a Abs 1 Z 2 und der bedingte Teil von Z 3 sind nicht modelliert (Klasse 1)

- **Datei und Deklarationen:** `AustrianLawLean/BgldGWO/Wahlrecht.lean`, `inductive Verurteilung` (Z. 130 bis 134), `wahlbarkeitAusVerurteilung` (Z. 142 bis 145, Docstring Z. 142 nennt „Z 1 bis 3“), `waehlbar` (Z. 170 bis 178, Docstring Z. 170 bis 171: „nicht nach § 18 oder § 19a ausgeschlossen“). Satz `wahlbarkeit_grenze` (Z. 208 bis 211, Docstring „§ 19a Abs 1 Z 1 bis 2“).
- **Wortlaut** (LBG40027743, § 19a Abs 1): „Von der Wählbarkeit ausgeschlossen ist, wer … rechtskräftig 1. zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, 2. zu einer bedingt nachgesehenen ein Jahr übersteigenden Freiheitsstrafe verurteilt wurde oder 3. zu einer sechs Monate übersteigenden Freiheitsstrafe verurteilt wurde, sofern diese Verurteilung auch oder ausschließlich wegen §§ 304 bis 307b StGB erfolgt ist.“
- **Lean:** `Verurteilung` kennt nur `keine` und `unbedingt (listedDelikt : Bool) (monate : Nat)`. Es gibt keinen Konstruktor für eine bedingte Strafe. `wahlbarkeitAusVerurteilung` liefert für `.unbedingt _ m` ausschließlich `6 < m`. Z 2 fehlt ganz, Z 3 nur für unbedingte Strafen (und dort ist Z 3 ohnehin in Z 1 enthalten).
- **Gegenbeispiel 1:** Österreichische Staatsbürgerin, Hauptwohnsitz, nicht gerichtlich ausgeschlossen, 13 Monate bedingt nachgesehen (Z 2). Wortlaut: nicht wählbar. Im Modell gibt es für diese Strafe keinen Wert. Wer `.keine` einträgt, bekommt `waehlbar = true`.
- **Gegenbeispiel 2:** 7 Monate bedingt wegen §§ 304 bis 307b StGB (Z 3). Gleiches Ergebnis: Wortlaut ausgeschlossen, Modell nicht darstellbar.
- **Nicht in „Nicht modelliert“** aufgeführt. Sbg und Stmk haben den bedingten Konstruktor; im Bgld fehlt er.
- **Vorschlag:** `bedingt (monate : Nat)` und `stgb304bis307b` wie in `SbgGWO.Wahlrecht` ergänzen; Z 2 und Z 3 mit Grenzsätzen (12/13 bedingt, 6/7 bei §§ 304 ff.) belegen; den Docstring auf das wirklich Modellierte einschränken, bis das geschehen ist.

#### F2. Wahlalter „bis zum Ende des Tages der Wahl“ (Sbg) und „spätestens am Wahltag“ (Stmk): Gegenlesart verschwiegen, und sie kehrt das Ergebnis um (Klasse 1, nicht entscheidbar aus dem Cache)

- **Datei und Deklarationen:** `AustrianLawLean/SbgGWO/Wahlrecht.lean`: `wahlalter` (Z. 97 bis 99), Annahme (1) (Z. 50 bis 52), Befund (Z. 38 bis 40), Satz `wahlalter_grenze` (Z. 166 bis 171). `AustrianLawLean/StmkGWO/Wahlrecht.lean`: `wahlalter` (Z. 93 bis 95), Annahme (1) (Z. 52 bis 53), Satz `wahlalter_grenze` (Z. 158 bis 162). Fragen: `AustrianLawLean/Fragen/Gemeindewahl.lean`, `salzburg_tochter_am_tag_nach_wahl` (Z. 20 bis 27, Antwort „Ja“) und `wahlalter_vergleich` (Z. 38 bis 44).
- **Wortlaut:** Sbg § 19 Abs 1 Z 1 (LSB40006350): „bis zum Ende des Tages der Wahl das 16. Lebensjahr vollendet haben“. Stmk § 22 Abs 1 (LST40024698): „spätestens am Wahltag das 16. Lebensjahr vollendet haben“. Bgld § 16 Abs 1 (LBG40024267): „sofern sie am Wahltag das 16. Lebensjahr vollendet haben“.
- **Lean:** Sbg und Stmk nehmen `vollendetBisAblauf`, das heißt: Das Lebensjahr ist mit dem Ablauf des Vortags des Geburtstags vollendet (Lesart nach VwGH 95/08/0240). Bgld nimmt `vollendetAmAnfang`.
- **Das Problem:** `Grundlagen/Lebensalter.lean` führt als Spannung selbst aus, dass zwei Rechtssätze verschieden lauten. Nach VwGH 84/03/0354 wird „ein Lebensjahr am Geburtstag vollendet“. Nach VwGH 95/08/0240 ist es „mit Ablauf des dem … Geburtstag VORANGEHENDEN Tages vollendet“. Dort steht auch: „Ob 84/03/0354 oder 95/08/0240 für Pflichten ‚bis zur Vollendung‘ gilt, bleibt offen.“
- **Gegenbeispiel (Zahlen):** Tochter geboren 16. 12. 2010, Wahltag 15. 12. 2026. Nach dem Modell (95/08): Vollendung mit Ablauf des 15. 12. 2026, also wahlberechtigt in Sbg und Stmk. Nach der Gegenlesart (84/03): Vollendung am 16. 12. 2026, also nicht bis zum Ende des 15. 12., also nicht wahlberechtigt, wie im Burgenland. Dann entfällt der Unterschied, den `wahlalter_vergleich` festhält, und die Antwort „Ja“ kehrt sich um.
- **Was der Dateikopf auslässt:** Nur 95/08/0240 wird genannt, und zwar mit einem Rechtssatz, der das Fristende im AlVG/Karenzurlaub betrifft, nicht das Wahlrecht. Die Gegenlesart und ihre Folge fehlen. Im Bgld-Kopf (Annahme 1, Z. 66 bis 67) heißt es außerdem „nach der Rechtsprechung“. Das ist überzogen, denn die Rechtsprechung ist nach `Lebensalter.lean` geteilt.
- **Nicht verifiziert:** Die Zitate von 95/08/0240 und 84/03/0354 stehen nicht im `.ris-cache/` (Suche nach den Wortlauten ohne Treffer). Sie stammen aus dem Kopf von `Lebensalter.lean`. Ich kann also nicht prüfen, welche Lesart die Gerichte für das Wahlrecht anwenden.
- **Bewertung:** Die gewählte Lesart ist innerlich konsistent, wenn 95/08 gilt. Sie ist aber nicht als offen gekennzeichnet, und die Antwort „Ja“ ist ohne Vorbehalt formuliert. Vorschlag: Gegenlesart als Annahme nennen; den Befund „unter Lesart 1“ einschränken; in den Fragen beide Ergebnisse als Satz führen, oder die Antwort mit „Ja, nach der Lesart 95/08; nach 84/03 nein“ versehen. Die Behauptung „nach der Rechtsprechung“ im Bgld-Kopf streichen.

#### F3. Steiermark: Wählbarkeit setzt zusätzlich „nicht gerichtlich vom Wahlrecht ausgeschlossen“ voraus, ohne Benennung (Klasse 1, nicht verifiziert)

- **Datei und Deklaration:** `AustrianLawLean/StmkGWO/Wahlrecht.lean`, `waehlbar` (Z. 139 bis 141: `… && p.hauptwohnsitzAmStichtag && !p.gerichtlichAusgeschlossen && !schliesstWaehlbarkeitAus p.verurteilung`).
- **Wortlaut** (LST40031842, § 41 Abs 1): „Wählbar sind alle Personen, die spätestens am Wahltag das 18. Lebensjahr vollendet haben, die Staatsangehörigkeit eines Mitgliedstaates der Europäischen Union besitzen, in der Gemeinde den Hauptwohnsitz haben und von der Wählbarkeit nicht ausgeschlossen sind.“ Der Ausschluss vom Wahlrecht steht in § 23 Abs 1 (LST40024699): „Vom Wahlrecht ist ausgeschlossen, wer …“. Der Wortlaut sagt nicht, dass dieser Ausschluss auch die Wählbarkeit trifft.
- **Gegenbeispiel:** Person geboren 1. 1. 1990, österreichisch, Hauptwohnsitz, nach § 23 vom Wahlrecht ausgeschlossen, ohne Verurteilung nach § 41 Abs 2. Lean: `waehlbar = false`. Nach dem zitierten Wortlaut von § 41 Abs 1 und 2 wäre sie wählbar.
- **Kein Hinweis:** Die Annahmen (Z. 50 bis 56) und „Nicht modelliert“ (Z. 58 bis 62) nennen das nicht. Der Befund (Z. 47 bis 48) sagt nur „das Modell prüft nur, ob sie vorliegt“.
- **Nicht verifiziert:** Ob eine andere Vorschrift (etwa die NRWO) die Wählbarkeit mitnimmt, kann ich aus dem Cache nicht sagen. Das Modell sollte es entweder mit Zitat belegen oder als Lesart benennen.

### Klasse 2: Befund oder Docstring sagt etwas anderes als der Satz

#### F4. Salzburg: Befund nennt den Fristtag 18. 1. 2027 „noch rechtzeitig“, der Satz sagt „Uhrzeit offen“ (Klasse 2)

- **Datei und Deklaration:** `AustrianLawLean/SbgGWO/Wahlvorschlag.lean`, Befund (Z. 27 bis 30), Satz `einbringung_grenzen` (Z. 110 bis 118, insbesondere Z. 116: `einbringung … ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen`).
- **Befund-Wortlaut:** „Am 18. Januar 2027 eingebracht ist der Wahlvorschlag … noch rechtzeitig, am 19. Januar nicht mehr … Der Fristtag selbst ist offen.“ Der erste Satz widerspricht dem zweiten und dem Satz.
- **Wortlaut des Gesetzes** (LSB40027476, § 37 Abs 1): „… bis spätestens am 55. Tag vor dem Wahltag bis 13:00 Uhr bei der Gemeindewahlbehörde einzubringen.“
- **Gegenbeispiel:** Eingang am 18. 1. 2027 um 14:00 Uhr. Nach dem Wortlaut verspätet. Das Modell kann das nicht unterscheiden und liefert `amFristtagUhrzeitOffen` (richtig als „offen“). Die Befund-Aussage „noch rechtzeitig“ wäre hier falsch.
- Die Frage in `Fragen/Gemeindewahl.lean` (Z. 58 bis 63) sagt richtig „Offen“.
- **Vorschlag:** „Am 17. Januar eingebracht ist er rechtzeitig, am 19. Januar verspätet, am 18. Januar hängt es von der Uhrzeit ab (nicht modelliert).“

#### F5. Salzburg: Befund zum Wahlalter widerspricht sich in einem Satz (Klasse 2)

- **Datei und Deklaration:** `AustrianLawLean/SbgGWO/Wahlrecht.lean`, Befund (Z. 38 bis 40): „Wer am Tag nach dem Wahltag 16 wird, ist noch wahlberechtigt …; wer am Tag nach dem Wahltag 16 wird und dies am Wahltag ist, ist es nicht mehr.“
- Der zweite Halbsatz sagt das Gegenteil des ersten. Der Satz `wahlalter_grenze` (Z. 166 bis 171) und sein Docstring meinen „zwei Tage nach dem Wahltag“ (17. 12. 2010 → `false`). Vermutlich ein Tippfehler; im Befund sollte „zwei Tage“ stehen.

### Klasse 3: fehlendes Beispiel oder fehlende Grenze

#### F6. Verurteilungen in Monaten: Grenze „sechs Monate übersteigend“ ist nicht für Tage darstellbar (Klasse 3)

- **Datei und Deklarationen:** Sbg `Verurteilung` und `schliesstWaehlbarkeitAus` (`AustrianLawLean/SbgGWO/Wahlrecht.lean`, Z. 105 bis 121), Satz `verurteilung_grenzen` (Z. 179 bis 185, Docstring „Die Grenzen sind je Fall scharf“). Stmk ebenso (`StmkGWO/Wahlrecht.lean`, Z. 101 bis 117, Satz Z. 169 bis 174). Bgld siehe F1.
- **Wortlaut:** „… zu einer nicht bedingt nachgesehenen sechs Monate übersteigenden Freiheitsstrafe …“ (Sbg § 36 Abs 1 Z 1; Stmk § 41 Abs 2 Z 1 ebenso).
- **Lean:** `monate : Nat` in ganzen Monaten. Der Docstring „Monate sind ganze Zahlen“ steht im Modell, aber „Nicht modelliert“ nennt nur „Freiheitsstrafen unter einem Monat“.
- **Gegenbeispiel:** Unbedingte Strafe von 6 Monaten und 1 Tag. Wortlaut: „übersteigend“ also nicht wählbar. Das Modell kennt nur 6 (wählbar) oder 7 (nicht wählbar). Wer rundet, entscheidet den Fall. Der Befund „Die Grenzen sind je Fall scharf“ gilt also nur für ganze Monate.
- **Vorschlag:** In „Nicht modelliert“ aufnehmen, dass Strafen in Tagen nicht rechenbar sind und der Aufrufer nur ganze Monate in der Grenzlage angeben darf; oder die Dauer in Tagen führen.

#### F7. Salzburg: Unterschriftenzahl mit Aufrundung entscheidet die Antwort in der Frage (Klasse 3)

- **Datei und Deklarationen:** `AustrianLawLean/SbgGWO/Wahlvorschlag.lean`, `unterschriftenErforderlich` (Z. 82 bis 84: `max 10 ((einwohner + 99) / 100)`), Annahme (3) (Z. 40 bis 42), Befund (Z. 31 bis 32). Frage `salzburg_zehn_unterschriften_reichen_nicht` in `Fragen/Gemeindewahl.lean` (Z. 49 bis 54).
- **Wortlaut** (LSB40027476, § 37 Abs 2 lit b): „… eine solche Zahl von Wahlberechtigten …, die 1% der Einwohnerzahl … entspricht. Zumindest müssen aber zehn Wahlberechtigte …“.
- **Gegenbeispiel (Zahlen):** 1 001 Einwohner ergeben 10,01. Aufrunden: 11 (Modell, Frage „Nein“). Abrunden oder kaufmännisch runden: 10 (dann „Ja“). Bei 1 000 Einwohnern sind es 10 in beiden Lesarten.
- **Bewertung:** Aufrundung ist eine vertretbare Auslegung von „wenigstens“, und Annahme (3) sagt ehrlich, dass der Wortlaut es nicht ausdrücklich regelt. Die Frage jedoch gibt „Nein“ ohne Hinweis, dass die Antwort an dieser Lesart hängt. Vorschlag: Im Antwortsatz ergänzen „nach der Lesart der Aufrundung“.

#### F8. Achtzehn Jahre: Sbg und Stmk entscheiden den Tag nach dem Wahltag verschieden; kein Satz zeigt das (Klasse 3)

- **Datei und Deklarationen:** Sbg `wahlbarAlter` (`SbgGWO/Wahlrecht.lean` Z. 101 bis 103: `vollendetAmAnfang`, Satz `wahlbar_alter_grenze` Z. 173 bis 177), Stmk `wahlbarAlter` (`StmkGWO/Wahlrecht.lean` Z. 97 bis 99: `vollendetBisAblauf`, Satz Z. 164 bis 167).
- **Wortlaut:** Sbg § 36 Abs 1: „am Tag der Wahl das 18. Lebensjahr vollendet haben“. Stmk § 41 Abs 1: „spätestens am Wahltag das 18. Lebensjahr vollendet haben“.
- **Gegenbeispiel:** Geboren 16. 12. 2008, Wahltag 15. 12. 2026. Stmk: wählbar (`true`). Sbg: nicht wählbar (`false`). Das folgt aus dem jeweiligen Wortlaut und ist im Modell konsistent. Kein Satz und kein Beispiel zeigt diesen Unterschied, und die Fragen tun es auch nicht.
- **Vorschlag:** Einen Satz `wahlbar_alter_vergleich` ergänzen (Sbg `false`, Stmk `true`) und im Kopf der Sbg-Datei auf den Unterschied hinweisen.

### Klasse 4: nur Prosa

- **F9. Burgenland, Kopf (`BgldGWO/Wahlrecht.lean` Z. 6 bis 7; `BgldGWO/Wahlvorschlag.lean` Z. 6 bis 7):** „GWO Bgld, LGBl. Nr. 1992“ ist falsch. Der Cache nennt „Burgenland Gemeindewahlordnung 1992 LGBl.Nr. 54/1992“ (LBG40024267 und LBG40002783).
- **F10. Steiermark, Graz (`StmkGWO/Wahlrecht.lean` Z. 61; `StmkGWO/Wahlvorschlag.lean` Z. 41 bis 42):** „Landeshauptstadt Graz (§ 4 …)“. Die Ausnahme steht in § 1 (GF_LrStmk_20000769: „§ 1 Anwendungsbereich Dieses Gesetz gilt für alle Gemeinden der Steiermark, mit Ausnahme der Landeshauptstadt Graz.“). § 4 ist „Wahlausschreibung“. Richtig: § 1.
- **F11. Burgenland, Nicht modelliert (`BgldGWO/Wahlrecht.lean` Z. 77 bis 78):** „die Verordnung nach § 19a Abs 2“. Der Text von § 19a Abs 2 (LBG40027743) regelt Rechtsfolgen (Abs 2 erster Satz) und die Nachsicht (zweiter Satz). Von einer Verordnung ist dort keine Rede. Streichen oder richtigstellen.
- **F12. Burgenland, Nicht modelliert (`BgldGWO/Wahlvorschlag.lean` Z. 45 bis 46):** „die Stichwahl und die Verlautbarung (§ 3 Abs 4)“. § 3 Abs 4 (LBG40018466) betrifft nur die Kundmachung der Verordnung über die Wahlausschreibung durch Anschlag. Stichwahl ist in § 73 geregelt (Zitat in § 3 Abs 2 Z 3).
- **F13. Salzburg, Unterschriften (`SbgGWO/Wahlvorschlag.lean` Z. 32, Lean Z. 82):** Befund sagt „Lesart 4“, die Annahme für die Aufrundung ist Nummer (3), und der Docstring nennt „Lesart 3“. Vereinheitlichen.
- **F14. Steiermark, Gemeinderäte (`StmkGWO/Wahlrecht.lean` Z. 85):** Docstring „(Stufen mit „über“, Lesart 3)“. Annahme (3) (Z. 54 bis 55) betrifft die Einwohnerzahl als Tatsache, nicht das „über“. Die Lesart „über“ ist im Kopf nicht genannt; sie ist aber durch den Wortlaut gedeckt („über 1.000 …“).
- **F15. Salzburg, Nicht modelliert (`SbgGWO/Wahlvorschlag.lean` Z. 49 bis 50):** „§ 37 Abs 1 Satz 3“ zur Bürgermeister-Wahlbewerbung. Dieser Satz ist der vierte (LSB40027476: „Einen Wahlvorschlag für die Wahl des Bürgermeisters darf außer im Fall des § 3 Abs 3 nur eine Wählergruppe einbringen …“). Richtig: Satz 4.
- **F16. Burgenland, Lebensbereiche (`BgldGWO/Wahlrecht.lean` Z. 118, `lebensbereiche : Nat`):** Der Wert ist nach oben nicht begrenzt, obwohl der Kommentar „von vier“ sagt. Wert 5 oder 9 wird angenommen. Für den Befund ohne Folge, aber der Eingabebereich ist falsch. Entweder `Fin 5` oder einen Gerüst-Satz.
- **F17. Burgenland, § 17 Abs 2 (`BgldGWO/Wahlrecht.lean`, Nicht modelliert Z. 73 bis 79):** Der zweite Satz von § 17 Abs 2 (LBG40002783): „Dabei genügt es, daß der Ort nur bis auf weiteres zu diesem Mittelpunkt frei gewählt worden ist.“ wird weder modelliert noch genannt. Das Feld `absichtMittelpunkt : Bool` übernimmt das stillschweigend. Ergänzen oder ausdrücklich als nicht modelliert nennen.
- **F18. Burgenland, Annahme (1) (`BgldGWO/Wahlrecht.lean` Z. 66 bis 67):** „Lesart, weil das Lebensjahr nach der Rechtsprechung … vollendet ist“. Siehe F2: die Rechtsprechung ist nach `Lebensalter.lean` geteilt. Umformulieren.
- **F19. Fragen, Steiermark (`Fragen/Gemeindewahl.lean` Z. 88 bis 90):** Auf „Wie viele Mitglieder hat ihr Gemeinderat?“ beginnt die Antwort „Ja, es sind 15 Mitglieder“. Prosa-Versprecher; die Zahl stimmt (1 001 Einwohner → 15, § 3 Abs 2).
- **F20. Fragen, Salzburg (`Fragen/Gemeindewahl.lean` Z. 49 bis 52):** Die Frage lässt die Bedingung von lit b weg („nach dem Tag der Wahlausschreibung“). Die Antwort „Nein“ bleibt richtig (10 < 11), aber die Frage ist unvollständig.

---

## Geprüft ohne Fund

- **Rechnung der Fristen** (Python, `datetime`): 55 Tage vor 14. 3. 2027 = 18. 1. 2027 (Sbg). 58 Tage = 15. 1. 2027 (Bgld). 37 Tage = 5. 2. 2027 (Stmk). Die Sätze `frist_grenze` stimmen. Die Grenzen beidseitig: Sbg 17./18./19. 1.; Bgld 14./15./16. 1.; Stmk 4./5./6. 2. Alle Sätze stimmen mit `einbringung` überein.
- **Stichtag zwölf Wochen** (Bgld § 3 Abs 2 Z 2): 84 Tage vor dem Wahltag ist 20. 12. 2026 (zulässig), 83 Tage ist 21. 12. 2026 (nicht zulässig). Satz `stichtag_zwoelf_wochen` stimmt.
- **Sbg § 5 Mitgliederzahl** (9/13/17/19/21/25): Wortlaut „bis zu 800 … 9 … 801 bis zu 1.500 … 13 …“ stimmt mit den Stufen und den Grenzsätzen überein (800/801, 1500/1501, 2500/2501, 3500/3501, 5000/5001).
- **Stmk § 3 Abs 2** (9/15/21/25/31, „über“ 1 000, 3 000, 5 000, 10 000): stimmt; Grenzen 1 000/1 001, 3 000/3 001, 5 000/5 001, 10 000/10 001 sind geprüft.
- **Stmk § 42 Abs 2** (5/10/15/20, Stufen bis 1 000, 1 001 bis 3 000, 3 001 bis 5 000, über 5 000): stimmt; Grenzen geprüft.
- **Bgld § 31 Abs 3** (5/10/15/20/30 bei ≤500, 501–1000, 1001–2000, 2001–3000, >3000): stimmt; Grenzen 500/501, 1000/1001, 2000/2001, 3000/3001 geprüft.
- **Bgld § 18 Abs 1** (Ausschluss vom Wahlrecht: 12 Monate bei den Delikten der Z 1 bis 4, 61 Monate sonst): Grenzen 11/12 und 60/61 stimmen mit dem Wortlaut („mindestens einem Jahr“, „mehr als fünf Jahren“).
- **Sbg § 36 und Stmk § 41, Verurteilungen** (6/7 Monate unbedingt, 12/13 bedingt, §§ 304 ff. ab 7): stimmen mit dem Wortlaut. Ausnahme: Monate in Tagen (F6).
- **Sbg Unterschriften** (1 %, mindestens zehn): Werte für 800, 999, 1000, 1001, 1099, 1100, 1101 nachgerechnet (10, 10, 10, 11, 11, 11, 12). Die Grenzsätze stimmen mit der Aufrundung überein.
- **Wahlalter des Burgenlandes** (§ 16 Abs 1 „am Wahltag … vollendet“, Vollendung am Geburtstag): Der Unterschied zu Sbg von einem Tag ist im Modell richtig gezogen, sofern man 95/08 folgt. Zur Konsistenz siehe F2.
- **Bgld Wohnsitz (Frage 3 der Aufgabe):** Die Lesart, dass § 17 Abs 3 („jedenfalls dann nicht als begründet … nicht gemeldet“) den Hauptwohnsitz nach Abs 1 („jedenfalls begründet“) überwiegt, ist im Kopf als Lesart (2) benannt und vertretbar: Abs 3 ist der speziellere Ausschluss. Der Fall „Hauptwohnsitz und nicht gemeldet“ ist im Modell nicht wahlberechtigt. Das ist eine Lesart, kein Fehler. Die Zahl von zwei der vier Lebensbereiche (§ 17 Abs 2) stimmt mit dem Satz `wohnsitz_mittelpunkt`.
- **Bgld EU-Wählerevidenz bei der Wählbarkeit:** Der Satz „Für Angehörige eines Mitgliedstaates … gilt die Wahlberechtigung nur, sofern …“ steht im Wortlaut von § 19 Abs 1 Satz 2 selbst (LBG40024269). Das Modell übernimmt ihn also für `waehlbar` zu Recht; kein Fund.
- **Bgld § 19 Abs 3** (Erklärung der Bewerber aus anderen EU-Staaten) ist im Kopf als nicht modelliert genannt. Kein Fund.
- **Stmk § 41 Abs 1, Staatsangehörigkeit:** Die EU-Staatsangehörigkeit schließt die österreichische ein. `staatsbuergerOderEu` ist richtig.
- **Amendment-Angaben in den Köpfen:** Sbg „LGBl. Nr. 70/2024“ und Stmk „LGBl. Nr. 68/2025“ stehen in den Gesamtfassungen; kein Fund.
- **Zitate in den Köpfen:** Die Wortlaut-Zitate von Sbg §§ 5, 19, 21, 36, 37; Stmk §§ 3, 22, 23, 41, 42; Bgld §§ 16, 17, 18, 19, 19a, 3, 31 stimmen mit `.ris-cache/` überein (bis auf die Kopfzeile in F9). Die Dokumentnummern stimmen mit den Cache-Dateinamen überein.
- **Keine Lean-Beweise nachgelaufen:** Die Sätze, die `decide` oder `decide +kernel` verwenden, sind hier nicht ausgeführt. Ich habe nur die Werte gegen die Aussagen gerechnet.

---

## Zusammenfassung

Klasse 1: 3 Befunde (F1 Bgld bedingte Verurteilung nicht modelliert; F2 Wahlalter-Gegenlesart 84/03 verschwiegen, nicht aus dem Cache verifizierbar; F3 Stmk Wählbarkeit durch Wahlrecht-Ausschluss, nicht verifiziert).
Klasse 2: 2 Befunde (F4 Sbg Befund „rechtzeitig“ am Fristtag; F5 Sbg Befund widerspricht sich zum Wahlalter).
Klasse 3: 3 Befunde (F6 Monate in ganzen Zahlen; F7 Sbg Aufrundung entscheidet die Frage; F8 Sbg/Stmk Achtzehn-Jahre-Unterschied ohne Satz).
Klasse 4: 12 Befunde (F9 bis F20).

---

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 Bgld Verurteilung nicht vollständig | `Verurteilung` um `bedingt` (§ 19a Z 2) und `stgb304bis307b` (§ 19a Z 3) erweitert; `wahlbarkeitAusVerurteilung` deckt Z 1 bis 3 ab; Satz `wahlbarkeit_grenze` um die Grenzen 12/13 und 6/7 erweitert. Für § 18 gelten die neuen Konstruktoren nicht (`false`), in Nicht modelliert genannt. |
| F2 Wahlalter Sbg/Stmk, Gegenlesart 84/03/0354 | Ergebnis bleibt bei 95/08/0240 (Lesart 1), aber die Gegenlesart steht jetzt in Annahme (1) von Sbg und Bgld; Befund bei Bgld ohne „nach der Rechtsprechung“. Die Fragen sagen „Ja, nach der Lesart …; nach der Gegenlesart nein“. Im RIS nicht verifiziert, bleibt offen. |
| F3 Stmk Wählbarkeit und Wahlrechtsausschluss | Annahme (5) benennt den Schluss als Lesart und sagt, dass der Wortlaut von § 41 Abs 1 ihn nicht belegt. |
| F4 Sbg Befund zum 18. Januar | Befund korrigiert: 17. Januar rechtzeitig, 18. Januar von der Uhrzeit abhängig, 19. Januar verspätet. |
| F5 Sbg Befund zum Wahlalter | Widerspruch beseitigt: „wer zwei Tage nach dem Wahltag 16 wird, ist es nicht mehr“. |
| F6 Monate statt Tage | In Nicht modelliert (Sbg und Stmk): Strafen in Tagen nicht darstellbar, die Grenzen gelten nur für ganze Monate. |
| F7 Aufrundung in der Frage | Antwort nennt die Lesart der Aufrundung ausdrücklich. |
| F8 Achtzehn-Jahre-Unterschied | Satz `wahlbar_alter_vergleich` in `Fragen/Gemeindewahl` (Stmk wahr, Sbg und Bgld falsch). |
| F9 Bgld Kopf | Kopfzeile nach `.ris-cache/LBG40024267.txt`: LGBl.Nr. 54/1992, geändert durch LGBl.Nr. 92/2021. |
| F10 Stmk Graz | Ausnahme jetzt mit § 1 und § 4 Abs 1 zitiert (beide Stellen im Cache bestätigt). |
| F11 Bgld „Verordnung nach § 19a Abs 2“ | Gestrichen; genannt ist jetzt die Wirkung der Nachsicht nach § 19a Abs 2 Satz 2. |
| F12 Bgld Stichwahl | Umformuliert: Stichwahl (§ 73), Verlautbarung durch Anschlag (§ 3 Abs 4). |
| F13 Sbg „Lesart 4“ | Vereinheitlicht auf Annahme (3). |
| F14 Stmk „Lesart 3“ | Docstring ohne Lesart-Verweis (Wortlaut „über“). |
| F15 Sbg § 37 Abs 1 Satz 3 | Korrigiert: Satz 4. |
| F16 Bgld Lebensbereiche | `lebensbereiche : Fin 5` (vier Bereiche plus Null). |
| F17 Bgld § 17 Abs 2 Satz 2 | In Nicht modelliert genannt. |
| F18 Bgld Annahme (1) | Umformuliert, Rechtsprechung als geteilt benannt. |
| F19 Fragen Stmk | Frage als Ja-oder-Nein-Frage formuliert. |
| F20 Fragen Sbg | Frage nennt die Bedingung „nach der Wahlausschreibung“. |
| F10 (Zusatz) Stmk § 4 | Der Reviewer hielt § 4 für falsch; der Cache zeigt, dass § 4 Abs 1 die Ausnahme ebenfalls nennt. Beide Stellen zitiert. |
