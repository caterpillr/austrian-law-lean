# Review: KlGG Kuendigung, Allsatz zum Zahlungsrückstand (2026-12-20)

Gegenstand: Änderung an `AustrianLawLean/KlGG/Kuendigung.lean`: Hilfssatz `nicht_rechtzeitig_ja_mono`, Satz
`rueckstand_general_ja_unter_ja`, ein `example`, geänderter Docstring von `rueckstandsfrist_beispiele`.
Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Die Datei übersetzt ohne Fehler und Warnung
(`lake env lean` über `tools/begrenzt.sh`). Neues Recht oder RIS wurde nicht abgefragt; der Satz verwendet nur Grundlagen
(`Datum.plusMonate_mono_monate`, `Fristende.ende_mono`, `Fristende.ende_frueh_le_spaet`), und der Wortlaut von § 6 Abs 2 lit d
und § 12 Abs 2 lit a ist durch die Änderung nicht berührt.

## Ergebnis: keine Befunde der Klassen 1 bis 3; zwei Befunde der Klasse 4

### Geprüft und in Ordnung

* **Satz wahr, wie gesagt.** `rueckstand_general_ja_unter_ja` sagt: Für jede Regel `r`, jeden Fristkalender `k`, jede Mahnung (gültig, ab 2000)
  und jeden Stichtag gilt `generalpaechterRueckstandUeberFrist … = .ja → unterpaechterRueckstandUeberFrist … = .ja`.
  Der Beweis geht über `rueckstandUeberFrist … 3` und `… 1` mit dem Ende `r.ende k (plusMonate mahnung n).toTag`, Monotonie in `n` und Monotonie des
  spätesten Endes. Das passt zu den Definitionen: `ja` heißt `nicht (rechtzeitig …) = ja`, also Stichtag nach dem spätesten möglichen Ende
  (`Ende.rechtzeitig`: `nein` genau bei `s < tag` bzw. `tag > t`).
* **Prosa sagt nicht mehr als der Satz.** „bei gleicher Mahnung, gleichem Stichtag und gleicher Regel“ stimmt (zusätzlich gleicher Kalender `k`, siehe Klasse 4 unten);
  die Umkehrung wird nur als „gilt nicht“ mit Verweis auf `rueckstandsfrist_beispiele` belegt (dort: Unterpächter `ja`, Generalpächter `nein` am 1. März 2027), das stimmt.
  „auch bei offener Notifikation des Karfreitags, weil nur das späteste mögliche Ende verglichen wird“ stimmt: der Satz bezieht sich nur auf `ja`; für `nein` und `offen` wird nichts behauptet.
* **Voraussetzungen.** `ha` (`frueh ≤ spaet`) im Hilfssatz ist nötig: ohne sie scheitert der Fall `offen`/`offen` (probeweise ohne `ha` übersetzt, `omega` schlägt dort fehl). `hs` ist die Kernannahme.
  `hg` und `h2000` stammen aus `Datum.plusMonate_mono_monate`. Dass die Jahresgrenze nötig ist, zeigt eine Suche: Für gültige Mahnungen vor 2000
  (z. B. 30. 11. 1999 mit Stichtagen 28 bis 30 Tage danach, über `Datum.ofTag` gebildet; 346 Treffer in der Stichprobe) ist Generalpächter `ja` und Unterpächter nicht `ja`;
  die Tageszählung `toTag` ist nur ab 2000 streng monoton. Für Mahnungen ab 2000 mit ungültigem Datum (Monat 0 oder 13, Tag 0 oder 32, Jahre 2000 und 2001, Zivilrecht-Regel, 130 Stichtage je Fall)
  fand die Suche keinen Gegenfall; `hg` ist also eine ausreichende, in dieser Stichprobe aber nicht als notwendig gezeigte Voraussetzung. Der Docstring sagt „Voraussetzung ist“, nicht „genau dann“; das ist korrekt.
* **Docstring des Hilfssatzes** nennt beide Hypothesen (`hs`: spätestes Ende von `a` nicht nach dem von `b`; `ha`) und die Folgerung richtig, und weist sich als Hilfssatz über `Ende` aus.
* **Lesart „Frist ab Mahnung“** hält: Der Satz ist über `rueckstandUeberFrist` mit `mahnung` als Beginn formuliert und nennt die Lesart im Titel; `rueckstandUeberFristW` (beide Lesarten) wird nicht berührt. Der Satz überträgt sich nicht ungesagt auf die Fälligkeits-Lesart, wird aber auch nicht dahin ausgedehnt.
* **Alte Aussage „nicht bewiesen“.** In Kopf, Befunden (`## Befunde`, Punkt Zahlungsrückstand), `## Nicht modelliert`, `Fragen/Kleingartengesetz.lean` und `site/befunde.md` steht keine Behauptung, der Allsatz sei nicht bewiesen; die einzige Stelle (Docstring `rueckstandsfrist_beispiele`) ist angepasst. Nichts Veraltetes gefunden.
* **`@key`-Tags.** Der neue Satz trägt keinen; die Stellen `10011324/p6/abs2/litd` und `…/p12/abs2/lita` sind schon bei `rueckstandUeberFrist` gedeckt. Das ist richtig, ein Satz über das Verhältnis zweier Fristen bildet keine weitere Stelle ab.

### Klasse 4 (kleinere Unschärfen)

1. **Docstring von `rueckstand_general_ja_unter_ja` nennt den gleichen Kalender `k` nicht.** „gleicher Regel für freie Tage“ steht da, der Fristkalender `k` ist aber ebenso für beide Seiten derselbe
   (Parameter). Vorschlag: „gleicher Regel und gleichem Kalender“.
2. **`example` nach `rueckstand_general_ja_unter_ja` und Befund.** Das `example` beweist `unterpaechterRueckstandUeberFrist … 16. 4. 2027 = .ja`, was schon das zweite Glied von `rueckstandsfrist_beispiele` (`decide`) ist; es zeigt nur, dass der Satz anwendbar ist (Voraussetzungen mit `decide` erfüllbar, Nicht-Leerheit), nicht mehr. Das ist in Ordnung als Nicht-Leerheitsbeleg, der Docstring sollte das sagen („Anwendung, zeigt die Voraussetzungen erfüllbar“). Außerdem wäre der neue Allsatz im Befund „Zahlungsrückstand: ein Monat beim Unterpächter, drei Monate beim Generalpächter“
   (Kopf der Datei, `## Befunde`) und in der `-- Modultabelle:`-Zeile eine Erwähnung wert, und `try simp only [… ] at ha` im Hilfssatz (je Fall) ist ein verdecktes Ausweichen (wenn die Zeile nichts bewirkt, steht sie umsonst da); ein `simp only` ohne `try` oder die Entfernung wäre sauberer, falls die Übersetzung es zulässt.

## Erledigung

| Befund | Erledigung |
|---|---|
| Klasse 4 (1): Fristkalender fehlt im Docstring | Docstring von `rueckstand_general_ja_unter_ja` nennt „gleichem Fristkalender“. |
| Klasse 4 (2): `example` wiederholt Beispiel | Docstring nennt es Nicht-Leerheit. Dateikopf, Modultabelle und `try simp only` bleiben (Hilfssatz braucht `try` nur, weil `ha` in den Fällen `am` zu `t ≤ t` wird). |
