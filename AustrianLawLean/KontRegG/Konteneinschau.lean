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
**ob die Unterlagen für die Bewilligung vollständig vorliegen** (§ 9 Abs 2) und **ob ein Verwertungsverbot
nach § 9 Abs 5 besteht**.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

* § 8 Abs 1 und § 8 Abs 3 Satz 1 in der Fassung seit 23. 1. 2021 (BGBl. I Nr. 25/2021, § 15 Abs 6). Davor `offen`.
* § 8 Abs 4 (Nicht-Inhaber, Stellungnahme) in der Fassung seit 24. 12. 2025 (BGBl. I Nr. 96/2025, § 15 Abs 10). Davor ist der Fall
  mit einem Nicht-Inhaber `offen`; ohne Nicht-Inhaber greift Abs 4 nicht.
* § 9 Abs 2 und Abs 5 in der Fassung seit 2. 7. 2026 (BGBl. I Nr. 46/2026, § 15 Abs 11). Davor `offen`.

## Sätze und Beispiele

* **Satz:** Ist die Auskunft im Veranlagungsverfahren zulässig (`ja`), dann liegen Ergänzungsauftrag, verbliebene Zweifel, Bedenken,
  Ermittlungen und Stellungnahme vor und § 8 Abs 1 ist erfüllt (`veranlagung_ja_braucht_alles`, § 8 Abs 1 und 3).
* **Satz:** Ist der Abgabepflichtige nicht Inhaber des Kontos, ist die Auskunft ohne vorherige Gelegenheit des Inhabers zur Stellungnahme
  nie `ja` (`nichtInhaber_ohne_gehoer`, § 8 Abs 4 Satz 1: „erst dann gestellt werden, wenn der Inhaber des Kontos vorher Gelegenheit zur Stellungnahme hatte“).
* **Satz:** Ohne Ermittlungsverfahren ist § 8 Abs 1 nicht erfüllt (`abs1_ohne_ermittlung`; entfaltet die Definition).
* **Satz:** Ab dem 2. 7. 2026 gibt § 9 Abs 5 ohne überschießende Auskunft genau dann ein Verwertungsverbot, wenn das Bundesfinanzgericht
  zu Unrecht bewilligt sieht (`verwertung_ja_gdw`).
* **Rechtsprechungssatz:** Eine Auskunft, die über die eingeschränkte Bewilligung hinausgeht, unterliegt dem Verwertungsverbot, auch wenn
  kein Rekurs entschieden ist (`ueberschiessend_verboten`, VwGH Ra 2023/13/0036, ECLI:AT:VWGH:2023:RA2023130036.L05).

## Lesarten

* **§ 8 Abs 3, Ergänzungsauftrag.** Der Wortlaut sagt „nach Ausräumung von Zweifeln durch einen Ergänzungsauftrag“. Ob die Zweifel nach
  dem Ergänzungsauftrag verbleiben müssen oder ob er nur ergangen sein muss, sagt er nicht klar: Ist er ergangen und sind die Zweifel
  ausgeräumt, bleibt die Antwort `offen` (`ergaenzung_ohne_zweifel_offen`); ohne Ergänzungsauftrag `nein`.
* **§ 8 Abs 1, § 165 BAO.** Das Gesetz verlangt das Ermittlungsverfahren nach Maßgabe des § 165 BAO; danach sollen andere Personen erst befragt werden,
  wenn die Verhandlungen mit dem Abgabepflichtigen nicht zum Ziel führen oder keinen Erfolg versprechen. § 165 BAO ist eine Sollvorschrift;
  welche Folge ein Verstoß hat, sagt § 8 nicht. Ist diese Nachrangigkeit nicht gewahrt oder offen, ist das Ergebnis deshalb höchstens `offen`.

## Befunde

* **Befund:** Im Veranlagungsverfahren (außerhalb einer Außenprüfung) ist die Bankauskunft ohne Ergänzungsauftrag, Bedenken,
  Ermittlungen nach § 161 Abs 2 BAO oder vorherige Stellungnahme `nein`, ab dem 23. 1. 2021.
