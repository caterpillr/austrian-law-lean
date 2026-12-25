import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Förderungswerber (§ 7 Abs 1 bis 3 und 5)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer 20000948), abgefragt am
14. Dezember 2026. § 7 in der Fassung mit LGBl. Nr. 106/2016 (Dokumentnummer `LST40020308`, geltend seit 1. September 2016).
§ 6 (Gesamtbaukosten, `LST40014106`, LGBl. Nr. 38/1994 und 75/1998) wird nur als Begriff zitiert.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 7 Abs 1 (`LST40020308`):** „Förderungen dürfen nur gewährt werden: 1. für die Errichtung von Eigentumswohnungen in
  Bauvorhaben mit mindestens 3 Wohnungen: a) Gemeinden, b) gemeinnützigen Bauvereinigungen gemäß dem
  Wohnungsgemeinnützigkeitsgesetz; 2. für die Errichtung von Mietwohnungen: a) Gemeinden und Gemeindeverbänden, b)
  gemeinnützigen Bauvereinigungen gemäß dem Wohnungsgemeinnützigkeitsgesetz; 3. für die Errichtung von Eigenheimen:
  natürlichen Personen zur eigenen Wohnversorgung; 4. für die Errichtung von Wohnheimen: a) Gemeinden und
  Gemeindeverbänden, b) gemeinnützigen Bauvereinigungen gemäß dem Wohnungsgemeinnützigkeitsgesetz, c) Körperschaften,
  Personenvereinigungen oder Vermögensmassen, die nach Satzung, Stiftung oder sonstiger Verfassung und ihrer
  tatsächlichen Geschäftsführung ausschließlich und unmittelbar kirchlichen, gemeinnützigen oder mildtätigen Zwecken
  dienen.“
* **§ 7 Abs 2 (`LST40020308`):** „Förderungen für in Abs. 1 angeführte Maßnahmen dürfen nur gewährt werden, wenn der
  Förderungswerber sein Eigentum (Wohnungseigentum) oder das Baurecht an der Bauliegenschaft nachweist. Natürlichen
  Personen kann trotz Fehlens dieser Voraussetzung eine Förderung gemäß Abs. 1 Z 3 gewährt werden, wenn eine nahestehende
  Person (§ 2 Z. 9) Eigentümer (Wohnungseigentümer) oder Bauberechtigter an der Bauliegenschaft ist.“
* **§ 7 Abs 3 (`LST40020308`):** „Förderungen für im Abs. 1 Z 3 angeführte Maßnahmen dürfen natürlichen Personen nur
  dann gewährt werden, wenn sie österreichische Staatsbürger oder diesen gleichgestellt (Abs. 5) und begünstigte
  Personen (§ 2 Z 12) sind.“
* **§ 7 Abs 5 (`LST40020308`, Auszug):** „Österreichischen Staatsbürgern sind gleichgestellt: 1. Ausländer, die die
  österreichische Staatsbürgerschaft nach dem 6. März 1933 verloren haben, […] 2. Personen, deren Flüchtlingseigenschaft
  behördlich festgestellt ist und die zum Aufenthalt im Bundesgebiet berechtigt sind. 3. Personen, die Staatsangehörige
  eines Staates sind, der Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum ist, […]“
* **§ 6 (`LST40014106`, Begriff):** Gesamtbaukosten umfassen unter anderem die Kosten der Errichtung von Wohnungen und
  Wohnheimen; das Modell rechnet damit nicht (siehe Nicht modelliert).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (14. 12. 2026): `ris.py judikatur "Wohnbauförderungsgesetz"` bei `Vwgh` und `Lvwg`, `"Wohnbauförderung"` bei
`Vwgh`, `Lvwg` und `Justiz`. Alle Abfragen ohne Treffer. Es gibt deshalb hier keinen Rechtsprechungssatz.

## Befunde

