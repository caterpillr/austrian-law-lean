Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Claude-Subagenten.

# Review: AlVG `LeistungshoeheAllaussagen` (§§ 20, 21a AlVG) und zugehörige Fragen

Geprüft: `AustrianLawLean/AlVG/LeistungshoeheAllaussagen.lean`, `AustrianLawLean/Fragen/LeistungshoeheAllaussagen.lean`, gegen die Definitionen und den Zitatkopf von `AustrianLawLean/AlVG/Leistungshoehe.lean` (Wortlaut dort; kein RIS-Abruf, kein Netz). Beide Module sind gebaut (`.olean` vorhanden), die Beweise gelten also. Alle Sätze habe ich von Hand nachgerechnet; alle Zahlenbeispiele in den Fragen und Docstrings stimmen (4400 + 681 = 5081 > 4667; 3600: soweit 1067, ganzOderGar 681; 227 · 1002 = 227,454 gerundet 227; 227 · 1004 = 227,908 gerundet 228; 90 · 10000 bei 31 Tagen; 45000 ≤ 55110).

Gesamturteil: Keine Fehler in Recht oder Ergebnis (Klasse 1). Die Beweise tragen ihre Aussagen. Es bleibt eine Lesart, die als Tatsache statt als Lesart dasteht (Klasse 2), mehrere Stellen, an denen Name, Kopf oder Frage mehr oder anderes sagen als der Satz (Klasse 3), und Kleinigkeiten (Klasse 4). Schweigen des Textes wird nirgends als „nein“ gelesen; die Sätze zu Bool-Eingaben (`zuschussTraeger`, `zuschussAnderer`) bilden nur ausdrückliche Satzbedingungen ab.

## Klasse 1 (falsches Recht oder falsches Ergebnis)

Keine.

## Klasse 2 (Lesart als Tatsache, Verstoß gegen die Regel „Offene Lesarten nicht im Code entscheiden“)

**2.1 `schulungszuschlag_dreifach_nicht_gedeckelt` (AlVG/LeistungshoeheAllaussagen.lean; Kopf, Abschnitt „Was bewiesen ist“; `frage_ueber_grenze` in Fragen/LeistungshoeheAllaussagen.lean).**
Der Satz beweist, dass das Modell das Dreifache (Satz 2) nie an den Grenzbetrag bindet. Das ist eine Lesart des Satzbaus („soweit dadurch“ in Satz 3 bezieht sich auf das Fünffache); im Wortlaut von Satz 2 steht keine Grenze, aber auch kein Ausschluss. Eine dritte Lesart (die Grenze deckelt auch das Dreifache, wenn das Arbeitslosengeld schon darüber liegt) ist mit `GrenzLesart` nicht darstellbar; beide Konstruktoren verdrahten das Dreifache fest. Der Docstring nennt das als Tatsache („Der Text bindet nur das Fünffache an den Grenzbetrag (Satz 3 gegenüber Satz 2)“), der Kopf fett als „Die Grenze gilt nur für das Fünffache“, und `frage_ueber_grenze` antwortet „Ja“ ohne Vorbehalt.
Vorschlag: Docstring, Kopf und Frage als „Lesart des Satzbaus (nicht entschieden durch Rechtssatz oder Materialien)“ kennzeichnen und den Unterschied zeigen („nach der Gegenlesart wäre bei 44,00 € Arbeitslosengeld höchstens der Rest bis zur Grenze, hier 2,67 €, oder gar nichts zu zahlen“; als Beispielrechnung ohne Modell, oder als weiteren Konstruktor `GrenzLesart.auchDreifach`, falls gewollt). Der Hinweis in `Leistungshoehe` (Abschnitt „Wortlautfragen“) nennt die Lesarten für das Fünffache, nicht diese Frage; dort ebenfalls ergänzen oder auf diesen Satz verweisen. In der Frage statt „Ja.“ besser „Ja, nach der im Modell fest verdrahteten Lesart …“ mit dem Satz, dass der Text die Frage nicht ausdrücklich beantwortet.

## Klasse 3 (Name, Kopf oder Frage sagt mehr oder anderes als der Beweis)

**3.1 `frage_ueber_grenze` (Fragen/LeistungshoeheAllaussagen.lean): Frage und Satz passen nicht zusammen.**
Die Frage nennt „mein Arbeitslosengeld liegt schon über dem Grenzbetrag“. Der Satz hat die Voraussetzung `g < a + 3 * z` (Arbeitslosengeld plus Dreifaches über der Grenze), und das Beispiel hat 44,00 € Arbeitslosengeld, also unter dem Grenzbetrag 46,67 €. Wer wirklich über 46,67 € liegt, ist ein Sonderfall, den nur die Voraussetzung (a > g ⇒ g < a + 3z) deckt, nicht das Beispiel.
Vorschlag: Frage umformulieren („Mein Arbeitslosengeld plus der dreifache Zuschlag würde die Grenze von 46,67 € überschreiten“) oder ein zweites Beispiel mit a > g (etwa 4800) in die Konjunktion aufnehmen.

