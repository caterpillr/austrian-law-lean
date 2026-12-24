# Review: BRPG-Materialien zu § 3 Abs 2 und § 7 Abs 4 (Issues #1052, #1053)

Geprüft wurden der neue Abschnitt `## Materialien` und der geänderte Eintrag unter `## Nicht modelliert` im Modulkopf
von `AustrianLawLean/BRPG/Pruefung.lean` (nur Dokumentation). Vor dem Lesen der Änderung wurden die Quellen allein
gelesen: Initiativantrag 2017/A XXV. GP
(https://www.parlament.gv.at/dokument/XXV/A/2017/fnameorig_619243.html), ErläutRV 682 BlgNR XXV. GP
(https://www.parlament.gv.at/dokument/XXV/I/682/fnameorig_423801.html), § 3 (`NOR40173182`, `NOR40192069`), § 7
(`NOR40100905`, `NOR40173183`, `NOR40192072`) und § 1 (`NOR40275529`) BRPG, § 16 Externistenprüfungsverordnung
(`NOR40253240`). Ausschussberichte und § 40 SchUG wurden nicht gelesen. Keine Rechtsauskunft.

## Verifizierte Teile (ohne Befund)

* **§ 3 Abs 2:** Die Begründung des Antrags zu Z 2 trägt die Aussage, dass der Verweis „Abs. 3 Z 2“ gewollt ist. Das
  Zitat stimmt wortgleich, die Überschrift ‚Zu Z 2 (§ 3 Abs. 2)‘ ebenso. Der beantragte Wortlaut ist der geltende
  (`NOR40192069`); in `NOR40173182` steht „Abs. 1 Z 3 bzw. Z 4“.
* **§ 7 Abs 4:** Das Zitat aus ErläutRV 682 stimmt wortgleich. Die beiden Zitate aus § 16 der
  Externistenprüfungsverordnung stimmen wortgleich; die heutige Fassung ist als „nicht die damalige“ gekennzeichnet.
* **Offene Punkte:** Weder die Erläuterungen noch § 16 sagen ausdrücklich, ob je Teilprüfung gezählt wird oder ab
  welchem Tag die zwei Monate laufen. Die Annahmen (1) und (2), `BRPG/WiederholungAllaussagen.lean` und
  `site/befunde.md` bleiben damit richtig.
* **Frühere Fassung:** `NOR40100905` lautet „nach Ablauf von drei Monaten höchstens zweimal“.
* **Modell:** `entfallBerechtigt` unterscheidet beim Fachbereich keine Form, erfasst die Projektarbeit also mit. Das
  verträgt sich mit der Spannung zu VfGH V 11/2018: Der Entfall hängt weiter an der Nennung in der Verordnung.
* Im übrigen Modulkopf steht nichts, was dem neuen Abschnitt widerspricht. Die Aussage „mutmaßlicher Verweisfehler“
  ist entfernt; die früheren Reviews, die sie erwähnen, beschreiben den damaligen Stand.

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Aussagen über die Quellen hinaus

1. **„Frühere Fassung des § 7 Abs 4“:** „für frühere Antritte gelten seine Zahlen nicht“ sagt etwas über das
   Übergangsrecht, das nicht gelesen wurde, und „frühere Antritte“ hat keinen Stichtag. Belegt ist nur: `NOR40100905`
   galt noch am 1. Juni 2015, am 1. Jänner 2016 stand mit `NOR40173183` schon „zwei Monaten höchstens dreimal“ in Kraft.
   Vorschlag: diese beiden Daten nennen und schreiben, dass das Modell die frühere Regel nicht rechnet und das
   Übergangsrecht nicht geprüft ist.

### Klasse 4 — Kleinere Unschärfen

1. **Kette zum Gesetz:** Der Abschnitt nennt zu keinem der beiden Materialien das Bundesgesetz. Der Antrag passt zu
   BGBl. I Nr. 47/2017 (`NOR40192069`, in Kraft 2. April 2017). ErläutRV 682 gehört nach dem Zusammenhang zu BGBl. I
   Nr. 97/2015 (Schluss aus der Inkrafttretensregel, nicht am Bundesgesetzblatt geprüft).
2. **„Nicht modelliert“, zweiter Punkt:** Der Satz verbindet einen Ob-Satz mit „und die frühere Fassung“. § 16 Abs 3
   der Externistenprüfungsverordnung (eine positiv beurteilte schriftliche Klausurarbeit wird nicht wiederholt) wäre
   als Beispiel gewichtiger als die zwei genannten.
3. **`CORRECTIONS.md`:** Die veröffentlichte Einordnung „mutmaßlicher Verweisfehler“ ist zurückgenommen. AGENTS.md
   (Korrekturenliste) legt dafür eine kurze Zeile nahe.
4. **`site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md`:** „Ob sie ein Fehler ist, ist im Issue besprochen und hier
   nicht entschieden.“ Das ist nicht falsch, könnte aber jetzt auf den Abschnitt „Materialien“ verweisen.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4

## Außerhalb der Änderung

`python3 verify/zitate_gate.py` meldet in diesem Arbeitsstand zwei Fehlzitate in `BRPG/Pruefung.lean`: die beiden
Sätze aus VfGH V 11/2018 unter „Spannungen“, die in „…“ statt in »…« stehen. Sie standen schon vor der Änderung dort und
werden auch für die vorige Fassung der Datei gemeldet.

`lake build AustrianLawLean.BRPG.Pruefung --wfail` läuft durch.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Klasse 3, frühere Fassung) | Zwei Daten mit Dokumentnummern genannt (`NOR40100905` am 1. Juni 2015, `NOR40173183` am 1. Jänner 2016); Übergangsrecht als nicht geprüft benannt, die Aussage über frühere Antritte gestrichen. |
| 2 (Klasse 4, Novellen) | Bei beiden Materialien die Novelle genannt (BGBl. I Nr. 47/2017 und 97/2015). |
| 3 (Klasse 4, Satzbau) | In „Nicht modelliert“ in zwei Punkte getrennt, § 16 Abs 3 der Externistenprüfungsverordnung als Beispiel genannt. |
| 4 (Klasse 4, Korrekturenliste) | Zeile in `CORRECTIONS.md`. |
| 5 (Klasse 4, Seite „Fehler“) | Letzter Absatz von `site/fehler/brpg-4-abs-2-z-3-verweis-1-abs-1-z-3.md` verweist auf die Materialien. |
| Nebenbefund (Zitatform VfGH) | Die zwei Rechtssatz-Zitate unter „Spannungen“ in »…« gesetzt. |
