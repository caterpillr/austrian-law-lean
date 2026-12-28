import AustrianLawLean.BgldRDG.Anerkennung

/-!
# Verträge von Gemeinden und Land mit Rettungsorganisationen (§§ 3, 4, 6 und 7 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20001447. Dokumentnummern: § 3 (`LBG40026272`),
§ 4 (`LBG40026273`), § 6 (`LBG40026275`), § 7 (`LBG40026276`).

Zitate:
* **§ 3 Abs 2:** „Bei Gefahr in Verzug können auch andere anerkannte Rettungsorganisationen als jene anerkannten
  Rettungsorganisationen, mit welchen die Gemeinde gemäß § 6 einen Vertrag geschlossen hat, in Anspruch genommen werden.“
* **§ 4 Abs 2:** „Mit der Erbringung der Leistungen des überörtlichen Rettungsdienstes hat das Land eine anerkannte
  Rettungsorganisation zu beauftragen.“ Ausnahmen Z 1 bis 3.
* **§ 6 Abs 3:** „Verträge gemäß Abs. 1 bedürfen zu ihrer Rechtswirksamkeit der Genehmigung durch die Landesregierung.“
* **§ 6 Abs 5:** „Die Gemeinde hat ab Beendigung des Vertrages drei Monate Zeit einen neuen Vertrag gemäß Abs. 1 abzuschließen.“
* **§ 7 Abs 2:** „Das Land muss diesfalls vertraglich sicherstellen, dass die sachlichen und örtlichen Aufgabenbereiche dieser
  Rettungsorganisationen so abgegrenzt sind, dass sie einander ausschließen.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1); die Funktionen mit `stichtag` geben davor `offen` oder `nichtGeregelt`.

## Beurkundung

§ 6 Abs 3 Satz 2 und 3 verweisen für die schriftliche Genehmigung auf § 87 Abs 4 der Burgenländischen Gemeindeordnung 2003
(LGBl. Nr. 55/2003; gelesen am 28. Dezember 2026). Danach werden genehmigungspflichtige Rechtsgeschäfte der Gemeinde, die in
Schriftform abzuschließen sind, Dritten gegenüber erst durch die Beurkundung der Genehmigung auf dem Schriftstück rechtswirksam.
Die Rettungsorganisation ist im Verhältnis zur Gemeinde Dritte: Ohne diese Beurkundung ist der Vertrag ihr gegenüber nicht wirksam.

## Lesarten

* Die Pflichtinhalte sind in § 6 Abs 2 und § 7 Abs 3 ‚jedenfalls‘ zu regeln; fehlt einer, entspricht der Vertrag der Gemeinde
  dem Abs 2 nicht und die Genehmigung ist zu versagen (§ 6 Abs 3). Für den Vertrag des Landes nennt § 7 keine Rechtsfolge: Das
  Modell sagt nur, ob er vollständig ist.
* Die Dreimonatsfrist des § 6 Abs 5 endet an einem Samstag, Sonntag oder Feiertag erst am nächsten Werktag (Art 5 EuFrÜb wie
  § 33 Abs 2 AVG); wo die Regeln auseinandergehen (24. Dezember, Karfreitag), `offen`. Was bei Versäumung gilt, sagt das Gesetz
  nicht; ein Verbot, später abzuschließen, enthält es nicht.

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH; Suchworte ‚Rettungsbeitrag‘, ‚Rettungsorganisation Anerkennung Burgenland‘,
‚Rettungsgesetz Burgenland Entschädigung‘): in diesen Suchen keine Entscheidung zu den hier modellierten Bestimmungen des Gesetzes 2024.
VwGH 23. 1. 2001, 2000/11/0190 hat zum Gesetz von 1995 entschieden, dass eine Gemeinde den örtlichen Rettungsdienst nur einer
Organisation übertragen darf; das ist auf § 6 nicht übertragen (nicht modelliert).

## Nicht modelliert

* Ob § 87 Abs 4 der Burgenländischen Gemeindeordnung auch für den Gemeindeverband gilt: Ohne Beurkundung bleibt sein Vertrag
  `offen`.
* Die Verlautbarungen (§ 6 Abs 4, § 7 Abs 4), die Verständigung des Landes „umgehend“ (§ 6 Abs 5, ohne Maß).
* § 4 Abs 4 (Einsatzdokumentation), § 8 (Richtlinien), die Voraussetzung des § 7 Abs 1, dass die Organisation die Aufgaben
  „voraussichtlich gewährleistet“.
