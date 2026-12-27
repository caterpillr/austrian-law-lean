# Review: Wiener Fischereigesetz, Fischereirecht, Reviere, Bewirtschafter, Übergang

Unabhängige Gegenprüfung am 27. Dezember 2026. Erst die RIS-Texte gelesen und eigene Antworten gebildet, dann den Diff verglichen.
Klassen: 1 falsches Ergebnis, 2 zu fest oder Voraussetzung fehlt, 3 Ungenauigkeit oder Name, 4 Text. Nicht selbst gebaut.

## Funde

1. **Kl. 1, `Fragen.WienFischereirecht.frage_alte_karte`, Befund in `WrFischG.Uebergang`.** Auf ‚Ersparen Sie sich deshalb den
   Eignungsnachweis?‘ ist ‚Nein‘ zu fest. § 28a Abs 2 verlangt die Prüfung nur „bei der erstmaligen Bewerbung“; wer 2019 eine
   Karte hatte (nach § 28 Abs 1 abgelaufen), bewirbt sich nicht erstmalig. Was dann gilt, sagt der Text nicht klar (Abs 1
   verlangt weiter einen Nachweis). Antwort ‚Offen‘, oder nur nach § 28a Abs 3 fragen. Der Befund nennt „Abs 2 und 4 offen“,
   ohne die Erstbewerbung zu erwähnen; „Die alte Karte hilft nicht mehr“ sagt mehr als `karteErsetztNachweis`.
2. **Kl. 1 (Randfall), `Bewirtschafter.abrechnungSpaetestens`.** `abrechnungSpaetestens 2026 (some ⟨2025, 5, 31⟩)` gibt den
   31. 12. 2026. Die Tätigkeit ist 2025 beendet; für 2026 gibt es keine Abrechnung (`none`).
3. **Kl. 2, `Fischereirecht.darfEntnehmen`.** Berechtigte und Personen mit Erlaubnis bekommen `.erlaubt`. § 1 Abs 3 sagt „nur …“:
   notwendige, nicht hinreichende Bedingung (AGENTS.md 3.2). § 1 Abs 4 erstreckt die Fischschutzregeln auf diese Tiere, anderes
   Recht kann verbieten. Besser `.offen` oder ein Ausgang ‚nach § 1 Abs 3 nicht verboten‘. Bei `a = offen` mit Erlaubnis ist
   `.erlaubt` außerdem falsch benannt (vielleicht ‚nicht anwendbar‘).
4. **Kl. 2, `Uebergang.karteErsetztNachweis`, `alte_karte_im_uebergang`.** Maßgeblich ist nur der Antragstag: Antrag 13. 12. 2024
   gibt `ja`. Ohne Übergangsregel für anhängige Anträge entscheidet die Behörde in der Regel nach der Rechtslage bei Erlassung;
   wird ab 14. 12. 2024 entschieden, ist Abs 3 weg. Annahme nennen oder `offen`.
5. **Kl. 2, `Bewirtschafter.magistratLegtFest`, `frage_pachtbedingungen`.** § 33 Abs 3 AVG (Postlauf zählt nicht) fehlt. Wer am
   5. 5. 2026 zur Post gibt, ist rechtzeitig, auch wenn das Schreiben am 7. 5. einlangt. `vorlage` als Tag der Übergabe an die
   Post oder des Einlangens ohne Postversand definieren; die Frage sollte ‚weder abgegeben noch abgeschickt‘ nennen.
6. **Kl. 2, `Revierbildung.anerkennung`.** § 9 Abs 5 (künstliche Wasseransammlungen nicht einbeziehen) wird nicht geprüft: Ein
   Teich eines Eigentümers mit `allein = ja` wird `.anzuerkennen`, obwohl `einbeziehung` `.nicht` sagt.
7. **Kl. 2, `Revierbildung.einbeziehung`.** Der Relativsatz in § 9 Abs 1 („die mit den Fischwässern … in Verbindung stehen“)
   lässt sich auch auf die künstlichen Gerinne beziehen; `.fischwasser` macht auch ein unverbundenes Gerinne `.einzuteilen`,
   ohne die Lesart zu nennen. Umgekehrt kann ein unverbundenes Altwasser selbst Fischwasser sein (§ 1 Abs 1); ‚nicht geregelt‘
   übergeht das und auch Abs 4. Mindestens unter ‚Lesarten‘ nennen.
