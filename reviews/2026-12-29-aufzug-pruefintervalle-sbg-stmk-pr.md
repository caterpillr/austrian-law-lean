# Review vor dem PR: Aufzug-Prüfintervalle Salzburg und Steiermark (29. 12. 2026)

Geprüft: `SbgHebV/Pruefintervalle.lean`, `StmkHebAG/Pruefintervalle.lean`, `Fragen/AufzuegeSbgStmk.lean` gegen die Volltexte
(Fassung 30. 12. 2026). Kein Build, keine RIS-Abfrage. Zuerst wurden die Fragen allein aus dem Gesetzestext beantwortet, dann mit
dem Modell verglichen, zuletzt das frühere Review gelesen.

Ergebnis: Klasse 1: keine. Klasse 2: 3. Klasse 3: 3. Klasse 4: 2.

Die Antworten aller vier Fragen (Ja / Nein / Ja / Nein) und die Grenztage (10./11. 11. 2026, 20.–22. 10. 2018) stimmen mit der
eigenen Rechnung überein.

## Klasse 2

### 1. Salzburg: § 7 fehlt, die Erstprüfung trifft auch Güteraufzüge
`SbgHebV.Pruefintervalle.erstpruefungRechtzeitig`, Eingabe `erfasst` (nur § 8 Abs 1, „keine CE-Anlage“).
§ 7: Der 2. Abschnitt betrifft „bestehende Aufzüge und Hebeeinrichtungen für Personen – in diesem Abschnitt als ‚Hebeanlagen‘
bezeichnet“. „Alle Hebeanlagen“ in § 8 Abs 1 meint also nur diese. Gegenbeispiel: Ein nicht CE-gekennzeichneter Güteraufzug von
1980 wird nach dem Docstring mit `erfasst = true` eingegeben und erhält `erstpruefungRechtzeitig 1980 false true ⟨2026,12,29⟩ = .nein`.
Das Prüfblatt führt § 7 als „no effect: Einleitung“, der Modulkopf unter „Nicht modelliert“. Nr 3 des früheren Reviews nannte die
Anlagenart, umgesetzt ist nur die CE-Frage.
**Korrektur:** `erfasst` im Docstring und unter „Lesarten“ als „Aufzug oder Hebeeinrichtung für Personen (§ 7) und nicht nach ASV
1996/2008/2015 in Verkehr gebracht (§ 8 Abs 1)“ fassen, § 7 im Kopf zitieren und aus „Nicht modelliert“ streichen, Prüfblatt ändern.

### 2. Steiermark: Güteraufzüge nach § 9 Abs 3 sind am freien Tag nicht `offen`
`StmkHebAG.Pruefintervalle.rechtzeitig`, Zweig `.gueterNichtBetretbar _ => if tag.le stichtag then .ja else .nein`.
Der Kopf („Verschiebung des rechnerischen Endes“) sagt, ein Ende am Samstag, Sonntag oder Feiertag sei bis zum nächsten Werktag
`offen`. Für Abs 3 gilt das im Code nicht. Gegenbeispiel: Stichtag Samstag, 15. 8. 2026 (Feiertag): am Montag, 17. 8., sagt das
Modell `.nein`, beim Aufzug bleibt dieselbe Lage nach drei Monaten `offen`. Nr 2 des früheren Reviews verlangte „freier Tag wie
sonst `offen`“ und ist als übernommen vermerkt.
**Korrektur:** `| .gueterNichtBetretbar _ => rechtzeitigMitOderOhneVerschiebung stichtag tag`; `nicht_betretbar_nach_stichtag_nein`
auf Tage nach dem verschobenen Ende einschränken; Beispiele für 15./17./18. 8. 2026 ergänzen; Befund „für jeden Tag nach dem
Stichtag“ und Docstring anpassen. Das Beispiel 10./11. 8. 2026 und die Frage bleiben richtig.

### 3. Steiermark: Falsche Aussage über § 2 Abs 2 Z 3, betretbarer Güteraufzug falsch eingeordnet
Kopf, „Zwei Gruppen für nichtbetretbare Güteraufzüge“: „§ 2 Abs 2 Z 3 (Güteraufzug) macht den Lastträger nicht betretbar“.
Z 3 sagt das nicht: Er verlangt nur Gütertransport und Steuereinrichtungen außerhalb des Lastträgers. Die Nichtbetretbarkeit steht
erst in Z 4 (Kleingüteraufzug). Es gibt also betretbare Güteraufzüge nach Z 3. Sie fallen unter § 9 Abs 1 („betretbaren
Güteraufzügen“, jährlich), aber nicht unter § 9 Abs 2 (nur Z 1 und Z 2). Der Typ `Anlage` hat dafür keinen Konstruktor:
`.aufzug` heißt „auch betretbarer Güteraufzug“, `.aufzug true` gäbe einem solchen Güteraufzug mit einem Tragmittel
`intervallMonate = some 6` statt 12.
**Korrektur:** Satz berichtigen („Z 3 knüpft an die Lage der Steuereinrichtungen an; nicht betretbar wegen Maßen und Ausführung ist
der Kleingüteraufzug, Z 4“). Konstruktor `betretbarerGueteraufzug` (Z 3, § 9 Abs 1, 12 Monate, ohne Tragmittel-Regel) ergänzen und
den Docstring von `.aufzug` auf „auch Güteraufzug nach Z 1 lit c“ einschränken.

