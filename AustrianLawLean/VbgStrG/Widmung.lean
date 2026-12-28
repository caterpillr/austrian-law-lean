import AustrianLawLean.VbgStrG.Zustimmung

/-!
# Vorarlberger Straßengesetz: öffentliche Privatstraßen und Behörden (§§ 30, 31, 59)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 30 `LVB40044396` (gültig ab
10. 8. 2024; davor `LVB40009691` mit demselben Abs 1 und ohne den Satz 2 des Abs 2), § 31 `LVB40041431` (ab 18. 2. 2021), § 59
`LVB40044397` (ab 10. 8. 2024).
Zitate (RIS):
* **§ 30 Abs 1 Satz 3:** „Eine stillschweigende Widmung liegt vor, wenn der Eigentümer der Straße den Gemeingebrauch auf dieser Straße durch mindestens 20 Jahre geduldet hat, ohne dass er durch Absperrungen, Aufschriften oder ähnliche Vorkehrungen unmissverständlich zu erkennen gegeben hat, dass er den Gemeingebrauch nicht oder nur vorübergehend duldet.“
* **§ 30 Abs 2:** „Auf die im Abs. 1 genannten Straßen, die nach ihrer Art nur für den Fußgängerverkehr sowie zum Reiten oder Viehtrieb benützbar sind, finden die Bestimmungen des 7. und 8. Abschnittes keine Anwendung. Auf die im Abs. 1 genannten Straßen, die nicht dem Gemeingebrauch durch Kraftfahrzeuge gewidmet sind, finden die Bestimmungen des 12. Abschnittes keine Anwendung.“
* **§ 31 Abs 3 Satz 2:** „Die Bewilligung ist zu erteilen, wenn durch die Auflassung der Straße bedeutende öffentliche Verkehrsinteressen nicht beeinträchtigt werden.“
* **§ 59 Abs 1 lit c:** „in Angelegenheiten der Genossenschaftsstraßen, der öffentlichen Privatstraßen und des § 33 Abs. 8 der Bürgermeister; wenn aber solche Straßen im Bereich von mehr als einer Gemeinde verlaufen oder einen Anschluss an das Straßennetz außerhalb des Landes darstellen, die Bezirkshauptmannschaft.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026, `LStG Vlbg 2013 §30`: VwGH 11 Treffer, LVwG 9, OGH 0; `LStG Vlbg 1969 §20`: VwGH 10.
* VwGH Ra 2014/06/0038 (22. 11. 2017, `ECLI:AT:VWGH:2017:RA2014060038.L02`): »Schriftliche Mitteilungen an bestimmte Adressaten sind nicht als unmissverständliche Handlungen im Sinne des § 30 Abs. 1 zweiter Satz Vlbg LStG 2013 zu qualifizieren«.
  Nach `.L01` genügt auch eine einmalige Aktion (Bagger, verhängte Mauttafel, Fahrverbotsschild) nicht.
* LVwG Vorarlberg LVwG-343-1/2020-R16 (29. 9. 2020, `ECLI:AT:LVWGVO:2020:LVwG.343.1.2020.R16`): »Das Fehlen eines jeglichen Verkehrsbedürfnisses der Allgemeinheit steht dem Entstehen einer öffentlichen Privatstraße durch stillschweigende Widmung entgegen.«
* LVwG Vorarlberg LVwG-343-3/2025-R19 (23. 3. 2026, `ECLI:AT:LVWGVO:2026:LVwG.343.3.2025.R19`): irrtümliche Einfahrten
  Ortsunkundiger sind keine allgemeine Nutzung.
* VwGH Ro 2014/06/0083 (24. 4. 2017, `ECLI:AT:VWGH:2017:RO2014060083.J06`): »Durch Ausschlusshandlungen des Grundeigentümers (zB.
  Aufstellen von Tafeln) nach Ablauf des im § 30 Vlbg LStG 2013 vorgesehenen Zeitraums kann die Eigenschaft als öffentliche Privatstraße
  nicht beseitigt werden«. Nach `.J01` entsteht die Straße konstitutiv und darf nur mit Bewilligung nach § 31 Abs 3 aufgelassen werden.
* VwGH 2008/06/0193 (27. 1. 2009, zu § 20 LStG 1969): Bei Behinderung ist § 1488 ABGB analog heranzuziehen (siehe Spannungen).

## Geltungsbeginn

