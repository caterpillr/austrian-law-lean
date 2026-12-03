import AustrianLawLean.Grundlagen.Jugendschutz

/-!
# Tiroler Jugendgesetz (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 11: LTI40054368 (in Kraft seit 21. Mai 2026),
§ 13: LTI40042152, § 18: LTI40054373 (in Kraft seit 21. Mai 2026), § 18a: LTI40054374 (in Kraft seit
21. Mai 2026). (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in `stand.json` als `offen`
vermerkt.)

§ 11 TJG: „(1) Kinder sind Personen, die das 14. Lebensjahr noch nicht vollendet haben.
(2) Jugendliche sind Personen zwischen dem vollendeten 14. und dem vollendeten 18. Lebensjahr.
(3) Aufsichtspersonen sind a) die Eltern(teile) und jene Personen, die nach bürgerlichem Recht
obsorgeberechtigt sind; b) Personen ab dem vollendeten 18. Lebensjahr, 1. die im Einvernehmen mit
Personen nach lit. a die Erziehung beruflich, vertraglich oder sonst nicht bloß vorübergehend ausüben,
oder 2. denen die Aufsicht über Kinder oder Jugendliche von Personen nach lit. a oder Z 1 nur
vorübergehend anvertraut worden ist, oder 3. die im Rahmen einer Jugendorganisation mit der Führung
von Kindern oder Jugendlichen betraut sind.“

§ 13 TJG: „An allgemein zugänglichen Orten dürfen sich Kinder in der Zeit zwischen 23 Uhr und 5 Uhr
und Jugendliche bis zum vollendeten 16. Lebensjahr in der Zeit zwischen 1 Uhr und 5 Uhr ohne
Begleitung einer Aufsichtsperson oder ohne wichtigen Grund nicht aufhalten.“

§ 18 TJG: „(1) An Kinder und Jugendliche dürfen alkoholische Getränke und Zubereitungen (Pulver,
Tabletten, Kapseln, Konzentrate und dergleichen), die der Herstellung alkoholischer Getränke dienen,
nicht weitergegeben werden, soweit im Abs. 2 nichts anderes bestimmt ist.
(2) An Jugendliche ab dem vollendeten 16. Lebensjahr dürfen alkoholische Getränke, ausgenommen
a) Getränke, die gebrannten Alkohol enthalten und b) Mischungen, die gebrannten Alkohol enthalten,
unabhängig davon, ob sie vorgefertigt sind (z. B. Alkopops) oder selbst hergestellt werden,
weitergegeben werden.
(3) Kinder und Jugendliche bis zum vollendeten 16. Lebensjahr dürfen alkoholische Getränke nicht
erwerben, besitzen oder konsumieren, soweit im Abs. 4 nichts anderes bestimmt ist.
(4) Kinder und Jugendliche dürfen a) Getränke, die gebrannten Alkohol enthalten, und Mischungen im
Sinn des Abs. 2 lit. b nicht erwerben, besitzen oder konsumieren und b) Zubereitungen im Sinne des
Abs. 1 nicht erwerben oder verdünnt oder unverdünnt konsumieren.“

§ 18a TJG: „(1) An Kinder und Jugendliche darf Tabak (Kautabak, Schnupftabak, Rauchtabak und
Lutschtabak) nicht weitergegeben werden.
(2) Kinder und Jugendliche dürfen Tabak im Sinn des Abs. 1 nicht erwerben, besitzen oder konsumieren.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Keine Ortsbeschränkung bei Alkohol und Tabak (§§ 18, 18a):** Beide Verbote gelten nach dem
  Wortlaut überall, auch in einer Privatwohnung (`privat_auch_verboten`).
* **Aufsichtspersonen in Jugendorganisationen erst ab 18 (§ 11 Abs 3 lit b Z 3):** Anders als in Wien
  und im Burgenland verlangt Tirol auch dort das vollendete 18. Lebensjahr.
* **Ausgehzeiten wie im Großteil Österreichs (§ 13):** unter 14 bis 23 Uhr, 14–15 bis 1 Uhr, ab 16
  frei; Ausnahme bei Begleitung oder „wichtigem Grund“.
* **E-Zigaretten und andere Waren:** § 18a TJG (Fassung 21. Mai 2026) nennt nur Tabak (Kau-, Schnupf-,
  Rauch- und Lutschtabak); sonstige jugendgefährdende Waren wie Nikotinbeutel, E-Zigaretten und
  Rauschmittel stehen gesondert in § 18b (im Querschnitt noch offen).

## Nicht modelliert

* Öffentliche Veranstaltungen (§ 14), Betriebsanlagen und Nächtigung (§ 16), andere jugendgefährdende
  Waren (§ 18b, u. a. sonstige Rauschmittel), alkoholische Zubereitungen (§ 18 Abs 1 und Abs 4 lit b)
  und Strafen (§ 21).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TJG

open Grundlagen

/-- § 11 Abs 1 und 2: Kind (unter 14) oder Jugendlicher (14 bis unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 11 Abs 3: Aufsichtsperson. -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && (b.aufsichtAnvertraut || b.jugendorganisation))

/-- § 13: erlaubte Aufenthaltszeiten (5:00–23:00 unter 14, 5:00–1:00 für 14–15, ab 16 frei). -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 13: Ist der Aufenthalt an allgemein zugänglichen Orten erlaubt? -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !a.ort.allgemeinZugaenglich then true
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    erlaubteZeit a.alter a.zeit || beg || a.rechtfertigenderGrund

/-- §§ 18 Abs 3–4, 18a Abs 2: Ist die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (_medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => false

/-- §§ 18 Abs 1–2, 18a Abs 1: Ist die Weitergabe verboten (ohne Ortsbeschränkung)? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => false

/-- §§ 18 und 18a kennen keine Ortsbeschränkung: Alkohol unter 16 und Tabak unter 18 sind nach dem
    Wortlaut auch in einer Privatwohnung verboten. -/
theorem privat_auch_verboten :
    stoffVerboten 15 .bierWein .konsumieren Ort.privat false = true ∧
    abgabeVerboten 15 .bierWein Ort.privat = true := by
  decide

/-- Mit 16 darf man in Tirol Bier und Wein kaufen, gebrannten Alkohol und Tabak erst ab 18. -/
theorem tirol_16_bier_nicht_spirituose :
    stoffVerboten 16 .bierWein .erwerben Ort.strasse false = false ∧
    abgabeVerboten 16 .bierWein Ort.strasse = false ∧
    stoffVerboten 16 .spirituose .erwerben Ort.strasse false = true ∧
    stoffVerboten 16 .nikotin .erwerben Ort.strasse false = true := by
  decide

/-- Ab 16 gelten keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16']

end AustrianLawLean.TJG
