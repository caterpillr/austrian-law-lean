# Review: KOVG §§ 8, 21 bis 24, 26 bis 29, 31, 32, 49, 60 (Ausbildung, Heilfürsorge, Hilfsmittel, Reisekosten)

Semantische Gegenprüfung vom 28. 12. 2026. Zuerst wurden die Fragen und Grenztage allein aus dem heutigen Wortlaut beantwortet,
danach wurde mit Modulen und Fragen verglichen. Rechtssätze wurden in den gespeicherten RIS-Seiten nachgelesen. Keine eigene
RIS-Abfrage, keine Rechtsauskunft.

**Grenztage (stimmen mit dem Modell überein):** § 26 Abs 3 (Ende 30. 6. 2026: 11. 8.; Ende 27. 6.: 8. 8., Montag offen),
§ 29 Abs 4 (10. 3.: 10. 6.; 10. 2.: Sonntag 10. 5., Montag offen), § 29 Abs 2 (Beginn im März: ab 1. 7.), § 8 Abs 2 (geboren am
Monatsersten: Vormonat, als Lesart ausgewiesen). Die Wortlautzitate der Normen stehen so im Text.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zum Rechtstext oder zur Prosa)

**2.1 `KOVG/Heilfuersorge.lean`, `zugeteilt`: Nichtversicherte fallen heraus.**
Definiert ist `pflichtversichert && !kvAnspruch`; wer nicht pflichtversichert ist, wird also nie zugeteilt. § 26 Abs 2 Satz 1
sagt „Hat der Beschädigte als Pflichtversicherter keinen Anspruch aus der gesetzlichen Krankenversicherung“. Das lässt sich auch
lesen als: Er hat keinen Anspruch, den er als Pflichtversicherter hätte, also gerade auch ohne jede Versicherung. Dafür spricht
§ 28 Abs 2 Satz 3 (Zugeteilte, die noch nie ein Arbeitseinkommen hatten), und § 23 Abs 3 Satz 2 setzt Beschädigte ohne
Krankenversicherung voraus, deren Heilfürsorge jemand durchführen muss. Gegenbeispiel: nie versicherter Erwerbsunfähiger,
`zugeteilt false false = false`. Die Lesart ist nirgends ausgewiesen. Mindestens offen führen (`Wertung`).

**2.2 `Heilfuersorge.lean`, `kovgRuht` und `ausSozialversicherung`: Ursache der Erkrankung fehlt.**
§ 26 Abs 1 Satz 3 schließt erweiterte Heilbehandlung nur „für Erkrankungen, die in einer Dienstbeschädigung ihre Ursache haben“,
aus den Mitteln der Sozialversicherung aus. Das Modell schließt sie immer aus. Gegenbeispiel: versicherter Erwerbsunfähiger, Kur
wegen einer fremden Krankheit, mit Anspruch gegen die Kasse: Nach Satz 5 ruht die Heilfürsorge, `kovgRuht .kur true = false`.
Auch `kovg_ruhen_kv` („Die Kur bleibt Sache der Kriegsopferversorgung“) gilt nur für Dienstbeschädigungen.

**2.3 § 26 Abs 1 Satz 4 fehlt; die Frage gibt ihn falsch wieder.**
`Fragen/KriegsopferHeilfuersorge.lean`, `frage_kovg_26_wochen`: „Die Kasse kann nach ihren eigenen Regeln trotzdem
weiterleisten“. Der Text sagt, der Träger „hat … weiter zu gewähren“, solange ein Anspruch nach den Vorschriften der
Krankenversicherung besteht (gegen Ersatz). Das ist eine Pflicht. Satz 4 ist weder modelliert noch als nicht modelliert
geführt. Damit sind auch `kvTage` („die noch geschuldeten Tage“) und „Ausgeschöpft heißt nichts mehr“
(`kovg_26_wochen_grenze`) zu weit: Ausgeschöpft ist die Leistungspflicht aus der Dienstbeschädigung, nicht das, was der
Versicherte bekommt.

**2.4 `KOVG/Rehabilitation.lean`, `renteWaehrendAusbildung`: Jugendliche bekommen mehr als die Erwerbsunfähigenrente.**
Die Funktion lässt `zuerkannt - grundrente` stehen und addiert den Anteil an Grund- **und Zusatzrente** für Erwerbsunfähige.
Gegenbeispiel: Alter 15, zuerkannt 90000, davon Grundrente 30000, Erwerbsunfähigenrente 100000: Ergebnis 110000 (50 v. H.), mit
17 Jahren 140000; mit 18 Jahren und Hinderung 100000. Die Zusatzrente zählt doppelt. Kein Beispiel hat `zuerkannt > grundrente`,
deshalb fällt es nicht auf.

