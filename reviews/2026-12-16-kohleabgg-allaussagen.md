# Review: KohleAbgG AbgabeAllaussagen (Gemini nicht verfügbar; Claude-Subagent)

Geprüft: `AustrianLawLean/KohleAbgG/AbgabeAllaussagen.lean` und `AustrianLawLean/Fragen/Kohleabgabe.lean` gegen
`AustrianLawLean/KohleAbgG/Abgabe.lean` (Wortlaut § 5 und § 6 im Kopf) und `AustrianLawLean/Energieabgaben/Gemeinsam.lean`
(`inCentGerundet = (m + 500) / 1000`, `inCentAbgerundet = m / 1000`, `millicentJeEuro = 100000`). Nur gelesen, kein Build, kein RIS-Zugriff
(offline). Verfahren nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Ergebnis nach Prüfpunkt

1. **Behauptungen gegen Theoreme.** Richtungen der Ungleichungen stimmen (`zuEntrichten_le`, `zuEntrichten_monoton`, `zuEntrichten_superadditiv`:
   Summe der Einzelnen höchstens Zusammenfassung). Schwellen stimmen: 999 kg sind 4 995 Cent (unter 5 000), 1 000 kg sind 5 000 Cent;
   `zuEntrichten_abgabe_null_gdw` ist über `abgabe_cent` und `zuEntrichten` korrekt (Schwelle `5 * kg < 5000`, also `kg < 1000`).
   12 * 4 999 = 59 988 und 12 * 999 = 11 988 sind rechnerisch richtig. Aber: die Schranke 4 999 Cent wird von keiner Kohlemenge erreicht (siehe Fund 1).
2. **Rundung.** Korrekt: Satz 5 000 Millicent, `(5000 * kg + 500) / 1000 = 5 * kg` und `5000 * kg / 1000 = 5 * kg`; beide Rundungen sind gleich.
   `abgabe_add` stimmt in Millicent und Cent. Keine Beanstandung der Rundung in den Theoremen. Die Aussage „Rundung wirkt nie“ gilt für das Modell
   (Satz in ganzen Cent je kg); sie ist im Kopf auch so eingeordnet.
3. **Lesarten.** Der Abschnittskopf „Lesart je Kalendermonat“, Befunde und Fragen markieren die Lesart und den offenen Jahresausgleich (§ 6 Abs 2)
   überwiegend sauber. Einzelne Docstrings tragen die Markierung nicht (Funde 5 und 6). Über den Wortlaut hinaus geht nichts, außer den
   unter Fund 1 und 2 genannten Stellen.
4. **Ja/Nein/Offen.** Frage 1 „Nein (Lesart)“ stimmt mit dem Theorem (4 500, 0, 5 000). Frage 2 „Nein“ stimmt mit dem Theorem für das gewählte
   Beispiel. Frage 3 „Offen“ passt zur offenen Rechtsfrage, das zugehörige Theorem beweist aber nur zwei unverbundene Tatsachen (Fund 2).
5. **Beispiele.** Beidseitig der Schwelle nur bei `zuEntrichten_abgabe_null_gdw` und `bagatelle_monat`; für mehrere allgemeine Sätze fehlt ein
   Beispiel (Fund 3).

## Funde

