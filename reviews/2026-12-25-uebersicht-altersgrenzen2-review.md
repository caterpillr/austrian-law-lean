# Review: Übersichtsseite Altersgrenzen, zweite Runde (Diff 977066025..6b5a8dba2)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft am 25. Dezember 2026 gegen den heutigen RIS-Text (die Dokumente der neuen Zeilen und der Ländertabelle, dazu gezielt
weitere Paragraphen). Nichts gebaut, im Worktree nichts geändert.

**Urteil: nicht reif.** Fünf falsche Aussagen (K1), davon eine auch im Modul als „bewiesener“ Satz.

## Befunde

### K1: falsche Aussage oder falsches Ergebnis

**K1-1 Radfahrausweis mit 9 braucht auch die Eignung.** Stelle: Zeile ‚9‘, `StVO/Alter.ausweisMoeglich`, `ausweis_grenzen`,
`radfahrausweis_ab`, Docstring (‚mit 9 nur die 4. Schulstufe‘). § 65 Abs 2 StVO (NOR40276988): „und anzunehmen ist, dass es die
erforderliche körperliche und geistige Eignung sowie Kenntnisse …“ ist der Schlussteil nach der ganzen Liste (im RIS-HTML
außerhalb der Ziffern) und gilt für Z 1 und Z 2. Das Modell gibt `ausweisMoeglich 9 true false = true`: ein Ja, das nur aus der
falsch zugeordneten Eingabe kommt. Vorschlag: `decide (9 ≤ alter) && vierteSchulstufe || decide (10 ≤ alter)`, das Ganze
`&& eignung`; Sätze, Kopfzitat (Absatz nach Z 2 absetzen) und Seite anpassen: ‚Radfahrausweis bei Eignung: ab 9 in der
4. Schulstufe, sonst ab 10.‘ CORRECTIONS.md.

**K1-2 Karenz.** Stelle: Zeile ‚2‘, `MSchG/Mutterschutz.karenzEndeLebensmonat`, `karenz_bis`. ‚Die Karenz der Mutter endet
spätestens mit dem zweiten Geburtstag‘ ist falsch: § 15b Abs 1 MSchG (NOR40255813) erlaubt, drei Monate aufzuschieben und „bis
zum Ablauf des siebenten Lebensjahres des Kindes“ zu verbrauchen (Abs 2: unter Umständen noch beim Schuleintritt). ‚Ohne Teilung
und nicht alleinerziehend schon nach 22 Monaten‘ ist auch falsch: § 15 Abs 3a (NOR40255811) gibt 24 Monate, wenn der andere
Elternteil keinen Karenzanspruch hat und der Antritt frühestens zwei Monate nach der Schutzfrist gemeldet wird. Vorschlag:
‚Die Karenz reicht meist bis zum 22. Lebensmonat, in manchen Fällen (Teilung, alleinerziehend, anderer Elternteil ohne Anspruch)
bis zum zweiten Geburtstag. Drei Monate lassen sich mit Vereinbarung bis zum 7. Geburtstag aufschieben.‘ Modul um Abs 3a
ergänzen oder als `@nicht-modelliert` ausweisen.

**K1-3 Schulbeihilfe ‚Selbsterhalter bis 40‘.** § 2 Z 2 SchBG (NOR40153546): 35 erhöht sich nur um je ein Jahr für jedes volle Jahr
Selbsterhalt über vier Jahre hinaus (und um die halbe Zeit der Kinderpflege bis zum 2. Geburtstag), „höchstens jedoch um insgesamt
fünf Jahre“. Wer sich vier Jahre selbst erhalten hat, bleibt bei 35. Vorschlag: ‚(für Selbsterhalter und nach Kinderpflege bis zu
fünf Jahre später)‘.

**K1-4 Vorarlberg, Feuerwehr ‚im Gesetz nicht geregelt‘.** § 30 Abs 1 Feuerpolizeiordnung Vorarlberg (Gesetzesnummer 20000264):
die Feuerwehr wird auch „aus den männlichen Jugendlichen im Alter von 16 bis 18 Jahren und den Frauen im Alter von 16 bis
60 Jahren“ gebildet, die sich freiwillig gemeldet haben. Das eigene Modul `VbgFwG/Mitglieder` und `VbgFwG/Dienstpflicht` führen
das. Die verlinkte Stelle (§ 36) regelt nur die Ortsfeuerwehr. Auch die Fußnote ‚nennen die Gesetze nur für die
Pflichtfeuerwehr ein Alter‘ ist damit falsch. Vorschlag: Zelle ‚16‘ mit Link auf § 30 (LVB-Nummer des § 30 nachschlagen), Fußnote
nur für Tirol; Zeile ‚15‘ bleibt richtig. `feuerwehr_ab` um Vorarlberg ergänzen. (Tirol habe ich am ganzen Gesetz durchsucht: für
den Eintritt in die Freiwillige Feuerwehr steht dort kein Alter.)

