# Review: Entscheidungsbäume Sozialversicherung 13 bis 16 (Branch `baum-sv4`, Commit 354fc39c0)

Unabhängiges Lesen der elf Bilder, vier Seiten und der Änderung in `ASVG/Auszahlung104` gegen den Normtext. Nichts gebaut, nichts geändert. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 8 · K2: 5 · K3: 7 · K4: 6**

Kästen stehen in `ASVG/Diagramm*.lean` (Zeile genannt) und `site/dot/*.dot`.

## K1: falsches Rechtsergebnis

1. **Unfallversicherung: „kein Übergangsgeld“ ist falsch.** `DiagrammRehaKur.lean:183–188` (`u-vorher`, `u-pension`), Bild 3. Wer nach einem Arbeitsunfall eine Ausbildung der AUVA macht, antwortet bei „berufliche Ausbildung der Pensionsversicherung?“ nein und liest „Noch nicht oder gar nicht: nur bei Reha der PVA“; Pensionisten lesen „Kein Übergangsgeld“.
   § 199 Abs 1: „Der Unfallversicherungsträger hat dem Versehrten für die Dauer einer Ausbildung gemäß § 198 Abs. 2 Z. 1 ein Übergangsgeld zu leisten.“ Abs 3 rechnet eine Pension wegen geminderter Arbeitsfähigkeit nur an. § 195 Abs 1 gibt bei Anstalts- und Kurpflege der Unfallheilbehandlung Familien- oder Taggeld.
   Vorschlag: erste Frage „Arbeitsunfall oder Berufskrankheit (AUVA)?“ → eigener Kasten (Ausbildung: Übergangsgeld § 199; Anstaltsaufenthalt: Familien- oder Taggeld § 195; bei der AUVA fragen).
2. **Zuzahlung nach Arbeitsunfall.** `DiagrammRehaKur.lean:141–146`, Bild 2 („Bei Unterbringung auf Rechnung des Trägers“). Wer auf Rechnung der AUVA untergebracht ist, landet bei „11,06 € … 26,87 € je Tag, im Voraus“. Eine Zuzahlung ordnen § 154a Abs 7, § 155 Abs 3, § 302 Abs 4 und § 307d Abs 6 nur für Kranken- und Pensionsversicherung an; § 189 nennt keine.
   Vorschlag: erste Frage oder Überschrift „Bei der Unfallversicherung (AUVA): keine Zuzahlung nach diesen Regeln“.
3. **Abzug „nicht erlaubt“, obwohl erlaubt.** `DiagrammRueckforderung.lean:156–163` (`vor` → `a-kein`), Bild 3.
   (a) § 103 Abs 1 Z 4 („die sich aus der Anwendung des § 92 ergebenden Unterschiedsbeträge“, Anteilspension) fehlt in der Frage, obwohl der Kommentar in `LageA` ihn nennt. (b) Pfändung oder Krankenversicherungsbeitrag von der Pension führen ebenfalls zu „§ 103 erlaubt diesen Abzug nicht … klagen Sie“; sie beruhen nicht auf § 103.
   Vorschlag: Frage um „Nachrechnung einer Anteilspension (Teilpension mit Erwerbseinkommen)“ ergänzen; `a-kein`: „Nach § 103 nicht. Pfändung, Krankenversicherungsbeitrag und Steuer folgen anderen Regeln. Sonst Bescheid verlangen.“
4. **Mitversicherung Pflegender: „verschwägert“ fehlt.** `DiagrammPflegeSv.lean:126` (`mit`): „sind Partner oder verwandt?“. § 123 Abs 7a Satz 2: „in gerader Linie oder bis zum vierten Grad der Seitenlinie verwandt oder verschwägert sind, ferner Wahl-, Stief- und Pflegekinder, Wahl-, Stief- und Pflegeeltern sowie die übrigen Angehörigen nach Abs. 7“. Die pflegende Schwiegertochter antwortet nein und kommt zur Selbstversicherung mit Beitrag (`k-norm`). Derselbe Fehler stand schon im Review zu den Bäumen 7 bis 9 (K1-6).
   Vorschlag: „Ehegatte/Partner, verwandt oder verschwägert (auch Schwieger-, Stief-, Pflegeverhältnis)“.
5. **„So nicht“ bei Spitalsaufenthalt der gepflegten Person.** `DiagrammPflegeSv.lean:87` (`haus` → `p-nein`): „Pflegen Sie zu Hause …?“. § 18b Abs 1 Satz 3: „Die Pflege in häuslicher Umgebung wird durch einen zeitweiligen stationären Pflegeaufenthalt der pflegebedürftigen Person nicht unterbrochen.“ Weder Kasten noch Seite sagen das (auch § 77 Abs 6 Satz 2 hat die Regel).
   Vorschlag: „(auch wenn die Person vorübergehend stationär ist)“.
