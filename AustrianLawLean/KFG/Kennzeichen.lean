import AustrianLawLean.AVG.Fristen

/-!
# Kennzeichen, Wunschkennzeichen, Wechselkennzeichen und Kennzeichentafeln (§§ 48, 48a, 49 KFG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. KFG 1967 § 48 (`NOR40279588`, ab 30. Juli 2026),
§ 48a (`NOR40277029`), § 49 (`NOR40277030`). Die Fassung von § 48 vor
BGBl. I Nr. 79/2026 (Dokumentnummer `NOR40263451`, Stand 1. März 2026) dient zum Vergleich. Für § 48a
und § 49 hat die Abfrage mit Datum 1. Juli 2027 dieselben Dokumentnummern geliefert (keine angekündigte
Änderung); die Fassungen vor dem 24. April 2026 unterscheiden sich nur in der Bezeichnung des
zuständigen Ministeriums.

Außerdem nur für einzelne Sätze zitiert: § 3 (`NOR40251887`), § 132 Abs 30 (`NOR40279604`) und § 26 der
Kraftfahrgesetz-Durchführungsverordnung 1967 (KDV, `NOR40267383`).

Zitate:
* **§ 48 Abs 1 Satz 1 KFG:** „Für jedes Kraftfahrzeug und jeden Anhänger ist, unbeschadet der
  Bestimmungen der Abs. 2 und 3, bei der Zulassung (§§ 37 bis 39) ein eigenes Kennzeichen, bei der
  Bewilligung von Überstellungsfahrten ein eigenes Überstellungskennzeichen (§ 46 Abs. 2)
  zuzuweisen.“
* **§ 48 Abs 1 letzter Satz KFG, geltende Fassung:** „Für Fahrzeuge im Bereich des öffentlichen
  Sicherheitsdienstes, der Militärpolizei und der militärischen Nachrichtendienste sowie der
  Bundesfinanzverwaltung dürfen auch mehrere Deckkennzeichen pro Fahrzeug zugewiesen werden.“ Die
  Fassung bis 29. Juli 2026 (`NOR40263451`) lautete: „Für Fahrzeuge im Bereich des öffentlichen
  Sicherheitsdienstes dürfen auch mehrere Deckkennzeichen pro Fahrzeug zugewiesen werden.“
* **§ 48 Abs 2 KFG:** „Bei der Zulassung von je zwei oder drei Fahrzeugen desselben Antragstellers ist
  auf Antrag für diese Fahrzeuge ein einziges Kennzeichen, ein Wechselkennzeichen, zuzuweisen, sofern
  die Fahrzeuge in dieselbe der im § 3 Abs. 1 Z 1, 2 oder 4 angeführten Obergruppen fallen und sofern
  Kennzeichentafeln desselben Formates und derselben Ausgestaltung auf allen in Betracht kommenden
  Fahrzeugen verwendet werden können. Das Wechselkennzeichen darf zur selben Zeit nur auf einem der
  Fahrzeuge geführt werden.“
* **§ 3 Abs 1 KFG** (Obergruppen, Auszug): „1. Fahrzeuge der Klasse L1e bis L5e […] 2. Kraftwagen […]
  4. Anhänger, das sind 4.1. Anhängewagen, 4.2. Sattelanhänger, 4.3. Zentralachsanhänger, 4.4.
  Starrdeichselanhänger“ (Z 3 sind die selbstfahrenden Arbeitsmaschinen und Sonderkraftfahrzeuge).
* **§ 48a Abs 1 KFG:** „Die nicht behördenbezogenen Teile eines Kennzeichens (Vormerkzeichen) können
  nach Maßgabe der folgenden Bestimmungen frei gewählt werden (Wunschkennzeichen).“
* **§ 48a Abs 2 Satz 1 KFG:** „Auf schriftlichen Antrag ist ein Wunschkennzeichen zuzuweisen oder zu
  reservieren, wenn a) es der durch Verordnung bestimmten Form entspricht, b) es noch nicht einem
  anderen Fahrzeug zugewiesen oder für eine andere Person reserviert ist, c) es nicht ein
  Vormerkzeichen ist, das für Fahrzeuge einer besonderen Verwendungsbestimmung vorbehalten ist und das
  Fahrzeug nicht dieser Bestimmung entspricht und d) es nicht eine lächerliche oder anstößige
  Buchstabenkombination oder Buchstaben-Ziffernkombination enthält oder in Kombination mit der
  Behördenbezeichnung eine lächerliche oder anstößige Buchstaben- oder Buchstaben-Ziffernkombination
  ergibt.“
* **§ 48a Abs 3 KFG** (gekürzt): „Für die Zuweisung oder Reservierung eines Wunschkennzeichens ist eine
  Abgabe in der Höhe von 200 Euro mittels eines zur postalischen Einzahlung geeigneten Beleges oder
  bar oder mittels Karte mit Bankomatfunktion oder Kreditkarte bei der Behörde zu entrichten. […] Bei
  Abweisung oder Zurückziehung des Antrages gemäß Abs. 2 ist diese Abgabe zurückzuzahlen. […] Erfolgt
  die Einzahlung dieser Abgabe nicht binnen vier Wochen ab Bekanntgabe der Reservierung, gilt ein
  Antrag auf Reservierung als zurückgezogen.“
* **§ 48a Abs 4 Satz 1 KFG:** „Für die Administration eines Wunschkennzeichens ist überdies ein
  Kostenbeitrag in der Höhe von 14 Euro mittels eines von der Behörde ausgegebenen zur postalischen
  Einzahlung geeigneten Beleges oder bar oder mittels Karte mit Bankomatfunktion oder Kreditkarte bei
  der Behörde zu entrichten.“
* **§ 48a Abs 7 KFG:** „Das Wunschkennzeichen ist ein höchstpersönliches Recht, das nicht auf andere
  Personen übertragbar ist. Das Wunschkennzeichen ist auf den Wirkungsbereich der Behörde beschränkt und
  ist bei einer Standortverlegung des Fahrzeuges (§ 43 Abs. 4 lit. b) nicht übertragbar.“
* **§ 48a Abs 7a KFG:** „Auf ein Wunschkennzeichen kann vorzeitig durch Erklärung und – im Falle einer
  aufrechten Zulassung – Rückgabe der Kennzeichentafeln in einer Zulassungsstelle verzichtet werden.
  Bleibt die Zulassung auch nach dem Verzicht aufrecht, hat die Zulassungsstelle ein
  Standardkennzeichen zuzuweisen.“
* **§ 48a Abs 8 KFG** (gekürzt): „Das Recht zur Führung eines Wunschkennzeichens erlischt spätestens
  nach Ablauf von 15 Jahren ab dem Tag der ersten Zuweisung, im Fall vorangegangener Reservierung ab
  Bekanntgabe der Reservierung. Dem Besitzer steht das Vorrecht auf eine neuerliche Zuweisung zu. Nicht
  in Anspruch genommene Reservierungen erlöschen nach fünf Jahren ab Bekanntgabe der Reservierung. In
  diesem Fall ist keine Abgabe zurückzuzahlen. Eine Abmeldung des Fahrzeuges mit dem Wunschkennzeichen
  oder eine Aufhebung der Zulassung innerhalb des 15-jährigen Zeitraumes lässt das Recht auf Führung
  des Wunschkennzeichens unberührt. Im Zuge der Abmeldung oder Aufhebung abgegebene oder eingezogene
  Kennzeichentafeln werden auf Antrag für eine Wiederausfolgung im Rahmen einer Zulassung für sechs
  Monate aufbewahrt.“
