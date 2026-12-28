# Review: Jagdgesetze Steiermark und Tirol (Wildschadenverhütung, Verfahren, Pachtpflichten)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten (semantische Gegenprüfung).

Gegenstand: `StmkJagdG/{Vorkehrungen,Schadensverfahren,Pachtbindung}.lean`, `TirJagdG/{Verhuetung,Pachtbindung}.lean`,
`Fragen/JagdPachtWildschaden.lean` und die Kopfänderungen in den bestehenden Modulen. Stand der Prüfung 28. Dezember 2026.
Zuerst Normtext, Signaturen und Fragesätze gelesen und selbst beantwortet, dann die Modelle. Nur gelesen, nichts gebaut; die
Ergebnisse sind aus den Definitionen abgelesen, nicht mit Lean ausgewertet.

**Ergebnis:** 5 Funde Klasse 1, 9 Funde Klasse 2, 6 Funde Klasse 3, 4 Funde Klasse 4. Die neun Antworten der Fragen und alle
Grenztage des Prüfblatts (Schreckschuss, 42 Tage, sieben Werktage, Ernte, acht und drei Wochen) stimmen mit meinen eigenen
Ergebnissen überein.

## Klasse 1: inhaltlich falsch

**1.1 Falscher Rechtssatz zitiert (Tirol § 52).**
`TirJagdG/Verhuetung.lean`, Kopf, `## Rechtsprechung`.
* VwGH 2011/03/0177 wird mit `ECLI:…:2013:2011030177.X01` für „Maßnahmen nach § 52 dürfen nur erlassen werden, wenn die
  Voraussetzungen vorliegen und geprüft wurden“ angeführt. X01 handelt von der Kompetenz (Abwehr der Gefahren aus dem Wildstand
  ist Landes-Jagdrecht, nicht Forstwesen). Der angeführte Satz steht in **X05**.
* VwGH Ra 2017/03/0104 wird mit `…L02` für die unionsrechtliche Beurteilung der Voraussetzungen des § 52 Abs 1 angeführt. L02 ist
  der allgemeine Satz zur richtlinienkonformen Auslegung; die Aussage zu § 52 Abs 1 steht in **L03**.

Vorschlag: X05 und L03 setzen. Aus L03 gehört außerdem in den Docstring von `abschussVorzuschreiben`, dass der Begriff
„Wildschäden“ in § 52 Abs 1 nach diesem Rechtssatz nicht durch § 2 Abs 7 eingeschränkt ist (Eingabe `wildschadenAufgetreten`).
Zu 92/03/0266 X01: passt.

**1.2 Befund „Kein Jagdgesetz-Ersatz mehr für Ausbrüche“ ist nicht belegt.**
`StmkJagdG/Schadensverfahren.lean`, `## Befunde`, erster Punkt.
Entfallen ist nur die Sonderregel des früheren § 66 Abs 1. § 64 Abs 1 lit b (`LST40036284`) ersetzt weiter „den innerhalb
ihres/seines Jagdgebietes vom Wild“ verursachten Schaden, mit den Grenzen der Abs 1 und 3 (Jagdzeiten). Ob ausgebrochenes
Gehegewild darunter fällt, sagt kein gelesener Text. Die Überschrift behauptet also aus dem Schweigen des § 66 ein Nein, das
das Gesetz nicht gibt (möglicherweise gilt das Gegenteil). Dass nur „ein anderer Anspruch (ABGB)“ ungeprüft sei, verstärkt das.
Vorschlag: „§ 66 enthält keine eigene Ersatzregel mehr; ob § 64 Abs 1 lit b ausgebrochenes Wild erfasst, ist offen.“

**1.3 Zahlungsfrist ohne die Voraussetzung „binnen 14 Tagen anerkannt“.**
`StmkJagdG/Schadensverfahren.lean`, `zahlungRechtzeitig`.
§ 71 Abs 4 Satz 1: Zahlungspflicht nur, wenn **beide** die Schadenshöhe „binnen 14 Tagen schriftlich anerkannt“ haben; sonst
Rechtsweg (Abs 5). Die Funktion kennt den Tag der Verständigung nicht. Gegenbeispiel: Verständigung 1. 3. 2026, Anerkennungen
1. und 5. 6. 2026, Zahlung 19. 6.: das Modell sagt `ja` (rechtzeitig), obwohl Satz 1 gar nicht greift.
Zweitens ist „binnen weiteren 14 Tagen“ auf die spätere Anerkennung festgelegt. Die Gegenlesart (14 Tage anschließend an die
ersten 14 Tage, also bis Tag 28 nach der Verständigung) wird weder genannt noch an einem Beispiel gezeigt; das Modell kann
dort `nein` sagen.
Vorschlag: Eingabe `verstaendigt : Datum`; späte Anerkennung als eigener Ausgang („Satz 1 greift nicht“); zwischen den beiden
Lesarten `offen`.

