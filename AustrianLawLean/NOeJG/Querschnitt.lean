import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Jugendgesetz (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 12: LNO40003768, § 15: LNO40037051,
§ 18: LNO40037054. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in `stand.json` als
`offen` vermerkt.)

§ 12 NÖ JG: „(1) Junge Menschen im Sinne dieses Gesetzes sind Personen bis zum vollendeten
18. Lebensjahr. Verheiratete, Zivildiener und Angehörige des Bundesheeres gelten nicht als junge
Menschen im Sinne dieses Gesetzes, auch wenn sie noch nicht das 18. Lebensjahr vollendet haben.
(2) Begleitpersonen sind Personen, die das 18. Lebensjahr vollendet haben und a) denen von den
Erziehungsberechtigten die Aufsicht über junge Menschen beruflich, vertraglich oder vorübergehend
anvertraut wird oder b) die im Rahmen von Jugendorganisationen für die Beaufsichtigung von jungen
Menschen verantwortlich sind.“

§ 15 Abs 1 bis 3 NÖ JG: „(1) Der Aufenthalt an allgemein zugänglichen Orten und der Besuch von
öffentlichen Veranstaltungen ist jungen Menschen bis zur Vollendung des 14. Lebensjahres nur in der
Zeit von 5.00 Uhr bis 23.00 Uhr und bis zur Vollendung des 16. Lebensjahres nur in der Zeit von
5.00 Uhr bis 1.00 Uhr erlaubt.
(2) Darüber hinaus dürfen junge Menschen bis zur Vollendung des 16. Lebensjahres nur in Begleitung
von Erziehungsberechtigten oder Begleitpersonen sich an allgemein zugänglichen Orten aufhalten oder
öffentliche Veranstaltungen besuchen oder wenn ein rechtfertigender Grund vorliegt.
(3) Solche allgemein zugängliche Orte sind insbesondere öffentliche Straßen und Plätze, öffentliche
Verkehrsmittel, Schulen, Handelsbetriebe, Gaststätten und sonstige Lokale wie z. B. Vereinslokale,
Buschenschanken, soweit in den folgenden Bestimmungen des Gesetzes nichts anderes bestimmt ist.“

§ 18 NÖ JG (Auszug): „(1) Junge Menschen bis zur Vollendung des 16. Lebensjahres dürfen alkoholische
Getränke (auch in Form von Mischgetränken) an allgemein zugänglichen Orten und bei öffentlichen
Veranstaltungen weder erwerben noch besitzen noch konsumieren.
(2) Junge Menschen bis zur Vollendung des 18. Lebensjahres dürfen alkoholische Getränke, wenn diese
gebrannten Alkohol beinhalten (auch in Form von Mischgetränken), Tabakerzeugnisse und verwandte
Erzeugnisse […] an allgemein zugänglichen Orten und bei öffentlichen Veranstaltungen weder erwerben
noch besitzen noch konsumieren. […]
(3) Jungen Menschen bis zur Vollendung des 16. Lebensjahres dürfen alkoholische Getränke nach Abs. 1,
jungen Menschen bis zur Vollendung des 18. Lebensjahres dürfen alkoholische Getränke, Tabakerzeugnisse,
verwandte Erzeugnisse und Wasserpfeifen nach Abs. 2, an allgemein zugänglichen Orten und bei
öffentlichen Veranstaltungen weder angeboten noch an sie abgegeben […] werden.
(4) Junge Menschen dürfen Drogen und Stoffe […] nicht besitzen, verwenden oder zu sich nehmen. Dies
gilt nicht, wenn deren Anwendung über ärztliche Anordnung zu Heilzwecken erfolgt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Ostregion-Gleichlauf:** Bei Ausgehzeiten (§ 15) und bei Alkohol und Tabak (§ 18) gelten dieselben
  Alters- und Zeitgrenzen wie in Wien und im Burgenland; die Alkohol- und Tabakverbote beschränken
  sich ausdrücklich auf allgemein zugängliche Orte und öffentliche Veranstaltungen (`privat_kein_verbot`).
