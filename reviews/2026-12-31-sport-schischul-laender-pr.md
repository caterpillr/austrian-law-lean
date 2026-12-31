# Review: K-SSchV, Wiener Unterweisung in Wintersportarten, Stmk. Landessportgesetz 2015 (31. 12. 2026)

Geprüft gegen die Normtexte in `.ris-cache/`; Gazette-Suche (Kärnten, Wien, Steiermark) ohne Treffer. Nicht gebaut.
Altersgrenzen, Helm-Grenztage, § 19 Abs 3, § 20 Abs 1, § 22 und die geprüften „…“-Zitate: kein Befund.
Pfade unter `AustrianLawLean/`.

## Klasse 1 (falsches Ergebnis)

1. `Fragen/SchilehrerSport.lean:61`, `frage_wien_fuehrer_kein_unterricht`: „Für Unterricht braucht es die Berechtigung der
   Diplomschilehrerausbildung“ ist falsch. § 10 Abs 2 Z 5 gibt sie auch der Landesschilehrerausbildung (Z 6 bis 8 für ihre
   Sparten, § 10 Abs 3 schon dem Grundkurs in seinem Umfang); das Modul sagt das selbst (`berechtigung .landesschilehrer`).
   Fix: „Für Unterricht braucht es eine Ausbildung, die zur Unterweisung berechtigt, etwa zum Landes- oder Diplomschilehrer.“

## Klasse 2 (Fehlaussage)

2. `KtnSSchV/Ausbildung.lean:43,148,235`, `taetigkeitZweiWochen`, `taetigkeit_zu_kurz_nein`: Bis 9 „Tage im Dienst“ gilt
   sicher `nein`, obwohl der Kopf die Zählweise (Kalender- oder Arbeitstage) offen nennt. Gegenbeispiel: zwei Wochen
   angestellt, je 4 Diensttage (8): nach Kalenderlesart „zweiwöchige Tätigkeit“ (§ 10 Abs 1), Modell `nein`.
   Fix: Zeitraum der Tätigkeit und Diensttage trennen; `nein` nur, wenn der Zeitraum unter 14 Kalendertagen liegt
   und weniger als 10 Diensttage vorliegen, sonst `offen`.
3. `WrUnterweisung/Lehrberechtigung.lean:27`, Befund: Der Verein falle unter § 2 Z 5, „wenn der Personenkreis auf die
   Mitglieder beschränkt bleibt“. Der Text verlangt außerdem den nicht auf Gewinn gerichteten Vereinszweck, zu dem die
   körperliche Ertüchtigung der Mitglieder gehört. Fix: alle Voraussetzungen nennen.
4. `WrUnterweisung/Lehrberechtigung.lean:54` („Nicht modelliert“): § 10 Abs 3 wird als „Snowboard und eingeschränkte Sparten“
   beschrieben. Er regelt Grundkurs, Prüfungskurs und Alpinkurs der Ausbildungen Z 5 bis 8 und die auf den Umfang des
   Grundkurses beschränkte Lehrberechtigung. Fix: richtig beschreiben, Teilberechtigung als nicht modelliert nennen
   (`berechtigung` setzt die ganze Ausbildung voraus).
5. `StmkLSportG/Helmpflicht.lean:28,39`: § 12 Satz 2 sei „ein Maßstab, keine Pflicht mit eigener Rechtsfolge“. Der Text
   sagt: Erziehungsberechtigte und Aufsichtspersonen „haben … Sorge zu tragen“, das ist eine eigene Pflicht (nur ohne
   Strafdrohung). Fix: als Pflicht benennen, die nicht modelliert ist (oder modellieren).
6. `KtnSSchV/Ausbildung.lean:166`, `zulassungLandessnowboard`: liefert `ja` ohne eine Abschlussprüfung der davorliegenden
   Stufe. § 1 Abs 3 lit b verlangt den „davorliegenden Ausbildungslehrgang und die Abschlussprüfung“; nach § 3 Abs 2 liegt
   davor die Alpinausbildung. § 16c Abs 1 nennt nur die „Absolvierung des Alpinkurses“, § 15 Abs 1 lässt zur Alpinprüfung
   nur nach Landesschilehrer erster Teil zu. Fix: die Spannung als Wortlautfrage in den Kopf; bei fehlender Prüfung `offen`.

