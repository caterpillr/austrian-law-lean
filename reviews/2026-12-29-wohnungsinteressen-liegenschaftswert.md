# Review: WohnInsG (§§ 1–3) und LBewG (§§ 1, 2, 9, 10, Art. 4)

Gegenprüfung gegen die RIS-Texte (Fassung 30. 12. 2026); eigene Antworten und Grenzfälle vor dem Lesen der Modelle. Kein `lake`, kein RIS-Abruf; Rechtssätze nur aus den Suchprotokollen der Sitzung. Kurz: `WI` = `WohnInsG/Kern.lean`, `LB` = `LBewG/Kern.lean`, `F` = `Fragen/WohnenBoden2.lean`.

## Klasse 1 (falsches Ergebnis oder Zitat)
1. `F:35–41`, `frage_ausgleich_ohne_erklaerung`: Die Frage lautet „Braucht das Gericht dort auch die Erklärung …?“, die Antwort „**Ja**, es reicht ein Antrag …“. § 2 verlangt die Erklärung nur „im Fall des Konkurses“, und der Satz beweist `.ja` für das Erlöschen ohne Erklärung. Richtig ist „**Nein**“.

Die Wortlautzitate in „…“ beider Module und die drei geprüften VwGH-Zitate in »…« stimmen; die Ergebnisse der Funktionen weichen in den Grenzfällen nicht vom Text ab.

## Klasse 2 (Überzeichnung oder fehlende Bedingung)
2. `F:15–17`, `frage_pfandrecht_liegenschaft`: § 1 erfasst nur „die Einräumung von Mietrechten (Nutzungsrechten)“. Die Frage spricht bloß von einer „zugesicherten Wohnung“; ein Käufer läse ein falsches „Ja“. Dazu schief: „Ich habe dem Bauträger … zugesichert bekommen“ (gemeint: Der Bauträger hat mir die Miete schriftlich zugesichert).
3. `LB:120`, Docstring `geltungsbereich`: „bei Liegenschaften im Sinn des § 435 ABGB“. Im Text steht „Liegenschaften, Liegenschaftsteilen und Überbauten im Sinn des § 435 ABGB sowie … Rechten und … Lasten“: § 435 ABGB gehört zu den Überbauten.
4. `LB` `## Rechtsprechung` (Z. 54–72): Zu § 1 fehlen zwei gefundene Rechtssätze: VwGH 25. 2. 2022, Ra 2020/11/0196 (Anwendung des LBG bei Bewertung nach Salzburger Grundverkehrsrecht „bereits aus § 1“), und LVwG Vorarlberg LVwG-301-19/2018-R14 (»Das verwaltungsgerichtliche Verfahren ist vom Geltungsbereich des Liegenschaftsbewertungsgesetzes umfasst.«). Beide berühren die Landesrechts-Lesart; der Docstring von `gerichtsverfahren` sollte die Verwaltungsgerichte nennen.
5. `WI:152–159`, `erloeschen`, Feld `antrag`: § 2 nennt „Antrag des Masseverwalters (Ausgleichsverwalters) oder des Gläubigerausschusses (Gläubigerbeirats)“. Weder Docstring noch Kopf unter „Was modelliert ist“ sagen, wer antragsberechtigt ist; ein Antrag des Wohnungsinteressenten ergäbe als `true` ein `.ja`.
6. `WI:47–48, 110`: „Zahlungen nach der Eröffnung sind nicht erfasst“, tatsächlich liefert `zahlungGeleistet := false` sicher `keinPfandrecht`. Der Text sagt zum Zahlungszeitpunkt nichts Ausdrückliches; die fest verdrahtete Lesart hat keinen Satz, der den Unterschied zeigt.
7. `WI`, `Verfahren.ausgleich`: Die AO ist aufgehoben (Vermerk in § 1); `pfandrecht` mit `.ausgleich` und Eröffnung 2027 ergibt dennoch `entsteht`, und `F:35` fragt im Präsens. Kopf bzw. „Nicht modelliert“ sollten sagen, dass es seit 1. 7. 2010 kein neues Ausgleichsverfahren gibt und dass offen bleibt, wie ein Sanierungsverfahren (IO) einzuordnen ist (im Modell fehlt es).
8. `WI:225`, `wi_entsteht_nur_wenn`: „nur, wenn die Tatsachen des § 1 alle vorliegen“; der Schluss enthält weder Eigentum/Baurecht noch das Inkrafttreten.
9. `WI:60–61`, Befund „vier Tatsachen“: Es sind mehr (auch Eigentum bzw. Baurecht). Für die fehlende schriftliche Zusage ist kein Beispiel und kein Satz genannt; `schriftlichZugesichert := false` kommt nirgends vor.
10. `LB:129` und `LB:45–47`: Der Zweig `.nein` ohne gerichtliches und ohne Verwaltungsverfahren (z. B. Privatgutachten) ist eine ausgewiesene Lesart, aber kein Satz erreicht ihn.
11. `LB` `## Nicht modelliert` und `lb_verkehrswert_beispiel` (Z. 263): § 2 Abs 2 ist weder modelliert noch als nicht modelliert genannt (nur Abs 3). „Ein Preisband ist nicht der Maßstab“ und der Befund Z. 76 folgen aus keinem Satz.
12. `LB:156–165, 192`, Felder von `MethodenAngaben` und `rechteNachVorteil`: Es fehlen Teile des Textes: § 10 Abs 1 „ihre Wertbestimmungsmerkmale zu beschreiben“; Abs 3 „Bauschäden“; Abs 5 „beziehungsweise dem Nachteil des Belasteten“ und „Auswahl eines Kapitalisierungszinssatzes und Kapitalisierungsfaktors“.
13. `F:43–47`, `frage_gutachten_angaben`: „Welche Angaben muss das Gutachten enthalten?“ Die Antwort nennt nur § 9 und verschweigt die besonderen Angaben je Verfahren (§ 10).

