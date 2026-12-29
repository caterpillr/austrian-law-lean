import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Ersatz von Wild- und Jagdschäden (§§ 54 bis 56)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Tiroler Jagdgesetz 2004 (Gesetzesnummer 10000088): § 54
(`LTI40047319`, ab 1. April 2022), § 55 (`LTI40037589`, ab 1. Oktober 2015), § 56 (`LTI40028281`). Frühere Fassung von § 54:
`LTI40037588` (ab 1. Oktober 2015), ohne die Ausnahme für ganzjährig geschonte Tiere.

Zitate:
* **§ 54 Abs 1:** „Soweit nicht besondere Vereinbarungen getroffen werden, hat der Jagdausübungsberechtigte dem Eigentümer, den
  Teilwald- und den Einforstungsberechtigten sowie den sonstigen Nutzungsberechtigten allen entstandenen Wild- und Jagdschaden zu
  ersetzen; den Wildschaden jedoch nur, soweit dieser von jagdbaren Tieren verursacht wurde, die nicht der ganzjährigen Schonung
  unterliegen.“
* **§ 55 Abs 4:** „Wildschäden an Haus- oder Nutztieren sind nur dann zu ersetzen, wenn dargetan ist, dass der Schaden
  eingetreten ist, obgleich alle zumutbaren Vorkehrungen gegen Wildschäden, mit denen ein ordentlicher Tierhalter seine Haus- oder
  Nutztiere zu schützen pflegt, vom Besitzer getroffen wurden.“
* **§ 55 Abs 5:** „Wenn der Geschädigte vom Jagdausübungsberechtigten zur Abwehr von Wildschäden rechtmäßig getroffene
  Maßnahmen unwirksam macht, geht sein Anspruch auf Ersatz des Wildschadens verloren.“
* **§ 56:** „Über den Ersatz von Wild- und Jagdschäden entscheiden die ordentlichen Gerichte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 55 und die frühere Fassung von § 54 gelten ab 1. Oktober 2015, die geltende Fassung von § 54 ab 1. April 2022. Die
Schlussbestimmungen (§§ 69 bis 73) enthalten keine Übergangsregel zum Schadenersatz. Vor dem 1. Oktober 2015: `none`.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Tir §54"` und `"TJG §55"`, Justiz: je 0 Treffer; Suchworte ‚Wildschaden Tirol
Jagdgesetz Baumschule Vorkehrungen‘: 0 Treffer), 25. Dezember 2026. Keine zitiert.

## Befunde

* **Seit April 2022 kein Ersatz für ganzjährig geschonte Tiere:** Für einen Schaden durch ein
  ganzjährig geschontes Tier gibt § 54 Abs 1 seit dem 1. April 2022 keinen Anspruch mehr; davor war „allen entstandenen“ Schaden zu
  ersetzen. Die Änderung nimmt im Modell nur Ansprüche weg (`novelle_2022_nur_enger`).
* **Keine Meldefrist in §§ 54 bis 56:** Anders als in Burgenland, der Steiermark und Vorarlberg nennen diese Paragraphen keine
  Frist zur Meldung an die Jagdausübungsberechtigte; das Modell hat darum keine.

## Nicht modelliert

* Die Verjährung nach § 1489 ABGB und das Verfahren vor den ordentlichen Gerichten (§ 56).
* Abweichende Vereinbarungen (§ 54 Abs 1) und ihr Inhalt: `none`.
* Maßnahmen zur Hintanhaltung von Wildschäden (§§ 52 bis 52d): Abschuss, Schutzmaßnahmen, Wolfsentnahme und Meldefristen
  stehen in `TirJagdG.Verhuetung`.
* Ob das Tier jagdbar ist und ganzjährig geschont (Verordnung), was ein ordentlicher Landwirt oder Tierhalter tut (Tatsachen und
  Wertungen).
