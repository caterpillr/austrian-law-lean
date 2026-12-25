import AustrianLawLean.StmkWFG.Foerderungswerber
import AustrianLawLean.OoeWBFG.Foerderungswerber
import AustrianLawLean.BgldWFG.Grundsaetze
import AustrianLawLean.BgldWFG.Rueckforderung
import AustrianLawLean.OoeWBFG.Beihilfe
import AustrianLawLean.OoeWBFG.Kuendigung
import AustrianLawLean.StmkWFG.Kuendigung
import AustrianLawLean.StmkWFG.Eigentum

/-!
# Fragen: Wohnbauförderung in drei Ländern

Beispielfragen an die Module der Wohnbauförderungsgesetze von Steiermark (`StmkWFG`), Oberösterreich (`OoeWBFG`) und
Burgenland (`BgldWFG`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Einkommensgrenzen, die
Förderungshöhe und die Richtlinien sind nicht modelliert. Datumsangaben in den Antworten nennen den Tag, zu dem sie gelten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungLaender

/-! ## Steiermark: Förderungswerber -/

open AustrianLawLean.StmkWFG.Foerderungswerber in
/-- **Frage:** Ich bin Privatperson mit Eigentum an einem Grundstück und möchte in der Steiermark ein Eigenheim
    fördern lassen. Ich bin aber weder österreichische Staatsbürgerin noch einer solchen gleichgestellt.
    Ist eine Förderung möglich?
    **Antwort:** Nein, für Eigenheime von natürlichen Personen verlangt § 7 Abs 3 des Steiermärkischen
    Wohnbauförderungsgesetzes 1993 Staatsbürgerschaft oder Gleichstellung nach Abs 5 und Begünstigung. Ohne sie
    gibt es keine Förderung, auch bei Eigentum am Grundstück. -/
theorem frage_stmk_staatsbuerger :
    ergebnis ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheim,
      wohnungenImBauvorhaben := 1,
      eigentumOderBaurecht := true,
      naheStehendeEigentuemer := false,
      zurEigenenWohnversorgung := true,
      staatsbuergerOderGleichgestellt := false,
      beguenstigt := true
    }) = .nein := by
  decide

open AustrianLawLean.StmkWFG.Foerderungswerber in
/-- **Frage:** Ich bin österreichische Staatsbürgerin und begünstigt, will in der Steiermark ein Eigenheim bauen.
    Das Grundstück gehört meinem Vater, nicht mir. Bekomme ich die Förderung?
    **Antwort:** Offen. Nach § 7 Abs 2 Satz 2 kann eine Förderung gewährt werden, wenn eine nahestehende Person
    Eigentümer ist. Das Wort „kann“ macht die Entscheidung zum Ermessen der Behörde, das Modell entscheidet sie nicht. -/
theorem frage_stmk_nahestehend :
    ergebnis ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheim,
      wohnungenImBauvorhaben := 1,
      eigentumOderBaurecht := false,
      naheStehendeEigentuemer := true,
      zurEigenenWohnversorgung := true,
      staatsbuergerOderGleichgestellt := true,
      beguenstigt := true
    }) = .offen := by
  decide

/-! ## Oberösterreich: Förderungswerber und Einkommensgrenze -/

open AustrianLawLean.OoeWBFG.Foerderungswerber in
/-- **Frage:** Meine Eltern übertragen mir in Oberösterreich ein Eigenheim, das sie mit Förderung gebaut haben.
    Gilt für mich die Einkommensgrenze?
    **Antwort:** Nein, nach § 7 Abs 1a Oö. Wohnbauförderungsgesetz 1993 gelten die Einkommensgrenzen der Verordnung
    nicht beim Eigentumserwerb durch einen Verwandten in gerader Linie einschließlich der Wahlkinder. Das gilt nur
    für den Eigentumserwerb, nicht für Miete. -/
