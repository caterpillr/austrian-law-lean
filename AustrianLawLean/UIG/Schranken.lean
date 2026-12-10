import AustrianLawLean.UIG.Begriff
import AustrianLawLean.DSG.Grundrecht

/-!
# Kerndaten (§ 4 Abs 2), Teilmitteilung (§ 5 Abs 3), Mitteilungsschranken und Ablehnungsgründe (§§ 6, 7 UIG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 4 (`NOR40062555`), § 5 (`NOR40173087`),
§ 6 (`NOR40209172`), § 7 (`NOR40062558`); DSG Art 1 § 1 (`NOR40139563`).

Zitate:
* **§ 4 Abs 2 UIG:** „Dem freien Zugang unterliegen jedenfalls Informationen über 1. den Zustand von
  Umweltbestandteilen wie Wasser, Luft und Atmosphäre, Boden, die Artenvielfalt und ihre Bestandteile
  einschließlich genetisch veränderter Organismen und natürliche Lebensräume, sowie die
  Wechselwirkungen zwischen diesen Bestandteilen; 2. die Lärmbelastung oder Belastung durch Strahlen
  einschließlich der durch radioaktiven Abfall verursachten; 3. Emissionen gemäß § 2 Z 2 in die
  Umwelt in zeitlich aggregierter oder statistisch dargestellter Form; 4. eine Überschreitung von
  Emissionsgrenzwerten; 5. den Verbrauch der natürlichen Ressourcen Wasser, Luft oder Boden in
  aggregierter oder statistisch dargestellter Form.“
* **§ 5 Abs 3 Satz 1 UIG:** „Die informationspflichtigen Stellen haben Umweltinformationen unter
  Bedachtnahme auf die Mitteilungsschranken und Ablehnungsgründe (§ 6) sowie in möglichst aktueller,
  exakter, vergleichbarer und allgemein verständlicher Form mitzuteilen.“
* **§ 6 Abs 1 UIG:** „Die Mitteilung von Umweltinformationen darf unterbleiben, wenn 1. sich das
  Informationsbegehren auf die Übermittlung interner Mitteilungen bezieht; 2. das Informationsbegehren
  offenbar missbräuchlich gestellt wurde; 3. das Informationsbegehren zu allgemein geblieben ist; 4.
  das Informationsbegehren Material, das gerade vervollständigt wird, noch nicht abgeschlossene
  Schriftstücke oder noch nicht aufbereitete Daten betrifft.“
* **§ 6 Abs 2 UIG:** „Andere als die in § 4 Abs. 2 genannten Umweltinformationen sind unbeschadet der
  Mitteilungsschranken des Abs. 1 mitzuteilen, sofern ihre Bekanntgabe keine negativen Auswirkungen
  hätte auf: 1. internationale Beziehungen, die Aufrechterhaltung der öffentlichen Sicherheit oder die
  umfassende Landesverteidigung; 2. den Schutz von Umweltbereichen, auf die sich die Informationen
  beziehen; 3. die Vertraulichkeit personenbezogener Daten, sofern ein schutzwürdiges Interesse an der
  Geheimhaltung im Sinne der Verordnung (EU) 2016/679 […] sowie des Datenschutzgesetzes, BGBl. I Nr.
  165/1999 idF BGBl. I Nr. 24/2018, besteht; 4. Geschäfts- oder Betriebsgeheimnisse, sofern diese
  durch innerstaatliches oder gemeinschaftliches Recht geschützt sind, um berechtigte wirtschaftliche
  Interessen, einschließlich des öffentlichen Interesses an der Wahrung der Geheimhaltung von
  statistischen Daten und des Steuergeheimnisses, zu schützen; 5. Rechte an geistigem Eigentum; 6.
  die Vertraulichkeit der Beratungen von informationspflichtigen Stellen, sofern eine derartige
  Vertraulichkeit gesetzlich vorgesehen ist; 7. laufende Gerichtsverfahren, die Möglichkeit einer
  Person, ein faires Verfahren zu erhalten, oder die Möglichkeiten einer Behörde, Untersuchungen
  strafrechtlicher oder disziplinarrechtlicher Art durchzuführen.“
* **§ 6 Abs 3 UIG:** „Das Interesse einer Partei an der Geheimhaltung von Geschäfts- und
  Betriebsgeheimnissen ist nur schutzwürdig, wenn durch die Veröffentlichung von Umweltinformationen
  ein Geschäfts- und Betriebsgeheimnis unmittelbar oder mittelbar durch die Möglichkeit von
  Rückschlüssen offengelegt werden kann und dadurch ein nicht nur geringfügiger wirtschaftlicher
  Nachteil des Inhabers des Geschäfts- und Betriebsgeheimnisses eintreten kann. Besteht dieser
  wirtschaftliche Nachteil bloß auf Grund einer Minderung des Ansehens der Partei in der
  Öffentlichkeit infolge des Bekanntwerdens umweltbelastender Tätigkeiten, so besteht kein
  schutzwürdiges Interesse an der Geheimhaltung.“
* **§ 6 Abs 4 UIG:** „Die in Abs. 1 und 2 genannten Mitteilungsschranken und Ablehnungsgründe sind eng
  auszulegen, wobei im Einzelfall das öffentliche Interesse an der Bekanntgabe der
  Umweltinformationen zu berücksichtigen ist. In jedem Einzelfall ist das öffentliche Interesse an
  der Bekanntgabe gegen das Interesse an der Verweigerung der Bekanntgabe abzuwägen. Öffentliches
  Interesse an der Bekanntgabe kann insbesondere im Schutz folgender Rechtsgüter liegen: 1. Schutz der
  Gesundheit; 2. Schutz vor nachhaltigen oder schwerwiegenden Umweltbelastungen; oder 3. Schutz der
  Rechte und Freiheiten anderer.“
* **§ 7 Abs 1 UIG:** „Besteht Grund zu der Annahme, daß durch die Mitteilung der begehrten Information
  ein schutzwürdiges Geschäfts- und Betriebsgeheimnis im Sinne des § 6 Abs. 2 Z 4 berührt sein könnte,
  haben die informationspflichtigen Stellen den/die Inhaber/in des Geschäfts- und
  Betriebsgeheimnisses vom Informationsbegehren zu verständigen und aufzufordern, innerhalb von zwei
  Wochen bekanntzugeben, ob Tatsachen, die der begehrten Mitteilung unterliegen können, geheimgehalten
  werden sollen. In diesem Fall hat der/die Inhaber/in des möglichen Geschäfts- und
  Betriebsgeheimnisses das Interesse an der Geheimhaltung zu begründen.“
* **§ 7 Abs 2 UIG:** „Hat sich der/die Betroffene gegen eine Mitteilung ausgesprochen und werden die
  begehrten Informationen nach Prüfung der Begründung des Geheimhaltungsinteresses und Vornahme der
  Interessensabwägung gemäß § 6 Abs. 2, 3 und 4 mitgeteilt, so ist der/die Betroffene von der
  Mitteilung an den/die Informationssuchende/n schriftlich zu verständigen.“
* **§ 1 Abs 1 Satz 2 DSG:** „Das Bestehen eines solchen Interesses ist ausgeschlossen, wenn Daten
  infolge ihrer allgemeinen Verfügbarkeit oder wegen ihrer mangelnden Rückführbarkeit auf den
  Betroffenen einem Geheimhaltungsanspruch nicht zugänglich sind.“
* **Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG** (CELEX `32003L0004`, EUR-Lex): „Die Mitgliedstaaten
  dürfen aufgrund des Absatzes 2 Buchstaben a), d), f), g) und h) nicht vorsehen, dass ein Antrag
  abgelehnt werden kann, wenn er sich auf Informationen über Emissionen in die Umwelt bezieht.“
  (Buchstabe f betrifft die Vertraulichkeit personenbezogener Daten.)
* **Art 4 Abs 4 RL 2003/4/EG** (CELEX `32003L0004`, EUR-Lex): „Bei den Behörden vorhandene oder für diese
  bereitgehaltene Umweltinformationen, zu denen Zugang beantragt wurde, sind auszugsweise zugänglich zu
  machen, sofern es möglich ist, unter die Ausnahmebestimmungen von Absatz 1 Buchstaben d) und e) oder
  Absatz 2 fallende Informationen von den anderen beantragten Informationen zu trennen.“

