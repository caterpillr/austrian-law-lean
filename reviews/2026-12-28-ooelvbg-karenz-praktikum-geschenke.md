# Review: Oö. LVBG, Geschenke, Überstellung, Freijahr, Urlaubsvorgriff, Pflegekarenz, Praktikum (28. 12. 2026)

Geprüft: `AustrianLawLean/OoeLVBG/{Geschenke,Ueberstellung,Freijahr,Urlaubsvorgriff,Pflegekarenz,Praktikum}.lean`,
`AustrianLawLean/Fragen/LandesdienstOoeKarenzPraktikum.lean`. Vorgehen: zuerst Gesetzestext, Fragen und Signaturen, dann die Module. Die
erste Runde war nur teilweise blind (in der Fragendatei standen Teile der Antworten sichtbar).

Die Antworten auf die Fragen stimmen mit dem Gesetzestext überein bis auf die Pflegekarenz-Frage (Fund 5) und die unter Fund 17 genannten
Auslassungen. Die Tabelle des § 19 Abs 4, die Liste des § 40 Abs 2 Z 1 bis 6, die Zahlen des § 25b Abs 2 und die Verknüpfungen des § 9a
Abs 2, 6 und 7 stimmen.

## Klasse 1: falsches Ergebnis

1. **`Geschenke.verboten`, § 9a Abs 4 und 6.** Abs 4 erlaubt nur, Ehrengeschenke entgegenzunehmen; Abs 6 nur, einen gewährten Vorteil
   anzunehmen. Abs 1 verbietet auch das Fordern und das Verschaffen für Dritte. `Zuwendung` unterscheidet die Handlung nicht. Ein
   gefordertes Buffet oder Ehrengeschenk ergibt `nein` (nicht verboten). Vorschlag: Handlung als Eingabe; Abs 4 und 6 nur bei Annahme.
2. **`Ueberstellung.naechsteVorrueckung`, § 22 Abs 1a und Abs 2, § 64a Abs 4.** § 64a Abs 4 gilt „abweichend vom § 22 Abs. 1a“: Lehrkräfte
   msl rücken je nach Stufe nach zwei, drei oder vier Jahren vor. Die Funktion hat dafür keine Eingabe und liefert immer zwei Jahre. Bei
   Lehrkräften sagt Abs 2 außerdem „frühestens“ und „Treuezeit“. Auch Zeiten, die nicht oder nur zur Hälfte zählen (§ 49 Abs 5), fehlen.
3. **`Praktikum.sonderzahlung`, § 72b Abs 2 Satz 4 mit § 15 Abs 3.** § 15 Abs 3 gilt sinngemäß: Ohne ununterbrochenen vollen Bezug im
   Kalendervierteljahr gebührt nur der entsprechende Teil. Bei höchstens neun Monaten Praktikum ist das der Regelfall am Anfang oder Ende.
   Die Funktion gibt immer die vollen 50 %; der Verweis steht als „nicht modelliert“.
4. **`Praktikum.ausgenommen` für § 61 und höher.** § 72a Abs 3 wendet nur Bestimmungen des 1. Abschnitts an. Für die Sonderbestimmungen der
   Vertragslehrer (etwa § 64, § 70) liefert die Funktion `nein` (nicht ausgenommen, also anwendbar). Vorschlag: außerhalb des 1. Abschnitts
   `none` oder ein eigener Ausgang. Nebenbei: §§ 60a bis 60g stehen im „1a. Abschnitt“; das ist der eigentliche Grund für `offen` und
   gehört in die Lesart.
5. **`frage_stufe` (Fragen).** „Bekomme ich Pflegekarenz für meine Mutter mit Pflegegeld der Stufe 2?“ wird mit „Nein“ und § 49 Abs 1a
   beantwortet. Pflegekarenz ist § 49a; nach dessen Abs 2 genügt bei demenzieller Erkrankung (oder Minderjährigkeit) Stufe 1. Das Repository
   modelliert das selbst (`Familienfreistellung.formellErfuellt`). § 49 ist der „Karenzurlaub zur Pflege“. Vorschlag: Frage, `frage_vorrueckung`,
   Modulname bzw. Modultabelle und Kopf auf „Karenzurlaub“ umstellen und auf § 49a verweisen. (Für § 49a träfe auch die Antwort von
   `frage_vorrueckung` nicht zu: er ist einer Karenz nach MSchG bzw. VKG gleichzuhalten.)
