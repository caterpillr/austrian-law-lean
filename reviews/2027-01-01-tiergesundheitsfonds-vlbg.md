# Review: Tiergesundheitsfonds Vorarlberg (TGFG, TGF-VO 2023)

Geprüft: Wortlaut beider Texte (Fassung 2. Jänner 2027), dann `TGFVO/TGFVO.lean`, `TGFG/Tiergesundheitsfonds.lean`, `Fragen/Tiergesundheitsfonds.lean`. Nicht gebaut.
Zahlen und Grenzen stimmen mit dem Wortlaut: § 3 (180/80/50/80 Cent; 6/12/12/12 Monate), § 4 (3/12/3/3), § 6 Abs 1 (100 Euro), Abs 3 (0), Abs 4 (50 %), § 10 Abs 4 (≤ 500 Cent entfällt), § 13 Abs 4 (3/4; davon 7/10 als gekennzeichnete Lesart).
Klassen: 1 = falsches Ergebnis/falsche Aussage, 2 = irreführend, 3 = fehlende Voraussetzung/Lesart nicht gekennzeichnet, 4 = Stil.

## Klasse 1

1. `Fragen.frage_zehn_schafe`: Frage „Zahle ich einen Beitrag …?“, Antwort „Ja, die Beitragspflicht entfällt“. Nach § 10 Abs 4 TGFG ist die Antwort **Nein**.
2. `Fragen.frage_kalb_unter_halbem_jahr`: lässt am 1. Juni bzw. 1. Juli „zählen“. Stichtag ist nach § 2 Abs 2 TGF-VO immer der 1. April, Beitragspflicht besteht nur für am Stichtag gehaltene Tiere (§ 10 Abs 1 TGFG). Das am 1. 1. 2026 geborene Kalb ist am 1. 4. 2026 drei Monate alt: Für 2026 nennt § 3 keinen Betrag; „am 1. Juli 1,80 Euro“ ist falsch. Auch `beitragFuer` nimmt jeden Tag als Stichtag, obwohl der Docstring „§ 3 mit § 2 Abs 2“ sagt.
3. `Fragen.frage_alle_voraussetzungen`: „Ja, dem Grunde nach“, wenn die sechs Voraussetzungen des Abs 1 vorliegen. Abs 1 sagt nur „dürfen nur gewährt werden“ (notwendig). Abs 4 verlangt „Abs. 1 bis 3“ und ausreichende Mittel: § 5 TGF-VO (Gesundheitsprogramm nicht verweigert), § 4 TGF-VO (Mindestalter) und § 6 Abs 3 (Null) können entgegenstehen.
4. `TGFG.entschaedigung`: gibt stets 3/4 bzw. 7/10 davon. § 13 Abs 4 lit a zweiter Halbsatz erlaubt ein geringeres Ausmaß durch Verordnung; § 6 Abs 2 bis 4 TGF-VO machen davon Gebrauch. Bei Paratuberkulose nach Abs 3 liefert das Modell einen positiven Betrag statt null. Es fehlt eine Eingabe oder Verknüpfung mit `paratuberkuloseAnteil`; der Halbsatz steht auch nicht in „Nicht modelliert“ oder im Docstring.
5. `TGFG.entschaedigung`, `entschaedigung_grund`: rechnen fest 3/4 · (Tierwert − Fleischwert). „75 v.H. des geschätzten Tierwertes abzüglich eines allfälligen Fleischwertes“ lässt auch 3/4 · Tierwert − Fleischwert zu (1 000/200 Euro: 600 gegen 550). Die Klammerung ist nicht als Lesart genannt; „Fleischwert“ unter „Lesarten“ behandelt nur Fehlen und Übersteigen.
6. `TGFG` „@nicht-modelliert p13/abs2“ („die Verordnung ist nicht gelesen“) und `TGFVO` „@nicht-modelliert p5“ („steht im TGFG (§ 13 Abs 1 lit e)“): beides falsch. § 5 TGF-VO ist die Verordnung nach § 13 Abs 2 und wurde gelesen; lit e betrifft Gesundheitserhebung und -dokumentation (§ 16), nicht Maßnahmen eines Gesundheitsprogramms (§ 17). Die Voraussetzung fehlt damit ganz.
7. `TGFVO` Kopf und `geltungAb`: „für Daten vor dem 1. Jänner 2023 gibt das Modell keine Antwort“. `geltungAb` wird nirgends benutzt; `beitragFuer`, `entschaedigungsAltGenug`, `piRinderZusatzCent` antworten auch für 2015. Ebenso speist `beitragssummeCent` die Beträge von 2023 in Jahre ab 2014 (`entfaelltBagatell`).

## Klasse 2

8. Anführungen, die nicht wörtlich sind: „zu allen Punkten davor“ (`TGFG` Lesarten; steht nicht im Gesetz, sondern ist ein Vermerk zur Gliederung); „bleibt unberührt“ (`TGFVO` Befunde) und „bleibt davon unberührt“ (`paratuberkuloseAnteil`) statt „bleiben davon unberührt“ (§ 6 Abs 4).
9. `TGFVO` Beispiele: Docstring „am 31. Dezember vor dem ersten Geburtstag“, der Code prüft den 31. Mai 2026. Beim Schaflamm „zahlt … keinen Beitrag“, obwohl `none` nach der eigenen Lesart „nicht geregelt“ heißt.
10. `TGFVO` Kopf: „Für Verluste wegen Tuberkulose antwortet dieses Modul deshalb nicht.“ Keine Funktion hat eine Eingabe zur Krankheit; `entschaedigungsAltGenug` und `entschaedigung` antworten auch dafür.
11. `TGFVO` Befunde: Der Dreijahreszeitraum sei „nicht im Modell gerechnet“; `innerhalbDreiJahreVor` rechnet ihn (und hat weder Beispiel noch Satz zur Grenze).
12. `entschaedigung_grund`, `risiko_verringert_um_drei_zehntel`: Docstrings allgemein, bewiesen nur für den 1. 1. 2026. Beim letzten `example` „auch wenn alles andere offen ist“: drei Eingaben sind `ja`, kein Allquantor.
13. `Fragen.frage_alle_voraussetzungen`: „wenn keine anderen Mittel … fließen“. Der Schlussteil stellt auf das „Vorliegen der Voraussetzungen“ ab, nicht auf den Zufluss.

