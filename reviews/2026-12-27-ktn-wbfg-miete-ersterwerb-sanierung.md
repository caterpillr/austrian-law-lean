# Review 27. Dezember 2026: K-WBFG 2017, Mietwohnbau, Vergabe, Ersterwerb, Eigenmittelersatz, Sanierung (§§ 9, 10, 16 bis 29)

**Gegenstand:** Commit `188c88a4d` samt der nicht committeten Umformulierung in `KtnWBFG/Mietwohnbau.lean` (Lesart „Rundung des Kredits“);
`KtnWBFG/{Mietwohnbau,Vergabe,Ersterwerb,Eigenmittelersatz,Sanierung}.lean`, `Fragen/WohnbaufoerderungKaernten.lean`, Prüfblatt.
`Foerderungswerber.lean` war nicht Gegenstand.

**Verfahren:** Zuerst Gesetzestext (Fassungen 2018, 10. 12. 2019, 2023, heute; § 50 und Anlage), Fragen und Signaturen gelesen und eigene
Antworten notiert, danach der Diff. Lean nicht gebaut; Gegenbeispiele sind von Hand ausgewertet. Keine Rechtsauskunft.

Funde nach Klassen: **1** falsches Ergebnis, **2** fehlende Voraussetzung oder überzogene Aussage, **3** kleiner, **4** Prosa.

## Klasse 1

1. **Erwerb eines Bestandsobjekts ohne begünstigte Person** (`Sanierung.lean`, `werberErlaubt` Z. 131, `erwerbErfuellt` Z. 211).
   § 25 Abs 2 Z 8 verlangt den Erwerb „durch begünstigte Personen“, § 27 Z 5 und § 42 Abs 6 ebenso. `werberErlaubt` lässt
   `.eigentuemer`, `.bauberechtigter`, `.verwalter` und (`inWohnung`) `.wohnungsinhaber` auch für `.erwerbBestand` durch; keine Eingabe fragt
   die Begünstigung ab. Gegenbeispiel: `foerderfaehig { beispielVorhaben with bereich := .erwerbBestand } = some .ja` (Eigentümer, Verwalter
   ebenso). „Nicht modelliert“ sagt „Ob die Person begünstigt ist, ist Eingabe“; diese Eingabe gibt es nur mittelbar über die Wahl des
   Werbers. Vorschlag: für `.erwerbBestand` nur `.beguenstigtePerson`.
2. **Eigenheim im Gruppenwohnbau von der Fünfjahresgrenze ausgenommen** (`Ersterwerb.lean`, `tatsachen` Z. 128,
   `bewilligung_nur_eigenheim` Z. 213). Nach § 5 Z 1 lit b ist der Gruppenwohnbau „mindestens drei Eigenheime“; § 22 Abs 1 Z 6 spricht vom
   „Ersterwerb von Eigenheimen“. § 22 Abs 1 Einleitung zählt „Eigenheimen im Gruppenwohnbau“ zwar eigens auf, sodass die Gegenlesart
   vertretbar ist, aber das Modell verdrahtet sie ohne Ausweis und beweist sie als Satz. Gegenbeispiel:
   `{ beispielKauf with objekt := .gruppenwohnbau, baubewilligung := ⟨1980,1,1⟩ }` ergibt `gefoerdert 0`. Vorschlag: Gruppenwohnbau wie
   Eigenheim (oder `.offen` mit Lesart), Satz auf `.eigentumswohnung` einschränken.

## Klasse 2

3. **Verfall der Zusage fehlt** (`Ersterwerb.lean`, `Kauf.zusage` Z. 118). § 22 Abs 2 letzter Satz: Ansuchen „nicht spätestens innerhalb
   von drei Jahren nach dem festgesetzten Termin für die Vollendung“, dann verliert die Zusage die Gültigkeit. Weder modelliert noch unter
   „Nicht modelliert“. Ein Antrag zehn Jahre nach dem Vollendungstermin mit `zusage := true` wird gefördert.
4. **„Ersterwerb“ selbst wird nicht geprüft.** § 5 Z 20: „der erstmalige Eigentumserwerb von Wohnraum direkt vom Errichter“. `Kauf` hat
   dafür kein Feld; ein Zweiterwerb von einem befugten Bauträger kommt durch.
5. **Verbot fossiler Heizungen fehlt** (`Sanierung.lean`, `tatsachen` Z. 216). § 1 Abs 2 Z 11 letzter Halbsatz: „eine Förderung für die
   Installation von eigenständigen mit fossilen Brennstoffen betriebenen Heizungssystemen ist ab 1. Jänner 2025 unzulässig“. Es gibt keine
   Eingabe; `{ beispielVorhaben with bereich := .haustechnik }` ergibt `ja`, auch wenn es um einen neuen Ölkessel 2026 geht.