Die Funktionen nehmen den Stichtag und sagen vor dem Beginn `none`: § 30 Abs 1 und Abs 2 Satz 1 ab 1. 1. 2013, Abs 2 Satz 2 ab
10. 8. 2024, § 31 ab 18. 2. 2021, § 59 ab 10. 8. 2024. Eine Duldung darf früher begonnen haben (dieselbe Regel stand in § 20 Abs 1 LStG
1969); beginnt sie vor 1970, ist die Antwort `offen`, weil das Recht davor nicht gelesen ist.

## Spannungen

### Sperre nach Vollendung der 20 Jahre: § 1488 ABGB analog oder nur Auflassung mit Bewilligung
**Art:** Höchstgericht

**Wortlaut:** § 31 Abs 3 Satz 1: „Öffentliche Privatstraßen dürfen nur auf Antrag des Straßenerhalters mit Bewilligung der Behörde aufgelassen werden.“ (`LVB40041431`)

**Rechtsprechung:** VwGH 2008/06/0193 vom 27. 1. 2009 (zu § 20 LStG 1969): Bei Behinderung des Gemeingebrauchs ist § 1488 ABGB analog
heranzuziehen (drei Jahre vor dem Feststellungsverfahren); darauf verweist auch Ra 2014/06/0038 vom 22. 11. 2017
(`ECLI:AT:VWGH:2017:RA2014060038.L03`). Ro 2014/06/0083 vom 24. 4. 2017 zum geltenden Gesetz (`.J06`): Ausschlusshandlungen nach Ablauf
des Zeitraums beseitigen die Eigenschaft nicht.

**Modell:** Sind die 20 Jahre ab dem 1. 1. 2013 vollendet, ist eine spätere Sperre unbeachtlich (`sperre_danach_unbeachtlich`). Waren sie
schon vorher vollendet und blieb die Sperre drei Jahre unwidersprochen, ist die Antwort `offen` (`sperre_danach_altfall_offen`); diese
Abgrenzung nach dem Vollendungstag ist eine Lesart.

### Einmal in 20 Jahren eine Tafel oder nur eine dauerhafte Sperre
**Art:** Materialien

**Wortlaut:** § 30 Abs 1 Satz 3: „durch Absperrungen, Aufschriften oder ähnliche Vorkehrungen unmissverständlich zu erkennen gegeben
hat“ (`LVB40044396`)

**Materialien:** 36. Beilage 1968 zum XX. Vorarlberger Landtag zu § 20 LStG 1969, nach der Wiedergabe in LVwG-343-1/2020-R16 (die
Beilage selbst nicht gelesen): Es genüge, ‚einmal im Laufe von 20 Jahren eine Tafel‘ mit Aufschriften wie ‚Privatweg‘ aufzustellen.

**Rechtsprechung:** VwGH Ra 2014/06/0038 vom 22. 11. 2017 (`ECLI:AT:VWGH:2017:RA2014060038.L01`): Eine einmalige Aktion ist kein
Hindernis; nur nachhaltige Handlungen zählen.

**Modell:** Eine dauerhaft stehende Aufschrift ist `.unmissverstaendlich`, eine einmalige Sperraktion `.einmalig`; für die einmal
aufgestellte Aufschrift unbekannter Dauer (`.einmalAufschrift`) ist die Antwort `offen`.

## Befunde

* **Wer den Gemeingebrauch nur schriftlich an bestimmte Personen untersagt oder nur in einer einmaligen Aktion sperrt, verhindert die
  Widmung nach 20 Jahren nicht. Ob eine nur einmal aufgestellte Tafel genügt, ist offen.**

## Nicht modelliert

* § 30 Abs 1 Satz 1, 2 und 4 (Abgrenzung zu Bundes-, Landes-, Gemeinde- und Genossenschaftsstraßen, Verlaufsänderung) als
  Tatsachen; die ausdrückliche Erklärung ist eine Willenserklärung (VwGH Ro 2014/06/0083, `.J05`), hier als Eingabe.
* § 31 Abs 1 (Erhalter ist der Grundeigentümer; andere Verpflichtungen bleiben).
* § 59 Abs 2; Zuständigkeiten, die das Gesetz an anderer Stelle abweichend regelt (§ 59 Abs 1 Einleitung).
-/

-- Modultabelle: §§ 30, 31, 59 Vorarlberger Straßengesetz (stillschweigende Widmung nach 20 Jahren, Entbindung, Auflassung, Behörde) | `keine_widmung_vor_zwanzig_jahren`, `sperre_danach_unbeachtlich`

