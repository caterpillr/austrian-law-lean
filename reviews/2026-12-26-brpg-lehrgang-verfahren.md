# Review: BRPG Widerspruch, Lehrgänge, Gebühren, Kommission, Übergang

Gegenstand: `AustrianLawLean/BRPG/{Widerspruch,Lehrgang,Gebuehren,Kommission,Uebergang}.lean`,
`AustrianLawLean/Fragen/BerufsreifepruefungLehrgang.lean`, die Kopfänderungen in `BRPG/Pruefung.lean` und `BRPG/Zugang.lean`.

Vorgehen: Zuerst wurden die Fragen und Grenzfälle allein aus den Normtexten beantwortet (BRPG; frühere Fassungen der §§ 8,
8a, 10, 11; §§ 70, 71, 74 SchUG), danach wurde der Code gelesen. Nachgeprüft wurden die fünf tragenden Entscheidungen des
BVwG und im RIS zusätzlich § 6 (Stand 2013), § 7 und § 8 (Stand 2009) BRPG, § 71 SchUG (Stand 2014 und 2027). Die Befunde
sind aus den Definitionen abgelesen; Lean wurde nicht ausgeführt.

Klassen: 1 falsches Ergebnis oder falsche Aussage über das Recht; 2 wesentliche Lücke oder irreführend; 3 kleiner; 4 Prosa.

## Klasse 1

### 1.1 Alter Antritt: `offen`, obwohl beide Regelungen dasselbe ergeben
`BRPG.Uebergang.wiederholung`, `frage_alter_antritt`. Sobald `vorher` vor und `neu` ab dem 1. September 2015 liegt, ist das
Ergebnis `.offen`, ohne Blick auf Zahl der Fehlversuche und Wartezeit.

* `wiederholung false 1 ⟨2015, 6, 15⟩ ⟨2016, 1, 15⟩ = .offen`: Nach der alten Regel (drei Monate, zwei Wiederholungen) und
  nach der neuen (zwei Monate, drei Wiederholungen) ist die erste Wiederholung an diesem Tag zulässig. Richtig ist `.ja`.
* `wiederholung false 10 ⟨2015, 8, 31⟩ ⟨2016, 1, 1⟩ = .offen`: Nach beiden Regeln unzulässig.
* `wiederholung false 1 ⟨2015, 8, 31⟩ ⟨2015, 9, 1⟩ = .offen`: Nach beiden Regeln ist die Wartezeit nicht abgelaufen.

Offen ist nur, was zwischen den beiden Regelungen abweicht (dritte Wiederholung; Tag nach zwei, aber nicht nach drei
Monaten). Beide Regeln rechnen und nur bei Abweichung `offen` geben („feststehend schlägt offen“). Die Frage selbst
(„Gelten für mich die heutigen drei Wiederholungen?“) kann offen bleiben, braucht dann aber ein Beispiel mit drei
Fehlversuchen.

### 1.2 „Der 16. wäre zu spät“ bei einem Brief
`frage_widerspruch_zwei_wochen`: „Ist ein Brief, der am 15. März einlangt, noch rechtzeitig? … der 16. wäre zu spät.“ Nach
§ 74 Abs 5 SchUG zählen die Tage des Postlaufs nicht. Ein spätestens am 15. März an die Kommission aufgegebener Brief ist
auch dann rechtzeitig, wenn er am 16. März oder später einlangt. Das Modul sagt das in Annahme 2 und bei `Antrag.eingang`
selbst. Die Docstring von `rechtzeitig` („der am Tag `tag` bei der Kommission einlangt“) widerspricht dem ebenfalls.
Antwort und beide Docstrings auf den Aufgabetag umstellen.

## Klasse 2

### 2.1 Mündlich verkündet und schriftlich zugestellt ist kein offener Fall
`rechtzeitig`, Zweig `.beides`; Befund „Wortlautfrage ohne eigenen Rechtssatz“. § 71 Abs 3 SchUG: „im Falle der mündlichen
Verkündung der Entscheidung mit dieser, im Falle der schriftlichen Ausfertigung der Entscheidung **jedoch** mit der
Zustellung“. Der Wortlaut ordnet den Vorrang der Zustellung an. Beispiel: verkündet 1. März, Ausfertigung (§ 70 Abs 3)
zugestellt 8. März, Brief am 22. März: Modell `offen`, nach dem Text rechtzeitig.

Die Stütze W227 2221233-2 trägt nicht: Die postalische Übermittlung steht nur in der wiedergegebenen Begründung der
Bildungsdirektion, nicht in den Feststellungen; der Beschwerdeführer bestritt schriftliche Zustellungen. Ob es eine
Ausfertigung im Sinne des § 70 war, erörtert das Gericht nicht, und nach elf Monaten war der Widerspruch nach jeder Lesart
verspätet. „Obwohl die Entscheidungen auch postalisch übermittelt wurden“ sagt mehr, als feststeht. Offen mag bleiben, was
bei einer erst nach Fristablauf zugestellten, nicht rechtzeitig verlangten Ausfertigung gilt.

