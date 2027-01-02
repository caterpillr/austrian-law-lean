# Review (unabhängig): BgldGSG, StmkGSDG, TirLSRGO, TirGSDGDV, Fragen/GemeindearztLSR

Geltungsbeginn/Fassung: Bgld 1.1.2014, Stmk 7.8.2003, Tir-DV 1.1.1953 und §4-Stand 21.12.2024 halten; Tir-LSR-GO nur teilweise (Befund 9).

## Klasse 1 (falsche Antwort in einem realen Fall)

1. `StmkGSDG` `paragraphen1bis4GeltenFuerGemeinde`, Annahme „Übergang“: §6(1) „... nicht ein Distriktsarzt ... bestellt und im Aktivstand tätig ist“ nennt keinen Stichtag. Modell, Docstring und Annahme fragen den Tag des Inkrafttretens ab. Fall: Distriktsarzt 2003 aktiv, 2012 ausgeschieden; Eingabe true, Ergebnis „§§ 1–4 gelten nicht“, richtig: sie gelten. Auch „insoweit“ (teilweise) fehlt.
2. `BgldGSG` `paragraphen1bis3GeltenFuerGemeinde`, Befund „Übergang“: §4(1) „im Zeitpunkt des Inkrafttretens ... bestellt und im Aktivstand tätig ist“. Die Befreiung reicht nur „insoweit“ und solange der Altarzt tätig ist (vgl. §4(3): Auflösung mit Ausscheiden). Das Modell macht sie dauerhaft („Hat am 1. Jänner 2014 ... gewirkt, gelten §§ 1 bis 3 nicht“). Fall: Kreisarzt 2020 ausgeschieden. Mindestens offene Lesart.
3. `StmkGSDG` §1: „für alle Gemeinden außer der Stadt Graz“. Weder modelliert noch unter „Nicht modelliert“; Modultabelle nennt §1. Fall Graz: `paragraphen1bis4GeltenFuerGemeinde false = true`.
4. `TirLSRGO` `beschluss`: §6(1) verlangt, dass ein befangenes Mitglied sich „der Beratung und Abstimmung ... zu enthalten“ und den Saal zu verlassen hat. Das Modell erzwingt `ja + nein = anwesend`. Fall: 8 anwesend, 1 befangen, 4:3: `.unmoeglich`, richtig wäre angenommen (ob Befangene zur Beschlussfähigkeit zählen, ist offen). §6 steht nur als „keine Zahl“ unter Nicht modelliert.
5. `TirGSDGDV` `sargRegel`: §5(1) „Für den Transport der für das Anatomische Institut ... bestimmten Leichen genügt ein gut verschließbarer Metalleinsatzkoffer“. Ausnahme fehlt: `sargRegel 10 true true` und `sargRegel 30 true true` geben auch für diese Leichen eine Holzsargregel, bei 30 h „Blech Pflicht“. Befund „In allen anderen Fällen ... Pflicht“ ist falsch.
6. `TirGSDGDV` `wiederbelegung`, `gruftOeffnenErlaubt`: am Jahrestag schon abgelaufen. Nach §902 Abs 2 ABGB / §32 Abs 2 AVG endet eine Jahresfrist erst mit Ablauf des Jahrestags. Fall: Beisetzung 15.3.2010, heute 15.3.2020, Sarg 100 cm: Modell `.ruhefristAbgelaufen`, richtig noch „vor Ablauf“ (ebenso 1.6.2040 Metallsarg). Die Lesart steht im Kopf, aber ohne Beleg und ohne Gegenlesart, und Beispiele legen den Grenztag fest.

## Klasse 2 (Prosa überzieht, Ausnahme oder Voraussetzung fehlt)

