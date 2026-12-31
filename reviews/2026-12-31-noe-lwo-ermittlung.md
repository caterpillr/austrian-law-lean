# Review: NÖ Landwirtschaftskammer-Wahlordnung 2018, Ermittlung (§§ 67, 74)

## Prüfumfang

`AustrianLawLean/NOeLWO/Ermittlung.lean` und `AustrianLawLean/Fragen/Wahlkammern.lean` gegen §§ 1, 2, 36, 66 bis 79, 84 und 89 des RIS-Texts
(Fassung 31. 12. 2026). Rechtsprechungsabfrage nicht nachgeprüft. `tools/zitate.py` meldet für das Modul „OK“; die Zitate passen zum Text.

## Schritt 1 (eigene Antworten, nur Gesetz und Signaturen)

* § 67 Abs 3: Parteisummen samt Hälfte, Drittel usw. absteigend reihen; Wahlzahl ist die sovielte Zahl, wie Stellen zu besetzen sind, ungerundet.
  Abs 4: jede Partei `⌊Summe / Wahlzahl⌋`. Haben mehrere auf ein Mandat gleichen Anspruch, entscheidet das Los nur über dieses Mandat.
* § 74 Abs 4/5: ebenso, aber nur mit den Parteien, die 4 % der abgegebenen gültigen Stimmen erreicht haben (genau 4 % genügt).
* Proben: Gleichstand mitten in der Reihe stört nicht; nur an der Grenze (n-te = (n+1)-te Zahl) entsteht das Los. Null Stimmen: 0 Mandate.
  Landeskammer: immer 36 Mitglieder, Bezirk 15 bis 46 (§ 1). Die 4 % hängen an der Gesamtzahl der gültigen Stimmen.
* Vergleich: Reihung, Abrunden, Schwelle und Gleichstandserkennung stimmen mit dem Modell überein.

## Befunde

### Klasse 1

1. `Ermittlung.lean` Z. 112–117, 153: `gesamt` ist unabhängig von `summen` und wird nicht geprüft, obwohl Annahme 5 (Z. 54) es als Summe aller
   Parteisummen festlegt. `landesMandate 36 1000 [970, 30]` ergibt `some [36, 0]`, `landesMandate 36 100 [970, 30]` dagegen `some [35, 1]`
   (nachgerechnet mit `#eval`): Eine Partei mit 3 % erhält ein Mandat. Ein zu großes `gesamt` (etwa samt ungültigen Stimmen) schließt umgekehrt
   Parteien still aus. Abhilfe: `gesamt` aus `summen` bilden oder bei Widerspruch `none`.

### Klasse 2

2. Z. 51, Annahme 3: Mit `w = w_s / k` ist `⌊s · k / w⌋` falsch (um den Faktor `k` zu groß). Richtig: `⌊s / w⌋ = ⌊s · k / w_s⌋` (so rechnet der Code).
3. Z. 49–50 und `Wahlkammern.lean` Z. 7, 22, 30, 37: Die Stellenzahl kommt nicht „aus der Wahlausschreibung nach § 1 bzw. § 2“. § 1 legt für die
   Landes-Landwirtschaftskammer 36 Mitglieder fest, für jede Bezirksbauernkammer 15 bis 46; § 2 nennt keine Zahl. Die Fragen mit drei Sitzen im Land
   und zwei bzw. drei Sitzen im Bezirk beschreiben gesetzlich unmögliche Wahlen, ohne das zu sagen; `landesMandate` nimmt jedes `n` an.
4. Z. 63: „das Ergebnis des Losentscheids ist eine Eingabe“ trifft nicht zu: Keine Funktion hat eine solche Eingabe. Außerdem gibt `mandate` bei
   Gleichstand auch die unstrittigen Mandate nicht aus (`mandate 2 [60, 30, 30]`: ein Mandat der ersten Liste steht fest, das Los betrifft nur das zweite).
5. Z. 65–66 (§ 84): Abs 1 sagt nicht „das Ende einer Frist wird nicht verschoben“. Er sagt, Beginn und Lauf werden durch Sonn- und Ruhetage nicht
   behindert, „Das gleiche gilt für Samstage und den Karfreitag“ (hier weggelassen), und bei Fristende an solchen Tagen haben die Behörden für den
   Zugang vorzusorgen. „Nicht verschoben“ ist ein Schluss und als solcher zu kennzeichnen; der Wortlaut ist vollständig wiederzugeben.

### Klasse 3

6. Z. 38, 130 und `Wahlkammern.lean` Z. 25: „Wahlzahl 50“ bzw. „25“ stimmt, aber kein Satz beweist es (`wahlzahl` wird in keinem Satz geprüft).
7. Z. 41: „eine Partei darunter erhält kein Mandat“ ist nur am Beispiel gezeigt, ein allgemeiner Satz fehlt.
8. Z. 100: `none` entsteht bei `landesMandate` auch, wenn keine Partei 4 % erreicht (Wahlzahl null); das ist nicht als Fall genannt.
9. Z. 147–154: Der Parameter `stichtag` ist laut Text der Wahltag; in diesem Gesetz ist der „Stichtag“ (§ 2 Abs 1) ein anderer Tag. Besser `wahltag`.
   § 89 Abs 1 knüpft die Anwendung zudem an die Ausschreibung nach der Kundmachung; das sollte beim Geltungsbeginn stehen.
10. § 36 Abs 1 und 2 (nur ein Wahlvorschlag: keine Ermittlung) fehlt als Annahme; „§§ 28 bis 36“ unter „Wahlvorschläge“ (Z. 63) sagt das nicht.
11. Z. 9: Die Dokumentnummern sind `LNO…`, nicht „NOR“.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1, `gesamt` ungeprüft) | `landesMandate` gibt `none`, wenn die Summe der Parteisummen nicht `gesamt` ist; Satz `noe_gesamt_widerspruch` (1 000 gegen 100). |
| 2 (Formel Annahme 3) | Korrigiert zu `⌊s / w⌋ = ⌊s · k / w_s⌋`. |
| 3 (Stellenzahl, Fragen) | Stellenzahl als Eingabe benannt, § 1 mit 36 bzw. 15 bis 46 genannt; Fragen mit drei Sitzen als Rechenbeispiel gekennzeichnet. |
| 4 (Los als Eingabe, unstrittige Mandate) | Korrigiert: das Los liegt außerhalb des Modells; `none` auch für die unstrittigen Mandate ausdrücklich gesagt. Keine Änderung der Funktion. |
| 5 (§ 84 Wortlaut) | Wortlaut ergänzt, „nicht verschoben“ als Schluss gekennzeichnet. |
| 6 (Wahlzahl ohne Satz) | Durch die Beispiele `noe_beispiel_bezirk` und `noe_beispiel_land` belegt; kein allgemeiner Satz (offen, siehe PR.md). |
| 7 (allgemeiner Satz Sperrklausel) | Offen, siehe PR.md. |
| 8 (`none` bei Wahlzahl null) | Offen: nicht eigens dokumentiert; das Verhalten ist in `landesMandate` und `mandate` durch den Code bestimmt. |
| 9 (Parametername `stichtag`) | Name beibehalten (Geltungsprüfung verlangt ihn), im Docstring klargestellt: im Modell der Wahltag; § 2 Abs 1 meint einen anderen Tag. § 89 Abs 1 als offen genannt. |
| 10 (§ 36 fehlt) | Unter „Nicht modelliert“ ergänzt. |
| 11 (NOR statt LNO) | Kopf korrigiert auf „RIS, `LNO…`“. |
