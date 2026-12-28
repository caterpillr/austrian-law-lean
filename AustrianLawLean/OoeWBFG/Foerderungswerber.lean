import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Wohnbauförderungsgesetz 1993: Förderungswerber (§ 7 Abs 1 und 1a)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Wohnbauförderungsgesetz 1993 (Gesetzesnummer 10000366), abgefragt am
14. Dezember 2026. § 7 in der Fassung mit LGBl. Nr. 91/2021 und 98/2017 (Dokumentnummer `LOO40022900`, geltend ab
8. September 2021).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 7 Abs 1 (`LOO40022900`):** „Eine Förderung kann gewährt werden: 1. Personen für die Errichtung von Wohnungen,
  Wohnhäusern, Eigenheimen und Reihenhäusern, wenn sie zum Zeitpunkt der Einbringung ihrer Ansuchen förderbare Personen
  sind; 2. gemeinnützigen Bauvereinigungen, Gemeinden oder privaten Bauträgern für die Errichtung von Wohnungen,
  Wohnhäusern, Eigenheimen, Reihenhäusern und Wohnheimen, wobei geförderte Wohnungen, Wohnhäuser, Eigenheime und
  Reihenhäuser nur an förderbare Personen überlassen werden dürfen, wobei die Voraussetzungen des § 6 Abs. 9 durch den
  Besitz des Aufenthaltstitels „Daueraufenthalt EU“ als erfüllt gelten.“
* **§ 7 Abs 1a (`LOO40022900`):** „Werden Förderungen nach Abs. 1 gewährt, gelten die in der Verordnung gemäß § 33 Abs. 1
  Z 11 festgesetzten Einkommensgrenzen nicht bei einem Eigentumserwerb durch einen Verwandten in gerader Linie
  einschließlich der Wahlkinder.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Hinweis zum Wortlaut: Abs 1 sagt „kann gewährt werden“. Die Förderung ist also im Ermessen, auch wenn der Werber
zu den genannten Personen gehört. Das Modell macht daraus `Wertung.offen`, nie `ja`.

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur "Wohnbauförderungsgesetz"` bei `Lvwg` und `Vwgh`, `"Wohnbauförderung"` bei
`Vwgh`, `Lvwg` und `Justiz`: keine Treffer. Der Satz zum Ermessen beruht auf dem Wortlaut („kann“), nicht auf einer
Entscheidung.

## Befunde

* **Ermessen statt Anspruch** (`ergebnis_nie_ja`): Nach dem Wortlaut („kann gewährt werden“) ist keine Konstellation
  durch § 7 Abs 1 allein ein Anspruch. Der Satz beweist nur, dass `ergebnis` nie `ja` ist (er folgt unmittelbar aus der Definition, ausgewiesen); dass die
  Förderung bei erfüllter Werbervoraussetzung `offen` bleibt, zeigen die Beispiele, kein Satz.
* **Wohnheime sind nur für Z 2 genannt** (`natuerlich_kein_wohnheim`): Natürliche Personen (Z 1) kommen nur für Wohnungen,
  Wohnhäuser, Eigenheime und Reihenhäuser in Frage, nicht für Wohnheime (nur `inAbs1`, ausgewiesen; ob Förderbarkeit hinzukommt, prüft der Satz nicht).
* **Lesart zur Überlassungsregel** (`ueberlassung_nein_bei_verstoss`): Der `wobei`-Satz von Z 2 verlangt die Überlassung
  an förderbare Personen für Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser, nicht für Wohnheime. Das Modell liest
  ihn als Voraussetzung der Förderung: Ist die Überlassung dort nicht gesichert, ergibt sich `nein`. Der Wortlaut sagt nicht ausdrücklich, dass die Förderung deswegen
  versagt wird; das ist eine Lesart.
* **Verwandtenerwerb hebt die Einkommensgrenze auf** (`verwandter_eigentumserwerb_ohne_grenze`): Abs 1a nimmt nur den
  Eigentumserwerb durch Verwandte in gerader Linie (einschließlich Wahlkinder) aus. Miete durch Verwandte bleibt
  unter der Grenze (nur durch zwei Beispiele belegt, kein Satz für alle Fälle). Der Satz `verwandter_eigentumserwerb_ohne_grenze`
  folgt unmittelbar aus `einkommensgrenzeAnwendbar` (ausgewiesen).

## Nicht modelliert

* Die Einkommensgrenzen selbst: Sie stehen in der Verordnung nach § 33 Abs 1 Z 11 und sind hier nicht als Zahl modelliert.
  Das Modell sagt nur, ob die Grenze überhaupt anzuwenden ist (`einkommensgrenzeAnwendbar`).
* Der Begriff „förderbare Person“ (§ 6 Abs 9 und § 2 Z 13) und die Gleichstellung mit dem Aufenthaltstitel „Daueraufenthalt
  EU“: hier Tatsache (`foerderbar`), gerechnet in `OoeWBFG.FoerderbarePerson` und `OoeWBFG.Voraussetzungen`.
* Die Ausnahmen für Träger nach dem Oö. Chancengleichheitsgesetz und dem Oö. Sozialhilfegesetz (§ 7 Abs 1b und 1c) im Einzelnen; das Modell nimmt nur die Tatsache `ueberlassungAbweichend1bc` entgegen.
* § 7 Abs 2 bis 5 (soziale Vergabekriterien bei Mietwohnungen, Nachweis von Eigentum oder Baurecht und des
  Belastungsverbots, Mängel gemeinnütziger Bauvereinigungen, Ausnahmen für Gemeinden und Eigenheime): Sie können eine
  Förderung zusätzlich ausschließen; das Modell gibt bei erfüllter Werbervoraussetzung deshalb nur `offen` aus.
* Die Förderungshöhe, die Richtlinien und die Wohnungsgrößen. Wohnbeihilfe und Pflichten nach der Zusicherung
  (§§ 23 bis 25, 27): `OoeWBFG.Beihilfe`; Veräußerungsverbot, Kündigung und Fälligstellung (§§ 28 bis 30, 34):
  `OoeWBFG.Kuendigung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1, 1a Oö. WBFG 1993 | `ergebnis_nie_ja`, `verwandter_eigentumserwerb_ohne_grenze`

