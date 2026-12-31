# Review: Entscheidungsbäume Sozialversicherung 7 bis 9 (Branch `baum-sv2`, Commit 8c1f25ed1)

Unabhängiges Lesen aller neun Bilder gegen den Normtext. Nichts gebaut, nichts geändert. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 9 · K2: 7 · K3: 5 · K4: 5**

Die Kastentexte stehen je Seite in `ASVG/Diagramm*.lean` und `site/dot/*.dot`; genannt ist die Kasten-Kennung.

## K1: falsches Rechtsergebnis

1. **Lebensgefährten werden als „Mitversichert“ geführt.** `sv-mitvers-partner`, Antwort `wer` = „Ehe oder Partnerschaft“, Ziel `p-ehe`. § 123 Abs 2 Z 1: „der/die Ehegatte/Ehegattin oder eingetragene Partner/Partnerin“. Wer mit Freund oder Freundin lebt, wählt „Partnerschaft“. Vorschlag: „Ehe oder eingetragene Partnerschaft“; Lebensgefährten ausdrücklich zu den Fragen Haushalt oder Pflege schicken.
2. **Kind der Lebensgefährtin gilt als Stiefkind.** `sv-mitvers-kind`, `anderes` und `vor` („Stiefkind, Enkel: lebt ständig bei Ihnen“), Ziel `k-mit`. § 123 Abs 3: „die nicht von ihr abstammenden leiblichen Kinder ihrer Ehegattin/ihres Ehegatten oder ihrer eingetragenen Partnerin/ihres eingetragenen Partners“. Vorschlag: „Stiefkind (Kind Ihres Ehegatten oder eingetragenen Partners)“.
3. **Falsches „Nicht als Angehöriger“ für auswärts wohnende Stiefkinder und Enkel.** `vor` → `k-stief`. § 123 Abs 2 Schlussteil: Die Hausgemeinschaft „besteht weiter, wenn sich das Kind nur vorübergehend oder wegen schulmäßiger (beruflicher) Ausbildung oder zeitweilig wegen Heilbehandlung außerhalb der Hausgemeinschaft aufhält“, ebenso bei Obsorge eines Dritten auf Veranlassung und Kosten des Versicherten oder auf Anordnung. Ein studierendes Stiefkind mit WG-Zimmer antwortet „nein“. Vorschlag: „lebt bei Ihnen (auch wenn es für Ausbildung oder Heilbehandlung auswärts wohnt)“.
4. **Arbeit oder Pension aus dem Ausland fehlt in beiden Bäumen.** `sv-mitvers-kind` und `-partner` führen zu `k-mit`/`p-ehe`. § 123 Abs 10: keine Angehörigeneigenschaft bei Erwerbstätigkeit im Ausland, die im Inland versicherungspflichtig wäre, bei Pension daraus und „entsprechend für eine Beschäftigung bei einer internationalen Organisation“. Beispiel: Ehefrau lebt in Wien, arbeitet bei einer internationalen Organisation, keine österreichische Krankenversicherung. Der Baum sagt „Mitversichert“. Die Seite nennt nur den Auslandsfall, nicht die Organisation. Vorschlag: eigene Frage in beiden Bildern.
5. **„Nicht mehr mitversichert“ übergeht Ausnahmen.** `k-ohne`. Ein erwachsenes Kind kann nach § 123 Abs 7 (Haushaltsführung, „der Kinder“) oder Abs 7a (Pflege, Verwandte in gerader Linie) Angehöriger bleiben. Außerdem § 122 Abs 3a: Erkrankung „innerhalb von sechs Wochen nach dem Ende der Anspruchsberechtigung“ als Angehörige bringt noch Leistungen. Auch wer nie mitversichert war, liest „Nicht mehr“. Vorschlag: „Als Kind nicht (mehr) mitversichert. Prüfen Sie Bild 2 (Haushalt, Pflege). Bis sechs Wochen nach dem Ende ist eine neue Erkrankung noch gedeckt, wenn Sie nichts anderes haben.“
6. **Pflegende: Personenkreis in beide Richtungen falsch.** `pflege`: „die Person ist (Ehe-)Partner, verwandt oder Ihr Haushaltsmitglied“. § 123 Abs 7a Satz 2: „in gerader Linie oder bis zum vierten Grad der Seitenlinie verwandt oder verschwägert …, Wahl-, Stief- und Pflegekinder, Wahl-, Stief- und Pflegeeltern sowie die übrigen Angehörigen nach Abs. 7“. „Verschwägert“ fehlt: Die pflegende Schwiegertochter bekommt „So nicht“. „Haushaltsmitglied“ ist zu weit: Eine seit kurzem mitwohnende Person, die Abs 7 nicht erfüllt, bekommt „Mitversichert“.
7. **Sechs Wochen Schutz ohne Vorversicherung zugesagt.** `sv-job-weiter`, `krank-j`, und Seite „Krank beim Ende … Die sechs Wochen Schutz beginnen erst, wenn Krankengeld oder Wochengeld endet“. § 122 Abs 2 Z 2 Satz 2 schiebt nur die Frist des Satzes 1 auf; Satz 1 verlangt „mindestens 26 Wochen oder unmittelbar vorher mindestens sechs Wochen versichert“ und Erwerbslosigkeit. Wer nach drei Wochen Job krank ausscheidet, hat diese Frist nicht. Vorschlag: „Ein Schutz von sechs Wochen (Bild 2, nur mit genug Versicherungszeit) beginnt erst danach.“
8. **„Pensionskonto“ schickt auch Pensionssplitting in den Widerspruch.** `sv-bescheid-art`, `thema` = „Pensions-konto“, Ziel `widerspruch` („binnen 3 Monaten“). § 367a Abs 1 gilt nur für § 354 Z 5 (Kontoerstgutschrift, Ergänzungsgutschrift, Nachtragsabzug nach § 15 APG). Die Übertragung einer Teilgutschrift nach § 14 APG ist nach § 410 Abs 1 Z 9 Verwaltungssache: Beschwerde binnen 4 Wochen. Folge: Frist versäumt. Vorschlag: „Kontoerstgutschrift (Pensionskonto, § 15 APG)“; Splitting bei „Versicherung oder Beiträge“ nennen.
9. **Falsches „zu spät“ bei der Beschwerde.** `sv-bescheid-verwaltung`, `vier`: „Sind seit der Zustellung schon vier Wochen vergangen?“ ja → „Die Beschwerde kommt zu spät“. Endet die Frist an einem Samstag, Sonntag oder Feiertag, ist sie am nächsten Werktag noch offen (§ 33 Abs 2 AVG); eine längere Frist laut Belehrung gilt (§ 61 AVG). Bild 1 nennt die Belehrung, Bild 2 nichts. Vorschlag: „Ist der letzte Tag der Frist schon vorbei (vier Wochen; Wochenende und Feiertag verschieben; die Belehrung kann mehr nennen)?“

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch, Lücke

