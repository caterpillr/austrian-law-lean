# Review: Wohnbauförderung Burgenland, Oberösterreich, Steiermark (Vertiefung), 25. Dezember 2026

Gegenstand: `BgldWFG/Rueckforderung.lean`, `OoeWBFG/Kuendigung.lean`, `OoeWBFG/Beihilfe.lean`, `StmkWFG/Kuendigung.lean`,
`StmkWFG/Eigentum.lean` und die neuen Fragen in `Fragen/WohnbaufoerderungLaender.lean` (alle unter `AustrianLawLean/`).

Vorgehen: zuerst die Gesetzestexte, die Fragen und die Signaturen ohne Rümpfe gelesen und eigene Antworten notiert, dann mit dem Modell
verglichen. Die sechs Antworten der neuen Fragen stimmen mit dem eigenen Ergebnis überein. Die Befunde 1, 2, 4, 6 und 7 (Rechenverhalten)
sind mit `#eval` bzw. am Wortlaut nachgeprüft. `tools/zitate.py` meldet für die fünf Module keine Fehlzitate.

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlende Voraussetzung,
4 kleinere Unschärfe. Klasse 1: kein Fund.

## Klasse 2

### 1. Das Oö. Wohnbauförderungsgesetz 1990 ist dieses Gesetz

* **Datei, Deklaration:** `OoeWBFG/Kuendigung.lean`: `Recht.oowbfg1990`, `paragraph29Anwendbar`, `paragraph28Abs4Anwendbar`,
  `altrecht_1990_ungeregelt`, `zustimmung`, `loeschung`, `faelligstellungBeiKonkurs`, Befund „§ 34 nennt das Oö. Gesetz von 1990 nicht“.
* **Gesetz:** § 0 (`LOO11000749`): „StF: LGBl.Nr. 6/1993 (WV)“; die Anmerkung nennt als ursprüngliche Fassung „LGBl. Nr. 49/1990“.
  § 35 Abs 1: „Das Oö. Wohnbauförderungsgesetz 1990, LGBl. Nr. 49, ist am 1. Juli 1990 in Kraft getreten“.
* **Fehler:** Das Gesetz von 1993 ist die Wiederverlautbarung des Gesetzes von 1990, kein Nachfolgegesetz. § 34 nennt es nicht, weil es
  kein Altrecht ist. Eine Zusicherung nach dem „Gesetz 1990“ ist eine Zusicherung nach diesem Gesetz; §§ 28 bis 30 gelten unmittelbar.
  Das Modell antwortet dafür „nicht geregelt“ und führt das als Befund über eine Lücke. § 35 sagt entgegen dem Befund sehr wohl etwas dazu.
* **Vorschlag:** `oowbfg1990` streichen (oder wie `oowbfg1993` behandeln), den Satz und den Befund entfernen, die Wiederverlautbarung im Kopf
  nennen (§ 31 Abs 1 erwähnt beide Bezeichnungen).

### 2. Vorzeitiger Baubeginn: feststehendes Nein wird „offen“

* **Datei, Deklaration:** `OoeWBFG/Beihilfe.lean`, `baubeginnVorAnnahmeZulaessig`, Zweig `.sonstiges`.
* **Gesetz:** § 27 Abs 2: „Mit der Bauausführung darf vor Annahme der Zusicherung durch den Förderungswerber nicht begonnen werden, es sei
  denn …“; Satz 4: „Weitere Möglichkeiten für eine Zustimmung zum vorzeitigen Baubeginn können in den gemäß § 33 zu erlassenden Verordnungen
  festgelegt werden“.
* **Fehler:** `.sonstiges false false` ergibt `some .offen`. Die Verordnung kann nur Möglichkeiten für eine **Zustimmung** schaffen; ohne
  Zustimmung steht das Verbot fest. Umgekehrt ergibt `.sanierungUeberDrei` mit nachträglicher Zustimmung `nein`, obwohl eine Verordnung auch
  dafür eine weitere Möglichkeit festlegen könnte (Satz 3 nennt die nachträgliche Zustimmung nur für Eigenheime, Satz 4 schränkt nicht ein).
