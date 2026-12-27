---
titel: WRG § 116 Abs 1 verweist auf § 7 Abs 4 Z 5 VwGVG, die es seit 2019 nicht mehr gibt
bestimmung: § 116 Abs 1 Wasserrechtsgesetz 1959 (WRG)
art: Verweis ins Leere (nicht nachgezogen)
issue: keines
modul: AustrianLawLean/WRG/AnzeigeEntschaedigung114.lean
kurz: Die Beschwerdefrist des Ministers soll nach Z 5 laufen; § 7 Abs 4 VwGVG hat heute nur Z 1 bis 4.
---

## Wortlaut vorher

§ 7 Abs 4 Z 5 VwGVG in der Fassung 2014 (`NOR40147920`):

> „5. in den Fällen des Art. 132 Abs. 5 B-VG dann, wenn der Bescheid dem zur Erhebung der Beschwerde befugten Organ zugestellt wurde, mit dem Tag der Zustellung, sonst mit dem Zeitpunkt, in dem dieses Organ von dem Bescheid Kenntnis erlangt hat.“

## Wortlaut nachher

§ 7 Abs 4 VwGVG seit 1. Jänner 2019 (`NOR40235305`):

> „4. in den Fällen des Art. 132 Abs. 4 B-VG dann, wenn der Bescheid dem zur Erhebung der Beschwerde befugten Organ zugestellt wurde, mit dem Tag der Zustellung, sonst mit dem Zeitpunkt, in dem dieses Organ von dem Bescheid Kenntnis erlangt hat.“

§ 116 Abs 1 WRG (`NOR40151477`), Satz 1, unverändert:

> „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann innerhalb der gemäß § 7 Abs. 4 Z 5 VwGVG festgelegten Frist Beschwerde an das Verwaltungsgericht erheben gegen Bescheide,“

## Was ungereimt ist

Die frühere Z 5 wurde zur Z 4 (die alte Z 4 betraf Weisungen an die Schulbehörde und entfiel). § 116 Abs 1 Satz 1 und der Schlussteil verweisen weiter auf „Z 5“, die es nicht mehr gibt. Gemeint ist offenbar die Regel für das befugte Organ, die heute in Z 4 steht.

## Aussage der Materialien

Die Erläuterungen zur Änderung des VwGVG wurden nicht gelesen. Rechtsprechung zum Verweis wurde nicht gesucht.

## Was das Modell tut

Die Funktion `WRG.AnzeigeEntschaedigung114.bmBeschwerdeEnde` rechnet vier Wochen ab Zustellung, sonst Kenntnis, nach § 7 Abs 4 Z 4 VwGVG.
