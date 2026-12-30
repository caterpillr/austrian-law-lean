import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UStG.Steuersatz

/-!
# Anlagen 1 bis 3 (Warenlisten der ermäßigten Steuersätze) UStG 1994

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): Anl. 1 (`NOR40282580`, seit 29. Dezember 2026, BGBl. I Nr. 129/2026, gelesen am 30. Dezember 2026: in Z 13 lit e entfällt „und 1212 99 41“), Anl. 2 (`NOR40173897`), Anl. 3 (`NOR40278071`).

Die Anlagen sind die Warenlisten zu § 10 (Abs 1a: Anlage 3, Abs 2 Z 1: Anlage 1, Abs 3 Z 1: Anlage 2). Sie sind hier als Listen mit Ziffer und Bezeichnung erfasst; die Zuordnung konkreter Waren zu einer Position der Kombinierten Nomenklatur ist nicht modelliert. Die Anlage 2 enthält in Z 10 bis 13 auch Kunstgegenstände, Sammlungsstücke und Antiquitäten, die in der Differenzbesteuerung (§ 24, Modul `UStG.Differenzbesteuerung`) wiederkehren. Z 35 der Anlage 1 ist aufgehoben.

Zitate:
* **Anl. 1 UStG:**
  * Anl 1 Z 1: „Bienen (Unterposition 0106 41 00 der Kombinierten Nomenklatur) und Assistenzhunde gemäß § 39a Bundesbehindertengesetz, BGBl. Nr. 283/1990, die ausschließlich für den persönlichen Gebrauch von Behinderten bestimmt sind.“
  * Anl 1 Z 2: „Fleisch und genießbare Schlachtnebenerzeugnisse (Kapitel 2 der Kombinierten Nomenklatur).“
  * Anl 1 Z 3: „Fische, ausgenommen Zierfische; Krebstiere, Weichtiere und andere wirbellose Wassertiere (Kapitel 3 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 0301 11 00 und 0301 19 00).“
  * Anl 1 Z 4: „Milch und Milcherzeugnisse; Vogeleier; natürlicher Honig; genießbare Waren tierischen Ursprungs, anderweit weder genannt noch inbegriffen (Kapitel 4 der Kombinierten Nomenklatur).“
  * Anl 1 Z 5: „Gemüse und trockene, ausgelöste Hülsenfrüchte, auch geschält oder zerkleinert (Positionen 0701 bis 0714 der Kombinierten Nomenklatur).“
  * Anl 1 Z 6: „Genießbare Früchte und Nüsse (Positionen 0801 bis 0813 der Kombinierten Nomenklatur).“
  * Anl 1 Z 7: „Gewürze (Positionen 0904 bis 0910 der Kombinierten Nomenklatur).“
  * Anl 1 Z 8: „Getreide (Kapitel 10 der Kombinierten Nomenklatur).“
  * Anl 1 Z 9: „Müllereierzeugnisse (Positionen 1101 bis 1104 der Kombinierten Nomenklatur).“
  * Anl 1 Z 10: „Mehl, Grieß, Flocken, Granulat und Pellets von Kartoffeln (Position 1105 der Kombinierten Nomenklatur).“
  * Anl 1 Z 11: „Mehl und Grieß von trockenen Hülsenfrüchten der Position 0713; Mehl, Grieß und Pulver von Erzeugnissen des Kapitels 8 (Unterpositionen 1106 10 00 und 1106 30 der Kombinierten Nomenklatur).“
  * Anl 1 Z 12: „Stärke von Weizen, Mais und Kartoffeln (Unterpositionen 1108 11 00, 1108 12 00 und 1108 13 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 13 Satz 1: „Waren des Kapitels 12 der Kombinierten Nomenklatur, und zwar“
  * Anl 1 Z 13 lit a: „Ölsamen und ölhaltige Früchte sowie Mehl daraus (Positionen 1201 bis 1208 der Kombinierten Nomenklatur),“
  * Anl 1 Z 13 lit b: „Hopfen (Blütenzapfen), frisch oder getrocknet, auch gemahlen, sonst zerkleinert oder in Form von Pellets; Lupulin (Position 1210 der Kombinierten Nomenklatur),“
  * Anl 1 Z 13 lit c: „Minze, Lindenblüten und –blätter, Salbei, Kamillenblüten, Holunderblüten und anderer Haustee (aus Unterposition 1211 90 86 der Kombinierten Nomenklatur),“
  * Anl 1 Z 13 lit d: „Rosmarin, Beifuß, Basilikum und Dost in Aufmachungen für den Einzelverkauf als Gewürz (aus Unterpositionen 1211 90 86 der Kombinierten Nomenklatur),“
  * Anl 1 Z 13 lit e: „Johannisbrot, Zuckerrüben, frisch, gekühlt, gefroren oder getrocknet, auch gemahlen; Steine und Kerne von Früchten sowie andere pflanzliche Waren (einschließlich nichtgerösteter Zichorienwurzeln der Varietät Cichorium intybus sativum) der hauptsächlich zur menschlichen Ernährung verwendeten Art, anderweit weder genannt noch inbegriffen (Unterpositionen 1212 91 20, 1212 91 80, 1212 92 00, 1212 94 00 und 1212 99 der Kombinierten Nomenklatur),“
  * Anl 1 Z 13 lit f: „Stroh und Spreu von Getreide, roh, auch gehäckselt, gemahlen, gepresst oder in Form von Pellets (Position 1213 00 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 14: „Pektinstoffe, Pektinate und Pektate (Unterposition 1302 20 der Kombinierten Nomenklatur).“
  * Anl 1 Z 15 Satz 1: „Waren des Kapitels 15 der Kombinierten Nomenklatur, und zwar“
  * Anl 1 Z 15 lit a: „Schweineschmalz und Geflügelfett (Unterposition 1501 10 90 und aus Unterposition 1501 90 00 der Kombinierten Nomenklatur),“
  * Anl 1 Z 15 lit b: „Premierjus und Speisetalg (aus Unterposition 1502 10 90 der Kombinierten Nomenklatur),“
  * Anl 1 Z 15 lit c: „Oleomargarin (aus Unterposition 1503 00 90 der Kombinierten Nomenklatur),“
  * Anl 1 Z 15 lit d: „genießbare pflanzliche Öle sowie deren Fraktionen, auch raffiniert, jedoch nicht chemisch modifiziert (Unterpositionen 1507 10 90, 1507 90 90, 1508 10 90, 1508 90 90, Positionen 1509 und 1510 00, Unterpositionen 1511 10 90, 1511 90 11, 1511 90 19, 1511 90 99, 1512 11 91, 1512 11 99, 1512 19 90, 1512 21 90, 1512 29 90, 1513 11 91, 1513 11 99, 1513 19 11, 1513 19 19, 1513 19 91, 1513 19 99, 1513 21 30, 1513 21 90, 1513 29 11, 1513 29 19, 1513 29 50, 1513 29 90, 1514 11 90, 1514 19 90, 1514 91 90, 1514 99 90, 1515 11 00, 1515 19 90, 1515 21 90, 1515 29 90, 1515 30 90, 1515 50 19, 1515 50 99, 1515 90 11, 1515 90 29, 1515 90 39, 1515 90 51, 1515 90 59, 1515 90 91 und 1515 90 99 der Kombinierten Nomenklatur),“
  * Anl 1 Z 15 lit e: „genießbare tierische oder pflanzliche Fette und Öle sowie deren Fraktionen, ganz oder teilweise hydriert, umgeestert, wiederverestert oder elaidiniert, auch raffiniert, jedoch nicht weiterverarbeitet (aus Unterpositionen 1516 10 und 1516 20 der Kombinierten Nomenklatur),“
  * Anl 1 Z 15 lit f: „Margarine; genießbare Mischungen oder Zubereitungen von tierischen oder pflanzlichen Fetten und Ölen sowie von Fraktionen verschiedener Fette und Öle dieses Kapitels, ausgenommen genießbare Fette und Öle sowie deren Fraktionen der Position 1516 (Unterpositionen 1517 10, 1517 90 10, 1517 90 91 und 1517 90 99 der Kombinierten Nomenklatur),“
  * Anl 1 Z 16: „Zubereitungen von Fleisch, Fischen oder von Krebstieren, Weichtieren und anderen wirbellosen Wassertieren (Kapitel 16 der Kombinierten Nomenklatur).“
  * Anl 1 Z 17: „Zucker und Zuckerwaren, ausgenommen chemisch reine Fructose und chemisch reine Maltose (Kapitel 17 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 1702 50 00 und 1702 90 10).“
  * Anl 1 Z 18: „Kakaopulver ohne Zusatz von Zucker oder anderen Süßmitteln; Schokolade und andere kakaohaltige Lebensmittelzubereitungen (Positionen 1805 00 00 und 1806 der Kombinierten Nomenklatur).“
  * Anl 1 Z 19: „Zubereitungen aus Getreide, Mehl, Stärke oder Milch; Backwaren (Kapitel 19 der Kombinierten Nomenklatur).“
  * Anl 1 Z 20: „Zubereitungen von Gemüse, Früchten, Nüssen oder anderen Pflanzenteilen, ausgenommen Frucht- und Gemüsesäfte (Positionen 2001 bis 2008 der Kombinierten Nomenklatur).“
  * Anl 1 Z 21: „Verschiedene Lebensmittelzubereitungen (Unterposition 2101 30 und Positionen 2102 bis 2106 der Kombinierten Nomenklatur, ausgenommen Sirupe der Unterpositionen 2106 90 in Gebinden, die ausschließlich für den Ausschank durch eine Schankanlage vorgesehen sind).“
  * Anl 1 Z 22: „Wasser (aus Unterposition 2201 90 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 23: „Milch und Milcherzeugnisse der Positionen 0401, 0402, 0403 und 0404, mit Zusätzen, ausgenommen Zusätze von Kaffee, Tee oder Mate und von Auszügen, Essenzen und Konzentraten aus Kaffee, Tee oder Mate und von Zubereitungen auf der Grundlage dieser Waren (aus Unterpositionen 2202 99 91, 2202 99 95 und 2202 99 99 der Kombinierten Nomenklatur).“
  * Anl 1 Z 24: „Speiseessig (Position 2209 der Kombinierten Nomenklatur).“
  * Anl 1 Z 25: „Speisesalz (Unterposition 2501 00 91 der Kombinierten Nomenklatur).“
  * Anl 1 Z 26: „Handelsübliches Ammoniumcarbonat und andere Ammoniumcarbonate sowie Dinatriumcarbonat (Unterpositionen 2836 99 17 und 2836 20 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 27: „Essigsäure (Unterposition 2915 21 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 28: „Saccharin und seine Salze (Unterposition 2925 11 00 der Kombinierten Nomenklatur).“
  * Anl 1 Z 29: „Mischungen von Riechstoffen und Mischungen (einschließlich alkoholischer Lösungen) auf der Grundlage eines oder mehrerer dieser Stoffe, von der in der Lebensmittelindustrie verwendeten Art in Aufmachungen für den Einzelverkauf (aus Unterposition 3302 10 der Kombinierten Nomenklatur).“
  * Anl 1 Z 30: „Gelatine (aus Unterposition 3503 00 10 der Kombinierten Nomenklatur).“
  * Anl 1 Z 31: „Zubereitete Enzyme, die Nährstoffe enthalten (aus Unterposition 3507 90 der Kombinierten Nomenklatur).“
  * Anl 1 Z 32: „Süßungsmittel (aus Unterpositionen 3824 99 92 und 3824 99 93 der Kombinierten Nomenklatur)“
  * Anl 1 Z 33 Satz 1: „Waren des Kapitels 49 der Kombinierten Nomenklatur, und zwar“
  * Anl 1 Z 33 lit a: „Bücher, Broschüren und ähnliche Drucke, auch in losen Bogen oder Blättern (Position 4901 und aus Positionen 9705 00 00 und 9706 00 00 der Kombinierten Nomenklatur),“
  * Anl 1 Z 33 lit b: „Zeitungen und andere periodische Druckschriften, auch mit Bildern oder Werbung enthaltend (Position 4902 der Kombinierten Nomenklatur),“
  * Anl 1 Z 33 lit c: „Bilderalben, Bilderbücher und Zeichen- oder Malbücher, für Kinder (Position 4903 00 00 der Kombinierten Nomenklatur),“
  * Anl 1 Z 33 lit d: „Noten, handgeschrieben oder gedruckt, auch mit Bildern, auch gebunden (Position 4904 00 00 der Kombinierten Nomenklatur),“
  * Anl 1 Z 33 lit e: „kartographische Erzeugnisse aller Art, einschließlich Wandkarten, topographische Pläne und Globen, gedruckt (Position 4905 der Kombinierten Nomenklatur).“
  * Anl 1 Z 34 Satz 1: „Arzneimittel.“
* **Anl. 2 UStG:**
  * Anl 2 Z 1: „Lebende Tiere der Unterpositionen 0101 30 00, 0101 29 10, 0101 90 00 und der Positionen 0102 bis 0105 der Kombinierten Nomenklatur.“
  * Anl 2 Z 2: „Bulben, Zwiebeln, Knollen, Wurzelknollen und Wurzelstöcke, ruhend, im Wachstum oder in Blüte; Zichorienpflanzen und –wurzeln (ausgenommen Zichorienwurzeln der Position 1212) (Position 0601 der Kombinierten Nomenklatur).“
  * Anl 2 Z 3: „Andere lebende Pflanzen (einschließlich ihrer Wurzeln), Stecklinge und Pfropfreiser; Pilzmycel (Position 0602 der Kombinierten Nomenklatur).“
  * Anl 2 Z 4: „Blumen und Blüten sowie deren Knospen, geschnitten, zu Binde- oder Zierzwecken, frisch (aus Position 0603 der Kombinierten Nomenklatur).“
  * Anl 2 Z 5: „Blattwerk, Blätter, Zweige und andere Pflanzenteile, ohne Blüten und Blütenknospen, sowie Gräser, Moose und Flechten, zu Binde- oder Zierzwecken, frisch (Unterposition 0604 20 der Kombinierten Nomenklatur).“
  * Anl 2 Z 6 Satz 1: „Waren des Kapitels 12 der Kombinierten Nomenklatur, und zwar“
  * Anl 2 Z 6 lit a: „Samen, Früchte und Sporen, zur Aussaat (Position 1209 der Kombinierten Nomenklatur),“
  * Anl 2 Z 6 lit b: „Steckrüben, Futterrüben, Wurzeln zu Futterzwecken, Heu, Luzerne, Klee, Esparsette, Futterkohl, Lupinen, Wicken und ähnliches Futter, auch in Form von Pellets (Position 1214 der Kombinierten Nomenklatur).“
  * Anl 2 Z 7: „Rückstände und Abfälle der Lebensmittelindustrie; zubereitetes Futter (Kapitel 23 der Kombinierten Nomenklatur).“
  * Anl 2 Z 8: „Tierische und pflanzliche Düngemittel (ausgenommen Guano), auch untereinander gemischt, nicht chemisch behandelt (aus Position 3101 00 00 der Kombinierten Nomenklatur).“
  * Anl 2 Z 9: „Brennholz, in Form von Rundlingen, Scheiten, Zweigen, Reisigbündeln oder ähnlichen Formen; Holz in Form von Plättchen oder Schnitzeln; Sägespäne, Holzabfälle und Holzausschuss, auch zu Pellets, Briketts, Scheiten oder ähnlichen Formen zusammengepresst (Position 4401 der Kombinierten Nomenklatur).“
  * Anl 2 Z 10 Satz 1: „Kunstgegenstände, und zwar“
  * Anl 2 Z 10 lit a: „Gemälde (zB Ölgemälde, Aquarelle, Pastelle) und Zeichnungen, vollständig mit der Hand geschaffen, ausgenommen Zeichnungen der Position 4906 00 00 und handbemalte oder handverzierte gewerbliche Erzeugnisse; Collagen und ähnliche dekorative Bildwerke (Position 9701 der Kombinierten Nomenklatur),“
  * Anl 2 Z 10 lit b: „Originalstiche, –schnitte und –steindrucke (Position 9702 00 00 der Kombinierten Nomenklatur),“
  * Anl 2 Z 10 lit c: „Originalerzeugnisse der Bildhauerkunst, aus Stoffen aller Art (Position 9703 00 00 der Kombinierten Nomenklatur),“
  * Anl 2 Z 10 lit d: „Tapisserien, handgewebt, nach Originalentwürfen von Künstlern, jedoch höchstens acht Kopien je Werk (aus Position 5805 00 00 der Kombinierten Nomenklatur),“
  * Anl 2 Z 10 lit e: „Textilwaren für Wandbekleidung nach Originalentwürfen von Künstlern, jedoch höchstens acht Kopien je Werk (aus Position 6304 der Kombinierten Nomenklatur).“
  * Anl 2 Z 11: „Briefmarken, Stempelmarken, Steuerzeichen, Ersttagsbriefe, Ganzsachen und dergleichen, entwertet oder nicht entwertet, jedoch im Bestimmungsland weder gültig noch zum Umlauf vorgesehen (Position 9704 00 00 der Kombinierten Nomenklatur),“
  * Anl 2 Z 12: „Zoologische, botanische, mineralogische oder anatomische Sammlungsstücke und Sammlungen; Sammlungsstücke von geschichtlichem, archäologischem, paläontologischem, völkerkundlichem oder münzkundlichem Wert (Position 9705 00 00 der Kombinierten Nomenklatur).“
  * Anl 2 Z 13: „Antiquitäten, mehr als 100 Jahre alt (Position 9706 00 00 der Kombinierten Nomenklatur).“
* **Anl. 3 UStG:**
  * Anl 3 Z 1: „Milch einschließlich laktosefreier Milch (Unterposition 0401 10 der Kombinierten Nomenklatur sowie Unterposition 0401 20 der Kombinierten Nomenklatur).“
  * Anl 3 Z 2: „Joghurt (Unterposition 0403 20 der Kombinierten Nomenklatur).“
  * Anl 3 Z 3: „Butter (Unterposition 0405 10 der Kombinierten Nomenklatur).“
  * Anl 3 Z 4: „Eier, frisch von Hühnern (Unterposition 0407 21 00 der Kombinierten Nomenklatur).“
  * Anl 3 Z 5: „Gemüse, frisch oder gekühlt (Unterpositionen 0701 9050, 0701 9090 und 0702 00 sowie Positionen 0703 bis 0709 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 0703 1011, 0709 5400, 0709 5500 und 0709 5600 der Kombinierten Nomenklatur).“
  * Anl 3 Z 6: „Gemüse, gefroren (Position 0710 der Kombinierten Nomenklatur).“
  * Anl 3 Z 7: „Genießbare Früchte (Positionen 0808 und 0809 der Kombinierten Nomenklatur).“
  * Anl 3 Z 8: „Reis (Position 1006 der Kombinierten Nomenklatur).“
  * Anl 3 Z 9: „Mehl und Grieß von Weizen (aus Position 1101 00 und Unterposition 1103 11 der Kombinierten Nomenklatur).“
  * Anl 3 Z 10: „Teigwaren, weder gekocht oder gefüllt noch in anderer Weise zubereitet (Unterpositionen 1902 11 00 und 1902 19 der Kombinierten Nomenklatur).“
  * Anl 3 Z 11: „Brot (Unterposition 1905 90 30 der Kombinierten Nomenklatur).“
  * Anl 3 Z 12: „Speisesalz (Unterposition 2501 00 91 der Kombinierten Nomenklatur).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz: Die für die Anlagen gebildeten Abfragen („UStG §1“, „UStG §2“, „UStG §3“) liefern Rechtssätze zu den §§ 1 bis 3 (Leistungsaustausch, Unternehmer, Lieferung), nicht zu den Anlagen; sie wurden gelesen und gestrichen. Rechtsprechung zu den Anlagen selbst (etwa zur Einreihung in die Kombinierte Nomenklatur): nicht abgefragt. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Mehrere Waren stehen in Anlage 1 und in Anlage 3 zugleich (nach der Durchsicht Anlage 1 Z 4, 5, 6, 8, 9, 19 und 25 mit Anlage 3 Z 1 bis 12: Milch, Joghurt, Butter, Eier, Gemüse, Obst, Reis, Mehl, Teigwaren, Brot, Speisesalz). Für sie geht § 10 Abs 1a (4,9 %) vor Abs 2 (10 %); Abs 1a Satz 2 verlangt dazu eine Ausschließlichkeitsprüfung. Das Modell nimmt das Ergebnis dieser Prüfung als Eingabe `auchAnlage3` (`Anlagen.satzEinfuhr`, `Anlagen.satzLieferung`, ohne Angabe `none`); die Überschneidung am Beispiel Speisesalz zeigt `Anlagen.speisesalz_doppelt`.
* Anlage 2 Z 10 bis 13 (Kunstgegenstände, Sammlungsstücke, Antiquitäten): Die Einfuhr ist ermäßigt, die Lieferung nur bei Z 10 unter den Bedingungen des § 10 Abs 3 Z 1 lit c, nicht bei Z 11 bis 13 (`Anlagen.sammlungsstuecke_lieferung_ohne_ermaessigung`).
* Die Bezeichnungen enthalten „aus Unterposition …“ (nur Teile einer Position); wo eine Position eingeschränkt ist, entscheidet der Zolltarif, nicht die Liste.

## Befunde

* **Zahl der Ziffern (`Anlagen.anlage1_vierunddreissig_ziffern`, `Anlagen.anlage2_dreizehn_ziffern`, `Anlagen.anlage3_zwoelf_ziffern`):** 34, 13 und 12, lückenlos nummeriert; die aufgehobene Z 35 der Anlage 1 fehlt (`Anlagen.anlage1_ohne_ziffer35`).
* **Satz je Anlage (`Anlagen.kunstgegenstand_lieferung_nur_unter_bedingung`, `Anlagen.tiere_pflanzen_immer_dreizehn`):** Anlage 1 zehn, Anlage 2 dreizehn, Anlage 3 4,9 Prozent; bei Anlage 2 Z 10 bis 13 gilt die Ermäßigung der Lieferung nur für Z 1 bis 9 und (unter Bedingungen) Z 10.
* **Überschneidung (`Anlagen.speisesalz_doppelt`, `Anlagen.satz_je_anlage_einfuhr`):** Speisesalz in zwei Anlagen, 4,9 Prozent; ohne Angabe zur Anlage 3 bleibt der Satz offen.

**Annahmen:** Die Bezeichnung einer Ziffer ist der Wortlaut samt Untergliederung a), b) … in einer Zeile. Die Sätze folgen § 10 Abs 1a, Abs 2 Z 1 und Abs 3 Z 1, gelesen im RIS am 15. Dezember 2026 (nicht Gegenstand der Zitate dieses Moduls, § 10 steht im Modul `UStG.Steuersatz`). Der Beginn der Anwendung der Anlage 3 (1. Juli 2026, nach dem Modul `UStG.Steuersatz`) ist nicht modelliert.

## Mutationstest

Nach der Änderung der Prüfung für Anlage 3 (`tools/mutiere.py --def satzEinfuhr --def satzLieferung`, 20. Dezember 2026): 24 Mutanten, 14 gültig, 14 getötet, 0 überlebt, 10 ungültig. Keine Zeile offen; `Anlagen.satzEinfuhr` und `Anlagen.satzLieferung` sind mit allen drei Werten der Wertung zur Anlage 3 belegt (`Anlagen.satz_je_anlage_einfuhr`). Die Sätze ohne brechenden Mutanten (die Zählsätze zu den Ziffern) prüfen nicht diese beiden Definitionen.

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlagen 1 bis 3 UStG 1994 | `anlage1_vierunddreissig_ziffern`, `anlage2_dreizehn_ziffern`, `anlage3_zwoelf_ziffern`, `speisesalz_doppelt`, `kunstgegenstand_lieferung_nur_unter_bedingung`

namespace AustrianLawLean.UStG.Anlagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.UStG.Steuersatz

/-- Eine Position (Ziffer) einer Anlage: ihre Nummer und ihre Bezeichnung. Die Bezeichnung nennt die Waren und in Klammern die Position oder
    Unterposition der Kombinierten Nomenklatur; die Zuordnung einer konkreten Ware zu einer Position nach dem Zolltarif ist nicht modelliert. -/
structure Position where
  /-- Die Ziffer der Anlage. -/
  nr : Nat
  /-- Die Bezeichnung, wie sie die Anlage nennt. -/
  bezeichnung : String
  deriving DecidableEq, Repr

/-- Die Positionen der Anlage 1: Ziffer und Bezeichnung (wörtlich, mit den Untergliederungen a), b) … der Ziffer in einer Zeile).
    @key anl1/z1, anl1/z2, anl1/z3, anl1/z4, anl1/z5, anl1/z6, anl1/z7, anl1/z8, anl1/z9, anl1/z10, anl1/z11, anl1/z12, anl1/z13, anl1/z14, anl1/z15, anl1/z16, anl1/z17, anl1/z18, anl1/z19, anl1/z20, anl1/z21, anl1/z22, anl1/z23, anl1/z24, anl1/z25, anl1/z26, anl1/z27, anl1/z28, anl1/z29, anl1/z30, anl1/z31, anl1/z32, anl1/z33, anl1/z34
-/
def anlage1 : List Position :=
  [{ nr := 1, bezeichnung := "Bienen (Unterposition 0106 41 00 der Kombinierten Nomenklatur) und Assistenzhunde gemäß § 39a Bundesbehindertengesetz, BGBl. Nr. 283/1990, die ausschließlich für den persönlichen Gebrauch von Behinderten bestimmt sind." },
   { nr := 2, bezeichnung := "Fleisch und genießbare Schlachtnebenerzeugnisse (Kapitel 2 der Kombinierten Nomenklatur)." },
   { nr := 3, bezeichnung := "Fische, ausgenommen Zierfische; Krebstiere, Weichtiere und andere wirbellose Wassertiere (Kapitel 3 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 0301 11 00 und 0301 19 00)." },
   { nr := 4, bezeichnung := "Milch und Milcherzeugnisse; Vogeleier; natürlicher Honig; genießbare Waren tierischen Ursprungs, anderweit weder genannt noch inbegriffen (Kapitel 4 der Kombinierten Nomenklatur)." },
   { nr := 5, bezeichnung := "Gemüse und trockene, ausgelöste Hülsenfrüchte, auch geschält oder zerkleinert (Positionen 0701 bis 0714 der Kombinierten Nomenklatur)." },
   { nr := 6, bezeichnung := "Genießbare Früchte und Nüsse (Positionen 0801 bis 0813 der Kombinierten Nomenklatur)." },
   { nr := 7, bezeichnung := "Gewürze (Positionen 0904 bis 0910 der Kombinierten Nomenklatur)." },
   { nr := 8, bezeichnung := "Getreide (Kapitel 10 der Kombinierten Nomenklatur)." },
   { nr := 9, bezeichnung := "Müllereierzeugnisse (Positionen 1101 bis 1104 der Kombinierten Nomenklatur)." },
   { nr := 10, bezeichnung := "Mehl, Grieß, Flocken, Granulat und Pellets von Kartoffeln (Position 1105 der Kombinierten Nomenklatur)." },
   { nr := 11, bezeichnung := "Mehl und Grieß von trockenen Hülsenfrüchten der Position 0713; Mehl, Grieß und Pulver von Erzeugnissen des Kapitels 8 (Unterpositionen 1106 10 00 und 1106 30 der Kombinierten Nomenklatur)." },
   { nr := 12, bezeichnung := "Stärke von Weizen, Mais und Kartoffeln (Unterpositionen 1108 11 00, 1108 12 00 und 1108 13 00 der Kombinierten Nomenklatur)." },
   { nr := 13, bezeichnung := "Waren des Kapitels 12 der Kombinierten Nomenklatur, und zwar a) Ölsamen und ölhaltige Früchte sowie Mehl daraus (Positionen 1201 bis 1208 der Kombinierten Nomenklatur), b) Hopfen (Blütenzapfen), frisch oder getrocknet, auch gemahlen, sonst zerkleinert oder in Form von Pellets; Lupulin (Position 1210 der Kombinierten Nomenklatur), c) Minze, Lindenblüten und –blätter, Salbei, Kamillenblüten, Holunderblüten und anderer Haustee (aus Unterposition 1211 90 86 der Kombinierten Nomenklatur), d) Rosmarin, Beifuß, Basilikum und Dost in Aufmachungen für den Einzelverkauf als Gewürz (aus Unterpositionen 1211 90 86 der Kombinierten Nomenklatur), e) Johannisbrot, Zuckerrüben, frisch, gekühlt, gefroren oder getrocknet, auch gemahlen; Steine und Kerne von Früchten sowie andere pflanzliche Waren (einschließlich nichtgerösteter Zichorienwurzeln der Varietät Cichorium intybus sativum) der hauptsächlich zur menschlichen Ernährung verwendeten Art, anderweit weder genannt noch inbegriffen (Unterpositionen 1212 91 20, 1212 91 80, 1212 92 00, 1212 94 00 und 1212 99 der Kombinierten Nomenklatur), f) Stroh und Spreu von Getreide, roh, auch gehäckselt, gemahlen, gepresst oder in Form von Pellets (Position 1213 00 00 der Kombinierten Nomenklatur)." },
   { nr := 14, bezeichnung := "Pektinstoffe, Pektinate und Pektate (Unterposition 1302 20 der Kombinierten Nomenklatur)." },
   { nr := 15, bezeichnung := "Waren des Kapitels 15 der Kombinierten Nomenklatur, und zwar a) Schweineschmalz und Geflügelfett (Unterposition 1501 10 90 und aus Unterposition 1501 90 00 der Kombinierten Nomenklatur), b) Premierjus und Speisetalg (aus Unterposition 1502 10 90 der Kombinierten Nomenklatur), c) Oleomargarin (aus Unterposition 1503 00 90 der Kombinierten Nomenklatur), d) genießbare pflanzliche Öle sowie deren Fraktionen, auch raffiniert, jedoch nicht chemisch modifiziert (Unterpositionen 1507 10 90, 1507 90 90, 1508 10 90, 1508 90 90, Positionen 1509 und 1510 00, Unterpositionen 1511 10 90, 1511 90 11, 1511 90 19, 1511 90 99, 1512 11 91, 1512 11 99, 1512 19 90, 1512 21 90, 1512 29 90, 1513 11 91, 1513 11 99, 1513 19 11, 1513 19 19, 1513 19 91, 1513 19 99, 1513 21 30, 1513 21 90, 1513 29 11, 1513 29 19, 1513 29 50, 1513 29 90, 1514 11 90, 1514 19 90, 1514 91 90, 1514 99 90, 1515 11 00, 1515 19 90, 1515 21 90, 1515 29 90, 1515 30 90, 1515 50 19, 1515 50 99, 1515 90 11, 1515 90 29, 1515 90 39, 1515 90 51, 1515 90 59, 1515 90 91 und 1515 90 99 der Kombinierten Nomenklatur), e) genießbare tierische oder pflanzliche Fette und Öle sowie deren Fraktionen, ganz oder teilweise hydriert, umgeestert, wiederverestert oder elaidiniert, auch raffiniert, jedoch nicht weiterverarbeitet (aus Unterpositionen 1516 10 und 1516 20 der Kombinierten Nomenklatur), f) Margarine; genießbare Mischungen oder Zubereitungen von tierischen oder pflanzlichen Fetten und Ölen sowie von Fraktionen verschiedener Fette und Öle dieses Kapitels, ausgenommen genießbare Fette und Öle sowie deren Fraktionen der Position 1516 (Unterpositionen 1517 10, 1517 90 10, 1517 90 91 und 1517 90 99 der Kombinierten Nomenklatur)," },
   { nr := 16, bezeichnung := "Zubereitungen von Fleisch, Fischen oder von Krebstieren, Weichtieren und anderen wirbellosen Wassertieren (Kapitel 16 der Kombinierten Nomenklatur)." },
   { nr := 17, bezeichnung := "Zucker und Zuckerwaren, ausgenommen chemisch reine Fructose und chemisch reine Maltose (Kapitel 17 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 1702 50 00 und 1702 90 10)." },
   { nr := 18, bezeichnung := "Kakaopulver ohne Zusatz von Zucker oder anderen Süßmitteln; Schokolade und andere kakaohaltige Lebensmittelzubereitungen (Positionen 1805 00 00 und 1806 der Kombinierten Nomenklatur)." },
   { nr := 19, bezeichnung := "Zubereitungen aus Getreide, Mehl, Stärke oder Milch; Backwaren (Kapitel 19 der Kombinierten Nomenklatur)." },
   { nr := 20, bezeichnung := "Zubereitungen von Gemüse, Früchten, Nüssen oder anderen Pflanzenteilen, ausgenommen Frucht- und Gemüsesäfte (Positionen 2001 bis 2008 der Kombinierten Nomenklatur)." },
   { nr := 21, bezeichnung := "Verschiedene Lebensmittelzubereitungen (Unterposition 2101 30 und Positionen 2102 bis 2106 der Kombinierten Nomenklatur, ausgenommen Sirupe der Unterpositionen 2106 90 in Gebinden, die ausschließlich für den Ausschank durch eine Schankanlage vorgesehen sind)." },
   { nr := 22, bezeichnung := "Wasser (aus Unterposition 2201 90 00 der Kombinierten Nomenklatur)." },
   { nr := 23, bezeichnung := "Milch und Milcherzeugnisse der Positionen 0401, 0402, 0403 und 0404, mit Zusätzen, ausgenommen Zusätze von Kaffee, Tee oder Mate und von Auszügen, Essenzen und Konzentraten aus Kaffee, Tee oder Mate und von Zubereitungen auf der Grundlage dieser Waren (aus Unterpositionen 2202 99 91, 2202 99 95 und 2202 99 99 der Kombinierten Nomenklatur)." },
   { nr := 24, bezeichnung := "Speiseessig (Position 2209 der Kombinierten Nomenklatur)." },
   { nr := 25, bezeichnung := "Speisesalz (Unterposition 2501 00 91 der Kombinierten Nomenklatur)." },
   { nr := 26, bezeichnung := "Handelsübliches Ammoniumcarbonat und andere Ammoniumcarbonate sowie Dinatriumcarbonat (Unterpositionen 2836 99 17 und 2836 20 00 der Kombinierten Nomenklatur)." },
   { nr := 27, bezeichnung := "Essigsäure (Unterposition 2915 21 00 der Kombinierten Nomenklatur)." },
   { nr := 28, bezeichnung := "Saccharin und seine Salze (Unterposition 2925 11 00 der Kombinierten Nomenklatur)." },
   { nr := 29, bezeichnung := "Mischungen von Riechstoffen und Mischungen (einschließlich alkoholischer Lösungen) auf der Grundlage eines oder mehrerer dieser Stoffe, von der in der Lebensmittelindustrie verwendeten Art in Aufmachungen für den Einzelverkauf (aus Unterposition 3302 10 der Kombinierten Nomenklatur)." },
   { nr := 30, bezeichnung := "Gelatine (aus Unterposition 3503 00 10 der Kombinierten Nomenklatur)." },
   { nr := 31, bezeichnung := "Zubereitete Enzyme, die Nährstoffe enthalten (aus Unterposition 3507 90 der Kombinierten Nomenklatur)." },
   { nr := 32, bezeichnung := "Süßungsmittel (aus Unterpositionen 3824 99 92 und 3824 99 93 der Kombinierten Nomenklatur)" },
   { nr := 33, bezeichnung := "Waren des Kapitels 49 der Kombinierten Nomenklatur, und zwar a) Bücher, Broschüren und ähnliche Drucke, auch in losen Bogen oder Blättern (Position 4901 und aus Positionen 9705 00 00 und 9706 00 00 der Kombinierten Nomenklatur), b) Zeitungen und andere periodische Druckschriften, auch mit Bildern oder Werbung enthaltend (Position 4902 der Kombinierten Nomenklatur), c) Bilderalben, Bilderbücher und Zeichen- oder Malbücher, für Kinder (Position 4903 00 00 der Kombinierten Nomenklatur), d) Noten, handgeschrieben oder gedruckt, auch mit Bildern, auch gebunden (Position 4904 00 00 der Kombinierten Nomenklatur), e) kartographische Erzeugnisse aller Art, einschließlich Wandkarten, topographische Pläne und Globen, gedruckt (Position 4905 der Kombinierten Nomenklatur)." },
   { nr := 34, bezeichnung := "Arzneimittel." }]

/-- Die Positionen der Anlage 2: Ziffer und Bezeichnung (wörtlich, mit den Untergliederungen a), b) … der Ziffer in einer Zeile).
    @key anl2/z1, anl2/z2, anl2/z3, anl2/z4, anl2/z5, anl2/z6, anl2/z7, anl2/z8, anl2/z9, anl2/z10, anl2/z11, anl2/z12, anl2/z13
