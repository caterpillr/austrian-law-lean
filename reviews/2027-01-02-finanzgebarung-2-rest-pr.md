# Review: Finanzgebarung Salzburg, Niederösterreich, Burgenland

Datum: 2. Jänner 2027. Keine Rechtsauskunft.

Geprüft: `SbgFinGebG/Finanzgeschaeft.lean`, `NOeFinMindest/Risikoaversion.lean`, `BgldHStG/Haushaltsstabilitaet.lean`,
`Fragen/RisikoaverseFinanzgebarung.lean` gegen die RIS-Volltexte (auch NÖ GRFG 20001033, Salzburger Finanzgeschäfte-Verordnung
20000876, NÖ Gemeindeordnung 20000105, § 3 und § 6 des Bgld. Haushaltsstabilitätsgesetzes in der Fassung ab 2028). Lean wurde nicht
gebaut. Abfrage „risikoaverse Finanzgebarung“ (Vwgh, Justiz) wiederholt: 0 Rechtssätze. Keine neuen Kundmachungen in der Liste der
seit 2. November 2026 verlautbarten LGBl (Stand 1. Jänner 2027). Keine Funde der Klasse 1.

## Klasse 2: sachliche Widersprüche

1. **NÖ: Gemeinden sind nicht Adressaten.** `Fragen.RisikoaverseFinanzgebarung.frage_noe_fremdwaehrung_ohne_tausch` fragt nach einer
   niederösterreichischen Gemeinde und antwortet mit § 3 Z 4 der Verordnung. Nach § 2 Abs 1 NÖ GRFG sind Rechtsträger „das Land
   Niederösterreich und sonstige Rechtsträger, die dem Sektor Länder zugerechnet werden“ (Teilsektor S. 1312), Gemeinden also nicht;
   die Verordnung gilt für Rechtsträger nach diesem Gesetz (§ 7). Für Gemeinden gilt die NÖ Gemeindeordnung: § 69d Abs 2
   „Fremdwährungsfinanzierungen sind unzulässig.“ Gegenbeispiel: Mit Währungstausch gibt `NOeFinMindest.fremdwaehrung` `some ja`,
   für eine Gemeinde ist die Fremdwährungsfinanzierung trotzdem unzulässig. Vorschlag: Frage auf das Land Niederösterreich umstellen,
   die Adressaten im Modulkopf und in jeder NÖ-Frage nennen, §§ 69a bis 69e NÖ GO unter „Nicht modelliert“ anführen.
2. **NÖ: Der Vorbehalt zur Weitergeltung ist unbegründet.** Modulkopf, Fragenkopf und vier Fragen sagen, die Ermächtigung sei in der
   jetzigen Fassung des NÖ GRFG nicht nachgelesen. Das Gesetz (20001033) ist in Kraft, § 3 Abs 9: „Die Landesregierung hat die
   Mindestanforderungen … durch Verordnung festzulegen.“ Vorschlag: Vorbehalt streichen, §§ 2, 3 Abs 8, 3 Abs 9 und 6 lesen und nennen.
3. **NÖ: Altfälle des § 6 Abs 4 GRFG fehlen.** Bei vor dem 1. Juni 2014 bestehenden Fremdwährungsfinanzierungen „können“
   Anschlussfinanzierungen (Rollierungen) vereinbart werden (wenn sparsam, wirtschaftlich, zweckmäßig und das Risiko vertretbar).
   `NOeFinMindest.fremdwaehrung 20240101 false nein` gibt dafür `some nein`. Vorschlag: Eingabe für die Rollierung (dann nicht `nein`)
   oder die Ausnahme in Docstring, Kopf und Frage ausdrücklich ausnehmen.
4. **Salzburg: § 8 Abs 2 verdrängt § 3 nicht.** Die Docstrings von `SbgFinGebG.abs2` und `abs3` und der Kopf („Solche Geschäfte werden
   nicht nach `abs2` und `abs3` beurteilt“) nehmen Anschlussfinanzierungen und Absicherungen von § 3 aus. Der Text erlaubt nur,
   sie „entgegen § 3 Abs 1 bis 3“ zu vereinbaren („können auch“). Eine Rollierung, die § 3 erfüllt, braucht die Ausnahme nicht.
   `uebergangAnschluss 20140101 ja ja false ja = nein` liest sich als Verbot (Umkehrschluss aus einer Befugnis). Vorschlag:
   `nein` im Docstring als „die Ausnahme trägt nicht, dann gilt § 3 (`abs2`, `abs3`)“ bezeichnen und die drei Sätze berichtigen.
5. **Salzburg: Inkrafttreten der Verordnung ist keine freie Eingabe.** Die Finanzgeschäfte-Verordnung trat am 21. Dezember 2013 in
   Kraft (§ 10 Abs 1). `SbgFinGebG.zulassungVerordnung 20131225 false nein = ja` ist falsch; `zulassungVerordnung 20130101 false nein`
   gibt ebenfalls `ja`, vor Inkrafttreten des Gesetzes. Vorschlag: `verordnungInKraft` streichen, `ja` nur für
   `20130701 < stichtag ∧ stichtag < 20131221`, davor `offen`; Sätze und Beispiele nachziehen. Außerdem fehlt in Docstring, Kopf und
   `frage_sbg_zulassung_2013` das Wort „risikoaverse“ (§ 8 Abs 5), und die Antwort „Ja“ auf „Darf … ein Geschäft … abschließen?“ ist zu
   weit: Es entfällt nur die Zulässigkeitserklärung, § 3 Abs 2 und Abs 3 Z 1, 2 und 4 bleiben.
