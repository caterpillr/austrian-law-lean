# Welches Gericht ist zuständig?

Welches Gericht entscheidet, hängt davon ab, worum es geht, wie viel Geld im Spiel ist und wo. Die Tabellen zeigen es nach Anliegen. Sie stehen auch als
[Modell](AustrianLawLean/Gerichte/Uebersicht.lean) zum Nachprüfen.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 26. Dezember 2026. Verbindlich ist nur der kundgemachte Text. Im Zweifel fragen Sie beim Gericht nach.
</div>

## Achtung, Fristen

Verpassen Sie eine Frist, ist Ihr Recht meist verloren. Die Frist beginnt in der Regel mit der Zustellung; lesen Sie die Rechtsmittelbelehrung.

* **3 Tage:** Berufung oder Nichtigkeitsbeschwerde gegen ein Strafurteil anmelden ([§ 284](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267192/NOR40267192.html), [§ 466 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267205/NOR40267205.html)).
* **2 Wochen:** Einspruch gegen eine Strafverfügung ([§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html)); Kündigung anfechten, mit Betriebsrat kann die Frist später beginnen ([§ 105 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245727/NOR40245727.html)).
* **30 Tage:** Besitzstörungsklage, ab dem Tag, an dem Sie von der Störung erfahren ([§ 454 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020595/NOR12020595.html)).
* **4 Wochen:** Einspruch gegen einen Zahlungsbefehl ([§ 248 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030230/NOR40030230.html)); Beschwerde gegen einen Bescheid ([§ 7 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235305/NOR40235305.html)); Klage gegen den Bescheid der Sozialversicherung ([§ 67 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40150743/NOR40150743.html), [Modell](AustrianLawLean/ASGG/Sozialklage67.lean)).
* **1 Monat:** Beschwerde gegen einen Abgabenbescheid ([§ 245 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145084/NOR40145084.html), [ab 2027](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274688/NOR40274688.html)).
* **3 Monate:** Klage gegen den Bescheid über Pension oder Pflegegeld ([§ 67 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40150743/NOR40150743.html), [Modell](AustrianLawLean/ASGG/Sozialklage67.lean)).
* **10 Tage oder 2 Wochen:** manche Bescheide in Asylsachen ([§ 16 BFA-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278188/NOR40278188.html)).

**Antrag bei der Sozialversicherung abgelehnt oder nicht erledigt?** Verlangen Sie zuerst einen Bescheid. Ohne Bescheid können Sie nach sechs
Monaten klagen, bei Leistungen der Krankenversicherung nach drei. Beim Krankengeld und anderen Leistungen, für die es nur auf Verlangen einen
Bescheid gibt, zählt die Zeit ab diesem Verlangen ([§ 67 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40150743/NOR40150743.html),
[§ 367 ASVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40190825/NOR40190825.html)). Beim Kinderbetreuungsgeld muss zudem alles Nötige geklärt sein ([§ 27 KBGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40182295/NOR40182295.html)):

<!-- SVG:sozialklage|Entscheidungsbaum: anderer Weg, Bescheid oder Säumnis, Rehabilitationsgeld, Pension oder Pflegegeld, Rückforderung, Kinderbetreuungsgeld, Krankenversicherung; drei Monate, vier Wochen oder Säumnisklage -->