7. `site/beitraege/befunde/APneu.md` (neue Zeile): „in drei Ländern. Der Gemeindearzt braucht einen Vertrag mit vier Inhalten und die Schriftform.“ Schriftform verlangt nur Bgld §2(3); Stmk §3(4) nicht; in Bgld ist bei eigenen Bediensteten (§2(2)) kein Vertrag nötig. Beim Umlauf fehlt „darunter der Vorsitzende oder sein Stellvertreter“.
8. Kopf `BgldGSG` („die Funktionen, die sie verwenden, geben davor `none`“), `StmkGSDG` („davor gibt die Funktion `none`“), `TirLSRGO` („die Funktionen zu § 4 geben dafür `none`“): `pflichtenAbs3Erfuellt`, `geeigneterGemeindearzt`, `vertreterVertragErfuellt`, `vertragVollstaendig`, `pflichtSitzungenErfuellt` haben kein Datum; nur die Hilfsfunktion `fassung2025Gilt` gibt `none`, keine ruft sie auf.
9. `TirLSRGO` `geltungsbeginn`: Docstring „der Tag der Kundmachung, 20. April 2018“. §9(1): „mit dem Ablauf des Tages der Kundmachung“; der 20.4. (RIS) ist der Tag des Inkrafttretens, nicht der Kundmachung.
10. `StmkGSDG` `fassung2025Gilt`: Docstring „§ 3 Abs 4 lit b und § 6a (§ 7a)“. §7a nennt nur §3 Abs 4 lit b.
11. `StmkGSDG` `kostenersatz`: §6(4) Satz 3 (Distriktsarzt nicht für das ganze Gemeindegebiet: „bei der Einwohnerzahl angemessen zu berücksichtigen“) fehlt in Annahmen und „Nicht modelliert“.
12. `TirLSRGO` `umlaufGueltig`: §4(8) Satz 1 „In dringenden Angelegenheiten“ ist Voraussetzung, weder Eingabe noch Annahme.
13. `TirGSDGDV` `gruftOeffnenErlaubt`: „nicht vor Ablauf“ ist nur eine notwendige Bedingung; Name und `true` sagen „erlaubt“ (anders als `…NichtAusgeschlossen`).
14. `TirGSDGDV` `aschenBeisetzungZulaessig`: „zulässig“, obwohl das Gesetz (20000193) mehr verlangt: §47(3) biologisch abbaubare Urne im Erdgrab, §41a Bewilligung außerhalb des Friedhofs. Nicht als Annahme genannt.
15. `TirGSDGDV` `sargRegel` `.holzOhneBlechGenuegt`: lit a sagt „kann ... als entsprechend angesehen werden“ (Behörde bei der Bewilligung). „Genügt“ im Namen überzieht; der Befund sagt richtig „kann“.
16. `Fragen` `frage_bgld_fassung`: Frage „Gilt die Fassung von 2025 auch für ... 2020?“, Antwort „Das ist offen“. Die Antwort ist Nein (§6(2)); offen ist nur, was die alte Fassung sagte.

## Klasse 3 (Stil)

17. `Fragen` `frage_tirol_grabtiefe`: „Wie tief ...?“ Antwort „Ja.“; `frage_stmk_volkszaehlung`: „Ab wann ...?“ Antwort „Nein, ...“.
18. `TirGSDGDV` Kopf: „Sarglänge“ (gemeint Sargtiefe); der Satz „Erfüllt ist das nicht, was die Exhumierung erlaubt ...“ ist unverständlich; Befund „Der Grabtiefe gilt der Mindestwert“.

Wortlautzitate in „…“ (Stichprobe per Lesen gegen die Texte): keine Abweichung gefunden.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| StmkGSDG `paragraphen1bis4GeltenFuerGemeinde`: Zeitpunkt des Übergangs nicht im Wortlaut | Docstring: Lesart Inkrafttreten, als Annahme offen markiert |
| BgldGSG `paragraphen1bis3GeltenFuerGemeinde`: „insoweit“ | Docstring: Reichweite offen, Schalter je Gemeinde als Lesart |
| StmkGSDG § 1 (außer Graz) nicht genannt | Unter „Nicht modelliert“ aufgenommen |
| TirLSRGO `beschluss`: befangenes Mitglied | Docstring: Aufrufer zählt Befangene nicht; sonst `unmoeglich` |
| TirGSDGDV `sargRegel`: § 5 Anatomisches Institut | Bleibt ausdrücklich nicht modelliert (Prüfblatt Tabelle 1) |
| TirGSDGDV Ruhefrist und Gruft: Frist am Jahrestag | Geändert: Frist endet mit dem Ablauf des Jahrestags (Lesart nach § 902 ABGB sinngemäß); Beispiele angepasst |
| Befund „Schriftform in drei Ländern“ | Korrigiert: Schriftform nur im Burgenland |
| Stmk-Docstring § 7a für § 6a | Korrigiert |
| Stmk § 6 Abs 4 Satz 3, Tir Dringlichkeit § 4 Abs 8 | Unter „Nicht modelliert“ bzw. Annahmen |
| Kopf „Fassung“ mit Datum nur bei Datum-Funktionen | Kopf präzisiert (Bgld, Stmk) |
| BgldGSG „frage_bgld_fassung“ „offen“ statt „nein“ | Nicht geändert: die frühere Fassung ist nicht gelesen, daher offen |