**1.4 `erlegenImZaun` lässt „wenn erforderlich“ weg.**
`StmkJagdG/Vorkehrungen.lean`.
§ 62 Abs 2 letzter Satz: „dürfen auch in der Schonzeit und, **wenn erforderlich**, zusätzlich zum Abschussplan … erlegt werden“.
Der Docstring fragt „auch in der Schonzeit und zusätzlich zum Abschussplan?“ und gibt `ja` allein aus `austreibbar = false`.
Vorschlag: Eingabe `ueberPlanErforderlich : Wertung` mit eigener Funktion für den Abschuss über den Plan hinaus, oder den
Docstring auf die Schonzeit beschränken und den Planteil als nicht modelliert nennen.

**1.5 Schutzmaßnahmen: `ja` ohne die Voraussetzungen des Abs 4.**
`TirJagdG/Verhuetung.lean`, `massnahmeZulaessig`, `zaunVoraussetzung`, `inductive Massnahme`.
`massnahmeZulaessig` („Ist eine Maßnahme des Abs 2 überhaupt zulässig?“) nimmt keine `Massnahme` entgegen; der Typ wird nirgends
verwendet. Für einen Wildzaun liefert `massnahmeZulaessig … .ja = some .ja`, auch wenn `zaunVoraussetzung … none = some .nein`
ist. Außerdem fehlt § 52 Abs 4 Satz 1 (Verhältnismäßigkeit; Bewirtschaftung nicht unzumutbar erschwert) ganz, auch unter „Nicht
modelliert“.
Vorschlag: eine Funktion mit `Massnahme`, `monate` und `verhaeltnismaessig : Wertung`; Satz, dass lit c ohne die vier Jahre nie
`ja` ist.

## Klasse 2: irreführend oder unvollständig

**2.1 Befundtitel „Schweigen heißt Erlöschen“ sagt das Gegenteil des Modells.**
`StmkJagdG/Pachtbindung.lean`, `## Befunde`. Bei fehlender Entscheidung gibt `auswechslung` `schwebend`; erloschen ist die Pacht
nur nach Versagung. Der genannte Satz `haftung_bis_zur_genehmigung` zeigt zudem nichts zum Erlöschen.
Vorschlag: „Versagung beendet die Pacht, bis zur Entscheidung haftet das alte Mitglied“.

**2.2 Haftung und Anzeige ohne Jagdart.**
`ausgeschiedenHaftet`, `ausscheidenAngezeigt`. `solidarhaftung … .eigenjagd = offen`, aber `ausgeschiedenHaftet am false = ja`
ohne jede Jagdart, obwohl das Modul selbst Abs 8 Satz 2 auf die Gemeindejagd liest. Abs 8 Satz 1 (Anzeige) gilt ausdrücklich nur
für eine Gesellschaft, „die eine Gemeindejagd gepachtet hat“; die Funktion verlangt die Anzeige für jede.
Vorschlag: `Jagdart` als Eingabe, für die Eigenjagd `offen`.

**2.3 Rechtsprechung zu § 15 nicht beim VwGH gesucht.**
`StmkJagdG/Pachtbindung.lean`, `## Rechtsprechung`: „§15: Justiz 0 Treffer“. Die wiederholte Abfrage
(`judikatur "JagdG Stmk §15" --gericht Vwgh`, 28. 12. 2026) gibt 10 Treffer, darunter zu **§ 15 Abs 8** (Gesetz 1954) VwGH
0179/78 vom 29. Mai 1978, `…X01`: »Der Tatbestand des Ausscheiders bzw der Auswechslung im Sinne des § 15 Abs 8 d. Stmk.
Jagdgesetzes 1954 bezieht sich auf die Mitgliedschaft zur Jagdgesellschaft.« und `…X02`: die Erfüllung ist nach den
zivilrechtlichen Beziehungen im Gesellschaftsverhältnis zu beurteilen. Auch Ra 2021/03/0305 steht unter § 15 (Abs 6).
Vorschlag: nachtragen (als Rechtssätze zur Fassung 1954 gekennzeichnet). Ebenso nennt `Schadensverfahren.lean` für §§ 66 und 71
nur 0 Treffer, ohne zu sagen, dass nur „Justiz“ gesucht wurde.

