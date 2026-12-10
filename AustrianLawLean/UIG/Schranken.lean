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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §6" --gericht Vwgh` (25 Treffer, alle gelesen),
`"UIG §6 Abs1 Z1" --gericht Vwgh` (0 Treffer), `"UIG §6 Abs2 Z3" --gericht Vwgh` (2 Treffer),
`"32003L0004 Umweltinformationen-RL Art4 Abs4" --gericht Vwgh` (1 Treffer),
`"UmweltinformationsG Wr 2001 §6" --gericht Vwgh` (22 Treffer, erste 20 gelesen),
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
  geblieben“ (§ 6 Abs 1 Z 3 UIG) ist nur nach einem vorherigen Verbesserungsauftrag zulässig (`zuAllgemein`;
  im Modell geht `UIG.Zugang.entscheide` dem voraus: `praezisierungAuftragen`).
* **VwGH Ra 2018/07/0346** (24. 5. 2018, ECLI:AT:VWGH:2018:RA2018070346.L01) und **VwGH Ra 2019/05/0078**
  (25. 9. 2019, ECLI:AT:VWGH:2019:RA2019050078.L09), Rechtssätze zu Art 4 Abs 6 Aarhus-Konvention und
  Art 4 Abs 4 RL 2003/4/EG (Teilmitteilung und Aussonderung): Die unionsrechtlichen Vorschriften verpflichten
  eine Behörde zur auszugsweisen Herausgabe bei Vorliegen von Mitteilungsschranken (Art 4 Abs 1 lit d und e
  oder Abs 2 RL 2003/4/EG) nur im Fall der von vornherein gegebenen Möglichkeit der Aussonderung oder Trennung
  nicht geheimer Informationen von den geheim zu haltenden Teilen. Ein aktives Verändern der vorhandenen
  Informationen durch simple Schwärzungen ist nach diesen Rechtssätzen hingegen nicht vorgeschrieben; ist die
  Aussonderung nicht von vornherein möglich, besteht keine Pflicht zur auch nur auszugsweisen Herausgabe
  (`aussonderung_erzwingt_teilmitteilung_abs2`, `schwaerzung_allein_keine_teilmitteilungspflicht`).
* **VwGH Ra 2022/10/0193** (15. 5. 2023, ECLI:AT:VWGH:2023:RA2022100193.L02), **VwGH Ra 2022/10/0104**
  (18. 9. 2023, ECLI:AT:VWGH:2023:RA2022100104.L01) und **VwGH Ra 2022/10/0063** (25. 4. 2023,
  ECLI:AT:VWGH:2023:RA2022100063.L06 mit GRS Ra 2019/05/0078 RS 8) zum wortgleichen § 6 Abs 2 Z 3 und Abs 4
  Wr. UIG: Grundstücksadressen zu Baumfällungen (Rückführbarkeit über das Grundbuch nach § 1 Abs 1 DSG) sind
  personenbezogene Daten im Sinn des § 6 Abs 2 Z 3; besteht ein schutzwürdiges Geheimhaltungsinteresse nach
  DSGVO und DSG, ist nach § 6 Abs 4 eine Einzelfallabwägung unter enger Auslegung von Z 3 vorzunehmen.
  Zur Abgrenzung bei Kerndaten (§ 4 Abs 2) mit Personenbezug fand sich keine VwGH-Entscheidung; das Modell
  weist dort bei fehlender datenschutzrechtlicher Rechtfertigung nach § 1 Abs 2 DSG ehrlich
  `DatenschutzErgebnis.kerndatenOffenDsgVorbehalt` aus (`kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`).
