import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Landes-Stromkostenzuschussgesetz – L-SKZG (§§ 3, 4, 8 Abs 3; Gesetzesnummer 20001732)

Fassung: RIS, Landesrecht Vorarlberg, Landes-Stromkostenzuschussgesetz – L-SKZG (Gesetzesnummer `20001732`), Stand 31. Dezember 2026.
§ 4 in der Fassung LGBl Nr 36/2024 (seit 18. Juni 2024; frühere Fassung ab 1. April 2023 bis 17. Juni 2024, nicht modelliert).

Fassung: § 1 (`LVB40043312`), § 3 (`LVB40043314`), § 4 (`LVB40044192`), § 8 (`LVB40044195`).

Zitate (wörtlich, Auszüge in „…“):
* **§ 3:** „natürlichen Personen“, die „aus einem Stromlieferungsvertrag für einen Zählpunkt in Vorarlberg mit Entnahme … zahlungspflichtig sind“;
  dem Zählpunkt ist ein standardisiertes Lastprofil H0 (Haushalt), HA (Haushalt mit Warmwasserspeicher) oder HF (Haushalt mit Speicherheizung) zugeordnet.
* **§ 4 Abs 1:** „für den Verbrauch im Zeitraum von 1. April 2023 bis 31. März 2025“.
* **§ 4 Abs 2:** „3 Cent pro verbrauchter Kilowattstunde“.
* **§ 4 Abs 3:** „gebührt der Stromkostenzuschuss nur, wenn auch er in angemessener Weise weitergegeben wird.“
* **§ 8 Abs 3:** „tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“
* **§ 1 Abs 2:** „Auf die Gewährung eines Stromkostenzuschusses besteht kein Rechtsanspruch.“

Quelle: RIS, CC BY 4.0. Keine Rechtsprechung: Suche nach *Landes-Stromkostenzuschussgesetz* bei Vwgh, Lvwg und Vfgh ohne Rechtssatz.

## Geltungsbeginn

Das Gesetz gilt seit 1. April 2023 (§ 8 Abs 1), und der Verbrauchszeitraum des § 4 Abs 1 beginnt an diesem Tag. Vor dem 1. April 2023
gilt das Gesetz nicht (`geltungAm`: `nein`); Verbrauch ganz davor ergibt `zeitraumWertung` `nein` (Beispiel `grenzen_des_zeitraums`). § 4 gilt in der Fassung LGBl Nr 36/2024 seit
18. Juni 2024; die frühere Fassung (1. April 2023 bis 17. Juni 2024) ist nicht modelliert. Mit Ablauf des 31. Dezember 2026 tritt es außer
Kraft (`geltungAm` `nein` ab 1. Januar 2027, Beispiel `geltung_bis_ende_2026`).

## Rechtsprechung

Keine. Suche nach dem Titel bei Vwgh, Lvwg und Vfgh ohne Rechtssatz zu diesem Gesetz (Stand des Abrufs 31. Dezember 2026).

## Spannungen

Keine.

## Befunde

* Die frühere Fassung des § 4 (1. April 2023 bis 17. Juni 2024) ist nicht geprüft; die Antworten zum Zuschuss gelten nach dem Text der geltenden Fassung.
* Ob jemand Haushaltskunde im Sinn des § 1 Abs 1 ist, wird nicht eigens geprüft: Das Modell setzt es voraus und stellt nur auf das Lastprofil ab.
* Der Zuschuss beträgt 3 Cent je Kilowattstunde; ein Verbrauch in ganzen Kilowattstunden ergibt ganze Cent (250 kWh: 7,50 Euro).
* Der Verbrauchszeitraum des § 4 Abs 1 endete am 31. März 2025. Für Verbrauch danach ist der Zuschuss nach dem Text ausgeschlossen (`nein`).
* Das Gesetz tritt mit Ablauf des 31. Dezember 2026 außer Kraft; ab 1. Januar 2027 gilt es nicht mehr (`geltungAm`: `nein`). Was danach an Auszahlung oder Rückerstattung (§ 5) geschieht, regelt der Text nicht: offen, also nicht in `geltungAm`.
* Gibt die begünstigte Person die Stromkosten weiter, gilt der Zuschuss nur, wenn er angemessen weitergegeben wird (§ 4 Abs 3); ob das der Fall ist, ist eine Wertung und bleibt `offen`, solange nichts anderes feststeht.

## Annahmen

* Eingaben sind Tatsachen: natürliche Person, Zahlungspflicht, Zählpunkt in Vorarlberg mit Entnahme, Lastprofil, Verbrauchszeitraum
  (erster und letzter Tag), Verbrauch in Wattstunden, ob die Stromkosten weitergegeben werden. Ob der Zuschuss angemessen weitergegeben
  wird, ist eine Wertung.
* Zeitraum: Der Verbrauch zählt, wenn beide Tage im Zeitraum liegen (`ja`); liegt er ganz außerhalb, `nein`; teils innerhalb, teils
  außerhalb regelt der Text die Aufteilung nicht: `offen`.