* Ob Leistungen im Sinn des § 6 Abs 3 „offensichtlich nicht gewährleistet“ sind: Wertung als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6 und 7 Bgld. RettungsG 2024 (Vertragspflicht, Pflichtinhalte, Genehmigung, Dreimonatsfrist, Vergabe des überörtlichen Dienstes) | `rettungsvertrag_ohne_genehmigung_unwirksam`, `gefahr_in_verzug_frei`

namespace AustrianLawLean.BgldRDG.Vertraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BgldRDG.Anerkennung

/-! ## § 6 Abs 2 und § 7 Abs 3: Pflichtinhalte -/

/-- Z 1 bis 7 des § 6 Abs 2 (Gemeinde) und des § 7 Abs 3 (Land), die sich nur in Z 2 und 3 im Gebiet unterscheiden. -/
structure Inhalte where
  leistungen : Bool
  /-- Z 2: gegenüber jedermann ständig und im ganzen Gebiet. -/
  staendigUndFlaechendeckend : Bool
  /-- Z 3: Standorte (Gemeinde) bzw. Stand der Einsatzkräfte und Ausrüstung (Land). -/
  einsatzkraefte : Bool
  bereitschaftsdienst : Bool
  dauerUndKuendigung : Bool
  /-- Z 6: Außerkrafttreten beim Widerruf der Anerkennung. -/
  ausserkrafttretenBeiWiderruf : Bool
  /-- Z 7: die „allfällig“ zu erbringenden Leistungen sind geregelt, soweit welche zu erbringen sind (sind keine zu erbringen,
      ist das Feld erfüllt). -/
  geldUndSachleistungen : Bool

/-- Alle sieben Punkte sind geregelt. -/
def Inhalte.vollstaendig (i : Inhalte) : Bool :=
  i.leistungen && i.staendigUndFlaechendeckend && i.einsatzkraefte && i.bereitschaftsdienst && i.dauerUndKuendigung &&
    i.ausserkrafttretenBeiWiderruf && i.geldUndSachleistungen

/-- Muster: alle sieben Punkte. -/
def musterInhalte : Inhalte := ⟨true, true, true, true, true, true, true⟩

example : musterInhalte.vollstaendig = true := rfl
example : { musterInhalte with ausserkrafttretenBeiWiderruf := false }.vollstaendig = false := rfl

/-! ## § 6 Abs 1 und 3: Genehmigung -/

/-- Ein Vertrag der Gemeinde oder eines Gemeindeverbands. -/
structure Gemeindevertrag where
  schriftlich : Bool
  mitAnerkannter : Bool
  inhalte : Inhalte
  /-- § 6 Abs 3: Die Erfüllung der Aufgaben ist durch den Vertrag offensichtlich nicht gewährleistet. -/
  aufgabenOffensichtlichGefaehrdet : Wertung
  genehmigt : Bool
  /-- § 87 Abs 4 Bgld. GemO: Die Genehmigung ist auf dem Schriftstück beurkundet. -/
  beurkundet : Bool
  /-- Den Vertrag schließt ein Gemeindeverband, nicht eine einzelne Gemeinde. -/
  gemeindeverband : Bool

/-- Ob die Genehmigung zu versagen ist (§ 6 Abs 3 Satz 3). -/
def Gemeindevertrag.zuVersagen (v : Gemeindevertrag) : Wertung :=
  if !v.inhalte.vollstaendig then .ja else v.aufgabenOffensichtlichGefaehrdet

/-- Ein fehlender Pflichtinhalt genügt zur Versagung, was immer sonst gilt. -/
theorem fehlender_inhalt_versagt (v : Gemeindevertrag) (h : v.inhalte.vollstaendig = false) : v.zuVersagen = .ja := by
  unfold Gemeindevertrag.zuVersagen
  simp [h]

/-- Rechtswirkung. -/
inductive Wirksamkeit
  | wirksam
  | unwirksam
  /-- Genehmigt, aber die Genehmigung ist nicht auf dem Vertrag beurkundet: der Organisation gegenüber nicht wirksam. -/
  | nichtGegenueberOrganisation
  /-- Genehmigt, obwohl ein Versagungsgrund besteht oder bestehen kann: Was dann gilt, sagt § 6 nicht. -/
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 3: Ohne Genehmigung ist der Vertrag nicht rechtswirksam, ohne Beurkundung der Genehmigung auf dem Schriftstück
    ist der Vertrag der Gemeinde der Organisation gegenüber nicht wirksam (§ 87 Abs 4 GemO; beim Gemeindeverband `offen`). Ist er
    genehmigt, obwohl die Schriftform fehlt oder die Partnerin nicht anerkannt ist, sagt § 6 nicht, was gilt (`offen`). -/
