import AustrianLawLean.EO.Uebergang497
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Mahnverfahren245
import AustrianLawLean.ZPO.Wechselmandat555
import AustrianLawLean.ZPO.Unterlassungsauftrag549
import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.ZPO.Vergleich204
import AustrianLawLean.AbgEO.Vollstreckbarkeit

/-!
# Exekutionstitel (§§ 1 und 2 EO)

Das Modul erfasst die Exekutionstitel der EO: dass die Durchsetzung von Geldforderungen, Handlungen, Duldungen und Unterlassungen durch gerichtliche Exekution einen Exekutionstitel voraussetzt (§ 1 Satz 1), die Liste der im Inland errichteten Akte und Urkunden (§ 1 Z 1 bis 18) je mit den Voraussetzungen, die die Ziffer nennt (Rechtskraft, Vollstreckbarkeit, Ausschluss eines Rechtszugs oder Rechtsmittels, keine rechtzeitigen Einwendungen, kein Einspruch mehr, Überweisung der Exekution an die ordentlichen Gerichte), und die Gleichstellung ausländischer Akte (§ 2). Die Fristen für Einwendungen und Einspruch (Z 2 bis 4) rechnet es über die ZPO-Module (`ZPO.Wechselmandat555`, `ZPO.Unterlassungsauftrag549`, `ZPO.Mahnverfahren245`, `ZPO.Aufkuendigung560`), den Vergleich vor dem Gerichtskommissär gleicht es mit `ZPO.Vergleich204` ab. Die Rechtsprechung (Leistungsbefehl, Notar als Gerichtskommissär, Inhalt des Rückstandsausweises) steht als eigene Sicht neben dem Wortlaut.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 1 (`NOR40237063`), § 2 (`NOR40233489`).

Frühere Fassung (Geltung bis 30. September 2014 nach RIS, abgefragt mit diesem Stichtag): § 1 Z 8 lautete (`NOR40148270`): „rechtskräftige Erkenntnisse der Strafgerichte, welche über die Kosten des Strafverfahrens oder über die privatrechtlichen Ansprüche ergehen oder eine bestellte Sicherheit für verfallen erklären;“. Zum Übergang § 497 Abs 2 (`NOR40233960`, in `Uebergang497`).

Zitate:
* **§ 1 EO:**
  * § 1 Satz 1: „Die Durchsetzung von Geldforderungen sowie von Handlungen, Duldungen oder Unterlassungen durch gerichtliche Exekution setzt einen Exekutionstitel voraus.“
  * § 1 Satz 2: „Exekutionstitel im Sinne des gegenwärtigen Gesetzes sind die nachfolgenden im Inland errichteten Akte und Urkunden:“
  * § 1 Z 1: „Endurteile und andere in Streitsachen ergangene Urteile und Beschlüsse der Zivilgerichte, wenn ein weiterer Rechtszug dagegen ausgeschlossen oder doch ein die Exekution hemmendes Rechtsmittel nicht gewährt ist;“
  * § 1 Z 2: „Zahlungsaufträge, die im Wechselverfahren erlassen wurden, wenn gegen sie nicht rechtzeitig Einwendungen erhoben worden sind, sowie Unterlassungsaufträge nach § 549 ZPO, gegen die nicht rechtzeitig Einwendungen erhoben oder denen vorläufige Vollstreckbarkeit zuerkannt wurde;“
  * § 1 Z 3: „die im Mahnverfahren erlassenen Zahlungsbefehle, welche einem Einspruch nicht mehr unterliegen;“
  * § 1 Z 4: „gerichtliche Aufkündigungen eines Bestandvertrages über Grundstücke, Gebäude und andere unbewegliche oder gesetzlich für unbeweglich erklärte Sachen, über Schiffmühlen und auf Schiffen errichtete Bauwerke, wenn gegen die Aufkündigung nicht rechtzeitig Einwendungen erhoben worden sind, sowie unter der gleichen Voraussetzung die gerichtlichen Aufträge zur Übergabe oder Übernahme des Bestandgegenstandes;“
  * § 1 Z 5: „Vergleiche, welche über privatrechtliche Ansprüche vor Zivil- oder Strafgerichten abgeschlossen wurden;“
  * § 1 Z 6: „in Verfahren außer Streitsachen ergangene Beschlüsse, soweit sie nach den dafür geltenden Vorschriften vollstreckbar sind;“
  * § 1 Z 7: „die im Insolvenzverfahren ergangenen rechtskräftigen gerichtlichen Beschlüsse und die amtlichen Eintragungen in das im Insolvenzverfahren angelegte Anmeldungsverzeichnis, soweit sie nach § 61 IO vollstreckbar sind;“
  * § 1 Z 8: „rechtskräftige Erkenntnisse der Strafgerichte, welche den Verfall, den erweiterten Verfall, die Konfiskation oder die Einziehung von Vermögenswerten oder Gegenständen aussprechen oder über die Einziehung oder die Verwertung sichergestellter oder beschlagnahmter Vermögenswerte (§ 115a StPO), über die Vollstreckung einer ausländischen Entscheidung in Strafsachen betreffend vermögensrechtliche Anordnungen (§ 65 ARHG, § 52d EU-JZG), über die Kosten des Strafverfahrens oder über die privatrechtlichen Ansprüche ergehen oder eine bestellte Sicherheit für verfallen erklären;“
  * § 1 Z 9: „rechtskräftige Beschlüsse und Entscheidungen der Zivil- und Strafgerichte, wodurch gegen Parteien oder deren Vertreter Geldstrafen oder Geldbußen verhängt werden;“
  * § 1 Z 10: „Entscheidungen der Verwaltungsbehörden über privatrechtliche Ansprüche, soweit sie nach den dafür geltenden Vorschriften vollstreckbar sind und die Exekution durch gesetzliche Bestimmungen den ordentlichen Gerichten überwiesen ist;“
  * § 1 Z 11: „Bescheide der Versicherungsträger (§ 66 ASGG), mit denen Leistungen zuerkannt oder zurückgefordert werden;“
  * § 1 Z 12: „Bescheide der Verwaltungsbehörden sowie Erkenntnisse und Beschlüsse der Verwaltungsgerichte, des Verwaltungsgerichtshofes und des Verfassungsgerichtshofes, soweit sie nach den dafür geltenden Vorschriften vollstreckbar sind und die Exekution durch gesetzliche Bestimmungen den ordentlichen Gerichten überwiesen ist;“
  * § 1 Z 13: „die über direkte Steuern, Gebühren und Sozialversicherungsbeiträge sowie über Landes-, Bezirks- und Gemeindezuschläge ausgefertigten, nach den darüber bestehenden Vorschriften vollstreckbaren Zahlungsaufträge und Rückstandsausweise;“
  * § 1 Z 14: „Entscheidungen der in Z 10 und 12 genannten Verwaltungsbehörden und Gerichte, mit denen Geldstrafen, Geldbußen oder der Ersatz der Kosten eines Verfahrens auferlegt wird, soweit sie nach den dafür geltenden Vorschriften vollstreckbar sind und die Exekution durch gesetzliche Bestimmungen den ordentlichen Gerichten überwiesen ist;“
  * § 1 Z 15: „Vergleiche, welche vor einem Gemeindevermittlungsamte oder vor anderen zur Aufnahme von Vergleichen berufenen öffentlichen Organen abgeschlossen wurden, falls denselben durch die bestehenden Vorschriften die Wirkung eines gerichtlichen Vergleiches beigelegt ist;“
  * § 1 Z 16: „die einer Anfechtung vor einer höheren schiedsgerichtlichen Instanz nicht mehr unterliegenden Sprüche von Schiedsrichtern und Schiedsgerichten und die vor diesen abgeschlossenen Vergleiche;“
  * § 1 Z 17: „die in § 3 NO bezeichneten Notariatsakt;“
  * § 1 Z 18: „die im Restrukturierungsverfahren ergangenen rechtskräftigen Beschlüsse, mit denen dem Schuldner die Zahlung der Entlohnung des Restrukturierungsbeauftragten (§ 15 Abs. 3 ReO), der Belohnung der Gläubigerschutzverbände (§ 31 Abs. 2 ReO) oder eines Ausgleichs für finanzielle Verluste eines Gläubigers (§ 40 Abs. 5 ReO) aufgetragen wird.“
* **§ 2 EO:**
  * § 2 Abs 1: „Den in § 1 Z 1 bis 10 und 12 bis 15 bezeichneten, im Inland errichteten Akten und Urkunden stehen in Ansehung der Exekution die gleichartigen Akte und Urkunden jener Behörden oder öffentlichen Organe gleich, welche sich zwar im Ausland befinden, aber einer inländischen Behörde unterstehen.“
  * § 2 Abs 2: „Den in § 1 genannten Akten und Urkunden stehen auch solche Akte und Urkunden gleich, die zwar im Ausland errichtet wurden, aber aufgrund einer völkerrechtlichen Vereinbarung oder eines Rechtsakts der Europäischen Union ohne gesonderte Vollstreckbarerklärung zu vollstrecken sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 1 (171 Treffer; nur die ersten zehn gelesen, die übrigen 161 nicht gelesen), § 2 (3 Treffer, alle gelesen). Aus der Abfrage zu § 3 (76 Treffer) sind zwei Rechtssätze zum maßgeblichen Zeitpunkt hier angewandt. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 1, OGH **RS0134949** (`ECLI:AT:OGH0002:2024:RS0134949`, 3Ob178/24h; 11Os29/26p; 2026-08-25): »Ein Verfallserkenntnis, wonach "ein Geldbetrag von EUR [...] für verfallen erklärt wird", ist nicht unmittelbar exequierbar.« Einordnung: Betrifft § 1 Z 8; der Rechtssatz nennt den Grund nicht. Im Modell ist das ein Erkenntnis ohne Leistungsbefehl (Folgerung, `titel1` in der Sicht der Rechtsprechung mit Leistungsbefehl `nein`).
