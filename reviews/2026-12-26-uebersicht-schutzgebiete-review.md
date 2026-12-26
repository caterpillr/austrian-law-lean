# Review: Übersicht „Nationalparks und Schutzgebiete“ (35c3f87ea gegen 778ed2cfa)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nicht reif.** Zwei K1: Beim Neusiedler See fehlt ein Zelt- und Lagerverbot, und in der Liste fehlen mindestens elf Naturschutzgebiete.

Gebaut wurde nichts, und im Worktree wurde nichts geändert (die Mutationen liefen auf einer Kopie). RIS-Stand 26.12.2026.

## Befunde

### K1
**B1. Neusiedler See, Außenzone: Zelten steht als „nicht geregelt“, ist aber verboten.**
Die Natur- und Landschaftsschutzverordnung Neusiedlersee (Gesetzesnummer 20000374, LGBl 22/1980, geltend) verbietet in § 2 lit h (LBG40006057) „zu zelten, zu lagern sowie Wohnwagen abzustellen“. Ihr Gebiet (§ 1, LBG40006056) umfasst unter anderem Illmitz, Apetlon, Podersdorf und Neusiedl. lit f sperrt außerdem die Schilfflächen abseits öffentlicher Wege vom 1. April bis 31. Juli, lit c schützt geschützte Pflanzen.
Dazu kommt § 5 Abs 2 Bgld. NPG: „jeder Aufenthalt sowie jeder Eingriff“, der die Ziele gefährden kann, ist verboten. Die Spalte Pflücken wendet diesen Satz an, bei Hunden, Zelten, Feuer und Rad steht trotzdem „nicht geregelt“.
Vorschlag: Die Verordnung ins Modul aufnehmen. Zelle: „Zelten und Lagern verboten“. Für Hund, Feuer und Rad: „verboten, was die Schutzziele gefährdet“ (Betreten nur auf markierten Wegen).

**B2. Die Liste ist unvollständig: acht Gebiete fehlen durch einen Ausschlussfehler, drei weitere durch die enge Suche.**
Die Trefferzahlen der Titelsuche stimmen in allen neun Ländern (91/74/51/674/118/792/120/223/11). In der Liste fehlen aber geltende Naturschutzgebiete:
- Steiermark: Lannach-Kettischgründe (20000663), Ödensee (20000664), Eichberg Trautenburg (20000677), Krottendorfer Kainachinsel (20000678), Ramsauer Torf (20000748), Ennsaltarm Gamperlacke (20000763)
- Tirol: Arnspitze (20000773)
- Oberösterreich: Mühltal (20001011)

Jede dieser acht Nummern gehört in einem anderen Land zu einer zu Recht ausgeschlossenen Europaschutz- oder Managementplanverordnung. Ausgeschlossen wurde also offenbar nach Gesetzesnummer ohne Land.
- Salzburg: Die „…-Natur- und Europaschutzgebietsverordnung“ für Kalkhochalpen (10000448), Obertauern-Hundsfeldmoor (10000654) und Wallersee-Wenger Moor (10000441) fehlt. Obertauern § 1 sagt ausdrücklich „zum Natur- und Europaschutzgebiet erklärt“; Bei Kalkhochalpen verbietet § 2 alle Eingriffe (LSB40028036); Wallersee habe ich nur nach dem Titel zugeordnet. Die Suche `Naturschutzgebiet*` findet diese Titel nicht.

Damit sind auch die Länderzahlen falsch (Steiermark 130, Tirol 19, Oberösterreich 120, Salzburg mindestens 17). Vorschlag: Ausschluss nach (Land, Nummer), Zusatzsuche nach `Natur- und Europaschutzgebiet`, ein Test „jeder Suchtreffer ist gelistet oder mit Grund ausgeschlossen“.

