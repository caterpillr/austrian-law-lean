# Review Entscheidungsbäume Thema B „Kaufen und reklamieren“ (29. 12. 2026)

Unabhängiges Review von `baum-b` (Stand a62b39b93) gegen `origin/main`. Geändert wurde nur diese Datei. Nichts gebaut.
Normtexte (RIS, Fassung 29. 12. 2026) und gelesene Entscheidungen liegen unter `~/scratch/austrian-law-lean-btcat/baum/review-b/`.

**Zahlen:** K1: 10, K2: 13, K3: 9, K4: 6. **Vor dem PR sollten mindestens alle K1 behoben sein.**

## K1: falsche Aussage oder falscher Schluss

### K1-1 Gebraucht, auf ein Jahr verkürzt und repariert: Frist wird falsch gerechnet
`VGG/DiagrammMangel.lean:129-132`.
§ 10 Abs 2a VGG: nach einer Verbesserung „verlängert sich die Gewährleistungsfrist einmal um ein Jahr“, auch eine verkürzte. Das Modell weiß es (`fristMonate .ab1Oktober2026 true 1 = 24`, Beispiel in `VGG/Frist`).
(1) Mangel im 13. bis 24. Monat, verkürzt ja: „Keine Gewährleistung mehr“, ohne nach der Reparatur zu fragen. Falsch. (2) Mangel später, repariert ja: „Ja, Sie müssen beweisen“, auch wenn die Frist verkürzt nur 24 Monate hat. Falsch.
**Vorschlag:** Im Zweig „verkürzt ja“ nach der Reparatur fragen (dann „beweisen“), im Zweig „später“ zuerst nach der Verkürzung. Ein Satz gegen `fristMonate` für alle Kombinationen.

### K1-2 Häuser und Wohnungen: „Keine Gewährleistung mehr“ im dritten Jahr
`DiagrammMangel.lean:114` (Antwort „eine Sache“), `:234` (Privatkauf „zwei Jahren“).
§ 933 Abs 1 ABGB: „bei einer unbeweglichen Sache innerhalb von drei Jahren“. „Häuser und Wohnungen“ steht nur unter „Nicht im Baum“, das Bild fragt nicht danach. Wer privat ein Haus gekauft hat und im 30. Monat einen Mangel findet, liest im Bild „Keine Gewährleistung mehr“.
**Vorschlag:** „eine bewegliche Sache“; im Privatbild vorne „Haus, Wohnung oder Grund?“ → drei Jahre oder „offen, Anwalt“. Ebenso beim Händlerbild.

### K1-3 Tiere: „eigene Regeln mit sehr kurzen Fristen“
`DiagrammMangel.lean:154`.
§ 933 Abs 2 ABGB: „Bei Viehmängeln beträgt die Frist sechs Wochen.“ Das gilt nur für Viehmängel. Für Hund, Katze und alle anderen Mängel gilt die normale Frist (Abs 1, zwei Jahre). Wer dem Kasten glaubt, gibt auf.
**Vorschlag:** „Offen: Bei Tieren gilt das Verbrauchergesetz nicht, sondern das ABGB (meist 2 Jahre). Bei bestimmten Krankheiten von Nutztieren nur 6 Wochen.“

### K1-4 Rücktrittsfrist „erst später belehrt“: zu früh „zu spät“
`FAGG/DiagrammRuecktritt.lean:179`; `site/ruecktritt-diagramm.md`.
§ 11 Abs 2 Z 2 lit a FAGG: Beim Kauf beginnt die Frist mit dem Besitz an der Ware. § 12 kann sie nur verlängern. Frage „Sind mehr als 14 Tage vergangen, seit Sie die Belehrung bekommen haben?“: Belehrung per E-Mail nach der Bestellung (Tag 1), Lieferung Tag 30, heute Tag 32 → „Der Rücktritt ist zu spät“. Richtig: noch 12 Tage. Das eigene Modell rechnet `max (u+14) (b+14)` (`Ruecktrittsfrist.rechnerisch`); der Satz sieht den Fehler nicht, weil er „vorbei“ fertig aus dem Modell nimmt.
**Vorschlag:** „Sind seit der Belehrung UND (bei Waren) seit dem Erhalt mehr als 14 Tage vergangen?“

