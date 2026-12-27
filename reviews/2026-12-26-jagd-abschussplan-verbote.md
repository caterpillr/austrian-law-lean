# Review: Jagdgesetze Steiermark (§§ 56, 58) und Tirol (§§ 37 bis 40): Abschussplan und Verbote

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit
den Modulen `StmkJagdG/Abschuss.lean`, `StmkJagdG/Verbote.lean`, `TirJagdG/Abschuss.lean`, `TirJagdG/Verbote.lean` und
`Fragen/JagdAbschuss.lean`. Gelesen: RIS-Texte Stmk §§ 2, 49, 56 bis 59, 61, 73, 77, 82j, 84; Tir §§ 2, 36, 36a, 37 bis 40, 52a, 70.

`tools/zitate.py` über die vier Module: keine Beanstandung. Judikatur wiederholt: VwGH zu Tir § 40 (ein Treffer, Ra 2017/03/0012, Wortlaut wie
zitiert), Stmk § 58 (kein Treffer), Stmk § 56 (44 Rechtssätze; die nach Stichwörtern gesichteten ändern keinen Befund unten).

## Klasse 1: falsches Ergebnis

**1. Jährlingsbock ohne Ersatzabschuss.** `StmkJagdG.Abschuss.ersatzErlaubt` gibt für `.rehJaehrlingsbock` durchwegs `some false`. § 56 Abs 3f:
„Anstelle des im Abschussplan festgesetzten Abschusses von Rehböcken dürfen auch Kitze und Geißen erlegt werden.“ Ein Jährlingsbock ist ein
Rehbock (Abs 3d nennt „Jährlingsböcke“). Gegenbeispiel: `ersatzErlaubt ⟨2026,10,1⟩ .rehJaehrlingsbock .rehKitz` ist `some false`.
*Vorschlag:* `.rehJaehrlingsbock` mit `.rehKitz`, `.rehAltgeiss`, `.rehSchmalgeiss` ergänzen. Ob ein Jährlingsbock zugleich „Böcke der Klasse III“
ist oder selbst statt eines Bocks der Klasse I oder II erlegt werden darf, sagt der Text nicht (siehe 6): nicht als `false` behaupten.

**2. Spießer und Schmalspießer als zwei Stücke mit verschiedener Planart.** Abs 3f nennt „Hirsche der Klasse III vom vollendeten ersten Lebensjahr bis
zum vollendeten zweiten Lebensjahr (Spießer)“, Abs 3d setzt für „Schmalspießern“ den Mindestabschuss. Im Modell ist `.rotHirschIII true` ein
Pflichtabschuss, `.rotSchmalspiesser` ein Mindestabschuss. Gegenbeispiel: `erfuellt … .rotHirschIII true` mit Soll 2, Ist 3 ist `some false`, mit
`.rotSchmalspiesser` `some true`. Auch `ersatzErlaubt … (.rotHirschIII false) .rotSchmalspiesser` ist `some false`, obwohl der Text den Spießer zulässt.
*Vorschlag:* einen Konstruktor streichen oder beide gleich behandeln (`.mindest`, gleiche Ersatzregel) und die Lesart „Spießer = Schmalspießer“
nennen; bleibt sie offen, die Planart als offen führen.

**3. Tirol: kümmerndes und krankes Wild zur Nachtzeit.** § 39 Abs 1 erlaubt den Abschuss ausdrücklich „zur Nachtzeit“.
`TirJagdG.Verbote.nachtjagdVerboten` hat dafür keine Eingabe; `ausnahme` ist als Verordnung oder Bewilligung nach Abs 2 bis 3 beschrieben.
Krankes Rehwild bei Nacht ergibt `some ja`. `fuetterungVerboten` berücksichtigt § 39 Abs 1 dagegen.
*Vorschlag:* Parameter `kuemmerndOderKrank : Wertung` wie bei `fuetterungVerboten`, Satz für beide Ausgänge, `@key p39/abs1`.

**4. Steiermark: Nachtzielgerät bei verletztem Wild.** § 58 Abs 3d nimmt verletztes, krankes und in Not geratenes Wild von Abs 2 Z 5, 6, 10 und 11
aus, sofern nicht tierquälerisch. `nachtzielgeraetErlaubt` kennt nur die Fälle des Abs 3b und gibt sonst `some false` („Ohne Fall … gilt das
Verbot“). `nachtjagdVerboten` hat die Ausnahme (`notWild`).
*Vorschlag:* `notWild` auch hier; dann ist weder Kurs noch Zustimmung nötig (die stehen nur in Abs 3b).

## Klasse 2: erhebliche Lücke oder nicht ausgewiesene Lesart

