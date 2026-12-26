# Welches Gericht ist zuständig?

Welches Gericht entscheidet, hängt davon ab, worum es geht, wie viel Geld im Spiel ist und wo. Die Tabellen zeigen es nach Anliegen. Sie stehen auch als
[Modell](AustrianLawLean/Gerichte/Uebersicht.lean) zum Nachprüfen.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 26. Dezember 2026. Verbindlich ist nur der kundgemachte Text. Im Zweifel fragen Sie beim Gericht nach.
</div>

## Streit unter Privaten, Familie und Nachlass

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Geld oder anderes, Wert bis 15 000 Euro | Bezirksgericht (bei Klagen gegen Firmen in Wien: siehe unten) | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean) |
| Geld oder anderes, Wert über 15 000 Euro | Landesgericht (bei Klagen gegen Firmen aus Geschäften in Wien: Handelsgericht) | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Oberlandesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean) |
| Miete: Streit und Kündigung, egal wie hoch der Betrag | Bezirksgericht | bei Streit zwischen Vermieter und Mieter: wo die Wohnung liegt | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 83 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020865/NOR12020865.html) · [Modell](AustrianLawLean/JN/AusschliesslicherGerichtsstand.lean) |
| Wohnungseigentum: etwa Beschlüsse, Abrechnung, Nutzwerte | Bezirksgericht | wo das Haus liegt; bei Nutzwerten in manchen Gemeinden zuerst die Gemeinde | Landesgericht | [§ 52 WEG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40240622/NOR40240622.html) · [Modell](AustrianLawLean/WEG/VerfahrenGebuehren.lean) |
| Nachbarn: Grenze oder Störung im Besitz, egal wie hoch der Betrag | Bezirksgericht | wo das Grundstück liegt | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 81 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020863/NOR12020863.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean) |
| Scheidung, auch Streit zwischen Eheleuten | Bezirksgericht | Scheidung: letzter gemeinsamer gewöhnlicher Aufenthalt, wenn eine oder einer noch dort lebt; sonst meist bei der beklagten Person | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 76 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112805/NOR40112805.html) · [Modell](AustrianLawLean/JN/Ehegerichtsstand.lean) |
| Obsorge und Kontakt zum Kind | Bezirksgericht | wo das Kind gewöhnlich lebt | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 109 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192657/NOR40192657.html) · [Modell](AustrianLawLean/JN/Pflegschaftszustaendigkeit.lean) |
| Erwachsenenvertretung | Bezirksgericht | wo die betroffene Person gewöhnlich lebt | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 109 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192657/NOR40192657.html) · [Modell](AustrianLawLean/JN/Pflegschaftszustaendigkeit.lean) |
| Unterhalt | Bezirksgericht | für ein minderjähriges Kind: beim Gericht, das sich auch um das Kind kümmert, meist an dessen Wohnort; zwischen Eheleuten während eines Scheidungsverfahrens (bis zum Schluss der Verhandlung): beim Scheidungsgericht | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 114 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40046895/NOR40046895.html), [§ 76a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112806/NOR40112806.html) · [Modell](AustrianLawLean/JN/Familienzustaendigkeit.lean), [Modell](AustrianLawLean/JN/Ehegerichtsstand.lean) |
| Verlassenschaft | Bezirksgericht | wo die verstorbene Person ihren allgemeinen Gerichtsstand hatte, meist der Wohnsitz | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 105 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173204/NOR40173204.html) · [Modell](AustrianLawLean/JN/Verlassenschaftszustaendigkeit.lean) |

„Nächste Instanz“ ist das Gericht, das über Ihr Rechtsmittel gegen die Entscheidung entscheidet. Bis zum Obersten Gerichtshof geht es nur in bestimmten Fällen.

* **Wo klagen?** Grundsätzlich dort, wo die andere Seite ist. Wer einen Verbraucher klagt, kann sich auf einen vereinbarten Gerichtsstand oder den Erfüllungsort nur dort berufen, wo der Verbraucher wohnt, sich aufhält oder arbeitet, außer der Streit war schon entstanden ([§ 14 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039869/NOR12039869.html), [Modell](AustrianLawLean/KSchG/Gerichtsstand.lean)).
* **Miete:** Manche Fragen, etwa zur Höhe der Miete, müssen Sie in manchen Gemeinden zuerst bei der Schlichtungsstelle vorbringen ([§ 39 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40047046/NOR40047046.html)).
* **Licht und Luft durch Nachbars Bäume:** Vor der Klage muss zuerst eine Einigung versucht werden, etwa bei einer Schlichtungsstelle ([§ 364 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40045307/NOR40045307.html), [Modell](AustrianLawLean/ABGB/NovellenartikelUebergang.lean)).
* **Wert:** Genau 15 000 Euro gehören noch zum Bezirksgericht; erst mehr führt zum Landesgericht. Zinsen und Kosten zählen nicht mit.

