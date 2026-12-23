Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen unabhängigen Claude-Subagenten.

# Review: Nachtschwerarbeitsgesetz (NSchG), Pakete Begriffe, Monat, Sonderruhegeld, Fragen, Fall

Geprüft: `AustrianLawLean/NSchG/Begriffe.lean`, `Monat.lean`, `Sonderruhegeld.lean`, `AustrianLawLean/Fragen/Nachtschwerarbeit.lean`,
`AustrianLawLean/Faelle/Nachtschwerarbeit.lean`, die Zeile in `site/befunde.md`. Maßstab: Gesetzestext NSchG (Fassung 13. 12. 2026,
`texte.txt`), gespeicherte RIS-Seiten (`H1-*`, `P1-*`, `P2-asvg-par33-*`, `W1`-`W3`), Rechtssatztexte (`jud-vwgh-text.txt`).
Nichts gebaut, keine Netzabfrage. Alles unten ist im Quelltext und in den gespeicherten Seiten nachgelesen.

## 1. Zahlen und Grenzen gegen den Wortlaut (alle in Ordnung)

| Wortlaut | Modell | Urteil |
|---|---|---|
| Art. VII Abs 1, 4: „mindestens sechs Stunden“ | `nachtMinuten ≥ 360`, `dienstMinuten ≥ 360` (`sechsStunden`) | richtig, Grenzen in `nachtarbeit_grenzen`, `feuerwehr_grenzen` |
| „zwischen 22 Uhr und 6 Uhr“ | Minute m zählt, wenn `m%1440 < 360` oder `≥ 1320` (22:00 einschließlich, 6:00 ausschließlich) | als Lesart genannt, 480 Minuten je Nacht stimmen |
| Z 3 „niedriger als –21 Grad“ | `grad < -21` | richtig (`kuehlraum_temperatur_grenze`) |
| Z 4 „85 dB (A) … überschritten“ | `85 < dB` | Lesart, Grenze richtig; Docstring siehe Fund K2-1 |
| Z 6 „mindestens … vier Stunden“, „zwei Stunden“ | `240 ≤` bzw. `120 ≤` | siehe K4-1 |
| Z 10 „mindestens 2000 Arbeitskilokalorien“ bei acht Stunden | `2000 ≤ kcal` | richtig |
| Art. XI Abs 6 „mindestens sechs“, „wenigstens zwölf / 18 / 36“ | `6 ≤`, `12 ≤`, `18 ≤`, `36 ≤` (Summe der Monate t0.., t0..t5) | Zahlen und Grenzen richtig, Durchrechnung nur bei 36 |
| Abs 3 „2 vH“, Sonderzahlungen „auch“ | `satz * (grundlage + sonderzahlung)` in Hundertstelcent | Rechnung exakt (2 vH von 400.000 Cent = 8.000 Cent = 800.000 Hundertstelcent) |
| Abs 2 „höchstens … 110 vH des Aufwandes für Sonderruhegeld“ | `min (100*gesamt) (110*sonderruhegeld)` | Einheit stimmt (Beispiele 110.000.000 und 105.000.000 nachgerechnet) |
| Abs 5 „weniger als fünf Prozentpunkte außer Betracht“ | beachtlich ab `5 ≤` Unterschied | richtig |
| Art. XIII Abs 12 (1997 bis 2011, 2017, 2020 bis 2025) | `abs5Anwendbar` | richtig, Sperrjahre beidseitig geprüft |
| Art. X Abs 1: 57 / 52 Jahre „nach Vollendung“ | `mindestalter ≤ alterJahre` (vollendete Jahre) | richtig |
| Z 1: 360 Monate „mindestens zur Hälfte“; „mindestens 240“ | `360 ≤ 2*b360` oder `240 ≤ gesamt` | richtig, beide Wege getrennt (`wartezeit_zwei_wege`) |
| Z 2: Einkommen „nicht übersteigt“ | `einkommenCent ≤ grenzeCent` | richtig (Grenze und ein Cent mehr) |

