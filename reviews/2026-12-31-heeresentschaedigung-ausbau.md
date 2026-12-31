# Review HEG Ausbau (§§ 1, 2, 11 bis 43a, 31. 12. 2026)

Geprüft: `HEG/Dienstbeschaedigung.lean`, `HEG/Ueberleitung.lean`, `Fragen/Heeresentschaedigung.lean` und die Änderung am Kopf
von `HEG/Entschaedigung.lean`, gegen den Gesamttext des HEG (Fassung am 29. 12. 2026). Keine Builds, keine RIS-Abfragen:
Dokumentnummern und die Angabe zur Rechtsprechung sind nicht nachgeprüft.

## Ablauf der Prüfung

Zuerst nur Gesetzestext, Signaturen und Fragen, mit eigenen Antworten; dann der Diff. Die eigenen Antworten zu den sechs Fragen
(Ausgang: kann zählen; Arztweg: nicht sicher; Gemeindeamt: genügt; Pensionsalter: keine Prüfung; Studium ab Juli 2016: § 22 gibt
nichts; Rezeptgebühr: nur bei Erhöhungsbetrag am 30. Juni 2016) stimmen im Kern mit den Antworten des Beitrags überein.

Grenzfälle ohne Befund: § 1 am 30. Juni / 1. Juli 2016; § 14 (dritter Kalendermonat, Jahreswechsel); § 16 Abs 1
(31. Juli / 1. August); § 18 Abs 3 (geboren 30. Juni, 1. Juli 1966; 90 vH in § 24 Abs 3 und § 28); § 19 (70 vH); § 22 am
27. Geburtstag und bei Geburt am 29. Februar; § 25 Abs 2 (sechs Monate, gleich dem Richtsatz, Wirkung ab dem Folgemonat).

Keine Befunde der Klasse 1.

## Klasse 2: Widersprüche zum Gesetzestext

1. **`Ueberleitung.waisenrenteStudium`: Voraussetzung des § 22 fehlt, Ausschluss zu weit.** § 22 gilt für Waisen, „die eine im
   § 3 des Studienförderungsgesetzes 1992 … genannte Einrichtung besuchen“. Dafür gibt es keine Eingabe, auch nicht für
   „ordentliches Studium“. Wer keine solche Einrichtung besucht, erhält mit einem späten oder nur gedachten `studienbeginn`
   `ausgeschlossen` („jedenfalls ausgeschlossen“). Auch Minderjährige: Geburt 10. 3. 2005, Tag 10. 1. 2022, Studienbeginn
   1. 10. 2021 ergibt `ausgeschlossen`, obwohl § 22 nur die Dauer „längstens bis zur Vollendung des 27. Lebensjahres“ regelt.
   Vorschlag: Einrichtung und ordentliches Studium als Eingaben; ohne sie und vor der Volljährigkeit `offen` (Lesart im Kopf).
2. **`Ueberleitung.einstellen`: `.sonstige => .nein`.** § 24 nennt für Pflege-, Blinden-, Führzulage und Pauschale keine eigene
   Regel; das ist nicht „nicht einstellen“. § 23 Abs 2 Satz 2 lässt den „Wegfall von Leistungen durch den Wegfall der
   Voraussetzungen“ ausdrücklich zu, § 23 Abs 3 Satz 4 spricht von „Einstellung, Herabsetzung und Erhöhung“ nach der
   Nachuntersuchung. Gegenbeispiel: Pflegezulage, deren Voraussetzungen weggefallen sind. Richtig: `.offen`. Ebenso ist zu prüfen,
   ob `.diaetzuschuss` ohne Wegfall nach Abs 4 `nein` sein darf.
3. **`Ueberleitung.bundesamtEntscheidetGanz`, Abs 2.** Der Docstring sagt, „§ 16 Abs 2 sagt dasselbe“. Abs 1 ordnet an, „über
   den ganzen Leistungszeitraum zu entscheiden“; Abs 2 nur, „auch noch über diese Minderung oder Erhöhung zu entscheiden“.
   `bundesamtEntscheidetGanz none (some ⟨2016, 7, 1⟩) = .ja` behauptet also mehr als der Text. Vorschlag: Abs 2 als eigene
   Funktion oder eigener Ausgang.
