Gemini nicht verfügbar; Review durch Claude-Subagent.

# Review: K-JSG Allaussagen und Fragen (16. 12. 2026)

Gegenstand: `AustrianLawLean/KJSG/Allaussagen.lean`, `AustrianLawLean/Fragen/KaerntnerJugendschutz.lean`
(gegen `KJSG/Querschnitt.lean` und `Grundlagen/Jugendschutz.lean`, `Grundlagen/Uhrzeit.lean`).
Maßstab: `.agents/skills/semantische-pruefung/SKILL.md`. Der Gesetzestext stammt aus dem Kopf von
`KJSG/Querschnitt.lean` (RIS war nicht erreichbar); eine Judikatur-Abfrage war nicht möglich.

Gesamteindruck: Alle Sätze beweisen, was ihre Richtung angibt (Monotonien mit richtiger Richtung,
Gegenstücke "genau dann" stimmen mit den Definitionen überein; Ungleichungsrichtung bei
`stoffVerboten_alter_antiton`, `erlaubteZeit_alter_monoton`, `promille_*` geprüft, auch
Zahlenbeispiele in beide Richtungen). Die Funde betreffen vor allem Prosa, die dem Gesetz mehr
zuschreibt, als das Modell trägt.

## Klasse 3: überzogene Behauptungen

**1. `heilzweck_nur_rauschmittel`, zweiter Teil (Z. 123-130), und Befund "Die Abgabe folgt dem Besitz"
(Z. 44-48): Abgabeverbot trotz ärztlicher Anordnung unterstellt.**
Der Docstring sagt "die Abgabe bleibt für den Dritten verboten (Modellaussage: Abs 5 hat keine
Heilzweck-Ausnahme im Wortlaut)". Abs 5 knüpft aber an Waren an, die Kinder und Jugendliche "nach
dieser Bestimmung nicht erwerben, besitzen und konsumieren dürfen". Was nach Abs 4 Satz 2 bei ärztlicher
Anordnung zu Heilzwecken erlaubt ist, fällt nach dem Wortlaut gerade nicht darunter; naheliegend ist
daher die Lesart, dass die Abgabe auf ärztliche Anordnung (Apotheke) nicht verboten ist. Das Modell
(`abgabeVerboten` kennt keinen Parameter `medizinisch`) legt sich auf die Gegenlesart fest und nennt sie
nur "Modellaussage", nicht Lesart mit Gegenargument. Der Satz beweist nur die Definition. Vorschlag:
als offene Lesart kennzeichnen (das Gegenargument nennen), nicht "bleibt verboten" schreiben. Dasselbe
Problem steckt in Frage 2 nur indirekt (dort ist die Annahme "kein Heilzweck" genannt, bei Spirituosen
ist es unschädlich).

**2. `stoffVerboten_ort_handlung_egal` (Z. 104-109) und Befund Z. 47-48: "keine Handlungsunterscheidung
(§ 12)" gilt nur für `stoffVerboten`, nicht für § 12.**
Die Überschrift des Satzes behauptet eine Eigenschaft des Gesetzes. Abs 2 Satz 2 unterscheidet aber
gerade die Handlung: Er beschränkt nur den Konsum (Promillegrenze), nicht Erwerb und Besitz. Der Satz
gilt nur für die Lücke-behaftete Funktion `stoffVerboten`. Der Befund leitet zudem "auch die Handlung
... ohne Einfluss" aus "§ 12 nennt keine Ortsbeschränkung" ab; das ist ein Fehlschluss (Ort und Handlung
sind zwei Dinge; nur der Ort ist durch den Wortlaut gedeckt). Gegenbeispiel: 16-Jähriger, 0,5 Promille,
Bier: Besitz erlaubt, Konsum verboten. Vorschlag: Den Satz als "Eigenschaft des Modells (`stoffVerboten`)"
bezeichnen und im Befund Handlung und Ort trennen; die Handlungsunabhängigkeit gilt nur für Abs 1 bis 4
ohne Abs 2 Satz 2.