-/
def anlage2 : List Position :=
  [{ nr := 1, bezeichnung := "Lebende Tiere der Unterpositionen 0101 30 00, 0101 29 10, 0101 90 00 und der Positionen 0102 bis 0105 der Kombinierten Nomenklatur." },
   { nr := 2, bezeichnung := "Bulben, Zwiebeln, Knollen, Wurzelknollen und Wurzelstöcke, ruhend, im Wachstum oder in Blüte; Zichorienpflanzen und –wurzeln (ausgenommen Zichorienwurzeln der Position 1212) (Position 0601 der Kombinierten Nomenklatur)." },
   { nr := 3, bezeichnung := "Andere lebende Pflanzen (einschließlich ihrer Wurzeln), Stecklinge und Pfropfreiser; Pilzmycel (Position 0602 der Kombinierten Nomenklatur)." },
   { nr := 4, bezeichnung := "Blumen und Blüten sowie deren Knospen, geschnitten, zu Binde- oder Zierzwecken, frisch (aus Position 0603 der Kombinierten Nomenklatur)." },
   { nr := 5, bezeichnung := "Blattwerk, Blätter, Zweige und andere Pflanzenteile, ohne Blüten und Blütenknospen, sowie Gräser, Moose und Flechten, zu Binde- oder Zierzwecken, frisch (Unterposition 0604 20 der Kombinierten Nomenklatur)." },
   { nr := 6, bezeichnung := "Waren des Kapitels 12 der Kombinierten Nomenklatur, und zwar a) Samen, Früchte und Sporen, zur Aussaat (Position 1209 der Kombinierten Nomenklatur), b) Steckrüben, Futterrüben, Wurzeln zu Futterzwecken, Heu, Luzerne, Klee, Esparsette, Futterkohl, Lupinen, Wicken und ähnliches Futter, auch in Form von Pellets (Position 1214 der Kombinierten Nomenklatur)." },
   { nr := 7, bezeichnung := "Rückstände und Abfälle der Lebensmittelindustrie; zubereitetes Futter (Kapitel 23 der Kombinierten Nomenklatur)." },
   { nr := 8, bezeichnung := "Tierische und pflanzliche Düngemittel (ausgenommen Guano), auch untereinander gemischt, nicht chemisch behandelt (aus Position 3101 00 00 der Kombinierten Nomenklatur)." },
   { nr := 9, bezeichnung := "Brennholz, in Form von Rundlingen, Scheiten, Zweigen, Reisigbündeln oder ähnlichen Formen; Holz in Form von Plättchen oder Schnitzeln; Sägespäne, Holzabfälle und Holzausschuss, auch zu Pellets, Briketts, Scheiten oder ähnlichen Formen zusammengepresst (Position 4401 der Kombinierten Nomenklatur)." },
   { nr := 10, bezeichnung := "Kunstgegenstände, und zwar a) Gemälde (zB Ölgemälde, Aquarelle, Pastelle) und Zeichnungen, vollständig mit der Hand geschaffen, ausgenommen Zeichnungen der Position 4906 00 00 und handbemalte oder handverzierte gewerbliche Erzeugnisse; Collagen und ähnliche dekorative Bildwerke (Position 9701 der Kombinierten Nomenklatur), b) Originalstiche, –schnitte und –steindrucke (Position 9702 00 00 der Kombinierten Nomenklatur), c) Originalerzeugnisse der Bildhauerkunst, aus Stoffen aller Art (Position 9703 00 00 der Kombinierten Nomenklatur), d) Tapisserien, handgewebt, nach Originalentwürfen von Künstlern, jedoch höchstens acht Kopien je Werk (aus Position 5805 00 00 der Kombinierten Nomenklatur), e) Textilwaren für Wandbekleidung nach Originalentwürfen von Künstlern, jedoch höchstens acht Kopien je Werk (aus Position 6304 der Kombinierten Nomenklatur)." },
   { nr := 11, bezeichnung := "Briefmarken, Stempelmarken, Steuerzeichen, Ersttagsbriefe, Ganzsachen und dergleichen, entwertet oder nicht entwertet, jedoch im Bestimmungsland weder gültig noch zum Umlauf vorgesehen (Position 9704 00 00 der Kombinierten Nomenklatur)," },
   { nr := 12, bezeichnung := "Zoologische, botanische, mineralogische oder anatomische Sammlungsstücke und Sammlungen; Sammlungsstücke von geschichtlichem, archäologischem, paläontologischem, völkerkundlichem oder münzkundlichem Wert (Position 9705 00 00 der Kombinierten Nomenklatur)." },
   { nr := 13, bezeichnung := "Antiquitäten, mehr als 100 Jahre alt (Position 9706 00 00 der Kombinierten Nomenklatur)." }]

