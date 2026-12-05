import AustrianLawLean.ABGB.HaftungDritte

/-!
# Oö. Jagdgesetz 2024: Schonzeiten und Wildschaden (§§ 42, 63, 64)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). Oö. Jagdgesetz 2024 (Kurztitel; das RIS-Feld `Abkuerzung`
ist leer), Gesetzesnummer 20001285: § 42 (`LOO40024766`), § 63 (`LOO40024787`), § 64 (`LOO40024788`).

Zitate:
* **§ 42 Abs 1 Satz 2:** „Die Landesregierung hat für die einzelnen Wildarten, erforderlichenfalls gesondert nach Alter und
  Geschlecht, die Schonzeiten nach Anhörung des Landesjagdausschusses durch Verordnung festzusetzen oder die Jagd auf
  bestimmte Wildarten gänzlich einzustellen.“
* **§ 42 Abs 2 Satz 1:** „Während der Schonzeit dürfen Tiere der geschonten Wildarten weder gejagt, noch gefangen, noch
  absichtlich getötet werden.“
* **§ 42 Abs 3:** „Von den Verboten des Abs. 2 ausgenommen sind Tiere, die nachweislich aus einer Zucht stammen, jedoch nicht
  Wildarten im Sinn des § 43 Abs. 5, die zum Zweck der Aufstockung bzw. Stützung von Beständen oder Wiederansiedelung
  gezüchtet bzw. aufgezogen und in der Folge in die Natur ausgesetzt werden.“
* **§ 63 Abs 1:** „Soweit nicht besondere Vereinbarungen getroffen werden, hat die oder der Jagdausübungsberechtigte alle
  entstandenen Jagd- und Wildschäden in dem in diesem Landesgesetz bestimmten Ausmaß zu ersetzen.“
* **§ 63 Abs 2:** „Als Wildschaden gelten alle Schäden, die innerhalb des Jagdgebiets von jagdbaren Tieren an Grund und Boden
  und an den noch nicht eingebrachten Erzeugnissen verursacht werden. Ausgenommen davon sind Schäden an Sport- und
  Golfplätzen.“
* **§ 63 Abs 3:** „Als Jagdschaden gelten alle Schäden, die von den Jagdausübungsberechtigten, von deren Jagdgästen,
  Jagdschutzorganen und Jagdhunden an Grund und Boden und an den noch nicht eingebrachten Erzeugnissen verursacht werden.“
* **§ 63 Abs 4:** „Eine Mehrheit von Jagdausübungsberechtigten haftet für Jagd- und Wildschäden zur ungeteilten Hand.“
* **§ 63 Abs 5:** „Wenn die oder der Geschädigte von der oder dem Jagdausübungsberechtigten zur Abwehr von Wildschäden
  rechtmäßig getroffene Maßnahmen unwirksam macht oder nachweislich angebotene zumutbare und wirksame Schutzmaßnahmen aus nicht
  nachvollziehbaren Gründen ablehnt, geht der Anspruch auf Ersatz des Wildschadens verloren.“
* **§ 63 Abs 6:** „Für Schäden, die durch ganzjährig geschontes Wild verursacht werden, haften die Jagdausübungsberechtigten
  nicht. Ebenso besteht keine Ersatzpflicht der Jagdausübungsberechtigten für Schäden, die innerhalb eines verordneten
  Schutzgebiets von Wildarten verursacht werden, die als Schutzgut im Sinn dieser Verordnung gelten und nicht bejagt werden
  dürfen.“
* **§ 64 Abs 1 Satz 1:** „Werden in einem Jagdgebiet, in dem Rotwild keinen Einstand hat, nachweislich überwiegend Wildschäden
  durch Rotwild verursacht, kann die Bezirksjägermeisterin bzw. der Bezirksjägermeister mit Bescheid festlegen, dass diese zu
  einem bestimmten Anteil von der oder dem Jagdausübungsberechtigten des Rotwildjagdgebiets der oder dem geschädigten
  Jagdausübungsberechtigten zu ersetzen sind.“
* **§ 64 Abs 2:** „Die Verpflichtung zum anteilmäßigen Wildschadenersatz trifft die Jagdausübungsberechtigte oder den
  Jagdausübungsberechtigten des betreffenden Rotwildjagdgebiets nur dann, wenn diese oder dieser keine ausreichenden Vorkehrungen
  gegen das Auswechseln des Rotwildes getroffen hat.“
