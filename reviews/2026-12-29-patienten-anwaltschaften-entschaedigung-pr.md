# Review: Patientenentschädigung Niederösterreich, Vorarlberg, Burgenland

Gegenstand: `NOePPAG/Entschaedigung.lean` (§§ 6, 11, 12 NÖ PPA-G), `VlbgPKSG/Entschaedigung.lean` (§§ 5a, 13),
`BgldPatAnwG/Entschaedigung.lean` (§§ 6g bis 6i, 10), `Fragen/PatientenEntschaedigungAnwaltschaften.lean`, dazu das Prüfblatt
zum Paket. Geprüft gegen die zwischengespeicherten Gesamtfassungen (Stand 29. Dezember 2026), ohne neue RIS-Abfrage. Zuerst
wurden Gesetzestext und Fragen gelesen, danach das Modell.

Inoffiziell, keine Rechtsauskunft.

Keine verdrehte Ungleichung (Klasse 1) gefunden. Die Beträge und ihre Grenzen (30 000, 25 000, 5 000, 45 000 Euro) sowie die
Schadensgrenzen 2001 stimmen.

## Klasse 2: sachliche Widersprüche

1. **Burgenland: sicheres `nein` vor dem Stichtag.** `BgldPatAnwG…hoechstbetragSteht` und `voraussetzung` verknüpfen
   `fassungGilt` nur mit `Wertung.und`; ein `nein` der anderen Seite schlägt durch. `hoechstbetragSteht ⟨2023,6,1⟩ none 3000000
   .nein` und `voraussetzung ⟨2023,6,1⟩ none false .ja .nein .nein` ergeben beide `nein` (nachgerechnet). Kopf und Abschnitt
   „Geltungsbeginn“ sagen, die Funktionen antworten davor `offen`. Für diese Zeit galt § 22 Bgld. GwG 2017, das nicht gelesen
   ist. Ebenso falsch: Docstring von `beispiel_bgld_kundmachung_offen` („bleibt jede Antwort `offen`“) und im Prüfblatt „Vor den
   Stichtagen antworten alle Funktionen `offen`“. Abhilfe: vor dem Stichtag und ohne Kundmachung zuerst `.offen` zurückgeben, mit
   Beispiel.
2. **Zitat nicht wortgetreu, Gate rot.** `hoechstbetragCent` (Burgenland) zitiert „einmalige Zuwendung eines Geldbetrages bis zu
   25 000 Euro“; § 6g Abs 2 lautet „in der einmaligen Zuwendung …“. `verify/zitate_gate.py` meldet dafür einen FEHLER (Bestand 0).
3. **Niederösterreich: Verschiebung am freien Tag ist nicht offen.** Der Kopf („Die Verschiebung … ist offen“) und der Docstring
   von `antragsfrist` stimmen nicht: `GrundverkehrFrist.antragsfrist` verschiebt nach beiden Regeln. Abschluss 14. März 2025,
   Eingang Montag 16. März 2026: `ja`, nicht `offen`. Dasselbe bei `entgegennahmeFrist` (Zuerkennung 7. Juni 2023, Entgegennahme
   Montag 8. Juni 2026: `ja`). Beim Verfall nach § 11 Abs 4, einer Höchstfrist ohne Verschiebungsregel im Text, ist die
   stille Verlängerung besonders heikel. Abhilfe: zwischen Jahrestag und Werktag `offen`, oder die Verschiebung als Lesart mit
   Gegenlesart nennen.
4. **Vorarlberg, „Nicht modelliert“ benennt Paragraphen falsch.** Dort steht „§ 10: Aufsicht; § 11: Datenverarbeitung; § 12:
   Berichte“. Richtig: § 10 Verschwiegenheit, § 11 Unterstützung, § 12 Strafbestimmung. Einen § 16 („im RIS nicht in Kraft“)
   enthält die Gesamtfassung nicht (sie endet mit § 15); die Zeile steht auch im Prüfblatt.

## Klasse 3: überzogen oder unvollständig

