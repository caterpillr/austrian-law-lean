# Review (nur Lean-Aussagen und Prosa): BBG Behindertenpass

Geprüft: `AustrianLawLean/BBG/Einschaetzung.lean`, `BBG/Behindertenpass.lean`, `BBG/Zusatzeintragungen.lean`, `BBG/Verfahren.lean`,
`Fragen/Behindertenpass.lean`, `Faelle/Behindertenpass.lean`. Das Recht selbst wurde nicht geprüft.

Allgemein: Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.*`, `implemented_by` gefunden. `verify/kernlogik.py` meldet 0 harte Verstöße
(die eine Warnung betrifft `KMG/Prospektverfahren`). Keine Bool-Voreinstellungen in den neuen Strukturen. Alle Hypothesen der Sätze sind erfüllbar
(Gegenbeispiele bzw. Beispiele vorhanden). Alle Ausgänge von `Ergebnis`, `Befristung`, `Antragsergebnis` und der drei `Wertung`-Ausgänge von
`mindestensFuenfzig` werden von Beispielen erreicht.

## Funde

1. **Klasse 2.** `Einschaetzung.lean`, Kopf `## Befunde` (1. Punkt) und `festgestellt_ab_fuenfzig`. Die Rundung `festgestellterGrad` ist mit
   `mindestensFuenfzig`/`gesamtgrad` nicht verbunden: Beide rechnen mit `hoechster werte` ohne Rundung. Der Befund „erreicht eine Einschätzung genau
   dann die Schwelle, wenn der rohe Wert mindestens 45 vH ist“ gilt daher nur für `festgestellterGrad`, nicht für die Schwellenprüfung des Moduls.
   Vorschlag: Im Befund sagen, dass `werte` schon festgestellte Zehnersätze sind, oder einen Satz `mindestensFuenfzig` über
   `festgestellterGrad`-Eingaben ergänzen.

2. **Klasse 2.** `Einschaetzung.lean`, `gesamtgrad_nie_unter_hoechstem`, `gesamtgrad_hoechstens_hundert`, `hoechster_genuegt`,
   `einzelwert_unter_fuenfzig`. Alle folgen unmittelbar aus den Definitionen (`min 100 (…+e)`, `if`-Zweige), tragen aber „Satz“ bzw. „Lesart“
   ohne den Vermerk „Ausgewiesen“. Der Befund „Der Gesamtgrad ist nie kleiner als der höchste Einzelwert“ lässt außerdem die Voraussetzung
   `hoechster werte ≤ 100` des Satzes weg (bei Werten über 100 stimmt es nicht). Vorschlag: „Ausgewiesen: folgt aus der Definition“ in die Docstrings;
   im Befund die Voraussetzung nennen.

3. **Klasse 2.** `Einschaetzung.lean`, Befund „zahl_verfeinert“ („jede zahlenmäßige Erhöhung verfeinert das offene Ergebnis“). Der Satz
   verlangt `2 ≤ werte.length ∨ e = 0`; eine Erhöhung `e ≠ 0` bei höchstens einem Wert ist nicht erfasst (und wäre rechtlich unzulässig). Vorschlag:
   Voraussetzung im Befund nennen.

4. **Klasse 2.** `Behindertenpass.lean`, `abs1_braucht_fuenfzig`, `geldleistung_allein_genuegt_nicht`, `fuenfzig_ohne_grundlage`, `abs1_monoton_im_grad`,
   `abs1_vorrang`, `ausserhalb_abs1_entscheidet_abs2`, `beguenstigt_hat_anspruch`. Reine Definitionsfolgen (Ausrollen von `kreisAbs1`/`pruefe`), im Kopf
   als Befunde verkauft, ohne „Ausgewiesen“ (während `kein_altersausschluss`, `jede_erledigung_bescheid`, `neuer_pass_beispiele` es tragen). Vorschlag:
   einheitlich kennzeichnen; im Kopf das Gewicht auf die Judikatur-Anbindung (VwGH 2007/11/0228) legen, nicht auf den Satz.

5. **Klasse 2.** `Behindertenpass.lean`, `kein_altersausschluss`. Die Aussage „Das Alter schließt nicht aus“ wird nicht gezeigt: `Antragsteller` hat kein
   Altersfeld, „Alterspensionistin“ steckt nur in der Prosa; der Satz ist ein weiteres Beispiel mit 80 vH und Pflegegeld. Vorschlag: als Beispiel
   benennen, den Titel streichen, oder die Aussage als „das Modell kennt kein Alter“ formulieren.