* Der Zuschuss hängt nach dem Wortlaut nicht vom vereinbarten Energiepreis ab; „zum … Energiepreis“ in § 4 Abs 2 wird als Hinweis
  auf den Bezugspreis gelesen (**Lesart**). Eine Kilowattstunde ist 1.000 Wattstunden; eine Rundung regelt der Text nicht: ein Verbrauch
  nicht in ganzen Kilowattstunden ergibt `none`.
* Der Kostenersatz an die Lieferanten (§ 6) betrifft nicht die Ansprüche der Personen und wird nicht gerechnet.

## Nicht modelliert

* `@nicht-modelliert p1: Gegenstand (nicht rückzahlbare Zuschüsse des Landes als Träger von Privatrechten) und kein Rechtsanspruch (Abs 2); keine Berechnung.`
* `@nicht-modelliert p2: Begriffsbestimmungen (Energiepreis, Stromlieferungsvertrag); der Betrag hängt nicht vom Energiepreis ab (Lesart zu § 4 Abs 2).`
* `@nicht-modelliert p5: Rückerstattung bei Gewährung ohne Voraussetzungen; ob sie nach dem Außerkrafttreten noch besteht, ist offen (siehe Befunde).`
* `@nicht-modelliert p6: Kostenersatz an Lieferanten und Verordnung über die Pauschale; betrifft nicht die Personen.`
* `@nicht-modelliert p7: Verarbeitung personenbezogener Daten durch die Landesregierung; kein Anspruch.`
* `@nicht-modelliert p8/abs1: Inkrafttreten am 1. April 2023; der Verbrauchszeitraum des § 4 Abs 1 bildet diesen Beginn ab.`
* `@nicht-modelliert p8/abs2: Rückwirkende Verordnungen; keine Rechnung.`

Keine Rechtsauskunft. Siehe README.
-/

open AustrianLawLean.Grundlagen (Datum)

-- Modultabelle: §§ 3, 4, 8 Abs 3 L-SKZG (Vorarlberg) | `beispiel_zuschuss_250_kwh`, `grenzen_des_zeitraums`

namespace AustrianLawLean.VbgSKZG.Zuschuss

abbrev W := AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Standardisierte Lastprofile nach § 3 (H0, HA, HF) und alle anderen Zuordnungen. -/
inductive Lastprofil where
  | h0
  | ha
  | hf
  | sonstiges
  deriving DecidableEq, Repr

/-- Beginn des Verbrauchszeitraums nach § 4 Abs 1 (1. April 2023). -/
def verbrauchsBeginn : Datum := (⟨2023, 4, 1⟩ : Datum)

/-- Ende des Verbrauchszeitraums nach § 4 Abs 1 (31. März 2025). -/
def verbrauchsEnde : Datum := ⟨2025, 3, 31⟩

/-- Inkrafttreten nach § 8 Abs 1 (1. April 2023). -/
def inKraftTag : Datum := ⟨2023, 4, 1⟩

/-- Letzter Tag der Geltung nach § 8 Abs 3 (Ablauf des 31. Dezember 2026). -/
def ausserKraftTag : Datum := ⟨2026, 12, 31⟩

/-- Begünstigter Personenkreis nach § 3: natürliche Person, zahlungspflichtig, Zählpunkt in Vorarlberg mit Entnahme und
    Lastprofil H0, HA oder HF. Alle Angaben sind Tatsachen (Pflichtfelder).
    @key p3 -/
def beguenstigtFestgestellt (natuerlichePerson zahlungspflichtig zaehlpunktVorarlberg : Bool) (profil : Lastprofil) : Bool :=
  natuerlichePerson && zahlungspflichtig && zaehlpunktVorarlberg &&
    (profil == .h0 || profil == .ha || profil == .hf)

/-- Lage eines Verbrauchs von `von` bis `bis` (beide Tage eingeschlossen) zum Zeitraum des § 4 Abs 1: ganz darin `ja`,
    ganz außerhalb `nein`, teils darin `offen` (der Text regelt die Aufteilung nicht). Ungültige Reihenfolge: `offen`.
    @key p4/abs1 -/
def zeitraumWertung (von bis : Datum) : W :=
  if Datum.le von bis = false then .offen
  else if Datum.le verbrauchsBeginn von && Datum.le bis verbrauchsEnde then .ja
  else if Datum.lt verbrauchsEnde von || Datum.lt bis verbrauchsBeginn then .nein
  else .offen

/-- Zuschuss in Cent nach § 4 Abs 2: 3 Cent je Kilowattstunde, Verbrauch in Wattstunden. Nicht in ganzen Kilowattstunden: `none`
    (keine Rundungsregel im Text).
    @key p4/abs2 -/
def zuschussCent (wattstunden : Nat) : Option Nat :=
  if wattstunden % 1000 = 0 then some (3 * (wattstunden / 1000)) else none

/-- Voraussetzungen des Zuschusses nach §§ 3 und 4 (kein Rechtsanspruch nach § 1 Abs 2): die Person ist begünstigt und der
    Verbrauch liegt im Zeitraum. Werden die Stromkosten weitergegeben, gilt der Zuschuss nur, wenn er angemessen weitergegeben
    wird (§ 4 Abs 3); ohne Weitergabe der Stromkosten entfällt diese Bedingung. `ja` heißt: die Voraussetzungen sind erfüllt,
    nicht dass ein Anspruch besteht.
    @key p4/abs3 -/
