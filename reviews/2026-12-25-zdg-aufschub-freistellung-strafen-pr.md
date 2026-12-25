# Semantisches Review vom 25. Dezember 2026: ZDG Zuweisung, Aufschub, Dienstfreistellung, Strafen (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/ZDG/Zuweisung.lean`, `Aufschub.lean`, `Dienstfreistellung.lean`, `Strafen.lean`, `AustrianLawLean/Fragen/Zivildienst.lean`.

## Prüfumfang

* Zuerst Gesetzestext (ZDG, Fassung 24. 12. 2026), Fragentexte und Signaturen gelesen und Antworten, Grenztage und je Modul einen
  abweichenden Fall notiert, dann mit dem Modell verglichen.
* `tools/zitate.py` für die vier Module und die Fragen: ohne Fehler. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele unten sind aus den
  Definitionen von Hand gerechnet.
* Rechtsprechung, Stichprobe: VwGH 2000/11/0009 (X01) sagt, was `Aufschub.lean` zitiert.
* Die beiden Reviews vom 24. 12. 2026 wurden erst am Schluss gelesen: Die unter „Erledigung“ genannten Korrekturen stehen im Code, in
  `ZDG/Dauer.lean` und in `site/befunde.md`.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5.**

## Klasse 2: Sachliche Widersprüche

**2.1 § 8 Abs 2 Satz 3: „bis zu drei Werktage vor“ wird um einen Werktag zu streng gerechnet**
`Zuweisung.lean`, `Genehmigung.werktage`, `genehmigungZulaessig`, `drei_werktage_genuegen`.
Das Feld zählt die Werktage „zwischen der Genehmigung und dem Dienstantritt“, verlangt wird `3 ≤ werktage`. „Bis zu drei Werktage vor dem Tag“
lässt die Genehmigung noch am dritten Werktag vor dem Antritt zu. Antritt Montag, 1. 3. 2027: Werktage davor sind Samstag 27. 2. (1), Freitag
26. 2. (2), Donnerstag 25. 2. (3). Genehmigung am 25. 2. ist zulässig; dazwischen liegen aber nur zwei Werktage, das Modell antwortet
`some .nein` (Zweckausnahme `.nein`).
Vorschlag: das Feld als „Werktage vor dem Dienstantritt, den Tag der Genehmigung mitgezählt (25. 2. zum 1. 3.: 3)“ fassen, auch unter
„Nicht modelliert“, und dieses Datum als Beispiel dazunehmen.

## Klasse 3: Unvollständig oder überzogen

**3.1 `aufschubEins` gewährt den Aufschub auch nach Abschluss der Ausbildung**
`Aufschub.lean`, `AufschubEins`, `aufschubEins`.
§ 14 Abs 1 gewährt „bis zum Abschluß der begonnenen Ausbildung“. Die Funktion fragt nur, ob am Stichtag des § 25 Abs 1 Z 4 WG 2001 eine
Ausbildung lief, und antwortet bis zum 15. September der Höchstgrenze `.ja`, auch wenn die Ausbildung längst beendet ist (Abschluss 2026,
`aufschubEins ⟨2027,3,1⟩ ⟨2004,6,2⟩ ⟨true, true, .nein⟩ = .ja`).
Vorschlag: Feld „Ausbildung am Tag `tag` noch nicht abgeschlossen“ mit Beispiel.

**3.2 § 11 Abs 2 Satz 2 fehlt beim Beginn des siebenten Monats**
`Dienstfreistellung.lean`, `halbeSiebenterMonat`.
Hat der Antritt erst nach dem Monatsersten zu erfolgen, „so gilt dieser Monatserste als Beginn der Ableistung“. Docstring und Parameter `beginn`
sagen das nicht. Antritt Montag, 3. 5. 2027: Mit dem Antrittstag liefert die Funktion den 3. 11., richtig ist der 1. 11. 2027.
Vorschlag: `beginn` im Docstring als Monatsersten nach § 11 Abs 2 festlegen oder die Funktion auf den Monatsersten rechnen lassen, mit diesem
Beispiel. Im Prüfblatt ist § 11 als „keine Wirkung: Bescheidinhalt“ geführt; das ist zu berichtigen.