### K1-5 Unerbetener Besuch: Feiertag fehlt
`DiagrammRuecktritt.lean:92` (Frage in `empfindlich`).
§ 18 Abs 4 Z 2: „zwischen 20 und 7 Uhr beginnt oder an einem Sonn- oder Feiertag stattfindet“. Der Kasten nennt nur „nachts, am Sonntag“. Besuch am Feiertag → „Nein, kein Rücktrittsrecht“. Zu Z 3 fehlt „am selben Tag gezahlt“.
**Vorschlag:** „… nachts, am Sonn- oder Feiertag, oder haben Sie am selben Tag über 250 € bezahlt …“

### K1-6 Verlangter Reparaturbesuch (Z 1 lit b) fehlt im Bild
`DiagrammRuecktritt.lean:107-109`, `:253`.
§ 18 Abs 1 Z 1: Das Recht entfällt, wenn nach ausdrücklicher Zustimmung vollständig erbracht wurde und der Verbraucher a) den Verlust bestätigt hat „b) oder den Unternehmer ausdrücklich zu einem Besuch aufgefordert hat, um Reparaturarbeiten vornehmen zu lassen“. Das Bild verlangt immer die Bestätigung; nur die *dringende* Reparatur (Abs 2) wird extra gefragt. Nicht dringende, bestellte Reparatur, fertig, ohne Bestätigung → „Ja, Sie können ohne Grund zurücktreten“. Falsch.
`lageZu` bildet `dienstleistungReparaturbesuch ok` auf „zugestimmt und bestätigt“ ab und setzt `druck := .nein`; so wird die Lücke verdeckt und „zu jeder Ausnahme dasselbe“ stimmt nicht.
**Vorschlag:** Eigene Frage („Sie haben den Betrieb für eine Reparatur ins Haus gerufen, er ist mit Ihrer Zustimmung fertig geworden?“), ohne Druckfrage; `lageZu` anpassen.

### K1-7 Haustürkauf mit sperriger Ware: „Sie zahlen die Rücksendung“
`DiagrammRuecktritt.lean:210-225` (drittes Bild).
§ 15 Abs 3 FAGG: außerhalb von Geschäftsräumen, Ware in die Wohnung geliefert, nicht postüblich → „hat der Unternehmer die Ware auf eigene Kosten abzuholen“. Das Modell hat `abholpflicht`, der Baum benützt es nicht; auch die Seite schweigt. Wer die Matratze selbst verschickt, zahlt ohne Grund.
**Vorschlag:** Frage vor „frei“: „An der Haustür gekauft, gleich ins Haus geliefert und zu groß für die Post?“ → „Er muss sie auf seine Kosten abholen.“

### K1-8 „Versteigerung“ erfasst auch Online-Auktionen
`DiagrammRuecktritt.lean:103`.
§ 18 Abs 3 meint die öffentliche Versteigerung (§ 3 Z 8 FAGG: Bieter „persönlich anwesend … oder … diese Möglichkeit gewährt“). ErwG 24 RL 2011/83: „Die Verwendung von Online-Plattformen, die … zu Versteigerungszwecken zur Verfügung stehen, sollte nicht als öffentliche Versteigerung … gelten.“ Wer beim Händler auf eBay ersteigert, liest „Nein“.
**Vorschlag:** „öffentliche Versteigerung vor Ort (nicht eBay und Ähnliches)“.

### K1-9 Download/App nicht geliefert: „Ja, zurücktreten“ ohne Fälligkeit
`KSchG/DiagrammLieferung.lean:85-87`.
§ 7d Abs 1 KSchG: „trotz Fälligkeit nicht bereitgestellt“. Der digitale Zweig fragt nicht nach der Fälligkeit. Vorbestelltes Spiel, noch nicht erschienen, schon „aufgefordert“ → „Ja, Sie können zurücktreten“. Auch „unverzüglich“ (oder die ausdrücklich vereinbarte Nachfrist) fehlt in der Frage: wer eine Stunde nach der Aufforderung nichts hat, sagt „ja“. `lieferung_digital_wie_modell` prüft nur zwei Beispiele mit `faellig = true`.
**Vorschlag:** Zuerst „Sollte sie schon da sein?“, dann „… und kam auch danach nicht sofort (oder in der vereinbarten Frist)?“.

