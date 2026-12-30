import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Anzeigen, Aufzeichnungen und Messungen (§§ 12, 20a, 22a)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 12 (`LWI40015393`, seit 13. Juli 2022), § 20a
(`LWI40015395`, seit 13. Juli 2022), § 22a (`LWI40013302`, seit 26. Jänner 2019).

Zitate (wörtlich, gekürzt mit […]):
* **§ 12 Abs 1 Z 6** (`LWI40015393`): „Für die Anlage, ausgenommen für Raumheizgeräte, ist ein Datenblatt gemäß der Anlage 1 zu
  erstellen, das auf die Dauer des Bestandes der Anlage bei dieser aufzubewahren ist.“
* **§ 12 Abs 4** (`LWI40015393`): „Bereits vor dem 20. Dezember 2018 in Betrieb genommene mittelgroße Feuerungsanlagen sind bis zum
  01.01.2024 der Behörde anzuzeigen.“
* **§ 12 Abs 5** (`LWI40015393`): „Wird die Feuerungsanlage nicht mehr betrieben, ist dies innerhalb eines Monats ebenfalls der
  Behörde zu melden und in das Register einzutragen.“
* **§ 20a Abs 2** (`LWI40015395`): „Die unter Abs. 1 Z. 2 bis 5 genannten Dokumente sind für mindestens sechs Jahre
  aufzubewahren.“
* **§ 20a Abs 6** (`LWI40015395`): „Verursacht die Nichteinhaltung der Anforderungen dieses Gesetzes eine erhebliche
  Verschlechterung der Luftqualität vor Ort, hat der Betrieb der mittelgroßen Feuerungsanlage ausgesetzt zu werden bis die
  Anforderungen wieder eingehalten werden.“
* **§ 22a Abs 1** (`LWI40013302`): „bei mittelgroßen Feuerungsanlagen mit einer Feuerungswärmeleistung von mindestens 1 MW und
  höchstens 20 MW alle drei Jahre;“ „bei mittelgroßen Feuerungsanlagen mit einer Feuerungswärmeleistung von mehr als 20 MW
  jährlich.“
* **§ 22a Abs 3** (`LWI40013302`): „Die erste Messung ist innerhalb von vier Monaten nach der Registrierung der Anlage oder dem Datum
  der Betriebsaufnahme durchzuführen, wobei das spätere Datum maßgebend ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 22a gilt seit dem 26. Jänner 2019, §§ 12 und 20a in der hier modellierten Fassung seit dem 13. Juli 2022. Die Funktionen mit
einem Stichtag liefern davor `none`. Die Fristen hier sind Pflichten aus dem Gesetz und keine Verfahrensfristen; die
COVID-19-Regeln des Frühjahrs 2020 zu Verfahrens- und Behördenfristen erfassen sie nicht.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: VwGH (Norm ‚WHLKG‘, Norm ‚WHeizG‘, Volltext), LVwG (Norm ‚WHLKG‘, Volltext), VfGH (Norm
‚WHLKG‘): jeweils keine Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **Fristende an einem freien Tag** (§ 12 Abs 4 und 5, § 22a Abs 3). Das Gesetz sagt nicht, ob sich eine solche Frist verschiebt;
  zwischen dem rechnerischen Ende und dem nächsten Werktag ist das Ergebnis `offen`. Der 1. Jänner 2024 war ein Montag und
  Feiertag.
* **§ 20a Abs 2.** Die sechs Jahre sind eine Mindestzeit; wann sie zu laufen beginnen, sagt der Text nicht. Das Modell antwortet
  nur `nein` (noch keine sechs Jahre alt) oder `offen`.

## Befunde

* Eine mittelgroße Feuerungsanlage wird nach § 22a bis 20 MW mindestens alle drei Jahre gemessen, darüber jährlich
  (`messabstand_grenzen`); über 10 MW verlangt § 21 Abs 1 Satz 2 außerdem eine kontinuierliche Überwachung (nicht modelliert).
* Die Frist zur Anzeige alter Anlagen endete an einem Feiertag; der 2. Jänner 2024 ist offen (`anzeige_bestand_feiertag`).

## Nicht modelliert

* § 12 Abs 1 Z 1 bis 5 (technische Voraussetzungen des Einbaus), Abs 3 (Inhalt der Anzeige), Abs 6 (Registrierung: „spätestens
  sechs Monate nach Inkrafttreten dieses Gesetzes“ für bestehende Anlagen, während Abs 4 die Anzeige bis 1. 1. 2024 verlangt).
* § 12 Abs 5 Satz 1 bis 3 (Anzeige geplanter Änderungen, Daten aktuell halten und Änderungen unverzüglich melden): Pflichten ohne
  Frist in Tagen.
