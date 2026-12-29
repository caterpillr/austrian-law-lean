# Angehörige pflegen: Welche Freistellung passt, und wer zahlt?

[← Pflege und Vorsorge](pflege-diagramme.md)

Wer Angehörige pflegt, kann vom Job freigestellt werden oder weniger arbeiten. Manches ist ein Anspruch, manches geht nur mit dem Arbeitgeber. Stand 29. Dezember 2026.

![Freistellung für pflegende Angehörige: welche Möglichkeit passt](dot/angehoerige-art.svg)

![Pflegekarenz und Pflegeteilzeit: für wen](dot/angehoerige-karenz.svg)

![Pflegekarenz und Pflegeteilzeit: Anspruch oder Vereinbarung](dot/angehoerige-betrieb.svg)

![Pflegekarenzgeld: rechtzeitig beantragen](dot/angehoerige-geld.svg)

<p class="hinweiszeile">Keine Rechtsauskunft (<a href="index.html#haftungsausschluss">Haftungsausschluss</a>). Fragen Sie vor dem Fernbleiben bei der Arbeiterkammer.</p>

## Familienhospiz und Kinder

- **Sterbebegleitung:** schriftlich verlangen, mit Beginn und Dauer. Sie können weniger oder zu anderen Zeiten arbeiten oder ganz freigestellt werden, ohne Entgelt. Ein gemeinsamer Haushalt ist nicht nötig.
- Nahe Angehörige sind: Ehe- und eingetragene Partner, Lebensgefährten, Eltern, Großeltern, Kinder, Enkel, Wahl- und Pflegekinder, Kinder des Partners, Geschwister, Schwiegereltern, Schwiegerkinder, Wahl- und Pflegeeltern.
- Beginn frühestens fünf Arbeitstage nach Ihrem Schreiben, bei Verlängerung zehn. Der Arbeitgeber kann in dieser Zeit beim Arbeits- und Sozialgericht klagen. Ohne Klage gilt Ihr Verlangen. Bis zum Urteil dürfen Sie freibleiben, außer das Gericht verbietet es vorläufig.
- **Kündigungsschutz:** Ab Ihrer Mitteilung bis vier Wochen nach dem Ende ist eine Kündigung ohne vorherige Zustimmung des Gerichts unwirksam. Das gilt auch für die Kinder-Rehabilitation.
- Fällt der Grund weg, sagen Sie das sofort.
- **Kinder-Rehabilitation:** Die Bewilligung legen Sie spätestens eine Woche, nachdem Sie sie bekommen haben, mit Beginn und Dauer vor. Beide Eltern gleichzeitig nur, wenn es für die Therapie nötig ist, dann zusammen höchstens vier Wochen. Für denselben Anlass gibt es dann keine Pflegefreistellung.

## Pflegekarenz und Pflegeteilzeit

- Die Teilzeit muss mindestens zehn Stunden pro Woche bleiben.
- Den Anspruch auf zwei Wochen nennen Sie dem Arbeitgeber, sobald Sie den Beginn wissen. Verlangt er es, bescheinigen Sie binnen einer Woche den Pflegebedarf und die Verwandtschaft.
- Je pflegebedürftige Person ist die Karenz nur einmal möglich. Steigt die Pflegegeldstufe, geht es noch einmal.
- Sie können früher zurück, wenn die Person ins Heim kommt, andere die Pflege dauerhaft übernehmen oder sie stirbt. Frühestens zwei Wochen nach Ihrer Meldung.
- Kündigt der Arbeitgeber wegen der Karenz, können Sie anfechten. Verlangen Sie die schriftliche Begründung binnen **fünf Kalendertagen**. Gehen Sie sofort zur Arbeiterkammer: Anfechtungsfristen sind kurz.

## Geld

- Pflegekarenzgeld gibt es vom Sozialministeriumservice. Höhe: wie der Grundbetrag des Arbeitslosengelds, mindestens die Geringfügigkeitsgrenze, plus Kinderzuschläge.
- Beim Antrag erklären Sie, dass Sie die Pflege überwiegend selbst leisten.
- Antrag binnen zwei Monaten ab Beginn. Später, aber vor dem Ende: nur ab dem Antragstag. Nach dem Ende wird er zurückgewiesen. Wer nur den Anspruch von zwei bis vier Wochen nutzt, muss vor dem Ende beantragen.
- Über die Mitteilung können Sie binnen **vier Wochen** ab Zustellung einen Bescheid verlangen.
- Wer Angehörige mit Stufe 4 oder höher zu Hause pflegt und dafür selbst pensionsversichert ist, bekommt unter Umständen den Angehörigenbonus.

## Nicht im Baum

Öffentlicher Dienst, Landwirtschaft, freie Dienstverträge, Arbeitslose (sie melden sich beim AMS ab), Kollektivverträge, genaue Höhe des Geldes. Für kranke Kinder und die kurze Pflege gilt auch die Pflegefreistellung nach dem Urlaubsgesetz: bezahlt, in der Regel eine Woche pro Arbeitsjahr.

## Was bewiesen ist

- Bild 1 nennt die Rehabilitation für ein Kind genau dann, wenn das Modell sie bejaht (`pflege_art_wie_modell`). Die Höchstdauern stehen in den Modellen (`pflege_dauern_wie_modell`).
- Bild 2 schickt genau dann weiter, wenn Personenkreis und Pflegegeld passen (`pflege_person_wie_modell`). Bild 3 nennt Anspruch und Vereinbarung genau dann, wenn die Modelle sie bejahen (`pflege_karenz_wie_modell`).
- Bild 4 nennt den Ausgang des Antrags wie das Modell (`pflege_geld_wie_modell`), an Beispieldaten im Jahr 2026.
- Ob eine Person „schwerst krank“ ist, ob sie gepflegt werden muss und was das Gericht abwägt, entscheiden die Bilder nicht.

Modelle: [Entscheidungsbaum](AustrianLawLean/AVRAG/DiagrammAngehoerigePflege.lean), [§§ 14a, 14b, 14e](AustrianLawLean/AVRAG/Familienhospiz14a.lean), [§§ 14c, 14d](AustrianLawLean/AVRAG/Pflegekarenz14c.lean), [Pflegekarenzgeld](AustrianLawLean/BPGG/Pflegekarenzgeld.lean).
