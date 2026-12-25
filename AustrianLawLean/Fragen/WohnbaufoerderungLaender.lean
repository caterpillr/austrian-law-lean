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
/-- **Frage:** Ich habe in der Steiermark ein Förderungsdarlehen nach dem Gesetz von 1993 für die Errichtung meines Eigenheims und das Haus seit Jahren nicht gegen Brand
    versichert, ohne dass mich je jemand gemahnt hat. Muss das Land kündigen (Stand 2. März 2026)?
    **Antwort:** Ja, der Darlehensvertrag hat die Kündigung mit mindestens sechs Monaten Frist vorzusehen (§ 13 Abs 1 Z 6 Stmk. WFG
    1993); eine Mahnung verlangt nur Z 1 bei Zahlungsrückständen. -/
theorem frage_stmk_brandschutz :
    kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .brandschutzversicherung .nein = some (.folge .kuendigen) := by
  decide

open AustrianLawLean.StmkWFG.Eigentum in
/-- **Frage:** Ich habe in der Steiermark ein gefördertes Eigenheim mit Veräußerungsverbot und will es meiner Tochter vererben. Braucht
    das die Zustimmung des Landes (Stand 2. März 2026)?
    **Antwort:** Nein, § 53 Abs 2 verlangt sie nur für die Übertragung durch Rechtsgeschäft unter Lebenden; der Erwerb von Todes wegen ist
    nicht genannt. -/
theorem frage_stmk_vererben :
    zustimmung ⟨2026, 3, 2⟩ true .vonTodesWegen = some .nichtErforderlich := by
  decide

open AustrianLawLean.OoeWBFG.Beihilfe in
/-- **Frage:** Ich miete in Oberösterreich eine nicht geförderte Wohnung von meiner Mutter, bin durch die Miete unzumutbar belastet und
    habe ein Einkommen über der Geringfügigkeitsgrenze. Kann ich Wohnbeihilfe bekommen (Stand 2. März 2026)?
    **Antwort:** Nein, § 23 Abs 2 schließt eine nicht geförderte Wohnung aus, wenn das Mietverhältnis mit einer nahestehenden Person
    abgeschlossen wurde. Dass die Mutter eine nahestehende Person ist, ist hier angenommen. -/
theorem frage_ooe_miete_von_mutter :
    gewaehrungMoeglich ⟨2026, 3, 2⟩ 55000 (.nichtGefoerdert true) ⟨.ja, .ja, true⟩ ⟨[200000], false, false, false⟩ = some .nein := by
  decide

open AustrianLawLean.OoeWBFG.Kuendigung in
/-- **Frage:** Ich habe in Oberösterreich ein Sanierungsdarlehen nach § 15 und kein Förderungsdarlehen nach § 9. Muss ein
    Veräußerungsverbot zugunsten des Landes ins Grundbuch (Stand 2. März 2026)?
    **Antwort:** Nein, § 28 Abs 2 ordnet das Verbot nur an, wenn ein Förderungsdarlehen im Sinne des § 9 zugesichert wurde. -/
theorem frage_ooe_sanierung_kein_verbot :
    verbotEinzuverleiben ⟨2026, 3, 2⟩ false = some false := by
  decide

open AustrianLawLean.BgldWFG.Rueckforderung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Im Burgenland habe ich mein gefördertes Eigenheim vermietet. Schriftlich gemahnt wurde ich nicht. Ist das schon ein Grund,
    das Darlehen zu kündigen (Stand 2. März 2026)?
    **Antwort:** Nein. § 6 Abs 2 stellt alle dreizehn Gründe unter die Voraussetzung, dass schriftlich gemahnt und eine angemessene Frist
    gewährt wurde. -/
theorem frage_bgld_vermietet_ohne_mahnung :
    kuendigung kalender2026 .bgldWfg2018 ⟨2026, 3, 2⟩ true false .eigenheimVermietet = some .keinGrund := by
  decide

open AustrianLawLean.BgldWFG.Rueckforderung in
/-- **Frage:** Ich habe im Burgenland 1985 ein Darlehen nach dem Wohnbauförderungsgesetz 1984 bekommen, schulde noch 10 000 Euro und will
    vorzeitig zurückzahlen. Ist ein Nachlass von 5 000 Euro möglich (Stand 2. März 2026)?
    **Antwort:** Ja, nach § 17 Abs 5 kann er bewilligt werden, er darf 50 % des aushaftenden Betrags nicht übersteigen; ein Anspruch
    besteht nicht. Vorausgesetzt ist, dass das Darlehen zur Gänze zugezählt ist,
    nicht gekündigt wurde (§ 6 Abs 6) und kein Zinsenzuschuss im Sinne des Abs 6 gewährt wurde. -/
theorem frage_bgld_nachlass :
    nachlassZulaessig .wfg1984 ⟨2026, 3, 2⟩ true false false 1000000 500000 = some true := by
  decide

end AustrianLawLean.Fragen.WohnbaufoerderungLaender