5. **`frage_noe_antragsfrist`:** „am 11. März 2026 wäre er zu spät“ gilt nicht ausnahmslos. Nach § 11 Abs 3 Satz 2 gilt die
   Jahresfrist auch für ein rechtskräftig abgeschlossenes Zivilverfahren; endet ein solches später, läuft die Frist von der
   Rechtskraft (so auch die Lesart im Docstring von `antragsfrist`). Frage oder Antwort um „ohne späteres Gerichtsverfahren“
   ergänzen.
6. **`frage_vlbg_voraussetzung`:** „Die Anwaltschaft kann eine Entschädigung zuerkennen“ ohne den Vorbehalt des § 5a Abs 4 (kein
   anhängiges Gerichtsverfahren). Die Frage sagt dazu nichts. Außerdem fehlt im Modell und unter „Nicht modelliert“ § 5 Abs 4:
   Ist der Landesvolksanwalt in derselben Sache befasst, hat die Patientenanwaltschaft ihre Tätigkeit zu unterbrechen. § 5 fehlt
   auch in der Abschnittstabelle des Prüfblatts.
7. **Rückzahlungsfragen Burgenland und Vorarlberg:** Beide sagen nicht, dass der Schadenersatz „wegen desselben Schadensfalles“
   zuerkannt ist. Die Burgenland-Antwort („Was müssen Sie zurückzahlen? 5 000 Euro“) verschweigt den möglichen Verzicht nach
   § 6i Abs 2. Beide Antworten beginnen nicht mit Ja, Nein oder „Das ist offen“ (Wie-viel-Fragen; bei Bedarf umformulieren);
   in `frage_vlbg_grenze` und `frage_vlbg_rueckzahlung` steht das Land nur in der Überschrift, nicht im Fragetext.
8. **`rueckzahlungCent` (alle drei Module):** Die Voraussetzungen „ausbezahlt“, „desselben Schadensfalles“ und die Herkunft der
   Leistung sind weder Eingaben noch ausgewiesene Annahmen. In Vorarlberg zählen nur Gericht und Haftpflichtversicherung des
   Rechtsträgers; der Docstring sagt das, die Funktion nimmt aber jeden Betrag (etwa eine Direktzahlung des Rechtsträgers).
9. **NÖ: alte Abschlüsse und Zuerkennungen.** `antragsfrist ⟨2026,12,29⟩ ⟨2018,5,1⟩ ⟨2020,6,1⟩` und `entgegennahmeFrist
   ⟨2026,12,29⟩ ⟨2016,5,1⟩ ⟨2020,6,1⟩` geben `nein`, obwohl die Frist vor dem 1. Jänner 2020 abgelaufen wäre und die Vorfassung
   nach dem Kopf nicht gelesen ist. Hier `offen`.
10. **`rueckzahlung_hoechstens_erhalten` (NÖ):** Der Docstring behauptet „weder die erhaltene Entschädigung noch den
    Schadenersatz“, der Satz beweist nur `≤ e`. Die zweite Grenze fehlt.

## Klasse 4: kleinere Unschärfen

11. `beispiel_noe_verfallen`: „auch bei klarer Haftung“, das Beispiel setzt aber `haftungUnklar = .ja`.
12. Unmögliche Eingaben liefern ein Ergebnis statt `offen`: Schaden nach dem Stichtag (`befassungMoeglich` mit Schaden 2030 ergibt
    `ja`; ebenso Vorarlberg `voraussetzung`), Kundmachung vor 2024 (so in `beispiel_bgld_vor_stichtag`).
13. Docstring `befassungMoeglich`: „`nein` nur, wenn ein Weg fehlt oder das Verfahren anhängig ist“. `nein` entsteht auch bei
    Verfall, fehlender Prüfung, Schaden vor 2001 und Nicht-Fondsanstalt; die Jahresfrist prüft die Funktion nicht.
14. `VlbgPKSG…hoechstgrenze` gibt mit Lösungsvorschlag `offen`, bis 5 000 Euro aber `ja`, obwohl die Billigkeit in beiden
    Fällen nötig ist. Die anderen Länder lesen `ja` als „Grenze steht nicht entgegen“.
