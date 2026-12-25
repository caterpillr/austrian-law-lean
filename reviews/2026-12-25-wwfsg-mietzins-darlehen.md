# Review: WWFSG Mietzins, Darlehenskündigung und Darlehensverkauf (§§ 13, 14, 62 bis 66, 70)

## Was geprüft wurde

* `AustrianLawLean/WWFSG/Mietzins.lean`, `WWFSG/Darlehenskuendigung.lean`, `WWFSG/Veraeusserung.lean`, `Fragen/WWFSGMietzins.lean`.
* Zuerst wurden der Gesetzestext (§§ 2, 13, 14, 62, 63, 63a, 64, 65, 66, 70, 79) und die Fragen ohne Antworten gelesen und eigene
  Antworten samt Grenzfällen notiert, danach der Code.
* Frühere Fassungen im RIS: § 63 (Stichtage 1. 6. 2018, 1. 1. 2020, 1. 6. 2024), § 64 (1. 6. 2015), § 13 (1. 1. 2020),
  § 63a (1. 6. 2024: keine Fassung). Dazu § 15a MRG und § 2 1. COVID-19-Justiz-Begleitgesetz.
* Rechtsprechung: Norm `WWFSG §64` (Justiz, fünf Rechtssätze) und Norm § 70 (VfGH, ein Rechtssatz) erneut abgefragt. Die
  wörtlichen Zitate aus RS0119201 und RS0131182 stimmen.
* Von den als ohne Wirkung eingestuften Paragraphen wurden §§ 15, 29 und 77 nachgelesen (Funde 11 und 17; § 77 ohne Fund).
* Die Gesetzeszitate in den drei Modulköpfen wurden mechanisch mit dem Normtext verglichen, ohne Abweichung.
* Nicht geprüft: Build und Gate (kein Lauf); Übergangsbestimmungen der Novellen im Landesgesetzblatt.

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: fehlende Voraussetzung oder überzogene Aussage. Klasse 3: kleiner.

