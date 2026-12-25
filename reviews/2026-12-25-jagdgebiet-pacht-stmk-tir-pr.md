# Review vor dem PR: Jagdgebiete und Jagdpacht in Steiermark und Tirol (25. 12. 2026)

Geprüft: `StmkJagdG/Jagdgebiet.lean`, `StmkJagdG/Pacht.lean`, `TirJagdG/Jagdgebiet.lean`, `TirJagdG/Pacht.lean`, die Fragen zu
beiden Ländern in `Fragen/Jagdpacht.lean`. Klassen: 1 falsches Rechtsergebnis, 2 unehrlicher Typ, Schweigen als Nein (oder als
Ja), Widerspruch; 3 fehlende Voraussetzung; 4 Text. Normtext: RIS-Fassung vom 25. 12. 2026. Die Gegenbeispiele zu 1 bis 7 sind
mit `lake env lean` ausgewertet. Die frühere Durchsicht (`reviews/2026-12-25-jagdgebiet-pacht-stmk-tir.md`) wurde erst nach dem
eigenen Durchgang gelesen; ihre Funde sind hier nicht wiederholt.

## Schritt 1 (nur Gesetzestext, Fragen und Signaturen)

Stmk, vier Jahre Karte: allein nein (§ 15 Abs 2), in einer Jagdgesellschaft möglich. Straße zum Einschluss: offen, die Straße
allein hindert nicht. Tirol, Verzug bei Fälligkeit am 1. 6. 2026: Grund ab 2. 9., Auflösung nur Befugnis. Fünf Personen auf
500 ha: höchstens vier (§ 11 Abs 8). Grenztage: vorletztes Jagdjahr 1. 4. 2026 bis 31. 3. 2027, Vorschlag 1. 1. bis 31. 3. 2026,
Teilverpachtung ab 7. 7. 2026, Höchstzahl 250/400/550 ha, Anzeige zum Vertrag vom 10. 5. 2026 bis 1. 6., Fiktion bei Einlangen
3. 3. 2027 ab 1. 4. Die Antworten der Fragen stimmen überein. Abweichungen zeigten sich an den Funden unten.

## Funde

Klasse 1: keine.

1. **Klasse 2**, `StmkJagdG.Jagdgebiet.Verbindung.nurVerkehrsflaeche`, `stelltZusammenhangHer`, `punkt_genuegt`: Die Funktion
   gibt für „Eisenbahn, öffentliche Straße oder öffentlicher Weg allein“ `false` und beruft sich auf § 6 Abs 5. Abs 5 sagt nur,
   dass diese Flächen „kein Eigenjagdrecht“ begründen. Über den Zusammenhang sagt Abs 2: „Wege, Straßen, Eisenbahnen und deren
   Zugehör […], welche die Grundfläche durchschneiden, […] begründen keine Unterbrechung des Zusammenhanges“. Gegenbeispiel: Zwei
   Grundstücke desselben Eigentümers, getrennt allein durch eine querende öffentliche Straße, erscheinen als
   `nurVerkehrsflaeche` und damit als nicht zusammenhängend. Vorschlag: den Konstruktor auf den Längenzug beschränken (dann in
   `nurLaengenzugFremd` enthalten) und die querende Fläche als eigenen Fall mit `true` führen.

2. **Klasse 2**, `StmkJagdG.Pacht.beschlussAusserKraft` mit `.folgebeschluss`: `beschlussAusserKraft .folgebeschluss
   ⟨10,6,1000000,600000⟩ ja = ja`. § 24 Abs 4 lässt „den Gemeinderatsbeschluss“ der Abs 2 außer Kraft treten. Für den Beschluss
   nach Abs 5 (Gegenvorschlag mit Doppelmehrheit) ordnet der Text nur die Kundmachung an, kein neues Einwendungsrecht und keine
   neue Frist; zu Abs 7 sagt er nichts Ausdrückliches. Vorschlag: `offen` (oder nur `.absatzZwei` rechnen).

3. **Klasse 2**, `StmkJagdG.Pacht.vorschlagImFenster`: ohne Stichtag, obwohl § 24 Abs 3 erster Satz mit 1. 1. 2028 neu gefasst
   ist (§ 84 Abs 26 Z 3, LGBl. Nr. 61/2026). `vorschlagImFenster 2038 ⟨2036,2,1⟩ = true` wendet den alten Satz auf die nächste
   Periode an; jede nach 2028 endende Periode betrifft das. Vorschlag: `Option Bool`, `none` außerhalb der Geltung
   (`giltVierundzwanzig`). Im Kopf kann stehen, dass sich laut § 84 nur dieser Satz ändert.

4. **Klasse 2**, `StmkJagdG.Pacht.neuerlicherBeschlussRechtzeitig` (`neuerlicher_beschluss`): Die drei Monate des § 24 Abs 7
   binden den Gemeinderat, keine Eingabe an eine Behörde. Dass das Ende vom Sonntag, 28. 2. 2027, auf Montag rückt, ordnet weder
   Text noch Rechtssatz an; der Satz behauptet für den 1. 3. trotzdem `ja`. Vorschlag: `rechtzeitigMitOderOhneVerschiebung`
   (1. 3. `offen`, 2. 3. `nein`).