## Arbeit, Firmen, Register und Schulden

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Arbeitsrecht (nicht für Beamtinnen und Beamte) | Landesgericht, in Wien Arbeits- und Sozialgericht | wer klagt, wählt unter anderem: Wohnort der Arbeitnehmerin oder des Arbeitnehmers, Firmensitz, Arbeitsort, Zahlungsort oder allgemeiner Gerichtsstand der beklagten Seite | Oberlandesgericht | [§ 3 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014409/NOR12014409.html), [§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40214642/NOR40214642.html) · [Modell](AustrianLawLean/DHG/Arbeitsgericht.lean), [Modell](AustrianLawLean/ASGG/Zustaendigkeit.lean) |
| Pension, Pflegegeld, Leistungen der Kranken- oder Unfallversicherung | Landesgericht, in Wien Arbeits- und Sozialgericht | nur dort, wo die versicherte Person wohnt oder sich gewöhnlich aufhält; ohne Wohnsitz im Inland gelten eigene Regeln | Oberlandesgericht | [§ 3 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014409/NOR12014409.html), [§ 7](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40119934/NOR40119934.html), [§ 65](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40257215/NOR40257215.html) · [Modell](AustrianLawLean/ASGG/Zustaendigkeit.lean) |
| Klage gegen eine Firma aus einem Geschäft für ihr Unternehmen, bis 15 000 Euro | Bezirksgericht, in Wien Bezirksgericht für Handelssachen | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Landesgericht, in Wien Handelsgericht | [§ 51 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165312/NOR40165312.html), [§ 52 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165313/NOR40165313.html) · [Modell](AustrianLawLean/JN/Handelssachen.lean) |
| Klage gegen eine Firma aus einem Geschäft für ihr Unternehmen, über 15 000 Euro | Landesgericht, in Wien Handelsgericht | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Oberlandesgericht | [§ 51 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165312/NOR40165312.html), [§ 52 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165313/NOR40165313.html) · [Modell](AustrianLawLean/JN/Handelssachen.lean) |
| Grundbuch | Bezirksgericht | wo das Grundstück liegt | Landesgericht | [§ 118 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40243726/NOR40243726.html) · [Modell](AustrianLawLean/JN/RealUndGrundbuchsgericht.lean) |
| Firmenbuch | Landesgericht, in Wien Handelsgericht | wo die Firma ihren Sitz hat | Oberlandesgericht | [§ 120 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105036/NOR40105036.html) · [Modell](AustrianLawLean/JN/Firmenbuchgericht.lean) |
| Privatkonkurs (ohne Unternehmen) | Bezirksgericht | wo Sie sich gewöhnlich aufhalten | Landesgericht | [§ 63 IO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40236927/NOR40236927.html), [§ 182](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193997/NOR40193997.html) · [Modell](AustrianLawLean/IO/Insolvenzgericht.lean) |
| Insolvenz einer Firma oder eines Unternehmers | Landesgericht, in Wien Handelsgericht | wo das Unternehmen betrieben wird | Oberlandesgericht | [§ 63 IO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40236927/NOR40236927.html), [§ 181](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193996/NOR40193996.html) · [Modell](AustrianLawLean/IO/Insolvenzgericht.lean) |
| Pfändung von beweglichem Vermögen wegen Geld | Bezirksgericht | wo die Schuldnerin oder der Schuldner den allgemeinen Gerichtsstand hat, sonst wo das Vermögen ist | Landesgericht | [§ 3 EO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233490/NOR40233490.html), [§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233491/NOR40233491.html) · [Modell](AustrianLawLean/EO/Zustaendigkeit3.lean) |

Bei Arbeitslosengeld und anderen Leistungen, die nicht in der Zeile stehen, gilt diese Regel nicht.