* § 13 (Messöffnungen; Abs 2 knüpft an Leistungsschwellen von 400 kW, 2 000 kW und 250 kW an und ist nicht modelliert), § 14 (Betrieb),
  § 20 (allgemeine Betreiberpflichten ohne Zahl oder Frist).
* § 20a Abs 1 (Liste der Dokumente; nur die Ziffer als Eingabe), Abs 3 bis 5.
* § 22a Abs 2, 4, 5, 7 und 9 (Umfang und Verfahren der Messung, Übermittlung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12, 20a, 22a WHLKG 2015 | `messabstand_grenzen`, `anzeige_bestand_feiertag`, `aussetzung_braucht_beides`

namespace AustrianLawLean.WHLKG.Betreiber

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der Fassung von §§ 12 und 20a. -/
def giltAb : Datum := ⟨2022, 7, 13⟩

/-- § 12 Abs 1 Z 6: Braucht die Anlage ein Datenblatt? Raumheizgeräte nicht.
@key 20000505/p12/abs1/z6
@nicht-modelliert 20000505/p12/abs1/satz1: Einleitung der Aufzählung
@nicht-modelliert 20000505/p12/abs1/z1: Einbau neuer Kleinfeuerungsanlagen nur nach dem 2. Abschnitt, Kombination von Bauteilen nur mit Nachweis; technische Voraussetzung
@nicht-modelliert 20000505/p12/abs1/z2: Austausch wesentlicher Bauteile; technische Voraussetzung
@nicht-modelliert 20000505/p12/abs1/z3: Dimensionierung nach den Regeln der Technik
@nicht-modelliert 20000505/p12/abs1/z4: Erfordernis eines Pufferspeichers; technische Beurteilung
@nicht-modelliert 20000505/p12/abs1/z5: Dimensionierung des Pufferspeichers nach den Regeln der Technik
@nicht-modelliert 20000505/p12/abs2: Anzeige jeder Errichtung und jedes Austauschs an die Überwachungsstelle, ohne Frist
@nicht-modelliert 20000505/p12/abs3: Anzeige mittelgroßer Anlagen mit der Inbetriebnahme und ihr Inhalt, ohne Zahl oder Frist
@nicht-modelliert 20000505/p12/abs6: Registrierung; die Frist „sechs Monate nach Inkrafttreten“ für bestehende Anlagen steht neben Abs 4 -/
def datenblattNoetig (stichtag : Datum) (raumheizgeraet : Bool) : Option Bool :=
  if Datum.lt stichtag giltAb then none else some (!raumheizgeraet)

/-- § 12 Abs 4: Wurde eine vor dem 20. Dezember 2018 in Betrieb genommene mittelgroße Anlage am `tag` rechtzeitig angezeigt? `ja` bis
zum 1. Jänner 2024, `offen` am nächsten Werktag, danach `nein`.
@key 20000505/p12/abs4 -/
def anzeigeBestandRechtzeitig (tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨2024, 1, 1⟩ tag

/-- § 12 Abs 5 Satz 4: Ist die Stilllegung, eingetreten am `eingestellt`, am `gemeldet` rechtzeitig gemeldet? `none` vor dem 13. Juli 2022.
@key 20000505/p12/abs5/satz4
@nicht-modelliert 20000505/p12/abs5/satz1-3: Anzeige geplanter Änderungen und Aktualisierung der Daten; ohne Frist in Tagen -/
def stilllegungsMeldung (eingestellt gemeldet : Datum) : Option Wertung :=
  if Datum.lt eingestellt giltAb then none else some (rechtzeitigMitOderOhneVerschiebung (eingestellt.plusMonate 1) gemeldet)

/-- § 20a Abs 2: Darf ein Dokument nach Abs 1 Z 2 bis 5 nach `jahre` vollen Jahren vernichtet werden? Z 1 (Registrierungsnachweis) nennt
der Abs 2 nicht.
@key 20000505/p20a/abs2
@nicht-modelliert 20000505/p20a/abs1: Liste der aufzubewahrenden Dokumente; nur die Ziffer ist Eingabe
@nicht-modelliert 20000505/p20a/abs3: Vorlage an die Behörde auf Aufforderung, ohne Frist in Tagen
@nicht-modelliert 20000505/p20a/abs4: Mitwirkung bei Inspektionen
@nicht-modelliert 20000505/p20a/abs5: An- und Abfahrzeiten kurz halten, kein Maß -/
def vernichtbar (ziffer jahre : Nat) : Wertung :=
  if 2 ≤ ziffer && ziffer ≤ 5 && decide (jahre < 6) then .nein else .offen

/-- § 20a Abs 6: Muss der Betrieb ausgesetzt werden? Beides muss zutreffen; die Verschlechterung ist eine Wertung.
@key 20000505/p20a/abs6 -/
def aussetzung (anforderungenEingehalten : Bool) (erheblicheVerschlechterung : Wertung) : Wertung :=
  if anforderungenEingehalten then .nein else erheblicheVerschlechterung

/-- Die Schritte des § 20a Abs 7. -/
inductive Schritt where
  /-- Die Anforderungen sind eingehalten. -/
  | nichts
  /-- Die Betreiberin sorgt selbst ohne vermeidbare Verzögerung für die Einhaltung. -/
  | betreiberSorgt
  /-- Die Betreiberin hat ohne vermeidbare Verzögerung selbst herzustellen; kommt sie dem nicht nach, fordert die Behörde auf. -/
  | behoerdeFordertAuf
  /-- Die gesetzte Frist läuft noch. -/
  | fristLaeuft
  /-- Die Behörde verpflichtet mit Bescheid zu Maßnahmen. -/
  | bescheid
  deriving DecidableEq, Repr

/-- § 20a Abs 7: Was folgt als Nächstes? `kommtNach` zählt nur vor der Aufforderung (Satz 2); nach Verstreichen der gesetzten Frist
hängt der Bescheid nach Satz 3 allein daran, dass die Anforderungen nicht eingehalten werden.
@key 20000505/p20a/abs7 -/
def abhilfe (eingehalten kommtNach aufgefordert fristAbgelaufen : Bool) : Schritt :=
  if eingehalten then .nichts
  else if aufgefordert then (if fristAbgelaufen then .bescheid else .fristLaeuft)
  else if kommtNach then .betreiberSorgt else .behoerdeFordertAuf

/-- Der Beginn von § 22a. -/
def messungAb : Datum := ⟨2019, 1, 26⟩

/-- § 22a Abs 1: Höchster Abstand der Messungen in Jahren nach Feuerungswärmeleistung in kW; `none` außerhalb von 1 bis unter 50 MW.
@key 20000505/p22a/abs1 -/
def messabstand (kw : Nat) : Option Nat :=
  if kw < 1000 ∨ 50000 ≤ kw then none else if kw ≤ 20000 then some 3 else some 1

/-- § 22a Abs 3: der rechnerische letzte Tag der ersten Messung: vier Monate nach dem späteren von Registrierung und Betriebsaufnahme.
`none`, wenn beide vor § 22a liegen.
@key 20000505/p22a/abs3 -/
def ersteMessungBis (registrierung betriebsaufnahme : Datum) : Option Datum :=
  let spaeter := if Datum.lt registrierung betriebsaufnahme then betriebsaufnahme else registrierung
  if Datum.lt spaeter messungAb then none else some (spaeter.plusMonate 4)

/-- Ist die erste Messung am `tag` rechtzeitig? -/
def ersteMessungRechtzeitig (registrierung betriebsaufnahme tag : Datum) : Option Wertung :=
  (ersteMessungBis registrierung betriebsaufnahme).map (fun e => rechtzeitigMitOderOhneVerschiebung e tag)

/-- § 22a Abs 6 Z 1: Bei regelmäßigen Messungen sind die Werte eingehalten, wenn jede einzelne Messreihe sie nicht überschreitet; ohne
Messreihe `none`.
@key 20000505/p22a/abs6/z1
@nicht-modelliert 20000505/p22a/abs2: welche Schadstoffe zu messen sind (die mit Grenzwert, dazu CO)
@nicht-modelliert 20000505/p22a/abs4: Messverfahren
@nicht-modelliert 20000505/p22a/abs5: Messung beim Brennstoff mit der höchsten erwarteten Emission
@nicht-modelliert 20000505/p22a/abs6/satz1: Aufzeichnungspflicht
@nicht-modelliert 20000505/p22a/abs6/z2: An- und Abfahrzeiten bleiben unberücksichtigt; Eingabe sind bereinigte Messreihen
@nicht-modelliert 20000505/p22a/abs7: Aufzeichnungen zur Minderungsvorrichtung
@nicht-modelliert 20000505/p22a/abs8: Abhilfe und Meldung ohne Frist in Tagen
@nicht-modelliert 20000505/p22a/abs9: Übermittlung der Befunde -/
def reihenEingehalten (grenzwert : Nat) (reihen : List Nat) : Option Bool :=
  if reihen.isEmpty then none else some (reihen.all (fun w => decide (w ≤ grenzwert)))

/-! ## Sätze -/

/-- Zwischen 1 und 20 MW alle drei Jahre, darüber jährlich, außerhalb keine Vorgabe des § 22a. -/
theorem messabstand_grenzen :
    messabstand 999 = none ∧ messabstand 1000 = some 3 ∧ messabstand 20000 = some 3 ∧ messabstand 20001 = some 1 ∧
    messabstand 49999 = some 1 ∧ messabstand 50000 = none := by decide

/-- Größere Anlagen werden nie seltener gemessen als kleinere. -/
theorem messabstand_antiton (a b x y : Nat) (h : a ≤ b) (hx : messabstand a = some x) (hy : messabstand b = some y) : y ≤ x := by
  unfold messabstand at hx hy
  split at hx
  · cases hx
  split at hy
  · cases hy
  split at hx <;> split at hy <;> simp at hx hy <;> omega

example : (1 : Nat) ≤ 3 := messabstand_antiton 1000 30000 3 1 (by decide) (by decide) (by decide)

/-- Die Anzeige alter Anlagen: am 1. Jänner 2024 rechtzeitig, am 2. Jänner offen, am 3. Jänner zu spät. -/
theorem anzeige_bestand_feiertag :
    anzeigeBestandRechtzeitig ⟨2024, 1, 1⟩ = .ja ∧ anzeigeBestandRechtzeitig ⟨2024, 1, 2⟩ = .offen ∧
    anzeigeBestandRechtzeitig ⟨2024, 1, 3⟩ = .nein := by decide +kernel

/-- Eine am 15. März 2026 eingestellte Anlage ist bis 15. April zu melden; der 16. April ist zu spät. -/
theorem stilllegung_grenzen :
    stilllegungsMeldung ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ = some .ja ∧ stilllegungsMeldung ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ = some .nein ∧
    stilllegungsMeldung ⟨2022, 7, 12⟩ ⟨2022, 7, 20⟩ = none := by decide +kernel

/-- Erst die erhebliche Verschlechterung und die Nichteinhaltung zusammen führen zur Aussetzung. -/
theorem aussetzung_braucht_beides (e : Wertung) : aussetzung true e = .nein ∧ aussetzung false e = e := ⟨rfl, rfl⟩

example : aussetzung false .ja = .ja := (aussetzung_braucht_beides .ja).2

/-- Ohne Aufforderung oder während der Frist gibt es keinen Bescheid. -/
theorem bescheid_nur_nach_frist (e n a f : Bool) (h : abhilfe e n a f = .bescheid) :
    e = false ∧ a = true ∧ f = true := by
  cases e <;> cases n <;> cases a <;> cases f <;> simp [abhilfe] at h ⊢

example : (false = false) ∧ true = true ∧ true = true := bescheid_nur_nach_frist false true true true (by decide)
example : abhilfe false false false true = .behoerdeFordertAuf ∧ abhilfe false false true false = .fristLaeuft ∧
    abhilfe false true true true = .bescheid ∧ abhilfe false true false false = .betreiberSorgt ∧ abhilfe true false true true = .nichts := by decide

/-- Aufzeichnungen der Z 2 bis 5 dürfen vor Ablauf von sechs Jahren nicht weg. -/
theorem aufbewahrung_sechs (z j : Nat) (hz : 2 ≤ z) (hz' : z ≤ 5) (hj : j < 6) : vernichtbar z j = .nein := by
  simp [vernichtbar, hz, hz', hj]

example : vernichtbar 3 5 = .nein := aufbewahrung_sechs 3 5 (by decide) (by decide) (by decide)
example : vernichtbar 3 6 = .offen ∧ vernichtbar 1 0 = .offen := by decide

/-- Maßgebend für die erste Messung ist das spätere Datum. -/
theorem erste_messung_spaeter :
    ersteMessungBis ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩ = some ⟨2026, 7, 10⟩ ∧
    ersteMessungBis ⟨2026, 3, 10⟩ ⟨2026, 1, 10⟩ = some ⟨2026, 7, 10⟩ ∧
    ersteMessungBis ⟨2018, 1, 1⟩ ⟨2019, 1, 25⟩ = none ∧
    ersteMessungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ = some .ja ∧
    ersteMessungRechtzeitig ⟨2026, 1, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 7, 11⟩ = some .nein := by decide +kernel

/-- Eine Messreihe über dem Wert genügt, um ihn nicht einzuhalten. -/
theorem reihe_genuegt (g w : Nat) (r : List Nat) (hm : w ∈ r) (hw : g < w) : reihenEingehalten g r = some false := by
  have h1 : r.isEmpty = false := by
    cases r with
    | nil => cases hm
    | cons => rfl
  have h2 : r.all (fun x => decide (x ≤ g)) = false := by
    rw [List.all_eq_false]
    exact ⟨w, hm, by simp; omega⟩
  simp [reihenEingehalten, h1, h2]

example : reihenEingehalten 100 [80, 101] = some false := reihe_genuegt 100 101 _ (by decide) (by decide)
example : reihenEingehalten 100 [100] = some true ∧ reihenEingehalten 100 [] = none ∧
    datenblattNoetig ⟨2026, 1, 1⟩ true = some false ∧ datenblattNoetig ⟨2026, 1, 1⟩ false = some true := by decide

end AustrianLawLean.WHLKG.Betreiber