namespace AustrianLawLean.VbgStrG.Widmung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgStrG.Zustimmung (seit ab2013 ab2021)

/-- Inkrafttreten der Fassungen der §§ 30 Abs 2 Satz 2 und 59 (LGBl. Nr. 51/2024). -/
def ab2024 : Datum := ⟨2024, 8, 10⟩

/-! ## Stillschweigende Widmung (§ 30 Abs 1) -/

/-- Womit sich der Eigentümer gegen den Gemeingebrauch gewendet hat. -/
inductive Sperre where
  /-- Absperrungen, Aufschriften oder ähnliche Vorkehrungen, nachhaltig und unmissverständlich. -/
  | unmissverstaendlich
  /-- Nur eine einmalige, kurze Aktion (VwGH Ra 2014/06/0038, L01: etwa ein Bagger, ein verhängtes Schild). -/
  | einmalig
  /-- Eine Aufschrift, einmal aufgestellt, deren Dauer nicht feststeht: Nach den Materialien zu § 20 LStG 1969 genügt das. -/
  | einmalAufschrift
  /-- Nur schriftliche Mitteilungen an bestimmte Adressaten. -/
  | schreiben
  deriving DecidableEq, Repr

/-- Eine Sperre mit ihrem Beginn; `widersprochen`: Die Benützer oder die Gemeinde haben sich ihr widersetzt. -/
structure Ereignis where
  art : Sperre
  beginn : Datum
  widersprochen : Bool

/-- Vollendung der 20 Jahre; bloßer Zeitablauf, daher ohne Verschiebung (**Lesart**). -/
def vollendung (beginn : Datum) : Datum := beginn.plusJahre 20

/-- **§ 30 Abs 1 Sätze 2 und 3**: Ist am `stichtag` eine stillschweigende Widmung eingetreten? Die Duldung beginnt mit `beginn`; `nutzung` ist
    die allgemeine Benützung durch einen unbestimmten Personenkreis mit Verkehrsbedürfnis (LVwG-343-1/2020, -3/2025), `sperre` die
    Gegenhandlung. Eine unmissverständliche, dauerhafte Sperre vor der Vollendung hindert die Widmung (VwGH Ra 2014/06/0038, L01 und
    L02); bei einer nur einmal aufgestellten Aufschrift vor der Vollendung ist die Antwort `offen` (siehe Spannungen). Nach der Vollendung ist sie unbeachtlich (VwGH
    Ro 2014/06/0083, J06); nur wenn die 20 Jahre schon vor dem 1. 1. 2013 um waren und die Sperre drei Jahre unwidersprochen blieb, ist die
    Antwort `offen` (§ 1488 ABGB analog, VwGH 2008/06/0193). `none` vor dem 1. 1. 2013.
    @key 20000752/p30/abs1/satz2
    @key 20000752/p30/abs1/satz3 -/
def stillschweigendGewidmet (stichtag beginn : Datum) (nutzung : Wertung) (sperre : Option Ereignis) : Option Wertung :=
  seit ab2013 stichtag (
    if stichtag.lt (vollendung beginn) then .nein
    else
      let grund : Wertung := if beginn.jahr < 1970 then Wertung.und nutzung .offen else nutzung
      match sperre with
      | none => grund
      | some e =>
        match e.art with
        | .schreiben | .einmalig => grund
        | .einmalAufschrift => if e.beginn.lt (vollendung beginn) then Wertung.und grund .offen else grund
        | .unmissverstaendlich =>
          if e.beginn.lt (vollendung beginn) then Wertung.und grund .nein
          else if (vollendung beginn).lt ab2013 && !e.widersprochen && (e.beginn.plusJahre 3).le stichtag then
            Wertung.und grund .offen
          else grund)

/-- **§ 30 Abs 1 Satz 2**: Liegt eine öffentliche Privatstraße vor? Durch ausdrückliche Widmung (Willenserklärung des Eigentümers) oder
    durch stillschweigende. Ob die Straße Bundes-, Landes-, Gemeinde- oder Genossenschaftsstraße ist, ist die Tatsache `andereArt`.
    @key 20000752/p30/abs1/satz1
    @nicht-modelliert 20000752/p30/abs1/satz4: Eine bloße Verlaufsänderung berührt die Widmung nicht; die Funktionen kennen den Verlauf nicht. -/
