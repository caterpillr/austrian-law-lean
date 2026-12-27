import AustrianLawLean.Grundlagen.Wertung

/-!
# Polizeikontrolle: mitwirken und nicht weiterfahren dürfen (§ 102 Abs 11, 12 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 102 (`NOR40279609`).

* **Mitwirken:** Der Lenker muss Fahrzeug, Teile und Ausrüstung zugänglich machen, wenn das ohne Werkzeug und besondere Kenntnisse geht und zumutbar ist, etwa die Motorhaube oder den Kofferraum öffnen.
* **Verweigern:** Verhindert er damit die Kontrolle, darf die Polizei annehmen, dass das Fahrzeug nicht in Ordnung und gefährlich ist.
* **Weiterfahrt:** Die Polizei darf sie in den Fällen verhindern, die das Gesetz aufzählt, etwa ohne Zulassung, bei starker Übermüdung oder ohne Winterreifen bei gefährlicher Straße.
* **Zu schwer beladen:** Bei mehr als 2 % über dem höchsten Gesamtgewicht oder mehr als 6 % über der Achslast gilt die Verkehrssicherheit immer als gefährdet.
* **Ende:** Fällt der Grund weg, muss die Polizei die Maßnahme sofort aufheben.
* **Seit wann:** § 102 gilt in dieser Fassung seit 1. Oktober 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §102 Abs12` 11 Treffer, alle gelesen. `§102 Abs11` nicht gesondert gesucht.

* **VwGH 95/11/0378, 21. 5. 1996** (`ECLI:AT:VWGH:1996:1995110378.X01`, `.X05`): Auch Radklammern sind erlaubt. Die Zwangsmaßnahmen im Gesetz sind nur Beispiele.
* **VwGH 86/11/0017, 18. 6. 1986** (`ECLI:AT:VWGH:1986:1986110017.X01`): Ist die Zulassung abgelaufen, darf die Polizei Zulassungsschein und Kennzeichentafeln abnehmen, um die Weiterfahrt zu verhindern.
* **VwGH 93/02/0071, 24. 11. 1993:** Man muss die Sachen auch dann zugänglich machen, wenn dafür der Kofferraum auszuräumen ist.
* **VwGH Ra 2020/02/0028, 21. 7. 2020** (`ECLI:AT:VWGH:2020:RA2020020028.L04`): Auch den Motorraum, damit die Polizei nach einem Radarblocker suchen kann.

## Zweifel

* **Verweigern und Weiterfahrt:** Abs 11 erlaubt nur die Annahme, dass das Fahrzeug gefährlich ist, und verweist auf § 57 Abs 8 (Abnahme von Zulassungsschein und Kennzeichentafeln). Dort muss Gefahr im Verzug sein. Ob die Weigerung allein dafür reicht, ist `offen`.
* **Weiterfahrt mit Begleitung:** Ist ein zu schweres Fahrzeug an Ort und Stelle nicht abzuladen, »kann« die Polizei es zu einer geeigneten Stelle begleiten. Ein Anspruch darauf ist damit nicht gesagt. Ergebnis `offen`.

## Befunde

* **Anderer Lenker hilft auch beim Moped:** Darf ein ausländisches Moped nach § 85 nicht fahren, muss die Polizei die Maßnahme nach dem Wortlaut schon aufheben, wenn jemand anderer es lenken will. Der Fehler liegt dann aber am Moped und nicht am Lenker (`moped_anderer_lenker_wortlaut`).

## Nicht modelliert

* @nicht-modelliert 10011384/p102/abs11a: Kontrolle der Lenk- und Ruhezeiten.
* @nicht-modelliert 10011384/p102/abs11b: Zahl der Kontrollen nach EU-Recht.
* @nicht-modelliert 10011384/p102/abs11c: Aufzeichnungen über Kontrollen.
* @nicht-modelliert 10011384/p102/abs11d: Lenk- und Ruhezeiten nach internationalen Abkommen.
* Alkohol und Drogen: StVO und FSG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 102 Abs 11 und 12 KFG: Mitwirkung bei der Fahrzeugkontrolle, Weiterfahrt verhindern, Überladung, Aufheben der Maßnahme | `kontrolle_mitwirken`, `ueberladung_zwei_prozent`, `weiterfahrt_anderer_lenker`

namespace AustrianLawLean.KFG.Lenkerkontrolle

open Grundlagen.Wertung (Wertung)

/-- § 102 Abs 11 Satz 1: Muss der Lenker das Fahrzeug, einen Teil oder die Ausrüstung zugänglich machen? `fuerKontrolle`: Es dient der Kontrolle kraftfahrrechtlicher Vorschriften. `ohneWerkzeug`: Es geht ohne Werkzeug und besondere Kenntnisse. `gefaehrlich`: Er würde sich oder andere gefährden.
    * @key 10011384/p102/abs11/satz1 -/
def zugaenglichMachen (fuerKontrolle ohneWerkzeug gefaehrlich : Bool) (zumutbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (fuerKontrolle && ohneWerkzeug && !gefaehrlich)) zumutbar

/-- § 102 Abs 11 Satz 2: Darf die Polizei annehmen, dass das Fahrzeug nicht in Ordnung und gefährlich ist? `pflicht`: Ergebnis von `zugaenglichMachen`. `verweigert`: Der Lenker wirkt nicht mit. `kontrolleVerhindert`: Deshalb lässt sich das Fahrzeug nicht prüfen.
    * @key 10011384/p102/abs11/satz2 -/
def mangelAnnehmen (pflicht : Wertung) (verweigert kontrolleVerhindert : Bool) : Wertung := Wertung.und pflicht (Wertung.ofBool (verweigert && kontrolleVerhindert))

/-- § 102 Abs 11 Satz 3 mit § 57 Abs 8: Darf die Polizei deswegen Zulassungsschein und Kennzeichentafeln abnehmen? `gefahrImVerzug`: Sie steht unabhängig von der Weigerung fest. Folgt sie nur aus der Weigerung, ist es offen (siehe Zweifel).
    * @key 10011384/p102/abs11/satz3 -/
def tafelnAbnehmen (annahme : Wertung) (gefahrImVerzug : Bool) : Wertung := Wertung.und annahme (if gefahrImVerzug then .ja else .offen)

/-- § 102 Abs 12 lit g: Ist die Verkehrssicherheit wegen Überladung gefährdet? Alles in Kilogramm. Über 2 % beim Gesamtgewicht oder über 6 % bei der Achslast immer, darunter kommt es auf `sonstGefaehrlich` an. -/
def ueberladungGefaehrlich (gewicht hoechstgewicht achslast hoechstachslast : Nat) (sonstGefaehrlich : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (102 * hoechstgewicht < 100 * gewicht) || decide (106 * hoechstachslast < 100 * achslast)))
    (Wertung.und (Wertung.ofBool (decide (hoechstgewicht < gewicht) || decide (hoechstachslast < achslast))) sonstGefaehrlich)

/-- Verstöße, bei denen die Polizei die Weiterfahrt verhindern darf. -/
inductive Grund where
  /-- Lit a: nicht zugelassen. -/
  | keineZulassung
  /-- Lit b: kein oder falsches Kennzeichen. -/
  | kennzeichen
  /-- Lit c: Auflagen der Genehmigung nicht erfüllt. -/
  | auflagen (gefaehrdet : Wertung)
  /-- Lit d: ausländisches Moped, das nach § 85 nicht fahren darf. -/
  | auslaendischesMoped
  /-- Lit f: Winterreifen oder Schneeketten fehlen. -/
  | winterausruestung (gefaehrdet : Wertung)
  /-- Lit g: Beladung, Anhänger, Personen, Überladung. -/
  | ladungOderAnhaenger (gefaehrdet : Wertung)
  /-- Lit h: offenbar übermüdet. -/
  | uebermuedet (offenbar : Wertung)
  /-- Lit i, j, l: Fahrtschreiber oder Fahrerkarte. -/
  | fahrtschreiber
  /-- Lit k, l: Lenk- und Ruhezeiten oder Mindestalter. -/
  | lenkzeit
  /-- Ein anderer Verstoß. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 102 Abs 12: Darf die Polizei die Weiterfahrt nach dieser Bestimmung verhindern? Andere Gesetze können es zusätzlich erlauben.
    * @key 10011384/p102/abs12/satz1
    * @key 10011384/p102/abs12/lita
    * @key 10011384/p102/abs12/litb
    * @key 10011384/p102/abs12/litc
    * @key 10011384/p102/abs12/litd
    * @key 10011384/p102/abs12/litf
    * @key 10011384/p102/abs12/litg
    * @key 10011384/p102/abs12/lith
    * @key 10011384/p102/abs12/liti
    * @key 10011384/p102/abs12/litj
    * @key 10011384/p102/abs12/litk
    * @key 10011384/p102/abs12/litl
    * @key 10011384/p102/abs12/s1/satz1 -/
def weiterfahrtVerhindern (g : Grund) : Wertung :=
  match g with
  | .auflagen w | .winterausruestung w | .ladungOderAnhaenger w | .uebermuedet w => w
  | .anderer => .nein
  | _ => .ja

/-- § 102 Abs 12 Satz 3 und 4: Muss die Polizei die Maßnahme aufheben? `grundWeg`: Der Grund ist weggefallen. `andererLenker`: Jemand, der fahren darf, will das Fahrzeug übernehmen. `umgeladen`: Die Überlast ist abgeladen oder umgeladen.
    * @key 10011384/p102/abs12/s1/satz2
    * @key 10011384/p102/abs12/s1/satz3 -/
def aufheben (g : Grund) (grundWeg andererLenker umgeladen : Bool) : Bool :=
  grundWeg || match g with
    | .auslaendischesMoped | .uebermuedet _ | .fahrtschreiber | .lenkzeit => andererLenker
    | .ladungOderAnhaenger _ => umgeladen
    | _ => false

/-- Wer die Kosten einer Begleitung trägt. -/
inductive Kosten where
  | zulassungsbesitzer
  | niemand
  deriving DecidableEq, Repr

/-- § 102 Abs 12 Satz 5: Darf das zu schwere Fahrzeug langsam und mit Begleitung zu einer nahen geeigneten Stelle fahren? `hierMoeglich`: Es lässt sich an Ort und Stelle abladen. Die Polizei darf es erlauben, muss aber nicht.
    * @key 10011384/p102/abs12/s1/satz4 -/
def begleitetWeiter (hierMoeglich naheStelle : Bool) : Wertung := if hierMoeglich || !naheStelle then .nein else .offen

/-- § 102 Abs 12 letzter Satz: Wer zahlt die Begleitung?
    * @key 10011384/p102/abs12/s1/satz5 -/
def begleitkosten (begleitet : Bool) : Kosten := if begleitet then .zulassungsbesitzer else .niemand

/-! ### Sätze -/

/-- **Mitwirken:** Kofferraum und Motorhaube muss man öffnen. Was Werkzeug braucht oder gefährlich ist, nicht. -/
theorem kontrolle_mitwirken :
    zugaenglichMachen true true false .ja = .ja ∧ zugaenglichMachen true false false .ja = .nein ∧ zugaenglichMachen true true true .ja = .nein ∧ zugaenglichMachen false true false .ja = .nein ∧ zugaenglichMachen true true false .nein = .nein := by decide

/-- **Verweigern:** Die Polizei darf einen gefährlichen Mangel annehmen, wenn die Kontrolle daran scheitert. Ob sie die Kennzeichentafeln allein deshalb abnehmen darf, ist offen. -/
theorem kontrolle_verweigern :
    mangelAnnehmen .ja true true = .ja ∧ mangelAnnehmen .ja true false = .nein ∧ mangelAnnehmen .ja false true = .nein ∧ mangelAnnehmen .nein true true = .nein ∧ tafelnAbnehmen .ja false = .offen ∧ tafelnAbnehmen .ja true = .ja ∧ tafelnAbnehmen .nein true = .nein := by decide

/-- **Überladung:** Bei 3.500 kg ist ab 3.571 kg Schluss, bei 1.000 kg Achslast ab 1.061 kg. Darunter kommt es auf die Gefahr im Einzelfall an. -/
theorem ueberladung_zwei_prozent :
    ueberladungGefaehrlich 3570 3500 900 1000 .nein = .nein ∧ ueberladungGefaehrlich 3571 3500 900 1000 .nein = .ja ∧ ueberladungGefaehrlich 3000 3500 1060 1000 .nein = .nein ∧ ueberladungGefaehrlich 3000 3500 1061 1000 .nein = .ja ∧ ueberladungGefaehrlich 3510 3500 900 1000 .ja = .ja ∧ ueberladungGefaehrlich 3000 3500 1010 1000 .offen = .offen ∧ ueberladungGefaehrlich 3500 3500 1000 1000 .ja = .nein := by decide

/-- **Weiterfahrt verhindern:** ohne Zulassung immer, ohne Winterreifen nur, wenn es deshalb gefährlich ist. -/
theorem weiterfahrt_verhindern :
    weiterfahrtVerhindern .keineZulassung = .ja ∧ weiterfahrtVerhindern .kennzeichen = .ja ∧ weiterfahrtVerhindern .auslaendischesMoped = .ja ∧ weiterfahrtVerhindern .fahrtschreiber = .ja ∧ weiterfahrtVerhindern .lenkzeit = .ja ∧ weiterfahrtVerhindern .anderer = .nein ∧
    weiterfahrtVerhindern (.winterausruestung .nein) = .nein ∧ weiterfahrtVerhindern (.winterausruestung .ja) = .ja ∧ weiterfahrtVerhindern (.auflagen .offen) = .offen ∧ weiterfahrtVerhindern (.ladungOderAnhaenger .ja) = .ja ∧ weiterfahrtVerhindern (.uebermuedet .ja) = .ja := by decide

/-- **Anderer Lenker:** Bei Übermüdung darf jemand anderer weiterfahren, ohne Zulassung niemand. -/
theorem weiterfahrt_anderer_lenker :
    aufheben (.uebermuedet .ja) false true false = true ∧ aufheben .fahrtschreiber false true false = true ∧ aufheben .lenkzeit false true false = true ∧ aufheben .keineZulassung false true true = false ∧ aufheben .keineZulassung true false false = true ∧
    aufheben (.ladungOderAnhaenger .ja) false true false = false ∧ aufheben (.ladungOderAnhaenger .ja) false false true = true := by decide

/-- **Befund:** Ein ausländisches Moped, das nicht fahren darf, ist nach dem Wortlaut freizugeben, sobald ein anderer es lenken will. -/
theorem moped_anderer_lenker_wortlaut :
    weiterfahrtVerhindern .auslaendischesMoped = .ja ∧ aufheben .auslaendischesMoped false true false = true ∧ aufheben .auslaendischesMoped false false true = false := by decide

/-- **Begleitung bei Überladung:** nur, wenn man nicht gleich abladen kann. Die Kosten trägt der Zulassungsbesitzer. -/
theorem ueberladung_begleitung :
    begleitetWeiter true true = .nein ∧ begleitetWeiter false true = .offen ∧ begleitetWeiter false false = .nein ∧ begleitkosten true = .zulassungsbesitzer ∧ begleitkosten false = .niemand := by decide

end AustrianLawLean.KFG.Lenkerkontrolle
