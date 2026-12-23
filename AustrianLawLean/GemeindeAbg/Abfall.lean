import AustrianLawLean.GemeindeAbg.Kanal
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abfallgebühren der Gemeinden (Landesrecht, Rahmen der Gemeindeabgabe)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Textvergleich je Gesetz) ist bei den gelesenen Abfallgesetzen gleich bis auf eine Umordnung im Burgenländischen Abfallwirtschaftsgesetz (kein Zahlenunterschied).
Rechtsgrundlage ist § 17 Abs 3 Z 4 FAG 2024 (Gebühren für die Benützung von Gemeindeeinrichtungen bis zum doppelten Jahreserfordernis, vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung). Das Landesgesetz setzt den Rahmen
(Gebührenarten, Grundgebühr und mengenabhängige Gebühr, Deckel), die **Gemeinde setzt Tarif und Grundbetrag durch Verordnung (Abfuhrordnung, Abfallgebührenordnung) fest**; die Sätze sind Eingaben.
Typen `Pruefung`, `Land` aus `GemeindeAbg.Kanal`.

**Geltungsbeginn** der gelesenen Fassungen (RIS, Inkrafttretensdatum; nicht für frühere Sachverhalte): Tirol § 2 ab 7. September 2024 (LGBl 59/2024), Niederösterreich § 24 ab 29. Juli 2022 (LGBl 46/2022), Wien § 36 ab 1. Jänner 2021 (LGBl 23/2020; § 34 ab 1. Jänner 2014), Kärnten § 56 ab 9. Oktober 2020 (LGBl 83/2020), Burgenland § 64 ab 2. Februar 2019 (LGBl 7/2019), Salzburg § 19 ab 31. Jänner 2018 (LGBl 14/2018). § 17 FAG 2024 (`NOR40258545`) ist am 23. Dezember 2026 in Geltung. Für die übrigen Länder wurde der Geltungsbeginn nicht erhoben.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Abfallwirtschaftsgesetz 1993 §§ 64, 66 | `LBG40020635`, `LBG40000616` |
| Kärnten | Abfallwirtschaftsordnung 2004 (K-AWO) §§ 56, 57 | `LKT40015052`, `LKT40004153` |
| Niederösterreich | Abfallwirtschaftsgesetz 1992 §§ 23, 24 | `LNO40007025`, `LNO40062560` |
| Oberösterreich | Abfallwirtschaftsgesetz 2009 § 18 | `LOO40022859` |
| Salzburg | Abfallwirtschaftsgesetz 1998 §§ 18, 19 | `LSB40020663`, `LSB40020664` |
| Steiermark | Abfallwirtschaftsgesetz 2004 § 13 | `LST40032762` |
| Tirol | Abfallgebührengesetz §§ 2, 3 | `LTI40051380`, `LTI12003348` |
| Vorarlberg | Landes-Abfallwirtschaftsgesetz § 17 | `LVB40006911` |
| Wien | Abfallwirtschaftsgesetz §§ 34, 36 | `LWI40002712`, `LWI40013912` |

Zitate (Wortlaut RIS):
* **Burgenland, §§ 64, 66 (`LBG40020635`, `LBG40000616`):** Die Beiträge für die Abfallbewirtschaftung setzt der Verband fest: „Die Höhe der Beiträge ist vom Verband […] in einer Tarifverordnung festzusetzen.“ Sie sind so festzulegen, „daß der mutmaßliche Jahresertrag das jährliche Erfordernis“ für die Aufgaben des Verbandes „nicht übersteigt“ (§ 64 Abs 3); „Die Tarifeinnahmen dürfen insgesamt jene Kosten, die dem Verband bei einer sparsamen, wirtschaftlichen und zweckmäßigen Führung seiner Aufgaben erwachsen, nicht übersteigen.“ (§ 64 Abs 7). Für die Benützung von Gemeindeeinrichtungen (Sammelstelle, Behandlungsanlage): „Das Entgelt darf jenes Ausmaß nicht übersteigen, welches bundesgesetzlich als Höchstgrenze für die Bemessung der Gebühr gilt.“
* **Kärnten, §§ 56, 57 (`LKT40015052`, `LKT40004153`):** „Die Abfallgebühren umfassen den durch die Entsorgung und die Umweltberatung entstehenden Aufwand.“ „Werden die Abfallgebühren geteilt nach der Bereitstellungsgebühr und nach der Entsorgungsgebühr ausgeschrieben, hat das Gebührenaufkommen aus der Entsorgungsgebühr mindestens 50 v. H. des gesamten jährlichen Aufkommens an Abfallgebühren zu betragen.“
  „Erfolgt die Berechnung der Entsorgungsgebühr nicht nach der Masse des entsorgten Abfalls, hat die Gemeinde in der Abfuhrordnung vorzusehen, dass die Eigentümer eines bebauten Grundstückes, sofern dieses zumindest drei Monate ununterbrochen unbewohnt ist, spätestens nach dem Ablauf des dritten Monats lediglich die Bereitstellungsgebühr zu entrichten haben.“ Einen Faktor („doppeltes Jahreserfordernis“) nennt § 56 nicht.
* **Niederösterreich, § 24 (`LNO40062560`):** „Der voraussichtliche Jahresertrag der Abfallwirtschaftsgebühr und die Summe der Erträgnisse aus der Erfassung und Behandlung von Abfällen dürfen den voraussichtlichen doppelten Jahresaufwand der Abfallwirtschaft nicht überschreiten.“
  Behandlungsanteil: „Bei Verwendung von Müllbehältern für eine wiederkehrende Benützung (Tonnen) ist die Grundgebühr für einen Müllbehälter mit der Anzahl der aufgestellten Müllbehälter und mit der Zahl der Abfuhrtermine oder mit der Zahl der tatsächlichen Abfuhren zu vervielfachen.“ „Bei Verwendung von Müllbehältern für eine einmalige Benützung (Säcke) ist die Grundgebühr mit der Zahl der jährlich zugeteilten Müllbehälter zu vervielfachen.“