### K1-10 „Gilt nicht im Geschäft“ auch nach Ansprechen auf der Straße
`DiagrammRuecktritt.lean:127-138`.
§ 3 Z 1 FAGG: außerhalb geschlossen ist auch ein Vertrag, für den außerhalb ein Angebot gemacht wurde (lit b) oder „der in den Geschäftsräumen … geschlossen wird, unmittelbar nachdem der Verbraucher an einem anderen Ort … persönlich und individuell angesprochen wurde“ (lit c); § 3 Abs 2 KSchG für Werbefahrten ins Geschäft. Antwort „Geschäft oder Messe“ → „Dieses Rücktrittsrecht gilt nicht im Geschäft“.
**Vorschlag:** Antwort „im Geschäft, ich kam von selbst“ und „draußen angesprochen oder angeboten, dann im Geschäft“ → Weg „Haustür“. Im Kasten § 3 Werbefahrt nennen.

## K2: zu weit oder ungedeckt

### K2-1 Nach Reparaturversuch „keine Gewährleistung mehr“ / „meist verjährt“ (Zweifel a)
`DiagrammMangel.lean:118-133, 160` und Privatbild.
OGH 8 Ob 84/25y (12. 8. 2025, Werkvertrag, Volltext): Nach Verbesserungszusage oder -versuch „beginnt [die neue Gewährleistungsfrist] dann erst mit der Vollendung der Verbesserung“; ebenso RS0018921, RS0018762 [T1], 4 Ob 181/23f Rz 18. Ergangen zum ABGB; ob es neben § 10 Abs 2a VGG gilt, ist damit nicht entschieden (nicht gefunden). Der Baum sagt ohne Vorbehalt „vorbei“.
**Vorschlag:** In „vorbei“ und „verjährt“: „Hat der Verkäufer repariert oder das versprochen, kann die Frist neu laufen. Fragen Sie sofort.“ Auch in „Spannungen“/„Zweifel“ vermerken. Die Hemmung selbst muss nicht als Frage ins Bild.

### K2-2 „Vor dem Liefertermin ist es umstritten“ (Zweifel c)
`DiagrammLieferung.lean:97`, Modulkopf.
Nicht belegt. § 7c Abs 2 Satz 3 nennt keine Fälligkeit („auch berechtigt, wenn der Unternehmer erklärt hat … dass er die Leistung nicht erbringen wird“). Schon zum ABGB: RS0024465, 3 Ob 382/59 (Volltext): „Weigert sich der Schuldner aber ernstlich, wenn auch vor Fälligkeit, … so kann der Gläubiger zurücktreten, ohne daß es der Gewährung einer Nachfrist bedarf.“ Art 18 Abs 2 RL 2011/83 nennt die Weigerung als Fall ohne Nachfrist.
**Vorschlag:** „Ja, bei ernster und eindeutiger Absage“ (mit dieser Bedingung in der Frage); die Lesart `nurBeiFaelligkeit` mit RS0024465 im Modul vermerken.

### K2-3 § 7b „er bot keine an“ ist kein offener Fall (Zweifel d)
`DiagrammLieferung.lean:155`.
Art 20 RL 2011/83: Das Risiko geht mit der Übergabe an den Beförderer über, „wenn der Beförderer vom Verbraucher … beauftragt wurde und diese Option nicht vom Unternehmer angeboten wurde“. Wer selbst einen Dienst wählt, ohne dass etwas angeboten wurde, fällt darunter. Das stützt die wörtliche Lesart des § 7b Satz 2. „Offen: Der Gesetzestext ist hier unklar“ lässt Leser glauben, der Händler hafte vielleicht.
**Vorschlag:** wie „ich, ohne seine Vorschläge“; Art 20 in `KSchG/Verzug` „Spannungen“ nachtragen.

### K2-4 „Wohnung oder Haus“ wirft zu viele aus dem Gesetz
`DiagrammRuecktritt.lean:116`.
§ 1 Abs 2 Z 6, 7 nehmen nur Rechte an Liegenschaften, neue Gebäude, erhebliche Umbauten und Wohnraummiete aus. Dachreparatur, Fenster, Photovoltaik, Maler an der Haustür fallen unter das FAGG; wer „Haus“ liest, sagt ja. Ebenso „Reise“ (Hotelbuchung ist nicht § 1, sondern § 18 Z 10).
**Vorschlag:** „Haus oder Wohnung kaufen oder mieten, Neubau oder großer Umbau, Pauschalreise, …“ und im Kasten „erklären Sie vorsorglich den Rücktritt“.

