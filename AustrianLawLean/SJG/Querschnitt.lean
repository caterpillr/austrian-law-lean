import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Jugendgesetz (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 22: LSB40022313, § 24: LSB40022315,
§ 36: LSB40028159. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in `stand.json` als
`offen` vermerkt.)

§ 22 Abs 1 S.JG (Auszug): „Im Sinn der Jugendschutzbestimmungen sind:
1. Kinder: Personen, die das 12. Lebensjahr noch nicht vollendet haben;
2. Jugendliche: Personen, die das 12. Lebensjahr, aber noch nicht das 18. Lebensjahr vollendet haben,
   ausgenommen Präsenzdienst, Ausbildungsdienst oder Zivildienst leistende Personen. Sie werden
   unterschieden in: a) Jugendliche, die das 14. Lebensjahr noch nicht vollendet haben (Jugendliche bis
   14 Jahre), b) Jugendliche, die das 14. Lebensjahr, aber noch nicht das 16. Lebensjahr vollendet
   haben (Jugendliche zwischen 14 und 16 Jahren), c) Jugendliche ab dem vollendeten 16. Lebensjahr
   (Jugendliche ab 16 Jahre);
3. Aufsichtspersonen: a) die Erziehungsberechtigten […] b) Personen ab dem vollendeten 18. Lebensjahr,
   denen die Aufsicht über ein Kind oder einen Jugendlichen beruflich oder vertraglich anvertraut ist;
   c) andere Personen ab dem vollendeten 18. Lebensjahr, die vom Erziehungsberechtigten mit der Aufsicht
   im Einzelfall betraut worden sind.“

§ 24 S.JG: „(1) Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr ist es nicht erlaubt, sich
ohne Begleitung einer Aufsichtsperson auf Straßen und Plätzen und anderen allgemein zugänglichen Orten
während der nachstehend angeführten Zeiten aufzuhalten:
a) Kinder in der Zeit von 21:00 Uhr bis 05:00 Uhr;
b) Jugendliche bis 14 Jahre in der Zeit von 23:00 Uhr bis 05:00 Uhr;
c) Jugendliche zwischen 14 und 16 Jahren in der Zeit von 01:00 Uhr bis 05:00 Uhr.
(2) Abs. 1 gilt nicht, wenn
1. sich Kinder oder Jugendliche auf dem Weg nach Hause befinden und der Heimweg rechtzeitig angetreten
   worden ist und ordnungsgemäß fortgesetzt wird;
2. der Aufenthalt von Jugendlichen an allgemein zugänglichen Orten zu den im Abs. 1 festgelegten Zeiten
   durch ihre berufliche Tätigkeit oder Ausbildung bedingt ist.“

§ 36 S.JG (Auszug): „(1) Kindern und Jugendlichen bis zum vollendeten 16. Lebensjahr sind der Erwerb,
der Besitz und der Konsum von alkoholischen Getränken nicht erlaubt. Jugendlichen ab dem vollendeten
16. Lebensjahr sind der Erwerb, der Besitz und der Konsum von Getränken, die gebrannten Alkohol
beinhalten und mehr als 0,5 Volumenprozent Alkoholgehalt aufweisen, […] nicht erlaubt. Sonstige
alkoholische Getränke dürfen von Jugendlichen ab dem vollendeten 16. Lebensjahr nur insoweit konsumiert
werden, als durch den Konsum nicht offenkundig ein Zustand der Berauschung hervorgerufen oder verstärkt
wird. An Kinder und Jugendliche dürfen keine alkoholischen Getränke ausgeschenkt oder sonst abgegeben
werden, die sie nicht erwerben, besitzen oder konsumieren dürfen. […]
(2) Kindern und Jugendlichen sind der Erwerb, der Besitz und der Konsum von Tabakwaren (§ 1 Z 1 bis 1l
und Z 8 TNRSG) nicht erlaubt. Ihnen dürfen auch keine Tabakwaren verkauft oder sonst abgegeben werden.
[…]
(2a) Kindern und Jugendlichen sind der Erwerb, der Besitz und der Konsum von nikotinhaltigen
Erzeugnissen, […] insbesondere Nikotinbeutel, nicht erlaubt. […] Dies gilt nicht für Erzeugnisse, deren
Anwendung Kindern oder Jugendlichen ärztlich verschrieben wurde.
(3) Kindern und Jugendlichen ist die missbräuchliche Verwendung von Drogen und Stoffen untersagt […].“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Einziges Bundesland mit eigener Altersgrenze 12 Jahre (§ 22 Abs 1 Z 1, § 24 Abs 1 lit a):**
  In Salzburg sind „Kinder“ Personen unter **12** (nicht unter 14!), und ihre Ausgehzeit endet schon
  um **21:00 Uhr** (`kinder_unter_12_bis_21_uhr`). Für 12- bis 13-Jährige gilt dagegen bis 23:00 Uhr,
  für 14- bis 15-Jährige bis 1:00 Uhr, ab 16 frei.
