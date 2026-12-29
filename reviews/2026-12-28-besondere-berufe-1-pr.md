# Review: Arbeitsrecht einzelner Berufe, Teil 1, zweiter Durchgang (28. 12. 2026)

Dateien: `AustrianLawLean/KAAZG/Arbeitszeit.lean` (K), `Baeckerei/Arbeitszeit.lean` (B), `SFBZG/Betriebszeiten.lean` (S), `Fragen/ArbeitBesondereBerufe.lean` (F). Unabhängige Nachprüfung nach den Korrekturen aus `reviews/2026-12-28-besondere-berufe-1.md`: erst Gesetzestext (samt § 15 KA-AZG, § 23 BäckAG, § 7 BZG) und eigene Antworten mit Grenztagen, dann Modell. Eine Rechtsprechungsabfrage wiederholt („KA-AZG § 4“, VwGH, 10 Rechtssätze: bestätigt). Kein Build.

## Klasse 1: falsches Ergebnis

1. B, `tagesgrenzeMin`: § 2 Abs 5 erlaubt bei mehrschichtiger Arbeitsweise neun Stunden kraft Gesetzes, ohne Kollektivvertrag („Bei mehrschichtiger Arbeitsweise darf die Tagesarbeitszeit neun Stunden nicht überschreiten“), aus Anlass des Schichtwechsels bis zwölf. Das Modell gibt für diese Personen 480 Minuten, und „Nicht modelliert“ führt Abs 2 bis 5 zusammen als Kollektivvertrag. Kleinste Reparatur: Parameter `neunStunden` (Abs 2 oder 3 mit Kollektivvertrag, oder Abs 5 mehrschichtig), Docstring und „Nicht modelliert“ berichtigen (Schichtwechsel nicht modelliert). Frage „zehn Stunden“: „nur als Überstunden“ mit dem Vorbehalt des Schichtwechsels versehen.

## Klasse 2: irreführend oder unbelegt

2. B, `wochenendruheEingehalten`: Bei Abschlussarbeit und Schichtbetrieb kommt immer `none`, auch wenn beide Lesarten gleich ausgehen (Ruhe unter 36 Stunden: nein; das eigene Beispiel Samstag 14 Uhr bis Montag 2 Uhr: nach Abs 2 wie nach Abs 3 ja). Das widerspricht „feststehend schlägt offen“. Reparatur: beide Lesarten rechnen, bei gleichem Ergebnis `some`, sonst `none`.
3. B und K, Grenzen nur scheinbar geprüft. „Samstag 13.01 Uhr bis Montag 1 Uhr“ (und 14 Uhr) scheitert schon an den 36 Stunden, der Docstring „Eine Minute später beginnen reicht nicht“ belegt die 13-Uhr-Grenze also nicht. 15 Uhr, 18 Uhr und die frühesten Enden (20 Uhr, 18 Uhr) sind nicht beidseitig geprüft. In K bestimmt die Mindestverlängerung von elf Stunden in keinem Beispiel das Ergebnis (bei 25 Stunden gewinnt der Überschuss). Reparatur: 13:01 bis Montag 1:01 ergibt `false`, je ein Paar für 15, 18, 20 und 18 Uhr; `ruheNachVerlaengertemDienst 781 = 1320`.
4. B, „Nicht modelliert“: § 6 (Ruhepause von einer halben Stunde, davon eine Viertelstunde Arbeitszeit) und § 13 (Sonntagszuschlag 100 vH) fehlen ganz. Reparatur: je eine Zeile.
5. K, „Nicht modelliert“: „§ 6 Abs 2 und 3 … nur Befund unten, kein eigener Satz“ ist falsch: Abs 2 ist als `zweiPausenNoetig` modelliert, und ein Befund zu Abs 2 oder 3 steht nicht da. „§ 5a bis 5d … siehe Bäckereiarbeiter/innengesetz für die Nachtdefinitionen“ verweist auf ein anderes Gesetz; § 5a KA-AZG hat eigene (Nachtdienstnehmer, Betriebsvereinbarung statt Kollektivvertrag). § 7a (Wochen- und Feiertagsruhe nach dem ARG) fehlt. Reparatur: drei Zeilen berichtigen.
6. K, `durchrechnungMaxWochen`: „Längster Durchrechnungszeitraum“ 26 gilt nicht allgemein, denn § 3 Abs 4 Z 2 erlaubt für § 4 Abs 4 Z 2 bis 52 Wochen. Die 26 brauchen eine Betriebsvereinbarung oder nach Abs 5 das Einvernehmen mit der Personalvertretung, nicht „Betriebsvereinbarung und Einvernehmen“. Reparatur: Docstring.
7. K, Kopf „Rechtsprechung“: Für Ungehorsamsdelikt und Kontrollsystem wird auch VwGH 2013/11/0123 angeführt; dessen Rechtssatz betrifft § 4 Abs 4 Z 4 und die Pflichtenkollision nach dem OÖ KAG. „KA-AZG 1997“ ist die Zitierweise des Gesetzes im RIS, keine eigene „Fassung 1997“. Außerdem: „die Fassungen 2015 bis 2022 (§ 15 Abs 2m bis 2p) sind hier nicht angewandt“ ist falsch, denn Abs 2o (§ 4 Abs 4b ab 1. 7. 2021) ist angewandt. Reparatur: Zahl streichen, beide Sätze berichtigen.
8. S, Kopf „Rechtsprechung“: „12 Entscheidungen“ sind 12 Einträge (Rechtssätze, Hinweis und zwei „Kein RS“) aus weniger Entscheidungen. VwGH 2006/04/0171 (5. 11. 2010, ebenso 2010/11/0226) ist der Rechtssatz zur Subsidiaritätsklausel des § 4 und damit der einzige Beleg für `strengerRecht`; er liegt vor, steht aber als „nicht gelesen und nicht verwendet“ da. Reparatur: Zahl berichtigen, Rechtssatz lesen und beim Parameter nennen.

