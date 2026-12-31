# Semantische Gegenprüfung: Berufsanerkennung Tirol und Vorarlberg (berufsqualifikation-tir-vbg)

Geprüft gegen die RIS-Texte (§§ 7 bis 22 TirEUBAG, §§ 20 bis 29 VbgLDBG) und die gespeicherten Judikaturseiten; keine
RIS-Abfragen, kein Build. Die Antworten auf die Fragen wurden vor dem Lesen der Modelle selbst bestimmt.

## Ergebnis

Kein Fund der Klasse 1. Zwei Funde der Klasse 2, sieben der Klasse 3. Die wörtlichen Zitate in den neuen Dateien stimmen mit
den Normtexten überein. Unter den Judikaturseiten widerspricht nichts Gelesenes einer Lesart.

## Klasse 2

**2-1. Frage `frage_vorarlberg_ausweis` (`Fragen/BerufsanerkennungVoraussetzungen.lean`): ein Zweig fehlt.**
Gefragt ist allgemein nach einem Europäischen Berufsausweis „in Vorarlberg“; die Antwort lautet „Ja, wenn …“ und nennt
Unionsbürgerschaft, Berufe mit Ausweis und Zweifel. § 22 gilt aber nur für die Niederlassung (Abs 1 lit a) und für
vorübergehende Dienstleistungen in Berufen der öffentlichen Gesundheit oder Sicherheit (lit b). Für sonstige
vorübergehende Dienstleistungen in Vorarlberg bestimmt § 23 Abs 1 die Zuständigkeit und die Einbringung nach dem Recht des
Herkunftsmitgliedstaates: Die Landesregierung muss dann nichts ausstellen. Abhilfe: Frage auf die Niederlassung
einschränken oder den Fall in der Antwort nennen. Der Satz belegt nur `ausweisQualifikationVbg` (lit a).

**2-2. `TirEUBAG.warnungRechtzeitig` (`TirEUBAG/Berufsausweis.lean`): Voraussetzung des § 22 Abs 1 und 2 fehlt.**
§ 22 Abs 2 verpflichtet nur zur Übermittlung der „im Abs. 1 genannten Angaben“, also zu Untersagungen gegen einen
Berufsangehörigen im Sinn des Art 56a der Richtlinie (Abs 1). Die Funktion antwortet für jede Entscheidung mit `ja` oder
`nein`; weder Eingabe noch Docstring noch „Nicht modelliert“ nennt die Einschränkung. Beispiel: Untersagung in einem Beruf
außerhalb des Art 56a, Meldung am vierten Tag: Modell `some .nein`, obwohl § 22 Abs 2 keine Meldung verlangt. Das
Vorarlberger Gegenstück (`warnungRechtzeitigVbg`) führt die Voraussetzung richtig und gibt sonst `none`. Abs 4
(gefälschte Nachweise) gilt ohne diese Einschränkung und sollte deshalb eine eigene Funktion haben, wie in Vorarlberg.

## Klasse 3

**3-1. Name des Vorarlberger Gesetzes.** `VbgLDBG/Berufsausweis.lean` (Kopf) und zwei Antworten in den Fragen schreiben
„Landes-Dienstleistungs- und Berufsqualifikationsgesetz“. Kurz- und Langtitel im RIS lauten „Landes-Dienstleistungs- und
Berufsrechtsgesetz“ (L-DBG); so stehen auch die gemeinsamen Modulköpfe und `VbgLDBG/Fristen.lean`. Der andere Name kommt
nur in § 39 zur Novelle LGBl. Nr. 51/2020 vor.

**3-2. § 9 Abs 3 verkürzt (`TirEUBAG.Unterschied.ausgeglichen`, `frage_tirol_wahl`).** Der Ausgleich zählt nur für
Kenntnisse, „die von einer einschlägigen Stelle als gültig anerkannt worden sind“. Docstring („durch Berufspraxis oder
lebenslanges Lernen zur Gänze ausgeglichen“) und Antwort („nicht schon durch Ihre Berufspraxis ausgeglichen“) nennen die
Anerkennung nicht.