* **Oberösterreich, § 18 (`LOO40022859`):** „Die Abfallgebühr setzt sich zusammen aus 1. dem Abfallsammlungsbeitrag (Abs. 2), 2. dem Abfallwirtschaftsbeitrag (Abs. 3) und 3. dem Abfallbehandlungsbeitrag (Abs. 4).“ Abs 9: „Die Gemeinden haben die Abfallgebühr in der Abfallgebührenordnung gemäß § 17 Finanzausgleichsgesetz 2017, BGBl. I Nr. 116/2016, in der Fassung des Bundesgesetzes BGBl. I Nr. 29/2021 und der Kundmachung BGBl. I Nr. 32/2021, festzusetzen.“ Das Landesgesetz nennt selbst keinen Faktor.
* **Salzburg, §§ 18, 19 (`LSB40020663`, `LSB40020664`):** „Die Tarife für die Abfallwirtschaftsgebühr sind so festzusetzen, dass das für das Kalenderjahr zu erwartende Aufkommen an Abfallwirtschaftsgebühren das zu erwartende Jahreserfordernis für folgende Leistungen nicht mehr überschreitet, als sich aus einer auf Grund des § 7 Abs. 5 des Finanz-Verfassungsgesetzes 1948 erlassenen bundesgesetzlichen Ermächtigung ergibt“ (Abs 3).
  § 19 Abs 4: „Mit dem Gesamtaufkommen an Bereitstellungsgebühren dürfen höchstens 70 % des zu erwartenden Jahreserfordernisses bedeckt werden.“
  „Für Liegenschaftseigentümer, die gemäß § 12 Abs 5 von der Pflicht zur Teilnahme an der Erfassung durch die Gemeinde befreit sind, hat die Gemeinde die Höhe der zu entrichtenden Gebühren mit mindestens 20 % und höchstens 40 % der sich ohne Befreiung ergebenden Abfallwirtschaftsgebühr und allfälligen Zusatzgebühr festzusetzen.“ (Abs 7)
* **Steiermark, § 13 (`LST40032762`):** „Die Höhe der Gebühr ist in der Abfuhrordnung der Gemeinde getrennt für die Bereitstellung der Einrichtung und für die Möglichkeit ihrer Benützung (Grundgebühr) und für die tatsächliche Inanspruchnahme der Einrichtungen (variable Gebühr) festzulegen.“ „Die Gebühr […] kann bis zu einem Ausmaß festgelegt werden, bei dem der voraussichtliche Jahresertrag der Gebühr das doppelte Jahreserfordernis für den Betrieb und Erhaltung der Einrichtungen und Anlagen gemäß Abs. 1 nicht übersteigt.“
* **Tirol, §§ 2, 3 (`LTI40051380`, `LTI12003348`):** „Die Abfallgebühren dürfen höchstens so hoch festgesetzt werden, dass das zu erwartende Aufkommen an Abfallgebühren das doppelte Jahreserfordernis nicht übersteigt.“ „Die Abfallgebühren sind als Grundgebühr und als weitere Gebühr zu erheben.“
* **Vorarlberg, § 17 (`LVB40006911`):** „Das zu erwartende Aufkommen an Abfallgebühren darf das doppelte Jahreserfordernis nicht übersteigen.“ „Erlöse aus der Verwertung sowie Beiträge Dritter sind zu berücksichtigen.“ Die Kosten der Bereitstellung, der Verwaltung und sonstige nicht mengenabhängig verrechenbare Kosten sind „im Verhältnis zu den bei den Gebührenschuldnern üblicherweise anfallenden Abfallvolumen oder -massen aufzuteilen (Grundgebühr)“, die übrigen Kosten nach Volumen oder Masse (mengenabhängige Gebühr).
* **Wien, §§ 34, 36 (`LWI40002712`, `LWI40013912`):** „Der mutmaßliche Jahresertrag dieser Abgabe darf das doppelte Jahreserfordernis für die Erhaltung und den Betrieb der benützten Einrichtungen sowie für die Verzinsung und Tilgung der Errichtungskosten unter Berücksichtigung einer der Art der Einrichtungen entsprechenden Lebensdauer nicht übersteigen.“ § 34 Abs 2: „Die Ermächtigung nach Abs. 1 ist nur anwendbar, sofern die auf Basis des § 7 Abs. 5 des Finanz-Verfassungsgesetzes 1948 […] bundesgesetzlich bestehende Ermächtigung […] entfällt oder eingeschränkt wird.“
  Jahresabgabe im Umleersystem: Anzahl der Sammelbehälter mal Anzahl der Entleerungen mal Grundbetrag mal Fassungsvermögen in Kubikmeter; „für Sammelbehälter mit 120 Liter bzw. 0,12 Kubikmeter Fassungsvermögen ein fiktives Fassungsvermögen von 110 Litern bzw. 0,11 Kubikmetern und für Sammelbehälter mit 240 Liter bzw. 0,24 Kubikmeter Fassungsvermögen ein fiktives Fassungsvermögen von 220 Litern bzw. 0,22 Kubikmetern anzunehmen“. Der Grundbetrag ist „durch Verordnung des Gemeinderates festzusetzen“.

## Rechtsprechung

