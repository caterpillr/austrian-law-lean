# Review: Gemeinde-Vertragsbedienstete Salzburg und Steiermark, Krankheit, Urlaub, Ende (Zweitlesung, 25. 12. 2026)

Keine Rechtsauskunft. Semantische Prüfung nach `.agents/skills/semantische-pruefung`.

Gegenstand: `SbgGVBG/{Entgeltfortzahlung,Urlaub,Ende}.lean`, `StmkGVBG/{Entgeltfortzahlung,Urlaub,Ende}.lean`,
`GemVBG/Endtermin.lean`, `Fragen/GemeindeBediensteteBezug.lean`, auch die nach den beiden früheren Reviews geänderten Stellen.
Antworten und Randtage wurden zuerst aus dem Gesetzestext bestimmt. Nichts gebaut; Ergebnisse am Code nachgerechnet.

Ergebnis: Klasse 1 keine. Klasse 2: vier. Klasse 3: vier. Klasse 4: vier. Vor dem Einreichen sollten die Funde 2.1 bis 2.4
und 3.1 behoben sein.

## Klasse 2 (Widerspruch zum Text)

### 2.1 § 38 Abs 3 GVBG: Die Übernahme schlägt die Abweichung des Abs 3

`StmkGVBG/Ende.lean`, `abfertigungDemGrunde` (Zeilen 163 bis 168), `stmk_abfertigung_uebernahme` (Zeile 272), Befund
„Übernahme schließt aus“ (ab Zeile 91).

Wortlaut: Die Übernahme steht in Abs 2 Z 7. Abs 3 beginnt: „Abweichend vom Abs. 2 gebührt einer/einem Vertragsbediensteten
eine Abfertigung, wenn sie/er das Dienstverhältnis kündigt …“. Abs 3 weicht damit vom ganzen Abs 2 ab, auch von Z 7.

Modell: `.kuendigungDienstnehmer` mit `sonder = .ja` und `uebernahme = true` ergibt `some .nein`; der Satz behauptet das für jede
Beendigungsart außer Tod. Die Regel entstand bei der Behebung des früheren Funds 1.

Vorschlag: Bei Eigenkündigung mit Übernahme `sonder` durchreichen oder, wenn die Gegenlesart vertreten werden soll (eine
Übernahme ist keine Abfertigungskündigung), `.offen` ausgeben. Satz und Befund einschränken.

### 2.2 Die 36-Werktage-Regel steht in § 130 Abs 9, nicht in § 129 Abs 9

`SbgGVBG/Urlaub.lean`, Kopf (Zeilen 36 und 52), Modultabelle (83), Doc-Kommentare (98, 112, 183).

Der Text entscheidet: § 129 Abs 9 (LSB40017982) betrifft das Gesetz LGBl Nr 47/2009 (unter anderem §§ 38 Abs 7, 79, 120a) und
enthält den Satz nicht. Der Satz „Auf Vertragsbedienstete, deren Dienstverhältnis zur Gemeinde vor diesem Zeitpunkt begonnen hat,
bleibt § 38 Abs 2 in der bisher geltenden Fassung weiterhin mit der Maßgabe anwendbar …“ ist der Schluss von **§ 130 Abs 9**
(LSB40031494, Novelle LGBl Nr 117/2015). Das frühere Review hatte recht. Die Angabe in seiner Erledigung zu 1.1
(`reviews/2026-12-25-gemvbg-bezug-salzburg.md`, „der Text steht in LSB40017982 = § 129“) ist falsch.

Die Rechnung selbst stimmt. Vorschlag: überall § 130 Abs 9 (LSB40031494) zitieren, `stand/` um § 130 ergänzen, die Zeile in der
Erledigung berichtigen. § 129 Abs 5 (32 Werktage) ist richtig zugeordnet.

### 2.3 § 24 Abs 9 GVBG: „kann gekündigt werden“ wird zum Ende von selbst

`StmkGVBG/Entgeltfortzahlung.lean`, `EndeAbs9` und `endeAbs9` (ab Zeile 213), Beispiel ab Zeile 334.

Wortlaut: „so kann das Dienstverhältnis mit Ablauf dieser Frist durch den Dienstgeber gekündigt werden“.

`endeAbs9` hat keine Eingabe dafür, ob die Gemeinde kündigt, und gibt bei rechtzeitiger Verständigung `.mitAblauf`. Der
Doc-Kommentar der Funktion nennt die Bedingung nicht. Der Kommentar am Typ tut es („wenn die Gemeinde nach dieser Bestimmung
kündigt“), der Kommentar am Beispiel sagt aber: „rechtzeitig endet das Dienstverhältnis mit dem Jahresablauf“. Ohne Kündigung
endet es nicht.

