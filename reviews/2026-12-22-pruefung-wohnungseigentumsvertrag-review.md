# Review: Prüfung 13 Wohnungseigentumsvertrag (Branch weg-vertrag, 5726bb51, Basis f04644fd)

Gelesen: die beiden neuen Module, Diff, Bericht des Autors, Seite, Schnappschuss; am RIS WEG §§ 2, 5, 16, 17, 19, 21, 28, 32, 38, BO für Wien §§ 7a, 60, 62, 62a, 119 (auch Fassung 9. 11. 2026), 129, LGBl. für Wien Nr. 40/2026; im Volltext VwGH Ra 2025/05/0007 und Ra 2025/05/0173, OGH 5 Ob 15/24b, 5 Ob 2/25t, 5 Ob 25/24y, 5 Ob 24/08b, 3 Ob 201/15b (Kernstellen), RS0013769. Nicht gebaut.

`A` = AustrianLawLean/Pruefungen/Wohnungseigentumsvertrag.lean, `K` = AustrianLawLean/WrBO/KurzfristigeVermietung.lean.

## Befunde

### Klasse 1: falsches Recht

1. **§ 21 Abs 2, „frühestes Ende durch ordentliche Kündigung“** (A `fruehestesEnde`, `verwaltungBericht`, Satz `fruehestes_ende`; Schnappschuss Muster; Bericht „Lesarten“). Das Muster ist auf genau 36 Monate befristet. Dann gibt es **keine** ordentliche Kündigung: Abs 1 gilt nur für unbestimmte, Abs 2 nur für „mehr als dreijährige“ Zeit. Der Vertrag endet durch Zeitablauf (31. 12. 2029). Die Ausgabe nennt trotzdem eine Kündigung zum 31. 12. 2029 „oder 31. 12. 2030“, das zweite Datum liegt nach Vertragsende. Die Funktion verwirft die Dauer (`.bestimmt b _`); auch bei 37 Monaten (Ende 31. 1. 2030) käme 2030 nach dem Ende heraus. `Verwaltervertrag.ordentlicheKuendigung` antwortet für bis 36 Monate `.nichtGeregelt`: zwei Stellen, zwei Antworten.
   Vorschlag: Fallunterscheidung nach Dauer. Bis 36 Monate: „keine ordentliche Kündigung; der Vertrag endet am …; bei stillschweigender Verlängerung unbestimmte Zeit (Abs 6), sonst braucht es eine neue Bestellung“. Darüber: Datum nur, wenn es vor dem Vertragsende liegt. Satz und Berichtstext anpassen.

2. **§ 5 Abs 2, Stellplätze** (A `ueberzaehlig`, `stellplatzZulaessig`). Jeder Eigentümer wird einzeln gegen den ganzen Überhang geprüft. Gegenbeispiel von Hand: `mitStellplaetzen "Anna Muster" "Ben Beispiel" "Muster-Bauträger GmbH"` (4 Bedarfsobjekte, 5 Plätze, 1 überzählig). Anna und Ben haben je 2 Plätze, beide bestehen (`bereits + 1 − 1 = 1 ≤ 1`), `pruefe` liefert `[]`. Zwei Mehrplätze bei einem überzähligen Platz heißt, dass für Clara Probe keiner bleibt. Die Einschränkung steht im Docstring von `darfAbstellplatzErwerben`, hier wird aber „kein Mangel“ ausgegeben.
   Vorschlag: Summe der Mehrplätze aller Nicht-Hauptverantwortlichen ≤ überzählige Plätze; Gegenbeispiel mit zwei Eigentümern.