### 2.2 W227 2237340-1 falsch wiedergegeben
Befunde in `Widerspruch.lean` und `frage_widerspruch_ohne_belehrung`: „die Rechtzeitigkeit ist dort nicht erörtert“ bzw.
„ohne die Rechtzeitigkeit zu erörtern“. Im Verfahrensgang steht: „Am 15. September 2020 erhob die Beschwerdeführerin
**frist- und formgerecht** Widerspruch.“ Richtig ist: Das Gericht nennt ihn fristgerecht, ohne das zu begründen. Das Ergebnis
`offen` bleibt vertretbar.

### 2.3 Karfreitag fest verdrahtet
`Widerspruch.fristende` rechnet `Regel.art5.verschiebe argKalender false`: Der Karfreitag zählt, entschieden.
`karfreitag_und_heiligabend`, die Befunde und `.nein` am Tag danach behaupten das. Annahme 1 grenzt nur gegen § 33 Abs 2 AVG
ab und übergeht Art 5 EuFrÜb (gilt auch in Verwaltungssachen; Österreich hat den Karfreitag notifiziert). `Grundlagen.
Fristende` und andere Module führen genau das als `offen`, und AGENTS.md verlangt für Enden am Karfreitag ein `Ende` zwischen
zwei Tagen. Entweder so rechnen oder die Gegenlesart nennen und begründen. Am 24. Dezember besteht das Problem nicht.

### 2.4 Ansuchen: fehlender Nachweis immer nur `offen`
`Kommission.vollstaendig`. Die Wortlautfrage (§ 4 Abs 3 gegen Abs 2 Z 1) stellt sich nur, wenn die Ausbildung nach § 1
Abs 1 noch nicht abgeschlossen ist. Wer abgeschlossen hat und den Nachweis nicht beilegt, hat nach Abs 2 Z 1 klar ein
unvollständiges Ansuchen; das Modell sagt `offen`. Es fehlt die Eingabe „Ausbildung abgeschlossen“.

### 2.5 Ansuchen: `nein` bei entfallender oder anerkannter Teilprüfung
Ebenda: `fremdspracheForm = false` oder `angabenFachbereich = false` ergibt `.nein`, auch wenn diese Teilprüfung nach § 3
Abs 2 entfällt oder nach § 8b anerkannt wird. Dann gibt es weder eine Prüfungsform zu wählen noch Angaben zu machen. Der
Text regelt den Fall nicht ausdrücklich; ein sicheres `nein` ist nicht gedeckt. Eingabe ergänzen oder die Annahme nennen.

### 2.6 Anerkennung: Voraussetzung aus Abs 2 fehlt
`Lehrgang.anerkennung`. § 8 Abs 2 verlangt einen „einer gesetzlich geregelten höheren Schulart zuordenbaren“ Lehr- oder
Studienplan. Dafür gibt es weder ein Feld noch eine Annahme; `.anspruch` entsteht auch für einen nicht zuordenbaren Plan.
Die Kopfzitate lassen den Satzteil aus. (Abs 1a letzter Satz, verordnete Curricula, steht unter „Nicht modelliert“.)

## Klasse 3

* **3.1 Anspruch ohne Vortragende:** Eine Liste nur mit einem Prüfer ergibt `.anspruch` (`anerkennung_ausgaenge`,
  Sicherheitsakademie). Abs 1a verlangt „die Vortragenden sowie die Prüfer“; eine fehlende Rolle sollte `offen` geben oder
  als Annahme genannt sein.
* **3.2 Fünf Jahre:** `dauerZulaessig ⟨2026, 9, 1⟩ ⟨2031, 9, 1⟩ = true`, und `anerkennungWirkt` zählt den 1. September 2026
  mit. Das sind fünf Jahre und ein Tag, wenn die Anerkennung schon am ersten Tag wirkt. § 902 Abs 2 ABGB passt, wenn der Tag
  des Beginns ein fristauslösendes Ereignis ist. Die Lesart nennen oder den letzten Tag `offen` lassen.

## Klasse 4

* Modultabelle: `reife_vorsitz` ist `rfl`; `lehrgang_nur_vorsitz` und `lehrgang_nie_teurer_als_schule` entfalten nur
  `gebuehr`. Solche Sätze gehören nach AGENTS.md nicht als Schlüsselsätze dorthin.
* `Gebuehren.lean`, Befunde: „Die vom Bildungsdirektor bestellten Schriftführer nennt Abs 1 für § 8a nicht“. Solche
  Schriftführer sieht das Gesetz nicht vor. Gemeint ist: Für Kommissionen nach § 8a nennt Abs 1 keinen Schriftführer.
