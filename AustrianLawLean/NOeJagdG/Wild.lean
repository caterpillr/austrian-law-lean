import AustrianLawLean.ABGB.HaftungDritte

/-!
# NÖ Jagdgesetz 1974: Schonzeiten und Wildschaden (§§ 73, 101, 102)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). NÖ Jagdgesetz 1974 (Kurztitel; im RIS-Feld `Abkuerzung`
steht „NÖ JG“), Gesetzesnummer 20000559: § 73 (`LNO40003934`), § 101 (`LNO40003969`), § 102 (`LNO40003970`).

Zitate:
* **§ 73 Abs 1:** „Für die in § 3 angeführten jagdbaren Tiere sind unter Bedachtnahme auf die Arterhaltung und auf die
  Erfordernisse der Land- und Forstwirtschaft sowie der Brut-, Nist- und Aufzuchtszeit der Federwildarten durch
  Verordnung Schuß- und Schonzeiten, gegebenenfalls getrennt nach Alter und Geschlecht, festzusetzen.“
* **§ 73 Abs 2:** „Die außerhalb der festgesetzten Schußzeit liegenden Zeiten gelten als Schonzeiten, während welcher
  diese Wildarten weder verfolgt, noch gefangen, noch erlegt werden dürfen.“
* **§ 73 Abs 3:** „Wild, für das keine Schußzeit festgesetzt wurde, sowie Gelege des Federwildes sind grundsätzlich
  ganzjährig geschont.“
* **§ 101 Abs 1:** „Der Jagdausübungsberechtigte ist verpflichtet, in seinem Jagdgebiet den an Grund und Boden, an den
  land- und forstwirtschaftlichen Kulturen oder an deren noch nicht eingebrachten Erzeugnissen, 1. bei Ausübung der Jagd
  von ihm selbst, von seinen Jagdgästen, Jagdaufsehern und Treibern sowie durch die Jagdhunde dieser Personen
  verursachten Schaden (Jagdschaden), 2. vom Wild verursachten Schaden (Wildschaden), soferne dieser nicht auf
  Grundstücken eingetreten ist, auf denen die Jagd gemäß § 17 Abs. 1 und 2 ruht, nach den Vorschriften dieses Gesetzes
  zu ersetzen.“
* **§ 101 Abs 2:** „Zum Schadenersatz ist derjenige verpflichtet, der zur Zeit der Entstehung des Schadens
  jagdausübungsberechtigt war. Mitglieder einer Jagdgesellschaft haften zur ungeteilten Hand.“
* **§ 101 Abs 3:** „Wenn der Geschädigte die vom Jagdausübungsberechtigten zur Abwehr von Wildschäden rechtmäßig
  getroffenen Schutzmaßnahmen (§ 99 Abs. 2) unwirksam macht, dann verliert er seinen Anspruch auf Ersatz von
  Wildschäden.“
* **§ 102:** „Schäden, welche durch Wechselwild verursacht werden, sind von dem Jagdausübungsberechtigten jenes
  Jagdgebietes zu ersetzen, in dem der Schaden entstanden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene zitiert. Abgefragt wurde nur die Kernbestimmung der Jagdkarte (siehe `Jagdkarte`); zu §§ 73, 101, 102 wurde
nichts abgefragt, die Schonzeiten selbst stehen in der Verordnung (hier Parameter).

## Befunde

* **Ohne Schusszeit ganzjährig geschont (`ohne_schusszeit_immer_geschont`):** Wo die Verordnung keine Schusszeit festsetzt,
  ist das Wild an jedem Tag geschont (§ 73 Abs 3); wo sie eine festsetzt, ist es geschont genau außerhalb der Schusszeit
  (Abs 2).
* **Ersatz ohne Verschulden (`wildschaden_ohne_verschulden`):** Nach § 101 selbst ersetzt der Jagdausübungsberechtigte den
  Wildschaden im Jagdgebiet, ohne dass dort nach Verschulden, Hegemaßnahmen oder Entlastungsbeweis gefragt wird; die Ausnahmen
  des § 101 sind nur ruhende Jagd (Abs 1 Z 2) und vereitelte Schutzmaßnahmen (Abs 3). Das ist strenger als die Tierhalterhaftung
  des § 1320 Abs 1 Satz 2 ABGB, bei der der Halter sich durch den Beweis der erforderlichen Verwahrung entlasten kann
  (`wildschaden_strenger_als_tierhalter`). **Nicht erfasst ist § 99 Abs 2 Satz 2 und 3:** Hat der Jagdausübungsberechtigte
  Schutzmaßnahmen getroffen, bleibt er ersatzpflichtig, wenn er nicht beweist, dass deren Zweck durch ein Verschulden des
  Geschädigten vereitelt wurde; und wer die Zustimmung zu zumutbaren Schutzmaßnahmen verweigert, verliert insoweit den Anspruch.
  Das Modell kennt diese beiden Regeln nicht (`schutzmassnahmeUnwirksam` entspricht nur § 101 Abs 3).