Quotes im Dateikopf: Art. VII, VIII, X, XI und XIII stimmen wörtlich mit `texte.txt` überein; Fassungsdaten stimmen mit den
`H1`-Seiten (Art. VII ab 11. 1. 2013, Art. VIII und XI ab 1. 1. 2013, Art. X ab 1. 1. 1993, Art. XII ab 1. 1. 2014, Art. XIII ab 1. 7. 2025).

## 2. Als „Lesart“ markierte Stellen

* Z 3 (zwei Lesarten `kuehlraumEng`/`kuehlraumWeit`): ehrlich. Beide stehen als Funktionen nebeneinander, `kuehlraum_eng_impliziert_weit`
  und `kuehlraum_weit_nicht_eng` zeigen den Unterschied an einem Beispiel; die Prosa sagt nicht mehr als die Sätze. Der Befund-Satz
  „Beide verneinen Z 3 bei einem Kühlraum von –21 Grad ohne Wechsel“ stimmt mit `kuehlraum_weit_nicht_eng` (letzte beide Konjunkte).
  Form des Spannungseintrags siehe K4-5.
* Z 4: gekennzeichnet, Satz `laerm_grenze` zeigt die Grenze; der Docstring von `laermZ4` widerspricht dem Code (K2-1).
* Z 6: Lesart genannt, aber unvollständig (K4-1).
* Art. XI Abs 6 „bzw.“: im Docstring und unter „Nicht modelliert“ genannt, aber kein Satz zeigt den Unterschied (K3-2).
* Art. XI Abs 6 `randausfall`: im Docstring als Eingabe beschrieben, nicht als Lesart; siehe K4-8.
* Null-Tage-Monat (`nsm_null_tage_wortlaut`): ehrlich als Wortlaut-Lesart mit eigenem Satz.

## 3. Befund zu Art. VIII Abs 2 lit b (Verweis auf § 33 Abs 1 ASVG)

Gegen `P2-asvg-par33-NOR40088141` (in Kraft 1. 1. 2008 bis 31. 12. 2015) und `NOR40181329` (14. 6. 2016 bis 31. 12. 2018): Beide
Seiten enthalten in § 33 Abs 1 nur „vor Arbeitsantritt … anzumelden und binnen sieben Tagen nach dem Ende der Pflichtversicherung
abzumelden“ und in Abs 1a „innerhalb von sieben Tagen“; eine Frist von drei Tagen steht dort nicht. Die Fassungsdaten im Befund
(1. Juni 2013, 1. Jänner 2018) liegen in den Gültigkeitsfenstern. Die Tatsachenbehauptung „keine Frist von drei Tagen in § 33 Abs 1 ASVG
in diesen beiden Fassungen“ stimmt also. Die Fassung vom 13. 12. 2026 (`NOR40269755`) und die Fassungen zwischen 2019 und 2026 (Abs 1b
ab 1. 1. 2019) liegen nicht als Seite vor; dort stützt sich der Befund auf die Angabe des Autors (nicht nachprüfbar).
`meldefrist` ist als Antwort „nicht bestimmbar“ ehrlich in dem Sinn, dass keine Frist erfunden wird; die Einwände stehen in K3-4.

## Funde

### Klasse 1 (verdrehte Ungleichungen, falsche Rundungsrichtung)

Keine. Alle Vergleichsrichtungen und Grenzen (Abschnitt 1) stimmen mit dem Wortlaut.

### Klasse 2 (direkte sachliche Widersprüche)

**K2-1: `Begriffe.lean`, `laermZ4` (Docstring, Zeile 236 bis 238).** Der Docstring sagt „‚überschritten wird‘ gilt im Modell auch für den
Wert von 85 dB (A)“. Der Code ist `85 < dB`, `laerm_grenze` beweist `laermZ4 85 = false`, und der Satz darunter sagt „85 dB nach der Lesart
nicht“. Der Docstring behauptet das Gegenteil (oder ist so formuliert, dass er es nahelegt). Richtig wäre: „bei genau 85 dB (A) ist
die Voraussetzung im Modell nicht erfüllt (Lesart: ‚überschritten‘ heißt mehr als 85)“.

### Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile, Regelverstöße gegen AGENTS.md 3.2)

**K3-1: Ganze Einheiten bei „überschritten“ und „niedriger als“ (`Begriffe.lean`, `laermZ4 (dB : Nat)`, `kuehlraumTemperaturZ3 (grad : Int)`).**
Der Text unterscheidet 85,1 dB (A) von 85 dB (A) und –21,5 Grad von –21 Grad („überschritten“, „niedriger als“ sind strenge Grenzen ohne
Rundung). Mit ganzen Dezibel und ganzen Grad lässt sich ein Pegel von 85,4 dB (A) oder eine Temperatur von –21,5 Grad nicht eingeben;
der Aufrufer muss auf- oder abrunden und trifft damit die Entscheidung am Grenzfall im Aufrufer, ohne dass es irgendwo steht.
AGENTS.md verlangt Eingaben in der kleinsten Einheit, die der Text unterscheidet. Vorschlag: Zehntel-dB und Zehntelgrad (`851 > 850`),
oder im Docstring und unter „Nicht modelliert“ ausdrücklich sagen, dass nur ganze Werte eingehen.

**K3-2: Art. XI Abs 6 „bzw.“ fest verdrahtet, ohne Satz zum Unterschied (`Monat.lean`, `nachtschwerarbeitsmonat`).** Das Modell liest die
drei Zusammenrechnungen als Alternativen, von denen nur die 36-Tage-Regel an die Durchrechnung gebunden ist. „bzw.“ („beziehungsweise“)
kann auch heißen: je nach Arbeitszeitmodell eine der drei Regeln (12 / 18 / 36), das Modell sagt das selbst unter „Nicht modelliert“ nur als
„Lesart des Satzbaus“. AGENTS.md (offene Lesarten) erlaubt eine fest verdrahtete Lesart nur, wenn ein Satz den Unterschied an einem Beispiel
zeigt. `nsm_sechs_monate_braucht_durchrechnung` zeigt nur die Bindung der 36-Tage-Regel; ein Satz, in dem sich die Alternativlesart (12 oder 18
Tage nur ohne Durchrechnung über mehr als drei Monate) unterscheidet (etwa `⟨5, 7, …⟩` mit `durchrechnung = true`), fehlt. Vorschlag: so einen Satz
ergänzen oder die Durchrechnung als dreiwertige Eingabe führen.

**K3-3: „Der Beitrag fällt nur im Nachtschwerarbeitsmonat an“ ist ein Umkehrschluss (`Monat.lean`, `beitragMonat`, `beitragMonat_ohne_nsm`; Befund
und `site/befunde.md`).** Art. XI Abs 3 sagt „für jeden Nachtschwerarbeitsmonat“; ein „nur“ oder „sonst nicht“ steht nicht im Text. `beitragMonat false … = 0`
ist hart verdrahtet (`rfl`), im Docstring heißt es „sonst nicht“, der Befund sagt „fällt nur im Nachtschwerarbeitsmonat an“. Schweigen ist nicht „nein“
(AGENTS.md); Art. XIII Abs 11 (freiwillige Beiträge für Monate vor dem Kollektivvertrag) zeigt außerdem, dass das Gesetz Beiträge in weiteren
Konstellationen kennt (die dort genannten Monate sind allerdings solche „im Ausmaß nach Art. XI Abs. 6“). Vorschlag: Ergebnis `Option Nat`
(`none` = Abs 3 sagt dazu nichts) oder die Formulierung auf „Abs 3 begründet den Beitrag nur für Nachtschwerarbeitsmonate; zu anderen Monaten sagt
Abs 3 nichts“ ändern.