| Nr | Klasse | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Fragen/WWFSGMietzins.lean`, `stadt_wien_2024` | Die Frage „Gilt dasselbe auch … 2024?“ knüpft an die Antwort „Nein“ von `stadt_wien_2026` an. Geantwortet wird „Ja, der Grund lag damals vor“, also das Gegenteil von „dasselbe“. Der Satz selbst (`some .ja`) ist richtig. | „**Antwort:** Nein. 2024 gab es die Ausnahme für die Stadt Wien noch nicht; damals lag ein Grund vor, den der Vertrag vorsehen musste.“ |
| 2 | 1 | `WWFSG/Mietzins.lean`, `evbNeubauZulaessig`, `evbAltZulaessig`, `evbSanierungZulaessig` | § 64 Abs 3 mindert den „Mietzins nach §§ 62, 63 und 64 Abs. 2“ um 25 vH. Lesart (4) sagt das auch für den Betrag nach § 63 Abs 2, aber keine der drei Funktionen kennt die Befristung. `evbNeubauZulaessig` mit 51,80 Euro für 70 m² gibt `some true`, befristet wären höchstens 38,85 Euro zulässig. `passt` rechnet ausdrücklich ohne diesen Betrag. | Allen drei Funktionen die `Befristung` geben (`abschlagGilt`, Faktor 3/4), mit Grenzbeispielen auf beiden Seiten; Frage dazu passt zu `befristet_voll`. |
| 3 | 1 | `Mietzins.lean`, `zaehlerLesarten`, `hoechstmietzinsZulaessig` | Der in der Zusicherung erklärte niedrigere Betrag wird nie wertgesichert. Er steht im ersten Satz des Abs 1, den Abs 3 wertsichert; der Text lässt offen, ob sich auch der erklärte Betrag ändert. Die Lesart ist nirgends genannt. Beispiel: erklärt 4,00 Euro, Index × 1,3, 70 m², 300 Euro: Modell `nein`, mit Wertsicherung (364 Euro) zulässig. | Beide Lesarten rechnen (`z` fest und `z · indexNeu / indexBasis`), dazwischen `offen`; als Lesart im Kopf nennen. |
| 4 | 1 | `Mietzins.lean`, `zuschlagProzent` | Zusicherung vor 2025 und gewährter Nutzflächenzuschlag ergeben 0 vH und damit ein festes `nein` (Beispiel im Modul mit Zusicherung 2024). § 63 Abs 1 Satz 3 knüpft nicht an den Tag der Zusicherung an, und die Übergangsbestimmungen sind laut Kopf nicht gelesen. Bei 4,97 Euro führt dieselbe Ungewissheit zu `none`. | Liegt der Betrag nur mit Zuschlag unter der Grenze und ist die Zusicherung älter als 2025: `offen` (oder `none`). |
| 5 | 1 | `Mietzins.lean`, `evbSanierungZulaessig`, `evbNeubauZulaessig`, `evbAltZulaessig` | Ohne Deckungsmiete ist jeder Betrag `false`. § 64 Abs 2 regelt nur den Fall der Deckungsmiete und lässt §§ 18 ff MRG und die Erhöhung nach § 14 Abs 2 bis 4 WGG ausdrücklich unberührt. Alle drei Funktionen antworten außerdem ohne Förderungsdauer mit ja/nein, obwohl der Text „auf Förderungsdauer“ sagt und `hoechstmietzinsZulaessig` dort `none` gibt (RS0119201). | `Option`: `none` ohne Deckungsmiete und außerhalb der Förderungsdauer; Eingabe `inFoerderungsdauer`. |
| 6 | 2 | `Darlehenskuendigung.lean`, `Grund1.zahlung`, `grundVorhanden1` | Z 1 verlangt „trotz Gewährung einer angemessenen Frist“. Ob die Frist abgelaufen ist, ist keine Eingabe: Während der laufenden Nachfrist gibt `.zahlung true .ja .nein false` schon `.ja`. | Feld `fristAbgelaufen : Bool`; Beispiel auf beiden Seiten. |
| 7 | 2 | `Darlehenskuendigung.lean`, `zweiteWohnung` | Der Grundtatbestand der Z 3 (bisherige Wohnung entgegen § 21 Abs 3 WBFG 1984 nicht aufgegeben oder andere geförderte Wohnung erworben) ist weder Eingabe noch ausgewiesene Annahme: Androhung plus Zeitablauf genügt für `.ja`. Der Fall ohne Mietwohnung (keine Androhung nötig) fehlt auch unter „Nicht modelliert“. | Eingabe `tatbestandZ3 : Wertung`, mit `und` verknüpfen; Eigentumsfall nennen oder modellieren. |
| 8 | 2 | `Mietzins.lean`, `heimObergrenzeZaehler` | § 63a Abs 1 („wenn in der Zusicherung nicht ein niedrigerer Betrag als höchstzulässig erklärt wurde“) fehlt, ebenso „auf Förderungsdauer“. Der Zähler wird als Höchstbetrag ausgegeben. Anders als bei § 63 wird auch der Tag der Zusicherung nicht geprüft, obwohl § 63a neu ist und die Übergangsbestimmungen nicht gelesen sind. „Nicht modelliert“ nennt § 63a Abs 2, während der Docstring die Wertsicherung „über § 63a Abs 2“ rechnet. | Eingaben für erklärten Betrag, Förderungsdauer und Zusicherungstag, oder alle drei als Grenze im Docstring und unter „Nicht modelliert“ nennen. |
| 9 | 2 | `Mietzins.lean`, `passt`, `zaehlerLesarten` | Der Baugruppenzuschlag wird auch auf den erklärten niedrigeren Betrag der Zusicherung aufgeschlagen. Lesart (1) und (2) sagen dazu nichts. | Als Lesart nennen oder beide Rechnungen mit `offen` dazwischen. |
| 10 | 2 | `Mietzins.lean`, `rueckforderungUnverjaehrt` | Die Hemmung des § 2 1. COVID-19-Justiz-Begleitgesetz (bis 30. 4. 2020, für Klagen und Anträge bei Gericht) fehlt und ist nicht als Grenze genannt. Für einen Beginn vor Mai 2020 kann `.nein` falsch sein (Beginn 2. 1. 2018, Antrag 1. 2. 2021). Ob sie auch für den Antrag bei der Schlichtungsstelle gilt, wurde nicht geprüft. | Für solche Fälle `offen`, oder unter „Lesarten und Annahmen“ und im Docstring ausschließen. |
| 11 | 2 | `Mietzins.lean`, `Lage.inFoerderungsdauer`, Kopf | § 29 Abs 4a: Für bestimmte Wohnungen (§ 2 Z 6 lit e) gelten bei Nichtinanspruchnahme oder vorzeitiger Rückzahlung die §§ 62 und 63 weiter (Bedingung der Zusicherung). Wer nach vorzeitiger Rückzahlung `false` eingibt, erhält `none`. § 29 ist nicht nur Verfahren. | Im Docstring des Feldes und unter „Nicht modelliert“ nennen. |
| 12 | 2 | `Fragen`, `evb_ohne_vereinbarung`; `Mietzins.lean`, Abschnitt Rechtsprechung | Die Frage nennt keine Deckungsmiete; das „Nein“ gilt nur für diesen Betrag nach § 64 Abs 2. Die Erhöhung nach § 14 Abs 2 bis 4 WGG bleibt nach § 64 Abs 2 unberührt. Bei RS0128965 fehlt, dass es um das Verhältnis zum WGG geht. | „Nein, wenn es um den Betrag zur Deckungsmiete geht …; Erhöhungen nach MRG oder WGG sind davon nicht erfasst.“ |
| 13 | 2 | `Mietzins.lean`, `tilgungAusweisbar` | „Ein Tilgungsbetrag darf nur ausgewiesen werden, wenn … alles aus Eigenmitteln …“ ist zu weit: § 66 Z 1 lässt die Tilgung der Darlehen als Ausgabe zu. | „Ein Betrag für die Tilgung der Eigenmittel (§ 66 Z 2) …“. |
| 14 | 2 | `Darlehenskuendigung.lean`, `kuendigungsfrist_mindestens_sechs` | Name, Docstring und Modultabelle versprechen die Mindestfrist. Bewiesen sind `6 ≤ max n 6` (ohne Bezug zu `fruehestesEnde`) und ein einzelnes Datum. | Satz über `fruehestesEnde`: für alle `n` gleich `plusMonate zugang (max n 6)` mit `6 ≤ max n 6`, besser eine Ordnungsaussage gegen `plusMonate zugang 6`; sonst Name und Docstring abschwächen. |
| 15 | 2 | `Veraeusserung.lean`, Befund „Wofür die 75 vH …“, Docstring `jedenfallsAngemessen` | „Er kann nur lit c oder alle drei Buchstaben der Z 2 meinen“: Der Satz könnte nach seiner Stellung auch den ganzen Abs 2 (also auch Z 1) meinen. Außerdem gilt nicht „nach beiden Lesarten“ für jeden Mietgegenstand 75 vH: Nach der Lesart „nur lit c“ nur bei WFG 1984. | Dritte Lesart nennen (bei Z 1 mit 70 vH nach 25 Jahren dann `offen`) oder begründen, warum sie ausscheidet; Docstring: „Nach 25 Jahren werden beide Lesarten gerechnet.“ |
| 16 | 2 | `Darlehenskuendigung.lean`, `Grund1.verletzung` | Z 6 („nicht ausreichend“) und Z 8 („in zumutbarem Umfang“) enthalten Wertungen, die als `Bool` eingegeben werden. | `verletzung (nichtErfuellt : Wertung)`. |
| 17 | 3 | `Darlehenskuendigung.lean`, „Nicht modelliert“ | § 15 Abs 2 Z 2 (Rückforderung des nichtrückzahlbaren Beitrags unter sinngemäßer Anwendung des § 13) fehlt, weder modelliert noch genannt. | Unter „Nicht modelliert“ nennen oder wie `baukostenzuschussRueck` abbilden. |
| 18 | 3 | `Darlehenskuendigung.lean`, `rueckzufordern` | Eine Zahlung am Tag des Eintritts gilt als nicht „nach Eintritt“; die Lesart ist nicht ausgewiesen. | Unter Lesarten nennen. |
| 19 | 3 | `Darlehenskuendigung.lean`, `fristVersaeumt` | Mit `erledigt = some e` wird `tag` nicht gelesen: Liegt `tag` vor dem Fristende und `e` danach, ist das Ergebnis `.ja`, obwohl die Frist am `tag` nicht abgelaufen ist. | `e` nach `tag` wie nicht erledigt behandeln. |
| 20 | 3 | `Darlehenskuendigung.lean`, `antragVersaeumt` | Z 4 verlangt Anträge und Errichtung der Urkunden; die Eingabe und der Docstring kennen nur den Antrag. | Docstring: „Tag, an dem Anträge und Urkunden vorliegen“. |
| 21 | 3 | `Darlehenskuendigung.lean`, Befund zu `ausnahme_neu_ab_2025` | Der Befund spricht von den neuen Ausnahmen (lit c bis e), der Satz zeigt nur die Stadt Wien. Lesart (3) schreibt „Z 5 Abs 1“ statt „Abs 1 Z 5“. | Satz um lit c und e erweitern; Schreibweise richtigstellen. |
| 22 | 3 | `Mietzins.lean`, `evbAltZulaessig` | `richtwertCent`: § 15a Abs 3 Z 2 MRG ist der Kategoriebetrag B, kein Richtwert. | In `kategorieBetragBCent` umbenennen. |
| 23 | 3 | `Mietzins.lean`, `hoechstmietzins_monoton_miete` | Der Docstring sagt „Ist ein Mietzins zulässig …“; bewiesen ist die Monotonie nur für `passt`, nicht für `hoechstmietzinsZulaessig`. | Docstring auf `passt` beschränken. |
| 24 | 3 | `Mietzins.lean`, `Lage.baugruppenZuschlag`, `sperre20Jahre` | „Zuschlag der Förderstelle“: Der Text nennt nicht, wer die Höhe bestimmt. Das `offen` am 20. Jahrestag ist eine Lesart, die unter „Lesarten und Annahmen“ fehlt. | Wort streichen; Lesart nennen. |
| 25 | 3 | `Mietzins.lean`, `binnenFoerderungsdauer` | § 64 Abs 6 Satz 3 (Geltendmachung nach § 16 Abs 8 MRG bleibt unberührt, sofern sie den Mieter begünstigt) ist weder zitiert noch unter „Nicht modelliert“ genannt; ein `.nein` kann als Verlust des Anspruchs gelesen werden. | Im Docstring nennen. |

## Ohne Fund

Die Arithmetik von `passt` (Einheiten, Befristungsfaktor, Zuschlag, 347,90 / 347,91 und 260,92 / 260,93 Euro), der nicht
wertgesicherte Hochhauszuschlag, die Grenze der Hälfte bei § 63a, der zehnte Jahrestag bei § 62 Abs 3, die sechs Monate der
§ 13 Abs 2 Z 3 bis 5 an den geprüften Tagen, die offene Lesart zu § 13 Abs 5, die Prozentsätze des § 70 Abs 2 an beiden Seiten
und `nie_nein`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Nr | Was geschehen ist |
|---|---|
| 1 | Antwort berichtigt (»Nein«). |
| 2 | `Befristung` als Eingabe aller drei Funktionen, Beispiel 38,85 Euro. |
| 3 | Erklärter Betrag fest und wertgesichert gerechnet, dazwischen `offen`. |
| 4 | Zuschlag bei Zusicherung vor 2025 `offen` (`zuschlagSicher`, `zuschlagMoeglich`). |
| 5 | `Option Bool`; `none` ohne Förderungsdauer bzw. ohne Deckungsmiete. |
| 6 | Feld `fristAbgelaufen`. |
| 7 | Eingabe `tatbestand`; Eigentumsfall unter »Nicht modelliert«. |
| 8 | Förderungsdauer, Zusicherungstag und erklärter Betrag als Eingaben (`none`). |
| 9 | Als offene Lesart (1): erklärter Betrag ohne Zuschlag in der strengen Rechnung. |
| 10 | Knapp nach Ende einer 2020 laufenden Frist `offen`, Lesart (5). |
| 11 | Im Modulkopf unter »Nicht modelliert« (§ 29 Abs 4a). |
| 12 | Frage auf den Deckungsmiete-Betrag beschränkt. |
| 13 | Docstring auf Eigenmittel (Z 2) beschränkt. |
| 14 | Satz jetzt über `fruehestesEnde`. |
| 15 | Drei Lesarten gerechnet, Befund angepasst. |
| 16 | `verletzung` ist `Wertung`. |
| 17 | Unter »Nicht modelliert«. |
| 18 | Lesart (5) im Darlehensmodul. |
| 19 | Handlung nach `tag` zählt am `tag` nicht; Beispiel. |
| 20 | Docstring: Anträge und Urkunden. |
| 21 | Satz um lit c und e erweitert, Schreibweise berichtigt. |
| 22 | Umbenannt in `kategorieBetragBCent`. |
| 23 | Docstring auf `passt` beschränkt. |
| 24 | »Förderstelle« gestrichen, 20. Jahrestag als Lesart (6). |
| 25 | Unter »Nicht modelliert« (§ 64 Abs 6 Satz 3). |