## Klasse 3

14. `entschaedigung`: setzt Abs 1 bis 3 stillschweigend voraus (keine Eingabe, Docstring nennt die Annahme nicht). Beim erhöhten Risiko fehlt „für die eingetretene Tierkrankheit“ (lit b).
15. `piRinderZusatzCent`: gibt auch für ein Rind unter drei Monaten 100 Euro. Ob § 4 TGF-VO das ausschließt, ist nicht als offene Lesart genannt.
16. `paratuberkuloseAnteil`: keine Tierart, obwohl § 6 Abs 3 und 4 nur Rinder, Schafe, Ziegen nennen (`Tierart` enthält Einhufer).
17. „Nicht modelliert“: § 6 Abs 2 TGF-VO (Schlachterlös, höchstens 75 %) und die Zwei-Wochen-Frist mit Anerkenntnisfiktion in § 11 Abs 1 TGFG wären mit Eingaben modellierbar; die Begründungen tragen nicht.

## Klasse 4

18. „Fundstelle im Index der Flotte“ (interner Verweis); „Lesarten unten“ steht oben; Geschäftsordnung sind §§ 7 bis 10 TGF-VO, nicht „7 bis 11“; bei lit a in `voraussetzungenAbs1` fehlt „in einem Gesundheitsprogramm festgelegten“ Maßnahme.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 Frage Schafe | Antwort auf „Nein“ geändert (Beitrag entfällt, Satz unverändert) |
| 2 Frage Kalb, Stichtag | Frage auf den Stichtag 1. April 2027 umgestellt (Geburt 1. 10. 2026: ja; 2. 10. 2026: offen); Docstring von `beitragFuer` nennt den Stichtag als Eingabe |
| 3 Antwort „alle Voraussetzungen“ | Antwort auf „Offen“; Abs 1 als notwendig, nicht hinreichend; Satz nur über Abs 1 (Docstring von `voraussetzungenAbs1`) |
| 4 `entschaedigung` ignoriert TGF-VO | Eingabe `verordnungGreift` eingeführt; `true` ergibt `none` (Satz `andere_mittel_offen`, Beispiel) |
| 5 Klammerung 3/4 · (Tierwert − Fleischwert) | Gelesen als 3/4 · Tierwert − Fleischwert; Gegenlesart im Kopf benannt (600 gegen 550); Sätze angepasst |
| 6 Verweise § 13 Abs 2 / TGF-VO § 5 | `p13/abs2` als gelesene Verordnungsregel mit Eingabe geführt; TGF-VO `p5` verweist auf die Eingabe |
| 7 `geltungAb` unbenutzt | Eingesetzt in `beitragFuer`, `entschaedigungsAltGenug`, `piRinderZusatzCent`, `entfaelltBagatell` (Beitragsjahre ab 2023) |
| 8 Anführungen | „zu allen Punkten davor“ als ‚…‘ (Gliederungsvermerk); „bleiben davon unberührt“ im Plural |
| 9 Beispiel 31. Dezember / Schaflamm | Docstring auf den 31. Mai / 1. Juni 2026 geändert; Schaflamm: „nicht geregelt“ |
| 10 Tuberkulose-Satz | Kopf: die Funktionen unterscheiden nicht nach Krankheit; Vorbehalt benannt |
| 11 Dreijahreszeitraum | Helfer `innerhalbDreiJahreVor` entfernt; Zeitraum ist Eingabe |
| 12 Docstrings für alle Stichtage | Sätze auf den Stichtag 1. 1. 2026 beschränkt und so benannt; Beispiel „auch wenn alles andere offen ist“ umformuliert |
| 13 „keine anderen Mittel fließen“ | Frage: „keine Voraussetzungen für andere Mittel vorliegen“ |
| 14 Abs 1–3 stillschweigend | Docstring nennt die Annahme (Abs 1 und Mindestalter sind Aufgabe des Aufrufers); lit b: erhöhtes Risiko für die eingetretene Krankheit als Eingabe |
| 15 Rind unter drei Monaten | Gegenlesart im Docstring als offen benannt; keine Ausschlussregel modelliert |
| 16 Tierart bei Paratuberkulose | Docstring: nur Rinder, Schafe, Ziegen; Einhufer nicht zulässig |
| 17 Begründungen „Nicht modelliert“ | Begründungen präzisiert (Schlachterlös und Frist nicht als Eingabe im Gesetz; Frist nicht gerechnet: offen); nicht modelliert bleiben sie |
| 18 Stil | Interne Verweise entfernt, §§ 7 bis 10 korrigiert, Geltungsbeginn und Gesundheitsprogramm im lit a ergänzt |

Nicht gebaut durch den Prüfer: der Prüfer hat nur gelesen. Der Bau (`lake build`) und das Gate laufen nach dieser Erledigung.