## Streit unter Privaten, Familie und Nachlass

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Geld oder anderes, Wert bis 15 000 Euro | Bezirksgericht (bei Klagen gegen eingetragene Firmen in Wien: siehe unten) | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean) |
| Geld oder anderes, Wert über 15 000 Euro (Anwalt nötig) | Landesgericht (bei Klagen gegen eingetragene Firmen in Wien: Handelsgericht) | wo die beklagte Person wohnt oder sich gewöhnlich aufhält ([§ 66 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020845/NOR12020845.html)); manchmal auch oder nur anderswo | Oberlandesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean) |
| Nur Geld bis 75 000 Euro (Mahnklage): zuerst ein Zahlungsbefehl | Bezirksgericht bis 15 000 Euro, darüber Landesgericht | wie bei Geld oben | Landesgericht, beim höheren Betrag Oberlandesgericht | [§ 244 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40106062/NOR40106062.html), [§ 248](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030230/NOR40030230.html) · [Modell](AustrianLawLean/ZPO/Zahlungsbefehl244.lean) |
| Miete: Streit und Kündigung, egal wie hoch der Betrag | Bezirksgericht | bei Streit zwischen Vermieter und Mieter: wo die Wohnung liegt | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 83 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020865/NOR12020865.html) · [Modell](AustrianLawLean/JN/AusschliesslicherGerichtsstand.lean) |
| Wohnungseigentum: Beschlüsse, Verwalter, Nutzwerte, Abrechnung | Bezirksgericht | wo das Haus liegt; bei Nutzwerten in manchen Gemeinden zuerst die Gemeinde | Landesgericht | [§ 52 WEG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40240622/NOR40240622.html) · [Modell](AustrianLawLean/WEG/VerfahrenGebuehren.lean) |
| Nachbarn: Grenzstreit, oder Besitzstörung (nur binnen 30 Tagen) | Bezirksgericht | wo das Grundstück liegt | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 81 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020863/NOR12020863.html), [§ 454 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020595/NOR12020595.html) · [Modell](AustrianLawLean/JN/Zustaendigkeit.lean), [Modell](AustrianLawLean/ZPO/Besitzstoerung454.lean) |
| Scheidung oder Auflösung der eingetragenen Partnerschaft; Streit aus der Ehe oder Partnerschaft selbst (nicht: Darlehen, Teilung) | Bezirksgericht | letzter gemeinsamer Aufenthalt, wenn noch jemand dort lebt; sonst meist bei der beklagten Person | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 76 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112805/NOR40112805.html) · [Modell](AustrianLawLean/JN/Ehegerichtsstand.lean) |
| Schutz vor Gewalt: Wegweisung aus der Wohnung, Annäherungsverbot | Bezirksgericht | wo Sie wohnen; läuft schon ein Verfahren (etwa die Scheidung), bei dessen Gericht | Landesgericht | [§ 382b EO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233896/NOR40233896.html), [§ 382c](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233899/NOR40233899.html), [§ 387](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233907/NOR40233907.html) · [Modell](AustrianLawLean/EO/Verfuegungsgericht387.lean) |
| Obsorge und Kontakt zum Kind | Bezirksgericht | wo das Kind gewöhnlich lebt | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 109 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192657/NOR40192657.html) · [Modell](AustrianLawLean/JN/Pflegschaftszustaendigkeit.lean) |
| Erwachsenenvertretung | Bezirksgericht | wo die betroffene Person gewöhnlich lebt | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 109 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192657/NOR40192657.html) · [Modell](AustrianLawLean/JN/Pflegschaftszustaendigkeit.lean) |
| Unterhalt für Kinder, auch erwachsene, und für Eltern | Bezirksgericht | minderjähriges Kind: an dessen Wohnort; sonst wo die Person wohnt, die Unterhalt verlangt | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 114 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40046895/NOR40046895.html) · [Modell](AustrianLawLean/JN/Familienzustaendigkeit.lean) |
| Unterhalt zwischen Ehe- oder eingetragenen Partnern | Bezirksgericht | läuft die Scheidung, bei diesem Gericht; sonst wo die beklagte Person wohnt | Landesgericht | [§ 49 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40229287/NOR40229287.html), [§ 76a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40112806/NOR40112806.html) · [Modell](AustrianLawLean/JN/Ehegerichtsstand.lean) |
| Verlassenschaftsverfahren (nicht: Klage auf den Pflichtteil) | Bezirksgericht | wo die verstorbene Person gewohnt hat | Landesgericht | [§ 104a JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020894/NOR12020894.html), [§ 105 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173204/NOR40173204.html) · [Modell](AustrianLawLean/JN/Verlassenschaftszustaendigkeit.lean) |
| Unterbringung in einer psychiatrischen Abteilung | Bezirksgericht | wo die Abteilung liegt | Landesgericht | [§ 12 UbG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245850/NOR40245850.html) · [Modell](AustrianLawLean/UbG/Fristen.lean) |

„Nächste Instanz“ ist das Gericht, das über Ihr Rechtsmittel gegen die Entscheidung entscheidet. Bis zum Obersten Gerichtshof geht es nur in bestimmten Fällen.

