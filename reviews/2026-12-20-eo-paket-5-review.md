# Review EO Paket 5 (PR #1213, Head 765e865b)

Quelle: https://github.com/haraldschilly/austrian-law-lean/pull/1213#issuecomment-7887542617

## Review EO Paket 5

Danke! Das frühe Gate auf Head 765e865b ist in allen Spalten grün. Das unabhängige Review hat 9 Befunde gefunden, keiner in Klasse 1 oder 2: 6 in Klasse 3, 3 in Klasse 4.

**Klasse 3**
1. **§ 65 Abs 1 mit § 521 ZPO** (`Rekurs65.lean:324`, `:329`, Kopf `:191`, Satz `:640`): Die Rekursfrist wird fest ohne Verfahrenshilfeantrag gerechnet, `rekursRechtzeitig65` gibt trotzdem `ausgeschlossen`. Der Antrag sollte eine Eingabe sein, sonst `offen`. Die Auslassung von § 222 ZPO trägt dagegen, wegen § 78 Abs 2 Z 3.
2. **§ 78 Abs 1 mit § 65 Abs 3 und § 521a ZPO** (`Kosten74.lean:498`): `nachStreitanhaengigkeit` ist fest `true`. Die Annahme trägt, ist aber eine Lesart. Sie gehört als Eingabe oder unter die Wortlautfragen.
3. **§ 73 Satz 2** (`Ediktsdatei71.lean:268`, `:473`): „insoweit“ ohne „nur“ macht `befugnis` zu `ausgeschlossen`. Der Docstring von `einsicht73_dritter_wie_219` folgert sogar, dass mit Zustimmung beider Parteien keine Einsicht möglich sei. Das ist ein Umkehrschluss ohne Text, richtig wäre `nichtGeregelt`.
4. **§ 63b** (`Bewilligung63.lean:307`): Ab 100 Euro gibt `strafe63b` für jeden Betrag `besteht`, obwohl § 63b nur das Mindestmaß nennt. Außerdem passen die Zweige nicht zusammen: Bei `mutwillig = offen` unter 100 Euro ergibt sich `ausgeschlossen`, bei `nein` dagegen `nichtGeregelt`.
5. **Doppelte Fristrechnungen und Entfaltungssätze:**
   - `beschwerdefristEnde68`, `widerspruchsfristEnde70`, `einspruchsfristEnde54c` und `fristEnde74` sind dieselbe Rechnung. Bitte eine gemeinsame Funktion verwenden.
   - `widerspruchsfrist70_wie_54c` ist nur `rfl`, und ein Mutant überlebt.
   - Ebenso reine Entfaltungen sind `ersatz74_wie_41ZPO`, `sinngemaess78_wie_41ZPO`, `sinngemaess78_wie_528`, `kurator71a_wie_119ZPO` und `bekanntmachung71_wie_115ZPO`.
6. **Konstanten-Hälften** (`Kosten74.lean:616`, `:742`, `:748`): `vollstreckbar74_gegen_63a`, `aberkennung75_titel_und_63a` und `aberkennung75_dritter_und_63a` verbinden unabhängige Fakten, die zweite Hälfte ist eine Konstante per `decide`.

**Klasse 4**
7. **`Kosten74.lean:391`:** Der Docstring von `Grund75.impugnationsklage36` spricht vom „Widerspruch (§ 36)“. § 36 ist aber die Impugnationsklage, der Widerspruch steht in § 70.
8. **`Rekurs65.lean:96`:** Kopf und Docstrings setzen Parameternamen in Code-Schrift (`abgesondertVersagt`, `andersBestimmt`, `aufgefordert` und weitere).
9. **`Kosten74.lean:328`:**
   - `pauschale74b` kürzt per Nat-Subtraktion. Das Ergebnis stimmt, widerspricht aber der Hausregel.
   - Der Docstring „Kein Nachweis: `none`“ bei `einspruchskosten63a` ist missverständlich.

Ob § 126 Abs 2 ZPO über § 78 EO immer gilt (`rahmen7` gegen ZPO.Kostenentscheidung48), ist kein Befund dieses Pakets. Es betrifft alle EO-Module, deshalb sammle ich es als Folgearbeit.