/-- Die Positionen der Anlage 3: Ziffer und Bezeichnung (wörtlich, mit den Untergliederungen a), b) … der Ziffer in einer Zeile).
    @key anl3/z1, anl3/z2, anl3/z3, anl3/z4, anl3/z5, anl3/z6, anl3/z7, anl3/z8, anl3/z9, anl3/z10, anl3/z11, anl3/z12
-/
def anlage3 : List Position :=
  [{ nr := 1, bezeichnung := "Milch einschließlich laktosefreier Milch (Unterposition 0401 10 der Kombinierten Nomenklatur sowie Unterposition 0401 20 der Kombinierten Nomenklatur)." },
   { nr := 2, bezeichnung := "Joghurt (Unterposition 0403 20 der Kombinierten Nomenklatur)." },
   { nr := 3, bezeichnung := "Butter (Unterposition 0405 10 der Kombinierten Nomenklatur)." },
   { nr := 4, bezeichnung := "Eier, frisch von Hühnern (Unterposition 0407 21 00 der Kombinierten Nomenklatur)." },
   { nr := 5, bezeichnung := "Gemüse, frisch oder gekühlt (Unterpositionen 0701 9050, 0701 9090 und 0702 00 sowie Positionen 0703 bis 0709 der Kombinierten Nomenklatur, ausgenommen Unterpositionen 0703 1011, 0709 5400, 0709 5500 und 0709 5600 der Kombinierten Nomenklatur)." },
   { nr := 6, bezeichnung := "Gemüse, gefroren (Position 0710 der Kombinierten Nomenklatur)." },
   { nr := 7, bezeichnung := "Genießbare Früchte (Positionen 0808 und 0809 der Kombinierten Nomenklatur)." },
   { nr := 8, bezeichnung := "Reis (Position 1006 der Kombinierten Nomenklatur)." },
   { nr := 9, bezeichnung := "Mehl und Grieß von Weizen (aus Position 1101 00 und Unterposition 1103 11 der Kombinierten Nomenklatur)." },
   { nr := 10, bezeichnung := "Teigwaren, weder gekocht oder gefüllt noch in anderer Weise zubereitet (Unterpositionen 1902 11 00 und 1902 19 der Kombinierten Nomenklatur)." },
   { nr := 11, bezeichnung := "Brot (Unterposition 1905 90 30 der Kombinierten Nomenklatur)." },
   { nr := 12, bezeichnung := "Speisesalz (Unterposition 2501 00 91 der Kombinierten Nomenklatur)." }]

