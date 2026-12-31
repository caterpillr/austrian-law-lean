# Review: Bgld. Gemeindebezügegesetz, Nebenansprüche und Pension (30. 12. 2026)

Geprüft: Diff (`BgldGBezG/{Bezuege,Nebenansprueche,Pension}.lean`, `Fragen/BgldGemeindebezuege.lean`) gegen den geltenden Gesamttext
(§§ 1 bis 35, Zwischenspeicher der RIS-Website). Ohne RIS-Abfragen und ohne Build; Zitate von Hand verglichen.
Die Docstrings der Fragen enthalten die Antworten, der erste Schritt war dort also nicht blind.

**Ergebnis:** Kein Fund der Klasse 1. Prozentsätze (§§ 6 bis 21), Beitragstabelle, Anrechnungssätze, Fristen und Grenztage stimmen.

## Klasse 2 (falsche Aussage in Prosa oder Zitat)

1. `Bezuege.lean`, Kopf, Annahme „Bezugsgrundlage von § 7 und § 8“: sagt „Zuschlag des § 25b (nicht modelliert)“. Er ist mit
   diesem Paket modelliert (`zuschlag`, `bezugMitZuschlag`). Vorschlag: „nicht eingerechnet“.
2. `Bezuege.lean`, Kopf, Annahme „Rundung“: sagt, die Rundung des § 5 Abs 3 sei „nicht modelliert“. Sie ist jetzt `nettoGerundet`.
3. `Nebenansprueche.lean`, Docstring `einheitlich`: „einheitlicher“ steht als Wortlaut in Anführungszeichen; §§ 15 und 21 sagen
   „einen einheitlichen Bezug“. Vorschlag: „einheitlichen“.

## Klasse 3

4. `site/beitraege/befunde/BgldGBezG.md`: „wer im Februar 2027 schon am 27. ausscheidet, verliert drei Dreißigstel“ gilt nicht beim
   Ausscheiden durch Tod (§ 3 Abs 3: Bezug bis Monatsende) und setzt Amtsausübung seit 1. Februar voraus. Der Satz
   `februar_einTag_dreiDreissigstel` hat `von = 1`, `tod = false`. Vorschlag: „wer seit 1. Februar 2027 im Amt ist und am 27. anders
   als durch Tod ausscheidet“. Der erste Halbsatz (30 Tage von 31) entspricht § 3 Abs 2.
5. `dreissigTage_voll`: Der Docstring spricht von jedem 31-tägigen Monat, bewiesen ist nur Juli 2026 (1.–30. und 2.–31.).
   Vorschlag: „Im Juli 2026 …“ oder den Satz allgemein beweisen. Der Befund darauf trägt die allgemeine Form.
6. `monatsBezug`, Lesart „Tod im Monat des Amtsantritts“ (Abs 2 kürzt den Anfang): Der Text sagt „außer im Fall des Abs. 3“, die
   Gegenlesart ist also naheliegend. Die Lesart steht im Kopf, es fehlt aber ein Beispiel mit `von > 1` und `tod = true`, das den
   Unterschied zeigt (AGENTS.md, offene Lesarten). Kein Beispiel deckt diesen Zweig.

## Klasse 4

7. `anspruchsbeginn`: `angelobung = none` meint „nicht vorgesehen“, nicht „noch nicht erfolgt“; das sollte im Docstring stehen.
8. `frage_hauptberuflich_einkuenfte`: „sagt das Gesetz aber nicht“ ist stärker als der Kopf, der die Gegenlesart nennt (Abs 2 Satz 1
   gäbe den Zuschlag). Auch gilt der Zuschlag nur für den Bezug nach § 6, nicht in Eisenstadt und Rust; die Frage sagt das nicht.

## Gegenproben ohne Fund

- § 3: 30/31 voll, 27/28 gekürzt; § 3 Abs 4. § 5: 1. 3. 2026 (Sonntag), Rundung. § 24: ab 10. 3. am 10. 5. offen.
- § 25b Abs 1: 28 Tage ab 28. 3. 2026, Wochenende offen. § 25c Abs 1, 1a, 3, 4, 5. § 25a ab 1. 7. 2004 (`LBG40003989`).
- § 26: Jahrgänge 1954 bis 1985 gegen die Tabelle; Abs 2. § 27 Abs 3, 4 (31. 5./1. 6./2. 6. 2026); § 35 Abs 1. § 29.
- § 33 Abs 3 und 8: Inkrafttreten wie im Kopf.
- `PRUEFBLATT.md` hat keine Marke „no effect“; nachgelesen wurden die als „ohne Wirkung“ geführten §§ 1, 23 und 28: zutreffend.

## Erledigung

- 1, 2: Modulkopf berichtigt
- 3: als eigene Formulierung gekennzeichnet
- 4: Befund eingeschränkt
- 5: Docstring sagt „am Juli 2026 gezeigt“
- 6: Beispiel zur Lesart (Tod im Antrittsmonat)
- 7, 8: Docstring und Frage präzisiert