Bitte alle Befunde als Fix-Commit auf diesem Branch beheben. Den Review-Bericht bitte als `reviews/2026-12-20-eo-paket-5-review.md` mitcommitten. Für geänderte Definitionen bitte einen Mutationsnachlauf machen.

<details><summary>Vollständiger Review-Bericht</summary>

# Review EO Paket 5 (§§ 63 bis 78), PR #1213, Head 765e865b

Lesart: alle vier Module (Bewilligung63, Rekurs65, Ediktsdatei71, Kosten74) vollständig am Code gelesen, Gesetzestext über `tools/saetze.py` (§§ 63 bis 78). Nichts geändert, kein Gate, keine RIS-Abfrage.

## Befunde

Kein Befund der Klasse 1 und kein Befund der Klasse 2 mit Gewicht. Klasse 3 und 4:

1. Klasse 3, § 65 Abs 1 mit § 521 ZPO / § 78 Abs 2 Z 3 (Rekurs65.lean:324, 329, Annahmen :191, Satz :640). Die Rekursfrist rechnet fest ohne Verfahrenshilfeantrag (§ 464 Abs 3 ZPO); `rekursRechtzeitig65` gibt trotzdem `ausgeschlossen`. Die Annahme steht nur im Kopf, nicht als Eingabe oder Spannung; richtig wäre ein Eingabeparameter (wie in `ZPO.Rekursverfahren521.rekursRechtzeitig521`, dort `.keiner`/`v`) oder `offen` bei Antrag. Die Auslassung von § 222 ZPO trägt dagegen (§ 78 Abs 2 Z 3 sagt wörtlich „Hemmung von Fristen … nach § 222 ZPO“ nicht anzuwenden).
2. Klasse 3, § 78 Abs 1 mit § 65 Abs 3 und § 521a ZPO (Kosten74.lean:498, `rekursschrift78`). `nachStreitanhaengigkeit` ist fest `true`. Die Annahme „Exekutionsverfahren gilt wie Prozess nach Streitanhängigkeit“ ist vertretbar (Anhängigkeit mit dem Antrag; Z 1 und Z 2 betreffen nur Entscheidungen im laufenden Verfahren), aber eine Lesart des Verweises ohne Textgrundlage in der EO. Sie steht im Docstring und im Kopf (Zeile 162), nicht unter „Spannungen“ oder „Lesarten“. Richtig wäre: als Lesart oder Wortlautfrage führen (wie `LesartRechtskraft63a`), mindestens in die Wortlautfragen aufnehmen.
3. Klasse 3, § 73 Satz 2 (Ediktsdatei71.lean:268 `einsicht73`, Satz :473 `einsicht73_dritter_wie_219`). „insoweit sie ein rechtliches Interesse glaubhaft machen“ steht ohne „nur“; das Modell macht daraus über `befugnis` `ausgeschlossen`, und der Docstring von `einsicht73_dritter_wie_219` behauptet, mit Zustimmung beider Parteien lasse § 73 die Einsicht nicht zu. Das ist ein Umkehrschluss ohne Textgrundlage (Hausregel „sofern/insoweit ohne nur nicht abschließend“); § 219 Abs 2 ZPO wird über § 78 nicht ausgeschlossen. Richtig: bei fehlendem Interesse `nichtGeregelt`/`offen` (ob § 219 über § 78 die Zustimmungsfälle ergänzt, ist die Wortlautfrage, die für Abs 1 schon als `offen` geführt ist); der Satz „§ 73 nicht“ ist zu streichen oder als Lesart zu führen.
4. Klasse 3, § 63b (Bewilligung63.lean:307, `strafe63b`). (a) Ab 100 Euro gibt das Modell `besteht` für jeden Betrag; § 63b verlangt aber nur „mindestens 100 Euro“ nach Ermessen, also nicht „aufzuerlegen ist genau dieser Betrag“. Besser: Betrag zulässig/mit Wortlaut verträglich. (b) Bei `mutwillig = offen` und Betrag unter 100 Euro folgt `ausgeschlossen` (Satz `strafe63b_grenze`: `strafeBeide63b .offen 9999 = ausgeschlossen`), bei `nein` dagegen `nichtGeregelt`. Eine Strafe unter 100 Euro nach anderer Grundlage (§ 220 ZPO über § 78) bleibt möglich; bei `offen` wäre `offen` oder `nichtGeregelt` richtig.
5. Klasse 3, Doppelte Begriffe und Entfaltungssätze (Wiederverwendung): `beschwerdefristEnde68` (Rekurs65.lean:485), `widerspruchsfristEnde70` (:516), `Bewilligungsverfahren54b.einspruchsfristEnde54c` und `fristEnde74` (Kosten74.lean:245) sind dieselbe Rechnung (Tage plus `rahmen7 .keine .zpo126`); `rechtzeitig70` doppelt `rechtzeitig54c`. Die Sätze `widerspruchsfrist70_wie_54c` (Rekurs65.lean:736, in der Modultabelle) und `beschwerdefrist68_...` sind `rfl` über diese Dopplung; der Mutationsbericht bestätigt es (`beschwerdefristEnde68` statt `widerspruchsfristEnde70` überlebt). Ebenso reine Entfaltung: `ersatz74_wie_41ZPO` (Kosten74.lean:522), `sinngemaess78_wie_41ZPO` (:793), `sinngemaess78_wie_528` (:797, Modultabelle; `sinngemaess78 .sonstige .nein x = x` per `rfl` sagt nur, dass die Hilfsfunktion die Identität ist), `kurator71a_wie_119ZPO`, `bekanntmachung71_wie_115ZPO`. Richtig: eine gemeinsame Tagesfrist-Funktion wiederverwenden; die „wie ZPO“-Sätze nur behalten, wo sie ein echtes Ergebnis binden. Die Modultabelle sollte stattdessen stärkere Sätze nennen.
6. Klasse 3, Brückensätze aus unabhängigen Teilen: `vollstreckbar74_gegen_63a` (Kosten74.lean:616; zweite Hälfte `exekution63a l false ≠ besteht` hängt nicht an `vollstreckbar74`), `aberkennung75_titel_und_63a` (:742) und `aberkennung75_dritter_und_63a` (:748; zweite Hälfte ist je eine Konstante per `decide`). Sie belegen keine Verbindung der Normen, nur zwei getrennte Fakten.
7. Klasse 4, `Grund75.impugnationsklage36` (Kosten74.lean:391): Docstring „Widerspruch gegen die Exekutionsbewilligung (§ 36)“; § 36 ist die Impugnationsklage (Einwendungen gegen die Exekutionsbewilligung), „Widerspruch“ ist heute § 70. Richtig: „Klage nach § 36“.
8. Klasse 4, Rekurs65.lean:96: Kopftext (Einordnung zu RS0002278) setzt den Parameter `abgesondertVersagt` in Code-Schrift. Hausregel: keine Backticks um Parameternamen im Kopftext. (Docstrings der Definitionen verwenden Backticks um Parameter durchgehend, z. B. `andersBestimmt`, `aufgefordert`, `nachgewiesen`; diese stehen nicht in `site/code-ohne-api.txt`, die Webseitenprüfung meldet sie nach dem Bericht des Pakets nicht. Wenn die Hausregel auch Docstrings meint, betrifft es alle vier Module.)
9. Klasse 4, § 74b Abs 2 (Kosten74.lean:328 `pauschale74b`): Die Formel `gesamt - 500000 + 99999` nutzt abgeschnittene Nat-Subtraktion für den Fall bis 5 000 Euro (gewollt, Ergebnis stimmt, aber gegen die Hausregel „nicht still per Nat-Subtraktion kürzen“). Richtig: Fall `gesamt ≤ 500000` ausdrücklich. Außerdem Docstring `einspruchskosten63a`: „Kein Nachweis: `none`“ meint den Eingabewert, nicht das Ergebnis (Bewilligung63.lean, `einspruchskosten63a`).