1. **§ 123 Abs 9 nur beim Ehepartner gefragt.** Der Ausschluss gilt für „Abs. 2 Z 1 sowie Abs. 7, 7a und 8“. `haus` und `pflege` führen ohne die Frage zu „Mitversichert“.
2. **`haus` verkürzt § 123 Abs 7.** (a) Verwandte nur aus „Eltern, Wahl-, Stief- und Pflegeeltern, Kinder …, Enkel oder Geschwister“ oder nicht verwandt: Tante, Onkel, Neffe fallen heraus, der Baum lässt sie zu. (b) lit b verlangt, dass „seit dieser Zeit unentgeltlich“ der Haushalt geführt wird. (c) Das Kind muss unter 18 sein. (d) „kein arbeitsfähiger Partner daneben“ liest die Lebensgefährtin als die versicherte Person selbst; gemeint ist ein arbeitsfähiger Ehegatte oder eingetragener Partner im Haushalt.
3. **Kinder: Pflegekind und Grundfrage.** § 123 Abs 11 verlangt „verwandt oder verschwägert“ und „ständig in Hausgemeinschaft“; `vor` sagt nur „verwandt und bei Ihnen erzogen“. Bei `anderes` = nein folgt für jedes Kind (auch Neffen) die Altersprüfung; die Frage „Stiefkind, Enkel oder Pflegekind?“ sollte mit „Ist es Ihr leibliches oder Adoptivkind?“ beginnen.
4. **Zusatzbeitrag, erste Frage.** `sv-mitvers-beitrag`, `kp`: „Kind“ → „Kein Zusatzbeitrag“. § 51d Abs 3 Z 1 nennt § 123 Abs 2 Z 2 bis 6, Abs 4 und 7a, nicht Abs 7. Für ein erwachsenes Kind, das nur als haushaltsführende Person mitversichert ist, ist die Befreiung nach Z 1 jedenfalls nicht sicher (Lesart; offen lassen). Außerdem ist die Frage „eine Person, die Sie pflegt“ nur bei Abs 7a richtig.
5. **Schutzfrist: „Aus dem Job versichert: 26 Wochen …“** (`vor`). Der Text verlangt Ausscheiden aus einer durch Beschäftigung begründeten Pflichtversicherung, zählt aber die Wochen, in denen man „versichert“ war. „Aus dem Job“ ist enger und führt zu „kein Krankengeld“. Auch wer aus dem AMS-Bezug ausscheidet, hat die Frist (§ 43 AlVG); Bild 2 spricht nur vom Job.
6. **„Kein AMS-Geld wegen eines Nebenjobs … bleiben Sie versichert“** (Seite Job zu Ende). § 122 Abs 2 Z 3 verlängert nicht die Versicherung, sondern gibt Leistungen für spätere Versicherungsfälle (Behandlung höchstens 26 Wochen, § 134 Abs 3; Ausschlüsse nach Abs 4). Die Formulierung „nur … weil … angerechnet wird“ ist zudem am Text von § 21a AlVG zu prüfen (hier nicht gelesen).
7. **`ersatz-j` ohne Bauarbeiter-Ausnahme.** § 11 Abs 2 Satz 6: Bei Urlaubsabfindung nach dem BUAG beginnt die Versicherung erst „mit dem achten Tag“ nach der Zahlbarstellung; „läuft so lange weiter“ stimmt dann nicht.

