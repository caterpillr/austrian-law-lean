# Review 2026-12-25: BSpG und JournG, Vertiefung (zweite Durchsicht)

Umfang: das Paket wie in `reviews/2026-12-25-bspg-journg-vertiefung.md`, dazu die Korrekturen daraus und die letzten
Ergänzungen `uebertragungZuBewilligen` und `kundmachungskostenAnteil`. Methode: `.agents/skills/semantische-pruefung/SKILL.md`;
zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann der Diff. Kein Build (Review am Text).

## Geprüft ohne Befund

* § 15 BSpG Grenztage, § 2 Abs 1 Z 2 lit b, § 16 Abs 4, § 7 Abs 2 am Monatsende, § 9 samt Absehen, § 22 Abs 5 JournG,
  § 23 am Tag des neuen Vertrags, § 12 Abs 3 beidseitig. Die Fragen zu den Journalisten stimmen mit den eigenen Antworten.
* `uebertragungZuBewilligen` (§ 13 Abs 2 Satz 2) und `kundmachungskostenAnteil` (§ 22 Abs 5 Satz 2) übersetzen ihren Satz
  richtig; zu beiden siehe die Befunde 5 und 7.
* Nochmals gelesen, als ohne Wirkung oder Organisation geführt: §§ 12 und 14 BSpG, § 15 JournG. Kein Fund.
* § 2 Abs 1 BSpG zum 7. Juli 2022 und § 4 zum 10. Dezember 2021 im RIS nachgelesen.
* Rechtsprechung wiederholt: `judikatur "JournG §12" --gericht Justiz`, 0 Treffer (nur Rechtssätze).

## Klasse 1

Keine.

## Klasse 2

1. **`JournG/Arbeitsvertrag.lean`, `mutwillensstrafeZulaessig` und § 12 Abs 4: doppelt modelliert, Köpfe widersprechen dem
   Bestand.** `JournG.Veraeusserung.mutwillensstrafe` rechnet § 12 Abs 3 Satz 2 schon (samt `mutwille_grenze`), und
   `JournG.Veraeusserung.massgeblich` bildet die Bindung nach § 12 Abs 4 ab. Der neue Kopf führt Abs 4 als „nicht
   modelliert“ (auch `@nicht-modelliert …/p12/abs4`), und der geänderte Kopf von `Veraeusserung` verweist für die
   Mutwillensstrafe auf `JournG.Arbeitsvertrag`, obwohl die Funktion weiter in `Veraeusserung` steht. Vorschlag:
   `mutwillensstrafeZulaessig` über `Veraeusserung.mutwillensstrafe` definieren (nur der Stichtag kommt dazu) oder streichen;
   Abs 4 auf `Veraeusserung.massgeblich` verweisen; den Verweis in `Veraeusserung` berichtigen.
2. **`BSpG/Konzession.lean`, `werbungOhneEffektivzins`: doppelt modelliert.** `BSpG.Zinsen.werbungErfuelltPflicht` ist
   dieselbe Regel des § 4 Abs 3 (verneint). Vorschlag: Funktion und `werbung_faelle` streichen, im Docstring von
   `bedingungsMaengel` mit `@nicht-modelliert …/p4/abs3` auf `BSpG.Zinsen` verweisen (oder die bestehende Funktion aufrufen).
3. **`Fragen/BausparkassenAufsicht.lean`, `frage_bspg_alte_tat`: Die Antwort lässt eine Bestrafung heute möglich
   erscheinen.** „Kann die Strafe heute bis zu 60 000 Euro betragen? Nein … 30 000 Euro“. Für eine Tat im Jänner 2012 ist
   die dreijährige Frist der Strafbarkeitsverjährung (§ 31 Abs 2 VStG, `NOR40205633`) längst abgelaufen, außer es gab nicht
   einzurechnende Zeiten. Die Verjährung steht nur im Modulkopf unter „Nicht modelliert“. Vorschlag: nach der Höchststrafe
   „für diese Tat“ fragen und in der Antwort sagen, dass die Verjährung (§ 31 VStG) nicht geprüft ist und nach drei Jahren
   in der Regel keine Bestrafung mehr möglich ist.

## Klasse 3