**5. Höchstabschüsse nach Abs 3b, 3c und § 57 fehlen ohne Hinweis am Ergebnis.** Abs 2 gilt nur, „soweit im Folgenden nicht anderes bestimmt ist“.
Mit Genehmigung nach dem geltenden Abs 3b sind Kahlwild, Hirsche III, Muffel- und Damwild unbegrenzt frei und Hirsche I und II ein Höchstabschuss;
nach Abs 3c (Antrag) und § 57 (Bescheid) gibt es weitere Höchstabschüsse. `planArt` hat keine Eingabe dafür und antwortet `.pflicht` oder
`.mindest`; `massnahmen` folgt. Unter „Nicht modelliert“ steht nur „Abs 3b Satz 1 ab 1. April 2027“ und Abs 3c, das geltende Abs 3b fehlt.
*Vorschlag:* Eingabe für die Genehmigung (dann `.hoechst` bzw. unbegrenzt) oder die Annahme „ohne Genehmigung nach Abs 3b, 3c und ohne Anordnung
nach § 57“ in Docstring, Dateikopf und Frage.

**6. Klasse III und Jährlingsbock.** `.rehBockIII` (Pflicht) und `.rehJaehrlingsbock` (Mindest) stehen als verschiedene Stücke, ohne dass der Text das
Verhältnis bestimmt. Ist der Jährlingsbock ein Bock der Klasse III, widersprechen sich die Planarten wie in 2.
*Vorschlag:* als Lesart ausweisen oder für `.rehBockIII` offen führen.

**7. Erfüllung ohne Ersatzabschüsse und Verminderungsabschüsse.** `erfuellt` rechnet `ersatzErlaubt` nicht ein. Die Frage
`frage_stmk_rehbock_vier` antwortet unbedingt „Nein“; hat die Person statt des fünften Bocks ein Kitz oder eine Geiß erlegt, ist das nach Abs 3f
zulässig. Außerdem kommen Abschüsse nach § 61 Abs 1 „zusätzlich zum nach § 56 festgesetzten Abschuss“ und dürfen nicht in `ist` stehen.
*Vorschlag:* beides im Docstring von `erfuellt` und in der Frage nennen („und nichts an seiner Stelle“), oder die Ersatzstücke mitrechnen.

**8. Anrechnung für Wild ohne Abschussplan.** § 58 Abs 6 rechnet nur „Wild, für das ein Abschussplan besteht“, an. `anrechnung` kennt nur `fundort`
und `anschuss` und gibt auch für `.haarwildSonst`, Federwild ohne Plan und `.schwarzwild` eine Anrechnung aus.
*Vorschlag:* dritter Ausgang `.keine` (oder `Option`) für Wild ohne Plan.

**9. Tirol: Bedenken der Hegemeisterin führen zum besseren Ergebnis.** `entscheidung true ja true false true` ist `genehmigenMitKuerzung`,
`entscheidung true ja false false true` (mit Bedenken) ist `genehmigen` ohne Kürzung. Das Verhältnis von § 37b Abs 3 (nach Verhandlung
genehmigen) zu Abs 1a ist eine offene Lesart und wird nicht genannt.
*Vorschlag:* bei `verhandelt` und nicht erfüllten Vorjahren in beiden Fällen gleich entscheiden (Kürzung oder `.offen`) und die Lesart nennen.

## Klasse 3: kleinere Unschärfen

**10. Falscher Tag im Docstring von `meldung_beispiel`.** Der siebente Werktag nach Freitag, 23. Oktober 2026, ist mit Samstagen Montag,
2. November, nicht der 31. Oktober (das ist der sechste). Die Grenze 2./3. November und 4./5. November ist nicht durch Beispiele belegt.
*Vorschlag:* Text berichtigen; `= some ja` für den 2. und `= some offen` für den 4. November ergänzen. Ebenso im Arbeitsblatt des Pakets.

**11. Funktionen ohne Fassungsgrenze.** `raufusshahnFreigabe` antwortet für jedes Datum (auch nach dem 31. März 2027 und vor dem 7. Juli 2026),
`vorbesprechungRechtzeitig` für jedes Jahr. Der Dateikopf nennt nur die datierten Funktionen.
*Vorschlag:* `Option` mit `inFassung` bzw. Geltungsbeginn, oder im Docstring ausweisen.

**12. `entscheidung` mit `verhandelt = true` und `.offen`** liefert wieder `verhandlung`, obwohl sie stattgefunden hat. Nach Abs 4 bleibt dann die
Festsetzung von Amts wegen, sofern die Gewährleistung nicht feststeht. *Vorschlag:* Ausgang `.offen`.

**13. Abs 3c zweiter Teil** (Reviereinrichtung nur „längstens für die Dauer der Jagdperiode“) fehlt in `einrichtungVerboten` ohne Hinweis.

## Klasse 4: Prosa

