import AustrianLawLean.BVG.Gleichheit
import AustrianLawLean.BVG.Gleichstellung
import AustrianLawLean.BVG.Altersgrenzen
import AustrianLawLean.EMRK.Wahlen
import AustrianLawLean.StGG.Aemter

/-!
# Fragen: Gleichheit, Diskriminierungsverbote, Wahlen und öffentliche Ämter

Beispielfragen an die Module von AP 191 (Lauf 2): `BVG/Gleichheit.lean`, `BVG/Gleichstellung.lean`, `BVG/Altersgrenzen.lean`, `EMRK/Wahlen.lean`, `StGG/Aemter.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gleichheit

/-! ## Gleichstellung und Pension -/

/-- **Frage:** Darf das Gesetz für Frauen eine niedrigere Pensionsaltersgrenze vorsehen als für Männer? Ich bin eine Frau, Jahrgang 1966 (März): Mit welchem Alter komme ich in die Regelpension?
    **Antwort:** Ja, solange das Bundesverfassungsgesetz BGBl 832/1992 gilt: Gesetzliche Regelungen mit unterschiedlichen Altersgrenzen von Männern und Frauen in der gesetzlichen Sozialversicherung sind „zulässig“ (§ 1), die Frauen-Grenze steigt ab 1. 1. 2024 jedes Jahr um sechs Monate (§ 3). Für Jahrgang 1966/März ergibt das 750 Monate (62 Jahre 6 Monate), für Männer bleiben es 65 Jahre. Das BVG tritt mit Ablauf des 31. 12. 2033 außer Kraft; ab 1. 1. 2034 trägt es die Ausnahme nicht mehr, was nichts darüber sagt, wie dann ein Unterschied zu bewerten wäre (bei 780 Monaten für beide gibt es keinen mehr). -/
theorem frage_pension_frauen :
    BVG.Altersgrenzen.pruefe ⟨2026, 12, 10⟩ .ja = .gedeckt ∧
    APG.Pension.regelalter .weiblich ⟨1966, 3⟩ = 750 ∧ APG.Pension.regelalter .maennlich ⟨1966, 3⟩ = 780 ∧
    BVG.Altersgrenzen.pruefe ⟨2034, 1, 1⟩ .ja = .ausserKraft := by
  decide

/-- **Frage:** Darf eine Förderung nur Frauen zugutekommen?
    **Antwort:** Offen, es hängt an der Begründung: Art 7 Abs 2 B-VG erklärt Maßnahmen zur Förderung der faktischen Gleichstellung für „zulässig“, der VfGH nennt aber nach B803/2013 Maßnahmen, die eine nachgewiesene strukturelle Ungleichheit tatsächlich ausgleichen sollen: sie „können“ gerechtfertigt sein. Das Modell sagt dann nur `rechtfertigungMoeglich` (nicht „zulässig“); ist der Nachweis nicht erbracht, trägt Abs 2 die Differenzierung im Modell nicht (Lesart: der Rechtssatz sagt nicht ausdrücklich, dass es ohne Nachweis keinen Rechtfertigungsgrund gibt), ist er offen, bleibt das Ergebnis offen. -/
theorem frage_foerderung_frauen :
    BVG.Gleichstellung.abs2_pruefe true .ja .ja = .rechtfertigungMoeglich ∧
    BVG.Gleichstellung.abs2_pruefe true .ja .offen = .offen ∧
    BVG.Gleichstellung.abs2_pruefe true .ja .nein = .tragtNicht := by
  decide

/-! ## Wahlen -/

/-- **Frage:** Mir wurde das Wahlrecht als Nebenstrafe entzogen (Ausschluss nach § 22 NRWO, gerichtliche Einzelfallentscheidung). Verletzt das Art 3 des 1. Zusatzprotokolls zur EMRK, und gilt der Artikel für die Wahl des Bundespräsidenten?
    **Antwort:** Offen für den Nationalrat, Nein für den Bundespräsidenten: Der VfGH hat den Ausschluss nach § 22 NRWO in der geprüften Fassung (idF BGBl I 43/2011) als im „weiten rechtspolitischen Gestaltungsspielraum“ des Gesetzgebers liegend und nicht als Verstoß gegen Art 3 gewertet (G319/2018); ob das in Ihrem Einzelfall trägt, ist eine Wertung, die das Modell offen lässt, solange sie nicht entschieden ist. Für die Wahl des Bundespräsidenten gilt Art 3 gar nicht: Er ist kein „gesetzgebendes Organ“ (WI6/2016); dort gelten andere Maßstäbe. -/
theorem frage_wahlrecht_ausschluss :
    EMRK.Wahlen.pruefe (EMRK.Wahlen.nationalrat ⟨true, 30, true⟩ .ja) = .imGestaltungsspielraum ∧
    EMRK.Wahlen.pruefe (EMRK.Wahlen.nationalrat ⟨true, 30, true⟩ .nein) = .ueberschritten ∧
    EMRK.Wahlen.pruefe (EMRK.Wahlen.nationalrat ⟨true, 30, true⟩) = .offen ∧
    EMRK.Wahlen.pruefe { organ := .bundespraesident, eingeschraenkt := true } = .nichtBetroffen := by
  decide

/-! ## Öffentliche Ämter -/

/-- **Frage:** Ich bin kein österreichischer Staatsbürger. Darf ich ein öffentliches Amt (mit hoheitlichen Aufgaben) bekleiden?
    **Antwort:** Nein, nicht ohne die österreichische Staatsbürgerschaft: Art 3 StGG macht den Eintritt für Ausländer von der Erwerbung des Staatsbürgerrechts abhängig, und der VfGH liest das dahin, dass der einfache Gesetzgeber Nicht-Staatsbürgern das passive Wahlrecht für das Organ einer Körperschaft öffentlichen Rechts nicht einräumen darf (B70/94); das Modell überträgt das auf jedes öffentliche Amt (Lesart). Das Modell kennt keine Ausnahmen, etwa aus dem Unionsrecht (nicht gelesen). Ob eine Stelle ein „öffentliches Amt“ ist (hoheitliche Aufgaben, auch bei sonstigen öffentlich-rechtlichen Rechtsträgern), ist eine Wertung. -/
theorem frage_amt_fremde :
    StGG.Aemter.pruefe { staatsbuerger := false, bewerbungVerweigert := true, oeffentlichesAmt := .ja } = .staatsbuergerschaftVorausgesetzt ∧
    StGG.Aemter.pruefe { staatsbuerger := false, bewerbungVerweigert := true } = .offen .amt := by
  decide

/-! ## Diskriminierungsverbote -/

/-- **Frage:** Ich bin kein Staatsbürger und werde wegen meiner Behinderung benachteiligt. Gilt das Verbot des Art 7 Abs 1 B-VG auch für mich?
    **Antwort:** Ja für die Behinderung: Satz 3 enthält nach E1909/2025 ein Diskriminierungsverbot gegenüber „Jedermann“; die Benachteiligung braucht eine besondere sachliche Rechtfertigung, fehlt sie, ist sie verboten. Bei den Merkmalen des Satzes 2 (etwa Geburt, Geschlecht) ist der Personenkreis für Nicht-Staatsbürger in den gelesenen Quellen nicht entschieden: Das Modell sagt dort `offen`, nicht „gilt nicht“. -/
theorem frage_behinderung_fremde :
    BVG.Gleichheit.Merkmal.betrifft .behinderung false = .ja ∧ BVG.Gleichheit.Merkmal.betrifft .geschlecht false = .offen ∧
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .behinderung, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } = .verboten .satz3 ∧
    BVG.Gleichheit.pruefe { staatsbuerger := false, anknuepfung := some .geschlecht, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } = .offen .personenkreis := by
  decide

/-- **Frage:** Darf ein Gesetz österreichischen Staatsbürgern Rechte einräumen, die Fremden nicht zustehen, wenn es dabei an die Herkunft anknüpft?
    **Antwort:** Offen: Das BVG gegen rassische Diskriminierung verbietet jede Unterscheidung aus dem alleinigen Grund der Rasse, der Hautfarbe, der Abstammung oder der nationalen oder ethnischen Herkunft, ohne eine Rechtfertigung durch Sachlichkeit. Nur Art I Abs 2 nimmt Vorrechte für Staatsbürger aus, „soweit dem Art. 14“ EMRK „nicht entgegensteht“. Ob Art 14 EMRK entgegensteht, ist eine Wertung; das Modell sagt nur dann „erlaubt“, wenn sie verneint ist, „verboten“, wenn sie bejaht ist, sonst „offen“. Ein Rechtssatz zu Abs 2 ist nicht gelesen. -/
theorem frage_staatsbuerger_vorrecht :
    BVG.Gleichheit.pruefe { staatsbuerger := true, anknuepfung := some .nationaleHerkunft, differenziert := true, alleinigerGrund := .ja, staatsbuergerVorrecht := .ja, art14Entgegen := .nein } = .erlaubt .staatsbuergerVorrecht ∧
    BVG.Gleichheit.pruefe { staatsbuerger := true, anknuepfung := some .nationaleHerkunft, differenziert := true, alleinigerGrund := .ja, staatsbuergerVorrecht := .ja, art14Entgegen := .ja } = .verboten .bvg ∧
    BVG.Gleichheit.pruefe { staatsbuerger := true, anknuepfung := some .nationaleHerkunft, differenziert := true, alleinigerGrund := .ja, staatsbuergerVorrecht := .ja } = .offen .art14 ∧
    BVG.Gleichheit.pruefe { staatsbuerger := true, anknuepfung := some .nationaleHerkunft, differenziert := true, alleinigerGrund := .ja, staatsbuergerVorrecht := .nein } = .verboten .bvg := by
  decide

end AustrianLawLean.Fragen.Gleichheit