* `vorschlag_nie_bei_weniger_als_drei_monaten`: Der Name sagt „nie bei weniger als drei Monaten“, der Satz braucht zusätzlich
  das Ende nach dem verschobenen Tag (31. Mai 2027: Vorschlag am 1. März ist `offen`).
* `Widerspruch.lean`, W128 2250201-1: Die Bemerkung des Gerichts zur falschen Rechtsmittelbelehrung betraf vor allem die
  Form (E-Mail), nicht die zu kurze Frist. Auch die E-Mail an die Schule vom 10. November, noch innerhalb der Frist, blieb
  wirkungslos; das wäre das stärkere Beispiel.
* `Kommission.lean` verweist für den Rechtsweg zu W111 2311459-2 auf `BRPG.Widerspruch`; dort kommt die Entscheidung nicht
  vor.
* `Uebergang.lean`: „§ 11c, nur für § 3 Abs 1a“ gilt nach dem Wortlaut für Satz 1; Satz 2 (noch nicht Zugelassene) enthält
  die Einschränkung nicht.

## Ohne Befund

Zwei Wochen statt fünf Tage, Ausschluss von E-Mail, kein Widerspruch gegen die Abschlussprüfung eines Lehrgangs (W111
2294156-2), Daten zu § 10 (Berufung bis 2013), zweiter Weg nur für Vortragende samt Stichtagen (die Fassung des § 8 ab
September 2008 ohne Lehrämter bestätigt), die alte Regel des § 7 Abs 4 (drei Monate, zwei Wiederholungen), Terminfestlegung
durch den Vorsitzenden vor April 2017, Gebühr im Lehrgang nur in Höhe der Vorsitztaxe, die Grenzfälle zum Vorschlag des
Vorsitzes, Wahlrecht 2008 und 2011. Die künftige Fassung des § 71 SchUG (September 2027) ändert an den verwendeten Sätzen
nichts. Die Abfrage des VwGH zu § 10 BRPG ergab wiederholt 0 Rechtssätze.

Prüfblatt, als „keine Wirkung“ oder ohne Rechenregel geführt: § 2 und § 13 zutreffend; § 11a zutreffend (Verweisregel, wirkt
nur über die jeweils geltende Fassung der §§ 70, 71 SchUG); § 6 Abs 2 und 4 enthalten dagegen Rechtsfolgen (anderer
Prüfungsort nur bei Notwendigkeit wegen der Kandidatenzahl, Öffentlichkeit, Schriftführer). Sie stehen unter „Nicht
modelliert“; „keine Rechenregel“ ist als Begründung schwach.

## Erledigung

| Fund | Was getan |
|---|---|
| 1.1 | `wiederholung` rechnet über den 1. September 2015 hinweg alte und neue Regel; `offen` nur bei Abweichung. Frage und Beispiele angepasst. |
| 1.2 | Frage spricht vom Tag der Aufgabe zur Post; Docstring von `rechtzeitig` nennt Einlangen oder Postaufgabe. |
| 2.1 | Bei Verkündung und Zustellung zählt die Zustellung; `offen` nur, wenn die Zustellung erst nach Ablauf der Frist ab Verkündung liegt. |
| 2.2 | Kopf und Frage: Das Gericht nennt den Widerspruch ‚frist- und formgerecht‘, ohne Begründung. |
| 2.3 | `fristende` ist ein `Ende` über `Regel.art5.ende`: Karfreitag offen; Befund, Grenzfälle und Prüfblatt angepasst. |
| 2.4 | Neue Eingabe `ausbildungAbgeschlossen`: fehlender Nachweis nach Abschluss ist `nein`. |
| 2.5 | Neue Eingaben für entfallende oder anerkannte Teilprüfungen: fehlende Angabe dann `offen`. |
| 2.6 | Neues Feld `planZuordenbar` (§ 8 Abs 2). |
| 3.1 | Fehlt Vortragende oder Prüfer, ist die Eignung höchstens `offen`. |
| 3.2 | `dauerZulaessig` ist eine `Wertung`; der Jahrestag nach fünf Jahren ist `offen`. |
| 4 (triviale Sätze) | Aus den Modultabellen genommen, Docstrings als ausgewiesen gekennzeichnet. |
| 4 (Schriftführer) | Befund neu gefasst. |
| 4 (Satzname) | Umbenannt in `vorschlag_zu_spaet`. |
| 4 (W128) | Kopf und Praxissatz mit der E-Mail vom 10. November (Form). |
| 4 (Verweis W111) | Verweis auf `BRPG.Widerspruch` entfernt. |
| 4 (§ 11c) | Einschränkung auf Satz 1 bezogen. |
| Prüfblatt § 6 | Abs 2 und 4: ‚haben Rechtsfolgen, nicht modelliert‘. |