**Landesschranke und freies Beschlussrecht der Gemeinden** (Abfragen und Lektüre am 23. Dezember 2026):
* VfGH 10. 10. 2002, G229/02 ua, V55/02 ua (Entscheidungstext gelesen): aufgehoben wurden § 6 Abs 2 Stmk KanalabgabenG 1955 und § 16 Abs 5 und 6 Stmk AbfallwirtschaftsG 1990, die die Benützungsgebühren, auch die Müllabfuhrgebühr, auf das einfache Jahreserfordernis begrenzten. ECLI:AT:VFGH:2002:G229.2002: »Zwar ist eine landesgesetzliche Ermächtigung zur Einhebung von Benützungsgebühren zusätzlich zur bundesgesetzlichen Ermächtigung zulässig, jedoch darf sie die bundesgesetzliche Ermächtigung nur konkretisieren und nicht einschränken.« Maßstab war § 15 Abs 3 Z 5 FAG 1997 (gleicher Vorbehalt und doppeltes Jahreserfordernis wie heute § 17 Abs 3 Z 4 FAG 2024); die weitergehende bundesgesetzliche Ermächtigung geht nicht von selbst vor, das Landesgesetz ist verfassungswidrig und vom VfGH aufzuheben.
* VfGH 2. 3. 2005, G76/02 ua, V22/02 ua (Entscheidungstext gelesen): ebenso § 11 Abs 1 Bgld KanalabgabeG in der früheren Fassung.
* VfGH 10. 10. 2001, B260/01 (Entscheidungstext gelesen): Die Ermächtigung zum doppelten Jahreserfordernis ist verfassungskonform; über das einfache darf die Gemeinde nur aus Gründen gehen, die mit der Einrichtung in einem inneren Zusammenhang stehen (etwa Folgekosten, Lenkung, Rücklagen). Ebenso VfGH 7. 12. 2023, V76/2023 ua (Entscheidungstext in Teilen gelesen).
* Eine Abkehr von G229/02 wurde nicht gefunden (Stichwortsuche in VfGH-Rechtssätzen und -Entscheidungstexten; V95/07, V435/2020, V113/2017, V96/2017 nur in Fundstellen durchgesehen), zu § 2 Abs 4 Tiroler Abfallgebührengesetz keine Entscheidung (VfGH; VwGH 97/17/0027 und 97/17/0466 nur als Treffer, nicht gelesen).

**Sätze und Berechnung:**
* Abfrage im RIS (VwGH, Norm „NÖ AWG 1992 §24“): 3 Treffer, darunter VwGH 15. 9. 2005, 2004/07/0110 (Rechtssatz zu §§ 11 Abs 6, 23, 24, 28 Abs 1 NÖ AWG 1992 und Art 7 B-VG): die Gebühr muss »in einer sachgerechten Beziehung zum Ausmaß der Benützung« stehen, der Verordnungsgeber »kann aber von einer Durchschnittsbetrachtung ausgehen«. Daneben VwGH 24. 11. 1995, 95/17/0425: Anzahl und Art der Behälter und der Abfuhren sind der Berechnung zugrunde zu legen. Beide ohne Zahlen. Gefestigte Rechtsprechung mit Zahlen zu den Sätzen liegt nicht vor. **Kein Praxisfall** (Paketdatei, `offen`).

## Befunde

* **Der Faktor 2 steht nicht in allen Landesgesetzen.** Ausdrücklich: Niederösterreich, Steiermark, Tirol, Vorarlberg; Wien nennt ihn ebenfalls, die Landesermächtigung ist aber nach § 34 Abs 2 nur anwendbar, wenn die bundesgesetzliche entfällt oder eingeschränkt wird (`doppeltNachrangig`); Salzburg verweist auf die bundesgesetzliche Ermächtigung, ohne den Faktor zu nennen; Kärnten nennt nur den Aufwand und den Mindestanteil der Entsorgungsgebühr; Oberösterreich verweist für die Abfallgebührenordnung auf § 17 FAG 2017; Burgenland: **Beiträge des Verbandes nur bis zur Kostendeckung (Faktor 1, § 64 Abs 3 und 7)**, die Gemeinde nur für Sammelstellen und Behandlungsanlagen mit der bundesgesetzlichen Höchstgrenze (`deckel`, `faktor_nicht_ueberall`).
* **Niederösterreich: Die Summe aus Abfallwirtschaftsgebühr und Erträgnissen aus Erfassung und Behandlung ist gedeckelt** (§ 24), nicht die Gebühr allein; `aufkommenPruefen` erwartet dort die Summe beider als `aufkommen`.
* **Oberösterreich: veralteter Verweis.** § 18 Abs 9 verweist auf § 17 des Finanzausgleichsgesetzes 2017 in der Fassung 2021; die Ermächtigung steht heute in § 17 Abs 3 Z 4 FAG 2024. Ob der Verweis dynamisch auf das aktuelle FAG zu lesen ist, ist offen (Issue-Kandidat, in der Paketdatei unter `offen`).
* **Salzburg: Wer von der Teilnahme befreit ist, zahlt 20 bis 40 vH** (`sbg_befreite`); **bei geteilter Gebühr decken die Bereitstellungsgebühren höchstens 70 vH des Jahreserfordernisses** (`sbgBereitstellung`, § 19 Abs 4); **Kärnten: ein bebautes, zumindest drei Monate ununterbrochen unbewohntes Grundstück zahlt spätestens nach dem dritten Monat nur die Bereitstellungsgebühr**, wenn die Entsorgungsgebühr nicht nach der Masse bemessen wird; die Abfuhrordnung darf früher entlasten, das Modell rechnet den höchstens zulässigen Betrag (`ktn_unbewohnt`).
* **Tirol, Gemeindeverband (§ 2 Abs 4): das Ergebnis über dem Anteil ist offen (`tirolPruefen`).** § 2 Abs 4 ist in Geltung, Behörden wenden ihn an, bis ihn der VfGH aufhebt. Er begrenzt aber auf das Einfache und ist damit enger als § 17 Abs 3 Z 4 FAG 2024; vergleichbare Schranken anderer Länder hat der VfGH aufgehoben, zu Tirol wurde keine Entscheidung gefunden. Die Grenze des Landesgesetzes allein rechnet `tirolLandesgrenze`. Wortlaut: „Haben sich Gemeinden zur Besorgung von Aufgaben der Entsorgung von Abfällen oder der Abfallberatung zu einem Gemeindeverband zusammengeschlossen, so dürfen die Abfallgebühren höchstens so hoch festgesetzt werden, daß der auf die Gemeinde entfallende Anteil am Aufwand des Gemeindeverbandes durch das zu erwartende Gebührenaufkommen nicht überschritten wird.“ Nach dem Landesgesetz gilt, wenn der Verband alle Aufgaben besorgt, der einfache Anteil; bei nur einem Teil der Aufgaben lässt `tirolLandesgrenze` den Bereich zwischen den Grenzen offen (Lesart aus dem Zweck, obwohl der Wortlaut dort nein ergäbe). `aufkommenPruefen` hat für Tirol keine Antwort (der Aufruf ist ausgeschlossen).
* **Niederösterreich und Kärnten, dieselbe Prüfung gegen § 17 Abs 3 Z 4 FAG 2024:** Nach dem FAG darf „der mutmaßliche Jahresertrag der Gebühren“ höchstens das doppelte Jahreserfordernis erreichen; über Erträgnisse sagt es nichts. NÖ § 24 Abs 3 zählt die Erträgnisse in die Schranke ein: Ist das Jahreserfordernis des FAG ungekürzt zu lesen, ist die niederösterreichische Schranke enger (Gebühr höchstens doppelter Aufwand minus Erträgnisse) und nach G229/02 zweifelhaft; ist es um die Erträgnisse gekürzt, ist sie nicht enger. Keine Entscheidung dazu gelesen; `noeGebuehrPruefen` prüft nur § 24 Abs 3. Kärnten § 56 Abs 1 nennt keinen Faktor; liest man „umfassen den … Aufwand“ als Obergrenze, gälte dieselbe Frage, das Modell gibt dort kein Urteil über die Höhe (`keineRegelGelesen`). Burgenland: Der Verband ist keine Gemeinde, § 17 Abs 3 FAG 2024 ermächtigt nur Gemeinden.
* **Wien: fiktives Fassungsvermögen 110 und 220 Liter** für 120- und 240-Liter-Behälter (`wien_fiktiv`); der Grundbetrag steht in einer Verordnung des Gemeinderates, die im RIS nicht gefunden wurde.

