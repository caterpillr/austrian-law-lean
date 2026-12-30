import AustrianLawLean.KontRegG.Kontenregister
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Konteneinschau: Auskunftsverlangen an Kreditinstitute und Bewilligung (KontRegG §§ 8, 9)

Gesetz: Kontenregister- und Konteneinschaugesetz – KontRegG, BGBl. I Nr. 116/2015, Gesetzesnummer 20009248.
Fassung: RIS, KontRegG (Gesetzesnummer `20009248`), geltende Fassung am 30. Dezember 2026. § 8 (`NOR40278472`), § 9 (`NOR40278473`). Die früheren Fassungen
werden nach ihren Inkrafttretensdaten im Abschnitt Geltungsbeginn genannt.

Das Modul rechnet, **wann die Abgabenbehörde im Ermittlungsverfahren Auskunft über Tatsachen einer Geschäftsverbindung
von Kreditinstituten verlangen darf** (§ 8 Abs 1), **ob die Schranke für das Veranlagungsverfahren greift** (§ 8 Abs 3),
**ob ein Verlangen mit den vorgelegten Unterlagen zur Bewilligung kommen kann** (§ 9 Abs 2) und **ob ein Verwertungsverbot
nach § 9 Abs 5 besteht**.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

* § 8 Abs 1 und § 8 Abs 3 Satz 1 in der Fassung seit 23. 1. 2021 (BGBl. I Nr. 25/2021, § 15 Abs 6). Davor `offen`.
* § 8 Abs 4 (Nicht-Inhaber, Stellungnahme) in der Fassung seit 24. 12. 2025 (BGBl. I Nr. 96/2025, § 15 Abs 10). Davor ist der Fall
  mit einem Nicht-Inhaber `offen`; ohne Nicht-Inhaber greift Abs 4 nicht.
* § 9 Abs 2 und Abs 5 in der Fassung seit 2. 7. 2026 (BGBl. I Nr. 46/2026, § 15 Abs 11). Davor `offen`.

## Sätze und Beispiele

* **Satz:** Das Auskunftsverlangen nach § 8 Abs 1 setzt ein Ermittlungsverfahren nach § 165 BAO voraus und die drei
  Voraussetzungen zusammen: Zweifel (Z 1), Eignung (Z 2) und Verhältnismäßigkeit (Z 3) (`abs1`).
* **Satz:** Im Veranlagungsverfahren (Einkommen-, Körperschaft- und Umsatzsteuer) außerhalb einer Außenprüfung ist das Verlangen
  nur zulässig, wenn nach einem Ergänzungsauftrag Zweifel bleiben, die Behörde Bedenken hat, Ermittlungen einleitet und der
  Abgabepflichtige vorher gehört wurde (`abs3SchrankeFrei`, § 8 Abs 3 Satz 1).
* **Satz:** Ist der Abgabepflichtige nicht Inhaber des Kontos, darf das schriftliche Verlangen erst nach der Stellungnahme des
  Inhabers gestellt werden (`abs4Wert`, § 8 Abs 4 Satz 1: „erst dann gestellt werden, wenn der Inhaber des Kontos vorher Gelegenheit zur Stellungnahme hatte“).
* **Satz:** Ein Verlangen braucht die Bewilligung des Bundesfinanzgerichts und die Unterlagen nach § 9 Abs 2 (`vorlageReicht`).
  Fehlt eine Unterlage, ist die Vorlage nicht vollständig.
* **Satz:** Hat das Bundesfinanzgericht eine Konteneinschau zu Unrecht bewilligt, gilt ein Verwertungsverbot für die dabei
  gewonnenen Beweise im selben Verfahren (`verwertungsverbot`, § 9 Abs 5).

## Befunde

* **Befund:** Die Schranke des § 8 Abs 3 ist eine Ausnahme vom Verbot im Veranlagungsverfahren. Ohne die Ausnahme ist die Auskunft
  dort `nein`, nicht `offen`; das gilt nur ab dem 23. 1. 2021 und nicht für Außenprüfungen.