### K2
**B3. Feuer im Wald fehlt.** § 40 Abs 1 ForstG verbietet Unbefugten, im Wald und im Gefährdungsbereich Feuer zu entzünden. „Dazu gilt“ nennt nur Rad, Zelten und Lagern. Bei Neusiedler See, Kärnten A und Tirol A steht beim Feuer „nicht geregelt“. Vorschlag: Satz zum Feuer ergänzen, dabei auch das Reiten (§ 33 Abs 3) nennen. Auf Forststraßen ist die Zustimmung des Erhalters nötig, nicht nur die des Waldeigentümers.

**B4. Drohnen fehlen ganz.**
- NÖ, § 5 Abs 2 NPG (LNO40027085): In den Naturzonen (Donau-Auen, Thayatal) gelten Drohnen und Flugmodelle unter 500 m ausdrücklich als Eingriff.
- Kärnten Kernzone: § 6 Abs 3 lit c, d K-NBG und VO § 6 (Luftfahrzeuge, Modellflug).
- Salzburg: ab 1.1.2027 ausdrücklich genannt.
- Lainzer Tiergarten und Möchlinger Au nennen Drohnen bzw. Fluggeräte, die Beispielzeilen lassen das weg.

Vorschlag: eine Zeile unter der Tabelle.

**B5. Salzburg: die verlinkten §§ 3, 6, 7 treten am 31.12.2026 außer Kraft.** Die Nachfolger sind LSB40032133, -135 und -136 (ab 1.1.2027). Sie bringen Drohnen, einen Vorbehalt für Verordnungen nach § 9 und eine geänderte Ausnahme in § 3. Die Seite ist fünf Tage nach ihrem Stand überholt und sagt das nicht. Vorschlag: auf die neue Fassung umstellen oder „ab 2027“ dazuschreiben.

**B6. Tirol: Das Naturschutzgesetz fehlt.** § 3 Abs 3 TNPG (LTI12003412): Im Nationalpark gilt auch das Tiroler Naturschutzgesetz (mit Ausnahmen). Damit sind „Pflücken A: nicht geregelt“ und „Hunde A“ aus zu wenig Quellen gebildet. Auch in NÖ (§ 4 Abs 3 NPG) und im Gesäuse (§ 15, Artenschutz) gilt Naturschutzrecht weiter.
Vorschlag: allgemeiner Satz „Geschützte Pflanzen, Tiere und Pilze sind auch dort geschützt“, mit den Paragrafen je Land. Außerdem sollte die Tiroler Kernzone beim Zelten nicht freier wirken als die Außenzone („nur mit Bewilligung“), Tiroler Campinggesetz nennen.

**B7. Kalkalpen.** VO § 13 Z 3 verbietet auch die **Nächtigung** außerhalb der Plätze, also auch das Biwak ohne Zelt. Die Zelle sagt nur „Zelten: nur auf gekennzeichneten Plätzen“, und darunter stehen Biwak-Ausnahmen anderer Länder. „Feuerstellen nur im Einvernehmen“ liest sich wie eine Erlaubnis zum Feuermachen; Z 8 lit d regelt Einrichtung und Benutzung von Feuerstellen.
Vorschlag: „Übernachten und Campieren nur auf gekennzeichneten Plätzen; Feuerstellen nur mit Zustimmung der Gesellschaft, sonst verboten (Eingriff)“.

**B8. Gesäuse: „auch abseits von Straßen gestattet“.** Am Wortlaut richtig (§ 8 Abs 4 Z 1 iVm Abs 3 Z 1 gestattet in der Bewahrungszone Reiten und Befahren abseits). Im Wald braucht man dafür aber die Zustimmung (§ 33 Abs 3 ForstG), und Abs 3 steht unter „soweit mit den Zielen vereinbar“. Die Zelle lädt zum Querfeldein-Mountainbiken ein. Vorschlag: „Nationalparkgesetz gestattet es; im Wald nur mit Zustimmung“. Bei Pilzen die Mengengrenzen nach Forst- und Artenschutzrecht erwähnen.

