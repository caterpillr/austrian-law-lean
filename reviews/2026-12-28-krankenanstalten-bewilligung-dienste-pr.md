# Review Krankenanstalten: Bewilligung, Dienste, Aufsicht (Oö. KAG 1997, SKAG 2000, StKAG 2012)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser. Zuerst wurden die Gesetzestexte, die Fragen und die Signaturen gelesen und die Antworten samt Grenztagen selbst
bestimmt, dann die Module. Das frühere Review vom selben Tag wurde erst danach gelesen und seine Korrekturen nachgeprüft. Es
wurde nichts gebaut und nichts ausgewertet (kein Lean-Lauf); die Beispiele sind von Hand aus den Definitionen abgeleitet. Keine
neuen RIS-Abfragen.

Pfade relativ zu AustrianLawLean/: `B` = …/Bewilligung.lean, `D` = …/Dienste.lean, `A` = …/Aufsicht.lean im jeweiligen
Verzeichnis (`OoeKAG`, `SKAG`, `StKAG`).

## Was stimmt

* Alle Antworten in `Fragen/KrankenanstaltenBewilligung.lean` decken sich mit den selbst bestimmten, beginnen mit Ja, Nein oder
  Offen, nennen das Land und keine Satznamen.
* Die Dokumentnummern und Fassungsdaten der Modulköpfe entsprechen den gespeicherten Dokumenten, ebenso § 13 SKAG
  (`LSB40016844`, 1. März 2015) und die Übergänge zu §§ 20a und 97 SKAG.
* Zweite Lesart zu § 4 Abs 5 StKAG: richtig zusammengeführt (Bedarf `offen`, wo die Lesarten auseinandergehen).
* Die wörtlichen Rechtssatz-Zitate stehen in den gespeicherten Texten.
* Die Punkte 1.1 bis 1.5, 2.2 bis 2.4 und 3.2 bis 3.4 des früheren Reviews sind behoben (zu 2.1 und 3.1 siehe unten).
* Stichprobe der als ohne Wirkung vermerkten Abschnitte: § 14 StKAG (Sperre), § 99 Oö. KAG (Entziehung des
  Öffentlichkeitsrechts), § 17 Oö. KAG (technische Sicherheit). Kein Fund für die modellierten Ergebnisse.

## Klasse 1 (falsches Ergebnis)

**1.1 Unterbrechung ohne Verlängerung.** `StKAG/B`, `erloschenDurchUnterbrechungGeltend` (Zeile 265 und 340). § 16 Abs 2: „Die
im Abs. 1 gesetzten Fristen können … einmal um maximal fünf Jahre verlängert werden. Durch den Antrag wird die Frist bis zur
rechtskräftigen Entscheidung erstreckt.“ Das gilt auch für Abs 1 Z 2. Bei anhängigem Antrag oder bewilligter Verlängerung sagt
das Modell trotzdem sicher „erloschen“. Die Lesart ‚bloßer Zeitablauf‘ (Zeile 45) trägt nicht, weil an der Frist eine Handlung
hängt. Vorschlag: die Funktion streichen und `StKAG.Betrieb.erloschenUnterbrechung` verwenden.

**1.2 Alte Anträge nach neuem Recht.** `StKAG/B`, `erloschenOhneBetriebsbewilligungGeltend`, Fälle `.beantragt` und `.bewilligt`
(Zeile 240 bis 250). Die Dreimonatsfrist gilt erst seit 15. November 2024; davor genügte ein »vor ihrem Ablauf« gestellter
Antrag (`LST40019872`, im Modulkopf selbst genannt). Erteilung 2. Dezember 2019, Antrag 1. Oktober 2024, Tag 7. Jänner 2025:
Ergebnis `some true`, obwohl der Antrag damals rechtzeitig war und die Frist erstreckt. `StKAG.Betrieb.antragRechtzeitig` gibt
dafür `ja`.

**1.3 Strafrahmen ohne § 22 Abs 1 VStG, gegen die vorhandenen Module.** `SKAG/A`, `hoechststrafe` (Zeile 74), und `StKAG/A`,
`hoechststrafe` (Zeile 59). Für eine seit 1. Juli 2013 begangene, gerichtlich strafbare Tat geben `StKAG.Betrieb.hoechststrafe`
und `SKAG.Betrieb.strafrahmen` (beide schon im Bestand) `verdraengt`. Die neuen Funktionen geben 4 500 Euro bzw. bei
`.errichtenOderBetreiben` 7 300 Euro. Die Lesart im Kopf von `SKAG/A` (Zeile 28, § 22 VStG nur, soweit Abs 2 es anordnet)
widerspricht `SKAG/Betrieb.lean`. Vorschlag: die neuen Strafrahmen streichen und auf die vorhandenen verweisen (Modultabelle
und Befunde nachziehen).

