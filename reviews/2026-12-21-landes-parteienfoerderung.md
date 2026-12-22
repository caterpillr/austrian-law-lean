# Review: Landes-Parteienförderung (Vorarlberg PFG, Salzburger PFG, Kärntner K-PFG)

Geprüft: `AustrianLawLean/VbgPFG/Foerderung.lean`, `AustrianLawLean/SbgPFG/Foerderung.lean`, `AustrianLawLean/KtnPFG/Foerderung.lean`,
`AustrianLawLean/Fragen/LandesParteienfoerderung.lean`. Grundlage: die gespeicherten RIS-Texte der drei Gesetze (kein RIS-Zugriff, keine
Judikatur). Die drei Module bauen mit `--wfail` ohne Fehler.

Klassen: 1 = das Modell sagt etwas Falsches oder Irreführendes über das Gesetz; 2 = Docstring, Befund oder Frage sagt mehr oder
anderes, als bewiesen ist; 3 = Lücke oder falsche Angabe unter „Nicht modelliert“; 4 = Kleinigkeit.

## Was stimmt (geprüft, ohne Fund)

* Beträge und Einheiten: 130.000 Euro = 13 000 000 Cent (Frage Vbg), 2,85 Euro = 285 Cent je wahlberechtigter Person, 112.950 Euro =
  11 295 000 Cent, 1,11-Faches = 12 537 450 Cent (genau ganzzahlig, `steigerung_exakt` stimmt in beiden Teilen), 100.000 und 360.000 Euro
  = 10 000 000 und 36 000 000 Cent, Faktoren 7 und 40, Beispiel 10 Euro: 70 und 400 Euro. Das Frage-Beispiel Salzburg (363 699 Euro) und Kärnten
  (695 000 Euro) rechnet nach.
* Grenzen: drei oder mehr Abgeordnete (`3 ≤`), 30. September, 1. September, 15. Juni, 10 % (`100 * r ≤ 10 * gewaehrt`), „maximal“ als `≤`
  sind auf beiden Seiten richtig und durch Sätze abgesichert (`sockel_grenze`, `frist_grenze`, `litB_grenze`, `wahlwerbung_grenze`).
* § 12 Abs 1 lit a (Dreifaches) und lit b (höchstens 10 %) sind richtig getrennt; `rueckzahlung_mindestens_ueberschreitung` („nie niedriger“)
  hat die richtige Richtung.
* Die Wörtlichkeit der Zitate in den Köpfen stimmt mit den Quelltexten überein.

## Funde

### Klasse 1

1. **`SbgPFG/Foerderung.lean`, `rechtzeitig` (und `frist_grenze`):** Die Funktion nimmt nur Monat und Tag und liefert für jeden Monat 1 bis 8
   `true`. Der Text verlangt aber den 1. September *des Jahres, das dem Förderjahr vorangeht*. Ein Antrag im März des Förderjahres selbst
   (oder zwei Jahre davor) wird als rechtzeitig bzw. verspätet beurteilt, je nach Lesart des Aufrufers; das Modell kennt das Jahr nicht und sagt
   es auch im Docstring nicht („Monat und Tag, Stichtag ohne Verschiebung“ ist die Antwort auf die Verschiebungsfrage, nicht auf die
   Jahresfrage). Quelle: § 3 Abs 2: „Die Parteienförderung ist bis längstens 1. September des Jahres zu beantragen, das dem Jahr, für das die
   Förderung begehrt wird, vorangeht.“ Vorschlag: Eingabe „Jahr der Antragstellung gegenüber Förderjahr“ (oder Datum) oder im Docstring die
   Annahme „die Eingabe liegt im Vorjahr“ nennen; dazu die zweite Frist (Fund 6). Die Funktionen `VbgPFG.rechtzeitig` und
   `KtnPFG.rechenschaftRechtzeitig` haben dieselbe Eigenheit (Monate 1 bis 8 bzw. 1 bis 5 gelten für jedes Jahr als rechtzeitig), dort ist
   sie schwächer, weil Förderjahr und Frist im selben Jahr (Vbg) bzw. im Folgejahr (Ktn) liegen, die Annahme aber ebenfalls nirgends steht.

### Klasse 2