**B9. Sonderschutzgebiete fehlen.** „Herkömmliches Wandern fällt nicht unter das Gesetz“ gilt nach § 3 Abs 1 Z 1 nur, „soweit in den Schutzbestimmungen für Sonderschutzgebiete nicht anderes bestimmt ist“. In Tirol kann die Verordnung dort das Betreten verbieten (§ 9 TNPG). Beides fehlt unter der Tabelle, während Kärntens Gamsgrube genannt ist.

**B10. Kein Hinweis auf Strafen.** Die Seite sagt nirgends, dass Verstöße bestraft werden. Vorschlag: ein Satz ohne Beträge („Verstöße sind Verwaltungsübertretungen und werden bestraft“), mit den Strafbestimmungen belegen.

**B11. Bangser Ried verkürzt.** § 3 Abs 2 lit e verbietet, die ausgewiesenen Streuewiesen, Nutzflächen und Brachen vom 15.3. bis 15.9. zu betreten. Das trifft Besucher und fehlt.

### K3
**B12. Der Seitentest hat Lücken.** Auf einer Kopie blieben alle fünf Änderungen unbemerkt (Test „OK“):
1. Spaltenköpfe „Wege“ und „Hunde“ vertauscht. Köpfe liegen weder in den Zeilen- noch in der Rest-Prüfsumme, obwohl der Auftrag sie verlangt.
2. `Uebersicht.lean`: `.thayatal => DonauAuen.noe`. Der Test liest das Übersichtsmodul nie; die Sätze würden nach Durchsicht auch nicht brechen (nicht gebaut).
3. `Formen.lean`: „§ 21 Bgld. NG“ → „§ 21 TNSchG“. Verglichen wird nur die Paragrafennummer.
4. `noeBetretenVerboten` ohne die Berechtigten. Das fängt nur der Lean-Bau.
5. Kopf der Länder-Tabelle „Wer verbietet?“ → „erlaubt?“.

Die Fragen und die Zuordnung der Beispielzellen zu den Verbotslisten sind nur über Prüfsummen bzw. gar nicht gebunden.

**B13. Module.**
- `Uebersicht.wert` verweist zwar auf die Fachfunktionen, es gibt aber keinen Satz je Zeile, wie ihn der Auftrag verlangt.
- `zelten_feuer_nirgends_frei` ist leer: `betretenErlaubt` und `wandernGestattet` sind nie Zelt- oder Feuerwerte. Der Docstring („Kein Gesetz … nennt Zelten oder Feuer als erlaubt“) sagt mehr als der Beweis. Streichen.
- § 15 K-NSG steht schon in `KtnNSG/Draussen.lean`; `HoheTauernKtn` ruft es nicht auf (doppelte Regel).
- Die neuen Regelmodule haben weder `@key` noch `@nicht-modelliert`; Ausnahmen stehen nur als Prosa. „Nicht modelliert“ in `NeusiedlerSee` nennt die Verordnung aus B1 nicht.

**B14. Rechtsprechung nicht recherchiert.** Siehe Frage 9.

### K4
**B15.** „K:“ und „A:“ besser ausschreiben („Kern:“, „Außen:“).
**B16.** `FRAGEN_GRUPPE` 4 ist „Kauf, Eigentum und Schulden“. Nationalparkfragen passen eher zu 7 oder 3.
**B17.** Verweise fehlen: nichts von `zelten-baeume`, `hunde`, `jagd-fischerei` hierher, und von hier nichts zu Hunden und Jagd.
**B18.** Kalkalpen-Hunde: „Arbeitshunde“ ist kein Wort der VO; Jagd-, Hirten- und Herdenschutzhunde nennen.
**B19.** Die Zelle Pesenbachtal („nur die Verbote des Gesetzes“) sagt dem Leser nichts. Bei Kärnten steht fast immer keine Gemeinde.

## 1. Nationalparks, Zelle für Zelle
„ja“ = vom Wortlaut der genannten Bestimmungen gedeckt. „Lücke“ = gedeckt, aber wesentlich unvollständig.