**K1-5 Feuerwerk F3 und F4 ‚dürfen Sie besitzen und verwenden‘.** § 15 PyroTG ist nur die Untergrenze. § 17 (NOR40113772) verlangt
für F3 Sachkunde, für F4 Fachkenntnis; § 28 Abs 1 (NOR40167835): Besitz und Verwendung von F3 und F4 „sind nur aufgrund einer
behördlichen Bewilligung erlaubt“ (mit Haftpflichtversicherung und Pyrotechnik-Ausweis). Vorschlag: ‚F3 und F4 frühestens ab 18,
und nur mit Lehrgang und behördlicher Bewilligung.‘ §§ 17, 28 verlinken.

### K2: irreführend oder wesentliche Einschränkung fehlt

**K2-1 Feuerwerk F2.** § 38 Abs 1 PyroTG (NOR40167843): „Die Verwendung pyrotechnischer Gegenstände der Kategorie F2 im
Ortsgebiet ist verboten“ (Ausnahme durch Verordnung der Bürgermeisterin oder des Bürgermeisters; dazu § 38 Abs 2 und 4, § 39).
Fehlt in Zeile ‚16‘ und in `frage_feuerwerk_f2` (‚Raketen … zünden? Ab 16‘). Wer Silvester im Ort zündet, hält sich für berechtigt.
Vorschlag: ‚Besitzen ab 16; im Ortsgebiet ist das Zünden grundsätzlich verboten.‘

**K2-2 Betriebsrat: falscher Stichtag, fehlende Wartezeit.** Beide Zeilen ‚am Geburtstag‘. § 52 Abs 1 ArbVG: 16 „am Tage der
Betriebsversammlung zur Wahl des Wahlvorstandes“ (nicht am Wahltag); § 53 Abs 1: 18 „am Tag der Ausschreibung der Wahl“ und seit
sechs Monaten im Betrieb oder Unternehmen; Abs 3 schließt Angehörige der Inhaberin oder des Inhabers aus. Vorschlag: ‚Ab wann‘
auf den Stichtag, Zeile 18: ‚nach sechs Monaten im Betrieb‘.

**K2-3 Verjährung ‚bis 28‘.** § 58 Abs 3 Z 3 StGB: Zeit bis zum 28. Geburtstag **des Opfers** bei Taten gegen „Leib und Leben“,
Freiheit, sexuelle Integrität und Selbstbestimmung, wenn das Opfer bei der Tat minderjährig war. Die Zeile nennt das Opfer nicht
(‚läuft die Verjährung erst ab hier‘ liest sich als Alter des Täters) und lässt ‚Leben‘ weg. Vorschlag: ‚Wurden Sie als Kind oder
Jugendliche Opfer einer Gewalt-, Freiheits- oder Sexualtat, läuft die Verjährung frühestens ab Ihrem 28. Geburtstag.‘

**K2-4 Fischen, Zeile ‚7‘.** ‚Ab wann Sie fischen dürfen … 7 bis 14 Jahre‘ stimmt nicht: Begleitet darf man früher fischen
(Burgenland bis 14 ohne Karte, Salzburg bis 15 ohne Karte, Niederösterreich Unmündige mit Lizenz, Oberösterreich unter 12;
Wien ab 6). Vorschlag: ‚Eine eigene Fischerkarte gibt es je nach Land ab 10 bis 14 (in Vorarlberg eine Erlaubnis ab 7); begleitet
oft früher.‘

**K2-5 Niederösterreich Fischerkarte ‚im Gesetz keine Grenze‘.** § 14 Abs 2 NÖ Fischereigesetz verlangt einen Fischerkurs; nach
der Fischerkursverordnung ist der Kurs erst ab 10 zugänglich (`Fischerei.mindestalterKarte`, `NOeFischG.fischerkursMindestalter`;
Verordnung von mir nicht neu gelesen). Vorschlag: ‚kein Alter im Gesetz; Kurs ab 10‘.

