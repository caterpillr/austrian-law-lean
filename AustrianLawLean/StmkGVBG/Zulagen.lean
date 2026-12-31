import AustrianLawLean.StmkGVBG.Bezug

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Zulagen und Entschädigungen (§§ 17, 19, 21a, 21b, 23)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
28. Dezember 2026.

**§ 17 Abs 2 GVBG (LST40034084).** „Außer dem Monatsentgelt gebührt dem Vertragsbediensteten für jedes Kalendervierteljahr eine
Sonderzahlung in der Höhe von 50 v. H. des Monatsentgeltes und der Kinderzulage, die ihm für den Monat der Auszahlung zustehen.“
Ohne ununterbrochen volles Entgelt gebührt „nur der entsprechende Teil“; beim Ausscheiden gilt „jedenfalls der Monat des
Ausscheidens“ als Monat der Auszahlung.

**§ 19 Abs 5 GVBG (LST40027497).** Die Ergänzungszulage des vorübergehend höher verwendeten Arbeiters gebührt „nur dann, wenn die
vorübergehende Verwendung ununterbrochen länger als einen Monat dauert.“

**§ 21a GVBG (LST40027502).** Abs 3: Die Verwendungsentschädigung nach Abs 1 Z 1 ist „mit zwei Vorrückungsbeträgen der
Entlohnungsgruppe zu bemessen“. Abs 4: Sie darf bei Abs 1 Z 2 „100%“ und bei Abs 2 „80 %“ des Gehaltes der Gehaltsstufe 2 der
Dienstklasse V nicht übersteigen, zusammen 100 %. Abs 6: bei selbst zu vertretender Abberufung oder wenn eine befristete
Bestellung ohne Weiterbestellung endet, tritt die niedrigere an die Stelle oder sie entfällt, „für die Zeit nach dem Ablauf des Monats“. Abs 7: sonst wird sie eingestellt, und ohne neue
Verwendungsentschädigung gebührt eine Ergänzungszulage „ab einem mindestens dreijährigen Bezug der Verwendungsentschädigung im
Ausmaß von 75 %“ und „ab einem mindestens sechsjährigen Bezug der Verwendungsentschädigung im Ausmaß von 100 %“, die „mit
nachfolgenden Vorrückungen, Überstellungen, Zulagen und Verwendungsentschädigungen gegenzurechnen“ ist. Abs 8: nicht zu
vertreten sind „insbesondere“ Organisationsänderungen und Krankheiten und Gebrechen ohne Vorsatz. Abs 10: Verwendungsabgeltung,
wenn die Dienste nicht dauernd, „aber mindestens während 29 aufeinander folgender Kalendertage“ geleistet werden; keine „Für die
Zeit der Vertretung eines auf Erholungsurlaub befindlichen Bediensteten“.

**§ 21b GVBG (LST40027503).** Abs 1: Der Gemeinderat „kann“ Standesamtsbediensteten eine monatliche Aufwandsentschädigung
zuerkennen: bis 1500 Einwohner 1,5 v. H., 1501 bis 3000 2,5 v. H., 3001 bis 10.000 4,0 v. H., darüber 5,5 v. H. der
Dienstklasse V, Gehaltsstufe 2. Abs 3: Jede Trauung ist mindestens mit 1 v. H. abzugelten und darf 3 v. H. nicht übersteigen.

**§ 23 GVBG (LST40027509):** „Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil des
Monatsentgeltes.“

## Geltungsbeginn

Die Funktionen mit Stichtag rechnen ab dem 20. August 2002 (§ 43 Abs 11, LGBl. Nr. 90/2002, zu §§ 17, 21a und 21b) und geben
davor `none`; § 19 Abs 5 (ab 1. Dezember 1972) und § 23 haben keinen Stichtag. Frühere Fassungen sind nicht gelesen.

## Lesarten

* **Dienstklasse V, Gehaltsstufe 2:** Der Bezugsbetrag in Cent ist Eingabe.
* **Sonderzahlung:** Die Hälfte wird nach § 20 Abs 3 auf zehn Cent gerundet. Wie der „entsprechende Teil“ zu bemessen ist, sagt
  der Text nicht (`none`).