| Nr | Datei | Deklaration | Problem | Schwere |
|----|-------|-------------|---------|---------|
| 1 | `KohleAbgG/AbgabeAllaussagen.lean` | Kopf (Ausfall im Jahr), `ausfall_hoechstens`, `ausfall_jahr_hoechstens`, Beispiel mit `List.replicate 12 4999` | Der Kopf verbindet „599,88 Euro“ (12 * 4 999 Cent) mit „11 988 kg im Jahr“, doch 11 988 kg sind 59 940 Cent (599,40 Euro). Die Schranke 4 999 Cent gilt nur für beliebige Cent-Beträge; als Kohleabgabe ist der Betrag stets ein Vielfaches von 5 (`abgabe_cent`), der größte nicht entrichtete Monatsbetrag ist 4 995 Cent (999 kg). Das Beispiel „zwölf Monate zu je 4 999 Cent … genau die Schranke“ ist keine mögliche Kohleabgabe. Die Aussage „höchstens 4 999 Cent“ stimmt, ist aber für Kohle nicht scharf; der Text suggeriert Schärfe. Fehlt: ein Satz über kg (Ausfall je Monat höchstens 4 995 Cent, im Jahr 59 940 Cent) und ein Beispiel mit `abgabe 999`. | mittel |
| 2 | `KohleAbgG/AbgabeAllaussagen.lean`, `Fragen/Kohleabgabe.lean` | `kg_ohne_zahlung_jahr`, `frage_jahr_knapp_unter_grenze` | Der Name und der Text („zwölf Monate zu je 999 kg … ohne dass in einem Monat etwas zu entrichten ist“) versprechen mehr, als bewiesen ist: der Satz zeigt nur `12 * 999 = 11988` und `zuEntrichten (… abgabe 999) = 0` (zwei unverbundene Tatsachen, kein Jahr, keine Liste). Es fehlt der Satz, dass die Liste `List.replicate 12 (inCentGerundet (abgabe 999))` insgesamt 0 entrichtet und 59 940 Cent ausfallen lässt. Die Frage 3 stützt sich auf dasselbe Theorem. Die Antwort „Offen“ ist zur Rechtsfrage passend, aber kein Theorem belegt sie (kann ein Theorem auch nicht); nennenswert ist, dass die Antwort einen Umgehungsweg beschreibt, ohne zu sagen, dass die Lesart das Ergebnis trägt. | mittel |
| 3 | `KohleAbgG/AbgabeAllaussagen.lean` | `zuEntrichten_le`, `ausfall_hoechstens`, `zuEntrichten_voll`, `zuEntrichten_monoton`, `abgabe_add` | Kein konkretes Beispiel (`zuEntrichten_le`, `ausfall_hoechstens`, `zuEntrichten_voll`) bzw. nur eine Seite der Grenze (`zuEntrichten_monoton`: 4 999 gegen 5 000, ohne gleichen Ausgang). Für `ausfall_hoechstens` fehlen 4 999 (Ausfall 4 999) und 5 000 (Ausfall 0); für `zuEntrichten_voll` 1 000 und 1 001 kg (und 999 kg als Gegenseite); für `zuEntrichten_abgabe_null_gdw` 0 kg (im Docstring ausdrücklich eingeschlossen, nicht belegt). `abgabe_add` zeigt nur die Cent-Seite, nicht die Millicent-Seite. | niedrig |
| 4 | `KohleAbgG/AbgabeAllaussagen.lean` | `zuEntrichten_voll` (Docstring) | „Entweder nichts oder der volle Betrag wird entrichtet“ ist die Aussage von `zuEntrichten_null_oder_voll` (in `Abgabe`), nicht dieses Theorems; dieses beweist nur „ab 1 000 kg stets `5 * kg`“. | niedrig |
| 5 | `KohleAbgG/AbgabeAllaussagen.lean` | `zuEntrichten_abgabe_null_gdw`, `ausfall_hoechstens`, `zuEntrichten_le` (Docstrings) | Die Docstrings sagen „des Monats“ bzw. nennen die Grenze, tragen aber nicht „Lesart“ (nur die Abschnittsüberschrift und der Docstring von `zuEntrichten_superadditiv` tun es). Wer den Docstring einzeln liest (API-Seite), erhält „genau bei weniger als 1 000 kg nicht zu entrichten“ als Rechtsaussage. | niedrig |
| 6 | `KohleAbgG/AbgabeAllaussagen.lean` | Kopf (Befunde, „Nicht modelliert“) | (a) „Bemessungsgrundlage ist die im Kalendermonat gelieferte oder verbrauchte Menge, § 6 Abs 1 Satz 1“: die Menge in kg ist § 5 Abs 1, der Kalendermonat § 6 Abs 1 Satz 1; die Zuordnung ist ungenau. (b) „Jahresausgleich nach § 6 Abs 2 und 3“: `Abgabe` führt Abs 3 bis 5 als Erhebung (Festsetzung, Jahresabgabenerklärung), den Ausgleich nur in Abs 2; der Verweis auf Abs 3 widerspricht dem Kopf von `Abgabe`. | niedrig |
| 7 | `KohleAbgG/AbgabeAllaussagen.lean` | `zuEntrichten_superadditiv` und Kopfpunkt „Teilen hilft nur dem Abgabenschuldner“ | Der Kopf spricht von der Verteilung von Mengen, das Theorem gilt für Cent-Beträge; der Schritt über `abgabe_add` zu einem kg-Satz fehlt. „Teilen hilft nur dem …“ ist eine Wertung und die Vergleichsgröße (Zusammenfassung mehrerer Kalendermonate) ist nach der Lesart je Kalendermonat keine rechtlich vorgesehene Alternative; der Satz sollte als rein rechnerische Aussage über die Lesart gekennzeichnet sein. | niedrig |
| 8 | `Fragen/Kohleabgabe.lean` | `frage_rundung_aufteilung` | Die Frage unterstellt eine Rundung „je Lieferung“, die weder im Wortlaut noch im Modell steht (§ 204 BAO rundet den selbst berechneten Betrag, `Gemeinsam`-Befund). Die Antwort „Nein“ beantwortet das nicht, sondern zeigt Additivität im Beispiel 700 + 300; der Satz „Anders ist es bei Sätzen mit Bruchteilen eines Cents“ ist in diesem Modul nicht belegt (kein Beispiel mit Erdgas oder Strom). Der Verweis auf `abgabe_add` ist richtig, das Theorem selbst ist aber ein einzelnes Beispiel, nicht der allgemeine Satz. | niedrig |
| 9 | `Fragen/Kohleabgabe.lean` | `frage_neunhundert_kilo` | Die Antwort „Nein“ gilt nur unter der Lesart und für einen einzelnen Monat; nach der (nicht ausgeschlossenen) Lesart „Jahresschuld“ oder bei Wiederholung wäre der Betrag im Ausgleich zu erfassen. Der Text nennt dies zwar am Ende („offen“), die Kopfantwort sollte aber „Nein (nach der Lesart je Kalendermonat; offen bei Ausgleich)“ lauten statt eines unbedingten „Nein“. | niedrig |

