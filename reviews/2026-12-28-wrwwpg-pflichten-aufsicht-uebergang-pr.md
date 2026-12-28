# Review vor dem PR: WWPG Pflichten, Aufsicht, Übergang

Stand: 28. Dezember 2026. Gesetzesnummer 20000277. Zweite, unabhängige Prüfung: zuerst eigene Antworten und Grenztage
aus dem gespeicherten Gesetzestext, dann Vergleich mit `WrWWPG/Personal`, `Konzepte`, `Betriebspflichten`, `Aufsicht`
und `Fragen/WohnPflegeheimeWien`. Keine RIS- oder Webabfragen, kein Build. Die Rechtsprechung wurde nicht neu gelesen.

Keine verdrehte Ungleichung. Die Anführungen in „…“, die Gesetzeswortlaut wiedergeben, stehen wörtlich im Text. Die
Grenztage stimmen mit der eigenen Rechnung: 2. März 2027 (Dienstag) noch in der Frist, 3. März überfällig; Ende am
Samstag 6. März 2027, 8. März offen, 9. März überfällig; § 29 Abs 4 (3 von 6, 4 von 7). Die nach dem ersten Review
geänderten Angaben (Dokumentnummern; § 21 ab 25. Juli 2015, `LWI40010632`) stimmen mit den gespeicherten RIS-Seiten
und `stand/` überein.

## Klasse 1: falsches Ergebnis

1. **`Aufsicht.unterlagenAufnahme` / `fehlendeUnterlagen`** (Zeilen 157–169). § 22 Abs 2 Z 2: „Nachweis der
   Verlässlichkeit des Heimträgers und der für ihn handelnden Person, sofern es sich dabei um natürliche Personen
   handelt“. Ein einziger Parameter `natuerlichePersonen` lässt Z 2 ganz wegfallen. Gegenbeispiel: Heimträger ist eine
   GmbH, die für sie handelnde Person ein Mensch. Wer nach der Rechtsform des Trägers `false` setzt, bekommt ohne
   Nachweis „nichts fehlt“, obwohl er für die handelnde Person verlangt ist. Vorschlag: zwei Eingaben
   (`traegerNatuerlich`, `handelndeNatuerlich`), Z 2 verlangt, wenn eine zutrifft; Satz
   `verlaesslichkeit_nur_natuerliche` mit dem GmbH-Fall.

## Klasse 2: irreführend

2. **`frage_auskunft_angehoerige`** (Fragen, Zeilen 35–40). Die Antwort sagt „Nein“ und nennt nur die Gründe
   Zustimmung und Auskunftspflicht. Ist die fragende Person die namhaft gemachte Vertrauensperson (§ 4 Abs 2 Z 7), gibt
   das Modell selbst für wesentliche Belange `befreit = .offen`. Vorschlag: Satz in der Antwort ergänzen und als
   drittes Konjunkt `befreit { musterOhneGrund with vertrauenspersonWesentlich := true } = .offen`.
3. **`Betriebspflichten`, „Geltungsbeginn“** (Zeilen 30–34). „Die RIS-Dokumente dieser Bestimmungen führen als
   Inkrafttreten den 1. Jänner 2014“ trifft auf keine der drei zu: § 21 ab 25. Juli 2015, §§ 25 und 26 ab
   29. September 2018. `befreitAm` antwortet ab 2014. Das ist vertretbar, weil LGBl 49/2018 in § 25 Abs 2 Z 3 nur den
   Wortlaut ersetzt, sollte aber so dastehen. Vorschlag: die Daten je Paragraph nennen und die Antwort ab 2014 damit
   begründen.

## Klasse 3: Lücke

4. **`Aufsicht.aufzuheben`** (Zeile 149). § 28 Abs 7 verlangt beim zweiten Weg Unterlagen, „aus denen die
   Mängelbehebung hervorgeht“. `unterlagenVorgelegt` meint laut Doc-Kommentar beliebige vorgelegte Unterlagen.
   Vorschlag: Feld so benennen und beschreiben.
