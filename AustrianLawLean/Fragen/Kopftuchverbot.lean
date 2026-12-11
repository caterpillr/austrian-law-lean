import AustrianLawLean.BVG.Individualantrag
import AustrianLawLean.BVG.SchuleNeutralitaet
import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.SchUG.Kopftuchverbot

/-!
# Fragen: Kopftuchverbot an Schulen (§ 43a und § 80b SchUG, Art 140 B-VG)

Beispielfragen an die Module von AP 196 (Lauf B): `SchUG/Kopftuchverbot.lean`, `BVG/Individualantrag.lean`, `BVG/SchuleNeutralitaet.lean` und, für den Arbeitsplatz, `GlBG/Tatbestaende.lean` (AP 192).
Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen. **Das Modell sagt nie, ob § 43a SchUG verfassungsmäßig ist**, und hält keine Meinung zum Kopftuch oder zu einer Religion:
Es rechnet, was der Wortlaut des Gesetzes und die Rechtssätze des VfGH an Voraussetzungen nennen. Die Alter und Tage in den Beispielen sind Annahmen der Frage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kopftuchverbot

/-! ## Gilt das Kopftuchverbot an der Schule schon, und für wen? -/

/-- **Frage:** Gilt das Kopftuchverbot an Schulen schon, und für wen?
    **Antwort:** Ja, nach dem Wortlaut (die Verfassungsmäßigkeit ist offen): § 43a SchUG ist seit 1. 9. 2026 in Kraft (§ 82 Abs 29 Z 1) und „ab Beginn des Schuljahres 2026/27 anzuwenden“; das Schuljahr beginnt im Osten
    (Burgenland, Niederösterreich, Wien) am Montag, 7. 9. 2026, sonst am Montag, 14. 9. 2026. Es gilt für Schülerinnen „bis zur Vollendung des 14. Lebensjahrs“, für ein Kopftuch, „welches das Haupt nach islamischen Traditionen verhüllt“, in der
    Schule, nicht im dislozierten Unterricht und nicht bei Veranstaltungen außerhalb der Schule (Abs 1 Satz 2). Der 14. Geburtstag selbst bleibt **offen** (Lesart des „Vollendung“, keine Rechtsprechung zu § 43a). Zwischen 1. 9. und Schulbeginn gilt die
    Regelung nach dem Wortlaut noch nicht. Ob etwas ein Kopftuch im Sinn des Gesetzes ist, ist eine Wertung (im Beispiel angenommen). Im Beispiel: Wien, Schülerin geboren am 15. 11. 2014.
    Grenzen: Schulbeginn am 7. 9. 2026 (davor noch nicht anzuwenden), 14. Geburtstag am 15. 11. 2028 (Tag davor ja, Geburtstag offen, Tag danach nein). -/
theorem frage_gilt_das_verbot :
    SchUG.Kopftuchverbot.pruefe SchUG.Kopftuchverbot.beispiel = .untersagt ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with tag := ⟨2026, 9, 4⟩ } = .nichtErfasst .nochNichtAnzuwenden ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with tag := ⟨2026, 9, 7⟩ } = .untersagt ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with tag := ⟨2028, 11, 14⟩ } = .untersagt ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with tag := ⟨2028, 11, 15⟩ } = .offen .alter ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with tag := ⟨2028, 11, 16⟩ } = .nichtErfasst .altersgrenzeErreicht ∧
    SchUG.Kopftuchverbot.pruefe { SchUG.Kopftuchverbot.beispiel with ort := .dislozierterUnterricht } = .nichtErfasst .ortNichtErfasst := by
  decide

/-! ## Darf die Schule das Kopftuch verbieten? -/