/-- Die drei Anlagen des Gesetzes. -/
inductive Anlage where
  /-- Anlage 1: Waren zum Satz von 10 %, vor allem Lebensmittel, Bücher, Arzneimittel. -/
  | eins
  /-- Anlage 2: Waren zum Satz von 13 %: Tiere, Pflanzen, Futter, Dünger, Brennholz, Kunstgegenstände, Sammlungsstücke, Antiquitäten. -/
  | zwei
  /-- Anlage 3: Waren zum Satz von 4,9 %: ausgewählte Nahrungsmittel. -/
  | drei
  deriving DecidableEq, Repr

/-- Die Positionen einer Anlage. -/
def Anlage.positionen : Anlage → List Position
  | .eins => anlage1
  | .zwei => anlage2
  | .drei => anlage3

/-- Die Anlage kennt die Ziffer `z`. -/
def Anlage.hatZiffer (a : Anlage) (z : Nat) : Bool := a.positionen.any (fun p => p.nr == z)

theorem anlage1_vierunddreissig_ziffern : anlage1.map (·.nr) = List.range' 1 34 := by decide

theorem anlage2_dreizehn_ziffern : anlage2.map (·.nr) = List.range' 1 13 := by decide

theorem anlage3_zwoelf_ziffern : anlage3.map (·.nr) = List.range' 1 12 := by decide