Vorschlag: Eingabe `gekuendigt : Bool` (rechtzeitige Verständigung ohne Kündigung ergibt `.keines`) oder den Ausgang
`kuendbarMitAblauf` nennen; Kommentare berichtigen.

### 2.4 Frage „auch wenn das Dienstverhältnis erst 2005 begonnen hat?“: Das „Nein“ geht zu weit

`Fragen/GemeindeBediensteteBezug.lean`, `frage_sbg_abfertigung_ab_2003`; `SbgGVBG/Ende.lean`, `abfertigungsRegime` (Zeile 116,
„gibt es nur …“), `sbg_abfertigung_beginn_ab_2003` (Zeile 215) und Befund „Abfertigung nur für Altverträge“.

Wortlaut § 120 Abs 1a: Abs 1 gilt auch, wenn das **Ausbildungsverhältnis** zur Gemeinde vor dem 1. Jänner 2003 begonnen und ab
dann geendet hat, „sofern unmittelbar anschließend … ein Dienstverhältnis zur Gemeinde begründet wurde. § 120a findet keine
Anwendung.“ (ebenso § 120a Abs 2).

Wer als Lehrling 2002 begonnen hat und dessen Dienstverhältnis 2005 anschließt, hat die Abfertigung nach § 120. Die Antwort sagt
Nein. Der Kopf nennt Abs 1a als nicht modelliert, die Antwort nicht.

Vorschlag: Eingabe `ausbildungVor2003Anschluss` oder die Ausnahme in Antwort, Doc-Kommentar und Befund nennen.

## Klasse 3 (fehlende Voraussetzung oder Ausnahme)

### 3.1 Kündigung ohne den Hinweis auf Wirksamkeit und besonderen Kündigungsschutz

`SbgGVBG/Ende.lean` (`Beendigung.kuendigungGemeinde`, `endtermin` Zeile 173), `StmkGVBG/Ende.lean` (`endtermin` Zeile 244),
`StmkGVBG/Entgeltfortzahlung.lean` (`endeAbs9`), jeweils auch „Nicht modelliert“.

`endtermin` gibt den „letzten Tag des Dienstverhältnisses bei einer Kündigung“ ohne Vorbehalt. Weder Module noch Fragen nennen,
dass die Kündigung wirksam sein muss: Schriftform und Grund (§ 116 Gem-VBG mit § 114 Abs 3; § 35 mit § 33 Abs 3 GVBG), Mutter- und
Elternschutz (§ 122 Gem-VBG; § 35 Abs 3 GVBG), Arbeitsplatz-Sicherungsgesetz (§ 123 Gem-VBG ordnet es ausdrücklich an),
Behinderteneinstellungsgesetz und Personalvertretung. § 24 Abs 7 und § 113 Abs 8 sind nur als Bezugsregeln genannt.

Vorschlag: Im Doc-Kommentar der drei Funktionen „setzt eine wirksame Kündigung voraus; besonderer Kündigungsschutz wird nicht
geprüft“ und die Gesetze unter „Nicht modelliert“.

### 3.2 Sterbekostenbeitrag Steiermark ohne die Anspruchsberechtigten

`StmkGVBG/Ende.lean`, `sterbekostenbeitragHalbe` (Zeile 195).

§ 38 Abs 6: Der Beitrag „gebührt nur den gesetzlichen Erben, zu deren Erhaltung der Erblasser gesetzlich verpflichtet war“; sonst
kann er anderen gewährt werden. Die Funktion gibt immer eine Höhe („hier nicht geprüft“). Für den wortgleichen § 120 Abs 12
Gem-VBG wurde das nach dem früheren Fund 2.4 behoben (`unterhaltsErbe`, sonst `none`). Vorschlag: ebenso.

### 3.3 Frage zur Abfertigung nach der Geburt ohne § 120 Abs 4

`Fragen/GemeindeBediensteteBezug.lean`, `frage_sbg_abfertigung_nach_geburt`. Das „Ja“ gilt nur, wenn die Abfertigung für dasselbe
Kind noch nicht in Anspruch genommen wurde, kein Anspruch des anderen Elternteils vorgeht und beim Ausscheiden kein weiteres
Dienstverhältnis zu einer inländischen Gebietskörperschaft besteht (§ 120 Abs 4). Die Antwort nennt nichts davon und spricht
statt dessen von der Eingabe `sonder`. Vorschlag: „Ja, wenn …“, Code-Bezeichner aus der Antwort nehmen.

### 3.4 Steiermark: kein Fall für das Ende nach § 24 Abs 9