## K3: fehlende Prüfung oder fehlender Inhalt

1. **Vergleichssätze sind lückenhaft.** Bescheid: `bs_art_wie_modell` prüft nur die Verwaltungssache; `themaZu` kann Kontoerstgutschrift und Schadenersatz falsch zuordnen, ohne dass etwas rot wird (beide vom Autor gemeldeten Überlebenden bestätigt). Ohne Modellvergleich: `klage`, `rueck-ohne`, `widerspruch`, `verlangen-v` (nur die Zahl), Bild 3 ganz. Job: Bild 1 ganz (`neu-j`, `ersatz-j`, `krank-j`, `ams-j`, `schutz-j`); Bild 2 `s-andere`. Mitversicherung: `p-eig`, `p-ausland`, `p-andere`. Ein Satz „Kontoerstgutschrift → `widerspruch`, `.leistungssache` → nicht `verwaltung`“ schließt die Lücke in `themaZu`.
2. **Werte 2027 fehlen in Kästen und Seiten.** In drei Tagen gelten 741,34 € (§ 122 Abs 4) und 2 132,24 € (§ 51d Abs 4); beide stehen schon auf der Beträge-Seite. Wer 2027 mit 720 € Nebenverdienst oder 2 100 € netto liest, bekommt das falsche Ergebnis. Vorschlag: beide Jahre in den Kasten.
3. **Selbstversicherung.** Nirgends: Herabsetzung der Beitragsgrundlage auf Antrag (§ 76 Abs 2, für viele nach Jobende entscheidend); keine Wartezeit für Studierende mit begünstigter Grundlage (§ 124 Abs 1 Satz 2, `d-lueckenlos`/`d-spaeter` sagen „meist 3 Monate“); Austritt frühestens nach sechs Monaten (§ 16 Abs 6, Ausnahme bei Mitversicherung).
4. **Versäumter Widerspruch.** `wieder` sagt „Bei Leistungen beim Gericht“. Der Widerspruch ist Leistungssache, wird aber beim Versicherungsträger eingebracht (§ 367a Abs 1 Satz 3); wo und wie man ihn nachholt, ist im Modul als nicht modelliert geführt, im Bild aber nicht ausgenommen (§ 357 ASVG hier nicht gelesen).
5. **`offen` in Bild 3 passt nicht.** Der gemeinsame Kasten sagt „handeln Sie noch innerhalb der Frist“, obwohl sie versäumt ist. Vorschlag: eigener Kasten „Stellen Sie den Antrag sicherheitshalber binnen 14 Tagen und lassen Sie sich beraten“. (Auch als Widerspruch lesbar.)

## K4: Text

1. `endg`: „Irrtum oder Versehen“; § 101 verlangt einen „wesentlichen Irrtum über den Sachverhalt“ oder ein „offenkundiges Versehen“.
2. `endg`: Sperrfrist ohne Zahlen; § 362: ein Jahr (Versehrtenrente), 18 Monate (Pension wegen geminderter Arbeitsfähigkeit, mit Ausnahmen in Abs 4). „In Unfall- und Pensionssachen oft erst später“ ist für andere Pensionen zu weit.
3. `wieder`: „bei Beiträgen bei der Kasse“ → „bei Versicherung und Beiträgen“.
4. `p-andere`: Satzung nur bei Hausgemeinschaft und wenn die Person ganz oder überwiegend erhalten wird (§ 123 Abs 8); `frist` (Job): Selbstversicherung nur bei Wohnsitz im Inland (§ 16 Abs 1).
5. `widerspruch`: Nach dem Widerspruchsbescheid läuft die Klagefrist von drei Monaten; sie steht nicht im Kasten.

## Wortvergleich (Stelle gegen Kasten)