/-- Die aufgehobene Z 35 der Anlage 1 (Art. 58 Z 4 BGBl. I Nr. 25/2025) steht nicht mehr in der Liste. -/
theorem anlage1_ohne_ziffer35 : Anlage.eins.hatZiffer 35 = false ∧ Anlage.eins.hatZiffer 34 = true := by decide

/-- Der Satz für die Einfuhr einer Ware, die in Anlage `a` steht: 10 % für Anlage 1 (§ 10 Abs 2 Z 1 lit a), 13 % für alle Ziffern der Anlage 2
    (§ 10 Abs 3 Z 1 lit a für Z 1 bis 9, lit b für Z 10 bis 13), 4,9 % für Anlage 3 (§ 10 Abs 1a). Steht die Ware zugleich in Anlage 3, geht
    Abs 1a vor; ob das zutrifft (einschließlich der Ausschließlichkeitsprüfung des Abs 1a Satz 2), ist die Eingabe `auchAnlage3`.
    Auch bei Anlage 3 muss die Ausschließlichkeit bestätigt sein. Bei .nein ist ein anderer Satz separat zu ermitteln.
    Ohne Angabe (`.offen`) bleibt das Ergebnis `none`. Der Beginn der Anwendung der Anlage 3 ist hier nicht modelliert. -/