* **Vorschlag:** `.sonstiges => if zustimmung then .offen else .nein`; `.sanierungUeberDrei` mit `nachtraeglich` auf `offen` oder diese Lesart
  benennen; Grenzsätze dazu.

## Klasse 3

### 3. Zuschüsse Steiermark: § 13 Abs 7 gegen § 14 Abs 4 im Code entschieden

* **Datei, Deklaration:** `StmkWFG/Kuendigung.lean`, `zuschussEinzustellen`, `zuschuss_trotz_absehen`.
* **Gesetz:** § 14 Abs 4: „… sind die Annuitäten- und Zinsenzuschüsse einzustellen und zurückzuzahlen.“ § 13 Abs 7: „Die Bestimmungen der
  Abs. 1 bis 6 gelten für die Gewährung von Zuschüssen (§ 14) und von Förderungsbeiträgen (§ 15) sinngemäß.“
* **Fehler:** Abs 1 bis 6 schließt das Absehen nach Abs 2 ein. Das Modell lässt es für Zuschüsse weg und beweist „trotz Absehen eingestellt“,
  ohne die Gegenlesart zu nennen.
* **Vorschlag:** `interessenGefaehrdet` als Eingabe, bei `ja`/`offen` in Z 1 das Ergebnis `offen`; die beiden Lesarten im Kopf nennen.

### 4. Vorwohnung beim Eigentümer: verspätete Aufgabe heilt stillschweigend

* **Datei, Deklaration:** `StmkWFG/Kuendigung.lean`, `tatbestand`, Zweig `.vorwohnung` ohne Mietwohnung.
* **Gesetz:** § 13 Abs 3 Z 3: „seine Rechte … entgegen den Bestimmungen des § 2 Z 12 lit. d nicht aufgibt“; § 2 Z 12 lit d: „binnen sechs
  Monaten nach Bezug“.
* **Fehler:** Bezug 1. 1. 2024, Aufgabe am 1. 3. 2026, Stichtag 2. 3. 2026 ergibt `keinGrund`, also auch bei 20 Monaten Verspätung. Bei Z 4
  (Eigentumsantrag) und Z 5 (Bezug) führt die verspätete Handlung dagegen zur Kündigung. Ob der Grund durch die nachträgliche Aufgabe
  wegfällt, sagt der Text nicht; die Lesart ist nirgends genannt.
* **Vorschlag:** nach Fristablauf, Aufgabe nach der Frist und vor dem Stichtag: `offen`; ein Grenzsatz.

### 5. Bgld: noch nicht voll zugezählte Darlehen (§ 24 Abs 1 und 5) fehlen

* **Datei, Deklaration:** `BgldWFG/Rueckforderung.lean`, `kuendigung`, `neuesRechtAnwendbar`, `widerrufPflicht`.
* **Gesetz:** § 24 Abs 1 Satz 2: bei Zusicherungen nach dem Gesetz 2005 ohne gänzliche Zuzählung „gelten bis zur gänzlichen Zuzählung des
  Darlehens die bisherigen Bestimmungen“; Abs 5: „noch nicht zur Gänze zugezählte Darlehen sind nach den bisherigen Bestimmungen weiter zu
  bearbeiten“.
* **Fehler:** `kuendigung` wendet § 6 auf `bgldWfg2005` und die anderen alten Rechte ohne Rücksicht auf die Zuzählung an. `widerrufPflicht`
  (nur vor der Zuzählung, also gerade der Übergangsfall) kennt kein Recht der Zusicherung und verpflichtet auch bei Altzusicherungen; § 24
  Abs 4 nennt den Widerruf nicht. Im Kopf steht dazu nichts.
* **Vorschlag:** Eingabe `vollZugezaehlt`; ohne gänzliche Zuzählung bei Altrecht `none` oder `offen` (Verhältnis von Abs 4 zu Abs 1 und 5 als
  offene Lesart), `widerrufPflicht` mit `Recht`.

### 6. Zinsen nach Kündigung: „offen“ sieht aus wie „Abstand genommen“