5. **`Aufsicht.modellZulassbar`** (Zeile 190). § 24 Abs 1 verlangt einen Antrag („auf Antrag mit Bescheid“). Er ist
   weder Eingabe noch unter „Nicht modelliert“. Vorschlag: Eingabe `antrag : Bool` oder nennen.
6. **`Aufsicht.sitzungenGenuegen`** (Zeile 228). Der Text verlangt „regelmäßig, mindestens zweimal pro Jahr“. Zwei
   Sitzungen im Jänner ergeben `true`. Vorschlag: in `mindestensZweiSitzungen` umbenennen und „regelmäßig“ als nicht
   geprüft nennen.
7. **`Aufsicht.leichte_maengel_kein_verbot`** (Zeile 137). Der Doc-Kommentar spricht allgemein von leichten Mängeln,
   der Satz belegt nur `musterLeichteMaengel`. Vorschlag:
   `∀ b, b.schwerwiegend = .nein → b.unmittelbareGefahr = .nein → zuUntersagen b = .nein`.

## Klasse 4: Prosa

8. **`Aufsicht`:** Die Überschrift „Mängelauftrag und Untersagung (§ 28 Abs 4, 6, 7)“ und das Zitat zu Abs 4 bleiben,
   gerechnet wird Abs 4 nicht und unter „Nicht modelliert“ fehlt er. Dort fehlen auch § 28 Abs 3 (nur als Tatbestand in
   `Strafen`) und § 24 Abs 6 (Aufsicht gilt sinngemäß).
9. **Sätze, die eine Definition entfalten oder Einträge zählen:** `einschraenkung_nicht_nach_abs5` (`rfl`) steht als
   Befund und in der Modultabelle; `wohnheim_ohne_pflegedienstleitung`, `homepage_nur_zwei` und
   `heimordnung_ohne_fehlende` stehen als Schlüsselsätze. Nach den Modellierungsregeln sind sie im Doc-Kommentar als
   ausgewiesen zu kennzeichnen.
10. **`Konzepte`, Titel:** nennt § 18, der nicht gerechnet ist. **`Betriebspflichten`:** Annahme (4) steht vor (3).
11. **`Aufsicht`, Annahme 1:** Ob eine Überprüfung aus Anlass einer Beschwerde die Jahresfrist neu beginnen lässt
    („darüber hinaus … von Amts wegen“), bleibt ungesagt. Vorschlag: als Lesart nennen.

## Stichprobe „ohne Wirkung“

§ 3 (Ziele; wirkt nur als Maßstab in § 24, dort Wertung) und § 18 (Maßnahmen ohne Zahl): zutreffend. § 16: Abs 2 Z 5
enthält mit „bis zu Vierbettzimmer“ eine Obergrenze; `Bewohner` nennt sie als nicht gerechnet, kein Fehler im Paket.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 Unterlagen bei juristischer Person | zwei Eingaben (Träger, handelnde Personen), Satz mit dem Gesellschaftsfall |
| 2 Vertrauensperson in der Frage | Satz in der Antwort und `.offen` im Satz |
| 3 Geltungsbeginn | Tage je Bestimmung genannt; Antwort ab 2014 für §§ 25, 26 als Lesart begründet |
| 4 `aufzuheben` | Feld umbenannt und beschrieben |
| 5 Antrag bei § 24 Abs 1 | Eingabe `antrag` |
| 6 Sitzungen | `mindestensZweiSitzungen`, „regelmäßig“ als ungeprüft genannt |
| 7 leichte Mängel | Satz jetzt für alle Befundlagen ohne schwerwiegende Mängel und Gefahr |
| 8 „Nicht modelliert“ | § 28 Abs 3 und 4, § 24 Abs 6 ergänzt |
| 9 Entfaltungen | als ausgewiesen gekennzeichnet |
| 10 Titel und Reihenfolge | § 18 aus dem Titel, Annahmen geordnet |
| 11 Jahresfrist nach Beschwerdeprüfung | in Annahme 1 genannt |