* **§ 48a Abs 8a Satz 1 und 2 KFG:** „Ein Antrag auf neuerliche Zuweisung des Wunschkennzeichens
  (Verlängerung) für weitere 15 Jahre bezogen auf den Jahrestag der ersten Zuweisung oder Reservierung
  ist vor Erlöschen des Rechtes, frühestens jedoch sechs Monate vor dem Tag des Erlöschens, bei einer
  Zulassungsstelle einzubringen. In diesem Fall ist die Abgabe in der Höhe von 200 Euro
  (Verkehrssicherheitsbeitrag) bei der Zulassungsstelle zu entrichten.“ Satz 5: „Für die Verlängerung
  des Wunschkennzeichens ist der Kostenbeitrag im Sinne des Abs. 4 in der Höhe von 14 Euro bei der
  Zulassungsstelle zu entrichten und fließt dieser zu.“
* **§ 48a Abs 8b KFG:** „Kennzeichentafeln mit erloschenen Wunschkennzeichen dürfen nicht weiter am
  Fahrzeug geführt werden. Die Kennzeichentafeln mit dem erloschenen Wunschkennzeichen sind
  unverzüglich der Behörde oder Zulassungsstelle zurückzugeben und es ist von der Zulassungsstelle ein
  Standardkennzeichen zuzuweisen.“
* **§ 132 Abs 30 KFG** (Übergangsrecht): „Bereits vor Inkrafttreten des § 48a Abs. 2 lit. d idF des
  Bundesgesetzes BGBl. I Nr. 72/2015 reservierte oder zugewiesene Wunschkennzeichen, die nicht dem
  § 48a Abs. 2 lit. d idF des Bundesgesetzes BGBl. I Nr. 72/2015 entsprechen, dürfen während des in
  § 48a Abs. 8 genannten Zeitraums weiterhin zugewiesen und an Fahrzeugen geführt werden. Solche
  Wunschkennzeichen dürfen aber nicht verlängert werden. Ein Antrag gemäß § 48a Abs. 8a auf neuerliche
  Zuweisung eines solchen Wunschkennzeichens ist von der Zulassungsstelle der Behörde zur Entscheidung
  vorzulegen.“
* **§ 49 Abs 4 Satz 3 KFG** (Farben): „Die Farbe der Kennzeichentafeln muss sein: Bei Tafeln für a) Farbe
  des Grundes der Tafeln b) Farbe der Schriftzeichen 1. Kraftwagen, Motorräder, Motorräder mit
  Beiwagen, Motordreiräder und Anhänger, vorbehaltlich der Z 3 und 4 weiß schwarz 2. Motorfahrräder,
  vierrädrige Leichtkraftfahrzeuge sowie für Anhänger gemäß Abs. 3 rot weiß 3. vorübergehend
  zugelassene Fahrzeuge sowie für Probefahrtkennzeichen blau weiß 4. Überstellungskennzeichen grün
  weiß 5. Kraftfahrzeuge der Klasse L, M1, M2, M3, N1, N2 und N3 jeweils mit reinem Elektroantrieb
  oder mit Wasserstoff- Brennstoffzellenantrieb weiß grün“.
* **§ 49 Abs 4a KFG** (gekürzt): „Der Anspruch auf Ausfolgung der Tafeln erlischt, wenn sie vom
  Antragsteller sechs Monate nach Einbringung des Antrages nicht abgeholt wurden.“
* **§ 49 Abs 6 KFG** (gekürzt): „Die vorgesehene Kennzeichentafel mit dem für das Fahrzeug zugewiesenen
  Kennzeichen muss wie folgt am Fahrzeug angebracht sein: 1. an dreirädrigen Kraftfahrzeugen mit
  geschlossenem kabinenartigem Aufbau und an Kraftwagen vorne und hinten; 2. an Motorfahrrädern,
  Motorrädern, Motorrädern mit Beiwagen, dreirädrigen Kraftfahrzeugen ohne Aufbau, […]
  Zugmaschinen, Transportkarren, Motorkarren und an Anhängern hinten. […] Das Anbringen weiterer
  Kennzeichentafeln ist unzulässig; bei Probefahrten dürfen jedoch auch Kennzeichentafeln mit
  Probefahrtkennzeichen angebracht sein.“
* **KDV § 26 Abs 6 Z 3 bis 5** (Verordnung, gekürzt): „3. Wunschkennzeichen müssen a) mindestens drei
  und können bis zu fünf Zeichen, bei den in den Landeshauptstädten und im Land Wien zugewiesenen
  Kennzeichen mindestens drei und können bis zu sechs Zeichen enthalten, sofern lit. b und c nicht
  anderes bestimmen; […] d) mindestens einen Buchstaben und mindestens eine Ziffer enthalten; e) mit
  einem Buchstaben beginnen und mit einer Ziffer enden; f) alle Buchstaben und alle Ziffern nur je in
  geschlossenen Blöcken enthalten; das Verwenden von Buchstaben abwechselnd mit Ziffern ist
  unzulässig. 4. Es dürfen nur Großbuchstaben verwendet werden; die Verwendung der Buchstaben Q, Ä, Ö
  und Ü ist unzulässig. 5. Die Ziffer 0 an der ersten Stelle im Ziffernblock ist unzulässig.“
* **KDV § 26 Abs 8** (Verordnung, Einleitung): „Bei Wunschkennzeichen gelten folgende
  Buchstabenkombinationen oder Buchstaben-Ziffernkombination für sich allein oder in Kombination mit
  der Behördenbezeichnung jedenfalls als anstößig: […]“ Die Liste in Z 2 nennt auch reine
  Ziffernkombinationen, etwa „28“, „84“, „88“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §48a" --gericht Vwgh --text` (10 Treffer, alle gelesen),
`"KFG 1967 §49"` (44 Treffer, die zehn neuesten gelesen; sie betreffen Strafzumessung und Lesbarkeit
der Tafel, nichts zu den hier modellierten Regeln). Wortlaut:
* VwGH Ro 2023/11/0016 (17. Dezember 2024, `ECLI:AT:VWGH:2024:RO2023110016.J02`): »Der nicht
  behördenbezogene Teil eines Kennzeichens (Vormerkzeichen), der gemäß § 48a Abs. 1 KFG 1967 das
  Wunschkennzeichen ausmacht, hat gemäß § 48 Abs. 4 erster Satz KFG 1967 aus lateinischen Buchstaben
  und arabischen Ziffern zu bestehen, wobei § 26 Abs. 6 Z 3 lit. d der
  Kraftfahrgesetz-Durchführungsverordnung 1967 - KDV 1967 vorsieht, dass das Wunschkennzeichen
  mindestens einen Buchstaben und mindestens eine Ziffer enthalten muss. Wunschkennzeichen, die
  ausschließlich aus lateinischen Buchstaben (oder einer Buchstabenkombination) oder ausschließlich
  aus arabischen Ziffern (oder einer Ziffernkombination) bestehen, sind damit gesetzlich
  ausgeschlossen.« Das bestätigt die Verordnung (`formRichtig`).