## Kein Fund

- `abgabe_cent`, `abgabe_gerundet_gleich_abgerundet`, `abgabe_add`: Beweise und Docstrings stimmen mit `satz = 5000` und den Rundungsdefinitionen überein.
- `zuEntrichten_abgabe_null_gdw` und das zugehörige Beispiel (999 kg gegen 1 000 kg) sind richtig und beidseitig belegt.
- `ausfall_jahr_hoechstens`: Beweis über die Hilfsaussage `key` ist schlüssig; die Nat-Subtraktion kürzt nichts Falsches ab, weil `zuEntrichten_le` gilt.
- Alle Docstrings verwenden Lean-sichere Zeichenfolgen (kein `-/` im Text gefunden).

## Erledigung

| Nr | Was geschah |
|----|-------------|
| 1 | Neuer Satz `ausfall_kohle_hoechstens` (höchstens 4 995 Cent, bei 999 kg scharf); `ausfall_jahr_hoechstens` jetzt über Monatsmengen in kg mit Schranke 12 × 4 995 = 59 940 Cent (599,40 Euro); Kopf und Beispiel angepasst; 4 999 gilt nur noch für beliebige Cent-Beträge. |
| 2 | `kg_ohne_zahlung_jahr` beweist jetzt über `List.replicate 12 999`: nichts entrichtet, 12 × 4 995 Cent Abgabe. Frage 3 stützt sich darauf und sagt, dass der Satz nur die Lesart zeigt. |
| 3 | Beispiele ergänzt für `zuEntrichten_le`, `ausfall_hoechstens`, `zuEntrichten_voll`, `zuEntrichten_monoton` (zweite Seite), 0 kg, Millicent-Seite von `abgabe_add`. |
| 4 | Docstring von `zuEntrichten_voll` korrigiert, Verweis auf `Abgabe.zuEntrichten_null_oder_voll`. |
| 5 | „Lesart je Kalendermonat“ in den Docstrings von `zuEntrichten_abgabe_null_gdw` ergänzt; Abschnitt und Befunde nennen sie ohnehin. |
| 6 | Kopf: Menge § 5 Abs 1, Kalendermonat § 6 Abs 1 Satz 1; Jahresausgleich nur § 6 Abs 2. |
| 7 | `zuEntrichten_superadditiv` als rechnerische Aussage über Cent-Beträge gekennzeichnet; „hilft nur dem Schuldner“ ersetzt. |
| 8 | `frage_rundung_aufteilung` ist jetzt der allgemeine Satz (`abgabe_add`), der unbelegte Satz über Bruchteile entfällt. |
| 9 | Antwort der Frage 1 nennt die Lesart und den offenen Jahresausgleich im Kopf. |
