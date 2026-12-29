# Review der Satzaussagen: Patientenentschädigung, Fernsehen/Zugangskontrolle, Stiftungen/Umwelthaftung

Stand 29. 12. 2026. Geprüft wurden nur die Aussagen der Sätze und Beispiele, ihre Doc-Kommentare, die Befunde in den Modulköpfen
und `site/beitraege/befunde/NOePPAG.md` und `FernsehExklG.md`. Nicht geprüft: Gesetzestext und Beweise.

Keine unerfüllbaren Hypothesen gefunden. Kein Name endet auf `_gdw`.

## Klasse 1 (Modell antwortet anders, als es zusagt)

1. `BgldPatAnwG/Entschaedigung.lean`, `voraussetzung`, `hoechstbetragSteht`: Kopf („Ist die Kundmachung nicht gelesen …, ist die Antwort
   ebenfalls `offen`“, „antworten davor `offen`“) ist falsch. Wegen `Wertung.und offen nein = nein` geben `voraussetzung` mit
   `gemeinnuetzig = false` und `hoechstbetragSteht` mit 30 000 Euro und `haerte = .nein` auch für den 1. 1. 2023 und ohne
   Kundmachungsdatum `nein` (nachgerechnet). Damit entscheidet das neue Recht einen Zeitraum, den das Modell nicht kennt. Abhilfe: Stichtag
   und Kundmachung zuerst prüfen und sonst `offen` liefern, dazu je ein Beispiel.

## Klasse 2 (Aussage in Prosa oder Name geht weiter als der Satz)

2. `NOePPAG.rueckzahlung_hoechstens_erhalten`: Titel „nie größer als die Drittleistung“, Docstring „weder … noch“; bewiesen ist nur `≤ e`
   (erhaltene Entschädigung). Die Schranke `≤ d` fehlt.
3. `NOePPAG.befassungMoeglich`, Docstring: „`nein` nur, wenn ein Weg fehlt oder das Verfahren anhängig ist“. `nein` kommt auch bei Verfall,
   Schaden vor 2001, keiner Fondsanstalt und `aussergerichtlich = .nein`.
4. `NOePPAG.beispiel_noe_verfallen`: „auch bei klarer Haftung“; eingegeben ist `haftungUnklar = .ja`.
5. `VlbgPKSG.beispiel_vlbg_vor_stichtag`: „jede Frage `offen`“. Belegt ist eine Instanz von `hoechstgrenze`; `schadenNach2000` kennt
   keinen Stichtag.
6. `VlbgPKSG`, Befunde: „45 000 Euro sind in keinem Fall zulässig … ohne Ausnahme“ und „bei einem Lösungsvorschlag nur `offen`“ haben
   keinen Allsatz (nur je ein Betrag; vor 2014 `offen`; die Grenze 4 500 000/4 500 001 ist ungetestet).
7. `BStFG`, Befunde: (a) „nie darunter sank“ (`nie_unter_50000_keine_aufloesung`) ist nur für genau 5 000 000 Cent bewiesen; (b) „auch wenn
   alle anderen Voraussetzungen erfüllt sind“ (`knapp_unter_50000`) nur für 4 999 999; (c) „ein Jahr allein genügt nicht“
   (`ein_jahr_genuegt_nicht_pruefer`) nur ein Zahlenpaar; (d) „ein Jahr weniger“ (`vier_jahre_keine_umwandlungspflicht`) nur 48 Monate.
   Jeweils Allsatz mit `<` beweisen.
8. `ZugKG.verboten_egal_wo_niedergelassen`: Der Name und der erste Befund reden von der Niederlassung; `Handlung` hat kein solches Feld. Der
   Satz sagt nur `inland = false → none` (Entfaltung der Definition). Umbenennen, Befund ohne diesen Beleg.
9. `FernsehExklG`, Kopf „Geltungsbeginn“: `reichweiteAusreichend` sei für frühere Ereignisse `offen`. Die Funktion hat kein Datum; das gilt
   nur für `reichweiteAusreichendAm`.
10. `BUHG.strafbarNachGesetz`: `nein` (nicht gerichtlich strafbar) ergibt `ja`, ohne dass ein Tatbestand des § 14 Eingabe ist. Der Name sagt
    mehr als die Funktion (eher „nicht durch Abs 4 verdrängt“).

## Klasse 3 (Ausgänge ohne Beispiel, bloße Entfaltungen)

