# Review: L-VBG Salzburg (Aufnahme, Dienstpflichten, Leistungsfeststellung, Zulagen), 31. 12. 2026

Klassen: 1 falsches Ergebnis, 2 irreführend oder zu stark, 3 Lücke, 4 Prosa. Geprüft gegen den lokalen Text, ohne Build und ohne RIS-Abruf.

Grenztage: Vorab aus dem Wortlaut bestimmt (31. 10. 2026; 7./8. 3. 2027; 28. 2./1. 3. 2027 bei Alter, Untersuchung, Wirkung, 36 Monaten und Monatsfrist; 30. 6./1. 7.); sie stimmen überein, Ausnahme Nr. 14 (29. 2. bei den Prüfern).

## Klasse 1

1. `Zulagen`: `verwaltungsdienstzulage`, `spitalsaerztezulage`, `zulageBetrag`, `hoeherePflegedienstzulage`, `leitungsZulage`, `sonderkindergartenZulage`, `bestreitungsEnde`; Kopf; Fragen. § 41c: Der 8. Abschnitt (§§ 41c bis 63) gilt, „soweit im Folgenden nicht anderes bestimmt wird“, nur für Dienstverhältnisse, die „vor dem 1. Jänner 2016 begründet worden“ sind, ohne Erklärung nach § 44 LB-GG. Die Bedingung fehlt überall: Eine 2020 aufgenommene Person bekommt `some 29520`, und `frage_sbg_verwaltungsdienstzulage` sagt es allgemein zu. Vorschlag: Eingabe (Beginn, Erklärung) mit „nicht anwendbar“; Kopf, Frage und Zeile in UEBERSICHT anpassen (dort auch „in Verwaltung“ streichen).
2. `Zulagen.zulageBetrag`, Docstring und Lesart (`v2` = „Gehalt Dienstklasse V Stufe 2“). § 42a Abs 1 und 2 setzt an dessen Stelle einen eigenen Betrag; Verordnung § 4: ab 1. 7. 2026 „3.518,20 €“. Das tatsächliche Gehalt ist laut Verordnung § 1 3.593,50 €, wer es einsetzt, erhält zu viel. Vorschlag: 351820 fest verwenden (Parameter streichen), § 42a zitieren, Beispiel damit rechnen.
3. `Leistungsfeststellung.anstossZulaessig`: `uebernorm = .nein` ergibt `.nein` (offen: `.offen`), auch beim Antrag. § 21d Abs 1: „die der Ansicht sind, dass sie … erheblich überschritten haben, können … beantragen“; § 21b Abs 1: „wenn er der Meinung ist“. Die tatsächliche Übernorm ist Gegenstand der Feststellung, nicht Zulässigkeit. Vorschlag: als Ansicht bzw. Meinung (`Bool`) führen oder streichen; Beispielsätze anpassen.
4. `Aufnahme.kerninfoRechtzeitig`: kennt den Beginn vor dem 1. 8. 2022 nicht an. § 87 Abs 26: Informationen nach § 9 Abs 3 dann „nur auf dessen Verlangen“. Erster Arbeitstag 2021, Stichtag 2027 ergibt `some .nein` (verspätet), obwohl ohne Verlangen nichts geschuldet ist. Vorschlag: `nurAufVerlangen` einbauen (Verlangen als Eingabe, sonst `none`).
5. `Dienstpflichten.anrechnung`: Dienstprüfung anderer Körperschaft mit `gleichwertig = .offen` ergibt `.nachErmessen`. Nach § 12 Abs 6 Satz 1 „ersetzen“ gleichwertige Prüfungen von Gesetzes wegen; offen ist offen. Vorschlag: Ausgang `offen`; Beispielsatz ändern.
6. `Dienstpflichten.vortragsEntschaedigungZulaessig`: § 12b Abs 1 gilt für Vortragende nur, „wenn sie öffentlich Bedienstete sind“. Die Eingabe fehlt; für andere liefert das Modell über 4 % `some false`, obwohl der Text schweigt. Vorschlag: Eingabe, sonst `none`.

## Klasse 2

7. `frage_sbg_telearbeit`: „höchstens für 24 Monate vereinbart“ verschweigt § 16a Abs 3 Satz 2: „Verlängerungen um jeweils höchstens zwei Jahre sind zulässig.“ Vorschlag: ergänzen.
8. `Dienstpflichten.fristVersaeumt`: `.ja` allein aus Datum und fehlenden Gründen, ohne Eingabe, ob die Ausbildung abgeschlossen ist (§ 12 Abs 4: „abzuschließen“). Vorschlag: Eingabe `abgeschlossen` oder Umbenennung in „Frist abgelaufen“.
9. `Dienstpflichten.prueferBestellt`: `some true` ohne § 12c Abs 4 und 5 (Abberufung; Ende „bei Ausscheiden aus dem Dienststand“, Disziplinarstrafe); unter „Nicht modelliert“ nicht genannt. Vorschlag: Eingaben oder ausdrücklich nennen.
10. `Zulagen`, Lesart „Teilbeschäftigte … § 3 und § 6 … bei Teilzeit `none`“: `leitungsZulage` und `sonderkindergartenZulage` haben keine solche Eingabe, und Verordnung § 6 Abs 2 und 3 nennt keine Vollbeschäftigung. Vorschlag: Satz auf § 3 beschränken.
11. `PRUEFBLATT.md`: „§§ 22 bis 55 … Nicht gelesen“ und Zeile § 56 als „modelliert“; dadurch fehlen die tragenden §§ 41c und 42a (Nr. 1, 2), auch in Tabelle 1. Vorschlag: lesen und eintragen.