* **Eigenheime für natürliche Personen brauchen Staatsbürgerschaft (oder Gleichstellung), Begünstigung und eigene
  Wohnversorgung** (`eigenheim_ohne_staatsbuerger`, `eigenheim_ohne_begueunstigung`, `eigenheim_ohne_wohnversorgung`):
  Fehlt eine dieser Tatsachen, ist das Ergebnis `nein`, unabhängig vom Eigentumsnachweis. Die Gleichstellung nach Abs 5 ist
  als Tatsache vorausgesetzt, nicht ausgerechnet.
* **Die Eigentumsausnahme gilt nur für natürliche Personen bei Eigenheimen** (`nahestehend_nur_eigenheim`,
  `keine_ausnahme_ausser_eigenheim`): Abs 2 Satz 2 verweist ausdrücklich auf Abs 1 Z 3. Für alle anderen Werber und
  Vorhaben gibt es ohne Eigentumsnachweis keine Ausnahme (für jede Kombination, nicht nur für Beispiele).
* **`ja` ist kein Anspruch:** Abs 1 bis 3 sagen „dürfen nur gewährt werden“, nennen also notwendige Voraussetzungen.
  `ergebnis = .ja` heißt nur, dass § 7 Abs 1 bis 3 der Förderung nicht entgegensteht (Abs 6 ist nicht geprüft).
* **Lesart: die Ausnahme ist eine Ermessensfrage** (`ergebnis_nahestehend_offen`): Das Wort „kann“ in Abs 2 Satz 2 wird als
  Ermessen gelesen und macht die Förderung `offen`; das Modell entscheidet das Ermessen nicht. `ergebnis` liefert dann `Wertung.offen`, nie `ja`.
* **Die Grenze von drei Wohnungen** (`eigentumswohnungen_grenze`): Eigentumswohnungen sind nur in Bauvorhaben mit mindestens
  drei Wohnungen förderbar. Mit zwei Wohnungen fällt Z 1 weg, mit drei gilt die Aufzählung.
* **Mietwohnungen gehen nicht an natürliche Personen** (`mietwohnung_keine_natuerliche_person`): Z 2 nennt nur Gemeinden,
  Gemeindeverbände und gemeinnützige Bauvereinigungen. Der Satz folgt unmittelbar aus `inAbs1` (ausgewiesen).
* **Gemeindeverbände fallen nicht unter Z 1 lit a** (`gemeindeverband_keine_eigentumswohnung`): Eigentumswohnungen nennen
  nur Gemeinden und gemeinnützige Bauvereinigungen (der Satz folgt unmittelbar aus `inAbs1`, ausgewiesen).

## Nicht modelliert

* Die Gleichstellung nach Abs 5 Z 1 bis 3 im Einzelnen (Auswanderung, Flüchtlingseigenschaft, EWR-Staatsangehörigkeit):
  Das Modell fragt nach dem Ergebnis als Tatsache `staatsbuergerOderGleichgestellt`.
* Der Begriff „begünstigte Personen“ (§ 2 Z 12) und „nahestehende Person“ (§ 2 Z 9): Beide sind Tatsachen im Modell
  (`beguenstigt`, `naheStehendeEigentuemer`).
* Die Anerkennungsmängel gemeinnütziger Bauvereinigungen nach Abs 6 und der Entzug der Gemeinnützigkeit: nicht modelliert.
* Der Begriff „zur eigenen Wohnversorgung“ (§ 7 Abs 1 Z 3) ist eine Tatsache im Modell (`zurEigenenWohnversorgung`).
* Ob ein Bauvorhaben mit Mietwohnungen oder Wohnheimen die Förderungsbedingungen der Richtlinien erfüllt, und die
  Gesamtbaukosten (§ 6) als Rechengröße: nicht modelliert.
* Die Förderungshöhe und die Förderbedingungen der Verordnungen. Kündigung, Zinsen und Rückzahlung
  (§§ 13, 14, 47): `StmkWFG.Kuendigung`; Veräußerungsverbot (§ 53): `StmkWFG.Eigentum`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1 bis 3, 5 Stmk. WFG 1993 | `ergebnis`, `eigenheim_ohne_staatsbuerger`, `ergebnis_nahestehend_offen`