2. **`SbgPFG/Foerderung.lean`, `jahresbetrag_monoton`; `KtnPFG/Foerderung.lean`, `jahresbetrag_monoton` und Befund-Punkt dazu:** Docstring
   und Befund sagen „mehr Mitglieder (oder ein höheres Monatsentgelt) erhöhen den Jahresbetrag nie“. Bewiesen ist `a ≤ b → Betrag a ≤ Betrag b`,
   also „erhöhen den Betrag nie *nicht*“, genauer: der Betrag sinkt bei mehr Mitgliedern nie. „Erhöhen … nie“ sagt das Gegenteil (der Betrag
   steige nie). Richtungstest: Sbg, 0 gegen 1 Mitglied: 11 295 000 gegen 23 832 450, der Betrag steigt. Zu korrigieren in „sinken … nie“ bzw.
   „wachsen schwach monoton“.
3. **`VbgPFG/Foerderung.lean`, Befund zu `wahlwerbung_monoton`:** Titel „Die Wahlwerbungsgrenze wächst nur mit den wahlberechtigten Personen“. Der
   Satz beweist etwas anderes: bei fester Zahl Wahlberechtigter bleibt eine kleinere Aufwandssumme zulässig, wenn die größere es ist. Über die
   Abhängigkeit von den Wahlberechtigten (`w`) sagt er nichts (`w` ist fest). Der Befund-Rumpf trifft den Satz, der Titel nicht; zudem ist der
   Satz im Wesentlichen die Transitivität von `≤` und kein Rechtsgehalt.
4. **`Fragen/LandesParteienfoerderung.lean`, `vbg_antrag_1_oktober_verspaetet`:** Die Antwort „Nein, … bis 30. September des Jahres“ trägt zwei
   unausgesprochene Annahmen: (a) Der 1. Oktober liegt im Jahr, für das gefördert wird; ein Antrag am 1. Oktober des Vorjahres wäre nach dem
   Wortlaut rechtzeitig („bis 30. September des Jahres, für das die Förderung beansprucht wird“). (b) Es ist nicht der Fall der erstmaligen
   Antragstellung einer neu im Landtag vertretenen Partei (zwei Monate nach Konstituierung, nicht modelliert). Die Frage nennt keines von beiden.
   Frage und Antwort müssen beides ausdrücklich voraussetzen.
5. **`SbgPFG/Foerderung.lean`, Befund zu `frist_grenze`:** „Am 2. September nicht mehr“ lässt § 3 Abs 2 Satz 2 aus („Der Antrag einer auf Grund
   einer Landtagswahl neu im Landtag vertretenen Partei gilt auch als rechtzeitig gestellt, wenn er binnen drei Monaten ab dem Wahltag bei der
   Landesregierung einlangt.“). Diese Ausnahme steht weder im Kopf unter den Lesarten noch unter „Nicht modelliert“. Der Satz `frist_grenze` ist
   ohne diese Einschränkung zu allgemein formuliert (Docstring: „am 2. September nicht mehr“).
6. **`Fragen/LandesParteienfoerderung.lean`, `ktn_ein_mitglied_ueber_500000`:** Die Antwort sagt „der Jahresbetrag beträgt 695 000 Euro“ ohne
   Vorbehalt. § 3 Abs 6a K-PFG kürzt die errechneten Summen aliquot, wenn die Gesamtsumme den Höchstrahmenbetrag nach Parteiengesetz überschreitet;
   § 3 Abs 7 und 8 regeln das Wahljahr und das Ausscheiden aus dem Landtag. Das Modul erwähnt keine dieser drei Absätze (Fund 8). Die Antwort
   gilt nur „im Modell, vor einer Kürzung nach Abs 6a und ohne Wahljahr“. Entsprechend `SbgPFG`-Frage: Dort fehlt der Hinweis auf
   § 4 Abs 4 (siehe Fund 9) und auf die Wahljahresregel in § 4 Abs 5; die Antwort „bekommt 363 699 Euro“ ist ohne diese Vorbehalte ebenfalls
   zu allgemein.
7. **`VbgPFG/Foerderung.lean`, Docstring `example` zu `anteilZaehler`:** „bei gleichem Rest und einer Partei mit mehr Stimmen ist der Zähler
   größer“. Das Beispiel rechnet einen einzigen Wert (`= 40000`) und vergleicht nichts; der verwandte Satz `anteil_monoton` ist `≤`, nicht „größer“.
   Docstring an den Inhalt anpassen oder einen Vergleich ins Beispiel aufnehmen.