**3.2 `schulungszuschlag_dreifach_nicht_gedeckelt` (Name).**
Der Name behauptet „nie gedeckelt“, der Satz beweist nur den Fall `g < a + 3 * z`. Wahr ist mehr (in beiden Lesarten ist das Ergebnis ab zwölf Monaten ohne Zuschuss immer mindestens `3 * z`), aber das ist nicht bewiesen.
Vorschlag: Zusätzlich den Satz „ab zwölf Monaten ohne Zuschuss gilt `3 * z ≤ schulungszuschlag l z g a .abZwoelfMonate false false`“ beweisen (alle Eingaben, gleiche Taktik) und den bestehenden Satz entweder so umbenennen (`…_dreifach_bei_ueberschreitung`) oder den neuen als Schlüsselsatz führen.

**3.3 `schulungszuschlag_stufen_geordnet` (Kopf) .**
Der Kopf sagt „mit höherer Dauerstufe nie weniger“ ohne Einschränkung, der Satz gilt nur ohne Zuschuss (`false false`; der Docstring sagt das richtig). Mit Zuschuss gilt es ebenfalls, ist aber nicht bewiesen.
Vorschlag: Im Kopf „ohne Zuschuss“ ergänzen oder die Aussage auf alle `t b` verallgemeinern.

**3.4 `schulungszuschlag_lesarten_gdw` (Kopf gegenüber Docstring).**
Der Kopf lässt „ab zwölf Monaten ohne Zuschuss“ weg (steht nur im Docstring), der Docstring nennt „Zuschlag nicht null“ als Nebenbedingung. Die Hypothese `0 < z` wird im Beweis nicht gebraucht (bei `z = 0` sind beide Seiten falsch und der Satz bliebe wahr); sie ist harmlos, aber überflüssig.
Vorschlag: Kopf ergänzen („ab zwölf Monaten, ohne Zuschuss“); `hz` streichen oder im Docstring erklären, warum sie dasteht.

**3.5 `schulungszuschlag_soweit_summe_unter_grenze` (Kopf).**
Der Kopf formuliert „passt das Dreifache unter die Grenze, bleibt die Summe unter ihr“, ohne „nach der Lesart ‚soweit‘“ und mit „unter“ statt „höchstens“ (der Satz beweist `≤ g`, und Satz 3 sagt „nicht überschritten“). Der Satz gilt übrigens auch für `ganzOderGar` (nicht bewiesen).
Vorschlag: „bleibt die Summe nach der Lesart ‚soweit‘ höchstens gleich der Grenze“.

**3.6 `schulungszuschlag_dreifach_nicht_gedeckelt` (Docstring).**
„Passt das Arbeitslosengeld plus Dreifaches nicht unter den Grenzbetrag“: Die Voraussetzung ist `g < a + 3z`, also „übersteigt den Grenzbetrag“. Bei Gleichheit passt es unter die Grenze („nicht überschritten“), und die Voraussetzung ist falsch.
Vorschlag: „übersteigt das Arbeitslosengeld plus Dreifaches den Grenzbetrag“.

**3.7 `frage_nebenverdienst_unter_grenze` (Fragen/LeistungshoeheAllaussagen.lean).**
Die Antwort beginnt mit „Nein“, ist aber nur unter der Bedingung richtig, dass das Nettoeinkommen die Geringfügigkeitsgrenze nicht übersteigt; der Beispielwert für die Grenze (551,10 €) ist ausdrücklich als Beispiel bezeichnet, damit fehlt für „Nein“ die Feststellung der wirklichen Grenze. Die Antwort sagt auch nichts dazu, dass die Frage nur den Teil „Anrechnung nach § 21a“ betrifft und andere Gründe für eine Kürzung (etwa ob die Erwerbstätigkeit die Arbeitslosigkeit berührt) nicht modelliert sind (`Nicht modelliert` in `Leistungshoehe` führt sie nicht auf). Nach der Hausregel „kein Beispiel legt ein Ergebnis fest, das der Text offen lässt“ besser „Offen, solange die Grenze nicht feststeht; im Modell: Nein, wenn …“.
Vorschlag: Antwort beginnen mit „Nein, soweit § 21a betroffen ist, wenn das Nettoeinkommen die Geringfügigkeitsgrenze (Eingabe, § 5 Abs 2 ASVG) nicht übersteigt“; Satz „Andere Vorschriften des AlVG sind nicht modelliert“ ergänzen. Die Frage nennt 450 € als Nettoeinkommen; im Beispiel `45000 ≤ 55110`. Das Beispiel passt, aber der Satz in der Antwort „für jedes Nettoeinkommen bis zur Grenze null“ ist die Zählerseite (siehe 4.2).