Quelle aller österreichischen Normzitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0; Unionsrecht: EUR-Lex (`32003L0004`, `62019CJ0619`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §6" --gericht Vwgh` (25 Treffer, alle gelesen),
`"UIG §6 Abs1 Z1" --gericht Vwgh` (0 Treffer), `"UIG §6 Abs1 Z4" --gericht Vwgh` (1 Treffer: 2006/07/0083 X03),
`"UIG §6 Abs2 Z3" --gericht Vwgh` (2 Treffer),
`"32003L0004 Umweltinformationen-RL Art4 Abs4" --gericht Vwgh` (1 Treffer),
`"AuskunftsG NÖ §12" --gericht Vwgh` (14 Treffer, gelesen),
`"UmweltinformationsG Wr 2001 §6" --gericht Vwgh` (22 Treffer, alle gelesen),
`--suchworte "C-619/19" --gericht Vwgh` (1 Treffer),
`--suchworte "Umweltinformationsgesetz interne Mitteilungen" --gericht Bvwg` (4 Treffer).
* **VwGH Ra 2023/03/0110** (ECLI:AT:VWGH:2024:RA2023030110.L06): Die Mitteilungsschranken des § 6
  Abs 1 UIG gelten für sämtliche Umweltinformationen; die Ablehnungsgründe des § 6 Abs 2 UIG greifen
  hingegen ausschließlich für solche Umweltinformationen, die nicht bereits in § 4 Abs 2 UIG genannt
  sind (`kerndaten_verdraengen_abs2`, `abs1_gilt_auch_fuer_kerndaten`).
* **VwGH Ra 2023/03/0110** (ECLI:AT:VWGH:2024:RA2023030110.L08), Rechtssatz: Dass die
  begehrten Umweltinformationen im Zivilprozess nicht im Wege der §§ 303 ff ZPO erlangt werden können,
  begründet allein noch keine negative Auswirkung auf ein faires Verfahren nach § 6 Abs. 2 Z 7 UIG
  (`zpo_unerlangbarkeit_allein_kein_z7_grund`).
* **VwGH Ro 2023/02/0016** (ECLI:AT:VWGH:2025:RO2023020016.J06), Rechtssatz: Wirtschaftliche Ziele
  der Informationssuchenden oder erfolglose Versuche einer Akteneinsicht begründen für sich allein noch
  keine offenbare Missbräuchlichkeit im Sinn des § 6 Abs. 1 Z 2 UIG
  (`wirtschaftliche_ziele_allein_nicht_missbraeuchlich`).
* **VwGH Ra 2022/04/0089** (ECLI:AT:VWGH:2024:RA2022040089.L09), Stammrechtssatz (aus 2014/02/0006, zum
  AuskunftspflichtG): Betrifft ein Ersuchen Tatsachen, die dem Auskunftswerber ohnehin aus eigener Wahrnehmung
  bekannt sind, ist es als missbräuchlich anzusehen. Der Rechtssatz ist bei § 6 Abs 1 Z 2 UIG
  verzeichnet; das Modell hat dafür keinen eigenen Parameter, wer das annimmt, setzt `offenbarMissbraeuchlich`.
* **VwGH Ra 2020/07/0065** (ECLI:AT:VWGH:2021:RA2020070065.L03 und .L04), Rechtssätze: Die Einschränkung
  „in zeitlich aggregierter oder statistisch dargestellter Form“ in § 4 Abs 2 Z 3 UIG ist wegen
  Art 4 Abs 2 UAbs 2 letzter Satz RL 2003/4/EG unanwendbar; Informationen über Emissionen in die Umwelt
  unterliegen daher dem freien Zugang, und Geschäfts- oder Betriebsgeheimnisse dürfen ihnen nicht entgegengehalten
  werden (siehe Spannungen).
* **VwGH 2010/03/0035** (ECLI:AT:VWGH:2012:2010030035.X05), Rechtssatz: Eine Ablehnung wegen „zu allgemein
  geblieben“ (§ 6 Abs 1 Z 3 UIG) ist nur nach einem vorherigen Verbesserungsauftrag zulässig (`zuAllgemein`).
  Das Modell erzwingt den Verbesserungsauftrag nicht: `UIG.Zugang.entscheide` liefert bei
  `unklarOhnePraezisierung = true` `praezisierungAuftragen`, nimmt aber bei `zuAllgemein = true` ohne dieses
  Feld auch unmittelbar `ablehnungAbs1` an. Wer `zuAllgemein` setzt, behauptet damit, der Auftrag sei bereits
  erteilt und das Begehren trotzdem zu allgemein geblieben (stille Annahme des Aufrufers, nicht geprüft).
* **VwGH 2006/07/0083** (29. 5. 2008, ECLI:AT:VWGH:2008:2006070083.X03, ausschließlich zu **§ 6 Abs 1 Z 4 UIG 1993**,
  nicht zu Z 1!), Rechtssatz: Der eng auszulegende Ausnahmegrund („Material, das gerade vervollständigt wird,
  noch nicht abgeschlossene Schriftstücke oder nicht aufbereitete Daten“) findet nur Anwendung, wenn das
  konkrete Material oder Schriftstück oder die konkreten Daten noch nicht abgeschlossen oder aufbereitet sind;
  „maßgebend ist ausschließlich, ob das betreffende Dokument fertig ist“, unabhängig vom Verwaltungsverfahren,
  in dem es erstellt wurde. Fertige Dokumente, die zur Vorbereitung einer Verwaltungsentscheidung erstellt
  wurden, unterliegen dem Informationszugangsrecht ohne Einschränkung (`Abs1.unabgeschlossen`). Dass ein
  fertiges Dokument noch nicht veröffentlicht ist, macht es daher nicht „unabgeschlossen“ (Folgerung aus
  „maßgebend ist ausschließlich, ob … fertig“). Die Entscheidung betrifft § 6 Abs 1 Z 4 UIG 1993; die
  Übertragung auf § 6 Abs 1 Z 4 UIG in der geltenden Fassung (gleicher Wortlaut) ist eine Annahme.
  (Ra 2023/05/0036 L10 betrifft dagegen den Begriff der Umweltinformation in § 2 UIG, nämlich Stellungnahmen,
  Gutachten und Bescheide, und ist hier nicht einschlägig.)
* **VwGH Ra 2018/07/0346** (24. 5. 2018, ECLI:AT:VWGH:2018:RA2018070346.L01; L02 betrifft § 12 Abs 4
  NÖ AuskunftsG 1988 / § 6 Abs 4 UIG) und **VwGH Ra 2019/05/0078** (25. 9. 2019,
  ECLI:AT:VWGH:2019:RA2019050078.L09), Rechtssätze zu Art 4 Abs 6 Aarhus-Konvention und Art 4 Abs 4
  RL 2003/4/EG aus Verfahren zum NÖ AuskunftsG 1988 (Teilmitteilung und Aussonderung): Die unionsrechtlichen
  Vorschriften verpflichten eine Behörde zur auszugsweisen Herausgabe bei Vorliegen von Mitteilungsschranken
  (Art 4 Abs 1 lit d und e oder Abs 2 RL 2003/4/EG) nur bei von vornherein gegebener Möglichkeit der
  Aussonderung oder Trennung; ein aktives Verändern durch „simple Schwärzungen“ ist nach diesen Rechtssätzen
  nicht vorgeschrieben. Die Verankerung im Bundes-UIG (§ 5 Abs 3 UIG) erfolgt als **richtlinienkonforme
  Anwendung / Analogie** (`aussonderung_erzwingt_teilmitteilung_abs2`,
  `schwaerzung_allein_keine_teilmitteilungspflicht`).
* **VwGH Ra 2022/10/0193** (15. 5. 2023, ECLI:AT:VWGH:2023:RA2022100193.L02), **VwGH Ra 2022/10/0104**
  (18. 9. 2023, ECLI:AT:VWGH:2023:RA2022100104.L01) und **VwGH Ra 2022/10/0063** (25. 4. 2023,
  ECLI:AT:VWGH:2023:RA2022100063.L06 mit GRS Ra 2019/05/0078 RS 8) zum **inhaltsgleichen** § 6 Abs 2 Z 3
  und Abs 4 Wr. UIG (**Analogie** zum Bundes-UIG): Nach `Ra 2022/10/0063 L06` sind in einer Baubewilligung
  oder Plänen enthaltene Grundstücksdaten über die Einsichtnahme im Grundbuch „im Sinne des § 1 Abs. 1 DSG 2000
  rückführbar“ (zur allgemeinen Verfügbarkeit sagt L06 nichts; sie folgt unmittelbar aus § 1 Abs 1 Satz 2 DSG;
  der Schluss *nicht rückführbar → kein schutzwürdiges Interesse* ist der Umkehrschluss aus § 1 Abs 1 Satz 2
  DSG). Besteht ein schutzwürdiges Geheimhaltungsinteresse nach DSGVO und DSG, ist nach § 6 Abs 4 eine
  Einzelfallabwägung unter enger Auslegung von Z 3 vorzunehmen (`Ra 2022/10/0193 L02`). Zur Abgrenzung bei
  Kerndaten (§ 4 Abs 2) mit Personenbezug fand sich im RIS keine VwGH-Entscheidung (Abfrage `UIG §6 Abs2 Z3`,
  VwGH); das Modell trennt dabei Emissionsdaten (`emissionenOffenRlGegenDsg`, siehe Spannungen zu Art 4 Abs 2
  UAbs 2 Satz 3 RL 2003/4/EG) von übrigen Kerndaten (`kerndatenOffenDsgVorbehalt`).
* **EuGH C-619/19** (20. 1. 2021, Land Baden-Württemberg, CELEX `62019CJ0619`, auch zitiert in
  VwGH Ra 2022/10/0063 L02) und **BVwG W127 2304305-1** (10. 4. 2026, ECLI:AT:BVWG:2026:W127.2304305.1.01;
  eine eigene VwGH-Entscheidung zu § 6 Abs 1 Z 1 UIG wurde im RIS nicht gefunden, Abfrage `UIG §6 Abs1 Z1`,
  VwGH):
  1. **Externe Quellen (EuGH C-619/19 Rn. 43, 49, 53, Tenor 1):** „Auch eine bei einer Behörde vorhandene
     Umweltinformation, die von einer externen Quelle bei ihr eingegangen ist, kann ‚intern‘ sein, wenn sie
     der Öffentlichkeit vor ihrem Eingang bei der Behörde nicht zugänglich gemacht wurde oder hätte zugänglich
     gemacht werden müssen und wenn sie den Binnenbereich dieser Behörde, nachdem sie bei dieser eingegangen
     ist, nicht verlässt.“ Ein externes, vor Eingang nicht öffentliches Gutachten scheidet daher nicht pauschal
     aus § 6 Abs 1 Z 1 aus, sondern führt in die Einzelfallprüfung und Abwägung
     (`nicht_oeffentliches_externes_gutachten_in_abwaegung`).
  2. **Zeitliche Grenze (EuGH C-619/19 Tenor 2, Rn. 56, 64 f.):** Die Ausnahme für interne Mitteilungen ist
     zeitlich nicht auf den Verfahrensabschluss begrenzt (der EuGH verwirft in Rn. 56 / Tenor 2 ein
     automatisches Ende mit Abschluss des Verwaltungsvorgangs). Sie gilt nach Rn. 64 „nur für den Zeitraum
     […], in dem der Schutz angesichts des Inhalts einer solchen Mitteilung gerechtfertigt ist“ (Tenor 2 spricht
     vom Zeitraum, „in dem der Schutz der angeforderten Information gerechtfertigt ist“; maßgeblich ist auch die
     seit der Erstellung vergangene Zeit; `verfahrensabschluss_allein_kein_tatbestandsausschluss`).
  3. **Einzelfallprüfung und Kassation (BVwG W127 2304305-1 mit EuGH C-619/19 Rn. 66, 69):** Eine pauschale
     Berufung auf „interne Mitteilungen“ ohne Sichtung und ohne Darlegung einer konkret absehbaren, nicht bloß
     hypothetischen Beeinträchtigung trägt eine Ablehnung nicht (BVwG W127 hob gemäß § 28 Abs 3 Satz 2 VwGVG
     auf und verwies zurück; im Modell eigener Ausgang `ablehnungNichtGetragen`, nicht `keinTatbestand`).

## Spannungen

### Informationen über Emissionen sind auch ohne Aggregierung frei zugänglich
**Art:** Unionsrecht

**Wortlaut:** § 4 Abs 2 Z 3 „Emissionen gemäß § 2 Z 2 in die Umwelt in zeitlich aggregierter oder statistisch dargestellter Form“ (`NOR40062555`)

**Rechtsprechung:** VwGH Ra 2020/07/0065 (6. 7. 2021), `ECLI:AT:VWGH:2021:RA2020070065.L03`: Die nationalen Behörden und Gerichte sind verpflichtet, die Einschränkung „in zeitlich aggregierter oder statistisch dargestellter Form“ „unangewendet zu lassen“; Informationen über Emissionen in die Umwelt unterliegen daher „dem freien Zugang“.

**Modell:** folgt der Rechtsprechung: Die Kategorie `KernKategorie.emissionen` hat keine Aggregierungsbedingung (`kerndaten_verdraengen_abs2` gilt für sie wie für jede Kerngruppe). Nach dem Wortlaut allein fielen nur aggregierte oder statistisch dargestellte Emissionsinformationen darunter, einzelne Messwerte unter § 6 Abs 2 Z 4.

### Emissionsklausel der RL 2003/4/EG gegen das Grundrecht auf Datenschutz (§ 1 Abs 2 DSG / DSGVO)
**Art:** Unionsrecht

**Wortlaut:** Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG (`32003L0004`): „Die Mitgliedstaaten dürfen aufgrund des Absatzes 2 Buchstaben a), d), f), g) und h) nicht vorsehen, dass ein Antrag abgelehnt werden kann, wenn er sich auf Informationen über Emissionen in die Umwelt bezieht.“ (Buchstabe f: Vertraulichkeit personenbezogener Daten) — gegen § 1 Abs 2 Satz 1 DSG (`NOR40139563`): Beschränkungen des Anspruchs auf Geheimhaltung personenbezogener Daten sind bei Eingriffen einer staatlichen Behörde ohne Zustimmung oder lebenswichtiges Interesse „nur auf Grund von Gesetzen, die aus den in Art. 8 Abs. 2 […] EMRK […] genannten Gründen notwendig sind“, zulässig (vgl. auch Art 4 Abs 2 UAbs 3 RL 2003/4/EG zur Einhaltung der Datenschutzrichtlinie 95/46/EG, heute DSGVO).