namespace AustrianLawLean.StmkWFG.Foerderungswerber

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer Förderungswerber sein kann, nach § 7 Abs 1 Z 1 bis 4 (Gemeinden und Gemeindeverbände, gemeinnützige
    Bauvereinigungen, natürliche Personen und kirchliche, gemeinnützige oder mildtätige Körperschaften). -/
inductive Werber where
  /-- § 7 Abs 1 Z 1 lit a (Eigentumswohnungen), Z 2 lit a (Mietwohnungen), Z 4 lit a (Wohnheime): Gemeinden. -/
  | gemeinde
  /-- § 7 Abs 1 Z 2 lit a und Z 4 lit a: Gemeindeverbände (nicht in Z 1 lit a, also nicht für Eigentumswohnungen). -/
  | gemeindeverband
  /-- § 7 Abs 1 Z 1 lit b, Z 2 lit b, Z 4 lit b: gemeinnützige Bauvereinigungen nach dem WGG. -/
  | gemeinnuetzigeBauvereinigung
  /-- § 7 Abs 1 Z 3: natürliche Personen zur eigenen Wohnversorgung (Eigenheime). -/
  | natuerlichePerson
  /-- § 7 Abs 1 Z 4 lit c: Körperschaften, Personenvereinigungen oder Vermögensmassen, die ausschließlich und unmittelbar
      kirchlichen, gemeinnützigen oder mildtätigen Zwecken dienen (nur Wohnheime). -/
  | kirchlicheOderMildtaetigeKoerperschaft
  deriving DecidableEq, Repr

/-- Welches Vorhaben gefördert werden soll, nach § 7 Abs 1 Z 1 bis 4. -/
inductive Vorhaben where
  /-- § 7 Abs 1 Z 1: Eigentumswohnungen, nur in Bauvorhaben mit mindestens drei Wohnungen. -/
  | eigentumswohnungen
  /-- § 7 Abs 1 Z 2: Mietwohnungen. -/
  | mietwohnungen
  /-- § 7 Abs 1 Z 3: Eigenheime. -/
  | eigenheim
  /-- § 7 Abs 1 Z 4: Wohnheime. -/
  | wohnheim
  deriving DecidableEq, Repr

/-- Eigentum oder Baurecht an der Bauliegenschaft, nach § 7 Abs 2 (Ergebnis).
    `nahestehendeErmessen` steht für die Ausnahme in Abs 2 Satz 2 („kann“). -/
inductive Eigentum where
  /-- § 7 Abs 2 Satz 1: Eigentum oder Baurecht ist nachgewiesen. -/
  | nachgewiesen
  /-- § 7 Abs 2 Satz 2: Natürliche Person, Eigenheim, eine nahestehende Person ist Eigentümer oder Bauberechtigter. -/
  | nahestehendeErmessen
  /-- Weder Nachweis noch Ausnahme. -/
  | fehlt
  deriving DecidableEq, Repr

/-- Ein Förderfall. Alle Tatsachen sind Pflichtfelder ohne Voreinstellung.
    `wohnungenImBauvorhaben` zählt nur bei Eigentumswohnungen (§ 7 Abs 1 Z 1). -/
structure Fall where
  werber : Werber
  vorhaben : Vorhaben
  wohnungenImBauvorhaben : Nat
  eigentumOderBaurecht : Bool
  naheStehendeEigentuemer : Bool
  /-- Tatsache: die natürliche Person errichtet das Eigenheim zur eigenen Wohnversorgung (§ 7 Abs 1 Z 3). -/
  zurEigenenWohnversorgung : Bool
  staatsbuergerOderGleichgestellt : Bool
  beguenstigt : Bool
  deriving Repr

/-- § 7 Abs 1: Ist der Werber für dieses Vorhaben in den Z 1 bis 4 genannt? Ein Bauvorhaben mit Eigentumswohnungen braucht
    mindestens drei Wohnungen (Z 1). -/