**K3-4: `meldefrist` ist eine Konstante, der Befund heißt „Verweis ins Leere“ (`Monat.lean`, `Meldefrist`, `meldefrist`, `meldefrist_nicht_bestimmbar`;
Fragen `frage_meldefrist`; `site/befunde.md`).**
(a) `meldefrist (_monat)` liest seinen Parameter nicht, ist eine Konstante, und der einzige Konstruktor `nichtBestimmbar` kann nie etwas anderes
liefern; `meldefrist_nicht_bestimmbar` ist `rfl`. AGENTS.md: „Ein Parameter, den die Funktion nicht liest, eine Konstante und eine Identität sind
kein Modell“, und Sätze, die nur eine Definition entfalten, stehen nicht als Schlüsselsatz in der Modultabelle oder im Befund. Hier steht
`meldefrist_nicht_bestimmbar` in der `Modultabelle`-Zeile von `Monat.lean` und in `site/befunde.md` als Schlüsselsatz (der Docstring weist den
Satz zwar als „ausgewiesen: folgt aus der Definition“ aus).
(b) Die Überschrift „Verweis ins Leere“ geht über das Geprüfte hinaus: gelesen sind nur die Fassungen 2008 bis 2015 und 2016 bis 2018 (gespeichert)
und die Gesamtfassung 2026 (nicht gespeichert); die Fassung von 1981 (die Zeit des Verweises), die Fassungen vor 2008 und 2019 bis 2026 und die
Übergangsbestimmungen sind nicht belegt. AGENTS.md 8a verlangt vor einer Fehler-Aussage die Fassungsgeschichte. Der Text von Art. VIII Abs 2 lit b
nennt „drei Tage“ selbst; ein früherer Wortlaut des § 33 ASVG mit drei Tagen würde den Verweis als dynamisch geändert, nicht als falsch erweisen.
Vorschlag: Überschrift zu „§ 33 Abs 1 ASVG nennt in den gelesenen Fassungen keine Frist von drei Tagen“, die Sätze als Befund mit Fassungsnachweis
(Dokumentnummern der gelesenen Fassungen), und `meldefrist` weglassen oder zu einer Funktion machen, die die beiden Lesarten (drei Tage ab Monatsende
nach dem Wortlaut des NSchG; sieben Tage nach § 33 Abs 1 ASVG) als Eingabe führt.

**K3-5: `leistungssache` folgert „mit rechtskräftiger Feststellung: entscheiden“ ohne Lesart-Vermerk (`Sonderruhegeld.lean`, `leistungssache`).**
Art. XII Abs 3 sagt: Das Vorliegen der Voraussetzungen darf „als Vorfrage nicht entschieden werden“; der Träger oder das Gericht hat „vielmehr“ die
Einleitung des Verfahrens zu beantragen und das eigene Verfahren auszusetzen. Eine Bedingung „wenn keine rechtskräftige Feststellung vorliegt“ steht
nicht im Text. Der Zweig `.entscheiden` bei vorliegender Feststellung ist ein Gegenschluss. Er ist vernünftig (Bindung an den Bescheid), aber nicht
ausdrücklich geregelt und nicht als Lesart ausgewiesen; der Docstring sagt „liegt keine … Feststellung vor, ist … zu beantragen“.
Vorschlag: im Docstring als Folgerung kennzeichnen oder den Ausgang `.entscheiden` als „Vorfrage entfällt (nicht geregelt, ob und wie)“ benennen.

### Klasse 4 (kleinere Unschärfen)

**K4-1: Z 6, `atemschutzZ6` (`Begriffe.lean`, Docstring).** Die Lesart nennt nur, dass `regelmaessig` für beide Alternativen gilt. Der Wortlaut lautet
„regelmäßig und mindestens während vier Stunden … Atemschutzgeräte … oder während zwei Stunden Tauchgeräte“; das „mindestens“ steht nur vor den vier
Stunden. Dass „während zwei Stunden“ im Modell „mindestens zwei Stunden“ bedeutet (`120 ≤ tauchMin`), steht nicht im Docstring (nur in `ABGLEICH.md`,
das nicht im Repository liegt). Ergänzen.

