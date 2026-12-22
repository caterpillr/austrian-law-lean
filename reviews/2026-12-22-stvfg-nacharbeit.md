# Review: StVfG, Errichtung, Wirksamkeit, Erneuerung und Fragen (22. 12. 2026)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/StVfG/Errichtung.lean`,
`AustrianLawLean/StVfG/Wirksamkeit.lean`, `AustrianLawLean/Fragen/Sterbeverfuegung.lean`, gegen die Gesamtfassung des StVfG
vom 22. 12. 2026, die Altfassungen der §§ 8 und 10, VfGH G 229/2023 und die Materialien (ErläutRV 525 d.B., AB 567 d.B.
XXVIII. GP). Die Funde 1 bis 4 sind mit `#eval` bzw. am Code nachvollzogen. Keine Rechtsauskunft.

Kein Fund der Klasse 1.

## Klasse 2: Widerspruch zwischen Prosa und Rechnung

### 1. Annahme 4 und der 31. 5. 2025 (`Wirksamkeit.wirksamAm`, `Wirksamkeit.aufhebung_grenze`, Zeilen 91 ff., 205, 369)

Annahme 4 sagt: Eine Verfügung, deren Jahr schon vor dem 1. 6. 2026 abgelaufen war, lebt nicht wieder auf. Bei einer
Errichtung am 31. 5. 2025 läuft das Jahr mit Ablauf des 31. 5. 2026 ab, also vor dem 1. 6. 2026. Der Code verlangt aber nur
`Datum.le letzterTagStammfassung (jahresende …)`, und `aufhebung_grenze` legt fest, dass diese Verfügung im Juni 2026
wirksam bleibt. Ablauf des Jahres und Wirksamwerden der Aufhebung fallen auf denselben Augenblick („mit Ablauf des
31. Mai 2026“). Für den Ablauf noch unter der Stammfassung spricht Annahme 4 selbst (dazu Art 140 Abs 7 B-VG, in diesem
Review nicht im RIS nachgelesen).

Vorschlag: `Datum.lt` statt `Datum.le` (nicht wieder wirksam) und die Gegenlesart nennen, oder den Grenztag ausdrücklich als
offen führen. Docstring und Satz angleichen.

### 2. „Wer später erneuert, hat eine Lücke“ (`Wirksamkeit`, Befunde, Zeilen 70 f.)

Der Allsatz ist falsch. Gegenbeispiel: errichtet am 5. 1. 2026, erneuert am 6. 1. 2027 (nach dem letzten Tag).
`wirksamAm` ist am 5. 1. 2027 und am 6. 1. 2027 `true`, es gibt keine Lücke. `spaete_erneuerung_luecke` zeigt nur den Fall
1. 3. 2027.

Vorschlag: „Wer erst nach dem Tag nach dem letzten Tag erneuert, hat eine Lücke“ (mit Satz) oder „Eine spätere Erneuerung
kann eine Lücke lassen (Beispiel)“.

## Klasse 3: überzogene Behauptungen und fehlende Teile

### 3. Tage vor dem Inkrafttreten (`Errichtung.pruefe`, Annahme 5, Zeile 101)

„Das StVfG gilt seit 1. Jänner 2022; frühere Tage prüft das Modell nicht.“ `pruefe` hat keine solche Schranke: Mit
Aufklärungen am 2. und 9. 11. 2020 und Errichtung am 1. 3. 2021 ergibt sich `zulaessigImModell`.

Vorschlag: eigener Ausgang (nicht anwendbar) vor allen anderen Prüfungen, mit Grenzsatz 31. 12. 2021 / 1. 1. 2022.

### 4. Aufklärung über die Behandlungsalternativen ist an die zwei Aufklärungen nicht gebunden (`Errichtung.reihenfolgeEingehalten`)

§ 7 Abs 1 und 3: Über die Alternativen klärt eine der zwei ärztlichen Personen auf; § 8 Abs 1 zählt ab der ersten
ärztlichen Aufklärung. Das Modell prüft nur `behandlungsaufklaerung ≤ errichtung`. Gegenbeispiel:
`behandlungsaufklaerung` 1. 1. 2026, `ersteAufklaerung` 2. 11. 2026, Errichtung 1. 2. 2027 ergibt `zulaessigImModell`,
obwohl dann die „erste“ Aufklärung nicht die erste wäre. Dasselbe gilt für `weitereBehandlungsaufklaerung`.

Vorschlag: mindestens `ersteAufklaerung ≤ behandlungsaufklaerung` (auch für die weitere) in die Reihenfolge aufnehmen, oder
die Lesart (Gleichheit mit einem der beiden Tage bzw. spätere Gespräche zulässig) als Annahme nennen.

### 5. Titel nennt einen Bezug, den das Modul nicht modelliert (`Wirksamkeit`, Zeile 4)

Die Überschrift lautet „Wirksamkeit, Erneuerung und Bezug des Präparats“. Unter `## Nicht modelliert` steht, dass § 11
nicht modelliert ist. Vorschlag: „und Bezug des Präparats“ streichen.