| Zeile | Wege | Hunde | Zelten/Feuer | Pflücken | Rad |
|---|---|---|---|---|---|
| Neusiedler See (§ 5; K: Betreten verboten) | ja | A **nein** (B1) | A **nein** (B1) | ja | A **nein** (B1) |
| Kärnten (§§ 6, 8, 42; VO § 6; NSchG §§ 14, 15, 17) | ja | ja | Zelten ja; Feuer Lücke (B3) | ja | ja (Kern Fahrzeuge; Alpinregion § 14 Abs 1) |
| Salzburg (§§ 3, 6, 7) | Lücke (B9) | ja („im Einsatz“-Ausnahme) | ja, bis 31.12.2026 (B5) | ja | ja |
| Tirol (§§ 6, 7, 8) | ja, Lücke (B9) | A Lücke (B6) | Wortlaut ja, Kern wirkt freier als Außen (B6) | A Lücke (B6) | ja (§ 6 lit d) |
| Donau-Auen NÖ (§§ 5, 6; VO §§ 2, 5) | ja (VO § 5 Abs 2 gilt für den ganzen Park) | ja | Lücke (B3) | ja | ja |
| Donau-Auen Wien (§ 6) | ja | ja (siehe Frage 9) | Lücke (B3) | ja | ja |
| Thayatal (§§ 5, 6; VO § 2) | ja | ja | ja; Drohnen fehlen (B4) | ja | ja |
| Kalkalpen (§§ 7–9; VO § 13) | ja | ja | Lücke (B7) | ja (§ 9 Abs 3 Z 8) | ja |
| Gesäuse (§ 8) | ja | ja | ja | Lücke (B8) | Wortlaut ja, Lücke (B8) |

- **a) „nicht geregelt“:** bei Neusiedler See falsch; sonst in den genannten Bestimmungen richtig, aber Forstgesetz (Feuer) und Artenschutz fehlen. In den Kärntner Verordnungsparagrafen zur Außenzone (§ 11) steht nichts zu Hund oder Rad. Managementpläne und Kundmachungen habe ich nicht vollständig durchsucht.
- **b) Zonen:** richtig zugeordnet. Hohe Tauern: Gamsgrube genannt, Großglockner-Pasterze (VO § 8, jeder Eingriff verboten, Wandern ausgenommen) nicht; Sonderschutzgebiete Salzburg und Tirol siehe B9.
- **c) Kärnten:** Die Auslegung trägt. § 42 Abs 1 nimmt nur §§ 23–26 aus; Abs 2 wendet die Abschnitte II und IV ausdrücklich an, soweit nicht Strengeres gilt; §§ 14, 15 stehen im Abschnitt III, den § 42 nicht einschränkt. Für § 17 (Abschnitt IV) ist es keine Auslegung, sondern Wortlaut.
- **c) Gesäuse § 8 Abs 4:** Der Wortlaut ist so (B8).
- **d)** Salzburg B9, Tirol B6.

## 2. Gefährliche Aussagen
Zelten und Lagern Neusiedler See (B1), Feuer im Wald (B3), Drohnen (B4), Biwak Kalkalpen (B7), Querfeldein-Rad Gesäuse (B8), Betreten Bangser Ried (B11). Strafen: kein Hinweis (B10).

## 3. Arten und neun Länder
Alle 36 Zellen zeigen auf geltende Fassungen und den passenden Paragrafen (Überschrift und Anfang gelesen; Ausnahme: LTI40053218 § 14 TNSchG tritt am 31.12.2026 außer Kraft, Nachfolger prüfen). Die Zuordnung Gesetz oder Verordnung stimmt für alle neun. „Nicht vorgesehen“ ist durch Volltextsuche im Landesrecht abgesichert: Biosphärenpark in Tirol, Oberösterreich, Burgenland und Naturpark in Wien je 0 Treffer. Die Beschreibungen von Sonderschutz-, Ruhe-, Landschaftsschutzgebiet und Naturpark passen.

