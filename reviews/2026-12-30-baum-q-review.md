# Review Thema Q: „Verein, Unternehmen, Veranstaltung“ (Branch `baum-q`)

Stand 30. 12. 2026. Inoffiziell, keine Rechtsauskunft. Nur gelesen: nichts geändert, gebaut oder committet.

**Ergebnis: K1: 10, K2: 14, K3: 6, K4: 12.** Vor dem PR: alle K1; dringend auch K2-1 bis K2-6.

Fassungen 30. 12. 2026 und 1. 1. 2027: § 189 UGB ändert sich (BGBl. I Nr. 130/2026: „eine Million“, „500 000“; § 906 Abs 58 auch für frühere Beobachtungsjahre), § 125 BAO ändert sich (BGBl. I Nr. 129/2026: „eine Million“; § 323 Abs 93 Z 1 für die Umsätze 2025/2026). Beide Kundmachungen gelesen, die Zahlen stimmen. Bei den übrigen gelesenen Bestimmungen zeigt das RIS keinen Unterschied.

## K1: falsches Rechtsergebnis

**K1-1 `site/dot/buecher-umsatz.dot`, Frage „am 1.1.2027 oder später?“** Die Folgefragen nennen feste Jahre 2024 bis 2026; das gilt nur für das Geschäftsjahr 2027. Geschäftsjahr 2028, Umsatz 2027 = 2 Mio, davor 0,5 Mio: Weg „nach dem UGB nein“. § 189 Abs 2 Z 2 UGB: „schon ab dem folgenden Geschäftsjahr, wenn der Schwellenwert um mindestens 500 000 Euro überschritten wird“. Vorschlag: „Beginnt das Geschäftsjahr im Jahr 2027?“, für spätere ein eigener Kasten. Für 2027 auch sagen: Wer 2025 und 2026 (aber nicht 2024) über 1 Mio lag, liest heute nur „nein“, ist aber ab 2028 pflichtig.

**K1-2 `buecher-groesse.dot`, `oeff -unklar-> klein`.** Von dort führt `klein nein` zu „Kleine Kapitalgesellschaft“. § 221 Abs 3: „Ein Unternehmen von öffentlichem Interesse (§ 189a Z 1) gilt stets als große Kapitalgesellschaft, soweit gesetzlich nichts anderes bestimmt ist.“ „Weiß nicht“ darf nicht zur kleinen Klasse führen. Vorschlag: eigener Kasten „Offen“.

**K1-3 `buecher-groesse.dot`, Stichtage nicht gefragt.** Die Fragen lauten „Mindestens zwei überschritten: …“. § 221 Abs 4: Rechtsfolgen erst, „wenn diese Merkmale an den Abschlussstichtagen von zwei aufeinanderfolgenden Geschäftsjahren überschritten beziehungsweise nicht mehr überschritten werden“. Eine bisher mittelgroße GmbH mit einem schwachen Jahr liest „Kleine Kapitalgesellschaft“ (keine Prüfpflicht). Der Satz auf der Seite reicht nicht. Vorschlag: „an den letzten zwei Stichtagen (bei Neugründung am ersten)“ in die Fragen.

**K1-4 `ware-*` und `site/ruege-diagramm.md`: UN-Kaufrecht fehlt ganz.** Art 1 UN-K: Kauf zwischen Niederlassungen in verschiedenen Staaten (Vertragsstaaten oder Verweisung), sofern nicht abbedungen (Art 6). Dann gelten Art 38 bis 40 und 44 statt §§ 377, 378 UGB: keine Ausnahme für krasse Falschlieferung (Kasten „Keine Rüge nötig“ ist dort falsch), Ausschlussfrist zwei Jahre ab Übergabe (Art 39 Abs 2), entschuldigte Unterlassung (Art 44), Erhaltungspflicht bei Zurückweisung (Art 86: „so hat er die den Umständen angemessenen Maßnahmen zu ihrer Erhaltung zu treffen“; das Bild kann „Hier verlangt das Gesetz nichts“ sagen). Vorschlag: erste Frage „Sitzt der Verkäufer im Ausland?“ mit eigenem Offen-Kasten.