def oeffentlichePrivatstrasse (andereArt ausdruecklichErklaert : Bool) (stillschweigend : Wertung) : Wertung :=
  if andereArt then .nein else Wertung.oder (.ofBool ausdruecklichErklaert) stillschweigend

/-! ## Anwendbare Abschnitte (§ 30 Abs 2) -/

/-- **§ 30 Abs 2**: Gilt der Abschnitt `abschnitt` für die öffentliche Privatstraße? Die Abschnitte 7 und 8 nicht, wenn sie nur zu Fuß,
    zum Reiten oder zum Viehtrieb benützbar ist; der 12. nicht, wenn sie nicht für Kraftfahrzeuge gewidmet ist (ab 10. 8. 2024).
    `true` heißt nur: § 30 Abs 2 schließt ihn nicht aus.
    @key 20000752/p30/abs2 -/
def abschnittNichtAusgeschlossen (stichtag : Datum) (abschnitt : Nat) (nurFussReitVieh kfzGewidmet : Bool) : Option Bool :=
  if abschnitt = 12 then seit ab2024 stichtag kfzGewidmet
  else seit ab2013 stichtag (!((abschnitt == 7 || abschnitt == 8) && nurFussReitVieh))

/-! ## Entbindung und Auflassung (§ 31) -/

/-- **§ 31 Abs 2**: Muss die Behörde den Erhalter von Verpflichtungen entbinden? Auf seinen Antrag, soweit sie ihn finanziell nicht
    zumutbar belasten oder die Straße fast nur Bedürfnissen anderer dient. `nein` heißt: keine Pflicht.
    @key 20000752/p31/abs2
    @nicht-modelliert 20000752/p31/abs1: Erhalter ist der Grundeigentümer; Pflichten anderer bleiben. -/
def entbindungPflicht (stichtag : Datum) (antrag : Bool) (unzumutbar fastNurAndere : Wertung) : Option Wertung :=
  seit ab2021 stichtag (if antrag then Wertung.oder unzumutbar fastNurAndere else .nein)

/-- **§ 31 Abs 3**: Muss die Behörde die Auflassung bewilligen? Auf Antrag des Erhalters, wenn bedeutende öffentliche Verkehrsinteressen
    nicht beeinträchtigt werden. Werden sie beeinträchtigt, sagt der Text nicht, dass abzuweisen ist (`offen`); ohne Antrag `nein`.
    @key 20000752/p31/abs3 -/
def auflassungZuBewilligen (stichtag : Datum) (antragErhalter : Bool) (interessenBeeintraechtigt : Wertung) : Option Wertung :=
  seit ab2021 stichtag (if antragErhalter then (match interessenBeeintraechtigt with | .nein => .ja | _ => .offen) else .nein)

/-- **§ 31 Abs 4**: Darf die Bewilligung ohne Prüfung der Öffentlichkeit erteilt werden? Wenn zweifelhaft ist, ob die Straße
    öffentlich ist, und die übrigen Voraussetzungen des Abs 3 vorliegen.
    @key 20000752/p31/abs4 -/
def ohnePruefungDerOeffentlichkeit (stichtag : Datum) (zweifelhaft uebrigeVoraussetzungen : Bool) : Option Bool :=
  seit ab2021 stichtag (zweifelhaft && uebrigeVoraussetzungen)

/-! ## Behörde (§ 59 Abs 1) -/

/-- Art der Angelegenheit nach § 59 Abs 1. -/
inductive Angelegenheit where
  | landesstrasse
  | gemeindestrasse
  /-- Der 6. Abschnitt (Wegefreiheit). -/
  | wegefreiheit
  /-- Genossenschaftsstraße, öffentliche Privatstraße oder § 33 Abs 8; `mehrereGemeinden` oder `anschlussAusserLand`. -/
  | genossenschaftPrivat (mehrereGemeinden anschlussAusserLand : Bool)
  deriving DecidableEq, Repr

inductive Behoerde where
  | bezirkshauptmannschaft
  | buergermeister
  deriving DecidableEq, Repr

/-- **§ 59 Abs 1**: Behörde, soweit das Gesetz nichts anderes bestimmt.
    @key 20000752/p59/abs1
    @nicht-modelliert 20000752/p59/abs2: Die Aufgaben der Gemeinde sind solche des eigenen Wirkungsbereiches. -/
def behoerde (stichtag : Datum) (a : Angelegenheit) : Option Behoerde :=
  seit ab2024 stichtag (match a with
    | .landesstrasse => .bezirkshauptmannschaft
    | .gemeindestrasse | .wegefreiheit => .buergermeister
    | .genossenschaftPrivat m l => if m || l then .bezirkshauptmannschaft else .buergermeister)