**K2-6 Jagd, Oberösterreich.** § 33 Abs 4 Oö. Jagdgesetz: unter 16 nur für Schülerinnen und Schüler einer HBLA für
Forstwirtschaft (Ansuchen der Schulleitung) und Berufsjägerlehrlinge (Ansuchen des Ausbildungsbetriebs). ‚Mit Ansuchen zur
Ausbildung auch unter 16‘ klingt nach einem Weg für alle; die Zeile ‚frühestens mit 16‘ nennt die Ausnahme nicht. Vorschlag:
‚in Oberösterreich für Forstschüler und Berufsjägerlehrlinge auch früher‘.

**K2-7 Zweideutig oder ohne Subjekt.** (a) Zeile ‚14‘ Auskunft: ‚Nach einer künstlichen Befruchtung mit Spende können Sie
Auskunft … verlangen‘ liest sich als Recht der Behandelten; gemeint ist das Kind (§ 20 Abs 2 FMedG). ‚Wurden Sie mit gespendetem
Samen oder gespendeter Eizelle gezeugt, …‘. (b) ‚Eizellen nur bis 30‘: § 2b Abs 2 „bis zum vollendeten 30. Lebensjahr“, also nur
vor dem 30. Geburtstag; ‚bis 30‘ wird als ‚auch mit 30‘ gelesen. (c) Schöffen ‚25 | ab Jahresbeginn‘: Es zählt, ob man **zu
Beginn** des ersten Amtsjahres schon 25 ist (§ 1 Abs 2 GSchG), dazu Staatsbürgerschaft. ‚ab dem Jahr nach dem Geburtstag‘.
(d) Zweite Pflegewoche: ‚12 noch nicht überschritten‘ erklärt Eltern Zwölfjähriger nichts. ‚Unter 12 sicher; im 13. Lebensjahr
ist das Wort im Gesetz offen.‘ Zum OGH: Suchworte ‚Pflegefreistellung Lebensjahr‘ in den Entscheidungstexten, 7 Treffer; in
keinem eine Auslegung von ‚überschritten‘ (9ObA28/09x und 8ObA201/95 geben nur den Wortlaut wieder).

**K2-8 Weitere Voraussetzungen fehlen.** Freiwilliges Sozialjahr ‚ohne Weiteres‘: § 7 FreiwG verlangt „ohne einschlägige
abgeschlossene Berufsausbildung“ und erlaubt es nur einmal. ‚Ohne Weiteres‘ streichen. Mediation: zusätzlich Ausbildung,
Vertrauenswürdigkeit, Haftpflichtversicherung (§ 9 ZivMediatG). ‚(mit Ausbildung und Versicherung)‘.

### K3: Modell, Test oder Beleg lückenhaft

**K3-1 Test.** Unbemerkt (an einer Kopie ausprobiert, je ‚OK‘): (1) Anker einer Länderzeile von `#feuerwehr-jagd-und-fischerei`
auf `#jugendschutz-alkohol-und-tabak`; (2) RIS-Link hinter der Nummer geändert (`Landesnormen/NOR40276988/anderes.html`);
(3) Host eines EUR-Lex-Links auf `example.org`. Ursache: nur Linktext, Nummer und Modulpfad werden verglichen. Vorschlag:
Prüfsumme über die ganze Zeile einschließlich der Adressen.

**K3-2 Ländertabelle hängt kaum am Modul.** Die 27 Zellen sind nur durch die Prüfsumme des Seitenrests gesichert. Die Sätze
tragen die Zahlen als Literale; bei Jagd und den meisten Fischereiländern nur ‚darunter nein‘, nicht ‚ab diesem Alter möglich‘.
Ein falsches, zu niedriges Alter in einer Funktion fiele auf, ein zu hohes nicht. Vorschlag: je Land eine Zahl im Modul, beidseitig
bewiesen, und der Test liest die Tabelle dagegen.

**K3-3 Sätze nur mit Beispielwerten oder einseitig** (siehe Frage 6): `karenz_bis`, `radfahrausweis_ab`, `verfahren_ab`,
`volksbegehren_ab`, `piercing_ab`, `tattoo_ab`, `schoenheit_ab` nur Stichproben; `sterbeverfuegung_ab` bindet kein Alter
(`alter .sterbeverfuegung = alter .volljaehrig` und `volljaehrig := false`).

**K3-4 Belege.** (a) ‚Samen … ab 18‘ steht in § 13 Abs 1 FMedG, verlinkt ist nur § 2b (Eizellen). (b) Oberösterreich in der
Spalte ‚Fischerkarte‘ verlinkt § 16 (Gastfischerkarte); richtig ist § 14 Abs 2 (Jahresfischerkarte), der Wert 12 stimmt.
(c) `frage_rad_elf`: ‚Aufsicht einer Person ab 16‘ deckt der Satz nicht (`alleinErlaubt` kennt keine Aufsicht).