## Klasse 2 (zu fest oder irreführend)

**2.1 § 16 StKAG ist doppelt und verschieden modelliert.** `StKAG/B`, Zeile 213 bis 270, neben `StKAG/Betrieb.lean` (`erloschen`,
`erloschenUnterbrechung`, `antragRechtzeitig`). Die Ursache von 1.1, 1.2 und 2.2. Vorschlag: den zweiten Nachbau entfernen;
`StKAG/B` behält nur, was dort fehlt.

**2.2 Rückwärtsfrist hart gerechnet.** `StKAG/B`, `antragRechtzeitig` (Zeile 222), `antrag_monatsende`, `erloeschen_grenzen`
(Zeile 252). Ende 9. März 2025 ist ein Sonntag: Für das Erlöschen lässt das Modul offen, ob die Frist auf den 10. März rückt,
für den Antrag am 10. Dezember 2024 sagt es aber sicher „verspätet“ (`some true`). Ende 28. Februar 2025, Antrag 29. November:
vorwärts gerechnet (plus drei Monate) rechtzeitig, rückwärts nicht; das Modell sagt sicher „nein“. Beide Fälle müssen offen
sein, wie in `StKAG.Betrieb.antragRechtzeitig`.

**2.3 „darf nur erteilt werden, wenn“ ergibt ein sicheres Ja.** `SKAG/B`, `betriebGeltend` (Zeile 166), zu § 12 Abs 1: „Diese
darf nur erteilt werden, wenn …“. Hier wird nicht einmal eine Gegenlesart genannt. Vorschlag: bei erfüllten Voraussetzungen
`offen`, oder die gebundene Lesart wie bei der Errichtung nennen und mit einem Satz zeigen. Bei der Errichtung (`SKAG/B`
Zeile 102, § 7 Abs 1; `StKAG/B` Zeile 94, § 4 Abs 2 „nur erteilt werden, wenn“) ist die Lesart genannt; das Ergebnis
`erteilen` bleibt dennoch eine Lesart ohne Beleg im Modul. AGENTS.md verlangt für „nur … wenn“ kein sicheres „ja“.

## Klasse 3 (fehlende Prüfung oder Voraussetzung)

**3.1 Militärische Krankenanstalten.** `OoeKAG/B`, `bewilligungNoetigGeltend` (Zeile 295), und `SKAG/B` Zeile 241. § 91 Abs 1
Oö. KAG und § 78a Abs 1 SKAG: Die dort genannten Anstalten „bedürfen zur Errichtung keiner Bewilligung“. Das Modell sagt für
jeden Träger außer der Krankenversicherung „nötig“, und „Nicht modelliert“ nennt die Ausnahme in beiden Modulen nicht.
Vorschlag: Eingabe oder Eintrag unter „Nicht modelliert“.

**3.2 Verordnungsvorgaben beim Betrieb.** `StKAG/B`, `betriebGeltend` (Zeile 143): Die Vorgaben der Verordnungen nach §§ 23 und
24 G-ZG bzw. des Landeskrankenanstaltenplans (§ 6 Abs 1 Z 2) kommen in keinem Feld vor, außer das Feld zu den
Strukturqualitätskriterien soll sie mitmeinen; dann im Doc-Kommentar sagen.

**3.3 Anzeige vor Baubeginn.** § 4 Abs 5 Oö. KAG (Satz 2), § 11 Abs 2 SKAG, § 4 Abs 8 StKAG: weder geprüft noch als fehlend
genannt.

## Klasse 4 (Text und kleine Unschärfen)

* `OoeKAG/B` Zeile 34: VfGH B 239/06 erging zu einem selbstständigen Ambulatorium; das steht nicht dabei, und das Modul
  modelliert die bettenführende Anstalt.
* `StKAG/B` Zeile 32: LVwG 48.11-1464/2015 betraf Fondskrankenanstalten, und § 4 Abs 5 wurde dort mangels Planangaben zu den
  Großgeräten nicht angewendet; beides fehlt.