4. **`Ueberleitung.zustaendig` gegen `rentenantragHvg`.** § 11 letzter Satz gilt nur, „sofern in diesem Bundesgesetz nicht anders
   angeordnet ist“. Der Vorbehalt fehlt in Code und Docstring. `zustaendig false ⟨2016, 7, 1⟩ false = some .auva`, für einen
   Rentenantrag mit offener Frist gibt `rentenantragHvg` aber das Bundesamt (§ 13 Abs 2); ebenso §§ 27, 38. Vorschlag: Eingabe
   „andere Anordnung“ oder Einschränkung des Anwendungsbereichs.

## Klasse 3: überzogen oder unvollständig

5. **`HEG/Entschaedigung.lean`, „Nicht modelliert“.** Verweist für „§ 18 Abs 3 und 4“ auf `Ueberleitung`; Abs 4 (berufskundliche
   Einschätzung) ist dort weder modelliert noch als nicht modelliert genannt. In `Ueberleitung` fehlen ebenso, ohne Nennung:
   § 23 Abs 4 und 5, § 25 Abs 1 Satz 2 („Neufeststellungen sind nicht mehr durchzuführen“) und Abs 6, § 13 Abs 2 Satz 2,
   § 38 Satz 2.
6. **`Ueberleitung.sechsUeber` / `einstellungAbMonat`: ein Richtsatz für alle Monate.** Die Richtsätze ändern sich jährlich; ein
   Zeitraum über den Jahreswechsel braucht je Monat den eigenen Wert. Eingabe als Liste von Paaren (Einkommen, Richtsatz).
7. **`Ueberleitung.zulageWitweUeberschritten`.** § 25 Abs 3 verlangt das Übersteigen „für die Dauer von sechs Monaten“ (dazu
   Abs 4 und 5). Die Funktion prüft einen Monat; der Docstring sagt das nicht.
8. **`Ueberleitung.fuerAlleLeiden` (§ 28 Abs 2, § 30).** Dass „ohne Anspruch aus der gesetzlichen Krankenversicherung“ auch die
   Rentenbezieher mit 90 vH betrifft und nicht nur die Bezieher des Erhöhungsbetrages, ist eine Lesart ohne Nennung im Kopf.
   Der spätere Wegfall der Voraussetzungen (letzter Satz beider Paragraphen) ist keine Eingabe: `kostenbeteiligung` und
   `hilfsmittelAuva` geben mit den Verhältnissen vom 30. Juni 2016 auch Jahre später das Ergebnis.
9. **`Ueberleitung.rezeptgebuehrErsatz`, `ohneKv`.** § 39 Satz 2 gibt Beziehern ohne Anspruch den Ersatz „für alle Leiden“.
   Die im Kopf genannte Unsicherheit betrifft nur den Wegfall, wenn „keine Erwerbsunfähigkeit mehr vorliegt“. Wer nie
   erwerbsunfähig war, erhält trotzdem `offen`; die Eingabe unterscheidet das nicht. Unterscheiden oder die Lesart so benennen.
10. **`Dienstbeschaedigung.anzeigepflichtMilitaerkommando`.** § 2 Abs 3 verlangt Wehrpflichtige, „die den Präsenzdienst leisten“,
    oder Frauen im Ausbildungsdienst. Die Voraussetzung ist keine Eingabe: `true .ja` ergibt `ja` auch für jemanden im Milizstand.
11. **`Dienstbeschaedigung.kostenersatzKrankenversicherung`.** Ein `Bool` allein aus der Tageszahl. Der Anspruch besteht „im Sinne
    des § 13 … HVG, in Verbindung mit § 8 Abs. 1 HVG“; diese Voraussetzungen sind weder Eingabe noch unter „Nicht modelliert“
    als Grenze dieser Funktion genannt.

## Klasse 4: Unschärfen

12. `Dienstbeschaedigung.frau_nur_uebung` (auch Modultabelle): Z 5 ist keine Übung, sondern die Erholungszeit im Einsatz.
13. `Dienstbeschaedigung.WegArt.angeordneteUntersuchung`: lit b erfasst auch die Pflicht „auf Grund einer gesetzlichen
    Vorschrift“; Name und Docstring sprechen nur von „angeordnet“.
