# Review: Vorarlberger KBBG, Betrieb, Personal, Gruppen, Versorgungsauftrag und Strafen (26. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten als zweiter Leser.

Geprüft: `VbgKBBG/{Betrieb,Personal,Gruppen,Versorgung,Strafen}.lean` und `Fragen/KinderbetreuungVorarlberg.lean` gegen den Gesetzestext
(Nr. 20001711). Zuerst wurde der Text gelesen, dann der Code. Nur gelesen, nichts gebaut, keine Moduldatei geändert.
Ergebnis: **K1: 4, K2: 7, K3: 6, K4: 7.** Verdrehte Ungleichungen oder Fehler an den geprüften Zahlengrenzen wurden nicht gefunden.
K1 und K2 sollten vor der Übernahme behoben sein.

## K1: falsches Rechtsergebnis

### K1-1 § 16: `Nachweis.hort` und `.sondererzieher` geben für befähigte Personen „nein“ oder „offen“
`Personal.Nachweis.hort`, `Personal.befaehigtKern`.
- `.hort` fasst alles aus Abs 4 zusammen. Darunter sind die Diplomprüfung für Elementarpädagogik mit Zusatzausbildung Hortpädagogik, die
  „Befähigungsprüfung für Kindergärtnerinnen und Horterzieherinnen“ und die „Reife- und Befähigungsprüfung für Kindergärten und Horte“.
- `befaehigt … .kindergarten .hort` ergibt `some .nein`, ebenso `.kleinkind .hort`. Diese Personen haben eine Prüfung nach Abs 2.
- Die Lehramtsprüfung steht auch in `.hort`: für die Kleinkindgruppe „nein“, obwohl ein Lehramtsstudium ein Studium aus den
  Bildungswissenschaften sein kann.
- Abs 4 nennt „die Lehrbefähigungs- bzw. Lehramtsprüfung“ ohne Einschränkung, also auch die für Sonderschulen.
  `.schulkind .sondererzieher` ist aber `.offen`, und die Lesart im Kopf sagt, Abs 4 nenne sie nicht.

Vorschlag: die Kombinationsprüfungen als eigenen Konstruktor (Kindergarten, Kleinkind, Schulkind `ja`), Lehramt als eigenen (Schulkind `ja`,
Kleinkind `offen`), Sondererzieherprüfung vom Lehramt Sonderschule trennen. Je ein Beispiel.

### K1-2 § 47 Abs 3: maßgebend ist die Einleitung, nicht die Vollständigkeit
`Betrieb.fiktionEingetreten`.
- Text: Verfahren, „die vor dem 11. September 2023 eingeleitet werden“, laufen nach altem Recht.
- Die Funktion vergleicht `vollstaendig` mit `verfahrenAb`. Antrag am 1. 8. 2023, vollständig am 1. 10. 2023: Modell ab Dezember 2023 `.ja`
  (Fiktion), richtig ist `none`.

Vorschlag: Eingabe `eingeleitet : Datum` für den Stichtag, `vollstaendig` nur für den Fristbeginn; Gegenbeispiel.

### K1-3 § 9 Abs 5: Gruppenreduktion zusammen mit geringfügiger Zeitänderung ist „bewilligungspflichtig“
`Betrieb.Aenderung`, `Betrieb.aenderungBewilligungspflichtig`.
- Text: „dies gilt nicht bei einer Reduktion der Gruppenanzahl oder lediglich geringfügigen Änderungen der Öffnungszeiten“.
- Wer eine Gruppe schließt und zugleich die Öffnungszeit geringfügig ändert, muss beide Felder `nurWenigerGruppen` und `nurOeffnungszeiten`
  auf `false` setzen. Ergebnis `.ja`, obwohl jeder Teil für sich ausgenommen ist.
- Außerdem steht „Nur“ (bloße Reduktion) als nicht ausgewiesene Lesart im Feld; „lediglich“ steht im Text nur bei den Öffnungszeiten.

Vorschlag: die Änderung nach Teilen erfassen (weniger Gruppen; Öffnungszeiten: keine, geringfügig oder mehr; Sonstiges mit Einfluss).