**3.3 `frage_24_tage_krank`: „krank“ ist nicht „dienstunfähig“**
`Fragen/Zivildienst.lean`.
Die Antwort lautet für 24 Tage Krankheit „Ja“. § 19a Abs 1 und 2 verlangen Dienstunfähigkeit, also Unfähigkeit zu jedem Zivildienst (so auch der
im Modul `Dienstfreistellung` angeführte Rechtssatz Ro 2022/11/0016, J02).
Vorschlag: „Ich bin insgesamt 24 Kalendertage aus gesundheitlichen Gründen zu jedem Zivildienst unfähig.“

## Klasse 4: Kleinere Unschärfen

* **4.1** `frage_30_tage_nicht_angetreten` rechnet mit dem ordentlichen Zivildienst, die Frage sagt es nicht; im außerordentlichen greift § 60
  schon ab dem neunten Tag. Vorschlag: „meinen ordentlichen Zivildienst“.
* **4.2** `frage_aufschub_nachteil`: „Ja“ ohne die Höchstgrenze des § 14 Abs 3 (15. September des Jahres der Vollendung des 28. Lebensjahres).
  Vorschlag: in der Antwort ergänzen.
* **4.3** `nichtEingerechnet` rechnet `beginn + 7` ohne Kalender. Beginn Samstag, 6. 3. 2027, Übermittlung Montag, 15. 3.: `zumutbar .ja` ergibt
  `.ja`. Das erste Review dazu hat den Kalendertag bewusst beibehalten; der Docstring nennt diese Lesart (keine Verschiebung) aber nicht, während
  §§ 22 Abs 1a, 56 Abs 2 und 58 Abs 3 am freien Tag `offen` geben. Vorschlag: Lesart mit Gegenlesart im Docstring nennen oder `offen`.
* **4.4** Sätze, die nur eine Definition entfalten, stehen ohne diesen Hinweis als „Befund“, teils als Schlüsselsatz der Modultabelle:
  `meldepflicht_gdw`, `halbeSiebenterMonat_nur_ab_sieben`, `dienstbedingt_zaehlt_nur_mit_zustimmung`, `weisung_straflos_gdw`,
  `ohne_antrag_nur_oeffentlich`, `verweis_ohne_aufschub`, `nur_60_bis_62_freiheit`, `geld_hoechstens`. Vorschlag: im Docstring als ausgewiesen
  kennzeichnen.
* **4.5** `Strafen.lean`, `## Befunde`: „Wer sich für immer entziehen will, fällt nicht unter § 60“ gilt nicht bei tätiger Reue (§ 58 Abs 3, im
  selben Modul `reue_fuehrt_zu_60`). Beim Befund zur Reue fehlen „freiwillig“, „bereit“ und § 61 für den Fall des Abs 2. Vorschlag: ergänzen.

## Prüfblatt

Nachgelesen: §§ 8a, 10, 11 und 71 bis 75b. Bis auf § 11 (Fund 3.2) trägt die Einordnung.

## Erledigung

Jeder Fund wurde gegen Code und Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| 2.1 | Behoben: `Genehmigung.werktage` zählt die Werktage, um die die Genehmigung vor dem Antritt liegt (Genehmigungstag mitgezählt); Beispiele 25. und 26. Februar 2027. |
| 3.1 | Behoben: Eingabe `abgeschlossen` in `AufschubEins`, Beispiel. |
| 3.2 | Behoben: `halbeSiebenterMonat` zählt ab dem Monatsersten (§ 11 Abs 2 Satz 2), Beispiel. |
| 3.3 | Behoben: Frage nennt die Unfähigkeit zu jedem Zivildienst. |
| 4.1, 4.2 | Behoben: Fragetext ergänzt. |
| 4.3 | Lesart und Gegenlesart im Docstring von `nichtEingerechnet` genannt. |
| 4.4 | Die genannten Sätze als ausgewiesen gekennzeichnet. |
| 4.5 | Befunde in `ZDG.Strafen` ergänzt. |
