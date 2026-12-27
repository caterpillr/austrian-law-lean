# Review: Landes-Vertragsbedienstete NÖ, OÖ, Salzburg, Ende des Dienstverhältnisses (27. 12. 2026)

Umfang: `NOeLVBG/Beendigung.lean`, `OoeLVBG/Beendigung.lean`, `SbgLVBG/Beendigung.lean`, `Grundlagen/Kuendigungstermin.lean`,
`Fragen/VertragsbediensteteBeendigung.lean` und die gekürzten Abschnitte „Nicht modelliert“ der drei `Kuendigung.lean`. Geprüft gegen den
RIS-Text (Abruf 27. 12. 2026), zuerst die Fragen aus dem Gesetz beantwortet, dann mit dem Modell verglichen. Kein Build gefahren.

Klasse 1: falsches Rechtsergebnis oder falsche Aussage. Klasse 2: fehlende Voraussetzung oder irreführend. Klasse 3: klein.

## Funde

| Nr | Kl. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `SbgLVBG/Beendigung`: `ersatzBetrag`, `ausbildungskostenErsatz` (`kostenNeu`), Kopf „Geltungsbeginn“ | Es fehlt die zweite Übergangsregel. § 87 Abs 14 letzter Satz: „Gemäß § 64 Abs 5 in der Fassung dieses Gesetzes [LGBl 78/2020] sind nur die Kosten jener Aus-, Fort und Weiterbildungen zu ersetzen, die nach dem Inkrafttreten dieser Bestimmung stattgefunden haben.“ Das Modell prüft nur § 87 Abs 8 (Kosten nach LGBl 98/2017). Beispiel: Ausbildung endet am 30. 6. 2019, Dienstverhältnis endet am 31. 8. 2022 (38 Monate), Kosten 4 800 €: Das Modell verlangt 1 000 €, die geltende Fassung des § 64 Abs 5 trägt das nicht. Der Prüfbogen nennt von § 87 nur Abs 8 und 34. | Eigene Eingabe „Ausbildung fand nach dem Inkrafttreten von LGBl 78/2020 statt“; sonst `none` (ob die ältere Fassung weitergilt, sagt der Satz nicht). Zitat und Frage nachziehen. |
| 2 | 1 | `Fragen`: `frage_sbg_ausbildung` | § 64 Abs 5 zählt jeden Monat, „den das Dienstverhältnis nach dem Ende der Aus-, Fort- oder Weiterbildung gedauert hat“, also bis zum Ende des Dienstverhältnisses, nicht bis zur Kündigung. „Ein Jahr danach kündige ich selbst“: Das Verhältnis läuft noch die Frist des § 67 bis zum Termin. Bei zwei Monaten Frist sind es z. B. 14 Monate und 3 400 €, nicht 3 600 €. | Frage: „Mein Dienstverhältnis endet ein Jahr nach der Ausbildung durch meine Kündigung.“ Im Docstring von `ersatzBetrag` bei `monate` „bis zum Ende des Dienstverhältnisses“ ergänzen. „Stichtag des Gesetzes“ durch die Bedingung aus Fund 1 ersetzen. |
| 3 | 2 | `Fragen`: `frage_sbg_bildungskarenz` | „Kann mich das Land kündigen …? Nein“ ist zu weit. § 66 Abs 3a sagt nur, dass die Karenz kein Grund ist. Vor der Frist des § 66 Abs 1 (zwei, in Betrieben sieben Jahre) braucht der Dienstgeber keinen Grund. Eine Bildungskarenz ist nach § 35a schon ab drei Jahren möglich: in Betrieben bleibt zwischen drei und sieben Jahren eine Kündigung ohne Grund. | Antwort auf „als Kündigungsgrund zählt sie nicht“ beschränken und die Frist des Abs 1 nennen. |
| 4 | 2 | `OoeLVBG`, `NOeLVBG`, `SbgLVBG`: `entlassungFolge`; Kopf `OoeLVBG` „Befunde“; `Fragen`: `frage_ooe_entlassung` | Alle drei Texte verlangen, dass der **angeführte** Auflösungs- bzw. Entlassungsgrund einen Kündigungsgrund darstellt. Der Parameter `kuendigungsgrund` sagt das nicht. Befund („Liegt ein Kündigungsgrund vor, wirkt sie als Kündigung“) und Frage („wohl aber ein Kündigungsgrund“) behaupten die Umdeutung bei irgendeinem Grund. | Parameter als „der angeführte Grund ist ein Kündigungsgrund“ beschreiben, Befund und Frage anpassen. Den Fall „anderer, nicht angeführter Kündigungsgrund“ offen lassen oder benennen (Satz 2 zweiter Halbsatz spricht von „auch kein Kündigungsgrund“). |
| 5 | 2 | `OoeLVBG`: `traegt` (`z7`), `stellensucheMinuten`; `NOeLVBG`: `traegt` (`f`), `sonderurlaubMinuten`, `fristende`; `Fragen`: `frage_ooe_fuenfzig` | Vertragslehrer des Schemas II L fehlen und werden nirgends ausgenommen. § 71 Abs 1 Oö. LVBG: die Beschränkung des § 53 Abs 2 Z 7 „gilt nicht für teilbeschäftigte Vertragslehrer“; Abs 2: Frist ein Monat, § 54 Abs 2 nicht anzuwenden. § 69 Abs 5 NÖ LVBG: § 61 Abs 2 lit f und § 62 gelten für II L nicht. Eine teilbeschäftigte Musikschullehrerin mit 52 Jahren und 15 Dienstjahren bekommt vom Modell die falsche Antwort. | Als Annahme („nicht für Vertragslehrer II L“) in Köpfe, „Nicht modelliert“ und Fragen, oder als Eingabe. Prüfbogen um § 71 Oö. und § 69 NÖ ergänzen. |
| 6 | 2 | `OoeLVBG`: `bediensteteOhneGrund`, `bestimmte_arbeit_offen` | Bei „nur bestimmte Arbeit, höchstens sechs Monate“ ist die Kündigung des Dienstgebers `offen`, weil § 51 Abs 1 Z 7 den Fall nicht nennt. Für die Bediensteten liefert das Modell `some true`, obwohl dieselbe Lücke ihre Kündigung trifft (Z 7 ist die Endigungsart für beide Seiten). | In diesem Fall `none`, oder die abweichende Lesart ausdrücklich begründen. |
| 7 | 2 | `Fragen`: `frage_ooe_entlassung` | Die Antwort verschweigt das Entscheidende: Die Unwirksamkeit ist binnen eines Monats nach Beendigung geltend zu machen (§ 51 Abs 7), Ansprüche binnen sechs Monaten (Abs 6). „sofort nicht endgültig“ ist zudem unverständlich. „bis zur gerichtlichen Feststellung“ (§ 51 Abs 3 Satz 3) spricht von der Rechtsunwirksamkeit, nicht von der Umdeutung. | Antwort neu fassen und die Frist nennen. |
| 8 | 2 | `Fragen`: `frage_noe_anfechtung` | „Kann ich im April noch etwas tun? Nein“ ist zu weit. § 63 Abs 6 schließt nur die Anfechtung der Entlassung und die Entschädigung nach § 25 Abs 3 aus. Andere Ansprüche sind nicht geprüft, besonderer Kündigungs- und Entlassungsschutz auch nicht. | „Die Entlassung können Sie nicht mehr anfechten …“ |
| 9 | 2 | `OoeLVBG`: `klageEnde` | § 51 Abs 6 Satz 2: Für später fällige Ansprüche beginnt die Frist „ab dem ersten Tag der Fälligkeit“. Die Funktion rechnet immer ab Zugang und liefert dann ein zu frühes Ende. „Nicht modelliert“ nennt nur Satz 3. | Eingabe für die Fälligkeit oder Satz 2 ausdrücklich ausnehmen. |
| 10 | 2 | `OoeLVBG`: `karenzKuendigungOhneFrist` | § 54 Abs 1a verlangt eine Karenz nach (Oö.) MSchG, (Oö.) VKG oder § 48 Abs 4 Z 1 und eine Kündigung „mit Wirksamkeit unmittelbar im Anschluss“. Beides ist weder Eingabe noch genannte Annahme. Eine Bildungskarenz oder ein späterer Wirksamkeitstermin ergibt `ja`. | Zwei Eingaben oder Annahme im Docstring. |
| 11 | 3 | `NOeLVBG`: `endgueltigWirksam` | `angefochten = true` ergibt immer `nein`, auch wenn verspätet angefochten wurde. Außerdem gilt § 61 Abs 3 nur für die „Kündigung nach Abs. 1“ (nicht für die Kündigung im ersten Jahr oder durch Bedienstete); Docstring und Befund sagen allgemein „Kündigung“. | Parameter „rechtzeitig angefochten“; Einschränkung nennen. |
| 12 | 3 | `OoeLVBG`: `stellensucheMinuten` | Bei Teilzeit wird abgerundet (`/`), der Text verlangt „mindestens“ die entsprechende Stundenzahl. 20 von 41 Stunden: 234 statt aufgerundet 235 Minuten. NÖ und Salzburg runden auf. | Aufrunden. |
| 13 | 3 | `OoeLVBG`: `verlaengerungZulaessig` | `neuEnde` = 840. Monatstag (70. Geburtstag) gilt als zulässig. „bis längstens zur Vollendung des 840. Lebensmonats“: Mit Beginn des Geburtstags (§ 903 ABGB) ist er schon vollendet; die Lesart ist nicht genannt. | Lesart nennen oder den Geburtstag `offen`. |
| 14 | 3 | `SbgLVBG`: `Ende64`, `ersatzBetrag` | Kein Fall für den Austritt ohne wichtigen Grund (vorzeitige Auflösung, also ersatzpflichtig). Dass „Kündigung (§ 66)“ auch die Kündigung durch Bedienstete erfasst, ist eine Lesart (§ 66 regelt die Kündigung des Dienstgebers) und nicht gekennzeichnet. | Fall ergänzen, Lesart in den Kopf. |
| 15 | 3 | `SbgLVBG`: `wirksamAb` | „vor Erreichen“ des Regelpensionsalters wird auf den Tag des Ausspruchs bezogen; der Satzbau lässt auch die Deutung nach dem Wirkungstag zu. Nicht unter „Lesarten“. | Als Lesart nennen. |
| 16 | 3 | Köpfe `NOeLVBG/Beendigung`, `SbgLVBG/Beendigung` | Kein Abschnitt `## Rechtsprechung` und in keinem der drei Module ein Rechtsprechungssatz (AGENTS.md, Mindestumfang). | Abschnitt mit dem Suchergebnis ergänzen. |

