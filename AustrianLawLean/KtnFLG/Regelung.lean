import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Regelung, Wirtschaftsplan, Haushalt, Waldzusammenlegung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer `10000074`), geltende Fassung, abgerufen am
27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 43 (`LKT12000592`), § 44 (`LKT12000593`), § 73 (`LKT40009051`), § 85
(`LKT40009054`), § 91 (`LKT12000640`).

Wortlaut (Auszug):

* § 85 Abs 3: „wenn mindestens ein Zehntel der gemeinschaftlichen Nutzungsberechtigten die Einleitung des Verfahrens
  begehrt. Sind weniger als zehn gemeinschaftlich Nutzungsberechtigte vorhanden, so genügt die Antragstellung eines
  derselben.“
* § 85 Abs 6: „Das Regelungsverfahren ist von Amts wegen hinsichtlich aller Gemeinschaftsalpen einzuleiten.“
* § 91 Abs 1: „Ist der forstliche Gemeinschaftsbesitz nicht größer als 50 Hektar oder ist der gesamte
  Haubarkeitsdurchschnittszuwachs nicht höher als 100 Festmeter oder sind die gemeinschaftlichen Alm- oder
  Weidegrundstücke nicht größer als 50 Hektar und ist der nachhaltige Ertrag dieser Grundstücke nicht höher als 200 Zentner
  Mittelheu, so kann die Aufstellung eines Wirtschaftsplanes nach den Bestimmungen des § 90 entfallen.“
* § 73 Abs 4a: „die im gemeinsamen Haushalt lebenden“ Ehegatten, eingetragenen Partner, „Verwandten in gerader Linie und
  Verwandten zweiten, dritten und vierten Grades in der Seitenlinie“, „Verschwägerten in gerader Linie und Verschwägerten
  zweiten Grades in der Seitenlinie“, Wahl- und Pflegeverhältnisse, Lebensgemeinschaften samt deren Kindern und Enkeln.
* § 43 Abs 2: „Das Flächenausmaß des Wirtschaftswaldes darf durch das Zusammenlegungsverfahren nur mit Zustimmung der
  Partei um mehr als 50 v. H. geändert werden.“
* § 44 Abs 1 und 2: „An Stelle eines Zusammenlegungsverfahrens kann ein Flurbereinigungsverfahren durchgeführt werden,
  wenn dadurch“ die Verhältnisse in einem kleineren Gebiet, bei weniger Betrieben oder durch einzelne Maßnahmen verbessert
  werden oder eine Zwischenlösung erreicht wird; „kann weiters durchgeführt werden, um Maßnahmen, die auf Grund anderer
  gesetzlicher Vorschriften der Bodenreform oder im öffentlichen Interesse getroffen werden, vorzubereiten, zu unterstützen
  oder ihre nachteiligen Folgen zu beseitigen“.

## Geltungsbeginn

§§ 43, 44 und 91 gelten laut RIS seit der Stammfassung. § 85 gilt in dieser Fassung seit dem 1. Jänner 2014; Abs 3 und 6
lauteten am 31. Dezember 2013 (`LKT40007435`) gleich. § 73 Abs 4a steht auch in der Fassung bis 31. Dezember 2013
(`LKT40007434`) in diesem Wortlaut. Fassungen vor der bis 31. Dezember 2013 geltenden sind nicht verglichen: Die
Funktionen zu § 73 Abs 4a und § 85 geben deshalb vor dem 1. Jänner 2014 `none`; die zu §§ 43, 44 und 91 haben keinen Stichtag.

## Lesarten

* **§ 91 Abs 1, Bindung von „und“ und „oder“:** Der Satz verknüpft Waldfläche, Zuwachs und Alm (Fläche **und** Ertrag) mit
  „oder“. Das Modell liest den Wald so, dass eine der beiden Grenzen genügt, die Alm so, dass beide gelten müssen. Hat die
  Gemeinschaft beides und erfüllt nur ein Teil die Grenzen, sagt der Satz nicht, ob der Wirtschaftsplan auch für den anderen
  Teil entfällt (nach dem „oder“ alles, nur der kleine Teil oder nichts): `offen`.
