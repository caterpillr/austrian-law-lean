# Review: Aufzugsrecht Wien und Oberösterreich (Betrieb, Sperre, Strafe, Sicherheitsprüfung)

Keine Rechtsauskunft. Vorgehen: zuerst Gesetzestexte und Signaturen, eigene Antworten zu Fragen und Grenztagen, danach die Modelle.
Geprüft: `WrAufzG/{Betrieb,Sicherheitspruefung,Pruefung}`, `OoeAufzG/{Betrieb,Sicherheitspruefung,Pruefung}`, `Fragen/Aufzuege`.
Kein Build. Zahlenwerte, Zeilenwechsel nach Baujahr, Grenztage und die wörtlichen Zitate, die mit den vorliegenden Texten
vergleichbar waren, passen; die Antworten der Fragen stimmen im Kern (Nuancen unten).

## Klasse 1 (falsche Aussage zum Recht)

1. **§ 13 Abs 4 gab es vor dem 14. November 2023 nicht.** Kopf von `WrAufzG/Betrieb` („Geltungsbeginn“): ‚§ 14 … und § 13 Abs 4
   haben in der Fassung ab 2014 denselben Inhalt‘. Die Fassungen 1. Jänner 2020 und 13. November 2023 (`LWI40000545`) enden mit den
   Belegen zur Aufhebung der Sperre; einen Abs 4 haben sie nicht. Folge: `meldepflichtig` und `pruefungVorWiederinbetriebnahme`
   haben keinen Stichtag und bejahen Pflichten auch für Zeiten, für die der gelesene Text sie nicht trägt (gegen Annahme 4
   ‚davor `none`‘). Vorschlag: Satz berichtigen, Stichtag ergänzen. Zu prüfen auch die ältere Aussage in `WrAufzG/Pruefung` zu
   Abs 4 (Zeitraum). Das Prüfblatt nennt diese Abweichung nicht.
2. **`betreuungZulaessig`, Docstring:** ‚Hebeeinrichtungen erst seit der Fassung ab 14. November 2023‘. Die frühere Fassung des
   § 15 Abs 1 Z 1 (`LWI40000547`) sagt ‚der Aufzug‘ und erfasst damit alle Aufzüge; neu ist eine Einschränkung auf
   Personenaufzüge und Hebeeinrichtungen, keine Erweiterung. Ebenso im Prüfblatt (‚alt ohne Hebeeinrichtungen‘).
3. **`OoeAufzG/Sicherheitspruefung`, Befunde:** ‚für Aufzüge mit Baujahr bis 1976 seit dem 1. August 2026 überfällig … beide
   Lesarten einig‘. Falsch für geänderte Aufzüge (`rechtzeitig 1970 true ⟨2027,8,3⟩ = .offen`), und der 1. bis 3. August 2026
   sind nach dem eigenen Modell `ja` bzw. `offen`. Vorschlag: ‚ungeänderte … seit dem 4. August 2026‘.

## Klasse 2 (Modellierung, ungedeckte Lesart, fehlende Voraussetzung)

4. **`Sicherheitspruefung.erfuelltAbs3` (Wien) ohne Untergrenze.** `erfuelltAbs3 ⟨2000,1,1⟩ ⟨2007,5,2⟩ = .ja`. Abs 5 Satz 2 verlangt
   eine Prüfung ‚innerhalb des Zeitraumes gemäß Abs. 3‘, der erst nach Inkrafttreten (März 2007) beginnt. Vorschlag: Beginn als
   Eingabe oder Konstante, davor `offen`.
5. **`sperrgrundZ6`** liefert den Sperrgrund auch für Aufzüge, die § 22 nicht erfasst (ASV 1996), und für Baujahr ab 2000 ohne
   Zeitpunkt der Tabelle (`sperrgrundZ6 false false`). Die Erfassung nach § 22 Abs 2 fehlt als Eingabe oder Annahme.
6. **`Sicherheitspruefung.erfasst` (Wien):** ‚an starren Führungen‘ ist keine Eingabe. Ein Aufzug nach lit c ohne starre Führungen
   mit mehr als 15 Grad Neigung der Bahn ergibt `ja`.
