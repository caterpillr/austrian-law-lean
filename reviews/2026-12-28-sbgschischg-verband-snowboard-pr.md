Inoffiziell, keine Rechtsauskunft.

# Semantische Prüfung: Salzburger Schischulgesetz, Verband, Snowboardschule, Kontrollen, Übergang (PR)

Gegenprüfung eines KI-Agenten. Zuerst eigene Antworten aus den gespeicherten RIS-Seiten (§§ 7 Abs 5, 9, 10, 15a, 15b, 18b, 28 bis 32,
35, 36 samt § 37), ohne Antworten und Rümpfe des Modells; dann Vergleich; zuletzt das frühere Review
(`reviews/2026-12-28-sbgschischg-verband-snowboard.md`). Nichts gebaut, kein RIS-Abruf, keine andere Datei geändert. Kurzform:
`SbgSSchG/` = `AustrianLawLean/SbgSSchG/`, „Fragen“ = `AustrianLawLean/Fragen/SchischulVerbandSalzburg.lean`.

**Zahl je Klasse: K1 0 · K2 2 · K3 6 · K4 9.** Sieben der acht Fragen gehen wie meine eigenen Antworten aus. Abweichung: Frage 5
(Snowboardschule ohne Diplom-Snowboardlehrerprüfung), dort hätte ich `offen` erwartet (K2-1).

## K1: verdrehte Ungleichungen, Rundung

Nichts gefunden. Grenztage und Schwellen (31. 12./1. 1., Drittel, 30. Minute, 21 Tage samt Sonntag, zwölf Monate, 1. 12. 2000, 2002,
2008) stimmen mit meiner eigenen Rechnung überein.

## K2: Widerspruch oder Entscheidung gegen offenen Text

**K2-1 Nachsicht vom Snowboarddiplom fest verdrahtet** (`SbgSSchG/Snowboard.lean`, `SnowboardBewerber.alsBewerber`,
`snowboard_ohne_diplom_nie`; Fragen, `frage_ohne_snowboarddiplom`). § 15a Abs 2 lässt die §§ 7 und 8 „sinngemäß“ gelten. § 7 Abs 6 nimmt
von der Nachsicht wörtlich nur „das Erfordernis der Ablegung der staatlichen Schilehrerprüfung“ aus, und gerade diese Prüfung hat die
fragende Person. Nach dem wörtlichen Verständnis kann vom Diplom-Snowboardlehrer unter den Bedingungen des § 7 Abs 6 abgesehen werden
(§ 28a Abs 3 Z 9 nennt Nachsichtverfahren „gemäß § 15a Abs 2 in Verbindung mit § 7 Abs 6“, sagt aber nicht, wovon). Nach der Lesart des
Modells tritt das Diplom an die Stelle der Schilehrerprüfung. Beides ist vertretbar. Das Modell antwortet hart `nein`, auch wenn alle
Nachsichtbedingungen `ja` sind; ein Satz, der den Unterschied der Lesarten zeigt, fehlt (AGENTS.md, „Offene Lesarten nicht im Code
entscheiden“). Vorschlag: bei fehlendem Diplom und erfüllbarer Nachsicht `offen`, Frage 5 mit „Offen“; mindestens ein Satz mit der
Gegenlesart und eine Zeile unter den Wortlautfragen. Der Docstring „wird nie erteilt, gleich was sonst vorliegt“ braucht außerdem den
Zeitraum, das Nicht-Altverfahren und den Vorbehalt der Bewilligung durch Fristablauf (§ 9 Abs 2a über § 15a Abs 3).

**K2-2 „davor geben die Funktionen `none`“ stimmt nicht** (`SbgSSchG/Verband.lean`, „Geltungsbeginn“). `angenommen`,
`vorstandBeschluss`, `vorstandRichtig`, `vorsitzendFaehig`, `Art.stimmberechtigt`, `Art.beitragspflichtig`,
`Angelegenheit.vorbehaltenVersammlung` und `versammlungFehltImJahr` haben keine Datumseingabe und antworten für jeden Zeitraum
(`versammlungFehltImJahr 1990 [] = true`). Vorschlag: den Satz auf die Funktionen mit Stichtag einschränken.

## K3: überzogen oder nicht mitbewiesen

**K3-1 Einberufung: Absenden statt Zugang** (`SbgSSchG/Verband.lean`, `einberufungRechtzeitig`). § 30 Abs 11 verlangt, die
Vollversammlung spätestens drei Wochen vorher „schriftlich einzuberufen“. Ob das Absenden genügt oder das Schreiben zugegangen sein muss,
sagt der Text nicht. Die Funktion rechnet mit `versendet`; weder Docstring noch Kopf nennen das als Lesart. Ein Schreiben, das am 24. 9.
aufgegeben wird und am 28. 9. ankommt, gibt `ja`. Vorschlag: als Lesart ausweisen oder zwischen Versand und Zugang `offen`.

