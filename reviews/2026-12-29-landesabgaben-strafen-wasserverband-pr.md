# Review: Landesabgaben-Strafen (Oö., Tirol) und Triestingtal-Wasserverband

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, Grundlage: Diff, Volltexte in gespeicherte RIS-Seiten, gespeicherte Seiten in gespeicherte RIS-Seiten. Ohne RIS-Abfragen, ohne Build. Aussagen zu VStG, BAO und AVG stammen aus allgemeiner Kenntnis (nicht gespeichert) und sind vor dem Einbau am Text zu prüfen. Keine Rechtsauskunft.

## Klasse 1: falsches Ergebnis oder verdrehte Aussage

**1.1 Versuch nach § 7 Tir. AbgG wird geleugnet.** `AustrianLawLean/TirAbgG/Strafen.lean`: `hinterziehung_ohne_verkuerzung` („Ohne bewirkte Verkürzung gibt es keinen Verstoß nach § 7, auch bei Vorsatz“), ebenso der Punkt in `## Befunde`. § 7 Abs 3: „Der Versuch ist strafbar.“ Gegenbeispiel: Die Anzeige wird vorsätzlich unterlassen, die Behörde bemerkt es vor dem Erfolg: strafbarer Versuch, der Satz sagt „kein Verstoß nach § 7“. `## Nicht modelliert` („nicht eigens abgebildet“) rettet die positive Verneinung nicht.
Fix: `hinterziehung` in `vollendeteHinterziehung` umbenennen oder ohne Verkürzung `.offen` liefern (bzw. Eingabe `versucht`). Satz, Docstring und Befund auf „keine vollendete Hinterziehung; Versuch bleibt strafbar (§ 7 Abs 3)“ ändern.

**1.2 Tarifpost ohne Anschlussleitung und Wasserzähler.** `NOeWVTriesting/Gebuehren.lean`, `tarifpost`: liefert Grundbetrag × Faktor als „Tarifpost“ (Beispiel: 1.000 Euro, 20 mm: 900 Euro). § 21 Abs 3: „Zu diesen Beträgen werden die Kosten der Herstellung der Anschlußleitung sowie der Lieferung und Installation des Wasserzählers hinzugerechnet. Die so errechneten Endbeträge sind … als Tarifposten festzusetzen.“ Bei 500 Euro Leitung und Zähler ist die Tarifpost 1.400 Euro.
Fix: Parameter `leitungUndZaehlerCent` addieren; Beispiel, Docstring und `## Wortlaut` ergänzen. `grossAnschluss` und `wohnhausanlage` nehmen dann die volle Tarifpost.

**1.3 Fristergebnis in der Prosa verdreht.** `NOeWVTriesting/Strafen.lean`, `## Lesarten`: „Das Modell gibt bis zum 14. Tag `ja`, danach `offen` aus, nie `nein`.“ Der Code (`fristVerpasst`) gibt bis zum 14. Tag `.nein` (nicht verpasst), danach `.ja`, und `.offen` nur bei Nichtwerktag. Dieselbe Verdrehung in Arbeitsnotiz („14 ja, 15 offen, nie nein“) und Prüfblatt Abschnitt 4 („14. und 15. Tag: ja / offen“).
Fix: „bis zum 14. Tag `nein`; danach `ja`, bei Nichtwerktag am Fristende bis zum nächsten Werktag `offen`“, auch in beiden Arbeitsdateien.

## Klasse 2: zu sicher oder Bedingung fehlt

**2.1 Karfreitag und 24. Dezember.** `Rahmen.fristVerpasst`/`zahlungsverzug`, `anzeigeVerpasst`, `frage_ooe_zahlungstermin`, `frage_triesting_anzeige`, Lesarten aller drei Module: Verschiebbar ist nach den Docstrings nur Samstag, Sonntag, Feiertag; die Fragen sagen „Ja, wenn der 5./14. Tag ein Werktag war“. § 108 Abs 3 BAO (auf die § 32 verweist; ebenso § 33 Abs 2 AVG) nennt auch Karfreitag und 24. Dezember. Gegenbeispiel: 14. Tag ist der 24. 12. (Donnerstag), Anzeige am nächsten Werktag: Modell und Frage sagen `.ja`, richtig ist mindestens `offen`.
Fix: Eingabe und Texte als „Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember“ fassen.

**2.2 Strafbarkeit ohne Verschulden.** `TirAbgG.Strafen.selbstberechnet` (`.ja`), `ordnungVerstoss` (`true`), `NOeWVTriesting.Strafen.strafbar` und `frage_triesting_anzeige` („Ist das strafbar? Ja“). Ohne Schuldform in der Vorschrift genügt Fahrlässigkeit, aber Verschulden bleibt nötig (§ 5 VStG). Die Frage übergeht außerdem die Fristverlängerung (§ 29 Abs 3), die Gerichtssubsidiarität (§ 33) und dass nur den Liegenschaftseigentümer die Anzeigepflicht trifft; der Beweis zeigt nur „Frist verpasst“.
Fix: `verschulden : Wertung` über `wertungUnd` führen (oder die Ergebnisse „objektiver Tatbestand“ nennen); Antwort: „Die Frist ist versäumt. Strafbar ist das, wenn Sie als Eigentümerin oder Eigentümer ein Verschulden trifft, die Frist nicht verlängert wurde und keine gerichtlich strafbare Handlung vorliegt.“