8. **`VbgPFG/Foerderung.lean`, `sofortTeil` (Docstring „§ 4 Abs 2 Satz 1“):** Der Satz mit den 90 % ist Satz 2 von § 4 Abs 2. Satz 1 lautet:
   „Über den Antrag entscheidet die Landesregierung mit Bescheid.“ Der Kopf zitiert den Satz richtig, nur die Satzzahl im Docstring ist falsch.

### Klasse 3 (Nicht modelliert: unvollständig oder falsch angegeben)

9. **`SbgPFG/Foerderung.lean`, Abschnitt „Nicht modelliert“:**
   * „§ 3 Abs 1 (Antragsform)“ ist falsch bezeichnet: § 3 Abs 1 lautet „Die Parteienförderung besteht in einer jährlichen Leistung.“
   * „§ 5 bis § 9 (Kürzung, Verwendung, Rückzahlung, Prüfung, Offenlegung), § 10 bis § 12 (Fraktionenförderung, Wahlwerbung), § 13 und § 14
     (Wahlwerbungskostenbeitrag, Höhe)“ passt nicht zum Gesetz: § 5 ist „Entscheidung über die Parteienförderung“, § 6 „Sonderbestimmungen für
     Spenden und Inserate“, § 7 „Wahlwerbungsübereinkommen und Begrenzung der Wahlwerbungsausgaben“, §§ 8 bis 11 „Unterstützung der Landtagsarbeit“
     (Klubs), § 12 „Förderung sonstiger wahlwerbender Parteien“, §§ 13 und 14 Wahlwerbungskostenbeitrag. Eine Kürzung steht in § 6 Abs 5, eine
     Rückzahlung nicht unter diesen Überschriften.
   * Fehlt: § 3 Abs 2 Satz 2 (Fund 5), § 3 Abs 4, § 5 Abs 2 (Antrag auf geringeren Jahresbetrag) und vor allem **§ 4 Abs 4**, im RIS-Text nur
     als Anmerkung „findet in Bezug auf das Jahr 2026 aufgrund LGBl Nr 133/2025 keine Anwendung“ sichtbar. Der Kopf nennt den Sockel einen „festen
     Betrag des Gesetzes“ (Befund `sockel_ohne_mitglieder`); ob Abs 4 den Betrag ändert, ist aus dem gespeicherten Text nicht ersichtlich und wird nicht
     erwähnt. Mindestens ein Hinweis „§ 4 Abs 4 nicht gelesen/nicht modelliert; für 2026 nicht anwendbar“ gehört in den Kopf.
10. **`KtnPFG/Foerderung.lean`, „Nicht modelliert“:** § 3 Abs 6a (aliquote Kürzung bei Überschreiten des Höchstrahmenbetrages nach Parteiengesetz 2012),
    § 3 Abs 7 (Wahljahr: Mitgliederzahl zur Wahl, danach) und § 3 Abs 8 (Ausscheiden aus dem Landtag) fehlen; alle drei verändern den modellierten
    Jahresbetrag (Fund 6). Außerdem: „§ 5 und § 6 (Wahlwerbung … Verlust des Antragsrechts)“: § 6 ist „Inkrafttreten“, die Wahlwerbung samt Verlust des
    Antragsrechts steht ganz in § 5 (Abs 3 und 4). Die „Höchstsumme 500 000 Euro“ ist nach § 5 Abs 1a K-PFG valorisiert; die Angabe ist nur der
    Grundbetrag. Zu § 4 Abs 4 fehlt der Hinweis, dass dieselbe Verpflichtung auch die Mitteilung über Beanstandungen umfasst (nur der Bericht ist
    modelliert).