* **Länger als ein Monat:** Vom ersten Tag an gerechnet dauert die Verwendung länger, wenn sie mindestens bis zum
  entsprechenden Tag des Folgemonats reicht. Fehlt dieser Tag (Beginn am Monatsende), ist der Fall offen.
* **Drei und sechs Jahre Bezug:** vollendet, wenn der Tag nach dem letzten Bezugstag den entsprechenden Jahrestag des Beginns
  erreicht.
* **Abs 6 ohne niedrigere neue Entschädigung:** Ist die neue gleich hoch oder höher, ordnet Abs 6 nichts an (`none`).
* **Urlaubsvertretung (Abs 10):** Fällt ein Teil der Tage in eine Urlaubsvertretung, ist offen, ob und wofür eine Abgeltung
  gebührt.

## Rechtsprechung

Abfrage (RIS, 28. 12. 2026) nach Rechtssätzen mit der Norm ‚Stmk GVBG‘: Justiz 1 Treffer (RS0131949, zu § 8), VwGH und VfGH
keine. Wortsuchen und das Landesverwaltungsgericht wurden nicht abgefragt.

## Befunde

* **Standesamt (`promille_monoton`):** Der Satz der Aufwandsentschädigung sinkt mit mehr Einwohnern nie.
* **Ergänzungszulage (`sechs_jahre_nie_weniger`):** Der sechsjährige Bezug bringt nie weniger als der dreijährige.

## Nicht modelliert

* § 1 Abs 7a bis 7c: Für die dort genannten Gruppen (etwa Gesundheitsberufe in Pflegeeinrichtungen) richten sich Monatsentgelt,
  Funktionszulagen und Nebengebühren teils nach dem Landesrecht; das Modul prüft das nicht.
* § 17 Abs 1 und 3 (Aufzählung der Bezüge, Benachteiligungsverbot mit Verweis auf das StLGBG 2023), §§ 18 und 19 Abs 1 bis 3
  (Entlohnungsschemata und Tabellen: Die Ansätze ändert die Landesregierung nach § 19a durch Verordnung), § 21 (freiwillige
  Zuwendungen).
* § 21a Abs 1 Z 1 und 2 und Abs 2 (ob die Voraussetzungen dauernd vorliegen und ob der Gemeinderat sie feststellt), Abs 5, Abs 9
  (Bemessung bei Teilzeit).
