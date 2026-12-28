Inoffiziell, keine Rechtsauskunft.

# Review (PR): Stmk GVBG, §§ 2 bis 4a, 7, 9b, 15, 17 Abs 2, 19 Abs 5, 21a, 21b, 23, 25, 34

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus dem Gesetzestext (gespeicherte
Gesamtfassung), Fragen und Signaturen, dann Vergleich mit dem Modell, erst danach das frühere Review. Kein RIS-Abruf, keine
Websuche, kein Build. Gegenbeispiele sind aus den Definitionen abgelesen, nicht mit Lean ausgeführt.

Grenztage ohne Befund: 18. Geburtstag (Vortag, Tag, 29. Februar nach der Konvention von `Grundlagen.Datum`), zwei Wochen in
§§ 7 und 15, Jahrestag in § 9b Abs 3, ein Monat (§ 19 Abs 5, Strafregister), drei und sechs Jahre bei Monatsbeginn und
Monatsende, 28/29 Tage, Einwohnerstufen, Trauung 1 bis 3 vH, dritter Grad in § 4. §§ 41 bis 43 und die Art II der Novellen
ändern für die modellierten Stellen nichts Gefundenes.

## Klasse 1: verdrehte Ungleichungen, Rundung

Keine gefunden.

## Klasse 2: Widerspruch zum Text

### 2.1 § 7 Abs 4: Zeit ab 18 zählt nicht für jedes Recht (`Aufnahme.zaehlt`, `Aufnahme.ab_achtzehn_zaehlt`)
§ 7 Abs 4 beschränkt nur die Zeit **vor** dem 18. Geburtstag. Das Modell macht daraus: `zaehlt false p = true` für jeden
Paragraphen; Docstring: „Zeit ab dem 18. Geburtstag zählt für jeden Paragraphen.“ Das ist ein Umkehrschluss und im selben
Gesetz falsch: § 30a Abs 2: „Die Zeit des Karenzurlaubes ist für Rechte, die von der Dauer des Dienstverhältnisses abhängen,
nicht zu berücksichtigen.“ Gegenbeispiel: ein Jahr Karenzurlaub mit 30, Kündigungsfrist nach § 36. Das Modell sagt „zählt“.
**Vorschlag:** `false` für `vorAchtzehn = false` nicht als „zählt“ ausgeben, sondern als `none` bzw. „durch Abs 4 nicht
ausgeschlossen“ (Name und Satz entsprechend), § 30a Abs 2 im Docstring nennen.

## Klasse 3: zu weit oder nicht mitgeprüft

### 3.1 `darfAufgenommenWerden` sagt „ja“ nach nur notwendigen Voraussetzungen
§ 5 Abs 1 letzter Satz: „Die Aufnahme ist nur zulässig, wenn ein Dienstposten frei ist.“ Das steht nicht in `Bewerbung`; die
Funktion liefert trotzdem `some .ja` auf „Darf die Person aufgenommen werden?“. § 5 steht unter „Nicht modelliert“, der
Docstring sagt es aber nicht. **Vorschlag:** Feld `dienstpostenFrei` oder Name/Docstring auf „Erfordernisse des § 2 erfüllt“.

### 3.2 § 7 Abs 2: der Verzug fehlt (`vertragAusserKraft`, `ohne_rechtfertigung`, `frage_dienstantritt`)
„Im Falle eines Verzuges“ ist keine Eingabe. `vertragAusserKraft r k d none a = .ja` gilt auch, wenn der Dienst pünktlich
angetreten wurde; der Docstring sagt „in jedem Fall“. **Vorschlag:** Eingabe `verzug` (ohne Verzug `.nein`) oder die Annahme im
Docstring von Funktion und Satz nennen.

### 3.3 Befund „unabhängig vom Datum“ (Kopf von `Aufnahme`, „Befunde“)
`keine_dritte_wiederholung` trägt die Hypothese `a.lt seit2020 = false`; davor liefert die Funktion `none`. Gemeint ist wohl
„unabhängig davon, wann nach dem 14. Oktober 2020 angetreten wird“.