* **Wo klagen?** Grundsätzlich dort, wo die andere Seite ist. Wer einen Verbraucher klagt, kann sich auf einen vereinbarten Gerichtsstand oder den Erfüllungsort nur dort berufen, wo der Verbraucher wohnt, sich aufhält oder arbeitet, außer der Streit war schon entstanden ([§ 14 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039869/NOR12039869.html), [Modell](AustrianLawLean/KSchG/Gerichtsstand.lean)).
* **Geldforderungen im Wohnungseigentum** (Beiträge, Betriebskosten, Gewährleistung) und Klagen auf den Pflichtteil richten sich nach dem Betrag.
* **Miete:** Manche Fragen, etwa zur Höhe der Miete, müssen Sie in manchen Gemeinden zuerst bei der Schlichtungsstelle vorbringen ([§ 39 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40047046/NOR40047046.html)).
* **Licht und Luft durch Nachbars Bäume:** Vor der Klage müssen Sie eine Einigung versuchen: Schlichtungsstelle, Antrag beim Bezirksgericht (§ 433 Abs 1 ZPO) oder Mediation, wenn der Eigentümer der Bäume einverstanden ist. Klagen dürfen Sie erst, wenn binnen drei Monaten keine Einigung zustande kommt ([Art III BGBl I 2003/91](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40045310/NOR40045310.html), [§ 364 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40045307/NOR40045307.html), [Modell](AustrianLawLean/ABGB/NovellenartikelUebergang.lean)).
* **Amtshaftung:** Fordern Sie zuerst den Rechtsträger (etwa Bund oder Land) schriftlich auf, sich binnen drei Monaten zu erklären ([§ 8 AHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40270761/NOR40270761.html)).
* **Wert:** Genau 15 000 Euro gehören noch zum Bezirksgericht; erst mehr führt zum Landesgericht. Zinsen und Kosten zählen nicht mit.

## Arbeit, Firmen, Register und Schulden

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Streit aus der Arbeit (nicht für Beamtinnen und Beamte); Kündigung anfechten: meist binnen 2 Wochen | Landesgericht, in Wien Arbeits- und Sozialgericht | wer gegen den Arbeitgeber klagt, wählt etwa Wohnort, Arbeitsort, Zahlungsort oder Firmensitz | Oberlandesgericht | [§ 3 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014409/NOR12014409.html), [§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40214642/NOR40214642.html), [§ 105 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245727/NOR40245727.html) · [Modell](AustrianLawLean/DHG/Arbeitsgericht.lean), [Modell](AustrianLawLean/ASGG/Zustaendigkeit.lean) |
| Gesetzliche Pension, Pflegegeld, Kranken- und Unfallversicherung, Kinderbetreuungsgeld, Familienzeitbonus, Insolvenz-Entgelt. Frist ab Bescheid: 4 Wochen, bei Pension und Pflegegeld 3 Monate | Landesgericht, in Wien Arbeits- und Sozialgericht | wo Sie wohnen (Insolvenz-Entgelt: beim Insolvenzgericht); ohne Wohnsitz im Inland je nach Land, aus Deutschland (nicht beim Insolvenz-Entgelt) Innsbruck, nach Wahl auch Feldkirch, Linz oder Salzburg | Oberlandesgericht | [§ 65 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40257215/NOR40257215.html), [§ 7](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40119934/NOR40119934.html) ([ab 2027](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279872/NOR40279872.html)), [§ 67](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40150743/NOR40150743.html) · [Modell](AustrianLawLean/ASGG/Zustaendigkeit.lean), [Modell](AustrianLawLean/ASGG/Wohnsitzausland7.lean) |
| Klage gegen eine im Firmenbuch eingetragene Firma aus einem Geschäft für ihr Unternehmen | bis 15 000 Euro Bezirksgericht, in Wien Bezirksgericht für Handelssachen; darüber Landesgericht, in Wien Handelsgericht | wie bei Geld oben | Landesgericht, in Wien Handelsgericht; über 15 000 Euro Oberlandesgericht | [§ 51 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165312/NOR40165312.html), [§ 52 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40165313/NOR40165313.html) · [Modell](AustrianLawLean/JN/Handelssachen.lean) |
| Grundbuch | Bezirksgericht | wo das Grundstück liegt | Landesgericht | [§ 118 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40243726/NOR40243726.html) · [Modell](AustrianLawLean/JN/RealUndGrundbuchsgericht.lean) |
| Firmenbuch | Landesgericht, in Wien Handelsgericht | wo die Firma ihren Sitz hat | Oberlandesgericht | [§ 120 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105036/NOR40105036.html) · [Modell](AustrianLawLean/JN/Firmenbuchgericht.lean) |
| Privatkonkurs (ohne Unternehmen) | Bezirksgericht | wo Sie sich gewöhnlich aufhalten | Landesgericht | [§ 63 IO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40236927/NOR40236927.html), [§ 182](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193997/NOR40193997.html) · [Modell](AustrianLawLean/IO/Insolvenzgericht.lean) |
| Insolvenz einer Firma oder eines Unternehmers | Landesgericht, in Wien Handelsgericht | wo das Unternehmen betrieben wird | Oberlandesgericht | [§ 63 IO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40236927/NOR40236927.html), [§ 181](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40193996/NOR40193996.html) · [Modell](AustrianLawLean/IO/Insolvenzgericht.lean) |
| Pfändung von beweglichem Vermögen wegen Geld | Bezirksgericht | wo die Schuldnerin oder der Schuldner wohnt oder den Sitz hat, sonst wo das Vermögen ist | Landesgericht | [§ 3 EO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233490/NOR40233490.html), [§ 4](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40233491/NOR40233491.html) · [Modell](AustrianLawLean/EO/Zustaendigkeit3.lean) |