### K4: Form

- **K4-1** ‚Sie‘ meint in Kinderzeilen das Kind (Kindersitz: ‚der Lenker Sie‘), daneben ‚Ihr Kind‘ (Elternteilzeit) und ‚das
  Kind‘ (Spital). In Elternzeilen durchgehend ‚Ihr Kind‘, beim Kindersitz ‚Kinder unter 14 sichert der Lenker‘.
- **K4-2** Tattoo: ‚mit Ihrer und der schriftlichen Zustimmung der Eltern‘; besser ‚Ab 16 erlaubt; unter 18 müssen auch die
  Eltern schriftlich zustimmen.‘
- **K4-3** Fragen: Paragraphen in den Antworten (laut Auftrag ohne); Seite verlinkt die `.lean`-Datei statt der Fragenseite.
- **K4-4** § 2b FMedG (NOR40168513) tritt mit 31. März 2027 außer Kraft; Nachfolger NOR40272353 mit gleichem Abs 2.
- **K4-5** `besitzErlaubt_gdw` heißt anders als `alterGenuegt`, und ‚erlaubt‘ ist gerade nicht gemeint.

## Frage 1: Zeile für Zeile

‚ok‘ = Alter, Aussage, ‚Ab wann‘, RIS-Link und Modul-Link am Text bestätigt.

| Alter | Zeile | Ergebnis |
|---|---|---|
| 2 | Karenz | K1-2 |
| 3 | Familienbeihilfe-Stufen | ok; 138,40 / 148,00 / 171,80 / 200,40 € und Monat des Wechsels stimmen mit § 8 Abs 2 FLAG |
| 7 | Fischen | K2-4 |
| 8 | Elternteilzeit | ok; Hinweis unten ok (§ 15i: Vereinbarung ebenfalls bis 8) |
| 9 | Radfahrausweis | K1-1 |
| 10 | Spital-Begleitung | ok |
| 12 | Rad und E-Scooter allein | ok (§§ 65, 68a in der Fassung ab 1. Mai 2026) |
| 12 | F1 | ok |
| 12 | zweite Pflegewoche | K2-7d |
| 14 | Verfahren Pflege/Kontakte | ok |
| 14 | Auskunft Spende | K2-7a |
| 14 | ID Austria | ok (§ 4a Abs 1 E-GovG) |
| 14 | Piercing | ok (Studio; 24 Tage nur 14 bis 17) |
| 14 | Kindersitz | ok; Taxi- und Rettungshinweis ok (§ 106 Abs 6); Busse nicht erwähnt |
| 15 | Feuerwehr | ok als Spanne; Zelle Vorarlberg K1-4 |
| 16 | Jagdkarte | K2-6 |
| 16 | Tattoo | ok, K4-2 |
| 16 | Schönheitsoperation | ok; vier Wochen ok |
| 16 | F2 | K2-1 |
| 16 | Betriebsrat wählen | K2-2 |
| 16 | Volksbegehren | ok (Staatsbürgerschaft und Wählerevidenz am Stichtag ungenannt) |
| 17 | Sozialjahr | K2-8 |
| 18 | Betriebsrat wählbar | K2-2 |
| 18 | Gewerbe | ok |
| 18 | Beamte | ok |
| 18 | Lebendspende | ok |
| 18 | Sterbeverfügung | ok |
| 18 | Keimzellspende | K2-7b, K3-4a |
| 18 | Spitalsbeitrag | ok (§ 27a ist Grundsatzbestimmung) |
| 18 | F3/F4 | K1-5 |
| 18 | Solarium | ok |
| 18 | Landtag wählbar | ok (18 folgt aus Art 95 Abs 2 mit Art 26 Abs 4; letzterer nicht verlinkt) |
| 18 | Wetten Wien | ok |
| 19 | Berufsreifeprüfung | ok |
| 25 | Arbeitslosengeld erstmals | ok (Alter beim Antrag) |
| 25 | Schöffen | K2-7c |
| 25 | Sterilisation | ok |
| 28 | Mediation | K2-8 |
| 28 | Verjährung | K2-3 |
| 35 | Schulbeihilfe | K1-3 |
| 40 | 39 Wochen | ok |
| 40 | IVF Frau | ok |
| 45 | Eizellen einer Spenderin | ok |
| 50 | 52 Wochen | ok |
| 50 | IVF Partner | ok |
| 65 | Schöffen Ende | ok |
| 65 | Beamte Ruhestand | ok (Aufschub möglich, § 13 Abs 2) |