* **Schulen sind in Niederösterreich ausdrücklich allgemein zugängliche Orte (§ 15 Abs 3):** Dadurch
  gelten die Alkohol- und Tabakverbote des § 18 auch in Schulen — aber anders als in Wien gilt für
  16- und 17-Jährige kein eigenes Konsumverbot für Bier und Wein in der Schule nach dem NÖ JG.
* **Begleitperson erst ab 18 (§ 12 Abs 2):** Anders als in Wien und im Burgenland müssen auch
  Aufsichtspersonen in Jugendorganisationen das 18. Lebensjahr vollendet haben (`begleitperson_ab_18`).

## Nicht modelliert

* Ausnahme für (ausländisch) Verheiratete, Zivildiener und Bundesheerangehörige (§ 12 Abs 1).
* Aufenthaltsverbote (§ 16), Filme/Theater (§ 17), Medien (§ 19), Strafen (§§ 23, 24) und die
  Jugendförderung (Teil I).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeJG

open Grundlagen

/-- § 12 Abs 1: junger Mensch (unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 12 Abs 2 + § 15 Abs 2: Erziehungsberechtigter oder volljährige Begleitperson. -/
def istBegleitperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && (b.aufsichtAnvertraut || b.jugendorganisation))

/-- § 15 Abs 1: erlaubte Aufenthaltszeiten ohne Begleitung und ohne rechtfertigenden Grund. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 15 Abs 1 bis 3: Ist der Aufenthalt erlaubt? (Schulen zählen nach Abs 3 zu den allgemein
    zugänglichen Orten.) -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung || a.ort.schule) then true
  else
    let beg := match a.begleitung with | some b => istBegleitperson b | none => false
    erlaubteZeit a.alter a.zeit || beg || a.rechtfertigenderGrund

/-- § 18 Abs 1, 2 und 4: Ist dem jungen Menschen die Handlung verboten? Der Erwerb sonstiger Rauschmittel
    ist in Abs 4 nicht genannt; `false` ist dort nur Platzhalter, `Jugendschutz.darf` gibt `none`. -/
def stoffVerboten (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (medizinisch : Bool) : Bool :=
  let oeff := o.allgemeinZugaenglich || o.oeffentlicheVeranstaltung || o.schule
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16 && oeff
    | .spirituose | .nikotin => oeff
    | .rauschmittel => decide (h ≠ .erwerben) && !medizinisch

/-- § 18 Abs 3: Ist Anbieten oder Abgeben verboten? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (o : Ort) : Bool :=
  let oeff := o.allgemeinZugaenglich || o.oeffentlicheVeranstaltung || o.schule
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16 && oeff
    | .spirituose | .nikotin => oeff
    | .rauschmittel => false  -- nicht modelliert; `Jugendschutz.darfAbgeben` gibt `none`

/-- In einer Privatwohnung verbietet § 18 weder Alkohol noch Tabak. -/
theorem privat_kein_verbot (alter : Nat) (s : Stoff) (hs : s ≠ .rauschmittel) (h : Handlung)
    (m : Bool) :
    stoffVerboten alter s h Ort.privat m = false ∧ abgabeVerboten alter s Ort.privat = false := by
  cases s <;> simp_all [stoffVerboten, abgabeVerboten, Ort.privat]

/-- In Niederösterreich muss auch eine Begleitperson aus einer Jugendorganisation mindestens 18 sein
    (anders als in Wien und im Burgenland). -/
theorem begleitperson_ab_18 (b : Begleitung) (he : b.erziehungsberechtigt = false)
    (h : istBegleitperson b = true) : 18 ≤ b.alter := by
  simp_all [istBegleitperson]

/-- Ab 16 gelten keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16']

/-- § 18 Abs 2 verweist auf das TNRSG in der Fassung BGBl. I Nr. 37/2018, die keine tabakfreien Nikotinerzeugnisse kennt; ob
    § 18 Abs 4 (Stoffe, die Süchtigkeit hervorrufen können) Nikotinbeutel erfasst, ist offen. -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .offen else .nein

end AustrianLawLean.NOeJG
