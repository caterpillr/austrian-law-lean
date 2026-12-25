# Review: Fristen an freien Tagen (DHG, PFAG; Issue #932) und steirische Kurabgabe (Issue #968)

Inoffiziell, keine Rechtsauskunft.

## Vorgehen

Zuerst nur Gesetzestexte, Fragen und Signaturen gelesen und die Grenztage selbst bestimmt, dann das Modell verglichen. Gelesen aus dem Zwischenspeicher: §§ 6, 7 DHG, § 6 PFAG, § 6 AStG (Abs 7), Art 1 und 5 EuFrÜb, § 903 ABGB, Kurabgabegesetz 1980 §§ 1 bis 4 und 7 (mit den älteren Fassungen des § 2). Nicht neu gebaut, keine RIS-Abfrage.

## Ergebnis

Kein Fund der Klasse 1 und keiner der Klasse 2 in den geänderten Rechnungen. Die Grenztage stimmen mit dem Modell überein: Samstag und Sonntag rücken, der 24. Dezember nicht, der Karfreitag bleibt offen; Widerspruch nach § 7 DHG (Zugang 2. 1. 2027, Ende 18. 1.); PFAG-Jahrestag am freien Tag offen; Kurabgabe ab 1. 7. 2018, Alter 14/15, Minderung 49/50, Jahrestag nach lit f. **Die Aussage „Fixes #932“ trifft aber nicht zu** (Fund 1).

Die Meldung nach § 2 Abs 4 ist richtig keine Voraussetzung der Befreiung. Stichprobe zur Rechtsprechung an der gespeicherten RIS-Ausgabe des Bearbeiters (nicht neu abgefragt): VwGH 2002/17/0346 X01 bis X03 und 2010/17/0196 X02, X06, X07 sowie der Satz zur Zuzahlung (2010/17/0122) tragen, was der Kopf von `LandesAbg/KurabgabeBefreiung.lean` ihnen zuschreibt.

Drei als „no effect“ geführte Stellen: §§ 1 und 4 Kurabgabegesetz nachgelesen (Zweck; Einhebung, Haftung, Bescheid), sie ändern kein Ergebnis. §§ 5, 6, 6a liegen nicht im Zwischenspeicher und wurden nicht nachgeprüft.

## Funde

### Klasse 3

**1. #932 ist nicht vollständig erledigt.** Stand je Modul im Arbeitsbaum:

| Modul aus #932 | Stand |
|---|---|
| `DHG/Fristen` | erledigt durch diesen Beitrag |
| `BUAG/Abfertigung` | erledigt (`fristEnde`, `Regel.zivilrecht`) |
| `AHG/Haftung` | erledigt (Regel als Parameter, `Regel.zivilrecht`) |
| `WEG/Frist` | erledigt (`monatsfristEnde`); `innerhalb` rechnet ohne Verschiebung, außerhalb des Moduls nicht verwendet |
| `ABGB/Verjaehrung` | erledigt (`Sachverhalt.regel`); das nicht genannte `VerjaehrungKurzeFristen` rechnet § 1487a ausgewiesen ohne Verschiebung |
| `Faelle/Wasserschaden` | entschieden und ausgewiesen: `endeRsp` rechnet weiter nach § 903, die Gegenprobe `sonntag_art5_derselbe_tag` zeigt dasselbe Ergebnis |
| `VersVG/Beendigung`, `VersVG/Obliegenheit`, `VersVG/Praemienverzug` | erledigt |
| `VerG/Mitgliedschaft` | erledigt |
| `KHVG` | erledigt (die Rückrechnung in `Laufzeit` nutzt `abgb903` bewusst) |
| `EisbBFG/Schlichtung` | nur die Jahresfrist; siehe Fund 2 |
| `KSchG/Ruecktritt`, `KSchG/RuecktrittAblauf` | teilweise: mit Verschiebung rechnet `KSchG/RuecktrittFristende`; `Ruecktritt.rechtzeitig` und `ruecktrittsfrist` rechnen weiter das rechnerische Ende und weisen das im Kopf aus. Ende an einem Samstag, Absendung am Montag: `RuecktrittFristende` sagt `ja`, die Schablone ohne Hinderung `nein` |
| `ArbVG/Kuendigungsanfechtung` | **offen**, siehe unten |
| `AWG/Pfand` | keine Frist gefunden, nichts zu rechnen |

