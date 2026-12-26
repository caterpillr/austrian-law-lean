# Review: FamZeitbG Personenkreis (25. 12. 2026)

Geprüft: `FamZeitbG/Personenkreis.lean`, `Fragen/FamilienzeitbonusPersonen.lean`, Änderung in `FamZeitbG/Anspruch.lean`. Kein Lake-Build.

## Schritt 1 (vor dem Diff niedergeschrieben)

F1 nein; F2 ab Tag 20 (spätestens Tag 63); F3 nein; F4 ja; F5 offen (Wortlaut nennt Adoption bei der Frau nicht); F6 ja; F7 schadet nicht; F8 nach Wortlaut nein oder offen.
Grenztage: Übernahme 63 ja / 64 nein; Pflege 182 nein / 183 ja; 28. 2. 2017 nein / 1. 3. ja; Karenz 9. 3. 2026 zählt, 10. und 11. 3. nicht sicher bzw. nicht; erster Tag 7. 7. 2017.
Abgleich: Die Fragenantworten stimmen überein (F8 ist durch 10 ObS 38/19i zu „nein“ entschieden), die Grenztage auch.

## Funde

1. **Klasse 1, `giltAlsVater`, Zweig `.adoptivOderPflegemutter true`.** Die Pflege wird nicht gelesen. `giltAlsVater (.adoptivOderPflegemutter true) ⟨100, .ja, false⟩ = .offen`, ebenso bei Krisenpflege. Schon ein Mann wäre nach § 2 Abs 6 ausgeschlossen (`.nein`), und die Materialien stellen nur Frauen „in der Situation eines Adoptiv- oder Dauerpflegevaters“ gleich. Feststehend muss offen schlagen. Weil die Rolle Adoptiv- und Pflegemutter zusammenlegt, lässt sich das erst nach einer Trennung richtig sagen: Pflegemutter `Wertung.und .offen (dauerpflege p)`, Adoptivmutter `.offen`. Der Docstring („bleibt es beim offenen Ergebnis“) ist mitzuziehen.

2. **Klasse 2, `erwerbErfordernis` und `fensterAnfang`.** Beide rufen `anwendbar bezugsbeginn` auf, § 12 Abs 1 stellt aber auf die **Geburt** ab. Kind geboren am 20. 2. 2017, Bezug ab 5. 3. 2017: Das Gesetz gilt nicht, das Modell liefert trotzdem `some .ja`. Der Dateikopf („liefern vor dem Geltungsbeginn `none`“) und der Docstring („der Bezug begänne vor dem Geltungsbeginn (§ 12 Abs 1)“) sagen das Falsche; `praesenzdienst_zaehlt_nicht` prüft das falsche Datum mit. Abhilfe: Geburtstag als Parameter.

3. **Klasse 2, `## Befunde`, Punkt Karenz.** Die Aussage ist allgemein („Liegen die 182 Tage ganz in einer Karenz …, ist das Erfordernis erfüllt“), `karenz_im_fenster` ist aber ein einzelnes Beispiel (Kind 1. 3. 2025, Bezug 4. 5. 2026). Es fehlt auch die Bedingung „ohne Leistung aus der Arbeitslosenversicherung“: Mit `.arbeitslosengeld` ist das Ergebnis `.nein`. Abhilfe: Allsatz beweisen oder „zum Beispiel“ schreiben und die Bedingung nennen.

4. **Klasse 3, `AustrianLawLean.lean` und `site/module.md`.** Die erzeugten Dateien sind nicht erneuert. `python3 tools/module_erzeugen.py --pruefen` meldet FEHLER (beide Importe und die Tabellenzeile fehlen). Damit ist das Gate rot, und die neuen Module werden beim Bau der Bibliothek nicht mitgebaut.

