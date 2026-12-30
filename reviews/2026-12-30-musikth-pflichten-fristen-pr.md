# Review: MusThG, Ausbildung, Eintragung, Berufspflichten, Strafen (zweite Lesung)

**K1: 1 · K2: 3 · K3: 5**

Gegenstand: `MusThG/Ausbildung`, `Eintragung`, `Pflichten`, `Strafen` und `Fragen/MusiktherapiePflichten`. Geprüft gegen den
gespeicherten RIS-Gesamttext (Fassung vom 30. Dezember 2026) und die gespeicherten früheren Fassungen der §§ 15, 17, 20, 30, 34 und 35,
ohne Lean-Build. Zuerst wurden aus Gesetzestext, Fragen und Signaturen eigene Antworten samt Grenztagen aufgeschrieben, dann Satz für
Satz mit den Definitionen verglichen; das erste Review wurde erst danach gelesen. Die Gegenbeispiele sind von Hand gerechnet.
Inoffiziell, keine Rechtsauskunft.

Klassen: K1 falsches Ergebnis, K2 sachlicher Widerspruch oder überzogene Aussage, K3 fehlende Abdeckung oder kleinere Unschärfe.

## K1 (falsches Ergebnis)

**K1-1 `MusThG/Eintragung.lean`, `eintragungsausgang`: `eintragen` trotz laufender Sperre nach § 17 Abs 11.**
„… eine Wiedereintragung in die Musiktherapeutenliste frühestens nach Ablauf von fünf Jahren nach rechtskräftiger Entziehung der
Berufsberechtigung möglich.“ Die Funktion kennt die frühere Entziehung nicht. Gegenbeispiel: Entziehung mangels Vertrauenswürdigkeit,
rechtskräftig am 16. 3. 2026, neue Anmeldung 2027, Vertrauenswürdigkeit inzwischen `ja`: `eintragungsausgang` gibt `.eintragen`, während
`wiedereintragungW` im selben Modul für denselben Fall `nein` gibt. Weder Docstring noch Modulkopf sagen, dass die Sperre nicht geprüft ist.
Vorschlag: das Ergebnis von `wiedereintragungW` als Eingabe in `eintragungsausgang` führen (`nein` ergibt `.versagen`), oder die Funktion
ausdrücklich auf Erstanmeldungen ohne frühere Entziehung beschränken (Docstring und `## Annahmen`).

## K2 (Widerspruch, überzogene Aussage)

**K2-1 `MusThG/Strafen.lean`, Modulkopf, Fassungszeile: „§ 35 (`NOR40261761`), in Kraft seit 1. 7. 2009“.**
Das Dokument `NOR40261761` ist seit 1. 5. 2024 in Kraft (BGBl. I Nr. 49/2024). Der Abschnitt „Geltungsbeginn“ nennt selbst eine frühere
Fassung bis 30. 4. 2024. Seit 1. 7. 2009 gelten die Strafrahmen dem Inhalt nach, nicht dieses Dokument.
Vorschlag: „§ 35 (`NOR40261761`), in Kraft seit 1. 5. 2024“.

**K2-2 `MusThG/Eintragung.lean`, `erledigungRechtzeitigW`: `offen`, wo beide Lesarten `ja` ergeben.**
Langen die Auskünfte nicht oder erst nach drei Monaten ein, ist nur offen, ob die Hemmung nach drei Monaten endet (§ 22 Abs 1 Satz 3)
oder weiterläuft (Satz 2). Mindestens drei Monate ist die Frist in beiden Lesarten gehemmt. Gegenbeispiel:
`erledigungRechtzeitigW ⟨2026,3,10⟩ ⟨2026,7,20⟩ (.am ⟨2026,4,1⟩ none)` gibt `offen`; nach der engeren Lesart endet die Frist aber erst
am 9. 10. 2026 (10. 7. plus 91 gehemmte Tage), die Erledigung am 20. 7. ist also sicher rechtzeitig. Das Beispiel mit dem 11. 7. legt
dieses `offen` fest.
Vorschlag: in diesen Fällen bis zum Ende mit dreimonatiger Hemmung `ja`, danach `offen`; Beispiele anpassen.

**K2-3 `MusThG/Pflichten.lean`, `onlineVonParagraph27aGedecktW`, und `Fragen`, `frage_musiktherapie_telefon`: eine Lesart des § 27a Abs 1 ohne Gegenlesart.**
„… IT-gestützt (Informationstechnologie-gestützt) oder fernmündlich jeweils synchrone audio- und videobasierte Musiktherapie erbringen“.
Verlangt man auch bei „fernmündlich“ ein Bild, bleibt für das Wort neben „IT-gestützt“ kaum ein Anwendungsfall. Vertretbar ist daher auch
die Lesart, dass „audio- und videobasiert“ auf die beiden Wege verteilt zu lesen ist und das Telefongespräch gedeckt sein kann. Der Code
entscheidet fest (`nein`), die Antwort sagt „erlaubt es jedenfalls nicht“, und der Kopf nennt keine Gegenlesart (AGENTS.md, offene
Lesarten).
Vorschlag: rein fernmündlich als `offen` führen; oder die Lesart mit Gegenlesart benennen, ein Beispiel dazu und in der Antwort
„jedenfalls“ streichen.

