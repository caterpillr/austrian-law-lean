import AustrianLawLean.Grundlagen.Wertung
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
  `unklarOhnePraezisierung = Wertung.ja` `praezisierungAuftragen`, nimmt aber bei `zuAllgemein = Wertung.ja`
  und `unklarOhnePraezisierung = Wertung.nein` (bei `oeffentlichesInteresseUeberwiegt = Wertung.nein`) auch
  unmittelbar `ablehnungAbs1` an. Wer `zuAllgemein = Wertung.ja` setzt, behauptet damit, der Auftrag sei
  bereits erteilt und das Begehren trotzdem zu allgemein geblieben (stille Annahme des Aufrufers, nicht geprüft).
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

**Modell:** folgt der VwGH-Linie in `pruefeMitAussonderung` (als richtlinienkonforme Anwendung / Analogie bei § 5 Abs 3 UIG): Nur bei `vonVornhereinTrennbar = Wertung.ja` (und `nurTeilBetroffen = Wertung.ja` sowie aussonderbarem Tatbestand: § 6 Abs 1 Z 1, Z 4 oder § 6 Abs 2) entsteht `TeilmitteilungErgebnis.teilmitteilung`; bloße Schwärzbarkeit (`nurDurchSchwaerzungTrennbar = Wertung.ja`, `vonVornhereinTrennbar = Wertung.nein`) löst im Modell keine Teilmitteilungspflicht aus (`schwaerzung_allein_keine_teilmitteilungspflicht`), und offene Trennbarkeit führt ehrlich zu `TeilmitteilungErgebnis.offenTeilmitteilung`.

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