* **Befund:** § 9 Abs 3 nennt „tunlichst binnen 3 Tagen“ für die Entscheidung des Bundesfinanzgerichts. Das ist eine Sollvorschrift
  ohne Rechtsfolge; das Modell rechnet daraus keine Frist.
* **Befund:** Das Verwertungsverbot nach § 9 Abs 5 greift nur, wenn das Bundesfinanzgericht im Rekurs entschieden hat, dass die
  Einschau zu Unrecht bewilligt war. Ist der Rekurs anhängig, bleibt es `offen`.

## Rechtsprechung

Abfragen am 30. 12. 2026 nach Norm, Gerichte Vwgh, Vfgh, Lvwg und Justiz: § 8 (Vwgh 8 Treffer, sonst 0), § 9 (Vwgh 11 Treffer, sonst 0).
Zu § 8 Abs 3 (Veranlagung) gibt es keinen Rechtssatz.

* **VwGH Ro 2022/13/0031** (ECLI:AT:VWGH:2022:RO2022130031.J07, 15. 12. 2022): Die Voraussetzungen werden »auf Basis aller dieser vorzulegenden Unterlagen« geprüft,
  nicht nur auf dem Auskunftsverlangen (Z 2). Das stützt `vorlageReicht`: eine fehlende Unterlage verhindert die Bewilligung.
* **VwGH Ro 2022/13/0031** (J08, J04): Auskunftsverlangen nach § 143 BAO sind verfahrensleitende Verfügungen; die Entscheidung des Senats über einen Rekurs
  nach § 9 Abs 4 ist durch die »Sache« eingeschränkt, nämlich »auf Basis - ausschließlich - der von der Abgabenbehörde vorzulegenden Unterlagen«.
  Das Modell nennt das nicht; es verlangt nur die Vorlage.
* **VwGH Ra 2023/13/0036** (ECLI:AT:VWGH:2023:RA2023130036.L03, 28. 6. 2023): Dass das Gericht nur »zur Gänze« bewilligen oder verweigern darf,
  »ergibt sich aus dem Wortlaut des Gesetzes nicht«. Das Modell fragt nur nach dem ganzen Verlangen; eine Teilbewilligung bleibt außerhalb.

## Nicht modelliert

* § 8 Abs 1a (Amt für Betrugsbekämpfung, Verfahren zu Scheinunternehmen nach § 8 SBBG): eigene Voraussetzungen; hier nicht geprüft.
* § 8 Abs 2 (Schriftform, Unterfertigung durch den Leiter, Dokumentation): die Unterfertigung geht als Tatsache in die Vorlage
  nach § 9 Abs 2 Z 2 ein; die Zuständigkeit der Unterfertiger (Bereichsleiter, Fachbereichsleiter) ist nicht geprüft.
* § 8 Abs 3 Satz 2 und 3 (Würdigung aktenkundig; § 8 Abs 1 sinngemäß): Dokumentation ohne eigene Rechtsfolge; § 8 Abs 1 gilt in `abs3SchrankeFrei`
  über `auskunftZulaessig` ohnehin.
* § 9 Abs 1, 3 und 4 (Einzelrichter, Entscheidungsfrist „tunlichst“, Rekurs an einen Senat): Zuständigkeit und Sollvorschrift.
* Teilbewilligung eines Verlangens (VwGH Ra 2023/13/0036, L03): offen, siehe Rechtsprechung.
* § 8 Abs 4 Satz 2 (Stellungnahme und Würdigung aktenkundig) und die Mitteilung an das Kreditinstitut (VwGH Ra 2023/13/0036, L05: nur der Spruch): Dokumentation und Mitteilung, nicht modelliert.
* § 10 und § 11 (Rechtsschutzbeauftragter): Pflichten gegenüber einer Stelle, nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 und 9 KontRegG (Konteneinschau) | `auskunftZulaessig`, `vorlageReicht`, `verwertungsverbot`

set_option autoImplicit false