3. **§ 16 Abs 2, Schriftform** (A `zustimmungAller`, `mangelText .zustimmungFehlt`, `vermietungBericht`, `gegenbeispiel_nicht_schriftlich`). § 16 Abs 2 verlangt keine Schriftform für die Zustimmung. Der Prüfer meldet bei `schriftlich := false` „Die Klausel trägt nicht die schriftliche Zustimmung aller“ unter § 16 Abs 2, und der Bericht sagt „Zustimmung aller: nein“. Richtig: Der Vertrag begründet so kein Wohnungseigentum (§ 3, schon gemeldet); ob formlos zugestimmt wurde, ist offen. Schriftform nur dort verlangen, wo der Text sie verlangt (§§ 3, 17, 32; BO § 129 Abs 1a).

4. **§§ 19, 28, „Die Verwaltung ist nicht von allen Miteigentümern bestellt“ als Mangel** (A `verwalterMaengel`, `mangelText`). Das Gesetz verlangt das nicht: Die Eigentümergemeinschaft bestellt (§ 19), und die Bestellung ist ordentliche Verwaltung, also Mehrheitssache (§ 28 Abs 1 Z 5). RS0013769 sagt nur, dass es „auch“ vertraglich durch alle geht. Richtig: „Im Vertrag nicht von allen bestellt; ob eine Bestellung durch Mehrheitsbeschluss oder durch den (damaligen) Alleineigentümer vorliegt, prüft das Muster nicht.“ Als Hinweis führen und § 28 nennen.

5. **Überbindung** (A `vermietungBericht`, Feld `VermietungsKlausel.ueberbindung`). Der Docstring sagt „ist … zu überbinden“ (eine Pflicht), der Bericht „Rechtsnachfolger gebunden: ja, weil überbunden“. Eine Überbindungsklausel bindet den Nachfolger noch nicht. Gebunden ist er nach 5 Ob 15/24b, wenn ihm die Zustimmung in seinem Erwerbsvertrag überbunden **wurde**; 5 Ob 25/24y verneint die Bindung, weil das im Folgevertrag nicht geschah. Die Zeile steht außerdem auch dann auf „ja“, wenn die Zustimmung selbst „nein“ ist.
   Richtig: „Die Klausel verpflichtet zur Überbindung; gebunden ist, wem tatsächlich überbunden wurde.“

6. **§ 16 Abs 7, Erhaltung** (A `mangelText .erhaltungFehlt`). „Die Erhaltung der Anlage ist nicht geregelt … § 16 regelt das nicht ausdrücklich“: Abs 7 verpflichtet den Wohnungseigentümer, das Objekt „und die dafür bestimmten Einrichtungen … auf seine Kosten so zu warten und in Stand zu halten“, dass anderen kein Nachteil erwächst. Ein Balkonkraftwerk oder Klimagerät für die eigene Wohnung liegt nahe darunter. Richtig: Hinweis mit Verweis auf Abs 7 und Abs 6; offen ist höchstens die Zuordnung bei Montage an allgemeinen Teilen.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

7. **„Mangel“ ohne Rechtsmangel** (A `Mangel`, `pruefe`). Vorschlag: eigener Typ `Hinweis`, eigene Überschrift, eigene Zählung.
   - `erhaltungFehlt`, `rueckbauFehlt`: Gestaltung (Erhaltung siehe Befund 6).
   - `mehrkostenFehlt`: § 16 Abs 6 regelt es schon.
   - `klimaOhneMassstab`: Der eigene Text sagt „nicht unwirksam“.
   - `rechtsnachfolger`: Gestaltung.
   - `balkonUeberGrenze`: Alle können vorweg auch mehr als 800 W zustimmen; es entfallen nur Fiktion und Einordnung als Kleinsterzeugung. Die Zustimmungsprivilegierung nach § 16 Abs 2 Z 2 (PV an Balkon oder Terrasse) bleibt.
   - `verwalterLaufzeit`: Eine Befristung über drei Jahre ist zulässig, § 21 Abs 2 gibt danach nur ein Kündigungsrecht (beiden Seiten). Der Text „ohne ordentliche Kündigung bestellt“ behauptet etwas, wofür es kein Feld gibt.
   - Außerdem erzeugt eine fehlende Unterschrift sechs bis sieben „Mängel“ aus einer Ursache.

