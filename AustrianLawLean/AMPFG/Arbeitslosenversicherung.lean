import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Arbeitslosenversicherungsbeitrag, Geringverdienerstaffel und Übergang (§§ 2, 2a, 11 Abs 6 AMPFG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. AMPFG § 2 (`NOR40257466`, ab 1. Jänner 2027 im RIS
gleichlautend), § 2a (`NOR40227682`, tritt mit Ablauf des 31. Dezember 2026 außer Kraft, ab 1. Jänner 2027 im RIS nicht mehr
abrufbar), § 11 Abs 6 (`NOR40280212`, Übergang). Beide Rechtslagen sind modelliert: 2026 die Staffel nach § 2a, ab 2027
die Übergangsregel nach § 11 Abs 6 (Muster `Aenderungen`). Dazu kommt § 11 Abs 7 aus BGBl. I Nr. 138/2026 (kundgemacht am
29. Dezember 2026, am 30. Dezember 2026 im RIS noch nicht konsolidiert, in Kraft 1. Jänner 2027 nach § 10 Abs 89), Wortlaut
der Kundmachung: *§ 2a Abs. 5 in Verbindung mit § 2a Abs. 1 und 2 in der Fassung vor dem Budgetbegleitgesetz 2027-2028,
BGBl. I Nr. 62/2026, ist in den Jahren 2027 bis einschließlich 2030 mit der Maßgabe anzuwenden, dass der
Arbeitslosenversicherungsbeitrag 4,43 % beträgt.* Der Zuschlag zum Dienstgeberanteil nach dem IESG steht in
`IESG.Zuschlag`.

Zitate:
* **§ 2 Abs 1 Satz 1 und 2 AMPFG:** „Zur Finanzierung der Arbeitsmarktpolitik des Bundes wird ein
  Arbeitslosenversicherungsbeitrag von allen Personen, die der Arbeitslosenversicherungspflicht gemäß § 1 des
  Arbeitslosenversicherungsgesetzes 1977 (AlVG) oder der Arbeitslosenversicherung gemäß § 3 AlVG unterliegen, und den
  Dienstgebern pflichtversicherter Personen eingehoben. Der Arbeitslosenversicherungsbeitrag beträgt für Lehrlinge 2,3 vH
  und für die übrigen Versicherten 5,9 vH der Beitragsgrundlage.“
* **§ 2 Abs 1 Satz 3 und 4 AMPFG:** „Die Beitragsgrundlage für Pflichtversicherte entspricht der nach dem Allgemeinen
  Sozialversicherungsgesetz (ASVG), BGBl. Nr. 189/1955, geltenden allgemeinen Beitragsgrundlage bis zur Höhe der gemäß § 45
  ASVG festgelegten Höchstbeitragsgrundlage. Beitragsgrundlage für gemäß § 3 Abs. 1 AlVG versicherte Personen ist nach Wahl
  der versicherten Person ein Viertel, die Hälfte oder drei Viertel der Höchstbeitragsgrundlage gemäß § 48 des Gewerblichen
  Sozialversicherungsgesetzes (GSVG), BGBl. Nr. 560/1978.“
* **§ 2 Abs 3 Satz 1 AMPFG:** „Der Arbeitslosenversicherungsbeitrag (Sonderbeitrag) ist vom Versicherten und vom Dienstgeber,
  soweit in den Abs. 4 bis 6 nichts anderes bestimmt ist, zu gleichen Teilen zu tragen.“
* **§ 2 Abs 5 Satz 1 AMPFG:** „Der Arbeitslosenversicherungsbeitrag ist vom selbständig Erwerbstätigen und von sonstigen
  gemäß § 3 AlVG Versicherten zur Gänze zu tragen.“
* **§ 2a Abs 1 bis 3 AMPFG (bis 31. Dezember 2026):** „Abweichend von § 2 beträgt der vom Arbeitnehmer zu tragende Anteil des
  Arbeitslosenversicherungsbeitrages bei einer monatlichen Beitragsgrundlage 1. bis 1 648 € 0 vH, 2. über 1 648 bis 1 798 €
  1 vH, 3. über 1 798 bis 1 948 € 2 vH. (2) Die Beträge gemäß Abs. 1 Z 1 bis 3 sind jährlich mit der Aufwertungszahl gemäß
  § 108a ASVG zu vervielfachen und kaufmännisch auf volle Eurobeträge zu runden. (3) Der vom Dienstgeber zu tragende Anteil
  beträgt abweichend von § 2 Abs. 3 die Hälfte des gemäß § 2 Abs. 1 und 2 geltenden Arbeitslosenversicherungsbeitrages
  (Sonderbeitrages).“
* **§ 2a Abs 5 AMPFG:** „Abs. 1 und 2 gelten für selbständig Erwerbstätige und sonstige gemäß § 3 AlVG Versicherte mit der
  Maßgabe, dass bei einer innerhalb der jeweiligen Betragsgrenzen liegenden Beitragsgrundlage an Stelle des vom
  Arbeitnehmer zu tragenden Anteils die Hälfte des Arbeitslosenversicherungsbeitrages entsprechend vermindert wird.“
* **§ 11 Abs 6 AMPFG:** „§ 2a samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft. § 2a Abs. 1 bis 4 und 7 ist
  für zum 31. Dezember 2026 aufrechte Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der gemäß § 2a Abs. 1 zum
  31. Dezember 2026 geltende Beitragssatz im jeweiligen Kalenderjahr wie folgt beträgt: 1. Beitragssatz gemäß Z 1 für zum
  31. Dezember 2026 aufrechte Dienstverhältnisse 2027 0,5 vH 2028 1,0 vH 2029 1,5 vH 2030 2,0 vH 2031 2,5 vH; 2. Beitragssatz
  gemäß Z 2 für zum 31. Dezember 2026 aufrechte Dienstverhältnisse 2027 1,5 vH 2028 2,0 vH 2029 2,5 vH; 3. Beitragssatz gemäß
  Z 3 für zum 31. Dezember 2026 aufrechte Dienstverhältnisse 2027 2,5 vH. § 2a Abs. 1 bis 4 und 7 ist für nach dem
  31. Dezember 2026 beginnende Dienstverhältnisse weiterhin mit der Maßgabe anzuwenden, dass der Beitragssatz gemäß Z 1 im
  Jahr 2027 1,0 vH und im Jahr 2028 2,0 vH beträgt und der Beitragssatz gemäß Z 2 im Jahr 2027 2,0 vH beträgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "AMPFG §2a" --gericht Vwgh --text` (2 Treffer): VwGH 3. 7. 2026, Ra 2023/08/0148
(ECLI:AT:VWGH:2026:RA2023080148.L02), wörtlich: »Dem Zweck des § 21 Abs. 3 AlVG (der Orientierung am tatsächlichen
Nettoeinkommen des Arbeitslosen) trägt es Rechnung, beim Abzug der ‚sozialen Abgaben‘, soweit es sich um den
Arbeitslosenversicherungsbeitrag handelt, den für die jeweilige Höhe dieser Beitragsgrundlagen anwendbaren
Arbeitslosenversicherungsbeitragssatz heranzuziehen und damit - im Fall entsprechend geringer Höhe - den relevanten in § 2a
AMPFG normierten Satz zu veranschlagen.« (Die Anführungszeichen um „soziale Abgaben“ sind im Original gerade.) Die
Entscheidung betrifft die Bemessung des Arbeitslosengeldes; das Modell berechnet nur den Beitrag.
Abfrage `"AMPFG §2"` (10 Treffer, die ersten zehn gesehen, drei gelesen): VwGH 14. 5. 2024, Ro 2022/08/0014
(ECLI:AT:VWGH:2024:RO2022080014.J01): Für Personen, die der Pensionsversicherung nach dem GSVG unterliegen oder nach § 5 GSVG ausgenommen sind, tritt die Arbeitslosenversicherung nicht von Gesetzes wegen ein, sondern setzt eine Eintrittserklärung („Opting-in“) voraus; wörtlich: »Rechtsfolge des Opting-in ist die Verpflichtung zur Leistung von Beiträgen zur Arbeitslosenversicherung nach § 2 AMPFG.«
Das Modell nimmt die Wahl nach § 3 AlVG als
Eingabe (`Wahl`). VwGH 13. 9. 2022, Ra 2018/08/0197 (ECLI:AT:VWGH:2022:RA2018080197.L02): Die Beitragsgrundlage umfasse »neben dem
laufenden Entgelt […] auch die Sonderzahlungen (§ 49 Abs. 2 ASVG)«; die Sonderbeiträge sind nicht modelliert. Zum Übergang nach § 11
Abs 6: Abfrage `ris.py judikatur "AMPFG §11" --gericht Vwgh` am 10. 12. 2026, 0 Treffer. Zu den Sprungstellen der Staffel (Abschnitt
„Sprungstellen“ unten) wurde keine Entscheidung gefunden; die Sätze dort rechnen nur den Wortlaut von § 2a Abs 1 und § 11 Abs 6 nach.
§ 2a (`NOR40227682`) und § 11 Abs 6 (`NOR40280212`) wurden am 10. 12. 2026 erneut abgefragt, der zitierte Wortlaut ist unverändert.

## Befunde

* **Der Arbeitslosenversicherungsbeitrag ist 5,9 Prozent, je zur Hälfte Dienstnehmer und Dienstgeber (`satz_summe`):** Jeder
  trägt 2,95 Prozent; bei Lehrlingen 2,3 Prozent, je 1,15 Prozent. Bei einer Beitragsgrundlage von 3 000 Euro sind das 88,50
  Euro je Seite (`beispiel_3000`); auf der Höchstbeitragsgrundlage von 6 930 Euro (2026) 204,43 Euro je Seite
  (`hoechst2026`).
* **Geringverdiener zahlen 2026 weniger (`staffel_monoton`):** Der Dienstnehmeranteil beträgt je nach monatlicher
  Beitragsgrundlage 0, 1 oder 2 Prozent statt 2,95 Prozent; der Anteil des Dienstgebers bleibt 2,95 Prozent
  (`dienstgeber_bleibt`). Die Grenzen sind jährlich mit der Aufwertungszahl vervielfachte Beträge; die Beträge für 2026 sind
  nicht kundgemacht und deshalb Parameter. Die Zahlen 1 648, 1 798 und 1 948 Euro im Gesetzestext sind Grundbeträge, kein
  Wert eines Kalenderjahres.
* **Ab 2027 läuft die Staffel aus, die Dienstnehmer zahlen schrittweise mehr (`uebergang_bestehend_stufen`,
  `uebergang_hoeher_als_2026`):** Für am 31. Dezember 2026 bestehende Dienstverhältnisse steigt der Satz der untersten Stufe von 0 Prozent
  auf 0,5 Prozent (2027) bis 2,5 Prozent (2031), danach 2,95 Prozent. Für neue Dienstverhältnisse ab 2027 gilt in der untersten
  Stufe 1,0 Prozent (2027), 2,0 Prozent (2028), danach 2,95 Prozent; in der dritten Stufe sofort 2,95 Prozent
  (`uebergang_neu`). Der Satz sinkt nie von Jahr zu Jahr (`uebergang_nie_sinkend`).
* **Selbständige mit freiwilliger Arbeitslosenversicherung tragen den Beitrag zur Gänze (`selbstaendig_wahl`):** Zur Wahl stehen
  ein Viertel, die Hälfte oder drei Viertel der Höchstbeitragsgrundlage nach § 48 GSVG (2026: 8 085 Euro, also 2 021,25, 4 042,50 oder
  6 063,75 Euro). Der Beitrag beträgt dann (5,9 Prozent, ohne Staffel) 119,25, 238,50 oder 357,76 Euro im Monat. Liegt die
  Beitragsgrundlage innerhalb der Grenzen des § 2a (2026 nicht kundgemacht), mindert § 2a Abs 5 den Beitrag
  (`selbstaendig_staffel`, Lesart); ob schon das Viertel dort liegt, ist ohne die Grenzen nicht zu sagen.
* **Die Staffel hat Sprungstellen: ein Cent mehr Beitragsgrundlage, weniger übrig (`sprung_weniger_uebrig`):** Für alle
  streng geordneten Grenzen ab 5 Euro, jedes Jahr ab 2026 (nach 2027 mit der Lesart der Annahme (7)) und beide Lagen gilt: Steigt an einer Grenze der Satz, bleibt nach dem
  Arbeitslosenversicherungsbeitrag mit einem Cent mehr Beitragsgrundlage weniger übrig als genau auf der Grenze, denn der höhere
  Satz gilt für die ganze Beitragsgrundlage, nicht nur für den Teil über der Grenze. 2026 steigt der Satz an allen drei Grenzen
  (`sprung_2026`). An der ersten Grenze kostet der eine Cent 2026 genau `g1` Cent Beitrag (`sprung_eins_2026`), bei den
  Grundbeträgen 16,48 Euro. Betrachtet wird nur dieser Beitrag; Kranken- und Pensionsversicherung und Lohnsteuer sind nicht Teil
  des Moduls.
* **Die Falle an der ersten Grenze ist 2026 zwischen 1 und 2 Prozent der Grenze breit (`falle_eins_2026`,
  `fallen_grundbetraege`):** Für alle Grenzen bleibt 2026 nach dem Arbeitslosenversicherungsbeitrag weniger übrig als auf der
  ersten Grenze, solange die Beitragsgrundlage weniger als `g1` Cent (1 Prozent der Grenze) darüber und noch in der zweiten Stufe
  liegt; ab `2 · g1` Cent darüber (in der zweiten Stufe) wieder mindestens gleich viel. Bei den Grundbeträgen als Grenzen reichen
  die drei Fallen 2026 bis 16,63, 18,33 und 19,05 Euro über die Grenze. Für die Jahre des Übergangs ist die Breite nicht
  allgemein bewiesen (sie ist kleiner, weil die Sprünge kleiner sind).
* **Trotz der Sprünge steigt der Beitrag mit der Beitragsgrundlage (`beitragDn_monoton`, `stufe_monoton`):** Wer mehr verdient,
  zahlt nie weniger Beitrag, für alle Grenzen und Jahre ab 2026 (nach 2027 mit der Lesart der Annahme (7)); nur der Rest nach dem
  Beitrag kann sinken.
* **Wann die Sprungstellen verschwinden (`letzte_sprungstellen`, `keine_sprungstelle_spaet`):** Bestehende Dienstverhältnisse
  haben 2031 noch eine Sprungstelle (erste Grenze, 2,5 auf 2,95 Prozent), neue 2028 (erste Grenze, 2,0 auf 2,95 Prozent); ab 2032
  bzw. 2029 gilt in jeder Stufe 2,95 Prozent und mehr Beitragsgrundlage lässt nie weniger übrig (Lesart für nicht genannte Jahre,
  Annahme (7)).
* **Selbständige: 4,43 Prozent von 2027 bis 2030, ab 2031 voll (`selbstaendig_2027_bis_2030`, `selbstaendig_ab_2031_voll`,
  `selbstaendig_viertel`):** Liegt die Beitragsgrundlage innerhalb der aufgewerteten Grenzen des § 2a, beträgt der Beitrag
  2027 bis 2030 4,43 Prozent statt 2026 weniger (in den unteren Stufen) und ab 2031 5,9 Prozent. Beim Viertel der
  Höchstbeitragsgrundlage (2 021,25 Euro) sind das 59,62, 89,54 und 119,25 Euro im Monat, wenn das Viertel 2026 in der ersten
  Stufe liegt. Über den Grenzen gilt 5,9 Prozent. In der zweiten und dritten Stufe kann der einheitliche Satz niedriger sein
  als 2026 (`selbstaendig_dritte_stufe_billiger`). Die Begründung zum Antrag 1197/A nennt den Zweck: keine Verdopplung für
  die Beitragsgrundlage von einem Viertel, ‚rund drei Viertel statt bisher der Hälfte des vollen Beitragssatzes‘.

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent. (2) Der Beitrag wird auf Cent abgerundet (der Normtext regelt die
Rundung nicht, Annahme). (3) Die Beitragsgrundlage ist die allgemeine Beitragsgrundlage bis zur Höchstbeitragsgrundlage (30 mal
tägliche Höchstbeitragsgrundlage je Monat), Sonderzahlungen sind nicht modelliert. (4) Die Grenzen der Staffel 2026 sind
Parameter (`Grenzen`), ebenso die für die Jahre nach 2026 weiter nach § 2a Abs 2 aufzuwertenden Grenzen. (5) **Lesart:** Für
Selbständige und sonstige Versicherte nach § 3 AlVG gilt § 2a Abs 5: Innerhalb der Grenzen wird die Hälfte des Beitrags
(2,95 Prozent) durch den Satz der Stufe ersetzt; sie zahlen also die andere Hälfte (2,95 Prozent) und den Satz der Stufe
(`selbstaendig_staffel`). Der Wortlaut („an Stelle des vom Arbeitnehmer zu tragenden Anteils die Hälfte des
Arbeitslosenversicherungsbeitrages entsprechend vermindert wird“) lässt auch andere Lesarten zu; keine Rechtsprechung gelesen.
(6) Ob ein Dienstverhältnis am 31. Dezember 2026 bestand oder später begann, ist Eingabe.
(7) *AMPFG: Für Jahre, die § 11 Abs 6 nicht nennt, sagt der Gesetzestext nicht ausdrücklich, welcher Satz gilt.* Wortlaut:
§ 11 Abs 6 AMPFG (`NOR40280212`): „§ 2a samt Überschrift tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“ Die Tabellen
nennen für bestehende Dienstverhältnisse Z 1 die Jahre 2027 bis 2031, Z 2 die Jahre 2027 bis 2029, Z 3 nur 2027; für neue
Dienstverhältnisse Z 1 die Jahre 2027 und 2028, Z 2 nur 2027 und Z 3 gar kein Jahr. Das Modell nimmt an: In den nicht genannten
Jahren und Stufen gilt der Satz nach § 2 Abs 3 (2,95 Prozent, Hälfte von 5,9 Prozent; Lesart, `nicht_genannt_normal`,
`voller_satz_gdw`). Der Wortlaut ließe auch die Lesart zu, dass § 2a Abs 1 in diesen Jahren ohne Maßgabe weiter gilt (also
wieder 0, 1 oder 2 Prozent); dann fiele der Satz etwa in der zweiten Stufe bestehender Dienstverhältnisse von 2,5 Prozent
(2029) auf 1 Prozent (2030). Alle Sätze über Jahre nach 2027 im Abschnitt „Sprungstellen“ (`anteilDnJahr_monoton`,
`beitragDn_monoton`, `sprung_weniger_uebrig`, `letzte_sprungstellen`, `keine_sprungstelle_spaet`) gelten unter der Lesart des
Modells. **Die Materialien zum Budgetbegleitgesetz 2027-2028 (BGBl I Nr 62/2026) stützen die Lesart des
Modells** (gelesen auf parlament.gv.at am 23. 12. 2026; Auslegungsbehelf, keine Rechtsprechung):
ErläutRV 523 BlgNR 28. GP, zu Art 66 Z 4 (§ 11 Abs 6 AMPFG): ‚Der gestaffelte Dienstnehmerbeitrag zur
Arbeitslosenversicherung bei geringem Einkommen gemäß § 2a soll stufenweise abgeschafft werden.‘ und, zu den bestehenden
Dienstverhältnissen, ‚So soll der Beitragssatz für die unterste Einkommensgruppe pro Jahr um 0,5 Prozentpunkte erhöht werden,
womit der volle Dienstnehmerbeitrag (2,95%) erst im Jahr 2032 zu entrichten ist.‘ (`materialien_unterste_stufe`; der letzte
Schritt von 2031 auf 2032 beträgt nach dem Wortlaut nur 0,45 Prozentpunkte). Die Regel für neue Dienstverhältnisse fügte erst
der Ausschuss ein: AB 561 BlgNR 28. GP, zu Art 66 Z 5 (§ 11 Abs 6): ‚Die Erhöhung des Arbeitslosenversicherungsbeitrages soll
auch für diese Dienstverhältnisse stufenweise erfolgen.‘ Der verminderte Beitrag gelte für die Beitragsgrundlage nach Z 1 für
die Jahre 2027 und 2028, für die nach Z 2 ‚noch für das Jahr 2027‘. Ausdrücklich sagen die Materialien das volle Jahr nur für die
unterste Gruppe der bestehenden Dienstverhältnisse; für die übrigen Stufen ist die Lesart aus dem genannten Zweck (stufenweise
Abschaffung) gefolgert, für die Stufe nach Z 2 neuer Dienstverhältnisse auch aus den Worten ‚noch für das Jahr 2027‘. Zur
Stufe nach Z 3 neuer Dienstverhältnisse nennen weder § 11 Abs 6 noch der Bericht etwas; dort bleibt nur der Zweck der Regel. Keine Rechtsprechung: VwGH-Abfrage „AMPFG §11“ am 10. 12. 2026 ohne Treffer. Aus dieser Lesart folgt,
dass die Sprungstellen 2032 (bestehende) bzw. 2029 (neue Dienstverhältnisse) ganz verschwinden (`keine_sprungstelle_spaet`).
(8) **Lesart:** Die 4,43 Prozent nach § 11 Abs 7 gelten für die Beitragsgrundlagen, bei denen § 2a Abs 5 in Verbindung mit
Abs 1 und 2 überhaupt wirkt, also innerhalb der aufgewerteten Grenzen (bis zur dritten), für alle Stufen gleich; die Grenzen
der Jahre 2027 bis 2030 sind Parameter. Darüber 5,9 Prozent. Man könnte den Satz auch als für alle nach § 3 AlVG
Versicherten gemeint lesen; dagegen spricht die Verweisung auf Abs 5 mit den Betragsgrenzen. Ab 2031 gilt keine Staffel mehr,
weil § 11 Abs 6 § 2a Abs 5 nicht nennt (`beitragSelbstJahr`); keine Rechtsprechung (VwGH-Abfrage „AMPFG §11“ ohne Treffer).
Materialien: IA 1197/A und AB 820 BlgNR XXVIII. GP (Begründung, gelesen auf parlament.gv.at am 30. 12. 2026;
Auslegungsbehelf): ‚Für § 2a Abs. 5 AMPFG (Regelung für selbständig Erwerbstätige) ist im Gegensatz zur Regelung betreffend
unselbständig Beschäftigte keine Übergangsregelung vorgesehen.‘ **Stand der Suche (Issue #865,
teilweise):** Am 23. 12. 2026 auf parlament.gv.at die Erläuterungen der RV 523 und den Bericht AB 561 (beide 28. GP) nach
‚§ 2a‘ durchsucht. Zu § 2a Abs 5 und zur Staffel der nach § 3 AlVG Versicherten wurde nichts gefunden.
(9) `nachAlv` ist die Beitragsgrundlage nach Abzug nur des
Arbeitslosenversicherungsbeitrags des Dienstnehmers, kein Nettolohn. (10) Die Sätze zu Sprungstellen gelten für übrige Versicherte
(5,9 Prozent), nicht für Lehrlinge (§ 2a Abs 6 und die Lehrlingsregel des § 11 Abs 6 sind nicht modelliert).

## Mutationstest

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die geänderten Definitionen `beitragSelbstJahr` und `satzSelbstUebergang`: 19 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).

## Nicht modelliert

* Sonderbeiträge von Sonderzahlungen (Abs 2, bis zur Höchstbeitragsgrundlage nach § 54 Abs 1 ASVG), Beitragsgrundlage bei Versicherten
  nach § 3 Abs 8 AlVG ohne Entgelt (Abs 1 Satz 5), Abs 4 (nur Sachbezüge: der Dienstgeber trägt auch den Anteil des Versicherten),
  Abs 6 (Versicherte tragen zur Gänze: exterritoriale Dienstgeber, kein inländischer Betrieb, Urlaub ohne Entgelt), Abs 7
  (Lehrlinge in Ausbildungseinrichtungen).
* § 2a Abs 4 (Nachverrechnung) und Abs 7 (Kurzarbeit), § 2a Abs 6 (Lehrlinge nach Lehrverträgen ab 2016: keine dritte Stufe),
  die Beiträge der Lehrlinge in der Übergangszeit („höchstens 1,15 Prozent“ in § 11 Abs 6 letzter Satz).
* Das Arbeitslosenversicherungsgesetz (Versicherungspflicht § 1, freiwillige Versicherung § 3 AlVG): gelesen nur über § 2 AMPFG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 2a, 11 Abs 6 und 7 AMPFG (Sätze, Staffel bis 2026, Übergang ab 2027, Sprungstellen der Staffel allgemein, Selbständige mit Wahl nach § 3 AlVG), VwGH Ra 2023/08/0148, Ro 2022/08/0014 | `satz_summe`, `beispiel_3000`, `hoechst2026`, `staffel_monoton`, `uebergang_bestehend_stufen`, `uebergang_hoeher_als_2026`, `uebergang_nie_sinkend`, `nicht_genannt_normal`, `selbstaendig_wahl`, `selbstaendig_staffel`, `sprung_weniger_uebrig`, `beitragDn_monoton`, `falle_eins_2026`, `keine_sprungstelle_spaet`, `selbstaendig_ab_2031_voll`, `selbstaendig_viertel`

namespace AustrianLawLean.AMPFG.Arbeitslosenversicherung

open AustrianLawLean.ASVG

/-- Beitrag in Cent aus Beitragsgrundlage (Cent) und Satz in Hundertstel Prozent, abgerundet (Annahme). -/
def beitrag (bgl bp : Nat) : Nat := bgl * bp / 10000

/-- Die Art der versicherten Person. -/
inductive Art where
  /-- § 2 Abs 1: Lehrlinge, 2,3 vH. -/
  | lehrling
  /-- § 2 Abs 1: übrige Versicherte, 5,9 vH. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Der Gesamtsatz in Hundertstel Prozent (§ 2 Abs 1): 2,3 vH für Lehrlinge, 5,9 vH für die übrigen. -/
def satz : Art → Nat
  | .lehrling => 230
  | .uebrige => 590

/-- Die Hälfte des Gesamtsatzes (§ 2 Abs 3: zu gleichen Teilen): 1,15 vH bzw. 2,95 vH. -/
def satzHaelfte (a : Art) : Nat := satz a / 2

/-- Die Beitragsgrundlage eines Monats (§ 2 Abs 1 Satz 3): die allgemeine Beitragsgrundlage (laufendes Entgelt) bis zur
    Höchstbeitragsgrundlage (30 mal `hbgTag`, Cent). -/
def bgl (hbgTag : Nat) (laufendesEntgelt : Nat) : Nat :=
  ASVG.Beitragsgrundlage.beitragsgrundlageMonat hbgTag { laufend := laufendesEntgelt }

/-- Die Grenzen der Staffel nach § 2a Abs 1 in Euro (monatliche Beitragsgrundlage): bis `g1` 0 vH, über `g1` bis `g2`
    1 vH, über `g2` bis `g3` 2 vH. Sie sind jährlich mit der Aufwertungszahl zu vervielfachen und auf volle Euro zu
    runden (Abs 2); die Beträge der Jahre sind nicht kundgemacht (Parameter). -/
structure Grenzen where
  /-- Obere Grenze der ersten Stufe (Euro). -/
  g1 : Nat
  /-- Obere Grenze der zweiten Stufe (Euro). -/
  g2 : Nat
  /-- Obere Grenze der dritten Stufe (Euro). -/
  g3 : Nat
  deriving DecidableEq, Repr

/-- Die Grundbeträge des Gesetzestextes (§ 2a Abs 1: 1 648, 1 798 und 1 948 Euro). Kein Wert eines Kalenderjahres, nur
    Beispiel für Parameter. -/
def grundbetraege : Grenzen := ⟨1648, 1798, 1948⟩

/-- Die Stufe der Staffel für eine monatliche Beitragsgrundlage (Cent) bei den Grenzen `g`. -/
inductive Stufe where
  /-- Bis zur ersten Grenze. -/
  | eins
  /-- Über der ersten bis zur zweiten Grenze. -/
  | zwei
  /-- Über der zweiten bis zur dritten Grenze. -/
  | drei
  /-- Über der dritten Grenze: kein Satz nach § 2a. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Stufe der Beitragsgrundlage `bgl` (Cent) bei Grenzen `g` (Euro). -/
def stufe (g : Grenzen) (b : Nat) : Stufe :=
  if b ≤ 100 * g.g1 then .eins
  else if b ≤ 100 * g.g2 then .zwei
  else if b ≤ 100 * g.g3 then .drei
  else .keine

/-- Der Dienstnehmeranteil 2026 nach § 2a Abs 1 in Hundertstel Prozent: 0, 1 oder 2 vH; über der dritten Stufe der
    Satz nach § 2 Abs 3 (2,95 vH). -/
def anteilDn2026 : Stufe → Nat
  | .eins => 0
  | .zwei => 100
  | .drei => 200
  | .keine => 295

/-- Der Dienstgeberanteil nach § 2a Abs 3 (und § 2 Abs 3): die Hälfte des Beitrages nach § 2 Abs 1 und 2, 2,95 vH. -/
def anteilDg : Nat := satzHaelfte .uebrige

/-- Lage des Dienstverhältnisses für den Übergang nach § 11 Abs 6. -/
inductive Dv where
  /-- Am 31. Dezember 2026 aufrechtes Dienstverhältnis. -/
  | bestehend
  /-- Nach dem 31. Dezember 2026 beginnendes Dienstverhältnis. -/
  | neu
  deriving DecidableEq, Repr

/-- Der Dienstnehmeranteil nach § 11 Abs 6 in Hundertstel Prozent für das Jahr `jahr` (ab 2027), die Stufe und die
    Lage; für nicht genannte Jahre und Stufen der Satz nach § 2 Abs 3 (2,95 vH, Lesart). -/
def anteilDnUebergang (dv : Dv) (st : Stufe) (jahr : Nat) : Nat :=
  match dv, st, jahr with
  | .bestehend, .eins, 2027 => 50
  | .bestehend, .eins, 2028 => 100
  | .bestehend, .eins, 2029 => 150
  | .bestehend, .eins, 2030 => 200
  | .bestehend, .eins, 2031 => 250
  | .bestehend, .zwei, 2027 => 150
  | .bestehend, .zwei, 2028 => 200
  | .bestehend, .zwei, 2029 => 250
  | .bestehend, .drei, 2027 => 250
  | .neu, .eins, 2027 => 100
  | .neu, .eins, 2028 => 200
  | .neu, .zwei, 2027 => 200
  | _, _, _ => 295

/-- Die Wahl der Beitragsgrundlage bei Versicherten nach § 3 Abs 1 AlVG (§ 2 Abs 1 Satz 4). -/
inductive Wahl where
  /-- Ein Viertel der Höchstbeitragsgrundlage nach § 48 GSVG. -/
  | viertel
  /-- Die Hälfte. -/
  | haelfte
  /-- Drei Viertel. -/
  | dreiViertel
  deriving DecidableEq, Repr

/-- Die Beitragsgrundlage der nach § 3 Abs 1 AlVG Versicherten in Cent: ein Viertel, die Hälfte oder drei Viertel der
    Höchstbeitragsgrundlage nach § 48 GSVG (`hbgMonat`, Cent). -/
def bglSelbst (w : Wahl) (hbgMonat : Nat) : Nat :=
  match w with
  | .viertel => hbgMonat / 4
  | .haelfte => hbgMonat / 2
  | .dreiViertel => hbgMonat * 3 / 4

/-- Der Beitrag der Selbständigen (§ 2 Abs 5: zur Gänze, 5,9 vH) ohne Staffel. -/
def beitragSelbst (w : Wahl) (hbgMonat : Nat) : Nat := beitrag (bglSelbst w hbgMonat) (satz .uebrige)

/-- Der Beitrag der Selbständigen mit Staffel nach § 2a Abs 5 (Lesart): Innerhalb der Grenzen die andere Hälfte
    (2,95 vH) und der Satz der Stufe an Stelle des Arbeitnehmeranteils. -/
def beitragSelbstStaffel (g : Grenzen) (b : Nat) : Nat :=
  match stufe g b with
  | .keine => beitrag b (satz .uebrige)
  | st => beitrag b (satzHaelfte .uebrige + anteilDn2026 st)

/-- Befund: Die Hälften ergeben den Gesamtsatz (Lehrlinge 2,3 vH, übrige 5,9 vH). -/
theorem satz_summe :
    satzHaelfte .lehrling + satzHaelfte .lehrling = satz .lehrling ∧
    satzHaelfte .uebrige + satzHaelfte .uebrige = satz .uebrige ∧ satzHaelfte .uebrige = 295 := by
  decide

/-- Befund: Bei 3 000 Euro laufendem Entgelt zahlen Dienstnehmer und Dienstgeber je 88,50 Euro, zusammen 177 Euro. -/
theorem beispiel_3000 :
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 300000) (satzHaelfte .uebrige) = 8850 ∧
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 300000) (satz .uebrige) = 17700 := by
  decide

/-- Befund: Auf der Höchstbeitragsgrundlage eines Monats (6 930 Euro, 2026) zahlt jede Seite 204,43 Euro (abgerundet). -/
theorem hoechst2026 :
    bgl ASVG.Beitragsgrundlage.hbgTag2026 1000000 = 693000 ∧
    beitrag (bgl ASVG.Beitragsgrundlage.hbgTag2026 1000000) (satzHaelfte .uebrige) = 20443 := by
  decide

/-- Befund: Auf Cent abgerundet sind die Hälften zusammen nie mehr als der Gesamtbeitrag. -/
theorem haelften_nie_mehr (b : Nat) :
    beitrag b (satzHaelfte .uebrige) + beitrag b (satzHaelfte .uebrige) ≤ beitrag b (satz .uebrige) := by
  simp only [beitrag, satzHaelfte, satz]
  omega

/-- Befund: Der Dienstnehmeranteil 2026 steigt mit der Stufe (0, 1, 2 vH, dann 2,95 vH) und liegt nie über dem normalen
    Anteil. -/
theorem staffel_monoton :
    anteilDn2026 .eins ≤ anteilDn2026 .zwei ∧ anteilDn2026 .zwei ≤ anteilDn2026 .drei ∧
    anteilDn2026 .drei ≤ anteilDn2026 .keine ∧ anteilDn2026 .keine = satzHaelfte .uebrige := by
  decide

/-- Befund: Der Dienstgeberanteil bleibt in der Staffel bei 2,95 vH, auch wenn der Dienstnehmer 0 vH zahlt. -/
theorem dienstgeber_bleibt : anteilDg = 295 ∧ anteilDn2026 .eins = 0 := by
  decide

/-- Befund: Die Stufe hängt von der monatlichen Beitragsgrundlage ab (Grenzen als Beispiel die Grundbeträge des Gesetzestextes,
    kein Kalenderjahr): bis 1 648 Euro erste Stufe, ein Cent mehr zweite, über 1 948 Euro keine Stufe. -/
theorem stufe_beispiel :
    stufe grundbetraege 164800 = .eins ∧ stufe grundbetraege 164801 = .zwei ∧
    stufe grundbetraege 179800 = .zwei ∧ stufe grundbetraege 179801 = .drei ∧
    stufe grundbetraege 194800 = .drei ∧ stufe grundbetraege 194801 = .keine := by
  decide

/-- Befund: Für bestehende Dienstverhältnisse steigt der Satz der untersten Stufe von 0,5 vH (2027) in Schritten von 0,5 Prozentpunkten
    auf 2,5 vH (2031) und danach auf 2,95 vH. -/
theorem uebergang_bestehend_stufen :
    anteilDnUebergang .bestehend .eins 2027 = 50 ∧ anteilDnUebergang .bestehend .eins 2028 = 100 ∧
    anteilDnUebergang .bestehend .eins 2029 = 150 ∧ anteilDnUebergang .bestehend .eins 2030 = 200 ∧
    anteilDnUebergang .bestehend .eins 2031 = 250 ∧ anteilDnUebergang .bestehend .eins 2032 = 295 := by
  decide

/-- Befund: Der Dienstnehmeranteil ist 2027 in jeder Stufe höher als 2026 (0, 1, 2 vH gegenüber 0,5, 1,5, 2,5 vH bei bestehenden
    Dienstverhältnissen). -/
theorem uebergang_hoeher_als_2026 :
    anteilDn2026 .eins < anteilDnUebergang .bestehend .eins 2027 ∧
    anteilDn2026 .zwei < anteilDnUebergang .bestehend .zwei 2027 ∧
    anteilDn2026 .drei < anteilDnUebergang .bestehend .drei 2027 := by
  decide

/-- Befund: Für neue Dienstverhältnisse ab 2027 gelten in der untersten Stufe 1,0 vH (2027) und 2,0 vH (2028), in der
    mittleren 2,0 vH (2027), in der dritten sofort 2,95 vH. -/
theorem uebergang_neu :
    anteilDnUebergang .neu .eins 2027 = 100 ∧ anteilDnUebergang .neu .eins 2028 = 200 ∧
    anteilDnUebergang .neu .zwei 2027 = 200 ∧ anteilDnUebergang .neu .drei 2027 = 295 := by
  decide

/-- Befund (Review PR #850, hält die übrigen Zeilen der Tabelle des § 11 Abs 6 fest): Für am 31. Dezember 2026 bestehende
    Dienstverhältnisse beträgt der Satz der Z 2 (zweite Stufe) 1,5 vH (2027), 2,0 vH (2028) und 2,5 vH (2029), der der Z 3
    (dritte Stufe) 2,5 vH (2027). -/
theorem uebergang_bestehend_zwei_drei :
    anteilDnUebergang .bestehend .zwei 2027 = 150 ∧ anteilDnUebergang .bestehend .zwei 2028 = 200 ∧
    anteilDnUebergang .bestehend .zwei 2029 = 250 ∧ anteilDnUebergang .bestehend .drei 2027 = 250 := by
  decide

/-- Befund (Lesart): In nicht genannten Jahren und Stufen gilt der normale Satz von 2,95 vH. -/
theorem nicht_genannt_normal :
    anteilDnUebergang .bestehend .zwei 2030 = 295 ∧ anteilDnUebergang .neu .eins 2029 = 295 ∧
    anteilDnUebergang .bestehend .keine 2027 = 295 := by
  decide

/-- Das erste Jahr (ab 2027), in dem § 11 Abs 6 keinen verminderten Satz mehr nennt; 2027 heißt: von Anfang an keinen
    (Lesart der Annahme (7)). Für übrige Versicherte, nicht für Lehrlinge (höchstens 1,15 vH, nicht modelliert). -/
def ersteVollJahr : Dv → Stufe → Nat
  | .bestehend, .eins => 2032
  | .bestehend, .zwei => 2030
  | .bestehend, .drei => 2028
  | .neu, .eins => 2029
  | .neu, .zwei => 2028
  | _, _ => 2027

/-- Ausgewiesen (liest die Tabelle `anteilDnUebergang` ab), Lesart der Annahme (7): Ab 2027 gilt der volle Satz von 2,95 vH genau von `ersteVollJahr` an, für jede Lage, jede
    Stufe und jedes Jahr; davor liegt der Satz darunter. Lehrlinge sind nicht erfasst. -/
theorem voller_satz_gdw (dv : Dv) (st : Stufe) (jahr : Nat) (h : 2027 ≤ jahr) :
    (anteilDnUebergang dv st jahr = 295 ↔ ersteVollJahr dv st ≤ jahr) ∧
    (jahr < ersteVollJahr dv st → anteilDnUebergang dv st jahr < 295) := by
  have hk : jahr = 2027 ∨ jahr = 2028 ∨ jahr = 2029 ∨ jahr = 2030 ∨ jahr = 2031 ∨ 2032 ≤ jahr := by omega
  rcases hk with rfl | rfl | rfl | rfl | rfl | hj
  case inr.inr.inr.inr.inr =>
    have h295 : anteilDnUebergang dv st jahr = 295 := by
      unfold anteilDnUebergang; split <;> first | omega | rfl
    have hv : ersteVollJahr dv st ≤ jahr := by
      cases dv <;> cases st <;> simp only [ersteVollJahr] <;> omega
    exact ⟨⟨fun _ => hv, fun _ => h295⟩, fun hlt => absurd hv (by omega)⟩
  all_goals cases dv <;> cases st <;> decide

example : anteilDnUebergang .bestehend .zwei 2041 = 295 :=
  ((voller_satz_gdw .bestehend .zwei 2041 (by decide)).1).2 (by decide)
example : anteilDnUebergang .neu .eins 2028 < 295 := (voller_satz_gdw .neu .eins 2028 (by decide)).2 (by decide)

/-- Ausgewiesen (liest die Tabelle ab), Abgleich mit ErläutRV 523 BlgNR 28. GP, zu § 11 Abs 6: In der untersten Stufe bestehender Dienstverhältnisse steigt der Satz
    von 2027 bis 2031 jedes Jahr um 0,5 Prozentpunkte, der letzte Schritt auf 2,95 vH im Jahr 2032 beträgt 0,45, und vor 2032 ist
    der volle Satz nicht zu entrichten. -/
theorem materialien_unterste_stufe (jahr : Nat) (h : 2027 ≤ jahr) :
    (jahr < 2031 → anteilDnUebergang .bestehend .eins (jahr + 1) = anteilDnUebergang .bestehend .eins jahr + 50) ∧
    anteilDnUebergang .bestehend .eins 2032 = anteilDnUebergang .bestehend .eins 2031 + 45 ∧
    (anteilDnUebergang .bestehend .eins jahr = 295 ↔ 2032 ≤ jahr) := by
  refine ⟨fun hlt => ?_, by decide, (voller_satz_gdw .bestehend .eins jahr h).1⟩
  have : jahr = 2027 ∨ jahr = 2028 ∨ jahr = 2029 ∨ jahr = 2030 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> decide

example : anteilDnUebergang .bestehend .eins 2029 = anteilDnUebergang .bestehend .eins 2028 + 50 :=
  (materialien_unterste_stufe 2028 (by decide)).1 (by decide)

/-- Befund: Der Satz des Übergangs sinkt nie von Jahr zu Jahr (für alle Lagen und Stufen, 2027 bis 2040) und liegt nie
    über 2,95 vH. -/
theorem uebergang_nie_sinkend :
    ∀ dv ∈ [Dv.bestehend, Dv.neu], ∀ st ∈ [Stufe.eins, Stufe.zwei, Stufe.drei, Stufe.keine],
      ∀ j ∈ List.range 14,
        anteilDnUebergang dv st (2027 + j) ≤ anteilDnUebergang dv st (2027 + j + 1) ∧
        anteilDnUebergang dv st (2027 + j) ≤ 295 := by
  decide

/-- Befund: Die Selbständigen mit freiwilliger Arbeitslosenversicherung wählen ein Viertel, die Hälfte oder drei Viertel der
    Höchstbeitragsgrundlage nach § 48 GSVG (2026): 2 021,25, 4 042,50, 6 063,75 Euro; Beitrag ohne Staffel (`beitragSelbst`) 119,25,
    238,50, 357,76 Euro im Monat. -/
theorem selbstaendig_wahl :
    bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 = 202125 ∧
    bglSelbst .haelfte GSVG.Beitragsgrundlage.hbgMonat2026 = 404250 ∧
    bglSelbst .dreiViertel GSVG.Beitragsgrundlage.hbgMonat2026 = 606375 ∧
    beitragSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 = 11925 ∧
    beitragSelbst .haelfte GSVG.Beitragsgrundlage.hbgMonat2026 = 23850 ∧
    beitragSelbst .dreiViertel GSVG.Beitragsgrundlage.hbgMonat2026 = 35776 := by
  decide

/-- Befund (Lesart): Innerhalb der Staffel zahlt ein Selbständiger nach § 2a Abs 5 weniger als ohne Staffel, aber nie
    weniger als die Hälfte des Beitrags (Beispiel mit den Grundbeträgen als Grenzen, 1 600 Euro: 2,95 vH statt 5,9 vH;
    1 700 Euro: 3,95 vH). -/
theorem selbstaendig_staffel :
    beitragSelbstStaffel grundbetraege 160000 = 4720 ∧ beitragSelbstStaffel grundbetraege 170000 = 6715 ∧
    beitragSelbstStaffel grundbetraege 160000 < beitrag 160000 (satz .uebrige) ∧
    beitragSelbstStaffel grundbetraege 200000 = beitrag 200000 (satz .uebrige) := by
  decide

/-- Beispiel (Nicht-Leerheit): Ein Dienstnehmer mit 1 600 Euro im Monat (erste Stufe bei den Grundbeträgen, zur
    Veranschaulichung; die Grenzen des Jahres sind Parameter) zahlt keinen Arbeitslosenversicherungsbeitrag, der Dienstgeber
    47,20 Euro. -/
example :
    beitrag 160000 (anteilDn2026 (stufe grundbetraege 160000)) = 0 ∧ beitrag 160000 anteilDg = 4720 := by
  decide

/-! ## Sprungstellen der Staffel (allgemein für alle Grenzen und Jahre)

Die Sätze oben gelten für einzelne Werte. Die folgenden Sätze gelten für **alle** Grenzen `g` (die Beträge eines Jahres sind
Parameter), alle Beitragsgrundlagen und alle Jahre ab 2026. Betrachtet wird nur der Arbeitslosenversicherungsbeitrag des
Dienstnehmers; Kranken- und Pensionsversicherung und Lohnsteuer sind nicht Teil dieses Moduls. -/

/-- Der Rang einer Stufe (0 bis 3) zum Vergleichen: erste, zweite, dritte Stufe, keine Stufe. Ausgewiesen (Hilfsfunktion). -/
def Stufe.rang : Stufe → Nat
  | .eins => 0
  | .zwei => 1
  | .drei => 2
  | .keine => 3

/-- Der Dienstnehmeranteil (Hundertstel Prozent) im Kalenderjahr `jahr`: bis 2026 nach § 2a Abs 1 (`anteilDn2026`), ab 2027
    nach § 11 Abs 6 (`anteilDnUebergang`). Für Jahre vor 2026 gilt das Modell nicht (frühere Fassungen des § 2a sind nicht
    modelliert); die Lage `dv` zählt erst ab 2027. -/
def anteilDnJahr (dv : Dv) (jahr : Nat) (st : Stufe) : Nat :=
  if jahr ≤ 2026 then anteilDn2026 st else anteilDnUebergang dv st jahr

/-- Der Arbeitslosenversicherungsbeitrag des Dienstnehmers (Cent, übrige Versicherte, keine Lehrlinge) bei der monatlichen
    Beitragsgrundlage `b` (Cent), den Grenzen `g` des Jahres, der Lage `dv` und dem Jahr `jahr` (§ 2a Abs 1, § 11 Abs 6;
    Abrundung auf Cent wie `beitrag`, Annahme). -/
def beitragDn (g : Grenzen) (dv : Dv) (jahr : Nat) (b : Nat) : Nat :=
  beitrag b (anteilDnJahr dv jahr (stufe g b))

/-- Die Beitragsgrundlage nach Abzug **nur** des Arbeitslosenversicherungsbeitrags des Dienstnehmers (Cent). Kein Nettolohn:
    die übrigen Sozialversicherungsbeiträge und die Lohnsteuer sind nicht abgezogen. -/
def nachAlv (g : Grenzen) (dv : Dv) (jahr : Nat) (b : Nat) : Nat :=
  b - beitragDn g dv jahr b

/-- Ab 2032 nennt § 11 Abs 6 kein Jahr mehr: der Satz ist in jeder Stufe 2,95 vH (Lesart, siehe `nicht_genannt_normal`).
    Ausgewiesen (liest die Definition ab). -/
theorem anteilDnUebergang_spaet (dv : Dv) (st : Stufe) (jahr : Nat) (h : 2032 ≤ jahr) :
    anteilDnUebergang dv st jahr = 295 := by
  unfold anteilDnUebergang
  split <;> first | rfl | omega

/-- Das Jahr, auf das es für den Satz ankommt: bis 2026 das Jahr 2026, ab 2032 das Jahr 2032, dazwischen das Jahr selbst.
    Ausgewiesen (Hilfsfunktion für die Beweise). -/
def jahrNorm (jahr : Nat) : Nat :=
  if jahr ≤ 2026 then 2026 else if 2032 ≤ jahr then 2032 else jahr

/-- Der Satz hängt nur von `jahrNorm jahr` ab: vor 2027 gilt § 2a, ab 2032 überall 2,95 vH. -/
theorem anteilDnJahr_norm (dv : Dv) (jahr : Nat) (st : Stufe) :
    anteilDnJahr dv jahr st = anteilDnJahr dv (jahrNorm jahr) st := by
  unfold anteilDnJahr jahrNorm
  by_cases h1 : jahr ≤ 2026
  · simp [h1]
  · by_cases h2 : 2032 ≤ jahr
    · simp only [h1, h2, ↓reduceIte]
      rw [anteilDnUebergang_spaet dv st jahr h2]
      simp [anteilDnUebergang_spaet dv st 2032 (Nat.le_refl _)]
    · simp [h1, h2]

/-- Hilfssatz: `jahrNorm` nimmt nur die Jahre 2026 bis 2032 an. Ausgewiesen. -/
theorem jahrNorm_mem (jahr : Nat) : jahrNorm jahr ∈ [2026, 2027, 2028, 2029, 2030, 2031, 2032] := by
  unfold jahrNorm
  by_cases h1 : jahr ≤ 2026
  · simp [h1]
  · by_cases h2 : 2032 ≤ jahr
    · simp [h1, h2]
    · simp only [h1, h2, ↓reduceIte]
      have : jahr = 2027 ∨ jahr = 2028 ∨ jahr = 2029 ∨ jahr = 2030 ∨ jahr = 2031 := by omega
      rcases this with h | h | h | h | h <;> simp [h]

/-- Hilfssatz: Was `jahrNorm` aus einem Jahr macht. Ausgewiesen. -/
theorem jahrNorm_spec (jahr : Nat) :
    (jahr ≤ 2026 ∧ jahrNorm jahr = 2026) ∨ (2032 ≤ jahr ∧ jahrNorm jahr = 2032) ∨
      (2026 < jahr ∧ jahr < 2032 ∧ jahrNorm jahr = jahr) := by
  unfold jahrNorm
  by_cases h1 : jahr ≤ 2026
  · simp [h1]
  · by_cases h2 : 2032 ≤ jahr
    · simp [h1, h2]
    · simp only [h1, h2, ↓reduceIte]
      exact Or.inr (Or.inr ⟨by omega, by omega, trivial⟩)

/-- Befund: Die Stufe steigt mit der Beitragsgrundlage, für **alle** Grenzen (auch ungeordnete): Wer mehr verdient, fällt
    nie in eine niedrigere Stufe. -/
theorem stufe_monoton (g : Grenzen) (b b' : Nat) (h : b ≤ b') : (stufe g b).rang ≤ (stufe g b').rang := by
  unfold stufe
  repeat' split
  all_goals first | (simp only [Stufe.rang]; omega) | omega

/-- Befund: In jedem Jahr ab 2026 und jeder Lage steigt der Satz mit der Stufe (2026: 0, 1, 2, 2,95 vH; danach nach § 11
    Abs 6, in nicht genannten Jahren mit der Lesart der Annahme (7)). Für Jahre vor 2026 rechnet das Modell mit den Sätzen 2026
    und gilt nicht. -/
theorem anteilDnJahr_monoton (dv : Dv) (jahr : Nat) (st st' : Stufe) (h : st.rang ≤ st'.rang) :
    anteilDnJahr dv jahr st ≤ anteilDnJahr dv jahr st' := by
  rw [anteilDnJahr_norm dv jahr st, anteilDnJahr_norm dv jahr st']
  have hm := jahrNorm_mem jahr
  generalize jahrNorm jahr = j at hm
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    cases dv <;> cases st <;> cases st' <;> simp_all (config := { decide := true })

/-- Hilfssatz: Der abgerundete Beitrag steigt mit Grundlage und Satz. -/
theorem beitrag_monoton {b b' p p' : Nat} (hb : b ≤ b') (hp : p ≤ p') : beitrag b p ≤ beitrag b' p' :=
  Nat.div_le_div_right (Nat.mul_le_mul hb hp)

/-- Befund: Mehr Beitragsgrundlage, nie weniger Beitrag. Für alle Grenzen, Jahre ab 2026 (Lesart der Annahme (7) für nicht
    genannte Jahre) und Lagen steigt der
    Arbeitslosenversicherungsbeitrag des Dienstnehmers (schwach) mit der Beitragsgrundlage, trotz der Sprünge an den Grenzen. -/
theorem beitragDn_monoton (g : Grenzen) (dv : Dv) (jahr : Nat) {b b' : Nat} (h : b ≤ b') :
    beitragDn g dv jahr b ≤ beitragDn g dv jahr b' :=
  beitrag_monoton h (anteilDnJahr_monoton dv jahr _ _ (stufe_monoton g b b' h))

/-- Hilfssatz: Steigt der Satz um mindestens 0,45 Prozentpunkte (der kleinste Schritt der Staffel, 2,5 auf 2,95 vH), kostet
    ein Cent mehr Grundlage ab 4,45 Euro mindestens zwei Cent Beitrag. -/
theorem beitrag_sprung (G p q : Nat) (hpq : p + 45 ≤ q) (hG : 445 ≤ G) :
    beitrag G p + 2 ≤ beitrag (G + 1) q := by
  unfold beitrag
  have h1 : G * (p + 45) ≤ G * q := Nat.mul_le_mul_left G hpq
  have h2 : G * q ≤ (G + 1) * q := Nat.mul_le_mul_right q (Nat.le_succ G)
  rw [Nat.mul_add] at h1
  generalize G * p = x at h1 ⊢
  generalize (G + 1) * q = y at h2 ⊢
  generalize G * q = z at h1 h2
  omega

/-- In jedem Jahr liegen zwei verschiedene Sätze der Staffel mindestens 0,45 Prozentpunkte auseinander. -/
theorem anteilDnJahr_abstand (dv : Dv) (jahr : Nat) (st st' : Stufe) (h : st.rang ≤ st'.rang) :
    anteilDnJahr dv jahr st = anteilDnJahr dv jahr st' ∨ anteilDnJahr dv jahr st + 45 ≤ anteilDnJahr dv jahr st' := by
  rw [anteilDnJahr_norm dv jahr st, anteilDnJahr_norm dv jahr st']
  have hm := jahrNorm_mem jahr
  generalize jahrNorm jahr = j at hm
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    cases dv <;> cases st <;> cases st' <;> simp_all (config := { decide := true })

/-- Hilfssatz: Auf der ersten Grenze liegt die erste Stufe. Ausgewiesen. -/
theorem stufe_g1 (g : Grenzen) : stufe g (100 * g.g1) = .eins := by
  simp [stufe]

/-- Hilfssatz: Die Stufe an der Stelle `b` bei geordneten Grenzen, nach Lage von `b`. Ausgewiesen. -/
theorem stufe_zwei (g : Grenzen) (b : Nat) (ha : 100 * g.g1 < b) (hb : b ≤ 100 * g.g2) : stufe g b = .zwei := by
  unfold stufe
  repeat' split
  all_goals first | rfl | (exfalso; omega)

/-- Hilfssatz wie `stufe_zwei`. Ausgewiesen. -/
theorem stufe_drei (g : Grenzen) (b : Nat) (h1 : g.g1 ≤ g.g2) (ha : 100 * g.g2 < b) (hb : b ≤ 100 * g.g3) :
    stufe g b = .drei := by
  unfold stufe
  repeat' split
  all_goals first | rfl | (exfalso; omega)

/-- Hilfssatz wie `stufe_zwei`. Ausgewiesen. -/
theorem stufe_keine (g : Grenzen) (b : Nat) (h1 : g.g1 ≤ g.g2) (h2 : g.g2 ≤ g.g3) (ha : 100 * g.g3 < b) :
    stufe g b = .keine := by
  unfold stufe
  repeat' split
  all_goals first | rfl | (exfalso; omega)

/-- Die nächsthöhere Stufe. Ausgewiesen (Hilfsfunktion). -/
def Stufe.naechste : Stufe → Stufe
  | .eins => .zwei
  | .zwei => .drei
  | _ => .keine

/-- Die obere Grenze einer Stufe in Cent (für `.keine` ohne Bedeutung). Ausgewiesen (Hilfsfunktion). -/
def grenzeCent (g : Grenzen) : Stufe → Nat
  | .eins => 100 * g.g1
  | .zwei => 100 * g.g2
  | _ => 100 * g.g3

/-- Hilfssatz: Der Satz des Jahres 2026 ist der Satz nach § 2a Abs 1. Ausgewiesen. -/
theorem anteilDnJahr_2026 (dv : Dv) (st : Stufe) : anteilDnJahr dv 2026 st = anteilDn2026 st := rfl

/-- Hilfssatz: Steigt an der Grenze `G` der Satz von `p` auf `q` um mindestens 0,45 Prozentpunkte, bleibt nach dem
    Beitrag mit einem Cent mehr Grundlage weniger übrig. -/
theorem weniger_uebrig (G p q : Nat) (hpq : p + 45 ≤ q) (hG : 445 ≤ G) (hq : q ≤ 10000) :
    (G + 1) - beitrag (G + 1) q < G - beitrag G p := by
  have hs := beitrag_sprung G p q hpq hG
  have hb : beitrag (G + 1) q ≤ G + 1 := by
    unfold beitrag
    exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ hq)) (by rw [Nat.mul_div_cancel _ (by decide)]; exact Nat.le_refl _)
  omega

/-- **Befund: Sprungstellen.** An jeder Grenze der Staffel, an der der Satz steigt, bleibt nach dem
    Arbeitslosenversicherungsbeitrag mit einem Cent mehr Beitragsgrundlage **weniger** übrig als genau auf der Grenze. Das gilt
    für alle streng geordneten Grenzen ab 5 Euro, alle Jahre ab 2026 (nach 2027 mit der Lesart der Annahme (7)) und beide Lagen; ob der Satz an der Grenze steigt, steht in
    der Voraussetzung `hs` (2026 steigt er an allen drei Grenzen, siehe `sprung_2026`). -/
theorem sprung_weniger_uebrig (g : Grenzen) (dv : Dv) (jahr : Nat) (h0 : 5 ≤ g.g1) (h1 : g.g1 < g.g2)
    (h2 : g.g2 < g.g3) (st : Stufe) (hst : st ≠ .keine)
    (hs : anteilDnJahr dv jahr st < anteilDnJahr dv jahr st.naechste) :
    nachAlv g dv jahr (grenzeCent g st + 1) < nachAlv g dv jahr (grenzeCent g st) := by
  have hq : ∀ s, anteilDnJahr dv jahr s ≤ 10000 := by
    intro s
    rw [anteilDnJahr_norm]
    have hm := jahrNorm_mem jahr
    generalize jahrNorm jahr = j at hm
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> cases dv <;> cases s <;> decide
  have ha := (anteilDnJahr_abstand dv jahr st st.naechste (by cases st <;> decide)).resolve_left (by omega)
  cases st with
  | keine => exact absurd rfl hst
  | eins =>
    simp only [grenzeCent, Stufe.naechste] at ha ⊢
    simp only [nachAlv, beitragDn, stufe_g1, stufe_zwei g (100 * g.g1 + 1) (by omega) (by omega)]
    exact weniger_uebrig _ _ _ ha (by omega) (hq _)
  | zwei =>
    simp only [grenzeCent, Stufe.naechste] at ha ⊢
    simp only [nachAlv, beitragDn, stufe_zwei g (100 * g.g2) (by omega) (by omega),
      stufe_drei g (100 * g.g2 + 1) (by omega) (by omega) (by omega)]
    exact weniger_uebrig _ _ _ ha (by omega) (hq _)
  | drei =>
    simp only [grenzeCent, Stufe.naechste] at ha ⊢
    simp only [nachAlv, beitragDn, stufe_drei g (100 * g.g3) (by omega) (by omega) (by omega),
      stufe_keine g (100 * g.g3 + 1) (by omega) (by omega) (by omega)]
    exact weniger_uebrig _ _ _ ha (by omega) (hq _)

/-- Ausgewiesen (liest die Tabelle des § 2a Abs 1 ab): 2026 steigt der Satz an allen drei Grenzen (0 auf 1, 1 auf 2, 2 auf
    2,95 vH); mit `sprung_weniger_uebrig` hat die Staffel 2026 damit drei Sprungstellen. -/
theorem sprung_2026 (dv : Dv) :
    anteilDnJahr dv 2026 .eins < anteilDnJahr dv 2026 .zwei ∧ anteilDnJahr dv 2026 .zwei < anteilDnJahr dv 2026 .drei ∧
    anteilDnJahr dv 2026 .drei < anteilDnJahr dv 2026 .keine := by
  cases dv <;> decide

/-- Befund: Der Sprung an der ersten Grenze 2026 ist genau so groß wie die Grenze in Cent: Auf der Grenze `g1` Euro zahlt
    der Dienstnehmer nichts, einen Cent darüber `g1` Cent (1 vH der ganzen Grundlage, abgerundet), bei den Grundbeträgen also
    16,48 Euro für einen Cent mehr. Für alle Grenzen mit `g1 < g2`. -/
theorem sprung_eins_2026 (g : Grenzen) (dv : Dv) (h1 : g.g1 < g.g2) :
    beitragDn g dv 2026 (100 * g.g1) = 0 ∧ beitragDn g dv 2026 (100 * g.g1 + 1) = g.g1 := by
  simp only [beitragDn, stufe_g1, stufe_zwei g (100 * g.g1 + 1) (by omega) (by omega), anteilDnJahr_2026,
    anteilDn2026, beitrag]
  omega

/-- **Befund: Die Falle an der ersten Grenze ist 2026 zwischen `g1` und `2 · g1` Cent breit.** Für alle Grenzen: Liegt die
    Beitragsgrundlage über der ersten Grenze, aber weniger als `g1` Cent darüber (1 vH der Grenze) und nicht über der zweiten
    Grenze, bleibt nach dem Arbeitslosenversicherungsbeitrag weniger übrig als auf der Grenze; ab `2 · g1` Cent darüber (und
    nicht über der zweiten Grenze) wieder mindestens so viel. „Übrig“ heißt nach `nachAlv`, kein Nettolohn. -/
theorem falle_eins_2026 (g : Grenzen) (dv : Dv) (b : Nat) :
    (100 * g.g1 < b → b < 100 * g.g1 + g.g1 → b ≤ 100 * g.g2 →
      nachAlv g dv 2026 b < nachAlv g dv 2026 (100 * g.g1)) ∧
    (100 * g.g1 + 2 * g.g1 ≤ b → b ≤ 100 * g.g2 →
      nachAlv g dv 2026 (100 * g.g1) ≤ nachAlv g dv 2026 b) := by
  constructor
  · intro ha hb hc
    simp only [nachAlv, beitragDn, stufe_g1, stufe_zwei g b ha hc, anteilDnJahr_2026, anteilDn2026, beitrag]
    omega
  · intro ha hc
    have hpos : 100 * g.g1 < b ∨ g.g1 = 0 := by omega
    rcases hpos with hpos | h0
    · simp only [nachAlv, beitragDn, stufe_g1, stufe_zwei g b hpos hc, anteilDnJahr_2026, anteilDn2026, beitrag]
      omega
    · simp only [nachAlv, beitragDn, h0, Nat.mul_zero, anteilDnJahr_2026, anteilDn2026, beitrag]
      omega

/-- Befund: Die Fallen bei den Grundbeträgen des Gesetzestextes (als Grenzen zur Veranschaulichung, kein
    Kalenderjahr), 2026, an ihrem oberen Rand: An der ersten Grenze (1 648 Euro) bleibt bei 1 664,63 Euro noch weniger übrig als
    auf der Grenze, bei 1 664,64 Euro gleich viel; an der zweiten (1 798 Euro) bei 1 816,33 Euro weniger, bei 1 816,34 Euro
    gleich viel; an der dritten (1 948 Euro) bei 1 967,05 Euro weniger, bei 1 967,06 Euro gleich viel. (Geprüft sind die Randpunkte; dass dazwischen überall weniger übrig bleibt, zeigt
    für die erste Grenze `falle_eins_2026` nur bis 16,48 Euro über der Grenze.) -/
theorem fallen_grundbetraege :
    nachAlv grundbetraege .bestehend 2026 166463 < nachAlv grundbetraege .bestehend 2026 164800 ∧
    nachAlv grundbetraege .bestehend 2026 166464 = nachAlv grundbetraege .bestehend 2026 164800 ∧
    nachAlv grundbetraege .bestehend 2026 181633 < nachAlv grundbetraege .bestehend 2026 179800 ∧
    nachAlv grundbetraege .bestehend 2026 181634 = nachAlv grundbetraege .bestehend 2026 179800 ∧
    nachAlv grundbetraege .bestehend 2026 196705 < nachAlv grundbetraege .bestehend 2026 194800 ∧
    nachAlv grundbetraege .bestehend 2026 196706 = nachAlv grundbetraege .bestehend 2026 194800 := by
  decide

/-- Befund: Ohne Sprung im Satz bleibt mit mehr Grundlage nie weniger übrig: Bei einem einheitlichen Satz von 2,95 vH ist
    der Rest nach dem Beitrag monoton (für alle Beitragsgrundlagen). -/
theorem einheitlich_monoton {b b' : Nat} (h : b ≤ b') : b - beitrag b 295 ≤ b' - beitrag b' 295 := by
  unfold beitrag
  omega

/-- **Befund: Wann die Sprungstellen verschwinden.** Ab 2032 (am 31. Dezember 2026 bestehende Dienstverhältnisse) bzw. ab
    2029 (später begonnene) zahlt der Dienstnehmer in jeder Stufe 2,95 vH (Lesart für nicht genannte Jahre, Annahme (7) im Kopf);
    dann bleibt mit mehr Beitragsgrundlage nie weniger übrig, für alle Grenzen und Jahre danach. -/
theorem keine_sprungstelle_spaet (g : Grenzen) (dv : Dv) (jahr : Nat)
    (h : (dv = .bestehend ∧ 2032 ≤ jahr) ∨ (dv = .neu ∧ 2029 ≤ jahr)) {b b' : Nat} (hb : b ≤ b') :
    nachAlv g dv jahr b ≤ nachAlv g dv jahr b' := by
  have hc : ∀ st, anteilDnJahr dv jahr st = 295 := by
    intro st
    rw [anteilDnJahr_norm]
    rcases h with ⟨rfl, hj⟩ | ⟨rfl, hj⟩
    · have hn : jahrNorm jahr = 2032 := by have := jahrNorm_spec jahr; omega
      rw [hn]; cases st <;> decide
    · have hm := jahrNorm_mem jahr
      have hn : 2029 ≤ jahrNorm jahr := by have := jahrNorm_spec jahr; omega
      generalize jahrNorm jahr = j at hm hn
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      rcases hm with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> first | (exfalso; omega) | (cases st <;> decide)
  simp only [nachAlv, beitragDn, hc]
  exact einheitlich_monoton hb

/-- Ausgewiesen (liest die Tabelle des § 11 Abs 6 mit der Lesart der Annahme (7) ab): Das letzte Jahr mit Sprungstelle. Bestehende Dienstverhältnisse haben 2031 noch einen Sprung an der ersten
    Grenze (2,5 auf 2,95 vH), neue 2028 an der ersten (2,0 auf 2,95 vH); in der Übergangszeit liegt der Sprung bei neuen
    Dienstverhältnissen 2027 an der zweiten Grenze (2,0 auf 2,95 vH), an der dritten nicht mehr. -/
theorem letzte_sprungstellen :
    anteilDnJahr .bestehend 2031 .eins < anteilDnJahr .bestehend 2031 .zwei ∧
    anteilDnJahr .bestehend 2031 .zwei = anteilDnJahr .bestehend 2031 .keine ∧
    anteilDnJahr .neu 2028 .eins < anteilDnJahr .neu 2028 .zwei ∧
    anteilDnJahr .neu 2027 .zwei < anteilDnJahr .neu 2027 .drei ∧
    anteilDnJahr .neu 2027 .drei = anteilDnJahr .neu 2027 .keine := by
  decide

/-- Beispiel (Nicht-Leerheit von `sprung_weniger_uebrig`, Voraussetzungen erfüllt): Grundbeträge als Grenzen, bestehendes
    Dienstverhältnis, 2027, erste Grenze (0,5 auf 1,5 vH): auf 1 648 Euro bleiben 1 639,76 Euro, einen Cent darüber
    1 623,29 Euro. -/
theorem sprung_beispiel_2027 :
    nachAlv grundbetraege .bestehend 2027 (grenzeCent grundbetraege .eins + 1) <
      nachAlv grundbetraege .bestehend 2027 (grenzeCent grundbetraege .eins) ∧
    nachAlv grundbetraege .bestehend 2027 (grenzeCent grundbetraege .eins) = 163976 ∧
    nachAlv grundbetraege .bestehend 2027 (grenzeCent grundbetraege .eins + 1) = 162329 :=
  ⟨sprung_weniger_uebrig grundbetraege .bestehend 2027 (by decide) (by decide) (by decide) .eins (by decide) (by decide),
    by decide, by decide⟩

/-- Beispiel (Nicht-Leerheit von `falle_eins_2026`, beide Teile): Grundbeträge als Grenzen; 1 649 Euro liegen in der Falle
    (weniger als 16,48 Euro über der Grenze), 1 680,96 Euro (genau `2 · g1` Cent darüber) nicht mehr. -/
example :
    nachAlv grundbetraege .bestehend 2026 164900 < nachAlv grundbetraege .bestehend 2026 164800 ∧
    nachAlv grundbetraege .bestehend 2026 164800 ≤ nachAlv grundbetraege .bestehend 2026 168096 :=
  ⟨(falle_eins_2026 grundbetraege .bestehend 164900).1 (by decide) (by decide) (by decide),
    (falle_eins_2026 grundbetraege .bestehend 168096).2 (by decide) (by decide)⟩

/-- Beispiel (`beitragDn_monoton` über eine Sprungstelle): Grundbeträge als Grenzen, bestehendes Dienstverhältnis, 2026:
    Auf der ersten Grenze (1 648 Euro) ist der Beitrag 0, einen Cent darüber 16,48 Euro; der Beitrag sinkt nicht. -/
example :
    beitragDn grundbetraege .bestehend 2026 164800 ≤ beitragDn grundbetraege .bestehend 2026 164801 ∧
    beitragDn grundbetraege .bestehend 2026 164800 = 0 ∧ beitragDn grundbetraege .bestehend 2026 164801 = 1648 :=
  ⟨beitragDn_monoton grundbetraege .bestehend 2026 (by decide), by decide, by decide⟩

/-- Beispiel (Nicht-Leerheit von `keine_sprungstelle_spaet`): 2032, bestehendes Dienstverhältnis, Grundbeträge als Grenzen:
    über die frühere erste Grenze hinweg bleibt mit einem Cent mehr nicht weniger übrig. -/
example : nachAlv grundbetraege .bestehend 2032 164800 ≤ nachAlv grundbetraege .bestehend 2032 164801 :=
  keine_sprungstelle_spaet grundbetraege .bestehend 2032 (Or.inl ⟨rfl, by decide⟩) (by decide)

/-! ## Selbständige nach dem 31. Dezember 2026 -/

/-- § 11 Abs 7 (BGBl. I Nr. 138/2026): der Satz für Selbständige mit Beitragsgrundlage innerhalb der Grenzen in den Jahren
    2027 bis 2030, 4,43 vH, in Hundertstel Prozent. -/
def satzSelbstUebergang : Nat := 443

/-- Der Beitrag der nach § 3 AlVG Versicherten (Cent) im Jahr `jahr`; `g` sind die für das Jahr aufgewerteten Grenzen
    (§ 2a Abs 2, Parameter). 2026 die Staffel nach § 2a Abs 5 (Lesart, `beitragSelbstStaffel`); 2027 bis 2030 nach § 11
    Abs 7 innerhalb der Grenzen 4,43 vH, darüber 5,9 vH; ab 2031 voll 5,9 vH, weil § 2a außer Kraft ist und § 11 Abs 6
    Abs 5 nicht nennt. Für Jahre vor 2026 gilt das Modell nicht (frühere Fassungen nicht modelliert). -/
def beitragSelbstJahr (g : Grenzen) (jahr : Nat) (b : Nat) : Nat :=
  if jahr ≤ 2026 then beitragSelbstStaffel g b
  else if jahr ≤ 2030 then
    match stufe g b with
    | .keine => beitrag b (satz .uebrige)
    | _ => beitrag b satzSelbstUebergang
  else beitrag b (satz .uebrige)

/-- Befund: Ab 2031 zahlen Selbständige mit freiwilliger Arbeitslosenversicherung für jede Beitragsgrundlage und alle
    Grenzen den vollen Satz von 5,9 vH, also nie weniger als 2026. -/
theorem selbstaendig_ab_2031_voll (g : Grenzen) (jahr b : Nat) (h : 2031 ≤ jahr) :
    beitragSelbstJahr g jahr b = beitrag b (satz .uebrige) ∧ beitragSelbstJahr g 2026 b ≤ beitragSelbstJahr g jahr b := by
  have h1 : ¬ jahr ≤ 2026 := by omega
  have h2 : ¬ jahr ≤ 2030 := by omega
  refine ⟨by simp only [beitragSelbstJahr, h1, h2, ↓reduceIte], ?_⟩
  simp only [beitragSelbstJahr, h1, h2, ↓reduceIte, Nat.le_refl, beitragSelbstStaffel]
  split
  · exact Nat.le_refl _
  · apply beitrag_monoton (Nat.le_refl _)
    rename_i hk
    generalize stufe g b = st at *
    cases st <;> simp_all [anteilDn2026, satzHaelfte, satz]

/-- Befund: 2027 bis 2030 liegt der Beitrag innerhalb der Grenzen bei 4,43 vH, darüber bei 5,9 vH. -/
theorem selbstaendig_2027_bis_2030 (g : Grenzen) (jahr b : Nat) (h1 : 2027 ≤ jahr) (h2 : jahr ≤ 2030) :
    (stufe g b ≠ .keine → beitragSelbstJahr g jahr b = beitrag b satzSelbstUebergang) ∧
    (stufe g b = .keine → beitragSelbstJahr g jahr b = beitrag b (satz .uebrige)) := by
  have h3 : ¬ jahr ≤ 2026 := by omega
  simp only [beitragSelbstJahr, h3, h2, ↓reduceIte]
  cases stufe g b <;> simp

/-- Befund: Wählt ein Selbständiger die kleinste Beitragsgrundlage (ein Viertel der Höchstbeitragsgrundlage nach § 48 GSVG
    2026, 2 021,25 Euro) und liegt sie nicht über der ersten Grenze (Annahme, die Grenzen sind Parameter; die Begründung zum
    Antrag 1197/A geht für 2026 davon aus), zahlt er 2026 59,62 Euro (2,95 vH), 2027 89,54 Euro (4,43 vH) und 2031 119,25
    Euro (5,9 vH). (Für 2027 und 2031 ist mit der Höchstbeitragsgrundlage 2026 gerechnet.) -/
theorem selbstaendig_viertel (g : Grenzen) (h : bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 ≤ 100 * g.g1) :
    beitragSelbstJahr g 2026 (bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026) = 5962 ∧
    beitragSelbstJahr g 2027 (bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026) = 8954 ∧
    beitragSelbstJahr g 2031 (bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026) = 11925 := by
  have hv : bglSelbst .viertel GSVG.Beitragsgrundlage.hbgMonat2026 = 202125 := by decide
  rw [hv] at h ⊢
  have hs : stufe g 202125 = .eins := by
    unfold stufe
    simp [h]
  simp only [beitragSelbstJahr, beitragSelbstStaffel, hs]
  decide

/-- Beispiel (Nicht-Leerheit, beide Ausgänge): Mit frei gewählten Grenzen von 2 100, 2 300 und 2 500 Euro (kein
    Kalenderjahr) liegt das Viertel in der ersten Stufe und `selbstaendig_viertel` greift; mit den Grundbeträgen des
    Gesetzestextes als Grenzen liegt es über der Staffel und kostet in jedem Jahr 119,25 Euro. Die Grenzen 2030 und 2031. -/
theorem selbstaendig_2026_2027 :
    beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2026 202125 = 5962 ∧ beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2027 202125 = 8954 ∧
    beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2030 202125 = 8954 ∧ beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2031 202125 = 11925 ∧
    beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2030 250000 = 11075 ∧ beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2030 250001 = 14750 ∧
    beitragSelbstJahr grundbetraege 2026 202125 = 11925 ∧ beitragSelbstJahr grundbetraege 2027 202125 = 11925 := by
  decide

/-- Befund: In der dritten Stufe (2026 bei den Grenzen 2 100/2 300/2 500 ein Satz von 4,95 vH) wird es 2027 billiger, nicht
    teurer: Der Satz von § 11 Abs 7 ist für alle Stufen derselbe. -/
theorem selbstaendig_dritte_stufe_billiger :
    beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2027 240000 < beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2026 240000 := by
  decide

end AustrianLawLean.AMPFG.Arbeitslosenversicherung