## K3 (fehlende Abdeckung, kleinere Unschärfen)

**K3-1 §§ 6 Abs 3, 7 Abs 2 und 8 fehlen, ohne ausgewiesen zu sein.**
Sie sind keine bloße Beschreibung des Tätigkeitsbilds. § 7 Abs 2 verlangt bei Krankenbehandlung und Rehabilitation eine Zuweisung „vor
oder nach der ersten, jedenfalls vor der zweiten“ Behandlung. § 8 erlaubt die mitverantwortliche Ausübung nur im Arbeitsverhältnis, nach
Anordnung und unter Supervision. § 6 Abs 3 bestimmt, was „berufsmäßig“ heißt, also den Tatbestand des § 35 Abs 1. Keines der Module
führt diese Stellen, auch nicht unter „Nicht modelliert“.
Vorschlag: unter `@nicht-modelliert` mit Grund aufnehmen, oder § 7 Abs 2 und § 8 als kleine Funktionen ergänzen.

**K3-2 `MusThG/Berechtigung.lean`, `## Nicht modelliert`: veraltete Einträge.**
`@nicht-modelliert 20005868/p35` und `… p17: Entziehung der Berufsberechtigung (Verfahren)` stehen neben den neuen `@key`-Tags in
`Strafen` und `Eintragung`.
Vorschlag: den Eintrag zu § 35 streichen (auf `AustrianLawLean.MusThG.Strafen` verweisen), den zu § 17 auf die nicht modellierten Absätze
beschränken. Dabei auch die Lesart „schon vor dem Bescheid `nein`“ gegen `entziehungsschritt` (`.massnahmen`) lesen.

**K3-3 `MusThG/Pflichten.lean`, `mindestEinheiten`: der dritte Jahrestag.**
`mindestEinheiten .p37 ⟨2010,1,1⟩ ⟨2013,1,1⟩` gibt `some 90`. Drei Jahre ab der Eintragung am 1. 1. 2010 schließen nach der Zählweise,
die das Paket sonst verwendet (der gleich bezeichnete Tag gehört noch zur Frist, vgl. `wiedereintragungW`), den 1. 1. 2013 ein. Ein
Zeitraum, der an diesem Tag beginnt, liegt also noch teils im Sonderzeitraum.
Vorschlag: `none` auch am Jahrestag, `some 90` ab dem Folgetag.

**K3-4 `MusThG/Eintragung.lean`, `erledigungsfristEnde`: Auskunft schon vor den vollständigen Unterlagen.**
Langt die Auskunft ein, bevor die Unterlagen vollständig sind, gibt es nichts zu hemmen. `erledigungRechtzeitigW ⟨2026,3,10⟩
⟨2026,7,13⟩ (.am ⟨2026,3,2⟩ (some ⟨2026,3,5⟩))` gibt `offen`, obwohl die Frist am Freitag, dem 10. 7. 2026, geendet hat.
Vorschlag: bei `einlangen ≤ vollstaendig` wie `.keines` rechnen.

**K3-5 `MusThG/Pflichten.lean`, `@key 20005868/p29/abs2`: Satz 2 nicht abgebildet.**
`rechnungspflicht` bildet Satz 1 ab. Satz 2 (Rechnung nach objektiven, nichtdiskriminierenden Kriterien) fehlt und steht nicht unter
„Nicht modelliert“.
Vorschlag: Schlüssel auf `satz1` verengen und Satz 2 unter `@nicht-modelliert` führen.

## Ohne Fund

Die Zahlen und Wege der §§ 9 und 10; die Liste des § 35 Abs 3 Z 1 und die drei Strafrahmen; Versicherungssumme und Nachhaftung (§ 34);
die Sachverhalte des § 24 Abs 1; das Alter der Nachweise (§ 20 Abs 3 und 4, § 15 Abs 2 Z 1); die Sperre in `wiedereintragungW` mit den
Tagen 16. und 17. 3. 2031; die übrigen sechs Fragen. Stichprobe der als wirkungslos eingestuften Bestimmungen: bei §§ 34a bis 34e, 19
und 37a keine fehlende Rechenregel für die modellierten Funktionen; bei §§ 6 bis 8 siehe K3-1.


## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| K1-1 | Behoben: `eintragungsausgang` hat die Eingabe `abs11NichtEntgegen`; Beispiele zur Sperre. |
| K2-1 | Behoben: Kopf nennt den 1. 5. 2024. |
| K2-2 | Behoben: Bei fehlender oder verspäteter Auskunft zählt die Hemmung von drei Monaten als sicher. |
| K2-3 | Behoben: Feld `nurFernmuendlich`; nur fernmündlich ist `offen`, beide Lesarten genannt, Frage angepasst. |
| K3-1 | Behoben: §§ 6 Abs 3, 7 Abs 2, 8 unter „Nicht modelliert“. |
| K3-2 | Behoben: veraltete Marken in `Berechtigung.lean` entfernt. |
| K3-3 | Behoben: Am dritten Jahrestag `none`. |
| K3-4 | Behoben: Auskunft vor vollständigen Unterlagen hemmt nicht. |
| K3-5 | Behoben: Schlüssel auf Satz 1, Satz 2 als nicht modelliert. |