namespace AustrianLawLean.OoeWBFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer Förderungswerber sein kann (§ 7 Abs 1 Z 1 und Z 2). -/
inductive Werber where
  /-- § 7 Abs 1 Z 1: Personen (natürliche Personen), die zum Zeitpunkt der Einbringung förderbare Personen sind. -/
  | natuerlichePerson
  /-- § 7 Abs 1 Z 2: gemeinnützige Bauvereinigungen. -/
  | gemeinnuetzigeBauvereinigung
  /-- § 7 Abs 1 Z 2: Gemeinden. -/
  | gemeinde
  /-- § 7 Abs 1 Z 2: private Bauträger. -/
  | privaterBautraeger
  deriving DecidableEq, Repr

/-- Welches Vorhaben gefördert werden soll (§ 7 Abs 1 Z 1 und 2). -/
inductive Vorhaben where
  /-- Wohnungen. -/
  | wohnungen
  /-- Wohnhäuser. -/
  | wohnhaeuser
  /-- Eigenheime. -/
  | eigenheime
  /-- Reihenhäuser. -/
  | reihenhaeuser
  /-- Wohnheime (nur für Z 2 genannt). -/
  | wohnheime
  deriving DecidableEq, Repr

/-- Art des Erwerbs, der in § 7 Abs 1a nur für den Eigentumserwerb ausgenommen ist. -/
inductive Erwerbsart where
  /-- Eigentumserwerb (Kauf, Schenkung oder Erbgang des Eigentums an der Wohnung oder dem Haus). -/
  | eigentumserwerb
  /-- Miete oder eine andere Nutzung ohne Eigentumserwerb. -/
  | miete
  deriving DecidableEq, Repr

/-- Ein Fall. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. -/
structure Fall where
  werber : Werber
  vorhaben : Vorhaben
  /-- Tatsache: die Person ist im Zeitpunkt der Einbringung förderbar (§ 7 Abs 1 Z 1). -/
  foerderbar : Bool
  /-- Tatsache: die geförderten Objekte werden nur an förderbare Personen überlassen (§ 7 Abs 1 Z 2, nur für Z 2). -/
  ueberlassungAnFoerderbare : Bool
  /-- Tatsache: Überlassung an einen Träger nach dem Oö. Chancengleichheitsgesetz oder dem Oö. Sozialhilfegesetz 1998
      (§ 7 Abs 1b, 1c „Abweichend von Abs. 1 Z 2“); die Voraussetzungen im Einzelnen prüft das Modell nicht. -/
  ueberlassungAbweichend1bc : Bool
  erwerbsart : Erwerbsart
  /-- Tatsache: Verwandter in gerader Linie einschließlich der Wahlkinder (§ 7 Abs 1a). -/
  verwandterInGeraderLinie : Bool
  deriving Repr