**K3-2 „Wohl aber nach Z 5 festnehmen“** (`SbgSSchG/Kontrolle.lean`, „Befunde“; `beschlagnahme_nur_c_d`). Der genannte Satz beweist nur
die Hälfte über die Beschlagnahme. Die Festnahme steht nur als Beispiel für unbekannte Identität da (`festnahme_faelle`), nicht für
Fluchtgefahr, und gilt nur auf frischer Tat und ohne erlegte Sicherheit. Vorschlag: Satz zur Festnahme ergänzen und die Bedingung im
Befund nennen.

**K3-3 Frage 6, lit a verkürzt** (Fragen, `frage_beschlagnahme`). „Ich kann mich nicht ausweisen“ ist nur ein Teil von lit a: Die Person
muss auch dem Organ unbekannt und ihre Identität „auch sonst nicht sofort feststellbar“ sein. „Festnehmen darf es dagegen“ setzt beides
voraus. Vorschlag: in Frage oder Antwort nennen.

**K3-4 Zulassung zu den Prüfungen als „ja“** (`SbgSSchG/Snowboard.lean`, `zulassungSnowboardlehrer`, `zulassungDiplom`). § 18b Abs 2
nennt je eine „Voraussetzung“, also eine notwendige Bedingung; § 19 überlässt die Ausbildungs- und Prüfungsvorschrift einer Verordnung.
`some true` liest sich als „zugelassen“. Vorschlag: im Docstring „die Voraussetzung des § 18b Abs 2 ist erfüllt“, oder in diesem Fall
eine `Wertung`.

**K3-5 Zeitregel der Schischule bleibt `Bool`** (`SbgSSchG/Schischulbewilligung.lean`, `Bewerber.praxisZeitregel`). Seit diesem Beitrag
gibt `fruehesterAbschluss` für 2027 (Prüfung 2024) `offen`, und der Kopf sagt, die Regel sei in `SbgSSchG.Snowboard` berechnet. Für die
Schischulbewilligung kann man dieses `offen` nicht eintragen, nur `true` oder `false`. K2-4 des früheren Reviews ist nur für die
Snowboardschule behoben. Vorschlag: Eingabe als `Wertung`, oder die Grenze unter „Nicht modelliert“ nennen.

**K3-6 Frage 1 ohne die anderen Mitgliedschaften** (Fragen, `frage_mitgliedschaft_ende`). „Nein“ gilt für die Pflichtmitgliedschaft als
Lehrkraft. Nach § 29 Abs 2 kann eine Lehrkraft, die nicht Pflichtmitglied ist, auf Antrag freiwillig aufgenommen werden. Vorschlag: „Bin
ich … noch Pflichtmitglied als Lehrkraft?“ oder den Zusatz in die Antwort.

## K4: kleiner

**K4-1 Fragen ohne „Salzburg“ und in Ich-Form.** Nur Frage 1 nennt Salzburg; die Fragen 2 bis 8 nicht. Die Fragen 1, 4, 5, 6, 7 und 8
sind in der ersten Person (im Projekt verbreitet, hier aber als Prüfpunkt vorgegeben). Alle acht Antworten beginnen mit Ja, Nein oder
Offen, ohne Konstruktornamen.

**K4-2 Satznamen mehrfach im Projekt** (AGENTS.md: eindeutig; andere Namensräume, daher baut es): `vorstand_zusammensetzung`,
`einberufung_grenze`, `festnahme_faelle`, `ueberpruefung_grenze`, `frage_altbewilligung`, `frage_halbe_stunde`, `frage_beschlagnahme`,
`frage_sicherheit_frei`.

**K4-3 Entfaltungen als Befund.** `halbeStunde_hebt_beides_auf`, `snowboard_mehrheit_sperrt` und `gleichstand_versammlung_vorstand` folgen
unmittelbar aus den Definitionen, sind nicht als ausgewiesen gekennzeichnet und stehen in Modultabelle und „Befunde“.
`filiale_voraussetzungen` sind Beispiele und zeigen nicht, was der Befundtitel sagt (keine eigene Versagung); das folgt nur daraus, dass
`Filiale` keine solche Eingabe hat.

**K4-4 Zeitpunkt vor dem Ereignis.** `lehrkraftNochMitglied` gibt `some true` für jeden `tag` vor dem `ende` (auch Jahre vor der
Tätigkeit), `funktionsdauerLaeuft` für jeden `tag` vor der `wahl`. Vorschlag: im Docstring als Annahme nennen oder `none`.