8. **Gerichtliche Ersetzung der Zustimmung fehlt** (Fragen `airbnb_eigentumswohnung`, Seite, Berichtsabschnitte A, C, D). „dafür müssen alle anderen Wohnungseigentümer zustimmen“ ohne den Satz, dass das Gericht eine Zustimmung ersetzen kann (§ 16 Abs 2, § 52 Abs 1 Z 2); 5 Ob 2/25t betraf gerade so einen Antrag. Beim Klimagerät sagt D nur „keine Erleichterung und keine Zustimmungsfiktion“, obwohl 5 Ob 24/08b ein wichtiges Interesse grundsätzlich bejaht hat. Bei Widmungsänderung fehlt „grundsätzlich“.

9. **Frage `airbnb_eigentumswohnung`, Ausnahmebewilligung.** „Darüber hinaus braucht es eine Ausnahmebewilligung …“ verschweigt, dass es sie in Wohnzone, Kleingartenfläche, bei Wohnbaufördermitteln für die Errichtung sowie ohne Wohnmehrheit und 50-%-Grenze nicht gibt. Nach „in der Wohnzone ist das offen“ liest man, dort sei sie möglich. Ergänzen: Z 1 bis 4, höchstens fünf Jahre; ab 2027 Registrierung.

10. **Schweigen des Textes, § 119 Abs 2a lit a und § 7a Abs 5** (K `erlaubnis`, A `mangelText .bauordnungVerbietet`). Wer lit b verfehlt, gilt als über lit a **und** b hinaus. Bei nicht gewerblicher Vermietung (etwa zweite Wohnung, 30 Tage) ist lit a offen; in der Wohnzone kommt dann „nicht erlaubt“. Die Lesart steht nur im Modulkopf, nicht in Bericht oder Seite. Auch die Ausnahmen von der Wohnzone (§ 7a Abs 5) fehlen dort. Vorschlag: Vorbehalt in den Rechtsfolgetext.

11. **Kurzzeitvermietung: Registrierung fehlt in der Ausgabe** (A `vermietungBericht`, Seite). Das WKVRG (LGBl. 40/2026 Art II) gilt ab 1. 1. 2027, das Muster beginnt 2027. Es steht nur unter „Nicht modelliert“. Ein Satz in „Bleibt nötig“ reicht.

12. **Überbindung und § 38 nur teilweise** (A). Die Rechtsnachfolge wird nur für die Vermietung gefragt, obwohl sie für Antenne, Balkonkraftwerk und Klimagerät genauso offen ist. Vorweg-Zustimmungen werden nie an § 38 Abs 1 gemessen, obwohl 5 Ob 15/24b Rz 26/27 ihn für anwendbar hält und auf „zugunsten aller und unterschiedslos“ abstellt; der Bauträger behält hier eine Wohnung. Mindestens in den Bericht und in die Klauseln aufnehmen.

### Klasse 3: schwacher Satz oder Test

13. **Satz `airbnb_eigentumswohnung`:** Das erste Konjunkt setzt `beeintraechtigungMoeglich := .ja` selbst und beweist „nicht entbehrlich“ nur aus der eigenen Eingabe; OGH 5 Ob 2/25t kommt nicht vor.
14. **Toter Zweig** (A `klimaBericht`): `immission := {}` ist immer `.immissionOffen`, „entschieden“ ist unerreichbar, `anspruchBeiImmission` nur Zierde. Fest hinschreiben oder die Wertungen als Felder führen.

### Klasse 4: Prosa