def satzEinfuhr (a : Anlage) (auchAnlage3 : Wertung) : Option Satz :=
  match a, auchAnlage3 with
  | .drei, .nein | .drei, .offen => none
  | _, .ja => some .viereinhalbNeun
  | .eins, .nein => some .zehn
  | .zwei, .nein => some .dreizehn
  | _, .offen => none

/-- Der Satz für die Lieferung der Gegenstände einer Ziffer: bei Anlage 2 Z 1 bis 9 immer 13 %, bei Z 10 (Kunstgegenstände) nur, wenn sie der Urheber
    oder sein Rechtsnachfolger oder ein Unternehmer liefert, der kein Wiederverkäufer ist und den Gegenstand selbst eingeführt, vom Urheber erworben
    hat oder zum vollen Vorsteuerabzug berechtigt war (§ 10 Abs 3 Z 1 lit c; z10Bedingung); bei Z 11 bis 13 nennt § 10 keine Ermäßigung der
    Lieferung (`none`: die Anlage verleiht dafür keinen ermäßigten Satz).
    Anlage 1 und 3: Lieferung und Einfuhr (§ 10 Abs 2 Z 1 lit a, Abs 1a). Der Vorrang der Anlage 3 (Abs 1a) wird wie bei `Anlagen.satzEinfuhr`
    über die Eingabe `auchAnlage3` berücksichtigt; ohne Angabe (`.offen`) ist das Ergebnis `none`. -/
