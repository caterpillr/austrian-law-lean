import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Gebrauchsabgaben der Gemeinden: Wien (Tarif, Fassungen 2026 und 2027), Kärnten, Niederösterreich (Tarif), Oberösterreich, Steiermark, Salzburg und Tirol (Unternehmen)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`), und die **im RIS schon kundgemachte Fassung ab 1. Jänner 2027** des Wiener Gebrauchsabgabegesetzes 1966
(`--datum 2027-01-01`, § 18 `LWI40018346`: Valorisierung nach § 17b, kundgemacht im Amtsblatt Nr. 38/2026). Bei den anderen gelesenen Gesetzen gibt es keine kundgemachte Änderung für 2027.
Rechtsgrundlage der Gemeinden: § 16 Abs 1 Z 14 FAG 2024 (ausschließliche Gemeindeabgabe für den Gebrauch öffentlichen Grundes, `NOR40261443`) und § 8 Abs 5 F-VG 1948; die Sätze der Gemeinden (Verordnung, Beschluss) sind **Eingaben**.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Wien | Gebrauchsabgabegesetz 1966, §§ 1, 9, 10, 17b, 18 samt Tarif; Anlage I (LGBl. Nr. 3/2026) | `LWI40016410`, `LWI40015629`, `LWI40013694`, `LWI40018018`, `LWI40018244` (ab 1. 1. 2027 `LWI40018346`) |
| Kärnten | Gebrauchsabgabegesetz (K-GAbgG), §§ 1, 5, 6 | `LKT12000141`, `LKT12000145`, `LKT12000146` |
| Niederösterreich | Gebrauchsabgabegesetz 1973, §§ 1, 9, 10; Gebrauchsabgabetarif 2025 | `LNO40013361`, `LNO40013370`, `LNO40013371`; `LNO40073434` |
| Oberösterreich | Gebrauchsabgabengesetz, §§ 1, 2 (nur gemeindeeigene Unternehmungen) | `LOO12000847`, `LOO12000848` |
| Salzburg | Gebrauchsabgabegesetz, §§ 1, 2 (nur gemeindeeigene Versorgungsunternehmungen) | `LSB40001049`, `LSB12007348` |
| Tirol | Gebrauchsabgabegesetz, §§ 1, 4 (nur Betriebe der Versorgung und des Verkehrs) | `LTI40009607`, `LTI40009610` |
| Steiermark | Benützungsabgabegesetz, §§ 1, 2 (nur gemeindeeigene Versorgungsunternehmen) | `LST40009561`, `LST40009562` |
| Graz, Linz (Gemeinderecht) | Graz: Richtlinie betreffend Entgelte für die Benützung öffentlichen Gutes (Indexanpassung 2026); Linz: Gebrauchsabgabenordnung und Tarifordnung für Sondernutzungen | `GEMRE_ST_60101_A10_1_073072_2004_0076`; `GEMRE_OB_40101_201_a_1_PI`, `GEMRE_OB_40101_501_B_ZS61001ZF_2025` |
| Burgenland, Vorarlberg | **nicht gefunden** (siehe unten) | – |

Zitate (Wortlaut RIS):
* **Wien, § 1 Abs 1 und 3, § 9 Abs 1 und 1a, § 10 Abs 2 (`LWI40016410`, `LWI40015629`, `LWI40013694`):** „ist vorher eine Gebrauchserlaubnis zu erwirken, wenn die Art des Gebrauches im angeschlossenen Tarif (Sondernutzung) angegeben ist“; „Für eine in Anlage I umschriebene Nutzung öffentlichen Grundes im Sinne des Abs. 1 ist deren Beginn, Art, Umfang und Dauer der Behörde vor Beginn der Nutzung anzuzeigen.“
  „Der Träger einer Gebrauchserlaubnis für öffentlichen Grund in der Gemeinde gemäß § 1“ hat „eine Gebrauchsabgabe zu entrichten“; § 9 Abs 1a: wer „öffentlichen Grund in der Gemeinde (§ 1) gemäß angeschlossenem Tarif benutzt ohne vorher eine Gebrauchserlaubnis erwirkt zu haben“, hat „die Gebrauchsabgabe entsprechend dem angeschlossenen Tarif zu entrichten“. § 10 Abs 2: „Form und Höhe der Gebrauchsabgabe richten sich nach dem angeschlossenen, einen Bestandteil dieses Gesetzes bildenden Tarif.“
* **Wien, § 17b Abs 1 und 2 (`LWI40018018`):** „Die Gebrauchsabgabe nach Tarif A, B und D verändert sich in jenem Maße, in welchem sich der von der Bundesanstalt Statistik Austria verlautbarte und im Amtsblatt der Stadt Wien kundgemachte Verbraucherpreisindex 2010 oder des an seine Stelle tretenden Indexes“ zum Stichtag 30. Juni verändert hat, „wobei die Änderung mindestens 3 % (Schwellenwert) betragen muss“;
  „Die Anpassung tritt mit Beginn des der Indexanpassung nachfolgenden 1. Jänner in Kraft.“ Die Beträge werden „auf 10 Cent aufgerundet“.
* **Wien, Tarif im § 18, Fassung vom 7. 12. 2026 (`LWI40018244`) und ab 1. 1. 2027 (`LWI40018346`):** Tarif D Post 2: „für Vorgärten (Aufstellung von Tischen, Sesseln u. a.) vor Geschäftslokalen zur Verabreichung von Speisen und zum Ausschank von Getränken je begonnenen m² Fläche und je begonnenen Monat in der Zone 1 gemäß Anlage II 24,50 Euro, in der Zone 2 gemäß Anlage II 12,40 Euro und in der Zone 3 gemäß Anlage II 2,60 Euro.“
  Ab 1. 1. 2027: „in der Zone 1 gemäß Anlage II 25,70 Euro, in der Zone 2 gemäß Anlage II 13 Euro und in der Zone 3 gemäß Anlage II 2,80 Euro“. Tarif D Post 3: „für gedeckte Vorbauten (Veranden u. dgl.) je begonnenen m² der Grundfläche und je begonnenen Monat in der Zone 1 gemäß Anlage II 30 Euro, in der Zone 2 gemäß Anlage II 20 Euro und in der Zone 3 gemäß Anlage II 10 Euro“.
  Tarif A Post 11: „je Stand und Tag in der Zone 1 gemäß Anlage II 19,10 Euro, in der Zone 2 gemäß Anlage II 16,70 Euro und in der Zone 3 gemäß Anlage II 14,80 Euro“, ab 1. 1. 2027 „20 Euro“, „17,50 Euro“ und „15,50 Euro“. Tarif A Post 12 „je Stand und Woche 11,80 Euro“, ab 1. 1. 2027 „12,40 Euro“.
  Tarif A Post 7 „je Fahrzeug und je begonnenen Monat 181,60 Euro“, ab 1. 1. 2027 „190 Euro“.
* **Wien, § 18 Abs 16 Z 3 und Abs 18 Z 2 und 4 (`LWI40018244`):** „Die am 1. Jänner 2023 bestehenden Gebrauchserlaubnisse nach den verschobenen Tarifposten gelten im bewilligten Umfang weiter, jedoch entfällt die Abgabepflicht ab 1. Jänner 2023 von Gesetzes wegen; sonstige Endigungsgründe bleiben unberührt.“
  Abs 18 Z 4: „Die Gebrauchsabgabe für zum Zeitpunkt des Inkrafttretens der Tarifänderungen durch das Landesgesetz LGBl. für Wien Nr. 3/2026 aufrechte Gebrauchserlaubnisse nach den Tarifposten B 24, D 1, D 3, D 4 und D 5 bemisst sich für 2026 weiterhin nach diesen Tarifposten in der Fassung vor dem Landesgesetz LGBl. für Wien Nr. 3/2026 und ab 1. Jänner 2027 nach diesen Tarifposten in der Fassung LGBl. für Wien Nr. 3/2026.“
* **Wien, Anlage I (RIS-Anhang `LWI40018020`, Datei `Anlage_I.pdf`, im authentischen LGBl. für Wien Nr. 47/2022 und Nr. 3/2026 ebenso; Fassung Z 1 bis 22):** Z 17 „für Rollbalkenkasten und einziehbare oder lamellenartige Sonnenschutzvorrichtungen, ausgenommen für Räume, die ausschließlich oder überwiegend Wohnzwecken dienen“; Z 20 „für Wetterschutz und Vordächer“; Z 22 „für Lampen oder Scheinwerfer“ (neu mit LGBl. Nr. 3/2026, bisher Tarif B Post 20). Die Z 15 bis 21 stehen seit LGBl. Nr. 47/2022 in Anlage I.
* **Kärnten, § 6 Abs 3 und 5 (`LKT12000146`):** „Die Abgabe ist für vorübergehenden Gebrauch nach Tagen, ansonsten nach Monaten, bei baulichen Anlagen nach Jahren, festzusetzen.“ „Die Abgabe darf 22 Euro für den Tag und 109 Euro für den Monat und 363 Euro für das Jahr nicht übersteigen.“
  § 5 Abs 1 (`LKT12000145`): „Der Bund, das Land und die Gemeinden sind von der Abgabe befreit.“
* **Niederösterreich, § 9 Abs 4 (`LNO40013370`):** „In der Verordnung sind jene Gebrauchsarten des angeschlossenen Tarifes, für die in der Gemeinde eine Gebrauchsabgabe zu entrichten ist, anzuführen und der Abgabesatz, der den im Tarif angeführten Höchstsatz nicht übersteigen darf, festzusetzen.“ Tarif 2025 Post 2 (`LNO40073434`): „Für Vorgärten (Aufstellung von Tischen, Stühlen u.ä., sogenannte Schanigärten) vor Geschäftslokalen aller Art je angefangenen zehn m² der bewilligten Fläche und je begonnenem Monat höchstens € 185,--“.
* **Oberösterreich, Steiermark, Salzburg und Tirol (`LOO12000847`, `LST40009562`, `LSB12007348`, `LTI40009610`):** „Die Gebrauchsabgabe darf 3 v.H. der Roheinnahmen der Unternehmung im Gemeindegebiet nicht übersteigen.“ „Die Abgabe darf 3 v. H. der Bruttoeinnahmen des Versorgungsunternehmens im Gemeindegebiet nicht übersteigen.“ „Die Gebrauchsabgabe darf 6 v.H. der Bemessungsgrundlage jährlich nicht überschreiten.“ „Die Gebrauchsabgabe darf 6 v.H. der Bemessungsgrundlage nicht übersteigen.“
  Alle vier Gesetze erfassen nur Unternehmen der Gemeinde oder mit Beteiligung der Gemeinde (Oberösterreich: mehr als 50 v.H.; Steiermark: Versorgungsunternehmen für Elektrizität, Gas, Wasser, Wärme oder den öffentlichen Verkehr, mehr als 50 v.H. der Anteile bei Gesellschaften, § 1 Abs 2 und 3; Salzburg: gemeindeeigene Versorgungsunternehmungen; Tirol: Versorgung, Entsorgung und Verkehr).
* **Graz, Richtlinie des Gemeinderates (Gemeinderecht, `GEMRE_ST_60101_A10_1_073072_2004_0076`, Amtsblatt Nr. 01/2026):** „Die Stadt Graz hebt für die Sondernutzung öffentlichen Gutes ein Entgelt ein.“ Anhang, Post 1.5: „Gastgärten pro m² und Monat (Mindestentgelt 10 m²) A 19,70 B1 14,80 B2 9,90 C 4,90“ (Euro); die Entgelte sind an den Verbraucherpreisindex gebunden und werden jährlich um die Indexsteigerung erhöht.
* **Linz, Gebrauchsabgabenordnung (Gemeinderecht, RIS `GEMRE_OB_40101_201_a_1_PI`):** „Die Gebrauchsabgabe beträgt 3. v.H. der Roheinnahmen der Unternehmung im Gemeindegebiet.“ mit der Staffel „bis 20 v.H. 0,5 v.H., von 21 v.H. bis 30 v.H. 1 v.H., von 31 v.H. bis 40 v.H. 1,5 v.H., von 41 v.H. bis 50 v.H. 2 v.H., von 51 v.H. bis 60 v.H. 2,5 v.H.“ des Gebrauchs von öffentlichem Gemeindegrund am Gesamtgebrauch.

## Rechtsprechung

* VwGH 6. 5. 2026, Ra 2025/13/0061 (Wr. Gebrauchsabgabegesetz 1966): Rechtssatz zu § 9 (Stammrechtssatz): „§ 9 Wr GebrauchsabgabeG 1966 sieht eine Abgabepflicht für die Nutzung des öffentlichen Grundes in der Gemeinde Wien sowohl aufgrund einer Gebrauchserlaubnis als auch ohne Gebrauchserlaubnis vor.“ Eine abgabenpflichtige Nutzung des öffentlichen Grundes liegt vor, „wenn öffentlicher Grund auf eine im angeschlossenen Tarif angegebene Art gebraucht bzw. gemäß angeschlossenem Tarif benutzt wird“.
  Rechtssatz zu Lampen: Erfolgt durch am Gebäude angebrachte und in den öffentlichen Luftraum ragende Lampen eine Nutzung ohne Gebrauchserlaubnis, „sind für diesen Zeitraum jährlich wiederkehrende Geldleistungen vorzuschreiben“; wann die Lampen angebracht wurden, sei nicht entscheidend. Der Rechtssatz nennt Lampen ohne Bezug auf die Verschiebung der B 20 in Anlage I (LGBl. Nr. 3/2026); ob er für Lampen nach Anlage I Z 22 gilt, ist **nicht geklärt** und hier nicht gefolgert (siehe `offen` in der Paketdatei).
  Rechtssatz zum Abgabenjahr: Die Jahresabgabe ist „für jedes begonnene Abgabenjahr zu entrichten; Abgabenjahr ist das Kalenderjahr“ (§ 11 Abs 3).
* VwGH 19. 3. 2026, Ro 2025/05/0012 (Tarif D Post 2): Rechtssatz: „Schanigärten fallen unter die in Tarif D Post 2 GAG genannten ‚Vorgärten‘“; nach einem weiteren Rechtssatz ist eine Gebrauchserlaubnis nicht schon deshalb zu versagen, weil sich der beantragte Schanigarten seitlich über die Front des Lokals hinaus erstreckt. Das Modell bildet das Ausmaß als Eingabe (`menge`).
* VfGH 5. 6. 2025, G51/2024 (Wr. Gebrauchsabgabegesetz 1966 § 2 Abs 6a, § 6a): Ablehnung eines Parteiantrags (Haftungsausschluss der Stadt Wien bei Sondernutzung); keine Abgabenhöhe, nicht modelliert.
* VfGH 22. 9. 2026, V62/2026 ua (ECLI:AT:VFGH:2026:V62.2026; Wr. Gebrauchsabgabegesetz 1966 §§ 1, 1b, 2, 16, Zonierungsverordnung für Wien –
  Innere Stadt II): Zurückweisung von Individualanträgen auf Aufhebung von Teilen der Verordnung. Der Rechtssatz sagt: „Den antragstellenden
  Gesellschaften steht es offen, einen Antrag gemäß §2 Abs1 GAG auf Erteilung einer Gebrauchserlaubnis nach Tarif D Post 5 GAG zu stellen.“
  Er betrifft die Zulässigkeit des Individualantrags (zumutbarer Weg über Bescheid und Verwaltungsgericht), nicht Abgabe oder Erlaubnis in
  der Sache; das Modell bildet weder das Erlaubnisverfahren noch Rechtsschutz ab, es ändert sich nichts.
* **Linz, Rechtsnatur der Sondernutzungsentgelte (Tarifordnung für die Sondernutzung, Fassung 2025):** Eine Entscheidung des VfGH, des VwGH oder der Gerichte zur Frage, ob die Entgelte der Tarifordnung Abgaben oder privatrechtliche Entgelte sind, wurde im RIS **nicht gefunden** (Suchworte „Sondernutzung“, „Gebrauchsabgabenordnung“, „Tarifordnung“ in Vfgh, Vwgh, Lvwg und Justiz). Die Tarifordnung spricht von „Entgelten“, und nach ihrem Punkt XXV gilt sie nicht, wenn für denselben Gebrauch eine Gebrauchsabgabe nach der Gebrauchsabgabenordnung zu entrichten ist. Die Rechtsnatur ist **nicht geklärt**; das Modell enthält nur die Beträge (`linzSchanigarten`) und nennt sie Entgelt.
* Eine gefestigte Rechtsprechung mit Zahlen liegt nicht vor. **Kein Praxisfall** (genannt in der Paketdatei unter `offen`).

## Befunde

* **Wien, Anlage I (Issue #118): Die Nutzungen „Luftsteuer“ sind in Anlage I verschoben, ohne Tarifpost.** Die Z 15 bis 21 (LGBl. Nr. 47/2022, in Kraft seit 1. 1. 2023) entsprechen den bisherigen Tarifposten A 2, A 4, B 1 bis 5, die entfallen sind: Z 17 (Rollbalkenkasten, Sonnenschutzvorrichtungen, **ausgenommen für Räume, die ausschließlich oder überwiegend Wohnzwecken dienen**; wie schon in B 2) war B 2 mit 16,50 Euro für den ersten Längenmeter (Fassung 2022),
  Z 20 (Wetterschutz und Vordächer) war B 5 mit 25,50 Euro je erstem m² (Fassung 2022); Z 22 (Lampen und Scheinwerfer) war B 20 (34,90 Euro; LGBl. Nr. 3/2026). Für bestehende Erlaubnisse **entfiel die Abgabepflicht von Gesetzes wegen** (§ 18 Abs 16 Z 3: ab 1. 1. 2023; Abs 18 Z 2: für B 20 ab 1. 1. 2026).
  Für Nutzungen der Anlage I genügt eine Anzeige, die Erlaubnis gilt nach vier Wochen als erteilt (§ 1 Abs 3), und der Tarif enthält dafür keine Tarifpost; § 10 Abs 2 richtet Form und Höhe nach dem Tarif. Das Modell meldet deshalb `keinTarifpost`, **nicht** „null Euro“ (`anlageI_ohne_tarifpost`). Ob für neue Nutzungen nach Anlage I eine Abgabe entsteht, folgt aus dem Wortlaut nicht ausdrücklich (nicht geklärt).
* **Wien: Die Beträge ändern sich am 1. 1. 2027 nach § 17b (Abl. Nr. 38/2026); die Posten B 24, D 1, D 3, D 4 und D 5 stehen im konsolidierten Text ab 1. 1. 2027 unverändert.** Für sie ist nach § 17b Abs 3 Z 4 der Vergleichswert der Monatserste nach der Kundmachung von LGBl. Nr. 3/2026 (1. 3. 2026), und die Valorisierung „wird bis zur nächstfolgenden Valorisierung nach Abs 1 und 2 ausgesetzt und erfolgt mit dieser zu demselben Stichtag“; ob das Modell daraus mehr als den konsolidierten Text schließen darf, sagt der Wortlaut nicht (Beträge der Fassung sind Eingabe). Tarif D Post 2 (Schanigarten) steigt von 24,50/12,40/2,60 auf 25,70/13/2,80 Euro je m² und Monat, Tarif A Post 11 von 19,10/16,70/14,80 auf 20/17,50/15,50 Euro (`satz_monoton`, `schanigarten_fassungen`).
  Die Amtsblattkundmachung selbst steht nicht im RIS (nur der konsolidierte Text mit den neuen Beträgen).
* **Wien, gedeckte Vorbauten (D 3): bestehende Erlaubnisse zahlen 2026 noch 24,50/12,40/2,60 Euro, ab 2027 30/20/10 Euro; neue Erlaubnisse zahlen nach dem Inkrafttreten von LGBl. Nr. 3/2026 (Monatserster nach der Kundmachung vom 24. 2. 2026, also 1. 3. 2026) schon 2026 30/20/10 Euro** (§ 18 Abs 18 Z 1 und 4, `d3_uebergang`; das Modell fragt die Fassung vom 7. 12. 2026, nicht Jänner und Februar 2026).
* **Kärnten: drei Obergrenzen nach der Zeitbasis (22 Euro je Tag, 109 Euro je Monat, 363 Euro je Jahr), nicht zusammen** (`ktn_deckel`); ob mehrere Abgaben desselben Schuldners zusammen gedeckelt werden, sagt der Wortlaut nicht.
* **Niederösterreich: Der Tarif nennt Höchstsätze; die Gemeinde setzt den Satz** (`noe_hoechstsatz`); der Schanigarten (Post 2) höchstens 185 Euro je angefangene 10 m² und Monat.
* **Oberösterreich, Steiermark, Salzburg und Tirol erfassen nur Unternehmen** (Versorgung, in Tirol und der Steiermark auch öffentlicher Verkehr) mit 3, 3, 6 und 6 v.H. der Roheinnahmen oder Bemessungsgrundlage; ein Gastgarten ist dort kein Gegenstand dieser Landesgesetze (`unternehmen_hoechstsatz`). Die Steiermark bemisst nach den Bruttoeinnahmen im Gemeindegebiet, Salzburg nach den Roheinnahmen im Jahr vor der Abgabepflicht, Tirol nach den Entgelten ohne Umsatzsteuer, Oberösterreich nach den Roheinnahmen im Gemeindegebiet: im Modell ist die Bemessungsgrundlage eine Eingabe. Kärnten (K-GGBG, Höchstsatz 6 v.H. der Nettoerlöse) steht im Modul `GemeindeAbg.Gemeindegrundbenuetzung`; dieses Modul rechnet dafür nicht (`nichtErfasst`).
* **Burgenland und Vorarlberg: kein Gebrauchsabgabegesetz gefunden; in der Steiermark nur das Benützungsabgabegesetz für gemeindeeigene Versorgungsunternehmen, kein Gesetz für Gastgärten.** Suche im RIS (Landesrecht, geltende Fassung am 7. Dezember 2026) mit den Suchworten „Gebrauchsabgabe“, „Gebrauchsabgaben“ und „Sondernutzung“ und in der Landesgesetzblattsuche; im RIS-Landesrecht der drei Länder kam in Burgenland und Vorarlberg kein Gesetz dieses Titels oder Gegenstands vor, in der Steiermark nur das Benützungsabgabegesetz (nur Versorgungsunternehmen, Gastgärten nicht).
  **Nicht gefunden, nicht „gibt es nicht“.** Ob und wie die Gemeinden dort auf Grundlage des § 16 Abs 1 Z 14 FAG 2024 Abgaben erheben, ist nicht geklärt; ihre Verordnungen und privatrechtliche Entgelte sind nicht gelesen.
* **Graz: Für Gastgärten gibt es kein Landesgesetz, aber eine Entgelt-Richtlinie der Stadt (Zonen A, B1, B2, C, Mindestentgelt für 10 m²).** Sie spricht von „Entgelt“ und von Gestattungsverträgen; ob das eine Abgabe oder ein privatrechtliches Entgelt ist, ist **nicht geklärt** (keine Entscheidung dazu gefunden). Eine Indexanpassung für 2027 wurde im RIS **nicht gefunden**; das Modell nimmt die Beträge der Fassung 2026 (`graz_gastgarten`). Die Zone der Straße nach dem Plan zur Richtlinie ist Eingabe.
* **Linz: Die Gebrauchsabgabenordnung (Abgabe der gemeindeeigenen Unternehmungen) und die Tarifordnung für Sondernutzungen (Entgelte) sind verschieden** und schließen sich aus (Punkt XXV der Tarifordnung). Der Staffelsatz 0,5 bis 2,5 v.H. bleibt unter dem Höchstsatz von 3 v.H. des Oö. Gebrauchsabgabengesetzes (`linz_staffel`).

**Annahmen:** (1) Beträge in Cent; die Fassung der Wiener Tarifbeträge ist `Fassung.dez2026` (Fassung vom 7. 12. 2026) oder `Fassung.ab2027` (kundgemacht, ab 1. 1. 2027). (2) Die Zone nach Anlage II ist **Eingabe**; die Zuordnung der Straßen steht in einer PDF-Anlage (LGBl. Nr. 61/2016) und ist nicht modelliert. (3) „Je begonnenen m²“ und „je begonnenen Monat“: Die Menge ist die Zahl der begonnenen Einheiten (Eingabe).
(4) Ein Satz der Gemeinde über dem Höchstsatz ist unzulässig (Niederösterreich § 9 Abs 4, Unternehmen). Die Roheinnahmen-Abgabe wird auf ganze Cent abgerundet (der Wortlaut regelt keine Rundung). (5) Die Staffel der Stadt Linz gilt, soweit der Gebrauch öffentlichen Gemeindegrundes 60 v.H. des Gesamtgebrauchs nicht übersteigt, darüber 3 v.H. (Lesart des Wortlauts „Soweit jedoch ...“).
(6) Kärnten: Die Obergrenze gilt je Abgabe (Lesart). (7) Die Mindestbeträge einzelner Tarifposten Niederösterreichs (Posten 1, 3, 9 und 14) sind nicht modelliert.

## Nicht modelliert

* Wien: alle Tarifposten außer A 7, A 8, A 11, A 12, D 2 und D 3 (insbesondere Tarif B und C mit Hundertsätzen der Einnahmen, B 24, D 1, D 4, D 5), die Valorisierung selbst (der Betrag der Fassung ist eingegeben), die Grundbesitzabgaben bei baulichen Anlagen (§ 10 Abs 2), die Erstattung (§ 15), die Zonen, der Haftungsausschluss (§ 6a), Selbstbemessung.
* Niederösterreich: die Posten 5 bis 14 im Einzelnen sind in `noePosten` nur als Höchstsatz je Mengeneinheit enthalten, ohne Mindestbeträge; § 1a (Sondernutzung durch schriftliche Vereinbarung, privatrechtlich) und die Gebrauchsarten mit bloßer Anzeige (§ 1 Abs 3).
* Graz: alle Posten der Entgelt-Richtlinie außer 1.5 (Gastgärten), die Indexbindung selbst und die Gestattungsverträge.
* Linz: die Tarifposten der Sondernutzungs-Tarifordnung außer TP 7 (Schanigärten) und eine etwaige Wertsicherung der Entgelte.
* Fälligkeit, Vorauszahlung und Verfahren der Unternehmensabgaben (Oberösterreich 31. Jänner des Folgejahres, Salzburg vier Vorauszahlungen zu je 25 v.H. der Vorjahresschuld), Strafen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Gebrauchsabgabe

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Die Art des Landesgesetzes über die Gebrauchsabgabe. -/
inductive Gesetz where
  /-- Tarif nach Arten des Gebrauchs (Wien: Tarif im Gesetz, Niederösterreich: angeschlossener Tarif mit Höchstsätzen, Kärnten: Tarif der Gemeinde mit Obergrenzen). -/
  | tarifGebrauchsarten
  /-- Nur gemeindeeigene Unternehmen mit einem Hundertsatz der Roheinnahmen oder der Bemessungsgrundlage (Oberösterreich, Salzburg, Tirol). -/
  | gemeindeeigeneUnternehmen
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“** (Burgenland, Vorarlberg). -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Die Art des gelesenen Landesgesetzes je Land. -/
def gesetz : Land → Gesetz
  | .wien => .tarifGebrauchsarten
  | .kaernten => .tarifGebrauchsarten
  | .niederoesterreich => .tarifGebrauchsarten
  | .oberoesterreich => .gemeindeeigeneUnternehmen
  | .salzburg => .gemeindeeigeneUnternehmen
  | .tirol => .gemeindeeigeneUnternehmen
  | .burgenland => .nichtGefunden
  | .steiermark => .gemeindeeigeneUnternehmen
  | .vorarlberg => .nichtGefunden

/-! ## Gemeindeeigene Unternehmen: Oberösterreich, Salzburg, Tirol, Linz -/

/-- Der Höchstsatz in Promille der Roheinnahmen oder der Bemessungsgrundlage (3 v.H. in Oberösterreich und der Steiermark, 6 v.H. in Salzburg und Tirol). -/
def hoechstPromille : Land → Option Nat
  | .oberoesterreich => some 30
  | .salzburg => some 60
  | .tirol => some 60
  | .steiermark => some 30
  | _ => none

/-- Das Ergebnis der Unternehmensabgabe. -/
inductive UErgebnis where
  /-- Die Abgabe in Cent. -/
  | betrag (cent : Nat)
  /-- Der Satz der Gemeinde in Promille liegt über dem Höchstsatz. -/
  | satzUnzulaessig
  /-- In diesem Modul nicht modelliert: kein Höchstsatz hier gelesen. Für Kärnten steht die Abgabe der Gemeindeunternehmen im eigenen Gesetz (K-GGBG, `GemeindeAbg.Gemeindegrundbenuetzung`, Höchstsatz 6 v.H. der Nettoerlöse), für die übrigen Länder wurde hier kein Gesetz über diese Abgabe gelesen (nicht: es gibt keines). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Gebrauchsabgabe eines gemeindeeigenen Unternehmens: Roheinnahmen (Bemessungsgrundlage) in Cent mal Satz der Gemeinde in Promille, abgerundet; der Satz darf den Höchstsatz nicht übersteigen. -/
def unternehmensabgabe (l : Land) (roheinnahmenCent satzPromille : Nat) : UErgebnis :=
  match hoechstPromille l with
  | none => .nichtErfasst
  | some m => if satzPromille ≤ m then .betrag (roheinnahmenCent * satzPromille / 1000) else .satzUnzulaessig

/-- Der Satz der Stadt Linz in Promille nach dem Anteil des Gebrauchs öffentlichen Gemeindegrundes am Gesamtgebrauch (in v.H.): bis 20 v.H. 0,5, bis 30 1, bis 40 1,5, bis 50 2, bis 60 2,5 v.H., darüber 3 v.H. der Roheinnahmen. -/
def linzPromille (anteil : Nat) : Nat :=
  if anteil ≤ 20 then 5 else if anteil ≤ 30 then 10 else if anteil ≤ 40 then 15 else if anteil ≤ 50 then 20 else if anteil ≤ 60 then 25 else 30

/-! ## Kärnten -/

/-- Die Zeitbasis der Abgabe nach § 6 Abs 3 K-GAbgG. -/
inductive Zeitbasis where
  /-- Vorübergehender Gebrauch: nach Tagen. -/
  | tag
  /-- Sonst: nach Monaten. -/
  | monat
  /-- Bauliche Anlagen: nach Jahren. -/
  | jahr
  deriving DecidableEq, Repr

/-- Die Obergrenze in Cent je Zeitbasis (22, 109 und 363 Euro, § 6 Abs 5). -/
def ktnDeckel : Zeitbasis → Nat
  | .tag => 2200
  | .monat => 10900
  | .jahr => 36300

/-- Hält eine Abgabe (in Cent, je Abgabe) die Obergrenze ein? -/
def ktnImRahmen (z : Zeitbasis) (betragCent : Nat) : Bool := decide (betragCent ≤ ktnDeckel z)

/-! ## Niederösterreich: Höchstsätze des Tarifs (Gebrauchsabgabetarif 2025) -/

/-- Wie lange die Abgabe läuft: je begonnenen Monat oder je begonnenes Kalenderjahr. -/
inductive Zeit where
  /-- Monatsabgabe. -/
  | monat
  /-- Jahresabgabe. -/
  | jahr
  deriving DecidableEq, Repr

/-- Ein Posten des Tarifs: Zeit, Mengeneinheit je Satz (zum Beispiel 5 für „je angefangenen fünf m²“) und Höchstsatz in Cent. -/
structure NoePosten where
  /-- Monat oder Jahr. -/
  zeit : Zeit
  /-- Mengeneinheit, auf die der Satz entfällt (angefangene Einheiten). -/
  einheit : Nat
  /-- Höchstsatz in Cent je Mengeneinheit. -/
  hoechst : Nat
  deriving DecidableEq, Repr

/-- Die Posten des Tarifs 2025 (Nummer des Postens, 101 und 102 für 10 lit a und b): Höchstsätze ohne die Mindestbeträge. -/
def noePosten : Nat → Option NoePosten
  | 1 => some ⟨.monat, 5, 620⟩
  | 2 => some ⟨.monat, 10, 18500⟩
  | 3 => some ⟨.monat, 5, 3080⟩
  | 4 => some ⟨.monat, 1, 3700⟩
  | 5 => some ⟨.jahr, 100, 3450⟩
  | 6 => some ⟨.jahr, 100, 3450⟩
  | 7 => some ⟨.jahr, 1, 370⟩
  | 8 => some ⟨.jahr, 5, 12330⟩
  | 9 => some ⟨.jahr, 1, 620⟩
  | 101 => some ⟨.jahr, 1, 2470⟩
  | 102 => some ⟨.jahr, 1, 370⟩
  | 11 => some ⟨.jahr, 1, 6170⟩
  | 12 => some ⟨.jahr, 1, 3080⟩
  | 13 => some ⟨.jahr, 1, 2470⟩
  | 14 => some ⟨.jahr, 1, 620⟩
  | _ => none

/-- Das Ergebnis der Berechnung. -/
inductive NErgebnis where
  /-- Abgabe in Cent. -/
  | betrag (cent : Nat)
  /-- Satz über dem Höchstsatz des Tarifs. -/
  | satzUnzulaessig
  /-- Der Posten ist im Modell nicht enthalten. -/
  | keinPosten
  deriving DecidableEq, Repr

/-- Die Zahl der angefangenen Mengeneinheiten. -/
def angefangene (einheit menge : Nat) : Nat := (menge + einheit - 1) / einheit

/-- Die Abgabe für einen Posten bei dem Satz der Gemeinde (`satz`, Cent je Mengeneinheit), der Menge (zum Beispiel m²) und der Zahl der begonnenen Monate oder Jahre (`dauer`). -/
def noeAbgabe (nr menge dauer satz : Nat) : NErgebnis :=
  match noePosten nr with
  | none => .keinPosten
  | some p => if satz ≤ p.hoechst then .betrag (satz * angefangene p.einheit menge * dauer) else .satzUnzulaessig

/-- Posten 15: je Tag höchstens 5 v.H. der Jahresabgabe (vorübergehender Gebrauch), in Cent, abgerundet. -/
def noeTagesHoechst (jahresabgabeCent : Nat) : Nat := jahresabgabeCent * 5 / 100

/-! ## Wien -/

/-- Die Fassung der Beträge des Tarifs: die Fassung vom 7. 12. 2026 oder die kundgemachte Fassung ab 1. 1. 2027 (Valorisierung nach § 17b, Abl. Nr. 38/2026). -/
inductive Fassung where
  /-- Fassung vom 7. 12. 2026 (Dokument `LWI40018244`). -/
  | dez2026
  /-- Fassung ab 1. 1. 2027 (Dokument `LWI40018346`). -/
  | ab2027
  deriving DecidableEq, Repr

/-- Die Zone nach Anlage II. -/
inductive Zone where
  /-- Zone 1. -/
  | z1
  /-- Zone 2. -/
  | z2
  /-- Zone 3. -/
  | z3
  deriving DecidableEq, Repr

/-- Eine Nutzung öffentlichen Grundes in Wien (Auswahl). -/
inductive Nutzung where
  /-- Tarif D Post 2: Vorgarten, Schanigarten (je begonnenen m² und Monat). -/
  | schanigarten
  /-- Tarif D Post 3: gedeckter Vorbau, Veranda (je begonnenen m² und Monat). -/
  | gedeckterVorbau
  /-- Tarif A Post 11: tageweise Aufstellung von Verkaufsständen (je Stand und Tag). -/
  | strassenstand
  /-- Tarif A Post 12: Straßenstände für karitative Zwecke (je Stand und Woche). -/
  | karitativerStand
  /-- Tarif A Post 7: Fahrzeuge ohne Kennzeichen (je Fahrzeug und begonnenen Monat). -/
  | fahrzeugOhneKennzeichen
  /-- Anlage I Z 17: Rollbalkenkasten und einziehbare oder lamellenartige Sonnenschutzvorrichtungen, ausgenommen für Räume, die ausschließlich oder überwiegend Wohnzwecken dienen (früher Tarif B Post 2); die Wohnraum-Ausnahme ist nicht modelliert. -/
  | sonnenschutz
  /-- Anlage I Z 20: Wetterschutz und Vordächer (früher Tarif B Post 5). -/
  | vordach
  /-- Anlage I Z 22: Lampen oder Scheinwerfer (früher Tarif B Post 20). -/
  | lampe
  deriving DecidableEq, Repr

/-- Der Satz der Tarifposten in Cent je Einheit; `none`: kein Tarifposten (Anlage I). -/
def satz (f : Fassung) (z : Zone) : Nutzung → Option Nat
  | .schanigarten =>
    match f, z with
    | .dez2026, .z1 => some 2450 | .dez2026, .z2 => some 1240 | .dez2026, .z3 => some 260
    | .ab2027, .z1 => some 2570 | .ab2027, .z2 => some 1300 | .ab2027, .z3 => some 280
  | .gedeckterVorbau =>
    match z with
    | .z1 => some 3000 | .z2 => some 2000 | .z3 => some 1000
  | .strassenstand =>
    match f, z with
    | .dez2026, .z1 => some 1910 | .dez2026, .z2 => some 1670 | .dez2026, .z3 => some 1480
    | .ab2027, .z1 => some 2000 | .ab2027, .z2 => some 1750 | .ab2027, .z3 => some 1550
  | .karitativerStand => match f with | .dez2026 => some 1180 | .ab2027 => some 1240
  | .fahrzeugOhneKennzeichen => match f with | .dez2026 => some 18160 | .ab2027 => some 19000
  | .sonnenschutz => none
  | .vordach => none
  | .lampe => none

/-- Die Nummer der Ziffer der Anlage I für Nutzungen ohne Tarifpost. -/
def anlageI : Nutzung → Option Nat
  | .sonnenschutz => some 17
  | .vordach => some 20
  | .lampe => some 22
  | _ => none

/-- Das Ergebnis für Wien. -/
inductive WErgebnis where
  /-- Die Abgabe in Cent. -/
  | betrag (cent : Nat)
  /-- Die Nutzung steht in Anlage I (Ziffer), der Tarif hat dafür **keine Tarifpost**: das ist nicht „null Euro“. -/
  | keinTarifpost (anlageIZiffer : Nat)
  deriving DecidableEq, Repr

/-- Die Abgabe in Cent nach dem Tarif: Satz der Zone mal `menge` (begonnene m², Stände, Fahrzeuge) mal `zeit` (begonnene Monate, Tage, Wochen); für Nutzungen der Anlage I `keinTarifpost`. -/
def wienBetrag (f : Fassung) (z : Zone) (n : Nutzung) (menge zeit : Nat) : WErgebnis :=
  match satz f z n with
  | some s => .betrag (s * menge * zeit)
  | none => .keinTarifpost ((anlageI n).getD 0)

/-- Gedeckte Vorbauten (D 3) im Jahr 2026: Bestehende Erlaubnisse zahlen 2026 noch den Satz vor LGBl. Nr. 3/2026 (24,50/12,40/2,60 Euro), neue den neuen Satz; ab 2027 gilt für alle der neue (§ 18 Abs 18 Z 4). -/
def d3Satz (f : Fassung) (z : Zone) (altbestand : Bool) : Nat :=
  match f, altbestand with
  | .dez2026, true => match z with | .z1 => 2450 | .z2 => 1240 | .z3 => 260
  | _, _ => match z with | .z1 => 3000 | .z2 => 2000 | .z3 => 1000

/-- Die Entgelte der Stadt Linz für Schanigärten (Tarifordnung für die Sondernutzung, TP 7, netto in Cent je angefangenem m²): `(Saison 1. März bis 31. Oktober, Jahr)` je Zone: Innenstadt, gebührenpflichtige Parkzonen, übriges Stadtgebiet. **Entgelt, Rechtsnatur nicht geklärt.** -/
def linzSchanigarten : Nat → Nat × Nat
  | 0 => (2963, 4629)
  | 1 => (2371, 3725)
  | _ => (1778, 2823)

/-- Die Zone der Entgelt-Richtlinie der Stadt Graz. -/
inductive GrazZone where
  /-- Zone A (Innenstadt). -/
  | a
  /-- Zone B1. -/
  | b1
  /-- Zone B2. -/
  | b2
  /-- Zone C (übrige öffentliche Verkehrsflächen im Stadtgebiet). -/
  | c
  deriving DecidableEq, Repr

/-- Das Entgelt der Stadt Graz für Gastgärten in Cent je m² und Monat nach der Richtlinie in der Fassung der Indexanpassung 2026 (Amtsblatt Nr. 01/2026): A 19,70, B1 14,80, B2 9,90, C 4,90 Euro. **Entgelt, Rechtsnatur nicht geklärt.** -/
def grazGastgarten : GrazZone → Nat
  | .a => 1970
  | .b1 => 1480
  | .b2 => 990
  | .c => 490

/-- Das Entgelt für einen Gastgarten in Graz in Cent: Satz der Zone mal Fläche (mindestens 10 m², „Mindestentgelt 10 m²“) mal Monate. -/
def grazGastgartenEntgelt (z : GrazZone) (m2 monate : Nat) : Nat := grazGastgarten z * max m2 10 * monate

/-! ## Sätze -/

/-- Welches Land hat welches Gesetz: Burgenland und Vorarlberg nicht gefunden (Definitionssatz, ausgewiesen). -/
theorem nicht_gefunden : gesetz .burgenland = .nichtGefunden ∧ gesetz .vorarlberg = .nichtGefunden := ⟨rfl, rfl⟩

/-- Oberösterreich, Steiermark, Salzburg und Tirol: Höchstsatz 3, 3, 6 und 6 v.H.; ein Promille mehr ist unzulässig, die Grenze selbst zulässig; bei einem Satz im Rahmen ist die Abgabe der Hundertsatz der Roheinnahmen. Für Kärnten rechnet dieses Modul nicht (`nichtErfasst` heißt: hier nicht modelliert; das K-GGBG steht in `GemeindeAbg.Gemeindegrundbenuetzung`). -/
theorem unternehmen_hoechstsatz :
    unternehmensabgabe .oberoesterreich 100000000 30 = .betrag 3000000 ∧ unternehmensabgabe .oberoesterreich 100000000 31 = .satzUnzulaessig ∧
    unternehmensabgabe .salzburg 100000000 60 = .betrag 6000000 ∧ unternehmensabgabe .salzburg 100000000 61 = .satzUnzulaessig ∧
    unternehmensabgabe .tirol 100000000 60 = .betrag 6000000 ∧ unternehmensabgabe .tirol 100000000 61 = .satzUnzulaessig ∧
    unternehmensabgabe .steiermark 100000000 30 = .betrag 3000000 ∧ unternehmensabgabe .steiermark 100000000 31 = .satzUnzulaessig ∧
    unternehmensabgabe .kaernten 100000000 10 = .nichtErfasst := by decide

/-- Die Unternehmensabgabe wächst mit den Roheinnahmen (Monotonie). -/
theorem unternehmensabgabe_monoton (l : Land) (s : Nat) {a b : Nat} (h : a ≤ b) :
    ∀ x y, unternehmensabgabe l a s = .betrag x → unternehmensabgabe l b s = .betrag y → x ≤ y := by
  intro x y hx hy
  unfold unternehmensabgabe at hx hy
  cases hm : hoechstPromille l with
  | none => simp [hm] at hx
  | some m =>
    simp only [hm] at hx hy
    by_cases hs : s ≤ m
    · simp only [hs, ite_true, UErgebnis.betrag.injEq] at hx hy
      rw [← hx, ← hy]
      exact Nat.div_le_div_right (Nat.mul_le_mul_right s h)
    · simp [hs] at hx

/-- Linz: Die Staffel liegt zwischen 0,5 und 3 v.H. und damit im Höchstsatz des Oö. Gebrauchsabgabengesetzes; sie steigt mit dem Anteil (Monotonie). -/
theorem linz_staffel :
    linzPromille 20 = 5 ∧ linzPromille 21 = 10 ∧ linzPromille 60 = 25 ∧ linzPromille 61 = 30 ∧
    (∀ a, linzPromille a ≤ 30) ∧ (∀ a b, a ≤ b → linzPromille a ≤ linzPromille b) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, ?_⟩
  · intro a; unfold linzPromille
    repeat' (first | omega | split)
  · intro a b h; unfold linzPromille
    repeat' (first | omega | split)

/-- Linz im Rahmen des Landesgesetzes (3 v.H.): der Satz der Gemeinde ist zulässig. -/
theorem linz_im_rahmen (a roh : Nat) :
    unternehmensabgabe .oberoesterreich roh (linzPromille a) = .betrag (roh * linzPromille a / 1000) := by
  have h : linzPromille a ≤ 30 := by
    unfold linzPromille
    repeat' (first | omega | split)
  simp [unternehmensabgabe, hoechstPromille, h]

/-- Kärnten: 22 Euro je Tag, 109 Euro je Monat, 363 Euro je Jahr; ein Cent mehr ist unzulässig; die Grenzen gelten je Zeitbasis (109 Euro im Monat sind zulässig, obwohl der Tagesdeckel 22 Euro beträgt). -/
theorem ktn_deckel :
    ktnImRahmen .tag 2200 = true ∧ ktnImRahmen .tag 2201 = false ∧ ktnImRahmen .monat 10900 = true ∧ ktnImRahmen .monat 10901 = false ∧
    ktnImRahmen .jahr 36300 = true ∧ ktnImRahmen .jahr 36301 = false := by decide

/-- Kärnten: Je längere Zeitbasis, desto höher die Obergrenze (Monotonie der Deckel). -/
theorem ktn_deckel_monoton : ktnDeckel .tag ≤ ktnDeckel .monat ∧ ktnDeckel .monat ≤ ktnDeckel .jahr := by decide

/-- Niederösterreich: Höchstsätze (Posten 2: 185 Euro je angefangene 10 m² und Monat); ein Cent mehr ist unzulässig; ein Schanigarten von 25 m² für 6 Monate zum Höchstsatz kostet 3 mal 185 mal 6 gleich 3330 Euro. -/
theorem noe_hoechstsatz :
    noeAbgabe 2 25 6 18500 = .betrag 333000 ∧ noeAbgabe 2 25 6 18501 = .satzUnzulaessig ∧
    noeAbgabe 4 1 3 3700 = .betrag 11100 ∧ noeAbgabe 99 1 1 1 = .keinPosten := by decide

/-- Niederösterreich: Die Abgabe wächst mit der Menge und mit dem Satz (Monotonie), bei gleichem Posten. -/
theorem noe_monoton (nr dauer satz : Nat) {a b : Nat} (h : a ≤ b) :
    ∀ x y, noeAbgabe nr a dauer satz = .betrag x → noeAbgabe nr b dauer satz = .betrag y → x ≤ y := by
  intro x y hx hy
  unfold noeAbgabe at hx hy
  cases hp : noePosten nr with
  | none => simp [hp] at hx
  | some p =>
    simp only [hp] at hx hy
    by_cases hs : satz ≤ p.hoechst
    · simp only [hs, ite_true, NErgebnis.betrag.injEq] at hx hy
      rw [← hx, ← hy]
      unfold angefangene
      exact Nat.mul_le_mul_right dauer (Nat.mul_le_mul_left satz (Nat.div_le_div_right (by omega)))
    · simp [hs] at hx

/-- Wien: Schanigarten (D 2) in Zone 1, 20 m², 8 Monate: 24,50 Euro mal 20 mal 8 gleich 3920 Euro in der Fassung vom 7. 12. 2026, 25,70 Euro mal 160 gleich 4112 Euro ab 1. 1. 2027. -/
theorem schanigarten_fassungen :
    wienBetrag .dez2026 .z1 .schanigarten 20 8 = .betrag 392000 ∧ wienBetrag .ab2027 .z1 .schanigarten 20 8 = .betrag 411200 ∧
    wienBetrag .dez2026 .z3 .schanigarten 20 8 = .betrag 41600 ∧ wienBetrag .ab2027 .z3 .schanigarten 20 8 = .betrag 44800 := by decide

/-- Wien: Die Sätze steigen von der Fassung vom 7. 12. 2026 zur Fassung ab 1. 1. 2027 nicht ab, in jeder Zone und für jede Nutzung (Monotonie in der Fassung; D 3 steht im konsolidierten Text ab 2027 gleich, vgl. § 17b Abs 3 Z 4). -/
theorem satz_monoton (z : Zone) (n : Nutzung) : (satz .dez2026 z n).getD 0 ≤ (satz .ab2027 z n).getD 0 := by
  cases z <;> cases n <;> decide

/-- Wien: Die Sätze in den Zonen nehmen von Zone 1 zu Zone 3 nicht zu (Schanigarten, Straßenstand, gedeckter Vorbau, beide Fassungen; Befund, Tabelle). -/
theorem zonen_absteigend (f : Fassung) (n : Nutzung) (h : n = .schanigarten ∨ n = .strassenstand ∨ n = .gedeckterVorbau) :
    (satz f .z3 n).getD 0 ≤ (satz f .z2 n).getD 0 ∧ (satz f .z2 n).getD 0 ≤ (satz f .z1 n).getD 0 := by
  rcases h with h | h | h <;> subst h <;> cases f <;> decide

/-- Wien, Befund (Issue #118): Sonnenschutz (Z 17), Vordächer (Z 20) und Lampen (Z 22) stehen in Anlage I und haben keine Tarifpost: kein Betrag, aber auch nicht „null“. -/
theorem anlageI_ohne_tarifpost (f : Fassung) (z : Zone) (m t : Nat) :
    wienBetrag f z .sonnenschutz m t = .keinTarifpost 17 ∧ wienBetrag f z .vordach m t = .keinTarifpost 20 ∧
    wienBetrag f z .lampe m t = .keinTarifpost 22 := ⟨rfl, rfl, rfl⟩

/-- Wien: Gedeckte Vorbauten (D 3), Zone 2: bestehende Erlaubnisse 12,40 Euro in 2026 und 20 Euro ab 2027, neue Erlaubnisse 20 Euro schon 2026 (§ 18 Abs 18 Z 4; neu seit dem Inkrafttreten am 1. 3. 2026). -/
theorem d3_uebergang :
    d3Satz .dez2026 .z2 true = 1240 ∧ d3Satz .dez2026 .z2 false = 2000 ∧ d3Satz .ab2027 .z2 true = 2000 ∧ d3Satz .ab2027 .z2 false = 2000 := by decide

/-- Wien: Der Satz für gedeckte Vorbauten im Tarif der Fassung vom 7. 12. 2026 ist der der neuen Erlaubnisse. -/
theorem d3_tarif_neu (z : Zone) : satz .dez2026 z .gedeckterVorbau = some (d3Satz .dez2026 z false) := by
  cases z <;> rfl

/-- Linz: Schanigarten in der Innenstadt: 29,63 Euro je m² in der Saison, 46,29 Euro im Jahr (netto); in den Parkzonen weniger, im übrigen Stadtgebiet am wenigsten (Befund, Tabelle, Entgelt). -/
theorem linz_zonen : linzSchanigarten 0 = (2963, 4629) ∧ (linzSchanigarten 1).1 < (linzSchanigarten 0).1 ∧ (linzSchanigarten 2).1 < (linzSchanigarten 1).1 := by decide

/-- Graz: Das Entgelt für Gastgärten fällt von Zone A zu Zone C (Befund, Tabelle); bei 20 m² und 8 Monaten in Zone A 3.152 Euro, in Zone C 784 Euro; kleinere Gärten zahlen mindestens für 10 m² (5 m² gleich 10 m²). -/
theorem graz_gastgarten :
    grazGastgarten .c < grazGastgarten .b2 ∧ grazGastgarten .b2 < grazGastgarten .b1 ∧ grazGastgarten .b1 < grazGastgarten .a ∧
    grazGastgartenEntgelt .a 20 8 = 315200 ∧ grazGastgartenEntgelt .c 20 8 = 78400 ∧
    grazGastgartenEntgelt .c 5 1 = grazGastgartenEntgelt .c 10 1 := by decide

/-- Graz: Das Entgelt wächst mit der Fläche und mit der Dauer (Monotonie). -/
theorem graz_monoton (z : GrazZone) {a b m n : Nat} (ha : a ≤ b) (hm : m ≤ n) :
    grazGastgartenEntgelt z a m ≤ grazGastgartenEntgelt z b n := by
  unfold grazGastgartenEntgelt
  exact Nat.mul_le_mul (Nat.mul_le_mul_left _ (by omega)) hm

end AustrianLawLean.GemeindeAbg.Gebrauchsabgabe