def inAbs1 : Werber → Vorhaben → Nat → Bool
  | .gemeinde, .eigentumswohnungen, n => decide (3 ≤ n)
  | .gemeinnuetzigeBauvereinigung, .eigentumswohnungen, n => decide (3 ≤ n)
  | .gemeinde, .mietwohnungen, _ => true
  | .gemeindeverband, .mietwohnungen, _ => true
  | .gemeinnuetzigeBauvereinigung, .mietwohnungen, _ => true
  | .natuerlichePerson, .eigenheim, _ => true
  | .gemeinde, .wohnheim, _ => true
  | .gemeindeverband, .wohnheim, _ => true
  | .gemeinnuetzigeBauvereinigung, .wohnheim, _ => true
  | .kirchlicheOderMildtaetigeKoerperschaft, .wohnheim, _ => true
  | _, _, _ => false

/-- § 7 Abs 2: Eigentumsnachweis oder Ausnahme für natürliche Personen bei Eigenheimen (Satz 2 verweist auf Abs 1 Z 3). -/
def eigentumsNachweis : Bool → Bool → Werber → Vorhaben → Eigentum
  | true, _, _, _ => .nachgewiesen
  | false, true, .natuerlichePerson, .eigenheim => .nahestehendeErmessen
  | false, _, _, _ => .fehlt

/-- § 7 Abs 3: Natürliche Personen bei Eigenheimen müssen österreichische Staatsbürger oder gleichgestellt und
    begünstigt sein. Der Ausschluss gilt nur für diesen Fall. -/
def abs3Verstoss (f : Fall) : Bool :=
  match f.werber, f.vorhaben with
  | .natuerlichePerson, .eigenheim => !(f.staatsbuergerOderGleichgestellt && f.beguenstigt)
  | _, _ => false

/-- § 7 Abs 1 Z 3: Ein Eigenheim fördert der Staat nur für die eigene Wohnversorgung der natürlichen Person. -/
def wohnversorgungVerstoss (f : Fall) : Bool :=
  match f.werber, f.vorhaben with
  | .natuerlichePerson, .eigenheim => !f.zurEigenenWohnversorgung
  | _, _ => false

/-- Ergebnis für die Förderungsfrage. Feststehende Ausschlüsse (Abs 1 und Abs 3) ergeben `nein`, bevor die offene
    Ausnahme nach Abs 2 Satz 2 zählt (`feststehend schlägt offen`). Eine Ausnahme nach Abs 2 Satz 2 ist `offen`
    (Ermessen). Erfüllt der Fall alle hier geprüften Voraussetzungen, ist das Ergebnis `ja`. `ja` heißt nur: § 7 Abs 1 bis 3
    steht der Förderung nicht entgegen („dürfen nur gewährt werden“ nennt notwendige Voraussetzungen); ein Anspruch auf
    die Förderung folgt daraus nicht, und weitere Förderbedingungen (Abs 6, Richtlinien, Einkommen) sind nicht geprüft. -/
def ergebnis (f : Fall) : Wertung :=
  if (inAbs1 f.werber f.vorhaben f.wohnungenImBauvorhaben = false) || abs3Verstoss f || wohnversorgungVerstoss f then .nein
  else
    match eigentumsNachweis f.eigentumOderBaurecht f.naheStehendeEigentuemer f.werber f.vorhaben with
    | .nachgewiesen => .ja
    | .nahestehendeErmessen => .offen
    | .fehlt => .nein

/-! ## Beispiele (Nicht-Leerheit, beide Seiten jeder Grenze) -/

/-- Eine Gemeinde baut ein Mietwohnhaus mit eigenem Grund: § 7 steht der Förderung nicht entgegen (Abs 1 Z 2 lit a,
    Abs 2 Satz 1). -/
def beispielGemeindeMiete : Fall :=
  { werber := .gemeinde, vorhaben := .mietwohnungen, wohnungenImBauvorhaben := 4,
    eigentumOderBaurecht := true, naheStehendeEigentuemer := false,
    zurEigenenWohnversorgung := true, staatsbuergerOderGleichgestellt := false, beguenstigt := false }