theorem frage_ooe_eltern_eigentum :
    einkommensgrenzeAnwendbar ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheime,
      foerderbar := true,
      ueberlassungAnFoerderbare := true, ueberlassungAbweichend1bc := false,
      erwerbsart := .eigentumserwerb,
      verwandterInGeraderLinie := true
    }) = false ∧
    einkommensgrenzeAnwendbar ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheime,
      foerderbar := true,
      ueberlassungAnFoerderbare := true, ueberlassungAbweichend1bc := false,
      erwerbsart := .miete,
      verwandterInGeraderLinie := true
    }) = true := by
  decide

open AustrianLawLean.OoeWBFG.Foerderungswerber in
/-- **Frage:** Ich bin förderbar und will in Oberösterreich ein Eigenheim fördern lassen. Bekomme ich dann
    die Förderung?
    **Antwort:** Offen. Nach § 7 Abs 1 Oö. Wohnbauförderungsgesetz 1993 „kann“ die Förderung gewährt werden. Ob die
    Behörde fördert, entscheidet das Modell nicht. Ein Anspruch besteht aus dieser Vorschrift nicht. -/
theorem frage_ooe_foerderbar :
    ergebnis ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheime,
      foerderbar := true,
      ueberlassungAnFoerderbare := true, ueberlassungAbweichend1bc := false,
      erwerbsart := .miete,
      verwandterInGeraderLinie := false
    }) = .offen := by
  decide

/-! ## Burgenland: Eigenmittel und Darlehen -/

open AustrianLawLean.BgldWFG.Grundsaetze in
/-- **Frage:** Im Burgenland kostet mein Haus 300 000 Euro an Gesamtbaukosten. Ich bringe 30 000 Euro Eigenmittel auf,
    also genau zehn Prozent. Das Darlehen habe ich noch nicht. Genügt das den Eigenmittel-Regeln?
    **Antwort:** Ja, § 4 Abs 1 Z 5 Burgenländisches Wohnbauförderungsgesetz 2018 verlangt „zumindest 10%“. Die Grenze
    ist exakt: Bei genau zehn Prozent reicht es. Die Finanzierung muss zudem gesichert sein (Z 1), was hier
    angenommen wird. -/
theorem frage_bgld_zehn_prozent :
    ergebnis ({
      finanzierungGesichert := true,
      gesamtbaukostenCent := 30000000,
      eigenmittelCent := 3000000,
      bestehendeDarlehen := 0,
      barrierefrei := false
    }) .nein = .ja := by
  decide

open AustrianLawLean.BgldWFG.Grundsaetze in
/-- **Frage:** Im Burgenland stehen auf meiner Wohnung schon zwei laufende Förderungsdarlehen. Ein drittes wäre
    nötig; es dient nicht der Barrierefreiheit. Ist das zulässig?
    **Antwort:** Offen. Nach § 4 Abs 1 Z 6 dürfen pro Wohneinheit grundsätzlich höchstens zwei laufende Darlehen
    bestehen. Ausgenommen sind Darlehen aus berücksichtigungswürdigen Gründen. Ob solche Gründe vorliegen, ist eine
    Wertung, die das Modell offen lässt. -/
theorem frage_bgld_drittes_darlehen :
    darlehenZulaessig 2 false .offen = .offen := by
  decide

/-! ## Kündigung, Beihilfe und Veräußerung -/

open AustrianLawLean.StmkWFG.Kuendigung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Sie haben in der Steiermark ein Förderungsdarlehen nach dem Gesetz von 1993 für Ihr Eigenheim. Das Haus ist seit Jahren
    nicht gegen Brand versichert, gemahnt hat Sie niemand. Ist zu kündigen (Stand 2. März 2026)?
    **Antwort:** Ja, in der Steiermark ist in diesem Fall zu kündigen. Eine Mahnung verlangt das Gesetz nur bei Zahlungsrückständen. Die
    Kündigungsfrist beträgt mindestens sechs Monate. -/