11. **`VbgPFG/Foerderung.lean`, „Nicht modelliert“:**
    * Widerspruch: „§ 4 Abs 2 (Bescheid und Nachzahlung)“ steht als nicht modelliert, obwohl `sofortTeil` § 4 Abs 2 Satz 2 modelliert. Gemeint sind nur
      Satz 1 und Satz 3; das so schreiben und den Rest (10 % zum Jahresende) als nicht modelliert nennen.
    * Fehlt: § 3 Abs 3 zweiter Halbsatz („unterlässt eine Partei eine Antragstellung nach § 4 Abs. 1, so ist bei der Aufteilung der Beträge dennoch so
      vorzugehen, als ob die Partei fristgerecht einen Antrag gestellt hätte“). Er wirkt gerade auf die Verbindung von `rechtzeitig` und
      `anteilZaehler`: Eine verspätete Partei verliert zwar den Anspruch (§ 4 Abs 1), ihr Anteil bleibt aber in der Aufteilung. Der Kopf (Befund
      `frist_grenze`: „Verlust des Anspruchs“ bei sonstigem Verlust) erwähnt das nicht.
    * Fehlt: § 1a Abs 1 Satz 2 (gemeinsamer Wahlvorschlag mehrerer Parteien: Höchstsumme für die zusammengerechneten Aufwendungen), § 1 Abs 5 (was
      „aufwenden“ umfasst: Gliederungen, nahestehende Organisationen, Personenkomitees, Wahlwerber); `aufwand` ist daher eine Eingabe, deren Bedeutung
      nicht gesagt wird.
    * Fehlt: § 12 Abs 1 lit c bis g (inkl. dreifache Beträge in lit e und f, Widmungswidrigkeit lit g, zehn Prozent in lit d), Abs 3 (Voraussetzung eines
      Bescheides nach lit a, b, d bis g) und Abs 4 (Verrechnung, wenn die Rückzahlung die Förderung übersteigt). Letzteres betrifft unmittelbar
      `rueckzahlungWahlwerbung` (dreifacher Betrag kann die gewährte Förderung übersteigen).

### Klasse 4

12. **`VbgPFG/Foerderung.lean`, `sockel` und `anteilZaehler`:** Beide prüfen nicht `anspruch` (Wahlvorschlag): `sockel s { wahlvorschlag := false,
    abgeordnete := 3, … }` liefert `s`. § 2 Abs 2 setzt voraus, dass jeder Abgeordnete auf dem Wahlvorschlag der Partei kandidiert hat; der Fall ist
    also tatsachenwidrig, aber das Modell lässt ihn zu und zeigt ihn nicht ab. Entweder die Annahme im Docstring nennen oder `anspruch` einbinden.
    Der Docstring von `anspruch` nennt „lit a und b“, der Kopf zitiert nur lit a (lit b hat gleiche Voraussetzungen, das gehört in den Kopf).
13. **`VbgPFG/Foerderung.lean`, `rueckzahlungWahlwerbung`:** Der Überschreitungsbetrag ist Eingabe und nicht aus `aufwand` und
    `wahlwerbungHoechstCent` abgeleitet (`aufwand - Höchstbetrag`). Ein Satz, der beide verbindet (Überschreitung ⇒ Rückzahlung das Dreifache der
    Differenz), fehlt; so beweisen die Teile nichts über das Zusammenspiel von § 1a Abs 1 und § 12 Abs 1 lit a.
14. **Alle drei `rechtzeitig`-Funktionen:** Ungültige Eingaben (Monat 0, Tag 99, Monat 13) liefern bei Monat 1 bis 8 `true`. `frist_grenze` (Vbg)
    prüft „31. September“ als `false`, das gibt es nicht; es zeigt nur, dass das Modell Datumsunmögliches nicht abfängt. Kein Gesetzesfehler,
    aber ein Sachverhalt, den das Modell nicht ablehnt.
15. **`SbgPFG/Foerderung.lean`, `jahresbetragCent`:** Ohne `landtagsvertreten` ist das Ergebnis 0 (auch mit Mitgliedern im Wahlvorschlag). Das ist eine
    Lesart (der Text sagt: „Landtagspartei“ als Anspruchsvoraussetzung, aber nicht ausdrücklich „sonst nichts“); sie ist im Docstring genannt, im Kopf
    unter „Lesarten“ nicht.
16. **`KtnPFG/Foerderung.lean`, `rechenschaftRechtzeitig`:** Das Ergebnis „nicht rechtzeitig“ löst nach dem Gesetz keinen Verlust aus; nach § 2 Abs 4 ruhen
    die Überweisungen für die Dauer der Nichterfüllung, nach § 4 Abs 5 erlischt der Anspruch erst, wenn die Pflicht bis zum Ende des Folgejahres nicht
    erfüllt ist. Die Frage `ktn_bericht_16_juni_verspaetet` antwortet nur auf die Frist, das ist richtig; ein Satz zur Folge fehlt.

## Gesamtbild

Zahlen, Grenzen und Einheiten sind in allen drei Modulen richtig und beidseitig abgesichert. Die Mängel liegen bei (a) der jahresfreien Fristabbildung
(Fund 1, 4, 5), (b) der verdrehten Richtungsformulierung in Sbg/Ktn „erhöhen … nie“ (Fund 2), (c) Antworten und Befunden ohne die Vorbehalte, die der
Text selbst nennt (Funde 3, 4, 5, 6, 7), und (d) lückenhaften oder falschen Angaben unter „Nicht modelliert“ (Funde 9 bis 11).