| Funktion, Bild | Stelle | Ergebnis |
| --- | --- | --- |
| `themaFrage`, `artBaum` | §§ 354, 355, 367a ASVG | K1-8 |
| `klage`, `saeumnis-sechs`, `verlangen` | § 67 Abs 1, 2 ASGG | 3 Monate/4 Wochen, 3/6 Monate, ab Verlangen stimmen; Rehabilitationsgeld auf der Seite als offen genannt |
| `rueck-ohne` | § 367 Abs 2 ASVG, § 69 ASGG (Modell) | stimmt nach Modell; § 69 nicht selbst gelesen |
| `verwaltungBaum` | §§ 410, 414 ASVG, §§ 7, 8, 12 VwGVG | 4 Wochen, 6 Monate, Einbringungsstelle stimmen; K1-9 |
| `versaeumtBaum` | §§ 146, 148 ZPO, § 33 VwGVG | 14 Tage/2 Wochen, minderer Grad stimmen; Wiedereinsetzung gegen die Klagefrist zulässig (OGH RS0036524, 10ObS64/93 u. a.); K3-4, K3-5, K4-1 bis 3 |
| `kindBaum` | § 123 Abs 1, 2, 3, 4, 5, 11 | 18, 27, 24 Monate, Studienbedingung stimmen; K1-2 bis 5, K2-3 |
| `partnerBaum` | § 123 Abs 2, 7, 7a, 8, 9, 10 | 10 Monate, Stufe 3, „nur eine Person“ stimmen; K1-1, K1-4, K1-6, K2-1, K2-2 |
| `beitragBaum`, `befreit`, `folge2026`, `betrag` | § 51d Abs 1 bis 4 | 3,4 %, vier Jahre, Stufe 3, ≤ Richtsatz, Schuldner stimmen; K2-4, K3-2 |
| `weiterBaum` | § 11 Abs 1, 2, § 122 Abs 1, 2, § 40 AlVG | K1-7, K2-7 |
| `schutzBaum` | § 122 Abs 2, 3a, 4, § 134 | 26/6 Wochen, 6 Wochen, 26 Wochen, Sperre, Wehrdienst, Ausland, Selbstversicherung stimmen; K2-5 |
| `danachBaum` | §§ 16, 124 | 6 Wochen, Folgetag, 26/6 Wochen, 3 Monate stimmen; K3-3 |
| Bescheid-Bilder gegen Seite `bescheid-diagramm` | | Fristen übereinstimmend, kein Widerspruch gefunden |

## Stichprobe aus dem Bericht des Autors

„Nicht mehr kostenlos“, „Stiefkind ergänzt“, „Säumnisbeschwerde bei der Kasse“, „26 Wochen Behandlung“, „Wartezeit“, „neue Versicherung/Ausland/Selbstversicherung genannt“: stehen in den Kästen. „‚Im Haushalt‘ bei Pflegenden gestrichen“: Der Kasten verlangt weiter alternativ „Ihr Haushaltsmitglied“ (K1-6).

## Übersichtsseiten

Auf `site/fristen.md` fehlen für Privatpersonen: Selbstversicherung binnen 6 Wochen ohne Lücke (§ 16 Abs 3 Z 1 ASVG); Widerspruch gegen die Kontoerstgutschrift binnen 3 Monaten (§ 367a Abs 1). Klage- und Beschwerdefristen stehen schon dort. Beträge-Zeile zu § 51d ist vorhanden.

## Werkzeuge

`vorpruefung.py`: 1 Hinweis (`beitragBaum` ohne Übersichtsseite; Begründung des Autors tragfähig). `stellen.py --streng` (vier neue Module): 4/4, 12/12, 0 Fehler. `stellen.py` gesamt: 11 Fehler, gezeigt nur in `ZPO/Inkrafttreten636` und `EO/Uebergang1991`, also außerhalb dieses Commits. `hinweise.py`, `zitate.py --offline`, `test_uebersicht_beitraege.py`: ohne Befund. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze`: keine Meldung zum Paket.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate, keine SVG-Ansicht. Judikatur nur zur Wiedereinsetzung gegen die Klagefrist. §§ 357 ASVG, 69 ASGG, 21a AlVG, 33/61 AVG nicht oder nicht neu gelesen (K1-9 stützt sich auf bekannte Regel und die Seite `bescheid-diagramm`). Aufschiebende Wirkung: Die neuen Bilder behaupten dazu nichts; eine Sonderregel des ASVG wurde nicht gesucht. Die Notstandshilfe-Anrechnung von Partnereinkommen wurde nicht am Text geprüft. EU- und Abkommensrecht.

## Fehlende Regeln in PAKET.md

Teilweise: PAKET.md verlangt Wortvergleich und „nach der Versicherung fragen“, aber nicht, Auswahlantworten und Personenbegriffe mit der Legaldefinition zu belegen (K1-1, K1-2, K1-8), jedes „Ja/Nein“ gegen alle Absätze des Paragraphen zu halten (K1-4) und in Kästen die schon kundgemachten Folgejahreswerte zu nennen (K3-2).