**2.5 Ebenda: Satz 1 wird für gehinderte Jugendliche still verdrängt.**
`renteWaehrendAusbildung true true 15 30000 30000 100000 = 50000`. Nach Satz 1 allein gebührten dem Gehinderten 100000. Dass
Satz 2 als Sonderregel vorgeht, ist vertretbar, aber eine zweite Lesart (Satz 2 erhöht nur, wo Satz 1 nicht greift) liegt nahe.
Weder die Lesarten im Dateikopf („Nach dem 18. Geburtstag gilt Satz 1“ sagt es nur mittelbar) noch ein Vergleichssatz nennen
den Unterschied.

**2.6 `KOVG/Ruhen.lean`, `fruehestensAb`: Zusatzrente mit Angehörigen ist nicht offen.**
Der Docstring im Dateikopf sagt, `none` gelte „bei Diätzuschuss und Pauschale mit Angehörigen“. Der Code gibt auch für
`.zusatzrente` mit Angehörigen `none` (beide Zweige `none`, toter `if`). § 29 Abs 2 Satz 2 nennt ausdrücklich nur die
„Zusatzrente für Beschädigte, die für keine unterhaltsberechtigten Angehörigen zu sorgen haben“: Die Beschränkung trifft die
Zusatzrente mit Angehörigen sicher nicht. Kein Satz prüft diesen Fall.

## Klasse 3 (überzogen oder unvollständig)

**3.1 `Ruhen.lean`, `weiter`: Härtefall nur mit nachgewiesenen Aufwendungen.** `weiter ⟨true, false, .ja, .nein⟩ 4 = .nein`.
§ 29 Abs 1 Z 1 Satz 2 („über diesen Zeitraum hinaus weiter zu leisten, wenn damit … eine besondere Härte vermieden wird“)
wiederholt das Erfordernis des Nachweises nicht. Die Verknüpfung ist eine Lesart, die nicht ausgewiesen ist.

**3.2 `Rehabilitation.lean`, `kovg_zuschuss_nie_geschuldet`.** Bewiesen ist nur: ohne Voraussetzung `ausgeschlossen`. Name,
Modultabelle und zweiter Halbsatz des Docstrings („nie einen Rechtsanspruch“) sagen mehr; das folgt allein daraus, dass `Zusage`
keinen Anspruchsausgang hat, und steht in keinem Satz.

**3.3 `Heilfuersorge.lean`, `vwgh_84_09_0093`.** Der Satz ist zweimal `rfl`. „Das KOVG ruht nur, soweit die Krankenversicherung
leistet“ wäre `kovgRuht l k = true → k = true`; bewiesen ist `kovgRuht l false = false`. Die Parameter `z`, `u` ohne Wirkung sind
in Ordnung, der Docstring sollte den Satz aber als bloß ausgewiesen kennzeichnen.

**3.4 `Heilfuersorge.lean`, `auslandCent`: „notwendige“ Heilbehandlung still erfüllt.** § 60 ersetzt nur eine notwendige
Heilbehandlung. Es gibt keine Eingabe dafür; jede Behandlung wird ersetzt.

**3.5 `KOVG/Krankengeld.lean`, `anspruch` und § 28 Abs 2 Satz 3.** `anspruch` verlangt `einkommenGemindert`. Ein Zugeteilter,
der nie ein Arbeitseinkommen hatte, hat keines, das gemindert sein kann, und bekäme `.nein`. Satz 3 bemisst gerade sein
Krankengeld. Die Spannung im Text ist nirgends genannt.

**3.6 Stellen ohne Zuordnung; die Stellenprüfung des Repositoriums (`tools/stellen.py`) meldet Fehler.** § 21 Abs 3 und 6,
§ 22a Z 1 bis 3, § 22b Z 1 und 2 (die Tags `p22a/t1`, `p22b/t1` treffen die Ziffern nicht), § 32 Abs 5, § 49 Abs 2; als
Warnung § 26 Abs 1 Satz 3 und 4, Abs 2 Satz 2 und 3, § 29 Abs 1 Satz 2, § 49 Abs 1 Satz 6. § 21 Abs 6 und § 32 Abs 5 sind
eigene Ansprüche auf Reisekosten und fehlen auch in „Nicht modelliert“. Zugleich decken ganze Tags mehr, als modelliert ist:
`p24/abs3` (Reisekosten des Satzes 1 fehlen), `p22/abs1` (Sätze 2 und 4 fehlen).

**3.7 Konstanten als Modell.** `geldleistungAusAusbildungsversicherung` (`fun _ => false`) und `beitragDesBeschaedigten`
(liest den Parameter nicht) tragen `@key`, sagen aber nichts, was eine Eingabe ändern könnte.