## Klasse 3

7. `KtnSSchV/Ausbildung.lean:22` und `WrUnterweisung/Lehrberechtigung.lean:18`: Zeiten vor der Fassung „werden nicht
   gerechnet“, die Zulassungsfunktionen haben aber keine Sperre (Stichtag 2005 ergibt `ja`/`nein`). Fix: Sperre wie
   `unterrichtErlaubtAm` oder den Satz als bloße Annahme formulieren.
8. `Fragen/SchilehrerSport.lean:69-70`: „wer muss dafür sorgen?“ nennt nur die Erziehungsberechtigten; § 3 Abs 1 nennt auch
   die Aufsichtspersonen. Zudem verpflichtet Wien nicht das Kind selbst („Muss er“). Fix: beide nennen, Frage umstellen.
9. `StmkLSportG/Foerderung.lean:27,67`: § 3 Abs 5 verweist starr auf das ADBG 2007 idF BGBl I 93/2014. Nach Kenntnisstand
   des Reviewers gilt seit 2021 das ADBG 2021 (nicht im RIS nachgeprüft). Ob ein Verstoß nach neuem Recht ausschließt,
   fehlt als Annahme. Fix: prüfen und im Kopf nennen.

## Klasse 4

10. `StmkLSportG/Helmpflicht.lean:40` („Strafvorschriften nicht gesucht“, zugleich „nicht bedroht“) und
    `WrUnterweisung/Helmpflicht.lean:28` („nicht geprüft“): Die Gesamttexte sind gelesen prüfbar; Steiermark hat keine
    Strafnorm, Wien nur § 24. Fix: Vorbehalte durch diese Feststellung ersetzen.
11. `KtnSSchV/Ausbildung.lean:266` sagt `nein`, das Beispiel zeigt `offen`; `KtnSSchV/Befugnis.lean:125` sagt „(Offen)“,
    Ergebnis ist `nein`. Fix: Kommentare.
12. `WrUnterweisung/Lehrberechtigung.lean:50` („§ 13 Z 2 bis 4 … nicht ausgeführt“), obwohl `zulassungFuehrer` sie prüft;
    `:241` belegt § 2 Z 5 nicht (`erwerb := nein` genügt schon). Fix: Text anpassen, Beispiel mit `erwerb := ja`.
13. `KtnSSchV/Befugnis.lean:33`: Diplomschilehrer und Diplomsnowboardlehrer (§ 22 Abs 3) haben keine `Stufe` und sind nicht
    als Annahme genannt. `gesamtbeurteilung []` ergibt „mit Erfolg“. Fix: nennen bzw. leere Liste abfangen.
14. `Fragen/SchilehrerSport.lean:85`: Antwort beginnt mit „Das ist offen.“ statt „Offen.“.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Antwort nennt die Ausbildungen mit Unterweisungsberechtigung. |
| 2 | Behoben: `taetigkeitTage` ist als Dauer in Kalendertagen festgelegt, die Zwischenzone bleibt `offen`. |
| 3 | Behoben: Befund nennt den Zweck des Vereins. |
| 4 | Behoben: § 10 Abs 3 richtig beschrieben. |
| 5 | Behoben: Sorgepflicht als nicht gerechnet bezeichnet. |
| 6 | Behoben: neues Feld `alpinPruefung`, ohne feststehende Prüfung `offen`; Wortlautfrage im Kopf. |
| 7 | Köpfe sagen jetzt, dass die Funktionen keinen Zeitpunkt prüfen. |
| 8 | Aufsichtspersonen in der Antwort ergänzt. |
| 9 | Annahme zum Verweis auf das Anti-Doping-Bundesgesetz 2007 ergänzt. |
| 10 | Unverändert: die Vorbehalte beschreiben, was gelesen wurde. |
| 11 | Kommentare berichtigt. |
| 12 | Unverändert (Ausführlichkeit, keine Aussage zum Gesetz). |
| 13 | Annahme zur leeren Notenliste ergänzt; Diplomstufen unverändert. |
| 14 | Unverändert: Antwortform „Das ist offen“ ist zulässig. |
