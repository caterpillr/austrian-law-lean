# Review vor dem PR: Feuerwehrgesetze der Länder, Funktionen (28. Dezember 2026)

Inoffiziell, keine Rechtsauskunft.

Vorgehen: zuerst Normtexte aus dem Zwischenspeicher, Fragetexte und Signaturen mit eigenen Antworten, dann Modell und
Diff, zuletzt das frühere Review `reviews/2026-12-28-feuerwehr-laender-funktionen.md`. Dort Erledigtes ist nicht
wiederholt. Kein `lake build`; Ergebnisse sind aus den Definitionen abgelesen.

Kurzurteil: kein Fund der Klasse 1. Die zehn Fragen decken sich mit den Blindantworten. Zwei sachliche Widersprüche
(Funde 1 und 2), die vor dem PR behoben werden sollten.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine Funde.

## Klasse 2: sachliche Widersprüche

### 1. Stmk: Wahlversammlung, Bekanntgabe an den Bürgermeister verlangt keine Tagesordnung

Datei: `AustrianLawLean/StmkFwG/Funktionen.lean`, `bekanntgabeRechtzeitig`.

Wortlaut § 8 Abs 5 letzter Satz: „Der Zeitpunkt der Wahlversammlung ist dem Bürgermeister ebenfalls mindestens 14 Tage
vorher schriftlich bekannt zu geben.“ § 12 Abs 5 letzter Satz sagt dasselbe für Betriebsinhaber und Bürgermeister. Die
Tagesordnung (und den Ort) verlangt für die Wahlversammlung erst Abs 6, gegenüber Bereichs- und
Abschnittsfeuerwehrkommandant.

Der Docstring erklärt `inhaltVollstaendig` als „Zeitpunkt, Tagesordnung und, wo Abs 6 es verlangt, der Ort“. Wer danach
für den Bürgermeister bei einer rechtzeitigen schriftlichen Mitteilung ohne Tagesordnung `false` eingibt, erhält
`some .nein`, obwohl § 8 Abs 5 erfüllt ist.

Vorschlag: Docstring ändern auf „alles, was die Bestimmung für den jeweiligen Empfänger verlangt; für die
Wahlversammlung gegenüber Bürgermeister und Betriebsinhaber nur der Zeitpunkt“.

### 2. Ktn: Reserve bei der Stellvertreterwahl erhält `nein`, obwohl der Docstring die Frage offen lässt

Datei: `AustrianLawLean/KtnFwG/Funktionen.lean`, `Abstimmung`, `wahlrecht`.

Wortlaut § 59 Abs 5 Satz 1: „Die Bestimmungen der Abs. 1 bis 4 gelten sinngemäß für die Wahl des Stellvertreters des
Ortsfeuerwehrkommandanten.“ Nach Abs 1 wählen „die aktiven Mitglieder und die Mitglieder der Reserve“.

Der Docstring sagt, ob die Reserve bei der Stellvertreterwahl mitwählt, sei „hier nicht entschieden“. Es gibt aber
keinen Konstruktor für diese Wahl; sie fällt unter `.sonstige`, und `wahlrecht false true .sonstige` ergibt
`some .nein` (auch als Satz in `einsatz_und_wahlrecht`).

Vorschlag: Konstruktor `.stellvertreter` mit `aktiv || reserve` (oder `.offen` für bloße Reserve wegen der Spannung zu
§ 9 Abs 2 Satz 2) samt Satz; den Satz im Docstring anpassen.

## Klasse 3: überzogen oder nicht mitbedacht

### 3. Stmk: Lehrgangsfrist am freien Tag hart, sonst im Modul `offen`

Datei: `AustrianLawLean/StmkFwG/Funktionen.lean`, `funktionErloschenOhneLehrgang`.

Wortlaut § 30 Abs 3 Z 4: „erlischt mit Ablauf des letzten Tages der Frist seine Organfunktion“.

Erste Wahl am 3. Februar 2027: Die zwei Jahre enden am Samstag, 3. Februar 2029. Das Modell sagt am 4. Februar
`some true`. Für die §§ 29, 31 Abs 3 und 41 Abs 2 führt dasselbe Modul die Verschiebung nach § 33 Abs 2 AVG als offen,
und am Ende dieser Frist hängt ebenfalls eine Handlung. Die Lesart „nicht verschoben“ steht nirgends.

Vorschlag: `Option Wertung` über `rechtzeitigMitOderOhneVerschiebung`, mit 3./5./6. Februar 2029 als Satz; oder die
Lesart samt Gegenlesart im Kopf nennen.

### 4. NÖ und Vbg: zwei Funktionen für dieselbe Bestimmung

* `NOeFwG.Funktionen.beschwerdeEnde` (§ 76 Abs 7) wiederholt `NOeFwG.Mitglieder.anfechtungsfristEnde` Wort für Wort
  (28 Tage, `fristendeAvg33`, ab 16. Oktober 2020). Die Ergebnisse stimmen heute überein.
* `VbgFwG.Funktionen.betriebsfeuerwehrEinreihungAusgeschlossen` (§ 41 Abs 4) ist die Verneinung von
  `VbgFwG.Mitglieder.betriebsfeuerwehrMoeglich`, dort ohne Stichtag.

Vorschlag: die neue Funktion auf die vorhandene zurückführen oder streichen; mindestens in beiden Docstrings
aufeinander verweisen.

### 5. Ktn: Befund sagt „genügt“, wo der Text eine zusätzliche Voraussetzung nennt

Datei: `AustrianLawLean/KtnFwG/Funktionen.lean`, Abschnitt `## Befunde`.