6. **§ 18a: „Ja“ ohne zwei Ausschlüsse.** `DiagrammPflegeSv.lean:84, 94` (`kbed` → `p-kind`). § 18a Abs 2 Z 2 schließt die Zeit einer Ausnahme nach § 5 Abs 1 Z 3 oder eines Ruhegenusses daraus aus (öffentlich-rechtliche Dienstverhältnisse); Z 4 eine eigene Selbstversicherung für einen anderen Pflegefall oder nach § 18b. Die Frage nennt nur eigene Pension und „niemand sonst“. Eine pragmatisierte Beamtin liest „Ja: Selbstversicherung nach § 18a“.
   Vorschlag: „kein Beamtenverhältnis oder Ruhegenuss, keine andere Pflege-Selbstversicherung“.
7. **Falsches „Verjährt“.** `DiagrammRueckforderung.lean:82, 99` (`verj` → `g-verj`): „Weiß die Kasse oder PVA seit mehr als 3 Jahren …?“. § 107 Abs 2 lit b zählt ab Kenntnis bis zur Geltendmachung, nicht bis heute. Wurde binnen drei Jahren ein Bescheid erlassen oder wird aus ihm noch abgezogen oder eingetrieben, ist die Forderung nicht deshalb verjährt, weil die Kenntnis heute länger zurückliegt.
   Vorschlag: „Waren beim ersten Bescheid oder der ersten Aufforderung schon mehr als 3 Jahre vergangen, seit …?“ mit „unklar“.
8. **Wiedereinsetzung nur „unverschuldet“.** `DiagrammRueckforderung.lean:133` (`b-spaet`): „Unverschuldet gehindert?“. § 146 Abs 1 Satz 2 ZPO: Verschulden „hindert die Bewilligung der Wiedereinsetzung nicht, wenn es sich nur um einen minderen Grad des Versehens handelt“. Widerspricht `sv-bescheid-versaeumt` („höchstens ein kleines Versehen“); wer ein kleines Versehen hat, lässt die Frist verstreichen.
   Vorschlag: „Höchstens ein kleines Versehen? Binnen 14 Tagen ab Wegfall des Hindernisses … Klage gleich mit.“

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch, Lücke

1. **Weiterversicherung mit Bundesbeitrag nur dort gezeigt, wo sie nicht geht.** `DiagrammPflegeSv.lean:98` (`p-nein`). Dorthin kommt, wer *nicht* erheblich beansprucht ist (oder nicht zu Hause pflegt); § 77 Abs 6 verlangt „gänzlicher Beanspruchung … in häuslicher Umgebung“, also mehr. Wer den Job aufgegeben hat und gänzlich beansprucht ist, landet bei `p-ang` und erfährt nichts von § 77 Abs 6.
   Vorschlag: Hinweis in `p-ang` und auf der Seite; aus `p-nein` streichen.
2. **Ursächlichkeit fehlt.** `DiagrammRueckforderung.lean:89` (`grund`): „… eine Meldung versäumt …“. § 107 Abs 1 verlangt, dass der Empfänger „den Bezug durch“ diese Gründe „herbeigeführt hat“. Eine versäumte Meldung ohne Folge für den Bezug führt im Baum zu „Rückforderung möglich“.
   Vorschlag: „Haben Sie dadurch zu viel bekommen, dass …“.
3. **„Widersprechen Sie“.** `DiagrammRueckforderung.lean:98` (`g-kein`). Widerspruch gibt es nach `sv-bescheid-diagramm` nur beim Pensionskonto (§ 367a); gegen den Rückforderungsbescheid ist zu klagen. Wer einen „Widerspruch“ schreibt, versäumt die Klagefrist.
   Vorschlag: „Bestreiten Sie: Bescheid verlangen und binnen der Frist klagen (Bild 2).“
4. **Zwei Funktionen, zwei Antworten.** `Auszahlung104.lean:336`: `verzichtOderRatenErlaubt` gibt für Urteile vor dem 1. Mai 2022 `nein` (Verzicht) bzw. die Würdigung (Raten); `ASGG.Sozialurteil89.nachsichtMoeglich` gibt für dieselben Urteile `offen`. Außerdem rechnen beide § 89 Abs 4. Heutige Rechtslage und Anknüpfung an den Urteilstag passen zu RS0134885.
   Vorschlag: Zweig `some u` über `nachsichtMoeglich` führen oder die Abweichung begründen. Aufrufer: nur der eigene Beispielsatz und `DiagrammRueckforderung.zuviel_bescheid_wie_modell`; beide passen zur neuen Signatur.