* § 1, OGH **RS0000010** (`ECLI:AT:OGH0002:1976:RS0000010`, 5Ob681/76; 1Ob654/80; 10Ob517/87 (10Ob518/87); 1Ob546/92; 1Ob93/23t; 6Ob213/24b; 2026-01-28): »Entscheidet der Streitrichter über einen ins Exekutionsverfahren gehörenden Fall, liegt der Nichtigkeitsgrund nach § 477 Abs 1 Z 6 ZPO vor (JBl 1961,287).« Einordnung: Abgrenzung von Streit- und Exekutionsverfahren (Rechtsweg, Nichtigkeit); nicht modelliert.
* § 1, OGH **RS0000260** (`ECLI:AT:OGH0002:1953:RS0000260`, 1Ob138/53; 3Ob32/05k; 3Ob208/25x; 2026-01-27): »Vergleiche, die vor dem Notar als Gerichtskommissär abgeschlossen wurden, sind nicht als gerichtliche Vergleiche anzusehen und daher keine Exekutionstitel.« Einordnung: Zu § 1 Z 5; `titel1` in der Sicht der Rechtsprechung `ausgeschlossen` (siehe Spannungen); Abgleich mit `ZPO.Vergleich204.gerichtlicherVergleichAlsTitel` in `vergleich1_wie_204`.
* § 1, OGH **RS0000187** (`ECLI:AT:OGH0002:1957:RS0000187`, 2Ob329/57; 3Ob87/72; 3Ob105/72; 3Ob81/78; 3Ob72/81; 3Ob167/84; 3Ob91/90; 5Ob163/99b; 3Ob43/25g; 2025-04-16): »Ein Rückstandsausweis muß die Zergliederung der Abgabenschuld nach Abgabengattungen und Jahren enthalten, widrigenfalls der Exekutionsantrag abzuweisen ist.« Einordnung: Zu § 1 Z 13; Wertung des Inhalts beim Rückstandsausweis, in der Sicht der Rechtsprechung bei `nein` `ausgeschlossen` (siehe Spannungen).
* § 1, OGH **RS0000206** (`ECLI:AT:OGH0002:1957:RS0000206`, 2Ob567/57; 2Ob568/57; 3Ob43/25g; 2025-04-16): »Auch ein Rückstandsausweis muß die Person des Verpflichteten und den Umfang der geschuldeten Leistung eindeutig bezeichnen.« Einordnung: Zu § 1 Z 13; in derselben Wertung des Inhalts enthalten. Die Bestimmtheit des Titels im Allgemeinen regelt § 7 EO (nicht dieses Modul).
* § 1, OGH **RS0000193** (`ECLI:AT:OGH0002:1987:RS0000193`, 3Ob126/87; 3Ob17/89; 3Ob97/92; 3Ob1/93; 3Ob318/00m; 3Ob199/00m; 3Ob255/01y; 3Ob212/03b; 3Ob12/06w; 3Ob215/11f; 3Ob247/13i; 3Ob43/25g; 2025-04-16): »Für Einwendungen gegen die Exekutionsbewilligung iSd § 36 Abs 1 Z 1 EO ist bei einem Exekutionstitel iSd § 1 Z 13 EO der Rechtsweg unzulässig, wenn es um die sachliche Überprüfung des verwaltungsbehördlichen Exekutionstitels oder um die Richtigkeit der von der Verwaltungsbehörde ausgestellten Bestätigung der Vollstreckbarkeit geht.« Einordnung: Impugnationsklage nach § 36 EO; nicht modelliert.
* § 1, OGH **RS0002106** (`ECLI:AT:OGH0002:1979:RS0002106`, 3Ob39/79; 3Ob167/82; 3Ob255/01y; 3Ob152/12t; 3Ob48/25t; 2025-04-16): »Ein Rückstandsausweis hat nach § 229 BAO - abgesehen von der Vollstreckbarkeitsbestätigung - Namen und Anschrift des Abgabepflichtigen, den Betrag der Abgabenschuld, zergliedert nach Abgaben und Jahren, und die Nebenansprüche, zu enthalten. Es handelt sich hierbei um - nicht verbesserungsfähige - Inhaltserfordernisse eines Rückstandsausweises.« Einordnung: Zu § 1 Z 13; Inhalt nach § 229 BAO als eine Wertung (`Akt1.rueckstandsausweis`), nicht verbesserungsfähig, also `ausgeschlossen` bei `nein`.
* § 1, OGH **RS0000097** (`ECLI:AT:OGH0002:1930:RS0000097`, 3Ob526/30; 4Ob51/25s; 4Ob180/24k; 2025-04-11): »Auf Grund eines vor dem Strafrichter geschlossenen Vergleiches, worin sich der Angeklagte dem Privatankläger gegenüber verpflichtet, innerhalb einer bestimmten Frist an einen Dritten eine Zahlung zu leisten, kann der Dritte zur Hereinbringung des Betrages Exekution führen.« Einordnung: Zu § 1 Z 5 (Vergleich vor dem Strafgericht); wer aus dem Titel berechtigt ist, rechnet das Modell nicht (§ 9 EO); nicht modelliert.
* § 1, OGH **RS0000022** (`ECLI:AT:OGH0002:1972:RS0000022`, 3Ob21/72; 3Ob134/74; 3Ob18/77; 3Ob104/77; 3Ob87/80; 3Ob175/82; 3Ob31/85 (3Ob32/85; 3Ob33/85); 3Ob81/86; 3Ob118/86; 7Ob195/98x; 3Ob121/02v; 3Ob159/02g; 3Ob178/24h; 2024-10-28): »Die Feststellung einer Verbindlichkeit der verpflichteten Partei reicht zur Exekutionsführung nicht aus.« Einordnung: Über den Wortlaut hinaus; mit RS0000012 als Wertung Leistungsbefehl in der Sicht der Rechtsprechung (siehe Spannungen).
* § 1, OGH **RS0000012** (`ECLI:AT:OGH0002:1965:RS0000012`, 3Ob22/65; 3Ob58/65; 3Ob127/65; 3Ob98/68; 3Ob26/69; 7Ob28/71; 3Ob122/71; 3Ob21/73; 3Ob134/74; 3Ob147/74; 3Ob275/75; 3Ob143/76; 3Ob18/77; 3Ob104/77; 3Ob116/77; 3Ob79/78; 3Ob173/78; 3Ob680/78; 3Ob561/79; 2Ob568/80; 3Ob60/81; 3Ob26/82; 3Ob88/83; 3Ob62/84; 3Ob45/85; 3Ob81/86; 3Ob46/88; 3Ob546/94; 7Ob195/98x; 3Ob66/01d; 3Ob159/02g; 3Ob103/07d; 4Ob91/18p; 3Ob173/18i; 3Ob178/24h; 2024-10-28): »Ein Exekutionstitel liegt nur dann vor, wenn der Verpflichtete nach dem Inhalte des Titels zu einer Leistung verpflichtet ist. Nur solche Tatbestände sind Exekutionstitel, die einen Leistungsbefehl an den Verpflichteten aussprechen (EvBl 1954/139 S 205).« Einordnung: Notwendige Bedingung über den Wortlaut hinaus (siehe Spannungen, `titel1`, `leistungsbefehl1_sichten`).
* § 2, OGH **RS0121998** (`ECLI:AT:OGH0002:2007:RS0121998`, 3Ob253/06m; 2007-02-22): »Ein Europäischer Vollstreckungstitel (EuVT) ist in Österreich unter der Voraussetzung, dass der betreibende Gläubiger den zuständigen Vollstreckungsbehörden des Vollstreckungsmitgliedstaats (Exekutionsgericht iSd § 3 Abs 1 EO) eine Ausfertigung der Entscheidung, die die für ihre Beweiskraft erforderlichen Voraussetzungen erfüllt, und eine Ausfertigung der Bestätigung als EuVT, die die für ihre Beweiskraft erforderlichen Voraussetzungen erfüllt, übermittelt, wie ein inländischer Titel ohne ein davor geschaltetes Vollstreckbarerklärungsverfahren zu vollstrecken.« Einordnung: Bestätigt § 2 Abs 2 (Quelle, kein eigener Rechtsprechungssatz; `euvt2_beispiel`). Er nennt einen ‚§ 3 Abs 1 EO‘, den es in der geltenden Gliederung nicht mehr gibt (§ 3 hat keine Absätze); ergangen zu einer früheren Fassung. Die Vorlage der Ausfertigungen ist nicht modelliert.
* § 2, OGH **RS0000014** (`ECLI:AT:OGH0002:1988:RS0000014`, 5Ob354/87; 1988-02-09): »Die Erhebung des Widerspruchs gegen die Exekutionsbewilligung auf Grund eines ausländischen Exekutionstitels reicht für sich allein nicht aus, die durch die Exekutionsbewilligung bewirkte Bescheinigung einer vollstreckbaren Forderung die im Konkurs des Schuldners als Konkursforderung zu behandeln wäre, zu widerlegen.« Einordnung: Konkurseröffnung; nicht einschlägig, nicht modelliert.
* § 2, OGH **RS0000013** (`ECLI:AT:OGH0002:1988:RS0000013`, 5Ob354/87; 1988-02-09): »Der Schuldner kann bereits vorliegende Ergebnisse des Verfahrens über die im Widerspruch gegen die Exekutionsbewilligung auf Grund eines ausländischen Exekutionstitels geltend gemachten Gründe als Gegenbescheinigungsmittel nützen, um vorerst die Eröffnung des Konkurses bis zur Erledigung des Widerspruchs abzuwenden.« Einordnung: Konkurseröffnung; nicht einschlägig, nicht modelliert.
* § 3, OGH **RS0000020** (`ECLI:AT:OGH0002:1950:RS0000020`, 2Ob254/50; 2Ob337/50; 3Ob406/52; 3Ob521/53; 7Ob198/57; 3Ob319/58; 3Ob560/57; 3Ob606/53; 3Ob105/55; 2Ob353/35; 2Ob600/38; 3Ob752/37; 3Ob27/62; 3Ob144/62; 1Ob457/55; 3Ob151/68; 3Ob101/69; 3Ob140/10z; 3Ob178/13t; 3Ob234/24v; 2025-01-22): »Für die Beurteilung der Zulässigkeit einer Exekutionsbewilligung ist der Zeitpunkt der Antragstellung maßgebend.« Einordnung: Angewandt auf den Tag, an dem der Titel nach § 1 Z 2 bis 4 vorliegen muss (Folgerung; `Zeitpunkt1.antragstellung`, siehe Spannungen).
* § 3, OGH **RS0000019** (`ECLI:AT:OGH0002:1935:RS0000019`, 2Ob353/35; 1Ob457/55; 3Ob151/68; 3Ob101/69; 3Ob39/70; 3Ob124/71; 3Ob33/72; 3Ob23/76; 3Ob72/76; 3Ob98/78; 3Ob146/78; 3Ob22/79; 3Ob22/82; 3Ob200/82; 3Ob94/83; 3Ob85/86; 3Ob93/86; 3Ob75/90; 3Ob83/90; 3Ob28/91; 3Ob46/95; 3Ob118/95; 3Ob170/03a; 3Ob229/03b; 3Ob162/06d; 3Ob168/06m; 3Ob56/07t; 3Ob18/07d; 3Ob140/10z; 3Ob182/12d; 3Ob178/13t; 3Ob234/24v; 2025-01-22): »Für die Beurteilung des Exekutionsansuchens ist der Zeitpunkt der Beschlussfassung maßgebend.« Einordnung: Ebenso (Folgerung; `Zeitpunkt1.beschlussfassung`, siehe Spannungen).

## Spannungen