* **Keine Ortsbeschränkung bei Alkohol und Tabak (§ 36):** Verbote gelten nach dem Wortlaut überall,
  auch in einer Privatwohnung (`privat_auch_verboten`).
* **Berauschungsverbot für 16- und 17-Jährige (§ 36 Abs 1 Satz 3):** Bier und Wein sind ab 16 nur
  erlaubt, solange kein Zustand der Berauschung offenkundig hervorgerufen oder verstärkt wird.
* **Aufsichtspersonen mit wirtschaftlichem Eigeninteresse ausgeschlossen (§ 22 Abs 1 Z 3 letzter Satz).**

## Nicht modelliert

* Ausnahme für Präsenz-, Ausbildungs- und Zivildiener (§ 22 Abs 1 Z 2).
* Berauschungsverbot (§ 36 Abs 1 Satz 3), ärztlich verschriebene Nikotinerzeugnisse (§ 36 Abs 2a),
  0,5-Volumenprozent-Schwelle, wirtschaftliches Eigeninteresse bei Aufsichtspersonen, Gastgewerbe
  (§ 25), Veranstaltungen (§ 33) und Strafen (§ 40).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SJG

open Grundlagen

/-- § 22 Abs 1 Z 1: Kind im Salzburger Jugendgesetz ist, wer das 12. Lebensjahr noch nicht vollendet hat. -/
def kind (alter : Nat) : Bool := alter < 12

/-- § 22 Abs 1 Z 1 und 2: Kind oder Jugendlicher (unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 22 Abs 1 Z 3: Aufsichtsperson. -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut)

/-- § 24 Abs 1: 5:00 bis 21:00 (unter 12), 5:00 bis 23:00 (12–13), 5:00 bis 1:00 (14–15), ab 16 frei. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 12 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 21 0) t
  else if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 24 Abs 1 und 2: Ist der Aufenthalt erlaubt? (`rechtfertigenderGrund` steht für rechtzeitigen
    Heimweg oder berufliche Tätigkeit bzw. Ausbildung nach Abs 2.) -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !a.ort.allgemeinZugaenglich then true
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    erlaubteZeit a.alter a.zeit || beg || a.rechtfertigenderGrund

/-- § 36 Abs 1 bis 3: Ist die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 36 Abs 1, 2, 2a: Ist Ausschank oder Abgabe verboten (ohne Ortsbeschränkung)? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => false  -- nicht modelliert; `Jugendschutz.darfAbgeben` gibt `none`

/-- Salzburger Besonderheit (§ 24 Abs 1 lit a): Ein 11-Jähriger darf um 21:30 nicht mehr allein
    draußen sein, ein 12-Jähriger schon (bis 23:00 Uhr). -/
theorem kinder_unter_12_bis_21_uhr :
    erlaubteZeit 11 (Uhrzeit.um 21 0) = true ∧
    erlaubteZeit 11 (Uhrzeit.um 21 30) = false ∧
    erlaubteZeit 12 (Uhrzeit.um 21 30) = true := by
  decide

/-- § 36 kennt keine Ortsbeschränkung: Alkohol unter 16 und Tabak unter 18 sind nach dem Wortlaut
    auch in einer Privatwohnung verboten. -/
theorem privat_auch_verboten :
    stoffVerboten 15 .bierWein .konsumieren Ort.privat false = true ∧
    abgabeVerboten 15 .bierWein Ort.privat = true := by
  decide

/-- Ab 16 gelten keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h12 : ¬ a.alter < 12 := by omega
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h12, h14, h16']

/-- § 36 Abs 2a: „insbesondere Nikotinbeutel, nicht erlaubt“ (ärztlich verschriebene Erzeugnisse ausgenommen, nicht modelliert). -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .ja else .nein

end AustrianLawLean.SJG