5. **Klasse 2**, `TirJagdG.Pacht.aufzuloesenGegenueber`: § 20 Abs 2 regelt nur den Fall „Verwirklicht nur einer von mehreren
   Mitpächtern einen Auflösungsgrund“. `aufzuloesenGegenueber 3 2 = 2` beantwortet auch zwei von drei, wozu der Text schweigt.
   Vorschlag: `Option Nat`, `none` bei mehr als einem, aber nicht allen Betroffenen.

6. **Klasse 3**, `TirJagdG.Pacht.alsBestaetigt`: `versagt : Bool` trägt keinen Tag. Nach § 18 Abs 4 wirkt nur eine Versagung bis
   zum Ablauf der vier Wochen; danach gilt die Vorlage als bestätigt. `alsBestaetigt ⟨2027,3,3⟩ ⟨2027,6,1⟩ true = nein` auch dann,
   wenn die Versagung erst im Mai erging. Vorschlag: `versagtAm : Option Datum`, oder das Feld `versagtInDerFrist` nennen und im
   Docstring so sagen.

7. **Klasse 4**, `TirJagdG.Pacht.alsBestaetigt`: kein Stichtag, anders als `anzeigeRechtzeitig` (§ 18 gelesen ab 1. 4. 2022):
   `alsBestaetigt ⟨2000,3,3⟩ ⟨2000,6,1⟩ false = ja`. Der Kopf nennt nur die Funktionen mit `none`.

8. **Klasse 3**, `StmkJagdG.Pacht.teilverpachtungZuBewilligen`: Der Docstring verlangt Verpachtung „für ganze Jagdjahre bis zur
   Höchstdauer der Pachtperiode“; die Eingabe `ganzeJagdjahre` enthält die Höchstdauer und den Beginn eines Jagdjahres nicht (§ 7
   Abs 2 letzter Satz). Ein Vertrag über zwanzig ganze Jagdjahre ergibt `some true`. Vorschlag: Eingabe so benennen und
   beschreiben, dass sie alle drei Teile trägt, oder die Dauer eingeben.

9. **Klasse 4**, `StmkJagdG.Jagdgebiet.eigenjagdbefugnis`: Die Bedingung „aus dem gleichen Grunde“ (§ 3 Abs 2) wird auch für
   lit a verlangt. Nach dem Satzbau kann sie sich nur auf lit b beziehen; das ist eine Lesart, die der Docstring nennen sollte.
   Außerdem fehlt VwGH Ro 2014/03/0048, auf den sich der Docstring stützt, im Abschnitt „Rechtsprechung“.

10. **Klasse 4**, Satznamen nicht projektweit eindeutig (AGENTS.md): `punkt_genuegt` (auch `BgldJagdG/Jagdgebiet.lean`, selbes
    Paket), `teilung_grenze` (`BgldFLG/Verfahren.lean`), `anzeige_beispiel` (`BBG/Verfahren.lean`), `verzug_grenze`
    (`FSVG/Einkauf.lean`), `plan_grenze` (`WrKGG/Betrieb.lean`).

## Prüfblatt

Als wirkungslos oder nicht modelliert geführte Stellen nachgelesen:

* Stmk § 4 (Wildgatter): ohne Wirkung auf die modellierten Ergebnisse, trifft zu.
* Stmk § 82f Abs 2 und 3 (Altbestand vor der Novelle 2015): gilt längstens für die Restdauer der Periode; nicht modelliert,
  die Funktionen antworten für die heutige Fassung. Trifft zu. § 82j betrifft nur Naturschutzverordnungen.
* Tir § 19 (Haftung der Mitpächter, Unterverpachtung): ändert keines der berechneten Ergebnisse, trifft zu.

Rechtsprechung wiederholt: „JagdG Stmk 1986 §3“ (VwGH) ergibt wie angegeben 6 Treffer. VwGH 98/03/0115 und Ro 2014/03/0048 sind
richtig wiedergegeben.

## Ohne Befund

Flächengrenzen und Formel der Höchstzahl, Doppelmehrheit, vorletztes Jagdjahr, § 82e, § 5 Tirol mit § 69 Abs 3, § 6, § 8 Abs 2,
Mindestpachtdauer, Todesfolge, Verzug über drei Monate, § 21. Die Fragen zu beiden Ländern sind kurz, nennen das Land und
stimmen mit den Sätzen überein.

## Erledigung

| Nr. | Was geschehen ist |
|---|---|
| 1 | Konstruktor `nurVerkehrsflaeche` entfernt; § 6 Abs 5 steht mit dem Verhältnis zu Abs 2 unter „Nicht modelliert“. |
| 2 | `beschlussAusserKraft .folgebeschluss` gibt höchstens `offen`. |
| 3 | `vorschlagImFenster` gibt `none` außerhalb der gelesenen Fassung des § 24. |
| 4 | `neuerlicherBeschlussRechtzeitig` lässt die Verschiebung am freien Tag offen. |
| 5 | `aufzuloesenGegenueber` gibt für mehrere, aber nicht alle Mitpächter `none`. |
| 6, 7 | `alsBestaetigt` nimmt den Tag der Versagung und gibt `none` vor der gelesenen Fassung. |
| 8 | Eingabe heißt `dauerNachAbs2` und ist mit allen drei Teilen beschrieben. |
| 9 | Lesart zu „aus dem gleichen Grunde“ im Docstring genannt; VwGH Ro 2014/03/0048 unter „Rechtsprechung“. |
| 10 | Sätze umbenannt, sodass die Namen projektweit eindeutig sind. |