/-- Eine natürliche Person baut ein Eigenheim auf eigenem Grund, österreichische Staatsbürgerin, begünstigt. -/
def beispielEigenheim : Fall :=
  { werber := .natuerlichePerson, vorhaben := .eigenheim, wohnungenImBauvorhaben := 1,
    eigentumOderBaurecht := true, naheStehendeEigentuemer := false,
    zurEigenenWohnversorgung := true, staatsbuergerOderGleichgestellt := true, beguenstigt := true }

/-- Wie `beispielEigenheim`, aber ohne Staatsbürgerschaft oder Gleichstellung (Abs 3). -/
def beispielEigenheimOhneStaatsbuerger : Fall :=
  { beispielEigenheim with staatsbuergerOderGleichgestellt := false }

/-- Natürliche Person ohne eigenen Grund, eine nahestehende Person ist Eigentümer (Abs 2 Satz 2): Ermessen. -/
def beispielEigenheimNahestehend : Fall :=
  { beispielEigenheim with eigentumOderBaurecht := false, naheStehendeEigentuemer := true }

/-- Eigentumswohnungen mit zwei Wohnungen im Bauvorhaben: Z 1 greift nicht (mindestens drei nötig). -/
def beispielZweiWohnungen : Fall :=
  { beispielGemeindeMiete with vorhaben := .eigentumswohnungen, wohnungenImBauvorhaben := 2 }

/-- Eigentumswohnungen mit genau drei Wohnungen im Bauvorhaben: die Grenze wird erreicht. -/
def beispielDreiWohnungen : Fall :=
  { beispielZweiWohnungen with wohnungenImBauvorhaben := 3 }

/-- Eine kirchliche Körperschaft für ein Wohnheim (Z 4 lit c). -/
def beispielKirchlichesWohnheim : Fall :=
  { beispielGemeindeMiete with werber := .kirchlicheOderMildtaetigeKoerperschaft, vorhaben := .wohnheim }

/-- Eine kirchliche Körperschaft für Mietwohnungen: nicht in Z 2 genannt. -/
def beispielKirchlichMiete : Fall :=
  { beispielKirchlichesWohnheim with vorhaben := .mietwohnungen }

/-! ## Sätze -/

/-- Nicht-Leerheit der Ausgänge: `ja`, `nein` und `offen` kommen je vor. -/
theorem beispiele_erreichen_alle_ausgaenge :
    ergebnis beispielGemeindeMiete = .ja ∧ ergebnis beispielEigenheimOhneStaatsbuerger = .nein ∧
      ergebnis beispielEigenheimNahestehend = .offen := by
  decide

/-- § 7 Abs 3: Ohne Staatsbürgerschaft oder Gleichstellung gibt es für eine natürliche Person keine Förderung eines
    Eigenheims, egal wie der Eigentumsnachweis ausfällt (nicht `offen`, sondern `nein`). -/
theorem eigenheim_ohne_staatsbuerger (f : Fall) (h1 : f.werber = .natuerlichePerson) (h2 : f.vorhaben = .eigenheim)
    (h3 : f.staatsbuergerOderGleichgestellt = false) : ergebnis f = .nein := by
  unfold ergebnis abs3Verstoss
  simp [h1, h2, h3]

/-- § 7 Abs 3: Ohne Begünstigung (§ 2 Z 12) keine Förderung eines Eigenheims für eine natürliche Person. -/
theorem eigenheim_ohne_begueunstigung (f : Fall) (h1 : f.werber = .natuerlichePerson) (h2 : f.vorhaben = .eigenheim)
    (h3 : f.beguenstigt = false) : ergebnis f = .nein := by
  unfold ergebnis abs3Verstoss
  simp [h1, h2, h3]

/-- § 7 Abs 1 Z 3: Ohne eigene Wohnversorgung keine Förderung eines Eigenheims für eine natürliche Person. -/
theorem eigenheim_ohne_wohnversorgung (f : Fall) (h1 : f.werber = .natuerlichePerson) (h2 : f.vorhaben = .eigenheim)
    (h3 : f.zurEigenenWohnversorgung = false) : ergebnis f = .nein := by
  unfold ergebnis wohnversorgungVerstoss
  simp [h1, h2, h3]