**K1-5 `ware-aufbewahren`, Kasten „Sie dürfen die Ware verkaufen lassen“.** § 379 Abs 2 verlangt die Vorschriften des § 373. Es fehlt § 373 Abs 5: „von dem vollzogenen Verkaufe hat er bei jeder Art des Verkaufs dem Käufer unverzüglich Nachricht zu geben. Im Falle der Unterlassung ist er zum Schadenersatze verpflichtet.“ Bei Versteigerung zusätzlich Zeit und Ort vorher (außer untunlich); Verkauf auf fremde Rechnung (Abs 3). Vorschlag: in den Kasten.

**K1-6 Landesbilder: „öffentlich“ wird nie gefragt (erfundene Pflicht).** Aus dem Baum führt nur die Feier in privaten Räumen (und Gottesdienst, Versammlung). Eine Hochzeit im Gasthaus oder Saal oder eine Firmenfeier landet bei „anmelden“, „anzeigen“ oder „bewilligen“, obwohl das Gesetz nicht gilt.

| Land | „öffentlich“ laut Gesetz (gekürzt) | Geschlossene Feier außerhalb privater Räume |
|---|---|---|
| Wien § 1 Abs 2, 3 | allgemein zugänglich, unbestimmt beworben, Zweck-Mitgliedschaft; „Nicht öffentlich sind jedenfalls Familienfeiern, Firmenfeiern für Betriebsangehörige innerhalb der Räume und Liegenschaften des Betriebes“ | Familienfeier überall, Firmenfeier im Betrieb: nicht erfasst |
| NÖ § 1 Abs 2 | „allgemein zugänglich“, Zweck-Mitgliedschaft | geschlossen: nicht erfasst |
| Stmk § 2 Z 5, 6 | allgemein zugänglich oder beworben; nicht „überwiegend für persönlich geladene“; Ausnahme Zusammenhang mit offener Gesamtveranstaltung | überwiegend Geladene: nicht erfasst |
| Ktn § 2 Abs 2 | Gastbetriebe als Beispiel für allgemein zugänglich; „Nicht allgemein zugänglich sind … Feiern familiären Charakters … Betriebsfeiern“ | ausdrücklich nicht erfasst |
| Sbg § 1 | „allgemein zugängliche“, Zweck-Mitgliedschaft | geschlossen: nicht erfasst |
| Tirol § 2 Abs 2 | nicht persönlich Geladene ODER Entgelt/wirtschaftlicher Vorteil, Zweck-Mitgliedschaft | nur Geladene ohne Entgelt: nicht erfasst |
| Vbg § 1 Abs 2 | allgemein zugänglicher Ort ODER Ungeladene; Erwerbsabsicht | je nach Ort (Ergebnis dort meist „keine Anmeldung“) |

Vorschlag: je Land „öffentlich?“ fragen, oder im ersten Bild „Nur persönlich Geladene, Familien- oder Betriebsfeier?“ mit den Länderbegriffen. „Keine Anmeldung nach den Veranstaltungsgesetzen“ für die enge private Feier ist für die sieben Bildländer gedeckt, ebenso nach den gelesenen Begriffen für Burgenland und OÖ.

**K1-7 `veranstaltung-sbg`, Frage `gf` „im Freien (bis 600, 7 bis 22 Uhr)“.** § 13 Abs 2 lit c gilt nur für „Veranstaltungen im Freien gemäß § 17 Abs 2 lit d“, also Stätten „ohne besondere … Anlagen und betriebstechnische Einrichtungen, die geeignet sind, Gefahren … oder eine Gefährdung oder Beeinträchtigung der Umgebung, insbesondere durch Lärm …, zu verursachen“. Mit Bühne und Verstärkeranlage liest man „Keine Anmeldung“. Vorschlag: Bedingung in die Frage (das Modell führt sie als `freiluft`).

**K1-8 `site/veranstaltung-diagramm.md`, Oberösterreich „Veranstaltungen an Schulen und Universitäten“ ausgenommen.** § 1 Abs 2 Z 2 Oö. VSG: nur Veranstaltungen der dort genannten Personen mit Einverständnis der Leitung, „sofern diese Veranstaltungen nicht überwiegend der Unterhaltung dienen, wie insbesondere lärmintensive Tanzveranstaltungen, Faschingsveranstaltungen“. Das Uni-Fest wäre laut Seite ausgenommen.

