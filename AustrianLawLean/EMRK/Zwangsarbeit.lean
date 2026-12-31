import AustrianLawLean.EMRK.Absolut
import AustrianLawLean.ZDG.Zivildiensterklaerung

/-!
# Verbot der Sklaverei und der Zwangsarbeit: Art 4 EMRK (mit Zivildienst, § 1 ZDG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 4 (`NOR12016935`), Art 15 (`NOR12016946`), § 0 (`NOR40233921`). ZDG § 1 (`NOR40282446`, siehe `ZDG.Zivildiensterklaerung`).
Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet; im § 0 steht kein Vorbehalt Österreichs zu Art 4.

Zitate:
* **Art 4 Abs 1 EMRK:** „Niemand darf in Sklaverei oder Leibeigenschaft gehalten werden.“
* **Art 4 Abs 2 EMRK:** „Niemand darf gezwungen werden, Zwangs- oder Pflichtarbeit zu verrichten.“
* **Art 4 Abs 3 EMRK:** „Als „Zwangs- oder Pflichtarbeit“ im Sinne dieses Artikels gilt nicht: a) jede Arbeit, die normalerweise von einer Person verlangt wird, die unter den von Artikel 5 der vorliegenden Konvention vorgesehenen Bedingungen in Haft gehalten oder bedingt freigelassen worden ist; b) jede Dienstleistung militärischen Charakters, oder im Falle der Verweigerung aus Gewissensgründen in Ländern, wo diese als berechtigt anerkannt ist, eine sonstige an Stelle der militärischen Dienstpflicht tretende Dienstleistung; c) jede Dienstleistung im Falle von Notständen und Katastrophen, die das Leben oder das Wohl der Gemeinschaft bedrohen; d) jede Arbeit oder Dienstleistung, die zu den normalen Bürgerpflichten gehört.“
* **Art 15 Abs 2 EMRK:** „Die vorstehende Bestimmung gestattet kein Außerkraftsetzen des Artikels 2 außer bei Todesfällen, die auf rechtmäßige Kriegshandlungen zurückzuführen sind, oder der Artikel 3, 4, Abs. 1, und 7.“ (siehe `EMRK.Absolut.durchAbs2Gesperrt`: Abs 1 ist gesperrt, Abs 2 nicht.)
* **§ 1 Abs 1 ZDG** (`NOR40282446`): „…weil sie es – von den Fällen der persönlichen Notwehr oder Nothilfe abgesehen – aus Gewissensgründen ablehnen, Waffengewalt gegen Menschen anzuwenden…“ (Wortlaut im Einzelnen in `ZDG.Zivildiensterklaerung`).

## Rechtsprechung

* **VfGH B967/2012 ua** (10. 12. 2014, ECLI:AT:VFGH:2014:B967.2012, RIS-Rechtssatz `JFR_20141210_12B00967_01`): »Soweit daher die Verpflichtung zur Teilnahme am notärztlichen Dienst auf vertraglicher Grundlage beruht, ist Art4 Abs2 EMRK darauf von vornherein nicht anzuwenden.« Das Modell: `gezwungen` ist `nein`, wenn die Verpflichtung auf einer vertraglichen Grundlage beruht und im Vertrag ihre Grenze findet; der Aufrufer wertet das.
* **VfGH G152/2024** (24. 6. 2025, ECLI:AT:VFGH:2025:G152.2024, VfSlg 20732, RIS-Rechtssatz `JFR_20250624_24G00152_01`): Die behördlich angeordnete soziale Leistung als Strafe nach § 27 Abs 4 StJG 2013 ist keine Zwangs- oder Pflichtarbeit; »Das Ausmaß der zu erbringenden sozialen Leistung darf insgesamt 36 Stunden und täglich sechs Stunden nicht übersteigen.« (so die Landesbestimmung), und: »Art4 Abs3 lita EMRK nimmt aber nicht gänzlich die Verhängung von Arbeitsleistungen als Ersatz für eine Strafsanktion vom Anwendungsbereich des Art4 Abs2 EMRK aus, bezieht sich diese Bestimmung doch nur auf rechtmäßig in Haft befindliche Personen« (Spannung unten).
* Rechtsprechung des EGMR zu Art 4 (Begriff „Zwangsarbeit“, Angemessenheit, „Pflichtarbeit“, Schutzpflichten gegen Menschenhandel) ist hier **nicht geprüft**.

## Modell

