# Review: Jagdgebiete und Jagdpacht in Vorarlberg und Burgenland (25. 12. 2026)

Geprüft: `VbgJagdG/Jagdgebiet.lean`, `VbgJagdG/Pacht.lean`, `BgldJagdG/Jagdgebiet.lean`, `BgldJagdG/Pacht.lean`, die fünf
Fragen zu beiden Ländern in `Fragen/Jagdpacht.lean` (Steiermark und Tirol nicht). Klassen: 1 falsches Ergebnis, 2 irreführend oder
überzogen, 3 Lücke, 4 Prosa. Normtext: RIS-Fassung vom 25. 12. 2026. Kein Lean-Lauf; die Gegenbeispiele sind aus den
Definitionen abgelesen.

## Ergebnis Schritt 1 (nur Gesetzestext, Fragen und Signaturen)

Eigene Antworten: 116 ha mit 4 ha Straße und Zaun: nein (112 ha), sofern öffentliche Straße und wilddichter Zaun; Bestand nach
§ 69 Abs 1 ausgenommen. Zwölf Jahre in Vorarlberg: nur Eigenjagd, Genossenschaft sechs, nach vorzeitigem Ende nur der Rest.
19 Jahre und zwei Kartenjahre: nein. Alte Eigenjagd mit 150 ha: ja bei geeigneter Gestaltung und rechtzeitiger Anmeldung
(§ 13 Abs 2 und 5). Drei Gesellschafter auf 200 ha: eher nein, offen vertretbar. Grenztage wie im Modell: 12./13. 2. 2030
(Anmeldung), 29./30. 3. 2030 (Widerspruch), 1. 4. 2026 bis 1. 3. 2027 (Vorlage in Vorarlberg).

## Funde

1. **Klasse 1**, `BgldJagdG.Jagdgebiet.eigenjagd`: Beim Bestandsschutz ist die Gestaltung keine offene Frage. § 4 Abs 2 verlangt
   sie ausdrücklich: „Wenn der Eigentümerin oder dem Eigentümer einer zusammenhängenden Jagdfläche, die eine für die zweckmäßige
   Ausübung der Jagd geeignete Gestaltung und insbesondere Breite besitzt, aber weniger als 300 ha umfasst, in der abgelaufenen
   Jagdperiode das Eigenjagdrecht anerkannt worden war […]“. Das Modell rechnet `oder a.gestaltungGeeignet offen`.
   Gegenbeispiel: `eigenjagd ⟨2026,12,25⟩ ⟨1500000, true, nein, true, nein⟩` ergibt `some offen`, richtig ist `some nein`. Der
   Docstring nennt das eine „Lesart“; das Zitat im Kopf kürzt genau diesen Halbsatz mit „[…]“ weg. Vorschlag:
   `und (nicht a.wesentlichVeraeussert) a.gestaltungGeeignet`, Satz mit `nein`, Zitat ergänzen.

2. **Klasse 1**, `BgldJagdG.Jagdgebiet.eigenjagd` („besteht die Befugnis zur Eigenjagd am Tag `am`?“): § 7 Abs 1 und § 13 Abs 5
   fehlen. „Entsteht erst im Laufe der Jagdperiode ein neues Eigenjagdgebiet […], so tritt die Befugnis zur Eigenjagd auf diesem
   Gebiet erst mit der nächsten Jagdperiode ein, wenn es gemäß § 13 angemeldet und als Eigenjagdgebiet festgestellt wurde.“
   Gegenbeispiel: 2026 erworbene 300 ha, nicht angemeldet: `eigenjagd ⟨2026,12,25⟩ ⟨3000000, true, ja, false, nein⟩ = some ja`.
   § 7 Abs 1 steht als Zitat im Kopf, keine Deklaration setzt ihn um, und „Nicht modelliert“ nennt ihn nicht. Vorschlag: Anmeldung
   und Feststellung als Eingabe, oder die Funktion ausdrücklich als Flächenvoraussetzung benennen (dann nicht „Befugnis besteht“).

3. **Klasse 1**, `BgldJagdG.Jagdgebiet.bewegungsjagdZulaessig`: § 170 Abs 3a ist übersehen. „Umfriedete Eigenjagdgebiete, die vor
   dem Inkrafttreten dieses Gesetzes bewilligt oder als bestehend zur Kenntnis genommen worden sind, sind mit 1. Februar 2023
   aufzulassen.“ Nach § 10 Abs 3 gibt es nur solche alten Gebiete, neue können nicht bewilligt werden. Trotzdem ergibt
   `bewegungsjagdZulaessig ⟨2026,11,1⟩ true 0 = some true`. Vorschlag: ab 1. 2. 2023 nicht `some true` (mindestens `none` oder
   offen), den Widerspruch zwischen § 10 Abs 3 bis 5 und § 170 Abs 3a im Kopf nennen. VfGH-Abfragen zu „§170“ und zu den
   Suchworten ergaben 0 Treffer; eine Aufhebung steht nicht im konsolidierten Text.