def satzLieferung (a : Anlage) (z : Nat) (z10Bedingung : Bool) (auchAnlage3 : Wertung) : Option Satz :=
  match a, auchAnlage3 with
  | .drei, .nein | .drei, .offen => none
  | _, .ja => some .viereinhalbNeun
  | _, .offen => none
  | .eins, .nein => some .zehn
  | .zwei, .nein => if z ≤ 9 then some .dreizehn else if z = 10 && z10Bedingung then some .dreizehn else none

theorem kunstgegenstand_lieferung_nur_unter_bedingung :
    satzLieferung .zwei 10 true .nein = some .dreizehn ∧ satzLieferung .zwei 10 false .nein = none ∧ satzEinfuhr .zwei .nein = some .dreizehn := by
  decide

theorem sammlungsstuecke_lieferung_ohne_ermaessigung (b : Bool) :
    satzLieferung .zwei 11 b .nein = none ∧ satzLieferung .zwei 12 b .nein = none ∧ satzLieferung .zwei 13 b .nein = none := by
  cases b <;> decide

theorem tiere_pflanzen_immer_dreizehn (z : Nat) (hz : z ≤ 9) (b : Bool) : satzLieferung .zwei z b .nein = some .dreizehn := by
  simp [satzLieferung, hz]

/-- Speisesalz steht in Anlage 1 (Z 25) und Anlage 3 (Z 12) mit derselben Bezeichnung; nach dem Vorrang des § 10 Abs 1a gilt 4,9 %. -/
theorem speisesalz_doppelt :
    (anlage1.find? (·.nr == 25)).map (·.bezeichnung) = (anlage3.find? (·.nr == 12)).map (·.bezeichnung) ∧
      satzEinfuhr .eins .ja = some .viereinhalbNeun ∧ satzLieferung .eins 25 false .ja = some .viereinhalbNeun ∧
      Steuersatz.anzuwenden true true false = .viereinhalbNeun := by
  decide