* Ebenda `.J01`: Eine im damaligen Erlass des Verkehrsministers „genannte Buchstaben- oder
  Buchstaben-Ziffernkombination (in Kombination mit der Behördenbezeichnung) ist jedenfalls als
  anstößig iSd. § 48a Abs. 2 lit. d KFG 1967 zu qualifizieren, und zwar unabhängig von der Motivation
  des Zulassungsbesitzers“. Heute stehen die Kombinationen in § 26 Abs 8 KDV (Verordnung); ob die
  Liste in der Verordnung inhaltlich dieselbe wie im damals gemeinten Erlass ist, wurde nicht
  verglichen.
* Ebenda `.J03`: siehe `## Spannungen`.

Zur Frage, wer bei Mietfahrzeugen auskunftspflichtig ist, siehe `KFG/Mietfahrzeug`; zu den
Zulassungsstellen `KFG/Zulassungsstelle`.

## Spannungen

### Auch reine Ziffernkombinationen sind anstößig, obwohl § 48a Abs 2 lit d sie nicht nennt
**Art:** Höchstgericht

**Wortlaut:** § 48a Abs 2 lit d KFG: Ein Wunschkennzeichen darf „nicht eine lächerliche oder anstößige
Buchstabenkombination oder Buchstaben-Ziffernkombination“ enthalten (`NOR40277029`). Eine bloße
Ziffernkombination steht nicht im Satz; die Verordnungsermächtigung im Satz danach nennt dagegen
„Ziffernkombinationen“.

**Rechtsprechung:** VwGH Ro 2023/11/0016 (17. Dezember 2024, `.J03`): § 48a Abs 2 lit d, „der - neben
Buchstaben-Ziffernkombinationen - zwar Buchstabenkombinationen (allein), nicht aber
Ziffernkombinationen (allein) nennt, ist entweder lückenhaft oder überschießend formuliert.“ Es sei
„davon auszugehen, dass mit der Novelle BGBl. I Nr. 72/2015 […] alle nur denkbaren lächerlichen oder
anstößigen Kombinationen aus lateinischen Buchstaben und arabischen Ziffern oder aus Buchstaben oder
Ziffern jeweils allein erfasst werden sollten“; dafür verweist der VwGH auf die Materialien
(1185/A XXV. GP 1: „Ziffernkombinationen, die in rechtsextremen Kreisen als Codes verwendet werden“).

**Modell:** `anstoessigWortlaut` folgt dem bloßen Satz, `anstoessig` der Rechtsprechung (das
Zuweisungsmodell verwendet diese). Der Unterschied zeigt sich nur bei der reinen Ziffernkombination
(`ziffern_spannung`, `rechtsprechung_nie_milder`).

## Befunde

* **Wunschkennzeichen kosten 214 Euro, auch bei der Verlängerung (`zuweisung_kosten`,
  `verlaengerung_kosten`):** 200 Euro Abgabe (Verkehrssicherheitsbeitrag) plus 14 Euro Kostenbeitrag
  für die Zuweisung oder Reservierung und ebenso für die Verlängerung; bei Abweisung oder
  Zurückziehung wird die Abgabe zurückgezahlt (der Kostenbeitrag nach dem Wortlaut nicht), bei
  Nichtinanspruchnahme der Reservierung nach fünf Jahren nichts (`rueckzahlung`).
* **Fünfzehn Jahre, Verlängerung ab sechs Monaten vorher (`recht_beispiele`, `verlaengerung_beispiele`):**
  Zugewiesen am 15. Jänner 2012, endet das Recht am 15. Jänner 2027; ein Verlängerungsantrag ist ab
  15. Juli 2026 bis 15. Jänner 2027 möglich, am 14. Juli 2026 noch nicht (Annahme zum letzten Tag, siehe
  unten). Die Frist zur Zahlung der Abgabe nach der Reservierung ist vier Wochen (`reservierung_beispiele`).
* **Übergangsrecht für alte anstößige Wunschkennzeichen (`verlaengerung_entscheidung`):** Ein vor der
  Novelle BGBl. I Nr. 72/2015 zugewiesenes Wunschkennzeichen, das nach neuem Recht anstößig ist, darf
  bis zum Ende der 15 Jahre weiter geführt, aber nicht verlängert werden; der Antrag wird der Behörde
  vorgelegt (nicht von der Zulassungsstelle selbst erledigt).
* **Form (`form_beispiele`, `form_hauptstadt_weiter`, `reine_buchstaben_nie`):** Ein Wunschkennzeichen
  muss mit Buchstaben beginnen, mit Ziffern enden, jeden Block nur einmal haben, drei bis fünf Zeichen
  (in Landeshauptstädten und Wien bis sechs) lang sein, ohne Q und ohne 0 an erster Stelle des
  Ziffernblocks. Wo fünf Zeichen erlaubt sind, sind es auch sechs in den Landeshauptstädten (die
  Hauptstadtregel ist nie enger), und eine reine Buchstabenfolge ist nie zulässig.
* **Wechselkennzeichen (`wechsel_beispiele`):** Zwei oder drei Fahrzeuge desselben Antragstellers aus
  derselben Obergruppe (Z 1, 2 oder 4 des § 3 Abs 1, nicht Z 3) mit gleichen Tafeln; auf einem Fahrzeug
  zur selben Zeit (`wechselGleichzeitig`).
* **Tafeln (`tafel_beispiele`, `tafeln_am_fahrzeug_beispiele`):** Weiß mit schwarzer Schrift für Pkw,
  Rot für Mopeds und leichte vierrädrige Fahrzeuge, Blau bei vorübergehender Zulassung und Probefahrt,
  Grün bei Überstellung, weiß mit grüner Schrift bei reinem Elektro- und Wasserstoffantrieb; Kraftwagen
  vorne und hinten, Motorräder und Anhänger nur hinten, weitere Tafeln sind unzulässig.
* **Novelle (`deckkennzeichen_novelle`):** Seit 30. Juli 2026 dürfen auch für Fahrzeuge der
  Militärpolizei, der militärischen Nachrichtendienste und der Bundesfinanzverwaltung mehrere
  Deckkennzeichen zugewiesen werden, vorher nur für den öffentlichen Sicherheitsdienst.

**Annahmen:** (1) Fristen in Jahren und Monaten werden nach dem Muster des § 32 Abs 2 AVG gerechnet
(Fristende am Tag gleicher Zahl, im kürzeren Monat am letzten Tag; Anwendung, wie in `KFG/Zulassung`),
„vor Erlöschen“ wird als ‚bis zum letzten Tag des Rechts‘ gelesen; eine Entscheidung dazu wurde im RIS
nicht gefunden. Die vier Wochen der Abgabenzahlung zählt das Modell als 28 Tage. (2) Die Form des
Wunschkennzeichens ist nur für den Regelfall (Pkw, einzeilige Tafel) nach § 26 Abs 6 Z 3 lit a, d bis f
KDV modelliert, nicht die Sonderlängen für Motorfahrräder, zweizeilige Tafeln und andere in lit b und c.
(3) Ob eine Kombination anstößig oder lächerlich ist, ist ein Parameter (Liste in § 26 Abs 8 KDV,
Rechtsprechung); das Modell kennt die Liste nicht.