## 4. Beispiele
Alle acht Verordnungen gelesen und geltend. Burgenland, Kärnten (ohne Boote und Fluggeräte), Salzburg, Steiermark, Tirol, Wien (ohne Drohnen): richtig verkürzt. Oberösterreich B19. Vorarlberg B11. Keine fehlende Ausnahme kehrt eine Aussage um.

## 5. Liste
- Fünf Zufallseinträge je Land (Wien einer): Titel, Ort und Nummer passen zum Treffer in der Fassung 26.12.2026. Ein Landschaftsschutzgebiet oder Naturdenkmal habe ich nicht gefunden.
- „(Pflanzenschutzgebiet)“-Einträge in der Steiermark sind laut Titel Naturschutzgebiete.
- Keine doppelten Namen. Niederösterreich: 79 Absätze, davon 3 entfallen, also 76.
- Vollständigkeit: B2. Tirol wirkt klein, weil Sonderschutzgebiete eigene Verordnungen sind und Arnspitze fehlt. Salzburg fehlt wegen der Titelform.
- Aufklapplisten: natives `<details>`, funktioniert ohne Skript. Die Seite wurde nicht gebaut oder angesehen. Sortierung nach Name ist brauchbar, in der Steiermark beginnt der Name meist mit der Gemeinde. 80 KB sind tragbar; eine eigene Listenseite wäre übersichtlicher.

## 6. Text und Ton
Sie-Form und Alltagssprache passen. Zu ändern: B3, B7, B9, B15, B18. Die Tabelle hat sechs Spalten mit langen Zellen; die erste Spalte trägt bei Kärnten sieben Links und wird am Handy sehr hoch (Links besser darunter).

## 7. Fehlendes (nach Nutzen)
1. Drohnen (B4).
2. Feuer im Wald und Strafen-Hinweis (B3, B10).
3. Baden und Boote: Wien § 6 Abs 2 Z 3, Kalkalpen VO § 13 Z 1, Tirol § 6 lit c, Möchlinger Au § 3 Z 9.
4. Sonderschutz- und Sperrgebiete, Winterruhe (B9).
5. Klettern und Reiten: Kalkalpen VO § 13 Z 2, Gesäuse § 8 Abs 3.
6. Wer Ausnahmen bewilligt (ein Satz).

Das Wildnisgebiet Dürrenstein steht schon in der NÖ-Liste; mehr braucht es nicht. Zu viel ist nichts außer der langen Liste auf derselben Seite.

## 8. Module
Wortvergleich: siehe Tabelle in Frage 1 (`NeusiedlerSee.aussen` falsch für Zelten, Feuer, Rad, Hund). Struktur: B13. Funktionen, die nur ihre Eingabe zurückgeben, habe ich nicht gefunden.

## 9. Rechtsprechung
- VwGH (RIS-API, Suchworte ohne AND): „Nationalpark Hund“, „… Zelten“, „… Rad“, „… Drohne“, „Naturschutzgebiet Betreten“ je 0 Treffer. Gegenprobe: „Nationalpark Jagd“ 14.
- LVwG: Hund 2, Zelten 1, Radfahren 3, Drohne 0, Naturschutzgebiet Betreten 13.

Tragend (Auszüge gelesen):
1. VGW-001/042/13550/2020 (3.12.2021): Das bloße Herumlaufen eines Hundes in der Lobau ist kein „Eingriff“ nach § 6 Wr. NPG. Die Leinenregel des Abs 2 Z 3 sollte mit diesem Vorbehalt im Modul stehen (Spruch nicht geprüft).
2. LVwG OÖ LVwG-500381/6 (28.5.2018): Mountainbike auf gesperrter Forststraße im Bereich des Nationalparks, bestraft nach dem Forstgesetz, obwohl das Nationalparkgesetz Forststraßen nicht verbietet. Belegt B3 und B8.

## 10. Seitentest
Grün, aber siehe B12 (drei und mehr unbemerkte Änderungen).

