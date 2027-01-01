# Review: NÖ Wald- und Weideservituten-Landesgesetz und K-LFG (Wald- und Weidenutzungsrechte)

Unabhängige Gegenprüfung (zuerst Gesetzestext und Fragen, dann Modell). Nichts gebaut, kein Code geändert. Pfade unter `AustrianLawLean/`.

## Klasse 1 (falsches Ergebnis für eine Person)

1. `Fragen/WaldWeideNoeKrnt.lean`, `frage_abschreibung_ohne_genehmigung`: Gefragt wird nach der Liegenschaft, „auf der ein Weiderecht lastet“, also dem verpflichteten Gut. § 3 Abs 2 gilt nur, wenn „eine berechtigte Liegenschaft geteilt wird“. Für das verpflichtete Gut gilt § 3 Abs 3: „Eine Änderung in ihrer Ausübung ist nur mit Genehmigung der Agrarbehörde zulässig.“ Die Antwort nennt 2 000 m², ein Fünftel und Bauflächen als Voraussetzungen; der Satz setzt `.ja` für „berechtigte Liegenschaft“. Beispiel: 3 000 m² vom belasteten Grund, die Ausübung bleibt gleich: laut Antwort ist eine Genehmigung nötig, das Gesetz verlangt keine. Die Frage muss vom berechtigten Gut handeln („zu der ein Weiderecht gehört“).
2. `frage_ablosung_zustimmung` und `NOeWWSG/Ablosung.lean`, `zustimmungHalberWert`: (a) Die Frage schildert eine Ablösung „gegen eine Geldzahlung“ (§ 26). § 22 Abs 4 betrifft den Ausgleich bei der Abtretung von Grund. (b) „Ist sie nicht mehr als die Hälfte, sagt das Gesetz dazu nichts“ ist falsch: § 19 Abs 3 lässt mehr als ein Viertel nur zu, wenn „die Berechtigten einer höheren Geldausgleichung zustimmen“. Wert 1 000, Differenz 400: Antwort „offen“, `auswahlViertel .nein 1000 400` im selben Modul gibt `nein`.
3. `KrntLFG/Teilung.lean`, `beurteilung` (Lesart 3) und `frage_teilung_kaernten_schmal`: 5 000 m², 39 m breit ergibt `offen`. § 1 Abs 2 verlangt 1 ha „bei einer durchschnittlichen Breite von mindestens 40 m“; ein schmaleres Stück unter 1 ha erreicht das Mindestausmaß in keiner sinnvollen Lesart (sonst wäre schmal freier als breit). Die selbst zitierte Entscheidung KLVwG-1788/2/2021 nennt „Mindestausmaß von 40 m und der Mindestgröße von 1 ha“ (zur Vorfassung mit ‚Mindestbreite‘). Richtig: verboten; `offen` höchstens für schmale Flächen ab 1 ha.
4. `frage_elementarholz_jahresende`: Ereignis Juni 2026, noch nicht gemeldet, „Bis wann müssen wir das tun?“. Die Antwort nennt nur den 31. Dezember 2027 für den Anspruch. Die Meldefrist von vier Wochen (§ 37 Abs 1) ist seit Sommer 2026 abgelaufen und wird verschwiegen; der Leser glaubt, auch die Meldung habe bis Ende 2027 Zeit.

## Klasse 2 (fehlende Bedingung oder falsche Einordnung, die ein Ergebnis ändert)

5. `KrntLFG/Teilung.lean`, `teilung`: § 1 Abs 1 verlangt zusätzlich, dass „durch die Teilung Grundflächen mit der Benützungsart Wald betroffen sind“. Dafür fehlt die Eingabe. Wiese von einem Grundstück mit 5 000 m² Wald abtrennen, Wald unberührt: `[⟨5000,45⟩, ⟨0,0⟩]` gibt `verboten`.
6. `NOeWWSG/Holzpreis.lean`, `preisantragZulaessig`: gibt `ja` nach zehn Jahren oder bei außerordentlichen Verhältnissen, ohne zu prüfen, dass sich die Verhältnisse geändert haben (§ 9: „Wenn sich diese Verhältnisse in der Folge ändern“). Lesart 1 sagt selbst „die Zulässigkeit aber nicht gesagt“; dann `offen` oder eine Eingabe.
7. `NOeWWSG/Elementarholz.lean`, `meldungRechtzeitig` und `meldung_nie_nein`: Eine Meldung Jahre nach dem Ereignis ist „rechtzeitig: offen“. Offen ist nur die Folge (und allenfalls ein Wochenendende), nicht, ob vier Wochen überschritten sind. `frage_elementarholz_meldung` beweist damit für den Samstag, 30. Jänner, nicht die behauptete offene Folge.
8. `NOeWWSG/Strafe.lean`, Feld `beschaedigung`, und `frage_strafe_niederoesterreich`: Es fehlt „die bei den nach diesem Gesetze durchzuführenden technischen Arbeiten verwendet werden“ (§ 50 Abs 1 Z 2). Ein privat gesetzter Grenzstein einer „Servitutsgrenze“ fällt nicht ohne Weiteres darunter.
9. `frage_elementarholz_jahresende`: § 38 Abs 1 Z 1 nennt auch „abgetragen“, die Antwort nur „wiederhergestellt“. Wer das beschädigte Gebäude vor der Meldung abreißt, liest kein Erlöschen.
10. `KrntLFG/Teilung.lean`, `ausnahmeBewilligbar`: „auf Antrag des Grundstückseigentümers“ (§ 2 Abs 1) ist weder Eingabe noch Annahme; ohne Antrag (oder ohne alle Miteigentümer) ergibt sich `ja`.
11. `NOeWWSG/Ablosung.lean`, `geldablosung`, und Prüfblatt: § 30 ist nicht „no effect“. Abs 1 stellt beim Gewerbeholz auch das Ablösungsmittel ins freie Ermessen (das `nein` ohne Nummer des § 26 ist dort nicht gesichert), Abs 3 ordnet „hat … zu erfolgen“ an. Weder Annahme noch ‚Nicht modelliert‘.
12. `KrntLFG/Teilung.lean`, Annahmen: VwGH 81/07/0142 X03 betrifft das „geringere Ausmaß“ nach § 1 Abs 4 lit b ForstG (Waldeigenschaft), nicht das Mindestausmaß der Teilung; der Rechtssatz trägt die Annahme zu `waldM2` nicht.