11. Nie erreichter positiver Fall: `BStFG.aufsichtZ2` (`ja`), `BStFG.jahresabschlussPflicht` (`ja`), `BUHG.kostenbefreit` über Z 1 (`ja`),
    `BUHG.strafbarNachGesetz` (`ja`), `ZugKG.Tat.beteiligung` (Konstruktor in keinem Beispiel).
12. Weitere nie erreichte Ausgänge: `BUHG.uebergangAnwendbar` (`offen`), `ausgenommen` (`nein`, `offen`), `zusammenhangNoetig` (`nein`,
    `offen`); `BStFG.verwendungUnschaedlich`/`stiftungBleibt` (`offen`), `aufsichtsorganPflicht` (`nein`, `offen`), `aufloesungZ4` (`offen`);
    der Parameter `gleicheArt` wird nur mit `ja` benutzt und ist nirgends erklärt.
13. Ebenso: `NOePPAG.schadenAb2001` (`nein` bei Schaden vor 2001 oder ohne Fondsanstalt), `antragsfrist` und `entgegennahmeFrist` (`offen`);
    `VlbgPKSG.voraussetzung` und `BgldPatAnwG.voraussetzung` (nur `ja`); `VlbgPKSG.gewaehrungNichtGehindert` (`offen`).
14. Entfaltungen, nicht als solche gekennzeichnet: die drei `rueckzahlung_hoechstens_…` (Lemmata zu `min`);
    `BUHG.gerichtlich_nicht_nach_gesetz` (`rfl`, steht in Befunden und Modultabelle); `gerichtlich_offen_bleibt_offen`;
    `ZugKG.subsidiaer_schliesst_aus`.
15. `FernsehExklG`: einziger Satz ist `kurzbericht_kuerzer_haelt_obergrenze` (Transitivität von `≤`); Docstring nennt ihn
    „Nicht-Leerheit“ und ist verunglückt. Ein nicht-trivialer Satz fehlt (etwa Monotonie der 70-vH-Schwelle).
16. `BUHG`, Befund „Z 1 braucht drei Dinge, Z 2 zwei“: nur Einzelbeispiele, keines für Z 1 erfüllt.

## Klasse 4 (Prosa)

17. `BUHG.uebergangAnwendbar`: Die Erklärung von `ja`/`nein`/`offen` ist in die Zeile `@nicht-modelliert …/s1` gerutscht.
18. `BStFG`: Docstring des Beispiels mit 250 Arbeitnehmern ist unverständlich (übergeben ist Z 2 = `offen`).
19. `NOePPAG`, Befunde: „Bei beiden zählt der Eingang …“ und „getrennte Schritte“ sind unklar und ohne Satz.
20. `ZugKG`, Befund und Docstring `strafbar`: „ohne Verlangen `offen`“ gilt nur, wenn Grundtatbestand und Ausnahme nicht schon `nein`
    ergeben; `ohne_verlangen_nicht_ja` sagt nur `≠ ja`.
21. `befunde/NOePPAG.md`: „mit Fristen“ trifft nur Niederösterreich; „davor offen“ (Burgenland) stimmt erst nach Behebung von Nr. 1.
    `befunde/FernsehExklG.md`: durch Beispiele gedeckt („zum Beispiel“-Niveau); der Satz zum Verkauf ohne Verlangen setzt die übrigen
    Merkmale als erfüllt voraus.

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | behoben: Stichtag und Kundmachung werden zuerst geprüft, sonst `offen`; Beispiele ergänzt |
| 2–5 | behoben: Titel, Docstrings und Beispiele sagen nur, was bewiesen ist |
| 6 | teilweise: neuer Satz `hoechstgrenze_ueber_45000`; für den Fall mit Lösungsvorschlag bleibt das Beispiel |
| 7 | behoben: Sätze allgemein gefasst |
| 8–9 | behoben: Name, Befund und Kopf berichtigt |
| 10 | behoben: der Tatbestand ist Eingabe von `strafbarNachGesetz` |
| 11–13 | behoben: Beispiele für die nicht erreichten Ausgänge ergänzt |
| 14 | behoben: die Entfaltungen sind als ausgewiesen gekennzeichnet |
| 15 | behoben: nichttriviale Sätze ergänzt (`reichweite_monoton` und zwei zu § 10 ZugKG) |
| 16–20 | behoben bzw. Text berichtigt |
| 21 | Befundzeile berichtigt; „davor offen“ stimmt seit der Behebung zu Nr. 1 |