**3. `grund_wirkungslos_bei_veranstaltung` (Z. 248-255) und Befund Z. 62-64: Lesart als "Wortlaut"
bezeichnet.**
Abs 2 sagt: "Abs. 1 gilt nicht, wenn der Aufenthalt an allgemein zugänglichen Orten aus einem triftigen
Grund erforderlich ist." Das Modell versagt den Grund immer, sobald `oeffentlicheVeranstaltung = true`
ist, auch wenn `allgemeinZugaenglich = true` zugleich gilt (die Flags schließen einander laut
`Ort`-Docstring nicht aus; Beispiel: Straßenfest auf der Straße). Wortlautnah ist die Lesart "Abs 1
trennt Aufenthalt und Veranstaltungsbesuch, Abs 2 nennt nur den Aufenthalt", zwingend ist sie nicht.
Der Docstring schreibt "Wortlaut", der Befund "nach dem Wortlaut nicht". Vorschlag: "Lesart" und der
Überlappungsfall nennen.

**4. `privat_aufenthalt_immer_erlaubt` (Z. 241-246) und `grund_hilft_am_oeffentlichen_ort`
(Z. 257-262): Gastgewerbebetriebe, Buschenschanken und Vereinslokale.**
§ 8 Abs 1 nennt diese Orte ausdrücklich neben den "allgemein zugänglichen Orten". Das Modell hat dafür
kein eigenes Merkmal; es bildet sie über `allgemeinZugaenglich` ab (Kommentar im `Ort`: "Gaststätten,
Lokale"). Ein nicht allgemein zugängliches Vereinslokal (Mitglieder) hat im Modell dann
`allgemeinZugaenglich = false` und wäre nach dem Satz "immer erlaubt", obwohl § 8 Abs 1 es erfasst. Und
bei einem Lokal hilft der triftige Grund im Modell (als "allgemein zugänglicher Ort"), obwohl Abs 2 nach
dem Wortlaut nur "allgemein zugängliche Orte" nennt, nicht Gastgewerbebetriebe. Weder Befund noch
Docstring nennen diese Abbildung; "§ 8 Abs 1 erfasst nur die genannten Orte" stimmt nur, wenn das
Flag diese Orte vollständig abdeckt. Vorschlag: Annahme zur Abbildung der Ortsmerkmale in Befund und
Docstring nennen (und unter "Nicht modelliert": Vereinslokal ohne allgemeine Zugänglichkeit).

**5. `ausnahmeAufsicht_gdw` (Z. 293-298) und `ausnahmeAufsichtFuerKind`: "scharfe Grenze" und fehlende
Tatbestandsmerkmale von § 4 Abs 2.**
Der Docstring beschreibt die Ausnahme als "Kind unter 14, Aufsichtsperson mindestens zwei Jahre
älter". Nach § 4 Abs 2 (Kopfzitat im Querschnitt) gilt zusätzlich: (a) die Aufsichtsperson ist nicht
volljährig (Abs 2 regelt die Aufsicht "von nicht volljährigen Personen"; das Modell lässt `a = 30` zu,
dort greift aber Abs 1 lit b), (b) bei noch nicht schulpflichtigen Kindern muss die Aufsichtsperson
selbst schulpflichtig sein, sonst genügt "Kind oder Jugendlicher", (c) "vorübergehend" (nicht
modelliert, vertretbar). Gegenbeispiel zu (b): Kind 3, Aufsicht 5 (noch nicht schulpflichtig) gilt im
Modell als zulässig. Der Satz ist nur "scharf" gegenüber der Definition. Weder Befund noch "Nicht
modelliert" der neuen Datei nennen das (die Befund- und Nicht-modelliert-Abschnitte erwähnen § 4
überhaupt nicht, obwohl die Modultabelle § 4 nennt). Zudem rechnet das Modell mit ganzen Jahren; "zwei
Jahre älter" nach Geburtsdatum kann abweichen. Vorschlag: Ergänzung unter "Nicht modelliert" und im
Docstring "nur diese Teile von Abs 2".

## Klasse 4: kleinere Unschärfen

**6. Widerspruch zwischen Befund und Docstring bei der Grenzminute 5:00.**
Befund Z. 60-61: "Ob 5:00 Uhr bereits wieder erlaubt ist, entscheidet der Wortlaut ebenfalls nicht".
Docstring `grenzminuten_lesart_kind` (Z. 264-267): "das Modell weicht in dieser einen Minute (und der
Minute 5:00) davon ab", also wird für 5:00 ein Wortlautverstoß unterstellt. Beides lässt sich nicht
zugleich halten. Die Kennzeichnung der Grenzen als Lesart ist sonst richtig: 23:00 (Kinder) und 1:00
(14/15) sind im Modell erlaubt, nach dem Wortlaut "von 23.00 Uhr" mit größerer Wahrscheinlichkeit
verboten; die Sätze `grenzminuten_lesart_*` stimmen mit der Definition überein (`Uhrzeit.zwischen`
schließt beide Grenzen ein). Vorschlag: im Docstring "(und, falls 'bis 5.00 Uhr' die Minute noch
umfasst, auch 5:00)".