Ländertabelle (vollendete Jahre):

| Land | Feuerwehr | Jagdkarte | Fischerkarte |
|---|---|---|---|
| Burgenland | 16 ok | 16 ok | 14 ok |
| Kärnten | 15 ok (Mitgliedschaft auf Probe; nicht älter als 60) | 16 ok | 10 ok (bis 14 mit Zustimmung) |
| Niederösterreich | 15 ok | 16 ok | K2-5 |
| Oberösterreich | 16 ok | 16 ok, K2-6 | 12 ok, falscher § verlinkt (K3-4b) |
| Salzburg | 15 ok | 16 ok (unter 18 Begleitung) | 12 ok |
| Steiermark | 15 ok | 16 ok | 14 ok |
| Tirol | nicht geregelt ok | 18 ok (Berufsjäger 16) | 14 ok |
| Vorarlberg | **K1-4** | 18 ok | 7 ok (Erlaubnis) |
| Wien | 17 ok | 16 ok | 14 ok |

‚Jünger darf man meist in Begleitung fischen‘ ist für mehrere Länder belegt. ‚Außerdem eine Eignung oder Prüfung‘ habe ich nicht
für alle Länder geprüft.

## Frage 2: Gefährliche Aussagen

F3/F4 (K1-5), F2 im Ort (K2-1), Radfahrausweis ohne Eignung (K1-1), Betriebsratsstichtag (K2-2). Leistung verloren oder falsch
erwartet: Karenz (K1-2, aufgeschobene Karenz und Abs 3a übersehen), Schulbeihilfe (K1-3).

## Frage 3: Fehlendes

Aus der Liste des Paketberichts, nach Nutzen:
- **Lohnt:** Nachtruhe Jugendlicher 20 bis 6 Uhr bis 18, Gastgewerbe ab 16 bis 23 Uhr (§ 17 KJBG, NOR40044560).
- **Lohnt:** Staatsbürgerschaft: ab 14 eigene Zustimmung (§ 27 Abs 3 StbG, NOR40205578; dort nur für den Verlustfall gelesen,
  für die Verleihung eigens prüfen).
- **Lohnt:** Unterhaltsvorschuss nur für Minderjährige (§ 2 Abs 1 UVG, NOR40047133, laut Modul).
- **Eher:** Integrationskurse ab 15 (§ 4 Abs 1 IntG, NOR40244536, laut Modul).
- **Nein:** Rot-Weiß-Rot-Punkte (Tabelle, keine Grenze), Rezeptgebühr (keine Altersgrenze bekannt), Kino (nur Landesrecht, z. B.
  Tirol), Bootsführerschein (Alter nicht im SchFG-Modul), Blutspende (im BSG-Modul kein Alter).

Weitere, höchstens zehn:
1. Radhelm unter 12 (§ 68 Abs 6 StVO, NOR40276989; gelesen).
2. E-Scooter-Helm unter 16 (§ 68a Abs 7 StVO, NOR40276991; gelesen).
3. Radhelm unter 14 bei Fahrrädern nach § 2 Abs 1 Z 22 lit b StVO (§ 68 Abs 6 erster Satz, NOR40276989; welche Fahrzeuge das
   sind, vor Aufnahme dort lesen).
4. Kind am Fahrrad mitführen erst ab 16 (§ 65 Abs 3 StVO, NOR40276988; gelesen).
5. Aufsicht über radelnde und rollernde Kinder ab 16 (§§ 65 Abs 1, 68a Abs 4; gelesen).
6. Nachtruhe (oben).
7. Staatsbürgerschaft 14 (oben).
8. Unterhaltsvorschuss 18 (oben).
9. Integrationskurs 15 (oben).
10. Feuerwerk: keine weitere Zeile, aber der Ortsgebiets-Hinweis (K2-1).

Unwichtig oder doppelt unter den 47: Beamte 18 und 65 (reine Beamtengrenzen, laut Auftrag wegzulassen); Spitalsbeitrag (kleiner
Betrag, Grundsatzrecht); Mediation 28; ‚Landtag wählbar 18‘ (neben Nationalrat 18 und Landtag 16). Zusammenfassen: Schöffen 25/65,
IVF 40/50, Arbeitslosengeld 40/50, F1/F2/F3 in eine Zeile.

## Frage 4: Verständlichkeit