### K2-5 Abo, Streaming, Cloud sind oft digitale Dienstleistungen
`DiagrammRuecktritt.lean:99-112`.
§ 18 Abs 1 Z 11 gilt nur für digitale *Inhalte*. Für digitale Dienstleistungen (§ 3 Z 6 FAGG) entfällt das Recht erst bei vollständiger Erbringung (Z 1). Die Antwort „Download, Stream“ führt ein laufendes Abo nach dem Start zu „Nein“.
**Vorschlag:** Antwort „einmaliger Download oder Stream“; Abo und Cloud → „Dienstleistung“ oder „offen, erklären Sie vorsorglich den Rücktritt“.

### K2-6 Alkohol: Marktschwankung fehlt
`DiagrammRuecktritt.lean:103`. Z 7 verlangt auch, dass der Wert „von Schwankungen auf dem Markt abhängt“. „Alkohol erst in 30 Tagen“ sagt zu oft Nein. **Vorschlag:** „Wein auf Vorbestellung mit schwankendem Marktwert, Lieferung frühestens nach 30 Tagen“.

### K2-7 Privatkauf: „Preis mindern oder Geld zurück“ ohne Kleinigkeit
`DiagrammMangel.lean:247-248`. § 932 Abs 4: Auflösung nur, „sofern es sich nicht um einen geringfügigen Mangel handelt“. **Vorschlag:** „… Preis mindern; Geld zurück nur, wenn es keine Kleinigkeit ist.“

### K2-8 Privatkauf: Verzicht und Zusage zu eng (Zweifel b)
`DiagrammMangel.lean:225-232, 243`.
4 Ob 181/23f Rz 6 (Volltext): Ein umfassender Verzicht erfasst „nicht hingegen arglistig verschwiegene Mängel ( RS0018564 [T2]), massive Sachmängel …, welche die Sache von vornherein völlig unbrauchbar machen … oder das Fehlen ausdrücklich oder schlüssig zugesicherter Eigenschaften“; Verzichte sind im Zweifel eng auszulegen. Zweifel (b) ist damit beantwortet: Arglist wirkt auch gegen § 929. Das Bild fragt „zugesagt“ (nicht: als selbstverständlich vereinbart) und kennt völlig unbrauchbare Sachen nicht; „Keine Gewährleistung“ kommt zu früh. Nach „Offen: Der Ausschluss wirkt vielleicht nicht“ wird außerdem die Frist nicht mehr geprüft: auch ein Mangel nach fünf Jahren endet dort.
**Vorschlag:** Frage ergänzen („ausdrücklich oder klar stillschweigend zugesagt, arglistig verschwiegen, oder völlig unbrauchbar?“); bei „ja“ in die Fristfragen weiterführen; Modul-Zweifel berichtigen.

### K2-9 Geld zurück: Zurückbehalten fehlt
`DiagrammRuecktritt.lean:222-225`, Seite „Geld zurück“. § 14 Abs 3: Der Unternehmer darf die Zahlung beim Warenkauf verweigern, bis er Ware oder Versandnachweis hat (außer er holt ab). Nur der Kasten „zahlen“ sagt das; „gratis“, „gratis-wert“, „zahlen-wert“ und die Seite versprechen „Geld binnen 14 Tagen“. **Vorschlag:** überall „er darf warten, bis er die Ware oder den Versandbeleg hat“.

### K2-10 „Ware: ab Erhalt“ bei mehreren Lieferungen
`DiagrammRuecktritt.lean:177`. § 11 Abs 2 Z 2 lit b, c: ab der letzten Ware oder Teilsendung. „Nicht im Baum“ nennt es, das Bild sagt aber „zu spät“. **Vorschlag:** „Ware: ab Erhalt (mehrere Pakete: ab dem letzten; Liefer-Abo: ab dem ersten).“

### K2-11 „Was bewiesen ist“ und Befunde sagen mehr als die Sätze (Aufgabe 5)
* `mangel-diagramm.md:37` „Für jede Übergabe und jedes Datum … sagt das erste Bild dasselbe“: `mangel_beweis_wie_modell` gilt nur ohne Verkürzung, Reparatur und Verjährung (dort sitzt K1-1).
* „das dritte mit den Modellen … zur Verjährung“: kein Satz vergleicht das Privatbild mit der Verjährung; `privat_frist_und_behelf` spricht nur über das Modell, nicht über den Baum. `privat_verzicht_wie_modell` sind Beispiele; der Zweig „Zusage“ wird nicht mit `anspruch929` verglichen.
* `mangel_gegenstand_wie_modell`: Die ersten drei Teile (Ware, digital, Tier) werten den Baum gar nicht aus. `mangel_verjaehrung_grenze` auch nicht.
* `ruecktritt_frist_wie_modell` und `ruecktritt_kosten_wie_modell` stecken die Antwort des Modells als Eingabe hinein und prüfen nur die Verzweigung; über die Fragetexte, den Fristbeginn und die Fälle der Belehrung sagen sie nichts (K1-4).
* `lieferung_ruecktritt_wie_modell`: `nachfrist` ist das Modellergebnis selbst; der Satz ist fast die Definition.
**Vorschlag:** Seiten und Befunde auf das Gezeigte kürzen („bei gegebenen Antworten“).