/-- **Frage:** Darf die Schule das Kopftuch verbieten?
    **Antwort:** Offen: Nach dem **Wortlaut** untersagt § 43a Abs 1 SchUG es Schülerinnen bis zur Vollendung des 14. Lebensjahrs, ein solches Kopftuch in der Schule zu tragen; ob die Regelung **verfassungsmäßig** ist, entscheidet das Modell nicht
    (`verfassung_immer_offen`). Der VfGH hob 2020 einen früheren § 43a (Verbot bis zum Ende des Schuljahres, in dem das 10. Lebensjahr vollendet wird) auf (G4/2020); das war eine andere Regelung (Alter, Wortlaut, Ziel). Zur geltenden Fassung gibt es nur die Zurückweisung
    von Individualanträgen mangels aktueller Betroffenheit (G76/2026 ua, 25. 6. 2026), keine Entscheidung zur Sache. Der Neutralitätsmaßstab aus G4/2020 liegt als Rechtssatz-Schablone vor (`BVG/SchuleNeutralitaet.lean`): Ob die neue Regelung eine Überzeugung
    „selektiv herausgreift“, ist nicht entschieden; das Ergebnis ist `offen`. Ob eine Schule das Tragen **auf anderer Grundlage** (Hausordnung) verbieten darf, ist nicht modelliert. -/
theorem frage_darf_die_schule_verbieten :
    (SchUG.Kopftuchverbot.beurteile SchUG.Kopftuchverbot.beispiel).wortlaut = .untersagt ∧
    (SchUG.Kopftuchverbot.beurteile SchUG.Kopftuchverbot.beispiel).verfassung = .offen ∧
    BVG.SchuleNeutralitaet.pruefe {} = .offen ∧
    BVG.SchuleNeutralitaet.pruefe { selektiv := .ja, gerechtfertigt := .nein } = .nichtVereinbar := by
  decide

/-! ## Wird das Mädchen bestraft? -/

/-- **Frage:** Wird das Mädchen bestraft, wenn es trotz des Verbots ein Kopftuch trägt?
    **Antwort:** Nein, nicht nach § 80b SchUG: Die Strafbestimmung nennt nur Erziehungsberechtigte („wer als Erziehungsberechtigter“); die Schülerin ist nach dem Wortlaut keine Täterin (das Modell hat dafür keine eigene Funktion; es rechnet nur die Tatbestände der Erziehungsberechtigten). Es folgen aber Gespräche und Verständigungen (Abs 2 bis 4: Schulleitung, Schulbehörde, zuletzt auch der Kinder- und Jugendhilfeträger). Andere Maßnahmen des SchUG gegen die Schülerin (etwa Erziehungsmittel nach § 47) und die Hausordnung sind nicht modelliert; „Nein“ gilt nur für die Strafe nach § 80b.
    Die **Erziehungsberechtigten** begehen eine Verwaltungsübertretung (Geldstrafe von 150 € bis 800 €, Ersatzfreiheitsstrafe bis zu zwei Wochen), wenn sie ein anberaumtes Gespräch ungerechtfertigt nicht wahrnehmen (Z 3) oder die Schülerin nach dem anberaumten Gespräch erneut an einem Schultag
    (Z 4 lit a) oder, nach diesem Verstoß, an mehr als fünf Schultagen (lit b) das Verbot nicht befolgt. Ob die Nichtteilnahme gerechtfertigt war, ist eine Wertung (im Beispiel `offen`). Das Verwaltungsstrafverfahren ist nicht modelliert.
    Grenzen: fünf Schultage nach lit a noch nicht lit b, sechs schon; 149,99 € unter, 150 € und 800 € im Rahmen, 800,01 € darüber. -/
theorem frage_wird_das_maedchen_bestraft :
    SchUG.Kopftuchverbot.folge .erstmalig = .gespraechSchulleitung ∧
    SchUG.Kopftuchverbot.folge .weiterNachGespraechSchulbehoerde = .mitteilungSchulbehoerdeUndJugendhilfe ∧
    SchUG.Kopftuchverbot.uebertretung { gespraechAnberaumt := true, erneutAnEinemSchultag := true } = .ja ∧
    SchUG.Kopftuchverbot.uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true } = .offen ∧
    SchUG.Kopftuchverbot.uebertretung { gespraechAnberaumt := false, erneutAnEinemSchultag := true } = .nein ∧
    SchUG.Kopftuchverbot.z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 5 } = false ∧
    SchUG.Kopftuchverbot.z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 6 } = true ∧
    SchUG.Kopftuchverbot.imStrafrahmen 14999 = false ∧ SchUG.Kopftuchverbot.imStrafrahmen 15000 = true ∧
    SchUG.Kopftuchverbot.imStrafrahmen 80000 = true ∧ SchUG.Kopftuchverbot.imStrafrahmen 80001 = false := by
  decide