/-- Beispiel zu `eigenheim_ohne_staatsbuerger`: derselbe Fall mit und ohne Staatsbürgerschaft. -/
example : ergebnis beispielEigenheim = .ja ∧ ergebnis beispielEigenheimOhneStaatsbuerger = .nein := by
  decide

/-- § 7 Abs 2 Satz 2 gilt nur für natürliche Personen bei Eigenheimen: bei einer Gemeinde ohne Eigentum gibt es
    keine Ausnahme, auch wenn ein nahestehender Eigentümer vorhanden ist (zweites Argument von `eigentumsNachweis`). -/
theorem nahestehend_nur_eigenheim :
    eigentumsNachweis false true .gemeinde .mietwohnungen = .fehlt ∧
      eigentumsNachweis false true .gemeinde .eigenheim = .fehlt ∧
      eigentumsNachweis false true .natuerlichePerson .eigenheim = .nahestehendeErmessen := by
  decide

/-- Lesart Abs 2 Satz 2: Eine natürliche Person, Eigenheim, ohne eigenes Eigentum, aber mit nahestehendem Eigentümer,
    mit Staatsbürgerschaft, Begünstigung und Wohnversorgung ergibt `offen` (Ermessen), nie `ja` und nie `nein`. -/
theorem ergebnis_nahestehend_offen (f : Fall) (h1 : f.werber = .natuerlichePerson) (h2 : f.vorhaben = .eigenheim)
    (h4 : f.eigentumOderBaurecht = false) (h5 : f.naheStehendeEigentuemer = true)
    (h6 : f.zurEigenenWohnversorgung = true) (h7 : f.staatsbuergerOderGleichgestellt = true)
    (h8 : f.beguenstigt = true) : ergebnis f = .offen := by
  unfold ergebnis abs3Verstoss wohnversorgungVerstoss
  simp [inAbs1, eigentumsNachweis, h1, h2, h4, h5, h6, h7, h8]

/-- Ohne eigenes Eigentum und ohne Ausnahme (Satz 2) gibt es nur bei Eigenheimen natürlicher Personen eine Ausnahme: für
    alle anderen Werber und Vorhaben ist der Nachweis `fehlt`. Der Satz gilt für jede Kombination. -/
theorem keine_ausnahme_ausser_eigenheim (w : Werber) (v : Vorhaben)
    (h : ¬ (w = .natuerlichePerson ∧ v = .eigenheim)) : eigentumsNachweis false true w v = .fehlt := by
  cases w <;> cases v <;> simp_all [eigentumsNachweis]

/-- Grenze Eigentumswohnungen: zwei Wohnungen nein, drei Wohnungen zugelassen (Abs 1 Z 1). -/
theorem eigentumswohnungen_grenze :
    inAbs1 .gemeinde .eigentumswohnungen 2 = false ∧ inAbs1 .gemeinde .eigentumswohnungen 3 = true ∧
      ergebnis beispielZweiWohnungen = .nein ∧ ergebnis beispielDreiWohnungen = .ja := by
  decide

/-- Mietwohnungen: natürliche Personen sind in Z 2 nicht genannt, unabhängig von Eigentum und Staatsbürgerschaft.
    Ausgewiesen: der Satz folgt unmittelbar aus der Definition `inAbs1`. -/
theorem mietwohnung_keine_natuerliche_person (n : Nat) :
    inAbs1 .natuerlichePerson .mietwohnungen n = false := rfl

/-- Gemeindeverbände sind in Z 1 lit a nicht genannt: Eigentumswohnungen nein, auch mit vielen Wohnungen. Ausgewiesen. -/
theorem gemeindeverband_keine_eigentumswohnung (n : Nat) :
    inAbs1 .gemeindeverband .eigentumswohnungen n = false := rfl

/-- Kirchliche Körperschaften: Wohnheime ja, Mietwohnungen nein. -/
theorem kirchlich_nur_wohnheim :
    ergebnis beispielKirchlichesWohnheim = .ja ∧ ergebnis beispielKirchlichMiete = .nein := by
  decide

end AustrianLawLean.StmkWFG.Foerderungswerber