8. **Kl. 3, `Bewirtschafter.vergabeVorgabenEingehalten`.** `none` vor dem 16. 4. 2014, obwohl § 15 Abs 1 Satz 1 in der gelesenen
   früheren Fassung `LWI40008645` gleich lautet.
9. **Kl. 4, Köpfe `Fischereirecht` und `Revierbildung`.** „Für frühere Tage antworten die Funktionen mit `none`“ stimmt nicht für
   `rechtstitel`, `altesRecht`, `vermutungSpricht`, `kuenstlich`, `flaechenverhaeltnisGewahrt`, `entschaedigungJaehrlich`,
   `statthaft`.
10. **Kl. 4, `Fischereirecht`, Rechtsprechung.** „kein Rechtssatz“: Die LVwG-Abfrage liefert neben dem Entscheidungstext einen
    Rechtssatz mit Norm §§ 9, 10 (Inhalt nur § 78 AVG). Also ‚kein Rechtssatz mit Aussage zu diesen Bestimmungen‘.
11. **Kl. 4, `Fischereirecht`, Lesart § 4 Abs 1.** „Wer am Tag nach dem 30. Jahrestag rückwärts begonnen hat“ ist unverständlich;
    gemeint: Beginn am Tag nach dem Tag, der 30 Jahre vor der Anmeldung liegt.
12. **Kl. 4, `frage_gartenteich`.** Die Annahme ‚Teich ist eine künstliche Wasseransammlung (§ 6 Abs 2)‘ fehlt in der Antwort.

## Bestätigt

* Anmeldung 31. 12. 1948 rechtzeitig, 1. 1. 1949 nicht; Vermutung 31. 12. 1918 ja, 1. 1. 1919 offen.
* Aufforderung 27. 11. 2026: Ende 28. 12. 2026. Alte Karte: 14. 12. 2018 offen, ab 14. 12. 2024 nein. Alte Anlagen: 14. 12. 2022 offen.
* §§ 3, 5, 7, 10 Abs 2, 11, 12, 23 bis 25, 36, 62 Abs 3 decken sich im Übrigen mit meinen Antworten.
* Prüfblatt: §§ 2, 8, 14 nachgelesen. § 2 ist nicht ‚ohne Folge‘ (Verstoß trägt §§ 12, 16; als `verstoss` modelliert); § 8 und § 14
  in Ordnung. Rechtsprechungsabfrage wiederholt: VwGH 0, LVwG 2 Dokumente zu LVwG-AV-555/001-2015.

## Erledigung

| Nr. | Behebung |
|---|---|
| 1 | `frage_alte_karte` fragt nur noch nach der Übergangsregel des § 28a Abs 3 und sagt, dass die Prüfungspflicht damit nicht beantwortet ist; Befund in `WrFischG.Uebergang` angepasst. |
| 2 | `abrechnungSpaetestens` gibt `none`, wenn die Tätigkeit in einem früheren Jahr endete; Beispiel ergänzt. |
| 3 | Ausgang `erlaubt` heißt `nichtEntgegen` (§ 1 Abs 3 steht nicht entgegen), mit Docstring zu Abs 4. |
| 4 | Parameter von `karteErsetztNachweis` ist der Tag der Entscheidung; Lesart im Kopf benannt. |
| 5 | Lesart zum maßgeblichen Tag der Vorlage (§ 33 Abs 3 AVG) im Kopf und Docstring; `frage_pachtbedingungen` nennt die Post. |
| 6 | `Antrag.kuenstlicheAnsammlung` als Pflichtfeld; `anerkennung` gibt dann `keine`; Beispiel ergänzt. |
| 7 | Eigener Fall `Wasser.kuenstlichesGerinne (verbunden)`, unverbunden offen; Lesarten zu Gerinne und Altwasser im Kopf. |
| 8 | `vergabeVorgabenEingehalten` antwortet ab 1. Jänner 2014. |
| 9 | Köpfe von `Fischereirecht` und `Revierbildung` nennen die Funktionen ohne Tag. |
| 10 | Rechtsprechung: Der LVwG-Rechtssatz (§ 78 AVG) ist genannt. |
| 11 | Lesart zu § 4 Abs 1 neu gefasst. |
| 12 | `frage_gartenteich` nennt „künstlich angelegt“. |
| Prüfblatt | § 2 wirkt über §§ 12 und 16 (Eingabe `verstoss`). |