* **Befund:** § 9 Abs 3 nennt „tunlichst binnen 3 Tagen“ für die Entscheidung des Bundesfinanzgerichts. Das ist eine Sollvorschrift
  ohne Rechtsfolge; das Modell rechnet daraus keine Frist.
* **Befund:** § 9 Abs 5 ordnet ein Verwertungsverbot nur an, wenn das Bundesfinanzgericht die Bewilligung für unrechtmäßig hält. Für den
  fehlenden, anhängigen oder erfolglosen Rekurs und für eine Einschau ganz ohne Bewilligung sagt er nichts; dort ist die Antwort `offen`,
  soweit keine überschießende Auskunft vorliegt (`ohne_entscheidung_offen`).

## Rechtsprechung

Abfragen am 30. 12. 2026 nach Norm, Gerichte Vwgh, Vfgh, Lvwg und Justiz: § 8 (Vwgh 8 Treffer, sonst 0), § 9 (Vwgh 11 Treffer, sonst 0).
Zu § 8 Abs 3 (Veranlagung) gibt es keinen Rechtssatz.

* **VwGH Ro 2022/13/0031** (ECLI:AT:VWGH:2022:RO2022130031.J07, 15. 12. 2022): Die Voraussetzungen werden »auf Basis aller dieser vorzulegenden Unterlagen« geprüft,
  nicht nur auf dem Auskunftsverlangen. Das Modell prüft nur, ob die Unterlagen vorliegen (`vorlageVollstaendigAb`).
* **VwGH Ro 2022/13/0031** (J08, J04): Auskunftsverlangen nach § 143 BAO sind verfahrensleitende Verfügungen; die Entscheidung des Senats über einen Rekurs
  nach § 9 Abs 4 ist durch die »Sache« eingeschränkt, nämlich »auf Basis - ausschließlich - der von der Abgabenbehörde vorzulegenden Unterlagen«.
  Das Modell nennt das nicht.
* **VwGH Ra 2023/13/0036** (ECLI:AT:VWGH:2023:RA2023130036.L03, 28. 6. 2023): Dass das Gericht nur »zur Gänze« bewilligen oder verweigern darf,
  »ergibt sich aus dem Wortlaut des Gesetzes nicht«. Eine Teilbewilligung (weniger als beantragt) ist also möglich; das Modell rechnet sie nicht.
* **VwGH Ra 2023/13/0036** (ECLI:AT:VWGH:2023:RA2023130036.L05): Bei einer überschießenden Auskunft »unterliegt diese überschießende Auskunft im Abgabenverfahren einem Verwertungsverbot« (`ueberschiessend_verboten`). Der Rechtssatz erging zur Fassung vor dem 2. 7. 2026; das Modell wendet ihn ab diesem Tag an.

## Nicht modelliert

* § 8 Abs 1a (Amt für Betrugsbekämpfung, Verfahren zu Scheinunternehmen nach § 8 SBBG): eigene Voraussetzungen; hier nicht geprüft.
* § 8 Abs 2 (Schriftform, Unterfertigung, Dokumentation): die Unterfertigung geht als Tatsache in die Vorlage nach § 9 Abs 2 Z 2 ein;
  die Zuständigkeit der Unterfertiger ist nicht geprüft.