## Klasse 4 (Prosa, kleine Ungenauigkeiten)

**4.1 `anpassung_je_jahr_gerundet_unterscheidet` (Docstring).**
„Gesamtfaktor 1,004“: das Produkt zweier Faktoren 1,002 ist 1,004004. Das Beispiel stimmt trotzdem (227 · 1,004004 = 227,909, ebenfalls 228), aber der Wert 1004 ist selbst gerundet und der Unterschied ist damit nicht allein der Rundung je Jahr zuzuschreiben.
Vorschlag: „(Gesamtfaktor 1,004004, auf Tausendstel 1,004; mit 1,004004 ergibt sich ebenfalls 228)“ oder ein Beispiel, bei dem der Gesamtfaktor in Tausendsteln exakt ist (etwa Faktoren 1100 und 1100: 227 → 250 → 275 gegen 227 · 1,21 = 274,67 → 275; dort kein Unterschied) — also das Beispiel behalten und den Satz nennen.

**4.2 `anrechnungTag_null_gdw`, `nach_anrechnung_*` und Kopf („Anrechnung ist genau dann null“).**
Bewiesen ist die Aussage über den Zähler; der Bruch ist nur für einen Monat 1 bis 12 definiert (Nenner `100 * tageImMonat`, bei Monat außerhalb 1 bis 12 ist der Nenner 0).
Vorschlag: Im Kopf „der Zähler der Tagesanrechnung“ schreiben oder `1 ≤ m ≤ 12` als Voraussetzung ergänzen und `anrechnungTag_nenner_mindestens` dort verwenden.