7. **`systempruefungRechtzeitig`:** § 15 Abs 3 Z 2 ‚Nach wesentlichen Änderungen sowie längstens alle 5 Jahre‘; die Änderung ist
   keine Eingabe, das Ergebnis bleibt `ja`. Das ‚sofort‘ im Docstring steht nicht im Text.
8. **`vorverlegungZulaessig`:** § 6 Abs 1 VO verlangt ‚in Absprache mit der Aufzugsprüferin oder dem Aufzugsprüfer‘ und ‚innerhalb
   der vorgesehenen Frist‘; beides fehlt. `true` trotz einseitiger Vorverlegung.
9. **`OoeAufzG/Betrieb.benuetzung`:** (a) § 7 Abs 2 (mit dem Gebäude errichtete Aufzüge, § 4 Abs 4 und § 5 Abs 3: §§ 42 bis 44
   BauO statt Acht-Wochen-Regel) ist weder Eingabe noch Annahme; das ist ein häufiger Fall und berührt auch
   `frage_ooe_provisorische_benuetzung`. (b) `untersagt = true` wirkt ohne Zeitpunkt, also auch nach ungenutztem Ablauf der acht
   Wochen oder nach der Feststellung; `untersagt_nie_benuetzbar` (‚unabhängig von … Fristablauf‘) entscheidet das, der Text nicht.
10. **`strafadressat` ohne Tat.** § 15 Abs 1 Z 5 trifft auch Wärter und Betreuungsunternehmen selbst, Z 2 und 6 jeden; Abs 3
    verlagert nur bei Pflichten des Eigentümers. Ein Wärter, der nach Sperre weiterbenützt, ergibt `betrautePerson` oder
    `eigentuemer`. Vorschlag: auf Eigentümerpflichten beschränken (Name, Docstring) oder `Tat` und Täterrolle als Eingabe.
11. **`OoeAufzG.Betrieb.waerterGeeignet`:** § 8 Abs 1 Satz 2 VO (‚müssen mit der Einrichtung, dem Betrieb und den … Anleitungen
    vertraut sein‘) fehlt; der Docstring nennt nur die Sätze 1 und 3.
12. **`fristJahre`, Umbauzeile als Vorrang** (verlängert Baujahr bis 1995 auf drei Jahre): Die Begründung ‚sonst hätte sie keine
    Wirkung‘ stimmt nicht, denn für Baujahr ab 2000 wirkt die Zeile auch ohne Vorrang. Offene Lesart im Code entschieden, ohne
    Satz, der den Unterschied zeigt. Dieselbe Begründung in Wien (dort praktisch ohne Gewicht).
13. **`verstaendigung`:** Wird innerhalb der Nachfrist nachgerüstet, verlangt das Modell dennoch `behoerdeVerstaendigen` (solange
    `mangel` die Fristversäumnis meint). Der Text lässt das offen; Lesart nicht genannt.
14. **`befreiungRechtzeitig` (Wien):** § 12 Abs 10 verlangt ‚unverzüglich‘ und als Höchstgrenze 30 Minuten. `some true` heißt nur
    ‚Höchstgrenze eingehalten‘; `befreiung_grenze` (‚nach 30 Minuten ist rechtzeitig‘) sagt mehr. Docstring einschränken.

## Klasse 3 (Absicherung)

15. `pruefungDerBehebung` und `benuetzbarNachSperre` sind Identitäten, `hoechststrafeCent` liest die Tat nicht (`_ : Tat`); nach
    AGENTS.md ist das kein Modell.
16. `waerterzahlZulaessig true 0 = true`: unmögliche bzw. anders geregelte Eingabe wird als ‚zulässig‘ ausgegeben.

## Klasse 4 (Prosa, Belege)

17. **Judikatur:** Die Norm-Abfrage muss `AufzugsG Wr 2006 §13` heißen (so: 2 Treffer Lvwg, Vwgh 0). Es fehlt LVwG Wien
    4. Juni 2014, VGW-111/067/24347/2014 (§ 13 Abs 3 Z 2, Beschwerde nach Aufhebung der Sperre zurückgewiesen); ‚je höchstens eine
    Entscheidung zum Gesetz‘ stimmt nicht. Bei VGW-111/075/24345/2014 vor dem Zitieren den Grund der Zurückweisung nennen, sonst
    wirkt es wie eine Bestätigung der Sperre (Grund dort nicht nachgelesen). Die ‚0 Treffer‘ für OÖ sollten mit der
    RIS-Schreibweise wiederholt werden.