## Klasse 3

### 4. „Vor diesem Tag ist jedes Ergebnis `offen`“ stimmt für `rechtzeitig` nicht
Beide Module prüfen in `rechtzeitig` nur `stichtag.lt fassungAb`, nicht `tag`. Gegenbeispiel:
`rechtzeitig (.aufzug false) ⟨2016,6,1⟩ ⟨2016,4,1⟩ = .ja` (Steiermark), ebenso in Salzburg mit Stichtag 1. 11. 2016 und Tag
1. 10. 2016.
**Korrektur:** `if stichtag.lt fassungAb || tag.lt fassungAb then .offen` (wie in `behoerdeMussBetrauen`).

### 5. `frage_slbg_erstpruefung`: „nicht umgebaut“ fehlt
Die Antwort „Die Frist war zwei Jahre“ und der Satz (`umgebaut = false`) setzen voraus, dass der Aufzug nicht umgebaut wurde; die
Frage sagt das nicht. Mit Umbau liefe nach der Umbau-Zeile eine Frist bis 2019.
**Korrektur:** In der Frage „… und er wurde nicht umgebaut“ ergänzen.

### 6. `frage_slbg_jaehrlich`: „jedes Jahr“ wird nicht bewiesen
Der Satz zeigt nur die Dreimonatsfrist, nicht den Abstand.
**Korrektur:** `intervallMonate .jaehrlich = some 12 ∧ …` in den Satz aufnehmen.

## Klasse 4

7. Grenzen der Baujahr-Tabelle: Es fehlen Beispiele für 1967, 1984, 1999 und 2000 (belegt sind 1966, 1983, 2005). Vorschlag:
   `1967` wie 1983 (20. 10. 2018 „ja“, 23. 10. „nein“); `1984` und `1999` mit ⟨2019,10,20⟩ „ja“, ⟨2019,10,21⟩ `offen`,
   ⟨2019,10,22⟩ „nein“; `2000` ohne Umbau `offen`.
8. `SbgHebV` „Nicht modelliert“ nennt „Strafen“ unter § 7 und § 9 bis § 16; die Verordnung enthält dort keine Strafbestimmung.

## Übergangsrecht

* Salzburg § 16 Abs 1 (vorgezogene Prüfungen gelten als durchgeführt): ändert kein Ergebnis der Funktionen, die nur die Frist
  beantworten; im Kopf als nicht modelliert genannt, die Frage sagt „nie geprüft“. § 16 Abs 2 regelt nur das weitere Verfahren.
  § 17: 20. 10. 2016 richtig; Abs 2 (1. 9. 2026) betrifft die Fristen nicht.
* Steiermark § 25 (anhängige Verfahren, Aufzugsprüfer) und § 26 (1. 5. 2016): ändern keine Intervalle. § 20 (Erstprüfung) ist nicht
  modelliert und so benannt.

## Stichprobe „no effect“ im Prüfblatt

Salzburg § 7: falsch (Nr 1). Salzburg § 13 und Steiermark § 10 (ganz gelesen, keine Frist für die Intervalle): richtig.

## Nicht geprüft

Kein Build, die vorgeschlagenen Beispiele sind von Hand gerechnet. Judikatur, HebeAnlG, HBV 2009, ÖNORMen, Kundmachungsdaten und
COVID-19-Recht nicht geprüft.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Salzburg § 7 nicht beachtet | `erfasst` steht für §§ 7 und 8 Abs 1; § 7 im Kopf zitiert, aus „Nicht modelliert“ genommen. Güteraufzüge als offene Lesart genannt. |
| Stmk § 9 Abs 3 ohne Verschiebung | `rechtzeitig` verschiebt das Ende wie sonst (dazwischen `offen`); Satz `nicht_betretbar_ohne_verlaengerung`, Beispiele 15./17./18. August 2026. |
| Stmk § 2 Abs 2 Z 3 falsch wiedergegeben | Lesart berichtigt; neue Gruppe `betretbarerGueteraufzug` (12 Monate). |
| Prüftag vor dem Inkrafttreten | Beide `rechtzeitig` prüfen auch `tag`; Beispiele. |
| Frage Erstprüfung ohne Umbau | In der Frage ergänzt. |
| Frage „jedes Jahr“ nicht bewiesen | `intervallMonate .jaehrlich = some 12` im Satz. |
| Fehlende Grenzbeispiele (Baujahr, `folgeStichtag`) | Ergänzt. |
| „Strafen“ in Salzburg „Nicht modelliert“ | Gestrichen. |
