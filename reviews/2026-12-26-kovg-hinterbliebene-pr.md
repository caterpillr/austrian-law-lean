# Semantische Prüfung: KOVG, Hinterbliebene und Leistungsbeginn (§§ 34 bis 67, 111, 113k)

Stand 26. 12. 2026. Geprüft: `KOVG/Witwenrente.lean`, `Waisenrente.lean`, `Elternrente.lean`, `Sterbefall.lean`,
`Leistungsbeginn.lean`, die Änderung in `Leistungsbetrag.lean` und `Fragen/KriegsopferHinterbliebene.lean`. Verfahren: zuerst Normtext,
Fragen und Signaturen mit eigenen Antworten und Grenztagen, dann die Definitionen und Sätze. Gegengerechnet mit `lake env lean`
auf einer Testdatei außerhalb des Repositoriums. `tools/zitate.py` und `tools/hinweise.py` sind für die fünf Module ohne Fehler (ein
Rechtssatzzitat ist für `hinweise.py` nicht prüfbar). Keine Rechtsauskunft.

## Klasse 1: Rundung

### 1.1 Richtsätze werden vor dem Abziehen nicht gerundet (`Witwenrente.zusatzrente`, `Witwenrente.lean`)

§ 35 Abs 3: Die Grenze (Richtsatz, je Kind um den Kinderbetrag erhöht) wird genannt, dann: ‚Diese Beträge sind in sinngemäßer
Anwendung des § 63 Abs. 3 zu runden.‘ Das Modell rechnet `runden10 (richtsatz + kinder * kinderbetrag - einkommen)` und rundet nur
das Ergebnis. Gegenbeispiel: Richtsatz 1 308,39 €, Einkommen 900,05 €. Modell 408,30 €; nach dem Text 1 308,40 − 900,05 = 408,35,
nach § 67 408,40 €. `grenzeCent` (§ 42 Abs 3) rundet richtig zuerst die Grenze.

Vorschlag: `runden10 (runden10 richtsatz + kinder * runden10 kinderbetrag - einkommen)`, dazu ein Beispiel mit nicht glattem Richtsatz.

### 1.2 Elternrente ohne Einkommen ungerundet (`Elternrente.renteCent`, Zweig `einkommen = 0`)

§ 46 Abs 4 Satz 2 ordnet dieselbe Rundung an, § 67 ebenso. Der Zweig gibt `richtsatz` unverändert zurück:
`renteCent ⟨2026,1,1⟩ true false false true 130839 0 = some 130839` statt `some 130840`.

Vorschlag: `some (runden10 richtsatz)`; `ohne_einkommen` entsprechend fassen.

## Klasse 2: Widerspruch zu Text oder Docstring

### 2.1 Karfreitag als Zahltag (`Leistungsbeginn.auszahlungstag`)

§ 66 Abs 2 Satz 1 nennt den Karfreitag neben Samstag, Sonntag und Feiertag; Annahme 5 sagt, er werde als Tag behandelt, an dem
nicht ausgezahlt wird. Der zweite Zweig (`vorangehenderWerktag`, Regel `abgb903`) kennt den Karfreitag aber als Werktag. Ergebnisse:

* `auszahlungstag 2067 4` und `2078 4` (1. April ist Karfreitag): `offen` zwischen 31. 3. und 1. 4., also auch der Fälligkeitstag selbst.
* `auszahlungstag 2051 4` und `2056 4` (1. April ist Karsamstag): `offen` zwischen 30. 3. und 31. 3. (Karfreitag).

Vorschlag: im zweiten Zweig den Karfreitag zusätzlich ausschließen (wenn das Ergebnis Karfreitag ist, vom Vortag weiterrechnen);
ein Beispiel für 2051 oder 2067.

### 2.2 Eingetragene Partner vor 2010 (`Witwenrente.anspruch`, `Witwenrente.heirat`)

§ 111 Abs 2 erstreckt die §§ 34 bis 38 auf Partner nach dem EPG (BGBl. I Nr. 135/2009; § 115 Abs 14: seit 1. 1. 2010). Der Kopf sagt
selbst ‚seit 1. 1. 2010‘. `anspruch ⟨2008,1,1⟩ true { musterEhe with stellung := .eingetragenerPartner, tod := ⟨2007,6,1⟩ }` gibt
`some .ja`.

Vorschlag: für `.eingetragenerPartner` bei Stichtag oder Tod vor dem 1. 1. 2010 `none`, mit Grenzbeispiel.

## Klasse 3: Überzogen oder nicht mitgeprüft

### 3.1 Sterbegeld ohne Sterbevierteljahr ist `offen` (`Sterbefall.sterbegeld`, `ohne_vierteljahr_offen`, Frage `frage_sterbegeld`)

