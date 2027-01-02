# Review: Salzburger Landeswappengesetz 1989 (10000590)

Geprüft: `AustrianLawLean/SbgWappen/Landeswappen.lean` und `AustrianLawLean/Fragen/EhrungenRest2.lean`. Der Prüfer las zuerst nur den Gesetzestext
(RIS, Fassung 2. 1. 2027) und die Vorfassungen von § 3 (bis 17. 5. 2019), § 4 und § 7 (bis 28. 2. 2017), dann das Modell. Nicht gelesen: § 32 Landessicherheitsgesetz.

## Befunde

1. **Klasse 1, Frage zum Schild (Fragen/EhrungenRest2.lean, `frage_er2_sbg_schild`).** Der Prüfer hielt „Das ist offen“ für falsch, weil § 2 Abs 5 Schilder
   ausdrücklich als Führung nennt. Erledigung: die Frage antwortet jetzt „Nein“ (ohne Berechtigung), mit dem Vorbehalt eines anderen Landesgesetzes; das Theorem
   prüft `fuehrungVerstossFestgestellt false false = true`.
2. **Klasse 1, Sitzverlegung (`erloschen`).** Die Funktion nimmt den Stichtag als Tag des Ereignisses, nicht als Tag der Prüfung. Erledigung: der Doc-Kommentar
   sagt das jetzt ausdrücklich.
3. **Klasse 1, Geschäftsverkehr (`landesstrafeAbs1`).** Die Ausnahme gilt nach § 7 Abs 1 nur für die unbefugte Führung, nicht für die Verwendung. Erledigung:
   der Parameter heißt `geschaeftlicheFuehrung` (für eine Verwendung `false`), Doc und Satz `geschaeftlich_keine_landesstrafe_sbg` sind angepasst.
4. **Klasse 2, herabgesetzte Verwendung (`verwendungGestattet`).** Erledigung: der Doc-Kommentar sagt, dass dann § 5 nicht gestattet und § 6 Abs 1 zur Untersagung
   verpflichtet; das Modell gibt `offen` aus, weil § 5 kein Verbot ausspricht. Der Satz `verwendung_nie_nein_sbg` ist entsprechend beschrieben.
5. **Klasse 2, § 2 Abs 4 Satz 3 (verliehene Führung nicht herabsetzend).** Erledigung: im Abschnitt „Nicht modelliert“ und beim Tag `p2/abs4`: Satz 3 ist über
   § 7 Abs 2 lit c erfasst.
6. **Klasse 2, Regelbeispiele des § 2 Abs 5.** Erledigung: im Doc-Kommentar als Fälle des Eindrucks benannt, keine eigene Regel.
7. **Klasse 2, § 6 Abs 3 (verwechselbar ähnliche Darstellungen).** Erledigung: im Abschnitt „Nicht modelliert“ festgehalten; `untersagungPflicht` gilt für
   solche Darstellungen, wenn der Aufrufer sie als Landeswappen behandelt.
8. **Klasse 3, Fassung von § 3 Abs 1.** Erledigung: der Kopf nennt 2019 und den Auskunftssatz.
9. **Klasse 3, „seit 1989 unverändert“.** Erledigung: der Kopf sagt, dass die RIS-Liste für § 2 und § 6 keine Vorfassung nennt; § 4 Abs 2 ist gegenüber der Vorfassung unverändert.
10. **Klasse 3, Art. 5 Abs 3 und § 4 Abs 1 Satz 1.** Erledigung: Art. 5 Abs 3 gilt weiter und ist nicht modelliert (Verleihung als Eingabe); Abs 4 ist abgelaufen.
    Die Nichtübertragbarkeit (§ 4 Abs 1 Satz 1) steht nicht im Modell; sie beschränkt nur Übertragung und ändert kein Ergebnis.
11. **Klasse 3, Docstring des Geschäftsverkehr-Satzes.** Erledigung: siehe Punkt 3.
12. **Klasse 3, Befugnis entzogen (`widerrufPflicht`).** Erledigung: der Doc-Kommentar nennt das Beispiel aus § 4 Abs 2 lit a.

## Nicht erledigt

* Zu Punkt 1 bleibt eine Auslegungsfrage: ob „insbesondere … auf Schildern“ eine Regel oder nur ein Beispiel ist. Das Modell folgt dem Beispiel (Schild = Führung).
  Das ist offen für den Eigentümer und wird in `PR.md` genannt.

Befunde gesamt: 12 (Klasse 1: 3, Klasse 2: 4, Klasse 3: 5). Alle sind erledigt bis auf die Auslegungsfrage unter Punkt 1.