**K4-2: `abs5Anwendbar` und Befund `abs5_anwendbar_jahre` (`Monat.lean`).** Der Docstring fragt „In welchen Kalenderjahren kann der Satz … angepasst
werden?“ und setzt damit voraus, dass das Kalenderjahr das der Verordnung oder der Wirksamkeit ist; Art. XIII Abs 12 sagt nur, dass Abs 5 „in den
Kalenderjahren … nicht anzuwenden“ ist, und Abs 5 selbst verbindet Ergebnisse eines Geschäftsjahres mit der Wirkung ab dem Folgejahr (Satz 3).
Welches Jahr gemeint ist, ist offen; das ist nicht als Lesart genannt. Außerdem nennt der Befund „frei sind 1981 bis 1996“, obwohl Abs 5 das Geschäftsjahr
1981 ausdrücklich ausnimmt. Vorschlag: „im Modell: das Jahr, in dem der geänderte Satz gilt (Lesart)“ und „1981“ aus der Aufzählung streichen oder erklären.

**K4-3: RS0153231 (`Monat.lean`, Rechtsprechung).** Der Rechtssatz sagt nur, Art XI Abs 6 NSchG sei bei Schwerarbeitsmonaten nach § 1 Abs 1 Z 1
SchwerarbeitsV „nicht analog heranzuziehen“. Die Prosa fügt hinzu, er „verbiete, die Zusammenrechnung der Monate (12 in zwei, 18 in drei, 36 in sechs)
auf die Schwerarbeitsmonate zu übertragen“; welche Teile des Abs 6 gemeint sind, sagt der Rechtssatz nicht (Wortlauttreue bei Rechtssätzen). Kennzeichnen
als Folgerung oder kürzen.

**K4-4: Nicht genannte Treffer der Rechtsprechungsabfrage (`Begriffe.lean`, Abschnitt Rechtsprechung).** Die Abfrage `NSchG ArtVII` bei Vwgh hat 7 Treffer
ergeben (`jud-vwgh-text.txt`); genannt sind Ra 2019/11/0191 und 2011/11/0196. Nicht genannt sind VwGH 2012/11/0240 (zwei Rechtssätze zu Z 4:
Lärmexposition wird als Lärmexpositionspegel in dB je Arbeitstag gemessen, Messberichte zulässig) und VwGH Ro 2022/12/0031 (Z 5, 6 und 8 im Zusammenhang
mit der SchwerarbeitsV). Zu Z 4 und Z 6 steht deshalb in „Nicht modelliert“ „eine Entscheidung dazu wurde nicht gefunden“. Das stimmt für die Grenzfrage
(85 dB überschritten?), aber die gefundene Rechtsprechung zu Z 4 (Messgröße Lärmexpositionspegel) und Z 6 gehört in die Quellenliste, mit dem Vermerk,
was sie nicht entscheidet.

**K4-5: Spannungseintrag zu Z 3 (`Begriffe.lean`, `## Spannungen`).** Der Eintrag selbst sagt, dass RS0125486 die Frage nicht entscheidet („sagt der
Rechtssatz nicht“), also keine Rechtsprechung dem Wortlaut gegenübersteht. Nach AGENTS.md (4, Punkt 8) ist das eine Wortlautfrage ohne eigenen
Rechtssatz und gehört als Aufzählung unter „**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):“, nicht als `###`-Eintrag mit „Art: Ergänzung“.

**K4-6: `anspruch_monoton` und Befund (`Sonderruhegeld.lean`; `site/befunde.md`).** „Mehr Alter, der Anspruch bleibt“ gilt im Modell für alle Alter; das Gesetz
lässt in Art. X Abs 4 Z 2 bis 4 ab 60/55 und 65/60 die Alterspension „anstelle des Sonderruhegeldes“ gebühren. Das Modell sagt in „Nicht modelliert“, dass Abs 4
nicht modelliert ist, aber der Befund und der Satzname lassen offen, dass „Anspruch auf Sonderruhegeld dem Grunde nach nach Abs 1“ gemeint ist. In `site/befunde.md`
(„im Modell“) und im Befund-Absatz „Anspruch“ durch „Anspruch nach Abs 1 (ohne Abs 4)“ ersetzen.