Alle Zeilen haben höchstens zwei Sätze. Unklar beim schnellen Lesen: Karenz (verschachtelt), Kindersitz (‚Sie bis 14‘),
Tattoo, Spende-Auskunft, Verjährung, ‚um den Geburtstag‘ bei Grenzen, die genau am Geburtstag liegen (Elternteilzeit,
Spital, Kindersitz, Schulbeihilfe, IVF, Eizellen). Zur Sie-Form siehe K4-1.

## Frage 5: Gruppierung der 122 Zeilen (Vorarbeit)

Zuordnung nach meinem Urteil; Grenzfälle (Verträge und Testament bei Geld, Ausweise bei Staat) sind wählbar.

| Alter | Schule, Arbeit | Familie | Freizeit, Verkehr | Gesundheit | Staat, Wahlen | Strafrecht | Geld, Pension | Summe |
|---|---|---|---|---|---|---|---|---|
| bis 13 | 6 | 4 | 4 | 0 | 1 | 0 | 2 | 17 |
| 14 | 1 | 3 | 2 | 2 | 2 | 3 | 3 | 16 |
| 15 bis 17 | 4 | 0 | 12 | 2 | 5 | 2 | 0 | 25 |
| 18 | 7 | 2 | 8 | 5 | 2 | 0 | 4 | 28 |
| 19 bis 28 | 2 | 1 | 7 | 2 | 1 | 2 | 4 | 19 |
| 33 bis 50 | 0 | 0 | 0 | 3 | 4 | 0 | 4 | 11 |
| ab 60 | 1 | 0 | 0 | 0 | 1 | 0 | 4 | 6 |
| Summe | 21 | 10 | 33 | 14 | 16 | 7 | 21 | 122 |

Am Handy ist die Gliederung nach Lebensabschnitt als erste Ebene am besten, weil man sein Alter kennt und 6 bis 28 Zeilen
überschaubar sind. ‚14‘ und ‚15 bis 17‘ kann man getrennt lassen, ‚33 bis 50‘ und ‚ab 60‘ zu ‚ab 30‘ (17 Zeilen) zusammenlegen.
Das Thema eignet sich als kleine Marke in der Zeile oder als Filter, nicht als zweite Überschriftenebene (viele Felder wären fast
leer).

## Frage 6: Module (Wortvergleich)

| Modul | Ergebnis |
|---|---|
| `StVO/Alter` | K1-1. `alleinErlaubt` und Stellenschlüssel passen. Kein Stichtag, obwohl § 68a erst seit 1. Mai 2026 so lautet. Unmögliche Eingaben (9, 4. Schulstufe ohne Eignung) ergeben Ja. |
| `PyroTG/Altersgrenzen` | Alter und Kategorien richtig; T, P, S und §§ 17, 28, 38 nicht modelliert, nur erstes und zweites ausgewiesen (‚örtliche Verbote‘). Funktion ehrlich benannt, Seite nicht (K1-5). Kein `@nicht-modelliert` für §§ 17, 28 nötig, aber die Seite muss sie nennen. |
| `AesthOpG/Altersgrenze` | und/oder und Stufen richtig. Einsichtsfähigkeit (Abs 2 Z 2) steckt im Bool `selbst`; psychische Abklärung und Wartezeit ausgewiesen. |
| `KFG/Kindersitz` | 14 und 135 cm richtig. Nur Z 1 und 2; M2/M3 und ‚Sitzplatz mit Gurt‘ nicht als Parameter, laut Docstring ‚im Pkw‘. Größe 0 möglich, folgenlos. `@key …/abs5/satz1` und `@nicht-modelliert …/abs5/s1` sehen gegensätzlich aus. |
| `GewO/Koerper` | und/oder und Altersstufen richtig; Wirksamkeit der Einwilligung ausgewiesen; Bool statt Wertung bei der erwarteten Heilung (`rascheHeilung`) ist eine Tatsache und vertretbar. |
| `UrlG/Pflegefreistellung` | 10 richtig; 12 als `none` gut. Die übrigen Voraussetzungen (erste Woche verbraucht, Haushalt, Abs 4) ausgewiesen. |
| `BgldFischG/Fischerkarte` | § 26 Abs 2 richtig. Begleitetes Fischen ohne Karte unter 14 nicht erwähnt (gehört in ‚Nicht modelliert‘). |

`Altersgrenzen/Uebersicht.lean`:
- Für jedes Alter und beidseitig: Familienbeihilfe, Rad allein, Feuerwerk, Spital, Kindersitz, Solarium, Gewerbe, Sozialjahr,
  Arbeitslosengeld (drei), Solche über das Datum (`rfl`): Auskunft, ID Austria, Schöffen, Mediation, Wetten, IVF, Eizellen.