theorem frage_stmk_brandschutz :
    kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .brandschutzversicherung .nein = some (.folge .kuendigen) := by
  decide

open AustrianLawLean.StmkWFG.Eigentum in
/-- **Frage:** Sie haben in der Steiermark ein gefördertes Eigenheim mit Veräußerungsverbot und wollen es Ihrer Tochter vererben.
    Braucht das die Zustimmung des Landes (Stand 2. März 2026)?
    **Antwort:** Nein, in der Steiermark braucht die Zustimmung nur die Übertragung unter Lebenden. Der Erwerb durch Erbschaft ist nicht
    genannt. -/
theorem frage_stmk_vererben :
    zustimmung ⟨2026, 3, 2⟩ true .vonTodesWegen = some .nichtErforderlich := by
  decide

open AustrianLawLean.OoeWBFG.Beihilfe in
/-- **Frage:** Sie mieten in Oberösterreich eine nicht geförderte Wohnung von Ihrer Mutter. Die Miete belastet Sie unzumutbar, und Ihr
    Einkommen liegt über der Geringfügigkeitsgrenze. Können Sie Wohnbeihilfe bekommen (Stand 2. März 2026)?
    **Antwort:** Nein, in Oberösterreich gibt es für eine nicht geförderte Wohnung keine Beihilfe, wenn Sie sie von einer nahestehenden
    Person mieten. Dabei ist angenommen, dass Ihre Mutter eine nahestehende Person ist. -/
theorem frage_ooe_miete_von_mutter :
    gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.nichtGefoerdert true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide

open AustrianLawLean.OoeWBFG.Kuendigung in
/-- **Frage:** Sie haben in Oberösterreich ein Sanierungsdarlehen und kein Förderungsdarlehen. Muss ein Veräußerungsverbot zugunsten
    des Landes ins Grundbuch (Stand 2. März 2026)?
    **Antwort:** Nein. In Oberösterreich ordnet das Gesetz das Verbot nur an, wenn ein Förderungsdarlehen zugesichert wurde. -/
theorem frage_ooe_sanierung_kein_verbot :
    verbotEinzuverleiben ⟨2026, 3, 2⟩ false = some false := by
  decide

open AustrianLawLean.BgldWFG.Rueckforderung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Sie haben im Burgenland Ihr gefördertes Eigenheim vermietet. Schriftlich gemahnt wurden Sie nicht. Ist das schon ein
    Grund, Ihr Darlehen zu kündigen (Stand 2. März 2026)?
    **Antwort:** Nein, im Burgenland muss vor jedem Kündigungsgrund schriftlich gemahnt und eine angemessene Frist gewährt werden. -/
theorem frage_bgld_vermietet_ohne_mahnung :
    kuendigung kalender2026 .bgldWfg2018 ⟨2026, 3, 2⟩ true false .eigenheimVermietet = some .keinGrund := by
  decide

open AustrianLawLean.BgldWFG.Rueckforderung in
/-- **Frage:** Sie haben im Burgenland 1985 ein Darlehen nach dem Wohnbauförderungsgesetz 1984 bekommen, schulden noch 10 000 Euro
    und wollen vorzeitig zurückzahlen. Ist ein Nachlass von 5 000 Euro möglich (Stand 2. März 2026)?
    **Antwort:** Ja, im Burgenland kann ein Nachlass bis zur Hälfte des offenen Betrags bewilligt werden. Ein Anspruch darauf besteht
    nicht. Das Darlehen muss voll ausgezahlt und darf nicht gekündigt sein, und es darf keinen Zinsenzuschuss zu einem Fremddarlehen
    geben. -/
theorem frage_bgld_nachlass :
    nachlassZulaessig .wfg1984 ⟨2026, 3, 2⟩ true false false 1000000 500000 = some true := by
  decide

end AustrianLawLean.Fragen.WohnbaufoerderungLaender
