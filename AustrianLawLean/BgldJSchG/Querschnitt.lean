import AustrianLawLean.Grundlagen.Jugendschutz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jugendschutzgesetz 2002 (Querschnitt: Ausgehzeiten, Alkohol, Tabak)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 3: LBG40007506, § 8: LBG40020467,
§ 11: LBG40020469. (Querschnitt: die übrigen Bestimmungen des Gesetzes sind in `stand.json` als
`offen` vermerkt.)

§ 3 Z 1 und 3 Bgld. JSchG 2002 (Auszug): „Im Sinne dieses Gesetzes sind 1. Junge Menschen: Personen
bis zum vollendeten 18. Lebensjahr. Verheiratete, Zivildiener und Angehörige des Bundesheeres gelten
nicht als junge Menschen im Sinne dieses Gesetzes, auch wenn sie noch nicht das 18. Lebensjahr
vollendet haben. […] 3. Begleitpersonen: Erziehungsberechtigte nach Z 2 oder Personen ab dem
vollendeten 18. Lebensjahr, denen durch die Erziehungsberechtigten die Aufsicht über junge Menschen
beruflich, vertraglich oder vorübergehend übertragen worden ist, sowie Personen, die im Rahmen einer
Jugendorganisation mit der Führung von Kindern und Jugendlichen betraut worden sind.“

§ 8 Bgld. JSchG 2002: „Der Aufenthalt an allgemein zugänglichen Orten und der Besuch von öffentlichen
Veranstaltungen ist jungen Menschen bis zur Vollendung des 14. Lebensjahres nur in der Zeit von
5.00 Uhr bis 23.00 Uhr und bis zur Vollendung des 16. Lebensjahres nur in der Zeit von 5.00 Uhr bis
1.00 Uhr erlaubt. Darüber hinaus dürfen sich junge Menschen bis zur Vollendung des 16. Lebensjahres
jeweils nur mit einer Begleitperson an allgemein zugänglichen Orten aufhalten oder öffentliche
Veranstaltungen besuchen oder wenn ein rechtfertigender Grund (zB Heimweg) vorliegt.“

§ 11 Abs 1 bis 3 Bgld. JSchG 2002 (Auszug): „(1) Jungen Menschen ist 1. bis zum vollendeten
16. Lebensjahr der Erwerb, Besitz und Konsum von alkoholischen Getränken und 2. bis zum vollendeten
18. Lebensjahr der Erwerb, Besitz und Konsum von a) Getränken, die gebrannten Alkohol beinhalten und
mehr als 0,5 Volumenprozent Alkoholgehalt aufweisen, und b) Erzeugnissen im Sinne des § 1 Z 1 bis 1l
sowie Z 8 des Tabak- und Nichtraucherinnen- bzw. Nichtraucherschutzgesetzes – TNRSG […] an allgemein
zugänglichen Orten und bei öffentlichen Veranstaltungen verboten. […]
(2) Junge Menschen dürfen Drogen und Stoffe, die geeignet sind, rauschähnliche Zustände […]
hervorzurufen und nicht unter das Suchtmittelgesetz […] fallen, nicht besitzen oder zu sich nehmen.
Dies gilt nicht, wenn deren Anwendung über ärztliche Anordnung zu Heilzwecken erfolgt.
(3) Es ist verboten, jungen Menschen bis zum vollendeten 16. Lebensjahr alkoholische Getränke und
jungen Menschen bis zum vollendeten 18. Lebensjahr alkoholische Getränke gemäß Abs. 1 Z 2 lit. a
sowie Erzeugnisse gemäß Abs. 1 Z 2 lit. b […] an allgemein zugänglichen Orten und bei öffentlichen
Veranstaltungen anzubieten oder an sie abzugeben.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Ostregion-Gleichlauf:** Bei Ausgehzeiten (§ 8: unter 14 bis 23 Uhr, 14–15 bis 1 Uhr, ab 16 frei)
  und bei Alkohol und Tabak (§ 11: Bier und Wein ab 16, Spirituosen und Tabak ab 18, beschränkt auf
  allgemein zugängliche Orte und öffentliche Veranstaltungen) stimmt das Burgenland weitgehend mit
  Wien und Niederösterreich überein (`privat_kein_verbot`).
* Anders als Wien nennt § 11 weder „öffentliche Einrichtungen“ noch ein eigenes Schulkonsumverbot,
  und zieht bei gebranntem Alkohol eine ausdrückliche Schwelle von **mehr als 0,5 Volumenprozent**.
* § 3 Z 1 nimmt noch „Verheiratete“ unter 18 aus — seit der EheG-Novelle vom 1. August 2025
  (§ 1 EheG: Ehefähigkeit erst ab 18) läuft diese Ausnahme für in Österreich geschlossene Ehen leer.
* Wie in Wien können Begleitpersonen einer Jugendorganisation nach dem Wortlaut unter 18 sein (§ 3 Z 3).

## Nicht modelliert