### 6. Vorgabe des VfGH „am Modell geprüft“ (`Wirksamkeit.vfgh_vorgabe_erneuerung`, `aerztlichePersonen`, Zeilen 39, 80, 300)

`aerztlichePersonen` ist eine eigene Tabelle mit den Zahlen 1 und 2 und hängt weder an `pruefeErneuerung` noch an `pruefe`.
Der Satz faltet nur diese Definition aus. Er kann die Umsetzung der Vorgabe nicht prüfen; eine Änderung an der Erneuerung
ließe ihn gelten. Die Befunde sagen „ausgewiesen“, der Abschnitt `## Rechtsprechung` führt ihn dagegen als Satz „über den
Wortlaut hinaus … am Modell geprüft“. Damit hat keines der beiden Module einen echten Rechtsprechungssatz.

Vorschlag: „am Modell geprüft“ streichen, oder den Satz über `pruefeErneuerung` formulieren (eine Bestätigung genügt bis
fünf Jahre nach der Errichtung für `fristgerecht`).

### 7. Antworten sagen mehr als ihre Sätze (`Fragen.Sterbeverfuegung`)

* `frage_fruehe_erneuerung`: „Sie gilt erst ab 6. Jänner 2027“ beweist der Satz nicht, und das Modell unterscheidet es
  nicht (`wirksamAm` ist davor wegen der Errichtung `true`; `deckt` rechnet die Erneuerung ab dem 22. 12. 2026). Der Satz
  stützt sich hier auf § 8a Abs 2; das sollte in der Antwort als Gesetzeswortlaut und nicht als Modellergebnis erkennbar
  sein.
* `frage_wartefrist`: „nach der anderen ab 26. Jänner“ steht nicht im Satz (dort nur der 25. mit `wartefristLaeuft`).
  Den 26. als Konjunkt ergänzen (`Errichtung.wartefrist_grenze_regel` hat ihn).

### 8. Inlandsbezug bei der Erneuerung fehlt unter „Nicht modelliert“ (`Wirksamkeit.pruefeErneuerung`)

§ 1 Abs 2 verlangt ihn ausdrücklich auch für die Erneuerung. `pruefeErneuerung` prüft ihn nicht, und die Liste nennt nur
§ 6 Abs 1 und 2 sowie Form, Dokumentation und Register. Vorschlag: § 1 Abs 2 dort nennen oder als Eingabe führen.

### 9. Befundtitel „Früh erneuern bringt nichts“ (`Wirksamkeit`, Zeile 63)

Bewiesen ist nur, dass eine frühere Erneuerung nie später endet (`fruehe_erneuerung_nie_laenger`). Eine Erneuerung vor
dem letzten Tag sichert nach `rechtzeitig_lueckenlos` den lückenlosen Anschluss, „bringt nichts“ sagt mehr. Vorschlag:
„Früh erneuern verlängert die Wirksamkeit nicht“.

## Klasse 4: kleinere Unschärfen

10. `Errichtung.alle_ausgaenge`: „Jeder Ausgang der Prüfung wird erreicht“; der Satz selbst zeigt fünf Ausgänge, die
    übrigen stehen in anderen Sätzen. Docstring anpassen.
11. `Wirksamkeit.aerztliche_personen_beispiele`: „an den freien Tagen davor offen“; der 7. 1. 2031 ist ein Werktag (der
    erste nach dem Ende, deshalb offen). Richtig: „am 6. und 7. 1. 2031 offen“.
12. `Wirksamkeit`, „Nicht modelliert“, Zeile 101: »droht« steht in der Form für Rechtsprechungszitate; richtig ‚droht‘.
13. `Wirksamkeit`, Befund „Höchstens bis ein Jahr nach dem fünften Jahrestag“: gilt für `fristgerecht`; die offenen Tage
    nach dem Jahrestag (`erneuerung_freier_tag`) sind nicht erfasst. Ein Halbsatz genügt.
14. Grenzfall ohne Beispiel: zweite Aufklärung vor der ersten (`reihenfolgeEingehalten`); Bestätigung nach dem Tag der
    Erneuerung ausgestellt (`bestaetigungUngueltig`).

## Ohne Befund

* §§ 1, 6, 7 Abs 1, 8 Abs 1, 8a Abs 1, 10 Abs 2: Schwellen 84 und 14 Tage, ein Jahr, fünf Jahre, je beidseitig belegt.
  Die Reihenfolge in `pruefe` und `pruefeErneuerung` stellt feststehende Mängel vor offene Punkte.
* § 14 Abs 2: Fünfjahresgrenze nur für Errichtungen ab der Novelle, § 8a und § 10 Abs 2 auch für ältere Verfügungen,
  Erneuerung vor ärztlichen Personen ab 1. 2. 2027, alte Bestätigungen für die Errichtung nach Datum, für die Erneuerung
  offen.