15. **Fester Text in A:** „genügt auch nicht für den Antrag nach § 129 Abs 1a … dafür braucht es eine neue schriftliche Zustimmung“ erscheint auch beim Muster (lit b, kein Antrag nötig) und beim Entwurf (Antrag unmöglich). Vom Ergebnis von `erlaubnis` abhängig machen; `genuegtDemAntrag` wird im Bericht nicht benutzt.
16. **Antenne ohne Klausel:** `antenneOhneKlausel` setzt „Beeinträchtigung möglich“ fest auf ja, die Ausgabe sagt „Zustimmung aller nötig“ ohne diese Annahme. Zu § 62a fehlt, dass Antennen in Schutzzonen und Bausperrgebieten nicht frei sind (Z 24).
17. **Verständlichkeit:** „lit b“, „Lesart Ende nach drei Jahren“, „Kleinsterzeugung“ sind für Käufer unklar.

## Die Fragen einzeln

### 1. Bauordnung

| Merkmal | Text | Modell | Ergebnis |
|---|---|---|---|
| Tage | „90 Tage pro Kalenderjahr nicht überschreitende“ | ≤ 90, `tageImJahr` | richtig |
| Ortstaxe | Verpflichtung zur Entrichtung | `some true`, sonst nicht entschieden | richtig |
| „vorübergehende kurzfristige“ | Teil von lit b | nicht erfragt | Lücke, gering |
| Wohnsitz | „nicht dauerhaft aufgibt“ | `wohnsitzBleibt` | richtig |
| andere Wohnung | „nicht bereits eine andere Wohnung in Wien“ | `andereWohnungInWien` | richtig |
| Wohnzone | § 7a Abs 3 nennt nur die gewerbliche Nutzung; § 129 Z 1 | lit b: offen; darüber: keine Ausnahme | richtig; Abs 5 fehlt (Bef. 10) |
| Kleingarten | Z 1, drei Flächenarten | ein Feld | richtig |
| Förderung | Z 2 „für die Errichtung“ | so | richtig (Ro 2024/05/0009: Sockelsanierung zählt nicht) |
| Mehrheit | Z 3 „Mehrzahl der Wohnungen“ | strikt mehr als die Hälfte | richtig |
| Einheiten | Z 4 „nicht mehr als 50 vH“ | ≤ | richtig |
| Befristung | höchstens fünf Jahre | ≤ 60 Monate | richtig, im Prüfer unbenutzt |
| Inkrafttreten | LGBl. 40/2026, kundgemacht 9. 11. 2026, Art I ab dem Folgetag | 10. 11. 2026 | richtig |
| Übergang | Art IV: nur bis 10. 10. 2026 anhängige Verfahren alt | so beschrieben | richtig; bestehende Vermietungen haben keinen Bestandsschutz, die neue lit b gilt auch für sie. Das sollte auf der Seite stehen. |

„Nicht erlaubt“ bei Schweigen: nur im Fall lit a (Befund 10).

### 2. VwGH Ra 2025/05/0007
Trägt die allgemeine Aussage. Rz 25 und RS L10: Die in einem Wohnungseigentumsvertrag enthaltene Zustimmung zur Kurzzeitvermietung ist keine Zustimmung iSd § 129 Abs 1a. Gründe: Sie muss sich auf ein konkretes Vorhaben (bestimmte Wohnung) beziehen (Rz 20), „liquid“ sein (Rz 18), und die Behörde soll nicht Vertragsinhalt, Aktualität und Rechtsnachfolge prüfen müssen (Rz 21); Z 3 und 4 verlangen Abstimmung (Rz 22 f). Anlassfall war eine pauschale Klausel (Vertrag 2019). Fortgeführt in Ra 2025/05/0173 (dort gelesen), das auch Ro 2024/05/0011 und Ra 2025/05/0189 nennt. Ob eine sehr konkrete Klausel im Vertrag genügen könnte, ist nicht ausdrücklich entschieden; Rz 21 spricht dagegen. Die Seite darf das so sagen.