## Nicht modelliert

* Die Zuweisung des Standardkennzeichens im Einzelnen (§ 48 Abs 4 und 5, Kennzeichenserien, Anlage 5d
  KDV), die Höchstpersönlichkeit und Ortsbindung des Wunschkennzeichens (§ 48a Abs 7: nicht
  übertragbar, auch nicht bei Standortverlegung; keine Rechtsfolge im Modell), die Bestimmung der
  Behörde, die Zulassungsstellen (siehe `KFG/Zulassungsstelle`) und die Verwaltungsstrafen (siehe
  `KFG/Strafrahmen`).
* Probefahrt- und Überstellungskennzeichen (§ 48 Abs 3, § 49 Abs 1, Sicherstellung), Abmessungen und
  Beschaffenheit der Tafeln (Verordnung nach § 49 Abs 5d), die Herstellung durch Bewilligte (§ 49 Abs 5
  bis 5d), Fahrradträger (§ 49 Abs 8), Tafeln nach Abs 3 für Anhänger im Ausland, Ausgabe einer
  EU-Tafel nach Abs 4a und 4b außer der Abholfrist.
* Deckkennzeichen im Einzelnen (Verwendungsbereiche der Z 1 bis 3, Abs 1a und 1b: ausländische
  Polizei- und Zollfahrzeuge), die Erlöschensgründe von Zulassung und Abmeldung (siehe `KFG/Zulassung`).
* @nicht-modelliert 10011384/p48/abs1/satz1: Jedes Fahrzeug bekommt bei der Zulassung ein eigenes Kennzeichen.
* @nicht-modelliert 10011384/p48/abs1/satz2: Deckkennzeichen für bestimmte Fahrzeuge.
* @nicht-modelliert 10011384/p48/abs1/z1: Fahrzeuge hoher Amtsträger.
* @nicht-modelliert 10011384/p48/abs1/z2: Fahrzeuge von Polizei, Finanz, Justizwache und Heer.
* @nicht-modelliert 10011384/p48/abs1/z3: Fahrzeuge ausländischer Missionschefs.
* @nicht-modelliert 10011384/p48/abs1a: Deckkennzeichen für ausländische Polizei.
* @nicht-modelliert 10011384/p48/abs1b: Deckkennzeichen für ausländischen Zoll.
* @nicht-modelliert 10011384/p48/abs3: Probefahrtkennzeichen, siehe `KFG.Probefahrten`.
* @nicht-modelliert 10011384/p48/abs4: Aufbau des Kennzeichens aus Behörde und Vormerkzeichen.
* @nicht-modelliert 10011384/p48/abs5: Verordnung über Behördenkürzel und Serien.
* @nicht-modelliert 10011384/p48a/abs1: Das Vormerkzeichen ist frei wählbar.
* @nicht-modelliert 10011384/p48a/abs2/s1: Verordnung über anstößige Kombinationen.
* @nicht-modelliert 10011384/p48a/abs3/satz2: Die Behörde überweist die Abgabe an den Fonds, siehe `KFG.Beiraete`.
* @nicht-modelliert 10011384/p48a/abs3/satz4: Zahlung vor der Ausgabe der Tafeln nachweisen.
* @nicht-modelliert 10011384/p48a/abs4/satz2: Wer den Kostenbeitrag bekommt.
* @nicht-modelliert 10011384/p48a/abs5: Wunschkennzeichen auch bei aufrechter Zulassung.
* @nicht-modelliert 10011384/p48a/abs6: Die Behörde darf Dritte beauftragen.
* @nicht-modelliert 10011384/p48a/abs7: Das Recht ist nicht übertragbar und gilt nur im Bereich der Behörde.
* @nicht-modelliert 10011384/p48a/abs7a: Vorzeitiger Verzicht.
* @nicht-modelliert 10011384/p48a/abs8/satz2: Vorrecht auf neuerliche Zuweisung.
* @nicht-modelliert 10011384/p48a/abs8/satz5: Eine Abmeldung lässt das Recht unberührt.
* @nicht-modelliert 10011384/p48a/abs8/satz6: Abgegebene Tafeln werden auf Antrag sechs Monate aufbewahrt.
* @nicht-modelliert 10011384/p48a/abs8a/satz4: Der Versicherer überweist die Abgabe an den Fonds.
* @nicht-modelliert 10011384/p48a/abs8b: Tafeln mit erloschenem Wunschkennzeichen sind zurückzugeben.
* @nicht-modelliert 10011384/p48a/abs9: Erledigungen ohne Unterschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 48a, 49, 132 Abs 30 KFG, § 26 KDV, VwGH Ro 2023/11/0016 | `ziffern_spannung`, `rechtsprechung_nie_milder`, `zuweisung_genau_ohne_mangel`, `antrag_nie_nach_ende`, `deckkennzeichen_novelle`

namespace AustrianLawLean.KFG.Kennzeichen

open AustrianLawLean.AVG.Fristen

/-! ## Form des Wunschkennzeichens (§ 26 Abs 6 Z 3 bis 5 KDV) -/

/-- § 26 Abs 6 Z 4 KDV: Nur Großbuchstaben, ohne Q (und ohne Ä, Ö, Ü, die ohnehin nicht zwischen A und Z
    liegen). -/
def istBuchstabe (c : Char) : Bool := decide ('A' ≤ c) && decide (c ≤ 'Z') && decide (c ≠ 'Q')

/-- Eine arabische Ziffer. -/
def istZiffer (c : Char) : Bool := decide ('0' ≤ c) && decide (c ≤ '9')

/-- § 26 Abs 6 Z 3 lit a KDV: Mindestens drei, höchstens fünf Zeichen; in den Landeshauptstädten und in Wien
    höchstens sechs. -/
def laengeOk (hauptstadtOderWien : Bool) (n : Nat) : Bool :=
  decide (3 ≤ n) && decide (n ≤ if hauptstadtOderWien then 6 else 5)

/-- § 26 Abs 6 Z 3 lit a, d bis f, Z 4 und 5 KDV für den Regelfall: Das Vormerkzeichen besteht aus einem
    Buchstabenblock, dem ein Ziffernblock folgt (beginnt mit Buchstaben, endet mit Ziffern, jeder Block
    geschlossen, mindestens ein Buchstabe und eine Ziffer), mit passender Länge und ohne 0 an erster
    Stelle des Ziffernblocks.
    * @key 10011384/p48a/abs2/lita -/
def formRichtig (hauptstadtOderWien : Bool) (s : List Char) : Bool :=
  let ziffernblock := s.dropWhile istBuchstabe
  laengeOk hauptstadtOderWien s.length && !(s.takeWhile istBuchstabe).isEmpty &&
    !ziffernblock.isEmpty && ziffernblock.all istZiffer && ziffernblock.head? != some '0'

/-- Beispiele: alle Ausgänge. Zulässig sind „BERG1“, „AB12“; unzulässig sind zwei Zeichen, eine Ziffer
    vorne, abwechselnde Blöcke, reine Buchstaben, ein Q, eine 0 am Beginn des Ziffernblocks und sechs
    Zeichen außerhalb der Landeshauptstädte. -/