* Fristenden: Jahr und Fünfjahresfrist an freien Tagen offen (`fristRechtzeitig`); Wartefrist und Wirksamkeit als bloßer
  Zeitablauf nicht verschoben, je mit Gegenlesart. Die genannten Wochentage stimmen.
* Zwei Aufklärungen über die Alternativen: offen, wenn die Zählungen verschieden ausgehen; als Lesart ausgewiesen.
* Fragen: dritte Person, nur Gültigkeit, Antworten beginnen mit Ja, Nein oder Offen. Nirgends im Paket steht, wie, wo oder
  in welcher Menge ein Präparat bezogen oder eingenommen wird. § 7 Abs 2 (Einleitungssatz und Z 4) ist wörtlich zitiert.
* Die geprüften Zitate aus VfGH G 229/2023 und den Materialien stimmen mit den Volltexten überein.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `wirksamAm`: nach der Aufhebung nur, wenn das Jahr erst nach dem 31. 5. 2026 geendet hätte (`Datum.lt`); `aufhebung_grenze` neu. |
| 2 | Befund zur späteren Erneuerung eingeschränkt: Eine Erneuerung am Tag nach dem Ablauf schließt noch an. |
| 3 | Neuer Ausgang `vorInkrafttreten`, Beispiel in `alle_ausgaenge`. |
| 4 | `reihenfolgeEingehalten` verlangt, dass keine Aufklärung über die Alternativen vor der ersten Aufklärung liegt. |
| 5 | Überschrift berichtigt. |
| 6 | `aerztlichePersonen` entfernt; `vfgh_vorgabe_erneuerung` ist jetzt ein allgemeiner Satz über `pruefeErneuerung`. |
| 7 | Frage zur frühen Erneuerung kennzeichnet den Beginn als Gesetzesfolge, die das Modell nicht eigens prüft; `frage_wartefrist` um den 26. 1. 2027 ergänzt. |
| 8 | Inlandsbezug bei der Erneuerung unter „Nicht modelliert“. |
| 9 | Befundtitel: „Früh erneuern verlängert nicht“. |
| 10 bis 12, 14 | Docstrings, Anführungszeichen und Beispiele berichtigt (`bestaetigung_nach_erneuerung`). |
| 13 | Der Befund nennt fristgerechte Erneuerungen; über offene Tage sagt der Satz nichts. |

## Zweite Prüfung (nur die Lean-Aussagen) und blinde Nachrechnung, 22. 12. 2026

Ein zweiter, unabhängiger Prüfer hat die Aussagen der drei Module geprüft, ein dritter die sechs Fragen nur aus dem Gesetzestext
beantwortet. Keine unerfüllbaren Voraussetzungen, Ton in Ordnung.

| Fund | Klasse | Was geschah |
| --- | --- | --- |
| `pruefeErneuerung` nahm eine Erneuerung vor der Errichtung an | 1 (nur bei unmöglicher Eingabe) | Neuer Ausgang `vorErrichtung`, Beispiel in `erneuerung_grenzen`. |
| Titel „Früh erneuern verlängert nicht“ | 2 | Jetzt: reicht nie weiter als eine Erneuerung am letzten Tag. |
| Befund zur Vorgabe des VfGH nennt die Bedingungen nicht | 3 | Bedingungen genannt; „die Fristen sind eingehalten“. |
| Sätze, die nur aus der Definition folgen, als Befunde | 3 | Als ausgewiesen gekennzeichnet, zu einem Befund zusammengefasst, aus der Modultabelle genommen. |
| Fünfjahresgrenze „nicht rückwirkend“ nur an einem Datumspaar | 3 | Allsatz `vor_novelle_keine_fuenfjahresgrenze`. |
| Befunde zu freien Tagen ohne ihre Bedingungen | 4 | Ergänzt. |
| Anschluss am Tag nach dem Ablauf ohne Beispiel | 4 | Beispiel in `spaete_erneuerung_luecke`. |

Die blinde Nachrechnung stimmt bei den Fragen zur Wartefrist, zum Ablauf, zur Lückenlosigkeit und zum freien Tag mit dem Modell
überein. Zur frühen Erneuerung und zur Altverfügung am 1. August 2026 ließ sie ‚offen, eher nein‘; das Modell sagt Nein. Sie kannte
die Materialien nicht, die beide Punkte im Sinn des Modells beantworten (ErläutRV 525 d.B., ‚Zu Z 4 (§ 8a)‘ und ‚Zu Z 8 (§ 14)‘).


## Schlussprüfung, 22. 12. 2026

Gesetzestext, Definitionen und Satzaussagen sind nochmals Satz für Satz verglichen, ohne neuen Fund der Klasse 1 oder 2. Eine
Ergänzung (Klasse 3): `Wirksamkeit` begründete das offene Fristende an einem freien Tag nur mit RS0017550. Der Dateikopf nennt jetzt auch
die Rechtsprechung zu allen materiellen Fristen des Privatrechts (`Grundlagen.Fristende`), die für den nächsten Werktag spricht, und das
Beispiel der Materialien, das dagegen steht.