## Grenztage und Gegenproben ohne Befund

* Sechs Monate ab 7. 9. 2026: 7. 3. 2027 ist ein Sonntag, 8. 3. rechtzeitig. Ein Monat ab 7. 2. 2027: ebenso 8. 3.
* NÖ Altersende, geboren 2. 6. 1962 mit Anspruch: 31. 12. 2027. Geboren am 1. 1.: zu Recht offen.
* Karenz bis 31. 8. 2027: letzter Tag für die Erklärung 30. 6. 2027.
* Kündigungstermine nach Monaten an den Monatsenden (31. 1., 1. 2., 31. 12.) wie im Wortlaut bei der genannten Lesart; die Lesarten
  „Monate“, „Wochen“ und „kein Verschieben“ sind gekennzeichnet.
* § 60 Abs 4 und § 61 Abs 3 NÖ LVBG in der Fassung vom 17. 8. 2021 nachgelesen: gleich, das Datumsgate der Entlassung und Anfechtung trägt.
* 40 Wochenstunden in NÖ: acht Stunden Sonderurlaub. Frau in Salzburg ohne Pensionsanfall: Kündigung noch nicht wirksam.

## Stichproben zum Prüfbogen

* „Ohne Wirkung“ nachgelesen: NÖ § 72 (nur Richtlinienumsetzung), Oö. § 88 (Zeitwertkonto, Urlaubsersatz, BMSVG), Salzburg § 72
  (Verweis auf MSchG und VKG): bestätigt. NÖ § 71 auf Verweise auf §§ 60 bis 63 durchgesehen: nichts, was hier ein Ergebnis ändert.
  Nicht im Prüfbogen und doch einschlägig: Funde 1 und 5. Oö. § 72c (Ende des Verwaltungspraktikums, abweichend von § 51) ist ebenfalls
  nicht genannt; ein Satz unter „Nicht modelliert“ genügt.