### Nur ein Titel mit Leistungsbefehl ist ein Exekutionstitel
**Art:** Ergänzung

**Wortlaut:** § 1 Satz 2 EO: „Exekutionstitel im Sinne des gegenwärtigen Gesetzes sind die nachfolgenden im Inland errichteten Akte und Urkunden:“ (`NOR40237063`)

**Rechtsprechung:** OGH RS0000012, zuletzt 3Ob178/24h vom 28. 10. 2024: »Nur solche Tatbestände sind Exekutionstitel, die einen Leistungsbefehl an den Verpflichteten aussprechen (EvBl 1954/139 S 205).«

**Modell:** Nach dem Wortlaut genügt die Art des Akts mit den Voraussetzungen der Ziffer; nach der Rechtsprechung ist der Leistungsbefehl notwendige Bedingung (fehlt er, `ausgeschlossen`). `titel1` rechnet beide Sichten, `leistungsbefehl1_sichten` zeigt den Unterschied an einem rechtskräftigen Feststellungsurteil.

### Der Vergleich vor dem Notar als Gerichtskommissär ist kein Exekutionstitel
**Art:** Einschränkung

**Wortlaut:** § 1 Z 5 EO: „Vergleiche, welche über privatrechtliche Ansprüche vor Zivil- oder Strafgerichten abgeschlossen wurden;“ (`NOR40237063`)

**Rechtsprechung:** OGH RS0000260, zuletzt 3Ob208/25x vom 27. 1. 2026: »Vergleiche, die vor dem Notar als Gerichtskommissär abgeschlossen wurden, sind nicht als gerichtliche Vergleiche anzusehen und daher keine Exekutionstitel.«

**Modell:** Ob der Notar, der als Gerichtskommissär für das Gericht handelt, ‚vor Zivilgerichten‘ im Sinn der Z 5 ist, lässt der Wortlaut offen (`offen`); nach der Rechtsprechung `ausgeschlossen`. `notar1_sichten` zeigt den Unterschied, `vergleich1_wie_204` den Abgleich mit `ZPO.Vergleich204`.

### Der Rückstandsausweis muss den Inhalt nach § 229 BAO haben
**Art:** Ergänzung

**Wortlaut:** § 1 Z 13 EO: „die über direkte Steuern, Gebühren und Sozialversicherungsbeiträge sowie über Landes-, Bezirks- und Gemeindezuschläge ausgefertigten, nach den darüber bestehenden Vorschriften vollstreckbaren Zahlungsaufträge und Rückstandsausweise;“ (`NOR40237063`)

**Rechtsprechung:** OGH RS0000187, zuletzt 3Ob43/25g vom 16. 4. 2025: »Ein Rückstandsausweis muß die Zergliederung der Abgabenschuld nach Abgabengattungen und Jahren enthalten, widrigenfalls der Exekutionsantrag abzuweisen ist.«

**Modell:** Der Wortlaut verlangt die Vollstreckbarkeit nach den Vorschriften; den Inhalt nennt er nicht. Nach der Rechtsprechung ist ein Rückstandsausweis ohne den Inhalt nach § 229 BAO kein tauglicher Titel (`ausgeschlossen`, nicht verbesserungsfähig nach RS0002106). `rueckstandsausweis1_sichten` zeigt den Unterschied.

### Maßgeblich ist der Tag des Antrags oder der Tag der Beschlussfassung
**Art:** Gerichte

**Wortlaut:** § 1 Z 3 EO: „die im Mahnverfahren erlassenen Zahlungsbefehle, welche einem Einspruch nicht mehr unterliegen;“ (`NOR40237063`)

**Rechtsprechung:** OGH RS0000020, zuletzt 3Ob234/24v vom 22. 1. 2025: »Für die Beurteilung der Zulässigkeit einer Exekutionsbewilligung ist der Zeitpunkt der Antragstellung maßgebend.« OGH RS0000019, zuletzt 3Ob234/24v vom 22. 1. 2025: »Für die Beurteilung des Exekutionsansuchens ist der Zeitpunkt der Beschlussfassung maßgebend.«

**Modell:** Die beiden Rechtssätze stehen in Spannung und nennen dieselben Entscheidungen; der Wortlaut der Z 2 bis 4 sagt nicht, an welchem Tag der Titel vorliegen muss. Das Anwenden auf die Frage, ob der Titel vorliegt, ist eine Folgerung. `amZeitpunkt1` rechnet je Zeitpunkt, `beideZeitpunkte1` gibt `offen`, wo sie abweichen; `zeitpunkt1_spannung` zeigt es an einem Zahlungsbefehl, dessen Einspruchsfrist zwischen Antrag und Beschluss endet.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bezug von ‚soweit sie nach § 61 IO vollstreckbar sind‘ (§ 1 Z 7):** Das ‚sie‘ kann die rechtskräftigen Beschlüsse und die Eintragungen meinen oder nur die Eintragungen in das Anmeldungsverzeichnis. `LesartZ7_1`, beide rechnen (`voraussetzungNach1`); sie weichen nur beim Beschluss ab (`lesartenZ7_1_abweichung`).
* **‚nicht rechtzeitig Einwendungen erhoben worden sind‘ (§ 1 Z 2 und 4):** Solange die Frist läuft, sind noch keine rechtzeitigen Einwendungen erhoben, sie können es aber noch werden. Das Modell verlangt den Ablauf der Frist (Annahme), wie bei ‚einem Einspruch nicht mehr unterliegen‘ (Z 3).
* **Zuerkennung und Eintritt der vorläufigen Vollstreckbarkeit (§ 1 Z 2):** Z 2 lässt genügen, dass dem Unterlassungsauftrag vorläufige Vollstreckbarkeit ‚zuerkannt wurde‘; nach § 549 Abs 4 Satz 2 ZPO tritt sie erst mit der Zustellung des Beschlusses ein. Das Modell rechnet Z 2 nach ihrem Wortlaut (`unterlassungsauftrag1_und_549`).
* **Z 11, 16 bis 18 in § 2 Abs 1:** Abs 1 nennt nur ‚Z 1 bis 10 und 12 bis 15‘. Für gleichartige Akte einer dem Inland unterstellten Behörde im Ausland zu Z 11 und Z 16 bis 18 sagt § 2 nichts (‚nicht geregelt‘, kein Umkehrschluss: `abs1_ziffern2`). Abs 2 nennt alle Akte des § 1.

## Befunde

Das Modul `Exekutionstitel1` bildet §§ 1 und 2 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 1 Z 8 vor Oktober 2014 (`titel1z8_uebergang`):** Ein Erkenntnis über Verfall, Konfiskation oder Einziehung, das bis zum 30. September 2014 ergangen ist, ist kein Titel nach § 1 Z 8 (‚nicht geregelt‘), auch wenn der Exekutionsantrag erst heute gestellt wird.
* **Voraussetzungen je Ziffer (`titel1_beispiele`):** Die Ziffern verlangen je nach Art Rechtskraft, Vollstreckbarkeit nach anderen Vorschriften, die Überweisung an die ordentlichen Gerichte oder das Ende eines Rechtsbehelfs. Z 11 (Bescheide der Versicherungsträger) und der Vergleich vor dem Schiedsgericht (Z 16) nennen keine Voraussetzung: im Modell stets `besteht` (`ohneVoraussetzung1`).
* **Abgleich mit `ZPO.Mahnverfahren245` (`zahlungsbefehl1_wie_249`, `zahlungsbefehl1_feiertag`, `zahlungsbefehl1_samstag`):** Für alle Tage gilt: Ist der Einspruch nach `ZPO.Mahnverfahren245.einspruchRechtzeitig` rechtzeitig, ist der Zahlungsbefehl kein Titel nach Z 3. Zustellung am 10. 11. 2026: Die Frist endet wegen des Feiertags am 9. 12. 2026; am 9. 12. noch kein Titel, ab 10. 12. Titel.
* **Abgleich mit `ZPO.Unterlassungsauftrag549` (`unterlassungsauftrag1_wie_549`, `unterlassungsauftrag1_und_549`):** Rechtzeitige Einwendungen nach § 549 ZPO verhindern den Titel aus diesem Grund für alle Tage; die vorläufige Vollstreckbarkeit macht ihn nach Z 2 schon mit der Zuerkennung zum Titel, während § 549 Abs 4 Satz 2 ZPO sie erst mit der Zustellung eintreten lässt.
* **Abgleich mit `AbgEO.Vollstreckbarkeit` (§ 229 BAO, `rueckstandsausweis1_wie_229BAO`):** Der Inhalt des Rückstandsausweises wird über `AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe` gerechnet (`inhalt229BAO1`). Für alle Ausweise mit Vollstreckbarkeitsklausel ist ein vollstreckbarer Ausweis nach der Sicht der Rechtsprechung genau dann ein Titel, wenn er dort tauglich ist; sonst `ausgeschlossen`.
* **Abgleich mit `ZPO.Vergleich204` (`vergleich1_wie_204`):** Für alle Eingaben: Wo `ZPO.Vergleich204.gerichtlicherVergleichAlsTitel` ausschließt, schließt auch die Sicht der Rechtsprechung aus.
* **§ 2 (`abs1_ziffern2`, `abs1_wie_inland2`, `abs2_wie_inland2`):** Ein Akt nach Abs 2 steht für alle Akte und Sichten einem inländischen gleich; nach Abs 1 genau dann, wenn die Ziffer genannt ist oder der Akt auch im Inland kein Titel nach § 1 wäre.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. Ausgenommen § 1 Z 8: Dort kommt es auf den Tag der strafgerichtlichen Entscheidung an, nicht auf den Exekutionsantrag (§ 497 Abs 2, `erfasst1z8`).
* Kodierung: Titel nach § 1 = `besteht`; ausdrücklich keiner (nur Sicht der Rechtsprechung) = `ausgeschlossen`; der Text schweigt (Voraussetzung nicht erfüllt, Akt nicht in der Liste) = ‚nicht geregelt‘, weil andere Gesetze weitere Titel schaffen. § 1 Satz 1 ist eine notwendige Bedingung (`durchsetzung1`).
* Die Art des Akts (welche Ziffer) ist Eingabe (Konstruktor von `Akt1`); Rechtskraft, Vollstreckbarkeit nach anderen Vorschriften, Überweisung an die ordentlichen Gerichte, Leistungsbefehl und Inhalt sind Wertungen ohne Voreinstellung.
* Fristen der Z 2 bis 4 kommen aus den ZPO-Modulen (§ 126 Abs 2 ZPO verschiebt dort das Ende über freie Tage); beim Wechselzahlungsauftrag ohne Antrag auf Verfahrenshilfe (`ZPO.Wechselmandat555.einwendungsfristEnde556`). Ein Rechtsbehelf vor der Zustellung ist eine unmögliche Eingabe (`none`); einer am Tag der Zustellung ist rechtzeitig. Teileinspruch und Teileinwendungen rechnet das Modell nicht (ganzer Titel). Tage als `KalenderTag`.