**2.4 `schreckschuss` ohne Artenschutz und ohne Berechtigten.**
`StmkJagdG/Vorkehrungen.lean`. § 62 Abs 2a („darf nur vertrieben werden, wenn … Ausnahmen“) gilt auch für das Vertreiben durch
Schreckschüsse, `schreckschuss` fragt aber weder nach geschütztem Wild noch danach, wer schießt (Grundeigentümer,
Grundbesitzer oder von ihnen bestimmte Personen). `some true` ist damit zu weit.
Vorschlag: mit `vertreiben` verknüpfen (`geschuetzt`, `ausnahmeErteilt`) und den Personenkreis als Eingabe.

**2.5 `@key` auf Abs 1 deckt mehr, als modelliert ist.**
`vorkehrungZulaessig` trägt `p62/abs1`, bildet aber nur Satz 4 ab; Sätze 1 und 2 (`zaunBefugnis`) haben keinen Schlüssel, Satz 3
(Befugnis zum Einzelschutz) hat keine Funktion und steht nicht unter „Nicht modelliert“.
Vorschlag: `zaunBefugnis` mit `abs1/satz1-2`, `vorkehrungZulaessig` mit `abs1/satz4`, Satz 3 modellieren oder nennen. Ähnlich:
`@key p62/abs3` ohne die Informationspflicht, `@key p52/abs1` ohne lit b und c, `vertreiben` ohne Schlüssel für Abs 2a.

**2.6 § 71 Abs 2 Satz 4 fehlt still.**
`StmkJagdG/Schadensverfahren.lean`: „Im Falle des § 68 erfolgt die Festsetzung … erst unmittelbar vor der Ernte.“ Weder
modelliert noch unter „Nicht modelliert“. `besichtigungRechtzeitig` rechnet die Zwei-Wochen-Frist ohne diese Einschränkung, und
die neue Zeile in `StmkJagdG/Wildschaden.lean` liest sich, als stünden Abs 2 und 4 vollständig dort. Satz 5
(`ernteverstaendigungRechtzeitig`) gilt nur in diesem Fall; das sagt der Docstring nicht.
Vorschlag: eine Zeile in `massgebend` oder unter „Nicht modelliert“.

**2.7 „Vor dem jeweiligen Beginn: `none`“ stimmt nicht.**
`kosten` und `kostenfestsetzung` haben kein Datum (§ 71 in dieser Fassung ab 14. 5. 2025), `beiratFristende`, `befugt`,
`antragsberechtigt` und `meldungUndUebergabe` ebenso wenig (§§ 52, 52b ab 1. 4. 2026).
Vorschlag: `am` ergänzen oder die Ausnahme im Kopf nennen.

**2.8 24/72 Stunden als „rechtzeitig“.**
`meldungUndUebergabe`: § 52b Abs 9 verlangt „unverzüglich, längstens binnen 24 Stunden“. `true` bei 24 Stunden sagt mehr als der
Text; nur das Überschreiten steht fest.
Vorschlag: `Wertung` mit `nein` über der Höchstfrist, sonst `offen` (oder `unverzueglich : Wertung` als Eingabe), oder in
`innerhalbHoechstfrist` umbenennen.

**2.9 Auskunft: Antwort in der Zukunft.**
`TirJagdG/Pachtbindung.lean`, `auskunftBeiBehoerde`: Bei `antwort = some a` wird `heute` nicht gelesen. Verlangen 1. 6., Antwort
(erst) 23. 6., heute 2. 6.: `ja`, obwohl der Docstring sagt „Während der Frist `nein`“.
Vorschlag: eine Antwort nach `heute` wie `none` behandeln (und eine Antwort vor dem Verlangen als `none` des Ergebnisses).

## Klasse 3: kleiner

* **3.1** `abschussPflicht` verlangt ein Mitteilungsdatum. Hat der Halter nicht gemeldet, ist der Fall nicht eingebbar, obwohl
  nach der ersten Lesart die Frist läuft. Vorschlag: `Option Datum`.
* **3.2** `entnahmeNachEreignis`: Die Lesart „acht Wochen ohne Verschiebung“ nennt keine Gegenlesart; an die Frist knüpft eine
  Handlung (AGENTS, „Rahmen, Beginn, Richtung“). Vorschlag: Gegenlesart nennen oder an freien Tagen `offen`.
* **3.3** `beiratFristende` heißt im Docstring „zwingende Wartefrist“. Abs 3 sagt „binnen längstens einer Woche“: Höchstfrist für
  die Stellungnahme, die Behörde kann kürzer setzen. Docstring ändern.
* **3.4** `duldungEntfernung` (Konstante) und `einstweiligeVerfuegungZulaessig` (reicht die Wertung durch) sind außer dem Datum
  kein Modell. § 52 Abs 5 Satz 2 und § 20a Abs 2 Satz 4 (Versagungsgründe) stehen nicht unter „Nicht modelliert“.
