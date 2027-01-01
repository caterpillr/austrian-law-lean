import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Salzburger Archivgesetz: Schutzfristen und Angebotsfristen (§§ 3 und 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Archivgesetz, Gesetzesnummer `20000576`, Abruf vom 31. Dezember 2026. Modelliert
ist die Fassung ab 1. September 2025: § 3 Abs 1 (`LSB40029501`) und § 4 (`LSB40029502`). Die Vorfassung bis 31. August 2025
(nicht mit Dokumentnummer geführt) ist nicht gelesen. Darum steht vor diesem Tag `nichtGeregelt`, und eine Angebotsfrist für
Unterlagen, die vor diesem Tag nicht mehr benötigt wurden, ist `none`.

Zitate (Wortlaut der Fassung ab 1. September 2025):
* § 4 Abs 1: „Öffentliches Archivgut, das nicht vor seiner Übergabe zur Archivierung bereits öffentlich zugänglich war, unterliegt einer
  Schutzfrist von 20 Jahren, soweit nicht gesetzlich anderes bestimmt ist.“
* § 4 Abs 2: „Der Lauf der Schutzfrist beginnt mit der letzten inhaltlichen Bearbeitung der Unterlagen. Sind die Unterlagen aktenmäßig
  zusammengefasst, läuft die Schutzfrist ab dem Datum des jüngsten Schriftstückes des Aktes.“
* § 4 Abs 3: Archivgut mit „besondere Kategorien personenbezogener Daten im Sinn des Art 9 der Datenschutz-Grundverordnung“ unterliegt
  „über 20 Jahre hinaus einer Schutzfrist bis zum Tod der betreffenden Person, es sei denn, diese hat einer Einsichtnahme schon zu
  Lebzeiten ausdrücklich zugestimmt. Ist der Todestag nicht oder nur mit großem Aufwand feststellbar, endet die Schutzfrist 100 Jahre
  nach der Geburt der betreffenden Person.“
* § 4 Abs 4: Bei archivwürdigen Unterlagen nach § 3 Abs 6 „beginnt der Lauf der Schutzfrist mit dem Ausscheiden aus der jeweiligen
  Funktion“.
* § 3 Abs 1: Die Unterlagen sind „nach Ablauf einer in den Organisationsvorschriften festgelegten Frist oder spätestens nach 30 Jahren“
  anzubieten; „Für digitale Unterlagen gilt eine Frist von längstens zehn Jahren. In begründeten Ausnahmefällen kann für digitale
  Fristen in Abstimmung mit dem Landesarchiv eine längere Frist festgesetzt werden.“

Lesarten (der Wortlaut entscheidet sie nicht; sie stehen hier, und ein Beispiel zeigt sie):
* **Beginn bei Akten:** Der Beginn nach § 4 Abs 2 wird als Eingabe übergeben (`letzteBearbeitung`); das Modell leitet ihn nicht aus
  Schriftstücken ab.
* **Vorab öffentlich:** War das Archivgut vor der Übergabe öffentlich zugänglich, entfällt die Schutzfrist nach Abs 1 (Lesart). Die
  Verlängerung nach Abs 3 setzt nach dem Wortlaut („über 20 Jahre hinaus“) wohl die Schutzfrist nach Abs 1 voraus; sicher ist das nicht.
  Für personenbezogene Unterlagen mit besonderen Kategorien ohne Einwilligung steht deshalb `offen`, außer auch die Regel nach Abs 3 ist schon abgelaufen; sonst keine Schutzfrist.
* **Zusammentreffen:** Bei personenbezogenen Unterlagen ist die Sperre frei erst, wenn die 20 Jahre und die Regel nach dem Tod
  abgelaufen sind (der spätere Tag zählt); so die Lesart des Bausteins `Landesarchive.Schutzfrist`.
* **Jahrestag:** Am Jahrestag selbst steht `offen` (Baustein `Landesarchive.Schutzfrist`).
* **Ausnahmefrist digital:** Eine in Abstimmung festgesetzte längere Frist ist nicht aus dem Text berechenbar, sie ergibt `none`.
* **Funktionsunterlagen (§ 4 Abs 4):** Dort beginnt die 20-jährige Frist mit dem Ausscheiden (Lesart: die Frist des Abs 1 gilt dort
  auch). Die Regel nach Abs 3 wendet `sperrfristFunktion` auch dort an (Lesart).

* **Rechnerischer Tag:** Die Angebots- und Bereitstellungsfristen geben den rechnerischen Tag. Ob sich ein Ende an einem Samstag,
  Sonntag oder Feiertag verschiebt, ist offen.

## Rechtsprechung

RIS-Suche nach dem Gesetz (Vwgh, Lvwg, Vfgh; 31. Dezember 2026): kein Rechtssatz gefunden.

## Geltungsbeginn

Fassung ab 1. September 2025 (siehe Kopf). Vor diesem Tag gibt `lage` `nichtGeregelt`, `angebotSpaetestens` `none`.

## Befunde

* Allgemein läuft eine Schutzfrist von 20 Jahren ab der letzten inhaltlichen Bearbeitung; am Jahrestag steht `offen`
  (`beispielAkte`).
* Personenbezogene Unterlagen mit besonderen Kategorien bleiben bis zum Tod gesperrt, mindestens aber 20 Jahre. Ohne feststellbaren
  Todestag läuft die Regel 100 Jahre nach der Geburt (`beispielBesonders`). Eine Einwilligung zu Lebzeiten hebt die Todesregel
  auf (`sbg_archiv_einwilligung_hebt_todesregel`).
* Der Ablauf der Schutzfrist allein sagt noch nichts über die Einsicht: sie kann nach § 5 Abs 4 eingeschränkt oder versagt werden. Die
  Funktionen rechnen nur die Schutzfrist.
* Ist der Geburtstag unbekannt und steht kein Todestag fest, sagt § 4 Abs 3 nichts zum Ende der Sperre (`tagNachTod`).
* Eine lebende Person sperrt personenbezogenes Archivgut mit besonderen Kategorien, ohne Einwilligung und nicht vorab öffentlich (`sbg_archiv_lebend_gesperrt`).

## Nicht modelliert

* Abweichende gesetzliche Schutzfristen (§ 4 Abs 1: ‚soweit nicht gesetzlich anderes bestimmt ist‘) prüfen die Funktionen nicht.
* § 1 und § 2 (Geltungsbereich, Begriffe): keine Frist. Den Anwendungsbereich (etwa § 1 Abs 2) und abweichende Depositalverträge prüfen die Funktionen nicht. § 3 Abs 2 (Archivgut von öffentlichem Interesse: zehn Jahre) und Abs 3 (Gemeinden: 30 Jahre) sind nicht modelliert; `angebotSpaetestens` gilt nur für Abs 1. § 3 Abs 4 bis 8 (Übernahme, Niederschrift, Deposita, Archivwürdigkeit): keine Frist.
* § 5 (Benutzung, Informationsfreiheitsgesetz vor Ablauf der Schutzfrist, Benutzungsordnung, Entgelte): Wertungen und Verfahren.
* § 6 und § 6a (Erhaltung, digitales Archivgut), § 7 bis § 9 (Landesarchiv, Gemeindearchive, Behörden): keine Frist.
* § 10 (Verweisungen), § 11 (Inkrafttreten 2008), § 12 (Inkrafttreten der Novellen): keine Frist außer dem Geltungsbeginn, der aus § 12 Abs 3 stammt.
* § 4 Abs 4 Satz 2 (versiegelte Aufbewahrung): keine Frist.

## Stellen

@key 20000576/p3@LSB40029501/abs1/satz1
@key 20000576/p3@LSB40029501/abs1/satz2
@key 20000576/p3@LSB40029501/abs1/satz3
@nicht-modelliert 20000576/p3@LSB40029501/abs1/satz4: Übergabe der archivwürdigen Unterlagen: ohne Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs1/satz5: Auch Unterlagen mit personenbezogenen Daten: ohne Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs1/satz6: Ordnung und Findmittel: keine Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs1/satz7: Übergabeformat: keine Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs1/satz8: Verfügung des Landesarchivs: keine Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs2: Archivgut von öffentlichem Interesse mit Frist von zehn Jahren; `angebotSpaetestens` rechnet diese Frist nicht, sie gilt nur für Abs 1.
@nicht-modelliert 20000576/p3@LSB40029501/abs3: Gemeinden: Frist von 30 Jahren; `angebotSpaetestens` rechnet diese Frist nicht.
@nicht-modelliert 20000576/p3@LSB40029501/abs4: Unternehmungen: sinngemäß wie Abs 2; nicht gerechnet.
@nicht-modelliert 20000576/p3@LSB40029501/abs5: Beurteilung der Archivwürdigkeit: Wertung.
@nicht-modelliert 20000576/p3@LSB40029501/abs6: Unterlagen der Funktionsträger: der Beginn der Schutzfrist steht in § 4 Abs 4.
@nicht-modelliert 20000576/p3@LSB40029501/abs7: Niederschrift: keine Frist.
@nicht-modelliert 20000576/p3@LSB40029501/abs8: Deposita: keine Frist.
@key 20000576/p4@LSB40029502/abs1
@nicht-modelliert 20000576/p4@LSB40029502/abs2: Beginn der Schutzfrist ist die Eingabe `letzteBearbeitung`; die Funktionen leiten ihn nicht aus Schriftstücken ab.
@key 20000576/p4@LSB40029502/abs3/satz1
@key 20000576/p4@LSB40029502/abs3/satz2
@key 20000576/p4@LSB40029502/abs4/satz1
@nicht-modelliert 20000576/p4@LSB40029502/abs4/satz2: Versiegelte Aufbewahrung: keine Frist.
@nicht-modelliert 20000576/p4@LSB40029502/abs4/satz3: Sichere Datenspeicherung: keine Frist.

-/

-- Modultabelle: § 4 Abs 1 bis 4 Salzburger Archivgesetz (Schutzfrist 20 Jahre, Beginn, besondere Kategorien, Funktionsunterlagen), § 3 Abs 1 (Angebot 30 und 10 Jahre) | `sbg_archiv_lebend_gesperrt`, `sbg_archiv_einwilligung_hebt_todesregel`

namespace AustrianLawLean.SbgArchivG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- Schutzfrist nach § 4 Abs 1 in Jahren. -/
def schutzfristJahre : Nat := 20

/-- Regel nach dem Tod (§ 4 Abs 3 Satz 2): 100 Jahre nach der Geburt, wenn der Todestag nicht oder nur mit großem Aufwand
    feststellbar ist. -/
def nachGeburtJahre : Nat := 100

/-- Beginn der modellierten Fassung: 1. September 2025. -/
def gilt_ab : Datum := ⟨2025, 9, 1⟩

/-- Ein Archivgut-Stück nach § 4. -/
structure Unterlagen where
  /-- War das Archivgut vor seiner Übergabe bereits öffentlich zugänglich (§ 4 Abs 1)? Tatsache, ohne Voreinstellung. -/
  vorUebergabeOeffentlich : Bool
  /-- Tag der letzten inhaltlichen Bearbeitung, bei Akten das Datum des jüngsten Schriftstücks (§ 4 Abs 2). Eingabe. -/
  letzteBearbeitung : Datum
  /-- Enthält das Archivgut besondere Kategorien personenbezogener Daten nach Art 9 DSGVO (§ 4 Abs 3)? -/
  besonders : Bool
  /-- Hat die betroffene Person einer Einsichtnahme schon zu Lebzeiten ausdrücklich zugestimmt (§ 4 Abs 3 Satz 1)? -/
  einwilligung : Bool
  /-- Geburtstag der betroffenen Person; `none`, wenn er unbekannt ist. Tatsache, ohne Voreinstellung. -/
  geburt : Option Datum
  /-- Todesangabe der betroffenen Person. -/
  tod : Tod

/-- Der Tag der Freigabe nach der Regel über den Tod. Bei bekanntem Geburtstag wie `Landesarchive.nachTod`. Ist der Geburtstag
    unbekannt, zählt nur ein bekannter Todestag. Für den Fall, dass weder Todestag noch Geburtstag feststehen, nennt das Gesetz
    keine Regel: `none`, die Lage bleibt dann nach den 20 Jahren offen. -/
def tagNachTod (geburt : Option Datum) (tod : Tod) : Option Datum :=
  match geburt, tod with
  | some g, t => nachTod nachGeburtJahre g t
  | none, .bekannt d => some d
  | none, _ => none

/-- Lage eines Archivguts am Stichtag nach § 4 Abs 1 bis 3. Vor `gilt_ab` `nichtGeregelt`. -/
def lage (u : Unterlagen) (stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if u.vorUebergabeOeffentlich then
    (if u.besonders && !u.einwilligung then
      (if beiLebend u.tod (personenLage (jahrestag u.letzteBearbeitung schutzfristJahre) (tagNachTod u.geburt u.tod) stichtag)
          = .abgelaufen then .abgelaufen else .offen)
    else .keineSchutzfrist)
  else
    let allgemein := jahrestag u.letzteBearbeitung schutzfristJahre
    if u.besonders && !u.einwilligung then
      beiLebend u.tod (personenLage allgemein (tagNachTod u.geburt u.tod) stichtag)
    else an allgemein stichtag

/-- Lage von Unterlagen, die nach § 4 Abs 4 mit dem Ausscheiden aus der Funktion beginnen (Lesart: 20 Jahre ab dem Ausscheiden,
    einschließlich der Regel nach dem Tod für personenbezogene Unterlagen). Vor `gilt_ab` `nichtGeregelt`. -/
def sperrfristFunktion (u : Unterlagen) (ausscheiden stichtag : Datum) : Lage :=
  if Datum.lt stichtag gilt_ab then .nichtGeregelt
  else if u.vorUebergabeOeffentlich then
    (if u.besonders && !u.einwilligung then
      (if beiLebend u.tod (personenLage (jahrestag ausscheiden schutzfristJahre) (tagNachTod u.geburt u.tod) stichtag)
          = .abgelaufen then .abgelaufen else .offen)
    else .keineSchutzfrist)
  else
    let allgemein := jahrestag ausscheiden schutzfristJahre
    if u.besonders && !u.einwilligung then
      beiLebend u.tod (personenLage allgemein (tagNachTod u.geburt u.tod) stichtag)
    else an allgemein stichtag

/-- Spätester Tag der Angebotspflicht nach § 3 Abs 1 (Obergrenze; die Organisationsvorschrift kann kürzer sein). Beginn ist der
    Tag, an dem die Unterlagen nicht mehr ständig benötigt werden (Lesart). Digitale Unterlagen: zehn Jahre, bei einer
    festgesetzten Ausnahme `none`. Unterlagen, die vor `gilt_ab` nicht mehr benötigt wurden: `none`. -/
def angebotSpaetestens (nichtMehrBenoetigt : Datum) (digital ausnahme : Bool) : Option Datum :=
  if Datum.lt nichtMehrBenoetigt gilt_ab then none
  else if digital then (if ausnahme then none else some (jahrestag nichtMehrBenoetigt 10))
  else some (jahrestag nichtMehrBenoetigt 30)

theorem sbg_archiv_vor_fassung (u : Unterlagen) (s : Datum) (h : Datum.lt s gilt_ab = true) : lage u s = .nichtGeregelt := by
  simp [lage, h]

theorem sbg_archiv_lebend_gesperrt (u : Unterlagen) (s : Datum) (h1 : Datum.lt s gilt_ab = false)
    (h2 : u.vorUebergabeOeffentlich = false) (h3 : u.besonders = true) (h4 : u.einwilligung = false)
    (h5 : u.tod = .lebt) : lage u s = .gesperrtBisTod := by
  simp [lage, h1, h2, h3, h4, h5, beiLebend]

theorem sbg_archiv_einwilligung_hebt_todesregel (u : Unterlagen) (s : Datum) (h1 : Datum.lt s gilt_ab = false)
    (h2 : u.vorUebergabeOeffentlich = false) (h4 : u.einwilligung = true) :
    lage u s = an (jahrestag u.letzteBearbeitung schutzfristJahre) s := by
  simp [lage, h1, h2, h4]

/-- Ein Beispiel-Stück: Akte, letzte Bearbeitung am 1. Januar 2026, keine besonderen Kategorien. -/
def beispielAkte : Unterlagen :=
  { vorUebergabeOeffentlich := false, letzteBearbeitung := ⟨2026, 1, 1⟩, besonders := false, einwilligung := false,
    geburt := some ⟨1950, 1, 1⟩, tod := .offen }

/-- Dasselbe Stück mit besonderen Kategorien personenbezogener Daten und bekanntem Todestag 2010. -/
def beispielBesonders : Unterlagen :=
  { beispielAkte with besonders := true, tod := .bekannt ⟨2010, 5, 10⟩ }

example : lage beispielAkte ⟨2026, 1, 1⟩ = .laeuft ⟨2046, 1, 1⟩ := by decide
example : lage beispielAkte ⟨2046, 1, 1⟩ = .offen := by decide
example : lage beispielAkte ⟨2046, 1, 2⟩ = .abgelaufen := by decide
example : lage beispielAkte ⟨2025, 8, 31⟩ = .nichtGeregelt := by decide
example : lage { beispielAkte with vorUebergabeOeffentlich := true } ⟨2026, 1, 1⟩ = .keineSchutzfrist := by decide
example : lage beispielBesonders ⟨2026, 1, 1⟩ = .laeuft ⟨2046, 1, 1⟩ := by decide
example : lage { beispielBesonders with tod := .nichtFeststellbar } ⟨2026, 1, 1⟩ = .laeuft ⟨2050, 1, 1⟩ := by decide
-- Geburtstag unbekannt: ein bekannter Todestag zählt; ohne Todestag sagt der Text nichts, nach den 20 Jahren steht `offen`
example : lage { beispielBesonders with geburt := none } ⟨2046, 1, 2⟩ = .abgelaufen := by decide
example : lage { beispielBesonders with geburt := none, tod := .nichtFeststellbar } ⟨2026, 1, 1⟩ = .laeuft ⟨2046, 1, 1⟩ := by decide
example : lage { beispielBesonders with geburt := none, tod := .nichtFeststellbar } ⟨2100, 1, 1⟩ = .offen := by decide
example : lage { beispielBesonders with tod := .lebt } ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide
example : lage { beispielBesonders with tod := .offen } ⟨2046, 1, 1⟩ = .offen := by decide
example : lage { beispielBesonders with einwilligung := true } ⟨2046, 1, 2⟩ = .abgelaufen := by decide
example : sperrfristFunktion beispielAkte ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 6, 1⟩ := by decide
example : sperrfristFunktion beispielAkte ⟨2010, 6, 1⟩ ⟨2030, 6, 1⟩ = .offen := by decide
example : sperrfristFunktion { beispielBesonders with tod := .lebt } ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide
example : angebotSpaetestens ⟨2026, 1, 1⟩ false false = some ⟨2056, 1, 1⟩ := by decide
example : angebotSpaetestens ⟨2026, 1, 1⟩ true false = some ⟨2036, 1, 1⟩ := by decide
example : angebotSpaetestens ⟨2026, 1, 1⟩ true true = none := by decide
example : angebotSpaetestens ⟨2025, 8, 31⟩ false false = none := by decide

-- Grenzen: erster Tag der Fassung
example : lage beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2046, 1, 1⟩ := by decide
example : sperrfristFunktion beispielAkte ⟨2010, 6, 1⟩ ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 6, 1⟩ := by decide
-- vor der Übergabe öffentlich: ohne besondere Daten oder mit Einwilligung keine Schutzfrist; mit besonderen Daten offen bis zum Ablauf
example : lage { beispielBesonders with vorUebergabeOeffentlich := true } ⟨2026, 1, 1⟩ = .offen := by decide
example : lage { beispielBesonders with vorUebergabeOeffentlich := true } ⟨2050, 1, 1⟩ = .abgelaufen := by decide
example : lage { beispielBesonders with vorUebergabeOeffentlich := true, einwilligung := true } ⟨2026, 1, 1⟩ = .keineSchutzfrist := by decide
example : sperrfristFunktion { beispielBesonders with vorUebergabeOeffentlich := true } ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .offen := by decide
example : sperrfristFunktion { beispielBesonders with vorUebergabeOeffentlich := true } ⟨2010, 6, 1⟩ ⟨2031, 1, 1⟩ = .abgelaufen := by decide
example : sperrfristFunktion { beispielBesonders with vorUebergabeOeffentlich := true, einwilligung := true } ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .keineSchutzfrist := by decide
example : sperrfristFunktion { beispielAkte with vorUebergabeOeffentlich := true } ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .keineSchutzfrist := by decide
example : angebotSpaetestens ⟨2025, 9, 1⟩ false false = some ⟨2055, 9, 1⟩ := by decide
example : sperrfristFunktion { beispielAkte with tod := .lebt } ⟨2010, 6, 1⟩ ⟨2031, 1, 1⟩ = .abgelaufen := by decide

end AustrianLawLean.SbgArchivG
