# Review Entscheidungsbäume Thema C „Mietwohnung“, Teil 1 (29. 12. 2026)

Unabhängiges Review von `baum-c` (Stand c75049598) gegen `origin/main`. Geändert wurde nur diese Datei. Nichts gebaut, kein Lean-Lauf.
Normtexte (RIS, Fassung 29. 12. 2026) und gelesene Entscheidungen liegen unter `~/scratch/austrian-law-lean-btcat/baum/review-c/`.

**Zahlen:** K1: 12, K2: 15, K3: 8. **Vor dem PR sollten alle K1 behoben sein.**

K1 = falsche Aussage oder falscher Schluss, K2 = zu weit oder ungedeckt, K3 = kleiner. „Belegt“ heißt: am Normtext oder an einer Entscheidung geprüft. Vermutungen sind als solche markiert.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Häuser mit zwei Wohnungen: „Das Mietrechtsgesetz gilt nicht“, obwohl der Kündigungsschutz gilt
`miethoehe-geltung` „ausnahme“ → „g-aus“; gleich: `kuendigung-start` „ausnahme“, `kuendigung-grund` „g-ausnahme“, `kuendigung-zeit` „r-ausnahme“, `befristung-endet` und `befristung-frueher` „ausnahme“; `MRG/Anwendungsbereich.lean` (`vollausnahmeGilt`).
Dort steht: „Haus mit höchstens zwei Wohnungen“, ohne Datum und ohne die Zählregel.
[§ 49d Abs 2 MRG](https://www.ris.bka.gv.at/eli/bgbl/1981/520/P49d/NOR40026138): § 1 Abs 2 und 4 idF der Mietrechtsnovelle 2001 „gelten für Mietverträge, die nach dem 31. Dezember 2001 geschlossen wurden“. Vorher galt [§ 1 Abs 4 Z 2 MRG alt](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12037203/NOR12037203.html): Für „Wohnungen in einem Wohnhaus mit nicht mehr als zwei selbständigen Wohnungen“ galten die §§ 14, 29 bis 36, 45, 46 und 49, also der volle Kündigungsschutz.
[§ 1 Abs 2 Z 5 MRG](https://ris.bka.gv.at/eli/bgbl/1981/520/P1/NOR40105099) zählt „nicht mehr als zwei selbständigen Wohnungen oder Geschäftsräumlichkeiten“, ein nachträglicher Dachbodenausbau zählt nicht.
**Alltagsfall:** Mietvertrag von 1998 im Zweifamilienhaus. Der Vermieter kündigt ohne Grund. Der Mieter liest „Ohne Mietrechtsgesetz braucht der Vermieter meist keinen Grund“, rechnet mit dem Auszug und verliert die Verlängerungen nach §§ 34, 35. Zweiter Fall: zwei Wohnungen und ein Geschäftslokal → das Gesetz gilt, die Frage sagt „nein“. Dritter Fall: zwei Wohnungen und ein ausgebauter Dachboden → Ausnahme gilt, die Frage sagt „drei Wohnungen“.
**Vorschlag:** „Haus mit höchstens zwei Wohnungen oder Geschäftslokalen (später ausgebauter Dachboden zählt nicht) UND Vertrag ab 2002?“ Dazu ein eigener Ast „Zweiwohnungshaus, Vertrag vor 2002“ → Teilbereich. Im Modell `vollausnahmeGilt` um das Vertragsdatum ergänzen; `geltung_wie_modell` prüft den Fehler nicht, weil er im Modell selbst steckt. Die Befristungsseite nennt „ab 2002“ nur unter „Nicht im Baum“ und widerspricht damit dem Kasten.

### K1-2 Gemeinnützige Wohnung im kleinen Haus oder Reihenhaus
`miethoehe-geltung` (Frage „ausnahme“ steht vor „gbv“), dieselbe Frage in den anderen Bildern; `Anwendungsbereich.bereich` gibt `vollausnahme` vor `gemeinnützig` zurück.
[§ 20 Abs 1 Z 1 lit b WGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40244831/NOR40244831.html): Die §§ 25 bis 42a MRG sind (neben anderen) „auch in den Fällen, in denen § 1 des Mietrechtsgesetzes anderes bestimmt“ anzuwenden.
**Alltagsfall:** Genossenschafts-Doppelhaus. „Ausnahme?“ ja → „Das Mietrechtsgesetz gilt nicht“, „Die Verlängerungen des Mietrechts gelten dann nicht“, „braucht meist keinen Grund“. Alles falsch. Widerspricht auch der Seite („Gemeinnützige Genossenschaftswohnungen haben den Kündigungsschutz“).
**Vorschlag:** In allen Bildern zuerst: „Genossenschafts- oder gemeinnützige Wohnung? Dann gilt der Kündigungsschutz auch im kleinen Haus.“ Modell entsprechend umstellen.

### K1-3 Befristung unter drei Jahren: zwei erlaubte Fälle fehlen
`befristung-dauer` „kurz-n“ → „e-kurz“, ebenso „kurz-a“.
Dort: „Die Befristung ist zu kurz … Sie müssen nicht zum Datum räumen.“
[§ 1 Abs 2 Z 3 MRG](https://ris.bka.gv.at/eli/bgbl/1981/520/P1/NOR40105099): Verträge bis ein halbes Jahr für Geschäftsräume oder für eine Zweitwohnung (Kategorie A/B) wegen eines beruflich bedingten Ortswechsels, Zweck schriftlich, fallen ganz heraus. [§ 20 Abs 1 Z 1 lit c WGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40244831/NOR40244831.html) erlaubt bei gemeinnützigen Vermietern in genannten Fällen weniger als drei Jahre (Heim, betreutes Wohnen, soziale Einrichtung und weitere). „kurz-n“ kommt vor „gbv“.
**Alltagsfall:** Fünf Monate Zweitwohnung für ein Projekt. Die Mieterin bleibt über das Datum hinaus, weil das Bild es erlaubt, und wird auf Räumung geklagt.
**Vorschlag:** Die Z-3-Zweitwohnung in die Ausnahmefrage aufnehmen; bei GBV vor „zu kurz“ fragen und „offen“ sagen.

### K1-4 „Schon einmal weitergelaufen“ → „unbefristet“
`befristung-abgelaufen` „schon“ → „a-unbef“.
[§ 29 Abs 3 lit b MRG](https://ris.bka.gv.at/eli/bgbl/1981/520/P29/NOR40273695): Der Vertrag gilt „einmalig“ als auf fünf (drei) Jahre erneuert; erst wenn er „nach Ablauf dieser fünf oder drei Jahre ein weiteres Mal nicht aufgelöst“ wird, gilt er als unbefristet. Abs 1 Z 3a: Der Erneuerungszeitraum endet durch Ablauf. [RS0127617](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_20111222_OGH0002_0020OB00196_11D0000_002/JJR_20111222_OGH0002_0020OB00196_11D0000_002.html): „auch für den Vermieter durchsetzbaren neuen Endtermin nach drei Jahren“ (zur Fassung WRN 2006).
**Alltagsfall:** Befristung 2022 abgelaufen, seither ohne Vertrag weiter. „Ja, ist weitergelaufen“ → „endet nicht mehr durch Zeitablauf“. Tatsächlich endet er 2025 oder 2027.
**Vorschlag:** „Ist auch diese Verlängerung (drei oder fünf Jahre) schon abgelaufen, und Sie wohnen immer noch dort?“ Sonst: „Die Verlängerung läuft. Sie hat ein festes Ende.“ Seitentext „Weiterwohnen“ entsprechend.

### K1-5 Übergabsauftrag: „Ohne Grund trägt die Kündigung nicht“
`kuendigung-start` „auf“ → „einwenden“ („Weiter: Bild 2“) → `kuendigung-grund` „g-keiner“ → „g-kein“.
Ein Übergabsauftrag ([§ 567 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105065/NOR40105065.html)) ergeht wegen des Ablaufs eines befristeten Vertrags, nicht aus Kündigungsgründen.
**Alltagsfall:** Übergabsauftrag zum Vertragsende. Er nennt keinen Grund. Der Mieter liest, das trage nicht, sucht keine neue Wohnung und wird geräumt.
**Vorschlag:** In Bild 2 vorne: „Ist es ein Übergabsauftrag (Ende einer Befristung)?“ → „Dann geht es um die Befristung: Befristeter Vertrag. Einwendungen trotzdem.“

### K1-6 „Vier Wochen vorbei?“ ohne Wochenende, Feiertag und Ortsabwesenheit
`kuendigung-start` „vorbei“ → „versaeumt“.
[§ 126 Abs 2 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40138482/NOR40138482.html): Fällt das Fristende auf Samstag, Sonntag, Feiertag oder Karfreitag, zählt der nächste Werktag. [§ 17 Abs 3 ZustG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40096031/NOR40096031.html): Die Hinterlegung wirkt nicht, wenn der Empfänger wegen Abwesenheit nicht rechtzeitig Kenntnis erlangen konnte; dann erst später.
**Alltagsfall:** Zugestellt am Freitag, 27. 11. 2026. 28 Tage später ist der 25. 12. (Feiertag), danach Wochenende: Die Frist läuft bis Montag, 28. 12. Wer am 28. 12. „ja, vorbei“ antwortet, versäumt den letzten Tag. Zweiter Fall: während der Abholfrist im Urlaub. Das Modell `einwendungsfristEnde562` rechnet das Wochenende, der Kasten nicht.
**Vorschlag:** „Ist die Frist sicher vorbei? (Vier Wochen; fällt der letzte Tag auf Samstag, Sonntag oder Feiertag, noch der nächste Werktag. Waren Sie bei der Hinterlegung verreist, beginnt sie später.)“, „nein oder weiß nicht“ → „einwenden“.

### K1-7 Räumungsklage: „Antworten Sie in der Frist im Schreiben“ genügt nicht
`kuendigung-start` „klage“.
[§ 440 Abs 2 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40106066/NOR40106066.html): Vor dem Bezirksgericht gibt es keine Klagebeantwortung. [§ 442 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40057886/NOR40057886.html): Wer der Tagsatzung fernbleibt, bekommt ein Versäumungsurteil.
**Alltagsfall:** Die Mieterin schickt einen Brief ans Gericht, geht nicht hin und verliert die Wohnung durch Versäumungsurteil.
**Vorschlag:** „Gehen Sie unbedingt zum Gerichtstermin. Ein Brief ersetzt das nicht.“ Ebenso in `befristung-abgelaufen` „a-klage“ („Einwendungen oder zum Termin“): Übergabsauftrag → Einwendungen in der Frist; Klage → zum Termin.

### K1-8 Eigenbedarf: „ihm muss mindestens die Hälfte gehören“
`kuendigung-eigenbedarf` „haelfte“ → „g-haelfte“.
§ 30 Abs 3 letzter Satz MRG betrifft Miteigentümer. Die Regel trifft nicht auf alle zu: Kündigen können etwa Fruchtnießer (7 Ob 603/85), Wohnungseigentümer mit kleinem Hausanteil (1 Ob 688/85, 4 Ob 535/83), Miteigentümer mit Benützungsregelung (5 Ob 188/19m) und mehrere Miteigentümer, die zusammen die Hälfte halten (8 Ob 207/02b). Das stützt sich auf Rechtssätze und Trefferlisten, die Volltexte habe ich nicht gelesen.
**Alltagsfall:** Die Tochter hat die Wohnung mit Fruchtgenussrecht der Mutter übernommen; die Mutter (0 % Eigentum) kündigt wegen Eigenbedarfs. Der Mieter liest „kann er so nicht kündigen“ und bereitet nichts vor.
**Vorschlag:** „Offen: Miteigentümer brauchen meist mindestens die Hälfte (auch zusammen). Eigentümer Ihrer Wohnung, Fruchtnießer oder eine Benützungsregelung können reichen.“

### K1-9 Ersatzwohnung: Vorbehalt zählt auch, „So trägt er nicht“ zu fest
`kuendigung-eigenbedarf` „ersatz“, „ersatz-e“, „g-eltern“.
[RS0108211](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_19970717_OGH0002_0060OB00178_97P0000_001/JJR_19970717_OGH0002_0060OB00178_97P0000_001.html): Der Vermieter muss schon in der Kündigung eine Ersatzwohnung konkret anbieten „oder sich schon in der Kündigung ein solches Anbot vorbehält“. Außerdem kann ein schriftlich vereinbarter Grund (§ 30 Abs 2 Z 13) die Eltern erfassen.
**Alltagsfall:** In der Kündigung steht „Ersatz wird vorbehalten“. Die Mieterin antwortet „nein, mir bietet niemand etwas an“ → „So trägt er nicht“.
**Vorschlag:** „Steht in der Kündigung ein Ersatzangebot oder ein Vorbehalt dazu?“ und in „g-eltern“: „Trägt meist nicht, außer der Vertrag nennt den Grund schriftlich.“

### K1-10 Befristet: „jedenfalls bis sechs Monate nach dem Ende“
`miethoehe-frist` „f-bef“.
[§ 16 Abs 8 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273694/NOR40273694.html): Die Frist endet frühestens sechs Monate nach Auflösung **oder nach Umwandlung in ein unbefristetes Mietverhältnis**. [RS0134477](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_20230829_OGH0002_0050OB00211_22Y0000_001/JJR_20230829_OGH0002_0050OB00211_22Y0000_001.html): Bei unwirksamer Befristung genügt eine einseitige Anerkenntnis-Erklärung des Vermieters, um die Frist auszulösen ([RS0134476](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_20230829_OGH0002_0050OB00211_22Y0000_000/JJR_20230829_OGH0002_0050OB00211_22Y0000_000.html)).
**Alltagsfall:** Der Vertrag wurde vor einem Jahr unbefristet. Der Mieter wohnt noch dort und glaubt, die sechs Monate beginnen erst beim Auszug.
**Vorschlag:** „… und bis sechs Monate nach dem Ende **oder nachdem der Vertrag unbefristet wurde** (auch durch ein Schreiben des Vermieters).“

### K1-11 Seite Miethöhe: „bei befristeten Verträgen für zehn Jahre“
`site/miethoehe-diagramm.md`, „Zu viel bezahlt“.
§ 16 Abs 8: Die Unwirksamkeit ist binnen drei Jahren gerichtlich (bei der Gemeinde) geltend zu machen; die zehn Jahre sind nur die Verjährung. Nach Auflösung oder Umwandlung bleiben nur sechs Monate (wenn die drei Jahre um sind).
**Alltagsfall:** Vor zwei Jahren aus einer befristeten Wohnung ausgezogen, vier Jahre Vertrag. Die Seite verspricht noch acht Jahre. Die Überprüfung ist seit eineinhalb Jahren ausgeschlossen. Der Satz zu drei Jahren sagt auch nicht, dass ein Brief an den Vermieter nicht reicht.
**Vorschlag:** „Lassen Sie die Miete binnen drei Jahren ab Vertragsschluss bei Schlichtungsstelle oder Gericht prüfen. Befristet: mindestens bis sechs Monate nach Ende oder Umwandlung. Zurückfordern können Sie dann bis zu drei, bei befristeten Verträgen zehn Jahre zurück.“

### K1-12 Genossenschaft: Finanzierungsbeitrag als verbotene Ablöse
`abloese-weitere` „a“ → „u“ nein → „n-weichen“; Frage „Zahlen Sie dafür … dass Sie die Wohnung bekommen?“.
[§ 27 Abs 2 lit a MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40021888/NOR40021888.html): Beträge nach § 14 Abs 1 oder § 17 WGG fallen nicht unter die Verbote.
**Alltagsfall:** Finanzierungsbeitrag beim Einzug in eine Genossenschaftswohnung → „Verboten … zurückfordern (Bild 3)“. Die Mieterin klagt und zahlt Verfahrenskosten.
**Vorschlag:** Vorne: „Ist es der Finanzierungs- oder Grundkostenbeitrag einer gemeinnützigen Bauvereinigung?“ → „Erlaubt, soweit er dem Gesetz entspricht.“

## K2: zu weit oder ungedeckt

1. **„nein oder weiß nicht“ gegen „oder sind Sie unsicher?“** (`kuendigung-start` „ausnahme“, `befristung-endet` „ausnahme“, `befristung-frueher` „ausnahme“, „verl“). Wer unsicher ist, soll nach der Frage „ja“ sagen, der Pfeil führt „weiß nicht“ aber zu „nein“, also z. B. zu „Das ist keine Kündigung“. `kuendigung_form_wie_modell` behandelt `offen` wie `ja`. Vorschlag: Bei diesen Fragen die Pfeile „ja oder weiß nicht“ / „sicher nein“.
2. **Nach den Einwendungen kommt ein Termin.** `kuendigung-start` „einwenden“ und die Seite schweigen. [§ 571 Abs 4 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030274/NOR40030274.html): Wer ausbleibt, bekommt ein Versäumungsurteil. Vorschlag: „Danach kommt eine Ladung. Gehen Sie unbedingt hin.“
3. **„versaeumt“** nennt nur Wiedereinsetzung. Bei fehlerhafter Zustellung läuft die Frist vielleicht gar nicht (§ 17 Abs 3 ZustG). Vorschlag: „dann läuft die Frist vielleicht noch: sofort Einwendungen UND Wiedereinsetzung beantragen.“
4. **Nachzahlen** (`kuendigung-zahlen` „n-rettet“): Die Beweislast für das fehlende grobe Verschulden trifft den Mieter ([RS0069316](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_19541222_OGH0002_0010OB00953_5400000_001/JJR_19541222_OGH0002_0010OB00953_5400000_001.html)). § 33 Abs 2: Ist die Höhe strittig, muss das Gericht vor Schluss der Verhandlung beschließen. Vorschlag: „Erklären Sie dem Gericht, warum es zu spät war. Ist der Betrag strittig, verlangen Sie einen Beschluss darüber.“
5. **„Auch Mitbewohner zählen“** (`g-verhalten`): § 30 Abs 2 Z 3 sagt „soweit er es unterließ, die ihm mögliche Abhilfe zu schaffen“. Vorschlag ergänzen: „wenn Sie nichts dagegen tun, obwohl Sie könnten“.
6. **„kein festes Ende“** (`befristung-endet` „form-n“ → „e-form“): Ohne festes Ende gibt es kein „vereinbartes Ende“, vor dem man nicht kündigen könnte. Wer unbefristet mietet, kann ordentlich kündigen. Vorschlag: eigener Kasten „Ohne Ende: unbefristet, normale Kündigung.“
7. **„Wer mehrere Wohnungen vermietet, ist meist Unternehmer“** (`e-privat`): Nach 5 Ob 570/80 (und Folgejudikatur) kommt es auf eine kaufmännische Organisation an. Die oft genannte Grenze „mehr als fünf“ habe ich nicht geprüft (Vermutung). Vorschlag: „ab etwa mehreren Objekten kann das zutreffen“.
8. **Freie Miete unvollständig** (`miethoehe-hoehe` „frei“): § 16 Abs 1 Z 2 erfasst auch durch Um-, Auf-, Ein- oder Zubau nach Mai 1945 neu geschaffene Wohnungen (dann Richtwert falsch). Die 130-m²-Regel (Z 4) verlangt Neuvermietung binnen sechs Monaten. Im Kasten „h-frei“ fehlt, dass auch dort bei Befristung 25 % abgehen.
9. **Kategorie D** (`kd`, `kd-br`): Ein nicht brauchbares WC oder Wasser zählt nach § 15a Abs 2 nur, wenn der Mieter es angezeigt und der Vermieter nicht binnen drei Monaten behoben hat. „weiß nicht“ bei „brauchbar?“ führt zu 1,13 € mit „Mehr können Sie zurückverlangen“. Vorschlag: „weiß nicht“ → offen.
10. **Sperre von zehn Jahren** (`g-sperre`): gilt nur für Wohnungen, die beim Erwerb schon vermietet waren ([RS0117127](https://ogd.ris.bka.gv.at/Dokumente/Justiz/JJR_20020912_OGH0002_0060OB00009_02W0000_001/JJR_20020912_OGH0002_0060OB00009_02W0000_001.html)). Wer nach dem Kauf einzog, hat keine. Nach Erbgang trifft den Erben der Rest der Frist (6 Ob 542/91). Vorschlag: „Waren Sie beim Kauf schon Mieter?“
11. **§ 35 nach Räumungsurteil ohne Kündigung** (`r-urteil`): 1 Ob 17/98a (Volltext) behandelt einen Aufschub nach § 35 nach Versäumungsurteil wegen § 1118 und zweifelt die Anwendung nicht an. Vorschlag: „Beantragen Sie den Aufschub trotzdem beim Bezirksgericht.“
12. **Makler im Teilbereich:** Das Bestellerprinzip (§ 17a MaklerG) gilt auch außerhalb des Vollbereichs. Wer im Teilbereich landet (`abloese-erlaubt` „gilt-n“), erfährt davon nie. Vorschlag: ein Satz im Kasten „n-nicht“.
13. **Ablöse ohne Gegenleistung** (`abloese-weitere` „n-sonst“): § 27 Abs 1 Z 1 verbietet auch Leistungen „sonst ohne gleichwertige Gegenleistung“ (z. B. „Bearbeitungsgebühr“). Der Kasten nennt nur sittenwidrige Zahlungen ohne Zusammenhang.
14. **Fristenseite:** Die zehnjährige Rückforderung der Ablöse fehlt (siehe 7d).
15. **„Was bewiesen ist“ sagt zu viel.** Befristung: „Bild 3 folgt demselben Modell zum Ablauf“, `abgelaufen_wie_modell` deckt nur `endeNeu = ja` (der Ast „früher“ → „a-alt“ nicht); „Das früheste Ende in Bild 4 wird aus dem Modell berechnet“, `frueher_frist` deckt nur frühe Kündigungen und bindet den Kastentext nicht. Kündigung: `kuendigung_einwendungsfrist` prüft zwei Daten im ZPO-Modell, nicht das Bild; `eigenbedarf_wie_modell` bekommt Bedarf und Erwerb als Eingabe. Miethöhe: `richtwerte_tabelle` prüft die Modellwerte, nicht die Tabelle auf der Seite. Vorschlag: Sätze enger fassen.

## K3: kleiner

1. `abloese-diagramm.md` „Strafbar“: § 27 Abs 5 bestraft, wer Leistungen entgegennimmt oder sich versprechen lässt, nicht das bloße Verlangen.
2. `kuendigung-miete-diagramm.md` „Hilfe holen“: § 33a verständigt die Gemeinde bei Einleitung eines Räumungsverfahrens (oder Vergleich), nicht „über eine Räumung“.
3. „oder lassen Sie es am Amtstag aufschreiben“: ergänzen „nicht auf den Amtstag warten, wenn die Frist früher endet“.
4. `kuendigung-grund` „mahnung“: doppelte Verneinung („NICHT bestand: keine Mahnung …“) ist schwer zu lesen.
5. Bild 2 folgt nur dem ersten Grund. „g-kein-rueck“ sollte sagen: „Prüfen Sie jeden weiteren Grund.“
6. `befristung-frueher` „f-verl“: „wirkt spätestens zum frühesten erlaubten Termin“ ist unklar; besser „frühestens zum ersten erlaubten Termin“.
7. `MRG/Mietvertrag.lean:14` und `:63`: Zitate siehe 7e.
8. Die Titel und einige Kästen sind lang; am Handy siehe 8.

## Zu den Zweifeln des Autors (Frage 7)

**(a) § 29 Abs 2 nach schriftlicher Verlängerung:** Der Wortlaut „nach Ablauf eines Jahres der ursprünglich vereinbarten oder verlängerten Dauer“ lässt beide Lesarten zu. Ich habe in RIS (Rechtssätze zu § 29 Abs 2 und Volltextsuche) keine Entscheidung dazu gefunden; 3 Ob 67/03d zitiert nur den Text, 7 Ob 2400/96h, 8 Ob 79/22h und 6 Ob 68/24d entscheiden es nicht. „Offen“ ist richtig. „Nicht gefunden“ heißt nicht „nicht entschieden“. 8 Ob 79/22h (Volltext) trägt die übrigen Aussagen (Bindung bis zum Ende bei Unwirksamkeit, verfrühte Kündigung wirkt zum ersten Termin).

**(b) Drei oder fünf Jahre bei Gemeinnützigen:** Lit b des § 20 Abs 1 Z 1 WGG macht § 29 MRG (fünf/drei Jahre) anwendbar, lit c spricht weiter von der „Mindestbefristungsdauer von drei Jahren“ (NOR40244831, Stand 29. 12. 2026). Eine Erläuterung dazu fand ich nicht. „Offen“ ist vertretbar.

**(c) Räumungsaufschub ohne Kündigung:** Siehe K2-11. 1 Ob 17/98a behandelt ihn nach § 1118-Versäumungsurteil; 3 Ob 22/84 (nur Ausschnitt gelesen) stellte Räumungsurteile für § 575 ZPO gleich. § 35 spricht wörtlich vom „rechtskräftig gekündigten“ Mieter. Also offen, aber Antrag raten.

**(d) Rückforderung der Ablöse:** zehn Jahre ([§ 27 Abs 3 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40021888/NOR40021888.html)), ab Zahlung, nicht ab Kenntnis (RS0034454). Hemmung, solange bei Gericht oder Gemeinde ein Verfahren über die Mietzinshöhe anhängig ist (§ 27 Abs 3, Fortlaufhemmung, 4 Ob 28/23f); Unterbrechung durch Antrag analog § 1497 ABGB (5 Ob 368/97x); Verzicht erst nach Ende der Zwangslage (7 Ob 525/78). Die Frist gehört auf die Fristenseite (Alltagsfrist des Mieters). `site/fristen.md` hat § 16 Abs 8 und § 26 MRG, aber keine Zeile zu § 27. Vorschlag: `site/beitraege/fristen/MRG.md` mit Modell und `verify/beitraege/fristen/MRG.json`. Die Zeile zu § 16 Abs 8 sollte das Befristungsende schon in der Zeile nennen.

**(e) Zitate:** Beide sind auch auf `origin/main` offen (vorbestehend), kein Inhaltsfehler gefunden. Zeile 14 setzt eine Umschreibung in eckigen Klammern in das Zitat aus § 1 Abs 4; Anführungszeichen davor schließen. Zeile 63 fasst § 6 Abs 1 Z 5, Abs 2 Z 4 und Abs 3 KSchG in ein Zitat; in drei Zitate teilen (Wortlaut mit NOR40274264 verglichen).

## Sprache und Darstellung (Frage 8)

Alle 15 Bilder sind breiter als hoch. Bei Skalierung auf Handybreite ist der Text ohne Zoom kaum lesbar; das habe ich nur an den PNG-Ansichten beurteilt, die gerenderte Seite nicht. Am stärksten stört: `abloese-erlaubt` (2,07:1), `kuendigung-eigenbedarf` (1,9:1), `kuendigung-zahlen` (1,67:1), dann `befristung-frueher` (1395 px breit), `miethoehe-hoehe` (1243 px) und `kuendigung-zeit` (1163 px). Die Ketten lassen sich mit `rankdir=TB` und gestapelten Ergebniskästen schmäler machen.

## Geprüft und in Ordnung

* §§ 29, 30, 33 MRG Kerntexte; § 34 (neun Monate, nicht nach eigener Kündigung); § 35 (drei Monate, höchstens zweimal, ein Jahr); Aufschub nicht ohne laufendes Entgelt (1 Ob 17/98a).
* Vermieter kann nur gerichtlich kündigen (§ 33 Abs 1); § 16 Abs 7 (25 %) und Ausweisung bei Umwandlung; Lagezuschlag (§ 16 Abs 4).
* Richtwerttabelle: alle neun Werte stimmen mit der [Veröffentlichung der Statistik Austria zum 1. 4. 2026](https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf); ebenso 2,25 € und 1,13 €.
* § 49k Abs 4 MRG (Übergang), Drei-/Fünf-Jahres-Logik, „a-neu“/„a-alt“.
* Die Seiten erwähnen zu Recht keine Fristenhemmung im Sommer oder zu Weihnachten: § 222 ZPO gilt für die Einwendungsfrist nicht.
* § 27 Abs 2 lit b, Beweislast beim Verzicht (5 Ob 308/03k).

## Nicht geprüft

Gerenderte Website; Lean-Bau (nicht gelaufen); Präklusionsfristen beim GBV-Entgelt; Richtwertgesetz-Text selbst (nur die Veröffentlichung); die Rechtsprechung zu § 30 nur in den genannten Rechtssätzen, nicht durchgehend im Volltext.