* **Zehntel (§ 85 Abs 3):** mindestens ein Zehntel, ohne Rundung. Unter zehn Berechtigten genügt einer.
* **Gerade Linie (§ 73 Abs 4a):** jeder Grad. Seitenlinie nur die genannten Grade.
* **§ 43 Abs 2:** „um mehr als 50 v. H.“ wird in beide Richtungen gelesen (Zunahme und Abnahme), bezogen auf das frühere
  Ausmaß. Ohne früheres Ausmaß ist der Vomhundertsatz nicht bestimmt (`none`).

## Befunde

* Die Gesamtfläche einer Waldgemeinschaft allein über 50 ha schließt den Verzicht auf den Wirtschaftsplan nicht aus, wenn
  der Zuwachs höchstens 100 Festmeter beträgt (`zuwachs_allein_genuegt`).
* Eine Änderung um genau die Hälfte braucht keine Zustimmung (`haelfte_ohne_zustimmung`).

## Nicht modelliert

* § 85 Abs 1, 4 (vereinfachtes Verfahren) und 5 (Gründe von Amts wegen: Wertungen), §§ 86 bis 90, 92 und 94.
* § 91 Abs 2 (Verhältnis der Verbesserungskosten: Wertung).
* § 73 Abs 3 und 4 (Bemessung des Haus- und Gutsbedarfs).
* §§ 36 bis 42 und §§ 45, 46.

-- Stand der Rechtsprechungssuche: siehe `reviews/2026-12-27-ktnflg-teilung-regelung.md`.
-/

-- Modultabelle: §§ 43, 44, 73 Abs 4a, 85, 91 K-FLG (Antrag auf Regelung, Verzicht auf den Wirtschaftsplan, Haushaltsangehörige, Wirtschaftswald) | `ein_zehntel_grenze`, `zuwachs_allein_genuegt`, `alm_beide_grenzen`, `haelfte_ohne_zustimmung`

namespace AustrianLawLean.KtnFLG.Regelung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 85 Abs 3 und 6: Einleitung des Regelungsverfahrens -/

/-- § 85 Abs 3: Antrag auf Regelung: mindestens ein Zehntel der Nutzungsberechtigten; bei weniger als zehn genügt einer.
`none` bei unmöglichen Zahlen und vor dem 1. Jänner 2014. `stichtag` als `jjjjmmtt`. -/
def regelungsantragGenuegt (stichtag berechtigte antragsteller : Nat) : Option Bool :=
  if stichtag < 20140101 ∨ berechtigte < antragsteller then none
  else some (decide (0 < antragsteller ∧ (berechtigte < 10 ∨ berechtigte ≤ 10 * antragsteller)))

theorem ein_zehntel_grenze :
    regelungsantragGenuegt 20260101 100 10 = some true ∧ regelungsantragGenuegt 20260101 100 9 = some false ∧
    regelungsantragGenuegt 20260101 101 10 = some false ∧ regelungsantragGenuegt 20260101 101 11 = some true ∧
    regelungsantragGenuegt 20260101 9 1 = some true ∧ regelungsantragGenuegt 20260101 11 1 = some false ∧
    regelungsantragGenuegt 20260101 9 0 = some false := by decide

/-- Mit mindestens einem Antragsteller und höchstens zehn Berechtigten reicht der Antrag immer. -/
theorem bis_zehn_genuegt_einer (n a : Nat) (hn : n ≤ 10) (ha : 0 < a) (h : a ≤ n) :
    regelungsantragGenuegt 20260101 n a = some true := by
  unfold regelungsantragGenuegt
  rw [ite_eq_right (by omega)]
  congr 1
  rw [decide_eq_true_eq]
  omega

example : regelungsantragGenuegt 20260101 10 1 = some true := bis_zehn_genuegt_einer 10 1 (by decide) (by decide) (by decide)
example : regelungsantragGenuegt 20140101 9 1 = some true ∧ regelungsantragGenuegt 20131231 9 1 = none := by decide

/-- § 85 Abs 6: Gemeinschaftsalpen werden von Amts wegen geregelt. `none` auch vor dem 1. Jänner 2014. -/
def amtswegigWegenAlpe (stichtag : Nat) (gemeinschaftsalpe : Bool) : Option Bool :=
  if 20140101 ≤ stichtag ∧ gemeinschaftsalpe = true then some true else none