4. **`JournG/FreieMitarbeiter.lean`, „Nicht modelliert“: Die Kosten nach § 20 Abs 3 Satz 2 sind aus der Liste gefallen.**
   Die alte Zeile nannte „die Kosten der Kundmachung“, die neue nicht mehr. `kundmachungskostenAnteil` trägt nur § 22 Abs 5
   Satz 2. Die Kosten der Kundmachung des Abschlusses („von den vertragschließenden Parteien zu gleichen Teilen“) sind
   damit weder modelliert noch ausgewiesen. Vorschlag: wieder unter „Nicht modelliert“ nennen oder mit derselben Funktion
   und `@key …/p20/abs3/satz2` abdecken.
5. **`JournG/Gesamtvertraege.lean`: zwei Funktionen für denselben Satz.** `kundmachungskostenAnteil` (mit Tag) und
   `kostenanteil` (ohne Tag, mit Rest) rechnen beide § 22 Abs 5 Satz 2. Vorschlag: `kostenanteil` samt `kosten_faelle`
   streichen und die Liste „Funktionen ohne Tag“ anpassen.

## Klasse 4

6. **`JournG/Gesamtvertraege.lean`, Kopf:** „Für frühere Tage antworten die Funktionen `none`“ (`## Geltungsbeginn`) stimmt
   nicht: `erloeschenstag` gibt den eingegebenen Tag auch vor dem 1. September 1999 zurück,
   `erloeschensKundmachungRechtzeitig` antwortet für solche Tage `some .offen`. Vorschlag: den Satz auf die Funktionen mit
   Stichtag (`erstrecktSich`, `giltFuerMitarbeiter`, `wirktNach`) beschränken und die beiden anderen nennen.
7. **`BSpG/Konzession.lean`, „Nicht modelliert“:** „§ 13 Abs 2 Satz 2 und 3“ ist überholt, Satz 2 ist mit
   `uebertragungZuBewilligen` modelliert. Vorschlag: nur Satz 3 und Abs 3 nennen.
8. **`BSpG/Konzession.lean`, `bausparkasse_zustimmung_unerheblich`:** ein `rfl`-Satz ohne Docstring, steht als Schlüsselsatz
   in Modultabelle und Befunden (wie Befund 13 des ersten Reviews). Vorschlag: als ausgewiesen kennzeichnen und in der
   Tabellenzeile durch `ohne_bewilligung_unwirksam` ersetzen.
9. **`BSpG/Geschaeft.lean`, „Frühere Fassungen“:** „nicht oder nur eingeschränkt genannt“ ist vage. Die Fassung zum
   7. Juli 2022 (`NOR40155590`) sagt in Z 4: § 1 Abs 1 Z 9 BWG „eingeschränkt auf die Ausgabe von Pfandbriefen und
   fundierten Bankschuldverschreibungen“. So schreiben.
10. **`site/befunde.md`, Eintrag zu Bausparkassen und Journalismus:** Der Gesamtvertrag wirkt für Nichtmitglieder nach
    § 19 Abs 3 nur, solange für sie kein anderer Gesamtvertrag abgeschlossen ist. Diesen Halbsatz ergänzen.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | `mutwillensstrafeZulaessig` baut auf `JournG.Veraeusserung.mutwillensstrafe` auf (nur der Stichtag kommt dazu); § 12 Abs 4 verweist auf `massgeblich`; Kopfverweis berichtigt. |
| 2 | `werbungOhneEffektivzins` und `werbung_faelle` entfernt; § 4 Abs 3 verweist auf `BSpG.Zinsen.werbungErfuelltPflicht`. |
| 3 | Frage zur alten Tat fragt nach der damaligen Höchststrafe und nennt die Verjährung nach § 31 Abs 2 VStG als nicht geprüft. |
| 4 | § 20 Abs 3 Satz 2 steht wieder unter „Nicht modelliert“. |
| 5 | `kostenanteil` und `kosten_faelle` entfernt, `kundmachungskostenAnteil` bleibt. |
| 6 | Abschnitt „Geltungsbeginn“ nennt, welche Funktionen den Stichtag prüfen und welche nicht. |
| 7 | „Nicht modelliert“ nennt nur noch § 13 Abs 2 Satz 3 und Abs 3. |
| 8 | Der Satz ist als ausgewiesen gekennzeichnet und steht nicht mehr in der Modultabelle. |
| 9 | Wortlaut der früheren Fassung zum Emissionsgeschäft übernommen. |
| 10 | Befund um die Einschränkung des § 19 Abs 3 ergänzt. |

## Nachtrag: Endkontrolle

Zwei Formulierungen berichtigt (`frage_bspg_alte_tat`; Docstring von `sondervereinbarungZulaessigNach17`). Definitionen mit
den Gesetzestexten verglichen: kein Fund der Klasse 1 oder 2.