## Mutationstest

Nachtrag mit EO Paket 26 (`-j 1 --def erfasst1z8 --def voraussetzungNach1`): 22 Mutanten, 22 gültig, 14 getötet, 8 überlebt. Alle acht vertauschen nur die beiden Glieder von `Wertung.und` oder `Wertung.oder` und sind gleichwertig. Zwei Handmutanten (Stichtag oder Ausspruch nicht beachtet): getötet.

`tools/mutiere.py` mit `-j 1` (voller Lauf): 130 Mutanten, 111 gültig, 73 getötet, 38 überlebt, 19 ungültig. 29 Überlebende verschoben die Nummer einer Ziffer in einer früheren Hilfsfunktion (Nummer je Akt für § 2 Abs 1), die die Sätze nur an den Grenzen prüften; sie ist gestrichen, `vonAbs1Erfasst2` nennt jetzt die nicht erfassten Akte selbst, und `abs1_ziffern2` prüft je einen Akt der Z 9, 13, 16 dazu. Nachlauf mit `-j 1` über `vonAbs1Erfasst2`, `gleichstellung2` und `exekutionstitel2`: 7 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 3 ungültig.

Gleichwertig und deshalb überlebend (9): vertauschte Argumente des Kleene-‚und‘ oder ‚oder‘ in `voraussetzungNach1` (Z 1, Z 2 Unterlassungsauftrag, Z 4, Z 7, Z 10, Z 12, Z 14), in `titel1` (Leistungsbefehl und Ausschluss) und in `durchsetzung1`; beide Verknüpfungen sind kommutativ.

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (Kopien unter `~/scratch/eo/tmp-Exekutionstitel1/`), alle getötet: `zahlungsauftragWechsel1` mit der Frist des Mahnverfahrens und `aufkuendigung1` mit der des Wechselverfahrens (`wechsel1_aufkuendigung1_feiertag`), `unterlassungsauftrag1` mit der Frist der Aufkündigung (`unterlassungsauftrag1_wie_549`, `unterlassungsauftrag1_und_549`), `zahlungsbefehl1` mit der Frist des § 549 ZPO (`zahlungsbefehl1_feiertag`, `zahlungsbefehl1_samstag`, `zahlungsbefehl1_wie_249`).

Nachlauf nach dem Review (`-j 1 --def inhalt229BAO1`): 3 Mutanten, 3 gültig, 2 getötet, 1 überlebt. Der Überlebende (fehlt nur die Klausel, Inhalt `nein`) ist danach durch `rueckstandsausweis1_sichten` getötet.

## Nicht modelliert

Nicht abgebildet sind die Vollstreckbarkeit nach den Verfahrensvorschriften der Z 6, 10, 12 bis 14 (Eingabe als Wertung), die Bestimmungen, auf die § 1 verweist, soweit sie nicht im Projekt modelliert sind: § 61 IO (Z 7), § 115a StPO, § 65 ARHG und § 52d EU-JZG (Z 8, nur Beschreibung des Inhalts), § 66 ASGG (Z 11), § 3 NO (Z 17, Eingabe als Wertung) und §§ 15, 31 und 40 ReO (Z 18); § 549 ZPO ist über `ZPO.Unterlassungsauftrag549` gerechnet. Ebenso nicht die Vollstreckbarerklärung ausländischer Titel außerhalb des § 2 (§§ 403 ff EO), die Berechtigung Dritter aus dem Titel (RS0000097), die Impugnationsklage (RS0000193) und der Rechtsweg (RS0000010).

Alle Stellen der §§ 1 und 2 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 EO, OGH RS0000012, RS0000260, RS0000187, RS0000020, RS0000019 | `leistungsbefehl1_sichten`, `notar1_sichten`, `zahlungsbefehl1_wie_249`, `unterlassungsauftrag1_und_549`, `abs1_wie_inland2`, `zeitpunkt1_spannung`

