import AustrianLawLean.LandesAbg.Naturabgaben
import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Weitere Landes- und Gemeindeabgaben: ORF-Beitrag-Abgaben, Sportförderung, Umweltabgabe, Motorboot, Seuchenvorsorge, Kur, Bauabgabe

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`;
Kundmachungen über die Landesgesetzblatt-Suche des RIS). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist bei Kärnten (Motorbootabgabe),
bei der Wiener Umweltabgabe, dem Wiener Sportförderungsbeitrag, der Steiermärkischen Kultur- und Sportförderungsabgabe, dem Tiroler Kulturförderungsabgabegesetz,
dem Kärntner Landesmusikschul-Förderbeitragsgesetz, dem Salzburger Rundfunkabgabegesetz, dem Kurabgabegesetz und dem Baugesetz gleich; **Änderungen ab 1. 1. 2027:**
Kärnten Motorbootabgabe (Betrag im Gesetz, LGBl. Nr. 40/2026) und Niederösterreich Seuchenvorsorgeabgabe (Kundmachung LGBl. Nr. 53/2026). Beide sind als `Fassung` modelliert.

| Land | Abgabe und Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Kärnten | Förderbeitrag für den Musikschulaufwand, K-LMFG 2024 §§ 1 bis 4 | `LKT40018501`, `LKT40018502`, `LKT40018503`, `LKT40018504` |
| Steiermark | Kultur- und Sportförderungsabgabe, StKSAG §§ 1, 2, 4 | `LST40031701`, `LST40031702`, `LST40031704` |
| Tirol | Kulturförderungsabgabe, Tiroler Kulturförderungsabgabegesetz 2006 §§ 1 bis 3, 6 | `LTI40054346`, `LTI40054347`, `LTI40054348`, `LTI40050253` |
| Salzburg | Landes-Rundfunkabgabe, Salzburger Rundfunkabgabegesetz §§ 1 bis 3 | `LSB40001037`, `LSB40015637`, `LSB40006408` |
| Burgenland | Kulturförderungsbeitrag (Modul `BgldKFBG.Kulturfoerderungsbeitrag`, hier nur verglichen) | – |
| Wien | Sportförderungsbeitrag, Wiener Sportförderungsbeitragsgesetz 2012 §§ 1 bis 5 | `LWI40002454`, `LWI40002455`, `LWI40018001` (bis 28. 2. 2026 `LWI40002456`), `LWI40002457`, `LWI40002458` |
| Wien | Umweltabgabe auf Wasser, Abwasser und Müll, Umweltabgabengesetz §§ 1 bis 11 | `LWI40002597`, `LWI40002598`, `LWI40002599`, `LWI40002600`, `LWI40002602`, `LWI40002605`, `LWI40002607` |
| Kärnten | Motorbootabgabe, K-MBAG 1992 §§ 1, 3, 6; Verordnung LGBl. Nr. 93/2024 (Landesgesetzblatt-Suche, `LGBLA_KA_20241211_93`) | `LKT40009760`, `LKT40010567` (§ 3 bis 31. 12. 2026), `LKT40021124` (§ 3 ab 1. 1. 2027), `LKT40010568` (§ 6 bis 31. 12. 2026), `LKT40021125` (§ 6 ab 1. 1. 2027), `LKT40019993` |
| Niederösterreich | Seuchenvorsorgeabgabe, NÖ Seuchenvorsorgeabgabegesetz §§ 1 bis 5; Kundmachung LGBl. Nr. 53/2026 | `LNO40004029`, `LNO40021092`, `LNO40063387`, `LNO40004033` |
| Steiermark | Kurabgabe, Kurabgabegesetz 1980 §§ 1 bis 4; Landes-Kurabgabeverordnung 2024 | `LST40010270`, `LST40022624`, `LST40010272`, `LST40010273`, `LST40033238` |
| Steiermark | Bauabgabe, Stmk. Baugesetz § 15; Verordnungen LGBl. Nr. 23/2022 (bis 31. 12. 2024) und LGBl. Nr. 23/2025 | `LST40031259`, `LST40028985`, `LST40034248` |

## Die Abgaben im Überblick

| Abgabe | Gegenstand | Satz (Grundbetrag und geltender Wert) | Schuldner | Befreiung, Besonderes |
|---|---|---|---|---|
| Kärnten, Förderbeitrag Musikschule | Wohnsitze und Betriebsstätten im Sinn des ORF-Beitrags-Gesetzes 2024 | 30 vH der ORF-Beiträge, auf zehn Cent gerundet; die Landesregierung kann die Bemessungsgrundlage durch Verordnung anpassen (§ 3 Abs 5, keine gefunden) | die ORF-Beitragspflichtigen (§ 2) | keine Pflicht, wenn keine ORF-Beitragspflicht besteht oder befreit (§ 2 Abs 2) |
| Steiermark, Kultur- und Sportförderungsabgabe | natürliche Personen und Unternehmer mit ORF-Beitrag | 4,70 Euro monatlich je ORF-Beitrag in der Steiermark | wer ORF-Beitrag zahlt (§ 1) | Deckelung der Unternehmer verringert die Abgabe im gleichen Prozentsatz (§ 2 Abs 1) |
| Tirol, Kulturförderungsabgabe | Hauptwohnsitz oder Betriebsstätte in Tirol mit ORF-Beitrag | 20 v. H. der ORF-Beiträge, auf zehn Cent gerundet | wer ORF-Beitrag in Tirol zahlt (§ 1 Abs 2) | Deckelung wie Steiermark; Aufteilung nach Arbeitslöhnen bei mehreren Ländern (§ 2 Abs 2) |
| Salzburg, Landes-Rundfunkabgabe | Standorte im Land Salzburg | je Monat Radio 1,60 Euro, Fernsehen 4,70 Euro, ermäßigtes Programmentgelt 3,30 Euro, Kombi 4,70 Euro (§ 2) | wer nach dem Rundfunkgebührengesetz abgabepflichtig ist (§ 3) | Anknüpfung an ein Gesetz, das für den ORF-Beitrag nicht gilt; Anwendung nicht geprüft |
| Wien, Sportförderungsbeitrag | gegen Entgelt zugängliche Sportveranstaltungen in Wien | 12,5 vH des Entgelts, bis auf 6 vH ermäßigbar (seit 1. 3. 2026; vorher 10 vH und 5 vH) | Unternehmer der Veranstaltung (§ 4) | Schulveranstaltungen, Jugenderziehung, Heer und Kirchen, mildtätige Zwecke (§ 2) |
| Wien, Umweltabgabe | Wasser aus öffentlichen Wasserversorgungsanlagen, Abwasser in den Kanal, Müll | Verordnung der Landesregierung, Gesamtertrag höchstens 120 % des Aufwands (§ 4); **keine Verordnung im RIS gefunden** | Wasserabnehmer bzw. Grundsteuerschuldner (§§ 6, 11) | Anrechnung von Gebühren (§ 5), Herabsetzung nicht eingeleiteten Abwassers (§ 10) |
| Kärnten, Motorbootabgabe | zugelassene Motorfahrzeuge und Schwimmkörper mit Maschinenantrieb auf öffentlichen Gewässern | je Monat 1,25 Euro (nur E-Antrieb) oder 1,90 Euro je kW (Gesetz bis 31. 12. 2026), geltend seit 1. 1. 2025 1,64 Euro und 2,49 Euro je kW (Verordnung LGBl. Nr. 93/2024); ab 1. 1. 2027 2,46 Euro und 3,74 Euro je kW (Gesetz) | im gelesenen Wortlaut nicht untersucht | Gebietskörperschaften, Feuerwehr, Rettung, unter 1 kW, E-Antrieb unter 4,4 kW, ausschließlich gewerbsmäßige Verwendung (jährliche Einnahmen über 5.000 Euro, geltend 6.540 Euro nach der Verordnung, ab 1. 1. 2027 über 7.000 Euro, und über 70 Betriebsstunden) u. a. (§ 3) |
| Niederösterreich, Seuchenvorsorgeabgabe | zugeteiltes Restmüllbehältervolumen eines Grundstücks im Pflichtbereich | 15,00 Euro für angefangene 3.500 Liter, 4,40 Euro je weitere angefangene 1.000 Liter (Gesetz und 2026); ab 1. 1. 2027 16,90 Euro und 5,00 Euro (Kundmachung) | Grundstückseigentümer (§ 5) | – |
| Steiermark, Kurabgabe | Übernachtung im Kurort | höchstens 1 Euro (Gesetz); Verordnung je Kurort 0,40 bis 1,00 Euro | der Kurgast (§ 2) | Hauptwohnsitz im Kurort, Kinder bis zur Vollendung des 15. Lebensjahres, Aufenthalt über ein Jahr u. a. (§ 2 Abs 2) |
| Steiermark, Bauabgabe | Baubewilligung | Einheitssatz mal Bruttogeschoßfläche (Erdgeschoss ganz, übrige Geschosse zur Hälfte): 11,40 Euro je m² (Verordnung LGBl. Nr. 23/2022, ab 1. 1. 2022), 13,04 Euro (Verordnung LGBl. Nr. 23/2025, ab 1. 1. 2025) | Bauwerber (§ 15 Abs 1) | Wiedererrichtung (nur nach schon entrichteter Abgabe), Nebengebäude (Abs 8); landwirtschaftliche Betriebsobjekte nur 25 % (Abs 7); Anrechnung (Abs 1) |

Zitate (Wortlaut RIS):
* **Kärnten, K-LMFG 2024, § 3 (`LKT40018503`):** „Die Abgabe beträgt 30 vH der Bemessungsgrundlage.“ und „Die Abgabenbeträge sind auf volle zehn Cent auf- oder abzurunden“.
* **Steiermark, StKSAG § 2 Abs 1 (`LST40031702`):** „Die Abgabe beträgt für jeden in der Steiermark gemäß § 3 ORF-BG für einen Hauptwohnsitz von natürlichen Personen oder § 4 ORF-BG für Betriebsstätten von Unternehmerinnen/Unternehmern zu entrichtenden ORF-Beitrag monatlich 4,70 Euro.“
* **Tirol, § 2 Abs 3 (`LTI40054347`):** „Die Höhe der Abgabe beträgt monatlich 20 v. H. der Bemessungsgrundlage.“
* **Salzburg, § 2 (`LSB40015637`):** „Die Abgabe ist für jeden Standort im Land Salzburg zu entrichten“.
* **Wien, Sportförderungsbeitragsgesetz § 3 (`LWI40018001`):** „Der Sportförderungsbeitrag beträgt 12,5 vH des Entgeltes für die Teilnahme an der Sportveranstaltung“; § 4 Abs 1 (`LWI40002457`): „Steuerpflichtig ist der Unternehmer bzw. die Unternehmerin der Sportveranstaltung.“
* **Wien, Umweltabgabengesetz § 4 (`LWI40002600`):** „Die Umweltabgaben sind durch Verordnungen der Landesregierung festzusetzen.“ § 6 Abs 1 (`LWI40002602`): „Die Abgabe ist vom Wasserabnehmer (§ 7 Wasserversorgungsgesetz 1960) zu entrichten.“
* **Kärnten, K-MBAG § 6 Abs 1 lit b (`LKT40010568`):** „für nicht unter lit. a fallende Motorfahrzeuge 1,90 Euro pro kW Antriebsleistung“. Verordnung LGBl. Nr. 93/2024 § 1: „b) für nicht unter lit. a fallende Motorfahrzeuge 2,49 Euro pro kW Antriebsleistung“, „1,64 Euro“ für E-Antrieb, „Der Mindestbetrag gemäß § 3 Abs. 2 Z 3 K-MBAG ist 6.540 Euro“, in Kraft ab 1. Jänner 2025.
* **Kärnten, K-MBAG § 3 Abs 2 Z 3:** bis 31. 12. 2026 (`LKT40010567`): „die jährlichen Einnahmen 5.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“; ab 1. 1. 2027 (`LKT40021124`): „die jährlichen Einnahmen 7.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“. Die übrigen Absätze von § 3 sind in beiden Fassungen wörtlich gleich.
* **Niederösterreich, § 3 (`LNO40021092`):** „Für das für ein Grundstück im Pflichtbereich (§ 3 NÖ AWG 1992) zugeteilte oder für ein Grundstück auf Grund eines Ansuchens vereinbarte jährliche Restmüllbehältervolumen ist eine Seuchenvorsorgeabgabe zu entrichten.“ § 5 (`LNO40004033`): „Zur Entrichtung der Seuchenvorsorgeabgabe ist der Eigentümer des Grundstückes (§ 3) verpflichtet.“
* **Steiermark, Kurabgabegesetz 1980, § 3 Abs 1 (`LST40010272`):** „Die Kurabgabe darf den Höchstbetrag von 1 Euro für die Übernachtung nicht überschreiten.“
* **Steiermark, Baugesetz § 15 (`LST40031259`):** „Die Bauabgabe errechnet sich aus dem Produkt von Einheitssatz je Quadratmeter und der Bruttogeschoßfläche.“ „Dabei sind Erdgeschosse zur Gänze, die übrigen Geschosse (Tiefgaragengeschosse, Keller, Obergeschosse, Dachgeschosse u. dgl.) zur Hälfte zu berechnen.“

* **Steiermark, Baugesetz § 15 Abs 1 Satz 3, Abs 2, 7 und 8 (`LST40031259`):** „Wird von der Baubewilligung nicht Gebrauch gemacht, so ist die vorgeschriebene Bauabgabe bei späteren Baubewilligungen auf demselben Grundstück anzurechnen.“; „Bei Zu- und Umbauten ist die Bauabgabe entsprechend der neugewonnenen Bruttogeschoßfläche zu berechnen.“; „Bei der Errichtung von Betriebsobjekten für die land- und forstwirtschaftliche Nutzung sind für Geschoßflächen, die nicht dem Wohnen dienen, von der errechneten Bauabgabe nur 25 Prozent vorzuschreiben.“; „Die Vorschreibung der Bauabgabe entfällt: 1. bei der Wiedererrichtung von Gebäuden für dasselbe Ausmaß; 2. bei Nebengebäuden.“
* **Steiermark, Baugesetz § 4 Z 64 (`LST40035829`) und § 119 Abs 8 (`LST40011034`):** „Zubau: die Vergrößerung einer bestehenden baulichen Anlage der Höhe, Länge oder Breite nach bis zur Verdoppelung der bisherigen Geschoßflächen“ und „Bisher vorgeschriebene Aufschließungsbeiträge sind bei der Vorschreibung der Bauabgabe anzurechnen.“
  Die Fassung vor dem 1. 1. 2022 (`LST40025377`) lautete in diesen Sätzen gleich, der Einheitssatz war 10 Euro.

## Rechtsprechung

* VwGH 28. 8. 2007, 2007/17/0084 (ECLI:AT:VWGH:2007:2007170084.X01): Abgabentatbestand ist die Erteilung der Baubewilligung; wird von ihr nicht Gebrauch gemacht, wird die Abgabe nicht zurückgezahlt, sondern bei späteren Baubewilligungen angerechnet.
* VwGH 26. 6. 2018, Ra 2018/16/0068 (ECLI:AT:VWGH:2018:RA2018160068.L01): Der Abgabentatbestand ist mit der Zustellung der Baubewilligung erfüllt; dieser Zeitpunkt ist für die Vorschreibung grundsätzlich maßgeblich. Das Erkenntnis sagt das selbst »wenn auch die Bauabgabe betreffend nicht tragend« unter Hinweis auf VwGH 20. 11. 2002, 97/17/0499; tragend ist dort nur, dass die Festsetzung eine wirksame, nicht notwendig rechtskräftige Bewilligung voraussetzt.
* VwGH 26. 2. 2026, Ro 2023/13/0022 (ECLI:AT:VWGH:2026:RO2023130022.J02): Die Anrechnung gilt auch, wenn die Baubewilligung nur zum Teil genützt wird. J03: Bei einer Teilung des Grundstücks geht der Anrechnungsanspruch anteilig auf die neuen Grundstücke über.
* VwGH 26. 4. 1999, 99/17/0142 (ECLI:AT:VWGH:1999:1999170142.X02): »Die Abgabenpflicht gem § 15 Stmk BauG 1995 tritt nur für die zusätzlich gewonnene Fläche ein.«
* VwGH 8. 9. 2005, 2005/17/0005 (ECLI:AT:VWGH:2005:2005170005.X01): § 15 Abs 8 Z 1 kommt nur zum Tragen, wenn für das Gebäude, an dessen Stelle wiedererrichtet wird, bereits eine Abgabe entrichtet wurde (ebenso 20. 11. 2002, 97/17/0499, und 29. 5. 2006, 2002/17/0005).
* VwGH 29. 5. 2006, 2002/17/0005 (ECLI:AT:VWGH:2006:2002170005.X01), Erkenntnis im Volltext gelesen. Es gibt VfGH 11. 3. 2004, B 1528/01, wieder (das selbst nicht gelesen): Regelungen der Einmaligkeit, die an ‚entrichtete‘ Beiträge anknüpfen, »auch Beiträge erfassen, die nicht entrichtet worden sind, weil sie verjährt sind«, außer die Vorschreibung beruht auf einem nach dem Eintritt der Verjährung neu geschaffenen Abgabentatbestand. Der VwGH wendet das an (Punkte 2.4 bis 2.6): Ein neuer Tatbestand liegt wegen der geänderten Anknüpfung an die Baubewilligung mit der Bauordnungsnovelle 1988 vor, und »Die allfällige Verjährung einer Abgabe, die nach den früheren Tatbeständen vorgeschrieben werden hätte können, ist daher hier nicht maßgeblich.« Die Befreiung nach Abs 8 Z 1 griff nicht (`Altbestand.verjaehrtVorNovelle1988`). Ob ein nach dem Baubewilligungstatbestand verjährter Anspruch wie eine Entrichtung zählt, entschied der Fall nicht (`Altbestand.verjaehrtNachBaubewilligung`, `offen`).
* VwGH 5. 7. 2004, 2004/17/0034 (ECLI:AT:VWGH:2004:2004170034.X02): kein Entfall, wenn für den Altbestand weder eine Bauabgabe entrichtet noch ein Aufschließungsbeitrag auch nur vorgeschrieben wurde. X01: Abbruch und Neubau sind kein Zubau, wenn das neue Gebäude keine bauliche Verbindung mit dem verbliebenen Altbestand hat.
* VwGH 18. 6. 2001, 2001/17/0079 (ECLI:AT:VWGH:2001:2001170079.X03): „dem Wohnen dienen“ in Abs 7 ist weit zu verstehen, auch Flächen, die dem Wohnen nur mittelbar zugutekommen.
* Stand der Suche (24. 12. 2026): `ris.py judikatur "BauG Stmk 1995 §15"` bei VwGH (45 Rechtssätze) und LVwG (14, nur überflogen).
* VwGH 26. 9. 2024, Ra 2022/13/0106 (NÖ Seuchenvorsorgeabgabegesetz § 3, § 4, § 5): Rechtssatz: Der Abgabenanspruch entsteht, sobald einem Grundstück ein jährliches Restmüllbehältervolumen zugeteilt
  (oder für ein Grundstück vereinbart) wurde (so auch VwGH 10. 8. 2010, 2007/17/0012); die Vorschreibung muss nicht an alle Miteigentümer ergehen, die Abgabe ist im Verhältnis der zugeteilten Volumina aufzuteilen.
* VwGH 14. 10. 2015, 2013/17/0137 (Kärnten, K-MBAG § 3 Abs 3): Rechtssatz: Die Einnahmen aus ausschließlich gewerbsmäßiger Verwendung sind fortlaufend aufzuzeichnen und bis längstens 31. Dezember des folgenden Jahres vorzulegen,
  sonst entfällt die Ausnahme von der Abgabepflicht.
* Rechtsprechung mit Zahlen zu den Sätzen liegt zu keiner dieser Abgaben vor. **Kein Praxisfall** (genannt in der Paketdatei unter `offen`).

## Befunde

* **Kärnten, Steiermark und Tirol erheben Abgaben vom ORF-Beitrag (nicht nur Burgenland und Salzburg):** Kärnten 30 vH (wie Burgenland), Tirol 20 v. H., die Steiermark 4,70 Euro je ORF-Beitrag. Das bestehende Modul `Rundfunkabgabe` nannte nur Burgenland und Salzburg
  und wurde berichtigt. Bei einem ORF-Beitrag von 15,30 Euro: Kärnten und Burgenland 4,60 Euro, Tirol 3,10 Euro, Steiermark 4,70 Euro (`orf_haushalt`).
* **Die Steiermark erhebt je Beitrag einen festen Betrag, nicht einen Prozentsatz** (`stmk_je_beitrag`): 4,70 Euro sind rund 30,7 % von 15,30 Euro.
* **Wien: der Sportförderungsbeitrag stieg am 1. 3. 2026** von 10 vH auf 12,5 vH (ermäßigt von 5 auf 6 vH, LGBl. Nr. 3/2026, `wien_sport_stand`).
* **Wien: für die Umweltabgabe ist im RIS keine Verordnung der Landesregierung zu finden** (Suche nach „Umweltabgabe“ im Landesrecht und in der Landesgesetzblatt-Suche); das Modell prüft nur den Rahmen des § 4 (Gesamtertrag höchstens 120 % des Aufwands, `wien_umwelt_rahmen`).
  Nicht gefunden, nicht „gibt es nicht“.
* **Kärnten, Motorbootabgabe: drei Werte.** Das Gesetz nennt bis 31. 12. 2026 1,25 Euro (E-Boote) und 1,90 Euro je kW; die Verordnung LGBl. Nr. 93/2024 (neue Festsetzung ab 1. 1. 2025) setzt 1,64 Euro und 2,49 Euro je kW fest (im konsolidierten Landesrecht
  steht nur der Titel, der Wortlaut in der Landesgesetzblatt-Suche); ab 1. 1. 2027 nennt das Gesetz selbst 2,46 Euro und 3,74 Euro je kW, das Modell nimmt das auch als geltenden Wert 2027 (keine spätere Verordnung gefunden; die Verordnung LGBl. Nr. 93/2024 steht im RIS am 1. 1. 2027 noch ohne Außerkrafttreten, Lesart: das Gesetz nennt die Beträge selbst und geht vor; `motorboot_drei_werte`).
* **Niederösterreich, Seuchenvorsorgeabgabe: Die Kundmachung LGBl. Nr. 53/2026 setzt die Beträge ab 1. 1. 2027 auf 16,90 und 5,00 Euro** (bisher 15,00 und 4,40 Euro, `noe_seuche_stufen`); das bestehende Verzeichnis nannte keinen Betrag.
* **Steiermark, Bauabgabe: Grundbetrag 11,40 Euro, geltend 13,04 Euro je m²** (Verordnung LGBl. Nr. 23/2025, `stmk_bau_einheitssatz`); der Betrag richtet sich nach der Bruttogeschoßfläche (Erdgeschoss ganz, übrige Geschosse zur Hälfte).
* **Steiermark, Bauabgabe: Der Wortlaut befreit mehr als der VwGH.** Die Wiedererrichtung im selben Ausmaß ist nach schon entrichteter Abgabe befreit; wurde für das alte Gebäude nie etwas vorgeschrieben, ist wie beim Neubau zu zahlen; war ein Anspruch aus der Zeit vor der Bauordnungsnovelle 1988 verjährt, ist ebenfalls wie beim Neubau zu zahlen (2002/17/0005); wurde nur vorgeschrieben oder war ein an die Baubewilligung anknüpfender Anspruch verjährt, lässt das Modell den Fall offen (siehe „Spannungen“).
* **Steiermark, Kurabgabe:** Im Modul `TourismusAbg.Naechtigungsabgabe` war sie ausdrücklich nicht modelliert; hier ist der Rahmen (höchstens 1 Euro) und die Befreiung der unter 15-Jährigen abgebildet. Die Sätze je Kurort stehen in der Verordnung (z. B. 0,40 Euro Die Krakau, 1,00 Euro Altaussee), das Modell nimmt den Satz als Eingabe.

**Annahmen:** (1) Beträge in Cent. (2) ORF-Beitrag-Abgaben: `anzahl` ist die Zahl der ORF-Beiträge (ein Haushalt: 1); Deckelung und Aufteilung auf Länder nach Arbeitslöhnen (Kärnten § 3 Abs 3, Tirol § 2 Abs 2) sind nicht modelliert.
Der Beitrag je ORF-Beitrag ist `ORFBeitrG.Beitragspflicht.beitragMonat` (15,30 Euro). (3) Wiener Sportförderungsbeitrag: Der Beitrag wird auf das Entgelt ohne Umsatzsteuer berechnet (§ 5 Abs 2) und abgerundet (Rundung nicht geregelt); der Bruttonutzen aus Speisen und Getränken
zählt zu sieben Zehnteln (§ 5 Abs 3, ohne Bedienungsentgelt). (4) Motorbootabgabe: `kwZehntel` ist die Antriebsleistung in Zehntel kW; die Abgabe je kW wird auf ganze Cent abgerundet (Rundung nicht geregelt); der Satz für E-Antrieb ist ein fester Monatsbetrag. Die Rundung der Abschläge des Kärntner Zweitwohnungsabgabegesetzes 2027 steht in `LandesAbg.Wohnsitzabgaben`.
(5) Seuchenvorsorgeabgabe: Das Volumen ist in Litern; bei einem Volumen über 3.500 Liter kommt je weitere angefangene 1.000 Liter der Steigerungsbetrag hinzu; bei Volumen null fällt nichts an. (6) Bauabgabe: ganze m², der Betrag wird abgerundet;
die Funktion `bauabgabe` rechnet nur die Formel des Abs 3; Abs 1 Satz 3, Abs 2, 7 und 8 bildet `bauabgabeVorschreibung` ab. (6a) `bauabgabeVorschreibung`: Maßgeblich ist der Tag der Zustellung der Baubewilligung (Lesart nach Ra 2018/16/0068, L01: dort nicht tragend und nur grundsätzlich, unter Hinweis auf 97/17/0499). Beim Zu- und Umbau sind die neu gewonnenen Flächen die Zunahme je Geschoßart; wachsen die einen und schrumpfen die anderen, ist das Ergebnis offen. Die 25 % des Abs 7 werden auf die nach Abs 3 gewichtete Fläche angewandt, auch bei Zu- und Umbau und Wiedererrichtung (Lesart; Abs 7 spricht von der „Errichtung“), gerundet wird einmal nach unten (Rundung nicht geregelt). Bei der Wiedererrichtung wird „dasselbe Ausmaß“ je Geschoßart und Flächenart verglichen, und auch ein kleineres Gebäude ist befreit (Lesart; Gegenlesart: „für dasselbe Ausmaß“ verlangt Gleichheit, ein kleinerer Neubau wäre dann nicht nach Z 1 befreit; 2002/17/0005 entschied das nicht); die Anwendung von 99/17/0142 auf die Mehrfläche ist eine Lesart. Ein Anrechnungsrest bleibt für spätere Bewilligungen (Lesart). Ins Guthaben gehört die vorgeschriebene Bauabgabe (Abs 1; VwGH 28. 8. 2007, 2007/17/0084, X01). Ro 2023/13/0022, J02, spricht von der »vorgeschriebene[n] (und entrichtete[n])« Abgabe; ob eine nur vorgeschriebene anzurechnen ist, folgt hier dem Wortlaut (Lesart); ein Beitrag, der schon zum Entfall bei der Wiedererrichtung führt, wird nicht noch einmal als Guthaben angesetzt (Lesart). Nach § 4 Z 64 Stmk. BauG (Zubau nur „bis zur Verdoppelung der bisherigen Geschoßflächen“, gemessen an der ungewichteten Gesamtfläche, Lesart) ist eine größere Erweiterung offen. Ob etwas ein Nebengebäude ist (§ 4 Z 47: eingeschoßig, ebenerdig, unbewohnbar, untergeordnet, höchstens 3,0 m Geschoßhöhe, 5,0 m Firsthöhe und 40 m² bebaute Fläche), ist eine Eingabe. (7) Kurabgabe: Alter in vollendeten Jahren; „bis zur Vollendung des 15. Lebensjahres“ gilt für Alter unter 15 (Lesart).

## Spannungen

### Die Bauabgabe entfällt bei der Wiedererrichtung nur, wenn für das alte Gebäude schon gezahlt wurde

**Art:** Einschränkung

**Wortlaut:** § 15 Abs 8 Z 1 Stmk. BauG: „Die Vorschreibung der Bauabgabe entfällt: 1. bei der Wiedererrichtung von Gebäuden für dasselbe Ausmaß“ (`LST40031259`)

**Rechtsprechung:** VwGH 8. 9. 2005, 2005/17/0005: »§ 15 Abs. 8 Z 1 Stmk BauG 1995 ist in verfassungskonformer Interpretation dahingehend zu verstehen, dass er nur zum Tragen kommt, wenn für das Gebäude, an dessen Stelle das neue Gebäude wieder errichtet wurde, bereits eine Aufschließungsabgabe entrichtet wurde«

**Modell:** folgt der Rechtsprechung: `bauabgabeVorschreibung` mit `Altbestand.keinBeitrag` schreibt die volle Abgabe vor (ausgewiesen: `wiedererrichtung_ohne_beitrag_wie_neubau`); der Wortlaut ließe sie entfallen. `Altbestand.verjaehrtVorNovelle1988` schreibt ebenso die volle Abgabe vor: 2002/17/0005 hat eine allfällige Verjährung nach den Tatbeständen vor der Bauordnungsnovelle 1988 für nicht maßgeblich erklärt. `Altbestand.nurVorgeschrieben` (2004/17/0034, X02) und `Altbestand.verjaehrtNachBaubewilligung` bleiben `offen`; dass ein solcher verjährter Anspruch wie eine Entrichtung zählt, wäre ein Schluss aus der in 2002/17/0005 (X01) wiedergegebenen Regel des VfGH.

## Nicht modelliert

* Bauabgabe: Baubewilligungen vor dem 1. 1. 2022, die Änderung oder Aufhebung des Bewilligungsbescheids (VwGH Ra 2018/16/0068), die Haftung und das Pfandrecht (Abs 1 Satz 2), die Zweckbindung (Abs 6), die Aufteilung des Anrechnungsanspruchs bei Grundstücksteilung (Eingabe ist der Anteil), der Zu- oder Umbaubegriff im Übrigen, die Nebengebäude-Merkmale und „dem Wohnen dienend“ (Eingaben), der Schuldner („dem Bauwerber“, § 15 Abs 1), die Fälligkeit (nach Ra 2018/16/0068, L02, aus § 210 Abs 1 BAO: Ablauf eines Monats nach Bekanntgabe des Abgabenbescheides) und die Verjährung der Bauabgabe selbst.
* Die Anrechnung von Gebühren und die Herabsetzung bei der Wiener Umweltabgabe, die Abgaben auf Abwasser und Müll im Einzelnen (Satz, Menge, Pauschalen).
* Die Deckelung der Unternehmer (100 ORF-Beiträge), die Aufteilung nach Arbeitslöhnen, die Vergütung der ORF-Beitrags Service GmbH (Kärnten 2,2 vH, Tirol 2,2 v. H., Salzburg 3,25 %).
* Die weiteren Ausnahmen der Motorbootabgabe (modelliert ist nur die Einnahmengrenze der Gewerbsmäßigkeit, `gewerbsmaessigAnzunehmen`; als geltender Wert 2026 der Mindestbetrag der Verordnung LGBl. Nr. 93/2024 von 6.540 Euro), die Frist zur Geltendmachung der Gewerbsmäßigkeit.
* Die Frist und Fälligkeit der Seuchenvorsorgeabgabe, die Aufteilung auf Miteigentümer (VwGH Ra 2022/13/0106).
* Die Kurorte und Kurordnungen und die Einhebung durch die Unterkunftgeber. Die weiteren Befreiungen und die Ermäßigung der Kurabgabe (§ 2 Abs 2 lit c bis i, Abs 3) stehen in `LandesAbg.KurabgabeBefreiung`.
* Salzburg: Die Landes-Rundfunkabgabe ist als Gesetzestext ausgewiesen (`salzburg_rundfunk_gesetz`), ob sie angewendet wird, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Weitere Landes- und Gemeindeabgaben: ORF-Beitrag-Abgaben (Kärnten Musikschulförderbeitrag 30 vH, Steiermark Kultur- und Sportförderungsabgabe 4,70 Euro, Tirol Kulturförderungsabgabe 20 vH), Salzburger Landes-Rundfunkabgabe, Wiener Sportförderungsbeitrag (10 vH bis 28. 2. 2026, 12,5 vH ab 1. 3. 2026), Rahmen der Wiener Umweltabgabe, Kärntner Motorbootabgabe (Gesetz beider Fassungen und Verordnung LGBl. Nr. 93/2024 mit 1,64 und 2,49 Euro, Einnahmengrenze der Gewerbsmäßigkeit 5.000, geltend 6.540 und ab 2027 7.000 Euro), NÖ Seuchenvorsorgeabgabe (Gesetz, 2026 und ab 2027), Steiermärkische Kurabgabe (Rahmen und Befreiung) und Bauabgabe (Einheitssatz 11,40 und 13,04 Euro); Burgenland Windkraft-/PV-Abgabe nicht modelliert; VwGH Ra 2022/13/0106, 2007/17/0012, 2013/17/0137, zur Bauabgabe 99/17/0142, 2005/17/0005, 2007/17/0084, Ro 2023/13/0022 | `orf_haushalt`, `ohne_beitrag_keine_abgabe`, `kaernten_wie_burgenland`, `stmk_je_beitrag`, `salzburg_rundfunk_gesetz`, `wien_sport_stand`, `wien_sport_bruttonutzen`, `wien_umwelt_rahmen`, `motorboot_drei_werte`, `motorboot_befreiung`, `motorboot_gewerbe_grenze`, `noe_seuche_stufen`, `noe_seuche_geltend_ab_2027`, `kurabgabe_befreiung`, `stmk_bau_einheitssatz`, `bau_einheitssatz_ausgewiesen`

namespace AustrianLawLean.LandesAbg.Sonderabgaben

open Wohnsitzabgaben (Land Fassung Stufe)

/-! ## ORF-Beitrag-Abgaben der Länder -/

/-- Der Prozentsatz `p` der ORF-Beiträge `b` (Cent), auf volle zehn Cent gerundet (unter fünf Cent ab-, ab fünf Cent aufgerundet):
    Kärnten § 3 Abs 4 K-LMFG, Tirol § 2 Abs 3 und Burgenland § 3 KFBG. -/
def prozentAbgabe (p b : Nat) : Nat := (b * p + 500) / 1000 * 10

/-- Die monatliche Landesabgabe zum ORF-Beitrag bei `anzahl` ORF-Beiträgen in Cent: Burgenland und Kärnten 30 %, Tirol 20 %,
    Steiermark 4,70 Euro je Beitrag; sonst `none` (kein Gesetz gefunden; Salzburg siehe `salzburgRundfunkGesetz`). -/
def orfLandesabgabe (l : Land) (anzahl : Nat) : Option Nat :=
  match l with
  | .burgenland | .kaernten => some (prozentAbgabe 30 (anzahl * ORFBeitrG.Beitragspflicht.beitragMonat))
  | .tirol => some (prozentAbgabe 20 (anzahl * ORFBeitrG.Beitragspflicht.beitragMonat))
  | .steiermark => some (anzahl * 470)
  | _ => none

/-- Der Empfang nach dem Salzburger Rundfunkabgabegesetz (§ 2). -/
inductive Empfang where
  /-- Radioempfangseinrichtung. -/
  | radio
  /-- Fernsehempfangseinrichtung im Allgemeinen. -/
  | fernsehen
  /-- Fernsehempfangseinrichtung bei ermäßigtem Programmentgelt. -/
  | fernsehenErmaessigt
  /-- Radio und Fernsehen am selben Standort. -/
  | kombi
  deriving DecidableEq, Repr

/-- Die Beträge des Salzburger Rundfunkabgabegesetzes (§ 2) je Monat und Standort in Cent. Ausgewiesen als Gesetzestext: Ob die
    Abgabe seit dem ORF-Beitrag noch erhoben wird, sagt der Text nicht. -/
def salzburgRundfunkGesetz : Empfang → Nat
  | .radio => 160
  | .fernsehen => 470
  | .fernsehenErmaessigt => 330
  | .kombi => 470

/-! ## Wien: Sportförderungsbeitrag und Umweltabgabe -/

/-- Der Rechtsstand des Sportförderungsbeitrags: vor oder ab 1. 3. 2026 (LGBl. Nr. 3/2026). -/
inductive Stand where
  /-- Bis 28. 2. 2026: 10 vH, ermäßigt 5 vH. -/
  | bisFebruar2026
  /-- Ab 1. 3. 2026: 12,5 vH, ermäßigt 6 vH. -/
  | abMaerz2026
  deriving DecidableEq, Repr

/-- Der Satz in Promille. -/
def sportSatz (st : Stand) (ermaessigt : Bool) : Nat :=
  match st, ermaessigt with
  | .bisFebruar2026, false => 100
  | .bisFebruar2026, true => 50
  | .abMaerz2026, false => 125
  | .abMaerz2026, true => 60

/-- Die Bemessungsgrundlage in Cent: Entgelt (ohne Umsatzsteuer) plus sieben Zehntel des Bruttonutzens (§ 5 Abs 2 und 3). -/
def sportGrundlage (entgelt bruttonutzen : Nat) : Nat := entgelt + bruttonutzen * 7 / 10

/-- Der Sportförderungsbeitrag in Cent (abgerundet). -/
def sportBeitrag (st : Stand) (ermaessigt : Bool) (entgelt bruttonutzen : Nat) : Nat :=
  sportGrundlage entgelt bruttonutzen * sportSatz st ermaessigt / 1000

/-- Wiener Umweltabgabe, § 4: Der Gesamtertrag der jeweiligen Abgabe (Wasser, Abwasser oder Müll) darf 120 % des Aufwands dieser Einrichtung (einschließlich Umsatzsteuer, Verzinsung und Tilgung) nicht übersteigen (beides in Cent). -/
def umweltRahmenEingehalten (ertrag aufwand : Nat) : Bool := decide (ertrag * 100 ≤ aufwand * 120)

/-! ## Kärnten: Motorbootabgabe -/

/-- Das Ergebnis der Motorbootabgabe je Monat. -/
inductive Motorboot where
  /-- Von der Abgabe ausgenommen (Antriebsleistung unter 1 kW, E-Antrieb unter 4,4 kW). -/
  | befreit
  /-- Der Monatsbetrag in Cent. -/
  | cent (c : Nat)
  deriving DecidableEq, Repr

/-- Die Motorbootabgabe je Monat in Cent: `elektro` heißt ausschließlich Akkumulatorenantrieb, `kwZehntel` ist die Antriebsleistung
    nach der Zulassungsurkunde in Zehntel kW. Grundbetrag: Gesetz bis 31. 12. 2026 (1,25 Euro, 1,90 Euro je kW), ab 1. 1. 2027 (2,46 Euro, 3,74 Euro je kW).
    Geltender Wert: bis 31. 12. 2026 die Verordnung LGBl. Nr. 93/2024 (1,64 Euro, 2,49 Euro je kW), ab 1. 1. 2027 der Betrag des Gesetzes (keine spätere Verordnung gefunden). -/
def motorboot (f : Fassung) (s : Stufe) (elektro : Bool) (kwZehntel : Nat) : Motorboot :=
  if kwZehntel < 10 ∨ (elektro = true ∧ kwZehntel < 44) then .befreit
  else
    match s, f with
    | .grundbetrag, .stichtag2026 => .cent (if elektro then 125 else kwZehntel * 190 / 10)
    | .geltend, .stichtag2026 => .cent (if elektro then 164 else kwZehntel * 249 / 10)
    | _, .ab2027 => .cent (if elektro then 246 else kwZehntel * 374 / 10)

/-- Kärnten, § 3 Abs 2 Z 3 K-MBAG: Grenze der jährlichen Einnahmen in Euro, die für eine ausschließlich gewerbsmäßige Verwendung **überstiegen**
    werden muss. Grundbetrag: Gesetz, 5.000 Euro bis 31. 12. 2026, 7.000 Euro ab 1. 1. 2027. Geltender Wert: bis 31. 12. 2026 der Mindestbetrag
    der Verordnung LGBl. Nr. 93/2024 (6.540 Euro, ab 1. 1. 2025), ab 1. 1. 2027 der Betrag des Gesetzes (Lesart wie beim Monatsbetrag je kW: keine spätere Verordnung gefunden; die Verordnung LGBl. Nr. 93/2024 steht im RIS am 1. 1. 2027 noch ohne
    Außerkrafttreten, das Gesetz nennt die Beträge ab 2027 aber selbst und geht als jüngere Regelung vor). -/
def gewerbeEinnahmenGrenze : Fassung → Stufe → Nat
  | .stichtag2026, .grundbetrag => 5000
  | .stichtag2026, .geltend => 6540
  | .ab2027, _ => 7000

/-- Kärnten, § 3 Abs 2 K-MBAG: Eine ausschließlich gewerbsmäßige Verwendung (Ausnahme nach Abs 1 Z 5) ist „nur dann anzunehmen“, wenn sie im Rahmen eines
    Konzessionsbetriebes erfolgt (Z 1), mit der Absicht auf Dauer und nachhaltige Einnahmen (Z 2) und die jährlichen Einnahmen die Grenze
    `gewerbeEinnahmenGrenze` und die jährlichen Betriebsstunden 70 **übersteigen** (Z 3). Konzession und Absicht sind Eingaben; das ist die notwendige Bedingung,
    die Aufzeichnung und der Nachweis (Abs 3) sind nicht modelliert. -/
def gewerbsmaessigAnzunehmen (f : Fassung) (s : Stufe) (konzessionsbetrieb absicht : Bool) (einnahmenEuro betriebsstunden : Nat) : Bool :=
  konzessionsbetrieb && absicht && decide (gewerbeEinnahmenGrenze f s < einnahmenEuro) && decide (70 < betriebsstunden)

/-! ## Niederösterreich: Seuchenvorsorgeabgabe -/

/-- Die Seuchenvorsorgeabgabe je Jahr in Cent bei einem jährlichen Restmüllbehältervolumen von `liter` Litern.
    Grundbetrag: Gesetz (15,00 Euro, 4,40 Euro); geltender Wert: bis 31. 12. 2026 wie Gesetz, ab 1. 1. 2027 16,90 Euro und 5,00 Euro (Kundmachung LGBl. Nr. 53/2026). -/
def seuche (f : Fassung) (s : Stufe) (liter : Nat) : Nat :=
  let (sockel, stufe) : Nat × Nat :=
    match s, f with
    | .grundbetrag, _ => (1500, 440)
    | .geltend, .stichtag2026 => (1500, 440)
    | .geltend, .ab2027 => (1690, 500)
  if liter = 0 then 0 else sockel + (if liter ≤ 3500 then 0 else (liter - 3500 + 999) / 1000) * stufe

/-! ## Steiermark: Kurabgabe und Bauabgabe -/

/-- Die Kurabgabe für `naechte` Nächte bei einem Satz `satz` (Cent je Nacht) und dem Alter des Gastes in vollendeten Jahren.
    `none`: Der Satz überschreitet den Höchstbetrag von 1 Euro (§ 3 Abs 1); befreit sind Kinder bis zur Vollendung des 15. Lebensjahres
    und Personen mit Hauptwohnsitz im Kurort (§ 2 Abs 2 lit a und b). Die weiteren Befreiungen und die Ermäßigung stehen in `LandesAbg.KurabgabeBefreiung`. -/
def kurabgabe (satz naechte alter : Nat) (hauptwohnsitzImKurort : Bool) : Option Nat :=
  if satz ≤ 100 then some (if alter < 15 ∨ hauptwohnsitzImKurort = true then 0 else satz * naechte) else none

/-- Der Einheitssatz der Bauabgabe in Cent je m²: Gesetz § 15 Abs 4 (11,40 Euro) oder Verordnung LGBl. Nr. 23/2025 (13,04 Euro). -/
def bauEinheitssatz (s : Stufe) : Nat :=
  match s with
  | .grundbetrag => 1140
  | .geltend => 1304

/-- Die Bauabgabe in Cent: Einheitssatz mal Bruttogeschoßfläche (Erdgeschoss ganz, übrige Geschosse zur Hälfte), abgerundet. -/
def bauabgabe (s : Stufe) (erdgeschoss uebrige : Nat) : Nat :=
  bauEinheitssatz s * (2 * erdgeschoss + uebrige) / 2

/-! ### Steiermark: die Vorschreibung der Bauabgabe (§ 15 Abs 1, 2, 7 und 8 Stmk. BauG) -/

/-- Bruttogeschoßflächen in m²: Erdgeschoss und übrige Geschosse (Abs 3). -/
structure Flaeche where
  erdgeschoss : Nat
  uebrige : Nat
  deriving DecidableEq, Repr

/-- Die nach Abs 3 gewichtete Fläche in halben m²: Erdgeschoss ganz, übrige Geschosse zur Hälfte. -/
def Flaeche.gewichtet (f : Flaeche) : Nat := 2 * f.erdgeschoss + f.uebrige

/-- Die Flächen eines Vorhabens: `voll` zählt ganz, `wirtschaft` sind die nicht dem Wohnen dienenden Flächen land- und forstwirtschaftlicher
Betriebsobjekte (Abs 7, nur 25 %). -/
structure BauFlaechen where
  voll : Flaeche
  wirtschaft : Flaeche
  deriving DecidableEq, Repr

/-- Die errechnete Bauabgabe in Cent (Abs 3 und 7), einmal abgerundet. -/
def errechnet (einheitssatz : Nat) (f : BauFlaechen) : Nat :=
  einheitssatz * (4 * f.voll.gewichtet + f.wirtschaft.gewichtet) / 8

/-- Jede der vier Flächen von `a` ist höchstens die von `b`. -/
def BauFlaechen.le (a b : BauFlaechen) : Bool :=
  decide (a.voll.erdgeschoss ≤ b.voll.erdgeschoss ∧ a.voll.uebrige ≤ b.voll.uebrige ∧
    a.wirtschaft.erdgeschoss ≤ b.wirtschaft.erdgeschoss ∧ a.wirtschaft.uebrige ≤ b.wirtschaft.uebrige)

/-- Die Geschoßflächen insgesamt, ungewichtet. -/
def BauFlaechen.gesamt (a : BauFlaechen) : Nat :=
  a.voll.erdgeschoss + a.voll.uebrige + a.wirtschaft.erdgeschoss + a.wirtschaft.uebrige

/-- Die Zunahme je Fläche (für `a.le b`). -/
def BauFlaechen.zuwachs (a b : BauFlaechen) : BauFlaechen :=
  ⟨⟨b.voll.erdgeschoss - a.voll.erdgeschoss, b.voll.uebrige - a.voll.uebrige⟩,
   ⟨b.wirtschaft.erdgeschoss - a.wirtschaft.erdgeschoss, b.wirtschaft.uebrige - a.wirtschaft.uebrige⟩⟩

/-- Was für den Altbestand an Bauabgabe oder Aufschließungsbeitrag geschehen ist. -/
inductive Altbestand where
  | entrichtet
  /-- Vorgeschrieben, aber nicht entrichtet. 2005/17/0005 verlangt Entrichtung, 2004/17/0034 (X02) lässt mit »auch nur vorgeschrieben« offen,
  ob die Vorschreibung genügt; das Modell entscheidet das nicht. -/
  | nurVorgeschrieben
  /-- Nie vorgeschrieben und verjährt, und der Anspruch war nach einem Abgabentatbestand vor der Bauordnungsnovelle 1988 entstanden (noch nicht an die
  Baubewilligung geknüpft). 2002/17/0005 (Punkt 2.4) sieht seit dieser Novelle einen neuen Abgabentatbestand: Die Verjährung ist nicht maßgeblich, die
  Befreiung nach Abs 8 Z 1 greift nicht. -/
  | verjaehrtVorNovelle1988
  /-- Nie vorgeschrieben und verjährt, und der Anspruch knüpfte schon an eine Baubewilligung an (seit der Bauordnungsnovelle 1988), also an denselben
  Tatbestand. Nach dem in 2002/17/0005 (X01) wiedergegebenen Erkenntnis des VfGH erfassen Einmaligkeitsregeln auch verjährte Beiträge; das Modell
  zieht daraus für Abs 8 Z 1 keinen Schluss. -/
  | verjaehrtNachBaubewilligung
  /-- Weder entrichtet noch vorgeschrieben, und es gab auch keinen inzwischen verjährten Anspruch. -/
  | keinBeitrag
  deriving DecidableEq, Repr

/-- Die Art des bewilligten Vorhabens. -/
inductive Vorhaben where
  | neubau (flaechen : BauFlaechen)
  /-- Zubau (Abs 2, § 4 Z 64: Vergrößerung nach außen): Bestand vorher und nachher. -/
  | zubau (vorher nachher : BauFlaechen)
  /-- Umbau (Abs 2, § 4 Z 58: ohne Vergrößerung der äußeren Abmessungen): Bestand vorher und nachher. -/
  | umbau (vorher nachher : BauFlaechen)
  /-- Wiedererrichtung eines Gebäudes (Abs 8 Z 1). -/
  | wiedererrichtung (alt neu : BauFlaechen) (altbestand : Altbestand)
  /-- Nebengebäude (Abs 8 Z 2). -/
  | nebengebaeude
  deriving DecidableEq, Repr

/-- Das Ergebnis der Vorschreibung. -/
inductive BauVorschreibung where
  /-- Vorzuschreiben sind `cent`; `rest` bleibt für spätere Bewilligungen anrechenbar. -/
  | betrag (cent rest : Nat)
  /-- Die Vorschreibung entfällt (Abs 8). -/
  | entfaellt
  /-- Gesetz und Rechtssätze entscheiden den Fall nicht. -/
  | offen
  /-- Baubewilligung vor dem 1. 1. 2022: Fassung nicht modelliert. -/
  | vorDemFassungsstand
  deriving DecidableEq, Repr

/-- Der Einheitssatz am Tag der Baubewilligung in Cent je m²: 11,40 Euro ab 1. 1. 2022 (LGBl. Nr. 23/2022), 13,04 Euro ab 1. 1. 2025
(LGBl. Nr. 23/2025). Beide Verordnungen wirken zurück: LGBl. Nr. 23/2022 wurde am 4. 3. 2022 kundgemacht und gilt nach ihrem § 2 ab 1. 1. 2022, LGBl. Nr. 23/2025 am 4. 4. 2025 und ab 1. 1. 2025; ob das eine schon vorher zugestellte Bewilligung trifft, ist nicht geprüft. `none` davor. `bewilligung`: Tag der Zustellung der Baubewilligung (Lesart, siehe Annahme 6a). § 15 Abs 4 sieht eine Anpassung durch Verordnung vor: Spätere Tage rechnen mit dem
gelesenen Stand (keine spätere Verordnung gefunden). -/
def bauEinheitssatzAm (bewilligung : Grundlagen.Datum) : Option Nat :=
  if Grundlagen.Datum.lt bewilligung ⟨2022, 1, 1⟩ then none
  else if Grundlagen.Datum.lt bewilligung ⟨2025, 1, 1⟩ then some 1140
  else some 1304

/-- Die Fläche, für die abzurechnen ist, mit der Anrechnung eines Guthabens (Abs 1 Satz 3): nie unter null, keine Erstattung. -/
def mitAnrechnung (einheitssatz guthaben : Nat) (f : BauFlaechen) : BauVorschreibung :=
  .betrag (errechnet einheitssatz f - guthaben) (guthaben - errechnet einheitssatz f)

/-- Abs 2: Abgerechnet wird die neu gewonnene Fläche je Geschoßart; wächst die eine und schrumpft die andere, ist das Ergebnis offen. -/
def neugewonnen (einheitssatz guthaben : Nat) (vorher nachher : BauFlaechen) : BauVorschreibung :=
  if vorher.le nachher then mitAnrechnung einheitssatz guthaben (vorher.zuwachs nachher)
  else if nachher.le vorher then mitAnrechnung einheitssatz guthaben (vorher.zuwachs vorher)
  else .offen

/-- Die Vorschreibung der Bauabgabe. `bewilligung`: Tag der Zustellung der Baubewilligung; `guthaben`: anrechenbare, für nicht oder nur teilweise genützte
frühere Bewilligungen auf demselben Grundstück vorgeschriebene Bauabgabe (bei Teilung der Anteil; Annahme 6a) und nach § 119 Abs 8 die bisher
vorgeschriebenen Aufschließungsbeiträge, in Cent. Ein Zubau reicht nur „bis zur Verdoppelung der bisherigen Geschoßflächen“ (§ 4 Z 64); eine größere
Erweiterung ist kein Zubau, dann ist das Ergebnis offen. Für den Umbau gilt diese Grenze nicht. Alle Flächen sind **bewilligte** Bruttogeschoßflächen (2007/17/0084, X01). Ein Zubau, dessen Bestand nachher nicht
mindestens so groß ist wie vorher, ist keine Vergrößerung: `offen`. -/
def bauabgabeVorschreibung (bewilligung : Grundlagen.Datum) (v : Vorhaben) (guthaben : Nat) : BauVorschreibung :=
  match bauEinheitssatzAm bewilligung with
  | none => .vorDemFassungsstand
  | some es =>
    match v with
    | .neubau f => mitAnrechnung es guthaben f
    | .zubau vorher nachher =>
        if 2 * vorher.gesamt < nachher.gesamt then .offen
        else if vorher.le nachher then neugewonnen es guthaben vorher nachher else .offen
    | .umbau vorher nachher => neugewonnen es guthaben vorher nachher
    | .wiedererrichtung alt neu a =>
        match a with
        | .keinBeitrag => mitAnrechnung es guthaben neu
        | .verjaehrtVorNovelle1988 => mitAnrechnung es guthaben neu
        | .nurVorgeschrieben => .offen
        | .verjaehrtNachBaubewilligung => .offen
        | .entrichtet =>
            if neu.le alt then .entfaellt
            else if alt.le neu then mitAnrechnung es guthaben (alt.zuwachs neu)
            else .offen
    | .nebengebaeude => .entfaellt

/-- Kärnten und Burgenland nehmen 30 %, Tirol 20 %; ein Haushalt mit einem ORF-Beitrag von 15,30 Euro zahlt 4,60, 3,10 bzw. (Steiermark) 4,70 Euro. -/
theorem orf_haushalt :
    orfLandesabgabe .kaernten 1 = some 460 ∧ orfLandesabgabe .burgenland 1 = some 460 ∧
    orfLandesabgabe .tirol 1 = some 310 ∧ orfLandesabgabe .steiermark 1 = some 470 ∧
    orfLandesabgabe .wien 1 = none := by decide

/-- Ohne ORF-Beitrag keine Landesabgabe (eine Befreiung vom ORF-Beitrag wirkt durch): Wo ein Gesetz gefunden ist, ist der Betrag bei null Beiträgen null. -/
theorem ohne_beitrag_keine_abgabe (l : Land) : orfLandesabgabe l 0 = none ∨ orfLandesabgabe l 0 = some 0 := by
  cases l <;> simp [orfLandesabgabe, prozentAbgabe]

/-- Die Kärntner 30-%-Rechnung stimmt mit der burgenländischen überein (`BgldKFBG.Kulturfoerderungsbeitrag.abgabeMonat`). -/
theorem kaernten_wie_burgenland (b : Nat) : prozentAbgabe 30 b = BgldKFBG.Kulturfoerderungsbeitrag.abgabeMonat b := by
  rfl

/-- Steiermark: 4,70 Euro je Beitrag, also das Zehnfache bei zehn Beiträgen (Unternehmer ohne Deckelung). -/
theorem stmk_je_beitrag : orfLandesabgabe .steiermark 10 = some 4700 ∧ orfLandesabgabe .steiermark 100 = some 47000 := by decide

/-- Salzburg: Die Gesetzesbeträge (ausgewiesen). -/
theorem salzburg_rundfunk_gesetz :
    salzburgRundfunkGesetz .radio = 160 ∧ salzburgRundfunkGesetz .fernsehen = 470 ∧
    salzburgRundfunkGesetz .fernsehenErmaessigt = 330 ∧ salzburgRundfunkGesetz .kombi = 470 := by decide

/-- Wien: Bei 10.000 Euro Eintrittsentgelt (1.000.000 Cent) beträgt der Beitrag seit 1. 3. 2026 1.250 Euro, bisher 1.000 Euro, ermäßigt 600 bzw. 500 Euro. -/
theorem wien_sport_stand :
    sportBeitrag .abMaerz2026 false 1000000 0 = 125000 ∧ sportBeitrag .bisFebruar2026 false 1000000 0 = 100000 ∧
    sportBeitrag .abMaerz2026 true 1000000 0 = 60000 ∧ sportBeitrag .bisFebruar2026 true 1000000 0 = 50000 := by decide

/-- Wien: Der Bruttonutzen aus Speisen und Getränken zählt zu sieben Zehnteln: 1.000 Euro Bruttonutzen ergeben 700 Euro Grundlage. -/
theorem wien_sport_bruttonutzen : sportGrundlage 0 100000 = 70000 ∧ sportBeitrag .abMaerz2026 false 0 100000 = 8750 := by decide

/-- Wien: Die Umweltabgabe darf höchstens 120 % des Aufwands einbringen (Ertrag 1.200 Euro bei Aufwand 1.000 Euro ist zulässig, 1.201 Euro nicht). -/
theorem wien_umwelt_rahmen :
    umweltRahmenEingehalten 120000 100000 = true ∧ umweltRahmenEingehalten 120001 100000 = false := by decide

/-- Kärnten: 20 kW (200 Zehntel kW) bis 2026: nach dem Gesetz 38 Euro im Monat, nach der Verordnung LGBl. Nr. 93/2024 49,80 Euro, ab 2027 74,80 Euro; ein E-Boot mit 5 kW 1,25 (Gesetz), 1,64 (Verordnung)
    bzw. ab 2027 2,46 Euro. -/
theorem motorboot_drei_werte :
    motorboot .stichtag2026 .grundbetrag false 200 = .cent 3800 ∧ motorboot .ab2027 .grundbetrag false 200 = .cent 7480 ∧
    motorboot .stichtag2026 .geltend false 200 = .cent 4980 ∧ motorboot .ab2027 .geltend false 200 = .cent 7480 ∧
    motorboot .stichtag2026 .grundbetrag true 50 = .cent 125 ∧ motorboot .ab2027 .grundbetrag true 50 = .cent 246 ∧
    motorboot .stichtag2026 .geltend true 50 = .cent 164 := by decide

/-- Kärnten: Unter 1 kW und E-Antrieb unter 4,4 kW sind befreit (4,3 kW befreit, 4,4 kW nicht). -/
theorem motorboot_befreiung :
    motorboot .stichtag2026 .grundbetrag false 9 = .befreit ∧ motorboot .stichtag2026 .grundbetrag false 10 = .cent 190 ∧
    motorboot .stichtag2026 .grundbetrag true 43 = .befreit ∧ motorboot .stichtag2026 .grundbetrag true 44 = .cent 125 := by decide

/-- Kärnten: Die Einnahmengrenze der Gewerbsmäßigkeit (Grundbetrag) steigt am 1. 1. 2027 von 5.000 auf 7.000 Euro, der geltende Wert 2026 ist 6.540 Euro (Verordnung);
    die Grenze und 70 Betriebsstunden müssen überstiegen werden. -/
theorem motorboot_gewerbe_grenze :
    gewerbsmaessigAnzunehmen .stichtag2026 .grundbetrag true true 5000 71 = false ∧ gewerbsmaessigAnzunehmen .stichtag2026 .grundbetrag true true 5001 71 = true ∧
    gewerbsmaessigAnzunehmen .stichtag2026 .geltend true true 6540 71 = false ∧ gewerbsmaessigAnzunehmen .stichtag2026 .geltend true true 6541 71 = true ∧
    gewerbsmaessigAnzunehmen .ab2027 .grundbetrag true true 5001 71 = false ∧ gewerbsmaessigAnzunehmen .ab2027 .grundbetrag true true 7000 71 = false ∧
    gewerbsmaessigAnzunehmen .ab2027 .grundbetrag true true 7001 71 = true ∧ gewerbsmaessigAnzunehmen .ab2027 .geltend true true 7001 70 = false ∧
    gewerbsmaessigAnzunehmen .ab2027 .grundbetrag false true 9000 100 = false := by decide

/-- Niederösterreich: bis 3.500 Liter 15,00 Euro, 3.501 Liter 19,40 Euro (eine angefangene weitere 1.000), 4.500 Liter 19,40 Euro, 4.501 Liter 23,80 Euro; ab 2027 16,90 Euro und 5,00 Euro. -/
theorem noe_seuche_stufen :
    seuche .stichtag2026 .geltend 3500 = 1500 ∧ seuche .stichtag2026 .geltend 3501 = 1940 ∧
    seuche .stichtag2026 .geltend 4500 = 1940 ∧ seuche .stichtag2026 .geltend 4501 = 2380 ∧
    seuche .ab2027 .geltend 3500 = 1690 ∧ seuche .ab2027 .geltend 3501 = 2190 ∧ seuche .stichtag2026 .geltend 0 = 0 := by decide

/-- Niederösterreich: Der Grundbetrag des Gesetzes gilt bis Ende 2026 auch als geltender Wert, ab 2027 liegt der geltende Wert darüber. -/
theorem noe_seuche_geltend_ab_2027 :
    seuche .stichtag2026 .grundbetrag 5000 = seuche .stichtag2026 .geltend 5000 ∧
    seuche .ab2027 .grundbetrag 5000 < seuche .ab2027 .geltend 5000 := by decide

/-- Steiermark Kurabgabe: Kinder bis 14 Jahre und Personen mit Hauptwohnsitz im Kurort zahlen nichts; ein Satz über 1 Euro ist unzulässig. -/
theorem kurabgabe_befreiung :
    kurabgabe 80 7 14 false = some 0 ∧ kurabgabe 80 7 15 false = some 560 ∧ kurabgabe 80 7 40 true = some 0 ∧
    kurabgabe 101 1 40 false = none ∧ kurabgabe 100 1 40 false = some 100 := by decide

/-- Steiermark Bauabgabe: Einheitssatz 11,40 Euro (Gesetz), 13,04 Euro (Verordnung); Erdgeschoss 100 m² und Obergeschoss 100 m² zählen als 150 m²:
    1.710 Euro bzw. 1.956 Euro. -/
theorem stmk_bau_einheitssatz :
    bauabgabe .grundbetrag 100 100 = 171000 ∧ bauabgabe .geltend 100 100 = 195600 ∧
    bauabgabe .geltend 100 0 = 130400 := by decide

/-- Ausgewiesen (Definitionssatz): Der Einheitssatz der Verordnung liegt über dem Grundbetrag des Gesetzes. -/
theorem bau_einheitssatz_ausgewiesen : bauEinheitssatz .grundbetrag < bauEinheitssatz .geltend := by decide

end AustrianLawLean.LandesAbg.Sonderabgaben