4. **Klasse 1**, `VbgJagdG.Pacht.pachtzeitZulaessig` und `nachverpachtungZulaessig`: § 20 Abs 2 Satz 2 „Wird das
   Jagdpachtverhältnis vorzeitig beendet, so darf die Jagd nur auf den Rest der Pachtzeit verpachtet werden.“ (a) Der Docstring
   sagt „für einen neuen Vertrag“, aber ein Vertrag über den Rest von zwei Jahren ist ein neuer Vertrag:
   `pachtzeitZulaessig ⟨2027,4,1⟩ .genossenschaft 2 = some false`, obwohl er geboten ist. (b) `nachverpachtungZulaessig 4 2 = true`
   nimmt auch eine kürzere Dauer als den Rest an; „auf den Rest“ spricht für genau den Rest (vgl. § 20 Abs 2 Satz 1 mit festen
   Dauern). Vorschlag: `pachtzeitZulaessig` mit Eingabe „Nachverpachtung“ oder im Namen und Docstring auf Erstverträge
   beschränken; bei `nachverpachtungZulaessig` `jagdjahre = rest`, oder kürzer als `offen` führen.

5. **Klasse 1**, `VbgJagdG.Pacht.zulassbar` (`.gesellschaft`): § 17 Abs 3 lässt nur „Mehrere Personen nach Abs. 2 lit. a und b“
   eine Jagdgesellschaft bilden, also mit Jagdkarte bzw. Jagdverwalter. Der Konstruktor trägt nur Zahl und Fläche:
   `zulassbar false (.gesellschaft 2 1150000) = true` auch für zwei Personen ohne Jagdkarte. „Nicht modelliert“ nennt die
   Bedingung nicht. Vorschlag: Eingabe „alle Mitglieder erfüllen lit a oder b“.

6. **Klasse 2**, Frage „alte Eigenjagd“ (`frage_bgld_alte_eigenjagd`): Die Antwort „Ja, wenn die Fläche zusammenhängt und für die
   Jagd geeignet gestaltet ist“ verschweigt die Anmeldung. § 13 Abs 2 gilt auch für früher anerkannte Eigenjagden (Abs 3 verlangt
   nur einen Hinweis der Behörde), und nach Abs 5 gehören nicht angemeldete Grundstücke „für die nächste Jagdperiode zum
   Genossenschaftsjagdgebiet“. Vorschlag: Anmeldefrist in die Antwort.

7. **Klasse 2**, `BgldJagdG.Jagdgebiet.abrundungZulaessig`: Name und Ergebnis „zulässig“, geprüft ist nur die Untergrenze von
   115 ha. § 18 Abs 2 verlangt „eine wesentliche, den jagdlichen Interessen entgegenstehende Erschwerung des Jagdbetriebes“ und
   keine Vereinigung nach § 15. `abrundungZulaessig [2000000, 2000000] = true` ohne jede Erschwerung. Vorschlag: wie
   `zerlegungFlaechenZulaessig` in `abrundungFlaechenZulaessig` umbenennen.

8. **Klasse 3**, `BgldJagdG.Jagdgebiet.eigenjagd`: § 4 Abs 4 (Grenzlage zu Niederösterreich und Steiermark) und § 10 Abs 3 Satz 2
   (Befugnis für umfriedete Gebiete) sind Wege zur Eigenjagd ohne Mindestfläche bzw. neben den Abs 1 und 2; die Funktion gibt dort
   `some nein`. § 4 Abs 4 steht unter „Nicht modelliert“, das Ergebnis bleibt aber ein festes Nein. Vorschlag: im Docstring
   sagen, dass `nein` nur für Abs 1 und 2 gilt, oder eine Eingabe „Grenzlage“ mit `offen`.

9. **Klasse 3**, `VbgJagdG.Jagdgebiet.wirksamAb`: § 10 Abs 3 Satz 3 fehlt. „Sind mehrere Jagdgebiete betroffen, kann eine solche
   Änderung erst für den Zeitpunkt festgesetzt werden, in dem beim letzten das Pachtverhältnis endet.“ Die Funktion hat nur ein
   `pachtende`; bei Pachtenden 2028 und 2032 liefert der erste Wert einen zu frühen Tag. „Nicht modelliert“ nennt Abs 1, 2 und 4,
   nicht Satz 3. Vorschlag: Liste der Pachtenden oder Vermerk.

10. **Klasse 3**, `BgldJagdG.Pacht` (Kopf „Nicht modelliert“): Die Pachtdauer fehlt ganz und ist nicht genannt, obwohl sie zum
    Thema gehört: § 32 Abs 2 („Die Verpachtung hat, abgesehen von den Fällen der § 42 Abs. 4 und § 36 Abs. 3, für die Dauer der
    Jagdperiode zu erfolgen.“) und § 58 Abs 2 („auf die Dauer einer Jagdperiode oder für den Rest einer Jagdperiode“, Ausnahmen
    durch Bewilligung). Ebenso fehlt § 33 in der Liste. In `BgldJagdG.Jagdgebiet` fehlen dort § 18 Abs 4 („frühestens mit Beginn
    des nächsten Jagdjahres“) und § 19.