example : amtswegigWegenAlpe 20140101 true = some true := by decide
/-- Ohne Alpe folgt aus Abs 6 nichts (Abs 5 nennt andere Gründe). -/
example : amtswegigWegenAlpe 20260101 false = none := by decide
example : amtswegigWegenAlpe 20131231 true = none := by decide

/-! ## § 91 Abs 1: Verzicht auf den Wirtschaftsplan -/

/-- Forstlicher Gemeinschaftsbesitz: Fläche in Ar (100 Ar = 1 ha) und Haubarkeitsdurchschnittszuwachs in Festmetern. -/
structure Forst where
  flaecheAr : Nat
  zuwachsFm : Nat

/-- Alm- oder Weidegrundstücke: Fläche in Ar und nachhaltiger Ertrag in Zentnern Mittelheu. -/
structure Alm where
  flaecheAr : Nat
  ertragZentner : Nat

/-- Forst: nicht größer als 50 ha oder Zuwachs nicht höher als 100 Festmeter. -/
def forstKlein (f : Forst) : Bool := decide (f.flaecheAr ≤ 5000 ∨ f.zuwachsFm ≤ 100)

/-- Alm: nicht größer als 50 ha **und** Ertrag nicht höher als 200 Zentner. -/
def almKlein (a : Alm) : Bool := decide (a.flaecheAr ≤ 5000 ∧ a.ertragZentner ≤ 200)

/-- § 91 Abs 1: Kann die Aufstellung eines Wirtschaftsplanes nach § 90 entfallen? (Befugnis, „kann“.) `none`: weder Forst
noch Alm angegeben. -/
def wirtschaftsplanEntbehrlich (forst : Option Forst) (alm : Option Alm) : Option Wertung :=
  match forst, alm with
  | none, none => none
  | some f, none => some (Wertung.ofBool (forstKlein f))
  | none, some a => some (Wertung.ofBool (almKlein a))
  | some f, some a =>
    some (if forstKlein f && almKlein a then .ja else if !forstKlein f && !almKlein a then .nein else .offen)

theorem zuwachs_allein_genuegt :
    wirtschaftsplanEntbehrlich (some ⟨9000, 100⟩) none = some .ja ∧
    wirtschaftsplanEntbehrlich (some ⟨9000, 101⟩) none = some .nein ∧
    wirtschaftsplanEntbehrlich (some ⟨5000, 900⟩) none = some .ja ∧
    wirtschaftsplanEntbehrlich (some ⟨5001, 900⟩) none = some .nein := by decide

theorem alm_beide_grenzen :
    wirtschaftsplanEntbehrlich none (some ⟨5000, 200⟩) = some .ja ∧
    wirtschaftsplanEntbehrlich none (some ⟨5000, 201⟩) = some .nein ∧
    wirtschaftsplanEntbehrlich none (some ⟨5001, 100⟩) = some .nein := by decide

/-- **Befund:** Bei gemischtem Besitz, von dem nur ein Teil klein ist, gibt das Modell keine Antwort. -/
theorem gemischt_offen :
    wirtschaftsplanEntbehrlich (some ⟨100, 10⟩) (some ⟨9000, 900⟩) = some .offen ∧
    wirtschaftsplanEntbehrlich (some ⟨9000, 900⟩) (some ⟨100, 10⟩) = some .offen ∧
    wirtschaftsplanEntbehrlich (some ⟨100, 10⟩) (some ⟨100, 10⟩) = some .ja ∧
    wirtschaftsplanEntbehrlich (some ⟨9000, 900⟩) (some ⟨9000, 900⟩) = some .nein := by decide

example : wirtschaftsplanEntbehrlich none none = none := by decide

/-! ## § 73 Abs 4a: Haushalt einer Familie -/

/-- Verhältnis zur Partei (§ 73 Abs 4a). `grad` zählt wie im Familienrecht. -/
inductive Verhaeltnis where
  | ehegatte
  | eingetragenerPartner
  | verwandtGerade (grad : Nat)
  | verwandtSeite (grad : Nat)
  | verschwaegertGerade (grad : Nat)
  | verschwaegertSeite (grad : Nat)
  | wahlOderPflege
  | lebensgefaehrte
  /-- Kind oder Enkel des Lebensgefährten oder umgekehrt -/
  | kindOderEnkelDesLebensgefaehrten
  | sonstige