**K4-7: Feuerwehr-Befund als Allaussage (`Begriffe.lean`, Befund „Feuerwehr: feststehende Mängel schlagen die offene Haupttätigkeit“).** „Unter 360 Dienstminuten
oder ohne Schichtdienst ist das Ergebnis nein, auch wenn die Haupttätigkeit offen ist“ ist eine Allaussage; `feuerwehr_grenzen` beweist sie nur an den Beispielen
359/true/offen und 360/false/offen. Ein Allsatz (`∀ m w, m < 360 → feuerwehrNachtschwerarbeit m s w = .nein`) fehlt; sonst „zum Beispiel“ schreiben.

**K4-8: `randausfall` (`Monat.lean`, `nachtschwerarbeitsmonat`).** Eingabe `randausfall` überstimmt als Bool bedingungslos: `nachtschwerarbeitsmonat true false true ⟨0, 0, 0, 0, 0, 0⟩ = true`.
Satz 3 verlangt, dass die sechs Tage „nur deswegen“ nicht erreicht werden, weil die Arbeit nicht am Ersten begann oder am Letzten endete (also dass
Nachtschwerarbeit am Monatsrand lag). Die Kausalität („nur deswegen“) ist eine Wertung des Aufrufers und im Docstring nicht als solche ausgewiesen; ob Satz 3 die Pflichtversicherung
verlangt, ist unmarkiert. Docstring ergänzen, dass `randausfall` vom Aufrufer zu beurteilen ist, und ein Gegenbeispiel (null Tage) als Warnung aufnehmen.

**K4-9: Abs 5 und Hundertsatz als `Nat` (`Monat.lean`, `beitragHundertstelCent`, `aenderungBeachtlich`).** Der Satz ist ganzzahlig in vH. Eine Verordnung nach Abs 5 könnte
einen Satz mit Dezimalstellen setzen; Hundertstelcent wären dann nicht mehr exakt. Im Docstring „der Satz ist ganzzahlig, Annahme“ ergänzen.

**K4-10: Fall und Fragen (`Faelle/Nachtschwerarbeit.lean`, `Fragen/Nachtschwerarbeit.lean`).**
(a) Der Fall sagt „(in der engen wie in der weiten Lesart)“, aber `belastungen` verwendet nur `kuehlraumEng`; die weite Lesart folgt aus `kuehlraum_eng_impliziert_weit`, ist im Satz
`fall_nachtschwerarbeit` aber nicht bewiesen. Entweder zweite Belastung mit `kuehlraumWeit` ergänzen oder auf den Satz verweisen.
(b) Der Fall (Frau, 1974 geboren, 52 Jahre) und die Frage `frage_sonderruhegeld_frau` stellen die Altersgrenze 52 ohne den Vorbehalt dar, den `Sonderruhegeld.lean` im Kopf macht (Auswirkung der
Anhebung der Frauen-Altersgrenzen nicht geprüft); der Fall ist ein Gegenwartsfall (Stichtag 2026). Den Vorbehalt in Fall und Frage wiederholen („nach dem Wortlaut von Art. X Abs 1“).
(c) Die Grenze `55110` Cent steht in Fall und Fragen ohne den Vermerk „Beispielwert, nicht aus dem RIS gelesen“ (der nur in `beispielMann` steht); sie wird in diesen Fällen nicht gebraucht (nicht erwerbstätig), sollte aber so kommentiert sein.

**K4-11: Zitatformen (`Begriffe.lean`).** In Zeile 54 steht „Schwerarbeit“ (eigener Begriff) in „…“, in den Befunden steht ein wörtlicher Normteil („ständige Wechsel zwischen solchen Kühlräumen
und sonstigen Arbeitsräumen“) in ‚…‘. Hausstil: „…“ nur für Normwortlaut, ‚…‘ für eigene Begriffe; hier vertauscht.