**14.** `nacht_schwarzwild`: „verletztes Wild immer“, bewiesen nur für Rehwild.
**15.** `fallwild_nach_erfuellung` und `fallwild_laufend` entfalten nur die Definition, sind nicht so gekennzeichnet und stehen im Befund.
**16.** „Nicht modelliert“ in `TirJagdG/Verbote.lean` nennt Bolzen und Pfeile (lit c) nicht, auch nicht die Strafe von 2 000 Euro nach § 70 Abs 2 Z 19
zu Abs 5. Die Reihenfolge der Kürzung (§ 37b Abs 1a, 4: von den hochwertigsten Klassen abwärts) fehlt in `TirJagdG/Abschuss.lean`.
**17.** `schrotVerboten` (Tirol): `fangOderHege` meint laut Docstring nur den Schuss mit Schrot; der Name sagt das nicht.
**18.** `Stueck` hat kein Elch- und Sikawild, ohne Hinweis.

## Arbeitsblatt des Pakets (Stichproben)

* Stmk § 82j: keine Wirkung, bestätigt.
* Stmk § 59 bis 61: als „Fütterung/Auswildern“ geführt; § 61 (Verminderung des Wildstandes) wirkt auf die Planerfüllung (7). § 57 (Höchstabschuss
  durch Bescheid) kommt nicht vor (5).
* Tir § 52a: Ausnahmen betreffen lit a und f, für die gerechneten Funktionen ohne Wirkung. § 39 Abs 1 ist als modelliert geführt, wirkt aber im
  Nachtverbot nicht (3).

## Ohne Befund

Planarten nach Abs 2 und 3d im Übrigen, Ein-Prozent-Grenze, Energiewerte und Schrot (Stmk), Nachtzeiten beider Länder samt offener Grenzminute,
Fristen des § 37a Abs 8, § 37b Abs 8, § 37c Abs 1, § 40 Abs 5 (Vorlauf und 14 Tage), Trophäen- und Grünvorlage, Strafrahmen, Ankirrung samt
Rechtssatz.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | `ersatzErlaubt` gibt eine `Wertung`: Für Jährlingsböcke sind Kitz, Altgeiß und Schmalgeiß als Ersatz `ja`; Vertauschungen mit den Klassen I bis III sind `offen`. |
| 2 | Das zweite Stück `rotSchmalspiesser` ist entfernt; der junge Hirsch der Klasse III folgt Abs 3d. Die Gleichsetzung Spießer und Schmalspießer steht als Lesart am Konstruktor. |
| 3 | Tirol `nachtjagdVerboten` hat die Eingabe `kuemmerndOderKrank` (§ 39 Abs 1). |
| 4 | Steiermark `nachtzielgeraetErlaubt` hat die Eingabe `notWild` (§ 58 Abs 3d). |
| 5 | Die Annahme (keine Genehmigung nach Abs 3b oder 3c, kein Höchstabschuss nach § 57) steht bei `planArt`; Abs 3b, 3c, § 57 und § 61 stehen unter „Nicht modelliert“. |
| 6 | Die Lesart, dass Jährlingsbock und Bock der Klasse III verschiedene Stücke sind, ist genannt. |
| 7 | Der Docstring von `erfuellt` und die Frage zum Rehbock nennen Ersatzabschüsse und die Verminderung nach § 61. |
| 8 | `anrechnung` hat die Eingabe `abschussplanBesteht` und den Ausgang `keine`. |
| 9 | Nach einer Verhandlung oder mit Bedenken ohne Verhandlung ergibt nicht erfülltes Vorjahr `offen`, nicht mehr eine Genehmigung mit Kürzung. `nur_nichterfuellung` gilt nur ohne Verhandlung. |
| 10 | Docstring auf den 2. November berichtigt; Beispiele für den 2. und 4. November ergänzt. |
| 11 | `raufusshahnFreigabe` und `vorbesprechungRechtzeitig` geben außerhalb der gelesenen Fassung `none`. |
| 12 | Nach einer Verhandlung liefert `.offen` jetzt `offen` statt `verhandlung`. |
| 13 | Die Befristung und Entfernung der Reviereinrichtung nach Abs 3c steht unter „Nicht modelliert“. |
| 14 | Docstring auf Rehwild eingeschränkt. |
| 15 | Beide Sätze sind als ausgewiesen gekennzeichnet und aus den Befunden genommen. |
| 16 | Bolzen und Pfeile und die Strafe bis 2 000 Euro stehen unter „Nicht modelliert“. |
| 17 | Umbenannt in `fangOderHegeschussMitSchrot`. |
| 18 | Elch- und Sikawild stehen unter „Nicht modelliert“. |
| Arbeitsblatt | § 57 und § 61 im Prüfblatt richtig benannt; § 39 Abs 1 wirkt jetzt im Nachtverbot (3). |