Arbeitslosengeld ist keine solche Sache: Es steht unten bei den Behörden.

## Strafsachen

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Straftat: nur Geldstrafe oder höchstens 1 Jahr Haft möglich (nicht etwa Nötigung, gefährliche Drohung, Stalking) | Bezirksgericht | wie unten | Landesgericht | [§ 30 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40256408/NOR40256408.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/OertlicheZustaendigkeit.lean) |
| Straftat: mehr als 1 bis 5 Jahre möglich, außer den Taten der nächsten Zeile; auch Nötigung, gefährliche Drohung, Stalking | Landesgericht (Einzelrichterin oder Einzelrichter) | wie unten | Oberlandesgericht | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/OertlicheZustaendigkeit.lean) |
| Straftat: mehr als 5 Jahre möglich; auch bei weniger etwa Amtsmissbrauch, manche Sexualdelikte, Untreue über 100 000 Euro | Landesgericht als Schöffengericht | wie unten | Oberlandesgericht (Strafe), Oberster Gerichtshof (Nichtigkeit) | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/Rechtsmittelgerichte.lean) |
| Straftat: lebenslang möglich, oder Mindeststrafe über 5 und Höchststrafe über 10 Jahre; dazu einige Staatsschutzdelikte | Landesgericht als Geschworenengericht | wie unten | Oberlandesgericht (Strafe), Oberster Gerichtshof (Nichtigkeit) | [§ 31 StPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279849/NOR40279849.html), [§ 36](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40267155/NOR40267155.html) · [Modell](AustrianLawLean/StPO/SachlicheZustaendigkeit.lean), [Modell](AustrianLawLean/StPO/Rechtsmittelgerichte.lean) |
| Jugendliche (14 bis 17) | Gericht wie oben, mit Abweichungen | gewöhnlicher Aufenthalt bei Verfahrensbeginn | wie oben | [§ 29 JGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40093026/NOR40093026.html), [§ 27](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40177401/NOR40177401.html) · [Modell](AustrianLawLean/JGG/Zustaendigkeit.lean) |

* **Wo?** Zuerst am Tatort, sonst am Erfolgsort, sonst am Wohnort, sonst wo die Person angetroffen wurde, sonst am Sitz der Staatsanwaltschaft.
* **Schöffengericht:** auch Tötung auf Verlangen, minderschwerer Raub, Landzwang und bestimmte andere Delikte; bei Vermögensdelikten erst über 100 000 Euro Schaden oder Vorteil.
* Es kommt auf die Strafe an, die das Gesetz für die Tat androht, nicht auf die Strafe, die am Ende verhängt wird. Junge Täter (16 bis unter 21) kommen bei Taten, auf die sonst auch lebenslang steht, vor die Geschworenen.

