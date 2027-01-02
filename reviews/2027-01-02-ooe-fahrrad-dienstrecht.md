# Semantische Gegenprüfung: `OoeFahrradV` (Oö. Fahrrad-Verordnung, Gesetzesnummer 20001339), 2. 1. 2027

Gelesen: Rechtstext (geltende Fassung), alter § 3, `OoeFahrradV/Zurverfuegung.lean`, `Fragen/OoeFahrrad.lean`. Nichts ausgeführt, kein Netz.

## Vergleich Schritt 1 gegen Modell
- (a) Beispielantrag: selbst „genannte Voraussetzungen erfüllt, kein Anspruch“ (kann, insbesondere). Modell gleich.
- (b) 23 Monate, 800.001 Cent, Abstand 48 (ABGB), 61 Monate: ausgeschlossen; Existenzminimum offen: nicht entschieden; 18. 3. 2026: nicht entschieden. Gleich.
- (b) 1. 1. 2027: selbst nur die Betragsgrenzen unbekannt, alle übrigen Ausschlüsse bleiben. Modell sagt immer `offen`: abweichend (Fund 1.1).
- (c) 2.400 Euro / 12 Monate / 2.000 Euro innerhalb, 2.400,01 Euro nicht. Gleich. „Zwölf Monatsbezüge“: keine zweite Rechnung (siehe 2.4).
- (d) Nicht erfasst: Fahrradbegriff § 2 Z 1, Definition Bruttomonatsbezug § 2 Z 4, Sperre § 3 Abs 1 Z 4 Satz 2, Widerruf, Abs 5, § 5.
- Fassungsgrenze 19. 3. 2026 und die Betragsgrenzen (beide einschließend) stimmen; 48/49, 60/61, 23/24 sind richtig gerichtet.

## Funde

### Klasse 1: falsches Ergebnis
1. **2027 verdeckt feststehende Ausschlüsse** (`zulassung`, `imModelliertenZeitraum`, `ab_2027_offen`). § 3 Abs 4 Satz 2 erhöht nur die
   Betragsgrenzen. 23 Monate Dienstzeit, Exekution, 61 Monate Laufzeit oder ein zweites Fahrrad am 2. 1. 2027 ergeben `offen` statt
   `ausgeschlossen`. Gegen „Feststehend schlägt offen“; der Text gilt laut Abruf am 2. 1. 2027. Offen ist nur die Preisprüfung (unter 776 Euro
   bleibt auch nach einer Erhöhung ausgeschlossen). Zudem ist so kein heutiger Antrag entscheidbar.
2. **Vertragsbedienstete können Z 7 entgehen** (`Dienstart`, `pensionsabstandZuKurz`). Der Text nennt „Vertragsbedienstete bzw. Dienstnehmer
   mit einem Dienstverhältnis, welches den Regelungen des [ABGB] unterliegt“. Vertragsbedienstete stehen unter dem Oö. LVBG, also liegt die
   Eingabe `.landesrecht` nahe; dann gilt bei Abstand 12 Monate „erfüllt“. Ob der Relativsatz auch die Vertragsbediensteten einschränkt, ist
   eine Lesart, die weder im Kopf als solche benannt noch offen gehalten ist. Konstruktornamen (etwa `beamter` / `vertraglich`) und Lesart nachziehen.
3. **Frage antwortet „Ja“ auf „Haben Sie darauf einen Anspruch?“** (`frage_ooe_fahrrad_genannt`), im nächsten Satz „keinen Anspruch“.
   Richtig: „Nein.“ Außerdem nennt die Bedingung nur Existenzminimum, Budget und Interessen; es fehlen Z 9 und die Tatsachen (Z 1, 4, 5, 6, Abs 3).

### Klasse 2: Wort verloren oder Aussage zu stark
1. **Befund zu stark** (Kopf, `ausgeschlossen_vor_offen`): „schlägt jede offene Wertung“ gilt nur 19. 3. bis 31. 12. 2026 (Hypothese `hz` fehlt im Befund).
2. **„Nie Anspruch“ ist nicht durch `beispiel_genannt` bewiesen** (Kopf, Befunde): ein Beispiel; es folgt nur aus der Form von `Zulassung`.
3. **§ 2 Z 1 angeblich Eingabe, aber kein Feld** (`Antrag`, Kopf „Nicht modelliert“): Fahrzeugart und CO2-Wert kommen nirgends vor; ein
   S-Pedelec oder E-Scooter ist nicht ausdrückbar. Als Annahme („Gegenstand ist ein Fahrrad im Sinn des § 2 Z 1“) ausweisen.
4. **„Zwölf Monatsbezüge“: laut Kopf `offen`, im Code entschieden** (`abzugInGrenze`, `zulassung`): es kommt `some true/false`, nie offen.
   Entweder als Lesart mit Gegenlesart formulieren oder wirklich offen führen.
5. **Bruttomonatsbezug ohne Definition** (`Antrag.bruttomonatCent`, `bemessung`): § 2 Z 4 Satz 1 schließt Nebengebühren und geldwerte
   Leistungen ein; weder Feld noch „Nicht modelliert“ sagen das (Eingabe des Grundgehalts schlösse zu Unrecht aus). `@key p2/z4` deckt nur Satz 2.