* **§ 64 Abs 3:** „Die Bestimmungen der Abs. 1 und 2 gelten sinngemäß, wenn die Wildschäden durch Schwarzwild verursacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine zitiert. Das Gesetz gilt seit 1. April 2024; zur Kernbestimmung der Jagdkarte (`Jagdkarte`) wurde beim VwGH und beim
Landesverwaltungsgericht abgefragt (0 Treffer); zu §§ 42, 63, 64 wurde nichts abgefragt. Die Schonzeiten selbst stehen in der
Verordnung der Landesregierung (hier Parameter).

## Befunde

* **Ganzjährig geschontes Wild: kein Ersatz (`ganzjaehrig_geschont_kein_ersatz`):** Für Schäden durch ganzjährig geschontes Wild
  haften die Jagdausübungsberechtigten nicht (§ 63 Abs 6); anders als nach dem Wortlaut des NÖ Jagdgesetzes 1974 § 101.
* **Schutzmaßnahmen: Anspruch verloren (`abgelehnte_schutzmassnahme_verliert`):** Der Anspruch geht verloren, wenn der Geschädigte
  rechtmäßige Maßnahmen unwirksam macht oder zumutbare, wirksame Maßnahmen ohne nachvollziehbaren Grund ablehnt (Abs 5). Nach § 101 Abs 3
  NÖ JG genügt dort das Unwirksammachen; die Ablehnung zumutbarer Maßnahmen führt in NÖ erst über § 99 Abs 2 Satz 3 (verweigerte
  Zustimmung des Grundbesitzers, Verlust „insoweit“) zum Verlust, die Regelungen sind also ähnlich, aber verschieden gebaut.
* **Ersatz ohne Verschulden (`wildschaden_strenger_als_tierhalter`):** Wie in Niederösterreich fragt § 63 nicht nach Verschulden
  des Jagdausübungsberechtigten; der Tierhalter nach § 1320 Abs 1 Satz 2 ABGB kann sich durch den Beweis der erforderlichen
  Verwahrung entlasten.
* **Wechselwild: Rückgriff nur bei fehlenden Vorkehrungen (`wechselwild_rueckgriff_nur_bei_fehlenden_vorkehrungen`):** Das
  Rotwildjagdgebiet trägt einen Anteil nur, wenn der Schaden überwiegend vom Rotwild (sinngemäß Schwarzwild) stammt, das Rotwild im
  geschädigten Gebiet keinen Einstand hat, und im Rotwildgebiet keine ausreichenden Vorkehrungen gegen das Auswechseln getroffen
  wurden; ob die Behörde den Anteil festlegt, steht in ihrem Ermessen („kann“).

## Nicht modelliert

* Die Schonzeiten (Verordnung), Ausnahmen von der Schonzeit (§ 43), Federwild-Verbote (§ 42 Abs 2 Satz 2 bis 4), die besonders geschützten
  Wildarten (§ 43 Abs 5) im Einzelnen, Zwangsabschuss (§ 64 Abs 1 Satz 2 und 3), Verhinderung von Wildschäden (§ 62), Garten- und Baumschutz (§ 65),
  Schadensermittlung, Höhe und Verfahren (§§ 66 bis 69), besondere Vereinbarungen (§ 63 Abs 1).