/-! ## Sätze -/

/-- **Vor Vollendung der 20 Jahre entsteht keine Widmung, wie immer die Nutzung war.** -/
theorem keine_widmung_vor_zwanzig_jahren (stichtag beginn : Datum) (h : stichtag.lt ab2013 = false) (hv : stichtag.lt (vollendung beginn) = true)
    (n : Wertung) (s : Option Ereignis) : stillschweigendGewidmet stichtag beginn n s = some .nein := by
  simp [stillschweigendGewidmet, seit, h, hv]

example : stillschweigendGewidmet ⟨2026, 3, 1⟩ ⟨2006, 3, 2⟩ .ja none = some .nein :=
  keine_widmung_vor_zwanzig_jahren _ _ (by decide) (by decide) _ _

/-- **Sind die 20 Jahre unter dem geltenden Gesetz vollendet, ändert eine spätere Sperre nichts.** -/
theorem sperre_danach_unbeachtlich (stichtag beginn : Datum) (e : Ereignis) (h : stichtag.lt ab2013 = false)
    (hv : stichtag.lt (vollendung beginn) = false) (hn : (vollendung beginn).lt ab2013 = false)
    (hs : e.beginn.lt (vollendung beginn) = false) (n : Wertung) :
    stillschweigendGewidmet stichtag beginn n (some e) = stillschweigendGewidmet stichtag beginn n none := by
  cases ha : e.art <;> simp [stillschweigendGewidmet, seit, h, hv, hn, hs, ha]

example : stillschweigendGewidmet ⟨2030, 3, 2⟩ ⟨2000, 1, 1⟩ .ja (some ⟨.unmissverstaendlich, ⟨2022, 3, 2⟩, false⟩) =
    stillschweigendGewidmet ⟨2030, 3, 2⟩ ⟨2000, 1, 1⟩ .ja none :=
  sperre_danach_unbeachtlich _ _ _ (by decide) (by decide) (by decide) (by decide) _

/-- **Waren die 20 Jahre schon vor 2013 um, macht eine seit drei Jahren unwidersprochene Sperre die Antwort offen.** -/
theorem sperre_danach_altfall_offen (stichtag beginn sb : Datum) (h : stichtag.lt ab2013 = false)
    (hv : stichtag.lt (vollendung beginn) = false) (hn : (vollendung beginn).lt ab2013 = true) (hb : ¬ beginn.jahr < 1970)
    (hs : sb.lt (vollendung beginn) = false) (hd : (sb.plusJahre 3).le stichtag = true) :
    stillschweigendGewidmet stichtag beginn .ja (some ⟨.unmissverstaendlich, sb, false⟩) = some .offen := by
  simp [stillschweigendGewidmet, seit, h, hv, hn, hb, hs, hd, Wertung.und]

example : stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨1975, 1, 1⟩ .ja (some ⟨.unmissverstaendlich, ⟨2000, 3, 2⟩, false⟩) = some .offen :=
  sperre_danach_altfall_offen _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

-- Duldung ab 2. 3. 2006: am 1. 3. 2026 noch nicht, am 2. 3. 2026 vollendet.
example : stillschweigendGewidmet ⟨2026, 3, 1⟩ ⟨2006, 3, 2⟩ .ja none = some .nein ∧
    stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨2006, 3, 2⟩ .ja none = some .ja ∧
    stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨2006, 3, 2⟩ .nein none = some .nein ∧
    stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨2006, 3, 2⟩ .offen none = some .offen ∧
    stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨1969, 3, 2⟩ .ja none = some .offen ∧
    stillschweigendGewidmet ⟨2026, 3, 2⟩ ⟨1970, 3, 2⟩ .ja none = some .ja ∧
    stillschweigendGewidmet ⟨2012, 12, 31⟩ ⟨1980, 1, 1⟩ .ja none = none := by decide