/-- § 7 Abs 1: Ist der Werber für das Vorhaben genannt? Natürliche Personen nicht für Wohnheime (Z 1). -/
def inAbs1 : Werber → Vorhaben → Bool
  | .natuerlichePerson, .wohnheime => false
  | _, _ => true

/-- § 7 Abs 1a: Die Einkommensgrenzen der Verordnung gelten nicht beim Eigentumserwerb durch einen Verwandten in
    gerader Linie (einschließlich Wahlkinder). Sonst gelten sie. -/
def einkommensgrenzeAnwendbar (f : Fall) : Bool :=
  match f.erwerbsart, f.verwandterInGeraderLinie with
  | .eigentumserwerb, true => false
  | _, _ => true

/-- § 7 Abs 1 Z 2 `wobei`-Satz (Lesart): Wohnungen, Wohnhäuser, Eigenheime und Reihenhäuser werden nur an förderbare
    Personen überlassen. Abweichend davon erlauben Abs 1b und 1c die Überlassung an einen Träger nur für ‚geförderte
    Wohnungen oder Wohnhäuser‘, nicht für Eigenheime und Reihenhäuser. Für Wohnheime gilt die Regel nicht. -/
def ueberlassungOk (f : Fall) : Bool :=
  match f.vorhaben with
  | .wohnheime => true
  | .wohnungen | .wohnhaeuser => f.ueberlassungAnFoerderbare || f.ueberlassungAbweichend1bc
  | .eigenheime | .reihenhaeuser => f.ueberlassungAnFoerderbare

/-- Ergebnis für die Förderungsfrage nach § 7 Abs 1. Der Werber fällt nicht unter Abs 1: `nein`. Natürliche Person
    ohne Förderbarkeit: `nein`. Gemeinde, Bauvereinigung oder Bauträger ohne Überlassung an förderbare Personen, bei
    Wohnungen, Wohnhäusern, Eigenheimen und Reihenhäusern (Z 2, Wohnheime sind im `wobei`-Satz nicht genannt): `nein`
    (Lesart, siehe `ueberlassungOk`; Abs 1b und 1c nur als Tatsache `ueberlassungAbweichend1bc`). Sonst: `offen`, weil
    die Förderung im Ermessen liegt („kann“) und Abs 2 bis 5 nicht geprüft sind. -/
def ergebnis (f : Fall) : Wertung :=
  if inAbs1 f.werber f.vorhaben = false then .nein
  else
    match f.werber with
    | .natuerlichePerson => if f.foerderbar then .offen else .nein
    | _ => if ueberlassungOk f then .offen else .nein

/-! ## Beispiele -/

/-- Eine förderbare Person baut ein Eigenheim, Erwerb durch Miete, keine Verwandten. -/
def beispielFoerderbareMiete : Fall :=
  { werber := .natuerlichePerson, vorhaben := .eigenheime, foerderbar := true,
    ueberlassungAnFoerderbare := true, ueberlassungAbweichend1bc := false, erwerbsart := .miete, verwandterInGeraderLinie := false }

/-- Wie `beispielFoerderbareMiete`, aber nicht förderbar. -/
def beispielNichtFoerderbar : Fall :=
  { beispielFoerderbareMiete with foerderbar := false }

/-- Eltern übertragen ihrem Kind das Eigentum an einem Eigenheim: Verwandter in gerader Linie, Eigentumserwerb. -/
def beispielElternEigentum : Fall :=
  { beispielFoerderbareMiete with erwerbsart := .eigentumserwerb, verwandterInGeraderLinie := true }

/-- Wie `beispielElternEigentum`, aber Miete statt Eigentumserwerb: die Grenze bleibt. -/
def beispielElternMiete : Fall :=
  { beispielElternEigentum with erwerbsart := .miete }

/-- Eine gemeinnützige Bauvereinigung baut Wohnheime, nur an förderbare Personen überlassen. -/
def beispielBauvereinigungWohnheim : Fall :=
  { werber := .gemeinnuetzigeBauvereinigung, vorhaben := .wohnheime, foerderbar := false,
    ueberlassungAnFoerderbare := true, ueberlassungAbweichend1bc := false, erwerbsart := .miete, verwandterInGeraderLinie := false }