### 3. Entscheidungen
- **5 Ob 15/24b:** trägt Vorweg-Zustimmung, Einzelfall der Bestimmtheit (Rz 18), Bindung bei Überbindung (Rz 23). Es ist eine Zurückweisung der Revision. Unerwähnt: Rz 17 (ohne ausdrückliche Grenzen ergänzende Auslegung nach § 16 Abs 2, also keine Blankozustimmung) und Rz 26/27 (§ 38).
- **5 Ob 2/25t:** Zitat stimmt („grundsätzlich“). Entschieden wurde eine Verfahrensfrage; der Satz ist die bekräftigte ständige Rechtsprechung.
- **5 Ob 24/08b:** trägt „wichtiges Interesse möglich, Abwägung gegen Alternative (Garten)“; die Schwelle ist hoch („fast an eine Notwendigkeit“).
- **5 Ob 25/24y:** Zustimmung im Kaufvertrag war rein obligatorisch und nicht überbunden. Zum Änderungsrecht **im Wohnungseigentumsvertrag** ist nur die Lehre referiert. „lässt es offen“ passt dafür.
- **3 Ob 201/15b:** trägt § 364 bei Störung aus der Ausübung eines ausschließlichen Benützungsrechts. Bei Störung aus allgemein benützten Teilen gilt das Außerstreitverfahren; ein Gerät an der Fassade ist ein Randfall.
- **RS0013769:** Zitat stimmt; „auch“ (Befund 4). Ausgangsentscheidung zur alten Rechtslage, im Kopf von Verwaltervertrag vermerkt.
- **RS0123757:** trägt das Zitierte (Ersichtlichmachung).

### 4. § 21 WEG
- Abs 1: unbestimmt, drei Monate zum Ende jeder Abrechnungsperiode, beide Seiten. Abs 2: befristet **über** drei Jahre, nach drei Jahren ebenso ohne Gründe. Abs 3: wichtiger Grund (Gemeinschaft) bzw. grobe Pflichtverletzung (Gericht). Abs 4: Löschung im Grundbuch, für die Seite ohne Bedeutung. Abs 5: Abs 1 bis 4 „können nicht vertraglich abbedungen werden“, ohne Richtung, also zugunsten beider Seiten. Abs 6: stillschweigende Verlängerung gilt als unbestimmt.
- Feste Dauer von genau drei Jahren ohne ordentliche Kündigung: nach dem Wortlaut zulässig.
- Kündigungsverzicht bei unbefristeter Bestellung, auch bis drei Jahre: weicht nach dem Wortlaut von Abs 1 ab (Abs 5). Rechtsprechung dazu nicht gefunden (Rechtssätze zu § 21 und Volltextsuche). Eine Umdeutung in eine dreijährige Befristung ist denkbar und nicht belegt: als Lesart kennzeichnen.
- 2029/2030: Die Rechnung nach Abs 2 stimmt nur für Verträge über 36 Monate. Für das Muster ist sie gegenstandslos (Befund 1).

### 5. § 38 und die übrigen Mangeltexte
- Bindung an einen bauträgernahen Verwalter: § 38 Abs 1 Z 1 bis 5 nennt sie nicht; Generalklausel offen. Die Dauer begrenzt § 21. „offen“ ist richtig.
- Vorweg-Zustimmungen: § 38 anwendbar, Einzelfall (Befund 12).
- § 38 Abs 1 Z 2 (Baufirma): Text trägt. Gewährleistungsarbeiten sind nicht gemeint.
- § 5 Abs 2: Befund 2; der Text sollte auch sagen, dass in den drei Jahren nur Eigentümer eines Bedarfsobjekts erwerben.
- § 2 Abs 9, § 32 Abs 2, § 17: Texte in Ordnung (§ 32 Abs 2 wirkt außerdem erst ab der folgenden Periode).
- § 16 Abs 2 Z 1 und 2: Befunde 3, 7, 8. Abs 5: Fiktion für steckerfertige PV am Balkon richtig. Abs 6: richtig, kein Mangel. Abs 7: Befund 6.
- § 19 Satz 2: richtig; `bestellung` setzt Darstellung von Art und Zeitpunkt fest auf wahr.