/-- § 73 Abs 4a: Zählt die Person zum Haushalt der Familie? Sie muss im gemeinsamen Haushalt leben.
`none` vor dem 1. Jänner 2014. `v` ist eine andere Person als die Partei; für `sonstige` mit gemeinsamem Haushalt `none`,
weil der Text die Aufzählung nicht ausdrücklich abschließt. -/
def haushaltsmitglied (stichtag : Nat) (gemeinsamerHaushalt : Bool) (v : Verhaeltnis) : Option Bool :=
  if stichtag < 20140101 then none
  else if gemeinsamerHaushalt = false then some false
  else match v with
    | .ehegatte | .eingetragenerPartner | .wahlOderPflege | .lebensgefaehrte
    | .kindOderEnkelDesLebensgefaehrten => some true
    | .verwandtGerade g => some (decide (1 ≤ g))
    | .verwandtSeite g => some (decide (2 ≤ g ∧ g ≤ 4))
    | .verschwaegertGerade g => some (decide (1 ≤ g))
    | .verschwaegertSeite g => some (decide (g = 2))
    | .sonstige => none

theorem seitenlinie_bis_vierten_grad :
    haushaltsmitglied 20260101 true (.verwandtSeite 4) = some true ∧ haushaltsmitglied 20260101 true (.verwandtSeite 5) = some false ∧
    haushaltsmitglied 20260101 true (.verschwaegertSeite 2) = some true ∧ haushaltsmitglied 20260101 true (.verschwaegertSeite 3) = some false ∧
    haushaltsmitglied 20260101 true (.verwandtGerade 7) = some true ∧ haushaltsmitglied 20260101 true .sonstige = none := by decide

theorem ohne_gemeinsamen_haushalt (v : Verhaeltnis) : haushaltsmitglied 20260101 false v = some false := by
  simp [haushaltsmitglied]

example : haushaltsmitglied 20260101 false .ehegatte = some false := ohne_gemeinsamen_haushalt .ehegatte
example : haushaltsmitglied 20131231 true .ehegatte = none := by decide
example : haushaltsmitglied 20140101 true .ehegatte = some true := by decide

/-! ## §§ 43 und 44: Waldzusammenlegung und Flurbereinigung -/

/-- § 43 Abs 2: Braucht die Änderung des Flächenausmaßes des Wirtschaftswaldes die Zustimmung der Partei? `altAr`, `neuAr`
in Ar; gemeint ist nur Wirtschaftswald (ohne besondere forstrechtliche Beschränkungen, kein Waldboden außer Ertrag, § 43 Abs 2
Satz 2). `none` ohne früheres Ausmaß. -/
def waldAenderungZustimmungNoetig (altAr neuAr : Nat) : Option Bool :=
  if altAr = 0 then none
  else some (decide (altAr < 2 * (neuAr - altAr) ∨ altAr < 2 * (altAr - neuAr)))

theorem haelfte_ohne_zustimmung :
    waldAenderungZustimmungNoetig 1000 1500 = some false ∧ waldAenderungZustimmungNoetig 1000 1501 = some true ∧
    waldAenderungZustimmungNoetig 1000 500 = some false ∧ waldAenderungZustimmungNoetig 1000 499 = some true ∧
    waldAenderungZustimmungNoetig 0 500 = none := by decide

/-- § 44 Abs 1 und 2: Liegen die Voraussetzungen der Flurbereinigung statt der Zusammenlegung vor? Befugnis („kann“).
Die vier Gründe sind Wertungen. -/
def flurbereinigungMoeglich (kleinesGebiet zwischenloesung andereBodenreform oeffentlich : Wertung) : Wertung :=
  Wertung.oder kleinesGebiet (Wertung.oder zwischenloesung (Wertung.oder andereBodenreform oeffentlich))

theorem flurbereinigung_ein_grund_genuegt (a b c : Wertung) : flurbereinigungMoeglich .ja a b c = .ja := by
  cases a <;> cases b <;> cases c <;> rfl

theorem flurbereinigung_ohne_grund : flurbereinigungMoeglich .nein .nein .nein .nein = .nein := by decide

end AustrianLawLean.KtnFLG.Regelung