6. **§ 3 Abs 1 Z 4 Satz 2 fehlt** (Altersteilzeit und Sabbatical während der Laufzeit ausgeschlossen): nicht modelliert und nicht ausgewiesen,
   `@key p3/abs1` an `feststehendAusgeschlossen` beansprucht den ganzen Absatz.
7. **Ganze Monate verlieren Tage** (`laufzeitMonate`, `monateEndeBisPensionsalter`): 48 Monate und 10 Tage sind „mehr als vier Jahre“, als 48
   ausgeschlossen; 60 Monate und 15 Tage sind mehr als „bis zu fünf Jahren“, als 60 erfüllt. Rundungsregel bzw. Annahme fehlt.
8. **Fassungsvergleich unvollständig** (Kopf „Geltungsbeginn“): es fehlen die neue Anrechnung der Überlassung (Z 3, ändert Ergebnisse) und die
   Erhöhung der alten Grenzen 750/7.000 ab 1. 1. 2025 (die genannten Beträge galten so nur bis Ende 2024).

### Klasse 3: Form
1. Befund „Ungekürzte Basis“: „Abfertigung“ ohne „nach § 56 Oö. LVBG“ (auch `Leistung.abfertigung`).
2. `frage_ooe_fahrrad_teuer`: „Beträge nach dem 1. Jänner 2027“ meint Stichtage ab diesem Tag; der Stichtag der Frage fehlt.
3. Keine Beispiele an den Fassungstagen 19. 3. 2026, 31. 12. 2026 und 1. 1. 2027; eine Verschiebung von `letzterTag` um einen Tag fiele nicht auf.
4. `Antrag.stichtag` „Tag der Antragstellung oder des Beginns“: für Anträge 2026 mit Beginn 2027 ergibt das zwei Ergebnisse.

## Nicht geprüft
- Dokumentnummern, Kundmachungsdatum, Aussage zur Rechtsprechungssuche (kein RIS-Zugriff).
- Alte Fassungen der §§ 1, 2, 4, 6; Oö. GG 2001, LGG, LVBG, Fahrradverordnung.
- Übersetzung, Beweise, Gate und Mutationen (nichts ausgeführt).

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 2027 verdeckt feststehende Ausschlüsse | erledigt: `fassungGilt` nur noch Beginn 19. März 2026; `betragsgrenzenBekannt` bis 31. Dezember 2026 gated nur die Preisprüfung; `offenBleibt` enthält die Grenzen ab 2027. Theorem `ooefahrradv_fassung_grenzen` (2027, Dienstzeit 23 → ausgeschlossen) |
| K1.2 Vertragsbedienstete können Z 7 entgehen | erledigt: Konstruktoren `beamter` / `vertragsbedienstet`; Z 7 gilt für Vertragsbedienstete und Dienstnehmer, Beamte nicht; engere Lesart im Kopf benannt |
| K1.3 Frage antwortet „Ja“ auf Anspruch | erledigt: Frage beginnt mit „Nein, einen Anspruch haben Sie nicht“; Tatsachen und Wertungen genannt |
| K2.1 Befund zu stark (Hypothese `hz`) | erledigt: Befund nennt den Zeitraum ab 19. März 2026 |
| K2.2 „Nie Anspruch“ nicht bewiesen | erledigt: Befund verweist auf den Typ `Zulassung` und `beispiel_genannt` als Form, nicht als Satz über alle Fälle |
| K2.3 § 2 Z 1 ohne Feld | erledigt: Feld `fahrradImSinn` (`false` schließt aus) |
| K2.4 Zwölf Monatsbezüge offen, im Code entschieden | teilweise: im Code bleibt die Verteilungs-Lesart, der Kopf sagt jetzt ausdrücklich, dass die Gegenlesart nicht gerechnet und nicht gesichert ist; offen in PR.md |
| K2.5 Bruttomonatsbezug ohne Definition | erledigt: Annahme im Kopf, Feld-Doc nennt § 2 Z 4 Satz 1 |
| K2.6 § 3 Abs 1 Z 4 Satz 2 fehlt, `@key p3/abs1` zu breit | erledigt: Schlüssel je Ziffer Z 1, 3 bis 9; Satz 2 unter „Nicht modelliert“ |
| K2.7 Tage gehen bei ganzen Monaten verloren | erledigt als Annahme: Eingaben sind volle Monate, Tage sind vom Aufrufer einzurechnen; Grenzfälle sind nicht gerechnet |
| K2.8 Fassungsvergleich unvollständig | erledigt: Überlassung (Z 3) und Erhöhung der alten Grenzen ab 1. Jänner 2025 im Kopf |
| K3.1 „Abfertigung“ ohne § 56 | erledigt |
| K3.2 Frage ohne Stichtag | erledigt: „Am 1. September 2026“ |
| K3.3 Grenztage ohne Beispiel | erledigt: `ooefahrradv_fassung_grenzen` (19. März, 31. Dezember 2026, 1. Jänner 2027) |
| K3.4 Stichtag zweideutig | erledigt: „Tag, an dem die Voraussetzungen geprüft werden (Annahme: Tag der Antragstellung)“ |