**K1-9 `site/veranstaltung-diagramm.md`, „Straße: … braucht zusätzlich eine Bewilligung nach der Straßenverkehrsordnung.“** § 86 StVO: Umzüge, volkstümliche Feste, Prozessionen sind „drei Tage … vorher der Behörde anzuzeigen“; Bewilligung z. B. für Sport (§ 64). Erfundene Bewilligung, und die Anzeigefrist fehlt. § 82 (gewerbliche Nutzung) habe ich nicht geprüft.

**K1-10 `site/buecher-diagramm.md`, „Freie Berufe bleiben nach dem UGB ausgenommen, auch als Personengesellschaft.“** § 189 Abs 4 aE: „es sei denn, dass es sich um eine Personengesellschaft im Sinn des Abs. 1 Z 2 handelt.“ Eine freiberufliche GmbH & Co KG bilanziert. Das Bild ist richtig, der Satz nicht.

## K2: unehrlich, Widerspruch, ungenau mit Folgen

1. `buecher-groesse.dot`: `klein unklar` endet fest bei „Mittelgroße“ (nach groß wird nicht gefragt), `mittel unklar` fest bei „Große“. Als „Offen“ ausweisen.
2. `buecher-rechtsform.dot`, „Freier Beruf, Land- oder Forstwirtschaft, …“: Bei gemischter Tätigkeit (Architekturbüro mit Handel) führt „ja“ zu „nein“. „ausschließlich / für diesen Betrieb“ fragen.
3. `veranstaltung-ktn`, „Keine Bewilligung und keine Anmeldung“: § 8 Abs 3, 4 fehlt („Am 24. Dezember sind Veranstaltungen verboten“, Karsamstag erst ab 14 Uhr, Karfreitag eingeschränkt). NÖ § 2 Abs 1 Z 3 kennt Ähnliches.
4. `site/veranstaltung-diagramm.md`, Kärnten j: Gegenausnahme fehlt („soweit es sich nicht um Veranstaltungen nach § 6 Abs. 1 lit. c handelt“: Motorsport, Bungee, Sommerrodelbahn, Schießanlage, Paintball).
5. `veranstaltung-wien`, `w-anz` „mobile Anlagen 4 Wochen, fliegende Bauten 2 Wochen“: Mobile Anlagen sind nach § 14 gerade auch fliegende Bauten (4 Wochen); 2 Wochen gelten nur für „einfache fliegende Bauten und Anlagen in Volksbelustigungsorten ohne Gefährdung“ (§ 36 Abs 4). So formulieren.
6. `veranstaltung-wien`, `wf` „Sport vor Publikum“: § 4 Abs 2 Z 6 meint den „Betrieb von Veranstaltungsstätten, die der regelmäßigen Durchführung sportlicher Veranstaltungen vor Publikum dienen“. Ein einzelner kleiner Bewerb wird zu Unrecht zur Anmeldung geschickt.
7. `w-anm` nennt die zusätzliche Anzeige (mobile Anlagen, Unterhaltungsapparate) nicht; nur der Seitentext.
8. „Im Zweifel strenger: … geht der Baum den Weg mit der strengeren Pflicht.“ Die sieben Länderbilder und das erste Bild haben keine Antwort „unklar“. Kanten ergänzen oder den Satz als Anleitung schreiben; bei Ausnahmen „weiß nicht = nein“ ausdrücklich sagen.
9. NÖ-Ausnahme 3 „Veranstaltungen nach Vereinsgesetz oder Versammlungsgesetz“: lädt beim Vereinsfest zum „ja“ ein, obwohl § 1 Abs 2 Vereinsveranstaltungen erfasst. Klarsatz wie bei Vorarlberg.
10. `site/ruege-diagramm.md`, 14 Tage: RS0122080 / 6 Ob 76/07f (Fall noch nach HGB, Revision zurückgewiesen) sagt, dass **im Anwendungsbereich des UN-Kaufrechts** Rechtsprechung und Lehre im Zweifel 14 Tage für angemessen halten; dieses Vorbild für § 377 Abs 3 UGB sei großzügiger auszulegen als das HGB. „Der OGH sagt …, dass … 14 Tage angemessen sind“ geht darüber hinaus und klingt wie eine sichere Frist.
11. `ware-aufbewahren`, „Hier verlangt das Gesetz nichts“: folgt nur aus dem Schweigen des § 379. „Nach § 379 UGB keine Pflicht“ schreiben.
12. Rüge-Seite „Was bewiesen ist“: „Für jeden Kauf zwischen Unternehmern … ‚verloren‘ genau dann …“. `ruege_wie_modell` deckt nur abgeschickte Anzeigen, ohne Verzicht, ohne krassen Fehler, mit anwendbarer Sache. Einschränkung nennen.
13. Steiermark: § 9 Abs 1 nimmt von der Bewilligung für Großveranstaltungen nur die Veranstaltungsstättenbewilligung aus. `verfahrenMitStaette` und `sg` führen auch mit mobiler Bewilligung oder im fremden Gastgewerbe über 20.000 Personen zur Meldung (§ 7 Abs 1 Z 1, 2 spricht dafür, § 9 Abs 1 dagegen). Als strittig führen oder die Bewilligung nennen; der Modellkommentar beruft sich für alle drei auf § 9 Abs 1.
14. `buecher-rechtsform`, `b-gen` „Ja: … Größere bilanzieren nach den Regeln des UGB“: Die Frage heißt „Bücher führen und bilanzieren?“; § 22 Abs 2 GenG verlangt „Abschluß (Jahresabschluß oder sonstiger Rechnungsabschluß)“. „Größere“ ist unbestimmt (§ 189 Abs 1 Z 3 UGB: über 1 Mio Umsatz; § 22 Abs 4 GenG: zwei Merkmale des § 221 Abs 1).