**K4-12: Überschuss in der Prosa zu VwGH 2011/11/0196 (`Begriffe.lean`, Rechtsprechung).** „Darum sind Z 7 und die übrigen Belastungen ohne Zahl Wertungen des Aufrufers“: Der Rechtssatz
sagt nur, dass detaillierte Feststellungen erforderlich sind; dass deshalb die Belastungen Wertungen im Modell sind, ist Modellentscheidung, nicht Folge des Rechtssatzes. „Darum“ in „Das Modell führt sie deshalb als Wertung“ ändern.

## Weitere Prüfungen ohne Fund

* **Rechtssatz-Zitate in »…«:** RS0125486, RS0051351 (erster Satz), RS0115904 (mit […] gekürzt), RS0153231, VwGH Ra 2019/11/0191 (L01, L02, L03) und 2011/11/0196 (X02) stimmen wörtlich mit
  den gespeicherten Rechtssatztexten überein; Geschäftszahlen, Datum und ECLI stimmen. Die Instanzen sind richtig (OGH, VwGH). Die Aussage zu Ra 2019/11/0191 L01 („bei nur einem Arbeitsverhältnis“)
  ist die Reichweite des Rechtssatzes (einziges Arbeitsverhältnis).
* **Wertung statt Bool:** Alle Eingaben, die eine Wertung sind (`bereitschaftErheblich`, `haupttaetigkeit`, Belastungen), sind `Wertung`; `Belastungen` hat nur die Voreinstellung `.offen`;
  Tatsachen (`schichtdienst`, `erwerbstaetig`, `pflichtversichert`) sind Pflichtfelder; keine `Bool := true/false`-Voreinstellungen. Die Verknüpfungen sind Kleene (`und`/`oder`/`nicht`); „feststehend schlägt offen“
  ist für Nachtarbeit und Feuerwehr bewiesen (`unter_sechs_stunden_keine_nachtarbeit`, `nachtschwerarbeit_ohne_nachtarbeit_nein`, `feuerwehr_grenzen`), Monotonie bewiesen.
* **Hundertstelcent:** `beitragHundertstelCent` und `ersatzHundertstelCent` sind exakt (keine Rundung); die Umrechnung in Cent in den Beispielen ist richtig.
* **Fragen:** `frage_nachtarbeit_sechs_stunden` (0:01 bis 6:01 = 359 Minuten), `frage_nachtschwerarbeitsmonat` (5 + 7 = 12; 5 + 6 = 11; mit 7 im zweiten Vormonat 5 + 6 + 7 = 18),
  `frage_nachtschwerarbeitsbeitrag` (80 Euro), `frage_sonderruhegeld_frau` (52 / 51 Jahre; 180 / 179 Monate; Mann 56) stimmen mit Sätzen und Gesetzestext überein. Fachbegriffe (Kalendermonat, Nachtschwerarbeitsmonat, Beitragsmonate) werden gesetzesgemäß verwendet.
* **Fall:** Jänner 9, Februar 4, März 8, April 5: Jänner ja (≥ 6), Februar ja (4 + 9 = 13), März ja (8), April ja (5 + 8 = 13); mit März 5: April 5 + 5 = 10, mit Februar 14 < 18, nein. 2 vH von 3.200 Euro = 64 Euro. Alle Sätze stimmen.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 12

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K2-1 | Docstring und Eingabeeinheit geändert (`laermAndauerndZ4`). |
| K3-1 | Zehntel-dB und Zehntelgrad. |
| K3-2 | `nachtschwerarbeitsmonatW` über beide Lesarten (`nsm_lesarten_abweichung`). |
| K3-3 | `beitragMonat` gibt `none`, wenn Abs 3 nichts sagt. |
| K3-4 | `meldefrist` entfernt, Befund eingeschränkt. |
| K3-5 | Ausgang `feststellungLiegtVor`, als nicht ausdrücklich geregelt beschrieben. |
| K4-1 bis K4-3, K4-6 bis K4-12 | Docstrings, Befunde, Fragen und Fall geändert; `abs5Gesperrt` ersetzt `abs5Anwendbar`; Allsatz zur Feuerwehr. |
| K4-4 | VwGH 2012/11/0240 und Ro 2022/12/0031 genannt. |
| K4-5 | Als Wortlautfrage geführt. |