### K1-4 § 18 Abs 4 Satz 3: die Bedingung fehlt
`Personal.anerkennungErloschen`.
- Nur wenn ein Anpassungslehrgang oder eine Eignungsprüfung **verlangt** wird, steht die Anerkennung unter der auflösenden Bedingung.
- `anerkennungErloschen ⟨2026,3,30⟩ none ⟨2031,1,1⟩ = true` auch für eine unbedingte Anerkennung.
- Das Ergebnis ist ein `Bool` mit eigenem Vergleich. Am 30. 3. 2030 (Samstag) endet die Frist, an der eine Handlung hängt: Das Ende an
  einem freien Tag ist nach den Projektregeln offen.

Vorschlag: Eingabe `massnahmeVerlangt`, Ergebnis `Wertung` über den Fristende-Baustein, Grenzfall 1. 4. 2030.

## K2: offene Lesart fest verdrahtet, fehlende Voraussetzung

### K2-1 § 17 Abs 1 lit b: „und/oder“ ist nicht so klar, wie das Modell annimmt
`Gruppen.vertretungZulaessig`, `Gruppen.vertretung_beispiele`.
- Text: „sofern sie über eine einschlägige Berufserfahrung von zumindest einem Jahr verfügen, eine höhere oder mindestens dreijährige mittlere
  Schule abgeschlossen haben oder eine abgeschlossene Berufsausbildung nachweisen“.
- Das Modell liest „Erfahrung und (Schule oder Ausbildung)“. Nach dem Satzbau (Aufzählung mit „oder“, anders als „und jedenfalls“ in lit a)
  liegt auch „eines der drei“ nahe. Die Lesart steht nicht im Kopf.

Vorschlag: bei genau einem der Merkmale `.offen`, Lesart im Kopf, Satz zum Unterschied.

### K2-2 § 14 Abs 4: „pädagogische Fachkraft“ fehlt
`Personal.Leitung`, `Personal.leitungZulaessig`.
- Die Leitung kann „nur pädagogischen Fachkräften“ übertragen werden, die befähigt sind oder die Ausbildung nachholen.
- Ohne diese Eingabe bekommt auch eine Assistenzkraft innerhalb von drei Jahren `.ja`.

Vorschlag: Pflichtfeld `paedagogischeFachkraft`; `false` ergibt `.nein` (außer § 47 Abs 8).

### K2-3 § 6 Abs 3 und 5: „offen“, obwohl der Versorgungsauftrag feststeht
`Versorgung.versorgung`, `Versorgung.versorgung_alter`.
- Am 1. 9. 2023 geboren, Betreuungsjahr 2026/27: Ergebnis `.offen`. Das zweite Lebensjahr ist sicher vollendet, ein Platz ist also in jedem Fall
  bereitzustellen (mindestens nach Abs 5). Offen ist nur, ob auch mehr als fünf Stunden.

Vorschlag: `.gilt` mit offenem Mindestumfang oder ein Ausgang „gilt, Rahmen offen (Zwei oder Drei)“.

### K2-4 § 47 Abs 6 fehlt für Stichtage bis September 2026
`Personal.befaehigt`.
- Bestehende Gruppen mit überwiegend Dreijährigen durften bis zum Ende des Betreuungsjahres 2025/26, mit Vier- und Fünfjährigen bis Ende
  2023/24, von einer Fachkraft nach § 16 Abs 1 geführt werden.
- Die Funktion rechnet ab 11. 9. 2023 und sagt dort „nein“; weder Kopf noch „Nicht modelliert“ nennen Abs 6.

Vorschlag: mindestens unter „Nicht modelliert“ und im Doc-Text nennen.

### K2-5 § 9a: zwei Voraussetzungen fehlen, `bis` ist unbestimmt
`Betrieb.einstellungRechtzeitig`, `Betrieb.bewilligungErloschen`.
- „unter Angabe der Dauer“ ist keine Eingabe. „zum Ende des Betreuungsjahres“ wird nicht geprüft: ein `ende` am 1. 12. gilt als rechtzeitig.
- Ob `bis` der letzte Tag ohne Betrieb oder der Tag der Wiederaufnahme ist, steht nirgends. Ist es der letzte Tag, dann ist 13. 9. 2027 bis
  13. 9. 2030 schon länger als drei Jahre, das Modell sagt „nicht erloschen“.