## Strafsachen

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Straftat: nur Geldstrafe oder höchstens 1 Jahr Haft möglich (nicht etwa Nötigung, gefährliche Drohung, Stalking) | Bezirksgericht | Tatort, sonst Erfolgsort, sonst Wohnort, sonst wo die Person angetroffen wurde, sonst Sitz der Staatsanwaltschaft | Landesgericht | [§ 30 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40256408/NOR40256408.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/OertlicheZustaendigkeit.lean) |
| Straftat: mehr als 1 Jahr bis 5 Jahre möglich, oder ein Vergehen wie Nötigung, gefährliche Drohung, Stalking | Landesgericht (Einzelrichterin oder Einzelrichter) | Tatort, sonst Erfolgsort, sonst Wohnort, sonst wo die Person angetroffen wurde, sonst Sitz der Staatsanwaltschaft | Oberlandesgericht | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/OertlicheZustaendigkeit.lean) |
| Straftat: mehr als 5 Jahre möglich, oder etwa Amtsmissbrauch oder Untreue mit über 100 000 Euro Schaden | Landesgericht als Schöffengericht | Tatort, sonst Erfolgsort, sonst Wohnort, sonst wo die Person angetroffen wurde, sonst Sitz der Staatsanwaltschaft | Oberlandesgericht (Strafe), Oberster Gerichtshof (Nichtigkeit) | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/Rechtsmittelgerichte.lean) |
| Straftat: lebenslang möglich, oder Mindeststrafe über 5 und Höchststrafe über 10 Jahre; dazu einige Staatsschutzdelikte | Landesgericht als Geschworenengericht | Tatort, sonst Erfolgsort, sonst Wohnort, sonst wo die Person angetroffen wurde, sonst Sitz der Staatsanwaltschaft | Oberlandesgericht (Strafe), Oberster Gerichtshof (Nichtigkeit) | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/Rechtsmittelgerichte.lean) |
| Jugendliche (14 bis 17) | Gericht wie oben, mit Abweichungen | gewöhnlicher Aufenthalt bei Verfahrensbeginn | wie oben | [§ 29 JGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40093026/NOR40093026.html), [§ 27](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177401/NOR40177401.html) · [Modell](AustrianLawLean/JGG/Zustaendigkeit.lean) |

Es kommt auf die Strafe an, die das Gesetz für die Tat androht, nicht auf die Strafe, die am Ende verhängt wird. Junge Täter (16 bis unter 21) kommen bei Taten, auf die sonst auch lebenslang steht, vor die Geschworenen.

## Behörden

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Verkehrsstrafe (Straferkenntnis), auch von der Polizei | Landesverwaltungsgericht | steht in der Rechtsmittelbelehrung | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [Art 11](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40261486/NOR40261486.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean), [Modell](AustrianLawLean/BVG/VerwaltungsgerichteRechtsschutz.lean) |
| Bescheid der Gemeinde oder der Bezirkshauptmannschaft | Landesverwaltungsgericht; in Gemeindesachen erst nach der Berufung in der Gemeinde, wenn es sie gibt | steht in der Rechtsmittelbelehrung | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [Art 118](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40211953/NOR40211953.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean), [Modell](AustrianLawLean/BVG/Gemeinde.lean) |
| Bescheid einer Bundesbehörde, die selbst entscheidet (etwa Asyl) | Bundesverwaltungsgericht | steht in der Rechtsmittelbelehrung | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [§ 7 BFA-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278179/NOR40278179.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean) |
| Steuerbescheid des Finanzamts | Bundesfinanzgericht (Gemeinde- und Landesabgaben: Landesverwaltungsgericht) | steht in der Rechtsmittelbelehrung | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean) |
| Ein Verwaltungsgericht hat ein Grundrecht verletzt | Verfassungsgerichtshof | ein Gericht für ganz Österreich | keine | [Art 144 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40139706/NOR40139706.html) · [Modell](AustrianLawLean/BVG/Beschwerde.lean) |

* **Strafverfügung:** Gegen eine Strafverfügung erheben Sie zuerst binnen zwei Wochen Einspruch bei der Behörde ([§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html)).
* **Ausnahmen:** Ein Gesetz kann ein anderes Verwaltungsgericht bestimmen ([Art 131 Abs 4 und 5 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html)).
* **Revision:** Zum Verwaltungsgerichtshof geht es nur bei einer Rechtsfrage von grundsätzlicher Bedeutung ([Art 133 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40201324/NOR40201324.html), [Modell](AustrianLawLean/BVG/VerwaltungsgerichteRechtsschutz.lean)).
* **Kleine Verwaltungsstrafen:** War höchstens eine Geldstrafe von 750 Euro und keine Haft möglich und wurden höchstens 400 Euro verhängt, ist die Revision wegen Verletzung Ihrer Rechte ausgeschlossen ([§ 25a VwGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254651/NOR40254651.html), [Modell](AustrianLawLean/VwGG/AllgemeineBestimmungen.lean)).