theorem positionen_je_anlage :
    Anlage.eins.positionen = anlage1 ∧ Anlage.zwei.positionen = anlage2 ∧ Anlage.drei.positionen = anlage3 :=
  ⟨rfl, rfl, rfl⟩

/-- Anlage 3 braucht die Bestätigung nach § 10 Abs 1a Satz 2. Sonst liefert sie keinen eigenen Satz. Die Überschneidung (Abs 1a) geht vor; ohne Angabe bleibt es offen. -/
theorem satz_je_anlage_einfuhr :
    satzEinfuhr .eins .nein = some .zehn ∧ satzEinfuhr .zwei .nein = some .dreizehn ∧ satzEinfuhr .drei .nein = none ∧
    satzEinfuhr .eins .ja = some .viereinhalbNeun ∧ satzEinfuhr .zwei .ja = some .viereinhalbNeun ∧
    satzEinfuhr .eins .offen = none ∧ satzEinfuhr .zwei .offen = none ∧ satzEinfuhr .drei .offen = none := by
  decide

theorem satz_lieferung_anlage_1_und_3 (z : Nat) (b : Bool) :
    satzLieferung .eins z b .nein = some .zehn ∧ satzLieferung .drei z b .nein = none ∧
    satzLieferung .eins z b .ja = some .viereinhalbNeun ∧ satzLieferung .zwei z b .ja = some .viereinhalbNeun ∧
    satzLieferung .drei z b .offen = none ∧ satzLieferung .eins z b .offen = none ∧ satzLieferung .zwei z b .offen = none := by
  simp [satzLieferung]

end AustrianLawLean.UStG.Anlagen