namespace AustrianLawLean.KontRegG.Konteneinschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KontRegG.Kontenregister (Verfahren fassung2021 abFassung)

/-- Fassung seit 24. 12. 2025 (BGBl. I Nr. 96/2025): § 8 Abs 4. -/
def fassung2025 : Datum := ⟨2025, 12, 24⟩

/-- Fassung seit 2. 7. 2026 (BGBl. I Nr. 46/2026): § 9 Abs 2 und 5. -/
def fassung2026 : Datum := ⟨2026, 7, 2⟩

/-- Die Tatsachen und Wertungen für § 8 Abs 1 Z 1 bis 3. Tatsachen sind `Bool` ohne Voreinstellung, Wertungen `Wertung`
ohne Voreinstellung; jede Angabe muss aus den Akten oder einer ausgewiesenen Annahme kommen. -/
structure Auskunft where
  /-- In einem Ermittlungsverfahren nach § 165 BAO (Tatsache). -/
  imErmittlungsverfahren : Bool
  /-- Begründete Zweifel an der Richtigkeit der Angaben des Abgabepflichtigen (Z 1, Wertung). -/
  zweifel : Wertung
  /-- Der Abgabepflichtige hat trotz Aufforderung keine Angaben gemacht (Z 1, Tatsache). -/
  keineAngabenTrotzAufforderung : Bool
  /-- Grund zur Annahme, dass er Angaben machen müsste (Z 1, Wertung). -/
  annahme : Wertung
  /-- Die Auskunft ist geeignet, die Zweifel aufzuklären (Z 2, Wertung). -/
  geeignet : Wertung
  /-- Der Eingriff steht nicht außer Verhältnis zum Zweck (Z 3, Wertung). -/
  verhaeltnismaessig : Wertung
  /-- Der Abgabepflichtige ist nicht Inhaber des Kontos, sondern vertretungsbefugt, Treugeber oder wirtschaftlicher Eigentümer (§ 8 Abs 4). -/
  nichtInhaber : Bool
  /-- Der Inhaber hatte vorher Gelegenheit zur Stellungnahme (§ 8 Abs 4). -/
  inhaberGehoert : Bool

/-- Die Angaben für § 8 Abs 3 Satz 1: Ausnahme im Veranlagungsverfahren außerhalb einer Außenprüfung. -/
structure Abs3Angaben where
  /-- Lesart: nach einem Ergänzungsauftrag nach § 161 Abs 1 BAO sind die Zweifel nicht ausgeräumt (Tatsache). -/
  ergaenzungsErfolglos : Bool
  /-- Die Abgabenbehörde hat Bedenken gegen die Richtigkeit der Abgabenerklärung (Tatsache). -/
  bedenken : Bool
  /-- Ermittlungen gemäß § 161 Abs 2 BAO sind eingeleitet (Tatsache). -/
  ermittlung : Bool
  /-- Der Abgabepflichtige hatte vorher Gelegenheit zur Stellungnahme (Tatsache). -/
  stellungnahme : Bool

/-- § 8 Abs 1 Z 1: „begründete Zweifel“ oder (bei fehlender Angabe) der Grund zur Annahme. -/
def z1 (a : Auskunft) : Wertung :=
  Wertung.oder a.zweifel (if a.keineAngabenTrotzAufforderung then a.annahme else .nein)

/-- § 8 Abs 1: „wenn … 1., 2. und 3.“, im Ermittlungsverfahren nach § 165 BAO. Ohne Ermittlungsverfahren `nein`. -/
def abs1 (a : Auskunft) : Wertung :=
  if a.imErmittlungsverfahren then
    Wertung.und (z1 a) (Wertung.und a.geeignet a.verhaeltnismaessig)
  else .nein

/-- § 8 Abs 3 Satz 1: im Veranlagungsverfahren außerhalb einer Außenprüfung nur mit Ausnahme.
Lesart: für Außenprüfungen und andere Verfahren steht die Schranke nicht entgegen. -/
def abs3SchrankeFrei (v : Verfahren) (b : Abs3Angaben) : Bool :=
  match v with
  | .veranlagung => b.ergaenzungsErfolglos && b.bedenken && b.ermittlung && b.stellungnahme
  | _ => true

