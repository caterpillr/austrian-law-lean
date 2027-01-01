import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Tiroler Archivgesetz: Schutzfristen und Bereitstellungsfristen (§§ 5, 6, 7 und 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Tiroler Archivgesetz, Gesetzesnummer `20000697`, Abruf vom 31. Dezember 2026. Modelliert ist die
Fassung ab 1. September 2025 (LGBl. Nr. 35/2025): § 9 (`LTI40052620`), § 5 (`LTI40052617`), § 6 (`LTI40052618`), § 7 (`LTI40052619`).
Die Vorfassung bis 31. August 2025 (nicht mit Dokumentnummer geführt) ist nicht gelesen. Darum steht vor diesem Tag `nichtGeregelt`, und eine
Bereitstellungsfrist, die vor diesem Tag abgelaufen wäre, ist `none`.

Zitate (Wortlaut der Fassung ab 1. September 2025):
* § 9 Abs 1: „Öffentliches Archivgut unterliegt einer Schutzfrist von 20 Jahren, soweit nicht gesetzlich anderes bestimmt ist und es
  nicht vor seiner Übergabe bereits öffentlich zugänglich war.“
* § 9 Abs 2: „Der Lauf der Schutzfrist beginnt mit dem Tag der letzten inhaltlichen Bearbeitung der Unterlagen. Sind die Unterlagen
  aktenmäßig zusammengefasst, so beginnt der Lauf der Schutzfrist mit dem Datum des jüngsten Schriftstücks des Aktes.“
* § 9 Abs 3: Archivgut mit besonderen Kategorien personenbezogener Daten „unterliegt über 20 Jahre hinaus einer Schutzfrist bis zum Tod
  der betreffenden natürlichen Person, es sei denn, diese hat einer Einsichtnahme schon zu Lebzeiten ausdrücklich zugestimmt. Ist der
  Todestag nicht oder nur mit großem Aufwand feststellbar, endet die Schutzfrist 100 Jahre nach der Geburt der betreffenden Person.“
* § 9 Abs 4: „Im Fall von öffentlichem Archivgut nach § 5 Abs. 2 und § 6 Abs. 3 beginnt der Lauf der Schutzfrist mit dem Ausscheiden
  aus dem Amt.“
* § 5 Abs 1 (Land), § 6 Abs 2 (Gemeinden), § 7 Abs 2 (sonstiges Archivgut): Unterlagen sind „nach dem Ablauf einer in den jeweiligen Organisationsvorschriften festgelegten
  Frist, jedoch spätestens nach 20 Jahren, zur Archivierung bereitzustellen“.

Lesarten (der Wortlaut entscheidet sie nicht; ein Beispiel zeigt sie):
* **Beginn bei Akten:** Der Beginn nach § 9 Abs 2 ist eine Eingabe (`letzteBearbeitung`); das Modell leitet ihn nicht aus Schriftstücken ab.
* **Vorab öffentlich:** Ist das Archivgut vor der Übergabe öffentlich gewesen, entfällt die Schutzfrist nach Abs 1. Die Verlängerung
  nach Abs 3 setzt nach ihrem Wortlaut („über 20 Jahre hinaus“) wohl die Schutzfrist nach Abs 1 voraus; sicher ist das nicht. Für
  Unterlagen mit besonderen Kategorien ohne Einwilligung steht deshalb `offen`, außer auch die Regel nach Abs 3 ist schon abgelaufen (Lesart).
* **Zusammentreffen:** Bei personenbezogenen Unterlagen ist frei erst, wenn die 20 Jahre und die Regel nach dem Tod abgelaufen sind
  (Baustein `Landesarchive.Schutzfrist`).
* **Jahrestag:** Am Jahrestag selbst steht `offen`.
* **Beginn bei Funktionsunterlagen (§ 9 Abs 4):** Die 20 Jahre beginnen mit dem Ausscheiden aus dem Amt. Die Regel nach Abs 3 wendet
  `sperrfristFunktion` auch dort an (Lesart).
* **Beginn der Bereitstellungsfrist:** Der Gesetzestext nennt keinen Beginn außer dem Ablauf der Organisationsfrist; gerechnet wird ab
  dem Tag, an dem die Unterlagen nicht mehr benötigt werden (Lesart). Die 20 Jahre sind eine Obergrenze.

* **Rechnerischer Tag:** Die Angebots- und Bereitstellungsfristen geben den rechnerischen Tag. Ob sich ein Ende an einem Samstag,
  Sonntag oder Feiertag verschiebt, ist offen.

## Geltungsbeginn

Fassung ab 1. September 2025 (siehe Kopf). Vor diesem Tag gibt `lage` und `sperrfristFunktion` `nichtGeregelt`, und
`bereitstellenSpaetestens` gibt `none`.

## Befunde

* Allgemein läuft eine Schutzfrist von 20 Jahren ab der letzten inhaltlichen Bearbeitung; am Jahrestag steht `offen`
  (`beispielAkte`).
* Personenbezogene Unterlagen mit besonderen Kategorien bleiben bis zum Tod gesperrt, mindestens aber 20 Jahre; ohne feststellbaren
  Todestag 100 Jahre nach der Geburt (`beispielBesonders`). Eine Einwilligung zu Lebzeiten hebt die Todesregel auf
  (`tir_archiv_einwilligung_hebt_todesregel`).
* Der Ablauf der Schutzfrist allein gibt keinen Zugang: das Recht auf Zugang besteht nach § 10 Abs 3 unter anderem nicht, wenn die
  Geheimhaltung weiter erforderlich ist oder ein unverhältnismäßiger Verwaltungsaufwand entsteht. Die Funktionen rechnen nur die Schutzfrist.
* Ist der Geburtstag unbekannt und steht kein Todestag fest, sagt § 9 Abs 3 nichts zum Ende der Sperre (`tagNachTod`).
* Eine lebende Person sperrt personenbezogenes Archivgut mit besonderen Kategorien, ohne Einwilligung und nicht vorab öffentlich (`tir_archiv_lebend_gesperrt`).

## Nicht modelliert

* Abweichende gesetzliche Schutzfristen (§ 9 Abs 1: ‚soweit nicht gesetzlich anderes bestimmt ist‘) prüfen die Funktionen nicht.
* § 1 bis § 4 (Geltungsbereich, Zweck, Begriffe, archivierungspflichtige Stellen): kein Datum, das hier zu rechnen wäre. Die Funktionen prüfen
  den Anwendungsbereich nicht (etwa § 1 Abs 2 lit d: Landtagsklubs); der Aufrufer muss ihn kennen.
* § 5 Abs 2 und § 6 Abs 3 (Funktionsunterlagen, auf die § 9 Abs 4 verweist): nur die Eingabe `ausscheiden` ist modelliert; die Zuordnung
  zu diesen Absätzen ist nicht geprüft.
* § 8 (Schutz archivierten Archivguts), § 9 Abs 5 bis 6 (Sicherung, Zugang während der Schutzfrist nur für Übergeber, Informationsfreiheit):
  keine Frist; der Zugang ist eine Wertung.
* § 10 (Zugang, Benützungsordnung), § 10a (Deposita), § 11 (Auskunft und Gegendarstellung): Wertungen und Verfahren. Zur Rechtsprechung
  siehe unten.
* § 12 bis § 16 (Unveräußerbarkeit, Behörden, Inkrafttreten): keine Frist in der Rechnung.

## Rechtsprechung

* LVwG Tirol, LVwG-2026/31/1521-2, ECLI:AT:LVWGTI:2026:LVwG.2026.31.1521.2, 19. Juni 2026: Beschwerde gegen einen Bescheid nach dem
  Tiroler Archivgesetz, der Zugang zu Gerichtsakten betrifft (§ 3 und § 10). Keine Aussage zu den hier modellierten Fristen; nicht
  modelliert.

## Stellen

@key 20000697/p9@LTI40052620/abs1
@nicht-modelliert 20000697/p9@LTI40052620/abs2: Beginn der Schutzfrist ist die Eingabe `letzteBearbeitung`; die Funktionen leiten ihn nicht aus Schriftstücken ab.
@key 20000697/p9@LTI40052620/abs3/satz1
@key 20000697/p9@LTI40052620/abs3/satz2
@key 20000697/p9@LTI40052620/abs4
@nicht-modelliert 20000697/p9@LTI40052620/abs5: Sichere Aufbewahrung: keine Frist.
@nicht-modelliert 20000697/p9@LTI40052620/abs6: Zugang während der Schutzfrist nur für Übergeber, nach dem Informationsfreiheitsgesetz oder mit Bewilligung (§ 10 Abs 4): keine Frist; die Funktionen sagen nichts über den Zugang.
@key 20000697/p5@LTI40052617/abs1/satz1
@nicht-modelliert 20000697/p5@LTI40052617/abs1/satz2-4: Aufbewahrung, schutzwürdige Interessen und Einblick: keine Frist.
@nicht-modelliert 20000697/p5@LTI40052617/abs2: Unterlagen der Regierungsmitglieder und Landtagspräsidenten; nur der Beginn der Schutzfrist (§ 9 Abs 4) ist gerechnet.
@nicht-modelliert 20000697/p5@LTI40052617/abs3-5: Beurteilung, Übergabe, Benützung: keine Frist.
@nicht-modelliert 20000697/p6@LTI40052618/abs1: Einrichtung des Gemeindearchivs: keine Frist.
@key 20000697/p6@LTI40052618/abs2/satz1
@nicht-modelliert 20000697/p6@LTI40052618/abs2/satz2-3: Aufbewahrung und schutzwürdige Interessen: keine Frist.
@nicht-modelliert 20000697/p6@LTI40052618/abs3: Unterlagen der Gemeindeorgane; nur der Beginn der Schutzfrist (§ 9 Abs 4) ist gerechnet.
@nicht-modelliert 20000697/p6@LTI40052618/abs4-6: Beurteilung, Übergabe, Übernahme durch das Land: keine Frist.
@nicht-modelliert 20000697/p7@LTI40052619/abs1: Einrichtung eines Archivs: keine Frist.
@key 20000697/p7@LTI40052619/abs2/satz1
@nicht-modelliert 20000697/p7@LTI40052619/abs2/satz2-3: Aufbewahrung und Beurteilung: keine Frist.
@nicht-modelliert 20000697/p7@LTI40052619/abs3-4: Angebot zur Übernahme in das Eigentum und Verweis: keine Frist.

-/

-- Modultabelle: § 9 Abs 1 bis 4 Tiroler Archivgesetz (Schutzfrist 20 Jahre, Beginn, besondere Kategorien, Funktionsunterlagen), § 5 Abs 1, § 6 Abs 2, § 7 Abs 2 (Bereitstellung 20 Jahre) | `tir_archiv_lebend_gesperrt`, `tir_archiv_einwilligung_hebt_todesregel`

namespace AustrianLawLean.TirArchivG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- Schutzfrist nach § 9 Abs 1 in Jahren. -/
def schutzfristJahre : Nat := 20

/-- Regel nach dem Tod (§ 9 Abs 3 Satz 2): 100 Jahre nach der Geburt, wenn der Todestag nicht oder nur mit großem Aufwand
    feststellbar ist. -/
def nachGeburtJahre : Nat := 100

/-- Bereitstellungsfrist nach § 5 Abs 1, § 6 Abs 2 und § 7 Abs 2 in Jahren (Obergrenze). -/
def bereitstellenJahre : Nat := 20

/-- Beginn der modellierten Fassung: 1. September 2025. -/
def gilt_ab : Datum := ⟨2025, 9, 1⟩

/-- Ein Archivgut-Stück nach § 9. -/
structure Unterlagen where
  /-- War das Archivgut vor seiner Übergabe bereits öffentlich zugänglich (§ 9 Abs 1)? Tatsache, ohne Voreinstellung. -/
  vorUebergabeOeffentlich : Bool
  /-- Tag der letzten inhaltlichen Bearbeitung, bei Akten das Datum des jüngsten Schriftstücks (§ 9 Abs 2). Eingabe. -/
  letzteBearbeitung : Datum
  /-- Enthält das Archivgut besondere Kategorien personenbezogener Daten nach Art 9 Abs 1 DSGVO (§ 9 Abs 3)? -/
  besonders : Bool
  /-- Hat die betroffene Person einer Einsichtnahme schon zu Lebzeiten ausdrücklich zugestimmt (§ 9 Abs 3 Satz 1)? -/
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

/-- Lage eines Archivguts am Stichtag nach § 9 Abs 1 bis 3. Vor `gilt_ab` `nichtGeregelt`. -/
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

/-- Lage von Funktionsunterlagen nach § 9 Abs 4 (Lesart: 20 Jahre ab dem Ausscheiden aus dem Amt, einschließlich der Regel nach dem Tod für personenbezogene Unterlagen). -/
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

/-- Spätester Tag der Bereitstellung nach § 5 Abs 1, § 6 Abs 2 und § 7 Abs 2 (Obergrenze; Lesart: ab dem Tag, an dem die Unterlagen nicht mehr
    benötigt werden). `none`, wenn die Frist vor `gilt_ab` endet. -/
def bereitstellenSpaetestens (nichtMehrBenoetigt : Datum) : Option Datum :=
  let d := jahrestag nichtMehrBenoetigt bereitstellenJahre
  if Datum.lt d gilt_ab then none else some d

theorem tir_archiv_vor_fassung (u : Unterlagen) (s : Datum) (h : Datum.lt s gilt_ab = true) : lage u s = .nichtGeregelt := by
  simp [lage, h]

theorem tir_archiv_lebend_gesperrt (u : Unterlagen) (s : Datum) (h1 : Datum.lt s gilt_ab = false)
    (h2 : u.vorUebergabeOeffentlich = false) (h3 : u.besonders = true) (h4 : u.einwilligung = false)
    (h5 : u.tod = .lebt) : lage u s = .gesperrtBisTod := by
  simp [lage, h1, h2, h3, h4, h5, beiLebend]

theorem tir_archiv_einwilligung_hebt_todesregel (u : Unterlagen) (s : Datum) (h1 : Datum.lt s gilt_ab = false)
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
example : bereitstellenSpaetestens ⟨2026, 1, 1⟩ = some ⟨2046, 1, 1⟩ := by decide
example : bereitstellenSpaetestens ⟨2005, 8, 31⟩ = none := by decide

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
example : bereitstellenSpaetestens ⟨2005, 9, 1⟩ = some ⟨2025, 9, 1⟩ := by decide
example : sperrfristFunktion { beispielAkte with tod := .lebt } ⟨2010, 6, 1⟩ ⟨2031, 1, 1⟩ = .abgelaufen := by decide
example : sperrfristFunktion { beispielBesonders with tod := .lebt } ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ = .gesperrtBisTod := by decide

end AustrianLawLean.TirArchivG