## 11. Fragen
Nachgerechnet am Modul: alle drei stimmen mit den Werten überein. Höchstens fünf Sätze, keine Paragrafenketten, Sie-Form. `frage_hund_tauern` lässt die Kärntner Außenzone und die Diensthund-Ausnahme weg; „Kommt darauf an“ als erster Satz wäre klarer. Keinen Widerspruch zu vorhandenen Fragen oder zu `zelten-baeume` gesehen. Gruppe: B16.

## 12. Navigation und Werkzeuge
`UEBERSICHT_SEITEN` ist eingetragen, die internen Ziele existieren (Test). Verweise: B17.
Alle mit rc 0: Seitentest, `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler` (0), `kernlogik.py`, `zitate_gate.py` (Bestand nicht überschritten), `check_sources.sh --ohne-tests`, `test_ris.py` (90 Tests), Skript für doppelte Sätze.
Nicht gelaufen: Lean-Bau, Mutation, Seitenbau, Gate (Vorgabe).

## RIS-Schreibfehler (nur genannt)
Ktn. VO Nationalpark Hohe Tauern § 1 Abs 1 (LKT40006621): „werden … erklärt und ist“.

## Zahl je Klasse
K1: 2, K2: 9, K3: 3, K4: 5.

| Nr | Klasse | Befund |
|---|---|---|
| B1 | K1 | Neusiedler See: Zelt- und Lagerverbot fehlt, „nicht geregelt“ falsch |
| B2 | K1 | Liste: mindestens elf Naturschutzgebiete fehlen |
| B3 | K2 | Feuerverbot im Wald fehlt |
| B4 | K2 | Drohnen fehlen |
| B5 | K2 | Salzburg: Fassung endet am 31.12.2026 |
| B6 | K2 | Tirol: Naturschutzgesetz im Nationalpark nicht berücksichtigt |
| B7 | K2 | Kalkalpen: Nächtigungsverbot fehlt, Feuerzelle missverständlich |
| B8 | K2 | Gesäuse: Rad „gestattet“ ohne Waldzustimmung |
| B9 | K2 | Sonderschutzgebiete Salzburg und Tirol fehlen |
| B10 | K2 | Kein Strafen-Hinweis |
| B11 | K2 | Bangser Ried: Betretungsverbot fehlt |
| B12 | K3 | Seitentest übersieht Köpfe und Übersichtsmodul |
| B13 | K3 | Leerer Satz, doppelte Regel, keine Stellenschlüssel |
| B14 | K3 | Rechtsprechung fehlt |
| B15 | K4 | K und A ausschreiben |
| B16 | K4 | Fragengruppe |
| B17 | K4 | Querverweise |
| B18 | K4 | Hunde-Ausnahmen Kalkalpen |
| B19 | K4 | Pesenbachtal-Zelle, Gemeinden |

**Urteil: nicht reif.**

## Erledigung