**3.8 `frage_kovg_wohnung`.** Für den Zuschuss nach § 22b stimmt „Nein“. Die Antwort verschweigt, dass § 32 Abs 2 Z 2 im Rahmen
des Anspruchs auf orthopädische Versorgung Kostenersatz für behinderungsgerechte Sanitärausstattung und Änderungen an
Gebrauchsgegenständen vorsieht. Wer einen Rollstuhl braucht, sollte das bei dieser Frage erfahren.

## Klasse 4 (kleinere Unschärfen)

* `Heilfuersorge.lean`, Modultabelle: nennt § 30; das Modul modelliert ihn nicht. § 30 Abs 4 betrifft außerdem nicht nur
  „Streit über die Ursache“ und nicht nur Träger und Bund, sondern den Rechtsweg der Beschädigten gegen den Träger.
* `krankengeldAb`: § 26 Abs 3 gilt nur für Pflicht- und freiwillig Versicherte (nicht für Zugeteilte); weder Eingabe noch Annahme.
* `dreissigstelImBeginnmonat`: nur der Beginnmonat; die Aliquotierung im Monat des Endes fehlt, ohne Hinweis in „Nicht modelliert“.
* § 27 Abs 1 ist eine Pflicht („hat … zu gewähren“) mit nur einer Voraussetzung; „nicht modelliert“ ohne Grund, obwohl zwei
  Rechtssätze dazu im Kopf stehen.
* VwGH 88/09/0141 (Kneippkur in einer Rehabilitationsanstalt ist erweiterte Heilbehandlung) ist gelesen und einschlägig,
  steht aber in keinem Modulkopf.
* RS0118194 ist in »…« mitten im Satz abgeschnitten, ohne Auslassungszeichen; er betrifft eine Witwenrente.
* „…“ für eigene Wörter oder Suchbegriffe: „KOVG“ in den Abschnitten „Rechtsprechung“, „nur dann“ in `Orthopaedie.lean`.
  Dafür sieht der Hausstil ‚…‘ vor.
* Abrufdatum: die Fach-Module sagen 26. 12., `Fassungen.lean` und die Rechtsprechung 28. 12. 2026.
* Nicht prüfbar mit den vorliegenden Texten: § 8a sei ohne Wirkung. `KOVG/Leistungsbeginn.lean` (§ 52 Abs 3) behält
  „§ 8a Abs 2“ vor; vor der Einstufung sollte dessen Wortlaut gelesen werden.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | `zugeteilt` ist eine `Wertung`; nicht Pflichtversicherte ohne Anspruch: `offen`. |
| 2.2 | `ausSozialversicherung` und `kovgRuht` fragen, ob die Erkrankung aus der Dienstbeschädigung stammt. |
| 2.3 | § 26 Abs 1 Satz 4 als `kvTageGesamt` mit `kovg_kasse_weiter`; die Frage sagt jetzt, dass die Kasse weiterleisten muss. |
| 2.4 | `renteWaehrendAusbildung` nimmt für Jugendliche den höheren Betrag aus zuerkannter Rente und Anteil; keine Doppelzählung. |
| 2.5 | Vorrang von Satz 2 als Lesart ausgewiesen, Unterschied in `kovg_jugend_lesart`. |
| 2.6 | `fruehestensAb` gibt `Antragsfolge` (`ab`, `nichtErfasst`, `offen`); die Zusatzrente mit Angehörigen ist `nichtErfasst`. |
| 3.1 | Härtefall ohne nachgewiesene Aufwendungen: `offen`, im Kopf genannt. |
| 3.2 | Umbenannt in `kovg_zuschuss_ohne_voraussetzung`, Docstring gekürzt. |
| 3.3 | `vwgh_84_09_0093` sagt jetzt, dass Ruhen den Anspruch gegen die Kasse voraussetzt. |
| 3.4 | `auslandCent` hat die Eingabe `notwendig`. |
| 3.5 | Zugeteilte ohne früheres Arbeitseinkommen: `offen`. |
| 3.6 | Tags auf Ziffern und Sätze gesetzt, fehlende Stellen unter „Nicht modelliert“; `p24/abs3` und `p22/abs1` auf die abgebildeten Sätze eingeschränkt. |
| 3.7 | Beide Konstanten entfernt. |
| 3.8 | Die Frage nennt den Kostenersatz für Sanitärausstattung nach § 32. |
| Klasse 4 | § 30 aus der Modultabelle und Rechtsweg berichtigt; `krankengeldAb` hat die Eingabe Versicherung; Aliquotierung im Endmonat als nicht gerechnet genannt; Grund zu § 27 Abs 1; VwGH 88/09/0141 im Kopf; Auslassungszeichen bei RS0118194; ‚…‘ statt „…“; Abrufdatum 28. 12.; § 8a gelesen und als nicht modelliert eingestuft. |