## K3: fehlende Prüfung oder Angabe

1. § 221 Abs 4a: AG als Mutterunternehmen rechnet konsolidiert; weder Frage noch „Nicht im Baum“.
2. `b-ohnevoll` (GmbH & Co KG) verweist nicht auf Bild 3, obwohl die Größenklassen gelten (§ 221 Abs 5).
3. `b-ja` (Umsatz): GesbR über der Grenze muss als OG oder KG ins Firmenbuch (§ 8 Abs 3 UGB); genannt sind nur Einzelunternehmen.
4. `b-vieh`: § 926 ABGB fehlt (Vermutung nur, wenn sogleich Nachricht, Sachverständige oder Beweissicherung).
5. Verein: § 22 Abs 3 auf der Seite verkürzt („zählen nicht mit“); auf den ausgenommenen Rechnungskreis sind die Regeln „entsprechend dem darin erreichten Schwellenwert anzuwenden“. `b-ja-verein` und `b-erweitert` ohne die 5-Monats-Frist (§ 22 Abs 1 iVm § 21 Abs 1).
6. Ausnahmelisten verkürzt: Stmk Z 14 ohne „zwischen 8 und 22 Uhr oder in geschlossenen Stätten“, Z 15 ohne „auf Rechnung des Verfügungsberechtigten“; Sbg lit i ohne Gegenausnahme (Stättenvorschriften gelten weiter); Burgenland Körperschaften und Rettungsorganisationen nur „im Rahmen ihres Wirkungsbereiches“.

## K4: Text

1. `b-kleinst` Trennstrich „Kleinst- / kapitalgesellschaft“.
2. `b-alt`: „700.000 Euro in zwei Jahren oder 1.000.000 Euro in einem“ ohne „mehr als“ / „mindestens“.
3. Umsatz: „je Betrieb“ nur in einer Frage; Umsatzerlöse (§ 189a Z 5) nirgends erklärt.
4. Verein „seither nie … darunter“: Gesetz „nicht mehr überschritten“.
5. Rüge `vorbei unklar` → „Jetzt abschicken“ ohne Hinweis auf Bild 2.
6. `vieh unklar` → Kasten über Nachbesserung, passt nicht zur Frage.
7. `b-verbraucher` auch, wenn ein Unternehmen von Privat kauft; der Verweis auf die Verbraucher-Kaufseiten passt dann nicht. Ob juristische Personen öffentlichen Rechts sich in „Als Unternehmen gekauft“ wiederfinden, ist fraglich (§ 343 Abs 1).
8. „Frist schon versäumt“: kein Rat (trotzdem einreichen, ohne Bescheid oder Kenntnisnahme nicht durchführen, Strafbarkeit). NÖ § 14 Abs 1 Z 5 (bis 7.000 Euro) und Tirol § 7 Abs 2 lit a (Untersagung) fehlen.
9. `ris=`: Kästen „privat“ und „weiter mit Bild Ihres Bundeslandes“ verweisen auf Wiener Recht.
10. „Prater-Betrieb“, „fliegende Bauten“ erklären.
11. Kärnten „mehr als 20.000“: beim Fassungsraum heißt es „gleichzeitig von 20.000 Besuchern oder Teilnehmern … besucht werden können“.
12. Burgenland „Beginnen dürfen Sie, wenn rechtzeitig angemeldet und nicht untersagt“: in den gelesenen §§ 9 bis 11 und 14 keinen solchen Satz gefunden; Fundstelle prüfen. Dass Burgenland und OÖ nur grob erfasst sind, ist klar gesagt.