14. `Dienstbeschaedigung.heilbehandlung`: Der Docstring nennt Vorrang des HGG und „gleichwertig“ zugleich. Ohne
    Krankenversicherung „sagt der Satz nichts“, mit `hgg` oder `auva` wird trotzdem ein Träger geliefert.
15. `Dienstbeschaedigung.berechtigt`: Tod ohne Zusammenhang (`tod = false`) ergibt `.soldat` für einen Verstorbenen.
16. `Ueberleitung`, „Geltungsbeginn“: „Funktionen mit einem Datum liefern davor `none`“ stimmt nicht für `zustaendig` (anhängig),
    `bundesamtEntscheidetGanz`, `fuenfzigVollendet`, `sterbegeldZustaendig`; `einstellungAbMonat` zählt auch Monate vor Juli 2016.
17. `Ueberleitung.rezeptgebuehrErsatz`: § 39 sagt „nach dem 1. Juli 2016“ (und „vor dem 1. Juli 2016“); der 1. Juli selbst wird
    ohne Hinweis als erfasst behandelt.
18. `Ueberleitung.zustaendig`: anhängig am 30. Juni und erst ab 1. Juli eingebracht ist unmöglich, liefert aber `bundesamt`.
19. `Ueberleitung.nachAnrechnung`: Der Rest einer Beihilfe über der Monatsrente geht verloren; „anzurechnen“ spricht eher für den
    Übertrag auf Folgemonate. Die Lesart im Docstring nennt nur die Untergrenze null.
20. `Ueberleitung.beitragHinterbliebene`: Dass nur Pflichtversicherte nach § 47 HVG zahlen und die Zuteilung fortbestehen muss,
    ist keine Eingabe.
21. `Ueberleitung.einstellungAbMonat` (§ 25 Abs 5): Ein einziger `Bool` sperrt die ganze Reihe, auch Monate vor Erreichen des
    Pensionsalters.
22. Beide neuen Köpfe, „Rechtsprechung“: „kein Rechtssatz gefunden“ nennt die Suche nicht (Abfrage, Gericht, Datum).
23. `HEG/Entschaedigung.lean`: Die Verweiszeile auf `Ueberleitung` nennt §§ 11, 13, 14 und 16 nicht.

Die Zitate in den Köpfen stimmen mit dem vorliegenden Gesamttext überein (Sichtprüfung).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | `waisenrenteStudium`: Eingaben `besuchtEinrichtung` und `ordentlichesStudium`; ohne Einrichtung oder vor dem 18. Geburtstag `offen`. |
| 2 | `einstellen`: `sonstige` ist `offen`; neues Feld `voraussetzungenWeggefallen` (§ 23 Abs 2 Satz 2) stellt jede Leistung ein. |
| 3 | `bundesamtUmfang` unterscheidet Abs 1 (ganzer Zeitraum) und Abs 2 (auch Änderung). |
| 4 | `zustaendig`: Eingabe `andereAnordnung`, dann `none`. |
| 5, 23 | Nicht modellierte Absätze genannt, Verweiszeile ergänzt. |
| 6, 21 | Je Monat Einkommen, Richtsatz und Pensionsalter (`Monat`). |
| 7 | `einkommenWitwe` statt Einmonatsvergleich; die sechs Monate über `einstellungAbMonat`. |
| 8 | Lesart im Kopf, Feld `weggefallen`. |
| 9 | `rezeptgebuehrErsatz`: ohne Krankenversicherung `ja`, `offen` nur nach weggefallener Erwerbsunfähigkeit. |
| 10 | Eingabe `imDienst`. |
| 11 | `kostenersatzKrankenversicherung` liefert vor Tag 183 `nein`, sonst `offen`. |
| 12 bis 15 | Satz umbenannt, lit b umfasst die gesetzliche Pflicht, `heilbehandlung` ohne Versicherung zuerst, `berechtigt` mit Tod ohne Zusammenhang `none`. |
| 16, 17, 19 | Köpfe und Docstrings berichtigt. |
| 18 | Unmögliche Eingabe liefert `none`. |
| 20 | Eingabe `pflichtversichert`. |
| 22 | Abfragen in den Köpfen genannt. |