* Die Ausnahme für Zivildiener, Bundesheerangehörige und (ausländisch) Verheiratete (§ 3 Z 1).
* Testkäufe (§ 11 Abs 4), die 0,5-Volumenprozent-Schwelle (als Teil von `.spirituose` gelesen),
  sowie die übrigen Bestimmungen des Gesetzes (Strafen, Medien, Glücksspiel, Altersnachweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle-Zeile: | [`BgldJSchG/`](AustrianLawLean/BgldJSchG/Querschnitt.lean), [`KJSG/`](AustrianLawLean/KJSG/Querschnitt.lean), [`NOeJG/`](AustrianLawLean/NOeJG/Querschnitt.lean), [`OoeJSchG/`](AustrianLawLean/OoeJSchG/Querschnitt.lean), [`SJG/`](AustrianLawLean/SJG/Querschnitt.lean), [`StJG/`](AustrianLawLean/StJG/Querschnitt.lean), [`TJG/`](AustrianLawLean/TJG/Querschnitt.lean), [`VbgKJG/`](AustrianLawLean/VbgKJG/Querschnitt.lean) | Jugendschutzgesetze der acht übrigen Bundesländer (Querschnitt: Ausgehzeiten, Alkohol, Tabak) | `promille_grenze_ab_16` (Ktn), `strenger_als_23_und_1` (OÖ), `kinder_unter_12_bis_21_uhr` (Sbg), `jugendorg_ab_16` (Vbg) |

namespace AustrianLawLean.BgldJSchG

open Grundlagen

/-- § 3 Z 1: junger Mensch (unter 18). -/
def jung (alter : Nat) : Bool := alter < 18

/-- § 3 Z 3: Begleitperson. -/
def istBegleitperson (b : Begleitung) : Bool :=
  b.erziehungsberechtigt || (18 ≤ b.alter && b.aufsichtAnvertraut) || b.jugendorganisation

/-- § 8 Satz 1: erlaubte Aufenthaltszeiten ohne Begleitung und ohne rechtfertigenden Grund. -/
def erlaubteZeit (alter : Nat) (t : Uhrzeit) : Bool :=
  if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t
  else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t
  else true

/-- § 8: Ist der Aufenthalt erlaubt? -/
def aufenthaltErlaubt (a : Aufenthalt) : Bool :=
  if !(a.ort.allgemeinZugaenglich || a.ort.oeffentlicheVeranstaltung) then true
  else
    let beg := match a.begleitung with | some b => istBegleitperson b | none => false
    erlaubteZeit a.alter a.zeit || beg || a.rechtfertigenderGrund

/-- § 11 Abs 1 und 2: Ist dem jungen Menschen die Handlung verboten? Der Erwerb sonstiger Rauschmittel
    ist in Abs 2 nicht genannt; `false` ist dort nur Platzhalter, `Jugendschutz.darf` gibt `none`. -/
def stoffVerboten (alter : Nat) (s : Stoff) (h : Handlung) (o : Ort) (medizinisch : Bool) : Bool :=
  let oeff := o.allgemeinZugaenglich || o.oeffentlicheVeranstaltung
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16 && oeff
    | .spirituose | .nikotin => oeff
    | .rauschmittel => decide (h ≠ .erwerben) && !medizinisch

/-- § 11 Abs 3: Ist das Anbieten oder Abgeben verboten? -/
def abgabeVerboten (alter : Nat) (s : Stoff) (o : Ort) : Bool :=
  let oeff := o.allgemeinZugaenglich || o.oeffentlicheVeranstaltung
  jung alter && match s with
    | .alkoholfrei => false
    | .bierWein => alter < 16 && oeff
    | .spirituose | .nikotin => oeff
    | .rauschmittel => false  -- nicht modelliert; `Jugendschutz.darfAbgeben` gibt `none`

/-- In einer Privatwohnung verbietet § 11 weder Alkohol noch Tabak. -/
theorem privat_kein_verbot (alter : Nat) (s : Stoff) (hs : s ≠ .rauschmittel) (h : Handlung)
    (m : Bool) :
    stoffVerboten alter s h Ort.privat m = false ∧ abgabeVerboten alter s Ort.privat = false := by
  cases s <;> simp_all [stoffVerboten, abgabeVerboten, Ort.privat]

/-- Ab 16 gelten keine Ausgehzeiten mehr. -/
theorem ab_16_keine_ausgehzeit (a : Aufenthalt) (h16 : 16 ≤ a.alter) :
    aufenthaltErlaubt a = true := by
  have h14 : ¬ a.alter < 14 := by omega
  have h16' : ¬ a.alter < 16 := by omega
  simp [aufenthaltErlaubt, erlaubteZeit, h14, h16']

/-- Konkrete Beispiele (Nicht-Leerheit). -/
theorem beispiele :
    stoffVerboten 16 .bierWein .erwerben Ort.strasse false = false ∧
    stoffVerboten 16 .spirituose .erwerben Ort.strasse false = true ∧
    erlaubteZeit 15 (Uhrzeit.um 0 30) = true ∧
    erlaubteZeit 15 (Uhrzeit.um 1 30) = false := by
  decide

/-- § 11 Abs 1 Z 2 lit b verweist auf das TNRSG in der Fassung BGBl. I Nr. 37/2018, die keine tabakfreien Nikotinerzeugnisse
    kennt; ob § 11 Abs 2 (Stoffe, die Süchtigkeit hervorrufen können) Nikotinbeutel erfasst, ist offen. -/
def nikotinbeutelVerboten (alter : Nat) : Grundlagen.Wertung.Wertung :=
  if jung alter then .offen else .nein

end AustrianLawLean.BgldJSchG