18. `kontrolle_nie_ueber_vier_monate` (auch Modultabelle): § 9 Abs 7 VO erlaubt längere Intervalle durch die Behörde; der Satz
    zeigt nur, dass `vierMonate` `abs3` voraussetzt. Name anpassen.
19. `gutachten_genau_bei_z1_bis_z3`: Docstring spricht von Anträgen mit mehreren Gründen, der Satz nicht.
20. Kopf Wien: § 26 nennt in Abs 1 auch anhängige Verfahren; ein am 14. November 2023 anhängiges Sperrverfahren läuft nach altem
    Recht, `sperre` rechnet nach Stichtag. Als Annahme nennen.
21. `frage_ooe_wiederbetrieb_braucht_abnahme`: § 10 Abs 1 gilt bei Aufzügen, die nicht betriebssicher scheinen oder so bezeichnet
    werden; ‚wegen eines Mangels abgestellt‘ um ‚nicht betriebssicher‘ ergänzen.

## Prüfblatt

Als wirkungslos markiert und nachgelesen: Wien § 9, § 21 (Abs 1 bis 5) und § 25: bestätigt. § 26: bis auf Abs 1 (Punkt 20)
bestätigt. Judikaturabfrage § 13 wiederholt: in der Schreibweise `Aufzugsgesetz § 13` 0 Treffer, in der RIS-Schreibweise 2
(Punkt 17).

## Erledigung

| Nr | Maßnahme |
|----|----------|
| 1 | `WrAufzG/Betrieb.lean`: Kopf berichtigt; `meldepflichtig` und `pruefungVorWiederinbetriebnahme` mit Tag (ab 14. November 2023); Hinweis in `WrAufzG/Pruefung.lean`. |
| 2 | Docstring `betreuungZulaessig` und die Aussage zur alten Fassung: die alte Z 1 nannte jeden Aufzug. Die Funktion gibt davor weiter `none`. |
| 3 | Befund in `OoeAufzG/Sicherheitspruefung.lean` auf ungeänderte Aufzüge und den 4. August 2026 eingeschränkt. |
| 4 | `erfuelltAbs3`: Eingabe „nach Inkrafttreten“, sonst `offen`. |
| 5 | `sperrgrundZ6` hängt an `erfasst` und am Zeitpunkt der Tabelle. |
| 6 | Wien `erfasst`: Neigung der starren Führungen als `Option`. |
| 7 | `systempruefungRechtzeitig`: wesentliche Änderung als Eingabe (`offen`), „sofort“ gestrichen. |
| 8 | `vorverlegungZulaessig`: Absprache und „innerhalb der vorgesehenen Frist“ als Eingaben. |
| 9 | `benuetzung`: Eingabe „mit dem Gebäude errichtet“ (`offen`); Untersagung mit Tag, nach Ablauf der acht Wochen `offen`. |
| 10 | `strafadressat`: Täter als Eingabe. |
| 11 | `waerterGeeignet`: Vertrautsein ergänzt. |
| 12 | Umbauzeile in Wien und Oberösterreich als offene Lesart. |
| 13 | `verstaendigung`: Nachrüstung innerhalb der Nachfrist `offen`, Lesart genannt. |
| 14 | Wien `befreiungRechtzeitig`: „unverzüglich“ als Wertung, 30 Minuten als Höchstgrenze. |
| 15 | `pruefungDerBehebung` gestrichen; `benuetzbarNachSperre` verlangt Bescheid und Rechtskraft; `hoechststrafeCent` ohne ungelesene Tat. |
| 16 | `waerterzahlZulaessig` gibt bei null Wärtern `none`. |
| 17 | Judikatur mit RIS-Schreibweise wiederholt, VGW-111/067/24347/2014 und der Grund der Zurückweisung ergänzt; Oberösterreich ohne Treffer. |
| 18 | Satz umbenannt in `vier_monate_nur_mit_abs3`, § 9 Abs 7 genannt. |
| 19 | Docstring `gutachten_genau_bei_z1_bis_z3` berichtigt. |
| 20 | § 26 Abs 1 als Annahme im Kopf. |
| 21 | Frage zum Wiederbetrieb ergänzt. |