6. **Allgemeine Voraussetzungen fehlen, obwohl `ja` „das Gesetz steht nicht entgegen“ heißt** (`Mietwohnbau.lean`, `foerderfaehig` Z. 176;
   `Sanierung.foerderfaehig`; `ersterwerb`). § 2 Abs 3 Z 1 und 2 (Antrag, gesicherte Finanzierung), § 43 Abs 1 (kein Baubeginn vor
   Annahme der Zusicherung, mit den Ausnahmen der Abs 2, 3, 6), bei der Miete außerdem der Zweck des § 16 Abs 1 („zur Einräumung des Miet-
   oder Nutzungsrechtes an begünstigte Personen“ bzw. Dienstwohnungen). Weder Eingabe noch „Nicht modelliert“.
7. **§ 19: `nein` trotz offener Pflichten** (`Mietwohnbau.lean`, `kuendbarWegenEndabrechnung` Z. 203). Abs 1 verlangt „ohne Verzug, längstens
   jedoch zwölf Monate“ und einen bestimmten Inhalt (Abrechnung, Belege, Aufteilung); Abs 2 knüpft die Kündigung an jede Verletzung
   („nicht oder nicht fristgerecht“). Eine Vorlage am 1. März 2027 nach grundlos langem Zuwarten oder ohne Belege ergibt `.nein`. Vorschlag:
   rechtzeitig nach zwölf Monaten heißt höchstens `.offen`, oder Eingaben „ohne Verzug“ und „vollständig“.
8. **§ 21: § 50 Abs 7 übergangen und offene Lesart fest verdrahtet** (`optionsJahre` Z. 213, Lesart Z. 74, `option_2022_2023` Z. 292).
   § 21 steht im III. Abschnitt; dort entscheidet nach § 50 Abs 7 das Wohnbauprogramm (2018 oder später), Abs 6 gilt nur „unbeschadet“
   davon. Die Lesart „§ 50 Abs 6 stellt auf den Antrag ab“ trägt hier nicht, und `none` für einen Antrag 2017 ist falsch, wenn das Vorhaben
   im Programm 2018 steht (umgekehrt `some 10` für ein Vorhaben aus einem früheren Programm). Das Prüfblatt (Abschnitt 4, „31.12.2017 ->
   altes Recht“) hat denselben Fehler. Ob nach der Novelle 2022 ohne Übergangsbestimmung für ältere Vorhaben zehn oder fünf Jahre gelten,
   sagt der Text nicht (die Pflicht „ist zu übertragen“ lautet heute für alle auf fünf); `some 10` entscheidet das im Code, während die
   Antwort der Frage „Offen“ sagt. AGENTS.md, „Offene Lesarten“: Wohnbauprogramm als Eingabe, für die Altfälle beide Werte.
9. **Frage 2 und Befund „Miete ohne Toleranz“: ‚geförderte Eigentumswohnung‘** (`frage_kauf_einen_cent_darueber`, `Vergabe.lean` Z. 42).
   § 5a gilt für die Förderung des Ersterwerbs (IV.), nicht für den Kauf einer geförderten Wohnung nach § 20 Abs 1 (III.; dort
   `uebertragungZulaessig … = .nein` ohne Option). Eine mit Förderung gebaute Wohnung bekommt nach § 22 Abs 1 Z 3 gerade keine
   Ersterwerbsförderung. „Kaufen eine neue geförderte Eigentumswohnung … Geht das? Ja.“ ist so für Laien falsch lesbar. Vorschlag: „…
   und wollen für den Kauf einer neuen Eigentumswohnung vom Bauträger eine Förderung. Geht das?“; im Befund „eine Förderung für den Kauf“.

## Klasse 3

10. `ausnahme_nie_bedarf` (Vergabe Z. 184) beweist nur den Bedarf; Befund Z. 45 nennt auch „Nutzungsabsicht und Aufgabe der alten Wohnung“
    und im Titel „nur vom Einkommen und von der Staatsbürgerschaft“.
11. Frage 6: „Nein“ stimmt für die gewöhnliche Dämmung; die Antwort nennt die Ausnahme d (außergewöhnliche Schäden, seit 2023) nicht.
    Ebenso der Befund „Die 20 Jahre gelten nicht für alles“ (Sanierung Z. 59).
12. `geschaeftsraeumeFoerderbar` (Mietwohnbau Z. 181) ist die Identität und damit kein Modell (AGENTS.md, „Scheinparameter“).
13. § 19 Abs 2 Satz 2 (Absehen von der Kündigung unter Mietenauflage) weder modelliert noch als nicht modelliert genannt.
14. Noch nicht eingebunden: kein Import in `AustrianLawLean.lean`, `site/module.md` und `stand/` im Commit unverändert. Vor dem PR
    `module_erzeugen.py`, `integrieren.py --eintraege`, Gate.

## Klasse 4