theorem form_beispiele :
    formRichtig false ['B', 'E', 'R', 'G', '1'] = true ∧
    formRichtig false ['A', 'B', '1', '2'] = true ∧
    formRichtig false ['A', '1'] = false ∧
    formRichtig false ['1', 'A', 'B'] = false ∧
    formRichtig false ['A', '1', 'B', '2'] = false ∧
    formRichtig false ['A', 'B', 'C'] = false ∧
    formRichtig false ['Q', 'A', '1'] = false ∧
    formRichtig false ['A', 'B', '0', '1'] = false ∧
    formRichtig false ['B', 'E', 'R', 'G', 'E', '1'] = false ∧
    formRichtig true ['B', 'E', 'R', 'G', 'E', '1'] = true := by
  decide

/-- Befund: Die Regel für Landeshauptstädte und Wien ist nie enger als die allgemeine. -/
theorem form_hauptstadt_weiter (s : List Char) (h : formRichtig false s = true) :
    formRichtig true s = true := by
  simp only [formRichtig, laengeOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨⟨h3, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  refine ⟨⟨⟨⟨⟨h3, ?_⟩, h6⟩, h7⟩, h8⟩, h9⟩
  simp only [Bool.false_eq_true, ite_false] at h5
  simp only [ite_true]
  omega

/-- Befund: Eine Folge nur aus Buchstaben ist nie ein zulässiges Wunschkennzeichen (kein Ziffernblock). -/
theorem reine_buchstaben_nie (hs : Bool) (s : List Char) (h : s.all istBuchstabe = true) :
    formRichtig hs s = false := by
  have : ∀ l : List Char, l.all istBuchstabe = true → l.dropWhile istBuchstabe = [] := by
    intro l
    induction l with
    | nil => intro _; rfl
    | cons x xs ih =>
      intro hl
      simp only [List.all_cons, Bool.and_eq_true] at hl
      simp [hl.1, ih hl.2]
  simp [formRichtig, this s h]

/-! ## Anstößige Wunschkennzeichen (§ 48a Abs 2 lit d) -/

/-- Woraus ein Wunschkennzeichen, allein oder mit der Behördenbezeichnung, anstößig oder lächerlich
    sein kann. -/
structure Anstoss where
  /-- Eine Buchstabenkombination ist anstößig oder lächerlich. -/
  buchstaben : Bool := false
  /-- Eine reine Ziffernkombination ist anstößig oder lächerlich (etwa „88“). -/
  ziffern : Bool := false
  /-- Die Buchstaben-Ziffernkombination ist anstößig oder lächerlich. -/
  kombination : Bool := false
  deriving DecidableEq, Repr

/-- § 48a Abs 2 lit d KFG, nach dem bloßen Wortlaut: Buchstabenkombinationen und Buchstaben-Ziffernkombinationen;
    reine Ziffernkombinationen nennt der Satz nicht. -/
def anstoessigWortlaut (a : Anstoss) : Bool := a.buchstaben || a.kombination

/-- § 48a Abs 2 lit d KFG nach VwGH Ro 2023/11/0016 (`.J03`): Auch Ziffernkombinationen allein sind
    erfasst.
    * @key 10011384/p48a/abs2/litd -/
def anstoessig (a : Anstoss) : Bool := anstoessigWortlaut a || a.ziffern

/-- Spannung: Eine anstößige reine Ziffernkombination („88“) ist nach dem Wortlaut kein Hindernis, nach
    dem VwGH schon; sonst unterscheiden sich beide nie. -/
theorem ziffern_spannung :
    anstoessigWortlaut { ziffern := true } = false ∧ anstoessig { ziffern := true } = true ∧
    anstoessigWortlaut { buchstaben := true } = true ∧ anstoessig { buchstaben := true } = true ∧
    anstoessigWortlaut {} = false ∧ anstoessig {} = false := by
  decide

/-- Befund: Die Rechtsprechung ist nie milder als der Wortlaut. -/
theorem rechtsprechung_nie_milder (a : Anstoss) (h : anstoessigWortlaut a = true) :
    anstoessig a = true := by
  simp [anstoessig, h]

/-! ## Zuweisung oder Reservierung eines Wunschkennzeichens (§ 48a Abs 2) -/

/-- Mängel, die der Zuweisung oder Reservierung entgegenstehen (§ 48a Abs 2 lit a bis d). -/
inductive Mangel where
  /-- lit a: Entspricht nicht der Form nach Verordnung. -/
  | form
  /-- lit b: Schon einem anderen Fahrzeug zugewiesen. -/
  | schonZugewiesen
  /-- lit b: Für eine andere Person reserviert. -/
  | fuerAndereReserviert
  /-- lit c: Vorbehaltenes Vormerkzeichen, Fahrzeug entspricht der Verwendungsbestimmung nicht. -/
  | vorbehalten
  /-- lit d: Lächerlich oder anstößig. -/
  | anstoessig
  deriving DecidableEq, Repr

/-- Der Antrag auf ein Wunschkennzeichen. -/
structure Antrag where
  /-- Entspricht der Form nach Verordnung (siehe `formRichtig`). -/
  formRichtig : Bool
  /-- Schon einem anderen Fahrzeug zugewiesen. -/
  schonZugewiesen : Bool := false
  /-- Für eine andere Person reserviert. -/
  fuerAndereReserviert : Bool := false
  /-- Vorbehalten, ohne dass das Fahrzeug der Verwendungsbestimmung entspricht. -/
  vorbehalten : Bool := false
  /-- Anstoß der Kombination. -/
  anstoss : Anstoss := {}
  deriving DecidableEq, Repr

/-- § 48a Abs 2 KFG: Die Mängel des Antrags.
    * @key 10011384/p48a/abs2/satz1
    * @key 10011384/p48a/abs2/lita
    * @key 10011384/p48a/abs2/litb
    * @key 10011384/p48a/abs2/litc
    * @key 10011384/p48a/abs2/litd -/
def maengel (a : Antrag) : List Mangel :=
  (if a.formRichtig then [] else [.form]) ++
  (if a.schonZugewiesen then [.schonZugewiesen] else []) ++
  (if a.fuerAndereReserviert then [.fuerAndereReserviert] else []) ++
  (if a.vorbehalten then [.vorbehalten] else []) ++
  (if anstoessig a.anstoss then [.anstoessig] else [])

/-- § 48a Abs 2 KFG: Ist das Wunschkennzeichen zuzuweisen oder zu reservieren? Nur ohne Mangel. -/
def zuzuweisen (a : Antrag) : Bool := (maengel a).isEmpty

/-- Befund: Zugewiesen wird nur ohne jeden Mangel. -/
theorem zuweisung_genau_ohne_mangel (a : Antrag) : zuzuweisen a = true ↔ maengel a = [] := by
  simp [zuzuweisen]

/-- Beispiele: ein einwandfreier Antrag, und je ein Antrag mit einem einzigen Mangel. -/
theorem zuweisung_beispiele :
    zuzuweisen { formRichtig := true } = true ∧
    maengel { formRichtig := false } = [.form] ∧
    maengel { formRichtig := true, schonZugewiesen := true } = [.schonZugewiesen] ∧
    maengel { formRichtig := true, fuerAndereReserviert := true } = [.fuerAndereReserviert] ∧
    maengel { formRichtig := true, vorbehalten := true } = [.vorbehalten] ∧
    maengel { formRichtig := true, anstoss := { ziffern := true } } = [.anstoessig] ∧
    zuzuweisen { formRichtig := true, anstoss := { ziffern := true } } = false := by
  decide

/-! ## Abgabe und Kostenbeitrag (§ 48a Abs 3, 4, 8a) -/

/-- § 48a Abs 3 Satz 1 und Abs 8a Satz 2 KFG: Abgabe (Verkehrssicherheitsbeitrag), 200 Euro in Cent.
    * @key 10011384/p48a/abs3/satz1
    * @key 10011384/p48a/abs8a/satz2 -/
def abgabeCent : Nat := 20000

/-- § 48a Abs 4 Satz 1 und Abs 8a Satz 5 KFG: Kostenbeitrag für die Administration, 14 Euro in Cent.
    * @key 10011384/p48a/abs4/satz1
    * @key 10011384/p48a/abs8a/satz5 -/
def kostenbeitragCent : Nat := 1400

/-- Gesamtkosten der Zuweisung oder Reservierung (Abs 3 und 4). -/
def zuweisungKostenCent : Nat := abgabeCent + kostenbeitragCent

/-- Gesamtkosten der Verlängerung (Abs 8a). -/
def verlaengerungKostenCent : Nat := abgabeCent + kostenbeitragCent

/-- Wie der Antrag ausgeht, soweit für die Rückzahlung von Belang. -/
inductive Ausgang where
  /-- Wunschkennzeichen zugewiesen. -/
  | zugewiesen
  /-- Antrag abgewiesen (Abs 3 Satz 3). -/
  | abgewiesen
  /-- Antrag zurückgezogen (Abs 3 Satz 3). Der Antrag auf Reservierung, der wegen unterbliebener Einzahlung
      binnen vier Wochen „als zurückgezogen“ gilt (Abs 3 Satz 5), gehört nicht hierher: Es wurde nichts
      eingezahlt, also ist nichts zurückzuzahlen. -/
  | zurueckgezogen
  /-- Reservierung nicht in Anspruch genommen und nach fünf Jahren erloschen (Abs 8 Satz 3 und 4). -/
  | reservierungErloschen
  deriving DecidableEq, Repr

/-- § 48a Abs 3 Satz 3 und Abs 8 Satz 4 KFG: Rückzuzahlende Abgabe in Cent, wenn sie eingezahlt war. Der
    Wortlaut nennt nur die Abgabe; vom Kostenbeitrag steht nichts, das Modell zahlt ihn nicht zurück.
    * @key 10011384/p48a/abs3/satz3
    * @key 10011384/p48a/abs8/satz4 -/
def rueckzahlung : Ausgang → Nat
  | .zugewiesen => 0
  | .abgewiesen => abgabeCent
  | .zurueckgezogen => abgabeCent
  | .reservierungErloschen => 0

/-- Befund: Zuweisung und Verlängerung kosten je 214 Euro, bei Abweisung oder Zurückziehung bekommt man
    200 Euro zurück, bei der erloschenen Reservierung nichts. -/
theorem zuweisung_kosten :
    zuweisungKostenCent = 21400 ∧ rueckzahlung .abgewiesen = 20000 ∧ rueckzahlung .zurueckgezogen = 20000 ∧
    rueckzahlung .zugewiesen = 0 ∧ rueckzahlung .reservierungErloschen = 0 := by
  decide

/-- Befund: Die Verlängerung kostet genau so viel wie die erste Zuweisung. -/
theorem verlaengerung_kosten : verlaengerungKostenCent = zuweisungKostenCent := rfl

/-- Befund: Rückgezahlt wird nie mehr als die Abgabe, also nie der ganze Betrag samt Kostenbeitrag. -/
theorem rueckzahlung_unter_gesamtkosten (a : Ausgang) : rueckzahlung a < zuweisungKostenCent := by
  cases a <;> decide

/-! ## Dauer, Verlängerung und Reservierung (§ 48a Abs 8, 8a, 3) -/

/-- § 48a Abs 8 Satz 1 KFG: Letzter Tag des Rechts nach der n-ten Verlängerung (n = 0: erste Laufzeit):
    15 Jahre je Laufzeit, bezogen auf den Jahrestag der ersten Zuweisung (Abs 8a Satz 1); `erste` ist der Tag
    der ersten Zuweisung, im Fall vorangegangener Reservierung der Tag der Bekanntgabe der Reservierung
    (Abs 8 Satz 1 und Abs 8a Satz 1).
    * @key 10011384/p48a/abs8/satz1 -/
def rechtEnde (erste : Datum) (verlaengerungen : Nat) : Tag :=
  (plusJahre erste (15 * (verlaengerungen + 1))).toTag

/-- § 48a Abs 8a Satz 1 KFG: Frühester Tag des Verlängerungsantrags: sechs Monate vor dem Erlöschen. -/
def verlaengerungFruehestens (erste : Datum) (verlaengerungen : Nat) : Tag :=
  (plusMonate erste (12 * 15 * (verlaengerungen + 1) - 6)).toTag

/-- § 48a Abs 8a Satz 1 KFG: Kann der Antrag an diesem Tag gestellt werden? Frühestens sechs Monate vor
    dem Erlöschen, spätestens am letzten Tag des Rechts (Annahme).
    * @key 10011384/p48a/abs8a/satz1 -/
def verlaengerungsantragZeitgerecht (erste : Datum) (verlaengerungen : Nat) (antrag : Tag) : Bool :=
  decide (verlaengerungFruehestens erste verlaengerungen ≤ antrag) &&
    decide (antrag ≤ rechtEnde erste verlaengerungen)

/-- Beispiele: Erste Zuweisung am 15. Jänner 2012: Das Recht endet am 15. Jänner 2027 und, nach einer
    Verlängerung, am 15. Jänner 2042. -/
theorem recht_beispiele :
    rechtEnde ⟨2012, 1, 15⟩ 0 = tagNr 2027 1 15 ∧ rechtEnde ⟨2012, 1, 15⟩ 1 = tagNr 2042 1 15 ∧
    rechtEnde ⟨2012, 2, 29⟩ 0 = tagNr 2027 2 28 := by
  decide

/-- Beispiele: Der Antrag geht ab 15. Juli 2026 bis 15. Jänner 2027, nicht am 14. Juli 2026 und nicht
    am 16. Jänner 2027. -/
theorem verlaengerung_beispiele :
    verlaengerungFruehestens ⟨2012, 1, 15⟩ 0 = tagNr 2026 7 15 ∧
    verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2026 7 15) = true ∧
    verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2026 12 6) = true ∧
    verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2027 1 15) = true ∧
    verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2026 7 14) = false ∧
    verlaengerungsantragZeitgerecht ⟨2012, 1, 15⟩ 0 (tagNr 2027 1 16) = false := by
  decide