def Gemeindevertrag.wirksamkeit (v : Gemeindevertrag) (stichtag : Datum) : Wirksamkeit :=
  if vorInkrafttreten stichtag then .nichtGeregelt
  else if !v.genehmigt then .unwirksam
  else if !v.beurkundet then (if v.gemeindeverband then .offen else .nichtGegenueberOrganisation)
  else if !v.schriftlich || !v.mitAnerkannter then .offen
  else match v.zuVersagen with
    | .nein => .wirksam
    | _ => .offen

/-- § 6 Abs 3 Satz 1: Ohne Genehmigung ist der Vertrag unwirksam, auch wenn er alle Inhalte hat. -/
theorem rettungsvertrag_ohne_genehmigung_unwirksam (v : Gemeindevertrag) (s : Datum) (hs : vorInkrafttreten s = false) (h : v.genehmigt = false) :
    v.wirksamkeit s = .unwirksam := by
  unfold Gemeindevertrag.wirksamkeit
  simp [hs, h]

/-- Muster: genehmigter, beurkundeter, vollständiger Vertrag einer Gemeinde. -/
def musterVertrag : Gemeindevertrag := ⟨true, true, musterInhalte, .nein, true, true, false⟩

/-- Die Genehmigung allein genügt der Organisation gegenüber nicht. -/
example : { musterVertrag with beurkundet := false }.wirksamkeit ⟨2025, 3, 1⟩ = .nichtGegenueberOrganisation := by decide +kernel
example : { musterVertrag with beurkundet := false, gemeindeverband := true }.wirksamkeit ⟨2025, 3, 1⟩ = .offen := by
  decide +kernel
example : { musterVertrag with gemeindeverband := true }.wirksamkeit ⟨2025, 3, 1⟩ = .wirksam := by decide +kernel

example : musterVertrag.wirksamkeit ⟨2025, 3, 1⟩ = .wirksam := by decide +kernel
example : { musterVertrag with genehmigt := false }.wirksamkeit ⟨2025, 3, 1⟩ = .unwirksam :=
  rettungsvertrag_ohne_genehmigung_unwirksam _ _ (by decide +kernel) rfl
example : { musterVertrag with schriftlich := false }.wirksamkeit ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : { musterVertrag with mitAnerkannter := false }.wirksamkeit ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : { musterVertrag with aufgabenOffensichtlichGefaehrdet := .offen }.wirksamkeit ⟨2025, 3, 1⟩ = .offen := by decide +kernel
example : musterVertrag.wirksamkeit ⟨2024, 6, 30⟩ = .nichtGeregelt := by decide +kernel
example : { musterVertrag with inhalte := { musterInhalte with leistungen := false } }.zuVersagen = .ja :=
  fehlender_inhalt_versagt _ rfl

/-! ## § 6 Abs 5: neuer Vertrag binnen drei Monaten -/

/-- Rechnerisches Ende der drei Monate ab Beendigung. -/
def neuerVertragEnde (beendet : Datum) : Datum := Datum.plusMonate beendet 3

/-- Ob der neue Vertrag, abgeschlossen am Tag `abschluss`, die Frist wahrt. -/
def neuerVertragRechtzeitig (beendet abschluss : Datum) : Wertung :=
  if vorInkrafttreten beendet then .offen
  else rechtzeitigAvgOderArt5 (neuerVertragEnde beendet) abschluss

/-- Vertragsende am 31. Mai 2025: drei Monate später ist Sonntag, der 31. August. -/
example : neuerVertragEnde ⟨2025, 5, 31⟩ = ⟨2025, 8, 31⟩ := by decide +kernel
example : neuerVertragRechtzeitig ⟨2025, 5, 31⟩ ⟨2025, 8, 31⟩ = .ja := by decide +kernel
example : neuerVertragRechtzeitig ⟨2025, 5, 31⟩ ⟨2025, 9, 1⟩ = .ja := by decide +kernel
example : neuerVertragRechtzeitig ⟨2025, 5, 31⟩ ⟨2025, 9, 2⟩ = .nein := by decide +kernel
/-- Fehlt der Tag im Zielmonat, endet die Frist am letzten Tag: 30. November 2024 plus drei Monate ist der 28. Februar 2025. -/
example : neuerVertragEnde ⟨2024, 11, 30⟩ = ⟨2025, 2, 28⟩ := by decide +kernel
example : neuerVertragRechtzeitig ⟨2024, 6, 30⟩ ⟨2024, 8, 1⟩ = .offen := by decide +kernel

/-! ## § 3 Abs 2: Inanspruchnahme durch die Gemeinde -/