**7. Befund "Die Abgabe folgt dem Besitz" (Z. 44): Überschrift und Text passen nicht.**
Der Text sagt "genau dann ..., wenn es dem jungen Menschen den Konsum verbietet", die Überschrift "dem
Besitz", der Satz hat die Handlung als beliebiges `h`. Außerdem ist "genau dann" relativ zu
`stoffVerboten` und damit zur Promille-Lücke: Für 16/17-Jährige mit 0,5 Promille ist der Konsum nach
Abs 2 Satz 2 verboten, die Abgabe (Abs 5 verlangt "erwerben, besitzen und konsumieren") im Modell nicht.
Das ist eine Folge von Abs 5 ("und"), sollte aber im Befund stehen, weil sonst "Abgabe = Konsumverbot"
den Gesetzestext zu überdehnen scheint. Der Satz `abgabeVerboten_gdw_stoffVerboten` beweist zudem nur,
dass zwei Hilfsdefinitionen übereinstimmen (Definitionsentfaltung); als solcher ist er im Docstring nicht
ausgewiesen ("Modellaussage" genügt nicht ganz).

**8. `erwachsen_nichts_verboten` (Z. 96-102): "Ab 18 Jahren ist nichts mehr verboten".**
Gilt nur für die beiden Funktionen und die in § 12 modellierten Stoffe; Abs 5 sagt zudem nichts über
Erwachsene als Konsumenten, aber Erwachsene dürfen Tabak nicht an Minderjährige weitergeben (Abs 3,
"Weitergabe"). Das Modell kennt die Handlung "Weitergabe" nicht. Der Docstring sollte "in diesen beiden
Funktionen" schreiben. Ferner trägt er "§ 3 Abs 1: Erwachsene sind keine Jugendlichen"; der zweite Satz
von § 3 Abs 1 (Verheiratete, Präsenzdiener sind Erwachsenen gleichgestellt) ist nur im Abschnitt
"Nicht modelliert" genannt; für den Satz ist das richtig, gegen Missverständnis ("unter 18 immer jung")
sollte der Hinweis aber auch bei `jung`-Aussagen (`stoffVerboten_alter_antiton`) stehen.

**9. Frage 2 (Schnaps mit 17), Z. 24-29: Fundstelle und Annahme.**
(a) "für jedes Alter 0 bis 17, § 12 Abs 2 Satz 1": Für unter 16 folgt das Verbot aus Abs 1, erst für 16
und 17 aus Abs 2 Satz 1. (b) Abs 2 Satz 1 erfasst nach dem Kopfzitat nur Getränke mit gebranntem Alkohol
"und mehr als 0,5 Volumenprozent Alkoholgehalt"; `Stoff.spirituose` kennt die Grenze nicht (laut
Querschnitt "nicht modelliert"). Die Annahmenzeile der Frage nennt nur "kein Heilzweck". Antwort "Nein"
bleibt für Schnaps richtig, aber die Annahme "Getränk mit gebranntem Alkohol über 0,5 Vol.-%" gehört
dazu. Die Behauptung "Abgabeverbot folgt dem Konsumverbot" ist in dieser Frage als "im Modell" markiert
(ausreichend); für Spirituosen deckt sie auch der Wortlaut von Abs 2/Abs 5.

**10. Frage 1 (Bier mit 16), Z. 14-22.**
Antwort in der Sache richtig (Abs 1 nein, Abs 2 Satz 2 "weniger als 0,5 Promille", 0,4 erlaubt, 0,5
verboten; Annahmen Bier ohne gebrannten Alkohol und Blutalkohol in Zehntelpromille genannt). Fehlt: die
Alternative der Atemluft (0,25 mg/l) ist nicht modelliert, der Text lässt offen, ob die Grenze nur für
das Blut gilt; und der Hinweis, dass die Promille-Grenze für Abs 2 Satz 2 für den Moment des Konsums
gilt, nicht für den Besitz. Kleiner Zusatz vorgeschlagen.