**Annahmen:** (1) Beträge in Cent, Mengen in Litern und Stück, abgerundet (keine Rundung im Wortlaut). (2) `Gebuehr` fasst die Gebühr in einen Grundteil und einen mengenabhängigen Teil; Oberösterreich (drei Beiträge) und Burgenland (Verbandsbeiträge) sind nicht in diese Teile zerlegt. (3) Die Zeit der Gebührenpflicht und Aliquotierung im Jahr ist nicht modelliert. (4) Das Jahreserfordernis wird als Eingabe nach Abzug von Erlösen und Beiträgen Dritter geführt (Tirol § 2 Abs 3; Kärnten § 56 Abs 2; Vorarlberg § 17 Abs 2 verlangt, sie zu berücksichtigen, Abzug als Lesart). Nicht in Niederösterreich: Dort zählen die Erträgnisse zur begrenzten Summe, der Aufwand wird nicht gekürzt (§ 24 Abs 3, `noeGebuehrPruefen`). Das Erfordernis des FAG wird dabei mit dem des Landesgesetzes gleichgesetzt (Tirol). (5) `aufkommenPruefen`, `noeGebuehrPruefen` und `tirolLandesgrenze` prüfen nur die Grenze des Landesgesetzes, `tirolPruefen` auch das Verhältnis zu § 17 Abs 3 Z 4 FAG 2024. (8) Engere Schranken als diese Ermächtigung (G229/02 ua lässt eine Landesregel nur konkretisieren, nicht einschränken; ob eine der folgenden deshalb nicht hält, ist offen, soweit nicht oben gesagt): Niederösterreich § 24 Abs 3 (Erträgnisse zählen mit), Tirol § 2 Abs 4 (Verbandsanteil) und § 2 Abs 3, Vorarlberg § 17 Abs 2 (Erlöse und Beiträge Dritter sind zu berücksichtigen; ob das FAG-Jahreserfordernis sie mitrechnet, ist nicht gelesen), Salzburg § 19 Abs 4 (nur die Bereitstellungsgebühren, ein Teilbereich). Steiermark § 13 Abs 5 zählt die Erfordernisse mit „insbesondere“ auf, Wien nennt das Doppelte wie das FAG, Kärnten nennt keinen Faktor. Burgenland: Verband, keine Gemeinde. (6) `aufkommenPruefen` und `noeGebuehrPruefen` sagen beim Doppelten nur `.bisZumDoppelten`: Über dem einfachen Jahreserfordernis braucht es Gründe mit innerem Zusammenhang (VfGH B260/01, V76/2023 ua), die diese Funktionen nicht prüfen (`Kanal.fagHoehe`; `tirolPruefen` führt sie als Wertung). (7) Kärnten, `ktnMitLeerstand`: Die Entsorgungsgebühr wird nicht nach der Masse bemessen (Voraussetzung des § 56 Abs 4).

## Nicht modelliert

* Förderungen des Landes und des Bundes in Niederösterreich („sind zu berücksichtigen“, § 24 Abs 3 Satz 2).
* Der innere Zusammenhang von Überschüssen (Annahme 6).
* Bereitstellungsanteil in Niederösterreich (§ 24 Abs 1 und 2 weiterer Anteil), Zuschläge für Verdichter und Presscontainer in Wien (§ 36 Abs 3), Abholsystem in Wien (§ 36 Abs 2), Zusatzgebühren in Salzburg (§ 18 Abs 1a, 2), Mengenschwellen, Befreiungen, Kostenersätze für Sonderleistungen (Steiermark § 13 Abs 4), Gebührenschuldner, Fälligkeit (Wien § 40: vier Raten).
* Der Zusammenhang mit der Müllabfuhr der Bauordnungen (Standplatz der Abfallbehälter) steht in den Baugesetzen, nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Abfallgebühren der Gemeinden (Deckel des Aufkommens mit Faktor 2 nur in einem Teil der Länder, Kärntner Entsorgungsanteil und Leerstand, Salzburger Befreite und 70-vH-Grenze der Bereitstellungsgebühren, Burgenländer Verbandsbeiträge höchstens kostendeckend, NÖ Tonnen und Säcke, Wiener fiktive Abgabe nachrangig zur bundesgesetzlichen Ermächtigung); VwGH 2004/07/0110, 95/17/0425 | `faktor_nicht_ueberall`, `aufkommen_monoton`, `erfordernis_netto`, `ktn_entsorgungsanteil`, `ktn_unbewohnt`, `sbg_befreite`, `sbg_bereitstellung`, `noe_behandlungsanteil`, `wien_fiktiv`, `wien_abgabe_monoton`, `fuenf_laender_ohne_tirol_bis_zum_doppelten`