**Rechtsprechung:** VwGH Ra 2020/07/0065 (`ECLI:AT:VWGH:2021:RA2020070065.L03`, `.L04`) wendet Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG unmittelbar auf Geschäfts- und Betriebsgeheimnisse (Buchst. d) an; eine VwGH-Entscheidung zur Kollision zwischen Emissionsklausel (Buchst. f) und § 1 Abs 2 DSG / DSGVO wurde im RIS nicht gefunden (Abfrage `UIG §6 Abs2 Z3`, VwGH).

**Modell:** `pruefeDatenschutzNebenUIG` trennt bei fehlender Eingriffsrechtfertigung nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile = .unzulaessig`) Emissionsdaten (`KernKategorie.emissionen` → `DatenschutzErgebnis.emissionenOffenRlGegenDsg`, `emissionen_mit_personenbezug_spannung_rl_dsg`) ausdrücklich von übrigen Kerndaten (`kerndatenOffenDsgVorbehalt`, `kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`), ohne die unions- und verfassungsrechtliche Spannung eigenmächtig aufzulösen.

### Teilmitteilung: Richtlinienwortlaut und EuGH C-619/19 gegen VwGH-Ausschluss „simpler Schwärzungen“
**Art:** Unionsrecht

**Wortlaut:** Art 4 Abs 4 RL 2003/4/EG (`32003L0004`): „Bei den Behörden vorhandene oder für diese bereitgehaltene Umweltinformationen, zu denen Zugang beantragt wurde, sind auszugsweise zugänglich zu machen, sofern es möglich ist, unter die Ausnahmebestimmungen von Absatz 1 Buchstaben d) und e) oder Absatz 2 fallende Informationen von den anderen beantragten Informationen zu trennen.“ (§ 5 Abs 3 Satz 1 UIG, `NOR40173087`, enthält selbst keine ausdrückliche Teilmitteilungsregel.)

**Rechtsprechung:** VwGH Ra 2018/07/0346 (24. 5. 2018), `ECLI:AT:VWGH:2018:RA2018070346.L01` (bestätigt in Ra 2019/05/0078, `ECLI:AT:VWGH:2019:RA2019050078.L09`, jeweils aus NÖ-Verfahren): „Ein aktives Tätigwerden und Verändern der vorhandenen Informationen durch die Vornahme von ‚simplen Schwärzungen‘ geheimzuhaltender Daten ist hingegen nicht vorgeschrieben. Entscheidend für die Verpflichtung zur Bekanntgabe ist allein die von vornherein gegebene Trennbarkeit der vertraulichen und geheimen Daten von den Daten, denen keine Mitteilungsschranken entgegenstehen.“ Demgegenüber betont EuGH C-619/19 (20. 1. 2021), Rn. 66, dass die Behörde „gemäß Art. 4 Abs. 4 der Richtlinie 2003/4 prüfen [muss], ob bestimmte beantragte Informationen von den Informationen getrennt werden können, die unter die anwendbare Ausnahme vom Zugangsrecht fallen, so dass sie eine teilweise Bekanntgabe vornehmen kann.“ Auch das BVwG (W127 2304305-1, 10. 4. 2026, `ECLI:AT:BVWG:2026:W127.2304305.1.01`) wendet Rn. 66 an, ohne die VwGH-Einschränkung „von vornherein“ zu nennen; ob das einen Maßstabsunterschied zum VwGH bedeutet, ist offen.

**Modell:** folgt der VwGH-Linie in `pruefeMitAussonderung` (als richtlinienkonforme Anwendung / Analogie bei § 5 Abs 3 UIG): Nur bei `vonVornhereinTrennbar = true` (und aussonderbarem Tatbestand: § 6 Abs 1 Z 1, Z 4 oder § 6 Abs 2) entsteht `TeilmitteilungErgebnis.teilmitteilung`; bloße Schwärzbarkeit (`nurDurchSchwaerzungTrennbar = true`, `vonVornhereinTrennbar = false`) löst im Modell keine Teilmitteilungspflicht aus (`schwaerzung_allein_keine_teilmitteilungspflicht`).

## Befunde

* **Kerndaten brechen die Ablehnungsgründe des § 6 Abs 2 (`kerndaten_verdraengen_abs2`):** Informationen über
  den Zustand von Umweltbestandteilen, Lärm/Strahlen, Emissionen (nach VwGH Ra 2020/07/0065 auch nicht
  aggregiert, siehe Spannungen), Grenzwertüberschreitungen und aggregierten Ressourcenverbrauch (§ 4 Abs 2)
  können nicht auf die Gründe des § 6 Abs 2 gestützt verweigert werden: Geschäfts- und Betriebsgeheimnisse
  (Z 4), geistiges Eigentum (Z 5), laufende Gerichtsverfahren (Z 7), Vertraulichkeit personenbezogener Daten
  (Z 3) und die übrigen. § 6 Abs 1 und die Abwägung nach Abs 4 bleiben. Im IFG gibt es diesen Vorrang nicht:
  Dort wägt § 6 Abs 1 IFG bei jeder Information ab (`IFG.Geheimhaltung`).
* **DSG und DSGVO neben § 6 Abs 2 Z 3 UIG (`allgemein_verfuegbare_daten_auch_im_uig_frei`,
  `nicht_rueckfuehrbare_daten_kein_z3_grund`, `kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`,
  `emissionen_mit_personenbezug_spannung_rl_dsg`, `nicht_kerndaten_personenbezogen_z3_und_abs4`):**
  Bei Nicht-Kerndaten greift § 6 Abs 2 Z 3 UIG nur, soweit nach § 1 Abs 1 Satz 2 DSG (allgemeine Verfügbarkeit;
  im Umkehrschluss auch mangelnde Rückführbarkeit — für über das Grundbuch rückführbare Grundstücksdaten siehe
  VwGH Ra 2022/10/0063 L06 zum inhaltsgleichen Wr. UIG, Analogie) ein schutzwürdiges Interesse besteht, und
  mündet in die Einzelfallabwägung des § 6 Abs 4 (Analogie zu VwGH Ra 2022/10/0193 L02). Bei Kerndaten nach
  § 4 Abs 2 UIG sperrt § 6 Abs 2 Z 3 nicht; treffen sie personenbezogene Daten ohne zulässigen Eingriff nach
  § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile`), meldet `pruefeDatenschutzNebenUIG` für Emissionen die
  unionsrechtliche Spannung (`emissionenOffenRlGegenDsg`, Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG) und für
  übrige Kerndaten (etwa Umweltbestandteile) `kerndatenOffenDsgVorbehalt`.
* **Interne Mitteilungen nach § 6 Abs 1 Z 1 UIG (`pauschale_ablehnung_nie_zulaessig`,
  `fehlende_pruefung_nicht_getragen`, `nicht_oeffentliches_externes_gutachten_in_abwaegung`,
  `vor_eingang_oeffentlich_kein_tatbestand`, `verfahrensabschluss_allein_kein_tatbestandsausschluss`,
  `ohne_abwaegung_offen`):**
  Eine pauschale Ablehnung ohne Sichtung oder ohne Darlegung einer konkret absehbaren Beeinträchtigung trägt
  § 6 Abs 1 Z 1 nicht (`ablehnungNichtGetragen`, BVwG W127 2304305-1 mit § 28 Abs 3 Satz 2 VwGVG und
  EuGH C-619/19 Rn. 69). Nach EuGH C-619/19 Rn. 43, 53 und Tenor 1 können auch aus externen Quellen
  eingegangene Informationen „intern“ sein, wenn sie vor Eingang der Öffentlichkeit weder zugänglich gemacht
  wurden noch hätten zugänglich gemacht werden müssen und den Binnenbereich nicht verlassen; sie führen dann
  nicht zu `keinTatbestand`, sondern in Prüfung und Abwägung. Nach EuGH C-619/19 Tenor 2, Rn. 56, 64 f. beendet
  der Verfahrensabschluss allein den Tatbestand nicht (`verfahrensabschluss_allein_kein_tatbestandsausschluss`;
  Schutz gilt nur solange gerechtfertigt). VwGH 2006/07/0083 X03 betrifft ausschließlich Z 4 (`unabgeschlossen`).
* **Teilmitteilung und Aussonderung nach § 5 Abs 3 UIG (`aussonderung_erzwingt_teilmitteilung_abs2`,
  `aussonderung_erzwingt_teilmitteilung_z1_z4`, `missbrauch_keine_teilmitteilung`,
  `schwaerzung_allein_keine_teilmitteilungspflicht`):** Betrifft ein Ablehnungsgrund nach § 6 Abs 2 oder eine
  Mitteilungsschranke nach § 6 Abs 1 Z 1 oder Z 4 nur einen Teil der Informationen und ist der freie Teil von
  vornherein trennbar, darf das Begehren nicht pauschal abgelehnt werden, sondern ist teilweise mitzuteilen
  (§ 5 Abs 3 UIG als richtlinienkonforme Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG und
  VwGH Ra 2018/07/0346 L01 aus einem NÖ-Verfahren). Bei Missbrauch oder zu allgemeinem Begehren (Z 2, Z 3)
  sowie bei bloß durch Schwärzung herstellbarer Trennbarkeit besteht nach der VwGH-Rechtsprechung keine Pflicht
  zur Teilmitteilung.