### K2-12 § 18 Abs 4: Beim Ausflug braucht es kein „unerbeten“
`FAGG/Verbraucherkauf.lean:157-158`, `DiagrammRuecktritt.lean:92`. Die Wendung ist „eines unerbetenen Besuchs … in der Wohnung … oder auf einem Ausflug“; das Unionsrecht (Art 16 Abs 2 RL 2011/83 idF RL 2019/2161, aus dem Gedächtnis, nicht geprüft) stellt Ausflüge gesondert. `unterDruck` verlangt auch beim Ausflug `unerbeten`. **Vorschlag:** prüfen; sonst als Lesart benennen.

### K2-13 § 1 FAGG: Finanzdienste nach § 1a
`FAGG/Geltungsbereich.lean:57, 100`. Z 5 nimmt Finanzdienstleistungen nur aus, „soweit sie nicht unter § 1a fallen“. Das Modell sagt immer „nicht“, und „Nicht modelliert“ nennt § 1a nicht. **Vorschlag:** `.offen` oder eigener Ausgang, mindestens benennen.

## K3: Lücke

1. **Klagefrist fehlt in den Ja-Kästen** (`DiagrammMangel.lean:157-158, 247-248`, Bild 2): „Schreiben Sie ihm sofort“ wahrt keine Frist. „Klagen spätestens 2 Jahre + 3 Monate nach Übergabe; Schreiben allein reicht nicht.“
2. **Fristfrage ohne Beginn** (`:119`, `:236`): „Ist Ihre Frist schon mehr als drei Monate abgelaufen?“ Besser „Ist die Übergabe länger als 2 Jahre und 3 Monate her?“ (verkürzt 1 Jahr 3 Monate, nach Reparatur 3 Jahre 3 Monate).
3. **Rechtsmängel** (gestohlen, verpfändet) laufen anders (§ 28 Abs 2 VGG, § 933 Abs 1 Satz 2, Abs 3 ABGB), der Baum sagt „vorbei“ nach zwei Jahren. Unter „Nicht im Baum“ und im Kasten nennen.
4. **„Gekauft wie besichtigt“** (RS0018555): Verzicht auf alles bei ordentlicher Besichtigung Erkennbare; die Frage nennt nur „ohne Gewähr“, und wer die Klausel nur im Inserat gelesen hat, sagt „ich habe nicht verzichtet“. Frage: „Wurde vereinbart …?“
5. **Fernabsatz braucht ein organisiertes System** (§ 3 Z 2 FAGG). Einzelbestellung per E-Mail beim Handwerker: Baum sagt „Gesetz gilt“.
6. **Beide Abhilfen unmöglich:** „Kann der Händler nur eines von beiden?“ → „nein“ führt zu „Sie wählen Reparatur oder Austausch“. Antwort „geht beides nicht“ fehlt.
7. **Digital: sofortiger Rücktritt** (§ 7d Abs 1 letzter Satz mit § 7c Abs 2, Absage oder Fixtermin) wird nicht gefragt.
8. **Zu kurze Nachfrist** ist nicht wirkungslos, sondern läuft als angemessene (RS0018439). Gehört in „nachfrist-offen“.
9. **Fristenübersicht (Zweifel f):** Die Rücktrittsfrist, Gewährleistung und § 933 stehen in `site/fristen.md`. Nicht gefunden habe ich: Ware binnen 14 Tagen zurückschicken (§ 15 Abs 1) und Lieferung binnen 30 Tagen (§ 7a). Die erste ist eine Frist für Privatpersonen und gehört als Beitrag FAGG dazu; die Begründung im Bericht („keine neue Frist“) stimmt insofern nicht.

## K4: Text