15. Frage 1: Abs 4 verlangt neben Leerstand und schrumpfender Gemeinde auch, dass in absehbarer Zeit keine Vermietung zu erwarten ist; die
    Antwort lässt das weg.
16. `Ersterwerb.lean` Z. 47: „Ein Getilgter Kredit“ (klein: „getilgter“).
17. „Zu große Wohnungen zählen nur anteilig (`anteil_hoechstens_betrag`)“ (Eigenmittelersatz Z. 41): der Satz zeigt nur ‚höchstens der ganze
    Betrag‘, nicht die Anteiligkeit (die zeigt ein Beispiel).

## Prüfblatt

* **§§ 1 bis 4 „ohne Wirkung (keine Privatfolge)“ ist falsch:** § 1 Abs 2 Z 11 (Fund 5) und § 2 Abs 3 (Fund 6) wirken unmittelbar;
  § 2 Abs 4 (kein Rechtsanspruch) und Abs 7 (Ausschluss) ebenfalls.
* §§ 6 bis 8 und § 11 nachgelesen: für die modellierten Fragen ohne Folge (Auszahlung und Sicherstellung).
* Zeile „34-42 Wohnbeihilfe“: § 42 ist Ansuchen und Zusicherung (Abs 5 und 10 stehen bei upstream in `Nutzung.lean`); § 43 ist nicht
  upstream (Fund 6).
* Rechtsprechung: Abfrage „Kärntner Wohnbauförderungsgesetz 2017“, Lvwg, wiederholt: 24 Treffer, keiner mit dem K-WBFG unter den Normen.
  Bestätigt.

## Ohne Befund

Zitate (maschinell gegen die Fassungstexte verglichen); Schwellen 80 %, 5 %, 20 Jahre Annuitätenzuschuss, zwei Drittel (35 333,33 /
35 333,34 Euro); § 22 Z 6 (4./5. Mai 2026); § 26 Z 1 (4./5. Mai 2006) und fünf Jahre; § 19 (2./3. März 2027); Fassungsgrenzen 9./10.
Dezember 2019 und 31. Dezember 2022 / 1. Jänner 2023 (200 m², Beratung, Lit d, privater Zweck, Siedlungsschwerpunkt); § 20 Abs 3 bis 6
für die Miete (ein Cent darüber: `nein`, Ausnahmen `offen`); § 9 Abs 2; § 16 Abs 1 Werber; §§ 27 bis 29 sonst; Fragen 3, 5 und 7.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `werberErlaubt`: Der Erwerb eines Bestandsobjekts nur noch für `beguenstigtePerson`, Beispiel ergänzt. |
| 2 | `bewilligungW`: Gruppenwohnbau mit alter Bewilligung `offen` (Lesart im Kopf); Satz auf Eigentumswohnungen eingeschränkt (`bewilligung_nicht_bei_wohnung`). |
| 3 | `zusageGilt` und Feld `vollendungstermin`, beide Seiten der Dreijahresgrenze als Beispiel. |
| 4 | Feld `vomErrichter` (§ 5 Z 20). |
| 5 | Feld `fossileHeizung`: ab Antrag 2025 unzulässig (§ 1 Abs 2 Z 11), beide Seiten als Beispiel. |
| 6 | Feld `fuerBeguenstigte` (§ 16 Abs 1); § 2 Abs 3 und § 43 Abs 1 als Annahme unter „Nicht modelliert“. |
| 7 | `kuendbarWegenEndabrechnung` mit „ohne Verzug“ (Wertung) und Vollständigkeit. |
| 8 | `kaufoption`: Wohnbauprogramm nach § 50 Abs 7 als Eingabe, vor 2023 `fuenfOderZehn`; Kopf und Prüfblatt berichtigt. |
| 9 | Frage und Befund sprechen von der Förderung für den Kauf. |
| 10 | `ausnahme_nie_bedarf` beweist Bedarf, Nutzungsabsicht und Aufgabe der alten Wohnung. |
| 11 | Katastrophenschäden in Frage und Befund ergänzt. |
| 12 | `geschaeftsraeumeFoerderbar` hängt nun am Zweck. |
| 13 | § 19 Abs 2 Satz 2 unter „Nicht modelliert“. |
| 14 | Integrationscommit. |
| 15 | Dritte Bedingung in der Antwort. |
| 16 | Berichtigt. |
| 17 | Neuer Satz `anteil_zu_gross`. |

## Nachtrag

Das Gate verlangte den Geltungsbeginn als Eingabe: Die Funktionen mit Rechtsfolge liefern nun für Fälle vor 2018 (Antragstag bzw. Wohnbauprogramm nach § 50 Abs 7) keine Antwort, mit Beispielen beiderseits. Die Dauer nach § 10 Abs 1 steht in Monaten. Diese Änderungen sind nach dem Review entstanden.
