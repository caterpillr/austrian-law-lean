# Welche Pflegegeldstufe steht mir zu?

[← Pflege und Vorsorge](pflege-diagramme.md)

Pflegegeld bekommt, wer voraussichtlich mindestens sechs Monate Betreuung und Hilfe braucht. Gemeint ist in den Bildern die pflegebedürftige Person, auch wenn Sie für sie fragen. Grundlage sind die §§ 4, 4a, 5, 9 und 25 des Bundespflegegeldgesetzes mit den Einstufungsverordnungen. Stand 30. Dezember 2026.

**Stellen Sie den Antrag früh.** Geld gibt es erst ab dem Monat nach dem Antrag, nicht rückwirkend.

## Bild 1: Welche Stufe ergibt sich aus den Stunden?

Zählen Sie Betreuung (Waschen, Anziehen, Essen, Toilette, Medikamente) und Hilfe (Einkaufen, Putzen, Wäsche, Heizen, Wege) im Monatsschnitt. Für manches gibt es feste Zeitwerte, die die Begutachtung einsetzt. Bei geistiger oder psychischer Behinderung zählen Anleiten und Beaufsichtigen beim Waschen, Essen und den anderen Verrichtungen wie Hilfe. Bloßes Aufpassen zählt sonst nicht, außer bei den Regeln zu Stufe 6.

<!-- SVG:pflegegeld-stufe|Entscheidungsbaum: Pflegegeldstufe nach den Stunden im Monat -->

## Bild 2: Mehr als 180 Stunden

<!-- SVG:pflegegeld-hoch|Entscheidungsbaum: Pflegegeldstufen 4 bis 7 bei mehr als 180 Stunden -->

## Bild 3: Kommt ein Zuschlag dazu?

Den Zuschlag zählen Sie zu den Stunden und gehen damit in Bild 1.

<!-- SVG:pflegegeld-zuschlag|Entscheidungsbaum: Erschwerniszuschlag bei Kindern und bei Demenz -->

## Bild 4: Gibt es eine Mindeststufe?

Wer überwiegend auf den Rollstuhl angewiesen ist (auch in der Wohnung, nicht nur draußen) oder schwer sehbehindert ist, hat eine Mindeststufe. Beim Rollstuhl zählen nur die im Bild genannten Ursachen, die Liste im Gesetz ist abschließend. Ergeben die Stunden mehr, gilt die höhere Stufe. Die Stufen werden nicht addiert.

<!-- SVG:pflegegeld-mindeststufe|Entscheidungsbaum: Mindeststufe bei Rollstuhl und Sehbehinderung -->

## Bild 5: Wo beantragen?

<!-- SVG:pflegegeld-antrag|Entscheidungsbaum: Pflegegeld beantragen -->

## Bild 6: Es wurde schon einmal entschieden

Dieses Bild gilt, wenn über das Pflegegeld schon ein Bescheid ergangen ist.

<!-- SVG:pflegegeld-bescheid|Entscheidungsbaum: Pflegegeldbescheid anfechten oder Erhöhung beantragen -->

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>).</p>

## Was Sie wissen sollten

* **Aufschreiben.** Notieren Sie vor der Begutachtung einige Tage und Nächte lang, was wie oft und wie lange nötig ist. Eine Angehörige oder ein Angehöriger darf dabei sein.
* **Kinder.** Bis zum 15. Geburtstag zählt nur, was über den Aufwand für gleich alte gesunde Kinder hinausgeht. Für Kinder gilt eine eigene Einstufungsverordnung. Ab dem 15. Geburtstag gelten die Regeln für Erwachsene, dann kann sich die Stufe ändern.
* **Blindheit.** Blind ist laut Gesetz, wer am besseren Auge mit Brille höchstens 0,02 Sehschärfe hat; bei Ausfällen im Gesichtsfeld auch mehr. Hochgradig sehbehindert ab höchstens 0,05, ebenfalls mit Ausnahmen. Das stellt die Augenärztin oder der Augenarzt fest. Bei Kindern unter drei Jahren zählt nur der tatsächliche Pflegebedarf.
* **Klage.** Gegen den Bescheid haben Sie drei Monate ab Zustellung. Einlegen können Sie beim Arbeits- und Sozialgericht (in Wien beim Arbeits- und Sozialgericht Wien, sonst beim Landesgericht). Fragen Sie sofort die Arbeiterkammer, den Behindertenverband oder den Pensionistenverband, ob sie Sie vertreten. Die Klagefrist läuft weiter. Mehr im Baum [Bescheid bekommen](bescheid-diagramm.md).
* **Befristet?** Vor Ablauf, spätestens binnen drei Monaten danach neu beantragen. Dann gilt es ab dem Folgemonat weiter, wenn die Voraussetzungen noch bestehen. Wer später kommt, verliert Monate.
* **Herabsetzung.** Wird das Pflegegeld gesenkt, wirkt das erst mit Ende des Monats nach der Zustellung. Auch dagegen ist die Klage möglich.
* **Melden.** Ändert sich etwas, das das Pflegegeld mindert, ruhen lässt oder wegfallen lässt, melden Sie es binnen vier Wochen. Sonst kann zurückverlangt werden, was zu viel gezahlt wurde.
* **Im Spital ruht das Pflegegeld** ab dem Tag nach der Aufnahme, wenn die Krankenkasse oder ein anderer Träger den Aufenthalt überwiegend zahlt. Melden Sie die Aufnahme. Auf Antrag wird weitergezahlt, wenn eine angestellte Pflegeperson oder eine 24-Stunden-Betreuung weiter Geld kostet (höchstens drei Monate, in Härtefällen länger), Beiträge zur Versicherung der Pflegeperson anfallen oder diese als Begleitperson mit im Spital ist. Ein Bescheid über das Ruhen muss binnen drei Monaten nach dessen Ende beantragt werden.
* **Heim.** Zahlt das Land oder die Sozialhilfe den Heimplatz, geht der größte Teil des Pflegegeldes dorthin. Ein kleiner Teil bleibt als Taschengeld.

## Nicht im Baum

Anrechnung anderer Leistungen, Landesrecht, Ruhen während einer Haft, das Verfahren vor den Behörden der Länder und die Regeln für Pflegegeld im Ausland.

## Was bewiesen ist

Die [Sätze zum Baum](AustrianLawLean/BPGG/DiagrammPflegegeld.lean) zeigen: Bei bekannten Stunden und Merkmalen liefert Bild 1 und 2 die Stufe, die das [Modell](AustrianLawLean/BPGG/Pflegegeld.lean) rechnet. Ohne Stunden führt es zum Antrag. Bild 3 und Bild 4 liefern für jedes Alter denselben Zuschlag und dieselbe Mindeststufe wie das [Modell zu den Zuschlägen](AustrianLawLean/BPGG/Einstufung.lean). Die Fristen in Bild 5 und 6 (drei Monate, ein Jahr, Folgemonat) und das Ruhen stehen in den Modellen. Ob die Stunden, die Merkmale und der Befund zutreffen, geben Sie ein. Nicht bewiesen ist, dass die Texte das Gesetz richtig wiedergeben.