**Annahmen:** (1) Ob ein Ablehnungsgrund nach Abs 1 oder Abs 2 Z 1, 2, 4, 5, 6, 7 negative Auswirkungen
hat und wie die Interessenabwägung des Abs 4 im Einzelfall ausgeht, sind Wertungsparameter
(`Grundlagen.Wertung.Wertung`, siehe Abschnitt „Wertungen“). (2) `pruefeSchranken`
betrachtet die ungeteilte Information; die Aussonderung abtrennbarer Teile modelliert `pruefeMitAussonderung`
als richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01 (Betroffenheit nur eines Teils und
von vornherein gegebene Trennbarkeit als `Wertung`). (3) Die Äußerungsfrist des § 7 Abs 1 wird als 14 Tage
gelesen (siehe oben, Lesart). (4) Bei `pruefeDatenschutzNebenUIG` wird bei Kerndaten (`kern = KernDatenLage.kern _`) neben
§ 6 Abs 2 Z 3 UIG die Eingriffsrechtfertigung nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile`) herangezogen;
bei Nicht-Kerndaten entscheidet allein das schutzwürdige Interesse (`DSG.Grundrecht.interesseBesteht`) samt
Abwägung nach Abs 4 (`abs4Ueberwiegt` als `Wertung`); ist der Personenbezug (`PersonenDatenLage.offen`),
das schutzwürdige Interesse (`DSG.Grundrecht.interesseBesteht d = .offen`), bei schutzwürdigem Personenbezug
die Kerndatenlage (`KernDatenLage.offen`) oder bei Kerndaten die DSG-Eingriffsprüfung
(`DSG.Grundrecht.beurteile d eingriff = .offen`) offen, meldet die Funktion
`DatenschutzErgebnis.offenDatenschutz`; Detailfragen der Art 6 und 86 DSGVO sind nicht eigens formalisiert.

## Wertungen (AP 177)

Sämtliche unbestimmten Rechtsbegriffe, Beurteilungen und Abwägungen dieses Moduls sind als
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) bzw. als dreiwertige Lagetypen mit Voreinstellung `offen`
ohne stille Vorentscheidung modelliert: alle fünf Felder von `Abs1`, alle vier Felder von `Geschaeftsgeheimnis`,
die Wertungsfelder von `Abs2` (`z1SicherheitVerteidigung`, `z2Umweltschutz`, `z5GeistigesEigentum`,
`z6VertraulicheBeratung`, `z7Gerichtsverfahren`, `nurZpoUnerlangbar`) sowie `PersonenDatenLage` für
`z3PersonenDaten` (Voreinstellung `PersonenDatenLage.offen`; die Wertungsfelder in `DSG.Grundrecht.Datum`
und `DSG.Grundrecht.Eingriff` sind seit AP 177 Teil 6 ebenfalls `Wertung` mit Voreinstellung `offen`), `KernDatenLage`
für `SchrankenLage.kern` (Voreinstellung `KernDatenLage.offen`),
`SchrankenLage.oeffentlichesInteresseUeberwiegt`, `InterneMitteilungPruefung.haetteBereitgestelltWerdenMuessen`,
`InterneMitteilungPruefung.konkreteBeeintraechtigungAbsehbar` und `abwaegungAbs4`, der Parameter
`geheimnisMoeglich` in `betroffenenBeteiligung`, die Parameter `kern` (`KernDatenLage`), `datum`
(`PersonenDatenLage`) und `abs4Ueberwiegt` in `pruefeDatenschutzNebenUIG`
sowie alle drei Felder von `Teilbarkeit` (`nurTeilBetroffen`, `vonVornhereinTrennbar`,
`nurDurchSchwaerzungTrennbar`). `Abs1.erfuellt`, `Geschaeftsgeheimnis.schutzwuerdig`, `Abs2.grundVorhanden` und
`Abs1.aussonderbar` verknüpfen diese Wertungen nach Kleene. Die Ergebnistypen tragen eigene Offen-Ausgänge
(`SchrankenErgebnis.offenSchranken`, `InterneMitteilungErgebnis.offenTatbestand`,
`InterneMitteilungErgebnis.offenBeeintraechtigung`, `InterneMitteilungErgebnis.offenAbwaegung`,
`DatenschutzErgebnis.z3AbwaegungUIG` mit `Wertung`, `DatenschutzErgebnis.offenDatenschutz`,
`TeilmitteilungErgebnis.offenTeilmitteilung`) und kollabieren
bei offenen Wertungen niemals still zu einer Freigabe oder Ablehnung. Monotonie und Bestimmtheit sind bewiesen
(`pruefeSchranken_mono`, `pruefeSchranken_bestimmt_bleibt`, `pruefeInterneMitteilung_bestimmt_bleibt`,
`pruefeMitAussonderung_mono`, `pruefeMitAussonderung_bestimmt_bleibt`).

Bewusst als `Bool` verbleiben reine Sachverhalts- und Verfahrensfragen: die Tatsachen- und Verfahrensfelder in
`InterneMitteilungPruefung` (`verliessInterneSphaere`, `vorEingangOeffentlich`, `ausExternerQuelle`,
`einzelfallGeprueft`, `verfahrenAbgeschlossen`) sowie `mitgeteiltTrotzWiderspruch` in `betroffenenBeteiligung`.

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

open AustrianLawLean.Grundlagen.Wertung (Wertung)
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

/-- Mitteilungsschranken des § 6 Abs 1 Z 1 bis 4 UIG (gelten für alle Umweltinformationen).
    Sämtliche Felder sind Wertungs- bzw. Beurteilungsfragen (`Wertung`, Voreinstellung `Wertung.offen`). -/
structure Abs1 where
  /-- § 6 Abs 1 Z 1: Interne Mitteilungen (Wertung, Voreinstellung `Wertung.offen`). -/
  interneMitteilung : Wertung := .offen
  /-- § 6 Abs 1 Z 2: Offenbar missbräuchlich (Wertung, Voreinstellung `Wertung.offen`; VwGH Ro 2023/02/0016:
      wirtschaftliche Ziele oder erfolglose Akteneinsicht allein genügen nicht; VwGH Ra 2022/04/0089 L09 —
      Stammrechtssatz aus 2014/02/0006 zum AuskunftspflichtG, im RIS bei § 6 Abs 1 Z 2 UIG verzeichnet:
      Tatsachen, die dem Auskunftswerber ohnehin aus eigener Wahrnehmung bekannt sind, sind als missbräuchlich
      anzusehen). -/
  offenbarMissbraeuchlich : Wertung := .offen
  /-- § 6 Abs 1 Z 3: Zu allgemein geblieben (nach Präzisierungsauftrag nach § 5 Abs 1, VwGH 2010/03/0035;
      Wertung, Voreinstellung `Wertung.offen`). -/
  zuAllgemein : Wertung := .offen
  /-- § 6 Abs 1 Z 4: Material in Vervollständigung, unabgeschlossene Schriftstücke, unaufbereitete
      Daten (VwGH 2006/07/0083 X03, zu § 6 Abs 1 Z 4 UIG 1993: maßgebend ist ausschließlich, ob das Dokument
      fertig ist; fertige Dokumente fallen nicht unter Z 4; Wertung, Voreinstellung `Wertung.offen`). -/
  unabgeschlossen : Wertung := .offen
  /-- Zum Test der Rechtsprechung (VwGH Ro 2023/02/0016): Bloße Angabe wirtschaftlicher Ziele oder
      erfolgloser anderer Akteneinsicht; für sich kein Ablehnungsgrund (Wertung, Voreinstellung `Wertung.offen`).
      Das Feld hat im Modell absichtlich keine Wirkung (`Abs1.erfuellt` liest es nicht). -/
  nurWirtschaftlicheZieleOderAkteneinsicht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausdrückliche Annahme, dass keiner der vier Tatbestände des § 6 Abs 1 Z 1 bis 4 UIG erfüllt ist
    (keine Voreinstellung; Aufrufer nennen die Annahme im Docstring). -/
def Abs1.keine : Abs1 :=
  { interneMitteilung := .nein, offenbarMissbraeuchlich := .nein,
    zuAllgemein := .nein, unabgeschlossen := .nein }

/-- Informationsordnung auf `Abs1`: verfeinert alle fünf Wertungen komponentenweise. -/
def Abs1.Verfeinert (a a' : Abs1) : Prop :=
  Wertung.Verfeinert a.interneMitteilung a'.interneMitteilung ∧
  Wertung.Verfeinert a.offenbarMissbraeuchlich a'.offenbarMissbraeuchlich ∧
  Wertung.Verfeinert a.zuAllgemein a'.zuAllgemein ∧
  Wertung.Verfeinert a.unabgeschlossen a'.unabgeschlossen ∧
  Wertung.Verfeinert a.nurWirtschaftlicheZieleOderAkteneinsicht a'.nurWirtschaftlicheZieleOderAkteneinsicht

/-- Ist ein Tatbestand des § 6 Abs 1 erfüllt (`Wertung`, Kleene-„oder“ der Z 1 bis 4)? Ein `Wertung.ja` genügt
    auch bei offenen übrigen Ziffern; `Wertung.nein` erfordert, dass alle vier Ziffern verneint sind. -/
def Abs1.erfuellt (a : Abs1) : Wertung :=
  Wertung.oder (Wertung.oder a.interneMitteilung a.offenbarMissbraeuchlich)
    (Wertung.oder a.zuAllgemein a.unabgeschlossen)

/-- **Satz (Monotonie von `Abs1.erfuellt`).** -/
theorem abs1_erfuellt_mono {a a' : Abs1} (h : a.Verfeinert a') :
    Wertung.Verfeinert a.erfuellt a'.erfuellt := by
  rcases h with ⟨h1, h2, h3, h4, _⟩
  exact Wertung.oder_mono (Wertung.oder_mono h1 h2) (Wertung.oder_mono h3 h4)

/-- Voraussetzungen für ein schutzwürdiges Geschäfts- und Betriebsgeheimnis nach § 6 Abs 2 Z 4 iVm
    Abs 3 UIG. Alle vier Felder sind Wertungen (`Wertung`, Voreinstellung `Wertung.offen`). -/
structure Geschaeftsgeheimnis where
  /-- § 6 Abs 2 Z 4: Durch innerstaatliches oder Unionsrecht geschütztes Geheimnis berührt
      (Wertung, Voreinstellung `Wertung.offen`). -/
  geschuetzt : Wertung := .offen
  /-- § 6 Abs 3 Satz 1: Unmittelbare oder mittelbare Offenlegung durch Rückschlüsse möglich
      (Wertung, Voreinstellung `Wertung.offen`). -/
  rueckschlussMoeglich : Wertung := .offen
  /-- § 6 Abs 3 Satz 1: Mehr als bloß geringfügiger wirtschaftlicher Nachteil droht
      (Wertung, Voreinstellung `Wertung.offen`). -/
  nichtGeringfuegigerNachteil : Wertung := .offen
  /-- § 6 Abs 3 Satz 2: Der Nachteil beruht bloß auf Ansehensminderung wegen Bekanntwerdens
      umweltbelastender Tätigkeiten (dann kein schutzwürdiges Interesse; Wertung, Voreinstellung
      `Wertung.offen`). -/
  blossAnsehensminderung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausdrückliche Annahme, dass kein geschütztes Geschäfts- oder Betriebsgeheimnis berührt ist
    (`geschuetzt := Wertung.nein`, womit `Geschaeftsgeheimnis.schutzwuerdig` bereits `Wertung.nein` ist). -/
def Geschaeftsgeheimnis.keines : Geschaeftsgeheimnis :=
  { geschuetzt := .nein }

/-- Informationsordnung auf `Geschaeftsgeheimnis`: verfeinert alle vier Wertungen komponentenweise. -/
def Geschaeftsgeheimnis.Verfeinert (g g' : Geschaeftsgeheimnis) : Prop :=
  Wertung.Verfeinert g.geschuetzt g'.geschuetzt ∧
  Wertung.Verfeinert g.rueckschlussMoeglich g'.rueckschlussMoeglich ∧
  Wertung.Verfeinert g.nichtGeringfuegigerNachteil g'.nichtGeringfuegigerNachteil ∧
  Wertung.Verfeinert g.blossAnsehensminderung g'.blossAnsehensminderung

/-- § 6 Abs 2 Z 4 iVm Abs 3 UIG: Schutzwürdiges Geschäfts- oder Betriebsgeheimnis (`Wertung`, Kleene-„und“).
    Bereits ein `Wertung.nein` bei den positiven Merkmalen oder `blossAnsehensminderung = Wertung.ja` ergibt
    `Wertung.nein`; `Wertung.ja` verlangt die ausdrückliche Entscheidung aller vier Merkmale. -/
def Geschaeftsgeheimnis.schutzwuerdig (g : Geschaeftsgeheimnis) : Wertung :=
  Wertung.und (Wertung.und g.geschuetzt g.rueckschlussMoeglich)
    (Wertung.und g.nichtGeringfuegigerNachteil (Wertung.nicht g.blossAnsehensminderung))

/-- **Satz (Monotonie von `Geschaeftsgeheimnis.schutzwuerdig`).** -/
theorem geschaeftsgeheimnis_schutzwuerdig_mono {g g' : Geschaeftsgeheimnis} (h : g.Verfeinert g') :
    Wertung.Verfeinert g.schutzwuerdig g'.schutzwuerdig := by
  rcases h with ⟨h1, h2, h3, h4⟩
  exact Wertung.und_mono (Wertung.und_mono h1 h2) (Wertung.und_mono h3 (Wertung.nicht_mono h4))

/-- Einordnung personenbezogener Daten für § 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 DSG.
    Ohne Angabe bleibt die Datenschutzprüfung `offen` (keine stille Annahme, dass keine personenbezogenen
    Daten betroffen seien). -/
inductive PersonenDatenLage where
  /-- Noch nicht geprüft, ob schutzwürdige personenbezogene Daten betroffen sind. -/
  | offen
  /-- Ausdrücklich keine personenbezogenen Daten betroffen (§ 6 Abs 2 Z 3 greift nicht). -/
  | keine
  /-- Personenbezogene Daten betroffen; ob ein schutzwürdiges Geheimhaltungsinteresse besteht, prüft
      `DSG.Grundrecht.interesseBesteht`. -/
  | betroffen (datum : Grundrecht.Datum)
  deriving DecidableEq, Repr

/-- Informationsordnung auf `PersonenDatenLage`: `offen` wird durch jede konkrete Feststellung verfeinert,
    und `betroffen d` durch jede Verfeinerung von `d : Grundrecht.Datum`. -/
def PersonenDatenLage.Verfeinert (p p' : PersonenDatenLage) : Prop :=
  p = .offen ∨ p = p' ∨ ∃ d d', p = .betroffen d ∧ p' = .betroffen d' ∧ d.Verfeinert d'

/-- Wertung für § 6 Abs 2 Z 3 UIG aus `PersonenDatenLage`. -/
def PersonenDatenLage.grundVorhanden : PersonenDatenLage → Wertung
  | .offen => .offen
  | .keine => .nein
  | .betroffen d => Grundrecht.interesseBesteht d

/-- **Satz (Monotonie von `PersonenDatenLage.grundVorhanden`).** -/
theorem personenDatenLage_grundVorhanden_mono {p p' : PersonenDatenLage} (h : p.Verfeinert p') :
    Wertung.Verfeinert p.grundVorhanden p'.grundVorhanden := by
  rcases h with h | h | ⟨d, d', hp, hp', hd⟩
  · subst h; exact Wertung.offen_verfeinert _
  · subst h; exact Wertung.verfeinert_refl _
  · subst hp; subst hp'; exact Grundrecht.interesseBesteht_monoton hd

/-- § 6 Abs 2 Z 1 bis 7 UIG (gelten nur außerhalb von § 4 Abs 2).
    Alle Ablehnungsgründe sind Wertungen (`Wertung`, `PersonenDatenLage`, `Geschaeftsgeheimnis`) mit
    Voreinstellung `offen`. -/
structure Abs2 where
  /-- § 6 Abs 2 Z 1: Negative Auswirkungen auf internationale Beziehungen, öffentliche Sicherheit oder
      umfassende Landesverteidigung (Wertung, Voreinstellung `Wertung.offen`). -/
  z1SicherheitVerteidigung : Wertung := .offen
  /-- § 6 Abs 2 Z 2: Negative Auswirkungen auf den Schutz betroffener Umweltbereiche
      (Wertung, Voreinstellung `Wertung.offen`). -/
  z2Umweltschutz : Wertung := .offen
  /-- § 6 Abs 2 Z 3 iVm § 1 DSG: Vertraulichkeit personenbezogener Daten
      (Voreinstellung `PersonenDatenLage.offen`). -/
  z3PersonenDaten : PersonenDatenLage := .offen
  /-- § 6 Abs 2 Z 4 iVm Abs 3: Geschäfts- oder Betriebsgeheimnisse (alle Teilwertungen `Wertung.offen`). -/
  z4Geschaeftsgeheimnis : Geschaeftsgeheimnis := {}
  /-- § 6 Abs 2 Z 5: Rechte an geistigem Eigentum (Wertung, Voreinstellung `Wertung.offen`). -/
  z5GeistigesEigentum : Wertung := .offen
  /-- § 6 Abs 2 Z 6: Gesetzlich vorgesehene Vertraulichkeit der Beratungen
      (Wertung, Voreinstellung `Wertung.offen`). -/
  z6VertraulicheBeratung : Wertung := .offen
  /-- § 6 Abs 2 Z 7: Negative Auswirkungen auf laufende Gerichtsverfahren, faires Verfahren oder
      strafrechtliche bzw. disziplinarrechtliche Untersuchungen (Wertung, Voreinstellung `Wertung.offen`). -/
  z7Gerichtsverfahren : Wertung := .offen
  /-- Zum Test der Rechtsprechung (VwGH Ra 2023/03/0110 L08): Nur im Zivilprozess nach §§ 303 ff ZPO
      nicht erlangbar; begründet für sich keinen Z-7-Grund (Wertung, Voreinstellung `Wertung.offen`). Das Feld
      hat im Modell absichtlich keine Wirkung (`Abs2.grundVorhanden` liest es nicht). -/
  nurZpoUnerlangbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ausdrückliche Annahme, dass keiner der Ablehnungsgründe nach § 6 Abs 2 Z 1 bis 7 UIG vorliegt
    (keine Voreinstellung; Aufrufer nennen die Annahme im Docstring). -/
def Abs2.keine : Abs2 :=
  { z1SicherheitVerteidigung := .nein, z2Umweltschutz := .nein,
    z3PersonenDaten := .keine, z4Geschaeftsgeheimnis := .keines,
    z5GeistigesEigentum := .nein, z6VertraulicheBeratung := .nein,
    z7Gerichtsverfahren := .nein }

/-- Informationsordnung auf `Abs2`: verfeinert alle enthaltenen Wertungen komponentenweise. -/
def Abs2.Verfeinert (b b' : Abs2) : Prop :=
  Wertung.Verfeinert b.z1SicherheitVerteidigung b'.z1SicherheitVerteidigung ∧
  Wertung.Verfeinert b.z2Umweltschutz b'.z2Umweltschutz ∧
  b.z3PersonenDaten.Verfeinert b'.z3PersonenDaten ∧
  b.z4Geschaeftsgeheimnis.Verfeinert b'.z4Geschaeftsgeheimnis ∧
  Wertung.Verfeinert b.z5GeistigesEigentum b'.z5GeistigesEigentum ∧
  Wertung.Verfeinert b.z6VertraulicheBeratung b'.z6VertraulicheBeratung ∧
  Wertung.Verfeinert b.z7Gerichtsverfahren b'.z7Gerichtsverfahren ∧
  Wertung.Verfeinert b.nurZpoUnerlangbar b'.nurZpoUnerlangbar

/-- § 6 Abs 2 UIG (ohne § 4 Abs 2-Vorrang und ohne Abs-4-Abwägung): Liegt ein einschlägiger
    Ablehnungsgrund vor (`Wertung`, Kleene-„oder“ der Z 1 bis 7)? -/
def Abs2.grundVorhanden (b : Abs2) : Wertung :=
  Wertung.oder
    (Wertung.oder b.z1SicherheitVerteidigung b.z2Umweltschutz)
    (Wertung.oder
      (Wertung.oder b.z3PersonenDaten.grundVorhanden b.z4Geschaeftsgeheimnis.schutzwuerdig)
      (Wertung.oder b.z5GeistigesEigentum (Wertung.oder b.z6VertraulicheBeratung b.z7Gerichtsverfahren)))

/-- **Satz (Monotonie von `Abs2.grundVorhanden`).** -/
theorem abs2_grundVorhanden_mono {b b' : Abs2} (h : b.Verfeinert b') :
    Wertung.Verfeinert b.grundVorhanden b'.grundVorhanden := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, _⟩
  exact Wertung.oder_mono (Wertung.oder_mono h1 h2)
    (Wertung.oder_mono (Wertung.oder_mono (personenDatenLage_grundVorhanden_mono h3)
      (geschaeftsgeheimnis_schutzwuerdig_mono h4))
      (Wertung.oder_mono h5 (Wertung.oder_mono h6 h7)))

/-- Einordnung, ob Umweltinformationen unter die fünf Kerngruppen des § 4 Abs 2 Z 1 bis 5 UIG fallen.
    Ohne Angabe bleibt die Kerndateneinordnung `offen` (keine stille Voreinstellung „keine Kerndaten“, da
    Kerndaten nach § 6 Abs 2 UIG alle Abs-2-Ablehnungsgründe verdrängen). -/
inductive KernDatenLage where
  /-- Noch nicht geprüft, ob eine Kerngruppe nach § 4 Abs 2 Z 1 bis 5 UIG vorliegt. -/
  | offen
  /-- Ausdrücklich keine Kerndaten nach § 4 Abs 2 UIG (§ 6 Abs 2 ist anwendbar). -/
  | keine
  /-- Kerndaten der genannten Kategorie nach § 4 Abs 2 UIG (§ 6 Abs 2 greift nicht, VwGH Ra 2023/03/0110 L06). -/
  | kern (k : KernKategorie)
  deriving DecidableEq, Repr

/-- Informationsordnung auf `KernDatenLage`: `offen` wird durch jede konkrete Feststellung verfeinert. -/
def KernDatenLage.Verfeinert (k k' : KernDatenLage) : Prop :=
  k = .offen ∨ k = k'

/-- Gesamte Schrankenlage nach §§ 4 Abs 2 und 6 UIG. -/
structure SchrankenLage where
  /-- Liegen Informationen nach § 4 Abs 2 Z 1 bis 5 UIG vor (Voreinstellung `KernDatenLage.offen`, damit
      ohne ausdrückliche Feststellung `KernDatenLage.keine` keine stille Ablehnung nach § 6 Abs 2 erfolgt)? -/
  kern : KernDatenLage := .offen
  /-- Mitteilungsschranken nach § 6 Abs 1 (Voreinstellung: alle Wertungen `Wertung.offen`). -/
  abs1 : Abs1 := {}
  /-- Ablehnungsgründe nach § 6 Abs 2 (Voreinstellung: alle Wertungen `Wertung.offen`). -/
  abs2 : Abs2 := {}
  /-- § 6 Abs 4: Überwiegt im Einzelfall das öffentliche Interesse an der Bekanntgabe (etwa
      Gesundheitsschutz, Schutz vor schwerwiegenden Umweltbelastungen) das Verweigerungsinteresse
      (Abwägung als `Wertung`, Voreinstellung `Wertung.offen`)? -/
  oeffentlichesInteresseUeberwiegt : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `SchrankenLage`: verfeinert Kerndatenlage und alle Wertungen komponentenweise. -/
def SchrankenLage.Verfeinert (l l' : SchrankenLage) : Prop :=
  l.kern.Verfeinert l'.kern ∧
  l.abs1.Verfeinert l'.abs1 ∧
  l.abs2.Verfeinert l'.abs2 ∧
  Wertung.Verfeinert l.oeffentlichesInteresseUeberwiegt l'.oeffentlichesInteresseUeberwiegt

/-- Ergebnis der Schrankenprüfung nach §§ 4 Abs 2, 6 UIG. -/
inductive SchrankenErgebnis where
  /-- Information ist mitzuteilen (kein anwendbarer Grund oder durch § 4 Abs 2 bzw. § 6 Abs 4
      überwunden). -/
  | frei
  /-- Mitteilung darf nach § 6 Abs 1 unterbleiben (bei verneintem überwiegendem öffentlichem Interesse). -/
  | ablehnbarAbs1
  /-- Mitteilung darf nach § 6 Abs 2 unterbleiben (nur bei Nicht-Kerndaten und verneintem überwiegendem
      öffentlichem Interesse). -/
  | ablehnbarAbs2
  /-- Mindestens eine für das Ergebnis maßgebliche Wertung (§ 4 Abs 2, § 6 Abs 1, § 6 Abs 2 oder Abwägung nach
      Abs 4) ist offen (`Wertung.offen` bzw. `KernDatenLage.offen`): weder Freigabe noch Ablehnung steht fest. -/
  | offenSchranken
  deriving DecidableEq, Repr

/-- Informationsordnung auf `SchrankenErgebnis`: `offenSchranken` wird durch jedes Ergebnis verfeinert. -/
def SchrankenErgebnis.Verfeinert (a b : SchrankenErgebnis) : Prop :=
  a = .offenSchranken ∨ a = b

/-- §§ 4 Abs 2, 6 UIG: Prüfung von Schranken und Abwägung (§ 6 Abs 4) nach Kleene-Logik.
    Überwiegt das öffentliche Interesse (`Wertung.ja`), ist die Information stets `frei`.
    Bei Informationen nach § 4 Abs 2 (`KernDatenLage.kern _`) bleiben alle Gründe des § 6 Abs 2 außer Betracht
    (VwGH Ra 2023/03/0110 L06), sodass bei `abs1.erfuellt = Wertung.nein` stets `frei` feststeht (auch bei
    offener Abwägung nach Abs 4). Bleibt die Kerndateneinordnung offen (`KernDatenLage.offen`), während ein
    Abs-2-Grund vorliegt (`Wertung.ja`) oder offen ist, liefert die Funktion ehrlich `offenSchranken` statt
    still nach Abs 2 abzulehnen. Hinweis: Der ungelöste verfassungs- und unionsrechtliche Datenschutzvorbehalt
    bei Kerndaten mit Personenbezug (Spannung zwischen Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG und § 1 Abs 2 DSG
    / DSGVO) wird nicht von `pruefeSchranken`, sondern gesondert von `pruefeDatenschutzNebenUIG` ausgewiesen. -/
def pruefeSchranken (l : SchrankenLage) : SchrankenErgebnis :=
  match l.oeffentlichesInteresseUeberwiegt with
  | .ja => .frei
  | .nein =>
      match l.abs1.erfuellt with
      | .ja => .ablehnbarAbs1
      | .offen => .offenSchranken
      | .nein =>
          match l.kern with
          | .kern _ => .frei
          | .keine =>
              match l.abs2.grundVorhanden with
              | .ja => .ablehnbarAbs2
              | .nein => .frei
              | .offen => .offenSchranken
          | .offen =>
              match l.abs2.grundVorhanden with
              | .nein => .frei
              | .ja | .offen => .offenSchranken
  | .offen =>
      match l.abs1.erfuellt with
      | .nein =>
          match l.kern with
          | .kern _ => .frei
          | .keine | .offen =>
              match l.abs2.grundVorhanden with
              | .nein => .frei
              | .ja | .offen => .offenSchranken
      | .ja | .offen => .offenSchranken

/-- **Satz (Monotonie von `pruefeSchranken`):** Verfeinert `l'` die Schrankenlage `l`, verfeinert sich das
    Ergebnis von `pruefeSchranken`. -/