* **Keine Ausnahme für ganzjährig geschontes Wild im Wortlaut des § 101:** Anders als Oö. Jagdgesetz 2024 § 63 Abs 6
  nennt § 101 keine (siehe `Jagd.ganzjaehrigGeschontesWild`). Ob andere Bestimmungen des NÖ JG (etwa § 98 bis 100, § 103) das
  einschränken, ist nicht geprüft.
* **Wechselwild (`wechselwild_gebiet_des_schadens`):** Es zahlt der Jagdausübungsberechtigte des Gebiets, in dem der Schaden
  entstanden ist (§ 102), nicht der des Herkunftsgebiets.

## Nicht modelliert

* Die Schusszeiten selbst (Verordnung nach § 73 Abs 1, hier Parameter `Schusszeit.festgesetzt`), Ausnahmen, Verlängerung und Verkürzung der Schonzeit
  (§§ 74 bis 76), Horstschutz (§ 77), Federwild (§ 78).
* Schadensermittlung, Höhe des Ersatzes, Schlichtung und Verfahren (§§ 106 bis 124), Rückgriff (§ 104), gartenmäßig bewirtschaftete Grundstücke (§ 105),
  Schutzmaßnahmen im Einzelnen (§ 99), Ausnahme der ruhenden Jagd im Einzelnen (§ 17), ausgebrochene Gehegetiere (§ 103).
* § 99 Abs 2 Satz 2 und 3 (Beweis des Verschuldens des Geschädigten, Verlust des Anspruchs bei verweigerter Zustimmung zu zumutbaren
  Schutzmaßnahmen), § 100 Abs 1 (Verminderung einer Wildart auch in der Schonzeit auf behördlichen Auftrag, Ausnahme zu § 73 Abs 2).
* Ob ein Schaden vom Wild verursacht wurde und die Höhe: Sachverhalt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeJagdG.Wild

/-- Schusszeit einer Wildart nach der Verordnung (§ 73 Abs 1): festgesetzt (dann sagt der Parameter, ob der Tag in der
    Schusszeit liegt) oder nicht festgesetzt. -/
inductive Schusszeit where
  /-- Eine Schusszeit ist festgesetzt; `heuteInSchusszeit` sagt, ob der betrachtete Tag in ihr liegt. -/
  | festgesetzt (heuteInSchusszeit : Bool)
  /-- Für die Wildart ist keine Schusszeit festgesetzt (§ 73 Abs 3). -/
  | nichtFestgesetzt
  deriving DecidableEq, Repr

/-- § 73 Abs 2 und 3: Ist das Wild am betrachteten Tag geschont (darf es weder verfolgt, noch gefangen, noch erlegt werden)?
    Außerhalb der festgesetzten Schusszeit ja (Abs 2); ohne festgesetzte Schusszeit grundsätzlich ganzjährig ja (Abs 3). -/
def geschont : Schusszeit → Bool
  | .festgesetzt heute => !heute
  | .nichtFestgesetzt => true

/-- Art des Schadens (§ 101 Abs 1 Z 1 und 2). -/
inductive Art where
  /-- Z 1: bei Ausübung der Jagd verursacht von Jagdausübungsberechtigtem, Jagdgästen, Jagdaufsehern, Treibern oder
      deren Jagdhunden. -/
  | jagdschaden
  /-- Z 2: vom Wild verursacht. -/
  | wildschaden
  deriving DecidableEq, Repr

/-- Ein Schaden im Sinn des § 101. -/
structure Schaden where
  /-- Jagdschaden oder Wildschaden. -/
  art : Art
  /-- Er ist im Jagdgebiet des Jagdausübungsberechtigten entstanden (Abs 1). -/
  imJagdgebiet : Bool := true
  /-- Er betrifft Grund und Boden, land- oder forstwirtschaftliche Kulturen oder deren noch nicht eingebrachte Erzeugnisse. -/
  anGrundOderKultur : Bool := true
  /-- Er ist auf einem Grundstück eingetreten, auf dem die Jagd nach § 17 Abs 1 und 2 ruht (nur Wildschaden, Abs 1 Z 2). -/
  ruhendeJagd : Bool := false
  /-- Der Geschädigte hat rechtmäßig getroffene Schutzmaßnahmen (§ 99 Abs 2) unwirksam gemacht (nur Wildschaden, Abs 3). -/
  schutzmassnahmeUnwirksam : Bool := false
  deriving DecidableEq, Repr