- Nur eine Richtung: Elternteilzeit, Jagdkarte, Betriebsrat (beide), Beamte, Lebendspende, Spitalsbeitrag, Berufsreife,
  Sterilisation, Landtag.
- Nur Beispiele: Karenz, Radfahrausweis, Verfahren, Volksbegehren, Piercing, Tattoo, Schönheitsoperation, Pflegewoche,
  Sterbeverfügung, Fischerkarte, Teile der Feuerwehr.
- Eingeschränkt: `schulbeihilfe_bis` nur für Nicht-Selbsterhalter; `keimzellspende_alter` schreibt 30 als Literal.
- Drei unbemerkte Änderungen: K3-1.

## Frage 7: Fragen

Sie-Form und Ich-Form passen, höchstens drei Sätze, keine Doppelung gefunden, `FRAGEN_GRUPPE` 1 passt. Rad: richtig; ‚bis 12‘
besser ‚bis zum 12. Geburtstag‘; K3-4c. Feuerwerk: K2-1. Tattoo: richtig und gedeckt. Paragraphen: K4-3.

## Frage 8: Werkzeuge

| Werkzeug | Ergebnis |
|---|---|
| `tools/stellen.py --streng` | 0 Fehler, 0 Warnungen |
| `tools/hinweise.py --nur-fehler` | 0 Fehler |
| `verify/kernlogik.py` | Bestand gehalten, 0 harte Verstöße, 7 Warnungen |
| `verify/zitate_gate.py` | Exit 0 (1495 Fehlzitate, Bestand 1581) |
| `verify/test_ris.py` | 90 Tests OK |
| `verify/test_gesetze.py` | 58 Tests OK |
| `verify/test_uebersicht_altersgrenzen.py` | OK, 122 Zeilen und 11 Stufen |
| `doppelte-saetze.py` | Exit 0, keine Meldung |

Keine Lean-Prüfung (kein Bau, wie verlangt). RIS-Schreibfehler: keiner zu nennen.

## Zahl je Klasse

K1: 5, K2: 8, K3: 4, K4: 5.

- K1-1 Radfahrausweis mit 9 verlangt auch Eignung (Seite und Modul).
- K1-2 Karenz: aufgeschobene Karenz und § 15 Abs 3a fehlen.
- K1-3 Schulbeihilfe: nicht jeder Selbsterhalter bis 40.
- K1-4 Vorarlberg regelt das Feuerwehralter (16).
- K1-5 F3/F4 nur mit Sachkunde und Bewilligung.
- K2-1 F2 im Ortsgebiet verboten.
- K2-2 Betriebsrat: Stichtag und sechs Monate.
- K2-3 Verjährung: Opfer und ‚Leben‘ fehlen.
- K2-4 Fischen ist begleitet früher erlaubt.
- K2-5 NÖ Fischerkurs ab 10.
- K2-6 OÖ Jagd: Ausnahme nur für zwei Gruppen.
- K2-7 Vier zweideutige Zeilen (Spende, Eizellen, Schöffen, Pflegewoche).
- K2-8 Voraussetzungen bei Sozialjahr und Mediation.
- K3-1 Test übersieht Linkänderungen.
- K3-2 Ländertabelle nicht an das Modul gebunden.
- K3-3 Sätze mit Stichproben oder ohne Alter.
- K3-4 Belege: § 13 FMedG, § 14 Oö. Fischerei, Aufsicht in der Frage.
- K4-1 Anrede.
- K4-2 Tattoo-Satz.
- K4-3 Paragraphen und `.lean`-Link bei den Fragen.
- K4-4 § 2b FMedG läuft 2027 aus.
- K4-5 Satzname `besitzErlaubt_gdw`.

**Urteil: nicht reif.**

## Erledigung

Alle 22 Befunde wurden am Normtext nachgeprüft und bestätigt; keiner wurde zurückgewiesen.

