import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.Tarif

/-!
# Steuerabsetzbeträge und Familienbonus Plus (§ 33 Abs 2, 3a, 4 bis 8 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026
(<https://ris.bka.gv.at/eli/bgbl/1988/400/P33/NOR40282717>) sowie bereits kundgemachte Fassung ab
1. Jänner 2027 (<https://ris.bka.gv.at/eli/bgbl/1988/400/P33/NOR40282789>) und
Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3
(<https://ris.bka.gv.at/eli/bgbl/ii/2026/260/P3/NOR40280617>).
EStG 1988 (Gesetzesnummer `10004570`): § 124b (`NOR40282710`, Z 475).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 33 `NOR40279893`, § 33 `NOR40279911`, § 124b `NOR40280839`.

§ 33 Abs 1a EStG 1988 (Auszug): „Die für die Anwendung der Steuersätze für Einkommensteile bis eine
Million Euro festgesetzten Grenzbeträge sowie die für die Anwendung des Abs. 4, des Abs. 5 Z 1 bis 3,
des Abs. 6 und des Abs. 8 festgesetzten Beträge unterliegen einer Inflationsanpassung nach Maßgabe
des § 33a.“

§ 33 Abs 2 EStG 1988: „Von dem sich nach Abs. 1 ergebenden Betrag sind Absetzbeträge in folgender
Reihenfolge abzuziehen:
1. Der Familienbonus Plus gemäß Abs. 3a; der Familienbonus Plus ist insoweit nicht abzuziehen, als er
   jene Steuer übersteigt, die auf das gemäß Abs. 1 zu versteuernde Einkommen entfällt.
2. Die Absetzbeträge nach Abs. 4 bis 6.“

§ 33 Abs 3a Z 1 EStG 1988: „Der Familienbonus Plus beträgt
a) bis zum Ablauf des Monats, in dem das Kind das 18. Lebensjahr vollendet, für jeden Kalendermonat
   166,68 Euro,
b) nach Ablauf des Monats, in dem das Kind das 18. Lebensjahr vollendet, für jeden Kalendermonat
   58,34 Euro.“

§ 33 Abs 3a Z 3 EStG 1988 (Fassung 2026, NOR40279893, gekürzt): Bei zwei Anspruchsberechtigten
(Familienbeihilfenberechtigter und (Ehe-)Partner oder Unterhaltsverpflichteter) steht der
Familienbonus Plus wahlweise einem zur Gänze (100 %) oder beiden je zur Hälfte (50 % / 50 %) zu.
„Wird von den Anspruchsberechtigten die Berücksichtigung in einer Höhe beantragt, die insgesamt über
das nach Z 1 oder Z 2 zustehende Ausmaß hinausgeht, ist jeweils die Hälfte des monatlich zustehenden
Betrages zu berücksichtigen.“

§ 33 Abs 3a Z 2 bis 4 EStG 1988 (Fassung ab 1. Jänner 2027, NOR40282789, gekürzt): Hat das Kind das
4. Lebensjahr noch nicht vollendet (oder wird erhöhte Familienbeihilfe nach § 8 Abs 4 FLAG bezogen;
bei Z 2 auch bei einem anderen haushaltszugehörigen Kind unter 4), bleibt 100 % / 0 % oder 50 % / 50 %
möglich. Andernfalls sind bei zwei Anspruchsberechtigten nur noch **75 % / 25 %** oder **50 % / 50 %**
zulässig; 100 % verbleiben nur, wenn es bloß einen Anspruchsberechtigten gibt (Z 2 lit c).

§ 33 Abs 4 EStG 1988 (Werte 2026 laut Gesetzestext; 2027 laut VO NOR40280617):
- Z 1 (Alleinverdienerabsetzbetrag, AVAB): bei 1 Kind 612 € (2027: 626 €), bei 2 Kindern 828 €
  (2027: 847 €), für das 3. und jedes weitere Kind je +273 € (2027: +280 €); mehr als sechs Monate
  im Kalenderjahr in Ehe, eingetragener Partnerschaft oder Lebensgemeinschaft; Partnereinkünfte
  höchstens 7 411 € (2027: 7 579 €).
- Z 2 (Alleinerzieherabsetzbetrag, AEAB): gleiche Beträge; mehr als sechs Monate im Kalenderjahr
  nicht in einer Gemeinschaft mit einem (Ehe-)Partner.
- Z 3 (Unterhaltsabsetzbetrag, UAB): monatlich 38 € (2027: 39 €) für das 1. Kind, 56 € (2027: 58 €)
  für das 2. Kind, 75 € (2027: 77 €) für jedes weitere Kind; bei Teilzahlung Umrechnung in voll
  geleistete Monate (lit d).

§ 33 Abs 5 EStG 1988 (Dienstverhältnis): Verkehrsabsetzbetrag 496 € (2027: 508 €); bei
Pendlerpauschale erhöht auf 853 € (2027: 873 €) bis 15 069 € (2027: 15 411 €) Einkommen, einschleifend
bis 16 056 € (2027: 16 420 €); Zuschlag 804 € (2027: 823 €) bis 19 761 € (2027: 20 209 €),
einschleifend bis 30 259 € (2027: 30 945 €); Pendlereuro 6 € pro Kilometer einfacher Fahrtstrecke.

§ 33 Abs 6 EStG 1988 (Pension, nur wenn Abs 5 nicht zusteht): Pensionistenabsetzbetrag 1 020 €
(2027: 1 044 €) bis 21 614 € (2027: 22 104 €), einschleifend bis 31 494 € (2027: 32 208 €); erhöhter
Pensionistenabsetzbetrag (über 6 Monate verheiratet/verpartnert, Partnereinkünfte ≤ 2 720 € bzw.
2027: 2 782 €, kein AVAB) 1 502 € (2027: 1 537 €) bis 24 616 € (2027: 25 174 €), einschleifend bis
31 494 € (2027: 32 208 €).

§ 33 Abs 7 und Abs 8 EStG 1988 (gekürzt): Kindermehrbetrag (700 € pro Kind abzüglich Tarifsteuer)
sowie Negativsteuer / SV-Rückerstattung bei Einkommensteuer unter null (AVAB/AEAB bis zur negativen
Steuer; 55 % SV-Beiträge bis 496 € / 750 € bei Pendlerpauschale + 804 € SV-Bonus, 2027: 508 / 767 /
823 €; Pensionisten 80 % bis 723 €, 2027: 740 €; stets begrenzt durch die negative Steuer nach Abs 1
und 2).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** LStR 2002 Rz 769 (BMF-Findok, Fassung 26 ab 18. 12. 2025, GZ 2025-0.951.634; Abschnitt 11.3, Kapitelfassung ab 4. 12. 2024; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/lstr-2002/rz-769`; Quelle: Bundesministerium für Finanzen, Findok): „Der Familienbonus Plus steht unbeschränkt Steuerpflichtigen für ein Kind zu, für das Familienbeihilfe nach dem FLAG 1967 gewährt wird. Nicht erforderlich ist, dass für das Kind für mehr als sechs Monate im Kalenderjahr Familienbeihilfe zusteht. Der Familienbonus Plus ist ein Monatsbetrag und steht nur auf Antrag zu.“ Und zu den Beträgen ab 2024: „166,68 Euro […] bis zu dem Monat, in dem das Kind den 18. Geburtstag hat, und 58,34 Euro […] ab dem Monat nach dem 18. Geburtstag, so lange für das Kind Familienbeihilfe gewährt wird.“ Verhältnis zum modellierten Gesetz (§ 33 Abs 3a Z 1 EStG 1988): **deckt** die Monatsbeträge und die altersabhängige Umstellung und **ergänzt** die Klarstellung, dass keine Sechs-Monats-Mindestdauer des Familienbeihilfenbezugs erforderlich ist (die im Gesetz ab 1. Jänner 2027 geltende Fassung `NOR40282789` liegt nach dem Fassungsdatum der LStR).

## Rechtsprechung

* **VwGH 19.10.2023, Ro 2023/13/0017** (`ECLI:AT:VWGH:2023:RO2023130017.J09` und `.J06`): Der
  Familienbonus Plus ist mit dem Unterhaltsabsetzbetrag verknüpft; für einen Monat ohne
  Unterhaltsabsetzbetrag steht dem Unterhaltsverpflichteten kein Familienbonus Plus zu. Teilzahlungen
  beim Unterhalt werden in voll geleistete Monatsbeträge umgerechnet (`uabErfuellteMonate`).
* **VwGH 26.4.2023, Ra 2022/15/0057** (`ECLI:AT:VWGH:2023:RA2022150057.L03`): Bestätigt als Quelle
  die gesetzliche Kürzung bei konkurrierenden Anträgen über 100 % auf jeweils 50 % und erläutert die
  verfahrensrechtliche Rückwirkung (§ 295a BAO).
* **VfGH VfSlg 19.517/2011** (G 27/11, 29.9.2011, `ECLI:AT:VFGH:2011:G27.2011`): Bestätigt als Quelle
  die Verfassungsmäßigkeit des gesetzlichen Ausschlusses kinderloser Paare vom AVAB.

## Spannungen

### Kindermehrbetrag bei mehreren Kindern: vervielfachte Schwelle statt fester 700-Euro-Grenze
**Art:** Materialien

**Wortlaut:** § 33 Abs 7 EStG 1988 (`NOR40279893`): „Ergibt sich bei Steuerpflichtigen, die“ […] „nach Abs. 1 eine Einkommensteuer unter 700 Euro, gilt bei Vorhandensein eines Kindes (§ 106 Abs. 1) Folgendes: Die Differenz zwischen 700 Euro und der Einkommensteuer nach Abs. 1 ist als Kindermehrbetrag zu erstatten“ […] „Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro.“

**Materialien:** ErläutRV 190 BlgNR XXVI. GP (Jahressteuergesetz 2018, Zu Z 11 lit f, <https://www.parlament.gv.at/dokument/XXVI/I/190/fnameorig_698480.html>, damals mit dem Ursprungsbetrag von 250 Euro): „Bei Vorhandensein von mehreren Kindern gemäß § 106 Abs. 1 ist der Betrag von 250 Euro entsprechend zu vervielfachen. Beispiel 2: Ein nichtselbständiger Alleinerzieher bezieht für zwei in Österreich lebende Kinder für mehr als sechs Monate im Kalenderjahr Familienbeihilfe. Seine Tarifsteuer vor Berücksichtigung des Familienbonus Plus und sonstiger Absetzbeträge beträgt 300 Euro. Dem Steuerpflichtigen steht ein Kindermehrbetrag von 200 Euro zu (Differenz zwischen 500 Euro und der Steuer gemäß Abs. 1 in Höhe von 300 Euro).“ Eine VwGH-Entscheidung zu dieser Mehrkinder-Schwelle wurde nicht gefunden.

**Modell:** `kindermehrbetragCent` folgt den Materialien und vervielfacht auch die Einkommensteuerschwelle mit der Kinderzahl (`70000 * kinder`). Die isolierte Wortlautlesart mit fester 700-Euro-Eingangsschwelle (`kindermehrbetragFesteSchwelleCent`) ergibt bei zwei Kindern ab 700 Euro Tarifsteuer 0 Euro statt der Differenz zu 1 400 Euro (`kindermehrbetrag_lesarten_unterschied`: bei zwei Kindern und 800 Euro Tarifsteuer 600 Euro gegen 0 Euro, sowie ein Sprung von 700,01 Euro auf 0 Euro an der 700-Euro-Grenze). Bei einem Kind stimmen beide Lesarten für jede Tarifsteuer überein (`kindermehrbetrag_lesarten_ein_kind`). Die Partner-Schwelle nach lit b ist im Parameter `berechtigt` gekapselt; ob sie sich je weiterem Kind erhöht, führen `kindermehrPartnerUnterGrenzeFest` und `kindermehrPartnerUnterGrenzeVervielfacht` als zwei Lesarten (`kindermehr_partner_lesarten_weichen_ab_gdw`, Offenes Recht Befund 17). Die Materialien nennen die Partnergrenze nicht, und **LStR 2002 Rz 810a** (Register-Id `bmf-findok/lstr-2002/rz-810a`) sagt: „Der Betrag von 700 Euro (bis 2023: 550 Euro) kommt bei einem Kind zur Anwendung und erhöht sich für jedes weitere Kind (§ 106 Abs. 1 EStG 1988) um den Betrag von 700 Euro (bis 2023: 550 Euro).“ Ob damit auch die Grenzen wachsen, sagt die Randzahl nicht.

## Befunde

* **Die Reihenfolge in § 33 Abs 2 spart bares Geld (`gesetzliche_reihenfolge_nie_schlechter`,
  `reihenfolge_spart_volles_avab`):** Weil der Familienbonus Plus die Tarifsteuer nur auf 0 drücken
  darf, die danach abgezogenen Absetzbeträge (AVAB/AEAB, Verkehrs-, Pensionistenabsetzbetrag) aber
  unter 0 gehen und nach Abs 8 erstattet werden können, ist die gesetzliche Reihenfolge niemals
  schlechter als die umgekehrte — und rettet bei mittlerer Tarifsteuer den gesamten AVAB/AEAB (im
  Beispiel 612 €).
* **Reform 2027 beim Familienbonus Plus (`ab2027_kein_voller_fbp_bei_kind_ab_4`,
  `ab2027_verlust_einverdiener_paar`):** Ab 1. Jänner 2027 fällt bei zwei Anspruchsberechtigten die
  100-%-Aufteilung weg, sobald kein Kind unter 4 (und keines mit erhöhter Familienbeihilfe) vorhanden
  ist — erlaubt sind dann nur noch 75 % / 25 % oder 50 % / 50 %. Bei einem Paar, bei dem ein Partner
  unter der Steuergrenze bleibt (0 € Tarifsteuer, ohne Kindermehrbetrags-Ausgleich nach Abs 7) und der
  andere genug Steuer zahlt, sinkt die gemeinsame Steuerentlastung bei einem Kind ab 4 (unter 18) um
  **500,04 €** pro Jahr.
* **Halbe Cent ab 2027 bei Kindern ab 18 (`fbp_cent_teilbarkeit`):** `166,68 €` ist durch 4 teilbar
  (`41,67 €` für 25 %), `58,34 €` aber nicht (`5834 % 4 = 2`): Bei einem einzelnen Monat entstehen
  `14,585 €` bzw. `43,755 €`, obwohl das Gesetz für die 75-%- oder 25-%-Aufteilung keine
  Cent-Rundungsregel nennt. Über 12 volle Monate geht es wieder auf ganze Cent auf (`175,02 €` /
  `525,06 €`).
* **Genau 6 Monate Partnerschaft — die Lücke zwischen AVAB und AEAB
  (`sechs_monate_weder_avab_noch_aeab`):** Beide Absetzbeträge verlangen „mehr als sechs Monate“
  (in bzw. außerhalb einer Partnerschaft). Wer im Kalenderjahr genau sechs Monate in einer
  Partnerschaft lebt und sechs Monate allein, erfüllt keinen der beiden Tatbestände.
* **Effektive Grenzbelastung über 55 % durch Einschleifen (`erhoehter_vab_grenzbelastung_ueber_55`):**
  Betrachtet man Tarifsteuer und erhöhten Verkehrsabsetzbetrag (ohne weitere Absetzbeträge; auch bei
  Einbeziehung der SV-Rückerstattung nach Abs 8 bleibt der Anstieg im Einschleifbereich erhalten),
  schmilzt 2026 der Vorteil von 357 € (853 € auf 496 €) innerhalb von nur 987 € Einkommen (15 069 €
  bis 16 056 €) ab — das sind ~36,2 % zusätzlich zur 20-%-Tarifstufe, also **~56,2 % effektive
  Grenzbelastung**, höher als der 55-%-Millionärssatz (aber unter 100 %).
* **Alle 22 Beträge der Verordnung 2027 folgen aus der Formel (`betraege2027_nach_verordnung`):**
  Sämtliche 22 in § 3 der Inflationsanpassungsverordnung 2027 genannten Absetzbeträge und Grenzen
  erfüllen exakt `Tarif.anheben2027`. Familienbonus Plus (Abs 3a), Pendlereuro (Abs 5 Z 4) und
  Kindermehrbetrag (Abs 7) sind hingegen nicht in Abs 1a genannt und werden nicht valorisiert.

## Nicht modelliert

* Kinderabsetzbetrag (§ 33 Abs 3: gemeinsame Auszahlung mit der Familienbeihilfe, keine Verrechnung
  mit der Einkommensteuer): nur der Monatsbetrag (`kabMonatCent`), nicht Anspruch und Auszahlung.
* Aufenthaltsprüfung (EU, EWR oder Schweiz) im Detail, Familienbeihilfe-Vorfrage (FLAG 1967) und
  ausländische Differenzzahlungen (VwGH Ra 2021/15/0067).
* Verfahrensrechtliche Rückwirkung nach § 295a BAO (Abs 3a Z 3 lit d–e / ab 2027 Z 5–6).
* Verbot des Werbungskostenpauschbetrages bei Pensionisten (§ 33 Abs 6 Satz 2), steuerfreie Zulagen
  (§ 3 Abs 1 Z 4 lit f) und zwischenstaatlich steuerfreie Einkünfte (§ 33 Abs 7, Abs 8 Z 4).
* Rundung der festgesetzten Einkommensteuer auf volle Euro (§ 39 Abs 3, siehe `EStG.Tarif`) sowie
  Durchschnittssteuersatz und Progressionsvorbehalt (§ 33 Abs 10).

**Änderung BGBl. I Nr. 129/2026** (§ 33, `NOR40282717`, seit 29. Dezember 2026): § 33 Abs 7 lit a gilt „sofern nicht der (Ehe)Partner nach lit. b Anspruch auf den Kindermehrbetrag hat“ (`kindermehrLitA`). Die Fassung ab 1. Jänner 2027 (`NOR40282789`) nennt die Beträge der Verordnung 2027 selbst, auch den Kinderabsetzbetrag von 70,90 Euro (unverändert zum Modell).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 Abs 2, 3a, 4–8 EStG 1988 (2026 & ab 2027), Inflationsanpassungsverordnung 2027 § 3, VwGH Ro 2023/13/0017, Ra 2022/15/0057, VfGH VfSlg 19.517/2011 | `gesetzliche_reihenfolge_nie_schlechter`, `reihenfolge_spart_volles_avab`, `ab2027_verlust_einverdiener_paar`, `sechs_monate_weder_avab_noch_aeab`, `erhoehter_vab_grenzbelastung_ueber_55`, `betraege2027_nach_verordnung`

namespace AustrianLawLean.EStG.Absetzbetraege

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Inflationsangepasste Beträge pro Kalenderjahr (§ 33 Abs 1a, 4 bis 6, 8) -/

/-- Alle nach § 33 Abs 1a EStG 1988 inflationsangepassten Absetzbeträge und Einkommensgrenzen
    eines Kalenderjahres (in ganzen Euro). -/
structure Betraege where
  jahr : Nat
  /-- Abs 4 Z 1 und Z 2: AVAB/AEAB bei einem Kind. -/
  avab1 : Nat
  /-- Abs 4 Z 1 und Z 2: AVAB/AEAB bei zwei Kindern. -/
  avab2 : Nat
  /-- Abs 4 Z 1 und Z 2: Erhöhung für das dritte und jedes weitere Kind. -/
  avabWeitere : Nat
  /-- Abs 4 Z 1: Höchsteinkünfte des (Ehe-)Partners für den AVAB. -/
  partnerGrenze : Nat
  /-- Abs 4 Z 3: Unterhaltsabsetzbetrag monatlich (1., 2., 3.+ Kind). -/
  uab1 : Nat
  uab2 : Nat
  uabWeitere : Nat
  /-- Abs 5 Z 1: Verkehrsabsetzbetrag. -/
  vab : Nat
  /-- Abs 5 Z 2: Erhöhter Verkehrsabsetzbetrag (bei Pendlerpauschale) und Einschleifgrenzen. -/
  vabErhoeht : Nat
  vabErhoehtUnter : Nat
  vabErhoehtOber : Nat
  /-- Abs 5 Z 3: Zuschlag zum Verkehrsabsetzbetrag und Einschleifgrenzen. -/
  vabZuschlag : Nat
  vabZuschlagUnter : Nat
  vabZuschlagOber : Nat
  /-- Abs 6 Z 1–2: Erhöhter Pensionistenabsetzbetrag (Partnergrenze, Betrag, Einschleifgrenzen). -/
  pabPartnerGrenze : Nat
  pabErhoeht : Nat
  pabErhoehtUnter : Nat
  pabOber : Nat
  /-- Abs 6 Z 3: Pensionistenabsetzbetrag (Betrag und Untergrenze; Obergrenze gleich `pabOber`). -/
  pab : Nat
  pabUnter : Nat
  /-- Abs 8 Z 2–3: Höchstbeträge SV-Rückerstattung (Pendler und Pensionisten; Basis = `vab`,
      SV-Bonus = `vabZuschlag`). -/
  svPendlerMax : Nat
  svPensionMax : Nat

/-- Werte 2026 laut Gesetzestext (§ 33 EStG 1988, NOR40279893). -/
def betraege2026 : Betraege where
  jahr := 2026
  avab1 := 612
  avab2 := 828
  avabWeitere := 273
  partnerGrenze := 7411
  uab1 := 38
  uab2 := 56
  uabWeitere := 75
  vab := 496
  vabErhoeht := 853
  vabErhoehtUnter := 15069
  vabErhoehtOber := 16056
  vabZuschlag := 804
  vabZuschlagUnter := 19761
  vabZuschlagOber := 30259
  pabPartnerGrenze := 2720
  pabErhoeht := 1502
  pabErhoehtUnter := 24616
  pabOber := 31494
  pab := 1020
  pabUnter := 21614
  svPendlerMax := 750
  svPensionMax := 723

/-- Werte 2027 laut § 3 Inflationsanpassungsverordnung 2027 (BGBl. II Nr. 260/2026, NOR40280617). -/
def betraege2027 : Betraege where
  jahr := 2027
  avab1 := 626
  avab2 := 847
  avabWeitere := 280
  partnerGrenze := 7579
  uab1 := 39
  uab2 := 58
  uabWeitere := 77
  vab := 508
  vabErhoeht := 873
  vabErhoehtUnter := 15411
  vabErhoehtOber := 16420
  vabZuschlag := 823
  vabZuschlagUnter := 20209
  vabZuschlagOber := 30945
  pabPartnerGrenze := 2782
  pabErhoeht := 1537
  pabErhoehtUnter := 25174
  pabOber := 32208
  pab := 1044
  pabUnter := 22104
  svPendlerMax := 767
  svPensionMax := 740

/-- Befund: Alle 22 Absetzbeträge und Einkommensgrenzen in § 3 der Inflationsanpassungsverordnung
    2027 folgen exakt aus der Rechenvorschrift in § 2 (`Tarif.anheben2027`: +2,2666 % periodisch, auf volle
    Euro aufgerundet). -/
theorem betraege2027_nach_verordnung :
    betraege2027.avab1 = Tarif.anheben2027 betraege2026.avab1 ∧
    betraege2027.avab2 = Tarif.anheben2027 betraege2026.avab2 ∧
    betraege2027.avabWeitere = Tarif.anheben2027 betraege2026.avabWeitere ∧
    betraege2027.partnerGrenze = Tarif.anheben2027 betraege2026.partnerGrenze ∧
    betraege2027.uab1 = Tarif.anheben2027 betraege2026.uab1 ∧
    betraege2027.uab2 = Tarif.anheben2027 betraege2026.uab2 ∧
    betraege2027.uabWeitere = Tarif.anheben2027 betraege2026.uabWeitere ∧
    betraege2027.vab = Tarif.anheben2027 betraege2026.vab ∧
    betraege2027.vabErhoeht = Tarif.anheben2027 betraege2026.vabErhoeht ∧
    betraege2027.vabErhoehtUnter = Tarif.anheben2027 betraege2026.vabErhoehtUnter ∧
    betraege2027.vabErhoehtOber = Tarif.anheben2027 betraege2026.vabErhoehtOber ∧
    betraege2027.vabZuschlag = Tarif.anheben2027 betraege2026.vabZuschlag ∧
    betraege2027.vabZuschlagUnter = Tarif.anheben2027 betraege2026.vabZuschlagUnter ∧
    betraege2027.vabZuschlagOber = Tarif.anheben2027 betraege2026.vabZuschlagOber ∧
    betraege2027.pabPartnerGrenze = Tarif.anheben2027 betraege2026.pabPartnerGrenze ∧
    betraege2027.pabErhoeht = Tarif.anheben2027 betraege2026.pabErhoeht ∧
    betraege2027.pabErhoehtUnter = Tarif.anheben2027 betraege2026.pabErhoehtUnter ∧
    betraege2027.pabOber = Tarif.anheben2027 betraege2026.pabOber ∧
    betraege2027.pab = Tarif.anheben2027 betraege2026.pab ∧
    betraege2027.pabUnter = Tarif.anheben2027 betraege2026.pabUnter ∧
    betraege2027.svPendlerMax = Tarif.anheben2027 betraege2026.svPendlerMax ∧
    betraege2027.svPensionMax = Tarif.anheben2027 betraege2026.svPensionMax := by
  decide

/-! ## Familienbonus Plus (§ 33 Abs 3a): Beträge und Aufteilung 2026 vs. 2027 -/

/-- § 33 Abs 3 EStG: Kinderabsetzbetrag je Kind und Monat in Cent. Der Gesetzestext nennt 67,80 Euro, die
    Anmerkung für 2025 70,90 Euro (BGBl. II Nr. 314/2024); nach § 124b Z 475 (`NOR40280839`: „§ 33 Abs. 3
    Z 2 […] ist für die Kalenderjahre 2026 bis 2028 nicht anzuwenden“) bleibt es 2026 bis 2028 bei diesem
    Betrag. Andere Jahre: `none`. -/
def kabMonatCent (jahr : Nat) : Option Nat :=
  if 2025 ≤ jahr ∧ jahr ≤ 2028 then some 7090 else none

/-- **Satz:** Der Kinderabsetzbetrag ist von 2025 bis 2028 gleich; davor und danach steht er nicht im Modell. -/
theorem kabMonatCent_grenzen :
    kabMonatCent 2024 = none ∧ kabMonatCent 2025 = some 7090 ∧ kabMonatCent 2028 = some 7090 ∧
    kabMonatCent 2029 = none := by
  decide

/-- § 33 Abs 3a Z 1 EStG: Monatlicher Familienbonus Plus in Cent — 166,68 € bis zum Ablauf des
    18. Geburtstagsmonats (`volljaehrig = false`), danach 58,34 € (`volljaehrig = true`).
    Nicht inflationsangepasst (§ 33 Abs 1a). -/
def fbpMonatCent (volljaehrig : Bool) : Nat :=
  if volljaehrig then 5834 else 16668

/-- Familienbonus Plus je Monat im Jahr `jahr`. Für 2026 und 2027 ist keine Änderung kundgemacht (die Fassung ab 2027 nennt dieselben
    Beträge); für andere Jahre `none`. -/
def fbpMonatImJahrCent (jahr : Nat) (volljaehrig : Bool) : Option Nat :=
  if 2026 ≤ jahr ∧ jahr ≤ 2027 then some (fbpMonatCent volljaehrig) else none

/-- **Satz:** Der Familienbonus Plus ist 2026 und 2027 gleich; davor und danach sagt das Modell nichts. -/
theorem fbpMonatImJahr_grenzen :
    fbpMonatImJahrCent 2025 false = none ∧ fbpMonatImJahrCent 2026 false = some 16668 ∧
    fbpMonatImJahrCent 2027 true = some 5834 ∧ fbpMonatImJahrCent 2028 false = none := by decide

/-- Jährlicher Familienbonus Plus in Cent (12 Monate): 2 000,16 € unter 18 bzw. 700,08 € ab 18. -/
def fbpJahrCent (volljaehrig : Bool) : Nat :=
  12 * fbpMonatCent volljaehrig

/-- Mögliche Anteile am Familienbonus Plus nach § 33 Abs 3a (2026: 100 % / 50 % / 0 %; ab 2027
    zusätzlich 75 % / 25 %). -/
inductive Aufteilung where
  | null
  | einViertel
  | halb
  | dreiViertel
  | ganz
  deriving DecidableEq, Repr

/-- Anteil in Vierteln (0 bis 4). -/
def Aufteilung.viertel : Aufteilung → Nat
  | .null => 0
  | .einViertel => 1
  | .halb => 2
  | .dreiViertel => 3
  | .ganz => 4

/-- Anteiliger Familienbonus Plus für `monate` Monate, exakt in Viertel-Cent (so entstehen keine
    Rundungsfehler bei 75 % / 25 % von 58,34 €). -/
def fbpAnteilViertelCent (volljaehrig : Bool) (monate : Nat) (a : Aufteilung) : Nat :=
  monate * fbpMonatCent volljaehrig * a.viertel

/-- Anteiliger Familienbonus Plus für 12 volle Monate in ganzen Cent (geht für beide Altersstufen
    und alle Viertel-Aufteilungen exakt ohne Rest auf). -/
def fbpJahrAnteilCent (volljaehrig : Bool) (a : Aufteilung) : Nat :=
  fbpAnteilViertelCent volljaehrig 12 a / 4

/-- Befund zu den Cent-Beträgen des Familienbonus Plus:
    - Unter 18 (166,68 €) ist der Monatsbetrag durch 4 teilbar (25 % = 41,67 €, 75 % = 125,01 €).
    - Ab 18 (58,34 €) lässt der Monatsbetrag bei Division durch 4 den Rest 2: In einem einzelnen Monat
      ergeben 25 % (14,585 €) und 75 % (43,755 €) halbe Cent, ohne dass § 33 Abs 3a eine
      Rundungsregel nennt.
    - Über ein ganzes Jahr (12 Monate) geht auch der Betrag ab 18 exakt auf ganze Cent auf
      (25 % = 175,02 €, 75 % = 525,06 €). -/
theorem fbp_cent_teilbarkeit :
    fbpMonatCent false % 4 = 0 ∧
    fbpMonatCent true % 4 = 2 ∧
    (12 * fbpMonatCent true) % 4 = 0 ∧
    fbpJahrAnteilCent false .ganz = 200016 ∧
    fbpJahrAnteilCent false .dreiViertel = 150012 ∧
    fbpJahrAnteilCent false .einViertel = 50004 ∧
    fbpJahrAnteilCent true .ganz = 70008 ∧
    fbpJahrAnteilCent true .dreiViertel = 52506 ∧
    fbpJahrAnteilCent true .einViertel = 17502 := by
  decide

/-- § 33 Abs 3a Z 3 (Fassung 2026, NOR40279893): Zulässige Aufteilung `(a, b)` zwischen zwei
    Anspruchsberechtigten bzw. bei einem alleinigen Berechtigten (`nurEinBerechtigter = true`). -/
def aufteilungZulaessig2026 (nurEinBerechtigter : Bool) (a b : Aufteilung) : Bool :=
  if nurEinBerechtigter then
    a == .ganz && b == .null
  else
    (a == .ganz && b == .null) || (a == .null && b == .ganz) || (a == .halb && b == .halb)

/-- § 33 Abs 3a Z 2 und Z 3 (Fassung ab 1. Jänner 2027, NOR40282789):
    - Bei nur einem Berechtigten: 100 % / 0 % (Z 2 lit c).
    - Bei zwei Berechtigten und Kind unter 4 Jahren oder mit erhöhter Familienbeihilfe (bei Z 2 auch
      anderes haushaltszugehöriges Kind unter 4): 100 % / 0 % oder 50 % / 50 % (Z 2 lit a, Z 3 lit a).
    - Sonst bei zwei Berechtigten: nur noch **75 % / 25 %** oder **50 % / 50 %** (Z 2 lit b,
      Z 3 lit b).
    @key 10004570/p33/abs3a/z2/satz1
    @key 10004570/p33/abs3a/z2/lita/satz1
    @key 10004570/p33/abs3a/z2/lita/strich1
    @key 10004570/p33/abs3a/z2/lita/strich2
    @key 10004570/p33/abs3a/z2/lita/s1
    @key 10004570/p33/abs3a/z2/litb/satz1
    @key 10004570/p33/abs3a/z2/litb/strich1
    @key 10004570/p33/abs3a/z2/litb/strich2
    @key 10004570/p33/abs3a/z2/litc
    @key 10004570/p33/abs3a/z3/lita/satz1
    @key 10004570/p33/abs3a/z3/lita/strich1
    @key 10004570/p33/abs3a/z3/lita/strich2
    @key 10004570/p33/abs3a/z3/lita/s1
    @key 10004570/p33/abs3a/z3/litb/satz1
    @key 10004570/p33/abs3a/z3/litb/strich1
    @key 10004570/p33/abs3a/z3/litb/strich2 -/
def aufteilungZulaessig2027 (nurEinBerechtigter kindUnter4OderErhoehteFB : Bool)
    (a b : Aufteilung) : Bool :=
  if nurEinBerechtigter then
    a == .ganz && b == .null
  else if kindUnter4OderErhoehteFB then
    (a == .ganz && b == .null) || (a == .null && b == .ganz) || (a == .halb && b == .halb)
  else
    (a == .dreiViertel && b == .einViertel) ||
    (a == .einViertel && b == .dreiViertel) ||
    (a == .halb && b == .halb)

/-- Jede zulässige Aufteilung (2026 wie 2027) summiert sich auf exakt 100 % (4 Viertel). -/
theorem aufteilung_summe_100 (nurEin u4 : Bool) (a b : Aufteilung) :
    (aufteilungZulaessig2026 nurEin a b = true → a.viertel + b.viertel = 4) ∧
    (aufteilungZulaessig2027 nurEin u4 a b = true → a.viertel + b.viertel = 4) := by
  cases nurEin <;> cases u4 <;> cases a <;> cases b <;> decide

/-- Befund zur Reform ab 1. Jänner 2027 (`NOR40282789`): Gibt es zwei Anspruchsberechtigte und kein
    Kind unter 4 (und keine erhöhte Familienbeihilfe), ist 100 % / 0 % nicht mehr zulässig; jeder
    Berechtigte kann höchstens 75 % (3 Viertel) beanspruchen. -/
theorem ab2027_kein_voller_fbp_bei_kind_ab_4 (a b : Aufteilung)
    (h : aufteilungZulaessig2027 false false a b = true) :
    a.viertel ≤ 3 ∧ b.viertel ≤ 3 := by
  cases a <;> cases b <;> simp [aufteilungZulaessig2027] at h <;> decide

/-- Konkreter Befund (Paar mit einem Kind ≥ 4 unter 18, ein Partner ohne Steuer):
    Hat Partner A 4 000 € Tarifsteuer und Partner B 0 € Tarifsteuer (z. B. Einkommen unter dem
    Grundfreibetrag; Kindermehrbetrag nach Abs 7 gesondert zu prüfen), sinkt die gemeinsame
    FBP-Entlastung beim Wechsel von 100 % / 0 % (2026) auf höchstens 75 % / 25 % (2027) um exakt
    500,04 € (`50004 Cent`) pro Jahr. -/
theorem ab2027_verlust_einverdiener_paar :
    aufteilungZulaessig2026 false .ganz .null = true ∧
    aufteilungZulaessig2027 false false .ganz .null = false ∧
    aufteilungZulaessig2027 false false .dreiViertel .einViertel = true ∧
    (min 400000 (fbpJahrAnteilCent false .ganz) + min 0 (fbpJahrAnteilCent false .null)) -
    (min 400000 (fbpJahrAnteilCent false .dreiViertel) + min 0 (fbpJahrAnteilCent false .einViertel)) =
      50004 := by
  decide

/-- § 33 Abs 3a Z 3 lit c (2026) bzw. Z 4 (2027): Beantragen beide Berechtigte zusammen mehr als
    100 % (> 4 Viertel), erhält jeder genau die Hälfte. -/
def bereinigeAntrag (a b : Aufteilung) : Aufteilung × Aufteilung :=
  if 4 < a.viertel + b.viertel then (.halb, .halb) else (a, b)

/-- Gesetzessatz zu § 33 Abs 3a Z 3 lit c (2026) bzw. Z 4 (2027): Übersteigen die beiden Anträge
    zusammen 100 %, werden beide auf 50 % / 50 % gesetzt (vgl. VwGH Ra 2022/15/0057). -/
theorem ueberantragung_immer_halb (a b : Aufteilung) (h : 4 < a.viertel + b.viertel) :
    bereinigeAntrag a b = (.halb, .halb) := by
  simp [bereinigeAntrag, h]

/-- Rechtsprechung (VwGH Ro 2023/13/0017, `ECLI:AT:VWGH:2023:RO2023130017.J09`): Verknüpfung von
    Familienbonus Plus und Unterhaltsabsetzbetrag. Dem Unterhaltsverpflichteten steht der
    Familienbonus Plus nur für jene Monate zu, für die ihm ein Unterhaltsabsetzbetrag zusteht. -/
def fbpUnterhaltsverpflichteterViertelCent (monateUab : Nat) (volljaehrig : Bool)
    (a : Aufteilung) : Nat :=
  fbpAnteilViertelCent volljaehrig (min 12 monateUab) a

theorem ohne_uab_kein_fbp (volljaehrig : Bool) (a : Aufteilung) :
    fbpUnterhaltsverpflichteterViertelCent 0 volljaehrig a = 0 := by
  simp [fbpUnterhaltsverpflichteterViertelCent, fbpAnteilViertelCent]

/-! ## Alleinverdiener-, Alleinerzieher- und Unterhaltsabsetzbetrag (§ 33 Abs 4) -/

/-- § 33 Abs 4 Z 1 und Z 2: Höhe des AVAB bzw. AEAB in Euro nach Kinderzahl (bei 0 Kindern: 0 €). -/
def avabEuro (b : Betraege) : Nat → Nat
  | 0 => 0
  | 1 => b.avab1
  | k + 2 => b.avab2 + k * b.avabWeitere

/-- § 33 Abs 4 Z 1: Anspruch auf den Alleinverdienerabsetzbetrag — mindestens 1 Kind, mehr als
    6 Monate in Partnerschaft (mit unbeschränkt steuerpflichtigem Partner) und Partnereinkünfte
    höchstens `b.partnerGrenze`. -/
def avabAnspruch (b : Betraege) (kinder monatePartnerschaft partnerEinkuenfteEuro : Nat) : Bool :=
  0 < kinder && 6 < monatePartnerschaft && monatePartnerschaft ≤ 12 &&
  partnerEinkuenfteEuro ≤ b.partnerGrenze

/-- § 33 Abs 4 Z 2: Anspruch auf den Alleinerzieherabsetzbetrag — mindestens 1 Kind und mehr als
    6 Monate im Kalenderjahr *nicht* in einer Partnerschaft (also weniger als 6 Monate in
    Partnerschaft). -/
def aeabAnspruch (kinder monatePartnerschaft : Nat) : Bool :=
  0 < kinder && monatePartnerschaft ≤ 12 && 6 < 12 - monatePartnerschaft

/-- Niemand kann im selben Kalenderjahr sowohl den AVAB als auch den AEAB beziehen. -/
theorem avab_aeab_nie_beide (b : Betraege) (kinder monate partnerEink : Nat) :
    ¬ (avabAnspruch b kinder monate partnerEink = true ∧ aeabAnspruch kinder monate = true) := by
  simp [avabAnspruch, aeabAnspruch]
  omega

/-- Befund (6-Monats-Lücke): Wer im Kalenderjahr genau 6 Monate in einer Partnerschaft lebt und
    genau 6 Monate allein, erfüllt weder „mehr als sechs Monate“ in noch außerhalb einer
    Partnerschaft — und bekommt weder AVAB noch AEAB. -/
theorem sechs_monate_weder_avab_noch_aeab (b : Betraege) (kinder partnerEink : Nat) :
    avabAnspruch b kinder 6 partnerEink = false ∧ aeabAnspruch kinder 6 = false := by
  simp [avabAnspruch, aeabAnspruch]

/-- Gesetzessatz zu § 33 Abs 4 Z 1 und Z 2 EStG: Ohne Kind steht weder AVAB noch AEAB zu
    (verfassungsrechtlich bestätigt durch VfGH VfSlg 19.517/2011). -/
theorem kinderlos_kein_avab_aeab (b : Betraege) (monate partnerEink : Nat) :
    avabAnspruch b 0 monate partnerEink = false ∧ aeabAnspruch 0 monate = false ∧
    avabEuro b 0 = 0 := by
  simp [avabAnspruch, aeabAnspruch, avabEuro]

/-- Mehr Kinder bedeuten streng mehr AVAB/AEAB (sofern die Staffelsätze positiv und aufsteigend sind). -/
theorem avab_streng_monoton_kinder (b : Betraege) (h1 : 0 < b.avab1) (h2 : b.avab1 < b.avab2)
    (h3 : 0 < b.avabWeitere) (k : Nat) :
    avabEuro b k < avabEuro b (k + 1) := by
  match k with
  | 0 => simpa [avabEuro] using h1
  | 1 => simpa [avabEuro] using h2
  | m + 2 =>
    simp only [avabEuro]
    have : (m + 1) * b.avabWeitere = m * b.avabWeitere + b.avabWeitere := Nat.succ_mul m b.avabWeitere
    omega

/-- Kuriosum der Staffel: Das zweite Kind erhöht den AVAB/AEAB um weniger als das dritte Kind
    (2026: +216 € statt +273 €; 2027: +221 € statt +280 €). -/
theorem zweites_kind_weniger_zuwachs_als_drittes :
    avabEuro betraege2026 2 - avabEuro betraege2026 1 <
      avabEuro betraege2026 3 - avabEuro betraege2026 2 ∧
    avabEuro betraege2027 2 - avabEuro betraege2027 1 <
      avabEuro betraege2027 3 - avabEuro betraege2027 2 := by
  decide

/-- § 33 Abs 4 Z 3: Monatlicher Unterhaltsabsetzbetrag in Euro für `kinder` nicht
    haushaltszugehörige Kinder. -/
def uabMonatEuro (b : Betraege) : Nat → Nat
  | 0 => 0
  | 1 => b.uab1
  | k + 2 => b.uab1 + b.uab2 + k * b.uabWeitere

/-- § 33 Abs 4 Z 3 lit d (und VwGH Ro 2023/13/0017, `ECLI:AT:VWGH:2023:RO2023130017.J06`):
    Wird der Unterhalt nicht voll bezahlt, steht der Unterhaltsabsetzbetrag für so viele Monate zu,
    wie rechnerisch volle Monatsunterhaltsbeträge geleistet wurden (höchstens 12). -/
def uabErfuellteMonate (gezahltCent monatsunterhaltCent : Nat) : Nat :=
  if monatsunterhaltCent = 0 then 0 else min 12 (gezahltCent / monatsunterhaltCent)

/-- Beispiel zu § 33 Abs 4 Z 3 lit d / VwGH Ro 2023/13/0017: Bei 400 € monatlichem Unterhalt und
    3 000 € Jahreszahlung sind rechnerisch 7 volle Monate erfüllt (3 000 / 400 = 7,5 → 7 Monate);
    damit stehen auch nur für 7 Monate UAB (2026: 266 €) und anteiliger FBP zu. -/
theorem uab_teilzahlung_beispiel :
    uabErfuellteMonate 300000 40000 = 7 ∧
    7 * uabMonatEuro betraege2026 1 = 266 := by
  decide

/-! ## Verkehrsabsetzbetrag (§ 33 Abs 5) und Pensionistenabsetzbetrag (§ 33 Abs 6) -/

/-- Gleichmäßiges lineares Einschleifen zwischen `unter` und `ober` von `hoch` hinunter auf `niedrig`
    (§ 33 Abs 5 Z 2 und 3, Abs 6 Z 2 und 3: „gleichmäßig einschleifend“; alle Werte in Cent).
    Die `Nat`-Division rundet den **Abzug** ab; der Absetzbetrag selbst wird dadurch auf ganze Cent
    **aufgerundet** (z. B. `einschleifen 100 0 0 3 1 = 67` statt 66,67 abgerundet 66). § 33 regelt
    die Rundung nicht; das Modell rundet zugunsten des Steuerpflichtigen. -/
def einschleifen (hoch niedrig unter ober x : Nat) : Nat :=
  if x ≤ unter then hoch
  else if ober ≤ x then niedrig
  else hoch - (hoch - niedrig) * (x - unter) / (ober - unter)

/-- Rundungsrichtung: Ein Drittel des Weges von 100 Cent auf 0 ergibt 67 Cent (aufgerundet). -/
example : einschleifen 100 0 0 3 1 = 67 := by decide

theorem einschleifen_unten (hoch niedrig unter ober x : Nat) (h : x ≤ unter) :
    einschleifen hoch niedrig unter ober x = hoch := by
  simp [einschleifen, h]

theorem einschleifen_oben (hoch niedrig unter ober x : Nat) (huo : unter < ober) (h : ober ≤ x) :
    einschleifen hoch niedrig unter ober x = niedrig := by
  have hnot : ¬ x ≤ unter := by omega
  simp [einschleifen, hnot, h]

/-- Das Einschleifen ist monoton fallend im Einkommen und bleibt stets zwischen `niedrig` und `hoch`. -/
theorem einschleifen_schranken (hoch niedrig unter ober x : Nat)
    (hhl : niedrig ≤ hoch) (huo : unter < ober) :
    niedrig ≤ einschleifen hoch niedrig unter ober x ∧
    einschleifen hoch niedrig unter ober x ≤ hoch := by
  unfold einschleifen
  split
  · omega
  · split
    · omega
    · have hle : (hoch - niedrig) * (x - unter) ≤ (hoch - niedrig) * (ober - unter) :=
        Nat.mul_le_mul_left _ (by omega)
      have hpos : 0 < ober - unter := by omega
      have hdiv : (hoch - niedrig) * (x - unter) / (ober - unter) ≤ hoch - niedrig := by
        apply (Nat.div_le_iff_le_mul_add_pred hpos).mpr
        have hcomm : (ober - unter) * (hoch - niedrig) = (hoch - niedrig) * (ober - unter) :=
          Nat.mul_comm _ _
        omega
      generalize ((hoch - niedrig) * (x - unter)) / (ober - unter) = q at hdiv ⊢
      omega

theorem einschleifen_antiton (hoch niedrig unter ober x y : Nat)
    (hhl : niedrig ≤ hoch) (huo : unter < ober) (hxy : x ≤ y) :
    einschleifen hoch niedrig unter ober y ≤ einschleifen hoch niedrig unter ober x := by
  have hbx := einschleifen_schranken hoch niedrig unter ober x hhl huo
  have hby := einschleifen_schranken hoch niedrig unter ober y hhl huo
  unfold einschleifen at hbx hby ⊢
  by_cases hx1 : x ≤ unter
  · simp only [hx1, ite_true] at hbx ⊢
    by_cases hy1 : y ≤ unter
    · simp [hy1]
    · simp only [hy1, ite_false] at hby ⊢
      exact hby.2
  · simp only [hx1, ite_false] at hbx ⊢
    have hy1 : ¬ y ≤ unter := by omega
    simp only [hy1, ite_false] at hby ⊢
    by_cases hx2 : ober ≤ x
    · have hy2 : ober ≤ y := by omega
      simp [hx2, hy2]
    · simp only [hx2, ite_false] at hbx ⊢
      by_cases hy2 : ober ≤ y
      · simp only [hy2, ite_true]
        exact hbx.1
      · simp only [hy2, ite_false]
        have hmul : (hoch - niedrig) * (x - unter) ≤ (hoch - niedrig) * (y - unter) :=
          Nat.mul_le_mul_left _ (by omega)
        have hdiv : (hoch - niedrig) * (x - unter) / (ober - unter) ≤
            (hoch - niedrig) * (y - unter) / (ober - unter) :=
          Nat.div_le_div_right hmul
        omega

/-- § 33 Abs 5 Z 1–3: Verkehrsabsetzbetrag (inkl. erhöhtem Betrag bei Pendlerpauschale und
    Zuschlag) in Cent. -/
def verkehrsabsetzbetragCent (b : Betraege) (dienstverhaeltnis pendlerpauschale : Bool)
    (einkommenCent : Nat) : Nat :=
  if !dienstverhaeltnis then 0
  else
    let basis :=
      if pendlerpauschale then
        einschleifen (100 * b.vabErhoeht) (100 * b.vab)
          (100 * b.vabErhoehtUnter) (100 * b.vabErhoehtOber) einkommenCent
      else
        100 * b.vab
    let zuschlag :=
      einschleifen (100 * b.vabZuschlag) 0
        (100 * b.vabZuschlagUnter) (100 * b.vabZuschlagOber) einkommenCent
    basis + zuschlag

/-- § 33 Abs 5 Z 4: Pendlereuro in Cent (6 € je km einfacher Fahrtstrecke, nicht inflationsangepasst),
    für ein volles Jahr. Die Staffelung nach Fahrtagen (§ 16 Abs 1 Z 6 lit e, nach Z 4 Satz 2 entsprechend)
    und der Ausschluss bei arbeitgebereigenem Kraftfahrzeug stehen in `Werbungskosten.pendlereuroJahrCent`,
    das diese Funktion verwendet. -/
def pendlereuroCent (dienstverhaeltnis pendlerpauschale : Bool) (km : Nat) : Nat :=
  if dienstverhaeltnis && pendlerpauschale then 600 * km else 0

/-- `pendlereuroCent` im Jahr `jahr`: 2026 und 2027 gilt der Satz von 6 € je km; für andere Jahre `none`. -/
def pendlereuroImJahrCent (jahr : Nat) (dienstverhaeltnis pendlerpauschale : Bool) (km : Nat) : Option Nat :=
  if 2026 ≤ jahr ∧ jahr ≤ 2027 then some (pendlereuroCent dienstverhaeltnis pendlerpauschale km) else none

/-- **Satz:** 2026 und 2027 derselbe Pendlereuro; davor und danach `none`. -/
theorem pendlereuroImJahr_grenzen :
    pendlereuroImJahrCent 2025 true true 10 = none ∧ pendlereuroImJahrCent 2026 true true 10 = some 6000 ∧
    pendlereuroImJahrCent 2027 true true 10 = some 6000 ∧ pendlereuroImJahrCent 2027 true false 10 = some 0 ∧
    pendlereuroImJahrCent 2028 true true 10 = none := by decide

/-- § 33 Abs 6: Pensionistenabsetzbetrag (erhöht nach Z 1–2 oder normal nach Z 3) in Cent.
    Steht nur zu, wenn Abs 5 nicht zusteht (`dienstverhaeltnis = false`). -/
def pensionistenabsetzbetragCent (b : Betraege)
    (dienstverhaeltnis hatPension verheiratetUeber6M hatAvab : Bool)
    (partnerEinkuenfteEuro pensionsEinkuenfteCent : Nat) : Nat :=
  if dienstverhaeltnis || !hatPension then 0
  else if verheiratetUeber6M && partnerEinkuenfteEuro ≤ b.pabPartnerGrenze && !hatAvab then
    einschleifen (100 * b.pabErhoeht) 0
      (100 * b.pabErhoehtUnter) (100 * b.pabOber) pensionsEinkuenfteCent
  else
    einschleifen (100 * b.pab) 0
      (100 * b.pabUnter) (100 * b.pabOber) pensionsEinkuenfteCent

/-- Exklusivität von Abs 5 und Abs 6: Wer Anspruch auf den Verkehrsabsetzbetrag hat
    (`dienstverhaeltnis = true`), erhält keinen Pensionistenabsetzbetrag. -/
theorem vab_schliesst_pab_aus (b : Betraege) (hatPension verh hatAvab : Bool)
    (partnerEink pensCent : Nat) :
    pensionistenabsetzbetragCent b true hatPension verh hatAvab partnerEink pensCent = 0 := by
  simp [pensionistenabsetzbetragCent]

/-- Befund (Grenzbelastung über 55 % im Einschleifbereich des erhöhten Verkehrsabsetzbetrages):
    2026 steigt bei einem Pendler zwischen 15 069 € und 16 056 € Einkommen (+987 €) die Tarifsteuer
    um 197,40 € (20 %), während der erhöhte Verkehrsabsetzbetrag um 357,00 € sinkt (853 € → 496 €).
    Die gesamte Steuermehrbelastung beträgt 554,40 € auf 987,00 € Mehreinkommen — das sind ~56,17 %,
    also mehr als der 55-%-Spitzensatz für Einkommen über einer Million Euro (aber unter 100 %,
    sodass mehr Brutto dennoch mehr Netto bleibt). -/
theorem erhoehter_vab_grenzbelastung_ueber_55 :
    let x1 := 100 * betraege2026.vabErhoehtUnter
    let x2 := 100 * betraege2026.vabErhoehtOber
    let deltaEinkommen := x2 - x1
    let deltaTarifCent := (Tarif.steuerGenau Tarif.tarif2026 x2 - Tarif.steuerGenau Tarif.tarif2026 x1) / 100
    let deltaVabCent :=
      verkehrsabsetzbetragCent betraege2026 true true x1 -
      verkehrsabsetzbetragCent betraege2026 true true x2
    let gesamtMehrbelastung := deltaTarifCent + deltaVabCent
    deltaEinkommen = 98700 ∧
    gesamtMehrbelastung = 55440 ∧
    55 * deltaEinkommen < 100 * gesamtMehrbelastung ∧
    gesamtMehrbelastung < deltaEinkommen := by
  decide

/-! ## Abzugsreihenfolge (§ 33 Abs 2), Kindermehrbetrag (Abs 7) und Erstattung (Abs 8) -/

/-- § 33 Abs 2 EStG (gesetzliche Reihenfolge):
    1. Zuerst der Familienbonus Plus, gekappt auf die Tarifsteuer (nicht unter 0).
    2. Danach die Absetzbeträge nach Abs 4 bis 6 (dürfen unter 0 gehen → Negativsteuer nach Abs 8). -/
def steuerNachAbsetzbetraegen (tarifSteuerCent fbpCent uebrigeCent : Nat) : Int :=
  let nachFbp : Nat := tarifSteuerCent - min tarifSteuerCent fbpCent
  (nachFbp : Int) - (uebrigeCent : Int)

/-- Gedankliche Gegenprobe (umgekehrte Reihenfolge): Erst Abs 4 bis 6 abziehen, dann Familienbonus
    Plus (wobei der Familienbonus Plus die Steuer nicht unter 0 senken darf). -/
def steuerUmgekehrteReihenfolge (tarifSteuerCent fbpCent uebrigeCent : Nat) : Int :=
  let nachUebrige : Int := (tarifSteuerCent : Int) - (uebrigeCent : Int)
  if nachUebrige ≤ 0 then nachUebrige
  else max 0 (nachUebrige - (fbpCent : Int))

/-- Hauptsatz 1 (Vorteilhaftigkeit der gesetzlichen Reihenfolge in § 33 Abs 2):
    Die gesetzliche Reihenfolge (erst Familienbonus Plus, dann Abs 4 bis 6) führt für *alle*
    Tarifsteuern, Familienbonus- und sonstigen Absetzbeträge niemals zu einer höheren Steuer als
    die umgekehrte Reihenfolge. -/
theorem gesetzliche_reihenfolge_nie_schlechter (tarifSteuer fbp uebrige : Nat) :
    steuerNachAbsetzbetraegen tarifSteuer fbp uebrige ≤
    steuerUmgekehrteReihenfolge tarifSteuer fbp uebrige := by
  unfold steuerNachAbsetzbetraegen steuerUmgekehrteReihenfolge
  dsimp only
  split <;> omega

/-- Hauptsatz 2 (Reihenfolge rettet den vollen AVAB): Bei 1 500 € Tarifsteuer, 2 000,16 €
    Familienbonus Plus (1 Kind < 18) und 612 € Alleinverdienerabsetzbetrag ergibt die gesetzliche
    Reihenfolge −612 € (volle Erstattung nach § 33 Abs 8 Z 1), die umgekehrte Reihenfolge aber 0 €
    — die Reihenfolge macht exakt 612 € Unterschied. -/
theorem reihenfolge_spart_volles_avab :
    steuerNachAbsetzbetraegen 150000 (fbpJahrAnteilCent false .ganz) (100 * betraege2026.avab1) = -61200 ∧
    steuerUmgekehrteReihenfolge 150000 (fbpJahrAnteilCent false .ganz) (100 * betraege2026.avab1) = 0 := by
  decide

/-- Hauptsatz 3 (Familienbonus Plus verpufft bei Nullsteuer): Bis zum steuerfreien Grundfreibetrag
    (`x ≤ 100 * t.g1`) ist die Tarifsteuer null; der Familienbonus Plus verändert die Steuer nicht
    um einen einzigen Cent. -/
theorem fbp_verpufft_bei_nullsteuer (t : Tarif.Tarif) {x : Nat} (hx : x ≤ 100 * t.g1)
    (fbp uebrige : Nat) :
    steuerNachAbsetzbetraegen (Tarif.steuerGenau t x / 100) fbp uebrige =
    steuerNachAbsetzbetraegen (Tarif.steuerGenau t x / 100) 0 uebrige := by
  rw [Tarif.steuerfrei t hx]
  simp [steuerNachAbsetzbetraegen]

/-- § 33 Abs 8 Z 1 und Z 5: Erstattung des AVAB/AEAB bei negativer Steuer nach Abs 1 und 2
    (begrenzt durch den Betrag der Steuer unter null). -/
def avabErstattungCent (steuerCent : Int) (avabCent : Nat) : Nat :=
  if steuerCent < 0 then min avabCent (-steuerCent).toNat else 0

/-- § 33 Abs 8 Z 2, Z 3 und Z 5: SV-Rückerstattung in Cent (55 % der SV-Beiträge für Arbeitnehmer
    mit Deckel `vab` bzw. `svPendlerMax`, zuzüglich `vabZuschlag` bei Zuschlagsanspruch; 80 % mit
    Deckel `svPensionMax` für Pensionisten; stets begrenzt durch die negative Steuer nach Z 5). -/
def svRueckerstattungCent (steuerCent : Int) (prozent svBeitraegeCent deckelCent : Nat) : Nat :=
  if steuerCent < 0 then
    min (min (prozent * svBeitraegeCent / 100) deckelCent) (-steuerCent).toNat
  else 0

/-- Höchstbetrag der SV-Rückerstattung für Arbeitnehmer (§ 33 Abs 8 Z 2) in Cent. -/
def svDeckelArbeitnehmerCent (b : Betraege) (pendlerpauschale hatZuschlag : Bool) : Nat :=
  let basis := if pendlerpauschale then 100 * b.svPendlerMax else 100 * b.vab
  let bonus := if hatZuschlag then 100 * b.vabZuschlag else 0
  basis + bonus

/-- § 33 Abs 7: Kindermehrbetrag in Cent (700 € pro Kind abzüglich Tarifsteuer nach Abs 1, sofern
    Anspruchsvoraussetzungen erfüllt und Tarifsteuer unter `700 € × kinder` liegt — Materialien-Lesart
    nach ErläutRV 190 BlgNR XXVI. GP, Zu Z 11 lit f, Beispiel 2; siehe Spannungen und
    `kindermehrbetragFesteSchwelleCent`). Nicht inflationsangepasst. -/
def kindermehrbetragCent (berechtigt : Bool) (kinder tarifSteuerCent : Nat) : Nat :=
  if berechtigt && 0 < kinder && tarifSteuerCent < 70000 * kinder then
    70000 * kinder - tarifSteuerCent
  else 0

/-- Gegenlesart zu § 33 Abs 7 (isolierter Wortlaut „nach Abs. 1 eine Einkommensteuer unter 700 Euro“):
    feste Eingangsschwelle von 700 € unabhängig von der Kinderzahl; darunter Erstattung der Differenz
    zu `700 € × kinder`. Dient dem Vergleich in den Spannungen (`kindermehrbetrag_lesarten_unterschied`). -/
def kindermehrbetragFesteSchwelleCent (berechtigt : Bool) (kinder tarifSteuerCent : Nat) : Nat :=
  if berechtigt && 0 < kinder && tarifSteuerCent < 70000 then
    70000 * kinder - tarifSteuerCent
  else 0

/-- **Spannung (§ 33 Abs 7, Materialien vs. isolierter Wortlaut):** Bei zwei Kindern und 800 €
    Tarifsteuer ergibt das Modell (ErläutRV 190 BlgNR XXVI. GP, Beispiel 2) 600 €, die isolierte
    Wortlautlesart mit fester 700-€-Schwelle 0 €; letztere erzeugt an der 700-€-Grenze einen
    Sprung von 700,01 € (bei 699,99 € Steuer) auf 0 € (bei 700,00 € Steuer). -/
theorem kindermehrbetrag_lesarten_unterschied :
    kindermehrbetragCent true 2 80000 = 60000 ∧
    kindermehrbetragFesteSchwelleCent true 2 80000 = 0 ∧
    kindermehrbetragCent true 2 80000 ≠ kindermehrbetragFesteSchwelleCent true 2 80000 ∧
    kindermehrbetragFesteSchwelleCent true 2 69999 = 70001 ∧
    kindermehrbetragFesteSchwelleCent true 2 70000 = 0 := by
  decide

/-- Bei einem Kind stimmen Materialien-Lesart (`kindermehrbetragCent`) und feste 700-€-Schwelle
    (`kindermehrbetragFesteSchwelleCent`) für jede Tarifsteuer überein. -/
theorem kindermehrbetrag_lesarten_ein_kind (berechtigt : Bool) (tarifSteuerCent : Nat) :
    kindermehrbetragCent berechtigt 1 tarifSteuerCent =
    kindermehrbetragFesteSchwelleCent berechtigt 1 tarifSteuerCent := by
  simp [kindermehrbetragCent, kindermehrbetragFesteSchwelleCent]

/-- § 33 Abs 7 lit b, Lesart A (Wortlaut): Die Einkommensteuer des (Ehe-)Partners muss unter 700 Euro liegen. -/
def kindermehrPartnerUnterGrenzeFest (partnerSteuerCent : Nat) : Bool := decide (partnerSteuerCent < 70000)

/-- § 33 Abs 7 lit b, Lesart B: Die Grenze erhöht sich wie der Betrag je weiterem Kind (700 Euro mal Kinderzahl). -/
def kindermehrPartnerUnterGrenzeVervielfacht (kinder partnerSteuerCent : Nat) : Bool :=
  decide (partnerSteuerCent < 70000 * kinder)

/-- Die Lesarten zur Partnergrenze weichen (bei mindestens einem Kind) genau dann ab, wenn die Steuer des Partners von
    700 Euro an, aber unter 700 Euro mal Kinderzahl liegt. -/
theorem kindermehr_partner_lesarten_weichen_ab_gdw (kinder s : Nat) (h : 1 ≤ kinder) :
    kindermehrPartnerUnterGrenzeFest s ≠ kindermehrPartnerUnterGrenzeVervielfacht kinder s ↔
      70000 ≤ s ∧ s < 70000 * kinder := by
  unfold kindermehrPartnerUnterGrenzeFest kindermehrPartnerUnterGrenzeVervielfacht
  by_cases h1 : s < 70000 <;> by_cases h2 : s < 70000 * kinder <;> simp [h1, h2] <;> omega

/-- Zwei Kinder, Partnersteuer 900 Euro: nach dem Wortlaut kein Anspruch nach lit b, vervielfacht ja; bei genau 700 Euro
    beginnt der Unterschied. -/
theorem kindermehr_partner_beispiele :
    kindermehrPartnerUnterGrenzeFest 90000 = false ∧ kindermehrPartnerUnterGrenzeVervielfacht 2 90000 = true ∧
    kindermehrPartnerUnterGrenzeFest 69999 = true ∧ kindermehrPartnerUnterGrenzeFest 70000 = false ∧
    kindermehrPartnerUnterGrenzeVervielfacht 2 139999 = true ∧
    kindermehrPartnerUnterGrenzeVervielfacht 2 140000 = false := by
  decide

/-- Die Erstattung nach § 33 Abs 8 Z 1 überschreitet nie die negative Steuer (Z 5) und nie den AVAB. -/
theorem avab_erstattung_schranken (steuerCent : Int) (avabCent : Nat) :
    avabErstattungCent steuerCent avabCent ≤ avabCent ∧
    (avabErstattungCent steuerCent avabCent : Int) + steuerCent ≤ max 0 steuerCent := by
  unfold avabErstattungCent
  split <;> omega

/-- Nicht-Leerheit / Rechenbeispiel: Arbeitnehmer 2026 mit 12 000 € steuerpflichtigem Einkommen
    (0 € Tarifsteuer), 1 Kind < 18, Alleinerzieher, 2 400 € SV-Beiträge, kein Pendlerpauschale:
    - Familienbonus Plus (2 000,16 €) verpufft, dafür greift der Kindermehrbetrag (700 €).
    - AEAB (612 €) + VAB (496 €) + Zuschlag (804 €) = 1 912 € drücken die Steuer auf −1 912 €.
    - Erstattungsfähig sind 612 € AEAB sowie 55 % × 2 400 € = 1 320 € SV-Rückerstattung
      (gedeckelt auf 496 + 804 = 1 300 €). -/
theorem beispiel_negativsteuer_2026 :
    Tarif.steuerGenau Tarif.tarif2026 1200000 = 0 ∧
    kindermehrbetragCent true 1 0 = 70000 ∧
    verkehrsabsetzbetragCent betraege2026 true false 1200000 = 130000 ∧
    steuerNachAbsetzbetraegen 0 (fbpJahrAnteilCent false .ganz) (61200 + 130000) = -191200 ∧
    avabErstattungCent (-191200) 61200 = 61200 ∧
    svDeckelArbeitnehmerCent betraege2026 false true = 130000 ∧
    svRueckerstattungCent (-191200) 55 240000 (svDeckelArbeitnehmerCent betraege2026 false true) = 130000 := by
  decide

/-- Grenz- und Zweigbeispiele für Jahreszahlen, Familienbonus-Aufteilungen (§ 33 Abs 3a),
    AVAB/AEAB-Anspruch (§ 33 Abs 4 Z 1 und 2), Pendlereuro (§ 33 Abs 5 Z 4), Abzugsreihenfolge
    (§ 33 Abs 2), AVAB-Erstattung (§ 33 Abs 8 Z 1), SV-Deckel (§ 33 Abs 8 Z 2) und
    Kindermehrbetrag (§ 33 Abs 7 in der Modellformel; Auslegungsfrage siehe Issue #980). *Vorbehalt:* Die Zwei-Kinder-Werte
    (80 000 Cent ergibt 60 000, 139 999 ergibt 1) halten die Modellformel „700 Euro je Kind“ fest; der Wortlaut „Einkommensteuer
    unter 700 Euro“ allein sagt das nicht, die ErläutRV 190 BlgNR XXVI. GP (Zu Z 11 lit f, Beispiel 2, damals 250 Euro) stützen es.
    Wird #980 anders entschieden, ändern sich diese Werte, nicht die übrigen. -/
theorem absetzbetraege_randfaelle :
    betraege2026.jahr = 2026 ∧
    betraege2027.jahr = 2027 ∧
    fbpJahrCent false = 200016 ∧
    fbpJahrCent true = 70008 ∧
    aufteilungZulaessig2026 true .ganz .null = true ∧
    aufteilungZulaessig2026 true .null .ganz = false ∧
    aufteilungZulaessig2026 true .halb .halb = false ∧
    aufteilungZulaessig2026 false .null .ganz = true ∧
    aufteilungZulaessig2026 false .halb .halb = true ∧
    aufteilungZulaessig2027 true false .ganz .null = true ∧
    aufteilungZulaessig2027 true false .null .ganz = false ∧
    aufteilungZulaessig2027 true false .dreiViertel .einViertel = false ∧
    aufteilungZulaessig2027 false true .ganz .null = true ∧
    aufteilungZulaessig2027 false true .null .ganz = true ∧
    aufteilungZulaessig2027 false true .halb .halb = true ∧
    aufteilungZulaessig2027 false true .dreiViertel .einViertel = false ∧
    aufteilungZulaessig2027 false false .einViertel .dreiViertel = true ∧
    aufteilungZulaessig2027 false false .halb .halb = true ∧
    bereinigeAntrag .ganz .null = (.ganz, .null) ∧
    bereinigeAntrag .ganz .einViertel = (.halb, .halb) ∧
    avabAnspruch betraege2026 1 7 betraege2026.partnerGrenze = true ∧
    avabAnspruch betraege2026 1 12 betraege2026.partnerGrenze = true ∧
    avabAnspruch betraege2026 1 13 0 = false ∧
    avabAnspruch betraege2026 1 7 (betraege2026.partnerGrenze + 1) = false ∧
    aeabAnspruch 1 0 = true ∧
    aeabAnspruch 1 5 = true ∧
    aeabAnspruch 1 6 = false ∧
    aeabAnspruch 1 13 = false ∧
    pendlereuroCent true true 10 = 6000 ∧
    pendlereuroCent true false 10 = 0 ∧
    pendlereuroCent false true 10 = 0 ∧
    pendlereuroCent false false 10 = 0 ∧
    steuerNachAbsetzbetraegen 300000 200016 61200 = 38784 ∧
    steuerUmgekehrteReihenfolge 50000 200016 61200 = -11200 ∧
    steuerUmgekehrteReihenfolge 61200 200016 61200 = 0 ∧
    steuerUmgekehrteReihenfolge 61201 200016 61200 = 0 ∧
    steuerUmgekehrteReihenfolge 300000 200016 61200 = 38784 ∧
    avabErstattungCent 0 61200 = 0 ∧
    avabErstattungCent (-1) 61200 = 1 ∧
    avabErstattungCent (-40000) 61200 = 40000 ∧
    avabErstattungCent (-100000) 61200 = 61200 ∧
    svDeckelArbeitnehmerCent betraege2026 false false = 49600 ∧
    svDeckelArbeitnehmerCent betraege2026 true false = 75000 ∧
    svDeckelArbeitnehmerCent betraege2026 true true = 155400 ∧
    kindermehrbetragCent false 1 0 = 0 ∧
    kindermehrbetragCent true 0 0 = 0 ∧
    kindermehrbetragCent true 1 69999 = 1 ∧
    kindermehrbetragCent true 1 70000 = 0 ∧
    kindermehrbetragCent true 2 80000 = 60000 ∧
    kindermehrbetragCent true 2 139999 = 1 ∧
    kindermehrbetragCent true 2 140000 = 0 := by
  decide

/-- § 33 Abs 7 lit a in der Fassung des BGBl. I Nr. 129/2026 (in Kraft seit 29. Dezember 2026): Der Alleinverdiener-
    oder Alleinerzieherabsetzbetrag genügt nur, „sofern nicht der (Ehe)Partner nach lit. b Anspruch auf den
    Kindermehrbetrag hat“. Bis 2025 ohne Vorbehalt; für 2026 ist offen, ob er schon wirkt; ab 2027 gilt er. -/
def kindermehrLitA (jahr : Nat) (avabOderAeab partnerAnspruchLitB : Bool) : Wertung :=
  if jahr < 2026 then Wertung.ofBool avabOderAeab
  else if jahr = 2026 then
    (if avabOderAeab && partnerAnspruchLitB then .offen else Wertung.ofBool avabOderAeab)
  else Wertung.ofBool (avabOderAeab && !partnerAnspruchLitB)

theorem kindermehr_litA_beispiele :
    kindermehrLitA 2025 true true = .ja ∧ kindermehrLitA 2026 true true = .offen ∧
    kindermehrLitA 2026 true false = .ja ∧ kindermehrLitA 2027 true true = .nein ∧
    kindermehrLitA 2027 true false = .ja ∧ kindermehrLitA 2027 false false = .nein := by decide

end AustrianLawLean.EStG.Absetzbetraege