/-- Gründe, aus denen kein Ersatz zusteht. -/
inductive Ausschluss where
  /-- § 101 Abs 1 Z 2: Die Jagd ruht auf dem Grundstück. -/
  | ruhendeJagd
  /-- § 101 Abs 3: Schutzmaßnahmen unwirksam gemacht. -/
  | schutzmassnahmeUnwirksam
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 101. -/
inductive Ersatz where
  /-- Der Jagdausübungsberechtigte (zur Zeit der Entstehung) hat den Schaden zu ersetzen; Mitglieder einer
      Jagdgesellschaft zur ungeteilten Hand (Abs 2). -/
  | jagdausuebungsberechtigter
  /-- Kein Ersatz nach § 101, aus dem Grund `g`. -/
  | keinErsatz (g : Ausschluss)
  /-- Der Tatbestand des § 101 Abs 1 liegt nicht vor (anderes Gebiet oder anderer Gegenstand); das heißt nicht,
      dass sonst nichts zu ersetzen wäre. -/
  | keinTatbestand
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und 3: Wer ersetzt den Schaden? -/
def ersatz (s : Schaden) : Ersatz :=
  if !s.imJagdgebiet || !s.anGrundOderKultur then .keinTatbestand
  else match s.art with
    | .jagdschaden => .jagdausuebungsberechtigter
    | .wildschaden =>
        if s.ruhendeJagd then .keinErsatz .ruhendeJagd
        else if s.schutzmassnahmeUnwirksam then .keinErsatz .schutzmassnahmeUnwirksam
        else .jagdausuebungsberechtigter

/-- § 102: Beim Wechselwild zahlt der Jagdausübungsberechtigte des Gebiets, in dem der Schaden entstanden ist. Der Wortlaut
    kennt keine Beteiligung des Herkunftsgebiets; ob andere Bestimmungen (etwa § 104 Rückgriff) eine begründen, ist nicht
    modelliert. -/
def herkunftsgebietBeteiligt : Bool := false

/-- Beispiele: alle Ausgänge von `ersatz` und beide Ausgänge von `geschont`. -/
example :
    ersatz { art := .wildschaden } = .jagdausuebungsberechtigter ∧
    ersatz { art := .jagdschaden } = .jagdausuebungsberechtigter ∧
    ersatz { art := .wildschaden, ruhendeJagd := true } = .keinErsatz .ruhendeJagd ∧
    ersatz { art := .wildschaden, schutzmassnahmeUnwirksam := true } = .keinErsatz .schutzmassnahmeUnwirksam ∧
    ersatz { art := .wildschaden, imJagdgebiet := false } = .keinTatbestand ∧
    geschont (.festgesetzt true) = false ∧ geschont (.festgesetzt false) = true ∧
    geschont .nichtFestgesetzt = true := by
  decide

/-- Befund (§ 73 Abs 2 und 3): Ohne festgesetzte Schusszeit ist das Wild geschont; mit festgesetzter genau außerhalb. -/
theorem ohne_schusszeit_immer_geschont (heute : Bool) :
    geschont .nichtFestgesetzt = true ∧ geschont (.festgesetzt heute) = !heute := by
  exact ⟨rfl, rfl⟩

/-- Befund (§ 101 Abs 1 Z 2 und Abs 3, ohne § 99 Abs 2): Beim Wildschaden im Jagdgebiet an Grund und Boden oder Kultur
    ersetzt der Jagdausübungsberechtigte nach § 101 genau dann nicht, wenn die Jagd auf dem Grundstück ruht oder der Geschädigte
    Schutzmaßnahmen unwirksam gemacht hat. Das Modell hat keinen Parameter für Verschulden oder Entlastung (§ 99 Abs 2 Satz 2
    und 3 sind nicht modelliert). -/
theorem wildschaden_ohne_verschulden (s : Schaden) (h : s.art = .wildschaden)
    (h1 : s.imJagdgebiet = true) (h2 : s.anGrundOderKultur = true) :
    ersatz s = .jagdausuebungsberechtigter ↔ (s.ruhendeJagd = false ∧ s.schutzmassnahmeUnwirksam = false) := by
  obtain ⟨a, i, g, r, u⟩ := s
  simp only at h h1 h2
  subst h h1 h2
  cases r <;> cases u <;> simp [ersatz]

/-- Befund (Vergleich mit § 1320 Abs 1 ABGB): Der Tierhalter, der die erforderliche Verwahrung beweist, haftet nicht
    (`ABGB.HaftungDritte.haftungTier`: `entfaellt`); der Jagdausübungsberechtigte ersetzt den Wildschaden dennoch. -/
theorem wildschaden_strenger_als_tierhalter :
    ABGB.HaftungDritte.haftungTier ⟨true, false, true, true⟩ = .entfaellt ∧
    ersatz { art := .wildschaden } = .jagdausuebungsberechtigter := by
  decide

/-- Befund (§ 102): Nach dem Wortlaut des § 102 ist das Herkunftsgebiet des Wechselwilds nicht beteiligt. -/
theorem wechselwild_gebiet_des_schadens : herkunftsgebietBeteiligt = false := rfl

end AustrianLawLean.NOeJagdG.Wild