/-- Befund: Ein zeitgerechter Antrag liegt nie nach dem Ende des Rechts. -/
theorem antrag_nie_nach_ende (erste : Datum) (n : Nat) (t : Tag)
    (h : verlaengerungsantragZeitgerecht erste n t = true) : t ≤ rechtEnde erste n := by
  simp only [verlaengerungsantragZeitgerecht, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- § 48a Abs 3 Satz 5 KFG: Letzter Tag für die Zahlung der Abgabe nach Bekanntgabe der Reservierung:
    vier Wochen, im Modell 28 Tage. -/
def zahlungsfristEnde (bekanntgabe : Datum) : Tag := bekanntgabe.toTag + 28

/-- § 48a Abs 3 Satz 5 KFG: Gilt der Antrag auf Reservierung als zurückgezogen? Wenn nicht binnen vier
    Wochen gezahlt wurde (`none`: gar nicht).
    * @key 10011384/p48a/abs3/satz5 -/
def reservierungGilt (bekanntgabe : Datum) (zahlung : Option Tag) : Bool :=
  match zahlung with
  | none => false
  | some z => decide (z ≤ zahlungsfristEnde bekanntgabe)

/-- § 48a Abs 8 Satz 3 KFG: Letzter Tag der nicht in Anspruch genommenen Reservierung: fünf Jahre ab
    Bekanntgabe.
    * @key 10011384/p48a/abs8/satz3 -/
def reservierungEnde (bekanntgabe : Datum) : Tag := (plusJahre bekanntgabe 5).toTag

/-- Beispiele: Bekanntgabe am 1. Dezember 2026: Zahlung bis 29. Dezember 2026 genügt, am 30. nicht; die
    Reservierung endet am 1. Dezember 2031. -/
theorem reservierung_beispiele :
    reservierungGilt ⟨2026, 12, 1⟩ (some (tagNr 2026 12 29)) = true ∧
    reservierungGilt ⟨2026, 12, 1⟩ (some (tagNr 2026 12 30)) = false ∧
    reservierungGilt ⟨2026, 12, 1⟩ none = false ∧
    reservierungEnde ⟨2026, 12, 1⟩ = tagNr 2031 12 1 := by
  decide

/-- Ergebnis eines Verlängerungsantrags. -/
inductive Verlaengerung where
  /-- Die Zulassungsstelle nimmt die Verlängerung vor (Abs 8a Satz 3). -/
  | zulassungsstelleVerlaengert
  /-- Altfall nach § 132 Abs 30: Der Antrag wird der Behörde vorgelegt; verlängert wird nicht. -/
  | vorlageAnBehoerdeKeineVerlaengerung
  /-- Der Antrag ist nicht zeitgerecht (zu früh oder nach dem Erlöschen). -/
  | nichtZeitgerecht
  deriving DecidableEq, Repr

/-- § 48a Abs 8a und § 132 Abs 30 KFG: Entscheidung über den Verlängerungsantrag. Ein vor der Novelle
    BGBl. I Nr. 72/2015 zugewiesenes Wunschkennzeichen, das nach neuem Recht anstößig ist, wird nicht
    verlängert.
    * @key 10011384/p48a/abs8a/satz3
    * @key 10011384/p132/abs30/satz2
    * @key 10011384/p132/abs30/satz3 -/
def verlaengerungEntscheidung (erste : Datum) (n : Nat) (antrag : Tag) (vorNovelle72 : Bool)
    (a : Anstoss) : Verlaengerung :=
  if !verlaengerungsantragZeitgerecht erste n antrag then .nichtZeitgerecht
  else if vorNovelle72 && anstoessig a then .vorlageAnBehoerdeKeineVerlaengerung
  else .zulassungsstelleVerlaengert

/-- Befund: Beispiele für alle drei Ausgänge; das Übergangsrecht trifft nur alte anstößige
    Wunschkennzeichen. -/
theorem verlaengerung_entscheidung :
    verlaengerungEntscheidung ⟨2012, 1, 15⟩ 0 (tagNr 2026 12 6) true {} = .zulassungsstelleVerlaengert ∧
    verlaengerungEntscheidung ⟨2012, 1, 15⟩ 0 (tagNr 2026 12 6) true { ziffern := true }
      = .vorlageAnBehoerdeKeineVerlaengerung ∧
    verlaengerungEntscheidung ⟨2012, 1, 15⟩ 0 (tagNr 2026 12 6) false { ziffern := true }
      = .zulassungsstelleVerlaengert ∧
    verlaengerungEntscheidung ⟨2012, 1, 15⟩ 0 (tagNr 2026 1 6) true {} = .nichtZeitgerecht := by
  decide

/-! ## Wechselkennzeichen (§ 48 Abs 2) -/

/-- Die Obergruppen des § 3 Abs 1 KFG. -/
inductive Obergruppe where
  /-- Z 1: Fahrzeuge der Klasse L1e bis L5e (Krafträder und Ähnliche). -/
  | l1bis5
  /-- Z 2: Kraftwagen. -/
  | kraftwagen
  /-- Z 3: Selbstfahrende Arbeitsmaschinen und Sonderkraftfahrzeuge. -/
  | arbeitsmaschinen
  /-- Z 4: Anhänger. -/
  | anhaenger
  deriving DecidableEq, Repr

/-- § 48 Abs 2 KFG: Ein Wechselkennzeichen gibt es nur für Fahrzeuge der Obergruppen Z 1, 2 oder 4. -/
def wechselfaehig : Obergruppe → Bool
  | .arbeitsmaschinen => false
  | _ => true

/-- § 48 Abs 2 Satz 1 KFG: Ist auf Antrag ein Wechselkennzeichen zuzuweisen? Für je zwei oder drei
    Fahrzeuge desselben Antragstellers, alle in derselben wechselfähigen Obergruppe, mit Tafeln desselben
    Formats und derselben Ausgestaltung. Die Zahl und die Obergruppen nimmt der Aufrufer als Liste.
    * @key 10011384/p48/abs2/satz1 -/
def wechselkennzeichenZuzuweisen (fahrzeuge : List Obergruppe) (tafelnGleich : Bool) : Bool :=
  decide (fahrzeuge.length = 2 ∨ fahrzeuge.length = 3) &&
    (match fahrzeuge with
      | [] => false
      | g :: rest => wechselfaehig g && rest.all (fun h => decide (h = g))) &&
    tafelnGleich

/-- § 48 Abs 2 Satz 2 KFG: Das Wechselkennzeichen darf zur selben Zeit nur auf einem Fahrzeug geführt
    werden. `fahrzeugeMitTafel` ist die Zahl der Fahrzeuge, die es gerade führen.
    * @key 10011384/p48/abs2/satz2 -/
def wechselGleichzeitig (fahrzeugeMitTafel : Nat) : Bool := decide (fahrzeugeMitTafel ≤ 1)

/-- Beispiele: zwei Pkw oder ein Pkw, ein Motorrad geht nicht (andere Obergruppe), vier Fahrzeuge nicht,
    Arbeitsmaschinen nicht, ungleiche Tafeln nicht; gleichzeitig höchstens eines. -/
theorem wechsel_beispiele :
    wechselkennzeichenZuzuweisen [.kraftwagen, .kraftwagen] true = true ∧
    wechselkennzeichenZuzuweisen [.l1bis5, .l1bis5, .l1bis5] true = true ∧
    wechselkennzeichenZuzuweisen [.kraftwagen, .l1bis5] true = false ∧
    wechselkennzeichenZuzuweisen [.kraftwagen] true = false ∧
    wechselkennzeichenZuzuweisen [.kraftwagen, .kraftwagen, .kraftwagen, .kraftwagen] true = false ∧
    wechselkennzeichenZuzuweisen [.arbeitsmaschinen, .arbeitsmaschinen] true = false ∧
    wechselkennzeichenZuzuweisen [.kraftwagen, .kraftwagen] false = false ∧
    wechselGleichzeitig 1 = true ∧ wechselGleichzeitig 2 = false := by
  decide

/-! ## Kennzeichentafeln (§ 49) -/

/-- Die Farben der Tafeln. -/
inductive Farbe where
  | weiss
  | schwarz
  | rot
  | blau
  | gruen
  deriving DecidableEq, Repr

/-- Die Tafelarten nach § 49 Abs 4 Z 1 bis 5. -/
inductive Tafelart where
  /-- Z 1: Kraftwagen, Motorräder, Motordreiräder und Anhänger (Regelfall). -/
  | regel
  /-- Z 2: Motorfahrräder, vierrädrige Leichtkraftfahrzeuge, Anhänger nach Abs 3. -/
  | mopedUndLeicht
  /-- Z 3: Vorübergehend zugelassene Fahrzeuge und Probefahrtkennzeichen. -/
  | vorUebergehendOderProbefahrt
  /-- Z 4: Überstellungskennzeichen. -/
  | ueberstellung
  /-- Z 5: Reiner Elektroantrieb oder Wasserstoff-Brennstoffzelle. -/
  | emissionsfrei
  deriving DecidableEq, Repr

/-- § 49 Abs 4 Satz 3 KFG: Farbe des Grundes und der Schriftzeichen. -/
def Tafelart.farben : Tafelart → Farbe × Farbe
  | .regel => (.weiss, .schwarz)
  | .mopedUndLeicht => (.rot, .weiss)
  | .vorUebergehendOderProbefahrt => (.blau, .weiss)
  | .ueberstellung => (.gruen, .weiss)
  | .emissionsfrei => (.weiss, .gruen)

/-- Befund: Alle fünf Tafelarten haben verschiedene Farbkombinationen. -/
theorem tafel_beispiele :
    Tafelart.regel.farben = (.weiss, .schwarz) ∧ Tafelart.emissionsfrei.farben = (.weiss, .gruen) ∧
    Tafelart.regel.farben ≠ Tafelart.emissionsfrei.farben ∧
    Tafelart.mopedUndLeicht.farben = (.rot, .weiss) ∧
    Tafelart.vorUebergehendOderProbefahrt.farben = (.blau, .weiss) ∧
    Tafelart.ueberstellung.farben = (.gruen, .weiss) := by
  decide

/-- Fahrzeugarten für die Anbringung der Tafeln (§ 49 Abs 6). -/
inductive Fahrzeugart where
  /-- Kraftwagen und dreirädrige Kraftfahrzeuge mit geschlossenem kabinenartigem Aufbau (Z 1). -/
  | kraftwagen
  /-- Motorfahrräder, Motorräder, Zugmaschinen und Ähnliche (Z 2). -/
  | motorrad
  /-- Anhänger (Z 2). -/
  | anhaenger
  deriving DecidableEq, Repr

/-- § 49 Abs 6 KFG: Zahl der Kennzeichentafeln am Fahrzeug: Kraftwagen vorne und hinten (zwei), die anderen
    nur hinten (eine). Weitere sind unzulässig. -/
def tafelnAmFahrzeug : Fahrzeugart → Nat
  | .kraftwagen => 2
  | .motorrad => 1
  | .anhaenger => 1

/-- § 49 Abs 6 KFG: Ist die Zahl der angebrachten Tafeln richtig? Genau die vorgeschriebene Zahl. -/
def anbringungKorrekt (f : Fahrzeugart) (angebracht : Nat) : Bool := decide (angebracht = tafelnAmFahrzeug f)

/-- Beispiele: Ein Pkw mit nur einer Tafel ist falsch ausgestattet, ein Anhänger mit zwei Tafeln auch. -/
theorem tafeln_am_fahrzeug_beispiele :
    anbringungKorrekt .kraftwagen 2 = true ∧ anbringungKorrekt .kraftwagen 1 = false ∧
    anbringungKorrekt .motorrad 1 = true ∧ anbringungKorrekt .anhaenger 2 = false := by
  decide

/-- § 49 Abs 4a Satz 6 KFG: Letzter Tag, an dem die neuen Tafeln abgeholt werden können: sechs Monate
    nach Einbringung des Antrags (Annahme: einschließlich des Tages mit gleicher Zahl). -/
def abholfristEnde (antrag : Datum) : Tag := (plusMonate antrag 6).toTag

/-- Beispiel: Antrag am 31. August 2026: Die Frist endet am 28. Februar 2027 (der Tag fehlt im Februar). -/
theorem abholfrist_beispiel :
    abholfristEnde ⟨2026, 8, 31⟩ = tagNr 2027 2 28 ∧ abholfristEnde ⟨2026, 12, 6⟩ = tagNr 2027 6 6 := by
  decide

/-! ## Deckkennzeichen: Novelle 2026 (§ 48 Abs 1 letzter Satz) -/

/-- Die zwei Fassungen: bis 29. Juli 2026 und ab 30. Juli 2026. -/
inductive Fassung where
  | bis29Juli2026
  | ab30Juli2026
  deriving DecidableEq, Repr

/-- Bereiche, für die mehrere Deckkennzeichen pro Fahrzeug zugewiesen werden können. -/
inductive Bereich where
  | sicherheitsdienst
  | militaerpolizeiOderNachrichtendienst
  | bundesfinanzverwaltung
  | andere
  deriving DecidableEq, Repr

/-- § 48 Abs 1 letzter Satz KFG: Dürfen mehrere Deckkennzeichen pro Fahrzeug zugewiesen werden?
    * @key 10011384/p48/abs1/s1 -/
def mehrereDeckkennzeichen : Fassung → Bereich → Bool
  | _, .sicherheitsdienst => true
  | .ab30Juli2026, .militaerpolizeiOderNachrichtendienst => true
  | .ab30Juli2026, .bundesfinanzverwaltung => true
  | _, _ => false

/-- Befund: Die Novelle erweitert nur; keine Gruppe verliert das Recht auf mehrere Deckkennzeichen. -/
theorem deckkennzeichen_novelle :
    mehrereDeckkennzeichen .bis29Juli2026 .bundesfinanzverwaltung = false ∧
    mehrereDeckkennzeichen .ab30Juli2026 .bundesfinanzverwaltung = true ∧
    mehrereDeckkennzeichen .bis29Juli2026 .sicherheitsdienst = true ∧
    mehrereDeckkennzeichen .ab30Juli2026 .andere = false ∧
    (∀ b, mehrereDeckkennzeichen .bis29Juli2026 b = true → mehrereDeckkennzeichen .ab30Juli2026 b = true) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro b h
  cases b <;> simp_all [mehrereDeckkennzeichen]

end AustrianLawLean.KFG.Kennzeichen