## Klasse 3: kleiner

9. Name: Das RIS kürzt das Gesetz „BZG“ (auch `stand/BZG-10006768.json` und die Modultabelle). Ordner, Namensraum und Titel heißen „SFBZG“. Reparatur vor dem PR: `AustrianLawLean/BZG/`, Namensraum `BZG`, danach `module_erzeugen.py` und `stand/`-Pfade. Ebenso folgerichtiger wäre `BaeckAG/` statt `Baeckerei/` (RIS „BäckAG“, `stand/BaeckAG-10009018.json`). `KAAZG` passt.
10. K, Befund zu § 4 Abs 4b: „Das Modell nimmt beide als Eingaben“, es ist eine gemeinsame Eingabe `vereinbart`.
11. B, „für Nachtregeln vor dem 1. 8. 2002 gibt das Modell keine Aussage“: `nachtNach8a` und `nachtNach8b` haben kein Datum, und § 5 gilt seit 1996. Besser: „gelten für Sachverhalte ab dem 1. 8. 2002“.
12. B, „Nicht modelliert“: Die Sätze zu § 3 Abs 1 („gelten nur, wenn sie eingegeben werden“) und § 17 („gibt die Funktion dann nichts Gültiges“) sind unverständlich; gemeint ist, dass die Funktionen die Voraussetzung bzw. Ausnahme nicht prüfen. Die 40-Stunden-Woche des § 2 Abs 1 ist weder modelliert noch als fehlend genannt.
13. S: „Verleib“ statt „Verleih“. § 3 Abs 3 nimmt Verkaufstätigkeiten nur von § 3 Abs 1 und 2 aus; die Klammer im Kopf sollte das sagen.

## Korrekturen aus dem ersten Review

Die Funde 1, 2, 4, 6, 7, 13 bis 15 und 20 bis 23 sind in der Sache richtig behoben (Gastgewerbe `none`, Sonntag 12 Uhr, 23 Stunden Ruhe nach 25 Stunden, `strafeAm`). Unvollständig sind: 3 (Fund 2 oben), 5 (Fund 6), 8 (Fund 3), 17 und 18 (Fund 7), 19 (Fund 8), 11 und 12 (Funde 4 und 5).

## Bestandene Grenzfälle

13 h / 13 h 1 min; 25 h / 25 h 1 min; 55, 52 und 48 Stunden an 30. 6. / 1. 7. 2021, 2025 und 2028; Pause bei 6 h / 6 h 1 min; Ruhe 11 h; Nachtzuschlag um 20, 4 und 6 Uhr; Nacht 22 bis 5 bzw. 6 Uhr; 48 Nächte; § 7 BäckAG ab 1. 7. 2003; Z 4 lit a und b BZG; kein Offenhalten nach Z 4; 726 Euro ab 1. 1. 2002.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | `tagesgrenzeMin (neunStunden)`: Kollektivvertrag oder § 2 Abs 5 (mehrschichtig); Schichtwechsel bis zwölf Stunden als nicht modelliert genannt, Frage ergänzt. |
| 2 | `wochenendruheEingehalten` rechnet bei Abschlussarbeit im Schichtbetrieb beide Regeln und gibt `none` nur bei verschiedenem Ergebnis (`ruheErfuellt`). |
| 3 | Beispiele beidseits der Grenzen 13, 15, 18 Uhr (Beginn) und 20, 18, 12 Uhr (Ende); `ruheNachVerlaengertemDienst` bei 781 Minuten. |
| 4 | § 6 und § 13 unter „Nicht modelliert“. |
| 5 | Zeilen zu § 6 Abs 2 und 3, §§ 5a bis 5d und § 7a berichtigt. |
| 6 | Docstring von `durchrechnungMaxWochen` berichtigt; 52 Wochen als nicht modelliert genannt. |
| 7 | VwGH 2013/11/0123 gestrichen, die Sätze zur Fassung berichtigt. |
| 8 | Zählung berichtigt; VwGH 2006/04/0171 gelesen, zitiert und bei `strengerRecht` genannt. |
| 9 | Ordner und Namensräume heißen `BZG` und `BaeckAG`. |
| 10 bis 13 | Befund zu `vereinbart`, Geltungsbeginn und „Nicht modelliert“ des BäckAG, „Verleih“, Reichweite von § 3 Abs 3 und § 4 Abs 1 berichtigt; 40-Stunden-Woche genannt. |

Zusätzlich aus der Prüfung der früheren Fassungen: `tagesarbeitszeitEingehalten`, `ruheNachVerlaengertemDienst` und
`verlaengerteDiensteZulaessig` haben einen Stichtag und geben vor dem 1. 1. 2021, 1. 1. 2015 bzw. 1. 1. 2004 `none`; § 4 Abs 5
letzter Satz und § 8 Abs 2 KA-AZG stehen unter „Nicht modelliert“.