## Behörden

| Worum geht es? | Erste Instanz | Wo? | Nächste Instanz | Gesetz und Modell |
|---|---|---|---|---|
| Verkehrsstrafe (Straferkenntnis), auch von der Polizei: 4 Wochen Zeit | Landesverwaltungsgericht; in Wien bei der Parkometerabgabe: Bundesfinanzgericht | Beschwerde bei der Behörde abgeben, die entschieden hat | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [Art 11](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40261486/NOR40261486.html), [§ 5 WAOR](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40015641/LWI40015641.html), [§ 7 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235305/NOR40235305.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean), [Modell](AustrianLawLean/WAOR/Abgabenbeschwerde.lean) |
| Bescheid der Gemeinde oder der Bezirkshauptmannschaft: meist 4 Wochen Zeit | Landesverwaltungsgericht (Abgaben in Wien: Bundesfinanzgericht); in Gemeindesachen erst nach der Berufung in der Gemeinde, wenn es sie gibt | Beschwerde bei der Behörde abgeben, die entschieden hat | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [Art 118](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40211953/NOR40211953.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean), [Modell](AustrianLawLean/BVG/Gemeinde.lean) |
| Bescheid einer Bundesbehörde, die selbst entscheidet (etwa Asyl): meist 4 Wochen, bei Asyl teils nur 10 Tage oder 2 Wochen | Bundesverwaltungsgericht | Beschwerde bei der Behörde abgeben, die entschieden hat | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [§ 16 BFA-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278188/NOR40278188.html) · [Modell](AustrianLawLean/BFAVG/Beschwerde.lean) |
| Arbeitslosengeld oder Notstandshilfe abgelehnt: 4 Wochen Zeit | Bundesverwaltungsgericht | Beschwerde bei der Behörde abgeben, die entschieden hat | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [§ 56 AlVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40168302/NOR40168302.html), [§ 7 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235305/NOR40235305.html) · [Modell](AustrianLawLean/AlVG/VerfahrenAMS56.lean) |
| Steuer- oder Abgabenbescheid: 1 Monat Zeit | Bundesfinanzgericht (Finanzamt); Gemeinde- und Landesabgaben: Landesverwaltungsgericht, in Wien Bundesfinanzgericht | Beschwerde bei der Abgabenbehörde abgeben (beim Gericht gilt sie auch als rechtzeitig) | Verwaltungsgerichtshof oder Verfassungsgerichtshof | [Art 131 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html), [§ 5 WAOR](https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40015641/LWI40015641.html), [§ 249 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145087/NOR40145087.html) · [Modell](AustrianLawLean/BVG/Verwaltungsgerichtszustaendigkeit.lean), [Modell](AustrianLawLean/BAO/Beschwerde.lean) |
| Schaden durch eine Behörde (Amtshaftung) | Landesgericht (Anwalt nötig) | wo der Fehler passiert ist | Oberlandesgericht | [§ 9 AHG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014359/NOR12014359.html), [§ 8](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40270761/NOR40270761.html) · [Modell](AustrianLawLean/AHG/Haftung.lean) |
| Ein Verwaltungsgericht hat ein Grundrecht verletzt | Verfassungsgerichtshof | ein Gericht für ganz Österreich | keine | [Art 144 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40139706/NOR40139706.html) · [Modell](AustrianLawLean/BVG/Beschwerde.lean) |