* `OoeKAG/A` Zeile 25: Der Rechtssatz zum Treffer des VwGH nennt auch § 37 Oö. KAG, nicht nur das Wiener Gesetz.
* `StKAG/D` Zeile 58 bis 60: Der Doc-Kommentar widerspricht sich (‚in beiden Bereichen oder in einem davon‘ und ‚nur in einem
  Bereich ist es offen‘). Gemeint ist: in beiden ja, in nur einem offen.
* `SKAG/D`, `bestellbarGeltend` (Zeile 62): Berufsberechtigung und fachliche Eignung sind weder Eingabe noch Annahme.
  `hauptberuflichGeltend` (Zeile 69) sagt außerhalb der Zentralkrankenanstalt „nein“, wo sich das Ausmaß nach dem Einzelfall
  richtet.
* Keine Ergänzung der Übersichtsseiten `site/fristen.md`, `site/meldepflichten.md`, `site/betraege.md`. Die Fristen und Beträge
  treffen vor allem Träger; der Paketbericht sollte sagen, warum nichts ergänzt wurde.

## Erledigung

| Punkt | Was geschah |
|---|---|
| 1.1 | Geändert: `erloschenDurchUnterbrechungGeltend` und die datierte Fassung gestrichen; es gilt `StKAG.Betrieb.erloschenUnterbrechung`. |
| 1.2 | Geändert: die Funktionen zur Verlängerung in `StKAG/Bewilligung.lean` gestrichen; es gilt `StKAG.Betrieb.erloschen` und `antragRechtzeitig`. Die Frage zur Steiermark nutzt `StKAG.Betrieb.erloschen`. |
| 1.3 | Geändert: die neuen Strafrahmen in `SKAG/Aufsicht.lean` und `StKAG/Aufsicht.lean` gestrichen, Verweis auf `SKAG.Betrieb.strafrahmen` und `StKAG.Betrieb.hoechststrafe`; Modultabelle und Kopf nachgezogen. |
| 2.1 | Geändert: kein zweiter Nachbau des § 16 StKAG mehr. |
| 2.2 | Geändert: die hart gerechnete Rückwärtsfrist ist entfallen (siehe 1.2). |
| 2.3 | Geändert: `errichtungGeltend` (Salzburg, Steiermark) und `betriebGeltend` (Salzburg, ohne Sozialversicherungsträger) antworten nach dem Wortlaut `offen`, wenn alle Voraussetzungen vorliegen; die Lesart der gebundenen Entscheidung steht getrennt (`errichtungGebunden`, `betriebGebunden`) mit Satz zum Unterschied. Der Betrieb in der Steiermark („ist zu erteilen, wenn“) bleibt `ja`. |
| 3.1 | Als Annahme ausgewiesen: militärische Anstalten (§ 91 Oö. KAG, § 78a SKAG, § 109 StKAG) unter ‚Nicht modelliert‘. |
| 3.2 | Doc-Kommentar: das Feld zur Ausstattung umfasst die Vorgaben der Verordnungen und des Landeskrankenanstaltenplans (§ 6 Abs 1 Z 2). |
| 3.3 | Anzeige vor Baubeginn unter ‚Nicht modelliert‘ genannt. |
| 4 (Rechtsprechung) | Geändert: Gegenstand von VfGH B 239/06, LVwG 48.11-1464/2015 und VwGH 2013/04/0144 ergänzt. |
| 4 (`StKAG/Dienste.lean`) | Doc-Kommentar berichtigt. |
| 4 (`SKAG/Dienste.lean`) | Berufsberechtigung und Eignung als Annahme genannt; `hauptberuflichGeltend` ist außerhalb der Zentralkrankenanstalt `offen` statt `nein`. |
| 4 (Übersichtsseiten) | Nicht ergänzt: Die Fristen und Beträge dieser Module richten sich an Rechtsträger von Spitälern, nicht an Menschen im Alltag. |

## Nachkontrolle der Korrekturen

Ein weiterer frischer Reviewer hat die Korrekturen zu diesem Bericht gegen den Gesetzestext nachgelesen: keine Funde der Klasse 1 oder 2.
Offen bleibt ein Punkt der Klasse 3: `StKAG/Betrieb.lean` nennt nicht, dass ein Ende der fünf Jahre an einem freien Tag nicht rückt (bestehendes Modul, hier nicht geändert).