11. **Klasse 4**, `frage_vbg_pachtzeit_zwoelf`: Die Antwort zitiert „§ 19 Vorarlberger Jagdgesetz“ (Jagdverwalter). Richtig ist
    § 20 Abs 2. „Eine Genossenschaftsjagd wird nur auf sechs Jahre verpachtet“ braucht den Zusatz zum vorzeitigen Ende (Fund 4).

12. **Klasse 4**, `frage_vbg_eigenjagd_flaeche`: „Straßen und wilddicht eingezäunte Flächen zählen nicht“ ist zu weit. § 6 Abs 4
    lit c nennt nur „Bundes-, Landes- und Gemeindestraßen sowie Eisenbahntrassen“ (ein privater Güterweg zählt), lit d nimmt
    „Waldflächen, die zum Schutz gegen Wildschäden vorübergehend eingezäunt sind“ aus.

13. **Klasse 4**, `bewegungsjagdZulaessig`: Dass „jährlich […] maximal an fünf Tagen“ je Kalenderjahr zählt, ist eine nicht
    genannte Lesart; das Fenster 1. 10. bis 31. 1. liegt in zwei Jagdjahren (nach der Lesart des Modells wären in einer Saison bis
    zu zehn Tage möglich). Die Einschränkung für Hunde im Jänner (§ 10 Abs 5) fehlt unter „Nicht modelliert“.

14. **Klasse 4**, `VbgJagdG.Pacht.vorlageRechtzeitig`: „Feststehend zu früh ist `nein`“ gilt nicht vor 2000:
    `vorlageRechtzeitig ⟨2027,4,1⟩ ⟨1999,1,1⟩ = offen`.

15. **Klasse 4**, `VbgJagdG.Pacht`, „Rechtsprechung“ und `zaehltFuerAbgabe`: Beide Rechtssätze beruhen auf § 10 Abs 2 Vlbg
    AbgVG 1984 und der Jagdabgabe. Für Abgaben gilt heute die BAO; § 23 Abs 3 BAO enthält eine entsprechende Regel (Formnichtigkeit
    ohne Bedeutung, solange die Beteiligten das Ergebnis bestehen lassen). Der Kopf sollte das sagen; dass das AbgVG 1984 außer
    Kraft ist, habe ich nicht im RIS nachgelesen.

## Prüfblatt

Nachgelesen: Vbg §§ 11 bis 13 (Jagdgenossenschaft, Vollversammlung, Jagdausschuss; ohne Wirkung auf die Funktionen, im Blatt
aber falsch als „Verfahren/Jagdschutz“ und unter „§§ 5-10“ geführt), Bgld § 19 (Dauer von Vereinigung und Abrundung; ohne Wirkung
auf die Funktionen, gehört zu Fund 10), Bgld § 166 Abs 3 (Jagdabgabe; bestätigt die im Kopf genannten Jagdperioden). Außerdem:
Vbg § 21 ist aufgehoben (LGBl. Nr. 54/2008), nicht „Änderung/Anzeige nicht modelliert“. Die Zeile zu § 170 nennt Abs 3a nicht
(Fund 3).

Wiederholte Abfrage: VwGH „JagdG Vlbg 1988 §20“: vier Treffer, Rechtssätze zu 2000/17/0156 und 94/17/0137 wie im Kopf.
Keine Rechtsauskunft.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `eigenjagd`: Der Bestandsschutz verlangt die geeignete Gestaltung; Satz `bestandsschutz_grenze` um den Fall „ungeeignet“ ergänzt. |
| 2 | `Anspruch.festgestellt` (§ 7 Abs 1, § 13 Abs 4) als Eingabe; ohne Feststellung `nein`. |
| 3 | `bewegungsjagdZulaessig` gibt ab 1. 2. 2023 `false` (§ 170 Abs 3a, VwGH Ra 2025/03/0050); Befund ergänzt. |
| 4 | `nachverpachtungZulaessig` ist dreiwertig (genau der Rest `ja`, mehr `nein`, kürzer `offen`); Docstring sagt, dass `pachtzeitZulaessig` dort nicht gilt. |
| 5 | Jagdgesellschaft verlangt, dass alle Mitglieder unter lit a oder b fallen (neues Feld des Konstruktors). |
| 6 | Frage nennt Anmeldung und Feststellung. |
| 7 | Umbenannt in `abrundungFlaechenZulaessig`, Docstring auf die Flächengrenze beschränkt. |
| 8 | § 4 Abs 4: `anDerLandesgrenze` führt zu `offen`; § 10 Abs 3 läuft durch die Auflassung leer und steht unter „Nicht modelliert“. |
| 9, 10 | Unter „Nicht modelliert“ ergänzt. |
| 11, 12, 13 | Antwort auf § 20 Abs 2 berichtigt, Flächenantwort enger gefasst, „jährlich“ als Lesart benannt. |
| 14 | Unverändert: vor der gelesenen Fassung gibt das Modell bewusst `offen`. |
| 15 | Im Kopf als Analogie gekennzeichnet. |