## Zu welchem Gericht muss ich?

Der Baum führt zur ersten Instanz; Strafsachen, Register und Insolvenz sind nicht dabei.

<!-- SVG:gericht-welches|Entscheidungsbaum zur ersten Instanz: Arbeit oder Sozialversicherung, Bescheid einer Behörde, Familie oder Nachlass, Miete, Streitwert über 15 000 Euro -->

## So sind die Gerichte aufgebaut

* **Bezirksgericht:** die erste Instanz für kleinere Streitwerte, Miete, Familie und kleinere Straftaten.
* **Landesgericht:** erste Instanz für größere Sachen und Rechtsmittelinstanz über dem Bezirksgericht.
* **Oberlandesgericht:** Rechtsmittelinstanz über dem Landesgericht; es gibt vier.
* **Oberster Gerichtshof:** oberste Instanz in Zivil- und Strafsachen ([Art 92 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40094813/NOR40094813.html)).
* **Verwaltungsgerichte:** eines je Land sowie das Bundesverwaltungsgericht und das Bundesfinanzgericht ([Art 129 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40197299/NOR40197299.html)).
* **Verwaltungsgerichtshof:** Revision gegen Erkenntnisse der Verwaltungsgerichte ([Art 133 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40201324/NOR40201324.html)).
* **Verfassungsgerichtshof:** etwa Beschwerden wegen Grundrechten ([Art 144 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40139706/NOR40139706.html)).

## Alle Gerichte nach Ländern