namespace AustrianLawLean.EO.Exekutionstitel1

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Die Akte und Urkunden des § 1 -/

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht1 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Was das Strafgericht ausspricht (§ 1 Z 8). -/
inductive Ausspruch1z8 where
  /-- Über die Kosten des Strafverfahrens oder die privatrechtlichen Ansprüche. -/
  | kostenOderPrivatrecht
  /-- Eine bestellte Sicherheit wird für verfallen erklärt. -/
  | verfalleneSicherheit
  /-- Eine vermögensrechtliche Anordnung: Verfall, erweiterter Verfall, Konfiskation oder Einziehung, die Einziehung oder Verwertung sichergestellter oder beschlagnahmter Vermögenswerte oder die Vollstreckung einer solchen ausländischen Entscheidung; ergangen am Tag `ergangen`. -/
  | vermoegensrechtlich (ergangen : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 1 Z 8 mit § 497 Abs 2:** Nennt Z 8 den Ausspruch in der Fassung, die für ihn gilt? Kosten, privatrechtliche Ansprüche und verfallene Sicherheit in jeder Fassung. Die vermögensrechtlichen Anordnungen erst, wenn die Entscheidung nach dem 30. September 2014 ergangen ist (`Uebergang497.anwendbar497`); die frühere Fassung nennt sie nicht.
    * @key p1/z8 -/
def erfasst1z8 : Ausspruch1z8 → Wertung
  | .vermoegensrechtlich t => Uebergang497.anwendbar497 .p497abs2 [(.vermoegensrechtlicheAnordnung, t)]
  | _ => .ja

/-- Der im Inland errichtete Akt oder die Urkunde nach § 1 Z 1 bis 18, je mit den Voraussetzungen, die die Ziffer nennt (Wertungen ohne Voreinstellung). Welche Ziffer vorliegt, ist Eingabe. -/
inductive Akt1 where
  /-- Z 1: Endurteil oder anderes in Streitsachen ergangenes Urteil oder Beschluss der Zivilgerichte. -/
  | urteil (rechtszugAusgeschlossen hemmendesRechtsmittelGewaehrt : Wertung)
  /-- Z 2 erster Fall: im Wechselverfahren erlassener Zahlungsauftrag. -/
  | zahlungsauftragWechsel (fristOhneRechtzeitigeEinwendungenAbgelaufen : Wertung)
  /-- Z 2 zweiter Fall: Unterlassungsauftrag nach § 549 ZPO. -/
  | unterlassungsauftrag (fristOhneRechtzeitigeEinwendungenAbgelaufen vorlaeufigeVollstreckbarkeitZuerkannt : Wertung)
  /-- Z 3: im Mahnverfahren erlassener Zahlungsbefehl. -/
  | zahlungsbefehl (keinemEinspruchMehrUnterliegend : Wertung)
  /-- Z 4 erster Fall: gerichtliche Aufkündigung eines Bestandvertrags; `gegenstandNachZ4`: über die in Z 4 genannten Sachen. -/
  | aufkuendigung (gegenstandNachZ4 fristOhneRechtzeitigeEinwendungenAbgelaufen : Wertung)
  /-- Z 4 zweiter Fall: gerichtlicher Auftrag zur Übergabe oder Übernahme des Bestandgegenstandes. -/
  | uebergabeauftrag (fristOhneRechtzeitigeEinwendungenAbgelaufen : Wertung)
  /-- Z 5: Vergleich vor einem Zivil- oder Strafgericht; `vorNotarAlsGerichtskommissaer`: vor dem Notar als Gerichtskommissär geschlossen (Tatfrage). -/
  | vergleichVorGericht (ueberPrivatrechtlicheAnsprueche : Wertung) (vorNotarAlsGerichtskommissaer : Bool)
  /-- Z 6: Beschluss im Verfahren außer Streitsachen. -/
  | ausserstreitbeschluss (vollstreckbarNachVorschriften : Wertung)
  /-- Z 7 erster Fall: gerichtlicher Beschluss im Insolvenzverfahren. -/
  | insolvenzbeschluss (rechtskraeftig vollstreckbarNach61IO : Wertung)
  /-- Z 7 zweiter Fall: amtliche Eintragung in das Anmeldungsverzeichnis. -/
  | anmeldungsverzeichnis (vollstreckbarNach61IO : Wertung)
  /-- Z 8: Erkenntnis eines Strafgerichts mit einem der in Z 8 genannten Aussprüche. -/
  | strafgerichtserkenntnis (rechtskraeftig : Wertung) (ausspruch : Ausspruch1z8)
  /-- Z 9: Beschluss oder Entscheidung eines Zivil- oder Strafgerichts, mit dem gegen eine Partei oder ihren Vertreter eine Geldstrafe oder Geldbuße verhängt wird. -/
  | geldstrafeDesGerichts (rechtskraeftig : Wertung)
  /-- Z 10: Entscheidung einer Verwaltungsbehörde über einen privatrechtlichen Anspruch. -/
  | verwaltungsentscheidungPrivatrecht (vollstreckbarNachVorschriften exekutionDenGerichtenUeberwiesen : Wertung)
  /-- Z 11: Bescheid eines Versicherungsträgers, mit dem Leistungen zuerkannt oder zurückgefordert werden. -/
  | bescheidDesVersicherungstraegers
  /-- Z 12: Bescheid einer Verwaltungsbehörde, Erkenntnis oder Beschluss eines Verwaltungsgerichts, des VwGH oder des VfGH. -/
  | verwaltungsakt (vollstreckbarNachVorschriften exekutionDenGerichtenUeberwiesen : Wertung)
  /-- Z 13 erster Fall: Zahlungsauftrag über die in Z 13 genannten Abgaben und Beiträge. -/
  | zahlungsauftragAbgaben (vollstreckbarNachVorschriften : Wertung)
  /-- Z 13 zweiter Fall: Rückstandsausweis; `inhaltNach229BAO`: Name und Anschrift, Betrag nach Abgaben und Jahren, Nebenansprüche (nur für die Sicht der Rechtsprechung). -/
  | rueckstandsausweis (vollstreckbarNachVorschriften inhaltNach229BAO : Wertung)
  /-- Z 14: Entscheidung einer in Z 10 und 12 genannten Behörde oder eines Gerichts über Geldstrafe, Geldbuße oder Kostenersatz. -/
  | verwaltungsstrafe (vollstreckbarNachVorschriften exekutionDenGerichtenUeberwiesen : Wertung)
  /-- Z 15: Vergleich vor einem Gemeindevermittlungsamt oder einem anderen öffentlichen Organ. -/
  | vergleichVorOrgan (wirkungEinesGerichtlichenVergleichs : Wertung)
  /-- Z 16 erster Fall: Spruch eines Schiedsrichters oder Schiedsgerichts. -/
  | schiedsspruch (keinerAnfechtungMehrUnterliegend : Wertung)
  /-- Z 16 zweiter Fall: Vergleich vor einem Schiedsrichter oder Schiedsgericht. -/
  | schiedsvergleich
  /-- Z 17: Notariatsakt; `bezeichnetIn3NO`: einer der in § 3 NO bezeichneten. -/
  | notariatsakt (bezeichnetIn3NO : Wertung)
  /-- Z 18: Beschluss im Restrukturierungsverfahren über die in Z 18 genannten Zahlungen. -/
  | restrukturierungsbeschluss (rechtskraeftig : Wertung)
  deriving DecidableEq, Repr

/-- Bezug von ‚soweit sie nach § 61 IO vollstreckbar sind‘ in § 1 Z 7 (Lesart, keine Voreinstellung). -/
inductive LesartZ7_1 where
  /-- Für die rechtskräftigen Beschlüsse und die Eintragungen. -/
  | beschluesseUndEintragungen
  /-- Nur für die Eintragungen in das Anmeldungsverzeichnis. -/
  | nurEintragungen
  deriving DecidableEq, Repr

/-- **§ 1 Z 1 bis 18 (eine Lesart der Z 7):** Die Voraussetzung, die die Ziffer nennt, als Wertung. Z 1: ‚wenn ein weiterer Rechtszug dagegen ausgeschlossen oder doch ein die Exekution hemmendes Rechtsmittel nicht gewährt ist‘ (Kleene-‚oder‘). Z 2 und 4: Ablauf der Frist ohne rechtzeitige Einwendungen; beim Unterlassungsauftrag alternativ die Zuerkennung der vorläufigen Vollstreckbarkeit. Z 3: kein Einspruch mehr möglich. Z 5: über privatrechtliche Ansprüche; vor dem Notar als Gerichtskommissär lässt der Wortlaut offen, ob ‚vor Zivilgerichten‘ (`offen`). Z 6, 10, 12 bis 14: Vollstreckbarkeit nach den Vorschriften, bei Z 10, 12 und 14 und die Überweisung an die ordentlichen Gerichte. Z 7, 8, 9 und 18: Rechtskraft; Z 7 nach der Lesart mit § 61 IO, Z 8 dazu, ob die maßgebliche Fassung den Ausspruch nennt (`erfasst1z8`). Z 15: Wirkung eines gerichtlichen Vergleichs. Z 16: Spruch keiner Anfechtung mehr unterliegend. Z 17: in § 3 NO bezeichnet. Z 11 und der Schiedsvergleich nennen keine Voraussetzung (`ja`). Der Inhalt des Rückstandsausweises gehört nicht zum Wortlaut (er wird hier nicht gelesen).
    * @key p1/z1
    * @key p1/z2
    * @key p1/z3
    * @key p1/z4
    * @key p1/z5
    * @key p1/z6
    * @key p1/z7
    * @key p1/z8
    * @key p1/z9
    * @key p1/z10
    * @key p1/z11
    * @key p1/z12
    * @key p1/z13
    * @key p1/z14
    * @key p1/z15
    * @key p1/z16
    * @key p1/z17
    * @key p1/z18 -/
def voraussetzungNach1 (l : LesartZ7_1) : Akt1 → Wertung
  | .urteil r h => Wertung.oder r (Wertung.nicht h)
  | .zahlungsauftragWechsel f => f
  | .unterlassungsauftrag f v => Wertung.oder f v
  | .zahlungsbefehl e => e
  | .aufkuendigung g f => Wertung.und g f
  | .uebergabeauftrag f => f
  | .vergleichVorGericht p notar => if notar then Wertung.und p .offen else p
  | .ausserstreitbeschluss v => v
  | .insolvenzbeschluss r v => match l with
    | .beschluesseUndEintragungen => Wertung.und r v
    | .nurEintragungen => r
  | .anmeldungsverzeichnis v => v
  | .strafgerichtserkenntnis r a => Wertung.und r (erfasst1z8 a)
  | .geldstrafeDesGerichts r => r
  | .verwaltungsentscheidungPrivatrecht v u => Wertung.und v u
  | .bescheidDesVersicherungstraegers => .ja
  | .verwaltungsakt v u => Wertung.und v u
  | .zahlungsauftragAbgaben v => v
  | .rueckstandsausweis v _ => v
  | .verwaltungsstrafe v u => Wertung.und v u
  | .vergleichVorOrgan w => w
  | .schiedsspruch a => a
  | .schiedsvergleich => .ja
  | .notariatsakt n => n
  | .restrukturierungsbeschluss r => r

/-- **§ 1 Z 1 bis 18 (beide Lesarten der Z 7):** gleich, dann diese Wertung; sonst `offen`.
    * @key p1/z7 -/
def voraussetzung1 (a : Akt1) : Wertung :=
  let x := voraussetzungNach1 .beschluesseUndEintragungen a
  if x = voraussetzungNach1 .nurEintragungen a then x else .offen

/-- **Rechtsprechung zu § 1:** Schließt die Rechtsprechung den Akt als Titel aus? Der Vergleich vor dem Notar als Gerichtskommissär (OGH RS0000260: `ja`) und der Rückstandsausweis ohne den Inhalt nach § 229 BAO (OGH RS0000187, RS0002106: die Verneinung der Wertung); sonst `nein`.
    * @key p1/z5
    * @key p1/z13 -/
def ausschlussNachRechtsprechung1 : Akt1 → Wertung
  | .vergleichVorGericht _ notar => Wertung.ofBool notar
  | .rueckstandsausweis _ inhalt => Wertung.nicht inhalt
  | _ => .nein

/-- **§ 1 Satz 2 mit Z 1 bis 18 (je Sicht):** Ist der im Inland errichtete Akt ein Exekutionstitel nach § 1? Nach dem **Wortlaut**: Ist die Voraussetzung der Ziffer erfüllt (`voraussetzung1`), `besteht`; sonst ‚nicht geregelt‘ (andere Gesetze kennen weitere Titel, kein Umkehrschluss); `offen` bleibt `offen`. Nach der **Rechtsprechung** sind zusätzlich der Leistungsbefehl notwendig (OGH RS0000012, RS0000022) und die Ausschlüsse nach `ausschlussNachRechtsprechung1` zu beachten: steht einer fest, `ausgeschlossen`; ist einer offen und der Titel sonst gegeben, `offen`. Der Wortlaut liest den Leistungsbefehl nicht.
    * @key p1/t1/satz2 -/
def titel1 (s : Sicht1) (a : Akt1) (leistungsbefehl : Wertung) : Ausgang :=
  let basis := folgeWenn (voraussetzung1 a)
  match s with
  | .wortlaut => basis
  | .rechtsprechung =>
    let ausschluss := Wertung.oder (Wertung.nicht leistungsbefehl) (ausschlussNachRechtsprechung1 a)
    if ausschluss = .ja then .ausgeschlossen
    else if ausschluss = .offen ∧ basis = .besteht then .offen
    else basis

/-- **§ 1 Z 13 mit § 229 BAO (Verweis gerechnet):** Der Inhalt eines Rückstandsausweises nach § 229 BAO, gerechnet über `AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe`: Name und Anschrift und der nach Abgabenschuldigkeiten zergliederte Betrag (`ja`), sonst `nein`. Die Vollstreckbarkeitsklausel gehört zur Vollstreckbarkeit (erste Eingabe von `Akt1.rueckstandsausweis`), nicht zum Inhalt; fehlt nur sie, ist der Inhalt `ja`.
    * @key p1/z13 -/
def inhalt229BAO1 (r : AbgEO.Vollstreckbarkeit.Rueckstandsausweis) : Wertung :=
  match r.pruefe with
  | .tauglich => .ja
  | .mangelhaft .klausel => .ja
  | .mangelhaft _ => .nein

/-- **§ 1 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p1/t1/satz2 -/
def titelBeide1 (a : Akt1) (leistungsbefehl : Wertung) : Ausgang :=
  let w := titel1 .wortlaut a leistungsbefehl
  if w = titel1 .rechtsprechung a leistungsbefehl then w else .offen

/-! ## Fristen der Z 2 bis 4 und maßgeblicher Tag -/

/-- Ist am Stichtag die Frist für den Rechtsbehelf (Einwendungen, Einspruch) abgelaufen, ohne dass er rechtzeitig erhoben wurde? Bis zum Fristende `nein` (der Behelf ist noch möglich), danach `nein` bei rechtzeitigem Behelf, sonst `ja` (auch bei verspätetem Behelf). Ein Behelf vor der Zustellung ist eine unmögliche Eingabe: `none`. Am Tag der Zustellung ist der Behelf rechtzeitig.
    * Keine eigene Stelle; Baustein für § 1 Z 2 bis 4. -/
def fristOhneBehelfAbgelaufen1 (fristEnde : Tag) (zustellung : KalenderTag) (behelf : Option KalenderTag) (stichtag : KalenderTag) : Option Wertung :=
  match behelf with
  | some e =>
    if e.val.toTag < zustellung.val.toTag then none
    else if stichtag.val.toTag ≤ fristEnde then some .nein
    else if e.val.toTag ≤ fristEnde then some .nein
    else some .ja
  | none => if stichtag.val.toTag ≤ fristEnde then some .nein else some .ja

/-- **§ 1 Z 2 erster Fall:** Wechselzahlungsauftrag, gegen den bis zum Stichtag nicht rechtzeitig Einwendungen erhoben worden sind: Frist von vierzehn Tagen nach `ZPO.Wechselmandat555.einwendungsfristEnde556` (ohne Antrag auf Verfahrenshilfe).
    * @key p1/z2 -/
def zahlungsauftragWechsel1 (k : Fristkalender) (zustellung : KalenderTag) (einwendungen : Option KalenderTag) (stichtag : KalenderTag) : Option Wertung :=
  fristOhneBehelfAbgelaufen1 (ZPO.Wechselmandat555.einwendungsfristEnde556 k zustellung.val.toTag) zustellung einwendungen stichtag

/-- **§ 1 Z 2 zweiter Fall (Verweis auf § 549 ZPO):** Unterlassungsauftrag, gegen den bis zum Stichtag nicht rechtzeitig Einwendungen erhoben worden sind: Frist nach `ZPO.Unterlassungsauftrag549.einwendungsfristEnde549`.
    * @key p1/z2 -/
def unterlassungsauftrag1 (k : Fristkalender) (zustellung : KalenderTag) (einwendungen : Option KalenderTag) (stichtag : KalenderTag) : Option Wertung :=
  fristOhneBehelfAbgelaufen1 (ZPO.Unterlassungsauftrag549.einwendungsfristEnde549 k zustellung.val.toTag) zustellung einwendungen stichtag

/-- **§ 1 Z 3:** Zahlungsbefehl, der am Stichtag ‚einem Einspruch nicht mehr‘ unterliegt: Einspruchsfrist nach `ZPO.Mahnverfahren245.einspruchFristEnde` abgelaufen, kein rechtzeitiger Einspruch.
    * @key p1/z3 -/
def zahlungsbefehl1 (k : Fristkalender) (zustellung : KalenderTag) (einspruch : Option KalenderTag) (stichtag : KalenderTag) : Option Wertung :=
  fristOhneBehelfAbgelaufen1 (ZPO.Mahnverfahren245.einspruchFristEnde k zustellung.val.toTag) zustellung einspruch stichtag

/-- **§ 1 Z 4:** Aufkündigung (und Übergabe- oder Übernahmsauftrag), gegen die bis zum Stichtag nicht rechtzeitig Einwendungen erhoben worden sind: Frist von vier Wochen nach `ZPO.Aufkuendigung560.einwendungsfristEnde562`.
    * @key p1/z4 -/
def aufkuendigung1 (k : Fristkalender) (zustellung : KalenderTag) (einwendungen : Option KalenderTag) (stichtag : KalenderTag) : Option Wertung :=
  fristOhneBehelfAbgelaufen1 (ZPO.Aufkuendigung560.einwendungsfristEnde562 k zustellung.val.toTag) zustellung einwendungen stichtag

/-- Der Tag, an dem der Titel vorliegen muss (Rechtsprechung, keine Voreinstellung). -/
inductive Zeitpunkt1 where
  /-- Tag des Exekutionsantrags (OGH RS0000020). -/
  | antragstellung
  /-- Tag der Beschlussfassung (OGH RS0000019). -/
  | beschlussfassung
  deriving DecidableEq, Repr

/-- **§ 1 Z 2 bis 4 mit OGH RS0000020 und RS0000019 (je Zeitpunkt):** Die Wertung einer Ziffer (`f`, etwa `zahlungsbefehl1` mit Kalender, Zustellung und Behelf) am Tag des Antrags oder der Beschlussfassung (Folgerung aus den Rechtssätzen). Beschluss vor dem Antrag: `none`.
    * @key p1/z3 -/
def amZeitpunkt1 (z : Zeitpunkt1) (f : KalenderTag → Option Wertung) (antrag beschluss : KalenderTag) : Option Wertung :=
  if beschluss.val.toTag < antrag.val.toTag then none
  else match z with
    | .antragstellung => f antrag
    | .beschlussfassung => f beschluss

/-- **§ 1 Z 2 bis 4 (beide Zeitpunkte):** gleich, dann diese Wertung; sonst `offen`.
    * @key p1/z3 -/
def beideZeitpunkte1 (f : KalenderTag → Option Wertung) (antrag beschluss : KalenderTag) : Option Wertung :=
  match amZeitpunkt1 .antragstellung f antrag beschluss, amZeitpunkt1 .beschlussfassung f antrag beschluss with
  | some x, some y => some (if x = y then x else .offen)
  | _, _ => none

/-! ## Ausländische Akte (§ 2) -/

/-- Wo und von wem der Akt errichtet wurde. -/
inductive Ort2 where
  /-- Im Inland (§ 1 Satz 2). -/
  | inland
  /-- Von einer Behörde oder einem öffentlichen Organ im Ausland, das einer inländischen Behörde untersteht (§ 2 Abs 1). -/
  | auslandUnterInlaendischerBehoerde
  /-- Im Ausland, aufgrund einer völkerrechtlichen Vereinbarung oder eines Rechtsakts der EU ohne gesonderte Vollstreckbarerklärung zu vollstrecken (§ 2 Abs 2). -/
  | auslandOhneVollstreckbarerklaerung
  /-- Sonst im Ausland. -/
  | auslandSonst
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1:** Gehört der Akt zu einer der in Abs 1 genannten Ziffern, ‚Z 1 bis 10 und 12 bis 15‘? Nicht genannt sind Z 11 (Bescheid des Versicherungsträgers) und Z 16 bis 18 (Schiedsspruch und Schiedsvergleich, Notariatsakt, Beschluss im Restrukturierungsverfahren).
    * @key p2/abs1 -/
def vonAbs1Erfasst2 : Akt1 → Bool
  | .bescheidDesVersicherungstraegers | .schiedsspruch _ | .schiedsvergleich | .notariatsakt _ | .restrukturierungsbeschluss _ => false
  | _ => true

/-- **§ 2 Abs 1 und 2:** Stellt § 2 den Akt einem inländischen gleich? Abs 1: Akt einer dem Inland unterstellten Behörde im Ausland zu einer genannten Ziffer `besteht`, zu einer anderen ‚nicht geregelt‘. Abs 2: jeder Akt nach § 1, der ohne gesonderte Vollstreckbarerklärung zu vollstrecken ist, `besteht`. Inländische und sonstige ausländische Akte regelt § 2 nicht.
    * @key p2/abs1
    * @key p2/abs2 -/
def gleichstellung2 (o : Ort2) (a : Akt1) : Ausgang :=
  match o with
  | .auslandUnterInlaendischerBehoerde => if vonAbs1Erfasst2 a then .besteht else .nichtGeregelt
  | .auslandOhneVollstreckbarerklaerung => .besteht
  | _ => .nichtGeregelt

/-- **§ 1 Satz 2 und § 2 (je Sicht):** Ist der Akt ein Exekutionstitel nach §§ 1 und 2? Im Inland `titel1`; im Ausland, wenn § 2 ihn gleichstellt (`gleichstellung2`), wie der gleichartige inländische Akt (`titel1` mit seinen Voraussetzungen), sonst ‚nicht geregelt‘ (dann braucht er eine Vollstreckbarerklärung: `Vollstreckbarerklaerung403.bedarf403`).
    * @key p1/t1/satz2
    * @key p2/abs1
    * @key p2/abs2 -/
def exekutionstitel2 (s : Sicht1) (o : Ort2) (a : Akt1) (leistungsbefehl : Wertung) : Ausgang :=
  match o with
  | .inland => titel1 s a leistungsbefehl
  | _ => if gleichstellung2 o a = .besteht then titel1 s a leistungsbefehl else .nichtGeregelt

/-! ## Titel als Voraussetzung (§ 1 Satz 1) -/

/-- **§ 1 Satz 1:** Die Durchsetzung durch gerichtliche Exekution ‚setzt einen Exekutionstitel voraus‘ (notwendige Bedingung): `titel` ist das Ergebnis nach §§ 1 und 2 (`exekutionstitel2`), `andererTitel` die Wertung, ob ein Titel nach einem anderen Gesetz vorliegt. Liegt keiner vor, `ausgeschlossen`; liegt einer vor, ‚nicht geregelt‘ (die übrigen Voraussetzungen der Exekution stehen anderswo); sonst `offen`. Ein Titel, den §§ 1 und 2 nicht ergeben (‚nicht geregelt‘) oder ausschließen, zählt hier als keiner nach §§ 1 und 2.
    * @key p1/t1/satz1 -/
def durchsetzung1 (titel : Ausgang) (andererTitel : Wertung) : Ausgang :=
  let nach1und2 : Wertung := match titel with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  notwendigeBedingung (Wertung.oder nach1und2 andererTitel)

/-! ## Sätze -/

/-- **§ 1 Z 1 bis 18:** Je Ziffer der Titel nach dem Wortlaut: rechtskräftiges Urteil `besteht`, mit hemmendem Rechtsmittel ‚nicht geregelt‘, offen `offen`; Zahlungsbefehl, Aufkündigung (nur über die Sachen der Z 4), Verwaltungsakte mit Vollstreckbarkeit und Überweisung, Schiedsspruch, Notariatsakt und die übrigen. -/
theorem titel1_beispiele :
    titel1 .wortlaut (.urteil .ja .ja) .offen = .besteht ∧
    titel1 .wortlaut (.urteil .nein .ja) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.urteil .nein .nein) .offen = .besteht ∧
    titel1 .wortlaut (.urteil .nein .offen) .offen = .offen ∧
    titel1 .wortlaut (.zahlungsauftragWechsel .ja) .offen = .besteht ∧
    titel1 .wortlaut (.zahlungsauftragWechsel .nein) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.unterlassungsauftrag .nein .ja) .offen = .besteht ∧
    titel1 .wortlaut (.unterlassungsauftrag .nein .nein) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.zahlungsbefehl .ja) .offen = .besteht ∧
    titel1 .wortlaut (.aufkuendigung .ja .ja) .offen = .besteht ∧
    titel1 .wortlaut (.aufkuendigung .nein .ja) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.uebergabeauftrag .ja) .offen = .besteht ∧
    titel1 .wortlaut (.vergleichVorGericht .ja false) .offen = .besteht ∧
    titel1 .wortlaut (.vergleichVorGericht .nein false) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.ausserstreitbeschluss .ja) .offen = .besteht ∧
    titel1 .wortlaut (.anmeldungsverzeichnis .ja) .offen = .besteht ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .ja .kostenOderPrivatrecht) .offen = .besteht ∧
    titel1 .wortlaut (.geldstrafeDesGerichts .nein) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.verwaltungsentscheidungPrivatrecht .ja .ja) .offen = .besteht ∧
    titel1 .wortlaut (.verwaltungsentscheidungPrivatrecht .ja .nein) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.verwaltungsakt .ja .ja) .offen = .besteht ∧
    titel1 .wortlaut (.verwaltungsakt .nein .ja) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.zahlungsauftragAbgaben .ja) .offen = .besteht ∧
    titel1 .wortlaut (.rueckstandsausweis .ja .nein) .offen = .besteht ∧
    titel1 .wortlaut (.verwaltungsstrafe .ja .offen) .offen = .offen ∧
    titel1 .wortlaut (.verwaltungsstrafe .ja .ja) .offen = .besteht ∧
    titel1 .wortlaut (.vergleichVorOrgan .nein) .offen = .nichtGeregelt ∧
    titel1 .wortlaut (.schiedsspruch .ja) .offen = .besteht ∧
    titel1 .wortlaut (.notariatsakt .ja) .offen = .besteht ∧
    titel1 .wortlaut (.restrukturierungsbeschluss .ja) .offen = .besteht ∧
    titel1 .wortlaut (.restrukturierungsbeschluss .offen) .offen = .offen := by decide