@nicht-modelliert 20001642/p17/abs1: Aufzählung der Bezüge; die Zurechnung der Zulagen zum Monatsentgelt steht in den Docstrings.
@nicht-modelliert 20001642/p17/abs3: Benachteiligungsverbot mit Verweis auf das StLGBG 2023.
@nicht-modelliert 20001642/p19/abs1: Entlohnungsgruppen (Katalog).
@nicht-modelliert 20001642/p19/abs2: Begriffe der Arbeiterverwendungen.
@nicht-modelliert 20001642/p19/abs3: Tabelle, die nach § 19a durch Verordnung geändert wird.
@nicht-modelliert 20001642/p19/abs4: Verwendungszulage durch Gemeinderatsbeschluss bis 8 vH, Ermessen.
@nicht-modelliert 20001642/p21a/abs1: Voraussetzungen, die der Gemeinderat feststellt.
@nicht-modelliert 20001642/p21a/abs2: Ermessen („kann“) bei besonderer Belastung; nur der Deckel des Abs 4 ist modelliert.
@nicht-modelliert 20001642/p21a/abs5: Einstellung oder Neubemessung bei Überstellung oder Änderung, ohne Maß.
@nicht-modelliert 20001642/p21a/abs9: Bemessung bei herabgesetzter Beschäftigung, Wertung.
@nicht-modelliert 20001642/p21b/abs2: Volle Höhe bei Teilzeit; Verweis auf MSchG und EKUG.
* § 21b Abs 3 Satz 1 (Zuerkennung der Trauungsentschädigung: „kann“, nur ohne andere Abgeltung).
* § 21b Abs 2 (volle Höhe bei Teilzeit; Verweis auf das MSchG und das EKUG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 Abs 2, 19 Abs 5, 21a, 21b, 23 GVBG (Steiermark) | `sechs_jahre_nie_weniger`, `promille_monoton`

namespace AustrianLawLean.StmkGVBG.Zulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Sonderzahlung (§ 17 Abs 2) -/

/-- § 17 Abs 2: `entgelt` umfasst nach § 17 Abs 1 auch Dienstzulagen und Ergänzungszulage. Sonderzahlung in Cent für ein Vierteljahr mit ununterbrochen vollem Monatsentgelt und Kinderzulage; `none`
sonst (der „entsprechende Teil“ ist nicht bestimmt) und vor dem 20. August 2002. `entgelt`, `kinder`: Beträge des Monats der
Auszahlung.

@key 20001642/p17/abs2 -/
def sonderzahlung (tag : Datum) (ununterbrochenVoll : Bool) (entgelt kinder : Nat) : Option Nat :=
  if tag.lt Bezug.seit2002 || !ununterbrochenVoll then none else some (Bezug.aufZehnCent ((entgelt + kinder) / 2))

/-- § 17 Abs 2 Satz 3: Monat der Auszahlung: beim Ausscheiden der Monat des Ausscheidens, sonst der regelmäßige.

@key 20001642/p17/abs2 -/
def monatDerAuszahlung (regel : Nat) (ausscheiden : Option Nat) : Nat := ausscheiden.getD regel

/-- Ausgewiesen (folgt aus der Definition): Beim Ausscheiden bestimmt der Monat des Ausscheidens. -/
theorem ausscheiden_bestimmt (r a : Nat) : monatDerAuszahlung r (some a) = a := rfl

/-! ## Ergänzungszulage des Arbeiters (§ 19 Abs 5) -/

/-- § 19 Abs 5: Dauert die vorübergehende Verwendung von `von` bis einschließlich `bis_` ununterbrochen länger als einen Monat?

@key 20001642/p19/abs5 -/
def laengerAlsEinMonat (von bis_ : Datum) : Wertung :=
  let n := von.plusMonate 1
  if n.tag < von.tag then
    (if bis_.lt (n.vortag) then .nein else if n.lt bis_ then .ja else .offen)
  else Wertung.ofBool (n.le bis_)

/-- § 19 Abs 5: Ergänzungszulage je Monat in Cent. `hoeher`: Monatsentgelt, auf das in der höheren Gruppe Anspruch bestünde.
Ohne Notwendigkeit 0: keine Ergänzungszulage nach Abs 5 (andere Ansprüche bleiben offen).

@key 20001642/p19/abs5 -/
def arbeiterErgaenzung (notwendig : Bool) (laenger : Wertung) (eigen hoeher : Nat) : Option Nat :=
  if !notwendig then some 0 else
  match laenger with
  | .ja => some (hoeher - eigen)
  | .nein => some 0
  | .offen => none

/-! ## Verwendungsentschädigung (§ 21a) -/

/-- § 21a Abs 3: Höhe der Verwendungsentschädigung nach Abs 1 Z 1 in Cent.

@key 20001642/p21a/abs3 -/
def spitzendienst (vorrueckungsbetrag : Nat) : Nat := 2 * vorrueckungsbetrag

/-- § 21a Abs 4: Bleiben die Entschädigungen nach Abs 1 Z 2 (`z2`) und Abs 2 (`a2`) in den Grenzen? `basis`: Gehalt der
Dienstklasse V, Gehaltsstufe 2, samt Teuerungszulage.

@key 20001642/p21a/abs4 -/
def imRahmen (basis z2 a2 : Nat) : Bool :=
  decide (z2 ≤ basis) && decide (a2 * 100 ≤ basis * 80) && decide (z2 + a2 ≤ basis)

/-- Ausgewiesen (folgt aus der Definition): Im Rahmen ist die Summe nie höher als die Basis. -/
theorem zusammen_hoechstens_basis (basis z2 a2 : Nat) (h : imRahmen basis z2 a2 = true) : z2 + a2 ≤ basis := by
  simp [imRahmen] at h; omega

/-- Warum eine Person von ihrem Arbeitsplatz abberufen wird (§ 21a Abs 6 bis 8). -/
inductive Grund where
  /-- Organisationsänderung. -/
  | organisation
  /-- Krankheit oder Gebrechen, nicht vorsätzlich herbeigeführt. -/
  | krankheit
  /-- Vorsätzlich herbeigeführte Krankheit. -/
  | krankheitVorsatz
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 21a Abs 8: Ist der Grund nicht zu vertreten? `insbesondere`: andere Gründe sind offen.

@key 20001642/p21a/abs8 -/
def nichtZuVertreten : Grund → Wertung
  | .organisation | .krankheit => .ja
  | .krankheitVorsatz => .offen
  | .anderer => .offen

/-- § 21a Abs 6: Verwendungsentschädigung für die Zeit nach dem Monat der selbst zu vertretenden Abberufung oder des Ablaufs
einer befristeten Bestellung ohne Weiterbestellung. `neu`: für die neue
Verwendung vorgesehene, `none` wenn keine. `none` als Ergebnis: Abs 6 ordnet nichts an.

@key 20001642/p21a/abs6 -/
def nachAbberufungOderAblauf (alt : Nat) (neu : Option Nat) : Option Nat :=
  match neu with
  | none => some 0
  | some n => if n < alt then some n else none

/-- § 21a Abs 7: Wurde die Entschädigung vom `beginn` bis einschließlich `letzterTag` mindestens `n` Jahre bezogen? Annahme: ein ununterbrochener Bezug; bei Beginn am 29. Februar zählt `Datum.plusJahre`
(28. Februar). -/
def mindestensJahre (beginn letzterTag : Datum) (n : Nat) : Bool := (beginn.plusJahre n).le letzterTag.folgetag

/-- § 21a Abs 7: Ergänzungszulage in Cent (nach § 20 Abs 3 auf zehn Cent gerundet) nach nicht zu vertretender Abberufung, ab
dem folgenden Monatsersten. `nichtZuVertreten`: ob der Vertragsbedienstete den Grund der Abberufung nicht zu vertreten hat (bei `nein`
gibt es die Zulage nicht, bei `offen` kein Ergebnis). `none` auch, wenn sechs Jahre erreicht sein sollen, drei aber nicht. `dreiJahre`, `sechsJahre`: Mindestbezug erreicht (`mindestensJahre`); `neueVorgesehen`: für die neue
Verwendung ist eine Entschädigung vorgesehen; `befristungAbgelaufen`: die befristete Bestellung endete ohne Weiterbestellung
(dann gilt Abs 6, nicht Abs 7).

@key 20001642/p21a/abs7 -/
def ergaenzung (alt : Nat) (nichtZuVertreten : Wertung) (dreiJahre sechsJahre neueVorgesehen befristungAbgelaufen : Bool) : Option Nat :=
  if sechsJahre && !dreiJahre then none
  else match nichtZuVertreten with
    | .nein => some 0
    | .offen => none
    | .ja =>
      some (if neueVorgesehen || befristungAbgelaufen then 0
        else if sechsJahre then Bezug.aufZehnCent alt
        else if dreiJahre then Bezug.aufZehnCent (alt * 75 / 100)
        else 0)

/-- § 21a Abs 7 letzter Satz: die Ergänzungszulage nach Gegenrechnung späterer Erhöhungen.

@key 20001642/p21a/abs7 -/
def ergaenzungRest (zulage spaetereErhoehungen : Nat) : Nat := zulage - spaetereErhoehungen

/-- Der sechsjährige Bezug bringt nie weniger als der dreijährige allein. -/
theorem sechs_jahre_nie_weniger (alt : Nat) (neu ab : Bool) :
    (ergaenzung alt .ja true false neu ab).getD 0 ≤ (ergaenzung alt .ja true true neu ab).getD 0 := by
  unfold ergaenzung Bezug.aufZehnCent
  cases neu <;> cases ab <;> simp
  omega

/-- § 21a Abs 10: Gebührt eine Verwendungsabgeltung für Dienste nach Abs 1 oder 2? `dauernd`: die Dienste werden dauernd
geleistet (dann keine Abgeltung); `tage`: aufeinander folgende Kalendertage insgesamt, `urlaubsTage`: davon Vertretung eines
Bediensteten auf Erholungsurlaub.

@key 20001642/p21a/abs10 -/
def abgeltungGebuehrt (dauernd : Bool) (tage urlaubsTage : Nat) : Wertung :=
  if dauernd || tage < 29 || tage ≤ urlaubsTage then .nein
  else if urlaubsTage = 0 then .ja
  else .offen

/-- § 21a Abs 10: Höchstbetrag der Abgeltung neben der eigenen Entschädigung des ständigen Arbeitsplatzes.

@key 20001642/p21a/abs10 -/
def abgeltungHoechstens (voruebergehend eigene : Nat) : Nat := voruebergehend - eigene

/-- Ausgewiesen (folgt aus der Definition): Abgeltung am Deckel und eigene Entschädigung zusammen übersteigen die des vorübergehenden Arbeitsplatzes nicht, wenn die
eigene nicht schon höher ist. -/
theorem abgeltung_deckel (v e : Nat) (h : e ≤ v) : abgeltungHoechstens v e + e = v := by
  unfold abgeltungHoechstens; omega

/-! ## Standesamt (§ 21b) -/

/-- § 21b Abs 1: Satz der Aufwandsentschädigung in Promille der Dienstklasse V, Gehaltsstufe 2, nach Einwohnern.

@key 20001642/p21b/abs1 -/
def promille (einwohner : Nat) : Nat :=
  if einwohner ≤ 1500 then 15 else if einwohner ≤ 3000 then 25 else if einwohner ≤ 10000 then 40 else 55

/-- § 21b Abs 1: Aufwandsentschädigung je Monat in Cent (ungerundet), für Personen, die mit Personenstandsangelegenheiten betraut sind. Ohne Zuerkennung oder bei anderer Abgeltung nichts.

@key 20001642/p21b/abs1 -/
def aufwandsentschaedigung (tag : Datum) (zuerkannt andersAbgegolten : Bool) (basis einwohner : Nat) : Option Rat :=
  if tag.lt Bezug.seit2002 then none else
  some (if zuerkannt && !andersAbgegolten then ((basis * promille einwohner : Nat) : Rat) / 1000 else 0)

/-- § 21b Abs 3: Liegt die Entschädigung je Trauung zwischen 1 und 3 vH?

@key 20001642/p21b/abs3 -/
def trauungImRahmen (basis betrag : Nat) : Bool := decide (basis ≤ betrag * 100) && decide (betrag * 100 ≤ basis * 3)

/-- Mehr Einwohner senken den Satz nie. -/
theorem promille_monoton (a b : Nat) (h : a ≤ b) : promille a ≤ promille b := by
  unfold promille; repeat' split
  all_goals omega

/-! ## Teilbeschäftigung (§ 23) -/

/-- § 23: der Teil des Monatsentgelts (samt Dienst- und Ergänzungszulagen, § 17 Abs 1), der der Arbeitszeit entspricht (Cent, ungerundet).

@key 20001642/p23 -/
def teilentgelt (voll : Nat) (stunden vollzeit : Nat) : Option Rat :=
  if vollzeit = 0 || vollzeit < stunden then none else some (((voll * stunden : Nat) : Rat) / (vollzeit : Rat))

/-! ## Nicht-Leerheit -/

example : sonderzahlung ⟨2027, 3, 15⟩ true 250000 10000 = some 130000 := by decide
example : sonderzahlung ⟨2027, 3, 15⟩ true 250005 0 = some 125000 := by decide
example : sonderzahlung ⟨2027, 3, 15⟩ false 250000 0 = none := by decide
example : sonderzahlung ⟨2002, 8, 19⟩ true 250000 0 = none := by decide
example : monatDerAuszahlung 3 (some 2) = 2 := ausscheiden_bestimmt 3 2
example : monatDerAuszahlung 3 none = 3 := by decide
example : laengerAlsEinMonat ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .nein := by decide +kernel
example : laengerAlsEinMonat ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja := by decide +kernel
example : laengerAlsEinMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ = .offen := by decide +kernel
example : laengerAlsEinMonat ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : laengerAlsEinMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 20⟩ = .nein := by decide +kernel
example : arbeiterErgaenzung true .ja 180000 190000 = some 10000 := by decide
example : arbeiterErgaenzung true .offen 180000 190000 = none := by decide
example : arbeiterErgaenzung false .ja 180000 190000 = some 0 := by decide
example : spitzendienst 7000 = 14000 := by decide
example : imRahmen 300000 300000 0 = true ∧ imRahmen 300000 0 240000 = true ∧ imRahmen 300000 0 240001 = false ∧
    imRahmen 300000 200000 200000 = false := by decide
example : 100000 + 200000 ≤ 300000 := zusammen_hoechstens_basis 300000 100000 200000 (by decide)
example : nichtZuVertreten .organisation = .ja ∧ nichtZuVertreten .anderer = .offen := by decide
example : nachAbberufungOderAblauf 50000 none = some 0 ∧ nachAbberufungOderAblauf 50000 (some 30000) = some 30000 ∧
    nachAbberufungOderAblauf 50000 (some 60000) = none := by decide
example : mindestensJahre ⟨2020, 1, 1⟩ ⟨2022, 12, 31⟩ 3 = true ∧ mindestensJahre ⟨2020, 1, 1⟩ ⟨2022, 12, 30⟩ 3 = false ∧
    mindestensJahre ⟨2020, 1, 1⟩ ⟨2025, 12, 31⟩ 6 = true ∧ mindestensJahre ⟨2020, 1, 1⟩ ⟨2025, 12, 30⟩ 6 = false := by decide
example : ergaenzung 100000 .ja false false false false = some 0 ∧ ergaenzung 100000 .ja true false false false = some 75000 ∧
    ergaenzung 100000 .ja true true false false = some 100000 ∧ ergaenzung 100000 .ja true true true false = some 0 ∧
    ergaenzung 100000 .ja true true false true = some 0 ∧ ergaenzung 100007 .ja true false false false = some 75010 ∧
    ergaenzung 100000 .nein true true false false = some 0 ∧ ergaenzung 100000 .offen true true false false = none ∧
    ergaenzung 100000 .ja false true false false = none := by decide
example : (ergaenzung 100000 .ja true false false false).getD 0 ≤ (ergaenzung 100000 .ja true true false false).getD 0 :=
  sechs_jahre_nie_weniger _ _ _
example : ergaenzungRest 75000 20000 = 55000 ∧ ergaenzungRest 75000 80000 = 0 := by decide
example : abgeltungGebuehrt false 28 0 = .nein ∧ abgeltungGebuehrt false 29 0 = .ja ∧ abgeltungGebuehrt false 40 40 = .nein ∧
    abgeltungGebuehrt false 40 1 = .offen ∧ abgeltungGebuehrt true 1000 0 = .nein := by decide
example : abgeltungHoechstens 50000 20000 + 20000 = 50000 := abgeltung_deckel 50000 20000 (by decide)
example : promille 1500 = 15 ∧ promille 1501 = 25 ∧ promille 3000 = 25 ∧ promille 3001 = 40 ∧ promille 10000 = 40 ∧
    promille 10001 = 55 := by decide
example : promille 1000 ≤ promille 20000 := promille_monoton _ _ (by decide)
example : aufwandsentschaedigung ⟨2027, 1, 1⟩ true false 300000 2000 = some 7500 := by decide +kernel
example : aufwandsentschaedigung ⟨2027, 1, 1⟩ true true 300000 2000 = some 0 := by decide +kernel
example : aufwandsentschaedigung ⟨2002, 8, 19⟩ true false 300000 2000 = none := by decide +kernel
example : trauungImRahmen 300000 3000 = true ∧ trauungImRahmen 300000 2999 = false ∧ trauungImRahmen 300000 9000 = true ∧
    trauungImRahmen 300000 9001 = false := by decide
example : teilentgelt 300000 20 40 = some 150000 := by decide +kernel
example : teilentgelt 300000 41 40 = none := by decide +kernel

end AustrianLawLean.StmkGVBG.Zulagen