| Befund | Lösung |
|---|---|
| K1-1 | `ausweisMoeglich` verlangt die Eignung auch ab 9; `ausweis_grenzen` und `radfahrausweis_ab` gelten für jedes Alter; Kopfzitat und Zeile angepasst. |
| K1-2 | Neue Funktion `karenzEndeMitAbs3a` (§ 15 Abs 3a MSchG) mit `karenz_ohne_anderen_anspruch`; Zeile nennt die drei Wege zum 2. Geburtstag und den Aufschub. Eintrag in CORRECTIONS.md (die Befunde-Seite war betroffen). Das VKG-Modul prüft § 2 Abs 5a weiter nicht und sagt das. |
| K1-3 | Zeile: bis zu fünf Jahre später; neuer Satz `schulbeihilfe_hoechstens`. |
| K1-4 | Vorarlberg 16 (§ 30 Abs 1 Feuerpolizeiordnung), in Tabelle, Fußnote und `feuerwehr_ab`. |
| K1-5 | Zeile nennt Sachkunde oder Fachkenntnis und Bewilligung (§§ 17, 28); beide als `@nicht-modelliert` ausgewiesen. |
| K2-1 | `verwendungImOrtsgebietVerboten`, `f2_im_ortsgebiet`; Zeile und Frage nennen das Verbot. |
| K2-2 | Stichtage Betriebsversammlung und Ausschreibung, sechs Monate im Betrieb oder Unternehmen. |
| K2-3 | Zeile nennt das minderjährige Opfer und ‚Leib und Leben‘. |
| K2-4 | Zeile: eigene Karte ab 10 bis 14 (Vorarlberg Erlaubnis ab 7), begleitet oft früher. |
| K2-5 | Fischerkursverordnung gelesen (§ 2 Abs 2: Kurs ab dem 10. Geburtstag); Zelle ‚kein Alter im Gesetz; Kurs ab 10‘. |
| K2-6 | Fußnote nennt Forstschüler und Berufsjägerlehrlinge. |
| K2-7 | Auskunft (das Kind), Eizellen (vor dem 30. Geburtstag), Schöffen (zu Jahresbeginn), Pflegewoche (12 offen) umformuliert. |
| K2-8 | Sozialjahr und Mediation nennen die Voraussetzungen. |
| K3-1 | Prüfsumme über die ganze Zeile samt Adressen, Formprüfung jeder Adresse, Zellenvergleich der Ländertabelle. Die drei Änderungen (Anker, RIS-Endung, EUR-Lex-Host), mit neu gesetzter Prüfsumme, machen den Test rot; danach zurückgenommen. |
| K3-2 | Je Land eine Zahl in `fischAlter`, `jagdAlter`, `feuerwehrAlter`; die Sätze binden sie an die Fachmodule, der Test liest die Tabelle dagegen. Bei Niederösterreich und Oberösterreich (Jagd) nur die Untergrenze, soweit das Fachmodul nicht mehr hergibt. |
| K3-3 | Die genannten Sätze gelten jetzt für jedes Alter; `sterbeverfuegung_ab` bindet das Alter. |
| K3-4 | § 13 FMedG verlinkt, Oberösterreich Fischerkarte auf § 14, Frage zur Aufsicht durch `aufsichtGenuegt` gedeckt. |
| K4-1 | Elternzeilen mit ‚Ihr Kind‘, Kindersitz ‚der Lenker Kinder unter 14‘. |
| K4-2 | Tattoo-Satz wie vorgeschlagen. |
| K4-3 | Keine Paragraphen in den Antworten; Seite verlinkt die Fragenseite. |
| K4-4 | Modulkopf nennt das Außerkrafttreten von § 2b FMedG mit Ablauf des 31. März 2027. |
| K4-5 | `besitzErlaubt_gdw` heißt `alterGenuegt_gdw`. |

Neu aus Frage 3: Radhelm unter 12, E-Bike-Helm unter 14, E-Scooter-Helm unter 16, Mitführen und Aufsicht ab 16 (eine Zeile),
Nachtruhe Jugendlicher, Staatsbürgerschaft ab 14 (nur der Verlustfall, § 27 Abs 3 StbG), Unterhaltsvorschuss,
Integrationskurs ab 15. Gestrichen wurde keine Zeile; die Gliederung nach Frage 5 ist nicht umgesetzt.

Offen: Aufsichtspflichten rund um den Helm sind nicht modelliert; § 2 Abs 5a VKG fehlt im Karenzplan; Verleihung der
Staatsbürgerschaft nicht geprüft.

Mutation (geänderte und neue Definitionen): StVO 32 Mutanten, 26 getötet; die 6 Überlebenden in `aufsichtGenuegt` und
`mitfuehrenErlaubt` hatten ihre Sätze nur in der Übersicht, deshalb kam `aufsicht_grenzen` ins Modul und beide wurden neu
mutiert. PyroTG 7 von 7, KJBG 24 von 24, Übersicht 57 von 57 gültigen getötet. MSchG 8 von 9; der Überlebende ist
gleichwertig (vertauschte Argumente einer Oder-Verknüpfung).