### 6. Mangel oder Hinweis
Trennen, siehe Befund 7. Rechtsmängel: Begründung, Tauglichkeit, Mindestanteil, Stellplätze, § 32, § 17, § 38, Ausschluss des wichtigen Grundes, Kündigungsverzicht (mit Lesart), Bauordnung, fehlende Beglaubigung (nur Grundbuchfolge).

### 7. „bestimmt genug: offen“
Offen bleibt richtig (Einzelfall). Die Chance steigt, wenn die Klausel nennt: die Objekte (Top), die Art (kurzfristige Beherbergung gegen Entgelt, auch über Plattformen, keine Beherbergungsstätte), den Umfang (Tage je Kalenderjahr, Höchstzahl Personen, ganze Wohnung oder Zimmer), Nebenfolgen (allgemeine Teile, Schlüsselkästen, Schilder, Ruhe), Meldepflichten und Überbindung. Bei Anlagen: Gerätetyp, Höchstmaße, Leistung, Montageort laut Planbeilage, Leitungsführung, Farbe, Befestigung.

### 8. Klauselvorschlag (erfunden, kein Vertrag zum Verwenden)

**§ A Kurzfristige Vermietung.** (1) Alle Miteigentümer stimmen zu, dass die Wohnungen Top 2, Top 3 und Top 4 gegen Entgelt kurzfristig zu Beherbergungszwecken, auch über Online-Plattformen, vermietet werden (Widmungsänderung nach § 16 Abs 2 WEG). Die Zustimmung gilt zugunsten aller Wohnungseigentümer in gleicher Weise. (2) Zulässig sind höchstens 90 Tage je Kalenderjahr und Wohnung, höchstens [vier] Gäste, und nur, soweit die Bauordnung für Wien dies im jeweiligen Zeitpunkt erlaubt; die Vermietenden geben ihren Wohnsitz in der Wohnung nicht dauerhaft auf, vermieten keine andere Wohnung in Wien so und entrichten die Ortstaxe. (3) An allgemeinen Teilen werden keine Schlüsselkästen, Schilder oder Geräte angebracht; die Hausordnung wird den Gästen überbunden. (4) Die Vermietung wird der Verwaltung vorher angezeigt; die Anzeige ersetzt keine Zustimmung oder Bewilligung. (5) Diese Klausel ist **keine** Zustimmung nach § 129 Abs 1a BO für Wien; eine solche ist für jede Wohnung und jeden Antrag gesondert schriftlich zu erklären, und ein Anspruch darauf wird hier nicht begründet.

**§ B Satellitenantenne.** Ist der Anschluss an eine bestehende Empfangseinrichtung nicht möglich, darf jeder Wohnungseigentümer für sein Objekt eine Parabolantenne bis [60] cm Durchmesser an der in Beilage 1 bezeichneten Stelle der Fassade oder des Daches anbringen, fachgerecht befestigt und in der Farbe des Untergrunds, unter Einhaltung der Bauvorschriften.

**§ C Balkonkraftwerk.** Jeder Wohnungseigentümer darf am Balkon oder an der Terrasse seiner Wohnung eine steckerfertige Photovoltaikanlage mit höchstens 800 W Leistung zur Versorgung der Wohnung an der in Beilage 1 bezeichneten Stelle anbringen; Elektrorecht, Netzanschluss und Bauvorschriften bleiben unberührt.

**§ D Klimagerät.** Jeder Wohnungseigentümer darf für sein Objekt ein Außengerät bis [80 × 60 × 35] cm an der in Beilage 1 bezeichneten Stelle samt Leitungen und Kondensatableitung anbringen. Vereinbart ist ein Schalldruckpegel von höchstens 45 dB(A), gemessen am nächstgelegenen Fenster eines fremden Aufenthaltsraums. Dieser Wert ist eine Vereinbarung; Ansprüche nach § 364 Abs 2 ABGB bleiben unberührt. Behördliche Anzeigen und Bewilligungen holt der Berechtigte selbst ein.