§ 61 Abs 2: „… dass als Abschnittsfeuerwehrkommandant überdies nur wählbar ist, wer Kommandant … ist oder war.“ Der
Befund sagt „für den Abschnitt genügt irgendwann Kommandant gewesen zu sein“ (ebenso „genügt alternativ“ für Bezirk und
Land). Daneben gilt § 59 Abs 2.

Vorschlag: „Als zusätzliche Voraussetzung neben § 59 Abs 2 verlangt …“.

## Klasse 4: kleinere Unschärfen

### 6. Oö: Rechnungsabschlüsse vor Geltung des Gesetzes

`OoeFwG.Funktionen.rechnungsabschlussRechtzeitig` sperrt nur nach dem Vorlagetag. `rechnungsabschlussRechtzeitig 2012
⟨2015, 1, 2⟩` ergibt `some .nein`, obwohl für das Jahr 2012 das frühere Gesetz galt. `voranschlagRechtzeitig` sperrt
auch nach dem Jahr. Vorschlag: `jahr < 2014` ergibt `none`.

### 7. Oö: Jugendgruppe ohne Untergrenze

`jugendFreiwillige 3 .ja` ergibt `some .ja`. § 23 Abs 4 spricht von „Jugendlichen bis zum 16. Lebensjahr“ und nennt
keine Untergrenze; bei `jugendBetrieb` führt das Modul das Wort „Jugendliche“ als Grenze nach oben. Vorschlag: im
Docstring sagen, dass eine Untergrenze nicht geprüft wird.

### 8. Identitäten als Modell

`KtnFwG.Funktionen.abschnittZusatz`, `StmkFwG.Funktionen.ausgeschlossenNachNichtannahme` und
`VbgFwG.Funktionen.betriebsfeuerwehrEinreihungAusgeschlossen` geben ab dem Stichtag die Eingabe zurück (AGENTS.md:
„eine Identität [ist] kein Modell“). Vorschlag: mit den übrigen Voraussetzungen der Stelle verbinden (bei
`ausgeschlossenNachNichtannahme` etwa „Kandidat hat nicht angenommen“) oder im Docstring als bloß ausgewiesen
kennzeichnen.

### 9. Stmk: „die Verpflichtungen“ in § 10 Abs 8

`ortsfeuerwehrVertragZulaessig`: Der Text verlangt, dass der Betrieb die „gemäß Abs. 2 Z 3 bescheidförmig auferlegten
Verpflichtungen“ (Zahlenverhältnis) nicht erfüllen kann; der Docstring sagt nur „die Verpflichtungen“. Vorschlag:
„Abs 2 Z 3“ ergänzen.

### 10. Übersichtsseiten

`site/fristen.md` und `site/meldepflichten.md` nennen keine Feuerwehrfrist. Für Mitglieder kommen in Betracht: NÖ
Beschwerde binnen vier Wochen (§ 76 Abs 7), Stmk Lehrgänge binnen zwei Jahren (§ 30 Abs 3 Z 4), Oö Austritt nach vier
Wochen (§§ 23 Abs 7, 30 Abs 10), Ktn Strafregisterbescheinigung alle sechs Jahre (§ 11 Abs 4a). Nach AGENTS.md (3,
„Übersichtsseiten mitziehen“) ergänzen oder im Paketbericht begründen, warum nicht.

## Prüfblatt

Vier als ohne Wirkung oder nur gelesen geführte Bestimmungen nachgelesen: Ktn § 58 (Funktionsperiode) und § 74
(Übergang), Stmk § 49 (Organe bleiben bis zum Ende der Periode), Vbg § 59 (Inkrafttreten). Keine ändert ein Ergebnis
der neuen Funktionen.

Nicht geprüft: der Volltext der im NÖ-Kopf zitierten Entscheidungen (nicht im Zwischenspeicher); keine neuen
RIS-Abfragen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Docstring von `bekanntgabeRechtzeitig`: verlangt ist, was die Bestimmung für den Empfänger verlangt; für Bürgermeister und Betriebsinhaber bei der Wahlversammlung nur der Zeitpunkt. |
| 2 | Kärnten: Konstruktor `.stellvertreter`, die Reserve wählt mit (§ 59 Abs 5 mit Abs 1), Beispiel im Satz. |
| 3 | `funktionErloschenOhneLehrgang` liefert jetzt eine `Wertung`; Fristende am freien Tag ist `offen`, mit Sätzen zum 3. Februar 2029. |
| 4 | Die beiden Docstrings verweisen auf die vorhandene Funktion. |
| 5 | Befund neu gefasst: zusätzliche Voraussetzung neben § 59 Abs 2. |
| 6 | Rechnungsabschlüsse für Jahre vor 2014 ergeben `none`. |
| 7 | Docstring nennt die nicht geprüfte Untergrenze. |
| 8 | Unverändert: die Funktionen geben eine Tatbestandsvoraussetzung wieder; kein Befund stützt sich auf sie. |
| 9 | Ergänzt. |
| 10 | Keine Zeile: die neuen Fristen treffen Feuerwehrorgane, Verbände und Betriebe, nicht Privatpersonen im Alltag. |

## Nachtrag: abschließende Durchsicht

Alle neuen Funktionen der fünf Module noch einmal neben den Gesetzestext gelegt. Eine Korrektur: In Kärnten antwortet
`wahlrecht` für die Wahlen auf Abschnitts-, Bezirks- und Landesebene jetzt immer `offen`. Dort wählen auch
Betriebsfeuerwehrkommandanten (§§ 61 bis 63 Abs 1), die nicht aktive Mitglieder einer Freiwilligen Feuerwehr sein müssen; das
frühere `nein` ohne aktive Mitgliedschaft war also zu sicher.