* **Datei, Deklaration:** `StmkWFG/Kuendigung.lean`, `zinsenNachKuendigungBp`.
* **Gesetz:** § 13 Abs 5 Satz 2: „In begründeten Ausnahmefällen kann davon ganz oder teilweise Abstand genommen werden.“
* **Fehler:** `.offen` und `.ja` geben beide `some none` (Zeile `| _ => none`). Das ist die stille Projektion einer Wertung.
* **Vorschlag:** eigener Ergebnistyp (`satz n`, `abgewichen`, `offen`) oder wenigstens getrennte Ausgänge.

### 7. Endabrechnung: Eigenheim einer natürlichen Person bekommt trotzdem eine Antwort

* **Datei, Deklaration:** `OoeWBFG/Beihilfe.lean`, `endabrechnungLaengstensGewahrt`, `altwohnungRechtzeitigAufgegeben`.
* **Gesetz:** § 27 Abs 1: „Bei der Errichtung von Eigenheimen durch natürliche Personen ist anstelle der Endabrechnung der Nachweis über den
  Bezug des Eigenheims zu erbringen.“ und „Eine natürliche Person hat ihre Rechte …“.
* **Fehler:** Der Doc-Kommentar nennt die Ausnahme, die Funktion hat dafür keine Eingabe und meldet für das Eigenheim eine versäumte Frist.
  Die Aufgabepflicht setzt ebenso stillschweigend eine natürliche Person voraus.
* **Vorschlag:** Eingaben `eigenheimNatuerlich` bzw. `natuerlichePerson`, dann `none`.

### 8. Halbierung der Beihilfe für alle Studierenden ohne Studienbeihilfe: Lesart nicht genannt

* **Datei, Deklaration:** `OoeWBFG/Beihilfe.lean`, `wohnbeihilfe`, `Personenkreis`.
* **Gesetz:** § 23 Abs 4: „für Studierende, die unter diesen Voraussetzungen keine Wohnbeihilfe erhalten würden, die Sonderregelung gemäß
  § 24 Abs. 3a gilt“; § 24 Abs 3a: „Studierenden, die keine Studienbeihilfe … beziehen, kann eine um 50 % verminderte Wohnbeihilfe gewährt
  werden.“
* **Fehler:** Nach § 23 Abs 4 ist § 24 Abs 3a die Sonderregel für Studierende ohne ausreichendes Einkommen; nach dem Wortlaut des Abs 3a kann
  er alle Studierenden erfassen. Das Modell halbiert immer und nennt die Gegenlesart nicht.
* **Vorschlag:** Lesart im Kopf nennen, oder für Studierende mit Einkommen über der Grenze `offen`.

## Klasse 4

### 9. Löschung Oberösterreich kennt eine „Bürgschaft“

* `OoeWBFG/Kuendigung.lean`, `loeschung` (Typ `StmkWFG.Eigentum.Stand`). § 28 Abs 5 Oö nennt nur Rückzahlung und Zuschüsse.
  `⟨none, none, some true⟩` ergibt nach acht Jahren `zuErteilen`. Vorschlag: eigener Typ oder `buergschaftErloschen` ignorieren und
  `keinAnspruch`, wenn die beiden anderen Felder `none` sind.

### 10. Nachlass während der Kündigungsfrist

* `BgldWFG/Rueckforderung.lean`, `nachlassZulaessig`. § 6 Abs 6: „Innerhalb der Kündigungsfrist ist eine vorzeitige Darlehenstilgung nicht
  möglich.“ Der Nachlass setzt die vorzeitige Tilgung voraus, die Funktion fragt die Frist nicht ab. Vorschlag: Eingabe `inKuendigungsfrist`.

### 11. § 19 Abs 3 Satz 1 weder modelliert noch ausgewiesen

* `BgldWFG/Rueckforderung.lean`. „Das im Sinne des Abs. 2 aufgenommene Fremddarlehen wird nur bis zu einer Höhe eines fiktiven
  Landesdarlehens … durch Zinsenzuschüsse gefördert.“ Vorschlag: `min`-Funktion oder Eintrag unter „Nicht modelliert“.

