# Review: HebG, Berufszugang, Strafen, Übergang (28. 12. 2026)

Geprüft: `AustrianLawLean/HebG/Zugang.lean`, `Strafen.lean`, `Uebergang.lean`, die Änderung an `Berechtigung.lean`,
`AustrianLawLean/Fragen/HebammenZugang.lean`, gegen die gespeicherten RIS-Texte (Stand 29. 12. 2026). `tools/zitate.py`: alle
Zitate der vier Module in Ordnung. Nicht neu gebaut. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

### 1.1 Pflichten, die es am Tattag noch nicht gab, sind „offen“ (`Strafen.erfuellt`, `Strafen.befund`)
`befund ⟨2022,5,24⟩ (.zuwiderhandeln .p12Abs2bZ2 .ja) .nein = some .offen` (als Beispiel festgeschrieben). § 12 Abs 2b gibt es
erst seit 25. 5. 2022 (die Fassung `NOR40179711` kennt keinen partiellen Zugang). Ein Verstoß gegen eine nicht bestehende Pflicht
ist sicher keine Übertretung (§ 1 Abs 1 VStG), auch nicht über § 6 Abs 1. Ebenso `.p9aAufklaerung` vor dem 25. 10. 2013 (§ 9a)
und `.p6aAnzeige` vor dem 30. 10. 2019 (§ 6a; die Pflicht stand damals in § 6, dafür gibt es `.p6`).
Behebung: In `befund` je Anordnung den Beginn prüfen und davor `nichtErfasst` (oder `none`) liefern; das Beispiel ändern.

## Klasse 2 (ungenau oder überzogen)

### 2.1 § 1 Abs 2 VStG fehlt (`Strafen.lean`, Kopf „Maßgeblich ist der Tag der Tat“)
§ 1 Abs 2 VStG (`NOR40147705`): Die Strafe richtet sich nach dem Recht der Tatzeit, „es sei denn, dass das zur Zeit der
Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre“. Gegenfall: unterlassene Anzeige einer
Unterschiebung am 29. 10. 2019, Entscheidung später. Das Modell sagt `uebertretung 3600`; nach geltendem Recht nennt Z 4 die
Pflicht nicht (im Modell `offen`). Behebung: im Kopf („Geltungsbeginn“, „Nicht modelliert“) und am Docstring von `befund`
festhalten, dass das Günstigkeitsprinzip nicht geprüft ist, oder einen Entscheidungstag berücksichtigen.

### 2.2 `berechtigt_nicht_erfasst`: Docstring ohne Subjekt
„Für eine nach dem HebG berechtigte Person ist Z 1 und 2 nie erfüllt.“ Bei Z 2 meint der Parameter die herangezogene Person. Eine
berechtigte Hebamme, die eine nicht berechtigte Person heranzieht, ist sehr wohl strafbar. Behebung: „Ist die ausübende bzw.
herangezogene Person nach dem HebG berechtigt, sind Z 1 und 2 nicht erfüllt.“

### 2.3 `@key 10010804/p62a` beansprucht den ganzen § 62a (`akademieAusbildungNachAltemRecht`)
Modelliert ist nur Abs 6 Z 4 letzter Satz; das Tag deckt alle Absätze (Inkrafttreten), die der Kopf unter „Nicht modelliert“
nennt. Behebung: Tag auf die Stelle von Abs 6 Z 4 (Schlüssel nach `tools/saetze.py HebG 62a`) beschränken, den Rest mit
`@nicht-modelliert`.

### 2.4 Verzicht und Entziehung bei § 10 (`Zugang.berechtigtNachP10`)
Wer nach § 42d Abs 1 Z 1 oder 2 auf die Berechtigung verzichtet hat (wirksam frühestens mit Einlangen, Abs 2) oder wem sie nach
§ 22 entzogen wurde, aber noch im Register steht, erhält bei erfüllten Z 1 bis 4 `ja`. Der Docstring nennt nur § 22a und die
fehlende Voraussetzung. Behebung: als Annahme nennen („kein Verzicht, keine Entziehung“) oder als Eingabe führen.

## Klasse 3 (kosmetisch)

* `akademieAusbildungNachAltemRecht` liest keinen Abschluss: eine 2008 beendete Ausbildung ergibt `true` („fortzusetzen“),
  anders als `nachAltemAusbildungsrecht`. Im Docstring sagen: nur für noch laufende Ausbildungen.
* `Uebergang.lean`: `@key p56/t1` deckt auch Satz 1 (keine Krankenanstalt), `p56/abs4` auch Satz 1 (Prüfung durch den Amtsarzt);
  beides ist nicht modelliert. Tags auf die Sätze beschränken.
* `Fragen.frage_maengel`: § 56 ist Grundsatzbestimmung; die Antwort sagt das anders als `frage_betten` nicht („nach dem Rahmen
  des § 56 Abs 4; maßgeblich ist das Landesgesetz“).
* `Fragen.frage_anzeige`: Der Satz „ist offen“ der Antwort steht nicht im Theorem; `befund … (.zuwiderhandeln .p6aAnzeige .ja)
  .nein = some .offen` mitbeweisen.
* `empfangRechtzeitigBestaetigt`: kein Randfall Monatsende oder 29. Februar (31. 1. 2028 → 29. 2.; 31. 1. 2026 → 28. 2., Samstag,
  also bis 2. 3. `offen`). Beispiele ergänzen.
* `ausweisVollstaendig`: prüft nur Abs 2; das Lichtbild aus Abs 1 (im Kopf zitiert) kommt nirgends vor. Unter „Nicht modelliert“
  nennen.
* Modultabellen: `verfahren14_am_30_juni_2008` und `eingetragen_nach_42a_berechtigt` entfalten im Wesentlichen Definitionen;
  letzterer setzt zudem „kein Dienstverhältnis unter dem AuslBG“ voraus, was der Befund im Kopf nicht sagt.

## Geprüft ohne Fund

Antworten der sechs Fragen (eigene Lösung vorab: gleich); Grenztage §§ 10, 12 Abs 6, 54a (beide Fassungen), 55, 56, 61a;
Subsidiarität (alte Fassung im Text, neue über § 22 Abs 1 VStG); Bedingungen des § 12 Abs 2a; § 13; § 1 Abs 2. Von den als
wirkungslos markierten Stellen nachgelesen: §§ 57, 59, 61d (keine Wirkung auf die Ergebnisse; § 61d Abs 1 Z 2 verweist wie im
Befund gesagt noch auf § 6 Abs 5).

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: `besteht` und `erfuelltAm`; vor dem Entstehen der Pflicht `nichtErfasst`, Beispiele an den Stichtagen. |
| 2 | Ausgewiesen: Annahme und ‚Nicht modelliert‘ zu § 1 Abs 2 VStG, Hinweis bei `befund`. |
| 3 | Behoben. |
| 4 | Behoben: `@key` auf Abs 6 Z 4 Satz 2, Rest `@nicht-modelliert`. |
| 5 | Als Annahme bei der Eingabe `eingetragen` und im Kopf genannt. |
| Klasse 3 | Behoben (laufende Ausbildungen, § 56-Sätze, Grundsatzbestimmung, `frage_anzeige` mit `offen`, Monatsende-Beispiele, Lichtbild, Entfaltung gekennzeichnet, Voraussetzung AuslBG). |