namespace AustrianLawLean.GemeindeAbg.Abfall

open Kanal

/-- Woher stammt die Obergrenze der Abfallgebühr im Landesgesetz? -/
inductive Deckel where
  /-- Das Landesgesetz nennt das doppelte Jahreserfordernis (Jahresaufwand) ausdrücklich. Niederösterreich: für die Summe aus Gebühr und Erträgnissen aus Erfassung und Behandlung (§ 24). -/
  | doppeltAusdruecklich
  /-- Das Landesgesetz nennt das doppelte Jahreserfordernis ausdrücklich, die Landesermächtigung ist aber nur anwendbar, wenn die bundesgesetzliche entfällt oder eingeschränkt wird (Wien § 34 Abs 2); solange sie besteht, gilt Faktor 2 nach § 17 Abs 3 Z 4 FAG 2024. -/
  | doppeltNachrangig
  /-- Das Landesgesetz verweist auf die bundesgesetzliche Ermächtigung (Faktor 2 nach § 17 Abs 3 Z 4 FAG 2024, Lesart). -/
  | doppeltVerweisFag
  /-- Kärnten: Die Gebühren umfassen den Aufwand; kein Faktor im Wortlaut. -/
  | aufwandOhneFaktor
  /-- Oberösterreich: Die Abfallgebührenordnung folgt § 17 FAG 2017 (veralteter Verweis); das Landesgesetz nennt keinen Faktor. -/
  | verweisFag2017
  /-- Burgenland: Die Beiträge des Verbandes dürfen das jährliche Erfordernis (Kosten bei sparsamer Führung) nicht übersteigen (Faktor 1, § 64 Abs 3 und 7); für Gemeindeeinrichtungen gilt die bundesgesetzliche Höchstgrenze (§ 66, nicht modelliert). -/
  | verbandKostendeckung
  deriving DecidableEq, Repr

/-- Die Obergrenze je Land. -/
def deckel (l : Land) : Deckel :=
  match l with
  | .niederoesterreich | .steiermark | .tirol | .vorarlberg => .doppeltAusdruecklich
  | .wien => .doppeltNachrangig
  | .salzburg => .doppeltVerweisFag
  | .kaernten => .aufwandOhneFaktor
  | .oberoesterreich => .verweisFag2017
  | .burgenland => .verbandKostendeckung

/-- Prüfung des Gebührenaufkommens (Cent) gegen das Jahreserfordernis (Cent, nach Abzug von Erlösen und Beiträgen Dritter; Niederösterreich ohne Abzug der Erträgnisse): nur die Grenze des Landesgesetzes, beim Doppelten als `.bisZumDoppelten` (keine Aussage, ob das Aufkommen zulässig ist: siehe `Kanal.fagHoehe`); für Tirol nicht aufrufbar (`h`), weil dort der Gemeindeverband zählt (`tirolPruefen`, `tirolLandesgrenze`). Doppelt, wo das Landesgesetz oder die Ermächtigung es nennt; Burgenland: das Aufkommen der Verbandsbeiträge höchstens das einfache Erfordernis des Verbandes. Niederösterreich: `aufkommen` ist die Summe aus Abfallwirtschaftsgebühr und Erträgnissen aus Erfassung und Behandlung (§ 24). -/
def aufkommenPruefen (l : Land) (erfordernis aufkommen : Nat) (_h : l ≠ .tirol := by decide) : Pruefung :=
  match deckel l with
  | .doppeltAusdruecklich | .doppeltNachrangig | .doppeltVerweisFag => if aufkommen ≤ 2 * erfordernis then .bisZumDoppelten else .unzulaessig
  | .verbandKostendeckung => if aufkommen ≤ erfordernis then .zulaessig else .unzulaessig
  | _ => .keineRegelGelesen

/-- Salzburg, § 19 Abs 4: Bei geteilter Gebühr decken die Bereitstellungsgebühren höchstens 70 vH des zu erwartenden Jahreserfordernisses (Cent). -/
def sbgBereitstellung (bereitstellung erfordernis : Nat) : Pruefung :=
  if 100 * bereitstellung ≤ 70 * erfordernis then .zulaessig else .unzulaessig

/-- Das Jahreserfordernis nach Abzug von Erlösen aus der Verwertung und Beiträgen Dritter (nicht negativ). -/
def erfordernisNetto (aufwand erloese : Nat) : Nat := aufwand - erloese

/-- Niederösterreich, § 24 Abs 3 (nur die Grenze des Landesgesetzes, Befund im Kopf zum FAG): Die Gebühr (`gebuehr`, Jahresertrag) zusammen mit den Erträgnissen aus Erfassung und Behandlung darf den doppelten Jahresaufwand nicht überschreiten. Der Aufwand wird nicht um die Erträgnisse gekürzt. Förderungen (Satz 2) sind nicht modelliert. -/
def noeGebuehrPruefen (aufwand ertraege gebuehr : Nat) : Pruefung :=
  aufkommenPruefen .niederoesterreich aufwand (gebuehr + ertraege)

/-- Tirol, § 2 Abs 4: ob sich die Gemeinde zur Entsorgung oder Abfallberatung einem Gemeindeverband angeschlossen hat. `anteil` ist der auf die Gemeinde entfallende Anteil am Aufwand des Verbandes (Cent, ermittelt nach Abs 2 und 3 sinngemäß). -/
inductive Verband where
  /-- Kein Gemeindeverband: Abs 2 allein. -/
  | keiner
  /-- Der Verband besorgt alle Aufgaben, für die die Gebühr eingehoben wird. -/
  | alleAufgaben (anteil : Nat)
  /-- Der Verband besorgt nur einen Teil der Aufgaben (etwa nur die Abfallberatung). -/
  | teilAufgaben (anteil : Nat)
  deriving DecidableEq, Repr