theorem pruefeSchranken_mono {l l' : SchrankenLage} (h : l.Verfeinert l') :
    SchrankenErgebnis.Verfeinert (pruefeSchranken l) (pruefeSchranken l') := by
  rcases h with ⟨hk, h1, h2, h4⟩
  have he1 := abs1_erfuellt_mono h1
  have he2 := abs2_grundVorhanden_mono h2
  unfold pruefeSchranken
  cases ha4 : l.oeffentlichesInteresseUeberwiegt with
  | ja =>
      have ha4' : l'.oeffentlichesInteresseUeberwiegt = .ja :=
        (Wertung.gleich_wenn_bestimmt h4 (by simp [ha4])).symm.trans ha4
      simp [ha4', SchrankenErgebnis.Verfeinert]
  | nein =>
      have ha4' : l'.oeffentlichesInteresseUeberwiegt = .nein :=
        (Wertung.gleich_wenn_bestimmt h4 (by simp [ha4])).symm.trans ha4
      simp only [ha4']
      cases hb1 : l.abs1.erfuellt with
      | offen => exact Or.inl rfl
      | ja =>
          have hb1' : l'.abs1.erfuellt = .ja :=
            (Wertung.gleich_wenn_bestimmt he1 (by simp [hb1])).symm.trans hb1
          simp [hb1', SchrankenErgebnis.Verfeinert]
      | nein =>
          have hb1' : l'.abs1.erfuellt = .nein :=
            (Wertung.gleich_wenn_bestimmt he1 (by simp [hb1])).symm.trans hb1
          simp only [hb1']
          cases hkl : l.kern with
          | kern k =>
              have hkl' : l'.kern = .kern k := by
                cases hk with
                | inl ho => simp [hkl] at ho
                | inr heq => rw [← heq, hkl]
              simp [hkl', SchrankenErgebnis.Verfeinert]
          | keine =>
              have hkl' : l'.kern = .keine := by
                cases hk with
                | inl ho => simp [hkl] at ho
                | inr heq => rw [← heq, hkl]
              simp only [hkl']
              cases hb2 : l.abs2.grundVorhanden with
              | offen => exact Or.inl rfl
              | ja =>
                  have hb2' : l'.abs2.grundVorhanden = .ja :=
                    (Wertung.gleich_wenn_bestimmt he2 (by simp [hb2])).symm.trans hb2
                  simp [hb2', SchrankenErgebnis.Verfeinert]
              | nein =>
                  have hb2' : l'.abs2.grundVorhanden = .nein :=
                    (Wertung.gleich_wenn_bestimmt he2 (by simp [hb2])).symm.trans hb2
                  simp [hb2', SchrankenErgebnis.Verfeinert]
          | offen =>
              cases hb2 : l.abs2.grundVorhanden with
              | ja | offen => exact Or.inl rfl
              | nein =>
                  have hb2' : l'.abs2.grundVorhanden = .nein :=
                    (Wertung.gleich_wenn_bestimmt he2 (by simp [hb2])).symm.trans hb2
                  cases l'.kern <;> simp [hb2', SchrankenErgebnis.Verfeinert]
  | offen =>
      cases hb1 : l.abs1.erfuellt with
      | ja | offen => exact Or.inl rfl
      | nein =>
          have hb1' : l'.abs1.erfuellt = .nein :=
            (Wertung.gleich_wenn_bestimmt he1 (by simp [hb1])).symm.trans hb1
          cases hkl : l.kern with
          | kern k =>
              have hkl' : l'.kern = .kern k := by
                cases hk with
                | inl ho => simp [hkl] at ho
                | inr heq => rw [← heq, hkl]
              cases l'.oeffentlichesInteresseUeberwiegt <;>
                simp [hb1', hkl', SchrankenErgebnis.Verfeinert]
          | keine | offen =>
              cases hb2 : l.abs2.grundVorhanden with
              | ja | offen => exact Or.inl rfl
              | nein =>
                  have hb2' : l'.abs2.grundVorhanden = .nein :=
                    (Wertung.gleich_wenn_bestimmt he2 (by simp [hb2])).symm.trans hb2
                  cases l'.oeffentlichesInteresseUeberwiegt <;> cases l'.kern <;>
                    simp [hb1', hb2', SchrankenErgebnis.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `pruefeSchranken`):** Steht `pruefeSchranken l` bereits fest
    (nicht `offenSchranken`), bleibt das Ergebnis bei jeder Verfeinerung offener Wertungen identisch. -/
theorem pruefeSchranken_bestimmt_bleibt {l l' : SchrankenLage} (h : l.Verfeinert l')
    (hb : pruefeSchranken l ≠ .offenSchranken) :
    pruefeSchranken l' = pruefeSchranken l := by
  cases pruefeSchranken_mono h with
  | inl ho => exact absurd ho hb
  | inr heq => exact heq.symm

/-- Befund (VwGH Ra 2023/03/0110 L06): Informationen nach § 4 Abs 2 (z. B. Grenzwertüberschreitungen
    oder Emissionen) sind trotz Geschäftsgeheimnis, Datenschutz, geistigem Eigentum oder laufendem
    Gerichtsverfahren `frei` (auch bei offener Abwägung nach § 6 Abs 4), sofern kein § 6 Abs 1-Grund
    eingreift (`l.abs1.erfuellt = Wertung.nein`). -/
theorem kerndaten_verdraengen_abs2 (k : KernKategorie) (l : SchrankenLage)
    (hk : l.kern = .kern k) (h1 : l.abs1.erfuellt = .nein) :
    pruefeSchranken l = .frei := by
  unfold pruefeSchranken
  cases l.oeffentlichesInteresseUeberwiegt <;> simp [h1, hk]

/-- Befund (VwGH Ra 2023/03/0110 L06): Die Gründe des § 6 Abs 1 (z. B. interne Mitteilung oder
    offenbarer Missbrauch) gelten dagegen auch für § 4 Abs 2-Kerndaten, solange kein überwiegendes
    öffentliches Interesse (§ 6 Abs 4) vorliegt (`oeffentlichesInteresseUeberwiegt = Wertung.nein`). -/
theorem abs1_gilt_auch_fuer_kerndaten (l : SchrankenLage)
    (h1 : l.abs1.erfuellt = .ja) (h4 : l.oeffentlichesInteresseUeberwiegt = .nein) :
    pruefeSchranken l = .ablehnbarAbs1 := by
  simp [pruefeSchranken, h1, h4]

/-- Befund (§ 6 Abs 3 Satz 2): Beruht der wirtschaftliche Nachteil bloß auf einer Minderung des
    Ansehens wegen umweltbelastender Tätigkeiten (`blossAnsehensminderung = Wertung.ja`), besteht
    unabhängig von den übrigen Merkmalen kein schutzwürdiges Betriebsgeheimnis (`Wertung.nein`). -/
theorem ansehensminderung_kein_geheimnis (g : Geschaeftsgeheimnis)
    (h : g.blossAnsehensminderung = .ja) :
    g.schutzwuerdig = .nein := by
  unfold Geschaeftsgeheimnis.schutzwuerdig
  rw [h]
  cases g.geschuetzt <;> cases g.rueckschlussMoeglich <;> cases g.nichtGeringfuegigerNachteil <;> rfl

/-- Befund (VwGH Ro 2023/02/0016), Definitionssatz: Wirtschaftliche Ziele oder fehlgeschlagene Akteneinsicht
    allein ändern `Abs1.erfuellt` nie und schaffen bei verneinten Z 1 bis 4 (`Abs1.keine`) keinen
    Missbrauchsgrund (`Wertung.nein`). Der Satz zeigt, dass `Abs1.erfuellt` das Feld nicht liest. -/
theorem wirtschaftliche_ziele_allein_nicht_missbraeuchlich :
    (∀ (a : Abs1) (w : Wertung),
      ({ a with nurWirtschaftlicheZieleOderAkteneinsicht := w } : Abs1).erfuellt = a.erfuellt) ∧
    ({ Abs1.keine with nurWirtschaftlicheZieleOderAkteneinsicht := .ja } : Abs1).erfuellt = .nein :=
  ⟨fun _ _ => rfl, by decide⟩

/-- Befund (VwGH Ra 2023/03/0110 L08), Definitionssatz: Allein die Unerlangbarkeit im Zivilprozess nach
    §§ 303 ff ZPO ändert `Abs2.grundVorhanden` nie und begründet bei verneinten Z 1 bis 7 (`Abs2.keine`)
    keinen Ablehnungsgrund (`Wertung.nein`). Der Satz zeigt, dass `Abs2.grundVorhanden` das Feld nicht liest. -/
theorem zpo_unerlangbarkeit_allein_kein_z7_grund :
    (∀ (b : Abs2) (w : Wertung),
      ({ b with nurZpoUnerlangbar := w } : Abs2).grundVorhanden = b.grundVorhanden) ∧
    ({ Abs2.keine with nurZpoUnerlangbar := .ja } : Abs2).grundVorhanden = .nein :=
  ⟨fun _ _ => rfl, by decide⟩

/-- Befund (§ 6 Abs 4): Überwiegt im Einzelfall das öffentliche Interesse (`Wertung.ja`, etwa
    Gesundheitsschutz), greift weder Abs 1 noch Abs 2 — auch wenn deren Wertungen offen sind. -/
theorem oeffentliches_interesse_bricht_schranke (l : SchrankenLage)
    (h : l.oeffentlichesInteresseUeberwiegt = .ja) :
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
    Geschäftsgeheimnisses (`geheimnisMoeglich` als `Wertung` ohne Voreinstellung für „Grund zu der Annahme“
    nach § 7 Abs 1; `mitgeteiltTrotzWiderspruch` als Verfahrens-Sachverhalt bewusst `Bool`). **Lesart zu
    § 7 Abs 2:** Komponente 2 (schriftliche Verständigung nach Mitteilung trotz Widerspruchs) ist hier über
    `Wertung.und` an das Vorliegen von „Grund zu der Annahme“ (§ 7 Abs 1) gekoppelt statt allein an Widerspruch
    und Mitteilung. -/
def betroffenenBeteiligung (geheimnisMoeglich : Wertung) (mitgeteiltTrotzWiderspruch : Bool) :
    Wertung × Wertung :=
  (geheimnisMoeglich, Wertung.und geheimnisMoeglich (Wertung.ofBool mitgeteiltTrotzWiderspruch))

/-- Nicht-Leerheit: Alle Ausgänge von `pruefeSchranken` (einschließlich `offenSchranken` bei `KernDatenLage.offen`)
    und alle Fälle von `betroffenenBeteiligung` werden erreicht; außerdem Anwendung von
    `pruefeSchranken_bestimmt_bleibt`. -/
example :
    pruefeSchranken {} = .offenSchranken ∧
    pruefeSchranken { abs1 := Abs1.keine, abs2 := Abs2.keine } = .frei ∧
    pruefeSchranken { abs1 := { interneMitteilung := .ja }, oeffentlichesInteresseUeberwiegt := .nein }
      = .ablehnbarAbs1 ∧
    pruefeSchranken { abs1 := { interneMitteilung := .ja } } = .offenSchranken ∧
    pruefeSchranken { abs1 := Abs1.keine, abs2 := { z7Gerichtsverfahren := .ja },
                      oeffentlichesInteresseUeberwiegt := .nein } = .offenSchranken ∧
    pruefeSchranken { kern := .keine, abs1 := Abs1.keine, abs2 := { z7Gerichtsverfahren := .ja },
                      oeffentlichesInteresseUeberwiegt := .nein } = .ablehnbarAbs2 ∧
    pruefeSchranken { kern := .kern .grenzwertUeberschreitung, abs1 := Abs1.keine,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := .ja, rueckschlussMoeglich := .ja,
                          nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } } } = .frei ∧
    pruefeSchranken { kern := .kern .emissionen, abs1 := Abs1.keine,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := .ja, rueckschlussMoeglich := .ja,
                          nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } } } = .frei ∧
    betroffenenBeteiligung .ja true = (.ja, .ja) ∧
    betroffenenBeteiligung .offen false = (.offen, .nein) ∧
    betroffenenBeteiligung .offen true = (.offen, .offen) := by
  decide

/-- Nicht-Leerheit der Annahmen von `pruefeSchranken_bestimmt_bleibt`: Bei überwiegendem öffentlichem Interesse
    (`Wertung.ja`) bleibt `pruefeSchranken` auch bei Verfeinerung der offenen Kerndaten-, Abs-1- und
    Abs-2-Wertungen `frei`. -/
example :
    let lOffen : SchrankenLage := { oeffentlichesInteresseUeberwiegt := .ja }
    let lEntschieden : SchrankenLage :=
      { kern := .keine, oeffentlichesInteresseUeberwiegt := .ja, abs1 := { interneMitteilung := .ja } }
    pruefeSchranken lEntschieden = pruefeSchranken lOffen :=
  pruefeSchranken_bestimmt_bleibt
    ⟨Or.inl rfl,
      ⟨Wertung.offen_verfeinert _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
        Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩,
      ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Or.inl rfl,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _⟩,
        Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
        Wertung.verfeinert_refl _⟩,
      Wertung.verfeinert_refl _⟩ (by decide)

/-! ## Vertiefung § 6 Abs 1 Z 1 UIG: „interne Mitteilungen“ (EuGH C-619/19 und BVwG W127 2304305-1) -/

/-- Kriterien für die Prüfung einer „internen Mitteilung“ nach § 6 Abs 1 Z 1 iVm Abs 4 UIG
    (EuGH C-619/19 Rn. 43, 49, 53, 56, 64 f., 69, Tenor 1 und 2; BVwG W127 2304305-1).
    Die reinen Tatsachen- und Verfahrensfragen (`verliessInterneSphaere`, `vorEingangOeffentlich`,
    `ausExternerQuelle`, `einzelfallGeprueft`, `verfahrenAbgeschlossen`) bleiben bewusst `Bool`; die
    wertenden bzw. rechtlichen Beurteilungen (`haetteBereitgestelltWerdenMuessen`,
    `konkreteBeeintraechtigungAbsehbar`, `abwaegungAbs4`) sind `Wertung` mit Voreinstellung `Wertung.offen`. -/
structure InterneMitteilungPruefung where
  /-- Hat die Mitteilung den Binnenbereich der Behörde bereits verlassen (etwa Übermittlung an Dritte oder
      Veröffentlichung; EuGH C-619/19 Rn. 42, 53, Tenor 1; Sachverhaltsfrage, `Bool`)? Dann liegt kein
      Z-1-Tatbestand vor. -/
  verliessInterneSphaere : Bool := false
  /-- Wurde die Information (insbesondere bei Eingang aus externer Quelle) der Öffentlichkeit bereits vor ihrem
      Eingang bei der Behörde tatsächlich zugänglich gemacht (EuGH C-619/19 Rn. 43, 53, Tenor 1; reine
      Tatsachenfrage, `Bool`)? Dann liegt kein Z-1-Tatbestand vor. -/
  vorEingangOeffentlich : Bool := false
  /-- Hätte die Information der Öffentlichkeit vor ihrem Eingang bei der Behörde zugänglich gemacht werden
      müssen (EuGH C-619/19 Rn. 43, 53, Tenor 1; rechtliche Pflichtenbeurteilung als `Wertung`, Voreinstellung
      `Wertung.offen`)? Bei `Wertung.ja` liegt kein Z-1-Tatbestand vor; bei `Wertung.offen` bleibt der
      Tatbestand ehrlich offen (`InterneMitteilungErgebnis.offenTatbestand`), sofern weder der Binnenbereich
      verlassen wurde noch tatsächliche Öffentlichkeit vor Eingang bestand. -/
  haetteBereitgestelltWerdenMuessen : Wertung := .offen
  /-- Stammt die Information von einer externen Quelle (etwa ein externes Gutachten; Sachverhaltsfrage,
      `Bool`)? Nach EuGH C-619/19 Rn. 43, 53, Tenor 1 schließt das den Charakter als interne Mitteilung für
      sich allein nicht aus; das Feld hat im Modell absichtlich keinen pauschalen Ausschlusseffekt. -/
  ausExternerQuelle : Bool := false
  /-- Hat die Stelle das konkrete Material tatsächlich gesichtet und einzelfallbezogen geprüft
      (BVwG W127 2304305-1: keine pauschale Berufung auf § 6 Abs 1 Z 1; Verfahrens-Sachverhalt ohne
      Voreinstellung, `Bool`)? -/
  einzelfallGeprueft : Bool
  /-- Ist eine konkrete, tatsächliche und angemessen absehbare (nicht bloß hypothetische) Beeinträchtigung
      der internen Kommunikation dargelegt (BVwG W127 2304305-1 mit EuGH C-619/19 Rn. 69; Wertung,
      Voreinstellung `Wertung.offen`)? -/
  konkreteBeeintraechtigungAbsehbar : Wertung := .offen
  /-- Ist das zugrunde liegende Verwaltungsverfahren bereits abgeschlossen (Sachverhaltsfrage, `Bool`)? Nach
      EuGH C-619/19 Tenor 2, Rn. 56, 64 f. beendet der Verfahrensabschluss allein den Z-1-Tatbestand nicht
      automatisch; der Zeitablauf ist aber bei der Frage, ob der Schutz noch gerechtfertigt ist, und in der
      Abwägung nach § 6 Abs 4 zu gewichten. -/
  verfahrenAbgeschlossen : Bool := false
  /-- Ergebnis der Einzelfallabwägung nach § 6 Abs 4 UIG (`Wertung.ja`: öffentliches Interesse überwiegt;
      `Wertung.nein`: Geheimhaltungsinteresse überwiegt auch unter Berücksichtigung des Zeitablaufs nach
      EuGH C-619/19 Rn. 64 f.; `Wertung.offen`: Abwägung nicht getroffen oder offen). -/
  abwaegungAbs4 : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `InterneMitteilungPruefung`: gleiche Sachverhaltsfelder und Verfeinerung der
    Wertungen `haetteBereitgestelltWerdenMuessen`, `konkreteBeeintraechtigungAbsehbar` und `abwaegungAbs4`. -/
def InterneMitteilungPruefung.Verfeinert (p p' : InterneMitteilungPruefung) : Prop :=
  p.verliessInterneSphaere = p'.verliessInterneSphaere ∧
  p.vorEingangOeffentlich = p'.vorEingangOeffentlich ∧
  Wertung.Verfeinert p.haetteBereitgestelltWerdenMuessen p'.haetteBereitgestelltWerdenMuessen ∧
  p.ausExternerQuelle = p'.ausExternerQuelle ∧
  p.einzelfallGeprueft = p'.einzelfallGeprueft ∧
  p.verfahrenAbgeschlossen = p'.verfahrenAbgeschlossen ∧
  Wertung.Verfeinert p.konkreteBeeintraechtigungAbsehbar p'.konkreteBeeintraechtigungAbsehbar ∧
  Wertung.Verfeinert p.abwaegungAbs4 p'.abwaegungAbs4

/-- Ergebnis der vertieften Prüfung nach § 6 Abs 1 Z 1 iVm Abs 4 UIG. -/
inductive InterneMitteilungErgebnis where
  /-- Kein Z-1-Tatbestand: Information hat den Binnenbereich verlassen oder war vor Eingang bereits öffentlich
      oder bereitzustellen (EuGH C-619/19 Rn. 42, 43, 53, Tenor 1). -/
  | keinTatbestand
  /-- Die Information hat den Binnenbereich nicht verlassen und war vor Eingang nicht tatsächlich öffentlich,
      aber ob sie vor Eingang hätte zugänglich gemacht werden müssen (EuGH C-619/19 Tenor 1), ist nicht
      entschieden (`haetteBereitgestelltWerdenMuessen = Wertung.offen`). -/
  | offenTatbestand
  /-- Ablehnung nicht getragen: keine konkrete Sichtung/Einzelfallprüfung oder konkret absehbare
      Beeinträchtigung verneint (BVwG W127 2304305-1 kassierte mangels Ermittlung und Nachvollziehbarkeit nach
      § 28 Abs 3 Satz 2 VwGVG; EuGH C-619/19 Rn. 69). -/
  | ablehnungNichtGetragen
  /-- Das öffentliche Interesse an der Bekanntgabe überwiegt nach § 6 Abs 4 UIG. -/
  | mitteilungWegenAbs4
  /-- Ablehnung nach § 6 Abs 1 Z 1 zulässig (konkret geprüft, absehbare Beeinträchtigung, Geheimhaltungsinteresse
      überwiegt nach § 6 Abs 4 unter Berücksichtigung des Zeitablaufs). -/
  | ablehnbar
  /-- Tatbestand und Einzelfallprüfung liegen vor, aber ob eine konkret absehbare Beeinträchtigung besteht, ist
      nicht entschieden (`konkreteBeeintraechtigungAbsehbar = Wertung.offen`). -/
  | offenBeeintraechtigung
  /-- Tatbestand und absehbare Beeinträchtigung geprüft, Einzelfallabwägung nach § 6 Abs 4 ist offen
      (`abwaegungAbs4 = Wertung.offen`). -/
  | offenAbwaegung
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 1 iVm Abs 4 UIG nach EuGH C-619/19 (Tenor 1 und 2, Rn. 43, 49, 53, 56, 64 f., 69) und
    BVwG W127 2304305-1: Verknüpft die Tatsache `vorEingangOeffentlich` mit der Pflichtenbeurteilung
    `haetteBereitgestelltWerdenMuessen` per `Wertung.oder`, sodass eine offene Zugänglichmachungspflicht vor
    Eingang ehrlich `offenTatbestand` liefert statt still von `keinTatbestand` wegzulenken. Pauschale oder bloß
    hypothetische Berufung trägt die Ablehnung nicht (`ablehnungNichtGetragen`); bleibt
    `konkreteBeeintraechtigungAbsehbar` offen, meldet die Funktion `offenBeeintraechtigung`; ohne Abwägung nach
    Abs 4 bleibt das Ergebnis `offenAbwaegung`. -/
def pruefeInterneMitteilung (p : InterneMitteilungPruefung) : InterneMitteilungErgebnis :=
  if p.verliessInterneSphaere then .keinTatbestand
  else match Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p.haetteBereitgestelltWerdenMuessen with
    | .ja => .keinTatbestand
    | .offen => .offenTatbestand
    | .nein =>
        if !p.einzelfallGeprueft then .ablehnungNichtGetragen
        else match p.konkreteBeeintraechtigungAbsehbar with
          | .nein => .ablehnungNichtGetragen
          | .offen => .offenBeeintraechtigung
          | .ja =>
              match p.abwaegungAbs4 with
              | .ja => .mitteilungWegenAbs4
              | .nein => .ablehnbar
              | .offen => .offenAbwaegung

/-- **Satz (bestimmt bleibt bestimmt, `pruefeInterneMitteilung`):** Ist das Ergebnis weder `offenTatbestand`,
    noch `offenBeeintraechtigung`, noch `offenAbwaegung`, ändert jede Verfeinerung der Wertungen das Ergebnis
    nicht. -/
theorem pruefeInterneMitteilung_bestimmt_bleibt {p p' : InterneMitteilungPruefung} (h : p.Verfeinert p')
    (h0 : pruefeInterneMitteilung p ≠ .offenTatbestand)
    (h1 : pruefeInterneMitteilung p ≠ .offenBeeintraechtigung)
    (h2 : pruefeInterneMitteilung p ≠ .offenAbwaegung) :
    pruefeInterneMitteilung p' = pruefeInterneMitteilung p := by
  rcases h with ⟨hv, hvo, hbp, _, he, _, hkb, ha4⟩
  have htor := Wertung.oder_mono (Wertung.verfeinert_refl (Wertung.ofBool p.vorEingangOeffentlich)) hbp
  unfold pruefeInterneMitteilung at h0 h1 h2 ⊢
  rw [← hv, ← hvo, ← he]
  by_cases hV : p.verliessInterneSphaere = true
  · simp [hV]
  · simp only [hV, Bool.false_eq_true, ↓reduceIte] at h0 h1 h2 ⊢
    cases ht : Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p.haetteBereitgestelltWerdenMuessen with
    | offen => simp [ht] at h0
    | ja =>
        have ht' :
            Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p'.haetteBereitgestelltWerdenMuessen = .ja :=
          (Wertung.gleich_wenn_bestimmt htor (by simp [ht])).symm.trans ht
        simp [ht']
    | nein =>
        have ht' :
            Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p'.haetteBereitgestelltWerdenMuessen = .nein :=
          (Wertung.gleich_wenn_bestimmt htor (by simp [ht])).symm.trans ht
        simp only [ht] at h1 h2
        simp only [ht']
        by_cases hE : p.einzelfallGeprueft = true
        · simp only [hE, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h1 h2 ⊢
          cases hk : p.konkreteBeeintraechtigungAbsehbar with
          | offen => simp [hk] at h1
          | nein =>
              have hk' : p'.konkreteBeeintraechtigungAbsehbar = .nein :=
                (Wertung.gleich_wenn_bestimmt hkb (by simp [hk])).symm.trans hk
              simp [hk']
          | ja =>
              have hk' : p'.konkreteBeeintraechtigungAbsehbar = .ja :=
                (Wertung.gleich_wenn_bestimmt hkb (by simp [hk])).symm.trans hk
              simp only [hk] at h2
              simp only [hk']
              cases ha : p.abwaegungAbs4 with
              | offen => simp [ha] at h2
              | ja =>
                  have ha' : p'.abwaegungAbs4 = .ja :=
                    (Wertung.gleich_wenn_bestimmt ha4 (by simp [ha])).symm.trans ha
                  simp [ha']
              | nein =>
                  have ha' : p'.abwaegungAbs4 = .nein :=
                    (Wertung.gleich_wenn_bestimmt ha4 (by simp [ha])).symm.trans ha
                  simp [ha']
        · have hEf : p.einzelfallGeprueft = false := by simpa using hE
          simp [hEf]

/-- Nicht-Leerheit der Annahmen von `pruefeInterneMitteilung_bestimmt_bleibt`: Hat die Information den
    Binnenbereich bereits verlassen (`verliessInterneSphaere := true`), steht `keinTatbestand` fest, auch wenn
    alle offenen Wertungen (`haetteBereitgestelltWerdenMuessen`, `konkreteBeeintraechtigungAbsehbar`,
    `abwaegungAbs4`) später entschieden werden. -/
example :
    let pOffen : InterneMitteilungPruefung :=
      { verliessInterneSphaere := true, einzelfallGeprueft := true }
    let pEntschieden : InterneMitteilungPruefung :=
      { pOffen with haetteBereitgestelltWerdenMuessen := .nein,
                    konkreteBeeintraechtigungAbsehbar := .ja, abwaegungAbs4 := .nein }
    pruefeInterneMitteilung pEntschieden = pruefeInterneMitteilung pOffen :=
  pruefeInterneMitteilung_bestimmt_bleibt
    ⟨rfl, rfl, Wertung.offen_verfeinert _, rfl, rfl, rfl,
      Wertung.offen_verfeinert _, Wertung.offen_verfeinert _⟩
    (by decide) (by decide) (by decide)

/-- Definitionssatz zu BVwG W127 2304305-1 und EuGH C-619/19 Rn. 69 (entfaltet `pruefeInterneMitteilung`):
    Ohne konkrete Einzelfallprüfung (Sichtung) oder ohne festgestellte absehbare Beeinträchtigung
    (`konkreteBeeintraechtigungAbsehbar ≠ Wertung.ja`, also `nein` oder `offen`) führt `pruefeInterneMitteilung`
    nie zum Ausgang `ablehnbar`; bei `Wertung.offen` ist die Ablehnung nicht entschieden (`offenBeeintraechtigung`
    bzw. `offenTatbestand`). -/
theorem pauschale_ablehnung_nie_zulaessig (p : InterneMitteilungPruefung)
    (h : p.einzelfallGeprueft = false ∨ p.konkreteBeeintraechtigungAbsehbar ≠ .ja) :
    pruefeInterneMitteilung p ≠ .ablehnbar := by
  unfold pruefeInterneMitteilung
  split
  · decide
  · cases Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p.haetteBereitgestelltWerdenMuessen with
    | ja => simp
    | offen => simp
    | nein =>
        simp only
        cases h with
        | inl h1 => simp [h1]
        | inr h2 =>
            split
            · decide
            · cases hk : p.konkreteBeeintraechtigungAbsehbar with
              | ja => exact absurd hk h2
              | nein => simp
              | offen => simp

/-- Definitionssatz zu BVwG W127 2304305-1 (§ 28 Abs 3 Satz 2 VwGVG): Liegt der Tatbestand einer internen
    Mitteilung vor (`verliessInterneSphaere = false`, `vorEingangOeffentlich = false`,
    `haetteBereitgestelltWerdenMuessen = Wertung.nein`), fehlt es aber an Sichtung oder wird eine absehbare
    Beeinträchtigung verneint (`Wertung.nein`), liefert `pruefeInterneMitteilung` ausdrücklich
    `ablehnungNichtGetragen` statt `keinTatbestand`. -/
theorem fehlende_pruefung_nicht_getragen (p : InterneMitteilungPruefung)
    (hs : p.verliessInterneSphaere = false) (hv : p.vorEingangOeffentlich = false)
    (hp : p.haetteBereitgestelltWerdenMuessen = .nein)
    (h : p.einzelfallGeprueft = false ∨ p.konkreteBeeintraechtigungAbsehbar = .nein) :
    pruefeInterneMitteilung p = .ablehnungNichtGetragen := by
  cases h with
  | inl h1 => simp [pruefeInterneMitteilung, hs, hv, hp, Wertung.ofBool, Wertung.oder, h1]
  | inr h2 =>
      unfold pruefeInterneMitteilung
      cases p.einzelfallGeprueft <;> simp [hs, hv, hp, Wertung.ofBool, Wertung.oder, h2]

/-- Definitionssatz zu EuGH C-619/19 Rn. 43, 53 und Tenor 1: Auch ein von einer externen Quelle eingegangenes
    Gutachten führt nicht zu `keinTatbestand`, sondern in Einzelfallprüfung und Abwägung, solange es vor Eingang
    der Öffentlichkeit weder zugänglich gemacht wurde (`vorEingangOeffentlich = false`) noch zugänglich zu machen
    war (`haetteBereitgestelltWerdenMuessen = Wertung.nein`) und den Binnenbereich der Behörde nicht verlassen
    hat. -/
theorem nicht_oeffentliches_externes_gutachten_in_abwaegung (p : InterneMitteilungPruefung)
    (hext : p.ausExternerQuelle = true) (hs : p.verliessInterneSphaere = false)
    (hv : p.vorEingangOeffentlich = false) (hp : p.haetteBereitgestelltWerdenMuessen = .nein)
    (he : p.einzelfallGeprueft = true) (hb : p.konkreteBeeintraechtigungAbsehbar = .ja) :
    pruefeInterneMitteilung p ≠ .keinTatbestand ∧
    (p.abwaegungAbs4 = .offen → pruefeInterneMitteilung p = .offenAbwaegung) := by
  have _ := hext
  constructor
  · unfold pruefeInterneMitteilung
    simp only [hs, hv, hp, Wertung.ofBool, Wertung.oder, Bool.false_eq_true, ↓reduceIte, he, Bool.not_true, hb]
    cases p.abwaegungAbs4 <;> decide
  · intro ha
    simp [pruefeInterneMitteilung, hs, hv, hp, Wertung.ofBool, Wertung.oder, he, hb, ha]

/-- Definitionssatz zu EuGH C-619/19 Rn. 43, 53 und Tenor 1: War eine eingegangene Information vor Eingang bei
    der Behörde bereits öffentlich zugänglich (`vorEingangOeffentlich = true`) oder hätte sie zugänglich gemacht
    werden müssen (`haetteBereitgestelltWerdenMuessen = Wertung.ja`), greift § 6 Abs 1 Z 1 nicht. -/
theorem vor_eingang_oeffentlich_kein_tatbestand (p : InterneMitteilungPruefung)
    (hv : p.vorEingangOeffentlich = true ∨ p.haetteBereitgestelltWerdenMuessen = .ja) :
    pruefeInterneMitteilung p = .keinTatbestand := by
  unfold pruefeInterneMitteilung
  cases p.verliessInterneSphaere with
  | true => rfl
  | false =>
      cases hv with
      | inl h1 =>
          simp only [Bool.false_eq_true, ↓reduceIte, h1, Wertung.ofBool]
          cases p.haetteBereitgestelltWerdenMuessen <;> rfl
      | inr h2 =>
          simp only [Bool.false_eq_true, ↓reduceIte, h2]
          cases p.vorEingangOeffentlich <;> rfl

/-- Definitionssatz (§ 6 Abs 4 UIG): Fehlt die Einzelfallabwägung (`abwaegungAbs4 = Wertung.offen`), führt
    `pruefeInterneMitteilung` niemals zur Ablehnung (`ablehnbar`). -/
theorem ohne_abwaegung_offen (p : InterneMitteilungPruefung) (h : p.abwaegungAbs4 = .offen) :
    pruefeInterneMitteilung p ≠ .ablehnbar := by
  unfold pruefeInterneMitteilung
  split
  · decide
  · cases Wertung.oder (Wertung.ofBool p.vorEingangOeffentlich) p.haetteBereitgestelltWerdenMuessen with
    | ja => simp
    | offen => simp
    | nein =>
        simp only
        split
        · decide
        · cases p.konkreteBeeintraechtigungAbsehbar <;> simp [h]

/-- Definitionssatz zu EuGH C-619/19 Tenor 2, Rn. 56, 64 f.: Der Abschluss des Verwaltungsverfahrens allein
    (`verfahrenAbgeschlossen = true`) führt nie zu `keinTatbestand`; der Schutz entfällt nicht automatisch mit
    Verfahrensabschluss, sondern besteht solange er angesichts von Inhalt und Zeitablauf gerechtfertigt ist. -/
theorem verfahrensabschluss_allein_kein_tatbestandsausschluss (p : InterneMitteilungPruefung)
    (hs : p.verliessInterneSphaere = false) (hv : p.vorEingangOeffentlich = false)
    (hp : p.haetteBereitgestelltWerdenMuessen ≠ .ja) (hab : p.verfahrenAbgeschlossen = true) :
    pruefeInterneMitteilung p ≠ .keinTatbestand := by
  have _ := hab
  unfold pruefeInterneMitteilung
  simp only [hs, hv, Wertung.ofBool, Bool.false_eq_true, ↓reduceIte]
  cases hpm : p.haetteBereitgestelltWerdenMuessen with
  | ja => exact absurd hpm hp
  | offen => simp [Wertung.oder]
  | nein =>
      simp only [Wertung.oder]
      split
      · decide
      · cases p.konkreteBeeintraechtigungAbsehbar with
        | nein => simp
        | offen => simp
        | ja => cases p.abwaegungAbs4 <;> simp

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
      greift, vorbehaltlich der Einzelfallabwägung nach § 6 Abs 4 UIG (Analogie zu VwGH Ra 2022/10/0193 L02;
      `mitteilungWegenAbs4` als `Wertung`: `ja`, `nein` oder `offen`). -/
  | z3AbwaegungUIG (mitteilungWegenAbs4 : Wertung)
  /-- Kerndaten (§ 4 Abs 2 UIG) mit Personenbezug, bei denen der Eingriff auch nach § 1 Abs 2 DSG
      (`DSG.Grundrecht.beurteile`) zulässig ist. -/
  | kerndatenFreiNachDsg
  /-- Emissionsdaten (§ 4 Abs 2 Z 3 UIG) mit schutzwürdigem Personenbezug und feststehend unzulässigem
      Eingriff nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile d eingriff = .unzulaessig`): unmittelbare
      Spannung zwischen Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG (kein Datenschutz-Ablehnungsgrund nach
      Buchst. f bei Emissionen in die Umwelt) und § 1 Abs 2 DSG / DSGVO (siehe Spannungen). -/
  | emissionenOffenRlGegenDsg
  /-- Übrige Kerndaten (§ 4 Abs 2 Z 1, 2, 4, 5 UIG) mit schutzwürdigem Personenbezug und feststehend
      unzulässigem Eingriff nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile d eingriff = .unzulaessig`):
      § 6 Abs 2 Z 3 UIG gilt zwar nicht, das Verhältnis zum Verfassungsgrundrecht des § 1 DSG und zur
      DSGVO (Art 6, 86) ist im RIS nicht durch VwGH entschieden (`offen`). -/
  | kerndatenOffenDsgVorbehalt
  /-- Eine entscheidungserhebliche Vorfrage der datenschutzrechtlichen Prüfung ist offen — nämlich ob
      personenbezogene Daten betroffen sind (`PersonenDatenLage.offen`), ob ein schutzwürdiges Interesse
      besteht (`DSG.Grundrecht.interesseBesteht d = .offen`), ob es sich bei schutzwürdigem Personenbezug
      um Kerndaten handelt (`KernDatenLage.offen`) oder ob bei Kerndaten der Eingriff nach § 1 Abs 2 DSG
      zulässig ist (`DSG.Grundrecht.beurteile d eingriff = .offen`): weder Freigabe noch Ablehnung noch
      DSG-Vorbehalt steht fest. -/
  | offenDatenschutz
  deriving DecidableEq, Repr

/-- Prüfung des Zusammenspiels von § 4 Abs 2, § 6 Abs 2 Z 3, § 6 Abs 4 UIG mit § 1 Abs 1 und 2 DSG
    (`DSG.Grundrecht.interesseBesteht` und `DSG.Grundrecht.beurteile`). Kerndatenlage (`KernDatenLage`),
    Personenbezug (`PersonenDatenLage`) und die Wertungsfelder von `DSG.Grundrecht` sind dreiwertig;
    die Abwägung nach § 6 Abs 4 UIG (`abs4Ueberwiegt`) ist eine `Wertung` ohne Voreinstellung. Ist der
    Personenbezug, das schutzwürdige Interesse, bei schutzwürdigem Personenbezug die Kerndatenlage oder bei
    Kerndaten die DSG-Eingriffsprüfung offen, liefert die Funktion `DatenschutzErgebnis.offenDatenschutz`. -/
def pruefeDatenschutzNebenUIG (kern : KernDatenLage) (datum : PersonenDatenLage)
    (eingriff : Grundrecht.Eingriff) (abs4Ueberwiegt : Wertung) : DatenschutzErgebnis :=
  match datum with
  | .keine => .keinPersonenbezug
  | .offen => .offenDatenschutz
  | .betroffen d =>
      match Grundrecht.interesseBesteht d with
      | .nein => .keinSchutzwuerdigesInteresse
      | .offen => .offenDatenschutz
      | .ja =>
          match kern with
          | .offen => .offenDatenschutz
          | .keine => .z3AbwaegungUIG abs4Ueberwiegt
          | .kern k =>
              match Grundrecht.beurteile d eingriff with
              | .zulaessig | .keinGeheimhaltungsanspruch => .kerndatenFreiNachDsg
              | .offen => .offenDatenschutz
              | .unzulaessig =>
                  match k with
                  | .emissionen => .emissionenOffenRlGegenDsg
                  | _ => .kerndatenOffenDsgVorbehalt

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG): Allgemein verfügbare personenbezogene Daten tragen
    im UIG nach § 1 Abs 1 Satz 2 DSG ebenso wenig ein schutzwürdiges Geheimhaltungsinteresse wie im IFG
    (`DSG.Grundrecht.interesseBesteht` liefert `Wertung.nein`), unabhängig von `abs4Ueberwiegt` (auch bei
    `Wertung.offen`). Hinweis: Dass Grundstücksdaten über die Einsichtnahme im Grundbuch auf Betroffene
    rückführbar sind (VwGH Ra 2022/10/0063 L06), spricht gegen `nichtRueckfuehrbar`; zur allgemeinen
    Verfügbarkeit sagt L06 nichts, die Einordnung des Grundbuchs als „nicht allgemein verfügbar“ ist eine
    Annahme des Aufrufers (Feld `allgemeinVerfuegbar`). -/
theorem allgemein_verfuegbare_daten_auch_im_uig_frei (k : KernDatenLage) (d : Grundrecht.Datum)
    (e : Grundrecht.Eingriff) (a4 : Wertung) (h : d.allgemeinVerfuegbar = .ja) :
    pruefeDatenschutzNebenUIG k (.betroffen d) e a4 = .keinSchutzwuerdigesInteresse := by
  have hi : Grundrecht.interesseBesteht d = .nein := by
    unfold Grundrecht.interesseBesteht
    rw [h]
    cases d.schutzwuerdigesInteresse <;> cases d.nichtRueckfuehrbar <;> rfl
  simp [pruefeDatenschutzNebenUIG, hi]

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG, Umkehrschluss): Nicht auf Betroffene rückführbare Daten
    lösen nach § 1 Abs 1 Satz 2 DSG keinen Datenschutzvorbehalt nach § 6 Abs 2 Z 3 UIG aus
    (`PersonenDatenLage.grundVorhanden = Wertung.nein`; bei verneinten übrigen Abs-2-Gründen `Abs2.keine`
    ist auch `Abs2.grundVorhanden = Wertung.nein`). -/
theorem nicht_rueckfuehrbare_daten_kein_z3_grund (d : Grundrecht.Datum)
    (h : d.nichtRueckfuehrbar = .ja) :
    PersonenDatenLage.grundVorhanden (.betroffen d) = .nein ∧
    ({ Abs2.keine with z3PersonenDaten := .betroffen d } : Abs2).grundVorhanden = .nein := by
  have hi : Grundrecht.interesseBesteht d = .nein := by
    unfold Grundrecht.interesseBesteht
    rw [h]
    cases d.schutzwuerdigesInteresse <;> cases d.allgemeinVerfuegbar <;> rfl
  simp [PersonenDatenLage.grundVorhanden, Abs2.grundVorhanden, Abs2.keine,
    Geschaeftsgeheimnis.keines, Geschaeftsgeheimnis.schutzwuerdig,
    hi, Wertung.oder, Wertung.und]

/-- Befund (§ 4 Abs 2 UIG gegen § 1 Abs 2 DSG, außerhalb von Emissionen): Betreffen Nicht-Emissions-Kerndaten
    (etwa `KernKategorie.zustandBestandteile` oder `KernKategorie.ressourcenAggregiert`) schutzwürdige
    personenbezogene Daten und greift eine Behörde ohne Zustimmung (`nein`), ohne lebenswichtiges Interesse
    (`nein`) und ohne ausreichende Eingriffsgrundlage nach Art 8 Abs 2 EMRK (`nein`) ein, meldet
    `pruefeDatenschutzNebenUIG` unabhängig von `abs4Ueberwiegt` ehrlich `kerndatenOffenDsgVorbehalt` statt
    bedingungsloser Freigabe. -/
theorem kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen (k : KernKategorie) (hk : k ≠ .emissionen)
    (d : Grundrecht.Datum) (e : Grundrecht.Eingriff) (a4 : Wertung)
    (hd : Grundrecht.interesseBesteht d = .ja) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = .nein) (hz : e.zustimmung = .nein)
    (hg : e.gesetzNachArt8Emrk = .nein) :
    pruefeDatenschutzNebenUIG (.kern k) (.betroffen d) e a4 = .kerndatenOffenDsgVorbehalt := by
  have hunz := Grundrecht.behoerde_braucht_gesetz d e hd hb hl hz hg
  cases k with
  | emissionen => exact absurd rfl hk
  | zustandBestandteile | laermUndStrahlen | grenzwertUeberschreitung | ressourcenAggregiert =>
      simp [pruefeDatenschutzNebenUIG, hd, hunz]

/-- Befund (Spannung Art 4 Abs 2 UAbs 2 Satz 3 RL 2003/4/EG gegen § 1 Abs 2 DSG): Betreffen Informationen über
    Emissionen in die Umwelt (`KernKategorie.emissionen`) schutzwürdige personenbezogene Daten ohne
    Eingriffsgrundlage nach § 1 Abs 2 DSG, weist `pruefeDatenschutzNebenUIG` unabhängig von `abs4Ueberwiegt`
    ausdrücklich die unionsrechtliche Spannung `emissionenOffenRlGegenDsg` aus. -/
theorem emissionen_mit_personenbezug_spannung_rl_dsg (d : Grundrecht.Datum) (e : Grundrecht.Eingriff)
    (a4 : Wertung) (hd : Grundrecht.interesseBesteht d = .ja) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = .nein) (hz : e.zustimmung = .nein)
    (hg : e.gesetzNachArt8Emrk = .nein) :
    pruefeDatenschutzNebenUIG (.kern .emissionen) (.betroffen d) e a4 = .emissionenOffenRlGegenDsg := by
  have hunz := Grundrecht.behoerde_braucht_gesetz d e hd hb hl hz hg
  simp [pruefeDatenschutzNebenUIG, hd, hunz]

/-- Definitionssatz (Analogie zu VwGH Ra 2022/10/0193 L02, Ra 2022/10/0104 L01 und Ra 2022/10/0063 L06 zum
    inhaltsgleichen Wr. UIG; entfaltet `pruefeDatenschutzNebenUIG`): Bei Nicht-Kerndaten mit schutzwürdigem
    Personenbezug (z. B. über das Grundbuch rückführbare Grundstücksadressen; **Wertungsannahmen:**
    `schutzwuerdigesInteresse := Wertung.ja`, `allgemeinVerfuegbar := Wertung.nein`,
    `nichtRueckfuehrbar := Wertung.nein`) greift § 6 Abs 2 Z 3 UIG und führt in die Einzelfallabwägung nach
    § 6 Abs 4 UIG (`Wertung.ja`, `Wertung.nein`, `Wertung.offen`). -/
theorem nicht_kerndaten_personenbezogen_z3_und_abs4 :
    let grundstueck : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }
    pruefeDatenschutzNebenUIG .keine (.betroffen grundstueck) Grundrecht.beispielPrivat .nein = .z3AbwaegungUIG .nein ∧
    pruefeDatenschutzNebenUIG .keine (.betroffen grundstueck) Grundrecht.beispielPrivat .ja = .z3AbwaegungUIG .ja ∧
    pruefeDatenschutzNebenUIG .keine (.betroffen grundstueck) Grundrecht.beispielPrivat .offen = .z3AbwaegungUIG .offen := by
  decide

/-- Definitionssatz (entfaltet `pruefeDatenschutzNebenUIG`): Ist der Personenbezug nicht festgestellt
    (`PersonenDatenLage.offen`), ist das schutzwürdige Interesse offen (`Grundrecht.interesseBesteht = Wertung.offen`)
    oder ist bei schutzwürdigem Interesse die Kerndatenlage offen (`KernDatenLage.offen`), liefert die
    Funktion `offenDatenschutz` und nie `keinPersonenbezug`, `z3AbwaegungUIG` oder eine Freigabe nach DSG.
    Fehlt dagegen das schutzwürdige Interesse (`Grundrecht.interesseBesteht = Wertung.nein`), steht
    `keinSchutzwuerdigesInteresse` unabhängig von der Kerndatenlage fest. -/
theorem datenschutz_offen_bei_offener_lage (e : Grundrecht.Eingriff) (a4 : Wertung) (k : KernDatenLage)
    (d : Grundrecht.Datum) (hd : Grundrecht.interesseBesteht d = .ja) :
    pruefeDatenschutzNebenUIG k .offen e a4 = .offenDatenschutz ∧
    pruefeDatenschutzNebenUIG .offen (.betroffen d) e a4 = .offenDatenschutz ∧
    (Grundrecht.interesseBesteht d = .nein →
      pruefeDatenschutzNebenUIG k (.betroffen d) e a4 = .keinSchutzwuerdigesInteresse) := by
  refine ⟨rfl, by simp [pruefeDatenschutzNebenUIG, hd], ?_⟩
  intro h
  simp [pruefeDatenschutzNebenUIG, h]

/-! ## Vertiefung § 5 Abs 3 UIG: Teilmitteilung und Aussonderung (richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346, Ra 2019/05/0078) -/

/-- Trennbarkeit geschützter und nicht geschützter Bestandteile nach § 5 Abs 3 UIG als richtlinienkonforme
    Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG sowie VwGH Ra 2018/07/0346 L01 und Ra 2019/05/0078 L09
    (beide aus Verfahren zum NÖ AuskunftsG 1988). Alle drei Beurteilungsfelder sind `Wertung` mit
    Voreinstellung `Wertung.offen`, sodass ohne Angabe keine stille Vollablehnung entsteht. -/
structure Teilbarkeit where
  /-- Trifft die Mitteilungsschranke oder der Ablehnungsgrund nur auf einen Teil der begehrten Informationen zu
      (Beurteilung als `Wertung`, Voreinstellung `Wertung.offen`)? -/
  nurTeilBetroffen : Wertung := .offen
  /-- Sind die freien Daten von den geheim zu haltenden Daten von vornherein ohne Beeinträchtigung der
      Vertraulichkeit aussonderbar oder trennbar (VwGH Ra 2018/07/0346 L01; Wertung, Voreinstellung
      `Wertung.offen`)? -/
  vonVornhereinTrennbar : Wertung := .offen
  /-- Wäre eine Trennung nur durch aktives Verändern der vorhandenen Informationen mittels simpler Schwärzungen
      möglich (Wertung, Voreinstellung `Wertung.offen`)? Nach VwGH Ra 2018/07/0346 L01 und Ra 2019/05/0078 L09
      begründet das allein keine Herausgabepflicht (Feld wird von `pruefeMitAussonderung` absichtlich nicht als
      Trennbarkeit gewertet). -/
  nurDurchSchwaerzungTrennbar : Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Teilbarkeit`: verfeinert alle drei Wertungen komponentenweise. -/
def Teilbarkeit.Verfeinert (t t' : Teilbarkeit) : Prop :=
  Wertung.Verfeinert t.nurTeilBetroffen t'.nurTeilBetroffen ∧
  Wertung.Verfeinert t.vonVornhereinTrennbar t'.vonVornhereinTrennbar ∧
  Wertung.Verfeinert t.nurDurchSchwaerzungTrennbar t'.nurDurchSchwaerzungTrennbar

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
  /-- Mindestens eine für die Schranken- oder Aussonderungsprüfung maßgebliche Wertung ist offen
      (`Wertung.offen`). -/
  | offenTeilmitteilung
  deriving DecidableEq, Repr

/-- Informationsordnung auf `TeilmitteilungErgebnis`: `offenTeilmitteilung` wird durch jedes Ergebnis verfeinert. -/
def TeilmitteilungErgebnis.Verfeinert (a b : TeilmitteilungErgebnis) : Prop :=
  a = .offenTeilmitteilung ∨ a = b

/-- Art 4 Abs 4 RL 2003/4/EG erfasst bei den Schranken des § 6 Abs 1 nur Z 1 (interne Mitteilungen,
    Art 4 Abs 1 lit e) und Z 4 (unabgeschlossenes Material, Art 4 Abs 1 lit d), nicht jedoch das ganze
    Begehren betreffenden Missbrauch (Z 2) oder ein zu allgemein gebliebenes Begehren (Z 3) (`Wertung`,
    Kleene-Verknüpfung). -/
def Abs1.aussonderbar (a : Abs1) : Wertung :=
  Wertung.und
    (Wertung.und (Wertung.nicht a.offenbarMissbraeuchlich) (Wertung.nicht a.zuAllgemein))
    (Wertung.oder a.interneMitteilung a.unabgeschlossen)

/-- **Satz (Monotonie von `Abs1.aussonderbar`).** -/
theorem abs1_aussonderbar_mono {a a' : Abs1} (h : a.Verfeinert a') :
    Wertung.Verfeinert a.aussonderbar a'.aussonderbar := by
  rcases h with ⟨h1, h2, h3, h4, _⟩
  exact Wertung.und_mono
    (Wertung.und_mono (Wertung.nicht_mono h2) (Wertung.nicht_mono h3))
    (Wertung.oder_mono h1 h4)

/-- § 5 Abs 3 UIG (richtlinienkonforme Anwendung / Analogie zu Art 4 Abs 4 RL 2003/4/EG und
    VwGH Ra 2018/07/0346 L01 aus einem NÖ-Verfahren): Prüft, ob statt pauschaler Ablehnung eine Teilmitteilung
    der von vornherein trennbaren freien Teile geboten ist. Hinweis: Im `ablehnbarAbs1`-Zweig wird nicht
    gesondert geprüft, ob der abgetrennte Rest einem Ablehnungsgrund nach § 6 Abs 2 UIG unterfällt. -/
def pruefeMitAussonderung (l : SchrankenLage) (t : Teilbarkeit) : TeilmitteilungErgebnis :=
  match pruefeSchranken l with
  | .frei => .vollMitteilung
  | .offenSchranken => .offenTeilmitteilung
  | .ablehnbarAbs1 =>
      match Wertung.und (Wertung.und t.nurTeilBetroffen t.vonVornhereinTrennbar) l.abs1.aussonderbar with
      | .ja => .teilmitteilung
      | .nein => .vollAblehnungAbs1
      | .offen => .offenTeilmitteilung
  | .ablehnbarAbs2 =>
      match Wertung.und t.nurTeilBetroffen t.vonVornhereinTrennbar with
      | .ja => .teilmitteilung
      | .nein => .vollAblehnungAbs2
      | .offen => .offenTeilmitteilung

/-- **Satz (Monotonie von `pruefeMitAussonderung`):** Verfeinern `l'` und `t'` die Eingaben `l` und `t`,
    verfeinert sich das Ergebnis von `pruefeMitAussonderung`. -/
theorem pruefeMitAussonderung_mono {l l' : SchrankenLage} {t t' : Teilbarkeit}
    (hl : l.Verfeinert l') (ht : t.Verfeinert t') :
    TeilmitteilungErgebnis.Verfeinert (pruefeMitAussonderung l t) (pruefeMitAussonderung l' t') := by
  have hs := pruefeSchranken_mono hl
  have htren := Wertung.und_mono ht.1 ht.2.1
  have hauss := abs1_aussonderbar_mono hl.2.1
  have habs1 := Wertung.und_mono htren hauss
  unfold pruefeMitAussonderung
  cases hps : pruefeSchranken l <;> cases hps' : pruefeSchranken l' <;>
    simp_all [SchrankenErgebnis.Verfeinert, TeilmitteilungErgebnis.Verfeinert]
  · cases h1 : Wertung.und (Wertung.und t.nurTeilBetroffen t.vonVornhereinTrennbar) l.abs1.aussonderbar <;>
      cases h2 : Wertung.und (Wertung.und t'.nurTeilBetroffen t'.vonVornhereinTrennbar) l'.abs1.aussonderbar <;>
      simp_all [Wertung.Verfeinert]
  · cases h1 : Wertung.und t.nurTeilBetroffen t.vonVornhereinTrennbar <;>
      cases h2 : Wertung.und t'.nurTeilBetroffen t'.vonVornhereinTrennbar <;>
      simp_all [Wertung.Verfeinert]

/-- **Satz (bestimmt bleibt bestimmt, `pruefeMitAussonderung`):** Steht `pruefeMitAussonderung l t` bereits
    fest (nicht `offenTeilmitteilung`), ändert keine Verfeinerung offener Wertungen das Ergebnis. -/
theorem pruefeMitAussonderung_bestimmt_bleibt {l l' : SchrankenLage} {t t' : Teilbarkeit}
    (hl : l.Verfeinert l') (ht : t.Verfeinert t')
    (hb : pruefeMitAussonderung l t ≠ .offenTeilmitteilung) :
    pruefeMitAussonderung l' t' = pruefeMitAussonderung l t := by
  cases pruefeMitAussonderung_mono hl ht with
  | inl ho => exact absurd ho hb
  | inr heq => exact heq.symm

/-- Nicht-Leerheit der Annahmen von `pruefeMitAussonderung_bestimmt_bleibt`: Bei Kerndaten ohne Abs-1-Grund
    steht `vollMitteilung` fest, auch wenn `oeffentlichesInteresseUeberwiegt` und die Trennbarkeitswertungen
    später entschieden werden. -/
example :
    let lOffen : SchrankenLage := { kern := .kern .emissionen, abs1 := Abs1.keine }
    let lEntschieden : SchrankenLage := { lOffen with oeffentlichesInteresseUeberwiegt := .nein }
    let tOffen : Teilbarkeit := {}
    let tEntschieden : Teilbarkeit := { nurTeilBetroffen := .nein, vonVornhereinTrennbar := .nein }
    pruefeMitAussonderung lEntschieden tEntschieden = pruefeMitAussonderung lOffen tOffen :=
  pruefeMitAussonderung_bestimmt_bleibt
    ⟨Or.inr rfl,
      ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
        Wertung.verfeinert_refl _, Wertung.verfeinert_refl _⟩,
      ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Or.inl rfl,
        ⟨Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
          Wertung.verfeinert_refl _⟩,
        Wertung.verfeinert_refl _, Wertung.verfeinert_refl _, Wertung.verfeinert_refl _,
        Wertung.verfeinert_refl _⟩,
      Wertung.offen_verfeinert _⟩
    ⟨Wertung.offen_verfeinert _, Wertung.offen_verfeinert _, Wertung.verfeinert_refl _⟩
    (by decide)

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu § 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG und
    VwGH Ra 2018/07/0346 L01; entfaltet `pruefeMitAussonderung`): Greift ein Ablehnungsgrund nach § 6 Abs 2
    nur für einen Teil (`nurTeilBetroffen = Wertung.ja`) und sind die freien Daten von vornherein trennbar
    (`vonVornhereinTrennbar = Wertung.ja`), ist statt pauschaler Ablehnung eine Teilmitteilung geschuldet. -/
theorem aussonderung_erzwingt_teilmitteilung_abs2 (l : SchrankenLage) (t : Teilbarkeit)
    (h2 : pruefeSchranken l = .ablehnbarAbs2)
    (ht : t.nurTeilBetroffen = .ja) (hv : t.vonVornhereinTrennbar = .ja) :
    pruefeMitAussonderung l t = .teilmitteilung := by
  simp [pruefeMitAussonderung, h2, ht, hv, Wertung.und]

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu § 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG;
    entfaltet `pruefeMitAussonderung`): Auch bei internen Mitteilungen (§ 6 Abs 1 Z 1) oder unabgeschlossenem
    Material (§ 6 Abs 1 Z 4) ohne Missbrauch oder Unbestimmtheit (`aussonderbar = Wertung.ja`) führt die von
    vornherein gegebene Trennbarkeit zur Teilmitteilung statt zur Vollablehnung. -/
theorem aussonderung_erzwingt_teilmitteilung_z1_z4 (l : SchrankenLage) (t : Teilbarkeit)
    (h1 : pruefeSchranken l = .ablehnbarAbs1)
    (ha : l.abs1.aussonderbar = .ja)
    (ht : t.nurTeilBetroffen = .ja) (hv : t.vonVornhereinTrennbar = .ja) :
    pruefeMitAussonderung l t = .teilmitteilung := by
  simp [pruefeMitAussonderung, h1, ha, ht, hv, Wertung.und]

/-- Befund (Art 4 Abs 4 RL 2003/4/EG): Bei offenbarem Missbrauch (§ 6 Abs 1 Z 2, `Wertung.ja`) gibt es —
    unabhängig von `t` (auch bei offenen Trennbarkeitswertungen) — keine Teilmitteilung durch Aussonderung,
    solange das öffentliche Interesse nach Abs 4 nicht überwiegt (`Wertung.nein`). -/
theorem missbrauch_keine_teilmitteilung (l : SchrankenLage) (t : Teilbarkeit)
    (hm : l.abs1.offenbarMissbraeuchlich = .ja) (h4 : l.oeffentlichesInteresseUeberwiegt = .nein) :
    pruefeMitAussonderung l t = .vollAblehnungAbs1 := by
  have he : l.abs1.erfuellt = .ja := by
    unfold Abs1.erfuellt
    rw [hm]
    cases l.abs1.interneMitteilung <;> cases l.abs1.zuAllgemein <;> cases l.abs1.unabgeschlossen <;> rfl
  have hp : pruefeSchranken l = .ablehnbarAbs1 := abs1_gilt_auch_fuer_kerndaten l he h4
  have ha : l.abs1.aussonderbar = .nein := by
    unfold Abs1.aussonderbar
    rw [hm]
    cases l.abs1.zuAllgemein <;> cases l.abs1.interneMitteilung <;> cases l.abs1.unabgeschlossen <;> rfl
  unfold pruefeMitAussonderung
  rw [hp, ha]
  cases Wertung.und t.nurTeilBetroffen t.vonVornhereinTrennbar <;> rfl

/-- Definitionssatz (richtlinienkonforme Anwendung / Analogie zu VwGH Ra 2018/07/0346 L01, Ra 2019/05/0078 L09
    aus NÖ-Verfahren; entfaltet `pruefeMitAussonderung`): Sind geschützte und freie Daten nicht von vornherein
    trennbar (`vonVornhereinTrennbar = Wertung.nein`), begründet die bloße Möglichkeit aktiver Schwärzungen im
    Modell keine Pflicht zur Teilmitteilung. -/
theorem schwaerzung_allein_keine_teilmitteilungspflicht (l : SchrankenLage) (t : Teilbarkeit)
    (hv : t.vonVornhereinTrennbar = .nein) :
    pruefeMitAussonderung l t ≠ .teilmitteilung := by
  unfold pruefeMitAussonderung
  cases pruefeSchranken l <;>
    cases t.nurTeilBetroffen <;>
    cases l.abs1.aussonderbar <;>
    simp [hv, Wertung.und]

/-- Befund (Konsistenz mit § 4 Abs 2): Kerndaten ohne § 6 Abs 1-Grund (`abs1.erfuellt = Wertung.nein`) bleiben
    auch mit `pruefeMitAussonderung` (unabhängig von `t` und `oeffentlichesInteresseUeberwiegt`) stets voll
    mitzuteilen. -/
theorem kerndaten_bleiben_vollmitteilung (k : KernKategorie) (l : SchrankenLage) (t : Teilbarkeit)
    (hk : l.kern = .kern k) (h1 : l.abs1.erfuellt = .nein) :
    pruefeMitAussonderung l t = .vollMitteilung := by
  simp [pruefeMitAussonderung, kerndaten_verdraengen_abs2 k l hk h1]

/-- Gegenbeispiele und Nicht-Leerheit: Alle Ausgänge von `pruefeInterneMitteilung`,
    `pruefeDatenschutzNebenUIG` und `pruefeMitAussonderung` (einschließlich der offenen Ausgänge) werden
    erreicht. -/
example :
    let geheim : SchrankenLage :=
      { kern := .keine,
        abs1 := Abs1.keine,
        abs2 := { z4Geschaeftsgeheimnis :=
          { geschuetzt := .ja, rueckschlussMoeglich := .ja,
            nichtGeringfuegigerNachteil := .ja, blossAnsehensminderung := .nein } },
        oeffentlichesInteresseUeberwiegt := .nein }
    let intern : SchrankenLage :=
      { abs1 := { Abs1.keine with interneMitteilung := .ja },
        oeffentlichesInteresseUeberwiegt := .nein }
    let behoerdeOhneGesetz : Grundrecht.Eingriff :=
      { eingreifer := .behoerde, lebenswichtigesInteresse := .nein, zustimmung := .nein,
        ueberwiegendesInteresseEinesAnderen := .ja, gesetzNachArt8Emrk := .nein,
        besondersSchutzwuerdigeDaten := .nein, wichtigesOeffentlichesInteresseMitGarantien := .nein,
        gelindestesMittel := .ja }
    pruefeInterneMitteilung { verliessInterneSphaere := true, einzelfallGeprueft := true }
      = .keinTatbestand ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true }
      = .offenTatbestand ∧
    pruefeInterneMitteilung { haetteBereitgestelltWerdenMuessen := .nein,
                              einzelfallGeprueft := false, konkreteBeeintraechtigungAbsehbar := .ja }
      = .ablehnungNichtGetragen ∧
    pruefeInterneMitteilung { haetteBereitgestelltWerdenMuessen := .nein, einzelfallGeprueft := true }
      = .offenBeeintraechtigung ∧
    pruefeInterneMitteilung { haetteBereitgestelltWerdenMuessen := .nein, einzelfallGeprueft := true,
                              konkreteBeeintraechtigungAbsehbar := .ja,
                              abwaegungAbs4 := .ja } = .mitteilungWegenAbs4 ∧
    pruefeInterneMitteilung { haetteBereitgestelltWerdenMuessen := .nein, einzelfallGeprueft := true,
                              konkreteBeeintraechtigungAbsehbar := .ja,
                              verfahrenAbgeschlossen := true, abwaegungAbs4 := .nein } = .ablehnbar ∧
    pruefeInterneMitteilung { haetteBereitgestelltWerdenMuessen := .nein, ausExternerQuelle := true,
                              einzelfallGeprueft := true,
                              konkreteBeeintraechtigungAbsehbar := .ja, abwaegungAbs4 := .offen }
      = .offenAbwaegung ∧
    pruefeDatenschutzNebenUIG .keine .keine Grundrecht.beispielPrivat .offen = .keinPersonenbezug ∧
    pruefeDatenschutzNebenUIG .keine .offen Grundrecht.beispielPrivat .offen = .offenDatenschutz ∧
    pruefeDatenschutzNebenUIG .offen (.betroffen Grundrecht.beispielDatum) Grundrecht.beispielPrivat .offen
      = .offenDatenschutz ∧
    pruefeDatenschutzNebenUIG (.kern .zustandBestandteile) (.betroffen Grundrecht.beispielDatum)
      Grundrecht.beispielPrivat .offen = .kerndatenFreiNachDsg ∧
    pruefeDatenschutzNebenUIG (.kern .zustandBestandteile) (.betroffen Grundrecht.beispielDatum)
      behoerdeOhneGesetz .offen = .kerndatenOffenDsgVorbehalt ∧
    pruefeDatenschutzNebenUIG (.kern .emissionen) (.betroffen Grundrecht.beispielDatum)
      behoerdeOhneGesetz .offen = .emissionenOffenRlGegenDsg ∧
    pruefeDatenschutzNebenUIG (.kern .emissionen) (.betroffen Grundrecht.beispielDatum)
      { eingreifer := .behoerde } .offen = .offenDatenschutz ∧
    pruefeMitAussonderung {} {} = .offenTeilmitteilung ∧
    pruefeMitAussonderung { abs1 := Abs1.keine, abs2 := Abs2.keine } {} = .vollMitteilung ∧
    pruefeMitAussonderung geheim { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .ja }
      = .teilmitteilung ∧
    pruefeMitAussonderung geheim {} = .offenTeilmitteilung ∧
    pruefeMitAussonderung geheim { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .nein,
                                   nurDurchSchwaerzungTrennbar := .ja } = .vollAblehnungAbs2 ∧
    pruefeMitAussonderung intern { nurTeilBetroffen := .ja, vonVornhereinTrennbar := .ja }
      = .teilmitteilung ∧
    pruefeMitAussonderung intern { nurTeilBetroffen := .nein } = .vollAblehnungAbs1 := by
  decide

end AustrianLawLean.UIG.Schranken
