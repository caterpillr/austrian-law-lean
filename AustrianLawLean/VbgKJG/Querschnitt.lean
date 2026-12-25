import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Kinder- und Jugendgesetz (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026 (§§ 2, 12 und 15 erneut gelesen am 25. Dezember 2026). § 2: LVB40005999, § 8: LVB40028038,
§ 12: LVB40037290, § 16: LVB40043358. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in
`stand.json` als `offen` vermerkt.)

§ 2 Abs 1 und 3 Vbg. KJG: „(1) Kinder sind Personen bis zur Vollendung des 14. Lebensjahres.
Jugendliche sind Personen zwischen der Vollendung des 14. und des 18. Lebensjahres.
[…] (3) Der Jugendschutz nach dem 3. Abschnitt dieses Gesetzes gilt nicht beim Bundesheer und im
Zivildienst.“

§ 8 Abs 1 Vbg. KJG: „Aufsichtspersonen sind
a) die Erziehungsberechtigten,
b) über 18 Jahre alte Personen, denen die Aufsicht über Kinder oder Jugendliche vom
   Erziehungsberechtigten vorübergehend oder auf Dauer übertragen wurde,
c) im Rahmen von Veranstaltungen einer Kinder- und Jugendorganisation über 16 Jahre alte Personen, die
   in dieser Kinder- und Jugendorganisation mit der Führung von Kindern oder Jugendlichen betraut und
   dafür ausgebildet wurden.“

§ 12 Vbg. KJG: „(1) Kinder und Jugendliche dürfen sich zu folgenden Zeiten nicht an allgemein
zugänglichen Orten aufhalten:
a) Kinder von 23.00 Uhr bis 5.00 Uhr und
b) Jugendliche bis zum vollendeten 16. Lebensjahr von 1.00 Uhr bis 5.00 Uhr.
(2) Die Beschränkungen des Abs. 1 gelten nicht für Kinder und Jugendliche in Begleitung einer
Aufsichtsperson und auch dann nicht, wenn der Aufenthalt an allgemein zugänglichen Orten aus einem
triftigen Grund erforderlich ist.“

§ 16 Vbg. KJG: „(1) Kindern und Jugendlichen dürfen nicht angeboten, weitergegeben oder überlassen
werden: a) Tabakerzeugnisse, verwandte Erzeugnisse und deren Konsumgeräte; b) sonstige Rausch- und
Suchtmittel […]; dies gilt nicht für Mittel, deren Anwendung dem Kind oder Jugendlichen ärztlich
verschrieben wurde; für alkoholische Getränke gilt Abs. 2.
(2) Alkoholische Getränke dürfen Kindern und Jugendlichen nicht angeboten, weitergegeben oder
überlassen werden, a) sofern die Kinder und Jugendlichen das 16. Lebensjahr noch nicht vollendet haben;
b) auch nach dem vollendeten 16. Lebensjahr, sofern die Jugendlichen bereits offensichtlich
alkoholisiert sind oder es sich um Getränke, die gebrannten Alkohol enthalten, handelt.
(3) Kinder und Jugendliche dürfen nicht erwerben, besitzen oder konsumieren: a) Tabakerzeugnisse,
verwandte Erzeugnisse und deren Konsumgeräte; b) sonstige Rausch- und Suchtmittel […]; dies gilt nicht
für Mittel, deren Anwendung dem Kind oder Jugendlichen ärztlich verschrieben wurde; für alkoholische
Getränke gilt Abs. 4.
(4) Kinder und Jugendliche dürfen alkoholische Getränke nicht erwerben, besitzen oder konsumieren,
a) sofern sie das 16. Lebensjahr noch nicht vollendet haben; b) auch nach dem vollendeten
16. Lebensjahr, sofern es sich um Getränke, die gebrannten Alkohol enthalten, handelt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Auf öffentlichen Veranstaltungen gelten dieselben Ausgehzeiten wie auf der Straße, weil sie allgemein zugängliche Orte sind;
  § 15 (Ausschluss durch den Veranstalter) kommt hinzu (`vbg_veranstaltung_ausgehzeit`).
* Die Jugendorganisation zählt nur bei deren Veranstaltungen und nur mit Ausbildung; ist das unbekannt, bleibt es offen
  (`jugendleitung_unbekannt_offen`).
* **Keine Ortsbeschränkung bei Alkohol und Tabak (§ 16):** Verbote gelten nach dem Wortlaut überall,
  auch in einer Privatwohnung (`privat_auch_verboten`).
* **Aufsichtspersonen in Jugendorganisationen ab 16 (§ 8 Abs 1 lit c):** Vorarlberg setzt dafür
  ausdrücklich das Alter **16** fest (und eine Ausbildung) — eine Mittelstellung zwischen Wien und dem
  Burgenland (gar keine Altersgrenze) und NÖ/Tirol (ab 18) (`jugendorg_ab_16`).
* **Anders als Wien (§ 11 Abs 2 Z 2 WrJSchG) schließt § 16 Abs 1 lit b Vbg. KJG ärztlich verschriebene
  Mittel ausdrücklich auch von der Abgabe aus:** Das Kind darf sie nehmen *und* bekommen
  (`medizinisch_beides_erlaubt`).
* **Offensichtliche Alkoholisierung (§ 16 Abs 2 lit b):** Einem offensichtlich alkoholisierten 16- oder
  17-Jährigen darf kein Alkohol mehr abgegeben werden, auch kein Bier oder Wein.

## Nicht modelliert