6. **Klasse 2.** `Behindertenpass.lean`, `befristung_nur_wenn_aenderung_moeglich` und Befund „Befristung ist eine Ermächtigung, keine Pflicht“. Der
   Name verspricht „darf nur befristet werden, wenn Änderung zu erwarten“; bewiesen ist nur die Tabelle dreier Funktionswerte von `befristung`
   (eine Bijektion). Dass die Behörde nicht befristen darf, steht allein im Konstruktornamen. Vorschlag: umbenennen (`befristung_tabelle`) oder
   Satz „`befristung w = .unbefristet ↔ w = .nein`“ ergänzen.

7. **Klasse 2.** `Behindertenpass.lean`, `jede_erledigung_bescheid`. Die Prosa verspricht „Jede Erledigung hat die Wirkung eines Bescheids“, bewiesen ist
   die Disjunktion `eigenerBescheid e = true ∨ e = .stattgegeben`; Bescheidcharakter des Passes ist nirgends modelliert. Vorschlag: Docstring auf
   „jede Erledigung außer dem Stattgeben hat einen eigenen Bescheid“ kürzen.

8. **Klasse 3.** `Behindertenpass.lean`, `Pass.gueltigAm`/`abgelaufen_ungueltig` (Kopf: „Ein abgelaufener Pass gilt nicht mehr“). Nur die Befristungsgrenze
   hat Beidseitigkeits-Beispiele; für `eingezogen`, `mangelAbs44` und „vor dem Ausstellungstag“ (`Datum.le p.ausgestellt d`) gibt es keine Beispiele.
   Vorschlag: je ein Beispiel pro Zweig.

9. **Klasse 2.** `Zusatzeintragungen.lean`, `begleitperson` und `Begleitlage`. Der Wortlaut „bis zum vollendeten 6.“ (`dauerndUeberwacht`) und „ab dem
   vollendeten 6.“ (`staendigeHilfe`) überschneiden sich im Docstring der Felder; das Modell nimmt `alterJahre < 6` für die Überwachung an. Nur
   „abschließend“ ist als Lesart gekennzeichnet, die Altersgrenze nicht (anders als bei `kinderschwelle`). Vorschlag: Grenzlesart im Docstring von `begleitperson`
   und im Befund ausdrücklich als Lesart markieren.

10. **Klasse 2.** `Zusatzeintragungen.lean`, Befund „Unzumutbarkeit: Aufzählung genügt“ (`liste_genuegt`). Der Satz deckt nur die „erhebliche
    Einschränkung“; der Fall `sehenTaubblind = true` ab 36 Monaten (auch im Befund versprochen: „aufgezählter Fall“) ist nur durch das Beispiel `blind_36_monate`
    (mit `dauerhaft = .ja`) belegt, nicht allgemein. Vorschlag: zweiten Satz `liste_genuegt_sehen` ergänzen.

11. **Klasse 2.** `Zusatzeintragungen.lean`, `nicht_dauerhaft_nie`, `aufzaehlung_demonstrativ`, `kleinkind_nicht_ausgeschlossen`. Als „Rechtsprechungssatz“
    bezeichnet, aber Folgen der Definition `unzumutbarW`, in der die Rechtsprechung schon kodiert ist (anders als in `Verfahren.lean`, wo „Ausgewiesen: Die
    Rechtsprechung steht in der Definition“ steht). Ebenso `diaet_ab_zwanzig`, `fahrpreis_nur_im_kreis`, `parkausweis_oder_abliefern`
    (dieser ist gekennzeichnet). Vorschlag: gleicher Vermerk wie in `Verfahren.lean`.

12. **Klasse 2 (AGENTS 3.2, stille Projektion).** `Zusatzeintragungen.lean`, `parkausweis`, `abzuliefern` (Eingabe `eintragungZ3 : Bool`) und
    `Faelle/Behindertenpass.lean`, `auer_parkausweis`. `unzumutbar` liefert `Wertung`, `parkausweis` verlangt `Bool`; die Brücke fehlt, der Fall setzt
    `parkausweis true true` von Hand ein (und `eintragungBehindertenpass := true` im VersStG-Modell). Die Prosa „damit steht ihr ein Parkausweis zu“ wird so
    nicht aus `unzumutbar … = .ja` abgeleitet, und ein Aufrufer muss `.offen` selbst auf `Bool` pressen. Vorschlag: `parkausweis` auf
    `Wertung` umstellen (`Wertung.und (Wertung.ofBool passGueltig) eintragungZ3`) oder eine Brücke
    `unzumutbarFeststehend`/`…Festgestellt` einführen und den Fall damit rechnen.