5. **Entgeltfortzahlung bei Kur.** `site/sv-reha-diagramm.md:28`: Der Satz sagt zuerst allgemein, Kur- und Reha-Aufenthalte stünden einer Krankheit gleich, und dann „für Angestellte fragen Sie die Arbeiterkammer“. § 2 Abs 2 EFZG gilt für Angestellte nicht (§ 1 Abs 2 Z 1 EFZG); § 8 AngG nennt Kur nicht.
   Vorschlag: „Für Arbeiter … (§ 2 Abs 2 EFZG). Für Angestellte nennt § 8 AngG die Kur nicht; er zahlt bei Krankheit oder Unglücksfall sechs bis zwölf Wochen voll und vier Wochen halb. Ob Ihre Kur darunter fällt, ist nach dem Text offen.“

## K3: fehlende Prüfung oder fehlender Inhalt

1. **Wiedereingliederung ohne Entgelt und Abfertigung.** § 13a Abs 6 AVRAG (aliquotes Entgelt nach § 3 EFZG, keine Rückforderung bei vorzeitigem Ende) und § 13a Abs 8 mit § 11 Abs 4 (Abfertigung und Urlaubsersatz nach dem Entgelt vor Antritt) fehlen in Bildern und Seite.
2. **Anfechtung bei Ablehnung.** § 15 Abs 1 AVRAG schützt auch die Kündigung wegen der *Ablehnung* einer Vereinbarung nach § 13a (der Autor nennt das in seiner Tabelle). `e-anf`, `g-kein` und die Seite sagen nur „weil Sie sie wollten“.
3. **Fristen ohne Beginn oder Verschiebung.** `w-ber` „binnen 3 Monaten ab dem Bescheid“ (§ 67 Abs 2: „ab Zustellung“); `w-unfall` „binnen 4 Wochen“ ohne Beginn. Bild 2 der Rückforderung und die Seite sagen nichts zu Wochenende, Feiertag und längerer Belehrung (`sv-bescheid-diagramm` tut es). `g-spaet` („Nicht mehr“) nennt die rückwirkende Vereinbarung nach RS0132679 nicht (nur die Seite).
4. **Abzug ohne Gegenwehr.** `a-haelfte`: kein Hinweis auf Bescheid und Klage (§ 367 Abs 2, § 71 Abs 1) und auf die Verjährung (§ 103 Abs 1 Z 1 und 2).
5. **Tatsachenfragen ohne „unklar“.** `verj`, `nach`, `kbed`: Wer nicht weiß, seit wann die Kasse Bescheid weiß, kommt nicht weiter. Die Überschrift von Bild 1 hilft, bei `verj` wäre ein Pfeil nötig.
6. **Mitversicherung bei Pflege.** § 123 Abs 1 Z 1 (gewöhnlicher Aufenthalt im Inland), Abs 9 und 10 (bestimmte Selbständige, Auslandsarbeit, internationale Organisation) werden weder gefragt noch genannt. „Naher Angehöriger“ (§ 18b) wird im Bild nicht gefragt, nur auf der Seite erwähnt.
7. **Vergleichssätze.** Kein Modellvergleich für `w-unfall`, `b-verlangen`, `b-spaet` (dazu nur `klagefrist`), den Unterschiedsbetrag in Bild 3 und die Ursächlichkeit. Alle K1 liegen in Frage- oder Kastentexten und machen keinen Satz rot.

## K4: Text

1. `e-kg` „Dann erhöhtes Krankengeld“: § 143d Abs 4 Satz 2: Es gebührt weiter das Wiedereingliederungsgeld, „in Höhe des erhöhten Krankengeldes“.
2. `site/sv-wiedereingliederung-diagramm.md:28` „Die Frist für die Anfechtung ist kurz“: Das Modul sagt, § 15 Abs 1 nenne keine Frist. Besser: „Eine Frist nennt das Gesetz hier nicht; warten Sie nicht.“
3. `site/sv-rueckforderung-diagramm.md:5` nennt §§ 67, 71, 89 ASGG; die Klage gegen den Rückersatz regelt § 69 (mit § 67 Abs 2 sinngemäß), § 67 Abs 1 erfasst Z 2 nicht. Vier Wochen und drei Monate stimmen.
4. `u-ueber` „Anderes Einkommen wird angerechnet“: § 306 Abs 4 nennt Erwerbseinkommen, Wiedereingliederungsgeld, AlVG-Leistungen und AMS-Beihilfe.
5. `site/sv-pflege-diagramm.md:25`: Bei § 18a ist der Wegfall der erhöhten Familienbeihilfe zu melden (§ 18a Abs 6), bei § 18b das Ende der Pflege.
6. `Auszahlung104`, Spannung „Nachsicht durch das Gericht“: § 98 Abs 31 ASGG (Klage nach dem 30. April 2022) und die Abweichung davon durch RS0134885 nicht erwähnt.