Zu den Fragen im Auftrag:
* Rekursfrist 14 Tage ohne § 222 ZPO: trägt (§ 78 Abs 2 Z 3 Wortlaut; Fristen als im Gesetz bestimmte nach § 58 ebenfalls geprüft in `fristen68_70_mit_58`). Offen bleibt nur Befund 1 (Verfahrenshilfe).
* § 521a ZPO über § 78: „wie Prozess nach Streitanhängigkeit“ trägt als Annahme, ist aber als solche offenzulegen (Befund 2). Die Wortlautseite (`zweiseitig65`: Z 1 bis 3 nur `nichtGeregelt`, sonst `ausgeschlossen` wegen „nur“) ist richtig.
* rahmen7 gegen festes § 126 in `ZPO.Kostenentscheidung48`: kein Befund dieses Pakets, Folgearbeit. Kostenentscheidung48 rechnet ZPO-Fristen, für die § 126 unmittelbar gilt; die EO-eigenen Fristen (§§ 68, 70, 71a, 74) gelten nur über § 78 Abs 1, der Rahmen ist vorsichtiger, nie falsch (Satz `fristEnde74_wie_126`). Die Rekursfrist (Rekurs65:324) rechnet dagegen fest mit § 126 über § 521 ZPO. Ob § 126 Abs 2 über § 78 immer gilt, ist eine übergreifende Entscheidung (alle EO-Module); empfohlen: als Issue sammeln.
* Rechtssätze zu früheren Fassungen: für § 70 und § 69 Abs 1 und 2 sowie RS0116198 und die § 71-Rechtssätze (RS0105478, RS0002154, RS0002158) ordnungsgemäß als solche geführt; `NOR12038096` steht in `stand/EO-10001700.json` unter § 70 als `historisch` und nicht in der „Fassung:“-Zeile.
* Gericht bei Nicht-OGH-Rechtssätzen: LG Leoben, LG Wels, LG für ZRS Graz, LG Wiener Neustadt genau; RRI0000042 nur als „Landesgericht (ECLI-Gerichtscode LG00469)“, wie in den anderen EO-Modulen (RRD0000031, RRI0000040); einheitlich, kein Befund.