* **BVwG W127 2304305-1** (10. 4. 2026, ECLI:AT:BVWG:2026:W127.2304305.1.01, Verwaltungsgericht, keine
  VwGH-Entscheidung zu § 6 Abs 1 Z 1 UIG im RIS) unter Heranziehung von **EuGH C-619/19** (20. 1. 2021,
  Land Baden-Württemberg, auch zitiert in VwGH Ra 2022/10/0063, ECLI:AT:VWGH:2023:RA2022100063.L02): Eine
  pauschale Berufung auf „interne Mitteilungen“ ohne Sichtung und konkrete Einzelfallprüfung trägt nicht;
  erforderlich ist die nachvollziehbare Darlegung einer konkret absehbaren, nicht bloß hypothetischen
  Beeinträchtigung (EuGH C-619/19 Rz 69) samt Prüfung der Trennbarkeit (Rz 66). Fertige Sachverständigengutachten
  sind nach VwGH 2006/07/0083 (ECLI:AT:VWGH:2008:2006070083.X03) und Ra 2023/05/0036
  (ECLI:AT:VWGH:2023:RA2023050036.L10) grundsätzlich Umweltinformationen und nicht schon mangels
  Veröffentlichung unabgeschlossen. Zur zeitlichen Grenze nach Verfahrensabschluss fehlen VwGH-Rechtssätze;
  das Modell stellt die Einzelfall-Abwägung nach Abschluss (EuGH C-619/19) einer strengen Gegenlesart gegenüber
  (`zeitgrenze_lesarten_weichen_ab`).

## Spannungen

### Informationen über Emissionen sind auch ohne Aggregierung frei zugänglich
**Art:** Unionsrecht

**Wortlaut:** § 4 Abs 2 Z 3 „Emissionen gemäß § 2 Z 2 in die Umwelt in zeitlich aggregierter oder statistisch dargestellter Form“ (`NOR40062555`)

**Rechtsprechung:** VwGH Ra 2020/07/0065 (6. 7. 2021), `ECLI:AT:VWGH:2021:RA2020070065.L03`: Die nationalen Behörden und Gerichte sind verpflichtet, die Einschränkung „in zeitlich aggregierter oder statistisch dargestellter Form“ „unangewendet zu lassen“; Informationen über Emissionen in die Umwelt unterliegen daher „dem freien Zugang“.

**Modell:** folgt der Rechtsprechung: Die Kategorie `KernKategorie.emissionen` hat keine Aggregierungsbedingung (`kerndaten_verdraengen_abs2` gilt für sie wie für jede Kerngruppe). Nach dem Wortlaut allein fielen nur aggregierte oder statistisch dargestellte Emissionsinformationen darunter, einzelne Messwerte unter § 6 Abs 2 Z 4.

### Teilmitteilung erfordert von vornherein gegebene Trennbarkeit, keine aktiven Schwärzungen
**Art:** Einschränkung

**Wortlaut:** § 5 Abs 3 Satz 1 „Die informationspflichtigen Stellen haben Umweltinformationen unter Bedachtnahme auf die Mitteilungsschranken und Ablehnungsgründe (§ 6) […] mitzuteilen.“ (`NOR40173087`)

**Rechtsprechung:** VwGH Ra 2018/07/0346 (24. 5. 2018), `ECLI:AT:VWGH:2018:RA2018070346.L01` (bestätigt in Ra 2019/05/0078, `ECLI:AT:VWGH:2019:RA2019050078.L09`): Art 4 Abs 4 RL 2003/4/EG verpflichtet zur teilweisen Bekanntgabe nur bei von vornherein gegebener Trennbarkeit; ein aktives Verändern der vorhandenen Informationen durch simple Schwärzungen ist nicht vorgeschrieben.

**Modell:** folgt dem VwGH in `pruefeMitAussonderung`: Nur bei `vonVornhereinTrennbar = true` (und aussonderbarem Tatbestand: § 6 Abs 1 Z 1, Z 4 oder § 6 Abs 2) entsteht `TeilmitteilungErgebnis.teilmitteilung`; bloße Schwärzbarkeit (`nurDurchSchwaerzungTrennbar = true`, `vonVornhereinTrennbar = false`) löst keine Teilmitteilungspflicht aus (`schwaerzung_allein_keine_teilmitteilungspflicht`).

## Befunde