- Ob schon die Ankündigung von mehr als drei Jahren oder erst der Ablauf zum Erlöschen führt, ist eine offene Lesart.

Vorschlag: Eingaben ergänzen (Ende = Vortag des zweiten Montags im September), `bis` als Tag der Wiederaufnahme definieren, Lesart nennen.

### K2-6 § 25: Abs 4 und Geltungsbeginn
`Versorgung.sprachpruefungAuffordern`.
- `angemeldet = true` ergibt „nein“. Nach Abs 4 ist bei späterer Abmeldung oder nicht ausreichendem Besuch sinngemäß vorzugehen; Abs 2 bis 4
  fehlen unter „Nicht modelliert“.
- Für `jahr < 2023` gibt die Funktion eine Antwort, `versorgung` dagegen `none`.

### K2-7 § 6 Abs 5: Vorrang gilt nicht erkennbar für alle Kinder
`Versorgung.vorrang`.
- Der Vorrang steht in Abs 5 hinter den Zweijährigen. Die Funktion kennt kein Alter. Ob „jene Kinder“ nur die Kinder nach Abs 5 meint, ist eine
  Lesart, die genannt und am Ergebnis sichtbar sein sollte.

## K3: überzogene Aussagen, Doppelung, fehlende Angaben

1. `Strafen` modelliert §§ 29 Abs 4 und 46 ein zweites Mal: `Besuchsausnahmen.hoechststrafe` gibt es schon (in Cent), mit einem gleichnamigen
   Satz `meldung_nicht_strafbar`. `Strafen.strafrahmenEuro` rechnet in Euro statt in Cent. Vorschlag: in Cent rechnen, auf das Bestehende
   aufbauen oder es durch einen Äquivalenzsatz verbinden, Satz umbenennen.
2. `Versorgung.rechtsanspruchAusAufnahmepflicht` ist eine Konstante, `Personal.bestandsschutz` eine Identität (`bestandsschutz_gdw` ist
   `Iff.rfl`). Beides sind nach den Projektregeln Scheinparameter, keine Modelle. Vorschlag: streichen oder echte Voraussetzungen
   (§ 47 Abs 9: am 1. 1. 2023 tätig, rechtmäßig, dieselbe Tätigkeit).
3. `frage_bachelor`: Abs 2 verlangt eine „anerkannte inländische postsekundäre Bildungseinrichtung“ (nach dem Satzbau mindestens für den Bachelor
   Professional). Weder Antwort noch `Nachweis.bachelor180` nennen das.
4. `frage_assistenz_allein`: „Ja“ ohne den Hinweis, dass § 17 Abs 1 lit a nicht für inklusiv geführte Gruppen gilt und § 14 Abs 3 (Alter,
   Verlässlichkeit) bleibt.
5. `Strafen.uebertretung` gibt für Pflichten aus § 14 und § 24 schon ab 1. 1. 2023 „ja“, obwohl diese nach § 47 Abs 3 erst ab dem
   Betreuungsjahr 2023/24 anzuwenden sind (`uebertretung ⟨2023,1,1⟩ .mehrfachanmeldung`).
6. „Nicht modelliert“ ist unvollständig: § 30 (Modellversuche dürfen von §§ 8 bis 29 abweichen, also von Personal und Gruppen), § 5
   (Voraussetzungen des Rechtsträgers), § 34 Abs 2 (Alter in Spielgruppen), § 48 Abs 2 (alte Bescheide für Tageseltern ab 2027).

## K4: Unschärfen

1. `Betrieb.einstellung_beispiele`: Doc-Text „Ende am 13. September 2026“, die Beispiele rechnen mit dem 12. 9. 2027.
2. `Betrieb.fiktion_beispiele`: Doc-Text nennt den 3. Mai, geprüft wird nur der 2. Mai.
3. `Personal.leitungZulaessig`: „`offen` nach Ablauf der drei Jahre nie“ ist verdreht formuliert und trifft bei einem Fristende am freien Tag
   nicht zu (Ergebnis dort `offen`).
4. Alle fünf Köpfe nennen als Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘; das Gesetz heißt anders. Siehe unten.
5. `Gruppen.fremdaltrigZulaessig`, `Gruppen.ferienZulaessig`: `true` heißt nur, dass eine notwendige Bedingung erfüllt ist (§ 3 Abs 6 bzw.
   Versorgungsauftrag bleiben). Namen oder Doc-Text anpassen.