`ArbVG.Kuendigungsanfechtung.rechtzeitig` und `letzterTag` zählen nackte Tage; der Kopf sagt, Wochenenden und Feiertage seien nicht modelliert. Trotzdem antwortet `Fragen.Krankenstand.frage_anfechtungsfrist` sicher: „am 15. nicht mehr“. Gegenbeispiel: Zugang Samstag, 19. 12. 2026; Tag 14 ist Samstag, der 2. 1. 2027, Tag 15 ein Sonntag; nach § 169 ArbVG mit § 33 Abs 2 AVG ist noch Montag, der 4. 1., rechtzeitig (so rechnet `ArbVG/Kuendigungsverfahren`). Maßgeblich ist hier also nicht Art 5 oder § 903, sondern die schon vorhandene Rechnung. Der Fehler bestand vor diesem Beitrag.

Vorschlag: im Beitrag „Refs #932“ statt „Fixes #932“, oder die beiden Reste (ArbVG, Fund 2) mit erledigen und für KSchG im Issue festhalten, dass `RuecktrittFristende` die Entscheidung trägt.

**2. `EisbBFG.Schlichtung.ablehnungVerstaendigungFristgerecht` und `pfagAblehnungMitteilungFristgerecht`** (§ 6 Abs 7 AStG: „innerhalb von drei Wochen … zu verständigen“) rechnen weiter `≤ 21` Tage. Tag 22 ist sicher `false` bzw. `.nein`, auch wenn Tag 21 ein Samstag oder Sonntag ist; das ist eine Frist, vor deren Ablauf zu handeln ist (Art 5 EuFrÜb). Vorbestehend, aber in einem Modul, das der Beitrag als umgestellt meldet. Vorschlag: Datum verlangen oder am freien Tag `offen`, sonst als Rest zu #932 nennen.

**3. `Fragen.Dienstnehmerhaftung.frage_aufrechnung_lohn`** (vorbestehend): „ohne Widerspruch ist sie ab dem 16. Dezember zulässig“ folgt aus § 7 DHG allein. Andere Hindernisse (§ 293 Abs 3 EO, Existenzminimum) führt nur der Modulkopf. Vorschlag: „nach § 7 DHG nicht mehr ausgeschlossen; andere Grenzen, etwa das Existenzminimum, bleiben“.

### Klasse 4

**4. `Fragen/Kurabgabe.lean`:** `frage_zuzahlung`, `frage_saisonkraft`, `frage_kriegsbeschaedigt` und `frage_laenger_als_ein_jahr` nennen das Land nicht; die Antworten gelten nur in der Steiermark. Vorschlag: „in einem steirischen Kurort“ in jede Frage.

**5. `Fragen.Kurabgabe.frage_nur_kurpark`:** „Bin ich befreit? Nein“ entscheidet nur lit c; andere Ausnahmen (etwa lit b, f, g) bleiben möglich. Ein Halbsatz „aus diesem Grund nicht“ genügt.

**6. `apfAblehnungPruefen`, Kopf:** Als Gegenlesart steht nur der bloße Zeitablauf. § 6 Abs 2 PFAG misst vom Einbringen zurück („zurückliegt“); Art 1 Abs 1 letzter Satz EuFrÜb nimmt zurückberechnete Fristen aus. Das Ergebnis `jahresfristOffen` bleibt vertretbar, die Lesart sollte genannt sein.

**7. `DHG.Fristen.ausgang`, Frühjahr 2020** (vorbestehend, unter ‚Nicht modelliert‘ genannt): Für Anspruchsfristen, in die die COVID-19-Hemmung fällt, gibt die Funktion trotzdem sicher `erloschen`. Besser `offen` oder die Rechnung aus `ABGB/VerjaehrungKlage`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (#932) | Der Beitrag nennt nur „Refs #932“ und führt die Reste auf. `Fragen.Krankenstand.frage_anfechtungsfrist` nennt jetzt den Vorbehalt für Fristenden an freien Tagen (§ 169 ArbVG, § 33 Abs 2 AVG). Die Rechnung in `ArbVG/Kuendigungsanfechtung` bleibt offen. |
| 2 (AStG, drei Wochen) | Bestand vor diesem Beitrag; nicht geändert, als Rest zu #932 genannt. |
| 3 (`frage_aufrechnung_lohn`) | Antwort eingeschränkt: § 7 DHG steht nicht mehr entgegen, andere Grenzen bleiben. |
| 4, 5 (Fragen Kurabgabe) | Jede Frage nennt die Steiermark; „deshalb“ in `frage_nur_kurpark`. |
| 6 (Gegenlesart) | Im Docstring von `apfAblehnungPruefen` ergänzt. |
| 7 (Frühjahr 2020) | Bestand vor diesem Beitrag, unter ‚Nicht modelliert‘ ausgewiesen; nicht geändert. |