## Pflichttabelle (selbst am Normtext)

| Kasten | Ergebnis |
|---|---|
| Rüge „gilt nicht“ | § 377 Abs 1 gedeckt (K4-7) |
| „Keine Rüge nötig“ | § 378 gedeckt, nicht im UN-Kaufrecht (K1-4) |
| „nicht verloren“, „verloren“ | § 377 Abs 2 bis 5 gedeckt, verlorene Ansprüche richtig; UN-Kaufrecht fehlt |
| „Tiermangel“ | Abs 5 gedeckt, § 926 fehlt |
| „verlangt nichts“ | K1-4, K2-11 |
| Notverkauf „dürfen“ | K1-5 |
| „nach dem UGB nein“ (ausgenommen) | K2-2 |
| „nach dem UGB nein“ (Umsatz) | für 2027 richtig nachgerechnet (Pflicht: 2024 und 2025 über 1 Mio oder 2026 ab 1,5 Mio; Wegfall 2025/2026); für spätere Jahre falsch (K1-1) |
| Einnahmen-Ausgaben (Verein) | §§ 21, 22 gedeckt; Abs 3 siehe K3-5 |
| Größenklassen | K1-2, K1-3, K2-1, K3-1 |
| „Gesetz gilt nicht“ (Länder) | Wien 13 Ziffern, NÖ 15 + 5a, Stmk 16, Ktn a–q, Sbg a–i, Tirol a–f, Vbg: vollzählig; Lücken K2-4, K2-9, K3-6 |
| Wien „keine Anmeldung“ | Größen und Fälle richtig (überschießend K2-6) |
| Ktn „frei“, „gilt als erteilt“ | § 15 Abs 7 gedeckt; „frei“ siehe K2-3 |
| Sbg „keine Anmeldung“ | K1-7 |
| Tirol „keine Anmeldung“, „dürfen beginnen“ | § 4 Abs 2, § 7 Abs 1 gedeckt |
| Vbg „weder noch“ | § 5 gedeckt |

Fünf Punkte je Bild: (1) Lücken: K1-3, K1-5, K1-7; (2) Bezugsgröße: Umsatz je Betrieb (K4-3); (3) Messgrößen sonst richtig; (4) „weiß nicht“: K1-2, K2-8; (5) Einleitungen nennen nur vorhandene Bilder: in Ordnung.

## In Ordnung

Zahlen der Größenklassen samt Schwellenwerte-Beträgen; § 906 Abs 58 UGB und § 323 Abs 93 BAO; §§ 21, 22 VerG im Modell samt gemischtem Fall „offen“; zu §§ 21, 22 VerG findet die Justiz-Rechtssatzsuche nichts (Volltexte nicht durchsucht); RS0014264 („in der Regel“, so auch 2 Ob 111/23x) und RS0127766 (Rechtssatz); Behörden und Fristen in NÖ, Ktn, Sbg, Tirol, Vbg wie gelesen; Wiener Anzeigefristen (§§ 14, 15, 23 Abs 8, 36); Straßenkunst Wien (§ 35 Abs 4 laut Modul).

## Nicht geprüft

Volltexte 5 Ob 675/80 und zu RS0127766 nur auszugsweise (4 Ob 167/11d); Länderbestimmungen, die oben nicht genannt sind (Sbg §§ 7 bis 12, 15, 16; Tirol § 25; Stmk § 23 „bis 1.000 meist die Gemeinde“); Verordnungen der Länder; LGBl. auf noch nicht eingearbeitete Novellen (das RIS zeigt Kundgemachtes nicht immer, siehe § 125 BAO); Jugendschutz; § 82 StVO; Mutation, Gate, Seiten im Browser; SVG gegen DOT.