/-! ## Darf der Arbeitgeber ein Kopftuch verbieten? -/

/-- **Frage:** Darf der Arbeitgeber ein Kopftuch verbieten?
    **Antwort:** Offen: Das Schulverbot hat damit nichts zu tun (§ 43a SchUG gilt für Schülerinnen). Für das Arbeitsverhältnis gilt das Gleichbehandlungsgesetz: Nach der Rechtsprechung des OGH ist die Benachteiligung wegen des Tragens
    religiöser Kleidungsstücke eine **unmittelbare** Diskriminierung wegen der Religion (RS0131190, 9 ObA 117/15v); sie ist verboten, wenn keine Ausnahme greift. Die Ausnahme des § 20 Abs 1 GlBG (wesentliche und entscheidende berufliche Voraussetzung) ist eine Wertung; aus „unbestimmten Erwartungen von Klienten“ ist nichts zu gewinnen (RS0131196). Ob sie bei einem bestimmten Kopftuchverbot greift, entscheidet das Modell nicht (siehe `GlBG/Tatbestaende.lean`, AP 192): ohne Entscheidung `offen`, mit verneinter Voraussetzung verboten. -/
theorem frage_arbeitgeber :
    let sv (a : GlBG.Tatbestaende.Ausnahme) : GlBG.Tatbestaende.Sachverhalt :=
      { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
        wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := a }
    GlBG.Tatbestaende.pruefe (sv (.berufsanforderung .offen .ja .ja)) = .offen .rechtfertigung ∧
    GlBG.Tatbestaende.pruefe (sv (.berufsanforderung .nein .ja .ja)) = .verboten .unmittelbar := by
  decide

/-! ## Kann ich das Verbot vor dem Verfassungsgerichtshof bekämpfen? -/

/-- **Frage:** Kann ich das Kopftuchverbot vor dem Verfassungsgerichtshof bekämpfen?
    **Antwort:** Offen: Ein Individualantrag nach Art 140 Abs 1 Z 1 lit c B-VG setzt voraus, dass das Gesetz für den Antragsteller wirksam geworden ist und er aktuell betroffen ist; eine Regelung, die „noch nicht in Kraft steht“, kann „nicht bekämpft werden“, außer bei erheblichen Vorwirkungen
    (VfGH G76/2026 ua, 25. 6. 2026: Anträge gegen § 43a vor dem Inkrafttreten zurückgewiesen; veränderte Wahrnehmung, Sorge und die bloße Möglichkeit einer Verwaltungsstrafe begründeten keine Vorwirkung). **Nach dem Inkrafttreten** hat die Frage keinen feststehenden Ausgang: Ob ein anderer zumutbarer Weg
    besteht (etwa die Beschwerde gegen ein Straferkenntnis nach Art 144 B-VG, `BVG/Beschwerde.lean`), ist eine Wertung; in G4/2020 nahm der VfGH zur früheren Fassung „kein anderer zumutbarer Weg“ an (Analogie, nicht übertragen). Auch ein zulässiger Antrag sagt nichts über die Begründetheit.
    Beispiel: Vor dem Inkrafttreten ist der Antrag mit den Vorbringen von G76/2026 unzulässig; nach dem Inkrafttreten mit der Analogie zu G4/2020 zulässig, ohne sie (zumutbarer Weg offen) offen. -/
theorem frage_individualantrag :
    BVG.Individualantrag.pruefe BVG.Individualantrag.beispielVorInkrafttreten = .unzulaessig .wirksam ∧
    BVG.Individualantrag.pruefe BVG.Individualantrag.beispielNachInkrafttreten = .zulaessig ∧
    BVG.Individualantrag.pruefe { BVG.Individualantrag.beispielNachInkrafttreten with keinAndererWeg := .offen } = .offen .keinAndererWeg := by
  decide

end AustrianLawLean.Fragen.Kopftuchverbot