/-- **§ 1 Z 8 mit § 497 Abs 2 (Grenztage):** Rechtskräftiger Verfall vom 30. September 2014: kein Titel nach § 1; vom 1. Oktober 2014: Titel. Kosten, privatrechtliche Ansprüche und verfallene Sicherheit: Titel in jeder Fassung. -/
theorem titel1z8_uebergang :
    titel1 .wortlaut (.strafgerichtserkenntnis .ja (.vermoegensrechtlich (kt 2014 9 30))) .ja = .nichtGeregelt ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .ja (.vermoegensrechtlich (kt 2014 10 1))) .ja = .besteht ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .offen (.vermoegensrechtlich (kt 2014 10 1))) .ja = .offen ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .ja .kostenOderPrivatrecht) .ja = .besteht ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .nein .verfalleneSicherheit) .ja = .nichtGeregelt ∧
    titel1 .wortlaut (.strafgerichtserkenntnis .ja .verfalleneSicherheit) .ja = .besteht := by decide

/-- **§ 1 Z 11 und Z 16 (für alle Sichten):** Der Bescheid des Versicherungsträgers und der Vergleich vor dem Schiedsgericht sind ohne weitere Voraussetzung Titel; nach der Rechtsprechung nur mit Leistungsbefehl (ohne ihn `ausgeschlossen`). -/
theorem ohneVoraussetzung1 (s : Sicht1) :
    titel1 s .bescheidDesVersicherungstraegers .ja = .besteht ∧ titel1 s .schiedsvergleich .ja = .besteht ∧
    titel1 .rechtsprechung .bescheidDesVersicherungstraegers .nein = .ausgeschlossen ∧
    titel1 .wortlaut .schiedsvergleich .nein = .besteht := by
  cases s <;> decide