**3-3. `VbgLDBG.ausweisQualifikationVbg` bei `rahmen = .nein`, `erfuellt = .nein`.** Ergebnis ist fest
`anerkennenMitAuflage`, was immer fehlt. § 22 Abs 3 lit a sagt „nach Maßgabe der genannten Vorschriften“; diese können die
Anerkennung auch versagen (in Tirol führt dasselbe beim Niveaupaar `a`/`e` zu `offen`). Der Vorbehalt fehlt im Docstring
und bei den Lesarten.

**3-4. `TirEUBAG.partiellerZugangTir`, Niveaupaar `a`/`e` ergibt `nein`.** Das ruht darauf, wie § 8 Abs 5 nach § 10 Abs 3
„sinngemäß“ auf den partiellen Zugang angewendet wird (Niveau des ganzen Berufs). Unter „Lesarten“ steht das nicht.

**3-5. Abschnitte „Rechtsprechung“ der Tiroler Module.** „Kein Rechtssatz zu diesem Gesetz gefunden“ stützt sich bei den
meisten Treffern nur auf die Titel: beim LVwG Tirol wurde einer der zwölf gelisteten Treffer geladen, beim VwGH keiner von
fünf, beim VfGH keiner von einem. Das sollte dort stehen. Die Unvollständigkeit wegen der unbekannten Norm-Abkürzung ist
genannt. (Die Angabe zu Vorarlberg passt: LVwG-303-001/R4-2015 betrifft das Schischulgesetz und wurde vom VwGH
aufgehoben.)

**3-6. Kopf `TirEUBAG/Berufsausweis.lean`** nennt „§ 16 Abs 1 bis 6“ als modelliert und unter „Nicht modelliert“
„§ 16 Abs 3“.

**3-7. `Berufsanerkennung.dreiWochenNach`, Frühjahr 2020 (nur gelesen, nicht nachgerechnet).** Gerechnet wird ab dem
rechnerischen oder auf den Werktag gerückten Ende der Vorfrist. War die Vorfrist selbst durch das COVID-19-VwBG
verlängert, beginnen die drei Wochen später; `beschwerdeBerechtigt` könnte dann zu früh `ja` sagen. Der Kopf verspricht
`offen` „bis zum spätesten verlängerten Ende“.

## Ohne Fund

* §§ 7, 8, 11 TirEUBAG: Grenzen (12 und 36 Monate, 36 Monate Lehrgang), Niveaupaare, Abweisung, gemeinsamer Rahmen.
* §§ 13 Abs 2, 15 Abs 2, 16 Abs 2 und 4 bis 6, 17 Abs 3 und 4, 19 Abs 1 TirEUBAG; §§ 20, 21 Abs 2, 22 Abs 2 bis 4,
  24 Abs 2 und 3, 25 Abs 4 und 5, 29 VbgLDBG.
* Fragen zu Praxisjahr, Wahl, Abweisung, Lehrgangsdauer, partiellem Zugang und Beschwerde: eigene Antwort stimmt überein
  (zur Wahl siehe 3-2).
* Stichprobe im Prüfblatt („ohne Wirkung“): Tir §§ 2a, 5, 32 und Vbg §§ 8, 38 erneut gelesen; Einordnung trifft zu.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2-1 | Frage `frage_vorarlberg_ausweis` auf die Niederlassung eingeschränkt. |
| 2-2 | `TirEUBAG.warnungRechtzeitig` hat die Eingabe `art56aBeruf` (sonst `none`); eigene Funktion `faelschungsmeldungRechtzeitig` für § 22 Abs 4. |
| 3-1 | Name des Gesetzes auf „Landes-Dienstleistungs- und Berufsrechtsgesetz“ berichtigt (Kopf, Fragen). |
| 3-2 | Anerkennung durch eine einschlägige Stelle in Docstring und Antwort genannt. |
| 3-3 | Als Lesart im Kopf benannt. |
| 3-4 | Als Lesart im Kopf benannt. |
| 3-5 | Köpfe sagen, dass die meisten Treffer nur nach dem Titel beurteilt wurden. |
| 3-6 | „§ 16 Abs 1, 2 und 4 bis 6“; Abs 3 steht nur unter „Nicht modelliert“. |
| 3-7 | Nicht gerechnet: Im Kopf steht, dass eine 2020 verlängerte Vorfrist mit ihrem verlängerten Ende einzugeben ist. |
