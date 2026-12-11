# Review: Lean-Aussagen TNG 2011 (Rücktritt, Anzahlung, Begriffe), Fragen und Fall

**Prüfer:** ein anderes KI-Modell als der Autor (GPT-5.6), nur die Lean-Aussagen und ihre Prosa. Der Bericht wurde vom
Prüfer als Text geliefert und unverändert hier abgelegt; die „Erledigung“ am Ende stammt vom Bearbeiter.

**Geprüfte Dateien:** `AustrianLawLean/TNG/Begriffe.lean`, `AustrianLawLean/TNG/Ruecktritt.lean`,
`AustrianLawLean/TNG/Zahlung.lean`, `AustrianLawLean/Fragen/Teilzeitnutzung.lean`, `AustrianLawLean/Faelle/Timesharing.lean`.
Grundlage: Lesen des Codes, Nachrechnen der Beispiele von Hand, Abgleich einiger Zahlen mit dem RIS-Text (§ 8 Abs 1,
§ 9 Abs 1, § 15 Abs 2, § 16, § 2 Abs 1, § 18; alle stimmen). Keine RIS-Abfrage, keine Testdatei.

**Zählung:** Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 8, dazu 3 Funde zu ehrlichen Ergebnistypen (hier als
„Klasse 5“ geführt; im Sinn der SKILL Klasse 4).

**Ohne Fund geprüft:** Richtung und Monotonie in `vereinsbindung_monoton`, `spaeteres_ende_bleibt_erfasst` und
`spaeteres_nachholen_nie_frueher`. Beidseitige Grenzen bei `dauer_grenze`, `aufforderung_grenze`,
`kuendigung_ab_zweiter_rate`, `kuendigung_frist_grenze`, `vereinsbindung_grenzen`, `strafrahmen_vergleich` und
`tausend_euro_drei_jahre`. Die Fristrechnung (`spaetestesEndeNach` nimmt den ersten Werktag; keine `Nat`-Subtraktion oder
Division in Fristformeln). Alle Entscheidungsfunktionen erreichen ihre Ausgänge (`fassung`, `wichtigerGrund`,
`bindungUebermaessig`, `annahme`, `rechtzeitig`, `stand`, `rueckforderbarNach12`, `ratenplanPasst`, `kuendigungRechtzeitig`,
`erstreckungAngeordnet`). Hypothesen sind erfüllbar; kein Satz hat widersprüchliche Annahmen. Die Voreinstellungen von
`Aufloesungslage` sind `.offen`.

## Klasse 2

### 1. `TNG/Begriffe.lean`, `veraeusserbar_kein_wichtiger_grund` und Befund „Veräußerbar heißt nicht auflösbar“
Der Befund sagt, nach RS0110645 gebe es „gleich wie die übrigen Umstände liegen“ keinen wichtigen Auflösungsgrund. Der
Rechtssatz lautet: „liegt ein wichtiger Auflösungsgrund solange nicht vor, als dem Nutzungsberechtigten eine zumutbare
Möglichkeit … zu veräußern“. Über die übrigen Umstände sagt er nichts. Das Lean-Ergebnis (`nein` für jedes `sonst`, auch
`.ja`) ist eine Erweiterung, die nach AGENTS.md (Wortlauttreue bei Rechtssätzen) als Analogie oder Lesart zu kennzeichnen
wäre. Vorschlag: Docstring auf den Wortlaut beschränken oder „gleich wie die übrigen Umstände“ als Lesart kennzeichnen.

## Klasse 3

### 2. `TNG/Ruecktritt.lean`, `erstreckung_ausgaenge`
Der Befund sagt „§ 13 gilt nur für den Rücktritt vom Teilzeitnutzungs- oder Nutzungsvergünstigungsvertrag“ und „ein Kredit
… ohne Verbindung … ist nicht erfasst“; bewiesen sind sechs Einzelfälle. Vorschlag: `∀ haupt` über den endlichen Typ
(`decide`).

### 3. `TNG/Begriffe.lean`, `vermittlung_ohne_mindestdauer`
Docstring „Tauschsystem- und Vermittlungsverträge brauchen keine Mindestdauer“, bewiesen ein Einzelfall. Vorschlag: Satz
für alle Verträge dieser Arten.

### 4. `TNG/Zahlung.lean`, `anzahlung_lange_gesperrt`
Docstring „bleibt ein Jahr und 14 Tage gesperrt“ und „dazwischen offen“; geprüft drei Stichtage. Vorschlag: Docstring auf
die Stichtage beschränken.

### 5. `Faelle/Timesharing.lean`, „Die 2 000 €“ und `anzahlung`
„Das Paar kann die 2 000 € zurückfordern“ setzt voraus, dass die Reservierungsgebühr eine Gegenleistung nach § 12 Abs 1
ist; das steht nur unter „Nicht modelliert“. Vorschlag: Annahme im Bullet nennen.

## Klasse 4

### 6. `TNG/Begriffe.lean`, `dauerUeberEinJahr` (Schaltjahr)
`Datum.plusJahre` setzt den 29. Februar auf den 28. Februar. Beginn 29. 2. 2028, letzter Tag 28. 2. 2029 ergibt „mehr als
ein Jahr“. Lesart nicht genannt, kein Beispiel.

### 7. `TNG/Ruecktritt.lean`, `offen_nur_bei_beiden_maengeln`
„beide fehlten“; `infoMangel` und `formMangel` umfassen auch verspäteten Erhalt. Vorschlag: „fehlend oder verspätet“.