/-- **Spannung (RS0000012, RS0000022):** Ein rechtskräftiges Urteil ohne Leistungsbefehl (etwa ein Feststellungsurteil): nach dem Wortlaut Titel, nach der Rechtsprechung `ausgeschlossen`, beide Sichten zusammen `offen`; mit Leistungsbefehl in beiden Titel; offener Leistungsbefehl in der Rechtsprechung `offen`. -/
theorem leistungsbefehl1_sichten :
    titel1 .wortlaut (.urteil .ja .nein) .nein = .besteht ∧
    titel1 .rechtsprechung (.urteil .ja .nein) .nein = .ausgeschlossen ∧
    titelBeide1 (.urteil .ja .nein) .nein = .offen ∧
    titelBeide1 (.urteil .ja .nein) .ja = .besteht ∧
    titel1 .rechtsprechung (.urteil .ja .nein) .offen = .offen ∧
    titel1 .rechtsprechung (.urteil .nein .ja) .offen = .nichtGeregelt ∧
    titelBeide1 (.urteil .nein .ja) .ja = .nichtGeregelt := by decide

/-- **Spannung (RS0000260):** Vergleich vor dem Notar als Gerichtskommissär: nach dem Wortlaut `offen`, nach der Rechtsprechung `ausgeschlossen`; vor dem Gericht selbst in beiden Titel. -/
theorem notar1_sichten :
    titel1 .wortlaut (.vergleichVorGericht .ja true) .ja = .offen ∧
    titel1 .rechtsprechung (.vergleichVorGericht .ja true) .ja = .ausgeschlossen ∧
    titel1 .wortlaut (.vergleichVorGericht .nein true) .ja = .nichtGeregelt ∧
    titel1 .rechtsprechung (.vergleichVorGericht .ja false) .ja = .besteht ∧
    titelBeide1 (.vergleichVorGericht .ja true) .ja = .offen := by decide

/-- **Abgleich mit `ZPO.Vergleich204` (§ 1 Z 5 und § 204 ZPO, für alle Eingaben):** Wo `ZPO.Vergleich204.gerichtlicherVergleichAlsTitel` den Vergleich als Titel ausschließt, schließt ihn auch die Sicht der Rechtsprechung aus. -/
theorem vergleich1_wie_204 (p lb : Wertung) (notar : Bool)
    (h : ZPO.Vergleich204.gerichtlicherVergleichAlsTitel notar = .ausgeschlossen) :
    titel1 .rechtsprechung (.vergleichVorGericht p notar) lb = .ausgeschlossen := by
  cases notar
  · simp [ZPO.Vergleich204.gerichtlicherVergleichAlsTitel] at h
  · cases lb <;> simp [titel1, ausschlussNachRechtsprechung1, Wertung.oder, Wertung.nicht, Wertung.ofBool]

/-- **Spannung (RS0000187, RS0002106):** Vollstreckbarer Rückstandsausweis ohne den Inhalt nach § 229 BAO: nach dem Wortlaut Titel, nach der Rechtsprechung `ausgeschlossen`; offener Inhalt `offen`; mit Inhalt Titel. -/
theorem rueckstandsausweis1_sichten :
    titel1 .wortlaut (.rueckstandsausweis .ja .nein) .ja = .besteht ∧
    titel1 .rechtsprechung (.rueckstandsausweis .ja .nein) .ja = .ausgeschlossen ∧
    titel1 .rechtsprechung (.rueckstandsausweis .ja .offen) .ja = .offen ∧
    titel1 .rechtsprechung (.rueckstandsausweis .ja .ja) .ja = .besteht ∧
    titel1 .rechtsprechung (.rueckstandsausweis .nein .offen) .ja = .nichtGeregelt ∧
    titel1 .rechtsprechung (.zahlungsauftragAbgaben .ja) .ja = .besteht ∧
    inhalt229BAO1 ⟨true, true, false⟩ = .ja ∧ inhalt229BAO1 ⟨true, false, true⟩ = .nein ∧ inhalt229BAO1 ⟨true, true, true⟩ = .ja := by decide

/-- **§ 1 Z 7, Lesarten (für alle Akte):** Außer beim Beschluss im Insolvenzverfahren rechnen beide Lesarten gleich. Rechtskräftiger Beschluss, nach § 61 IO nicht vollstreckbar: nach der einen Lesart kein Titel nach § 1 (`nein`), nach der anderen Titel (`ja`); zusammen `offen`. -/
theorem lesartenZ7_1_abweichung (a : Akt1) (h : ∀ r v, a ≠ .insolvenzbeschluss r v) :
    voraussetzungNach1 .beschluesseUndEintragungen a = voraussetzungNach1 .nurEintragungen a ∧
    voraussetzungNach1 .beschluesseUndEintragungen (.insolvenzbeschluss .ja .nein) = .nein ∧
    voraussetzungNach1 .nurEintragungen (.insolvenzbeschluss .ja .nein) = .ja ∧
    titel1 .wortlaut (.insolvenzbeschluss .ja .nein) .ja = .offen ∧
    titel1 .wortlaut (.insolvenzbeschluss .ja .ja) .ja = .besteht ∧
    titel1 .wortlaut (.insolvenzbeschluss .nein .ja) .ja = .nichtGeregelt := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  cases a <;> try rfl
  exact absurd rfl (h _ _)

/-- **§ 2 Abs 1 (Grenzen der Liste):** Genannt sind Z 1 bis 10 und 12 bis 15, nicht Z 11 und Z 16 bis 18: Der Akt einer dem Inland unterstellten Behörde im Ausland zu Z 1, 9, 10, 12, 13 und 15 ist gleichgestellt, zu Z 11, 16, 17 und 18 regelt § 2 Abs 1 nichts. -/
theorem abs1_ziffern2 :
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.geldstrafeDesGerichts .ja) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.zahlungsauftragAbgaben .ja) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.schiedsspruch .ja) = .nichtGeregelt ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde .bescheidDesVersicherungstraegers = .nichtGeregelt ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.urteil .ja .nein) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.vergleichVorOrgan .ja) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.verwaltungsentscheidungPrivatrecht .ja .ja) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.verwaltungsakt .ja .ja) = .besteht ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde .schiedsvergleich = .nichtGeregelt ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.notariatsakt .ja) = .nichtGeregelt ∧
    gleichstellung2 .auslandUnterInlaendischerBehoerde (.restrukturierungsbeschluss .ja) = .nichtGeregelt := by decide

/-- **§ 2 Abs 2 (für alle Sichten und Akte):** Ein im Ausland errichteter Akt, der ohne gesonderte Vollstreckbarerklärung zu vollstrecken ist, ist genau so Titel wie der gleichartige inländische. -/
theorem abs2_wie_inland2 (s : Sicht1) (a : Akt1) (lb : Wertung) :
    exekutionstitel2 s .auslandOhneVollstreckbarerklaerung a lb = exekutionstitel2 s .inland a lb := by
  simp [exekutionstitel2, gleichstellung2]

/-- **§ 2 Abs 1 (für alle Sichten und Akte):** Der Akt einer dem Inland unterstellten Behörde im Ausland ist genau dann wie der inländische zu beurteilen, wenn Abs 1 die Ziffer nennt oder der inländische Akt nach § 1 ohnehin ‚nicht geregelt‘ ist. -/
theorem abs1_wie_inland2 (s : Sicht1) (a : Akt1) (lb : Wertung) :
    exekutionstitel2 s .auslandUnterInlaendischerBehoerde a lb = exekutionstitel2 s .inland a lb ↔
      (vonAbs1Erfasst2 a = true ∨ titel1 s a lb = .nichtGeregelt) := by
  simp only [exekutionstitel2, gleichstellung2]
  by_cases h : vonAbs1Erfasst2 a = true
  · simp [h]
  · simp only [h, Bool.false_eq_true, ite_false, false_or]
    constructor
    · intro e; exact e.symm
    · intro e; exact e.symm

/-- **§ 2:** Titel eines Konsulats zu Z 1 wie im Inland, zu Z 11 ‚nicht geregelt‘; Europäischer Vollstreckungstitel (Abs 2, RS0121998) wie ein inländisches Urteil; sonst im Ausland ‚nicht geregelt‘. -/
theorem euvt2_beispiel :
    exekutionstitel2 .wortlaut .auslandUnterInlaendischerBehoerde (.urteil .ja .nein) .ja = .besteht ∧
    exekutionstitel2 .wortlaut .auslandUnterInlaendischerBehoerde .bescheidDesVersicherungstraegers .ja = .nichtGeregelt ∧
    exekutionstitel2 .wortlaut .inland .bescheidDesVersicherungstraegers .ja = .besteht ∧
    exekutionstitel2 .rechtsprechung .auslandOhneVollstreckbarerklaerung (.urteil .ja .nein) .ja = .besteht ∧
    exekutionstitel2 .rechtsprechung .auslandOhneVollstreckbarerklaerung (.urteil .ja .nein) .nein = .ausgeschlossen ∧
    exekutionstitel2 .wortlaut .auslandSonst (.urteil .ja .nein) .ja = .nichtGeregelt ∧
    exekutionstitel2 .wortlaut .inland (.urteil .nein .ja) .ja = .nichtGeregelt := by decide