6. **Salzburg: § 3 Abs 6 verkürzt.** Der Text: beteiligt „allein oder mit anderen Rechtsträgern zu mehr als 50 %“. Kopf und Docstring
   von `SbgFinGebG.abs6` sagen „der Rechtsträger“ allein. Wer 30 % hält (weitere 30 % ein anderer Rechtsträger), setzt `false` und
   bekommt `ja`. Vorschlag: Wortlaut in Docstring und Kopf ergänzen (Bool als gemeinsame Beteiligung).

## Klasse 3: zu weit gehend, fehlende Teile

7. **Salzburg: Verordnung nicht gelesen.** Sie liegt vor. Neben den Geschäftstypen (§ 1) stellt § 2 für Derivate weitere
   Voraussetzungen auf (nur Absicherung, Nominale und Laufzeit nicht über dem Grundgeschäft, Beratung, Nachweis).
   `SbgFinGebG.abs3` kann `ja` liefern, obwohl das Nominale das Grundgeschäft übersteigt. Vorschlag: § 1 und § 2 im Docstring von
   `abs3` und unter „Nicht modelliert“ nennen oder als Eingabe „weitere Voraussetzungen“ führen.
8. **NÖ: § 7 der Verordnung.** Rechtsträger mit geringer Finanzgebarung haben nur die Bestimmungen zu Liquiditäts-, operationalem und
   Rechtsrisiko zu beachten, also weder § 1 noch § 3. Alle Funktionen und `nOeFinMindest_restlaufzeit_nein_ab_13` („liegt sicher
   außerhalb der Vorgabe“) übergehen das. Vorschlag: Eingabe oder Einschränkung in Kopf, Docstrings und Fragen.
9. **NÖ: § 3 Z 5 ist eine Pflicht.** „haben derart zu erfolgen“ ist keine Gestaltungsvorgabe. `NOeFinMindest.kreditVorgaben`
   („Alle drei Vorgaben müssen stehen“) kann `ja` liefern, obwohl Z 5 verletzt ist. Vorschlag: vierte Eingabe oder im Docstring sagen,
   dass nur drei von mehreren Vorgaben geprüft werden; Begründung im Tag `p3/z5` berichtigen.
10. **Salzburg: Kopf verspricht zu viel.** „Jede Funktion bekommt deshalb das Datum der Maßnahme“: `abs6` und
    `verbotNachAbs2Festgestellt` bekommen keines. Vorschlag: „`anwendbar`, `abs2`, `abs3`, `zulassungVerordnung`,
    `uebergangAnschluss`“.

## Klasse 4: kleinere Unschärfen

11. Bgld: § 3 (`LBG40029111`) und § 6 (`LBG40029112`) in der Fassung ab 2028 sind lesbar: § 3 Abs 3 bis 5 (Guthaben des
    Nivellierungskontos, Umschichtungen, Ausgleich von Überschreitungen binnen sieben Jahren), § 6 (Nivellierungskonto). Sie betreffen
    den Höchstbetrag; `BgldHStG.saldo3` kann bei `offen` bleiben. Kopf, Docstring und „Nicht modelliert“ sollten nicht mehr „nicht
    gelesen“ sagen.
12. Für die PR-Beschreibung: Das Bgld. Finanzgebarungs- und Spekulationsverbotsgesetz (20001150) darf nicht damit ausgelassen werden,
    dass NÖ § 3 Z 4 die Fremdwährungsregel enthalte; NÖ-Recht gilt im Burgenland nicht. Ehrlich ist „nicht modelliert“.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1: NÖ nur Land und Sektor Länder | Adressaten im Kopf, Fragen auf das Land umgestellt, §§ 69a bis 69e NÖ GO als nicht modelliert genannt. |
| 2: Vorbehalt zur Ermächtigung | Gestrichen; das GRFG gilt, § 3 Abs 9 verlangt die Verordnung. |
| 3: § 6 Abs 4 GRFG | `fremdwaehrung` hat die Eingabe `altRollierung`. |
| 4: Anschlussfinanzierungen | Kopf und Docstrings: Ausnahme, kein Verbot. |
| 5: Verordnung seit 21. 12. 2013 | `zulassungVerordnung` leitet das aus dem Datum ab, vor Geltung `offen`; Frage neu gefasst. |
| 6: „allein oder mit anderen“ | Im Docstring ergänzt. |
| 7: Finanzgeschäfte-Verordnung | § 2 genannt; Eingabe umfasst die weiteren Voraussetzungen. |
| 8: § 7 der NÖ-Verordnung | Als Annahme im Kopf. |
| 9: § 3 Z 5 | Docstring von `kreditVorgaben` und Tag-Begründung eingeschränkt. |
| 10: „Jede Funktion“ | Berichtigt. |
| 11: Burgenland ab 2028 | § 3 und § 6 gelesen; Kopf berichtigt. |
| 12: Burgenland 20001150 | Bleibt ausgelassen; im Beitrag wird nicht behauptet, seine Währungsregel sei durch die NÖ-Regel abgedeckt. |
| Übergang nach 2016 | `uebergangAnschluss` gibt auch nach dem 31. Dezember 2016 `nein`, wenn die Art, Z 1 oder Z 2 sicher fehlt (Nachtrag der Schlussdurchsicht). |