* **3.5** § 68 Abs 1 (ortsüblicher Marktpreis) steht als Zitat im Kopf, ist aber weder modelliert noch unter „Nicht modelliert“.
* **3.6** Prüfblatt: § 65 ist als „ohne Rechnung“ eingeordnet, ordnet aber die Ersatzpflicht einem Gebiet zu (modellierbar).
  § 63 Abs 2 (Pflicht ohne genannte Folge) und §§ 82h bis 82j (nachgelesen) sind ohne Einwand.

## Klasse 4: Prosa

* **4.1** `frage_damhirsch`: „Stein- und Gamswild und führende Stücke sind ausgenommen“ lässt „innehabende“ Stücke und den
  Nachweis des Ausbruchs weg.
* **4.2** `frage_schreckschuss_ribisel`: besser „§ 62 gibt die Befugnis außerhalb dieser Zeit nicht“; das Modell liest das
  Fenster als Grenze.
* **4.3** Kopf `Vorkehrungen.lean`: „Vor dem 6. Februar 2024: `none`“, `altzaunDarfBleiben` und `arbeitZulaessig` geben aber bis
  28. 11. 2024 `none` (§ 82g stand schon seit 6. 2. 2024 im Gesetz, § 84 Abs 22; frühere Fassung nicht gelesen). Im Kopf sagen.
  Ebenso gibt `abschussPflicht` auch für Ausbrüche vor dem 7. 7. 2026 `none`, was nur der Code sagt.
* **4.4** `zaun_erst_nach_anderen` entfaltet nur die Definition; im Docstring als ausgewiesen kennzeichnen (steht als
  Schlüsselsatz in der Modultabelle).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1.1 | X05 und L03 zitiert; Docstring von `abschussVorzuschreiben` nennt den weiten Begriff ‚Wildschäden‘. |
| 1.2 | Befund neu gefasst: keine eigene Ersatzregel in § 66; ob § 64 Abs 1 lit b greift, ist offen. |
| 1.3 | `zahlungRechtzeitig` mit Tag der Verständigung, Ausgang `satzGreiftNicht`, zweite Lesart (Tag 28) als `offen`; Satz `zahlung_nur_mit_anerkennung`. |
| 1.4 | `erlegenImZaun` nur Schonzeit; neu `erlegenUeberAbschussplan` mit Wertung ‚erforderlich‘. |
| 1.5 | `massnahmeZulaessig` mit Maßnahme, Verhältnismäßigkeit (Abs 4 Satz 1) und Vierjahresvoraussetzung; Satz `zaun_nie_ohne_unzulaenglichkeit`. |
| 2.1 | Befundtitel geändert. |
| 2.2 | `ausgeschiedenHaftet` und `ausscheidenAngezeigt` mit Jagdart; Eigenjagd `offen`. |
| 2.3 | VwGH 0179/78 (X01, X02) zu § 15 nachgetragen; Abfragen zu §§ 66, 71 beim VwGH nachgeholt und genannt. |
| 2.4 | `schreckschuss` mit Personenkreis, Artenschutz und Ausnahme. |
| 2.5 | Schlüssel auf Satzebene; Abs 1 Satz 3 und Abs 3 Satz 2 als nicht modelliert; `vertreiben` mit Abs 2a; § 52 Abs 1 lit b und c stehen unter ‚Nicht modelliert‘. |
| 2.6 | Neu `festsetzungErstVorErnte` (Satz 4); Satz 5 als Fall des Satzes 4 bezeichnet. |
| 2.7 | `kosten`, `kostenfestsetzung`, `meldungUndUebergabe` mit Stichtag; für `antragsberechtigt`, `befugt`, `beiratFristende` die Ausnahme im Kopf genannt. |
| 2.8 | `meldungUndUebergabe`: über der Höchstfrist `nein`, sonst `offen`. |
| 2.9 | Antwort nach `heute` zählt nicht, Antwort vor dem Verlangen ergibt `none`. |
| 3.1 | `abschussPflicht` mit `Option Datum` für die Mitteilung. |
| 3.2 | Acht Wochen: an freien Tagen `offen`, Gegenlesart genannt, Grenzbeispiel. |
| 3.3 | Docstring: Höchstfrist. |
| 3.4, 3.5 | Unter ‚Nicht modelliert‘ ergänzt. |
| 3.6 | Nicht modelliert belassen: § 65 ordnet nur zu, wo der Schaden zu ersetzen ist, ohne Rechnung (im Kopf genannt). |
| 4.1, 4.2 | Fragen ergänzt. |
| 4.3 | Beide Stichtage im Kopf genannt. |
| 4.4 | Der entfaltende Satz ist durch den allgemeinen Satz zu 1.5 ersetzt. |
