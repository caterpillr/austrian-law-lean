# Review: Gemeindehaushalt und Gemeindeaufsicht in Salzburg und Tirol, 27. 12. 2026

Gegenstand: `SbgGO/Haushalt.lean`, `SbgGO/Aufsicht.lean`, `TirGO/Haushalt.lean`, `TirGO/Aufsicht.lean`,
`Fragen/GemeindeHaushaltSbgTir.lean`. Methode: erst eigene Antworten aus den Gesetzestexten (auch den früheren Fassungen),
dann Vergleich mit dem Code. Keine Rechtsauskunft.

## Ergebnis

Zahlen und Schwellen (7,5 %, 5 %, 30 %, 10 %, 0,3 %, 5 ‰, 1 %, ein Viertel, Mitgliederzahlen), die Grenztage der Fristen und
die Fassungsgrenzen stimmen mit meinen Antworten überein. Die Antworten der Fragen stimmen für die genannten Fälle. Im RIS
nachgeprüft: § 61 Sbg. GdO mit anderem Dokument ab 9. 2. 2024, „einem Viertel“ ab 23. 12. 2026. Zwei Ergebnisse sind falsch.

## Funde

### Klasse 1 (falsches Ergebnis)

1. **`TirGO.Aufsicht.pflicht`, Konstruktor `unternehmenErrichtungErweiterung (wesentlich)`.** § 123 Abs 1 lit b: „die
   Errichtung oder die wesentliche Erweiterung wirtschaftlicher Unternehmen“. „wesentlich“ gehört nur zur Erweiterung. Mit
   `.nein` liefert das Modell `keine`, auch für die Errichtung eines kleinen Unternehmens; die ist immer genehmigungspflichtig.
   Vorschlag: Errichtung als eigener Konstruktor (`genehmigung`), Wertung nur für die Erweiterung.
2. **`SbgGO.Aufsicht.genehmigungNoetig` lässt § 69 Abs 1 Z 5 weg.** Ein Darlehen in fremder Währung über der 30-%-Grenze, das
   die 7,5 % nicht berührt, ergibt `genehmigungNoetig (.fremdfinanzierung false 200000 200000 1000000) … = some .nein`, obwohl
   `genehmigungZ5 true … = .ja`. Der Doc-Kommentar sagt dazu „ein Nein heißt nur, dass § 69 nicht greift“; § 69 greift aber.
   Vorschlag: Fremdwährung als Felder in `fremdfinanzierung` (auch `kassenkredit` prüfen) und mit `Wertung.oder` verbinden.

### Klasse 2 (wesentliche Lücke, überzogene Aussage)

3. **`SbgGO.Haushalt.einsichtswocheGewahrt` widerspricht `innerhalbEinsichtswoche` und der eigenen Lesart zu freien Tagen.**
   Kundmachung 1. 12. 2026, Tag 7 ist der Feiertag 8. 12.: Die Beispiele sagen für den 9. 12. zugleich „Woche gewahrt: `ja`“
   und „Anregung noch rechtzeitig: `offen`“. Verschiebt sich das Fristende, ist am 9. 12. nicht sicher, dass vor dem Beschluss
   eine volle Woche Einsicht bestand. Vorschlag: `ja` erst nach dem verschobenen Ende.
4. **`TirGO.Haushalt.ausgabeImProvisorium false … = .nein`.** `laeuft = false` heißt auch: der Voranschlag ist beschlossen
   (`provisoriumLaeuft … true … = some false`). Dann ist die Ausgabe nicht verboten, § 94 gilt bloß nicht. Sbg hat dafür
   `keinProvisorium`; Tirol braucht denselben Ausgang oder `.offen`.
5. **`SbgGO.Haushalt.ausgabeImProvisorium` und `einnahmeImProvisorium`.** § 58 gilt „bis zur Beschlussfassung“; die Eingabe ist
   nur `beschlossenBeiBeginn`, nach einem Beschluss im März bleibt es bei `ermaechtigt`. Z 2 verlangt außerdem
   „feststehende Mittelaufbringungen“; die Voraussetzung fehlt, jeder Betrag in Vorjahreshöhe ergibt `ermaechtigt`.
6. **Befund zum Überprüfungsausschuss überzogen** (Modulkopf `SbgGO/Haushalt.lean`, `site/befunde.md`). „Ein Verlangen …
   genügt seit dem 23. Dezember 2026 nicht mehr einem Mitglied“: In einem Ausschuss mit höchstens vier Mitgliedern ist eines ein
   Viertel und genügt weiter. Der Satz `einberufung_ein_mitglied_alt_neu` setzt `4 < m` voraus; der Text muss das nennen.
7. **`SbgGO.Haushalt.abschlussAnLandRechtzeitig` ohne § 60 Abs 6.** Die Ausnahme vom 30. April ist keine Eingabe; bei
   erheblich beeinträchtigtem Dienstbetrieb ist `some .nein` falsch. `abweichenErlaubt` steht unverbunden daneben (und gibt
   für Stichtage vor 2020 `.nein` statt `none`). Tirol führt die Pandemiejahre dagegen als `offen`.
8. **„Ohne Rechenfolge“ bzw. „nicht modelliert“ trägt nicht** (`PRUEFBLATT.md`, „Nicht modelliert“ der Tiroler Module):
   - § 119 Abs 2 TGO: Maßnahmen „innerhalb von drei Monaten den Aufsichtsbehörden mitzuteilen“, das Gegenstück zum
     modellierten § 67 Abs 3 Z 2 Sbg.
   - § 118 Abs 1 TGO: Einberufung „innerhalb einer Woche“, Sitzung „innerhalb von zwei Wochen nach der Zustellung“.
     Auch § 121 Abs 2 (drei Jahre) ist eine Frist. „Ermessen/Verfahren“ stimmt dafür nicht.
   - § 86 Abs 2 TGO: Haftungen „nur dann …, wenn sie befristet sind und der Betrag … ziffernmäßig bestimmt ist“, zwei
     Tatfragen, keine Wertungen.

