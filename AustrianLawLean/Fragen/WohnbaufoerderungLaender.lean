import AustrianLawLean.StmkWFG.Foerderungswerber
import AustrianLawLean.OoeWBFG.Foerderungswerber
import AustrianLawLean.BgldWFG.Grundsaetze

/-!
# Fragen: Wohnbauförderung in drei Ländern

Beispielfragen an die Module der Wohnbauförderungsgesetze von Steiermark (`StmkWFG`), Oberösterreich (`OoeWBFG`) und
Burgenland (`BgldWFG`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Die Einkommensgrenzen, die
Förderungshöhe und die Richtlinien sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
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
      ueberlassungAnFoerderbare := true,
      erwerbsart := .eigentumserwerb,
      verwandterInGeraderLinie := true
    }) = false ∧
    einkommensgrenzeAnwendbar ({
      werber := .natuerlichePerson,
      vorhaben := .eigenheime,
      foerderbar := true,
      ueberlassungAnFoerderbare := true,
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
      ueberlassungAnFoerderbare := true,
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

end AustrianLawLean.Fragen.WohnbaufoerderungLaender