## Klasse 3 (Formulierung)
14. `WI:54–66`, `LB:56`: Interna im öffentlichen Kopf („durch den Leser“, Pfad `state/ris-web/…`, „siehe PR.md“). `WI:66` nennt die Verweisung zugleich „offen gelassen“ und „offene Frage an den Text“; verständlicher: Das Modell rechnet sie nicht.
15. `LB:51–52` („ein Gutachten … fehlt diese Angabe“) und `LB:80` („ein Verfahren ohne Begründung … fehlt in der Angabe“) sind grammatisch verunglückt. Der Docstring von `verwaltungsverfahren` setzt das Außer-Kraft-Treten schon voraus, das `bescheidAusserKraft` erst prüft.
16. `LB` „Nicht modelliert“: § 8 Abs 4 und 5 (anderer Wert; Absehen vom Sachverständigen) sind nicht bloß Verfahrensrecht und sollten genannt sein; Art. 4 Abs 4 (Vollziehung) fehlt.

## Grenzfälle: blind erwartet → Modell
- WI Eröffnung 31. 12. 1982: kein Recht nach diesem Gesetz (Übergang im Text nicht geregelt) → `nochNichtInKraft` ✓ (Lesart genannt)
- WI Eröffnung 1. 1. 1983: Pfandrecht → `entsteht` ✓
- WI ohne Zusage / Zahlung / Errichtung / Verfahren, Übergabe vorher: keines → `keinPfandrecht` ✓
- WI weder Eigentümer noch Bauberechtigter: keines → `keinPfandrecht` ✓; Bauberechtigter: am Baurecht → `.baurecht` ✓
- WI ohne Antrag, Konkurs oder Ausgleich: keine Erlöschenserklärung → `.nein` ✓
- WI Konkurs ohne Erklärung: nein → `.nein` ✓; Ausgleich ohne Erklärung: ja → `.ja` ✓ (Frage dazu falsch, Fund 1)
- WI Finanzierung nicht gesichert: nein → `.nein` ✓; offen → `.offen` ✓
- LB Anordnung 30. 6. 1992: bisherige Vorschriften → `.bisher` ✓; 1. 7. 1992, auch mit älterem Stichtag: LBG → `.dieses` ✓
- LB Bundesrecht, Bescheid tritt außer Kraft: ja → `.ja` ✓; tritt nicht außer Kraft oder anderes bestimmt: nein → `.nein` ✓
- LB Landesrecht-Verwaltungsverfahren: nicht durch § 1 Abs 2 geregelt → `.offen` ✓
- LB außerhalb jedes Verfahrens: § 1 ordnet nichts an → `.nein` (Lesart, ohne Satz, Fund 10)

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Ausgleich-Frage: Antwort „Ja“ | behoben: Antwort „Nein“ für die Frage nach der Erklärung; Satz `frage_ausgleich_ohne_erklaerung` unverändert (`.ja` ohne Erklärung im Ausgleich) |
| 2 Frage zu § 1 erfasst nur Mietrechte | behoben: Antwort nennt die Einräumung von Mietrechten; Frage präzisiert |
| 3 § 435 ABGB bei Überbauten | nicht geändert: der Text setzt § 435 ABGB für alle drei Begriffe, Lesart des Modells bleibt |
| 4 LVwG-Rechtssatz zu § 1 fehlt | behoben: VwGH Ra 2020/11/0196 und LVwG-301-19/2018-R14 im Abschnitt Rechtsprechung |
| 5 Antragsberechtigte nicht genannt | offen gelassen: die Antragsberechtigung ist eine Tatsache (Eingabe `antrag`); im Kopf nicht ergänzt |
| 6 Zahlung nach Eröffnung | nicht geändert: Kopf sagt „nicht erfasst“, das Modell gibt deshalb `keinPfandrecht` |
| 7 Sanierungsverfahren 2027 | behoben: unter „Nicht modelliert“ genannt |
| 8 Docstring `wi_entsteht_nur_wenn` | behoben: Docstring nennt die geprüften Tatsachen |
| 9 Befund „vier Tatsachen“ | behoben: „mehrere Tatsachen“ |
| 10 `.nein`-Zweig außerhalb beider Verfahren | behoben: Satz `lb_geltung_nein_ohne_ausser_kraft` (Verwaltungsverfahren ohne Außer-Kraft-Treten) und Lesart im Kopf |
| 11 § 2 Abs 2 nicht genannt | behoben: unter „Nicht modelliert“ |
| 12 Feld-Docstrings unvollständig | offen: Wertbestimmungsmerkmale und Bauschäden stehen im Gesetz, im Modell nur als Angabe-Feld |
| 13 Gutachten-Frage nennt nur § 9 | offen: Frage nicht erweitert |
| 14 Interna in Kopftexten | behoben: Leser, Pfade und Verweis auf PR.md entfernt |
| 15 verunglückte Sätze | behoben (LBewG Lesart Verfahren) |
| 16 § 8 Abs 4-5, Art. 4 Abs 4 fehlen | behoben: unter „Nicht modelliert“ |

Zitatprüfung (`zitate.py`) nach den Änderungen: alle Normzitate gefunden. Grenzfälle des Reviews (31.12.1982 / 1.1.1983, 30.6.1992 / 1.7.1992, ohne Antrag, Konkurs ohne Erklärung, Ausgleich ohne Erklärung, Landesrecht offen) stimmen mit dem Modell überein.
