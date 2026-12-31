# Semantische Prüfung: Tiroler Bergwachtgesetz 2003 (Aufsichtsorgane)

Geprüft: `AustrianLawLean/TirBergwachtG/Bestellung.lean`, `AustrianLawLean/TirBergwachtG/Befugnisse.lean`,
`AustrianLawLean/Fragen/Aufsichtsorgane.lean` gegen den Gesetzestext (Gesetzesnummer 20000267, Fassung 31. Dezember 2026).
Vorgehen: zuerst nur Gesetz, Fragen und Signaturen (eigene Antworten und Stichtage), dann das Modell. Kein Build.
Wortlaut-Zitate (`tools/zitate.py`) stimmen; die gerechneten Wochentage der Beispiele stimmen.
Keine Rechtsauskunft.

## Klasse 1

Keine Funde.

## Klasse 2

### 2.1 Versäumtes Schulungsprogramm gilt im Modell sofort als Verzicht (§ 8 Abs 4)

`Bestellung.lean`, `verzichtWirksam`, `Verzichtslage.schulungNichtAbsolviert`.

Das Modell gibt bei `schulungNichtAbsolviert = true` ohne weitere Prüfung `ja`. Der dritte Satz des § 8 Abs 4 nennt aber
ausdrücklich beide Fälle: Personen, die nicht innerhalb der Frist des § 2 Abs 7 „oder im § 30 Abs. 1 festgesetzten Frist zur
Dienstprüfung angetreten sind bzw. das Schulungsprogramm absolviert haben“, sind unter Setzung einer Nachfrist von einem Jahr
aufzufordern; erst nach fruchtlosem Ablauf ist der Verzicht wirksam.

Gegenbeispiel: `verzichtWirksam Regel.avg33 ⟨2005, 2, 1⟩ ⟨false, true, true, none, false, false⟩` ergibt `ja`; ohne
Aufforderung ist der Verzicht nicht wirksam (im Modell sonst `offen`). Auch mit laufender Schulungsfrist
(`fristVersaeumt = false`) kommt `ja`.

Vorschlag: Feld `schulungNichtAbsolviert` streichen (der Fall ist `fristVersaeumt`) oder aus der ersten Bedingung nehmen, sodass
er denselben Weg über Aufforderung und Nachfrist geht. Dazu ein Beispiel für den Schulungsfall. Mitzuziehen: der Satz im
Dateikopf „Die Nachfrist des dritten Satzes betrifft nur Personen, die nicht fristgerecht angetreten sind“, der Satz unter
„Nicht modelliert“ („Der Schulungsfall … ist ein sofortiger Verzicht“), die Doc-Kommentare der `Verzichtslage` und von
`verzichtWirksam`, `ohne_tatbestand_kein_verzicht` und die Anonymkonstruktoren in Beispielen und Fragen.

## Klasse 3

### 3.1 Antreten innerhalb der Nachfrist

`verzichtWirksam`: `nachfristAngetreten = true` und nicht bestanden gibt `offen`, auch nach Ablauf. Für die Dienstprüfung setzt
der Text die Nachfrist „zum Antreten zur Dienstprüfung“; wer angetreten ist, hat die Frist nicht fruchtlos verstreichen lassen
(weiteres Schicksal: erster Satz, drittes Antreten). `offen` ist vorsichtig, aber nicht begründet. Vorschlag: `nein`, oder die
Gegenlesart im Kopf nennen.

### 3.2 Verfallene Sicherheit wird im Modell „frei“ (§ 5 Abs 4 und 5)

`Befugnisse.lean`, `sicherheitFrei`: Nach dem Schlussteil des Abs 4 verfällt die Sicherheit, wenn sich der Betretene der
Verfolgung oder dem Vollzug entzieht oder der Ladung nicht folgt. Die Funktion gibt dann nach drei Monaten ohne
Straferkenntnis trotzdem `ja`. Der Verfall steht nur allgemein unter „Nicht modelliert“. Vorschlag: Eingabe `verfallen` (dann
nicht `ja`) oder im Doc-Kommentar „sofern nicht verfallen“.

### 3.3 § 8 Abs 2 lit a ist nicht `bergwaechterVoraussetzungen`