Jeder Name führt zur Vorschrift, die das Gericht und seinen Bereich festlegt; welche Gemeinde zu welchem Bezirksgericht gehört, steht dort. Bezirksgerichte zählen wir 113. Suchen Sie nach Ihrer Adresse in der [Gerichtssuche der Justiz](https://www.justiz.gv.at).

### Burgenland

* **Oberlandesgericht:** [Oberlandesgericht Wien](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (1):** [Landesgericht Eisenstadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (6):** [Eisenstadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Güssing](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Mattersburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Neusiedl am See](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Oberpullendorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Oberwart](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Burgenland](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Kärnten

* **Oberlandesgericht:** [Oberlandesgericht Graz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (1):** [Landesgericht Klagenfurt](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (11):** [Bleiburg](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P3/NOR12007438), [Eisenkappel](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P6/NOR12007441), [Feldkirchen](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P7/NOR12007442), [Ferlach](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P8/NOR12007443), [Hermagor](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P12/NOR12007447), [Klagenfurt](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P13/NOR12007448), [Sankt Veit an der Glan](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P20/NOR12007455), [Spittal an der Drau](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P21/NOR12007456), [Villach](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P22/NOR12007457), [Völkermarkt](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P23/NOR12007458), [Wolfsberg](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P25/NOR12007460)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Kärnten](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

**Ab 1. Jänner 2027** gibt es in Kärnten nur noch 8 Bezirksgerichte: [Feldkirchen](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Klagenfurt-Ferlach](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Hermagor](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Sankt Veit an der Glan](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Spittal an der Drau](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Villach](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Völkermarkt-Bleiburg](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Wolfsberg](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310). Bleiburg und Eisenkappel kommen zu Völkermarkt-Bleiburg, Ferlach zu Klagenfurt-Ferlach.

### Niederösterreich

* **Oberlandesgericht:** [Oberlandesgericht Wien](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (4):** [Landesgericht Korneuburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht Krems an der Donau](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht St. Pölten](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht Wiener Neustadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (26):** [Amstetten](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Baden](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Bruck an der Leitha](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Gänserndorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Gmünd in Niederösterreich](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Haag](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Hollabrunn](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Horn](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Klosterneuburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Korneuburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Krems an der Donau](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Lilienfeld](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Melk](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Mistelbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Mödling](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Neulengbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Neunkirchen](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Purkersdorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Scheibbs](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Schwechat](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [St. Pölten](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Tulln](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Waidhofen an der Thaya](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Waidhofen an der Ybbs](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Wiener Neustadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Zwettl](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Niederösterreich](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Oberösterreich

* **Oberlandesgericht:** [Oberlandesgericht Linz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (4):** [Landesgericht Linz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht Ried im Innkreis](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht Steyr](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht Wels](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (18):** [Bad Ischl](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Braunau am Inn](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Eferding](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Freistadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Gmunden](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Grieskirchen](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Kirchdorf an der Krems](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Linz](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Mattighofen](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Perg](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Ried im Innkreis](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Rohrbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Schärding](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Steyr](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Traun](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Urfahr](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Vöcklabruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Wels](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Oberösterreich](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Salzburg

* **Oberlandesgericht:** [Oberlandesgericht Linz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (1):** [Landesgericht Salzburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (6):** [Hallein](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Salzburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Sankt Johann im Pongau](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Seekirchen am Wallersee](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Tamsweg](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Zell am See](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Salzburg](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Steiermark

* **Oberlandesgericht:** [Oberlandesgericht Graz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (3):** [Landesgericht für Strafsachen Graz](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht für Zivilrechtssachen Graz](https://www.ris.bka.gv.at/eli/rgbl/1895/111/P118/NOR40243726), [Landesgericht Leoben](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (15):** [Bruck an der Mur](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Deutschlandsberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Feldbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Fürstenfeld](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Graz-Ost](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Graz-West](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Judenburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Leibnitz](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Leoben](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Liezen](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Murau](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Mürzzuschlag](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Schladming](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Voitsberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Weiz](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Steiermark](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Tirol

* **Oberlandesgericht:** [Oberlandesgericht Innsbruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (1):** [Landesgericht Innsbruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (13):** [Hall in Tirol](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Imst](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Innsbruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Kitzbühel](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Kufstein](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Landeck](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Lienz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Rattenberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Reutte](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Schwaz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Silz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Telfs](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Zell am Ziller](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Tirol](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Vorarlberg

* **Oberlandesgericht:** [Oberlandesgericht Innsbruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (1):** [Landesgericht Feldkirch](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Bezirksgerichte (5):** [Bezau](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P1/NOR12007232), [Bludenz](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P2/NOR40188446), [Bregenz](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P3/NOR12007234), [Dornbirn](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P4/NOR12007235), [Feldkirch](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P5/NOR12007236)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Vorarlberg](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Wien

* **Oberlandesgericht:** [Oberlandesgericht Wien](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992)
* **Landesgerichte (4):** [Landesgericht für Strafsachen Wien](https://www.ris.bka.gv.at/eli/bgbl/ii/2013/124/ANL1/NOR40210992), [Landesgericht für Zivilrechtssachen Wien](https://ris.bka.gv.at/eli/bgbl/1985/104/P2/NOR12014408), [Handelsgericht Wien](https://www.ris.bka.gv.at/eli/rgbl/1895/111/P53/NOR40152817), [Arbeits- und Sozialgericht Wien](https://ris.bka.gv.at/eli/bgbl/1985/104/P2/NOR12014408)
* **Bezirksgerichte (13):** [Innere Stadt Wien](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (1., 3. bis 6. und 11. Bezirk), [Josefstadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (7. bis 9. Bezirk), [Favoriten](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (10. Bezirk), [Meidling](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (12. Bezirk), [Hietzing](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (13. Bezirk), [Fünfhaus](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (14. und 15. Bezirk), [Hernals](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (16. und 17. Bezirk), [Döbling](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (18. und 19. Bezirk), [Leopoldstadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (2. und 20. Bezirk), [Floridsdorf](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (21. Bezirk), [Donaustadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (22. Bezirk), [Liesing](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (23. Bezirk), [für Handelssachen Wien](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P3/NOR12011386)
* **Verwaltungsgericht:** [Verwaltungsgericht Wien](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

**Für ganz Österreich:** [Bundesverwaltungsgericht](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299), [Bundesfinanzgericht](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299).

## Mehr dazu

* [Fragen: Welches Gericht?](AustrianLawLean/Fragen/Gerichte.lean)
* [Fragen zum Gerichtsstand](AustrianLawLean/Fragen/Gerichtsstand.lean)
* [Fragen zum Firmenbuchgericht](AustrianLawLean/Fragen/FirmenbuchGericht.lean)