| Nr | Erledigung |
|---|---|
| B1 | Verordnung Neusiedlersee gelesen und ins Modul aufgenommen: Zelten und Lagern verboten (nur im Gebiet des § 1, nicht im ganzen Park), Schilfsperre; Hunde, Feuer, Rad: verboten, was die Schutzziele gefährdet. Bei den anderen Parks: Donau-Auen NÖ und Thayatal sind in Teilen auch Naturschutzgebiet (§ 4 Abs 3 NÖ NPG), jetzt in Zellen und Punkt genannt; in Salzburg Sonderschutzgebiete; Wien Europaschutzgebiet (nicht auf Besucherregeln gelesen); in den Kalkalpen keines gefunden. **Offen:** Eine Titelsuche mit den Gemeindenamen für jeden Park wurde nicht durchgehend gemacht (etwa Gesäuse, Hohe Tauern Tirol). |
| B2 | Ausschluss nach Land und Nummer, Zusatzsuchen; 450 statt 426 Einträge; Trefferliste im Repo, der Test verlangt Eintrag oder Grund. ‚Rauth‘ (Titel nennt ein Naturschutzgebiet) ist jetzt gelistet. |
| B3 | Punkt zum Feuer im Wald und zu Reiten und Forststraßen; Zellen nennen das Waldverbot. |
| B4 | Punkt Drohnen (NÖ, Kärnten, Salzburg ab 2027, Lainzer Tiergarten, Möchlinger Au) mit Verweis aufs Luftfahrtrecht. |
| B5 | Salzburg: Fassung ab 1. 1. 2027 gelesen, Modul mit Stichtag, Links dorthin; § 14 TNSchG ebenso auf die Fassung ab 2027. Die alten Einträge in `stand/` führen die neuen Nummern unter `bekannt`. |
| B6 | Allgemeiner Satz zu geschützten Arten; Tirol: Naturschutzgesetz in der Zelle; Tiroler Kernzone beim Zelten mit Campinggesetz. |
| B7 | Kalkalpen: ‚Übernachten und Campieren‘; Feuerstellen nur mit Zustimmung, sonst verboten. |
| B8 | Gesäuse: Rad mit Waldzustimmung, Pilze mit Mengengrenze im Wald. |
| B9 | Punkt Sonderschutzgebiete samt Pasterze und Gamsgrube; Zelle Salzburg mit Vorbehalt. |
| B10 | Satz ohne Beträge. Belegt nur die Verordnung Neusiedlersee § 7 und § 174 ForstG; die Strafbestimmungen der Nationalparkgesetze sind nicht gelesen. |
| B11 | Betretungsverbot der Streuewiesen, Nutzflächen und Brachen in Modul und Zelle. |
| B12 | Köpfe, Übersichtsmodul, Fundstellen wörtlich, Betretungsverbot NÖ, Fragen, Beispielzellen und Trefferliste gebunden. Die fünf Änderungen des Berichts und drei weitere an einer Kopie probiert: alle rot. |
| B13 | Ein Satz über alle neun Zeilen (`zeilen_gebunden`), leerer Satz gestrichen, `zelten_wie_ktnnsg` ruft `KtnNSG.Draussen` auf. **Offen:** `@key`/`@nicht-modelliert` fehlen in den Nationalpark-Modulen; die Prüfung verlangt den Volltext jedes genannten Paragrafen im Zwischenspeicher, der nicht vorliegt. |
| B14 | Beide Entscheidungen im Volltext gelesen, in Donau-Auen (samt Spruch) und Kalkalpen zitiert. |
| B15 | ‚Kern:‘ und ‚Außen:‘. |
| B16 | Fragengruppe 3. |
| B17 | Verweise von `zelten-baeume`, `hunde`, `jagd-fischerei` hierher und zurück. |
| B18 | Hunde-Ausnahmen der Kalkalpen nach dem Wortlaut der Verordnung. |
| B19 | Pesenbachtal mit dem Inhalt (§ 25 Oö. NSchG, § 2 der Verordnung). **Offen:** Gemeinden in der Kärntner Liste; sie stehen nicht im Titel und wurden nicht je Verordnung nachgelesen. |

Aus ‚Fehlendes‘: je ein Punkt zu Baden und Booten, Klettern und Reiten; ein Satz, wer Ausnahmen bewilligt; je Zelle höchstens zwei
Links, die übrigen unter ‚Quellen je Park‘.

Die Hashes der neuen Einträge in `stand/` aus Textfassungen wurden mit derselben Normalisierung berechnet, die an 65 vorhandenen
Hashes geprüft ist.

**Mutation** (`tools/mutiere.py -j 1`): Regelfunktionen der Nationalpark-Module nach zwei ergänzten Sätzen alle getötet, außer
sechs Feldern von `freieLandschaft`, die § 15 K-NSG nicht liest (gleichwertig). Verbotslisten in `Beispiele.lean`: 34 Überlebende,
etwa ein ausgetauschtes Verbot in der Liste Burgenland; reine Daten, der Seitentest bindet sie wörtlich und an die Zellen. Die
Zuordnung in `Uebersicht.wert` mutiert das Werkzeug nicht; sie binden `zeilen_gebunden` und der Seitentest.