## Werkzeuge

* stellen (`--streng`, vier Module): 52/52 Absätze, 89/89 Sätze, 0 Fehler, 0 Warnungen. Beide `@nicht-modelliert` tragen: § 69 Satz 1 („Ersuchen an eine Behörde.“) ist eine Überschrift im Text; § 77 Satz 2 ist die Verordnungsermächtigung ohne Rechtsfolge im Einzelfall (keine Rechenregel).
* hinweise: 0 Fehler, 0 Hinweise, 135 Rechtssatz-Zitate geprüft. Einstufung: nichts zu prüfen.
* mutiere: nicht neu gelaufen (Worktree nicht gebaut). Endstände aus den Modulköpfen: Bewilligung63 109/97/87 getötet/10 überlebt; Rekurs65 85/68/62/6; Ediktsdatei71 59/51/49/2; Kosten74 120/99/93/6. Alle Überlebenden im Kopf begründet (kommutative Kleene-Glieder, symmetrisches `beide5b`, gleicher Tag bei `≤`/`<`, Wortlautsicht liest Parameter nicht). Zwei davon verdienen Beachtung und stützen die Befunde: in `rechtzeitig70` überlebt `beschwerdefristEnde68` (Befund 5), und `rueckersatz75` hat Wertungsparameter, die auf der Wortlautsicht nicht gelesen werden (fest `.nein`, begründet). Definitionen ohne Killer und Sätze ohne brechenden Mutanten sind mit Handmutanten behandelt (Bewilligung63 3/3, Rekurs65 9/9, Ediktsdatei71 12/13 mit gleichwertigem Überlebenden, Kosten74 15/15). `rahmen71a_spaet` und `aberkennung75_titel_und_63a` brechen nur mit Mutanten anderer Module (offen benannt; zu Letzterem Befund 6).

## Satz für Satz