/-- **§ 1 Satz 1:** Ohne Titel `ausgeschlossen`, mit Titel nach § 1 oder einem anderen Gesetz ‚nicht geregelt‘ (Bedingung erfüllt), offen `offen`; ein nach der Rechtsprechung ausgeschlossener Titel zählt nicht, ein anderer kann ihn ersetzen. -/
theorem durchsetzung1_beispiele :
    durchsetzung1 .besteht .nein = .nichtGeregelt ∧ durchsetzung1 .nichtGeregelt .nein = .ausgeschlossen ∧
    durchsetzung1 .nichtGeregelt .ja = .nichtGeregelt ∧ durchsetzung1 .ausgeschlossen .nein = .ausgeschlossen ∧
    durchsetzung1 .offen .nein = .offen ∧ durchsetzung1 .nichtGeregelt .offen = .offen ∧
    durchsetzung1 .ausgeschlossen .ja = .nichtGeregelt := by decide

/-- **§ 1 Z 3, Fristende auf einem Feiertag:** Zustellung am Dienstag, 10. 11. 2026; die vier Wochen enden rechnerisch am Feiertag 8. 12. 2026, nach § 126 Abs 2 ZPO am 9. 12. Am 9. 12. unterliegt der Zahlungsbefehl noch dem Einspruch, am 10. 12. nicht mehr. Einspruch am 9. 12.: rechtzeitig, kein Titel; am 10. 12.: verspätet, Titel; am Tag der Zustellung: rechtzeitig; vor der Zustellung: `none`. -/
theorem zahlungsbefehl1_feiertag :
    ZPO.Mahnverfahren245.einspruchFristEnde (argKalender .offen) (tagNr 2026 11 10) = tagNr 2026 12 9 ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none (kt 2026 12 9) = some .nein ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none (kt 2026 12 10) = some .ja ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 12 9)) (kt 2026 12 10) = some .nein ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 12 10)) (kt 2026 12 11) = some .ja ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 11 10)) (kt 2026 12 11) = some .nein ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 11 9)) (kt 2026 12 11) = none ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 12 10)) (kt 2026 12 9) = some .nein := by
  decide +kernel

/-- **§ 1 Z 3, Fristende auf einem Samstag:** Zustellung am Samstag, 14. 11. 2026; die Frist endet rechnerisch am Samstag, 12. 12., verschoben auf Montag, 14. 12. 2026: am 14. 12. noch kein Titel, am 15. 12. Titel. -/
theorem zahlungsbefehl1_samstag :
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 14) none (kt 2026 12 12) = some .nein ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 14) none (kt 2026 12 14) = some .nein ∧
    zahlungsbefehl1 (argKalender .offen) (kt 2026 11 14) none (kt 2026 12 15) = some .ja := by
  decide +kernel

/-- **Abgleich mit `ZPO.Mahnverfahren245` (§ 1 Z 3 und § 249 ZPO, für alle Tage):** Ist der Einspruch nach `ZPO.Mahnverfahren245.einspruchRechtzeitig` rechtzeitig, unterliegt der Zahlungsbefehl an keinem Tag ‚einem Einspruch nicht mehr‘. -/
theorem zahlungsbefehl1_wie_249 (k : Fristkalender) (z e s : KalenderTag)
    (h : ZPO.Mahnverfahren245.einspruchRechtzeitig k z.val.toTag e.val.toTag = true) :
    zahlungsbefehl1 k z (some e) s = some .nein := by
  simp only [ZPO.Mahnverfahren245.einspruchRechtzeitig, decide_eq_true_eq] at h
  obtain ⟨h1, h2⟩ := h
  simp only [zahlungsbefehl1, fristOhneBehelfAbgelaufen1]
  have h3 : ¬ (e.val.toTag < z.val.toTag) := Nat.not_lt.mpr h1
  by_cases h4 : s.val.toTag ≤ ZPO.Mahnverfahren245.einspruchFristEnde k z.val.toTag
  · simp [h3, h4]
  · simp [h3, h4, h2]

/-- **Abgleich mit `ZPO.Unterlassungsauftrag549` (§ 1 Z 2 und § 549 Abs 3 ZPO, für alle Tage):** Rechtzeitige Einwendungen nach `ZPO.Unterlassungsauftrag549.einwendungenRechtzeitig549` verhindern den Titel aus diesem Grund an jedem Tag; verspätete Einwendungen hindern ihn nach dem Ende der Frist nicht. -/
theorem unterlassungsauftrag1_wie_549 (k : Fristkalender) (z e s : KalenderTag) :
    (ZPO.Unterlassungsauftrag549.einwendungenRechtzeitig549 k z.val.toTag e.val.toTag = .besteht →
      unterlassungsauftrag1 k z (some e) s = some .nein) ∧
    (ZPO.Unterlassungsauftrag549.einwendungenRechtzeitig549 k z.val.toTag e.val.toTag = .ausgeschlossen →
      ZPO.Unterlassungsauftrag549.einwendungsfristEnde549 k z.val.toTag < s.val.toTag →
      unterlassungsauftrag1 k z (some e) s = some .ja) := by
  simp only [ZPO.Unterlassungsauftrag549.einwendungenRechtzeitig549, unterlassungsauftrag1, fristOhneBehelfAbgelaufen1]
  by_cases h1 : e.val.toTag < z.val.toTag
  · simp [h1]
  · by_cases h2 : e.val.toTag ≤ ZPO.Unterlassungsauftrag549.einwendungsfristEnde549 k z.val.toTag
    · constructor
      · intro _
        by_cases h4 : s.val.toTag ≤ ZPO.Unterlassungsauftrag549.einwendungsfristEnde549 k z.val.toTag
        · simp [h1, h4]
        · simp [h1, h2, h4]
      · intro h; simp [h1, h2] at h
    · constructor
      · intro h; simp [h1, h2] at h
      · intro _ hs
        have h4 : ¬ (s.val.toTag ≤ ZPO.Unterlassungsauftrag549.einwendungsfristEnde549 k z.val.toTag) := Nat.not_le.mpr hs
        simp [h1, h2, h4]

/-- **§ 1 Z 2 und § 549 Abs 4 Satz 2 ZPO:** Wurde vorläufige Vollstreckbarkeit zuerkannt, ist der Unterlassungsauftrag nach Z 2 Titel, auch wenn die Frist für Einwendungen noch läuft; nach § 549 Abs 4 Satz 2 ZPO wirkt die vorläufige Vollstreckbarkeit erst ab der Zustellung des Beschlusses. Ohne Zuerkennung ist er vor Ablauf der Frist kein Titel nach Z 2 (Einwendungsfrist mit Fristende am Feiertag: Zustellung am 24. 11. 2026, Ende am 9. 12.). -/
theorem unterlassungsauftrag1_und_549 :
    titel1 .wortlaut (.unterlassungsauftrag .nein .ja) .ja = .besteht ∧
    ZPO.Unterlassungsauftrag549.vorlaeufigeVollstreckbarkeitWirkt549 false false = .ausgeschlossen ∧
    ZPO.Unterlassungsauftrag549.vorlaeufigeVollstreckbarkeitWirkt549 true false = .besteht ∧
    unterlassungsauftrag1 (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 9) = some .nein ∧
    unterlassungsauftrag1 (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 10) = some .ja ∧
    unterlassungsauftrag1 (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 9)) (kt 2026 12 10) = some .nein := by
  decide +kernel

/-- **§ 1 Z 2 und Z 4, Fristende am Feiertag:** Wechselzahlungsauftrag zugestellt am 24. 11. 2026 (vierzehn Tage, Ende verschoben vom 8. auf den 9. 12.); Aufkündigung zugestellt am 10. 11. 2026 (vier Wochen, ebenso): am 9. 12. kein Titel, am 10. 12. Titel; Einwendungen am 9. 12. rechtzeitig. -/
theorem wechsel1_aufkuendigung1_feiertag :
    zahlungsauftragWechsel1 (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 9) = some .nein ∧
    zahlungsauftragWechsel1 (argKalender .offen) (kt 2026 11 24) none (kt 2026 12 10) = some .ja ∧
    zahlungsauftragWechsel1 (argKalender .offen) (kt 2026 11 24) (some (kt 2026 12 9)) (kt 2026 12 10) = some .nein ∧
    aufkuendigung1 (argKalender .offen) (kt 2026 11 10) none (kt 2026 12 9) = some .nein ∧
    aufkuendigung1 (argKalender .offen) (kt 2026 11 10) none (kt 2026 12 10) = some .ja ∧
    aufkuendigung1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 12 9)) (kt 2026 12 10) = some .nein ∧
    aufkuendigung1 (argKalender .offen) (kt 2026 11 10) (some (kt 2026 12 10)) (kt 2026 12 10) = some .ja := by
  decide +kernel

/-- **Spannung zum maßgeblichen Tag (siehe Kopf):** Zahlungsbefehl zugestellt am 10. 11. 2026, Einspruchsfrist bis 9. 12.: Antrag am 9. 12., Beschluss am 10. 12. – nach dem Tag des Antrags kein Titel (`nein`), nach dem Tag des Beschlusses Titel (`ja`), zusammen `offen`; Antrag am 10. 12. in beiden Titel; Beschluss vor dem Antrag `none`. -/
theorem zeitpunkt1_spannung :
    amZeitpunkt1 .antragstellung (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 9) (kt 2026 12 10) = some .nein ∧
    amZeitpunkt1 .beschlussfassung (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 9) (kt 2026 12 10) = some .ja ∧
    beideZeitpunkte1 (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 9) (kt 2026 12 10) = some .offen ∧
    beideZeitpunkte1 (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 10) (kt 2026 12 10) = some .ja ∧
    beideZeitpunkte1 (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 1) (kt 2026 12 9) = some .nein ∧
    beideZeitpunkte1 (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 10) (kt 2026 12 9) = none ∧
    amZeitpunkt1 .antragstellung (zahlungsbefehl1 (argKalender .offen) (kt 2026 11 10) none) (kt 2026 12 10) (kt 2026 12 9) = none := by
  decide +kernel

/-- **Abgleich mit `AbgEO.Vollstreckbarkeit` (§ 229 BAO, für alle Rückstandsausweise mit Vollstreckbarkeitsklausel):** Ein vollstreckbarer Rückstandsausweis mit Leistungsbefehl ist nach der Sicht der Rechtsprechung genau dann ein Titel nach § 1 Z 13, wenn `AbgEO.Vollstreckbarkeit.Rueckstandsausweis.pruefe` ihn als tauglich ansieht; sonst `ausgeschlossen`. -/
theorem rueckstandsausweis1_wie_229BAO (r : AbgEO.Vollstreckbarkeit.Rueckstandsausweis) (hk : r.klausel = true) :
    (titel1 .rechtsprechung (.rueckstandsausweis .ja (inhalt229BAO1 r)) .ja = .besteht ↔ r.pruefe = .tauglich) ∧
    (r.pruefe ≠ .tauglich → titel1 .rechtsprechung (.rueckstandsausweis .ja (inhalt229BAO1 r)) .ja = .ausgeschlossen) := by
  rcases r with ⟨a, b, c⟩
  subst hk
  cases a <;> cases b <;> decide

end AustrianLawLean.EO.Exekutionstitel1