§ 113k Satz 2: Der Anspruch entfällt ‚in diesen Fällen‘, also wenn ein Anspruch auf das Sterbevierteljahr entsteht. Entsteht keiner
(Witwe und Waisen nicht in häuslicher Gemeinschaft, § 48 Abs 2), bleibt § 47 nach dem Wortlaut unberührt. Die angeführte Stelle der
Erläuterungen (‚Im Gegenzug soll das Sterbegeld entfallen‘, Personenkreise ‚nahezu ident‘) ordnet für diesen Rest nichts anderes an;
ein Auseinandergehen, wie es der Eintrag unter `## Spannungen` voraussetzt, ist damit nicht belegt. Beim Hinterbliebenen folgt das
Modell schon dem Wortlaut.

Vorschlag: `.betrag b`, Hinweis auf die Materialien als Wortlautfrage; Frage und Satz anpassen. Wird `offen` beibehalten, braucht es
einen Grund, der über ‚nahezu ident‘ hinausgeht.

### 3.2 Voraussetzungen, die die Funktion nicht trägt

* `Leistungsbeginn.ausgleich`: § 52 Abs 2 Satz 3 verlangt eine Einstellung oder Minderung ‚infolge Erhöhung des Einkommens‘. Die
  Funktion prüft nicht, ob das Einkommen stieg: `ausgleich ⟨2016,1,1⟩ false 500 1000 200 900 = some 400`. Vorschlag:
  `einkommenNeu ≤ einkommenAlt` ergibt `some 0` oder `none`.
* `Waisenrente.anspruch`: § 41 Abs 2 sagt ‚erlischt mit der Verehelichung‘. Das Feld `verheiratetMitUnterhalt` beschreibt nur den
  Zustand; nach einer Scheidung käme mit `false` wieder `some true`. Vorschlag: Feld als ‚je mit Unterhaltsanspruch verehelicht gewesen‘
  fassen.

## Klasse 4: Kleinere Unschärfen

* `Leistungsbeginn.lean`, Abschnitt „Geltungsbeginn“: ‚Der Auszahlungstag wird für Jahre ab 2000 gerechnet‘; der Code gibt für 2000
  `none` (`jahr < 2001`, `auszahlung_beispiele`).
* `Witwenrente.zulageCent` rechnet für jeden Stichtag (auch 1990, mit Rundung auf 10 Cent), `Sterbefall.anrechnung` und
  `vierteljahrBerechtigt` für jeden Todestag, obwohl die Köpfe für Tage vor der Fassung `none` ankündigen.
* `faelligSofort` ist die Identität, `Waisenrente.anzahlRenten` und `Sterbefall.diaetAuszahlungen` sind `min n 1`; die Sätze dazu
  entfalten nur die Definition und sind nicht so gekennzeichnet.

## Ohne Fund

Jahresbeträge 2026 der §§ 42, 46 und 46b gegen die Anmerkungen; Operatoren und Grenztage bei 18, 27, 55, 60, Jahresfrist der Ehe,
30 Monate, sechs Monate Heim, zwei und zehn Jahre, drei Jahre Rückersatz; § 51 Abs 2 mit Wochenende; Anspruchsübergang § 55b;
Reihenfolge § 48a; Ruhen § 61. Im Prüfblatt stichprobenweise nachgelesen: §§ 54a, 60, 65 und 109 (keine Wirkung auf die gerechneten
Anspruchs- und Betragsregeln; § 65 und § 109 stehen als nicht modelliert). Die Rechtssatzabfrage `KOVG §54` (VwGH, 133 Treffer,
die ersten 100 gesichtet, dazu die Suchworte ‚Zeitraum‘ und ‚Anzeigepflicht‘ mit Volltext) ergab nichts gegen das Modell: 87/09/0310
bestätigt die Dreijahresgrenze mit Ausnahme der Handlung, die Aussagen zu Anzeigepflicht, Verschulden und gutem Glauben decken sich
mit dem Docstring von `rueckersatz`.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 1, 1 | `zusatzrente` rundet Richtsatz und Kinderbetrag vor dem Abzug (§ 35 Abs 3 Satz 2); Beispiel. |
| Klasse 1, 2 | `renteCent` rundet auch den Richtsatz ohne Einkommen. |
| Klasse 2, 1 | `auszahlungstag` zahlt nie am Karfreitag; Beispiel April 2067. |
| Klasse 2, 2 | `anspruch` gibt für eingetragene Partner vor 2010 `none`. |
| Klasse 3, 1 | Bleibt offen: Der Wortlaut und die Materialien gehen auseinander, das steht im Kopf unter „Spannungen“, und das Modell entscheidet die Lesart nicht. |
| Klasse 3, 2 | `ausgleich` gibt `none`, wenn das Einkommen nicht gestiegen ist. |
| Klasse 3, 3 | Feld heißt `jeVerheiratetMitUnterhalt`; der erloschene Anspruch lebt nicht auf. |
| Klasse 4 | Jahresangabe im Kopf berichtigt, `zulageCent` vor 1982 `none`, Kopf von `Sterbefall` eingeschränkt, ausgewiesene Identitäten gekennzeichnet. |