**Verdikt:** brauchbar nach Nachbesserung, nicht ohne: Klasse 1 und 2 sind vor einer Veröffentlichung zu beheben.

Zahl der Funde: Klasse 1: 1; Klasse 2: 7 (Funde 2 bis 8); Klasse 3: 3 (Funde 9 bis 11); Klasse 4: 5 (Funde 12 bis 16).

## Erledigung

| Fund | Erledigung |
|---|---|
| K1-1 `SbgPFG.rechtzeitig` ohne Jahr | `rechtzeitig` nimmt jetzt Antragsjahr und Förderjahr: Antrag für das Förderjahr 2027 am 1. 9. 2026 rechtzeitig, am 2. 9. 2026 nicht, im Förderjahr selbst verspätet (`frist_grenze`). Vbg und Ktn: Frist gilt im selben Jahr, Funktion unverändert, Kopf nennt das. |
| K2 `jahresbetrag_monoton` (Sbg, Ktn) | umbenannt in `jahresbetrag_nie_sinkend`, Docstring und Befund sagen „sinkt nie“ (Ktn-Fassung mit Monatsentgelt und Mitgliedern). |
| K2 Wahlwerbung-Befund (Vbg) | Befund auf das beschränkt, was `wahlwerbung_monoton` beweist (Obergrenze je Summe, nichts zu Wahlberechtigten). |
| K2 Frage Antrag 1. Oktober (Vbg) | Antwort nennt Förderjahr und Zweimonatsfrist als nicht modelliert. |
| K2 Sbg-Befund Frist | Dreimonatsfrist § 3 Abs 2 Satz 2 steht im Befund und unter „Nicht modelliert“. |
| K2 Ktn-Antwort 695 000 Euro | Antwort sagt „im Modell“, nennt § 3 Abs 3 bis 6 und die nicht modellierten Kürzungen § 3 Abs 6a bis 8. |
| K2 `anteilZaehler`-Beispiel (Vbg) | Docstring beschreibt ein Rechenbeispiel, keinen Vergleich. |
| K2 `sofortTeil` Satzangabe (Vbg) | Zitat und Docstring auf § 4 Abs 2 Satz 2 korrigiert. |
| K3 Sbg „Nicht modelliert“ | Liste neu gefasst (§ 3 Abs 1 und 3, § 3 Abs 2 Satz 2, § 4 Abs 5, § 5 bis § 14). Die Anmerkung zu § 4 Abs 4 (2026 nicht anwendbar) bleibt unerwähnt, weil die Quelle dazu nur eine Anmerkung zeigt; offen, siehe PR.md. |
| K3 Ktn „Nicht modelliert“ | § 3 Abs 6a, 7 und 8 ergänzt, § 5 und § 6 getrennt (§ 6 ist Inkrafttreten), Betrag 500 000 Euro ohne Valorisierung benannt. |
| K3 Vbg „Nicht modelliert“ | § 4 Abs 2 nur noch Satz 1 und 3, Satz 2 steht als modelliert; § 1a Abs 1 Satz 2, § 1 Abs 5, § 3 Abs 3 zweiter Halbsatz, § 12 Abs 1 lit c bis g und Abs 2 bis 4 ergänzt. |
| K4 Vbg `sockel`/`anteilZaehler` ohne `anspruch` | offen: beide sind Bausteine, die der Aufrufer mit `anspruch` verbindet; im Kopf genannt, nicht geändert. |
| K4 Überschreitungsbetrag Vbg | offen: Eingabe; das Modell leitet ihn nicht aus Aufwand und Höchstsumme ab (als Lesart im Kopf). |
| K4 Monat 0, Tag 99 | offen: Eingaben werden nicht geprüft; Funktionen nehmen Kalenderwerte als gültig an. |
| K4 „ohne Landtagsvertretung gleich 0“ (Sbg) | im Kopf unter Lesarten ergänzt. |
| K4 Folgen verspäteter Ktn-Berichtsabgabe | offen, gehört zu § 4 Abs 5 (nicht modelliert). |

Nachtrag: Die offenen Punkte zu `sockel`, Überschreitungsbetrag und § 4 Abs 4 sind inzwischen behoben; mehrere Sätze wurden dabei umbenannt (siehe `reviews/2026-12-21-landes-parteienfoerderung-2-pr.md` und `-2-lean-pr.md`).