### Klasse 3 (klein)

9. `SbgGO.Haushalt.verfuegungImAnsatz` gibt `some true` ohne die Voraussetzung aus § 59 („nur insoweit und nicht eher …, als
   … erforderlich“). Entweder Eingabe oder Name und Kommentar auf Ansatz und Jahr beschränken.
10. Nicht genannt, aber auch nicht modelliert: § 61 Abs 3 Z 1 (Fraktionen in gleicher Stärke), Z 4 Satz 2 (Kassenprüfung beim
    Wechsel), Abs 2 Satz 3 (Prüfbericht vorlegen), § 70 Abs 4 (Sistierung; der Modulkopf nennt sie bei den Bestimmungen),
    § 95 Abs 4 Satz 1 und 2 TGO, „unverzüglich“ in § 60 Abs 5 Sbg. `TirGO.Haushalt.buergermeisterDarfLeisten` nennt den
    Deckel „im unerlässlichen Ausmaß“ (§ 98) nicht.
11. `SbgGO.Aufsicht.massnahmenMitgeteilt`: Beginn mit dem Einlangen ist eine fest verdrahtete Lesart mit hartem `nein`; der
    nach AGENTS.md verlangte Satz, der den Unterschied zeigt, fehlt.
12. `SbgGO.Haushalt.tagesordnungsVorschlagRechtzeitig` wendet Abs 8 auf Sitzungen bis 5. 1. 2027 auch dann an, wenn der
    Vorschlag vor dem 23. 12. 2026 fällig gewesen wäre (Sitzung 28. 12., Übermittlung 27. 12.: `nein`). Dort eher `offen`.
13. „Zu §§ 55 bis 61 wurde kein Rechtssatz gefunden“ (`SbgGO/Haushalt.lean`): laut Prüfblatt wurden aus diesem Bereich nur
    §§ 58 und 61 abgefragt. Heute nachgeholt: §§ 55 und 60 (VwGH) je 0 Treffer. §§ 56, 57, 59 abfragen oder Satz einschränken.

### Klasse 4 (Prosa)

14. `TirGO.Haushalt.provisoriumLaeuft`: „prüft `ausgabeImProvisorium` nicht mit“ ist verdreht; gemeint ist, dass diese
    Funktion die Erforderlichkeit nicht prüft, sondern `ausgabeImProvisorium`.
15. `SbgGO.Aufsicht.fristBeginn`: Der offene Fall ist die äußere `none`, nicht die innere, wie der Kommentar sagt.
16. `SbgGO/Aufsicht.lean`, `## Rechtsprechung`: nennt die Abfrage, aber kein Ergebnis, obwohl `Haushalt.lean` darauf verweist.

## Stichproben

- Im Volltext erneut gelesen: §§ 62, 63, 71, 73 Sbg (keine Rechenfolge, in Ordnung), §§ 85, 86, 88, 110, 115 bis 128 TGO
  (siehe Fund 8).
- Rechtsprechung wiederholt: „GdO Tir 2001 §123“ (VwGH) ergibt 4 Rechtssätze; die Wiedergabe von Ro 2016/01/0012 J01 und J02
  in `TirGO/Aufsicht.lean` deckt sich mit dem Wortlaut.
- Nicht gebaut; die Beispiele wurden gelesen, nicht ausgeführt.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | `TirGO.Aufsicht.Beschluss`: Errichtung eigener Konstruktor, `wesentlich` nur bei der Erweiterung. |
| 2 | `SbgGO.Aufsicht.genehmigungNoetig` nimmt das Ergebnis der Z 5 als Eingabe `z5` auf. |
| 3 | `einsichtswocheGewahrt`: ja erst nach dem verschobenen Ende der Woche. |
| 4 | `TirGO.Haushalt.ausgabeImProvisorium`: Eingabe `beschlossen`, dann `offen`. |
| 5 | `SbgGO.Haushalt`: `beschlossen` am Tag der Handlung; `einnahmeImProvisorium` mit `feststehend`. |
| 6 | Befund nennt ‚mehr als vier Mitglieder‘. |
| 7 | `abschlussAnLandRechtzeitig` nimmt die Ausnahme des § 60 Abs 6 auf; `abweichenErlaubt` vor 2020 `none`. |
| 8 | Ergänzt: `haftungUebernehmbar` (§ 86 Abs 2), `einberufungRechtzeitig`, `aufsichtsSitzungRechtzeitig` (§ 118), `TirGO.Aufsicht.massnahmenMitgeteilt` (§ 119), `aufhebungNachAbs4Z1` (§ 121). |
| 9 | `verfuegungImAnsatz` mit der Wertung `erforderlich`. |
| 10 | Lücken unter ‚Nicht modelliert‘ genannt; `buergermeisterDarfLeisten` mit dem unerlässlichen Ausmaß. |
| 11 | `SbgGO.Aufsicht.massnahmenMitgeteilt`: nach drei Monaten ab Einlangen `offen`. |
| 12 | `tagesordnungsVorschlagRechtzeitig`: Sitzungen vor dem 6. Jänner 2027 bei spätem Versand `offen`. |
| 13 | §§ 55 bis 60 nachabgefragt (VwGH, LVwG), je kein Treffer; Kopf entsprechend. |
| 14 bis 16 | Docstrings und Abschnitt ‚Rechtsprechung‘ berichtigt; zu 15: der Docstring nennt die innere Antwort `none` für ‚noch nicht begonnen‘ und ist um den offenen Fall ergänzt. |
