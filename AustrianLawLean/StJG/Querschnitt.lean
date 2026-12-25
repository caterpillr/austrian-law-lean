import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Jugendgesetz (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 2: LST40033022, § 15: LST40022866,
§ 18: LST40033031. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in `stand.json` als
`offen` vermerkt.)

§ 2 Z 1, 2, 4, 6 StJG (Auszug): „Im Sinne dieses Gesetzes bedeuten:
1. Kinder: Personen bis zum vollendeten 14. Lebensjahr;
2. Jugendliche: Personen ab dem vollendeten 14. Lebensjahr bis zum vollendeten 18. Lebensjahr;
[…] 4. Erwachsene: Personen ab dem vollendeten 18. Lebensjahr;
[…] 6. Aufsichtspersonen: a) Erziehungsberechtigte b) Erwachsene, denen die Aufsicht beruflich
anvertraut oder von einem Erziehungsberechtigten vorübergehend oder auf Dauer übertragen ist; dies ist
von der Aufsichtsperson glaubhaft zu machen.“

§ 15 StJG: „(1) Für den Aufenthalt an allgemein zugänglichen Orten (z. B. Plätzen, Straßen, Parks,
Freiland, Verkehrsmittel usw.), in Betrieben (insbesondere Handelsbetrieben, Gastbetrieben,
Buschenschenken) und Vereinslokalen sowie für den Besuch von öffentlichen und nicht öffentlichen
Veranstaltungen gilt Abs. 2 als maximaler Zeitrahmen. Wie weit dieser Zeitrahmen ausgeschöpft werden
darf, bestimmen ausschließlich die Erziehungsberechtigten.
(2) Der Aufenthalt ist erlaubt
1. ohne Begleitung einer Aufsichtsperson
   a) bis zum vollendeten 14. Lebensjahr in der Zeit von 5 bis 23 Uhr,
   b) vom vollendeten 14. Lebensjahr bis zum vollendeten 16. Lebensjahr in der Zeit von 5 bis 1 Uhr,
   c) ab dem vollendeten 16. Lebensjahr unbegrenzt.
   Diese Zeiten gelten einerseits nicht für jenen Bereich, der von der Wohnung der Aufsichtsperson aus
   beaufsichtigbar ist und auch tatsächlich beaufsichtigt wird sowie andererseits nicht für Jugendliche,
   wenn sie sich bereits vor 5 Uhr an allgemein zugänglichen Orten aufhalten müssen, um rechtzeitig zum
   Betriebs- oder Ausbildungsort zu gelangen (wie Bäckerlehrlinge und dergleichen).
2. in Begleitung einer Aufsichtsperson ohne zeitliche Begrenzung, sofern dies mit den Zielen des
   Jugendschutzes vereinbar und das Kindeswohl nicht gefährdet ist.“

§ 18 StJG (Auszug): „(1) Bis zum vollendeten 16. Lebensjahr sind der Erwerb, Besitz und Konsum von
alkoholischen Getränken verboten.
(2) Darüber hinaus sind bis zum vollendeten 18. Lebensjahr verboten 1. der Erwerb, Besitz und Konsum
von Tabak- und verwandten Erzeugnissen und von sonstigen Nikotinerzeugnissen sowie der Erwerb und
Besitz aller zu deren Verwendung bestimmten Geräte zur Konsumation (z. B. Wasserpfeifen,
Tabakerhitzer); 2. der Erwerb, Besitz und Konsum von Getränken mit gebranntem Alkohol sowie von
spirituosenhältigen Mischgetränken, insbesondere ‚Alkopops‘. Der Konsum von sonstigen alkoholischen
Getränken ist nur in dem Ausmaß zulässig, als dadurch keine wesentliche psychische oder physische
Beeinträchtigung vorliegt.
(3) Bis zum vollendeten 18. Lebensjahr sind der Erwerb, Besitz und Konsum von Drogen und ähnlichen
Stoffen […] verboten, außer deren Anwendung wird ärztlich angeordnet.
(4) Verboten ist jede Form der Abgabe (wie verschenken, anbieten, verkaufen, überlassen usw.) von
Waren an Kinder und Jugendliche, die diese gemäß Abs. 1, 2 und 3 nicht erwerben, besitzen und
konsumieren dürfen. […]
(5) Abweichend von Abs. 1 und 2 Z 2 sind der Besitz, Konsum und die Weitergabe alkoholischer Getränke
Jugendlichen insoweit gestattet, als dies im Rahmen ihrer Berufsausbildung oder -ausübung unerlässlich
ist; die dabei konsumierte Alkoholmenge hat geringfügig zu sein.
(6) Abweichend von Abs. 2 Z 1 sind der Besitz und die Weitergabe von Tabak- und verwandten
Erzeugnissen […] Jugendlichen im Rahmen eines Beschäftigungsverhältnisses gestattet, sofern dies im
Rahmen ihrer Berufsausbildung oder -ausübung unerlässlich ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Kein allgemeiner Heimweg-Tatbestand (§ 15 Abs 2 Z 1):** Stattdessen kennt die Steiermark zwei
  sehr konkrete Ausnahmen: den von der Wohnung der Aufsichtsperson aus beaufsichtigten Bereich sowie
  Jugendliche (ab 14), die vor 5 Uhr zur Arbeit oder Ausbildung müssen („Bäckerlehrlinge“).