**K4-5 Unmögliche Eingaben.** `angenommen ⟨1, 0, 5, 0⟩` (mehr Stimmen aus dem Snowboardkreis als insgesamt), `vorstandBeschlussfaehig`
mit 100 Anwesenden oder 5 gewählten Snowboardmitgliedern und `vorstandBeschluss` mit 3 Snowboardstimmen werden beantwortet.

**K4-6 Lesarten ohne Satz zur Gegenlesart:** `ueberpruefungNoetig` (zehn Jahre ab Abschluss), `versammlungFehltImJahr` (Kalenderjahr).
Die Überprüfung nach zehn Jahren bei der Snowboardschule bleibt dem Aufrufer überlassen (`zeitregel`), statt `offen` zu sein. Der Befund
zum frühesten Abschluss spricht von „zwei Lesarten“, der Docstring von `fruehesterAbschluss` kennt eine dritte.

**K4-7 Weite der `@key`-Marken** (`SbgSSchG/Kontrolle.lean`). `p32/abs4/z4` deckt auch Verfallsausspruch, Bescheinigung, Vorlage an die
Behörde und Schonung, `p32/abs4/z3` auch das Geleiten der Gruppe ins Tal; diese Sätze sind nicht gerechnet. Teilweise steht das unter
„Nicht modelliert“ (Bescheinigung, Verfall), das Geleiten nicht.

**K4-8 Umfang der Dreimonatsgrenze** (`unterlageAktuell`). § 9 Abs 1 gilt nur für die Unterlagen zu §§ 7 Abs 1 lit b und c und 8 Abs 1,
nicht etwa für Prüfungszeugnisse. Der Kopf nennt das, der Docstring der Funktion nicht.

**K4-9 Frühere Unterlagen.** Die Zeile K3-3 im früheren Review („Liste in `Schischulbewilligung.lean` … bleibt offen“) ist überholt, die
Liste ist in diesem Beitrag berichtigt. Das Prüfblatt führt § 38 als außer Kraft; die Gesamtfassung hat einen geltenden § 38
(Inkrafttreten, Abs 1 bis 4). Im Modell ist er richtig als Inkrafttretensbestimmung genannt (`SbgSSchG/Uebergang.lean`).

## Funde des früheren Reviews

K1-1, K1-2, K2-1, K2-2, K2-3, K3-4, K3-5, K3-6 und K3-7 sind im Code behoben. K2-4 ist für die Snowboardschule behoben, für die
Schischule nicht (K3-5 oben). K3-1 und K3-2 sind wie beschrieben im Kopf vermerkt. K3-3 ist jetzt ganz erledigt.

## Abschnitte „keine Wirkung“, nachgelesen

§ 5 (Zielbestimmung zur Ausübung), § 28a (Zuordnung der Aufgaben) und § 32a (Aufsicht der Landesregierung; Beschlüsse gegen Gesetze sind
durch Bescheid aufzuheben) ändern keine der gerechneten Antworten. Bestätigt. Zu § 28a Abs 3 Z 9 siehe K2-1.

## Erledigung

Die Korrekturen wurden mit Build und Prüfskripten kontrolliert; eine weitere Gegenprüfung gab es nicht.

| Fund | Was geschah |
|---|---|
| K2-1 | `snowboardErteilung` antwortet ohne Diplom bei möglicher Nachsicht `offen`; `sbg_snowboard_ohne_diplom_ohne_nachsicht`, `sbg_snowboard_ohne_diplom_mit_nachsicht`, Frage angepasst |
| K2-2 | Satz zum Geltungsbeginn auf die Funktionen mit Stichtag eingeschränkt |
| K3-1 | `einberufungRechtzeitig` nimmt Absende- und Zugangstag; verschiedene Ergebnisse sind `offen` (`sbg_einberufung_zugang_offen`) |
| K3-2 | `sbg_festnahme_flucht` ergänzt, Befund nennt die Bedingungen |
| K3-3 | Frage zur Beschlagnahme nennt die ganze lit a |
| K3-4 | Umbenannt in `zulassungSnowboardlehrerVoraussetzung` und `zulassungDiplomVoraussetzung` |
| K3-5 | Grenze im Kopf von `Schischulbewilligung.lean` genannt; die Eingabe bleibt `Bool` |
| K3-6 | Frage fragt nach der Pflichtmitgliedschaft, Antwort nennt § 29 Abs 2 |
| K4-1, K4-2 | Fragen nennen Salzburg, ohne Ich-Form; doppelte Satznamen umbenannt |
| K4-7, K4-8 | Geleiten unter „Nicht modelliert“; Umfang der Dreimonatsgrenze im Docstring |
| K4-9 | Prüfblatt berichtigt |
| K4-3 bis K4-6 | Nicht geändert: Entfaltungen, Zeitpunkte vor dem Ereignis, unmögliche Stimmenzahlen und fehlende Gegenlesart-Sätze bleiben offene Punkte |