* **§ 6 Abs 1 gilt auch bei Kerndaten (`abs1_gilt_auch_fuer_kerndaten`):** Interne Mitteilungen,
  offenbarer Missbrauch, zu allgemeine Begehren und unfertiges Material (§ 6 Abs 1) dürfen auch bei
  Informationen nach § 4 Abs 2 zur Unterlassung führen (VwGH Ra 2023/03/0110 L06), vorbehaltlich
  der Abwägung nach Abs 4.
* **Ansehensschaden schützt Betriebsgeheimnisse nie (`ansehensminderung_kein_geheimnis`):** Droht ein
  wirtschaftlicher Nachteil bloß wegen öffentlicher Kritik an umweltbelastenden Tätigkeiten, besteht
  nach § 6 Abs 3 Satz 2 kein schutzwürdiges Geheimhaltungsinteresse.
* **Zwei Wochen Äußerungsfrist für Betroffene (`geschaeftsgeheimnis_anhoerung_grenze`):** Der Inhaber
  eines möglichen Betriebsgeheimnisses soll sich binnen zwei Wochen äußern (§ 7 Abs 1). Das Modell liest das
  als 14 Tage (Lesart: das Gesetz sagt nicht, wie die Wochenfrist gerechnet wird; die Verschiebung nach § 33
  Abs 2 AVG ist nicht eingerechnet).

**Sätze, die nur eine Definition entfalten:** `wirtschaftliche_ziele_allein_nicht_missbraeuchlich` und
`zpo_unerlangbarkeit_allein_kein_z7_grund` zeigen nur, dass `Abs1.erfuellt` und `Abs2.grundVorhanden` die Felder
`nurWirtschaftlicheZieleOderAkteneinsicht` und `nurZpoUnerlangbar` nicht lesen; die Rechtssätze selbst
(Ro 2023/02/0016, Ra 2023/03/0110 L08) sind der Grund dafür, nicht das Ergebnis eines Beweises.
`ansehensminderung_kein_geheimnis`, `abs1_gilt_auch_fuer_kerndaten`, `oeffentliches_interesse_bricht_schranke`,
`pauschale_ablehnung_nie_zulaessig`, `fehlende_pruefung_nicht_getragen`,
`nicht_oeffentliches_externes_gutachten_in_abwaegung`, `vor_eingang_oeffentlich_kein_tatbestand`,
`verfahrensabschluss_allein_kein_tatbestandsausschluss`, `ohne_abwaegung_offen`,
`nicht_kerndaten_personenbezogen_z3_und_abs4`, `aussonderung_erzwingt_teilmitteilung_abs2`,
`aussonderung_erzwingt_teilmitteilung_z1_z4` und `schwaerzung_allein_keine_teilmitteilungspflicht` entfalten
unmittelbar `schutzwuerdig`, `pruefeSchranken`, `pruefeInterneMitteilung`, `pruefeDatenschutzNebenUIG` oder
`pruefeMitAussonderung`; `kerndaten_verdraengen_abs2` ebenso, trägt aber als Aussage die Rangfolge, die der
Rechtssatz (L06) vorgibt. Nicht-trivial sind die Verknüpfungen mit `DSG.Grundrecht`
(`allgemein_verfuegbare_daten_auch_im_uig_frei`, `nicht_rueckfuehrbare_daten_kein_z3_grund`,
`kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`, `emissionen_mit_personenbezug_spannung_rl_dsg`) sowie
die Zusammenspiel-Sätze `missbrauch_keine_teilmitteilung` und `kerndaten_bleiben_vollmitteilung`.

