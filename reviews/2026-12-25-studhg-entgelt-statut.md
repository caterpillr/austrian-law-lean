# Review: StudHG Entgelt, Kaution, Heimstatut, Schlichtung (25. 12. 2026)

Geprüft: `AustrianLawLean/StudHG/Entgelt.lean`, `Statut.lean`, `Schlichtung.lean`, `AustrianLawLean/Fragen/StudentenheimEntgelt.lean`,
die Änderungen an `Heimbetrieb.lean` und `Vertrag.lean`. Vorgehen: zuerst nur Gesetzestext, Fragen und Signaturen gelesen und eigene
Antworten notiert, dann die Modelle. Quellen: RIS-Texte der §§ 1 bis 22 StudHG, frühere Fassungen, § 16b MRG. Kein `lake`-Lauf.

## Ergebnis

Keine verdrehte Ungleichung; Stichtage 31. 8./1. 9. 2019, Kautionsrechnung, 30./31. 5. 2027 im Fragenbeispiel und 1. 9. 2028 für die
Statutänderung stimmen mit der eigenen Rechnung überein. Kein Fund der Klasse 1, sechs Funde der Klasse 2, sieben der Klasse 3.

## Klasse 2 (überzogen oder Lesart nicht gekennzeichnet)

### 2.1 `frage_sommer`: „Ja“ geht weiter als § 10 Abs 2
Die Frage lautet „Muss ich in dieser Zeit trotzdem zahlen“, die Antwort beginnt mit „Ja“. Bewiesen ist nur
`ruhenDerHauptpflichten false true = false` (kein vereinbartes Ruhen). § 10 Abs 2 sagt nichts darüber, ob aus anderem Grund nicht zu
zahlen ist. Gegenfall: Der eigene Heimplatz wird an Gäste vergeben; dann liegt § 1096 ABGB nahe, und § 14 Abs 3 StudHG (im selben Modul)
macht nachteilige Abweichungen davon unwirksam.
Vorschlag: Antwort „Offen. Nach § 10 Abs 2 ruhen die Hauptpflichten nicht von selbst. Ob Sie aus anderem Grund nicht zahlen (etwa
§ 1096 ABGB, wenn Ihnen der Platz entzogen ist), beurteilt das Modell nicht.“

### 2.2 `frage_vorrang`: „Nein“ bei Modellergebnis `.offen`
`vorzuziehen true false … = .offen`, die Antwort beginnt mit „Nein“. Die Aussage „nicht in jedem Heim ordnet § 11 Abs 1 den Vorrang an“
ist richtig, der Satz zeigt aber kein `nein` zum Anspruch. Außerdem ist die Beschränkung des vierten Satzes (Beihilfenbezieher) auf
bundesgeförderte Heime mit sozialem Förderzweck eine systematische Lesart: Der Satz selbst wiederholt die Bedingung nicht. Die
„Lesarten“ in `Statut.lean` nennen die Gegenlesart nicht.
Vorschlag: „Offen. Für jedes Heim ordnet § 11 Abs 1 den Vorrang nicht an: …“ und die Lesart samt Gegenlesart im Kopf nennen.

### 2.3 `frage_kaution_rueckgabe`: verdeckte Annahme und widersprüchlicher Vorbehalt
Der Satz rechnet mit `⟨1200, false, false⟩` (keine Heimvertretung, keine Statutklausel). Frage und Antwort sagen das nicht. Mit
Heimvertretung und Klausel wären es 610 € statt 622 €. Zugleich nennt die Frage die Forderung „berechtigt“, die Antwort sagt „Offen
bleibt, ob die Forderung berechtigt ist“.
Vorschlag: „622 €, wenn die Zinsen nicht nach § 14 Abs 2 Satz 2 an eine Heimvertretung gehen (dann 610 €)“, den Vorbehalt zur
Berechtigung streichen; beide Zahlen im Satz beweisen.

### 2.4 `Schlichtung.gehemmtesEnde` / `frage_hemmung`: Fristende ohne Kalender
`gehemmtesEnde` rechnet `ende + Dauer` mit `Datum.plusTage` (Hausregel: Fristende über `Grundlagen/Fristende.lean`). Folgen:
* „spätestens“ kann zu früh sein. Frist bis 30. 4. 2027, Ersuchen 1. 3., Bestätigung 30. 3.: Ergebnis (29. 5., 30. 5.), beides
  Wochenende; bei Verschiebung nach § 903 ABGB wäre es der 31. 5.
* Fällt `ende` auf einen Sonntag und langt das Ersuchen am Montag ein, gibt die Funktion `none` mit der Begründung „Die Frist war
  abgelaufen“ (`hemmung_nach_fristende`), obwohl die Verschiebung offen ist.
Der Kopf nennt die Auslassung, die Spanne heißt aber „früheste und späteste Lesart“.
Vorschlag: obere Grenze als `(Regel.zivilrecht.ende k (plusTage ende (dauer+1))).spaet` rechnen (Verschiebung als offene Lesart) und die
Rechtzeitigkeit am verschobenen Ende prüfen; mindestens Docstring, Befund und Antwort auf „rechnerisch, ohne Verschiebung“ umstellen und
„spätestens“ streichen.