6. `Versorgung.anmeldefristZulaessig`: Veröffentlichung „bis zu ihrem Ablauf“ wird nicht geprüft. `Personal.zeugnisAktuell`: der Text spricht von
   Unionsbürgern und gleichgestellten Nachweisen (Abs 3), nicht allgemein von „ausländisch“.
7. `frage_fortbildung`: der Fragesatz ist verunglückt („Muss … besuchen, sind es die vollen 32?“).

## Prüfblatt und Rechtsprechung

- Nachgelesen: § 20 (Sachaufwand) und § 28 (Zutritt) sind zu Recht ohne Rechenregel. § 5 ist nicht folgenlos: Er regelt, wer Rechtsträger sein
  kann. § 34 Abs 2 enthält eine Altersregel; die Sammelzeile „31-37 … Rest keine Rechenregel“ stimmt dafür nicht.
- § 30: „Kopf erwähnt“ trifft auf keines der fünf neuen Module zu (nur `Besuchsausnahmen` nennt ihn).
- § 46 steht schon teilweise im Bestand (`Besuchsausnahmen`); das Prüfblatt vermerkt das nur für §§ 26 und 27.
- § 48 (ab 2027): Abs 2 ist nicht abgebildet, siehe K3-6.
- RIS-Judikatur wiederholt: Die genannten Suchworte liefern beim LVwG einen Treffer zum steirischen Gesetz, beim VwGH keinen. Mit
  ‚Kinderbildungs- UND Vorarlberg‘ kommt beim LVwG zusätzlich LVwG-318-57/2024-R8 (Vorarlberger Baugesetz, nicht zu den geprüften
  Bestimmungen); VwGH und Justiz 0. Die Aussage „keine Entscheidung zu diesem Gesetz“ hält, die Suchworte sollten berichtigt werden.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1-1 | `Personal.Nachweis`: kombinierte Prüfungen, Erzieher, Lehramt und Sonderschul-Lehramt getrennt; Satz `hort_nachweise`. |
| K1-2 | `Betrieb.fiktionEingetreten` nimmt den Tag der Einleitung. |
| K1-3 | `Betrieb.Aenderung` nach Teilen; Verringerung der Gruppen mit geringfügiger Zeitänderung ist offen. |
| K1-4 | `Personal.anerkennungErloschen` mit `auflage`, als Wertung mit offenem freiem Fristende. |
| K2-1 | `Gruppen.vertretungZulaessig` als Wertung; lit b offen, wo die Lesarten auseinandergehen. |
| K2-2 | `Leitung.fachkraft`. |
| K2-3 | `Versorgung.Ergebnis.mindestens` für die am 1. September Geborenen. |
| K2-4 | `Personal.uebergangsFuehrung` (§ 47 Abs 6). |
| K2-5 | § 9a: Dauer und Ende des Betreuungsjahres geprüft, Tage benannt, Lesart im Kopf. |
| K2-6 | `besuchGesichert` statt Anmeldung (Abs 4), `none` vor 2023, Abs 2 und 3 unter „Nicht modelliert“. |
| K2-7 | `Versorgung.vorrang` als Wertung, außerhalb des Abs 5 offen. |
| K3-1 | Strafrahmen in Cent, Satz `wie_besuchsausnahmen`, Satz umbenannt in `pflichten_ausserhalb_lit_c`. |
| K3-2 | Konstante und Identität entfernt; `darfTaetigSein` verbindet Befähigung und § 47 Abs 9. |
| K3-3, K3-4 | Fragen ergänzt. |
| K3-5 | Leitung und Mehrfachanmeldung erst ab 11. September 2023. |
| K3-6 | „Nicht modelliert“ ergänzt (§§ 5, 30, 34 Abs 2, 48 Abs 2). |
| K4 | Beispiele, Docstrings, Namen (`fremdaltrigAlterErfuellt`, `ferienLageErfuellt`), Rechtsprechungsabfrage, Anmeldefrist und Frage zur Fortbildung berichtigt. `zeugnisAktuell`: „ausländisch“ meint die Nachweise nach Abs 2 Satz 2, 3 und Abs 3. |