* **Kerndaten brechen die Ablehnungsgründe des § 6 Abs 2 (`kerndaten_verdraengen_abs2`):** Informationen über
  den Zustand von Umweltbestandteilen, Lärm/Strahlen, Emissionen (nach VwGH Ra 2020/07/0065 auch nicht
  aggregiert, siehe Spannungen), Grenzwertüberschreitungen und aggregierten Ressourcenverbrauch (§ 4 Abs 2)
  können nicht auf die Gründe des § 6 Abs 2 gestützt verweigert werden: Geschäfts- und Betriebsgeheimnisse
  (Z 4), geistiges Eigentum (Z 5), laufende Gerichtsverfahren (Z 7), Vertraulichkeit personenbezogener Daten
  (Z 3) und die übrigen. § 6 Abs 1 und die Abwägung nach Abs 4 bleiben. Im IFG gibt es diesen Vorrang nicht:
  Dort wägt § 6 Abs 1 IFG bei jeder Information ab (`IFG.Geheimhaltung`).
* **DSG und DSGVO neben § 6 Abs 2 Z 3 UIG (`allgemein_verfuegbare_daten_auch_im_uig_frei`,
  `kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`, `nicht_kerndaten_personenbezogen_z3_und_abs4`):**
  Bei Nicht-Kerndaten greift § 6 Abs 2 Z 3 UIG nur, soweit nach § 1 Abs 1 DSG (allgemeine Verfügbarkeit und
  Rückführbarkeit, VwGH Ra 2022/10/0063 L06) ein schutzwürdiges Interesse besteht, und mündet in die
  Einzelfallabwägung des § 6 Abs 4 (VwGH Ra 2022/10/0193 L02). Bei Kerndaten nach § 4 Abs 2 UIG sperrt
  § 6 Abs 2 Z 3 nicht; treffen sie dennoch personenbezogene Daten mit schutzwürdigem Interesse, prüft
  `pruefeDatenschutzNebenUIG` den Eingriff zusätzlich am Grundrecht des § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile`)
  und meldet bei unzulässigem Eingriff mangels VwGH-Judikatur ehrlich `kerndatenOffenDsgVorbehalt`.
* **Interne Mitteilungen nach § 6 Abs 1 Z 1 UIG (`pauschale_ablehnung_nie_zulaessig`,
  `externes_gutachten_keine_interne_mitteilung`, `ohne_abwaegung_offen`, `zeitgrenze_lesarten_weichen_ab`):**
  Eine pauschale Ablehnung ohne Sichtung und konkrete Beeinträchtigungsprüfung trägt § 6 Abs 1 Z 1 nicht
  (BVwG W127 2304305-1 mit EuGH C-619/19); externe oder fertige, nach außen gelangte Gutachten fallen nicht
  unter Z 1; fehlt die Einzelfallabwägung nach Abs 4, bleibt das Ergebnis offen. Nach Abschluss des Verfahrens
  weichen die Einzelfall-Lesart (EuGH C-619/19) und die strenge Gegenlesart (automatisches Ende mit Abschluss)
  voneinander ab.
* **Teilmitteilung und Aussonderung nach § 5 Abs 3 UIG (`aussonderung_erzwingt_teilmitteilung_abs2`,
  `aussonderung_erzwingt_teilmitteilung_z1_z4`, `missbrauch_keine_teilmitteilung`,
  `schwaerzung_allein_keine_teilmitteilungspflicht`):** Betrifft ein Ablehnungsgrund nach § 6 Abs 2 oder eine
  Mitteilungsschranke nach § 6 Abs 1 Z 1 oder Z 4 nur einen Teil der Informationen und ist der freie Teil von
  vornherein trennbar, darf das Begehren nicht pauschal abgelehnt werden, sondern ist teilweise mitzuteilen
  (Art 4 Abs 4 RL 2003/4/EG, VwGH Ra 2018/07/0346 L01). Bei Missbrauch oder zu allgemeinem Begehren (Z 2, Z 3)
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
`pauschale_ablehnung_nie_zulaessig` und `externes_gutachten_keine_interne_mitteilung` entfalten `schutzwuerdig`,
`pruefeSchranken` und `pruefeInterneMitteilung`; `kerndaten_verdraengen_abs2` ebenso, trägt aber als Aussage die
Rangfolge, die der Rechtssatz (L06) vorgibt. Nicht-trivial sind die Verknüpfungen mit `DSG.Grundrecht`
(`allgemein_verfuegbare_daten_auch_im_uig_frei`, `kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen`) und
die Abgrenzungssätze zur Teilmitteilung (`aussonderung_erzwingt_teilmitteilung_abs2`,
`aussonderung_erzwingt_teilmitteilung_z1_z4`, `missbrauch_keine_teilmitteilung`).

**Annahmen:** (1) Ob ein Ablehnungsgrund nach Abs 1 oder Abs 2 Z 1, 2, 5, 6, 7 negative Auswirkungen
hat und wie die Interessenabwägung des Abs 4 im Einzelfall ausgeht, sind Parameter. (2) `pruefeSchranken`
betrachtet die ungeteilte Information; die Aussonderung abtrennbarer Teile modelliert `pruefeMitAussonderung`
nach VwGH Ra 2018/07/0346 L01 (von vornherein gegebene Trennbarkeit als Parameter). (3) Die Äußerungsfrist des
§ 7 Abs 1 wird als 14 Tage gelesen (siehe oben, Lesart). (4) Bei `pruefeDatenschutzNebenUIG` wird neben § 6
Abs 2 Z 3 UIG die Eingriffsrechtfertigung nach § 1 Abs 2 DSG (`DSG.Grundrecht.beurteile`) herangezogen;
Detailfragen der Art 6 und 86 DSGVO sind nicht eigens formalisiert.

## Nicht modelliert

* In-camera-Prüfung, konkrete Gewichtung der Einzelfallabwägung nach § 6 Abs 4 (einschließlich kumulierter
  Abwägung mehrerer Gründe nach EuGH C-71/10 / VwGH Ra 2023/05/0036 L07 und L08) sowie strafrechtliche und
  disziplinarrechtliche Folgen außerhalb des UIG.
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
      Daten. -/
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

/-! ## Vertiefung § 6 Abs 1 Z 1 UIG: „interne Mitteilungen“ (enge Auslegung, Gutachten, Zeitgrenze) -/

/-- Kriterien für die Prüfung einer „internen Mitteilung“ nach § 6 Abs 1 Z 1 iVm Abs 4 UIG
    (BVwG W127 2304305-1 unter Heranziehung von EuGH C-619/19; VwGH 2006/07/0083 und Ra 2023/05/0036
    zu Gutachten). -/
structure InterneMitteilungPruefung where
  /-- Hat die Mitteilung die interne Sphäre der Behörde bereits verlassen (etwa Übermittlung an Dritte oder
      Veröffentlichung)? Dann liegt keine interne Mitteilung mehr vor. -/
  verliessInterneSphaere : Bool := false
  /-- Handelt es sich um ein externes oder fertiges, nach außen bzw. als Entscheidungsgrundlage bestimmtes
      Sachverständigengutachten (kein rein interner Entwurf; vgl. VwGH 2006/07/0083 X03, Ra 2023/05/0036 L10)? -/
  externesOderFertigesGutachten : Bool := false
  /-- Hat die Stelle das konkrete Material tatsächlich gesichtet und einzelfallbezogen geprüft
      (BVwG W127 2304305-1: keine pauschale Berufung auf § 6 Abs 1 Z 1)? -/
  einzelfallGeprueft : Bool := true
  /-- Ist eine konkrete, tatsächliche und angemessen absehbare (nicht bloß hypothetische) Beeinträchtigung
      der internen Kommunikation dargelegt (BVwG W127 2304305-1 mit EuGH C-619/19 Rz 69)? -/
  konkreteBeeintraechtigungAbsehbar : Bool := false
  /-- Ist das zugrunde liegende Verwaltungsverfahren bereits abgeschlossen (zeitliche Komponente)? -/
  verfahrenAbgeschlossen : Bool := false
  /-- Ergebnis der Einzelfallabwägung nach § 6 Abs 4 UIG (`some true`: öffentliches Interesse überwiegt;
      `some false`: Geheimhaltungsinteresse überwiegt auch unter Berücksichtigung des Zeitablaufs;
      `none`: Abwägung nicht getroffen oder offen). -/
  abwaegungAbs4 : Option Bool := none
  deriving DecidableEq, Repr

/-- Ergebnis der vertieften Prüfung nach § 6 Abs 1 Z 1 iVm Abs 4 UIG. -/
inductive InterneMitteilungErgebnis where
  /-- Kein tragfähiger Z-1-Tatbestand (Sphäre verlassen, externes/fertiges Gutachten oder bloß pauschale bzw.
      hypothetische Behauptung). -/
  | keinTatbestand
  /-- Das öffentliche Interesse an der Bekanntgabe überwiegt nach § 6 Abs 4 UIG. -/
  | mitteilungWegenAbs4
  /-- Ablehnung nach § 6 Abs 1 Z 1 zulässig (konkret geprüft, absehbare Beeinträchtigung, Geheimhaltungsinteresse
      überwiegt nach § 6 Abs 4). -/
  | ablehnbar
  /-- Tatbestand liegt vor, aber die Einzelfallabwägung nach § 6 Abs 4 (einschließlich Zeitablauf) ist offen. -/
  | offenAbwaegung
  deriving DecidableEq, Repr

/-- Lesart zur zeitlichen Grenze nach Abschluss des Verfahrens (keine VwGH-Entscheidung zu § 6 Abs 1 Z 1 im RIS). -/
inductive ZeitgrenzeLesart where
  /-- Einzelfallprüfung auch nach Abschluss des Verfahrens (Linie EuGH C-619/19: kein automatisches Erlöschen
      mit Verfahrensabschluss, aber Zeitablauf in der Abwägung nach § 6 Abs 4 zu gewichten). -/
  | einzelfallNachAbschluss
  /-- Enge Gegenlesart: Mit Abschluss des Verfahrens endet der Schutz interner Mitteilungen automatisch. -/
  | automatischesEndeNachAbschluss
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 1 iVm Abs 4 UIG (Grundmodell nach BVwG W127 2304305-1 und EuGH C-619/19): Eine pauschale oder
    hypothetische Berufung auf „interne Mitteilungen“ trägt nicht; ohne Abwägung nach Abs 4 bleibt das Ergebnis
    ehrlich `offenAbwaegung`. -/
def pruefeInterneMitteilung (p : InterneMitteilungPruefung) : InterneMitteilungErgebnis :=
  if p.verliessInterneSphaere || p.externesOderFertigesGutachten then .keinTatbestand
  else if !p.einzelfallGeprueft || !p.konkreteBeeintraechtigungAbsehbar then .keinTatbestand
  else match p.abwaegungAbs4 with
    | some true => .mitteilungWegenAbs4
    | some false => .ablehnbar
    | none => .offenAbwaegung

/-- Vergleich der beiden zeitlichen Lesarten nach Abschluss des Verwaltungsverfahrens. -/
def pruefeInterneMitteilungMitZeitLesart (z : ZeitgrenzeLesart) (p : InterneMitteilungPruefung) :
    InterneMitteilungErgebnis :=
  match z with
  | .einzelfallNachAbschluss => pruefeInterneMitteilung p
  | .automatischesEndeNachAbschluss =>
      if p.verfahrenAbgeschlossen then .keinTatbestand else pruefeInterneMitteilung p

/-- Definitionssatz zu BVwG W127 2304305-1: Ohne konkrete Einzelfallprüfung (Sichtung) oder ohne absehbare
    Beeinträchtigung greift § 6 Abs 1 Z 1 UIG nie. -/
theorem pauschale_ablehnung_nie_zulaessig (p : InterneMitteilungPruefung)
    (h : p.einzelfallGeprueft = false) :
    pruefeInterneMitteilung p = .keinTatbestand := by
  unfold pruefeInterneMitteilung
  split
  · rfl
  · simp [h]

/-- Definitionssatz (Abgrenzung zu Gutachten): Ein externes oder fertiges Sachverständigengutachten fällt
    nicht unter die Mitteilungsschranke für interne Mitteilungen. -/
theorem externes_gutachten_keine_interne_mitteilung (p : InterneMitteilungPruefung)
    (h : p.externesOderFertigesGutachten = true) :
    pruefeInterneMitteilung p = .keinTatbestand := by
  simp [pruefeInterneMitteilung, h]

/-- Befund (§ 6 Abs 4 UIG): Fehlt die Einzelfallabwägung (`abwaegungAbs4 = none`), führt `pruefeInterneMitteilung`
    niemals zur Ablehnung (`ablehnbar`). -/
theorem ohne_abwaegung_offen (p : InterneMitteilungPruefung) (h : p.abwaegungAbs4 = none) :
    pruefeInterneMitteilung p ≠ .ablehnbar := by
  unfold pruefeInterneMitteilung
  split
  · decide
  · split
    · decide
    · simp [h]

/-- Befund (zeitliche Grenze nach Verfahrensabschluss): Ist das Verfahren abgeschlossen und bejaht eine
    Einzelfallabwägung weiterhin eine absehbare Beeinträchtigung, weichen die EuGH-C-619/19-Lesart und die
    enge Gegenlesart voneinander ab. -/
theorem zeitgrenze_lesarten_weichen_ab :
    let p : InterneMitteilungPruefung :=
      { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
        verfahrenAbgeschlossen := true, abwaegungAbs4 := some false }
    pruefeInterneMitteilungMitZeitLesart .einzelfallNachAbschluss p = .ablehnbar ∧
    pruefeInterneMitteilungMitZeitLesart .automatischesEndeNachAbschluss p = .keinTatbestand := by
  decide

/-! ## Vertiefung DSG und DSGVO neben § 6 Abs 2 Z 3 UIG -/

/-- Ergebnis der datenschutzrechtlichen Prüfung neben § 4 Abs 2 und § 6 Abs 2 Z 3 UIG. -/
inductive DatenschutzErgebnis where
  /-- Keine personenbezogenen Daten betroffen. -/
  | keinPersonenbezug
  /-- Personenbezogene Daten ohne schutzwürdiges Geheimhaltungsinteresse nach § 1 Abs 1 Satz 2 DSG
      (allgemein verfügbar oder nicht rückführbar; vgl. VwGH Ra 2022/10/0063 L06). -/
  | keinSchutzwuerdigesInteresse
  /-- Nicht-Kerndaten mit schutzwürdigem Geheimhaltungsinteresse: Ablehnungsgrund nach § 6 Abs 2 Z 3 UIG
      greift, vorbehaltlich der Einzelfallabwägung nach § 6 Abs 4 UIG (VwGH Ra 2022/10/0193 L02). -/
  | z3AbwaegungUIG (mitteilungWegenAbs4 : Bool)
  /-- Kerndaten (§ 4 Abs 2 UIG) mit Personenbezug, bei denen der Eingriff auch nach § 1 Abs 2 DSG
      (`DSG.Grundrecht.beurteile`) zulässig ist. -/
  | kerndatenFreiNachDsg
  /-- Kerndaten (§ 4 Abs 2 UIG) mit schutzwürdigem Personenbezug ohne festgestellte Zulässigkeit nach
      § 1 Abs 2 DSG: § 6 Abs 2 Z 3 UIG gilt zwar nicht, das Verhältnis zum Verfassungsgrundrecht des § 1 DSG
      und zur DSGVO (Art 6, 86) ist aber im VwGH nicht entschieden (`offen`). -/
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
        | some _ =>
            match Grundrecht.beurteile d eingriff with
            | .zulaessig | .keinGeheimhaltungsanspruch => .kerndatenFreiNachDsg
            | .unzulaessig => .kerndatenOffenDsgVorbehalt

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG): Allgemein verfügbare personenbezogene Daten
    (etwa öffentlich zugängliche Registerdaten) tragen im UIG ebenso wenig ein Geheimhaltungsinteresse wie
    im IFG (`DSG.Grundrecht.interesseBesteht` liefert `false`). -/
theorem allgemein_verfuegbare_daten_auch_im_uig_frei (k : Option KernKategorie) (d : Grundrecht.Datum)
    (e : Grundrecht.Eingriff) (a4 : Bool) (h : d.allgemeinVerfuegbar = true) :
    pruefeDatenschutzNebenUIG k (some d) e a4 = .keinSchutzwuerdigesInteresse := by
  simp [pruefeDatenschutzNebenUIG, Grundrecht.interesseBesteht, h]

/-- Befund (§ 6 Abs 2 Z 3 UIG iVm § 1 Abs 1 Satz 2 DSG): Nicht auf Betroffene rückführbare Daten lösen keinen
    Datenschutzvorbehalt nach § 6 Abs 2 Z 3 UIG aus. -/
theorem nicht_rueckfuehrbare_daten_kein_z3_grund (d : Grundrecht.Datum)
    (h : d.nichtRueckfuehrbar = true) :
    ({ z3PersonenDaten := some d } : Abs2).grundVorhanden = false := by
  simp [Abs2.grundVorhanden, Grundrecht.interesseBesteht, Geschaeftsgeheimnis.schutzwuerdig, h]

/-- Befund (§ 4 Abs 2 UIG gegen § 1 Abs 2 DSG): Betreffen Kerndaten (z. B. Emissionsdaten) schutzwürdige
    personenbezogene Daten und greift eine Behörde ohne Zustimmung, ohne lebenswichtiges Interesse und ohne
    ausreichende Eingriffsgrundlage nach Art 8 Abs 2 EMRK ein, meldet `pruefeDatenschutzNebenUIG` ehrlich
    `kerndatenOffenDsgVorbehalt` statt bedingungsloser Freigabe. -/
theorem kerndaten_mit_personenbezug_ohne_dsg_zulassung_offen (k : KernKategorie) (d : Grundrecht.Datum)
    (e : Grundrecht.Eingriff) (a4 : Bool)
    (hd : Grundrecht.interesseBesteht d = true) (hb : e.eingreifer = .behoerde)
    (hl : e.lebenswichtigesInteresse = false) (hz : e.zustimmung = false)
    (hg : e.gesetzNachArt8Emrk = false) :
    pruefeDatenschutzNebenUIG (some k) (some d) e a4 = .kerndatenOffenDsgVorbehalt := by
  have hunz := Grundrecht.behoerde_braucht_gesetz d e hd hb hl hz hg
  simp [pruefeDatenschutzNebenUIG, hd, hunz]

/-- Rechtsprechungssatz (VwGH Ra 2022/10/0193 L02, Ra 2022/10/0104 L01): Bei Nicht-Kerndaten mit
    schutzwürdigem Personenbezug (z. B. über das Grundbuch rückführbare Grundstücksadressen) greift § 6 Abs 2
    Z 3 UIG und führt in die Einzelfallabwägung nach § 6 Abs 4 UIG. -/
theorem nicht_kerndaten_personenbezogen_z3_und_abs4 :
    let grundstueck : Grundrecht.Datum :=
      { schutzwuerdigesInteresse := true, allgemeinVerfuegbar := false, nichtRueckfuehrbar := false }
    pruefeDatenschutzNebenUIG none (some grundstueck) Grundrecht.beispielPrivat false = .z3AbwaegungUIG false ∧
    pruefeDatenschutzNebenUIG none (some grundstueck) Grundrecht.beispielPrivat true = .z3AbwaegungUIG true := by
  decide

/-! ## Vertiefung § 5 Abs 3 UIG: Teilmitteilung und Aussonderung (VwGH Ra 2018/07/0346, Ra 2019/05/0078) -/

/-- Trennbarkeit geschützter und nicht geschützter Bestandteile nach § 5 Abs 3 UIG iVm Art 4 Abs 4
    RL 2003/4/EG und VwGH Ra 2018/07/0346 L01 sowie Ra 2019/05/0078 L09. -/
structure Teilbarkeit where
  /-- Trifft die Mitteilungsschranke oder der Ablehnungsgrund nur auf einen Teil der begehrten Informationen zu? -/
  nurTeilBetroffen : Bool := false
  /-- Sind die freien Daten von den geheim zu haltenden Daten von vornherein ohne Beeinträchtigung der
      Vertraulichkeit aussonderbar oder trennbar (VwGH Ra 2018/07/0346 L01)? -/
  vonVornhereinTrennbar : Bool := false
  /-- Wäre eine Trennung nur durch aktives Verändern der vorhandenen Informationen mittels simpler Schwärzungen
      möglich? Nach VwGH Ra 2018/07/0346 L01 begründet das allein keine Herausgabepflicht (Feld wird von
      `pruefeMitAussonderung` absichtlich nicht als Trennbarkeit gewertet). -/
  nurDurchSchwaerzungTrennbar : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Schrankenprüfung mit Berücksichtigung von Teilmitteilung und Aussonderung (§ 5 Abs 3 UIG,
    Art 4 Abs 4 RL 2003/4/EG). -/
inductive TeilmitteilungErgebnis where
  /-- Alle begehrten Informationen sind vollständig mitzuteilen. -/
  | vollMitteilung
  /-- Nur der nicht geschützte, von vornherein trennbare Teil ist mitzuteilen; der geschützte Teil wird
      ausgesondert (VwGH Ra 2018/07/0346 L01, Art 4 Abs 4 RL 2003/4/EG). -/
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

/-- § 5 Abs 3 UIG iVm Art 4 Abs 4 RL 2003/4/EG und VwGH Ra 2018/07/0346 L01: Prüft, ob statt pauschaler
    Ablehnung eine Teilmitteilung der von vornherein trennbaren freien Teile geboten ist. -/
def pruefeMitAussonderung (l : SchrankenLage) (t : Teilbarkeit) : TeilmitteilungErgebnis :=
  match pruefeSchranken l with
  | .frei => .vollMitteilung
  | .ablehnbarAbs1 =>
      if t.nurTeilBetroffen && t.vonVornhereinTrennbar && l.abs1.aussonderbar then .teilmitteilung
      else .vollAblehnungAbs1
  | .ablehnbarAbs2 =>
      if t.nurTeilBetroffen && t.vonVornhereinTrennbar then .teilmitteilung
      else .vollAblehnungAbs2

/-- Rechtsprechungssatz (§ 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG, VwGH Ra 2018/07/0346 L01): Greift ein
    Ablehnungsgrund nach § 6 Abs 2 nur für einen Teil und sind die freien Daten von vornherein trennbar,
    ist statt pauschaler Ablehnung eine Teilmitteilung geschuldet. -/
theorem aussonderung_erzwingt_teilmitteilung_abs2 (l : SchrankenLage) (t : Teilbarkeit)
    (h2 : pruefeSchranken l = .ablehnbarAbs2)
    (ht : t.nurTeilBetroffen = true) (hv : t.vonVornhereinTrennbar = true) :
    pruefeMitAussonderung l t = .teilmitteilung := by
  simp [pruefeMitAussonderung, h2, ht, hv]

/-- Rechtsprechungssatz (§ 5 Abs 3 UIG, Art 4 Abs 4 RL 2003/4/EG): Auch bei internen Mitteilungen (§ 6 Abs 1
    Z 1) oder unabgeschlossenem Material (§ 6 Abs 1 Z 4) ohne Missbrauch oder Unbestimmtheit führt die von
    vornherein gegebene Trennbarkeit zur Teilmitteilung statt zur Vollablehnung. -/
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

/-- Rechtsprechungssatz (VwGH Ra 2018/07/0346 L01, Ra 2019/05/0078 L09): Sind geschützte und freie Daten
    nicht von vornherein trennbar, begründet die bloße Möglichkeit aktiver Schwärzungen nach der
    VwGH-Rechtsprechung keine Pflicht zur Teilmitteilung. -/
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
    pruefeInterneMitteilung { einzelfallGeprueft := false, konkreteBeeintraechtigungAbsehbar := true }
      = .keinTatbestand ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
                              abwaegungAbs4 := some true } = .mitteilungWegenAbs4 ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
                              abwaegungAbs4 := some false } = .ablehnbar ∧
    pruefeInterneMitteilung { einzelfallGeprueft := true, konkreteBeeintraechtigungAbsehbar := true,
                              abwaegungAbs4 := none } = .offenAbwaegung ∧
    pruefeDatenschutzNebenUIG none none Grundrecht.beispielPrivat false = .keinPersonenbezug ∧
    pruefeDatenschutzNebenUIG (some .emissionen) (some Grundrecht.beispielDatum)
      Grundrecht.beispielPrivat false = .kerndatenFreiNachDsg ∧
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