### 2.5 `Schlichtung.beendet`: Bestätigung als Voraussetzung ist eine Lesart
§ 18 Abs 8 Satz 1 sagt „Das Verfahren ist beendet, wenn …“ (Gründe), Satz 2 „Mit der Bestätigung … gilt das Verfahren als beendet.“
`ohne_bestaetigung_nicht_beendet` entscheidet, dass es ohne Bestätigung nicht beendet ist. Das ist vertretbar, steht aber nicht unter
„Lesarten“; es wirkt auf das Ende der Hemmung.
Vorschlag: unter „Lesarten“ aufnehmen (Satz 2 als maßgeblicher Zeitpunkt, Gegenlesart Satz 1).

### 2.6 `Schlichtung.gehemmtesEnde`: Zulässigkeit der Anrufung wird nicht geprüft
Ein Ersuchen, das trotz Heimvertretung ohne vorherigen Einigungsversuch eingebracht wird (`anrufungZulaessig true false true = false`),
hemmt im Modell ebenso. Ob es hemmt, sagt das Gesetz nicht. Frage und Antwort zur Hemmung setzen die Zulässigkeit still voraus.
Vorschlag: als Annahme in Docstring, „Lesarten“ und Antwort nennen.

## Klasse 3 (kleiner)

* 3.1 `Entgelt.ruhenDerHauptpflichten`, `platzPflicht`: § 10 Abs 2 und 5 knüpfen an die lehrveranstaltungsfreie Zeit; keine der beiden
  Funktionen hat die Eingabe. Vorschlag: Eingabe ergänzen oder als Annahme in den Docstring.
* 3.2 `Statut.aenderungWirksamAb`: nimmt jeden früheren Tag an, auch einen vor Zustandekommen der Änderung (rückwirkend), und eine
  Vereinbarung auch ohne Heimvertretung. Vorschlag: beides als Annahme nennen oder Rückwirkung auf `none`.
* 3.3 `Entgelt.einzurechnen`: „Nur für gemeinnützige Heime angeordnet“ ist für Satz 2 eine systematische Lesart (er nennt die
  Gemeinnützigkeit selbst nicht). Vorschlag: unter „Lesarten“ nennen.
* 3.4 `Entgelt.erhoehungVereinbar`: Docstring fragt „darf so vereinbart werden“, die Funktion verlangt `vereinbart = true`; in
  `frage_erhoehung_gebuehr` wird aus „eine Abgabe“ der Grund `.gebuehren`. Vorschlag: Docstring auf „wirkt“ umstellen, in der Frage
  „eine Gebühr“.
* 3.5 `Schlichtung.teilnahmePflichtig`: konstante Funktion mit ungelesenem Parameter; `teilnahme_und_kosten` sagt damit nichts über
  Eingaben. Vorschlag: streichen oder als ausgewiesen kennzeichnen.
* 3.6 „Nicht modelliert“ unvollständig: `Statut.lean` nennt die Veröffentlichung auf der Website (§ 15 Abs 1) nicht, `Schlichtung.lean`
  nicht das Vertretungsrecht (§ 18 Abs 6 Satz 3). Befund in `Schlichtung.lean` zur gehörigen Fortsetzung nennt nur
  `hemmung_nach_fristende`; `hemmung_nicht_gehoerig` ergänzen.
* 3.7 Stichtag: Neu seit 2019 sind unter anderem `ruecklageVerwendbar`, `angabenErfuellt` und `statutErlassung`, ohne `…Am`-Fassung. Der
  Kopf der Fragen beschränkt auf Handlungen ab 1. 9. 2019; in den Modulköpfen sollte stehen, dass Funktionen ohne `…Am` diesen Stichtag
  voraussetzen.

## Prüfblatt

Nachgelesen: §§ 1 bis 4, § 17b, § 22 (als ohne Wirkung bzw. Begriffe geführt), bestätigt. § 3 Abs 2 definiert „gemeinnützig“; das Modell
führt es als Eingabe. Rechtsprechungsabfrage `judikatur "StudHG" --gericht Justiz` wiederholt: 1 Treffer (RS0133964, § 12), bestätigt.
Der Eintrag zu § 903 ABGB im Prüfblatt hängt an Fund 2.4.

## Erledigung

| Befund | Erledigung |
|---|---|
| K2-1 `frage_sommer` | Antwort „Offen“: § 10 Abs 2 allein lässt nichts ruhen; § 1096 ABGB nicht gerechnet. |
| K2-2 `frage_vorrang` | Antwort „Offen“; Beschränkung auf bundesgeförderte Heime als Lesart mit Gegenlesart im Kopf von `StudHG/Statut.lean`. |
| K2-3 `frage_kaution_rueckgabe` | Annahme genannt, beide Beträge (622 € und 610 €) bewiesen. |
| K2-4 `gehemmtesEnde` | Obere Grenze nach `Regel.zivilrecht` mit Kalender verschoben; unteres Ende unverschoben (offene Lesart); `none` heißt „weiß das Modell nicht“; Antwort ohne „spätestens“. |
| K2-5 `beendet` | Bestätigungserfordernis als Lesart ausgewiesen. |
| K2-6 Zulässigkeit der Anrufung | Als Voraussetzung in Docstring, Lesarten und Antwort genannt. |
| K3 lehrveranstaltungsfreie Zeit, Rückwirkung, `einzurechnen`, `erhoehungVereinbar` | In Docstrings bzw. Lesarten genannt; „Abgabe“ durch „Gebühr“ ersetzt. |
| K3 `teilnahmePflichtig` | Entfernt, Freiwilligkeit unter „Nicht modelliert“. |
| K3 Nicht modelliert, Befunde, Stichtag | Veröffentlichung und Vertretung ergänzt, `hemmung_nicht_gehoerig` zitiert, Stichtagsannahme für Funktionen ohne `…Am` in den drei Köpfen. |