**Annahmen:** (1) Ob ein Ablehnungsgrund nach Abs 1 oder Abs 2 Z 1, 2, 5, 6, 7 negative Auswirkungen
hat und wie die Interessenabwägung des Abs 4 im Einzelfall ausgeht, sind Parameter. (2) `pruefeSchranken`
betrachtet die ungeteilte Information; die Aussonderung abtrennbarer Teile modelliert `pruefeMitAussonderung`
als richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01 (von vornherein gegebene Trennbarkeit
als Parameter). (3) Die Äußerungsfrist des § 7 Abs 1 wird als 14 Tage gelesen (siehe oben, Lesart). (4) Bei
`pruefeDatenschutzNebenUIG` wird bei Kerndaten (`kern = some _`) neben § 6 Abs 2 Z 3 UIG die
Eingriffsrechtfertigung nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile`) herangezogen; bei Nicht-Kerndaten
entscheidet allein das schutzwürdige Interesse (`DSG.Grundrecht.interesseBesteht`) samt Abwägung nach Abs 4; Detailfragen der Art 6 und 86 DSGVO sind nicht eigens formalisiert.

## Nicht modelliert

* In-camera-Prüfung, konkrete Gewichtung der Einzelfallabwägung nach § 6 Abs 4 (einschließlich kumulierter
  Abwägung mehrerer Gründe nach EuGH C-71/10 / VwGH Ra 2023/05/0036 L07 und L08) sowie strafrechtliche und
  disziplinarrechtliche Folgen außerhalb des UIG.
* Im `ablehnbarAbs1`-Zweig von `pruefeMitAussonderung` wird nicht gesondert geprüft, ob der nach Abs 1 Z 1
  oder Z 4 abgetrennte, nicht von Abs 1 betroffene Rest seinerseits einem Ablehnungsgrund nach § 6 Abs 2 UIG
  unterfällt.
* Die Tatbestände der Art 6 Abs 1 und Art 86 DSGVO im Einzelnen (abgebildet über `DSG.Grundrecht.Datum` und
  `DSG.Grundrecht.Eingriff`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Schranken

open AustrianLawLean.DSG

/-- Die fünf Kerngruppen des § 4 Abs 2 UIG, für die die Ablehnungsgründe des § 6 Abs 2 nicht gelten. -/
inductive KernKategorie where
  /-- § 4 Abs 2 Z 1: Zustand von Umweltbestandteilen (§ 2 Z 1). -/
  | zustandBestandteile
  /-- § 4 Abs 2 Z 2: Lärm- oder Strahlenbelastung. -/
  | laermUndStrahlen
  /-- § 4 Abs 2 Z 3: Emissionen gemäß § 2 Z 2 in die Umwelt. Nach dem Wortlaut nur „in zeitlich aggregierter
      oder statistisch dargestellter Form“; die Einschränkung ist nach VwGH Ra 2020/07/0065 (L03) unanwendbar,
      das Modell folgt dem (siehe Spannungen). -/
  | emissionen
  /-- § 4 Abs 2 Z 4: Überschreitung von Emissionsgrenzwerten (auch einzeln, nicht aggregiert). -/
  | grenzwertUeberschreitung
  /-- § 4 Abs 2 Z 5: Verbrauch von Wasser, Luft oder Boden in aggregierter oder statistischer Form. -/
  | ressourcenAggregiert
  deriving DecidableEq, Repr

/-- Mitteilungsschranken des § 6 Abs 1 Z 1 bis 4 UIG (gelten für alle Umweltinformationen). -/
structure Abs1 where
  /-- § 6 Abs 1 Z 1: Interne Mitteilungen. -/
  interneMitteilung : Bool := false
  /-- § 6 Abs 1 Z 2: Offenbar missbräuchlich (VwGH Ro 2023/02/0016: wirtschaftliche Ziele oder
      erfolglose Akteneinsicht allein genügen nicht; VwGH Ra 2022/04/0089: Tatsachen, die dem Auskunftswerber
      aus eigener Wahrnehmung bekannt sind, sind als missbräuchlich anzusehen). -/
  offenbarMissbraeuchlich : Bool := false
  /-- § 6 Abs 1 Z 3: Zu allgemein geblieben (nach Präzisierungsauftrag nach § 5 Abs 1, VwGH 2010/03/0035). -/
  zuAllgemein : Bool := false
  /-- § 6 Abs 1 Z 4: Material in Vervollständigung, unabgeschlossene Schriftstücke, unaufbereitete
      Daten (VwGH 2006/07/0083 X03, zu § 6 Abs 1 Z 4 UIG 1993: maßgebend ist ausschließlich, ob das Dokument
      fertig ist; fertige Dokumente fallen nicht unter Z 4). -/
  unabgeschlossen : Bool := false
  /-- Zum Test der Rechtsprechung (VwGH Ro 2023/02/0016): Bloße Angabe wirtschaftlicher Ziele oder
      erfolgloser anderer Akteneinsicht; für sich kein Ablehnungsgrund. Das Feld hat im Modell absichtlich
      keine Wirkung (`erfuellt` liest es nicht). -/
  nurWirtschaftlicheZieleOderAkteneinsicht : Bool := false
  deriving DecidableEq, Repr

/-- Ist ein Tatbestand des § 6 Abs 1 erfüllt? -/
def Abs1.erfuellt (a : Abs1) : Bool :=
  a.interneMitteilung || a.offenbarMissbraeuchlich || a.zuAllgemein || a.unabgeschlossen

/-- Voraussetzungen für ein schutzwürdiges Geschäfts- und Betriebsgeheimnis nach § 6 Abs 2 Z 4 iVm
    Abs 3 UIG. -/
structure Geschaeftsgeheimnis where
  /-- § 6 Abs 2 Z 4: Durch innerstaatliches oder Unionsrecht geschütztes Geheimnis berührt. -/
  geschuetzt : Bool := false
  /-- § 6 Abs 3 Satz 1: Unmittelbare oder mittelbare Offenlegung durch Rückschlüsse möglich. -/
  rueckschlussMoeglich : Bool := false
  /-- § 6 Abs 3 Satz 1: Mehr als bloß geringfügiger wirtschaftlicher Nachteil droht. -/
  nichtGeringfuegigerNachteil : Bool := false
  /-- § 6 Abs 3 Satz 2: Der Nachteil beruht bloß auf Ansehensminderung wegen Bekanntwerdens
      umweltbelastender Tätigkeiten (dann kein schutzwürdiges Interesse). -/
  blossAnsehensminderung : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Z 4 iVm Abs 3 UIG: Schutzwürdiges Geschäfts- oder Betriebsgeheimnis. -/
def Geschaeftsgeheimnis.schutzwuerdig (g : Geschaeftsgeheimnis) : Bool :=
  g.geschuetzt && g.rueckschlussMoeglich && g.nichtGeringfuegigerNachteil && !g.blossAnsehensminderung

/-- § 6 Abs 2 Z 1 bis 7 UIG (gelten nur außerhalb von § 4 Abs 2). -/
structure Abs2 where
  /-- § 6 Abs 2 Z 1: Negative Auswirkungen auf internationale Beziehungen, öffentliche Sicherheit oder
      umfassende Landesverteidigung. -/
  z1SicherheitVerteidigung : Bool := false
  /-- § 6 Abs 2 Z 2: Negative Auswirkungen auf den Schutz betroffener Umweltbereiche. -/
  z2Umweltschutz : Bool := false
  /-- § 6 Abs 2 Z 3 iVm § 1 DSG: Vertraulichkeit personenbezogener Daten (`none`: keine
      personenbezogenen Daten betroffen). -/
  z3PersonenDaten : Option Grundrecht.Datum := none
  /-- § 6 Abs 2 Z 4 iVm Abs 3: Geschäfts- oder Betriebsgeheimnisse. -/
  z4Geschaeftsgeheimnis : Geschaeftsgeheimnis := {}
  /-- § 6 Abs 2 Z 5: Rechte an geistigem Eigentum. -/
  z5GeistigesEigentum : Bool := false
  /-- § 6 Abs 2 Z 6: Gesetzlich vorgesehene Vertraulichkeit der Beratungen. -/
  z6VertraulicheBeratung : Bool := false
  /-- § 6 Abs 2 Z 7: Negative Auswirkungen auf laufende Gerichtsverfahren, faires Verfahren oder
      strafrechtliche bzw. disziplinarrechtliche Untersuchungen. -/
  z7Gerichtsverfahren : Bool := false
  /-- Zum Test der Rechtsprechung (VwGH Ra 2023/03/0110 L08): Nur im Zivilprozess nach §§ 303 ff ZPO
      nicht erlangbar; begründet für sich keinen Z-7-Grund. Das Feld hat im Modell absichtlich keine Wirkung
      (`grundVorhanden` liest es nicht). -/
  nurZpoUnerlangbar : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 2 UIG (ohne § 4 Abs 2-Vorrang und ohne Abs-4-Abwägung): Liegt ein einschlägiger
    Ablehnungsgrund vor? -/
def Abs2.grundVorhanden (b : Abs2) : Bool :=
  b.z1SicherheitVerteidigung ||
  b.z2Umweltschutz ||
  (match b.z3PersonenDaten with
   | none => false
   | some d => Grundrecht.interesseBesteht d) ||
  b.z4Geschaeftsgeheimnis.schutzwuerdig ||
  b.z5GeistigesEigentum ||
  b.z6VertraulicheBeratung ||
  b.z7Gerichtsverfahren

/-- Gesamte Schrankenlage nach §§ 4 Abs 2 und 6 UIG. -/
structure SchrankenLage where
  /-- Liegen Informationen nach § 4 Abs 2 Z 1 bis 5 UIG vor? (`none`: nein). -/
  kern : Option KernKategorie := none
  /-- Mitteilungsschranken nach § 6 Abs 1. -/
  abs1 : Abs1 := {}
  /-- Ablehnungsgründe nach § 6 Abs 2. -/
  abs2 : Abs2 := {}
  /-- § 6 Abs 4: Überwiegt im Einzelfall das öffentliche Interesse an der Bekanntgabe (etwa
      Gesundheitsschutz, Schutz vor schwerwiegenden Umweltbelastungen) das Verweigerungsinteresse? -/
  oeffentlichesInteresseUeberwiegt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Schrankenprüfung nach §§ 4 Abs 2, 6 UIG. -/
inductive SchrankenErgebnis where
  /-- Information ist mitzuteilen (kein anwendbarer Grund oder durch § 4 Abs 2 bzw. § 6 Abs 4
      überwunden). -/
  | frei
  /-- Mitteilung darf nach § 6 Abs 1 unterbleiben. -/
  | ablehnbarAbs1
  /-- Mitteilung darf nach § 6 Abs 2 unterbleiben (nur bei Nicht-Kerndaten). -/
  | ablehnbarAbs2
  deriving DecidableEq, Repr

/-- §§ 4 Abs 2, 6 UIG: Prüfung von Schranken und Abwägung (§ 6 Abs 4).
    Bei Informationen nach § 4 Abs 2 bleiben alle Gründe des § 6 Abs 2 außer Betracht
    (VwGH Ra 2023/03/0110 L06). Überwiegt das öffentliche Interesse nach § 6 Abs 4, ist die
    Information mitzuteilen. -/
def pruefeSchranken (l : SchrankenLage) : SchrankenErgebnis :=
  if l.oeffentlichesInteresseUeberwiegt then .frei
  else if l.abs1.erfuellt then .ablehnbarAbs1
  else match l.kern with
    | some _ => .frei
    | none => if l.abs2.grundVorhanden then .ablehnbarAbs2 else .frei

/-- Befund (VwGH Ra 2023/03/0110 L06): Informationen nach § 4 Abs 2 (z. B. Grenzwertüberschreitungen
    oder aggregierte Emissionen) sind trotz Geschäftsgeheimnis, Datenschutz, geistigem Eigentum oder
    laufendem Gerichtsverfahren frei, sofern kein § 6 Abs 1-Grund eingreift. -/
theorem kerndaten_verdraengen_abs2 (k : KernKategorie) (l : SchrankenLage)
    (hk : l.kern = some k) (h1 : l.abs1.erfuellt = false) :
    pruefeSchranken l = .frei := by
  unfold pruefeSchranken
  split
  · rfl
  · simp [h1, hk]

/-- Befund (VwGH Ra 2023/03/0110 L06): Die Gründe des § 6 Abs 1 (z. B. interne Mitteilung oder
    offenbarer Missbrauch) gelten dagegen auch für § 4 Abs 2-Kerndaten, solange kein überwiegendes
    öffentliches Interesse (§ 6 Abs 4) vorliegt. -/
theorem abs1_gilt_auch_fuer_kerndaten (l : SchrankenLage)
    (h1 : l.abs1.erfuellt = true) (h4 : l.oeffentlichesInteresseUeberwiegt = false) :
    pruefeSchranken l = .ablehnbarAbs1 := by
  simp [pruefeSchranken, h1, h4]

/-- Befund (§ 6 Abs 3 Satz 2): Beruht der wirtschaftliche Nachteil bloß auf einer Minderung des
    Ansehens wegen umweltbelastender Tätigkeiten, besteht kein schutzwürdiges Betriebsgeheimnis. -/
theorem ansehensminderung_kein_geheimnis (g : Geschaeftsgeheimnis)
    (h : g.blossAnsehensminderung = true) :
    g.schutzwuerdig = false := by
  simp [Geschaeftsgeheimnis.schutzwuerdig, h]

/-- Befund (VwGH Ro 2023/02/0016), Definitionssatz: Wirtschaftliche Ziele oder fehlgeschlagene Akteneinsicht
    allein schaffen ohne Vorliegen eines Abs-1-Tatbestands keinen Missbrauchsgrund. Der Satz zeigt, dass
    `Abs1.erfuellt` das Feld nicht liest. -/
theorem wirtschaftliche_ziele_allein_nicht_missbraeuchlich :
    ({ nurWirtschaftlicheZieleOderAkteneinsicht := true } : Abs1).erfuellt = false := by
  decide

/-- Befund (VwGH Ra 2023/03/0110 L08), Definitionssatz: Allein die Unerlangbarkeit im Zivilprozess nach
    §§ 303 ff ZPO begründet keinen Ablehnungsgrund nach § 6 Abs 2 Z 7. Der Satz zeigt, dass
    `Abs2.grundVorhanden` das Feld nicht liest. -/
theorem zpo_unerlangbarkeit_allein_kein_z7_grund :
    ({ nurZpoUnerlangbar := true } : Abs2).grundVorhanden = false := by
  decide

/-- Befund (§ 6 Abs 4): Überwiegt im Einzelfall das öffentliche Interesse (etwa Gesundheitsschutz),
    greift weder Abs 1 noch Abs 2. -/
theorem oeffentliches_interesse_bricht_schranke (l : SchrankenLage)
    (h : l.oeffentlichesInteresseUeberwiegt = true) :
    pruefeSchranken l = .frei := by
  simp [pruefeSchranken, h]

/-- § 7 Abs 1 UIG: Frist von zwei Wochen für die Äußerung des möglichen Geheimnisinhabers. Lesart: 14 Tage
    ab der Aufforderung (der Tag der Aufforderung zählt nicht mit); am 14. Tag noch fristgerecht, am 15. Tag
    verspätet. Eine Verschiebung bei freiem Tag (§ 33 Abs 2 AVG) ist nicht eingerechnet. -/
def aeusserungsfristRechtzeitig (tageSeitAufforderung : Nat) : Bool :=
  decide (tageSeitAufforderung ≤ 14)

/-- § 7 Abs 1 UIG: Beidseitige Grenzabsicherung der Äußerungsfrist nach der Lesart von 14 Tagen. -/
theorem geschaeftsgeheimnis_anhoerung_grenze :
    aeusserungsfristRechtzeitig 14 = true ∧ aeusserungsfristRechtzeitig 15 = false := by
  decide

/-- § 7 Abs 1 und 2 UIG: Verständigungs- und Äußerungspflichten bei Berührung eines möglichen
    Geschäftsgeheimnisses. -/
def betroffenenBeteiligung (geheimnisMoeglich mitgeteiltTrotzWiderspruch : Bool) : Bool × Bool :=
  (geheimnisMoeglich, geheimnisMoeglich && mitgeteiltTrotzWiderspruch)

/-- Nicht-Leerheit: Alle Ausgänge von `pruefeSchranken` und beide Komponenten der Beteiligung werden
    erreicht. -/
example :
    pruefeSchranken {} = .frei ∧
    pruefeSchranken { abs1 := { interneMitteilung := true } } = .ablehnbarAbs1 ∧
    pruefeSchranken { abs2 := { z7Gerichtsverfahren := true } } = .ablehnbarAbs2 ∧
    pruefeSchranken { kern := some .grenzwertUeberschreitung,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := true, rueckschlussMoeglich := true,
                          nichtGeringfuegigerNachteil := true } } } = .frei ∧
    pruefeSchranken { kern := some .emissionen,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := true, rueckschlussMoeglich := true,
                          nichtGeringfuegigerNachteil := true } } } = .frei ∧
    betroffenenBeteiligung true true = (true, true) := by
  decide

/-! ## Vertiefung § 6 Abs 1 Z 1 UIG: „interne Mitteilungen“ (EuGH C-619/19 und BVwG W127 2304305-1) -/

/-- Kriterien für die Prüfung einer „internen Mitteilung“ nach § 6 Abs 1 Z 1 iVm Abs 4 UIG
    (EuGH C-619/19 Rn. 43, 49, 53, 56, 64 f., 69, Tenor 1 und 2; BVwG W127 2304305-1). -/
structure InterneMitteilungPruefung where
  /-- Hat die Mitteilung den Binnenbereich der Behörde bereits verlassen (etwa Übermittlung an Dritte oder
      Veröffentlichung; EuGH C-619/19 Rn. 42, 53, Tenor 1)? Dann liegt kein Z-1-Tatbestand vor. -/
  verliessInterneSphaere : Bool := false
  /-- Wurde die Information (insbesondere bei Eingang aus externer Quelle) der Öffentlichkeit bereits vor ihrem
      Eingang bei der Behörde zugänglich gemacht oder hätte sie ihr zugänglich gemacht werden müssen
      (EuGH C-619/19 Rn. 43, 53, Tenor 1)? Dann liegt kein Z-1-Tatbestand vor. -/
  vorEingangOeffentlichOderBereitzustellen : Bool := false
  /-- Stammt die Information von einer externen Quelle (etwa ein externes Gutachten)? Nach EuGH C-619/19
      Rn. 43, 53, Tenor 1 schließt das den Charakter als interne Mitteilung für sich allein nicht aus; das Feld
      hat im Modell absichtlich keinen pauschalen Ausschlusseffekt. -/
  ausExternerQuelle : Bool := false
  /-- Hat die Stelle das konkrete Material tatsächlich gesichtet und einzelfallbezogen geprüft
      (BVwG W127 2304305-1: keine pauschale Berufung auf § 6 Abs 1 Z 1)? Verpflichtender Parameter ohne
      Voreinstellung `true`. -/
  einzelfallGeprueft : Bool
  /-- Ist eine konkrete, tatsächliche und angemessen absehbare (nicht bloß hypothetische) Beeinträchtigung
      der internen Kommunikation dargelegt (BVwG W127 2304305-1 mit EuGH C-619/19 Rn. 69)? -/
  konkreteBeeintraechtigungAbsehbar : Bool := false
  /-- Ist das zugrunde liegende Verwaltungsverfahren bereits abgeschlossen? Nach EuGH C-619/19 Tenor 2, Rn. 56,
      64 f. beendet der Verfahrensabschluss allein den Z-1-Tatbestand nicht automatisch; der Zeitablauf ist aber
      bei der Frage, ob der Schutz noch gerechtfertigt ist, und in der Abwägung nach § 6 Abs 4 zu gewichten. -/
  verfahrenAbgeschlossen : Bool := false
  /-- Ergebnis der Einzelfallabwägung nach § 6 Abs 4 UIG (`some true`: öffentliches Interesse überwiegt;
      `some false`: Geheimhaltungsinteresse überwiegt auch unter Berücksichtigung des Zeitablaufs nach
      EuGH C-619/19 Rn. 64 f.; `none`: Abwägung nicht getroffen oder offen). -/
  abwaegungAbs4 : Option Bool := none
  deriving DecidableEq, Repr

/-- Ergebnis der vertieften Prüfung nach § 6 Abs 1 Z 1 iVm Abs 4 UIG. -/
inductive InterneMitteilungErgebnis where
  /-- Kein Z-1-Tatbestand: Information hat den Binnenbereich verlassen oder war vor Eingang bereits öffentlich
      oder bereitzustellen (EuGH C-619/19 Rn. 42, 43, 53, Tenor 1). -/
  | keinTatbestand
  /-- Ablehnung nicht getragen: keine konkrete Sichtung/Einzelfallprüfung oder keine konkret absehbare, nicht
      bloß hypothetische Beeinträchtigung dargelegt (BVwG W127 2304305-1 kassierte mangels Ermittlung und
      Nachvollziehbarkeit nach § 28 Abs 3 Satz 2 VwGVG; EuGH C-619/19 Rn. 69). -/
  | ablehnungNichtGetragen
  /-- Das öffentliche Interesse an der Bekanntgabe überwiegt nach § 6 Abs 4 UIG. -/
  | mitteilungWegenAbs4
  /-- Ablehnung nach § 6 Abs 1 Z 1 zulässig (konkret geprüft, absehbare Beeinträchtigung, Geheimhaltungsinteresse
      überwiegt nach § 6 Abs 4 unter Berücksichtigung des Zeitablaufs). -/
  | ablehnbar
  /-- Tatbestand und absehbare Beeinträchtigung geprüft, Einzelfallabwägung nach § 6 Abs 4 ist offen. -/
  | offenAbwaegung
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 1 iVm Abs 4 UIG nach EuGH C-619/19 (Tenor 1 und 2, Rn. 43, 49, 53, 56, 64 f., 69) und
    BVwG W127 2304305-1: Pauschale oder bloß hypothetische Berufung trägt die Ablehnung nicht
    (`ablehnungNichtGetragen`); ohne Abwägung nach Abs 4 bleibt das Ergebnis `offenAbwaegung`. -/
def pruefeInterneMitteilung (p : InterneMitteilungPruefung) : InterneMitteilungErgebnis :=
  if p.verliessInterneSphaere || p.vorEingangOeffentlichOderBereitzustellen then .keinTatbestand
  else if !p.einzelfallGeprueft || !p.konkreteBeeintraechtigungAbsehbar then .ablehnungNichtGetragen
  else match p.abwaegungAbs4 with
    | some true => .mitteilungWegenAbs4
    | some false => .ablehnbar
    | none => .offenAbwaegung

/-- Definitionssatz zu BVwG W127 2304305-1 und EuGH C-619/19 Rn. 69 (entfaltet `pruefeInterneMitteilung`):
    Ohne konkrete Einzelfallprüfung (Sichtung) oder ohne Darlegung einer absehbaren Beeinträchtigung ist eine
    Ablehnung nach § 6 Abs 1 Z 1 UIG niemals zulässig. -/
theorem pauschale_ablehnung_nie_zulaessig (p : InterneMitteilungPruefung)
    (h : p.einzelfallGeprueft = false ∨ p.konkreteBeeintraechtigungAbsehbar = false) :
    pruefeInterneMitteilung p ≠ .ablehnbar := by
  unfold pruefeInterneMitteilung
  split
  · decide
  · cases h with
    | inl h1 => simp [h1]
    | inr h2 => simp [h2]

/-- Definitionssatz zu BVwG W127 2304305-1 (§ 28 Abs 3 Satz 2 VwGVG): Liegt der Tatbestand einer internen
    Mitteilung vor, fehlt es aber an Sichtung oder an absehbarer Beeinträchtigung, liefert
    `pruefeInterneMitteilung` ausdrücklich `ablehnungNichtGetragen` statt `keinTatbestand`. -/
theorem fehlende_pruefung_nicht_getragen (p : InterneMitteilungPruefung)
    (hs : p.verliessInterneSphaere = false) (hv : p.vorEingangOeffentlichOderBereitzustellen = false)
    (h : p.einzelfallGeprueft = false ∨ p.konkreteBeeintraechtigungAbsehbar = false) :
    pruefeInterneMitteilung p = .ablehnungNichtGetragen := by
  cases h with
  | inl h1 => simp [pruefeInterneMitteilung, hs, hv, h1]
  | inr h2 => simp [pruefeInterneMitteilung, hs, hv, h2]

/-- Definitionssatz zu EuGH C-619/19 Rn. 43, 53 und Tenor 1: Auch ein von einer externen Quelle eingegangenes
    Gutachten führt nicht zu `keinTatbestand`, sondern in Einzelfallprüfung und Abwägung, solange es vor Eingang
    der Öffentlichkeit weder zugänglich gemacht wurde noch zugänglich zu machen war und den Binnenbereich der
    Behörde nicht verlassen hat. -/
theorem nicht_oeffentliches_externes_gutachten_in_abwaegung (p : InterneMitteilungPruefung)
    (hext : p.ausExternerQuelle = true) (hs : p.verliessInterneSphaere = false)
    (hv : p.vorEingangOeffentlichOderBereitzustellen = false)
    (he : p.einzelfallGeprueft = true) (hb : p.konkreteBeeintraechtigungAbsehbar = true) :
    pruefeInterneMitteilung p ≠ .keinTatbestand ∧
    (p.abwaegungAbs4 = none → pruefeInterneMitteilung p = .offenAbwaegung) := by
  have _ := hext
  constructor
  · unfold pruefeInterneMitteilung
    simp only [hs, hv, Bool.or_self, Bool.false_eq_true, ↓reduceIte, he, hb, Bool.not_true]
    cases p.abwaegungAbs4 with
    | none => decide
    | some b => cases b <;> decide
  · intro ha
    simp [pruefeInterneMitteilung, hs, hv, he, hb, ha]

/-- Definitionssatz zu EuGH C-619/19 Rn. 43, 53 und Tenor 1: War eine eingegangene Information vor Eingang bei
    der Behörde bereits öffentlich zugänglich oder zugänglich zu machen, greift § 6 Abs 1 Z 1 nicht. -/
theorem vor_eingang_oeffentlich_kein_tatbestand (p : InterneMitteilungPruefung)
    (hv : p.vorEingangOeffentlichOderBereitzustellen = true) :
    pruefeInterneMitteilung p = .keinTatbestand := by
  simp [pruefeInterneMitteilung, hv]

/-- Definitionssatz (§ 6 Abs 4 UIG): Fehlt die Einzelfallabwägung (`abwaegungAbs4 = none`), führt
    `pruefeInterneMitteilung` niemals zur Ablehnung (`ablehnbar`). -/
theorem ohne_abwaegung_offen (p : InterneMitteilungPruefung) (h : p.abwaegungAbs4 = none) :
    pruefeInterneMitteilung p ≠ .ablehnbar := by
  unfold pruefeInterneMitteilung
  split
  · decide
  · split
    · decide
    · simp [h]

/-- Definitionssatz zu EuGH C-619/19 Tenor 2, Rn. 56, 64 f.: Der Abschluss des Verwaltungsverfahrens allein
    (`verfahrenAbgeschlossen = true`) führt nie zu `keinTatbestand`; der Schutz entfällt nicht automatisch mit
    Verfahrensabschluss, sondern besteht solange er angesichts von Inhalt und Zeitablauf gerechtfertigt ist. -/
theorem verfahrensabschluss_allein_kein_tatbestandsausschluss (p : InterneMitteilungPruefung)
    (hs : p.verliessInterneSphaere = false) (hv : p.vorEingangOeffentlichOderBereitzustellen = false)
    (hab : p.verfahrenAbgeschlossen = true) :
    pruefeInterneMitteilung p ≠ .keinTatbestand := by
  have _ := hab
  unfold pruefeInterneMitteilung
  simp only [hs, hv, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · decide
  · cases p.abwaegungAbs4 with
    | none => decide
    | some b => cases b <;> decide

/-! ## Vertiefung DSG und DSGVO neben § 6 Abs 2 Z 3 UIG -/

/-- Ergebnis der datenschutzrechtlichen Prüfung neben § 4 Abs 2 und § 6 Abs 2 Z 3 UIG. -/
inductive DatenschutzErgebnis where
  /-- Keine personenbezogenen Daten betroffen. -/
  | keinPersonenbezug
  /-- Personenbezogene Daten ohne schutzwürdiges Geheimhaltungsinteresse nach § 1 Abs 1 Satz 2 DSG
      (allgemein verfügbar oder — als Umkehrschluss aus § 1 Abs 1 Satz 2 DSG — nicht rückführbar; für über
      das Grundbuch rückführbare Grundstücksdaten siehe VwGH Ra 2022/10/0063 L06). -/
  | keinSchutzwuerdigesInteresse
  /-- Nicht-Kerndaten mit schutzwürdigem Geheimhaltungsinteresse: Ablehnungsgrund nach § 6 Abs 2 Z 3 UIG
      greift, vorbehaltlich der Einzelfallabwägung nach § 6 Abs 4 UIG (Analogie zu VwGH Ra 2022/10/0193 L02). -/
  | z3AbwaegungUIG (mitteilungWegenAbs4 : Bool)
  /-- Kerndaten (§ 4 Abs 2 UIG) mit Personenbezug, bei denen der Eingriff auch nach § 1 Abs 2 DSG
      (`DSG.Grundrecht.beurteile`) zulässig ist. -/
  | kerndatenFreiNachDsg
  /-- Emissionsdaten (§ 4 Abs 2 Z 3 UIG) mit schutzwürdigem Personenbezug ohne festgestellte Zulässigkeit nach
      § 1 Abs 2 DSG: unmittelbare Spannung zwischen Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG (kein
      Datenschutz-Ablehnungsgrund nach Buchst. f bei Emissionen in die Umwelt) und § 1 Abs 2 DSG / DSGVO
      (siehe Spannungen). -/
  | emissionenOffenRlGegenDsg
  /-- Übrige Kerndaten (§ 4 Abs 2 Z 1, 2, 4, 5 UIG) mit schutzwürdigem Personenbezug ohne festgestellte
      Zulässigkeit nach § 1 Abs 2 DSG: § 6 Abs 2 Z 3 UIG gilt zwar nicht, das Verhältnis zum
      Verfassungsgrundrecht des § 1 DSG und zur DSGVO (Art 6, 86) ist im RIS nicht durch VwGH entschieden
      (`offen`). -/
  | kerndatenOffenDsgVorbehalt
  deriving DecidableEq, Repr

/-- Prüfung des Zusammenspiels von § 4 Abs 2, § 6 Abs 2 Z 3, § 6 Abs 4 UIG mit § 1 Abs 1 und 2 DSG
    (`DSG.Grundrecht.interesseBesteht` und `DSG.Grundrecht.beurteile`). -/
def pruefeDatenschutzNebenUIG (kern : Option KernKategorie) (datum : Option Grundrecht.Datum)
    (eingriff : Grundrecht.Eingriff) (abs4Ueberwiegt : Bool) : DatenschutzErgebnis :=
  match datum with
  | none => .keinPersonenbezug
  | some d =>
      if !Grundrecht.interesseBesteht d then .keinSchutzwuerdigesInteresse
      else match kern with
        | none => .z3AbwaegungUIG abs4Ueberwiegt
        | some k =>
            match Grundrecht.beurteile d eingriff with
            | .zulaessig | .keinGeheimhaltungsanspruch => .kerndatenFreiNachDsg
            | .unzulaessig =>
                match k with
                | .emissionen => .emissionenOffenRlGegenDsg
                | _ => .kerndatenOffenDsgVorbehalt

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG): Allgemein verfügbare personenbezogene Daten tragen
    im UIG nach § 1 Abs 1 Satz 2 DSG ebenso wenig ein schutzwürdiges Geheimhaltungsinteresse wie im IFG
    (`DSG.Grundrecht.interesseBesteht` liefert `false`). Hinweis: Dass Grundstücksdaten über die Einsichtnahme im
    Grundbuch auf Betroffene rückführbar sind (VwGH Ra 2022/10/0063 L06), spricht gegen `nichtRueckfuehrbar`;
    zur allgemeinen Verfügbarkeit sagt L06 nichts, die Einordnung des Grundbuchs als „nicht allgemein
    verfügbar“ ist eine Annahme des Aufrufers (Feld `allgemeinVerfuegbar`). -/
theorem allgemein_verfuegbare_daten_auch_im_uig_frei (k : Option KernKategorie) (d : Grundrecht.Datum)
    (e : Grundrecht.Eingriff) (a4 : Bool) (h : d.allgemeinVerfuegbar = true) :
    pruefeDatenschutzNebenUIG k (some d) e a4 = .keinSchutzwuerdigesInteresse := by
  simp [pruefeDatenschutzNebenUIG, Grundrecht.interesseBesteht, h]

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG, Umkehrschluss): Nicht auf Betroffene rückführbare Daten
    lösen nach § 1 Abs 1 Satz 2 DSG keinen Datenschutzvorbehalt nach § 6 Abs 2 Z 3 UIG aus. -/
theorem nicht_rueckfuehrbare_daten_kein_z3_grund (d : Grundrecht.Datum)
    (h : d.nichtRueckfuehrbar = true) :
    ({ z3PersonenDaten := some d } : Abs2).grundVorhanden = false := by
  simp [Abs2.grundVorhanden, Grundrecht.interesseBesteht, Geschaeftsgeheimnis.schutzwuerdig, h]

/-- Befund (§ 4 Abs 2 UIG gegen § 1 Abs 2 DSG, außerhalb von Emissionen): Betreffen Nicht-Emissions-Kerndaten
    (etwa `KernKategorie.zustandBestandteile` oder `KernKategorie.ressourcenAggregiert`) schutzwürdige
    personenbezogene Daten und greift eine Behörde ohne Zustimmung, ohne lebenswichtiges Interesse und ohne
    ausreichende Eingriffsgrundlage nach Art 8 Abs 2 EMRK ein, meldet `pruefeDatenschutzNebenUIG` ehrlich
    `kerndatenOffenDsgVorbehalt` statt bedingungsloser Freigabe. -/
theorem kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen (k : KernKategorie) (hk : k ≠ .emissionen)
    (d : Grundrecht.Datum) (e : Grundrecht.Eingriff) (a4 : Bool)
    (hd : Grundrecht.interesseBesteht d = true) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = false) (hz : e.zustimmung = false)
    (hg : e.gesetzNachArt8Emrk = false) :
    pruefeDatenschutzNebenUIG (some k) (some d) e a4 = .kerndatenOffenDsgVorbehalt := by
  have hunz := Grundrecht.behoerde_braucht_gesetz d e hd hb hl hz hg
  cases k with
  | emissionen => exact absurd rfl hk
  | zustandBestandteile | laermUndStrahlen | grenzwertUeberschreitung | ressourcenAggregiert =>
      simp [pruefeDatenschutzNebenUIG, hd, hunz]

/-- Befund (Spannung Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG gegen § 1 Abs 2 DSG): Betreffen Informationen über
    Emissionen in die Umwelt (`KernKategorie.emissionen`) schutzwürdige personenbezogene Daten ohne
    Eingriffsgrundlage nach § 1 Abs 2 DSG, weist `pruefeDatenschutzNebenUIG` ausdrücklich die unionsrechtliche
    Spannung `emissionenOffenRlGegenDsg` aus. -/
theorem emissionen_mit_personenbezug_spannung_rl_dsg (d : Grundrecht.Datum) (e : Grundrecht.Eingriff)
    (a4 : Bool) (hd : Grundrecht.interesseBesteht d = true) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = false) (hz : e.zustimmung = false)
    (hg : e.gesetzNachArt8Emrk = false) :
    pruefeDatenschutzNebenUIG (some .emissionen) (some d) e a4 = .emissionenOffenRlGegenDsg := by
  have hunz := Grundrecht.behoerde_braucht_gesetz d e hd hb hl hz hg
  simp [pruefeDatenschutzNebenUIG, hd, hunz]

/-- Definitionssatz (Analogie zu VwGH Ra 2022/10/0193 L02, Ra 2022/10/0104 L01 und Ra 2022/10/0063 L06 zum
    inhaltsgleichen Wr. UIG; entfaltet `pruefeDatenschutzNebenUIG`): Bei Nicht-Kerndaten mit schutzwürdigem
    Personenbezug (z. B. über das Grundbuch rückführbare Grundstücksadressen) greift § 6 Abs 2 Z 3 UIG und
    führt in die Einzelfallabwägung nach § 6 Abs 4 UIG. -/
theorem nicht_kerndaten_personenbezogen_z3_und_abs4 :
    let grundstueck : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := true, allgemeinVerfuegbar := false, nichtRueckfuehrbar := false }
    pruefeDatenschutzNebenUIG none (some grundstueck) Grundrecht.beispielPrivat false = .z3AbwaegungUIG false ∧
    pruefeDatenschutzNebenUIG none (some grundstueck) Grundrecht.beispielPrivat true = .z3AbwaegungUIG true := by
  decide

/-! ## Vertiefung § 5 Abs 3 UIG: Teilmitteilung und Aussonderung (richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346, Ra 2019/05/0078) -/

/-- Trennbarkeit geschützter und nicht geschützter Bestandteile nach § 5 Abs 3 UIG als richtlinienkonforme
    Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG sowie VwGH Ra 2018/07/0346 L01 und Ra 2019/05/0078 L09
    (beide aus Verfahren zum NÖ AuskunftsG 1988). -/
structure Teilbarkeit where
  /-- Trifft die Mitteilungsschranke oder der Ablehnungsgrund nur auf einen Teil der begehrten Informationen zu? -/
  nurTeilBetroffen : Bool := false
  /-- Sind die freien Daten von den geheim zu haltenden Daten von vornherein ohne Beeinträchtigung der
      Vertraulichkeit aussonderbar oder trennbar (VwGH Ra 2018/07/0346 L01)? -/
  vonVornhereinTrennbar : Bool := false
  /-- Wäre eine Trennung nur durch aktives Verändern der vorhandenen Informationen mittels simpler Schwärzungen
      möglich? Nach VwGH Ra 2018/07/0346 L01 und Ra 2019/05/0078 L09 begründet das allein keine
      Herausgabepflicht (Feld wird von `pruefeMitAussonderung` absichtlich nicht als Trennbarkeit gewertet). -/
  nurDurchSchwaerzungTrennbar : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Schrankenprüfung mit Berücksichtigung von Teilmitteilung und Aussonderung (§ 5 Abs 3 UIG als
    richtlinienkonforme Anwendung von Art 4 Abs 4 RL 2003/4/EG). -/
inductive TeilmitteilungErgebnis where
  /-- Alle begehrten Informationen sind vollständig mitzuteilen. -/
  | vollMitteilung
  /-- Nur der nicht geschützte, von vornherein trennbare Teil ist mitzuteilen; der geschützte Teil wird
      ausgesondert (Analogie / richtlinienkonforme Anwendung von Art 4 Abs 4 RL 2003/4/EG,
      VwGH Ra 2018/07/0346 L01). -/
  | teilmitteilung
  /-- Vollständige Ablehnung nach § 6 Abs 1 UIG (ganz betroffen, nicht aussonderbarer Grund Z 2 oder Z 3,
      oder nicht von vornherein trennbar). -/
  | vollAblehnungAbs1
  /-- Vollständige Ablehnung nach § 6 Abs 2 UIG (ganz betroffen oder nicht von vornherein trennbar). -/
  | vollAblehnungAbs2
  deriving DecidableEq, Repr

/-- Art 4 Abs 4 RL 2003/4/EG erfasst bei den Schranken des § 6 Abs 1 nur Z 1 (interne Mitteilungen,
    Art 4 Abs 1 lit e) und Z 4 (unabgeschlossenes Material, Art 4 Abs 1 lit d), nicht jedoch das ganze
    Begehren betreffenden Missbrauch (Z 2) oder ein zu allgemein gebliebenes Begehren (Z 3). -/
def Abs1.aussonderbar (a : Abs1) : Bool :=
  !a.offenbarMissbraeuchlich && !a.zuAllgemein && (a.interneMitteilung || a.unabgeschlossen)

/-- § 5 Abs 3 UIG (richtlinienkonforme Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG und
    VwGH Ra 2018/07/0346 L01 aus einem NÖ-Verfahren): Prüft, ob statt pauschaler Ablehnung eine Teilmitteilung
    der von vornherein trennbaren freien Teile geboten ist. Hinweis: Im `ablehnbarAbs1`-Zweig wird nicht
    gesondert geprüft, ob der abgetrennte Rest einem Ablehnungsgrund nach § 6 Abs 2 UIG unterfällt. -/
def pruefeMitAussonderung (l : SchrankenLage) (t : Teilbarkeit) : TeilmitteilungErgebnis :=
  match pruefeSchranken l with
  | .frei => .vollMitteilung
  | .ablehnbarAbs1 =>
      if t.nurTeilBetroffen && t.vonVornhereinTrennbar && l.abs1.aussonderbar then .teilmitteilung
      else .vollAblehnungAbs1
  | .ablehnbarAbs2 =>
      if t.nurTeilBetroffen && t.vonVornhereinTrennbar then .teilmitteilung
      else .vollAblehnungAbs2

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu § 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG und
    VwGH Ra 2018/07/0346 L01; entfaltet `pruefeMitAussonderung`): Greift ein Ablehnungsgrund nach § 6 Abs 2
    nur für einen Teil und sind die freien Daten von vornherein trennbar, ist statt pauschaler Ablehnung eine
    Teilmitteilung geschuldet. -/
theorem aussonderung_erzwingt_teilmitteilung_abs2 (l : SchrankenLage) (t : Teilbarkeit)
    (h2 : pruefeSchranken l = .ablehnbarAbs2)
    (ht : t.nurTeilBetroffen = true) (hv : t.vonVornhereinTrennbar = true) :
    pruefeMitAussonderung l t = .teilmitteilung := by
  simp [pruefeMitAussonderung, h2, ht, hv]

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu § 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG;
    entfaltet `pruefeMitAussonderung`): Auch bei internen Mitteilungen (§ 6 Abs 1 Z 1) oder unabgeschlossenem
    Material (§ 6 Abs 1 Z 4) ohne Missbrauch oder Unbestimmtheit führt die von vornherein gegebene Trennbarkeit
    zur Teilmitteilung statt zur Vollablehnung. -/
theorem aussonderung_erzwingt_teilmitteilung_z1_z4 (l : SchrankenLage) (t : Teilbarkeit)
    (h1 : pruefeSchranken l = .ablehnbarAbs1)
    (ha : l.abs1.aussonderbar = true)
    (ht : t.nurTeilBetroffen = true) (hv : t.vonVornhereinTrennbar = true) :
    pruefeMitAussonderung l t = .teilmitteilung := by
  simp [pruefeMitAussonderung, h1, ha, ht, hv]

/-- Befund (Art 4 Abs 4 RL 2003/4/EG): Bei offenbarem Missbrauch (§ 6 Abs 1 Z 2) gibt es keine Teilmitteilung
    durch Aussonderung, solange das öffentliche Interesse nach Abs 4 nicht überwiegt. -/
theorem missbrauch_keine_teilmitteilung (l : SchrankenLage) (t : Teilbarkeit)
    (hm : l.abs1.offenbarMissbraeuchlich = true) (h4 : l.oeffentlichesInteresseUeberwiegt = false) :
    pruefeMitAussonderung l t = .vollAblehnungAbs1 := by
  have he : l.abs1.erfuellt = true := by simp [Abs1.erfuellt, hm]
  have hp : pruefeSchranken l = .ablehnbarAbs1 := abs1_gilt_auch_fuer_kerndaten l he h4
  have ha : l.abs1.aussonderbar = false := by simp [Abs1.aussonderbar, hm]
  simp [pruefeMitAussonderung, hp, ha]

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01, Ra 2019/05/0078 L09
    aus NÖ-Verfahren; entfaltet `pruefeMitAussonderung`): Sind geschützte und freie Daten nicht von vornherein
    trennbar, begründet die bloße Möglichkeit aktiver Schwärzungen im Modell keine Pflicht zur Teilmitteilung. -/
theorem schwaerzung_allein_keine_teilmitteilungspflicht (l : SchrankenLage) (t : Teilbarkeit)
    (hv : t.vonVornhereinTrennbar = false) :
    pruefeMitAussonderung l t ≠ .teilmitteilung := by
  unfold pruefeMitAussonderung
  cases pruefeSchranken l <;> simp [hv]

/-- Befund (Konsistenz mit § 4 Abs 2): Kerndaten ohne § 6 Abs 1-Grund bleiben auch mit `pruefeMitAussonderung`
    stets voll mitzuteilen. -/
theorem kerndaten_bleiben_vollmitteilung (k : KernKategorie) (l : SchrankenLage) (t : Teilbarkeit)
    (hk : l.kern = some k) (h1 : l.abs1.erfuellt = false) :
    pruefeMitAussonderung l t = .vollMitteilung := by
  simp [pruefeMitAussonderung, kerndaten_verdraengen_abs2 k l hk h1]

/-- Gegenbeispiele und Nicht-Leerheit: Alle Ausgänge von `pruefeInterneMitteilung`,
    `pruefeDatenschutzNebenUIG` und `pruefeMitAussonderung` werden erreicht. -/
example :
    let geheim : SchrankenLage :=
      { abs2 := { z4Geschaeftsgeheimnis :=
          { geschuetzt := true, rueckschlussMoeglich := true, nichtGeringfuegigerNachteil := true } } }
    let intern : SchrankenLage := { abs1 := { interneMitteilung := true } }
    let behoerdeOhneGesetz : Grundrecht.Eingriff :=
      { eingreifer := .behoerde, lebenswichtigesInteresse := false, zustimmung := false,
        ueberwiegendesInteresseEinesAnderen := true, gesetzNachArt8Emrk := false,
        besondersSchutzwuerdigeDaten := false, wichtigesOeffentlichesInteresseMitGarantien := false,
        gelindestesMittel := true }
    pruefeInterneMitteilung { verliessInterneSphaere := true, einzelfallGeprueft := true }
      = .keinTatbestand ∧
    pruefeInterneMitteilung { einzelfallGeprueft := false, konkreteBeeintraechtigungAbsehbar := true }
      = .ablehnungNichtGetragen ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
                              abwaegungAbs4 := some true } = .mitteilungWegenAbs4 ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
                              verfahrenAbgeschlossen := true, abwaegungAbs4 := some false } = .ablehnbar ∧
    pruefeInterneMitteilung { ausExternerQuelle := true, einzelfallGeprueft := true,
                              konkreteBeeintraechtigungAbsehbar := true, abwaegungAbs4 := none }
      = .offenAbwaegung ∧
    pruefeDatenschutzNebenUIG none none Grundrecht.beispielPrivat false = .keinPersonenbezug ∧
    pruefeDatenschutzNebenUIG (some .zustandBestandteile) (some Grundrecht.beispielDatum)
      Grundrecht.beispielPrivat false = .kerndatenFreiNachDsg ∧
    pruefeDatenschutzNebenUIG (some .zustandBestandteile) (some Grundrecht.beispielDatum)
      behoerdeOhneGesetz false = .kerndatenOffenDsgVorbehalt ∧
    pruefeDatenschutzNebenUIG (some .emissionen) (some Grundrecht.beispielDatum)
      behoerdeOhneGesetz false = .emissionenOffenRlGegenDsg ∧
    pruefeMitAussonderung {} {} = .vollMitteilung ∧
    pruefeMitAussonderung geheim { nurTeilBetroffen := true, vonVornhereinTrennbar := true }
      = .teilmitteilung ∧
    pruefeMitAussonderung geheim { nurTeilBetroffen := true, vonVornhereinTrennbar := false,
                                   nurDurchSchwaerzungTrennbar := true } = .vollAblehnungAbs2 ∧
    pruefeMitAussonderung intern { nurTeilBetroffen := true, vonVornhereinTrennbar := true }
      = .teilmitteilung ∧
    pruefeMitAussonderung intern { nurTeilBetroffen := false } = .vollAblehnungAbs1 := by
  decide

end AustrianLawLean.UIG.Schranken