* Der Anteil beim Wechselwild (Bescheid), was „ausreichende Vorkehrungen“ oder „zumutbare und wirksame Schutzmaßnahmen“ sind (unbestimmte
  Begriffe: Parameter), ob Rotwild im Gebiet „keinen Einstand“ hat (Sachverhalt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeJagdG.Wild

/-- § 42 Abs 2 und 3: Gilt das Verbot, das Tier zu jagen, zu fangen oder absichtlich zu töten? Es gilt in der Schonzeit
    (`inSchonzeit`, nach der Verordnung), außer das Tier stammt nachweislich aus einer Zucht und gehört nicht zu den
    besonders geschützten Wildarten des § 43 Abs 5, die zur Aufstockung oder Wiederansiedelung gezüchtet und ausgesetzt werden
    (`besondersGeschuetztZumAussetzen`; Lesart des Satzes). -/
def verbotenInSchonzeit (inSchonzeit ausZucht besondersGeschuetztZumAussetzen : Bool) : Bool :=
  inSchonzeit && !(ausZucht && !besondersGeschuetztZumAussetzen)

/-- Art des Schadens (§ 63 Abs 2 und 3). -/
inductive Art where
  /-- § 63 Abs 3: von Jagdausübungsberechtigten, Jagdgästen, Jagdschutzorganen oder Jagdhunden verursacht. -/
  | jagdschaden
  /-- § 63 Abs 2: von jagdbaren Tieren innerhalb des Jagdgebiets verursacht. -/
  | wildschaden
  deriving DecidableEq, Repr

/-- Ein Schaden im Sinn des § 63. -/
structure Schaden where
  /-- Jagdschaden oder Wildschaden. -/
  art : Art
  /-- Im Jagdgebiet entstanden. -/
  imJagdgebiet : Bool := true
  /-- An Grund und Boden oder an noch nicht eingebrachten Erzeugnissen. -/
  anGrundOderErzeugnissen : Bool := true
  /-- Schaden an Sport- oder Golfplätzen (Abs 2 Satz 2, nur Wildschaden). -/
  sportOderGolfplatz : Bool := false
  /-- Der Geschädigte hat rechtmäßige Abwehrmaßnahmen unwirksam gemacht (Abs 5, nur Wildschaden). -/
  massnahmeUnwirksam : Bool := false
  /-- Der Geschädigte hat nachweislich angebotene zumutbare und wirksame Schutzmaßnahmen aus nicht nachvollziehbaren Gründen
      abgelehnt (Abs 5, nur Wildschaden). -/
  schutzmassnahmeAbgelehnt : Bool := false
  /-- Das Wild ist ganzjährig geschont (Abs 6 Satz 1, nur Wildschaden). -/
  ganzjaehrigGeschont : Bool := false
  /-- Innerhalb eines verordneten Schutzgebiets von einer Wildart verursacht, die Schutzgut ist und nicht bejagt werden darf
      (Abs 6 Satz 2, nur Wildschaden). -/
  schutzgebietSchutzgut : Bool := false
  deriving DecidableEq, Repr

/-- Gründe, aus denen kein Ersatz zusteht. -/
inductive Ausschluss where
  /-- § 63 Abs 2 Satz 2: Sport- oder Golfplatz. -/
  | sportOderGolfplatz
  /-- § 63 Abs 5: Maßnahmen unwirksam gemacht oder Schutzmaßnahmen abgelehnt. -/
  | massnahmeVereitelt
  /-- § 63 Abs 6 Satz 1: ganzjährig geschontes Wild. -/
  | ganzjaehrigGeschont
  /-- § 63 Abs 6 Satz 2: Schutzgebiet. -/
  | schutzgebiet
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 63. -/
inductive Ersatz where
  /-- Die oder der Jagdausübungsberechtigte ersetzt (mehrere zur ungeteilten Hand, Abs 4). -/
  | jagdausuebungsberechtigter
  /-- Kein Ersatz nach § 63, aus dem Grund `g`. -/
  | keinErsatz (g : Ausschluss)
  /-- Der Tatbestand liegt nicht vor (außerhalb des Jagdgebiets oder anderer Gegenstand); das heißt nicht, dass sonst nichts zu
      ersetzen wäre. -/
  | keinTatbestand
  deriving DecidableEq, Repr

/-- § 63 Abs 2, 3, 5 und 6: Wer ersetzt den Schaden? Beim Wildschaden gelten die Ausschlüsse in der Reihenfolge der Absätze. -/
def ersatz (s : Schaden) : Ersatz :=
  if !s.imJagdgebiet || !s.anGrundOderErzeugnissen then .keinTatbestand
  else match s.art with
    | .jagdschaden => .jagdausuebungsberechtigter
    | .wildschaden =>
        if s.sportOderGolfplatz then .keinErsatz .sportOderGolfplatz
        else if s.massnahmeUnwirksam || s.schutzmassnahmeAbgelehnt then .keinErsatz .massnahmeVereitelt
        else if s.ganzjaehrigGeschont then .keinErsatz .ganzjaehrigGeschont
        else if s.schutzgebietSchutzgut then .keinErsatz .schutzgebiet
        else .jagdausuebungsberechtigter

/-- § 64 Abs 1 bis 3: Kann ein Anteil des Wildschadens beim Rotwild- oder Schwarzwildjagdgebiet liegen? Voraussetzungen: Im
    geschädigten Gebiet hat das Wild keinen Einstand, die Schäden stammen nachweislich überwiegend vom Rotwild (oder Schwarzwild)
    und im Herkunftsgebiet wurden keine ausreichenden Vorkehrungen gegen das Auswechseln getroffen. Ob der Bescheid ergeht, ist
    Ermessen („kann“). -/
def rueckgriffMoeglich (keinEinstand ueberwiegendRotOderSchwarzwild keineVorkehrungen : Bool) : Bool :=
  keinEinstand && ueberwiegendRotOderSchwarzwild && keineVorkehrungen

/-- Beispiele: alle Ausgänge von `ersatz`, Schonzeit-Verbot. -/
example :
    ersatz { art := .wildschaden } = .jagdausuebungsberechtigter ∧
    ersatz { art := .jagdschaden } = .jagdausuebungsberechtigter ∧
    ersatz { art := .wildschaden, sportOderGolfplatz := true } = .keinErsatz .sportOderGolfplatz ∧
    ersatz { art := .wildschaden, schutzmassnahmeAbgelehnt := true } = .keinErsatz .massnahmeVereitelt ∧
    ersatz { art := .wildschaden, ganzjaehrigGeschont := true } = .keinErsatz .ganzjaehrigGeschont ∧
    ersatz { art := .wildschaden, schutzgebietSchutzgut := true } = .keinErsatz .schutzgebiet ∧
    ersatz { art := .wildschaden, imJagdgebiet := false } = .keinTatbestand ∧
    verbotenInSchonzeit true false false = true ∧ verbotenInSchonzeit false false false = false ∧
    verbotenInSchonzeit true true false = false ∧ verbotenInSchonzeit true true true = true := by
  decide

/-- Befund (§ 63 Abs 6 Satz 1): Beim Wildschaden durch ganzjährig geschontes Wild im Jagdgebiet an Grund und Boden ist der
    Ersatz ausgeschlossen, es sei denn, ein früherer Absatz greift schon (Sport- oder Golfplatz, vereitelte Schutzmaßnahme);
    nie haftet die oder der Jagdausübungsberechtigte. -/
theorem ganzjaehrig_geschont_kein_ersatz (s : Schaden) (h : s.art = .wildschaden)
    (hj : s.imJagdgebiet = true) (hg : s.anGrundOderErzeugnissen = true) (hs : s.ganzjaehrigGeschont = true) :
    ersatz s ≠ .jagdausuebungsberechtigter := by
  obtain ⟨a, i, g, sp, mu, sa, gg, sg⟩ := s
  simp only at h hj hg hs
  subst h hj hg hs
  cases sp <;> cases mu <;> cases sa <;> simp [ersatz]

/-- Befund (§ 63 Abs 5): Lehnt der Geschädigte zumutbare wirksame Schutzmaßnahmen ohne nachvollziehbaren Grund ab, geht der Anspruch
    auf Ersatz des Wildschadens verloren, auch wenn er die Maßnahmen nicht unwirksam gemacht hat (anders als nach dem Wortlaut des § 101 Abs 3
    NÖ JG; in NÖ regelt § 99 Abs 2 Satz 3 einen verwandten Fall). -/
theorem abgelehnte_schutzmassnahme_verliert :
    ersatz { art := .wildschaden, schutzmassnahmeAbgelehnt := true } = .keinErsatz .massnahmeVereitelt ∧
    ersatz { art := .jagdschaden, schutzmassnahmeAbgelehnt := true } = .jagdausuebungsberechtigter := by
  decide

/-- Befund (Vergleich mit § 1320 Abs 1 ABGB): Der Tierhalter, der die erforderliche Verwahrung beweist, haftet nicht
    (`ABGB.HaftungDritte.haftungTier`: `entfaellt`); die Jagdausübungsberechtigte ersetzt den Wildschaden dennoch, solange kein
    Ausschluss des § 63 greift. -/
theorem wildschaden_strenger_als_tierhalter :
    ABGB.HaftungDritte.haftungTier ⟨true, false, true, true⟩ = .entfaellt ∧
    ersatz { art := .wildschaden } = .jagdausuebungsberechtigter := by
  decide

/-- Befund (§ 64): Der Anteil beim Rotwildjagdgebiet ist nur möglich, wenn alle drei Voraussetzungen vorliegen. Das Fehlen
    ausreichender Vorkehrungen allein genügt nicht. -/
theorem wechselwild_rueckgriff_nur_bei_fehlenden_vorkehrungen (e u v : Bool)
    (h : rueckgriffMoeglich e u v = true) : v = true ∧ e = true ∧ u = true := by
  cases e <;> cases u <;> cases v <;> simp_all [rueckgriffMoeglich]

/-- Beispiele für § 64: möglich nur mit allen drei Voraussetzungen. -/
example : rueckgriffMoeglich true true true = true ∧ rueckgriffMoeglich true true false = false ∧
    rueckgriffMoeglich true false true = false := by
  decide

end AustrianLawLean.OoeJagdG.Wild