/-- Ein privater Bauträger, der die Wohnungen nicht nur an förderbare Personen überlässt (Lesart: nein). -/
def beispielPrivatOhneUeberlassung : Fall :=
  { werber := .privaterBautraeger, vorhaben := .wohnungen, foerderbar := false,
    ueberlassungAnFoerderbare := false, ueberlassungAbweichend1bc := false, erwerbsart := .miete, verwandterInGeraderLinie := false }

/-- Wohnheim einer Bauvereinigung ohne Überlassung: Wohnheime sind im `wobei`-Satz nicht genannt, die Regel gilt nicht. -/
def beispielWohnheimOhneUeberlassung : Fall :=
  { werber := .gemeinnuetzigeBauvereinigung, vorhaben := .wohnheime, foerderbar := false,
    ueberlassungAnFoerderbare := false, ueberlassungAbweichend1bc := false, erwerbsart := .miete, verwandterInGeraderLinie := false }

/-- Abs 1b und 1c nennen nur Wohnungen und Wohnhäuser: Überlassung an einen Träger genügt bei Wohnungen, nicht bei
    Reihenhäusern. -/
example : ergebnis { beispielPrivatOhneUeberlassung with ueberlassungAbweichend1bc := true } = .offen ∧
    ergebnis { beispielPrivatOhneUeberlassung with vorhaben := .reihenhaeuser, ueberlassungAbweichend1bc := true } = .nein := by
  decide

/-! ## Sätze -/

/-- Nicht-Leerheit der Ausgänge: `offen`, `nein` je vorkommend (`ja` gibt es in § 7 Abs 1 nicht: Ermessen). -/
theorem beispiele_erreichen_offen_und_nein :
    ergebnis beispielFoerderbareMiete = .offen ∧ ergebnis beispielNichtFoerderbar = .nein := by
  decide

/-- Die Förderung ist im Ermessen (Wortlaut „kann“): kein Fall ergibt durch Abs 1 allein `ja`. -/
theorem ergebnis_nie_ja (f : Fall) : ergebnis f ≠ .ja := by
  unfold ergebnis
  repeat' split
  all_goals simp

/-- Ohne Förderbarkeit einer natürlichen Person gibt es keine Förderung (`nein`, nicht `offen`). -/
theorem natuerlich_nicht_foerderbar (f : Fall) (h1 : f.werber = .natuerlichePerson) (h2 : f.foerderbar = false) :
    ergebnis f = .nein := by
  unfold ergebnis
  simp [h1, h2]

/-- Natürliche Personen kommen nicht für Wohnheime in Frage, auch wenn sie förderbar sind (§ 7 Abs 1 Z 1). -/
theorem natuerlich_kein_wohnheim : inAbs1 .natuerlichePerson .wohnheime = false ∧ inAbs1 .gemeinde .wohnheime = true := by
  decide

/-- Abs 1a: Eigentumserwerb durch einen Verwandten in gerader Linie hebt die Einkommensgrenze auf. -/
theorem verwandter_eigentumserwerb_ohne_grenze (f : Fall) (h1 : f.erwerbsart = .eigentumserwerb)
    (h2 : f.verwandterInGeraderLinie = true) : einkommensgrenzeAnwendbar f = false := by
  unfold einkommensgrenzeAnwendbar
  simp [h1, h2]

/-- Abs 1a gilt nur für den Eigentumserwerb: Miete durch einen Verwandten bleibt unter der Grenze. -/
theorem verwandter_miete_mit_grenze : einkommensgrenzeAnwendbar beispielElternMiete = true ∧
    einkommensgrenzeAnwendbar beispielElternEigentum = false := by
  decide

/-- Lesart zu Z 2 an Beispielen: ohne Überlassung an förderbare Personen gibt es für einen privaten Bauträger bei
    Wohnungen kein `offen` mehr, sondern `nein`. Für ein Wohnheim greift die Überlassungsregel nicht (`offen`), auch
    ohne Überlassung. Nur Beispiele, keine allgemeine Aussage. -/
theorem ueberlassung_nein_bei_verstoss : ergebnis beispielPrivatOhneUeberlassung = .nein ∧
    ergebnis beispielBauvereinigungWohnheim = .offen ∧
    ergebnis beispielWohnheimOhneUeberlassung = .offen := by
  decide

end AustrianLawLean.OoeWBFG.Foerderungswerber