/-- § 8 Abs 4 Satz 1: „erst dann gestellt werden, wenn der Inhaber des Kontos vorher Gelegenheit zur Stellungnahme hatte“.
Ist der Abgabepflichtige nicht Inhaber, ist das Verlangen ohne Stellungnahme des Inhabers `nein`; vor dem 24. 12. 2025 `offen`. -/
def abs4Wert (stichtag : Datum) (a : Auskunft) : Wertung :=
  if a.nichtInhaber then
    abFassung fassung2025 stichtag (if a.inhaberGehoert then .ja else .nein)
  else .ja

/-- Ist ein Auskunftsverlangen nach § 8 zulässig? Nicht geprüft: die Bewilligung durch das Bundesfinanzgericht (§ 9) und die Form nach § 8 Abs 2 (dafür `vorlageReicht`). Die Schranke des Abs 3 (Veranlagung) und Abs 1 und Abs 4
stehen nebeneinander; Abs 1 gilt nach Abs 3 Satz 3 „sinngemäß“. Vor dem 23. 1. 2021 `offen`. -/
def auskunftZulaessig (stichtag : Datum) (v : Verfahren) (a : Auskunft) (b : Abs3Angaben) : Wertung :=
  if abs3SchrankeFrei v b then
    Wertung.und (abFassung fassung2021 stichtag (abs1 a)) (abs4Wert stichtag a)
  else
    abFassung fassung2021 stichtag .nein

/-- Die Unterlagen nach § 9 Abs 2 Z 1 bis 3 und die Unterfertigung nach § 8 Abs 2. Alle Angaben sind Tatsachen. -/
structure Unterlagen where
  /-- Nachweis der Wahrung des Parteiengehörs (§ 9 Abs 2 Z 1; Niederschrift, oder Schriftverkehr, wenn die Anhörung aus Gründen auf Seiten des Abgabepflichtigen nicht zustande kam). Der Nachweis gilt für jedes Verlangen nach § 8 Abs 1 Z 1 oder Abs 1a. -/
  anhoerungNachgewiesen : Bool
  /-- Das Verlangen ist schriftlich und von dem nach § 8 Abs 2 zuständigen Leiter, Bereichsleiter, Fachbereichsleiter oder Leiter des Amtes für Betrugsbekämpfung unterfertigt (§ 9 Abs 2 Z 2). -/
  unterfertigt : Bool
  /-- Die Begründung liegt bei (§ 9 Abs 2 Z 3). -/
  begruendet : Bool
  /-- Der Abgabepflichtige ist nicht Inhaber des Kontos, sondern vertretungsbefugt, Treugeber oder wirtschaftlicher Eigentümer (§ 8 Abs 4). -/
  nichtInhaber : Bool
  /-- Die Würdigung der Stellungnahme des Inhabers liegt vor; nur im Fall des § 8 Abs 4 gefordert (§ 9 Abs 2 Z 1). -/
  wuerdigungStellungnahme : Bool

/-- § 9 Abs 2: die Unterlagen Z 1 bis 3 sind vorzulegen; in den Fällen des § 8 Abs 4 auch die Würdigung der Stellungnahme. -/
def vorlageVollstaendig (u : Unterlagen) : Bool :=
  u.anhoerungNachgewiesen && u.unterfertigt && u.begruendet && (!u.nichtInhaber || u.wuerdigungStellungnahme)

/-- Kann das Bewilligungsverfahren mit dieser Vorlage beginnen? Die Bewilligung selbst entscheidet das Bundesfinanzgericht.
`nein`, wenn eine Unterlage fehlt; vor dem 2. 7. 2026 `offen`. -/
def vorlageReicht (stichtag : Datum) (u : Unterlagen) : Wertung :=
  abFassung fassung2026 stichtag (if vorlageVollstaendig u then .ja else .nein)