* **Ausgehzeiten gelten auch bei nicht öffentlichen Veranstaltungen (§ 15 Abs 1):** Die Steiermark
  zieht den Geltungsbereich hier weiter als die meisten anderen Länder.
* **Keine Ortsbeschränkung bei Alkohol und Tabak (§ 18):** Verbote gelten nach dem Wortlaut überall,
  auch in einer Privatwohnung (`privat_auch_verboten`).
* **Berufsausnahme (§ 18 Abs 5 und 6):** Geringfügiges Verkosten von Alkohol im Rahmen einer
  unerlässlichen Berufsausbildung ist Jugendlichen (ab 14) erlaubt; bei Tabak nur Besitz und Weitergabe,
  nicht der Konsum!

## Nicht modelliert

* Nicht öffentliche Veranstaltungen, Gefährdung des Kindeswohls (§ 15 Abs 2 Z 2).
* Beeinträchtigungsgrenze bei Bier und Wein für 16–17-Jährige (§ 18 Abs 2 Z 2 Satz 2),
  Berufsausbildung (§ 18 Abs 5–6), Glücksspiel, Medien und Strafen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StJG

open Grundlagen

/-- § 2 Z 1 und 2: Kind (unter 14) oder Jugendlicher (14 bis unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 2 Z 6: Aufsichtsperson. -/
def istAufsichtsperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut)

/-- § 15 Abs 2 Z 1: 5:00 bis 23:00 (unter 14), 5:00 bis 1:00 (14–15), ab 16 unbegrenzt. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 15 Abs 1 und 2: Ist der Aufenthalt erlaubt? (Ohne allgemeine Heimweg-Ausnahme.) -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else
    let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
    erlaubteZeit a.alter a.zeit || beg

/-- § 15 Abs 2 Z 1 samt den zwei Ausnahmen: `beaufsichtigterBereich` (von der Wohnung der Aufsichtsperson aus beaufsichtigbar
    und tatsächlich beaufsichtigt) gilt für alle; `wegZurArbeit` (Jugendliche, die vor 5 Uhr unterwegs sein müssen, um rechtzeitig
    zum Betrieb oder zur Ausbildung zu kommen) nur ab 14. -/
def aufenthaltErlaubtMitAusnahmen (a : Aufenthalt) (beaufsichtigterBereich wegZurArbeit : Bool) : Bool :=
  aufenthaltErlaubt a || beaufsichtigterBereich || (decide (14 ≤ a.alter) && wegZurArbeit)

/-- Der beaufsichtigte Bereich hilft auch Kindern; der Weg zur Arbeit erst ab 14. -/
theorem ausnahmen_ausgehzeit :
    aufenthaltErlaubtMitAusnahmen ⟨13, Ort.strasse, Uhrzeit.um 3 0, none, false, false⟩ true false = true ∧
    aufenthaltErlaubtMitAusnahmen ⟨13, Ort.strasse, Uhrzeit.um 3 0, none, false, false⟩ false true = false ∧
    aufenthaltErlaubtMitAusnahmen ⟨14, Ort.strasse, Uhrzeit.um 3 0, none, false, false⟩ false true = true ∧
    aufenthaltErlaubtMitAusnahmen ⟨14, Ort.strasse, Uhrzeit.um 3 0, none, false, false⟩ false false = false := by
  decide

/-- § 18 Abs 1 bis 3: Ist die Handlung verboten (ohne Ortsbeschränkung)? -/
def stoffVerboten (alter : Nat) (s : Stoff) (_h : Handlung) (_o : Ort) (medizinisch : Bool) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin => true
    | .rauschmittel => !medizinisch

/-- § 18 Abs 4: Abgabeverbot (ohne Ortsbeschränkung). -/
def abgabeVerboten (alter : Nat) (s : Stoff) (_o : Ort) : Bool :=
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16
    | .spirituose | .nikotin | .rauschmittel => true

/-- § 18 kennt keine Ortsbeschränkung: Alkohol unter 16 und Tabak unter 18 sind nach dem Wortlaut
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

/-- Konkrete Beispiele (Nicht-Leerheit). -/
theorem beispiele :
    erlaubteZeit 13 (Uhrzeit.um 22 30) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 0 30) = true ∧
    stoffVerboten 16 .bierWein .erwerben Ort.strasse false = false ∧
    stoffVerboten 16 .spirituose .erwerben Ort.strasse false = true := by
  decide

/-- § 2 Z 12a und § 18 Abs 2 Z 1: „sonstige Nikotinerzeugnisse: Nikotinbeutel und …“. -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .ja else .nein

end AustrianLawLean.StJG