### 12. Untermiete: Grund für „offen“ fehlt

* `OoeWBFG/Beihilfe.lean`, `gewaehrungMoeglich`, `.untermiete true`. Das feste `.offen` (welche Voraussetzungen des Abs 1 bei Abs 2a gelten,
  Weiterverrechnung in gleicher Höhe nach Abs 2a Satz 2) steht weder im Doc-Kommentar noch im Kopf.

### 13. Befund „Zinsen neu“ stützt sich auf ein Zahlenbeispiel

* `StmkWFG/Kuendigung.lean`, `altfoerderung_zinsen`. Der Satz ist ein einzelner Rechenfall ohne Bezug zu `Recht`; der Name sagt mehr als der
  Beweis. Vorschlag: allgemeiner Satz über Stichtag und Basiszinssatz und neutraler Name, oder im Befund „zum Beispiel“.

## Gegengeprüft, ohne Fund

* Drei im Prüfblatt als wirkungslos geführte Bestimmungen neu gelesen: Stmk § 8 (Übertragung und Vermietung; Abs 4 Vermietungsbewilligung
  berührt die modellierten Antworten nicht), Oö § 31 (Nachlass nur „kann“, Höhe durch Verordnung), Bgld § 18 (Wohnbeihilfe „kann“; hat mit
  Belastung und Staatsbürgerschaft modellierbare Voraussetzungen, ändert aber kein Ergebnis der neuen Module).
* Judikaturabfrage wiederholt: `"Stmk WFG 1993 §53"` bei `Justiz`, ein Treffer RS0002683, wie im Kopf angegeben. Zusätzlich
  `"Oö. WBFG 1993"` bei `Vwgh` und `"Oö. WFG 1993 §34"` bei `Justiz`: keine Treffer.
* Grenztage des Prüfblatts (Jahrestag der Einverleibung, Monatsfrist der Meldung, zwölf Monate Endabrechnung, sechs Monate Leerstand,
  390 Monate Laufzeit, Fassungsbeginne) stimmen mit dem Wortlaut überein.
* Bgld § 6 Abs 2: Die Mahnung steht im Einleitungssatz vor allen 13 Ziffern. Abs 3: „und schutzwürdige Interessen“ nur bei Z 2, als Lesart
  ausgewiesen.

## Erledigung (25. Dezember 2026)

Alle Befunde am Wortlaut nachgeprüft und bestätigt.

1. `Recht.oowbfg1990`, `altrecht_1990_ungeregelt` und der Befund sind gestrichen; der Kopf nennt die Wiederverlautbarung.
2. `baubeginnVorAnnahmeZulaessig`: ohne Zustimmung `nein` (`ohne_zustimmung_kein_baubeginn`); nachträglich bei mehr als drei Wohnungen `offen`;
   die Lesart zum Eigenheim steht im Doc-Kommentar.
3. `zuschussEinzustellen` hat `interessenGefaehrdet`; bei Z 1 und gefährdeten Interessen `offen` (`zuschuss_bei_gefaehrdeten_interessen_offen`),
   Lesarten im Kopf.
4. Verspätete Aufgabe der Vorwohnung beim Eigentümer: `offen`, mit Grenzbeispielen und Lesart im Kopf.
5. `anwendbar` mit `vollZugezaehlt`; `widerrufPflicht` kennt das Recht (`nicht_voll_zugezaehlt_altes_recht`).
6. Eigener Ergebnistyp `Zinsfolge`.
7. Eingaben `eigenheimNatuerlich` und `natuerlichePerson`.
8. Die Lesart zur Halbierung steht im Doc-Kommentar von `wohnbeihilfe`.
9. `loeschung` liest die Bürgschaft nicht.
10. `nachlassZulaessig` fragt die Kündigungsfrist ab.
11. `gefoerderterBetragCent`.
12. Grund für `offen` bei Untermiete im Doc-Kommentar von `gewaehrungMoeglich`.
13. Allgemeiner Satz `zinsen_nach_kuendigung_ohne_abstand`.