5. **Klasse 3, `giltAlsVater .anderePersonElternteil144` und Wortlautfrage „andere Person“.** „Sagt keiner der Texte“ trifft nicht zu: § 144 Abs 3 ABGB, im selben Dateikopf zitiert, wendet die Vater-Bestimmungen anderer Bundesgesetze auf den anderen Elternteil sinngemäß an. `.offen` kann als Lesart bleiben (§ 2 Abs 5 nennt nur die Frau), dann mit dieser Begründung und Gegenlesart `.ja`.

6. **Klasse 3, `zugang` / `beginnZulaessig`.** `uebernahme = none` heißt „leibliches Kind“, wird aber bei jeder Rolle angenommen. `zugang ⟨2026,5,4⟩ .adoptivvater p none 0 = some .ja`, obwohl keine Übernahme vorliegt (§ 3 Abs 3). Die unmögliche Eingabe ist abzufangen.

7. **Klasse 3, `zaehlt (.karenzVKG …)`.** Ein Tag vor der Geburt des Kindes zählt als Karenz: `zaehlt ⟨2026,1,1⟩ (.karenzVKG ⟨2027,1,1⟩ 182) = .ja`. Eine Karenz vor der Geburt gibt es nicht.

8. **Klasse 3, `vorrecht`.** „zuerst“ wird nach Tagen verglichen; bei gleichem Tag entscheidet sofort die Betreuung, auch wenn ein Antrag am Vormittag und einer am Nachmittag einlangte. Das steht nicht unter `## Annahmen`.

9. **Klasse 3, Docstring `praesenzdienst_zaehlt_nicht` („Zivil- oder Präsenzdienst“).** 10 ObS 38/19i entscheidet über den Präsenzdienst (Grundwehrdienst). Der Zivildienst ist eine Analogie und so zu kennzeichnen, oder das Wort fällt weg.

## Ohne Fund

* Sätze zu Übernahme, Dauerpflege und Vorrang sagen nicht mehr, als bewiesen ist; die Fragenprosa zu F1 bis F6 und F8 passt.
* „…“ steht nur für Normtext. Die Zuschreibungen an ErläutRV 1110 stimmen (Dauerpflege, Krisenpflege, Gleichstellung, 91. Tag, 182-Tage-Beispiel; 6. 7. 2017 bis 4. 1. 2018 sind wirklich 183 Tage).
* Die Aussagen zu 10 ObS 38/19i (Datum, ECLI, keine planwidrige Lücke) stimmen. § 2 Abs 5 bis 7 sind in den drei Fassungen gleich.
* Prüfblatt: § 5 (`NOR40184774`), § 7 (`NOR40243564`) und § 8 (`NOR40202054`) nachgelesen, „no effect“ trifft zu. Abfrage „Familienzeitbonus Adoptivkind“ wiederholt: 5 Treffer. Zusätzlich „Familienzeitbonus Krisenpflege“: 0.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `Rolle` trennt `adoptivmutter` und `pflegemutter`; bei der Pflegemutter wird die Dauerpflege gelesen (100 Tage oder Krisenpflege: nein). |
| 2 | `erwerbErfordernis` und `fensterAnfang` nehmen den Tag der Geburt (`erfasst`); Beispiel Geburt 28. 2. 2017 ergibt `none`. |
| 3 | Befund als Beispiel mit der Bedingung ‚keine Leistung aus der Arbeitslosenversicherung‘ gefasst. |
| 4 | `AustrianLawLean.lean` und `site/module.md` im Integrationsschritt neu erzeugt. |
| 5 | § 144 Abs 3 ABGB genannt, `offen` als Lesart mit Gegenlesart. |
| 6 | `beginnWert`: Bei Adoptiv- und Pflegeeltern ohne Tag der Übernahme ist der Zugang offen. |
| 7 | Ein Tag vor der Geburt des Kindes zählt nicht als Karenz (`karenz_nicht_vor_geburt`). |
| 8 | Vergleich nach Tagen als Annahme genannt. |
| 9 | Zivildienst gestrichen; der Docstring nennt nur den Präsenzdienst. |
