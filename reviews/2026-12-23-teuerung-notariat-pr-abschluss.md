# Schlussprüfung: KliBG, WHKZG, Gebührenbremse-Gesetz, Notariatstarifgesetz (23. Dezember 2026)

Gegenstand: die Module nach den beiden Gegenprüfungen (`reviews/2026-12-23-teuerung-notariat-pr-gesetz.md`,
`reviews/2026-12-23-teuerung-notariat-pr-lean.md`), gelesen gegen den RIS-Text; Materialien im Volltext von parlament.gv.at.
Klassen wie dort. Geprüft von einem KI-Agenten (Claude), nicht von einem Menschen.

| Nr. | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | `NotTarif.Tarif.wertgebuehr` zählte an der Deckelung einen 41. Schritt (15 927,90 Euro). § 17a soll nach ErläutRV 760 BlgNR XXI. GP zusätzliche Stufen durch die Glättung der Eurobeträge vermeiden; der Rest beträgt 110 von 72 670 Euro. | Haupt- und Gegenlesart getauscht: 15 776,80 Euro, Gegenlesart `wertgebuehrDeckelWeit`; beide in `lesarten_deckelung` |
| 2 | 3 | `KliBG.Hoehe`: Die Reichweite von § 3 Abs 3 Satz 2 stand als unentschieden da, ohne die Materialien. ErläutRV 1292 BlgNR XXVII. GP nennen den vollen Sockelbetrag und keinen Abschlag wegen des Alters. | Fundstellen im Kopf, Befund und Antwort angepasst; Hauptfunktion unverändert (290 Euro) |
| 3 | 3 | `KliBG.Anspruch`: Nachweis nach § 19a Meldegesetz ohne Materialien. AB 2071 BlgNR XXVII. GP stellt ihn der Meldung gleich, sagt aber nichts zu den Tagen. | Fundstelle im Kopf, Ergebnis bleibt `.offen` |
| 4 | 3 | § 17a NTG steht im RIS vor der Überschrift des II. Abschnitts; ob er für § 18 gilt, war nur behauptet. | Belegt: nach der Überschrift ‚Tarif‘ eingefügt (RV 760 BlgNR XXI. GP, Art. III Z 1) |
| 5 | 3 | Spätere Zuschlagsverordnungen zum Notariatstarif waren nicht abgefragt. | Gesetzeskopf im RIS abgefragt: keine nach BGBl. II Nr. 132/2023 |
| 6 | 3 | Geburtstag 1. Jänner 2007 beim Klimabonus 2024 hängt an der Vollendung des Lebensjahres. | als offene Frage im Kopf genannt |
| 7 | 4 | Beispiel ‚Wohnung‘ mit 1 500 Euro Bemessungsgrundlage; Titel eines Befunds zu weit. | geändert |

Nachgerechnet: die Wertgebühr nach §§ 17a und 18 Abs 1 an 4 036 Beträgen mit einer eigenen Rechnung aus dem Wortlaut (ohne den
Lean-Code), darunter jede Rahmengrenze und je ein Cent darunter und darüber: keine Abweichung.
