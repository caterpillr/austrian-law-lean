# Review: Landesparteienförderung (VbgPFG, SbgPFG, KtnPFG, Fragen), nur Lean-Aussagen
Gegenstand: `AustrianLawLean/VbgPFG/Foerderung.lean`, `SbgPFG/Foerderung.lean`, `KtnPFG/Foerderung.lean`,
`Fragen/LandesParteienfoerderung.lean`. Geprüft wurden Aussage gegen Name und Docstring, Erfüllbarkeit, Beispiele, Defaults,
Schweigen des Textes und Fristen. Nicht geprüft: Gesetzesinhalt, Übersetzbarkeit (`lake` nicht ausgeführt). Klasse 1 (falsche Aussage): keine Funde.
Die Zahlenbeispiele der Fragen stimmen im Modell (Sbg 363 699 Euro, Ktn 695 000 Euro, Vbg Sockel 0).

## Klasse 2 (leer, überzogen, stille Annahme)

1. `KtnPFG/Foerderung.lean`, `jahresbetragCent` und das `example` „ohne Mitglieder bleiben die beiden Sockel“: `Partei` hat kein
   Feld „im Landtag vertreten“. Eine Partei mit `mitglieder := 0` bekommt beide Sockel (46 000 000 Cent), in `SbgPFG` bekommt sie
   ohne Vertretung 0. Die Annahme „jede `Partei` ist Landtagspartei (§ 1)“ steht nirgends bei den Feldern, und das Beispiel mit
   0 Mitgliedern ist ein Fall, den § 3 Abs 4 und 6 mit „Mitglieder, mit denen die Landtagspartei vertreten ist“ kaum meint. Annahme
   als Feld mit Pflichtwert (wie `landtagsvertreten`) oder im Docstring nennen; das Beispiel als „keine Mitglieder: Sockel, falls
   Landtagspartei“ kennzeichnen.
2. `SbgPFG/Foerderung.lean`, Befund „Der Sockel ist ein fester Betrag ohne Mandatszahl (`sockel_ohne_mitglieder`)“: Der Satz zeigt nur
   `jahresbetragCent {true, 0} = sockelCent`, also das Auswerten der Definition. Das Modell hat keine Mandatszahl, daher beweist der
   Satz die Überschrift nicht (der Docstring räumt das ein, der Befund nicht). Titel auf „im Modell“ zurücknehmen oder Satz als
   ausgewiesen (`rfl`-Natur) kennzeichnen und nicht als Befund führen.
3. `SbgPFG/Foerderung.lean`, `jahresbetragCent` (`landtagsvertreten = false` ergibt 0) und das `example` „Grenzfall … keine Sockel“:
   Schweigen des Textes wird zu 0. Im Dateikopf als Lesart genannt, im Docstring des Beispiels aber als Rechtsfolge ohne Lesart
   formuliert. Besser Ergebnis `Option Nat` (`none` = nicht geregelt) oder Beispiel-Docstring mit „Lesart“.

## Klasse 3 (kleiner)

4. `VbgPFG/Foerderung.lean`, `sockel` und `sockel_grenze`: `sockelberechtigt` prüft nur `abgeordnete ≥ 3`, nicht `anspruch`. Eine Partei
   ohne Wahlvorschlag mit 5 Abgeordneten bekommt `sockel s p = s`. Der Satz selbst setzt `wahlvorschlag := true`; das Beispiel für
   den Fall ohne Wahlvorschlag und mit Abgeordneten fehlt. Entweder `anspruch` einbeziehen oder die Trennung im Docstring nennen.
5. `VbgPFG`, `rueckzahlung_mindestens_ueberschreitung`: folgt aus der Definition `3 * u` (omega nach `unfold`), ist schwächer als die
   Definition und als Befund in der Überschrift geführt, ohne „ausgewiesen“. Besser der Satz `= 3 * u` (ausgewiesen) oder die
   Überschreitung aus `wahlwerbungHoechstCent` und Aufwand herleiten; jetzt hängen `rueckzahlungWahlwerbung` und
   `wahlwerbungZulaessig` nicht zusammen (Überschreitung ist freie Eingabe).
6. `VbgPFG`, `anteil_monoton`: reine Monotonie von `rest * stimmen` bei festem `rest`, ohne Nenner; der Anteil ist nicht
   modelliert (nur Zähler). Kein Beispiel mit zwei Parteien, das die Hypothese `p.stimmen ≤ q.stimmen` konkret erfüllt (der `example`
   rechnet nur einen Wert). Docstring „wächst mit den Stimmen“ nennt „Zähler bei festem Rest“ nicht.