`Bestellung.lean`, „Nicht modelliert“: „lit a ist die Frage von `bergwaechterVoraussetzungen`“. § 8 Abs 2 lit a betrifft nur
den Wegfall der Voraussetzungen des § 2 Abs 2 lit a bis d; die Funktion prüft lit a bis g (etwa auch die zwölf Monate) und
passt nicht für Anwärter. Vorschlag: Satz ersetzen durch „lit a (Wegfall von § 2 Abs 2 lit a bis d) ist nicht modelliert“.

## Klasse 4

1. `frage_anwaerter_17`: „Das Alter, die Staatsbürgerschaft und der Wohnsitz genügen nach § 2 Abs 6“ widerspricht dem nächsten
   Satz (auch lit d ist nötig, und ein Rechtsanspruch besteht nicht). Besser: „sind erfüllt; dazu kommt lit d“. Der in der
   Frage genannte Erste-Hilfe-Kurs ist für die Anwärterschaft ohne Bedeutung; das sagt die Antwort nicht.
2. `frage_verzicht_dreimal`: Ein Anwärter ist noch kein Bergwächter. „Erlischt damit meine Bestellung als Anwärter?“
3. `frage_sicherheit_200`: Die Antwort „Bis 180 Euro ist die Sicherheit zulässig, wenn …“ nennt weder die Betretung auf
   frischer Tat noch die von der Behörde bestimmten Fälle (Abs 4 erster Satz).
4. `wahlAntragRechtzeitig`: Offen ist, was `tag` ist. Gilt das AVG, zählt der Postlauf nicht (§ 33 Abs 3 AVG), maßgeblich wäre
   der Tag der Aufgabe. Als Annahme im Kopf nennen.
5. `dienstpruefungRechtzeitig` und die Nachfrist rechnen auch für Daten vor dem 1. Jänner 2003 `ja`/`nein` (im Kopf
   eingeräumt); eine Schranke wie `seit2003` wäre einheitlich mit `sicherheitFrei`.
6. Grenztage ohne Satz: § 5 Abs 5 am 15. April 2026; Nachfrist am 2. und 3. März 2027; § 28 Abs 1 vierter Satz
   (`amtsAufhebungMoeglich`) ganz ohne Beispiel.
7. `keine_lit_nein`: Der Doc-Kommentar („lit a und lit b beide fehlen“) deckt nur den Fall `unbekannt = false`; lit a fehlt
   auch, wenn eines der beiden anderen Merkmale fehlt.
8. `widerruf_befreit`: ECLI in den Doc-Kommentar (ECLI:AT:LVWGTI:2025:LVwG.2025.18.0515.5).

## Stichprobe nicht modellierter Paragraphen

* § 7: Ersatzansprüche; Abs 3 verweist auf die Landesreisegebührenvorschrift, deren Fristen nicht gelesen sind. Keine Wirkung
  auf die modellierten Ergebnisse, aber „ohne Frist im Gesetz“ sagt nichts über den Verweis.
* § 20: Enthält rechenbare Regeln (Enthaltung gilt als Ablehnung, Gleichstand abgelehnt, zwei Drittel für die Satzung). Nicht
  modelliert; keine Wirkung auf die modellierten Ergebnisse.
* § 22: Abs 3 enthält eine Wochenfrist für den Verzicht auf ein Amt. Er betrifft nicht den Verzicht auf die Bestellung (§ 8);
  keine Wirkung auf die modellierten Ergebnisse.

## Erledigung

| Befund | Erledigung |
|---|---|
| 2.1 | Feld `schulungNichtAbsolviert` gestrichen; der Schulungsfall läuft über `fristVersaeumt` mit Nachfrist (Lesart im Kopf). |
| 3.1 | Antreten innerhalb der Nachfrist ergibt `nein`. |
| 3.2 | Doc-Kommentar: gilt nur, soweit nicht verfallen. |
| 3.3 | Satz unter „Nicht modelliert“ berichtigt. |
| 4.1 bis 4.4, 4.7, 4.8 | Antworten und Doc-Kommentare berichtigt. |
| 4.5 | Offen gelassen, im Kopf genannt. |
| 4.6 | Beispiel zu `amtsAufhebungMoeglich` ergänzt; die übrigen Grenztage bleiben ohne eigenes Beispiel. |