**4.3 `anrechnungTag_tage_monoton` (Name und Docstring).**
Der Satz sagt, dass die Anrechnung mit mehr Tagen nie steigt (antiton in der Zahl der Tage); der Name „monoton“ ist missverständlich, und der Docstring „(Zähler · Nenner' gegen Zähler · Nenner)“ nennt die Seiten nicht in der Reihenfolge der Formel (die Formel ist `Z · N ≤ Z · N'`). „Für jedes Jahr und jeden Monat“ umfasst auch ungültige Monate (Nenner 0); die Aussage ist dort inhaltsleer.
Vorschlag: Umbenennen in `anrechnungTag_tage_antiton`, Docstring auf die Formel abstimmen, „für jeden Monat 1 bis 12“ schreiben oder die Voraussetzung ergänzen.

**4.4 Kopf, Abschnitt „Anrechnung“: Nettoeinkommen.**
`nettoeinkommen_le` und `nettoeinkommen_mono` stützen sich auf die natürliche Subtraktion (null statt negativ). Das ist eine Eigenschaft des Modells (Abzüge über dem ausgewiesenen Einkommen sind im Text nicht geregelt), keine des Textes. Im Kopf von `Leistungshoehe` ist das nur im Befund „nie unter null“ erwähnt.
Vorschlag: Im Docstring von `nettoeinkommen_le` „im Modell (Subtraktion in ℕ, Abzüge über dem Einkommen ergeben null; der Text regelt das nicht)“ ergänzen.

**4.5 `vorUebergehend_abwaerts`.**
Richtig als Lesart gekennzeichnet (vier Wochen = 28 Tage). Die Beschäftigung (vereinbart) und die selbständige Tätigkeit (tatsächlich ausgeübt) werden im Modell nur durch die Zahl der Tage dargestellt; die Frage `frage_nebenverdienst_unter_grenze` sagt „zwei Wochen lang bei einem Event gearbeitet“ und nennt in der Annahme „vereinbart“. Passt, aber der Hinweis auf den Unterschied fehlt im Docstring.
Vorschlag: Ein Halbsatz im Docstring.

**4.6 Zitatstil.**
Alle „…“ in den neuen Modulen betreffen Wortlaut der Norm („soweit dadurch …“, „jährlich … zu vervielfachen und kaufmännisch auf einen Cent zu runden“ ist richtig als Auslassung zitiert). Eine Verletzung der Hausregel liegt vor bei den Wörtern „soweit“, „ganz oder gar nicht“ und „Vorübergehend“, die in „…“ stehen, obwohl „ganz oder gar nicht“ ein eigenes Wort für die Lesart ist (nicht im Gesetz) und „Vorübergehend“ im Kopf als Begriff ‚vorübergehend‘ stehen sollte. In `Fragen/LeistungshoeheAllaussagen.lean` (`frage_hoeheres_alg`: Lesart „soweit“, „ganz oder gar nicht“) ebenfalls.
Vorschlag: „soweit“ (steht im Text von Satz 3) darf bleiben; „ganz oder gar nicht“ und „Vorübergehend“ in ‚…‘ setzen.

## Zu den Prüfpunkten der Aufgabe

1. **Docstrings, Satznamen, Kopf gegenüber Beweisen:** Alle `_gdw` sind echte Äquivalenzen (`schulungszuschlag_lesarten_gdw`, `familienzuschlagBetrag_null_gdw`, `anrechnungTag_null_gdw`, `nach_anrechnung_null_gdw`). `…_ja_nur_wenn` ist nur eine Implikation und so benannt. Jedes „für alle Eingaben“ im Kopf hat ein `∀` (die Sätze quantifizieren über alle freien Variablen; Einschränkungen stehen als Hypothesen), mit den unter 3.3 bis 3.5 und 4.2 genannten Ausnahmen der Formulierung. „nie“ steht nur bei Sätzen mit Allquantor (`hoechstens_fuenffach`, `antiton_alg`, `ganz_le_soweit`, `valorisieren_nicht_kleiner`, `nettoeinkommen_le`, `nach_anrechnung_le`, `familienzuschlagBetrag_le`). Sätze, die nur eine Definition entfalten, gibt es nicht; `schulungszuschlag_traeger_null` ist nahe dran (`simp`), aber ein echter Satz über beide Lesarten und alle Eingaben.
2. **Grenzen des Schulungszuschlags und `schulungszuschlag_lesarten_gdw`:** Charakterisierung stimmt (von Hand nachgerechnet, beide Seiten, einschließlich `a + 5z = g`: beide fünffach; `g < a`: soweit liefert `3z`). Die Lesart „Grenze bindet nur das Fünffache“ ist nicht als Lesart gekennzeichnet: siehe 2.1.
3. **Fragen:** Alle Antworten beginnen mit Ja oder Nein; Rechnungen stimmen; Annahmen sind genannt. Mängel: 3.1 (Frage gegenüber Beispiel), 2.1 (Ja ohne Lesartenvorbehalt), 3.7 (Nein ohne feststehende Grenze).
4. **Schweigen als „nein“:** Nicht gefunden. `familienzuschlagKind_nein_schlaegt_offen` und die Partner-Variante stützen sich auf ausdrückliche Voraussetzungen (Kreis, Familienbeihilfe, Einkommensgrenze, mindestens ein Zuschlag, wesentlicher Beitrag verneint); fehlen sie, ist das Ergebnis nach Text „nein“, kein Schweigen. Der Fall `.offen` für die Wertung bleibt offen, wo keine feststehende Voraussetzung fehlt (nur durch Beispiele aus `Leistungshoehe` belegt, kein neuer Satz; kein Mangel).

## Zählung

Klasse 1: 0. Klasse 2: 1. Klasse 3: 7 (3.1 bis 3.7). Klasse 4: 6 (4.1 bis 4.6).

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Die Lesart ‚Grenzbetrag bindet nur das Fünffache‘ ist in Kopf, Docstrings und `frage_ueber_grenze` als Lesart des Satzbaus gekennzeichnet; die Antwort beginnt „Ja, nach der im Modell gewählten Lesart“ und nennt, dass keine Entscheidung gefunden ist. Eine Gegenlesart ist im Modell nicht dargestellt (im Kopf gesagt). |
| 3.1 | Frage umformuliert (Arbeitslosengeld plus Dreifaches über der Grenze); zweites Beispiel mit 48,00 € (über der Grenze). |
| 3.2 | Satz `schulungszuschlag_mindestens_dreifach` neu; `…_nicht_gedeckelt` umbenannt in `schulungszuschlag_dreifach_bei_ueberschreitung`. |
| 3.3, 3.4, 3.5 | Kopf ergänzt („ohne Zuschuss“, „ab zwölf Monaten“, „höchstens gleich“, Lesart ‚soweit‘); unnötige Hypothese `hz` gestrichen. |
| 3.6 | Docstring: „übersteigt“ statt „passt nicht unter“. |
| 3.7 | Antwort auf § 21a begrenzt, Geringfügigkeitsgrenze als Eingabe, andere Vorschriften als nicht modelliert genannt. |
| 4.1 bis 4.6 | Gesamtfaktor 1,004004 genannt; Kopf spricht vom Zähler; `anrechnungTag_tage_antiton` umbenannt und Docstring abgestimmt; Subtraktion in ℕ als Modelleigenschaft genannt; Halbsatz zu ‚vereinbart‘/‚ausgeübt‘; Zitatstil ‚…‘ für eigene Begriffe. |