/-- Ausgang des Rekurses nach § 9 Abs 4 gegen die Bewilligung. -/
inductive Rekurs where
  /-- Es ist kein Rekurs erhoben: dann greift § 9 Abs 5 nicht. -/
  | keinRekurs
  /-- Der Rekurs ist noch nicht entschieden. -/
  | anhaengig
  /-- Das Bundesfinanzgericht hat die Bewilligung bestätigt. -/
  | bestaetigt
  /-- Das Bundesfinanzgericht hat die Konteneinschau zu Unrecht bewilligt (§ 9 Abs 5). -/
  | zuUnrecht
  deriving DecidableEq, Repr

/-- Verwertungsverbot nach § 9 Abs 5: `ja` = Beweise aus dieser Einschau dürfen im Verfahren nicht verwertet werden;
`nein` = § 9 Abs 5 gibt kein Verbot (andere Gründe sind nicht geprüft); `offen` bei anhängigem Rekurs oder vor dem 2. 7. 2026. -/
def verwertungsverbot (stichtag : Datum) (r : Rekurs) : Wertung :=
  abFassung fassung2026 stichtag
    (match r with
      | .zuUnrecht => .ja
      | .bestaetigt => .nein
      | .keinRekurs => .nein
      | .anhaengig => .offen)

/-! ## Sätze -/

/-- Im Veranlagungsverfahren steht die Schranke des § 8 Abs 3 nur dann nicht entgegen, wenn alle vier Angaben vorliegen. -/
theorem abs3_veranlagung_vier_noetig (b : Abs3Angaben) (h : abs3SchrankeFrei .veranlagung b = true) :
    b.ergaenzungsErfolglos = true ∧ b.bedenken = true ∧ b.ermittlung = true ∧ b.stellungnahme = true := by
  simp only [abs3SchrankeFrei, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

/-- Ohne Ermittlungsverfahren nach § 165 BAO ist die Auskunft nicht zulässig, egal welche Wertungen gelten. -/
theorem abs1_ohne_ermittlung (a : Auskunft) (h : a.imErmittlungsverfahren = false) :
    abs1 a = .nein := by
  simp [abs1, h]

/-- Ein Verwertungsverbot nach § 9 Abs 5 gibt es nur bei einer Bewilligung zu Unrecht. -/
theorem verwertung_nur_zu_unrecht (t : Datum) (h : t.lt fassung2026 = false) :
    verwertungsverbot t .bestaetigt = .nein ∧ verwertungsverbot t .zuUnrecht = .ja := by
  unfold verwertungsverbot abFassung
  simp [h]

/-- Beispiel: Veranlagung ohne Ausnahme ist nicht zulässig; mit allen vier Angaben ist sie es (bei sicherer Abs 1 Lage). -/
example :
    auskunftZulaessig ⟨2026, 12, 30⟩ .veranlagung
        ⟨true, .ja, false, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false⟩ = .nein ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .veranlagung
        ⟨true, .ja, false, .ja, .ja, .ja, false, false⟩
        ⟨true, true, true, true⟩ = .ja ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false⟩ = .ja := by
  decide

/-- Beispiel: Vor dem 23. 1. 2021 ist das Verlangen `offen`, auch wenn alles stimmt. -/
example :
    auskunftZulaessig ⟨2021, 1, 22⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false⟩ = .offen := by
  decide

/-- Beispiel: Fehlt der Anhörungsnachweis, ist die Vorlage unvollständig; bei einem Nicht-Inhaber fehlt ohne Würdigung der Stellungnahme ebenfalls. -/
example :
    vorlageReicht ⟨2026, 12, 30⟩ ⟨false, true, true, false, false⟩ = .nein ∧
    vorlageReicht ⟨2026, 12, 30⟩ ⟨true, true, true, true, false⟩ = .nein ∧
    vorlageReicht ⟨2026, 12, 30⟩ ⟨true, true, true, true, true⟩ = .ja := by
  decide

end AustrianLawLean.KontRegG.Konteneinschau