15. NÖ: Befund „Bei beiden zählt der Eingang, nicht der Tag der Zuerkennung allein“ ist unverständlich. „Nicht modelliert“:
    „§ 2 bis § 5 … (Abs 5 Verfahren vor der Anwaltschaft)“ trifft nicht zu (§ 2 Abs 5 ist die ELGA-Ombudsstelle). „Einmalig“
    (§ 11 Abs 3) ist nicht genannt.
16. Burgenland: „§ 6j … nicht abgerufen“ stimmt nicht, der Text steht in der Gesamtfassung. § 10 hat zwei Absätze „(3)“
    (LGBl. Nr. 58/2025 und 61/2025); das Zitat „§ 10 Abs 3“ sollte sagen, welcher gemeint ist. § 2 Abs 1 Z 9
    (Pauschalentschädigungen für erlittene Gewalt) ist eine eigene Entschädigung und unter „Nicht modelliert“ nicht genannt.
    Nebenbei: § 6h Abs 4 nennt für das namhaft gemachte Mitglied „Abs. 3 Z 5“, es steht in Z 6 (möglicher Textfehler).
17. Uneinheitlich: `rueckzahlungCent` hat keinen Stichtag, obwohl die Köpfe von Funktionen mit Stichtag sprechen.

## Prüfblatt

Drei Zeilen „keine Auswirkung“ nachgelesen:

* NÖ § 13 bis § 17: für Befassung und Betrag zutreffend.
* NÖ § 1 bis § 5: „keine Frist, kein Betrag“ ist falsch; § 5 Abs 1 verlangt alle zwei Jahre einen Bericht. Auf die
  Entschädigung wirkt das nicht.
* Vorarlberg § 6 bis § 12: für die Rechnung vertretbar, aber § 8 Abs 3 (kein Schiedsverfahren während der Geltendmachung vor
  Gericht) wirkt mittelbar auf den Lösungsvorschlag. „§ 8 Abs 7 … (Eingabe)“ trifft nicht zu: Die Sechsmonatsfrist ist keine
  Eingabe, nur das Vorliegen des Lösungsvorschlags.

Außerdem unrichtig: der `offen`-Satz zu den Stichtagen (Fund 1), § 16 (Fund 4) und „die Grenzen am Stichtag sind je ein
Beispiel“ (die Beispiele liegen nur davor, kein Beispiel rechnet genau am 1. Jänner 2020, 2014 oder 2024).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `voraussetzung` und `hoechstbetragSteht` (Burgenland) geben vor 2024 und ohne Kundmachung `offen`; Beispiel ergänzt |
| 2 | Zitat berichtigt |
| 3 | `fristOffen`: zwischen freiem Jahrestag und Werktag `offen`, Beispiele beidseits |
| 4 | §§ 10 bis 12 richtig benannt, § 16 gestrichen |
| 5 | Frage um „kein späteres Gerichtsverfahren“ ergänzt |
| 6 | Frage um „kein Gerichtsverfahren“ ergänzt; § 5 Abs 4 unter „Nicht modelliert“ |
| 7 | Rückzahlungsfragen neu gefasst (derselbe Schadensfall, Verzicht, Land, Beginn mit Nein) |
| 8 | Annahmen des Aufrufs in den Docstrings |
| 9 | Vor 2020 abgelaufene Fristen `offen` |
| 10 | Satz beweist beide Grenzen, als ausgewiesen gekennzeichnet |
| 11, 13, 15 | Docstrings und Befunde berichtigt |
| 12 | Schaden nach dem Stichtag `offen`; Beispiel mit echtem Kundmachungsdatum |
| 14 | `ja` bis 5 000 Euro heißt „Grenze steht nicht entgegen“ (Docstring) |
| 16 | § 6j, § 10 Abs 3, § 2 Abs 1 Z 9 berichtigt; der Verweis in § 6h Abs 4 ist ein möglicher Textfehler, nicht Gegenstand |
| 17 | `rueckzahlungCent` hat bewusst keinen Stichtag (reine Höhe); bleibt |
| Prüfblatt | unrichtige Angaben berichtigt |