* Judikaturabfrage „Landes-Vertragsbedienstetengesetz UND Entlassung“ (Justiz, Rechtssätze) wiederholt: 0 Treffer, wie im Prüfbogen.
  Entscheidungstexte nicht durchsucht.
* Die „…“-Zitate der drei Modulköpfe gegen den Normtext verglichen: keine Abweichung außer der Großschreibung am Anfang im Abschnitt
  „Lesarten“ von `SbgLVBG` („Ein Achtundvierzigstel für jeden Monat“). Das Zitat zu RS0029273 wurde nicht erneut abgerufen.

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | Behoben: § 87 Abs 14 letzter Satz zitiert, Eingabe `nachNovelle2020`, sonst `none` (`SbgLVBG.Beendigung.ausbildungskostenErsatz`). |
| 2 | Behoben: Docstring und Frage zählen bis zum Ende des Dienstverhältnisses. |
| 3 | Behoben: `frage_sbg_bildungskarenz` nennt die Frist des § 66 Abs 1. |
| 4 | Behoben: Parameter, Docstrings, Befund und Frage sprechen vom angeführten Grund. |
| 5 | Behoben: Vertragslehrpersonen in „Nicht modelliert“ (OÖ, NÖ) und im Kopf der Fragen ausgenommen. |
| 6 | Behoben: `bediensteteOhneGrund` gibt bei bloß bestimmter Arbeit `none`. |
| 7 | Behoben: Frage nennt § 51 Abs 7 und ist klarer. |
| 8 | Behoben: Frage fragt nach der Anfechtung und sagt, was offen bleibt. |
| 9 | Als Grenze genannt (Docstring `klageEnde`, „Nicht modelliert“). |
| 10 | Behoben: Eingabe `anschlussAnKarenz`. |
| 11 | Behoben: Parameter `rechtzeitigAngefochten`, Anwendungsbereich im Docstring. |
| 12 | Behoben: aufgerundet. |
| 13 | Behoben: Ende am 70. Geburtstag ist `offen`, mit Grenzbeispiel. |
| 14 | Behoben: Docstring nennt die Zuordnung des Austritts ohne wichtigen Grund und die Lesart zur Kündigung. |
| 15 | Behoben: Lesart im Kopf. |
| 16 | Abschnitte `## Rechtsprechung` ergänzt. Ein Rechtsprechungssatz bleibt aus: Es wurde kein Rechtssatz gefunden, der eine gerechnete Regel trägt. |