* **Abs 1** (`Haltung`): Sklaverei und Leibeigenschaft sind verboten, ohne Ausnahme, ohne Abwägung; nach Art 15 Abs 2 EMRK nicht außer Kraft zu setzen. Das Ergebnis ist `EMRK.Absolut.Ergebnis` (`verboten`, `nichtBetroffen`, `offen`), mit Kleene-„oder“ der beiden Voraussetzungen.
* **Abs 2 und 3** (`Arbeit`): Zwangs- oder Pflichtarbeit liegt vor, wenn jemand zu einer Arbeit oder Dienstleistung gezwungen wird und **keine** der vier Ausnahmen des Abs 3 (lit a bis d) greift. Die Ausnahmen sind ein Katalog von Wertungen; der Ausgang `ausgenommen a` benennt die erste Ausnahme, die feststeht.
* **Zivildienst** (`zivildienstAlsErsatz`): Der Zivildienst nach dem ZDG ist die „an Stelle der militärischen Dienstpflicht tretende Dienstleistung“ im Sinne der lit b (Lesart des Modells, nicht Rechtsprechung): Er tritt ein, wenn die Wehrpflicht aus Gewissensgründen abgelehnt und die Zivildienstpflicht eingetreten ist (`ZDG.Zivildiensterklaerung.Ausgang.zivildienstpflichtAb`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob jemand „gezwungen“ wird, ob eine Dienstleistung „zu den normalen Bürgerpflichten gehört“, ob ein Notstand oder eine Katastrophe „das Leben oder das Wohl der Gemeinschaft bedrohen“, entscheidet das Gericht im Einzelfall.
* **`verletzt` genau dann, wenn Zwang `ja`, Arbeit `ja` und alle vier Ausnahmen `nein` sind** (`verletzt_iff`): Ein `offen` bei einer Ausnahme genügt nie; es ergibt `offen`, nicht `verletzt`, und nie „zulässig“.
* **Eine feststehende Ausnahme schlägt Offen** (`ausnahme_schlaegt_offen`): Steht lit a, b, c oder d fest, ist das Ergebnis `ausgenommen` (oder `nichtErfasst`, wenn auch Zwang oder Arbeit feststehend `nein` sind), gleich wie die anderen ausfallen. **`ausgenommen` heißt nur:** Die Arbeit „gilt nicht als“ Zwangs- oder Pflichtarbeit im Sinne des Art 4; andere Rechte (Arbeitsrecht, Gleichheit, Art 8 EMRK) sind damit nicht beurteilt.
* `zivildienstAlsErsatz` ist `ja` nur bei eingetretener Zivildienstpflicht; sonst `offen` (nicht `nein`: ob eine andere Dienstleistung unter lit b fällt, entscheidet dieses Modul nicht).

## Befunde

* **Eine Ausnahme genügt, die Voraussetzungen der anderen sind unerheblich (`ausnahme_schlaegt_offen`).**
* **Der Zivildienst ist keine Zwangs- oder Pflichtarbeit im Sinne des Art 4 Abs 2 (`zivildienst_keine_zwangsarbeit`):** Wer zivildienstpflichtig ist, dessen Dienst fällt unter lit b (Lesart), gleich wie die übrigen Ausnahmen ausfallen.
* **Eine Arbeit, die kein Zwang ist (`nein`), ist nie Zwangsarbeit (`kein_zwang_keine_zwangsarbeit`):** auch wenn keine Ausnahme greift; ein belegter Fall ist die vertragliche Verpflichtung (B967/2012: notärztlicher Dienst, kein Zwang, weil die Pflicht auf einem Vertrag beruht).
* **Sklaverei und Leibeigenschaft: Nach Art 15 Abs 2 EMRK gesperrt (`abs1_gesperrt`), Abs 2 nicht (`abs2_nicht_gesperrt`).**

## Nicht modelliert

* Die Abgrenzung „Zwang“ gegen freiwillige Arbeit (Androhung einer Strafe, Unzumutbarkeit), Menschenhandel und Schutzpflichten, Arbeit in Strafhaft im Einzelnen (Art 4 Abs 3 lit a nach der Rechtsprechung zu Haft und bedingter Entlassung), der Zivildienst im Einzelnen (Dauer: `ZDG.Dauer`; die Zuweisung und die Einrichtungen).
* Art 9a B-VG, das Unionsrecht (Art 5 GRC) und das ILO-Übereinkommen über die Abschaffung der Zwangsarbeit (BGBl. Nr. 81/1958; im Rechtssatz zu G152/2024 als Norm genannt, hier nicht gelesen).
* Die Landesregelung des Steiermärkischen Jugendgesetzes (G152/2024: 36 Stunden gesamt, sechs Stunden täglich) ist Gegenstand der Entscheidung, nicht Rechenregel des Art 4.

## Spannungen

### Art 4 Abs 3 lit a EMRK nennt nur Haft und bedingte Freilassung, der VfGH überträgt den Gedanken auf soziale Leistungen als Ersatz einer Geldstrafe
**Art:** Analogie

**Wortlaut:** Art 4 Abs 3 lit a EMRK: „jede Arbeit, die normalerweise von einer Person verlangt wird, die unter den von Artikel 5 der vorliegenden Konvention vorgesehenen Bedingungen in Haft gehalten oder bedingt freigelassen worden ist“ (`NOR12016935`)

**Rechtsprechung:** VfGH G152/2024, 24. 6. 2025: „Art4 Abs3 lita EMRK nimmt aber nicht gänzlich die Verhängung von Arbeitsleistungen als Ersatz für eine Strafsanktion vom Anwendungsbereich des Art4 Abs2 EMRK aus, bezieht sich diese Bestimmung doch nur auf rechtmäßig in Haft befindliche Personen (und nicht unmittelbar auf Personen, über die eine Geldstrafe verhängt wurde).“ Der „Art4 Abs3 lita EMRK zugrunde liegende Gedanke, dass verhältnismäßige, nicht als ungerecht, bedrückend oder mit vermeidbaren Härten verbunden zu qualifizierende Arbeitsleistungen im Zusammenhang mit einer (grundrechtlich zulässigen) strafrechtlichen Sanktion nicht dem Verbot der Zwangs- oder Pflichtarbeit gemäß Art4 Abs2 EMRK unterfallen“, sei auch hier von Bedeutung.

**Modell:** Das Modell kennt die Ausnahme lit a nur im Wortlaut (Feld `haft`); die Übertragung auf soziale Leistungen als Ersatz einer Geldstrafe ist eine Analogie des VfGH (nach dem Rechtssatz mit engen zeitlichen Grenzen, Bedachtnahme auf den Entwicklungsstand und öffentlichem Interesse) und nicht als Rechenregel abgebildet; der Aufrufer, der sich darauf stützt, wertet `haft` mit `ja` und trägt die Übertragung selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 4 EMRK (Sklaverei, Leibeigenschaft, Zwangsarbeit; Ausnahmen des Abs 3; Zivildienst nach dem ZDG als Ersatzdienst), VfGH B967/2012, G152/2024 | `haltung_verboten_iff`, `verletzt_iff`, `ausnahme_schlaegt_offen`, `offen_nie_verletzt`, `kein_zwang_keine_zwangsarbeit`, `zivildienst_keine_zwangsarbeit`, `ohne_zivildienstpflicht_offen`

namespace AustrianLawLean.EMRK.Zwangsarbeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZDG.Zivildiensterklaerung (Ausgang)
open AustrianLawLean.Grundlagen (Datum)

/-! ### Abs 1: Sklaverei und Leibeigenschaft -/

/-- Eine Person wird gehalten: in Sklaverei oder Leibeigenschaft. -/
structure Haltung where
  /-- In Sklaverei gehalten. -/
  sklaverei : Wertung := .offen
  /-- In Leibeigenschaft gehalten. -/
  leibeigenschaft : Wertung := .offen
  deriving DecidableEq, Repr

/-- Prüfung des Abs 1: Kleene-„oder“ der beiden Formen, ohne Ausnahme und ohne Abwägung. -/
def pruefeHaltung (h : Haltung) : Absolut.Ergebnis :=
  match Wertung.oder h.sklaverei h.leibeigenschaft with
  | .ja => .verboten
  | .nein => .nichtBetroffen
  | .offen => .offen

/-- **Satz (verboten genau dann, wenn eine Form feststeht):** -/
theorem haltung_verboten_iff (h : Haltung) :
    pruefeHaltung h = .verboten ↔ h.sklaverei = .ja ∨ h.leibeigenschaft = .ja := by
  unfold pruefeHaltung
  cases h.sklaverei <;> cases h.leibeigenschaft <;> simp [Wertung.oder]

/-- **Satz (die Voreinstellung ist offen):** -/
theorem haltung_voreinstellung_offen : pruefeHaltung ({} : Haltung) = .offen := by decide

/-- **Satz (Abs 1 ist nach Art 15 Abs 2 EMRK gesperrt, Abs 2 nicht):** -/
theorem abs1_gesperrt (k : Bool) : Absolut.durchAbs2Gesperrt .art4Abs1 k = true := rfl

/-- **Satz (Abs 2 ist von Art 15 Abs 2 nicht gesperrt):** Ob das Abweichen zulässig wäre, sagt Art 15 Abs 1. -/
theorem abs2_nicht_gesperrt (k : Bool) : Absolut.durchAbs2Gesperrt .art4Abs2 k = false := rfl

/-! ### Abs 2 und 3: Zwangs- oder Pflichtarbeit -/

/-- Die vier Ausnahmen des Abs 3. -/
inductive Ausnahme where
  /-- lit a: Arbeit einer Person in Haft nach Art 5 oder bedingt freigelassen. -/
  | haft
  /-- lit b: Dienstleistung militärischen Charakters oder an deren Stelle tretender Ersatzdienst (Gewissensverweigerer). -/
  | militaerOderErsatz
  /-- lit c: Dienstleistung bei Notständen und Katastrophen. -/
  | notstand
  /-- lit d: Arbeit oder Dienstleistung, die zu den normalen Bürgerpflichten gehört. -/
  | buergerpflicht
  deriving DecidableEq, Repr

/-- Eine Arbeit oder Dienstleistung. -/
structure Arbeit where
  /-- Die Person wird zu dieser Arbeit oder Dienstleistung gezwungen (und nicht auf freiwilliger oder vertraglicher Grundlage). -/
  gezwungen : Wertung := .offen
  /-- Es handelt sich um Arbeit oder Dienstleistung (Schutzbereich). -/
  arbeit : Wertung := .offen
  /-- Ausnahme lit a. -/
  haft : Wertung := .offen
  /-- Ausnahme lit b. -/
  militaerOderErsatz : Wertung := .offen
  /-- Ausnahme lit c. -/
  notstand : Wertung := .offen
  /-- Ausnahme lit d. -/
  buergerpflicht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die erste Ausnahme, die feststeht (Reihenfolge lit a bis d). -/
def ersteAusnahme (a : Arbeit) : Option Ausnahme :=
  if a.haft = .ja then some .haft
  else if a.militaerOderErsatz = .ja then some .militaerOderErsatz
  else if a.notstand = .ja then some .notstand
  else if a.buergerpflicht = .ja then some .buergerpflicht
  else none

/-- Ergebnis der Prüfung von Art 4 Abs 2 und 3 EMRK. -/
inductive Ergebnis where
  /-- Zwang oder Arbeit stehen feststehend nicht vor: Art 4 Abs 2 ist nicht berührt. -/
  | nichtErfasst
  /-- Die Arbeit „gilt nicht als“ Zwangs- oder Pflichtarbeit wegen dieser Ausnahme (nicht: sie ist insgesamt rechtmäßig). -/
  | ausgenommen (a : Ausnahme)
  /-- Zwang `ja`, Arbeit `ja`, alle vier Ausnahmen `nein`: Zwangs- oder Pflichtarbeit, Art 4 Abs 2 verletzt. -/
  | verletzt
  /-- Nicht entschieden. Weder `verletzt` noch `ausgenommen`. -/
  | offen
  deriving DecidableEq, Repr

/-- Prüfung von Art 4 Abs 2 und 3 EMRK. -/
def pruefeArbeit (a : Arbeit) : Ergebnis :=
  if a.gezwungen = .nein ∨ a.arbeit = .nein then .nichtErfasst
  else match ersteAusnahme a with
    | some x => .ausgenommen x
    | none =>
      if a.gezwungen = .ja ∧ a.arbeit = .ja ∧ a.haft = .nein ∧ a.militaerOderErsatz = .nein ∧
          a.notstand = .nein ∧ a.buergerpflicht = .nein then .verletzt
      else .offen

/-- **Satz (verletzt genau dann, wenn Zwang, Arbeit und alle vier Ausnahmen ausgewertet sind):** Zwang `ja`, Arbeit `ja`, alle vier Ausnahmen `nein`. Ein `offen` genügt nie. -/
theorem verletzt_iff (a : Arbeit) :
    pruefeArbeit a = .verletzt ↔
      (a.gezwungen = .ja ∧ a.arbeit = .ja ∧ a.haft = .nein ∧ a.militaerOderErsatz = .nein ∧
        a.notstand = .nein ∧ a.buergerpflicht = .nein) := by
  obtain ⟨g, ar, h, m, n, b⟩ := a
  cases g <;> cases ar <;> cases h <;> cases m <;> cases n <;> cases b <;>
    simp [pruefeArbeit, ersteAusnahme]

/-- **Satz (eine feststehende Ausnahme schlägt Offen):** Steht eine Ausnahme fest und fehlen Zwang und Arbeit nicht feststehend, ist das Ergebnis `ausgenommen` (nie `verletzt`, nie `offen`), gleich wie die anderen ausfallen. -/
theorem ausnahme_schlaegt_offen (a : Arbeit) (hg : a.gezwungen ≠ .nein) (har : a.arbeit ≠ .nein)
    (h : a.haft = .ja ∨ a.militaerOderErsatz = .ja ∨ a.notstand = .ja ∨ a.buergerpflicht = .ja) :
    ∃ x, pruefeArbeit a = .ausgenommen x := by
  obtain ⟨g, ar, h1, m, n, b⟩ := a
  cases g <;> cases ar <;> cases h1 <;> cases m <;> cases n <;> cases b <;>
    simp_all [pruefeArbeit, ersteAusnahme]

/-- **Satz (offen ist nie verletzt):** Ist eine Voraussetzung offen und keine Ausnahme `ja`, ist das Ergebnis nicht `verletzt`. -/
theorem offen_nie_verletzt (a : Arbeit)
    (h : a.gezwungen = .offen ∨ a.arbeit = .offen ∨ a.haft = .offen ∨ a.militaerOderErsatz = .offen ∨
      a.notstand = .offen ∨ a.buergerpflicht = .offen) : pruefeArbeit a ≠ .verletzt := by
  intro hv
  have := (verletzt_iff a).1 hv
  rcases h with h | h | h | h | h | h <;> simp_all

/-- **Satz (kein Zwang, keine Zwangsarbeit):** Wird nicht gezwungen (`nein`), ist Art 4 Abs 2 nicht berührt, auch wenn keine Ausnahme greift (etwa bei vertraglicher Grundlage, VfGH B967/2012). -/
theorem kein_zwang_keine_zwangsarbeit (a : Arbeit) (h : a.gezwungen = .nein) : pruefeArbeit a = .nichtErfasst := by
  simp [pruefeArbeit, h]

/-- **Satz (die Voreinstellung ist offen):** Über eine Arbeit, über die nichts bestimmt ist, steht nichts fest. -/
theorem voreinstellung_offen : pruefeArbeit ({} : Arbeit) = .offen := by decide

/-- Der Zivildienst nach dem ZDG als „an Stelle der militärischen Dienstpflicht tretende Dienstleistung“ der lit b (**Lesart des Modells**): `ja` bei eingetretener Zivildienstpflicht (Wehrpflicht aus Gewissensgründen abgelehnt), sonst `offen`. -/
def zivildienstAlsErsatz : Ausgang → Wertung
  | .zivildienstpflichtAb _ => .ja
  | .keineWehrpflicht => .offen
  | .nichtEingetreten _ => .offen

/-- **Satz (der Zivildienst ist keine Zwangs- oder Pflichtarbeit):** Wer zivildienstpflichtig ist, dessen Zivildienst fällt unter lit b (Lesart), gleich wie die übrigen Ausnahmen ausfallen. -/
theorem zivildienst_keine_zwangsarbeit (t : Datum) (a : Arbeit)
    (hg : a.gezwungen ≠ .nein) (har : a.arbeit ≠ .nein)
    (h : a.militaerOderErsatz = zivildienstAlsErsatz (.zivildienstpflichtAb t)) :
    ∃ x, pruefeArbeit a = .ausgenommen x :=
  ausnahme_schlaegt_offen a hg har (Or.inr (Or.inl (by simpa [zivildienstAlsErsatz] using h)))

/-- **Grenzfall (zweite Seite):** Ohne eingetretene Zivildienstpflicht ist lit b nicht festgestellt: Das Ergebnis bleibt `offen`. -/
theorem ohne_zivildienstpflicht_offen :
    pruefeArbeit { gezwungen := .ja, arbeit := .ja, militaerOderErsatz := zivildienstAlsErsatz .keineWehrpflicht } =
      .offen := by decide

end AustrianLawLean.EMRK.Zwangsarbeit