6. **`Ueberstellung.ergaenzungszulage`, Eingabe `msl`, § 78 Abs 2 und 3.** Der Antrag nach § 78 Abs 2 musste bis 31. August 1999 einlangen;
   die Funktion rechnet erst ab 1. März 2011. `msl = true` kann also auf keinen abgedeckten Fall zutreffen und schließt die Zulage für jede
   so gekennzeichnete heutige Überstellung aus (`keine`). Vorschlag: Parameter streichen.

## Klasse 2: zu weite Aussage

7. **`Praktikum.krankTage`, `krank_hoechstens_zwanzig`, Befund „Nach 20 Krankheitstagen endet der Anspruch“.** § 29 Abs 6 (Leistungen beim
   Dienstunfall über die Zeiträume hinaus) und § 29 Abs 5 (neuerliche Erkrankung binnen sechs Monaten ist Fortsetzung) sind von § 72a Abs 3
   nicht ausgenommen (nur Abs 2, 3 und 9). Ob § 72b Abs 5 sie verdrängt, ist mindestens offen. Die Funktion kennt weder Dienstunfall noch
   Vorerkrankung (und nicht „nach Antritt des Dienstes“) und rechnet je Aufruf neue 20 Tage.
8. **`Urlaubsvorgriff.ersatz_antiton`.** Der Satz kommt ohne `mehrauslagen` aus und ist eine reine Rechenungleichung über `Nat`; keine
   Änderung am Modell bricht ihn. Er steht als Schlüsselsatz in der Modultabelle. Vorschlag: über `mehrauslagen` formulieren.
9. **`Ueberstellung`, `@key p19/abs6` und `p19/abs7`, Abschnitt „Nicht modelliert“.** `ueberstellungZeit` liefert bei niedrigerer Gruppe nur
   `none`; Abs 6 und 7 sind nicht abgebildet. „die Funktion gibt nur, welche Laufbahn maßgebend ist“ trifft nicht zu. Vorschlag:
   `@nicht-modelliert` mit Grund statt `@key`.
10. **Kopf `Geschenke`, Befund „Ein Vorteil bei einer Veranstaltung darf nur bei allen vier Merkmalen angenommen werden“.** Bewiesen ist nur,
    dass Abs 6 dann nicht trägt (Abs 2 oder 7 können tragen); außer den vier Ziffern ist das Teilnahmeinteresse Voraussetzung.

## Klasse 3: fehlende Voraussetzung oder Lücke

11. **`Ueberstellung.ergaenzungszulage`, § 19 Abs 8.** Satz 1 vergleicht mit dem Entgelt, das „jeweils“ in der bisherigen Gruppe zukäme,
    Satz 2 mit dem bisherigen. Ein einziger Wert `altCent` ohne Beschreibung: Wer beim Schemawechsel das bisherige Entgelt eingibt und dieses
    nicht unterschreitet, bekommt `keine`, obwohl Satz 1 später greifen kann. Vorschlag: zwei Eingaben oder die Annahme nennen.
12. **`Freijahr.gewaehrbar`.** `drittelAbgesehen = .offen` und `dienstlicheGruende = .offen` ergeben `imErmessen` wie bei feststehender
    Antwort (kein Offen-Ausgang). Außerdem verbietet Abs 6 während der Hemmung nur den Antritt und sieht eine Neufestsetzung vor; das
    Ergebnis `ausgeschlossen waehrendHemmung` sollte im Docstring nicht als Ausschluss der Gewährung lesbar sein.
13. **`Pflegekarenz.vorzeitigBeendbar`, § 49 Abs 6.** „Auf Antrag“ fehlt als Eingabe.

## Klasse 4: Prosa und Form

14. **`Pflegekarenz.meldefrist` und Lesart im Kopf.** Der Docstring sagt „Endet die Frist an einem Samstag, ist die Frage bis zum Montag
    offen“; der Satz beweist für Montag, 22. März 2027, `ja`. `Regel.zivilrecht` (Art 5 EuFrÜb) verschiebt fest; „dazwischen `offen`“ gilt
    höchstens beim Karfreitag. Docstring und Lesart berichtigen.