1. `DiagrammLieferung.lean:93` „Zwischen Privaten und Unternehmen gelten andere Regeln“ sagt das Gegenteil. „Unter Privaten oder unter Unternehmen …“.
2. `DiagrammRuecktritt.lean` Kasten „bagatelle“: „Fern- und Auswärtsgesetz“ → „Fern- und Auswärtsgeschäfte-Gesetz“ oder „Dieses Gesetz“; „§ 3 Konsumentenschutz“ (kein Paragraf in Kästen).
3. Kästen „vermutet“/„p-vermutet“: Die Vermutung gilt nicht, wenn sie zur Art der Sache oder des Mangels nicht passt (§ 11 Abs 1 Satz 2 VGG, § 924 Satz 3 ABGB). „Meist“ ergänzen.
4. `DiagrammMangel.lean:131` „schon einmal repariert“: vom Händler wegen des Mangels (§ 10 Abs 2a mit § 12 Abs 2), nicht selbst bezahlt, nicht Austausch.
5. `DiagrammLieferung.lean:77`: Läuft die Nachfrist noch, führt „nein“ zu „Setzen Sie eine Nachfrist“. „Läuft sie noch, warten Sie das Ende ab.“
6. Bild `kaufen-maengel` ist sehr breit (rund 1500 Pixel); am Telefon schwer lesbar. Die drei gleichen Fragen „Frist abgelaufen?“ ließen sich mit K3-2 zusammenlegen.

## Zu den Zweifeln des Autors

(a) K2-1 (die Hemmung selbst darf fehlen, der Reparaturfall nicht) · (b) K2-8 · (c) K2-2 · (d) K2-3 · (e) Die Annahme `nichtFristgerecht = faellig` ist in Ordnung: Das Bild fragt den Fixtermin erst nach der Fälligkeit. · (f) K3-9.

## Geprüft und richtig gefunden

* § 18 Abs 1 Z 1 bis 11 und Abs 2, 3 im Modell `ausnahmeGreift` Ziffer für Ziffer (Bedingungen als zusammengefasste Eingaben); Abs 4 nimmt genau Z 1 lit a, Z 2, 3, 5 zurück, 250 € beidseitig richtig.
* § 1 FAGG Abs 1, Abs 2 Z 1 bis 14 (Liste) und Abs 3; 50-Euro-Grenze nur außerhalb von Geschäftsräumen.
* §§ 11 bis 13: 14 Tage, zwölf Monate, Absenden genügt. §§ 14, 15: 14 Tage, Mehrkosten Versand, Wertverlust nur mit Belehrung. Online-Widerrufsfunktion ab 1. 10. 2026 (§ 20 Abs 5, laut Modulzitat).
* §§ 7a, 7c KSchG im ersten Lieferbild (außer K1-9, K2-2); § 7b für Händler, Auswahl genützt, Vorschlag nicht genützt, Nachbar.
* §§ 10 Abs 4, 11, 12, 28, 29 VGG: 12/24 Monate, Kfz-Regel, 2022-Stichtag, Rangfolge, Geringfügigkeit; §§ 924, 928, 932 ABGB im Grundfall.
* Die übrigen Bilder sind als PNG lesbar.

## Rechtsprechung

Im Volltext gelesen: 4 Ob 181/23f, 8 Ob 84/25y (einschlägige Absätze), 3 Ob 382/59. Als Rechtssatz gelesen: RS0018564, RS0018555, RS0018557, RS0018921, RS0018762, RS0024465, RS0018439. RL 2011/83 (Art 18, 20, ErwG 24) in der Stammfassung.
Nichts gefunden (Justiz, Rechtssätze): „Viehmängel Hund“, „ABGB §933 Hund“; „KSchG §7c“ (Entscheidungstexte, 0, bei Norm-Suche ohnehin lückenhaft).

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; ob die Sätze durchgehen, nehme ich aus dem Bericht.
* EuGH-Rechtsprechung nicht abgefragt (auch nicht zu digitalen Inhalten, K2-5, und zum Fernabsatzsystem); RL 2019/2161 nicht geholt.
* §§ 1a, 8, 13a, 18a bis 20 FAGG, §§ 13 bis 16, 24 bis 26 VGG, § 933a ABGB nicht neu geholt (§ 13 VGG nur gelesen, nicht gegen Kästen zu § 14/15). Herstellerreparatur (§§ 9a ff KSchG) nur am Modellkopf.
* Stellenschlüssel und `stand/` nicht geprüft; Verwender der geänderten FAGG-Definitionen nur per grep (außerhalb keine Verwender der geänderten Konstruktoren gefunden).
* Seiten nicht im Browser.