`StmkGVBG/Ende.lean`, `Beendigung` (Zeile 120). Bei verspäteter Verständigung „endet das Dienstverhältnis“ von selbst. Das ist
weder Kündigung noch Zeitablauf eines befristeten Verhältnisses; § 38 Abs 2 schließt die Abfertigung nicht aus. Wer
`.zeitablauf` wählt, erhält `.nein`. Salzburg hat dafür `.verhinderung`. Vorschlag: denselben Konstruktor ergänzen.

## Klasse 4 (kleiner)

* `ersatzJahr` (`StmkGVBG/Ende.lean`, Zeile 217) nimmt `diensttage > jahrestage` an und liefert dann einen Anteil über dem
  Jahresausmaß; `SbgGVBG.Urlaub.anteil` begrenzt.
* `zeitraum` (`SbgGVBG/Entgeltfortzahlung.lean`, Zeile 114): Bei genau fünf Jahren ist 91 fest verdrahtet, obwohl „bis zu fünf
  Jahren“ für 42 spricht. Die Lesart steht im Kopf; ein Satz, der den Unterschied zeigt, und die Nennung im Doc-Kommentar fehlen.
* `StmkGVBG/Entgeltfortzahlung.lean`, Lesart zu Abs 9: nennt nur den Montag, die Funktion gibt auch am Sonntag `offen`.
* Die Köpfe der drei steirischen Module nennen den Ausschluss der Städte mit eigenem Statut (§ 1 Abs 1 GVBG) nicht; in den Fragen
  steht „steirische Gemeinde“ ohne diesen Vorbehalt.

## Ohne Fund

Die Antworten zu Krankheit (steirisch nach sieben Jahren, Salzburg am zehnten Tag, späte Verständigung), Urlaub mit 43, Verfall in
beiden Ländern und Austritt stimmen mit der eigenen Bestimmung aus dem Text. Ebenso die Randtage: 14. Tag, Abstand 182/183,
Verständigung am 270./271. Tag, Wiederantritt 10. 1. und 10./11. 7., Geburtstag 30. 6./1. 7./2. 7., Dienstalter 30. 9./1. 10.,
Karenzende 31. 10. 2027, sechs Monate und zwei Jahre am Wochenende. Die übrigen Behebungen aus den früheren Reviews
(Verfall vor dem 16. 7. 2026, einmaliges Aufrunden, Amtsverlust, Verlängerung nur bei Krankheit, Sonntag bei Rückwärtsfristen)
sind richtig.

## Nachgelesene Abschnitte ‚ohne Wirkung‘

* §§ 129 bis 131 Gem-VBG: wirken (Fund 2.2); § 130 Abs 31 und 32 passen zum Kopf von `Ende.lean`.
* §§ 122 und 123 Gem-VBG: wirken auf die Kündigung (Fund 3.1).
* §§ 41 bis 43 und die Artikel II GVBG: ohne Wirkung auf die modellierten Fassungen; § 43 Abs 17 bestätigt den 14. Oktober 2020.

## Rechtsprechung

Wiederholt: Rechtssätze Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz AND Abfertigung‘: 0 Treffer, wie angegeben.

## Erledigung

Alle Funde wurden gegen den Text geprüft und treffen zu.

| Fund | Erledigung |
|---|---|
| 2.1 | Bei Eigenkündigung entscheidet `sonder` auch bei Übernahme (Abs 3 „Abweichend vom Abs. 2“); Satz, Doc-Kommentar, Befund und Beispiele eingeschränkt. |
| 2.2 | Überall § 130 Abs 9 (LSB40031494); § 130 in `stand/` ergänzt; Zeile im früheren Review berichtigt. |
| 2.3 | `endeAbs9` nimmt `gekuendigt`; rechtzeitige Verständigung ohne Kündigung ergibt `keines`. |
| 2.4 | Eingabe `ausbildungAnschluss` (§ 120 Abs 1a); Frage, Befund und Kopf nachgezogen. |
| 3.1 | Doc-Kommentare von `endtermin` und `endeAbs9` setzen eine wirksame Kündigung voraus; Wirksamkeit und besonderer Kündigungsschutz unter „Nicht modelliert“. |
| 3.2 | `sterbekostenbeitragHalbe` (Steiermark) nimmt `unterhaltsErbe`, sonst `none`. |
| 3.3 | Antwort „Ja, wenn …“ mit den Bedingungen des § 120 Abs 4, ohne Code-Bezeichner. |
| 3.4 | Konstruktor `verhinderung` in der Steiermark: kein Ausschluss nach § 38 Abs 2. |
| 4 | `ersatzJahr` begrenzt die Diensttage auf die Jahreslänge; Lesart bei genau fünf Jahren im Doc-Kommentar mit Beispiel; Sonntag in der Lesart zu Abs 9; Ausschluss der Statutarstädte in Köpfen und Fragen. |