### 3.4 § 1 Abs 7a bis 7c fehlt im Geltungsbereich von `Zulagen`
Für Gesundheitsberufe in Pflegeeinrichtungen und die weiteren dort genannten Gruppen richten sich Monatsentgelte,
Funktionszulagen und Nebengebühren (soweit das GVBG nichts anderes bestimmt) nach dem Stmk. L-DBR bzw. StKDBR. Ob etwa § 21a
oder § 19 Abs 5 für sie gelten, ist damit mindestens fraglich; weder Kopf noch „Nicht modelliert“ nennen die Ausnahme. Die
Funktionen geben ihnen dieselben Beträge. **Vorschlag:** unter „Nicht modelliert“ aufnehmen.

### 3.5 `zeitablauf_nie_spaeter` und `frage_befristung`
Der Satz folgt allein aus `min` und kennt weder Kur noch eine Fortsetzung über den Ablauf hinaus. Die Frage ist auf „nach § 34“
eingeschränkt und insoweit richtig; der Docstring „Das Dienstverhältnis endet nie nach dem Ablauf der Zeit“ ist es nicht ohne
den Zusatz „nach § 34“ (Ablaufhemmungen anderer Gesetze sind laut Kopf nicht geprüft, die Umwandlung bei Fortsetzung steht in
§ 8). **Vorschlag:** „Nach § 34 …“.

## Klasse 4: kleinere Punkte

- **4.1 Name doppelt:** `frage_befristung` gibt es auch in `Fragen/SchwangerArbeiten.lean` (anderer Namensraum; AGENTS.md
  verlangt projektweit eindeutige Satznamen). Vorschlag: `frage_stmk_befristung_kur`.
- **4.2 Fragen ohne „Steiermark“:** Nur `frage_siebzehn` und `frage_dienstantritt` sagen „steirisch“. Die anderen acht
  (`frage_geschwister`, `frage_gemeinderat`, `frage_urlaubsvertretung`, `frage_ergaenzungszulage`, `frage_kur_selbst`,
  `frage_kur_gruende`, `frage_dienstpruefung`, `frage_befristung`) sind einzeln gelesen nicht zuordenbar. Alle beginnen mit
  Ja/Nein, ohne Konstruktornamen und ohne Ich-Form.
- **4.3 Entfaltende Sätze:** `minderjaehrige_nur_mit_nachsicht` (lit b in einer Konjunktion),
  `verurteilung_verbrechen_schliesst_aus` und `keine_dritte_wiederholung` folgen unmittelbar aus den Definitionen, sind nicht
  als ausgewiesen gekennzeichnet und stehen als Schlüsselsätze in der Modultabelle. Ebenso ungekennzeichnet:
  `ohne_rechtfertigung`, `ausscheiden_bestimmt` (beide `rfl`), `dritter_grad`, `ab_achtzehn_zaehlt`.
- **4.4 Minderjährigen-Befund:** Die Lesart folgt dem Satzbau („nachstehende Voraussetzungen zutreffen“, lit b neben lit c) und
  der Satz deckt die Aussage in `site/befunde.md`. „Die Zustimmung genügt nicht“ hat aber eine Gegenlesart (lit c Satz 2 als
  Ausnahme auch von lit b, weil die Klausel seit Volljährigkeit mit 18 sonst nur neben einer Nachsicht Bedeutung hat). Sie
  sollte unter „Lesarten“ stehen.
- **4.5 `mindestensJahre`, Beginn 29. Februar:** `⟨2024,2,29⟩` bis `⟨2027,2,27⟩` gilt schon als drei Jahre
  (`plusJahre` klemmt auf den 28. Februar), während `laengerAlsEinMonat` den fehlenden Tag als offen behandelt. Praktisch kaum
  erreichbar, weil der Bezug nach Abs 7 mit Monatsende endet. Unterbrochener Bezug („mindestens dreijährigen Bezug“ aus
  mehreren Abschnitten) ist nicht ausdrückbar und nicht erwähnt.