7. (d) Allsätze ohne `example` mit konkreten Daten, die die Hypothesen erfüllen: `VbgPFG.wahlwerbung_monoton`, `KtnPFG.jahresbetrag_nie_sinkend`,
   `SbgPFG.jahresbetrag_nie_sinkend`, `VbgPFG.sofort_neun_zehntel` (hat Beispiel), `VbgPFG.anspruch_ohne_wahlvorschlag`
   (`anspruch_grenze` deckt nur `wahlvorschlag := true`). Je ein Vergleichsbeispiel ergänzen (etwa Ktn: 1000 gegen 2000 Cent, 1 gegen 2 Mitglieder).
8. `KtnPFG`, Befund „Der Jahresbetrag sinkt nie …“: gilt nur im Modell ohne Kürzungen nach § 3 Abs 6a bis 8. Im Befund steht die
   Annahme nicht (nur unter „Nicht modelliert“). Annahme in den Befund schreiben.
9. (h) Fristen als Stichtag: `VbgPFG.rechtzeitig`, `SbgPFG.rechtzeitig`, `KtnPFG.rechenschaftRechtzeitig` rechnen ohne `Grundlagen/Fristende.lean`.
   Das Nicht-Verschieben ist in allen drei Köpfen als Lesart markiert (gut), aber: kein Beispiel mit einem 30. 9., 1. 9. oder 15. 6.
   auf Wochenende oder Feiertag; `KtnPFG.ktn_bericht_16_juni_verspaetet` (Fragen) sagt „Nein“ ohne den Hinweis „Lesart des Modells“, den
   die Vbg-Frage hat. Verschiebung als Parameter (Rahmen) oder offener Ausgang wäre regelkonform; mindestens Frage-Antwort ergänzen.
10. Datumsargumente ohne Gültigkeitsprüfung: `rechtzeitig 9 31` wird als „verspätet“ ausgegeben (Satz `VbgPFG.frist_grenze`: „am 31. September
    nicht“), `rechtzeitig 0 0` oder Monat 13 liefern `true`/`false` ohne Meldung. Unmögliche Eingaben fängt das Modell nicht ab (Regel
    zu unmöglichen Eingaben); den 31. September nicht als Grenzfall aufführen.
11. Jahr fehlt: `VbgPFG.rechtzeitig` und `KtnPFG.rechenschaftRechtzeitig` nehmen nur Monat und Tag. Ein Antrag im Dezember
    des Vorjahres (Vbg) oder ein Bericht im Dezember des Förderjahres (Ktn) ergibt `false`, obwohl der Text nur ein Ende nennt,
    keinen Beginn. `SbgPFG.rechtzeitig` mit Jahr gibt für frühere Jahre `true`: uneinheitlich. Jahr als Eingabe oder Docstring
    „Monat und Tag im Jahr der Frist“.
12. `SbgPFG`, `steigerung_exakt`: wertet Konstanten aus (`111 * sockelCent % 100 = 0 ∧ steigerungJeMitgliedCent = 12537450`), also
    Definition ausrechnen; als „ausgewiesen“ kennzeichnen. Die Exaktheit ist als Befund ok, aber nur für diesen festen Sockel.

## Klasse 4 (Prosa)

13. `KtnPFG`, Docstring `jahresbetragCent` nennt „§ 3 Abs 2 bis 6“, im Kopf ist Abs 2 nicht zitiert und Abs 3 bis 6 modelliert.
14. `VbgPFG`, `anspruch` nennt „lit a und b“, zitiert ist nur lit a.
15. Keine stillen `Bool := true/false`- oder `Option := none`-Voreinstellungen in den drei `structure`; Tatsachen sind Pflichtfelder (gut).
    Parameter, die eine Funktion nie liest, gibt es nicht (`stimmen` und `wahlvorschlag` werden in `sockel` nicht gelesen, wohl aber
    in anderen Funktionen der Struktur).

## Erledigung

Nachgearbeitet: Kärntner Partei hat das Feld `landtagspartei`, Salzburg gibt ohne Vertretung `none`, der nur entfaltende Sockelsatz ist entfallen, Allsätze haben Beispiele. Näheres in `reviews/2026-12-21-landes-parteienfoerderung-2-lean-pr.md`.