**Zu B bis D gemeinsam.** Alle Miteigentümer stimmen vorweg zu. Der Berechtigte errichtet, wartet und erhält die Anlage auf seine Kosten, trägt Mehrkosten der Erhaltung allgemeiner Teile (§ 16 Abs 6 WEG), entfernt sie bei Außerbetriebnahme und stellt den früheren Zustand her; andere dürfen nicht geschädigt werden.

**Überbindung (zu A bis D).** Jeder Miteigentümer überbindet die Zustimmungen und Pflichten der §§ A bis D ausdrücklich namentlich jedem Einzelrechtsnachfolger samt der Pflicht zur Weiterüberbindung.

**§ E Verwaltung.** (1) Die Miteigentümer bestellen die Beispiel Hausverwaltung GmbH zur Verwalterin vom 1. Jänner 2027 bis 31. Dezember 2029. (2) Eine ordentliche Kündigung ist in dieser Zeit nicht vorgesehen; § 21 Abs 3 WEG bleibt unberührt. (3) Wird der Vertrag nach Ablauf stillschweigend verlängert, gilt § 21 Abs 6 WEG. (4) Honorar: 2 400 Euro je Jahr [Umsatzsteuer und Anpassung regeln]. (5) Aufgaben nach § 20 WEG. (6) Die Verwalterin steht der Muster-Bauträger GmbH nahe; Gewährleistungsansprüche einzelner Wohnungseigentümer bleiben unberührt. (7) Die Unterschriften eines Wohnungseigentümers und der Verwalterin werden zur Ersichtlichmachung (§ 19 WEG) öffentlich beglaubigt.

### 9. Webseite und Frage
Vorbehalte („kein Vertragsentwurf“, „keine Rechtsauskunft“, erfundene Personen) stehen sichtbar oben. Für Käufer irreführend sind vor allem Befund 1 (falsche Daten im Muster), die Mischung von Mängeln und Gestaltungsratschlägen und „gebunden: ja“. Die Frage ist im Kern richtig, aber unvollständig (Befunde 8, 9, 11).

### 10. Übliche Fehler
Dauer in `fruehestesEnde` verworfen (Bef. 1); `immission := {}` (Bef. 14); fester Text zu § 129 (Bef. 15); zwei Antworten zur Kündigung bei 36 Monaten (Bef. 1). Umkehrschlüsse ohne „nur“ und Wertungen als Bool: über die Befunde 3 und 10 hinaus keine gesehen.

## Werkzeuge
- stellen: `--streng`: „keine Module mit Stellen-Tags (Opt-in)“.
- hinweise: 0 Fehler, 0 Hinweise; 1 Rechtssatz-Zitat geprüft, 2 nicht prüfbar.
- mutiere (vorhandenes Protokoll gelesen): K 58 gültig, 55 getötet, 3 überlebt (nur Testdaten). A erster Lauf 88/70/18; der Autor erklärt den Nachlauf (43/35/8) für gleichwertig; das Protokoll des Nachlaufs habe ich nicht nachgeprüft. Die Mutation deckt Befund 2 nicht auf (fehlender Fall, kein falscher Operator).

## Satz für Satz
Siehe Fragen 1, 4, 5. Keine Stellenliste (Prüfung ohne Stellen-Tags).

## Eigene Mutanten
Keine (Bauverbot).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
Kein Bau, kein `#eval` (Gegenbeispiel zu Befund 2 von Hand gerechnet). WEG § 3, ABGB § 364, ElWG und RS0082907/RS0108157 nicht erneut am RIS gelesen. ApiIndex und `site/build.py`. KSchG.