13. **Klasse 2.** `Verfahren.lean`, Befund „Die Beschwerdefrist des BBG ist nie kürzer“: „die sechs Wochen enden am gleichen Wochentag zwei Wochen später, verschoben
    nach § 33 Abs 2“ ist als Allsatz formuliert, belegt aber nur durch ein Beispiel (`beschwerde_beispiel`); bewiesen ist nur `bbg_frist_nie_kuerzer`.
    Ebenso „ist mit dem Rechtssatz nicht vereinbar (`fruehe_lesart_weicht_ab`)“: Der Satz zeigt nur den Unterschied zweier Funktionen, die
    Unvereinbarkeit liegt in der Definition von `neuerungenZulaessig`. Vorschlag: Formulierung abschwächen.

14. **Klasse 3.** `Zusatzeintragungen.lean`, `kreis48`: Die Zweige § 48 Z 3 (`versehrtenrente`) und Z 4 (`versorgungsleistung`) sowie der Zweig
    „Pflegegeld unter 70 vH“ haben keine Grenzbeispiele (69/70 vH nur für `beguenstigt` und die Lückenlage); Z 1 mit `selbsterhaltungsunfaehig = false`
    und 69 vH ebenfalls nicht. Vorschlag: je ein Beispiel 69/70.

15. **Klasse 3.** `Zusatzeintragungen.lean`, `begleitperson`: Kein Beispiel erreicht `.offen` (Beispiel 5 hat offene Eingaben, aber Ergebnis `.ja`), und der
    Zweig `eintragungRollstuhl = true` kommt nirgends vor. Außerdem fehlen `Monoton`-/`Exakt`-Satz (Eingabe-Wertungen `staendigeHilfe`, `dauerndUeberwacht`) für das
    Wertung-Ergebnis. Vorschlag: Beispiele `.offen` (Alter 7, `staendigeHilfe := .offen`) und Rollstuhl; Monotonie-Satz.

16. **Klasse 3.** `Behindertenpass.lean`, `einzuziehen` (`Ergebnis → Wertung`) und `neuerPassNach44`: Kein `Monoton`-Satz bezüglich der
    `Verfeinerbar`-Instanz von `Ergebnis` (AGENTS 3.2, Schnittstelle); `einziehung_beispiel` erreicht `.ausstellenAbs2` nicht. Vorschlag: Satz
    `einzuziehen_monoton` (`Verfeinerbar.Verfeinert`) und ein Beispiel mit `.ja`-Ermächtigung.

17. **Klasse 3.** `Verfahren.lean`, `anzeigefristEnde`: nur ein Beispiel, und dieses mit Verschiebung (Neujahr). Ein Beispiel ohne Verschiebung (Ende an einem Werktag)
    fehlt, ebenso eine Aussage zu `beschwerdefristEnde` ohne Feiertage.

18. **Klasse 3.** `Zusatzeintragungen.lean`, `diaet_grenze`: Die untere Seite der 20-vH-Grenze (19 vH) ist nur für `tbcZuckerZoeliakieAids` belegt, nicht für
    `galleLeberNiere` und `abschnitt07_09_13`.

19. **Klasse 4.** `Fragen/Behindertenpass.lean`, `frage_beschwerdefrist`: Die Frage nennt „bis 4. Jänner 2027“ als allgemeine Frist; die Antwort-Aussage im Theorem
    beweist nur 15. Jänner, nicht den 4. Jänner (steht in `beschwerde_beispiel`). Vorschlag: Konjunkt
    `VwGVG.Beschwerde.beschwerdefristEnde … = tagNr 2027 1 4` ergänzen. Außerdem sind es sieben Fragen statt der „2–4“ je Paket; unkritisch.

20. **Klasse 4.** `Faelle/Behindertenpass.lean`, `auer_pass`: Der Grad 50 ist von Hand eingesetzt statt aus `gesamtgrad`/`auer_grad`
    abgeleitet; Verbindung nur in der Prosa. Vorschlag: `gesamtgrad [40, 30] 10` im Satz verwenden.