**11. Frage 3 und Frage 4: Antworten richtig, Grenzen sauber genannt.**
Frage 3: 22:59 ja, 23:01 nein, 23:00 als Lesart gekennzeichnet; Annahmen genannt. Der Satz beweist
`erlaubteZeit`, die Annahmen (Ort, keine Aufsicht, kein Grund) gelten für den Gesamtaufenthalt und stehen
dabei. Frage 4: Der Allsatz `ab_16_keine_ausgehzeit` gilt nur für § 8 Abs 1; der Zusatz "Das gilt für jeden
Aufenthalt" sollte "nach § 8 Abs 1 (nicht für jugendgefährdende Betriebe, Abs 3 bis 5)" lauten, weil
Abs 3 bis 5 nicht modelliert sind. Die Lesart von "bis zum vollendeten 16. Lebensjahr" als "unter 16"
ist durch Abs 2 "ab dem vollendeten 16." (§ 12) und die übrige Systematik gedeckt, dennoch eine Lesart.

**12. Keine Judikatur-Abfrage; Integration offen.**
Die Datei sagt ehrlich "Rechtsprechung: keine eigene ... nicht gesucht". `AGENTS.md` verlangt für die
Kernbestimmung eine Abfrage (RIS war nicht erreichbar; nachzuholen). Außerdem melden
`python3 tools/module_erzeugen.py --pruefen`: `AustrianLawLean.lean` und `site/module.md` kennen das
neue Modul noch nicht (`python3 tools/module_erzeugen.py` ausführen); die Fragen-Datei hat keine
`-- Modultabelle`-Zeile (wie die meisten Fragen, in Ordnung).

## Bestätigt (ohne Fund)

* `stoffVerboten_alter_antiton`, `abgabeVerboten_alter_antiton`: Richtung richtig, "gilt für jedes Alter"
  stimmt; die Behauptung folgt aus den Altersgrenzen 16/18 der Definitionen (Befund Z. 38-43 stimmt).
* `aufenthaltErlaubt_alter_monoton`: Richtung richtig ("verboten bleibt verboten, wenn jünger" ist die
  Kontraposition, Befund stimmt).
* `bierWein_verbot_gdw_unter_16`, `spirituose_nikotin_verbot_gdw_unter_18`, `promille_gdw`,
  `promille_antiton_bak`, `promille_monoton_alter`: Docstrings entsprechen den Aussagen.
* `promille_luecke_stoffVerboten`: Aussage zur Lücke von `stoffVerboten` (16 Jahre, 0,5 Promille,
  Bier, Konsum: "nicht verboten", obwohl Abs 2 Satz 2 es verbietet) ist richtig und ehrlich
  gekennzeichnet. Die Atemluftgrenze ist als nicht modelliert genannt.
* `erlaubteZeit_gdw`, `aufenthaltErlaubt_gdw`: Docstrings stimmen, als Hilfssätze ausgewiesen.
* Heilzweck nur in Abs 4: Das Modell lässt `medizinisch` nur bei `.rauschmittel` wirken, das entspricht
  Abs 4 Satz 2; der Name `heilzweck_nur_rauschmittel` ist für den Konsum richtig (Fund 1 betrifft nur die
  Abgabe).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Heilzweck/Abgabe) | Als Lesart gekennzeichnet in `heilzweck_nur_rauschmittel` und im Befund. |
| 2 (Handlung egal) | Befund und Docstring auf `stoffVerboten` beschränkt, Promille nur für Konsum genannt. |
| 3 (Grund bei Veranstaltung) | „Wortlaut“ durch „Lesart“ ersetzt, Straßenfest als Anwendung genannt. |
| 4 (Lokale) | Im Befund als Grenze des Modells genannt. |
| 5 (§ 4 Abs 2) | In „Nicht modelliert“ aufgenommen, „scharf“ nur für die Funktion. |
| 6 (5:00) | Docstring widerspruchsfrei gemacht. |
| 7 (Befund Abgabe) | Überschrift und Text angeglichen, Bezug auf zwei Definitionen genannt. |
| 8 (Erwachsene) | „in diesen beiden Funktionen“. |
| 9 bis 11 (Fragen) | Annahmen und Abs-Verweise ergänzt, Atemluft genannt. |
| 12 (Verfahren) | `module_erzeugen.py` ausgeführt; keine Judikatur-Abfrage (RIS geschlossen), im PR vermerkt. |