* **Strafverfügung:** Zuerst Einspruch bei der Behörde binnen zwei Wochen ([§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html)).
* **Ausnahmen:** Ein Gesetz kann ein anderes Verwaltungsgericht bestimmen ([Art 131 Abs 4 und 5 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260257/NOR40260257.html)).
* **Revision:** Zum Verwaltungsgerichtshof geht es nur bei einer Rechtsfrage von grundsätzlicher Bedeutung ([Art 133 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40201324/NOR40201324.html), [Modell](AustrianLawLean/BVG/VerwaltungsgerichteRechtsschutz.lean)). Die Revision geben Sie beim Verwaltungsgericht ab ([§ 25a Abs 5 VwGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254651/NOR40254651.html)).
* **Kleine Verwaltungsstrafen:** War höchstens eine Geldstrafe von 750 Euro und keine Haft möglich und wurden höchstens 400 Euro verhängt, ist die Revision wegen Verletzung Ihrer Rechte ausgeschlossen ([§ 25a Abs 4 VwGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254651/NOR40254651.html), [Modell](AustrianLawLean/VwGG/AllgemeineBestimmungen.lean)).

## Wo gebe ich die Beschwerde ab?

Beschwerden gegen Bescheide geben Sie bei der Behörde ab, die entschieden hat, nicht beim Gericht ([§ 12 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40147925/NOR40147925.html), [Modell](AustrianLawLean/VwGVG/Vorverfahren.lean)). Bei Abgabenbescheiden ist auch die Abgabe beim Gericht noch rechtzeitig ([§ 249 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145087/NOR40145087.html)).

## Falsches Gericht und Anwalt

* **Falsches Gericht im Zivilprozess:** Wird Ihre Klage zurückgewiesen, weil das Gericht nicht zuständig ist, und hatten Sie keine Gelegenheit, die Überweisung zu beantragen, haben Sie dafür 14 Tage ([§ 230a ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039797/NOR12039797.html)). In Außerstreit-, Exekutions- und Insolvenzsachen überweist das Gericht meist selbst ([§ 44 JN](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40119947/NOR40119947.html)).
* **Anwalt nötig:** vor dem Bezirksgericht über 5 000 Euro (außer bei Sachen, die ohne Rücksicht auf den Betrag dorthin gehören, etwa Miete) und vor allen höheren Gerichten ([§ 27 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40106053/NOR40106053.html), [Modell](AustrianLawLean/ZPO/Anwaltspflicht27.lean)). In Arbeits- und Sozialsachen nicht in erster Instanz ([§ 39 Abs 3 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124905/NOR40124905.html)).
* **Vertretung:** Wo kein Anwalt nötig ist, dürfen auch andere Erwachsene Sie vertreten; in Ehesachen und über 5 000 Euro aber nur Anwälte, wo es mindestens zwei Anwälte gibt ([§ 29 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40192650/NOR40192650.html)). In Arbeits- und Sozialsachen gelten eigene Regeln ([§ 40 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40214643/NOR40214643.html)).
* **Belehrung ohne Streit:** Verlangt ein Gesetz eine Belehrung durch das Arbeits- und Sozialgericht, können Sie zu jedem dieser Gerichte gehen, egal wo Sie wohnen. Gerichtsgebühren zahlen Sie dafür nicht ([§ 92 ASGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12014415/NOR12014415.html), [Modell](AustrianLawLean/ASGG/Rechtsbelehrung92.lean)).

## Wohin wende ich mich?

Der Baum führt zur ersten Stelle; Strafsachen, Register und Insolvenz sind nicht dabei.

<!-- SVG:gericht-welches|Entscheidungsbaum zur ersten Stelle: Schreiben einer Behörde, Sozialversicherung, Arbeit, Schaden durch eine Behörde, Familie, Miete, Streitwert über 15 000 Euro -->

## So sind die Gerichte aufgebaut

* **Bezirksgericht:** die erste Instanz für kleinere Streitwerte, Miete, Familie und kleinere Straftaten.
* **Landesgericht:** erste Instanz für größere Sachen und Rechtsmittelinstanz über dem Bezirksgericht.
* **Oberlandesgericht:** Rechtsmittelinstanz über dem Landesgericht; es gibt vier.
* **Oberster Gerichtshof:** oberste Instanz in Zivil- und Strafsachen ([Art 92 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40094813/NOR40094813.html)).
* **Verwaltungsgerichte:** eines je Land sowie das Bundesverwaltungsgericht und das Bundesfinanzgericht ([Art 129 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40197299/NOR40197299.html)).
* **Verwaltungsgerichtshof:** Revision gegen Erkenntnisse der Verwaltungsgerichte ([Art 133 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40201324/NOR40201324.html)).
* **Verfassungsgerichtshof:** etwa Beschwerden wegen Grundrechten ([Art 144 B-VG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40139706/NOR40139706.html)).