- **4.6 Stille Voraussetzungen:** `abhilfe` gibt bei `versetzungMoeglich = false` immer den Bürgermeister, der Text nur, wenn die
  Versetzung „wegen der geringen Anzahl von geeigneten Dienstposten“ nicht möglich ist. `aufwandsentschaedigung` fragt nicht, ob
  die Person mit Personenstandsangelegenheiten betraut ist (§ 21b Abs 1). `arbeiterErgaenzung` macht aus „keine Notwendigkeit“
  ein `some 0` (der Text schweigt). `wiederholungZulaessig` nimmt ein Antreten vor dem ersten an.
- **4.7 § 7 Abs 4 und Unionsrecht:** Der Kopf nennt „nicht geprüft“. Ein Prüfhinweis (hier nicht nachgelesen): EuGH C-88/08
  (Hütter) zu Zeiten vor dem 18. Geburtstag im österreichischen Dienstrecht; vor einer Aussage „zählt nicht“ gegen RIS bzw.
  CELLAR prüfen.
- **4.8 Prüfblatt, drei Stichproben „ohne Wirkung“:** § 8a (unter „8a-12“) hat eigene Fristen (eine Woche, ein Monat,
  spätestens am Wirksamkeitstag) und ist damit rechenbarer Regelungsgehalt; § 9 Abs 4 (Ablehnung einer Weisung) und § 12
  (Geschenkverbot mit Ausnahme für geringwertige Aufmerksamkeiten) haben eigene Rechtsfolgen. „Ohne Wirkung“ passt für keine
  der drei; richtig wäre „nicht modelliert“.

## Verhältnis zum früheren Review

Dessen Funde sind im Code umgesetzt, soweit hier nachgesehen (`entlassungsPflicht`, § 21a Abs 6 mit befristeter Bestellung,
`dauernd` in `abgeltungGebuehrt`, Rundung in `ergaenzung`, `giltAlsKrankheit` entfernt). Die seither neuen datumsbezogenen
Fristen (`mindestensJahre`, `achtzehnErreicht`) sind bis auf 4.5 ohne Befund; `ergaenzung` nimmt `dreiJahre = false` mit
`sechsJahre = true` an (unmögliche Eingabe, ohne Folge für richtige Aufrufe). 3.7 des früheren Reviews ist nur teilweise
erledigt (siehe 4.3).

## Erledigung

Die Korrekturen wurden mit Build und Prüfskripten kontrolliert; eine weitere Gegenprüfung gab es nicht.

| Fund | Was geschah |
|---|---|
| 2.1 | `zaehlt` gibt für Zeiten ab 18 `none`; `ab_achtzehn_ungeregelt`, § 30a Abs 2 im Docstring |
| 3.1 | Eingabe `dienstpostenFrei` |
| 3.2 | Eingabe `verzug` |
| 3.3 | Befund nennt das Datum |
| 3.4 | § 1 Abs 7a bis 7c unter „Nicht modelliert“ |
| 3.5 | Docstring „nach § 34“ |
| 4.1, 4.2 | Frage umbenannt; Fragen nennen die Steiermark |
| 4.3 | Entfaltende Sätze als ausgewiesen gekennzeichnet; die Modultabelle bleibt |
| 4.4 | Gegenlesart unter „Lesarten“ |
| 4.5, 4.6 | Annahmen in den Docstrings |
| 4.7 | Nicht geändert: Unionsrecht bleibt ungeprüft, so im Kopf genannt |
| 4.8 | Prüfblatt berichtigt |

## Schlussdurchsicht

Ein weiterer KI-Agent hat nach diesen Korrekturen die Definitionen Satz für Satz mit dem gespeicherten Gesetzestext verglichen. Dabei kam
dazu: Die Gegenlesart zu § 2 Abs 1 lit b und c ist gerechnet (`darfNachGegenlesart`, `minderjaehrige_lesarten_verschieden`), Frage und
Befund nennen sie; `frage_dienstantritt` setzt den Ablauf der zwei Wochen des § 7 Abs 2 voraus.