### 8. `TNG/Ruecktritt.lean`, `frist_zwischen_14_tagen_und_jahr`
„spätestens ein Jahr und 14 Tage danach“; der Satz sagt `grenzeFormblatt + 14` für eine abstrakte Lage.

### 9. `TNG/Ruecktritt.lean`, `ohne_maengel_14_tage`
„nach dem späteren von Abschluss und Erhalt des Vertragsdokuments“; der Satz arbeitet mit dem abstrakten `beginn`.

### 10. `TNG/Ruecktritt.lean`, `ersatzKreditgeber`
Der erste Parameter nimmt jeden Betrag; dass er nicht rückforderbar sein muss, liegt beim Aufrufer.

### 11. `TNG/Zahlung.lean`, `anzahlung_grenze`
„am 25. und 26. Juli offen“; geprüft nur der 26. Juli.

### 12. `TNG/Zahlung.lean`, `kuendigungRechtzeitig`
Kein Argument für die Vertragsart; `true` auch für einen Teilzeitnutzungsvertrag mit zwei Raten, während
`kuendigungsrechtNachTNG` dort `false` gibt. Der Befund „Wer nicht zurücktritt“ bringt einen Rücktritt ins Spiel, den der
Satz nicht hat; „frühestens nach der zweiten Rate“ nur für 1 und 2 geprüft, nicht für 0.

### 13. `Fragen/Teilzeitnutzung.lean`, `frage_anzahlung`
Der dritte Teil `∀ b : Int, rueckzahlungszinssatzBp b = b + 600` entfaltet nur die Definition und ist nicht ausgewiesen.

## Ehrliche Ergebnistypen (Klasse 4)

### 14. `TNG/Begriffe.lean`, `Vertrag` und `imAnwendungsbereich`
`unternehmerUndVerbraucher`, `entgeltlich`, `nutzungsobjektPasst` als `Bool` ohne Offen-Ausgang (der Docstring sagt das).
Vorschlag: `Wertung` oder Name `…Festgestellt`.

### 15. `TNG/Ruecktritt.lean`, `rechtzeitig`
Bei Formmangel `some false`, auch wenn die Frist läuft; Form und Frist sind vermischt.

### 16. `TNG/Zahlung.lean`, `rueckforderbarNach12`
`.freigegeben → some 0` liest sich wie ein endgültiges Ergebnis, obwohl andere Rückforderungsgründe nicht modelliert sind.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Docstring von `veraeusserbar_kein_wichtiger_grund` und Befund im Kopf: Dass der Rechtssatz auch bei sonst gegebenem wichtigem Grund gilt (`sonst = .ja`), ist jetzt als *Lesart* gekennzeichnet (der Rechtssatz nennt keine Ausnahme, die Sachverhalte der Entscheidungen sind nicht ausgewertet). |
| 2 | Neuer Satz `erstreckung_vollstaendig` für alle Vertragsarten (Tausch und akzessorisch genau bei Teilzeitnutzung oder Nutzungsvergünstigung, Kredit genau wenn verbunden). |
| 3 | Neuer Satz `tausch_vermittlung_ohne_dauer` für alle Tauschsystem- und Vermittlungsverträge; das Einzelbeispiel bleibt. |
| 4 | Docstring auf die Stichtage beschränkt. |
| 5 | Annahme zur Reservierungsgebühr im Fließtext des Falls. |
| 6 | Lesart am 29. Februar im Docstring, Satz `schaltjahr_beginn`. |
| 7 | „fehlten oder kamen verspätet“; der Satz beweist zusätzlich, dass das Formblatt nach den drei Monaten kam. |
| 8 | Befund: „14 Tage nach der Grenze des § 9 Abs 2 (`grenzeFormblatt`, in Kalenderdaten ein Jahr nach dem Beginn)“. |
| 9 | Befund bezieht sich auf den Fristbeginn und nennt `Fristlage.beginnDatum` mit Beispiel. |
| 10 | Docstring von `ersatzKreditgeber`: Der Parameter ist schon der nicht rückforderbare Betrag. |
| 11 | `anzahlung_grenze` zeigt auch den 25. Juli (`offen`). |
| 12 | Docstring von `kuendigungRechtzeitig`: nur Nutzungsvergünstigungsverträge (Lesart), prüft die Vertragsart nicht; Befund ohne „Wer nicht zurücktritt“; Beispiel mit null Raten ergänzt. |
| 13 | Antwort der Frage weist den dritten Teil als *ausgewiesen* aus. |
| 14 | Nicht geändert: Unternehmer und Verbraucher, Entgelt und Nutzungsobjekt sind Feststellungen über den Vertrag, keine Ermessensbegriffe; der Docstring von `Vertrag` sagt, dass das Modell dafür keinen Offen-Ausgang hat, und der von `imAnwendungsbereich`, dass `false` nur „nicht im Anwendungsbereich“ heißt. |
| 15 | Nicht geändert: § 10 Abs 1 regelt Form und Frist in einem Absatz; der Docstring von `rechtzeitig` sagt, dass eine nicht gewahrte Form `some false` („kein Rücktritt nach § 10“) ergibt, und `muendlich_nicht` zeigt das. |
| 16 | Nicht geändert: Der Name `rueckforderbarNach12` und der Docstring beschränken `some 0` auf § 12 Abs 3; andere Gründe sind ausdrücklich nicht modelliert. |

Keine Rechtsauskunft. Siehe README.