/-- Tirol, § 2 Abs 2 und 4, **nur die Grenze des Landesgesetzes**: Hält ein Gebührenaufkommen (Cent) diese Grenze ein? Ohne Verband höchstens das doppelte Jahreserfordernis (Abs 2). Besorgt der Verband alle Aufgaben, höchstens der Anteil am Verbandsaufwand (Abs 4, Wortlaut).
    Der Wortlaut von Abs 4 erfasst auch den Zusammenschluss nur für einen Teil (er deckelte dann die ganze Gebühr mit dem Anteil). Weil dann die übrigen Kosten der Gemeinde nicht gedeckt wären, lässt das Modell diese Frage offen (Lesart aus dem Zweck):
    bis zum Anteil ja, über dem Doppelten nein, dazwischen offen. `erfordernis` ist das gesamte Jahreserfordernis der Gemeinde einschließlich des Verbandsanteils; ein Anteil darüber ist unmöglich und ergibt `offen`.
    Ob Abs 4 neben § 17 Abs 3 Z 4 FAG 2024 standhält, entscheidet diese Funktion nicht (siehe `tirolPruefen`). -/
def tirolLandesgrenze (erfordernis aufkommen : Nat) : Verband → Grundlagen.Wertung.Wertung
  | .keiner => if aufkommen ≤ 2 * erfordernis then .ja else .nein
  | .alleAufgaben v => if erfordernis < v then .offen else if aufkommen ≤ v then .ja else .nein
  | .teilAufgaben v =>
      if erfordernis < v then .offen
      else if aufkommen ≤ v then .ja
      else if aufkommen ≤ 2 * erfordernis then .offen
      else .nein

/-- Tirol: Darf das Gebührenaufkommen (Cent) so hoch sein (Landesgesetz und § 17 Abs 3 Z 4 FAG 2024 in der Auslegung des VfGH)? Ohne Verband wie § 2 Abs 2 in Verbindung mit `Kanal.fagHoehe`: bis zum einfachen Jahreserfordernis ja, bis zum Doppelten die Wertung `zusammenhang` (innerer Zusammenhang der Gründe für den Überschuss, B260/01; Anwendung auf Tirol), darüber nein. Mit Verband, gleich ob für alle oder nur für einen Teil der Aufgaben: bis zum Anteil am Verbandsaufwand ja (Abs 4 gilt und verengt nichts),
    über dem Doppelten des Jahreserfordernisses nein (auch die bundesgesetzliche Ermächtigung trägt nur „bis zu“ diesem Ausmaß Benützungsgebühren, gemessen am mutmaßlichen Jahresertrag), dazwischen **offen** (§ 2 Abs 4 gilt und wird angewandt, bis ihn der VfGH aufhebt; der VfGH hat vergleichbare Schranken anderer Länder aufgehoben (G229/02, G76/02), zu Tirol wurde keine Entscheidung gefunden), außer über dem einfachen Jahreserfordernis fehlt der innere Zusammenhang: dann nein.
    Ein Anteil über dem Erfordernis ist unmöglich und ergibt `offen`. -/
def tirolPruefen (erfordernis aufkommen : Nat) (verband : Verband) (zusammenhang : Grundlagen.Wertung.Wertung := .offen) :
    Grundlagen.Wertung.Wertung :=
  match verband with
  | .keiner => fagHoehe erfordernis aufkommen zusammenhang
  | .alleAufgaben v | .teilAufgaben v =>
      if erfordernis < v then .offen
      else if aufkommen ≤ v then .ja
      else .und .offen (fagHoehe erfordernis aufkommen zusammenhang)

/-- Die Abfallgebühr eines Grundstücks: Grundgebühr und mengenabhängige Gebühr in Cent. -/
structure Gebuehr where
  /-- Grundgebühr (Bereitstellung, Möglichkeit der Benützung). -/
  grund : Nat
  /-- Mengenabhängige Gebühr (tatsächliche Inanspruchnahme). -/
  menge : Nat
  deriving DecidableEq, Repr

/-- Die Gesamtgebühr. -/
def Gebuehr.summe (g : Gebuehr) : Nat := g.grund + g.menge

/-- Kärnten: Bei geteilter Ausschreibung muss die Entsorgungsgebühr mindestens 50 vH des Gesamtaufkommens ausmachen (Aufkommen der ganzen Anlage, nicht je Grundstück). -/
def ktnEntsorgungsanteil (entsorgung gesamt : Nat) : Pruefung :=
  if 50 * gesamt ≤ 100 * entsorgung then .zulaessig else .unzulaessig

/-- Kärnten, § 56 Abs 4 (Annahme: der Leerstand beginnt mit dem Jahr; dauert er schon an, ist der Höchstbetrag niedriger, das rechnet das Modell nicht): Die Abfuhrordnung hat vorzusehen, dass die Eigentümer eines mindestens drei Monate ununterbrochen unbewohnten bebauten Grundstückes „spätestens nach dem Ablauf des dritten Monats lediglich die Bereitstellungsgebühr zu entrichten haben“, wenn die Entsorgungsgebühr nicht nach der Masse bemessen wird. Das Ergebnis ist der **höchstens** zulässige Betrag; die Abfuhrordnung darf früher entlasten. Höchstbetrag des Jahres bei `unbewohntMonate` Leerstand (Entsorgungsgebühr nicht nach der Masse): Die Entsorgungsgebühr (`menge`) entfällt für die Monate nach dem dritten Monat des Leerstands (Lesart: anteilig je Monat, der Wortlaut nennt keinen Monatsschlüssel). -/
def ktnMitLeerstand (g : Gebuehr) (unbewohntMonate : Nat) : Nat :=
  if unbewohntMonate < 3 then g.summe else g.grund + g.menge * (12 - (unbewohntMonate - 3)) / 12

/-- Salzburg, § 19 Abs 7: Wer von der Teilnahme befreit ist, zahlt mindestens 20 und höchstens 40 vH der Gebühr ohne Befreiung (Cent). -/
def sbgBefreite (ohneBefreiung festgesetzt : Nat) : Pruefung :=
  if 20 * ohneBefreiung ≤ 100 * festgesetzt ∧ 100 * festgesetzt ≤ 40 * ohneBefreiung then .zulaessig else .unzulaessig