**2.3 Verspätete Festsetzung.** `TirAbgG.Strafen.verkuerzungBewirkt`: `richtigFestgesetzt` hat keinen Zeitbezug; wer nach späterer richtiger Festsetzung `true` eingibt, erhält „keine Verkürzung“. Das im Modulkopf selbst zitierte LVwG-2020/29/0705-6 sagt, der Schaden sei nicht dadurch ausgeschlossen, dass es „später tatsächlich – aber eben verspätet – zur Bemessung (Selbstbemessung) und Entrichtung der Abgabe kommt“.
Fix: Feld `rechtzeitigRichtigFestgesetzt` (analog bei der Entrichtung), diese Stelle in `## Rechtsprechung` aufnehmen, Beispiel dazu.

**2.4 Absolute Mehrheit ohne den behaupteten Vorbehalt.** `Gebuehren.lean`, `## Lesarten`: „‚soweit … nichts anderes bestimmt ist‘ (Eingabe) bleibt offen“. `absoluteMehrheit` hat keine solche Eingabe. Gegenbeispiel: Aufnahme einer Gemeinde mit 51 von 100 Stimmen: `true`, nach § 2 Abs 1 braucht es zwei Drittel der abgegebenen Stimmen (umgekehrt genügt im Umlaufweg nach § 5 Abs 6 die einfache Mehrheit).
Fix: Eingabe `andereMehrheitBestimmt` mit Ergebnis `none`, oder den Satz streichen und die Funktion ausdrücklich auf den Regelfall des § 5 Abs 3 beschränken.

**2.5 Genau 80 mm.** § 21 Abs 2: „bei Anschlüssen ab 80 mm Durchmesser nach dem beantragten Stundenbedarf (Abs. 4)“; Abs 3 führt 80 mm in der Faktortabelle, Abs 4 spricht von „größeren“. `tarifpost _ 80` gibt ohne Vorbehalt die Gebühr des Anschlusses; `grossAnschluss` heißt „über 80 mm“.
Fix: Spannung im Kopf nennen; die 80-mm-Tarifpost als Rechengröße für Abs 4 kennzeichnen, für einen 80-mm-Anschluss offen lassen.

**2.6 „Ja, zulässig“ ohne 25-%-Grenze.** `frage_triesting_bereitstellung`: „Ist das zulässig? … Ja“; bewiesen ist nur der Mindestbetrag (`bereitstellungsbetragZulaessig` prüft allein ≥ 1,80 Euro).
Fix: „Der Mindestbetrag ist eingehalten; ob der Betrag zulässig ist, hängt zusätzlich an der 25-%-Grenze, die das Modell nicht prüft.“ Funktion etwa `mindestbetragEingehalten`.

## Klasse 3: Prosa überzogen oder widersprüchlich

**3.1** `TirAbgG/Strafen.lean`, `## Geltungsbeginn`: Der erste Absatz sagt „Frühere Fassungen sind jetzt gelesen“, der zweite „sind nicht gelesen“. Fix: zweiten Satz streichen.
**3.2** Ebenda: „geändert hat sich vor allem der Verweis in § 8 und § 9“. § 7 Abs 1 bis 30. 4. 2017 (LTI40034755) trat zusätzlich hinter gerichtlich strafbare Handlungen zurück; die geltende Fassung enthält das nicht. Fix: erwähnen.
**3.3** `OoeAbgG/Strafen.lean`, `## Geltungsbeginn`/`## Nicht modelliert`: § 9 a. F. „nicht gelesen“, „die Strafe für Taten vor dem 1. September 2026 nach dieser Vorschrift“. LOO40010134 ist gespeichert: Verletzung der abgabenrechtlichen Geheimhaltungspflicht, vom Gericht nach § 310 StGB (und § 121 StGB) zu bestrafen. Fix: so angeben (auch Prüfblatt).
**3.4** `NOeWVTriesting/Strafen.lean`: „eine Ersatzfreiheitsstrafe ist im Gesetz nicht genannt“ liest sich als „keine“. § 16 Abs 2 VStG: dann bis zu zwei Wochen. Fix: ergänzen.

## Klasse 4: kleinere Unschärfen