* § 8 Abs 3 Satz 2 (Würdigung aktenkundig): Dokumentation ohne eigene Rechtsfolge.
* § 8 Abs 4 Satz 2 (Stellungnahme und Würdigung aktenkundig) und die Mitteilung an das Kreditinstitut (VwGH Ra 2023/13/0036, L05).
* § 9 Abs 1, 3 und 4 (Einzelrichter, Entscheidungsfrist „tunlichst“, Rekurs an einen Senat), die Bewilligung selbst und die Teilbewilligung.
* § 10 und § 11 (Rechtsschutzbeauftragter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 und 9 KontRegG (Konteneinschau) | `veranlagung_ja_braucht_alles`, `nichtInhaber_ohne_gehoer`, `ueberschiessend_verboten`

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
  /-- Die Auskunft wird in einem Ermittlungsverfahren verlangt (Tatsache). -/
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
  /-- Die Nachrangigkeit nach § 165 BAO ist gewahrt: die Verhandlungen mit dem Abgabepflichtigen führen nicht zum Ziel oder versprechen keinen Erfolg (Wertung). -/
  nachrangigkeit : Wertung
  /-- Der Abgabepflichtige ist nicht Inhaber des Kontos, sondern vertretungsbefugt, Treugeber oder wirtschaftlicher Eigentümer (§ 8 Abs 4). -/
  nichtInhaber : Bool
  /-- Der Inhaber hatte vorher Gelegenheit zur Stellungnahme (§ 8 Abs 4). -/
  inhaberGehoert : Bool

/-- Die Angaben für § 8 Abs 3 Satz 1: Ausnahme im Veranlagungsverfahren außerhalb einer Außenprüfung. -/
structure Abs3Angaben where
  /-- Ein Ergänzungsauftrag nach § 161 Abs 1 BAO ist ergangen (Tatsache). -/
  ergaenzungsauftrag : Bool
  /-- Die Zweifel sind danach nicht ausgeräumt (Tatsache). -/
  zweifelVerblieben : Bool
  /-- Die Abgabenbehörde hat Bedenken gegen die Richtigkeit der Abgabenerklärung (Tatsache). -/
  bedenken : Bool
  /-- Ermittlungen gemäß § 161 Abs 2 BAO sind eingeleitet (Tatsache). -/
  ermittlung : Bool
  /-- Der Abgabepflichtige hatte vorher Gelegenheit zur Stellungnahme (Tatsache). -/
  stellungnahme : Bool

/-- § 8 Abs 1 Z 1: „begründete Zweifel“ oder (bei fehlender Angabe) der Grund zur Annahme. @key 20009248/p8/abs1/z1 -/
def z1 (a : Auskunft) : Wertung :=
  Wertung.oder a.zweifel (if a.keineAngabenTrotzAufforderung then a.annahme else .nein)

/-- § 8 Abs 1: „wenn … 1., 2. und 3.“, im Ermittlungsverfahren. Ohne Ermittlungsverfahren `nein`. Ist die Nachrangigkeit nach § 165 BAO
nicht gewahrt oder offen, ist das Ergebnis höchstens `offen` (Lesart, siehe Kopf).

@key 20009248/p8/abs1/satz1
@key 20009248/p8/abs1/z2
@key 20009248/p8/abs1/z3 -/
def abs1 (a : Auskunft) : Wertung :=
  if a.imErmittlungsverfahren then
    Wertung.und (Wertung.und (z1 a) (Wertung.und a.geeignet a.verhaeltnismaessig)) (Wertung.oder a.nachrangigkeit .offen)
  else .nein

/-- § 8 Abs 3 Satz 1: im Veranlagungsverfahren außerhalb einer Außenprüfung nur mit Ausnahme. Ohne Ergänzungsauftrag, Bedenken,
Ermittlungen oder Stellungnahme `nein`; sind nach dem Ergänzungsauftrag die Zweifel ausgeräumt, `offen` (Lesart, siehe Kopf).
Für Außenprüfungen und andere Verfahren steht die Schranke nicht entgegen (Lesart). @key 20009248/p8/abs3/satz1 -/
def abs3Schranke (v : Verfahren) (b : Abs3Angaben) : Wertung :=
  match v with
  | .veranlagung =>
    if b.ergaenzungsauftrag && b.bedenken && b.ermittlung && b.stellungnahme then
      (if b.zweifelVerblieben then .ja else .offen)
    else .nein
  | _ => .ja

/-- § 8 Abs 4 Satz 1: „erst dann gestellt werden, wenn der Inhaber des Kontos vorher Gelegenheit zur Stellungnahme hatte“.
Ist der Abgabepflichtige nicht Inhaber, ist das Verlangen ohne Stellungnahme des Inhabers `nein`; vor dem 24. 12. 2025 `offen`.
@key 20009248/p8/abs4/satz1 -/
def abs4Wert (stichtag : Datum) (a : Auskunft) : Wertung :=
  if a.nichtInhaber then
    abFassung fassung2025 stichtag (if a.inhaberGehoert then .ja else .nein)
  else .ja

/-- Ist ein Auskunftsverlangen nach § 8 Abs 1 zulässig? Nicht geprüft: § 8 Abs 1a, die Bewilligung durch das Bundesfinanzgericht (§ 9)
und die Form nach § 8 Abs 2. Schranke des Abs 3 und Abs 1 stehen nebeneinander (Abs 3 Satz 3: Abs 1 gilt „sinngemäß“), dazu Abs 4.
Vor dem 23. 1. 2021 `offen`. @key 20009248/p8/abs3/satz3 @key 20009248/p8/abs4/satz3 -/
def auskunftZulaessig (stichtag : Datum) (v : Verfahren) (a : Auskunft) (b : Abs3Angaben) : Wertung :=
  Wertung.und (abFassung fassung2021 stichtag (Wertung.und (abs3Schranke v b) (abs1 a))) (abs4Wert stichtag a)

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

/-- § 9 Abs 2: die Unterlagen Z 1 bis 3 sind vorzulegen; in den Fällen des § 8 Abs 4 auch die Würdigung der Stellungnahme.

@key 20009248/p9/abs2/satz2
@key 20009248/p9/abs2/z1
@key 20009248/p9/abs2/z2
@key 20009248/p9/abs2/z3 -/
def vorlageVollstaendig (u : Unterlagen) : Bool :=
  u.anhoerungNachgewiesen && u.unterfertigt && u.begruendet && (!u.nichtInhaber || u.wuerdigungStellungnahme)

/-- Liegen die Unterlagen nach § 9 Abs 2 vollständig vor? Die Bewilligung selbst entscheidet das Bundesfinanzgericht.
`nein`, wenn eine Unterlage fehlt; vor dem 2. 7. 2026 `offen`. -/
def vorlageVollstaendigAb (stichtag : Datum) (u : Unterlagen) : Wertung :=
  abFassung fassung2026 stichtag (if vorlageVollstaendig u then .ja else .nein)

/-- Ausgang des Rekurses nach § 9 Abs 4 gegen die Bewilligung. -/
inductive Rekurs where
  /-- Es ist kein Rekurs erhoben: dann greift § 9 Abs 5 nicht. -/
  | keinRekurs
  /-- Die Konteneinschau geschah ganz ohne Bewilligung: § 9 Abs 5 spricht nur von einer zu Unrecht bewilligten. -/
  | ohneBewilligung
  /-- Der Rekurs ist noch nicht entschieden. -/
  | anhaengig
  /-- Das Bundesfinanzgericht hat die Bewilligung bestätigt. -/
  | bestaetigt
  /-- Das Bundesfinanzgericht hat die Konteneinschau zu Unrecht bewilligt (§ 9 Abs 5). -/
  | zuUnrecht
  deriving DecidableEq, Repr

/-- Verwertungsverbot nach § 9 Abs 5: `ja` = Beweise aus der Einschau dürfen im Verfahren nicht verwertet werden. `ueberschiessend`: die
Auskunft ging über die Bewilligung hinaus (dann nach VwGH Ra 2023/13/0036, L05, `ja` für den überschießenden Teil). `ja` sonst nur, wenn
das Bundesfinanzgericht zu Unrecht bewilligt sieht. In allen anderen Fällen schweigt § 9 Abs 5, deshalb `offen`, nie `nein`; ohne
Bewilligung gibt es nichts, über das eine Auskunft hinausgehen könnte. Vor dem 2. 7. 2026 `offen`.

@key 20009248/p9/abs5 -/
def verwertungsverbot (stichtag : Datum) (r : Rekurs) (ueberschiessend : Bool) : Wertung :=
  abFassung fassung2026 stichtag
    (match r with
      | .ohneBewilligung => .offen
      | .zuUnrecht => .ja
      | .bestaetigt | .keinRekurs | .anhaengig => if ueberschiessend then .ja else .offen)

/-! ## Sätze -/

/-- Wer im Veranlagungsverfahren `ja` erhält, hat Ergänzungsauftrag, verbliebene Zweifel, Bedenken, Ermittlungen, Stellungnahme und
die Voraussetzungen des § 8 Abs 1. -/
theorem veranlagung_ja_braucht_alles (t : Datum) (a : Auskunft) (b : Abs3Angaben)
    (h : auskunftZulaessig t .veranlagung a b = .ja) :
    b.ergaenzungsauftrag = true ∧ b.zweifelVerblieben = true ∧ b.bedenken = true ∧ b.ermittlung = true ∧
    b.stellungnahme = true ∧ abs1 a = .ja := by
  obtain ⟨e, z, bd, er, st⟩ := b
  unfold auskunftZulaessig abFassung abs3Schranke at h
  generalize abs4Wert t a = w at h
  generalize abs1 a = x at h ⊢
  cases e <;> cases z <;> cases bd <;> cases er <;> cases st <;> cases x <;> cases w <;>
    cases hlt : t.lt fassung2021 <;> simp [hlt, Wertung.und] at h ⊢

/-- § 8 Abs 4: ohne Stellungnahme des Inhabers ist die Auskunft bei einem Nicht-Inhaber nie `ja`. -/
theorem nichtInhaber_ohne_gehoer (t : Datum) (v : Verfahren) (a : Auskunft) (b : Abs3Angaben)
    (hn : a.nichtInhaber = true) (hg : a.inhaberGehoert = false) :
    auskunftZulaessig t v a b ≠ .ja := by
  unfold auskunftZulaessig
  generalize abFassung fassung2021 t (Wertung.und (abs3Schranke v b) (abs1 a)) = x
  unfold abs4Wert abFassung
  simp only [hn, hg]
  cases x <;> cases hlt : t.lt fassung2025 <;> simp [Wertung.und]

/-- Ohne Ermittlungsverfahren ist § 8 Abs 1 nicht erfüllt, egal welche Wertungen gelten (entfaltet die Definition). -/
theorem abs1_ohne_ermittlung (a : Auskunft) (h : a.imErmittlungsverfahren = false) :
    abs1 a = .nein := by
  simp [abs1, h]

/-- Lesart § 8 Abs 3: Ergänzungsauftrag ergangen, Zweifel ausgeräumt, alles andere erfüllt: `offen`; ohne Ergänzungsauftrag `nein`. -/
theorem ergaenzung_ohne_zweifel_offen :
    abs3Schranke .veranlagung ⟨true, false, true, true, true⟩ = .offen ∧
    abs3Schranke .veranlagung ⟨false, false, true, true, true⟩ = .nein ∧
    abs3Schranke .veranlagung ⟨true, true, true, true, true⟩ = .ja := by
  decide

/-- Ab dem 2. 7. 2026 und ohne überschießende Auskunft: Verbot genau dann, wenn die Bewilligung zu Unrecht war. -/
theorem verwertung_ja_gdw (t : Datum) (r : Rekurs) (h : t.lt fassung2026 = false) :
    verwertungsverbot t r false = .ja ↔ r = .zuUnrecht := by
  unfold verwertungsverbot abFassung
  cases r <;> simp [h]

/-- § 9 Abs 5 gibt nie ein `nein`: ohne Entscheidung des Bundesfinanzgerichts ist offen, ob verwertet werden darf. -/
theorem ohne_entscheidung_offen (t : Datum) (r : Rekurs) (u : Bool) : verwertungsverbot t r u ≠ .nein := by
  unfold verwertungsverbot abFassung
  cases r <;> cases u <;> cases t.lt fassung2026 <;> simp

/-- Rechtsprechungssatz (VwGH Ra 2023/13/0036, ECLI:AT:VWGH:2023:RA2023130036.L05): überschießende Auskunft ist verwertungsverboten,
auch ohne Rekurs und bei bestätigter Bewilligung; ohne jede Bewilligung ist sie nicht erfasst. -/
theorem ueberschiessend_verboten (t : Datum) (r : Rekurs) (h : t.lt fassung2026 = false) (hb : r ≠ .ohneBewilligung) :
    verwertungsverbot t r true = .ja := by
  unfold verwertungsverbot abFassung
  cases r <;> simp_all

/-- Beispiel: Veranlagung ohne Ausnahme ist nicht zulässig; mit allen Angaben ist sie es. -/
example :
    auskunftZulaessig ⟨2026, 12, 30⟩ .veranlagung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false, false⟩ = .nein ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .veranlagung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, false, false⟩
        ⟨true, true, true, true, true⟩ = .ja ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, false, false⟩
        ⟨false, false, false, false, false⟩ = .ja := by
  decide

/-- Beispiel: Vor dem 23. 1. 2021, bei offener Nachrangigkeit oder offener Eignung bleibt es `offen`; § 8 Abs 4 mit und ohne Gehör. -/
example :
    auskunftZulaessig ⟨2021, 1, 22⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, false, false⟩ ⟨false, false, false, false, false⟩ = .offen ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, .nein, false, false⟩ ⟨false, false, false, false, false⟩ = .offen ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .offen, .ja, .ja, false, false⟩ ⟨false, false, false, false, false⟩ = .offen ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, true, false⟩ ⟨false, false, false, false, false⟩ = .nein ∧
    auskunftZulaessig ⟨2026, 12, 30⟩ .aussenpruefung
        ⟨true, .ja, false, .ja, .ja, .ja, .ja, true, true⟩ ⟨false, false, false, false, false⟩ = .ja := by
  decide

/-- Beispiel: Fehlt der Anhörungsnachweis oder bei einem Nicht-Inhaber die Würdigung, ist die Vorlage unvollständig. -/
example :
    vorlageVollstaendigAb ⟨2026, 12, 30⟩ ⟨false, true, true, false, false⟩ = .nein ∧
    vorlageVollstaendigAb ⟨2026, 12, 30⟩ ⟨true, true, true, true, false⟩ = .nein ∧
    vorlageVollstaendigAb ⟨2026, 12, 30⟩ ⟨true, true, true, true, true⟩ = .ja ∧
    vorlageVollstaendigAb ⟨2026, 7, 1⟩ ⟨true, true, true, false, false⟩ = .offen := by
  decide

/-- Beispiel: Ausgänge des Rekurses. -/
example :
    verwertungsverbot ⟨2026, 12, 30⟩ .keinRekurs false = .offen ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .ohneBewilligung false = .offen ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .ohneBewilligung true = .offen ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .anhaengig false = .offen ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .bestaetigt false = .offen ∧
    verwertungsverbot ⟨2026, 12, 30⟩ .zuUnrecht false = .ja ∧
    verwertungsverbot ⟨2026, 7, 1⟩ .zuUnrecht true = .offen := by
  decide

/-!
Nicht modellierte Stellen mit Grund:

@nicht-modelliert 20009248/p8/abs1a: Verfahren gegen Scheinunternehmen nach § 8 SBBG mit eigenen Voraussetzungen; das SBBG ist nicht modelliert
@nicht-modelliert 20009248/p8/abs2/satz1: Schriftform und Unterfertigung gehen als Tatsache `unterfertigt` in die Vorlage nach § 9 Abs 2 Z 2 ein
@nicht-modelliert 20009248/p8/abs2/satz2: Aktendokumentation ohne eigene Rechtsfolge
@nicht-modelliert 20009248/p8/abs2/satz3-6: welche Leitungsperson unterfertigen darf; ob sie zuständig ist, ist Teil der Eingabe `unterfertigt`
@nicht-modelliert 20009248/p8/abs3/satz2: Würdigung ist aktenkundig zu machen, ohne eigene Rechtsfolge
@nicht-modelliert 20009248/p8/abs4/satz2: Aktenkundigkeit; die Würdigung wird bei der Vorlage (§ 9 Abs 2 Z 1) verlangt
@nicht-modelliert 20009248/p9/abs1: Zuständigkeit (Einzelrichter, Beschluss)
@nicht-modelliert 20009248/p9/abs2/satz1: die Bewilligung entscheidet das Bundesfinanzgericht; gerechnet werden nur die vorzulegenden Unterlagen
@nicht-modelliert 20009248/p9/abs3/satz1: Prüfung durch das Gericht, Entscheidung in der Sache
@nicht-modelliert 20009248/p9/abs3/satz2: „tunlichst binnen 3 Tagen“ ist eine Sollvorschrift ohne Rechtsfolge
@nicht-modelliert 20009248/p9/abs4: Rekurs an einen Senat und sinngemäße Anwendung des § 288 BAO; der Ausgang ist Eingabe `Rekurs`
-/

end AustrianLawLean.KontRegG.Konteneinschau