-- Sperre am 1. 3. 2026 (vor der Vollendung) hindert; Schreiben und einmalige Aktion nicht; nach der Vollendung ab 2013 nichts.
example : stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.unmissverstaendlich, ⟨2026, 3, 1⟩, false⟩) = some .nein ∧
    stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.schreiben, ⟨2020, 1, 1⟩, false⟩) = some .ja ∧
    stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.einmalig, ⟨2020, 1, 1⟩, false⟩) = some .ja ∧
    stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.einmalAufschrift, ⟨2020, 1, 1⟩, false⟩) = some .offen ∧
    stillschweigendGewidmet ⟨2029, 3, 2⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.einmalAufschrift, ⟨2026, 3, 2⟩, false⟩) = some .ja ∧
    stillschweigendGewidmet ⟨2029, 3, 2⟩ ⟨2006, 3, 2⟩ .ja (some ⟨.unmissverstaendlich, ⟨2026, 3, 2⟩, false⟩) = some .ja := by
  decide
-- Vollendung am 31. 12. 2012 (Altfall) und am 1. 1. 2013: nur der Altfall wird offen; drei Jahre und Widerspruch als Grenzen.
example : stillschweigendGewidmet ⟨2026, 1, 1⟩ ⟨1992, 12, 31⟩ .ja (some ⟨.unmissverstaendlich, ⟨2013, 3, 1⟩, false⟩) = some .offen ∧
    stillschweigendGewidmet ⟨2026, 1, 1⟩ ⟨1993, 1, 1⟩ .ja (some ⟨.unmissverstaendlich, ⟨2013, 3, 1⟩, false⟩) = some .ja ∧
    stillschweigendGewidmet ⟨2016, 3, 1⟩ ⟨1992, 12, 31⟩ .ja (some ⟨.unmissverstaendlich, ⟨2013, 3, 1⟩, false⟩) = some .offen ∧
    stillschweigendGewidmet ⟨2016, 2, 29⟩ ⟨1992, 12, 31⟩ .ja (some ⟨.unmissverstaendlich, ⟨2013, 3, 1⟩, false⟩) = some .ja ∧
    stillschweigendGewidmet ⟨2026, 1, 1⟩ ⟨1992, 12, 31⟩ .ja (some ⟨.unmissverstaendlich, ⟨2013, 3, 1⟩, true⟩) = some .ja := by
  decide
example : oeffentlichePrivatstrasse false true .nein = .ja ∧ oeffentlichePrivatstrasse false false .offen = .offen ∧
    oeffentlichePrivatstrasse true true .ja = .nein := by decide
example : abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 7 true true = some false ∧
    abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 8 true true = some false ∧
    abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 7 false false = some true ∧
    abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 6 true true = some true ∧
    abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 12 false false = some false ∧
    abschnittNichtAusgeschlossen ⟨2026, 1, 1⟩ 12 true true = some true ∧
    abschnittNichtAusgeschlossen ⟨2024, 8, 9⟩ 12 false true = none := by decide
example : entbindungPflicht ⟨2026, 1, 1⟩ true .ja .nein = some .ja ∧ entbindungPflicht ⟨2026, 1, 1⟩ true .nein .ja = some .ja ∧
    entbindungPflicht ⟨2026, 1, 1⟩ true .nein .nein = some .nein ∧ entbindungPflicht ⟨2026, 1, 1⟩ false .ja .ja = some .nein ∧
    entbindungPflicht ⟨2021, 2, 17⟩ true .ja .ja = none := by decide
example : auflassungZuBewilligen ⟨2026, 1, 1⟩ true .nein = some .ja ∧ auflassungZuBewilligen ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    auflassungZuBewilligen ⟨2026, 1, 1⟩ false .nein = some .nein := by decide
example : ohnePruefungDerOeffentlichkeit ⟨2026, 1, 1⟩ true true = some true ∧
    ohnePruefungDerOeffentlichkeit ⟨2026, 1, 1⟩ false true = some false ∧
    ohnePruefungDerOeffentlichkeit ⟨2026, 1, 1⟩ true false = some false := by decide
example : behoerde ⟨2026, 1, 1⟩ .landesstrasse = some .bezirkshauptmannschaft ∧
    behoerde ⟨2026, 1, 1⟩ .gemeindestrasse = some .buergermeister ∧
    behoerde ⟨2026, 1, 1⟩ (.genossenschaftPrivat false false) = some .buergermeister ∧
    behoerde ⟨2026, 1, 1⟩ (.genossenschaftPrivat true false) = some .bezirkshauptmannschaft ∧
    behoerde ⟨2026, 1, 1⟩ (.genossenschaftPrivat false true) = some .bezirkshauptmannschaft ∧
    behoerde ⟨2024, 8, 9⟩ .landesstrasse = none := by decide

end AustrianLawLean.VbgStrG.Widmung