/-- Niederösterreich, Behandlungsanteil mit Tonnen: Grundgebühr je Behälter mal Zahl der Behälter mal Zahl der Abfuhren. -/
def noeTonnen (grundgebuehr behaelter abfuhren : Nat) : Nat := grundgebuehr * behaelter * abfuhren

/-- Niederösterreich, Behandlungsanteil mit Säcken: Grundgebühr mal Zahl der zugeteilten Säcke. -/
def noeSaecke (grundgebuehr saecke : Nat) : Nat := grundgebuehr * saecke

/-- Wien: Das fiktive Fassungsvermögen in Litern (120 Liter gelten als 110, 240 Liter als 220). -/
def wienFiktiv (liter : Nat) : Nat :=
  if liter = 120 then 110 else if liter = 240 then 220 else liter

/-- Wien, § 36 Abs 1: Jahresabgabe im Umleersystem in Cent aus Zahl der Behälter, Zahl der Entleerungen im Jahr, Grundbetrag je Kubikmeter (Cent) und Fassungsvermögen in Litern (abgerundet auf Cent). -/
def wienJahresabgabe (behaelter entleerungen grundbetragJeM3 liter : Nat) : Nat :=
  behaelter * entleerungen * grundbetragJeM3 * wienFiktiv liter / 1000

/-! ## Der Rahmen der Länder: Beispiele und Grenzfälle -/

/-- Der Faktor 2 steht ausdrücklich in fünf Ländern (Tirol siehe `tirolPruefen`; Wien nachrangig zur bundesgesetzlichen Ermächtigung); Salzburg verweist auf das FAG, Kärnten und Oberösterreich nennen keinen Faktor im Landesgesetz; Burgenland deckelt die Verbandsbeiträge mit dem einfachen Erfordernis. Das Aufkommen bis zur Grenze hält sie ein, ein Cent mehr nicht; beim Doppelten heißt das Ergebnis `.bisZumDoppelten`. -/
theorem faktor_nicht_ueberall :
    aufkommenPruefen .wien 1000000 2000000 = .bisZumDoppelten ∧ aufkommenPruefen .wien 1000000 2000001 = .unzulaessig ∧
    aufkommenPruefen .niederoesterreich 1000000 2000001 = .unzulaessig ∧ aufkommenPruefen .steiermark 1000000 2000001 = .unzulaessig ∧
    aufkommenPruefen .vorarlberg 1000000 2000001 = .unzulaessig ∧
    aufkommenPruefen .salzburg 1000000 2000001 = .unzulaessig ∧
    aufkommenPruefen .kaernten 1000000 3000000 = .keineRegelGelesen ∧ aufkommenPruefen .oberoesterreich 1 99 = .keineRegelGelesen ∧
    aufkommenPruefen .burgenland 100 100 = .zulaessig ∧ aufkommenPruefen .burgenland 100 101 = .unzulaessig := by decide

/-- Salzburg: Die Bereitstellungsgebühren decken höchstens 70 vH des Jahreserfordernisses; die Grenze selbst ist zulässig, ein Cent mehr nicht. -/
theorem sbg_bereitstellung :
    sbgBereitstellung 70 100 = .zulaessig ∧ sbgBereitstellung 71 100 = .unzulaessig := by decide

/-- Die Obergrenze wächst mit dem Jahreserfordernis: Was bei einem Erfordernis die Grenze einhält (oder keine gelesene Regel hat), hat bei einem höheren dasselbe Ergebnis (Monotonie, alle Länder außer Tirol). -/
theorem aufkommen_monoton (l : Land) (hl : l ≠ .tirol) {e e' a : Nat} (h : e ≤ e') (hz : aufkommenPruefen l e a hl ≠ .unzulaessig) :
    aufkommenPruefen l e' a hl = aufkommenPruefen l e a hl := by
  unfold aufkommenPruefen at *
  cases hd : deckel l <;> simp only [hd] at hz ⊢
  all_goals
    split at hz
    · rw [ite_eq_left (by omega), ite_eq_left (by omega)]
    · exact absurd rfl hz

/-- Das Jahreserfordernis sinkt nicht unter null, auch wenn die Erlöse den Aufwand übersteigen, und wächst nicht mit den Erlösen (Vorarlberg § 17 Abs 2, Kärnten § 56 Abs 2). -/
theorem erfordernis_netto (aufwand erloese : Nat) :
    erfordernisNetto aufwand erloese ≤ aufwand ∧ (aufwand ≤ erloese → erfordernisNetto aufwand erloese = 0) := by
  unfold erfordernisNetto
  omega

/-- Kärnten: Mindestens die Hälfte des Aufkommens aus der Entsorgungsgebühr. -/
theorem ktn_entsorgungsanteil :
    ktnEntsorgungsanteil 50 100 = .zulaessig ∧ ktnEntsorgungsanteil 49 100 = .unzulaessig := by decide

/-- Kärnten, Höchstbeträge: Bei Leerstand unter drei Monaten die volle Gebühr, danach sinkt der mengenabhängige Teil (Lesart: anteilig je Monat); die Grundgebühr bleibt. -/
theorem ktn_unbewohnt :
    ktnMitLeerstand ⟨6000, 12000⟩ 2 = 18000 ∧ ktnMitLeerstand ⟨6000, 12000⟩ 3 = 18000 ∧
    ktnMitLeerstand ⟨6000, 12000⟩ 15 = 6000 := by decide

/-- Salzburg: Befreite zahlen 20 bis 40 vH; die Grenzen selbst sind zulässig, ein Cent darüber oder darunter nicht. -/
theorem sbg_befreite :
    sbgBefreite 10000 2000 = .zulaessig ∧ sbgBefreite 10000 1999 = .unzulaessig ∧
    sbgBefreite 10000 4000 = .zulaessig ∧ sbgBefreite 10000 4001 = .unzulaessig := by decide