## Alle Gerichte nach Ländern

Ein Name mit Link führt zur Vorschrift, die das Gericht einrichtet oder seinen Sprengel festlegt; bei Landes- und Oberlandesgerichten ohne Link ist hier keine solche Vorschrift belegt. Welche Gemeinde zu welchem Bezirksgericht gehört, steht in der Vorschrift. Welches Bezirksgericht zu welchem Landesgericht gehört, ist hier nicht zugeordnet. Bezirksgerichte zählen wir 113. Suchen Sie nach Ihrer Adresse in der [Gerichtssuche der Justiz](https://www.justiz.gv.at).

### Burgenland

* **Oberlandesgericht:** Oberlandesgericht Wien
* **Landesgerichte (1):** Landesgericht Eisenstadt
* **Bezirksgerichte (6):** [Eisenstadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Güssing](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Mattersburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Neusiedl am See](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Oberpullendorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296), [Oberwart](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/50/P2/NOR40191296)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Burgenland](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Kärnten

* **Oberlandesgericht:** Oberlandesgericht Graz
* **Landesgerichte (1):** Landesgericht Klagenfurt
* **Bezirksgerichte (11):** [Bleiburg](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P3/NOR12007438), [Eisenkappel](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P6/NOR12007441), [Feldkirchen](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P7/NOR12007442), [Ferlach](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P8/NOR12007443), [Hermagor](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P12/NOR12007447), [Klagenfurt](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P13/NOR12007448), [Sankt Veit an der Glan](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P20/NOR12007455), [Spittal an der Drau](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P21/NOR12007456), [Villach](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P22/NOR12007457), [Völkermarkt](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P23/NOR12007458), [Wolfsberg](https://ris.bka.gv.at/eli/bgbl/1972/437/A1P25/NOR12007460)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Kärnten](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

**Ab 1. Jänner 2027** gibt es in Kärnten nur noch 8 Bezirksgerichte: [Feldkirchen](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Klagenfurt-Ferlach](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Hermagor](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Sankt Veit an der Glan](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Spittal an der Drau](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Villach](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Völkermarkt-Bleiburg](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310), [Wolfsberg](https://ris.bka.gv.at/eli/bgbl/ii/2026/362/P2/NOR40282310). Bleiburg und Eisenkappel kommen zu Völkermarkt-Bleiburg, Ferlach zu Klagenfurt-Ferlach.

### Niederösterreich

* **Oberlandesgericht:** Oberlandesgericht Wien
* **Landesgerichte (4):** Landesgericht Korneuburg, Landesgericht Krems an der Donau, Landesgericht St. Pölten, Landesgericht Wiener Neustadt
* **Bezirksgerichte (26):** [Amstetten](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Baden](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Bruck an der Leitha](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Gänserndorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Gmünd in Niederösterreich](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Haag](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Hollabrunn](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Horn](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Klosterneuburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Korneuburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Krems an der Donau](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Lilienfeld](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Melk](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Mistelbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Mödling](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Neulengbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Neunkirchen](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Purkersdorf](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Scheibbs](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Schwechat](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [St. Pölten](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Tulln](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Waidhofen an der Thaya](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Waidhofen an der Ybbs](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Wiener Neustadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664), [Zwettl](https://www.ris.bka.gv.at/eli/bgbl/ii/2017/80/P1/NOR40191664)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Niederösterreich](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Oberösterreich

* **Oberlandesgericht:** Oberlandesgericht Linz
* **Landesgerichte (4):** Landesgericht Linz, Landesgericht Ried im Innkreis, Landesgericht Steyr, Landesgericht Wels
* **Bezirksgerichte (18):** [Bad Ischl](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Braunau am Inn](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Eferding](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Freistadt](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Gmunden](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Grieskirchen](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Kirchdorf an der Krems](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Linz](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Mattighofen](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Perg](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Ried im Innkreis](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Rohrbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Schärding](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Steyr](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Traun](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Urfahr](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Vöcklabruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520), [Wels](https://www.ris.bka.gv.at/eli/bgbl/ii/2015/197/P1/NOR40172520)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Oberösterreich](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Salzburg

* **Oberlandesgericht:** Oberlandesgericht Linz
* **Landesgerichte (1):** Landesgericht Salzburg
* **Bezirksgerichte (6):** [Hallein](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Salzburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Sankt Johann im Pongau](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Seekirchen am Wallersee](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Tamsweg](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872), [Zell am See](https://www.ris.bka.gv.at/eli/bgbl/ii/2016/7/P2/NOR40243872)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Salzburg](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Steiermark

* **Oberlandesgericht:** Oberlandesgericht Graz
* **Landesgerichte (3):** Landesgericht für Strafsachen Graz, Landesgericht für Zivilrechtssachen Graz, Landesgericht Leoben
* **Bezirksgerichte (15):** [Bruck an der Mur](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Deutschlandsberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Feldbach](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Fürstenfeld](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Graz-Ost](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Graz-West](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Judenburg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Leibnitz](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Leoben](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Liezen](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Murau](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Mürzzuschlag](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Schladming](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Voitsberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689), [Weiz](https://www.ris.bka.gv.at/eli/bgbl/ii/2014/298/P1/NOR40165689)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Steiermark](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Tirol

* **Oberlandesgericht:** Oberlandesgericht Innsbruck
* **Landesgerichte (1):** Landesgericht Innsbruck
* **Bezirksgerichte (13):** [Hall in Tirol](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Imst](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Innsbruck](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Kitzbühel](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Kufstein](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Landeck](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Lienz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Rattenberg](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Reutte](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Schwaz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Silz](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Telfs](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265), [Zell am Ziller](https://www.ris.bka.gv.at/eli/bgbl/ii/2002/240/P2/NOR40032265)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Tirol](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Vorarlberg

* **Oberlandesgericht:** Oberlandesgericht Innsbruck
* **Landesgerichte (1):** Landesgericht Feldkirch
* **Bezirksgerichte (5):** [Bezau](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P1/NOR12007232), [Bludenz](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P2/NOR40188446), [Bregenz](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P3/NOR12007234), [Dornbirn](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P4/NOR12007235), [Feldkirch](https://www.ris.bka.gv.at/eli/bgbl/1971/33/P5/NOR12007236)
* **Verwaltungsgericht:** [Landesverwaltungsgericht Vorarlberg](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

### Wien

* **Oberlandesgericht:** Oberlandesgericht Wien
* **Landesgerichte (4):** Landesgericht für Strafsachen Wien, Landesgericht für Zivilrechtssachen Wien, Handelsgericht Wien, [Arbeits- und Sozialgericht Wien](https://ris.bka.gv.at/eli/bgbl/1985/104/P2/NOR12014408)
* **Bezirksgerichte (13):** [Innere Stadt Wien](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (1., 3. bis 6. und 11. Bezirk), [Josefstadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (7. bis 9. Bezirk), [Favoriten](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (10. Bezirk), [Meidling](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (12. Bezirk), [Hietzing](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (13. Bezirk), [Fünfhaus](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (14. und 15. Bezirk), [Hernals](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (16. und 17. Bezirk), [Döbling](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (18. und 19. Bezirk), [Leopoldstadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (2. und 20. Bezirk), [Floridsdorf](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (21. Bezirk), [Donaustadt](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (22. Bezirk), [Liesing](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P2/NOR12017501) (23. Bezirk), [für Handelssachen Wien](https://www.ris.bka.gv.at/eli/bgbl/1985/203/P3/NOR12011386)
* **Verwaltungsgericht:** [Verwaltungsgericht Wien](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299)

**Für ganz Österreich:** [Bundesverwaltungsgericht](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299), [Bundesfinanzgericht](https://ris.bka.gv.at/eli/bgbl/1930/1/A129/NOR40197299).

## Mehr dazu

* [Fragen: Welches Gericht?](AustrianLawLean/Fragen/Gerichte.lean)
* [Fragen zum Gerichtsstand](AustrianLawLean/Fragen/Gerichtsstand.lean)
* [Fragen zum Firmenbuchgericht](AustrianLawLean/Fragen/FirmenbuchGericht.lean)