* § 63 (Z 1 bis 5, Zinsen): in Ordnung. Zinsen bei variablem Satz: „nur anzugeben, soweit er feststeht“ wird beidseitig gerechnet (angegeben nur wenn feststehend, feststehend dann auch anzugeben); die zweite Richtung stützt sich auf „ist anzugeben“ im Satz selbst, vertretbar.
* § 63a Abs 1 bis 3: in Ordnung (Pauschalen 20 und 50 Euro mit `<`, Lesarten Überzeugung und Rechtskraft als Eingabe, Z 10 nur „insbesondere“).
* § 63b: Befund 4.
* § 64 Abs 1 bis 3: in Ordnung (Exekutionshandlung als `offen`, „nur auf Ansuchen“ über Lesart 427).
* § 65 Abs 1 bis 4: Abs 1 und 4 in Ordnung; Abs 2 in Ordnung (Aufzählung, anderer Beschluss als Folgerung über § 78); Abs 3 Befund 2 (Annahme), Wortlautseite in Ordnung; Frist Befund 1.
* § 66 Abs 1 bis 3: in Ordnung (Z 1 bis 4 `ausgeschlossen`, 2 700 Euro mit `≤`/`>`, Null `none`).
* § 67 Abs 1 bis 4: in Ordnung (Abs 3 Satz 1 „nur dann“ trägt über Satz 2 „nicht nur in diesem Fall“; Abs 2 notwendige Bedingung).
* § 68: in Ordnung (offener Rahmen, Kenntnis als Eingabe, vor Kenntnis `none`). § 69: in Ordnung. § 70: in Ordnung (neue Fassung, „wenn dies vorgesehen ist“ ohne „nur“ → `nichtGeregelt`; vor Zustellung `offen`, uneinheitlich zu § 68 `none` und § 65 `nichtGeregelt`, begründet je Frist).
* § 71, § 71a (Abs 1, 2, 2a, 2b, 3): in Ordnung (Z 1 und Abs 3: Stichtag als offener Rahmen; Z 3: „nach Aufnahme“ als Lesart `offen`; von Amts wegen nur Z 1).
* § 72: in Ordnung. § 73: Befund 3.
* § 74 Abs 1 bis 4: in Ordnung (vier Wochen ohne § 222, Tag der Beendigung zählt nicht, Rahmen statt fester Verschiebung). § 74a: in Ordnung (30 Euro je Partei nur als Rechtsprechungssicht, „nur“ → `ausgeschlossen`, Einspruchsgründe „nur“). § 74b: in Ordnung bis auf Befund 9; Abs 3 als Lesart.
* § 75: in Ordnung (Z 1, 9, 10, § 54e, Satz 2 `nichtGeregelt`; Rechtsprechungssichten getrennt); Befund 7 (Docstring). § 76, § 77 Satz 1, § 78 Abs 1 und 2: in Ordnung; Befund 5 und 6 betreffen nur die Sätze dazu.

## Eigene Mutanten

nicht gemacht (Worktree nicht gebaut, Auftrag erlaubte höchstens 1–2 und nur bei unplausiblem Endstand; keiner nötig).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

* Kein Build, keine Mutation, kein Gate (laut Auftrag). Gesetzesbezüge außerhalb des Pakets (Inhalt von `ZPO.Rekursverfahren521`, `ZPO.Akten218`, `Bewilligungsverfahren54b`) nur über Signaturen und Docstrings gelesen.
* Rechtssatz-Wortlaute und Hashes (Automatik). Neuerungsverbot (RS0002445) ist im Kopf als „nicht abgebildet“ geführt; die ZPO-Seite (`ZPO.Rekurs514`, RS0042091) hat es, eine Brücke über § 78 fehlt (Folgearbeit, kein Befund).
* Stimmigkeit der Wertgrenzenaussage in `sicherheit66_grenze` (Grenze § 517 ZPO ab 2027 3 500 Euro) nicht gegen Quelle geprüft.
* Voller inhaltlicher Abgleich der 135 Rechtssatz-Einordnungen: nur stichprobenhaft (§ 63, § 65 bis 67, § 70, § 75).

</details>