21. **Klasse 4.** `Faelle/Behindertenpass.lean`, `auer_sperrfrist`: Der Docstring spricht vom Rechtskraft-Tag 15. Jänner 2027 als Eingabe, obwohl die Rechtskraft
    erst mit dem Ablauf dieses Tages eintritt; die Eingabe ist ausdrücklich Lesart, im Kopf aber „ab dem Eintritt der Rechtskraft … 15. Jänner“ gleichgesetzt. Vorschlag: im Kopf
    „Ablauf der Beschwerdefrist“ als Eingabetag nennen.

## Zählung

Klasse 1: 0, Klasse 2: 12 (Funde 1 bis 7 und 9 bis 13), Klasse 3: 6 (Funde 8 und 14 bis 18), Klasse 4: 3 (Funde 19 bis 21).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Einschaetzung.lean`: Kopf `## Befunde` (45 vH betrifft nur `festgestellterGrad`; `werte` und `erhoehung` sind schon festgestellte Zehnersätze nach § 2 Abs 3 Satz 1 ESV), Docstrings von `gesamtgrad`, `mindestensFuenfzig`, `zahl_verfeinert`; neues Beispiel (Kette `festgestellterGrad 45 = 50`, dann `mindestensFuenfzig [50] w = .ja`, auch 44 vH) nach `mindestensFuenfzig_monoton_exakt`. Definitionen unverändert. |
| 2 | `festgestellt_zehner`, `festgestellt_fix`, `festgestellt_abstand`, `festgestellt_ab_fuenfzig`, `festgestellt_monoton`, `gesamtgrad_nie_unter_hoechstem`, `gesamtgrad_hoechstens_hundert`, `hoechster_genuegt`, `einzelwert_unter_fuenfzig`, `zahl_verfeinert` tragen „Ausgewiesen (folgt aus der Definition)“; Befund nennt die Voraussetzung `hoechster werte ≤ 100`; Gewicht im Kopf auf § 3 Abs 2 Satz 1 („auszugehen“) gelegt. |
| 3 | Befund zu `zahl_verfeinert` nennt die Voraussetzung (mindestens zwei Einzelwerte oder keine Erhöhung); Docstring ebenso. |
| 4 | `Behindertenpass.lean`: `abs1_braucht_fuenfzig`, `geldleistung_allein_genuegt_nicht`, `fuenfzig_ohne_grundlage`, `abs1_monoton_im_grad`, `abs1_vorrang`, `ausserhalb_abs1_entscheidet_abs2`, `beguenstigt_hat_anspruch` als ausgewiesen gekennzeichnet; Kopf-Befund legt das Gewicht auf Wortlaut und VwGH 2007/11/0228. `geldleistung_allein_genuegt_nicht` bleibt kein Rechtsprechungssatz, weil der Rechtssatz hier nur den Wortlaut bestätigt (geprüft). |
| 5 | `kein_altersausschluss` umbenannt in `alterspensionistin_beispiel`, als Beispiel gekennzeichnet („das Modell kennt kein Alter für § 40“); Rechtssatz VwGH 93/09/0377 betrifft den Nachweis nach § 41 Abs 1 BBG und die Nichtzugehörigkeit nach § 2 und § 14 Abs 2 BEinstG, die Übertragung auf § 40 ist als Analogie gekennzeichnet (Kopf und Docstring). |
| 6 | `befristung_nur_wenn_aenderung_moeglich` bleibt, als ausgewiesen gekennzeichnet; neu `befristung_unbefristet_iff` (`befristung w = .unbefristet ↔ w = .nein`) mit Beweis. |
| 7 | Docstring von `jede_erledigung_bescheid` auf „jede Erledigung außer dem Stattgeben ergeht als eigener Bescheid; dem Pass selbst kommt Bescheidcharakter zu (§ 45 Abs 2 Satz 2, nicht modelliert)“ gekürzt. |
| 8 | Neuer Satz `gueltigAm_zweige` (Tag vor der Ausstellung, Ausstellungstag, eingezogen, Mangel nach § 44 Abs 1). Docstring von `gueltigAm`: Felder sind der Stand am Tag `d` (Lesart Stichtagsbetrachtung); Ra 2020/11/0190 wörtlich als Aussage über die Rechtskraftwirkung des Grades, das Modell wendet sie an. |
| 9 | `Zusatzeintragungen.lean`: Altersgrenze 6. Lebensjahr in `begleitperson`, den Feldern von `Begleitlage`, `begleitperson_altersgrenze` und im Befund als Lesart gekennzeichnet. |
| 10 | Neu `liste_genuegt_sehen` (ab 36 Monaten, `dauerhaft = .ja`, `sehenTaubblind = true` ergibt `.ja` bei beliebigen übrigen Wertungen) mit Beispiel (600 Monate, übrige Wertungen `.nein`). |
| 11 | `nicht_dauerhaft_nie`, `aufzaehlung_demonstrativ`, `kleinkind_nicht_ausgeschlossen`, `liste_genuegt`, `diaet_ab_zwanzig`, `fahrpreis_nur_im_kreis`, `fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr` als ausgewiesen gekennzeichnet; „Rechtsprechungssatz“ bei `nicht_dauerhaft_nie` und `aufzaehlung_demonstrativ` entfernt (Wortlaut „dauerhafter“ und „insbesondere“, bestätigt durch VwGH Ra 2017/11/0008 und Ra 2016/11/0018). |
| 12 | `parkausweis`, `abzuliefern` bleiben auf `Bool`; Docstrings: `eintragungZ3` ist die Tatsache, dass der Pass die Eintragung trägt (die Behörde hat `unzumutbar` zuvor entschieden), nicht die Wertung. Befund „genau dann“ ersetzt durch: § 3 Abs 1 der Verordnung ordnet den Parkausweis an („ist ihm/ihr ein Parkausweis auszustellen“); „keiner ohne“ ist Lesart auf Grundlage von § 43 Abs 1a BBG; § 29b StVO nicht modelliert. `Faelle/Behindertenpass.lean`: Prosa und Docstring von `auer_parkausweis` (die Behörde entscheidet auf das zweite Gutachten, was der Fall annimmt). |
| 13 | `Verfahren.lean`: Befund zur Beschwerdefrist nur noch als Beispiel (`beschwerde_beispiel`); `fruehe_lesart_weicht_ab` als „zeigt, dass sich die beiden Funktionen unterscheiden“, die Unvereinbarkeit mit dem Rechtssatz liegt in der Definition `neuerungenZulaessig`. |
| 14 | Neu `kreis48_grenzen`: 69/70 vH für Z 3 und Z 4, Z 1 ohne Selbsterhaltungsunfähigkeit, Pflegegeld unter 70 vH (auch 0 vH). |
| 15 | Neu `begleitperson_offen_rollstuhl` (Alter 7 mit `staendigeHilfe := .offen`, Alter 5 mit `dauerndUeberwacht := .offen`, Rollstuhl) und `begleitperson_monoton` (Monotonie im Paar der Wertungen, einfach beweisbar). Ein Exaktheitssatz wurde nicht ergänzt (es gibt keine `Verfeinerbar`-Instanz für `Begleitlage`; über das Wertungspaar wäre er möglich, wurde aber nicht verlangt). |
| 16 | `einziehung_beispiel` erreicht `.ausstellenAbs2`; neu `einzuziehen_monoton` (`Monoton einzuziehen` mit der `Verfeinerbar`-Instanz von `Ergebnis`). |
| 17 | Neu `anzeige_ohne_verschiebung` (Änderung Montag, 2. März 2026: Anzeigefrist endet 30. März 2026, Beschwerdefrist 13. April 2026, beide ohne Verschiebung). |
| 18 | `diaet_grenze`: 19 vH auch für `stoffwechselGleichgehalten`, `galleLeberNiere`, `abschnitt07_09_13`. |
| 19 | `Fragen/Behindertenpass.lean`: `frage_beschwerdefrist` mit Konjunkt für die allgemeine Frist (4. Jänner 2027, `VwGVG.Beschwerde.beschwerdefristEnde`); Antwort mit dem Vorbehalt aus VfGH G225/2021 (Erwiderung auf ein vom BVwG eingeholtes Gutachten); `neuerungenZulaessig` und `## Rechtsprechung` in `Verfahren.lean` ergänzt (VfGH G225/2021, `ECLI:AT:VFGH:2021:G225.2021`, VfSlg. 20.515/2021). Die Zahl der Fragen bleibt unverändert. |
| 20 | `auer_pass` verwendet `gesamtgrad [40, 30] 10` statt der Zahl 50 und enthält den Konjunkt `gesamtgrad [40, 30] 10 = 50`. |
| 21 | Fall und `auer_sperrfrist`: Die zweite Rechnung zählt ab dem Tag, an dem die Beschwerdefrist abläuft (15. Jänner 2027); die Rechtskraft tritt mit dem Ende dieses Tages ein. |