## Klasse 3 (Prosa)

13. Fragen Elementarholz (beide) und Strafe beginnen nicht mit Ja, Nein oder „Das ist offen“.
14. `KrntLFG/Wildbach.lean`, Kopf: „§ 17 … Wortlaut nicht im Zwischenspeicher“ stimmt nicht (er steht in der Gesamtfassung). Beide K-LFG-Module: „Abgefragt am 2. Jänner 2027“ liegt nach dem heutigen Tag (1. Jänner).
15. `NOeWWSG/Ablosung.lean`: § 19 Abs 3 hat drei Sätze; zitiert wird Satz 3, nicht „Satz 3 und 4“. Der 1. 1. 2015 ist laut RIS ein Erfassungsstichtag, nicht der Geltungsbeginn.
16. Prüfblatt: Die Frist des § 38 Abs 2 lief drei Jahre nach Inkrafttreten des Gesetzes von 1980 ab, nicht „2018“. § 6 Abs 1 Z 2 (Mehrheit der Berechtigten) ist eine rechenbare Regel, „no effect“ trifft nur die Auslassung, nicht den Inhalt.

Geprüft ohne Befund: Grenzen 2 000 m² und ein Fünftel; Hälfte und Zweifaches (Richtung `<`); Viertel (`≤`); § 26 Z 1 bis 3 als notwendige Bedingung; vier Wochen samt Schaltjahr; 31. Dezember als Freitag und Sonntag; Zehnjahrestag; § 50 Subsidiarität, Betrag und 6. Juni 2018; K-LFG 9 999/10 000 m² und 29. November 2024; § 4 Abs 2 (beide Ausschlüsse), § 15 Abs 2; Wortlaut der zitierten Rechtssätze 81/07/0142 X01, 82/07/0036 X01, 81/07/0126 X01; Prüfblatt § 35 „no effect“ trifft zu; Abfrage „K-LFG § 4, Lvwg“ wiederholt: 1 Treffer (KLVwG-110-111/4/2023), wie im Blatt.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Frage umgeschrieben: die Liegenschaft ist die berechtigte (`genehmigung` mit `.ja`); die Grenze § 3 Abs 3 ist nicht als Antwort gegeben. |
| 2 | Frage auf Abtretung von Grund mit Geldausgleich umgestellt; Antwort nennt das Viertel (§ 19 Abs 3) und sagt, dass § 22 bei der Hälfte schweigt. |
| 3 | Nicht übernommen: der Text nennt unter 40 m kein Mindestmaß; `offen` bleibt, der Gegenstandpunkt steht im PR als offener Punkt. |
| 4 | Antwort nennt jetzt: Meldefrist vier Wochen ist abgelaufen, Folge offen; Anspruch bis 31. 12. 2027. |
| 5 | `teilung` nimmt die Tatsache `waldBetroffen` auf (`false`: nicht verboten); Theorem `kein_wald_nicht_verboten` erweitert. |
| 6 | `preisantragZulaessig` verlangt die Änderung der Verhältnisse (`und`); Theorem `ohne_aenderung_nein`. |
| 7 | `meldungRechtzeitig` nutzt `Fristende.rechtzeitigAvgOderArt5`: nach dem Ende `nein`, außer bei offener Werktagsregel. Das Theorem `meldung_nie_nein` ist entfallen. |
| 8 | Feldbeschreibung `beschaedigung` nennt die Einschränkung auf technische Arbeiten nach diesem Gesetz; die Frage spricht von einem Grenzzeichen bei solchen Arbeiten. |
| 9 | Antwort nennt „abgetragen“ und „wiederhergestellt“ (§ 38 Abs 1 Z 1). |
| 10 | `ausnahmeBewilligbar` nimmt die Tatsache `antrag` auf (§ 2 Abs 1 „auf Antrag“). |
| 11 | § 30 in den Sheet-Zeilen als Änderung des Ergebnisses eingetragen und im Modul unter „Nicht modelliert“ genannt. |
| 12 | Annahme zu `waldM2` umformuliert: VwGH 81/07/0142 X03 betrifft die Waldeigenschaft, ist nur Hinweis. |
| 13 | Die Antworten beginnen mit Ja, Nein oder „Das ist offen“ (Elementarholz, Strafe). |
| 14 | § 17 als paraphrasiert mit Fundstelle Gesamtfassung; Abfragedatum 1. 1. 2027. |
| 15 | Nicht geändert: die Angabe „1. 1. 2015“ ist die RIS-Fassung „seit“; ob sie ein Erfassungsstichtag ist, ist nicht geprüft (offener Punkt). Zitat „Satz 3“ korrigiert. |
| 16 | Prüfblatt: Frist § 38 Abs 2 als „drei Jahre nach Inkrafttreten“ ohne Jahreszahl; § 6 als „no effect auf modellierte Stellen“ mit den nicht gerechneten Absätzen. |