15. **Falsche Angaben in Docstrings und Köpfen.** `Freijahr.urlaub_anteil`: „184 Diensttage“, der Satz rechnet mit 365 und 0. Kopf
    `Urlaubsvorgriff`: `entschaedigung` gebe `ausgenommen`, sie gibt `none`. Kopf `Pflegekarenz`: Abs 6 steht unter „Nicht modelliert“, ist
    aber modelliert und mit `@key` versehen; „Alle Funktionen nehmen den Stichtag“ stimmt nicht (`vorzeitigBeendbar`, `fuerVorrueckung`,
    `gaenzlichBeansprucht`), ebenso in `Praktikum` (`ausgenommen`, `ausbildungsbeitrag`, `sonderzahlung`, `anrechnungBeiWiederantritt`).
    `gleiche_ziffer_unveraendert`: „Gleiche Ziffer: nichts ändert sich“ lässt „gleichartig oder höher“ weg. `Pflegekarenz.unter40`: Der
    Offen-Zweig zum 29. Februar ist praktisch unerreichbar (Geburtsjahr plus 40 ist außer 2100 ein Schaltjahr); die Lesart nennt das nicht.
16. **Scheinmodelle.** `Pflegekarenz.fuerDienstzeitrechte` (ungelesener Parameter, Konstante 0), `haelfte` (nur `rfl`, nicht als Entfaltung
    ausgewiesen), `Urlaubsvorgriff.aenderungZulaessig` (Identität).
17. **Fragen.** `frage_zulage` nennt die Bedingung „wenn das Oö. GG 2001 nicht gilt“ nicht. `frage_antritt` lässt „dienstlichen“ weg
    („aus dienstlichen oder wichtigen persönlichen Gründen“). `frage_praktikum_urlaub`: „nach zwei Monaten“ ist im dritten begonnenen Monat
    6 Tage; die Antwort 4 gilt „im zweiten Monat“, und sie gilt nicht für Karenzierte (§ 72b Abs 4).

## Erledigung

Überstellung und Vorrückung (§§ 19, 22) sind aus dem Paket genommen: Das Modul `OoeLVBG/Ueberstellung.lean` hing an Teilen, die
nicht modelliert sind (Oö. GG 2001, Beförderungsrichtlinien).

| Fund | Erledigung |
| --- | --- |
| 1 | `Geschenke.Handlung`: Abs 4 und 6 decken nur das Annehmen; `fordern_nur_abs2_oder_7`. |
| 2 | Modul entfernt. |
| 3 | `sonderzahlung` nimmt den Anteil nach § 15 Abs 3. |
| 4 | `ausgenommen`: §§ 60a bis 72 `ja` (andere Abschnitte), ab § 73 `offen`, §§ 72a bis 72c `nein`. |
| 5 | Modul heißt `KarenzurlaubPflege`; Frage nennt § 49 und verweist auf § 49a. |
| 6 | Modul entfernt. |
| 7 | `krankTage`: Fortsetzungstage (Abs 5) eingerechnet, Dienstunfall (Abs 6) über 20 Tage nicht geregelt. |
| 8 | Ersetzt durch `mehr_reisegebuehren_nie_mehr_ersatz` über `mehrauslagen`. |
| 9 | Modul entfernt. |
| 10 | Befund auf die Aussage des Satzes zurückgenommen. |
| 11 | Modul entfernt. |
| 12 | Hemmung aus `gewaehrbar` genommen (betrifft den Antritt); „im Ermessen“ heißt: kein Ausschlussgrund steht fest. |
| 13 | `vorzeitigBeendbar` nimmt den Antrag. |
| 14 | Verschiebungsregel ist Parameter von `meldungRechtzeitig`, Beispiele für Art 5 EuFrÜb und § 903 ABGB. |
| 15 | Docstrings und Köpfe berichtigt; unerreichbarer Zweig in `unter40` entfernt. |
| 16 | `aenderungZulaessig` und der `rfl`-Satz entfernt; `dienstzeitTage` rechnet mit der Karenz. |
| 17 | Fragen berichtigt. |

## Zweite Prüfung (28. 12. 2026)

Geprüft wurden die nachgebesserten Stellen (`Geschenke.verboten`, `Praktikum.sonderzahlung`, `ausgenommen`, `krankTage`,
`Freijahr.gewaehrbar`, `KarenzurlaubPflege.meldungRechtzeitig`), die §§ 1, 2, 3, 73 und 81 bis 88 und eine wiederholte
Rechtsprechungsabfrage zu § 49 (kein Treffer). Kein Fund der Klasse 1 oder 2.

| Fund | Erledigung |
| --- | --- |
| Klasse 3: `Praktikum.krankTage` setzt den Dienstantritt (§ 29 Abs 1) stillschweigend voraus. | Als Annahme im Docstring und unter Lesarten genannt. |
| Klasse 4: Kopf `Praktikum` sagt, alle Funktionen nähmen einen Tag. | Die vier Funktionen ohne Tag sind genannt. |