* Ausnahme beim Bundesheer und im Zivildienst (§ 2 Abs 3) und Bodensee-Klausel (§ 2 Abs 4).
* Offensichtliche Alkoholisierung (§ 16 Abs 2 lit b), Veranstaltungen (§ 15: Ausschluss durch Veranstalter oder Behörde), Betriebsanlagen (§ 13) und Übertretungen (§ 21).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VbgKJG

open Grundlagen

/-- § 2 Abs 1: Kind (unter 14) oder Jugendlicher (14 bis unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 8 Abs 1: Aufsichtsperson (Erziehungsberechtigter, über 18 mit übertragener Aufsicht, oder
    über 16 in einer Kinder- und Jugendorganisation). `jugendorganisation := true` heißt hier: Die Person ist dort mit der
    Führung betraut, ausgebildet und im Rahmen einer Veranstaltung der Organisation tätig (lit c); sind diese beiden
    Umstände nicht geklärt, fragen Sie `jugendleitungZaehlt`. -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut) ||
    (16 ≤ b.alter && b.jugendorganisation)

/-- § 8 Abs 1 lit c für die Leitung einer Jugendorganisation, mit beiden Bedingungen: `beiVeranstaltung` (im Rahmen einer
    Veranstaltung der Organisation) und `ausgebildet`. `none`: unbekannt. -/
def jugendleitungZaehlt (b : Begleitung) (beiVeranstaltung ausgebildet : Option Bool) : Option Bool :=
  if !(16 ≤ b.alter && b.jugendorganisation) then some false
  else match beiVeranstaltung, ausgebildet with
    | some false, _ => some false
    | _, some false => some false
    | some true, some true => some true
    | _, _ => none

/-- § 12 Abs 1: 5:00 bis 23:00 (unter 14), 5:00 bis 1:00 (14–15), ab 16 frei. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 12 Abs 1 und 2: Ist der Aufenthalt an allgemein zugänglichen Orten erlaubt? Öffentliche Veranstaltungen sind
    allgemein zugängliche Orte. -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    erlaubteZeit a.alter a.zeit || beg || a.rechtfertigenderGrund

/-- § 16 Abs 3 und 4: Ist die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 16 Abs 1 und 2: Ist das Anbieten, Weitergeben oder Überlassen verboten? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) (medizinisch : Bool := false) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 8 Abs 1 lit c: In einer Jugendorganisation reicht 16, nicht aber 15. -/
theorem jugendorg_ab_16 :
    istAufsichtsperson ⟨16, false, false, true⟩ = true ∧
    istAufsichtsperson ⟨15, false, false, true⟩ = false := by
  decide

/-- Anders als im Wiener Jugendschutzgesetz darf ein ärztlich verschriebenes sonstiges Mittel in
    Vorarlberg sowohl genommen als auch abgegeben werden (§ 16 Abs 1 lit b und Abs 3 lit b). -/
theorem medizinisch_beides_erlaubt (alter : Nat) (o : Ort) :
    stoffVerboten alter .rauschmittel .konsumieren o true = false ∧
    abgabeVerboten alter .rauschmittel o true = false := by
  simp [stoffVerboten, abgabeVerboten]

/-- § 16 kennt keine Ortsbeschränkung: Alkohol unter 16 und Tabak unter 18 sind nach dem Wortlaut
    auch in einer Privatwohnung verboten. -/
theorem privat_auch_verboten :
    stoffVerboten 15 .bierWein .konsumieren Ort.privat false = true ∧
    abgabeVerboten 15 .bierWein Ort.privat = true := by
  decide

/-- Ab 16 gelten keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16']

/-- Auf einer öffentlichen Veranstaltung gilt für ein 13-jähriges Kind um 3 Uhr dasselbe Verbot wie auf der Straße; ein
    Elternteil oder ein triftiger Grund öffnet es. -/
theorem vbg_veranstaltung_ausgehzeit :
    aufenthaltErlaubt ⟨13, Ort.veranstaltung, Uhrzeit.um 3 0, none, false, false⟩ = false ∧
    aufenthaltErlaubt ⟨13, Ort.veranstaltung, Uhrzeit.um 3 0, some ⟨40, true, false, false⟩, false, false⟩ = true ∧
    aufenthaltErlaubt ⟨13, Ort.veranstaltung, Uhrzeit.um 3 0, none, true, false⟩ = true := by
  decide

/-- § 8 Abs 1 lit c: Ohne Ausbildung oder außerhalb einer Veranstaltung zählt die Leitung nicht, unbekannt bleibt offen,
    und unter 16 zählt sie nie. -/
theorem jugendleitung_unbekannt_offen :
    jugendleitungZaehlt ⟨16, false, false, true⟩ (some true) (some true) = some true ∧
    jugendleitungZaehlt ⟨16, false, false, true⟩ none (some true) = none ∧
    jugendleitungZaehlt ⟨16, false, false, true⟩ (some true) none = none ∧
    jugendleitungZaehlt ⟨16, false, false, true⟩ (some false) none = some false ∧
    jugendleitungZaehlt ⟨16, false, false, true⟩ none (some false) = some false ∧
    jugendleitungZaehlt ⟨15, false, false, true⟩ (some true) (some true) = some false ∧
    jugendleitungZaehlt ⟨30, false, false, false⟩ (some true) (some true) = some false := by
  decide

/-- § 16 Abs 3 nennt Tabakerzeugnisse und verwandte Erzeugnisse, keine Nikotinbeutel; ob „verwandte Erzeugnisse“ oder die
    Rauschmittel nach lit b sie erfassen, ist offen. -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .offen else .nein

end AustrianLawLean.VbgKJG