/-- § 3 Abs 2: Darf die Gemeinde sich dieser Organisation bedienen? Sie muss anerkannt sein; ohne Vertrag nach § 6 nur bei Gefahr
    in Verzug. `vertragMitDieser` meint einen genehmigten, rechtswirksamen Vertrag (§ 6 Abs 3). -/
def gemeindeDarfInanspruchnehmen (anerkannt vertragMitDieser : Bool) (gefahrInVerzug : Wertung) : Wertung :=
  if !anerkannt then .nein
  else if vertragMitDieser then .ja
  else gefahrInVerzug

/-- Bei Gefahr in Verzug darf auch eine andere anerkannte Organisation in Anspruch genommen werden. -/
theorem gefahr_in_verzug_frei (v : Bool) : gemeindeDarfInanspruchnehmen true v .ja = .ja := by
  cases v <;> rfl

example : gemeindeDarfInanspruchnehmen true false .ja = .ja := gefahr_in_verzug_frei false
example : gemeindeDarfInanspruchnehmen true false .nein = .nein := rfl
example : gemeindeDarfInanspruchnehmen false true .ja = .nein := rfl

/-! ## § 4 Abs 2 und 3: überörtlicher Rettungsdienst -/

/-- Womit das Land die Leistung erbringen lässt. -/
inductive Erbringer
  /-- Beauftragung einer anerkannten Rettungsorganisation. -/
  | anerkannteOrganisation
  /-- Eigene Einrichtungen des Landes. -/
  | eigeneEinrichtung
  /-- Andere befugte, zuverlässige und leistungsfähige Einrichtung. -/
  | andereEinrichtung
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Z 1 bis 3: Gefahr in Verzug erlaubt jeden Weg; eigene Einrichtungen sind stets ausgenommen; eine andere Einrichtung nur
    für bestimmte Leistungen, die die beauftragte Organisation nicht erbringen kann, und wenn sie befugt, zuverlässig und
    leistungsfähig ist. -/
def landDarf (e : Erbringer) (gefahrInVerzug organisationKannNicht andereGeeignet : Wertung) : Wertung :=
  match e with
  | .anerkannteOrganisation => .ja
  | .eigeneEinrichtung => .ja
  | .andereEinrichtung => Wertung.oder gefahrInVerzug (Wertung.und organisationKannNicht andereGeeignet)

/-- Ohne Gefahr in Verzug darf eine andere Einrichtung nicht herangezogen werden, solange die Organisation die Leistung erbringen kann. -/
theorem andere_nur_bei_luecke (g : Wertung) : landDarf .andereEinrichtung .nein .nein g = .nein := by
  cases g <;> rfl

example : landDarf .andereEinrichtung .nein .nein .ja = .nein := andere_nur_bei_luecke .ja
example : landDarf .andereEinrichtung .nein .ja .ja = .ja := rfl
example : landDarf .andereEinrichtung .ja .nein .nein = .ja := rfl
example : landDarf .eigeneEinrichtung .nein .nein .nein = .ja := rfl
example : landDarf .anerkannteOrganisation .nein .nein .nein = .ja := rfl

/-- § 4 Abs 3: Die beauftragte Organisation darf andere geeignete Einrichtungen für einzelne Aufgaben nur mit Zustimmung des Landes
    heranziehen. -/
def organisationDarfHeranziehen (geeignet : Wertung) (zustimmungLand : Bool) : Wertung :=
  if zustimmungLand then geeignet else .nein

example : organisationDarfHeranziehen .ja true = .ja := rfl
example : organisationDarfHeranziehen .ja false = .nein := rfl

/-! ## § 7 Abs 2: mehrere Organisationen -/

/-- § 7 Abs 2: Verträge mit mehreren Organisationen nur, soweit zweckmäßig, und mit einander ausschließenden Aufgabenbereichen. -/
def mehrereVertraegeZulaessig (zweckmaessig : Wertung) (bereicheSchliessenAus : Bool) : Wertung :=
  if bereicheSchliessenAus then zweckmaessig else .nein

/-- Überschneiden sich die Aufgabenbereiche, sind mehrere Verträge unzulässig. -/
theorem ueberschneidung_unzulaessig (z : Wertung) : mehrereVertraegeZulaessig z false = .nein := rfl

example : mehrereVertraegeZulaessig .ja false = .nein := ueberschneidung_unzulaessig .ja
example : mehrereVertraegeZulaessig .ja true = .ja := rfl
example : mehrereVertraegeZulaessig .offen true = .offen := rfl

end AustrianLawLean.BgldRDG.Vertraege