/-- Niederösterreich: Tonnen und Säcke. Eine 120-Liter-Tonne mit 8,50 Euro Grundgebühr und 26 Abfuhren kostet 221 Euro; 20 Säcke zu 2,20 Euro 44 Euro. -/
theorem noe_behandlungsanteil :
    noeTonnen 850 1 26 = 22100 ∧ noeSaecke 220 20 = 4400 := by decide

/-- Wien: fiktives Fassungsvermögen. Eine Tonne mit 120 Litern, 52 Entleerungen und 30 Euro Grundbetrag je Kubikmeter: 52 mal 0,11 m³ mal 30 Euro, 171,60 Euro. -/
theorem wien_fiktiv :
    wienFiktiv 120 = 110 ∧ wienFiktiv 240 = 220 ∧ wienFiktiv 770 = 770 ∧
    wienJahresabgabe 1 52 3000 120 = 17160 := by decide

/-- Wien: Die Jahresabgabe wächst mit der Zahl der Entleerungen (Monotonie). -/
theorem wien_abgabe_monoton {e e' : Nat} (h : e ≤ e') (b g l : Nat) :
    wienJahresabgabe b e g l ≤ wienJahresabgabe b e' g l := by
  unfold wienJahresabgabe
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))

/-- Die Einordnung der Länder (Kopf): ausdrücklich, nachrangig, ohne Faktor. -/
example : deckel .niederoesterreich = .doppeltAusdruecklich ∧ deckel .tirol = .doppeltAusdruecklich ∧ deckel .wien = .doppeltNachrangig ∧
    deckel .kaernten = .aufwandOhneFaktor ∧ deckel .oberoesterreich = .verweisFag2017 := by decide

/-! ## Tirol: Grenzfälle mit Gemeindeverband -/

/-- Grenzwerte der Grenze des Landesgesetzes: Der Anteil und das Doppelte selbst sind noch zulässig. -/
example : tirolLandesgrenze 100 80 (.alleAufgaben 80) = .ja ∧ tirolLandesgrenze 100 81 (.alleAufgaben 80) = .nein ∧
    tirolLandesgrenze 100 200 .keiner = .ja ∧ tirolLandesgrenze 100 201 .keiner = .nein ∧
    tirolLandesgrenze 100 80 (.teilAufgaben 80) = .ja ∧ tirolLandesgrenze 100 81 (.teilAufgaben 80) = .offen ∧
    tirolLandesgrenze 100 200 (.teilAufgaben 80) = .offen ∧ tirolLandesgrenze 100 201 (.teilAufgaben 80) = .nein := by decide

/-- Grenzwerte der Antwort mit FAG: bis zum Anteil ja, bis zum Doppelten offen, darüber nein. -/
example : tirolPruefen 100 80 (.alleAufgaben 80) = .ja ∧ tirolPruefen 100 81 (.alleAufgaben 80) = .offen ∧
    tirolPruefen 100 200 (.alleAufgaben 80) = .offen ∧ tirolPruefen 100 201 (.alleAufgaben 80) = .nein ∧
    tirolPruefen 100 80 (.teilAufgaben 80) = .ja ∧ tirolPruefen 100 81 (.teilAufgaben 80) = .offen ∧
    tirolPruefen 100 201 (.teilAufgaben 80) = .nein ∧ tirolPruefen 100 100 .keiner = .ja ∧ tirolPruefen 100 101 .keiner = .offen ∧
    tirolPruefen 100 200 .keiner .ja = .ja ∧ tirolPruefen 100 200 .keiner .nein = .nein ∧ tirolPruefen 100 201 .keiner .ja = .nein := by decide

/-- Fehlt der innere Zusammenhang, ist auch im Verband über dem einfachen Erfordernis „nein“ (feststehend schlägt offen); darunter bleibt es offen, solange Abs 4 nicht entschieden ist. -/
example : tirolPruefen 100 101 (.alleAufgaben 80) .nein = .nein ∧ tirolPruefen 100 100 (.alleAufgaben 80) .nein = .offen ∧
    tirolPruefen 100 101 (.teilAufgaben 80) .nein = .nein ∧ tirolPruefen 100 101 (.alleAufgaben 80) .ja = .offen := by decide

/-- Anteil genau gleich dem Erfordernis (möglich): wie oben; ein Cent darüber (unmöglich) ist offen. -/
example : tirolPruefen 100 100 (.alleAufgaben 100) = .ja ∧ tirolPruefen 100 101 (.alleAufgaben 100) = .offen ∧
    tirolLandesgrenze 100 100 (.alleAufgaben 100) = .ja ∧ tirolLandesgrenze 100 101 (.alleAufgaben 100) = .nein ∧
    tirolPruefen 100 250 (.alleAufgaben 101) = .offen ∧ tirolPruefen 100 50 (.teilAufgaben 101) = .offen ∧
    tirolLandesgrenze 100 250 (.alleAufgaben 300) = .offen ∧ tirolLandesgrenze 100 50 (.teilAufgaben 101) = .offen ∧
    tirolPruefen 100 100 (.teilAufgaben 100) = .ja ∧ tirolLandesgrenze 100 100 (.teilAufgaben 100) = .ja := by decide

/-! ## Nicht leer, ausgewiesen -/

/-- Nicht leer: In fünf Ländern (ohne Tirol, dort `tirolPruefen`) hält ein Aufkommen die Grenze ein; es gibt also in jedem dieser Länder Gebühren innerhalb der Grenze (Zahlenbeispiel, ausgewiesen: Definitionssatz). Kärnten und Oberösterreich: keine Regel im Landesgesetz gelesen. -/
theorem fuenf_laender_ohne_tirol_bis_zum_doppelten :
    aufkommenPruefen .niederoesterreich 100 150 = .bisZumDoppelten ∧ aufkommenPruefen .steiermark 100 150 = .bisZumDoppelten ∧
    aufkommenPruefen .vorarlberg 100 150 = .bisZumDoppelten ∧
    aufkommenPruefen .wien 100 150 = .bisZumDoppelten ∧ aufkommenPruefen .salzburg 100 150 = .bisZumDoppelten := by decide

end AustrianLawLean.GemeindeAbg.Abfall