## Wortvergleich (Stelle gegen Kasten)

| Funktion, Bild | Stelle | Ergebnis |
| --- | --- | --- |
| `vereinbarungWirksam`, `antrittRechtzeitig`, Bild 13/1 | § 13a Abs 1, 8 AVRAG; § 14c Abs 4 | 6 Wochen, 3 Monate, Saisonbetrieb, ¼ bis ½, 12 Stunden, 1 Monat, Sperrfälle stimmen; K3-1, K3-3 |
| `sperreVorbei`, `anspruch`, Bild 13/2 | § 13a Abs 1, 4; § 143d Abs 1, 5 | 1 bis 3 Monate, zweimal, 9 und 18 Monate stimmen |
| `beiErkrankung`, `anfechtung15`, Bild 13/3 | § 13a Abs 1, 7; § 15; § 143d Abs 4 | 3 Wochen, mehr als 50 % stimmen; K3-2, K4-1 |
| `pflegeSelbstversicherung`, `selbstversicherungKindPflege`, `tragung` | §§ 18a, 18b, 77 Abs 6 bis 8, 669 Abs 3 | Stufe 3, 40 Jahre, 120 Monate, 2 Wochen, Beitragsträger stimmen; K1-5, K1-6, K2-1 |
| `pflegend`, `selbstversicherungKv` | § 16 Abs 2a, 2b, 3; § 123 Abs 7a | Stufe 3, ganz überwiegend, 6 Wochen stimmen; K1-4, K3-6 |
| `tatbestand`, `nichtVerjaehrt`, `rueckforderung` | § 107 Abs 1, 2 | Gründe, Sachleistungen, Untätigkeit stimmen; K1-7, K2-2 |
| `verzichtOderRatenErlaubt`, `nachsichtMoeglich` | § 107 Abs 3; § 89 Abs 4 ASGG | Wortlaut stimmt; Abs 4 setzt die Abweisung wegen Rückersatzpflicht (§ 65 Abs 1 Z 2) voraus, gleich aus welchem Grund, Abs 1 bis 3 sind dafür nicht einschlägig; K2-4 |
| `klagefrist`, Bild 15/2 | §§ 67 Abs 2, 69, 71 Abs 1 ASGG; § 367 | 4 Wochen, 3 Monate, Außerkrafttreten stimmen; K1-8, K3-3 |
| `aufrechenbar`, `aufrechnungZulaessig` | § 103 Abs 1, 2 | Hälfte, 90 %, 1 177,55 / 1 216,41 € stimmen; K1-3, K3-4 |
| `kur`, `reha`, `medizinische`/`berufliche Rehabilitation` | §§ 154a, 155, 253e, 253f, 270b, 307d | Ermessen und Anspruch stimmen; K3-3 |
| `zuzahlung` | § 154a Abs 7 und Verweise | Grenzen 1 889,77/2 471,16 (1 932,95/2 514,34), Beträge 2026 laut Anmerkung, 2027 laut Modell, 28 Tage stimmen; K1-2 |
| `uebergangsgeldDemGrunde`, `abWoche27` | § 306 Abs 1, 3, 4 | Ausschluss, 27. Woche, Mindestmaß stimmen; K1-1, K4-4 |

Keine weiteren Widersprüche zu `sv-invaliditaet`-, `sv-krankengeld`- und `angehoerige-pflege`-Diagramm gefunden (grob über Stichworte geprüft).

## Werkzeuge

`vorpruefung.py --gegen main`: 0 Hinweise. `stellen.py`: 0 Fehler (218 Warnungen Bestand). `hinweise.py` (fünf Module): 0/0. `zitate.py --offline`: OK, 1 Dokument ohne Text im Zwischenspeicher. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze`: keine Meldung zum Paket.

## Nicht geprüft

Kein Build, keine Mutation, kein Gate, keine SVG-Ansicht. Judikatur: nur wenige Rechtssatzsuchen (§ 69 ASGG, Kur bei Angestellten: kein Treffer); RS0116252, RS0132679, RS0134885 und die VwGH-Erkenntnisse nur über die Modultexte. Beträge 2027 nicht gegen das BGBl gelesen. § 14c Abs 4 sinngemäß, Satzungen, Richtlinien, EU-Recht.