def voraussetzungen (beguenstigt : Bool) (zeitraum : W) (kostenWeitergegeben : Bool) (zuschussAngemessen : W) : W :=
  if beguenstigt then
    AustrianLawLean.Grundlagen.Wertung.Wertung.und zeitraum (if kostenWeitergegeben then zuschussAngemessen else .ja)
  else .nein

/-- Geltung am Tag `stichtag` nach § 8 Abs 1 und 3: vom 1. April 2023 bis einschließlich 31. Dezember 2026 `ja`, davor und danach
    `nein` (das Gesetz ist nicht in Kraft). Was nach dem Außerkrafttreten an Auszahlung oder Rückerstattung geschieht, regelt der
    Text nicht (Befund).
    @key p8/abs1
    @key p8/abs3 -/
def geltungAm (stichtag : Datum) : W :=
  if Datum.le stichtag ausserKraftTag && Datum.le inKraftTag stichtag then .ja else .nein

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen: Der Zuschuss ist bei vollen Kilowattstunden genau 3 Cent je Kilowattstunde. -/
theorem zuschuss_drei_cent_je_kwh (k : Nat) : zuschussCent (1000 * k) = some (3 * k) := by
  unfold zuschussCent
  have h : 1000 * k % 1000 = 0 := by omega
  simp only [h, ↓reduceIte, Option.some.injEq]
  omega

/-- Nicht-Leerheit: Ein Haushalt mit Lastprofil H0 ist begünstigt, ein sonstiges Profil nicht. -/
theorem beispiel_beguenstigt :
    beguenstigtFestgestellt true true true .h0 = true ∧ beguenstigtFestgestellt true true true .sonstiges = false := by
  decide

/-- Nicht-Leerheit: 250 Kilowattstunden ergeben 7,50 Euro. -/
theorem beispiel_zuschuss_250_kwh : zuschussCent 250000 = some 750 := by
  decide

/-- Nicht-Leerheit: Ein Verbrauch von 250,5 Kilowattstunden ergibt keinen gerundeten Betrag (keine Rundungsregel): `none`. -/
theorem beispiel_zuschuss_ohne_rundung : zuschussCent 250500 = none := by
  decide

/-- Nicht-trivial: Der Verbrauchszeitraum beginnt am 1. April 2023 und endet am 31. März 2025 (beide Tage eingeschlossen). -/
theorem grenzen_des_zeitraums :
    zeitraumWertung (⟨2023, 4, 1⟩ : Datum) ⟨2025, 3, 31⟩ = .ja ∧
    zeitraumWertung ⟨2023, 3, 31⟩ (⟨2023, 4, 1⟩ : Datum) = .offen ∧
    zeitraumWertung ⟨2023, 3, 1⟩ ⟨2023, 3, 31⟩ = .nein ∧
    zeitraumWertung ⟨2025, 3, 31⟩ ⟨2025, 4, 1⟩ = .offen ∧
    zeitraumWertung ⟨2025, 4, 1⟩ ⟨2025, 4, 30⟩ = .nein := by
  decide

/-- Nicht-Leerheit: Ein Verbrauch im Juni 2024 bei begünstigter Person, ohne Weitergabe, ist eine erfüllte Voraussetzung. -/
theorem beispiel_voraussetzungen_erfuellt :
    voraussetzungen true (zeitraumWertung ⟨2024, 6, 1⟩ ⟨2024, 6, 30⟩) false .offen = .ja := by
  decide

/-- Nicht-Leerheit: Werden die Stromkosten weitergegeben und der Zuschuss nicht angemessen weitergegeben, `nein`; ohne
    Weitergabe der Stromkosten bleibt der Zuschuss davon unberührt. -/
theorem beispiel_weitergabe :
    voraussetzungen true .ja true .offen = .offen ∧ voraussetzungen true .ja true .nein = .nein ∧
      voraussetzungen true .ja false .nein = .ja := by
  decide

/-- Nicht-Leerheit: Ein Verbrauch im Mai 2025, nach dem Ende des Zeitraums, erfüllt die Voraussetzungen nicht. -/
theorem beispiel_nach_zeitraum :
    voraussetzungen true (zeitraumWertung ⟨2025, 5, 1⟩ ⟨2025, 5, 31⟩) false .offen = .nein := by
  decide

/-- Ausgewiesen: Am 31. Dezember 2026 gilt das Gesetz noch, am 1. Jänner 2027 nicht mehr; vor dem 1. April 2023 galt es nicht. -/
theorem geltung_bis_ende_2026 :
    geltungAm ⟨2026, 12, 31⟩ = .ja ∧ geltungAm ⟨2027, 1, 1⟩ = .nein ∧
      geltungAm ⟨2023, 3, 31⟩ = .nein ∧ geltungAm ⟨2023, 4, 1⟩ = .ja := by
  decide

end AustrianLawLean.VbgSKZG.Zuschuss