## Klasse 3

12. `Zulagen.spitalsaerztezulage`: § 56 Abs 3a verlangt „Ärzten“; es gibt nur `salk`, eine Pflegeperson der SALK ergibt `some true`. Vorschlag: Eingabe `arzt`.
13. `Dienstpflichten.Telearbeit.regelmaessig` wird nirgends gelesen (Scheinparameter). Vorschlag: streichen oder Satz, dass das Ergebnis davon nicht abhängt.
14. `prueferBestellt`: Die Fünfjahresgrenze ist unerreichbar (frühestes Ende 1. 8. 2027, Fassungsende 30. 6. 2027), kein Satz kann sie prüfen. Zudem endet nach § 902 ABGB die Bestellung vom 29. 2. 2024 eher mit dem 28. 2. 2029, das Modell nimmt den 27. 2. Vorschlag: im Docstring nennen.
15. `Aufnahme.Abberufung.voruebergehendMonate`: ganze Monate; „drei Monate und zehn Tage“ übersteigt drei Monate, ist aber nur durch Runden des Aufrufers abbildbar. Vorschlag: Anfangs- und Endtag.
16. `Leistungsfeststellung.wirkung`: liefert auch nach dem 30. 6. 2027 `.ja`, entgegen Kopf „Funktionen mit `stichtag` geben außerhalb … `none`“. Vorschlag: `Option` oder Kopf einschränken.

## Klasse 4

17. `Dienstpflichten`, Lesart „am rechnerischen Ende und nach einem freien Tag ist offen“: `untersuchungRechtzeitig` gibt am rechnerischen Ende `.ja`. Vorschlag: „nach dem rechnerischen Ende bis zum verschobenen Tag offen“.
18. `Zulagen.sbgZu_verwaltungsdienstzulage_hoeher`: Name und Docstring („liegt über dem Betrag des Gesetzes“) sind nicht bewiesen; 20960 kommt im Satz nicht vor. Vorschlag: Vergleich ergänzen oder umbenennen.
19. `Dienstpflichten.anrechnung`, Docstring nennt `gleichwertigePruefungAndererKoerperschaft`; der Parameter heißt `dienstpruefungAndererKoerperschaft`.

## Erledigung

Die Funde 1 und 2 wurden vor der Änderung am lokalen Text nachgelesen (§§ 41c, 42a, Verordnung § 4) und bestätigt.

1. Behoben: Eingabe `Verhaeltnis` (Beginn, Erklärung nach § 44 LB-GG) und `abschnitt8`; die Funktionen zu §§ 56 und 56a geben sonst `none`.
   Satz `sbgZu_neu_keine_zulage`; Kopf, Frage und Übersichtszeilen angepasst.
2. Behoben: `ersatzBetrag` 3.518,20 € statt Eingabe; § 42a und Verordnung § 4 zitiert.
3. Behoben: Eingabe `uebernorm` und ihre Bedingungen gestrichen.
4. Behoben: `kerninfoRechtzeitig` und `uebrigeInfoEnde` geben bei Beginn vor dem 1. 8. 2022 `none`.
5. Behoben: eigener Ausgang `offen`.
6. Behoben: Eingabe `oeffentlichBedienstet`, sonst `none`.
7. Behoben: Verlängerung in der Antwort genannt.
8. Behoben durch Umbenennung in `fristAbgelaufen`.
9. Behoben durch Nennung unter ‚Nicht modelliert‘ (§ 12c Abs 4, 5).
10. Behoben: Lesart zur Teilzeit auf das Zutreffende eingeschränkt.
11. Behoben: §§ 41c, 42, 42a und Anfang von § 47a gelesen, Prüfblatt ergänzt.
12. Behoben: Eingabe `arzt`.
13. Behoben: Feld gestrichen.
14. Im Kopf genannt; der Randfall 29. 2. ist innerhalb der Fassung nicht erreichbar und wurde nicht geändert.
15. Behoben: erster und letzter Tag statt ganzer Monate.
16. Behoben: `wirkung` gibt `Option`, außerhalb der Fassung `none`.
17. Behoben: Wortlaut der Lesart.
18. Behoben: Vergleich 20960 < 29520 im Satz.
19. Behoben: Parametername.