1. Befunde zu `sonstigeAbgabe` und `selbstberechnet`: „Am verschiebbaren fünften Tag ist es offen“; am fünften Tag ist es `nein`, offen erst danach.
2. `Gebuehren.lean`, `## Lesarten`: „beantragter Stundenbedarf“ steht in „…“, der Text hat „beantragten Stundenbedarf“.
3. `grossAnschluss`: Beispiel „300 Euro je Einheit“, es sind 300 Euro insgesamt; `none` auch dort, wo das Produkt glatt durch 41 teilbar ist (Bedarf 41).
4. `wohnhausanlage`: bei einer Wohnung `none`, wenn die Tarifpost nicht durch 3 teilbar ist, obwohl kein Drittel gebraucht wird.
5. `frage_triesting_wohnhausanlage`: „Ja, …“ auf die Frage „Wie hoch“.
6. Befund „Eine Verringerung der Grundlage ist nicht geregelt“ passt nicht zu `wasserbezugsgebuehr` (fallender Zählerstand).
7. `fristVerpasst` nimmt Nichtwerktag mit `tageBisWerktag = 0` still an und liefert dann `.ja`.
8. Prüfblatt, OÖ § 1: die genannte Eingabe „keine Verwaltungsabgabe“ gibt es in keiner Signatur.
9. `TirAbgG.Strafen.fahrlaessig`: Docstring „ohne den Vorrang des § 7 Abs 1 (eine Eingabe)“ ist unverständlich.

## Sonst geprüft

* Strafrahmen, Kappen, Ersatzfreiheitsstrafen (§§ 10 bis 12 Oö., §§ 7 bis 9 Tir., § 33), Verrechnungsgrößen, Stimmen, Quorum, § 21 Abs 5: stimmen mit dem Wortlaut.
* Zitate: maschinell gegen die drei Volltexte; außer 4.2 nur Abweichungen durch Aufzählungszeichen, alte Fassung und Suchwort.
* LVwG-2020/29/0705-6 (Datum, ECLI, Kappe je Delikt, Anforderungen an § 8) und LVwG-AV-91/001-2024 (§ 24, 18,00 Euro) decken das Behauptete. LVwG-2025/49/0588-2 ist nicht gespeichert; das Modul behauptet nichts daraus.
* Prüfblatt, „no effect“ nachgelesen: OÖ § 6, Tir. § 11, Triesting § 12: zutreffend.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | Funktion heißt `vollendeteHinterziehung`, Satz `keine_vollendete_hinterziehung_ohne_verkuerzung`; Befund nennt den strafbaren Versuch. |
| 1.2 | `tarifpost` addiert Anschlussleitung und Wasserzähler; Wortlaut und Beispiel ergänzt. |
| 1.3, L1 | Lesart berichtigt (bis zum 14. Tag `nein`, danach `ja`). |
| 2.1 | Karfreitag und 24. Dezember in Eingabe, Lesarten und Fragen. |
| 2.2, L10 | Verschulden ist eine Wertung in `selbstberechnet`, `ordnungVerstoss`, `strafbar`; Fragetext angepasst. |
| 2.3 | Festsetzung und Entrichtung nur rechtzeitig; Stelle aus LVwG 2020/29/0705-6 im Kopf. |
| 2.4, L5 | `absoluteMehrheit` mit Eingabe für eine andere Mehrheit; § 5 Abs 6 unter „Nicht modelliert“. |
| 2.5 | Spannung zwischen § 21 Abs 2 und Abs 3/4 bei 80 mm im Kopf; `tarifpost` ist die Rechengröße, nicht die Entscheidung für den Anschluss. |
| 2.6 | `mindestbetragEingehalten`; die Antwort sagt nur, dass der Mindestbetrag eingehalten ist. |
| 3.1, 3.2, L2 | Geltungsbeginn neu gefasst. |
| 3.3 | § 9 a. F. beschrieben. |
| 3.4 | Hinweis auf § 16 VStG. |
| L3 | Interne Pfade und Arbeitsnotizen aus den Modulköpfen entfernt. |
| L4 | Satz `verkuerzungBewirkt_bei_verzicht`. |
| L6, L12 | `grossAnschluss` und `wohnhausanlage` verlangen die Teilbarkeit nur, wo sie gebraucht wird; Beispieltext berichtigt. |
| L7 | `anzeigeVerpasst` kennt die Verlängerung (`offen`); Frage fragt nach der versäumten Frist. |
| L8 | Sätze `anzeige_versaeumt_gdw`, `verrechnungsgroesse_monoton`; Modultabellen nennen Sätze. |
| L9, L13 | Texte berichtigt. |
| L11 | `beschlussfaehig` und `absoluteMehrheit` geben bei unmöglichen Eingaben `none`; widersprüchlicher Nichtwerktag ergibt `offen`. |
| Klasse 4 (1, 2, 5 bis 9) | Texte berichtigt. `wertungUnd` bleibt (gleichbedeutend mit `Wertung.und`); `Verstoss` bleibt als Aufzählung der Tatbestände. |