* Schäden vor dem 1. Oktober 2015: `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 55 Tiroler Jagdgesetz 2004 | `novelle_2022_nur_enger`

namespace AustrianLawLean.TirJagdG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der ältesten modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2015, 10, 1⟩
/-- § 54 Abs 1 zweiter Halbsatz (ganzjährig geschonte Tiere). -/
def beginn2022 : Datum := ⟨2022, 4, 1⟩

/-- Verursacher. -/
inductive Verursacher where
  /-- Jagdschaden: durch die Ausübung der Jagd. -/
  | jagd
  /-- Wildschaden. -/
  | wild
  deriving DecidableEq, Repr

/-- Was beschädigt wurde; danach richten sich die besonderen Voraussetzungen des § 55 Abs 3 und 4. -/
inductive Gegenstand where
  /-- § 55 Abs 3: Obst-, Gemüse- und Ziergarten, Baumschule, Weinberg, Allee, einzeln stehende junge Bäume, Freilandpflanzungen
      von Garten- oder hochwertigen Handelsgewächsen. -/
  | gartenKultur
  /-- § 55 Abs 4: Haus- oder Nutztier. -/
  | hausOderNutztier
  /-- Jeder andere Schaden. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Der Sachverhalt. -/
structure Schaden where
  /-- Wild- oder Jagdschaden. -/
  verursacher : Verursacher
  /-- Beschädigter Gegenstand. -/
  gegenstand : Gegenstand
  /-- Besondere Vereinbarungen (§ 54 Abs 1). -/
  vereinbarung : Bool
  /-- Von einem jagdbaren Tier verursacht (nur Wildschaden). -/
  jagdbar : Bool
  /-- Das Tier unterliegt der ganzjährigen Schonung (nur Wildschaden). -/
  ganzjaehrigGeschont : Bool
  /-- Der Geschädigte hat rechtmäßig getroffene Abwehrmaßnahmen unwirksam gemacht (§ 55 Abs 5). -/
  massnahmeUnwirksam : Bool
  /-- § 55 Abs 3 und 4: Es ist dargetan, dass die Vorkehrungen getroffen waren. -/
  vorkehrungenDargetan : Wertung := .offen
  deriving DecidableEq, Repr

/-- §§ 54 und 55: Ist der Schaden vom Jagdausübungsberechtigten zu ersetzen? `none` vor dem 1. Oktober 2015 und bei besonderer
    Vereinbarung. Jagdschaden nach § 54 Abs 1 immer; § 55 Abs 3 bis 5 betreffen nur Wildschäden. -/
def ersatz (tag : Datum) (s : Schaden) : Option Wertung :=
  if Datum.lt tag geltungsbeginn || s.vereinbarung then none
  else some <| match s.verursacher with
    | .jagd => .ja
    | .wild =>
        if !s.jagdbar || (!Datum.lt tag beginn2022 && s.ganzjaehrigGeschont) || s.massnahmeUnwirksam then .nein
        else match s.gegenstand with
          | .sonstiges => .ja
          | .gartenKultur => s.vorkehrungenDargetan
          | .hausOderNutztier => s.vorkehrungenDargetan

/-- § 55 Abs 1 und 2: Schaden an Erzeugnissen, deren Wert sich erst zur Ernte bemessen lässt: der Verlust zur Erntezeit nach Abzug
    des ersparten Aufwands bis zur Ernte, gemindert um das, was Wiederanbau im selben Wirtschaftsjahr ausgleichen kann (Cent;
    nie unter 0). -/
def ernteschadenCent (verlust ersparterAufwand ausgleichDurchWiederanbau : Nat) : Nat :=
  verlust - ersparterAufwand - ausgleichDurchWiederanbau

/-! ## Sätze -/

/-- Seit dem 1. April 2022 gibt es für den Schaden durch ein ganzjährig geschontes Tier keinen Ersatz nach § 54 (ausgewiesen:
    entfaltet die Definition). -/
theorem geschont_seit_2022_nicht (tag : Datum) (s : Schaden) (h : Datum.lt tag geltungsbeginn = false) (hv : s.vereinbarung = false)
    (h22 : Datum.lt tag beginn2022 = false) (hw : s.verursacher = .wild) (hg : s.ganzjaehrigGeschont = true) :
    ersatz tag s = some .nein := by
  simp [ersatz, h, hv, h22, hw, hg]

/-- Zwischen dem 1. Oktober 2015 und dem 31. März 2022 war auch dieser Schaden zu ersetzen, wenn das Tier jagdbar war, der
    Geschädigte nichts vereitelt hatte und kein Fall des § 55 Abs 3 oder 4 vorlag (ausgewiesen: entfaltet die Definition). -/
theorem geschont_davor_ersetzt (tag : Datum) (s : Schaden) (h : Datum.lt tag geltungsbeginn = false) (hv : s.vereinbarung = false)
    (h22 : Datum.lt tag beginn2022 = true) (hw : s.verursacher = .wild) (hj : s.jagdbar = true)
    (hm : s.massnahmeUnwirksam = false) (hs : s.gegenstand = .sonstiges) : ersatz tag s = some .ja := by
  simp [ersatz, h, hv, h22, hw, hj, hm, hs]

/-- Wer die Abwehrmaßnahmen unwirksam macht, verliert den Anspruch auf Ersatz des Wildschadens, auch wenn alle Vorkehrungen
    getroffen waren (ausgewiesen: entfaltet die Definition). -/
theorem vereitelt_verliert (tag : Datum) (s : Schaden) (h : Datum.lt tag geltungsbeginn = false) (hv : s.vereinbarung = false)
    (hw : s.verursacher = .wild) (hm : s.massnahmeUnwirksam = true) : ersatz tag s = some .nein := by
  simp [ersatz, h, hv, hw, hm]

/-- Was nach der Fassung ab 1. April 2022 zu ersetzen ist, war bei gleichem Sachverhalt auch davor zu ersetzen. -/
theorem novelle_2022_nur_enger (alt neu : Datum) (s : Schaden) (ha : Datum.lt alt geltungsbeginn = false)
    (h1 : Datum.lt alt beginn2022 = true) (h2 : Datum.lt neu beginn2022 = false) (h : ersatz neu s = some .ja) :
    ersatz alt s = some .ja := by
  unfold ersatz at h ⊢
  cases hv : s.vereinbarung
  · cases hw : s.verursacher
    · simp [ha]
    · cases hj : s.jagdbar <;> cases hg : s.ganzjaehrigGeschont <;> cases hm : s.massnahmeUnwirksam <;>
        simp_all
  · simp [hv] at h

/-! ## Beispiele -/

/-- Ein Wildschaden an einer Wiese. -/
def musterSchaden : Schaden :=
  { verursacher := .wild, gegenstand := .sonstiges, vereinbarung := false, jagdbar := true, ganzjaehrigGeschont := false,
    massnahmeUnwirksam := false }

example :
    ersatz ⟨2026, 6, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2015, 10, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2015, 9, 30⟩ musterSchaden = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereinbarung := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with jagdbar := false } = some .nein ∧
    ersatz ⟨2022, 4, 1⟩ { musterSchaden with ganzjaehrigGeschont := true } = some .nein ∧
    ersatz ⟨2022, 3, 31⟩ { musterSchaden with ganzjaehrigGeschont := true } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .hausOderNutztier } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .hausOderNutztier, vorkehrungenDargetan := .nein } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .gartenKultur, vorkehrungenDargetan := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd, massnahmeUnwirksam := true, gegenstand := .gartenKultur } =
      some .ja := by
  decide

example : ernteschadenCent 100000 20000 30000 = 50000 ∧ ernteschadenCent 100000 120000 0 = 0 := by decide

example : ersatz ⟨2020, 6, 1⟩ musterSchaden = some .ja :=
  novelle_2022_nur_enger _ ⟨2026, 6, 1⟩ _ (by decide) (by decide) (by decide) (by decide)

/-- Anwendung der drei Sätze. -/
example : ersatz ⟨2026, 6, 1⟩ { musterSchaden with ganzjaehrigGeschont := true } = some .nein :=
  geschont_seit_2022_nicht _ _ (by decide) rfl (by decide) rfl rfl
example : ersatz ⟨2020, 6, 1⟩ { musterSchaden with ganzjaehrigGeschont := true } = some .ja :=
  geschont_davor_ersetzt _ _ (by decide) rfl (by decide) rfl rfl rfl rfl
example : ersatz ⟨2026, 6, 1⟩ { musterSchaden with massnahmeUnwirksam := true } = some .nein :=
  vereitelt_verliert _ _ (by decide) rfl rfl rfl

end AustrianLawLean.TirJagdG.Wildschaden
