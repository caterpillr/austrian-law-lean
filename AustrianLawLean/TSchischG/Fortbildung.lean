import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Schischulgesetz 1995: Fortbildungspflicht (§ 40)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 24. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183).
Dokumentnummer: § 40 `LTI40032341`.

* **§ 40 Abs 2 TSchischG:** „Die Schischulinhaber sind verpflichtet, alle drei Jahre an einer Fortbildungsveranstaltung für Schischulinhaber
  teilzunehmen.“ Die geprüften Lehrkräfte, „die eine Tätigkeit als Lehrkraft ausüben, sind verpflichtet, alle fünf Jahre an einer
  Fortbildungsveranstaltung teilzunehmen.“
* **§ 40 Abs 3 TSchischG:** wer „aus gesundheitlichen, beruflichen oder sonstigen triftigen Gründen an der Teilnahme an der betreffenden
  Fortbildungsveranstaltung verhindert“ ist, hat „an der nächsten Fortbildungsveranstaltung teilzunehmen.“
* **§ 40 Abs 4 TSchischG:** auf Antrag sind auswärtige Veranstaltungen „nach Maßgabe ihrer Gleichwertigkeit mit Fortbildungsveranstaltungen nach
  Abs. 1 mit schriftlichem Bescheid ganz oder teilweise anzuerkennen.“
* **§ 40 Abs 6 TSchischG:** die Anwärter, „die eine Tätigkeit als Lehrkraft ausüben, sind verpflichtet, alle fünf Jahre an einer schischulinternen
  Fortbildung teilzunehmen.“

## Geltungsbeginn

§ 40 gilt in der geltenden Fassung seit dem 2. Dezember 2011 (LGBl. Nr. 110/2011). `eingehaltenAm` gibt für frühere Beurteilungstage `offen`.
Übergangsbestimmungen zu § 40 stehen in § 58 nicht.

## Rechtsprechung

VwGH nach „SchischulG Tir 1995 §40“: 0 Treffer; LVwG Tirol: 1 Treffer (24. 12. 2026).

* **LVwG Tirol LVwG-2024/24/2763-1, 7. 7. 2025 (`ECLI:AT:LVWGTI:2025:LVwG.2024.24.2763.1`):** Ein Antrag, Fortbildungen eines
  Universitäts-Sportinstituts und einer Bundessportakademie anzuerkennen, blieb erfolglos: »Eine sachliche Gleichwertigkeit der Fortbildungen von
  genannten Institutionen (USI und BSA), die nicht einer gesetzlichen Regelung oder einem staatlichen Aufsichts- bzw. Weisungsrecht unterliegen,
  liegt nicht vor.« Am Anfang der Erwägungen steht dagegen, maßgeblich sei allein die fachlich-inhaltliche Gleichwertigkeit und nicht eine
  gesetzliche Grundlage. Zur Sache sagt es aber auch ausdrücklich, es teile die Auffassung der Behörde: »teilt das Landesverwaltungsgericht die Rechtsauffassung der Erstbehörde, dass es im vorliegenden Fall an der einer rechtlichen Grundlage mangelt« (so wörtlich).
  Das trägt die Lesart des Gerichts mehr als der Satz zum Maßstab. Daneben nennt es inhaltliche Mängel. Die ordentliche Revision wurde zugelassen. Das ist keine Entscheidung eines Höchstgerichts.

## Befunde

* **Wortlaut und Landesverwaltungsgericht** (`wortlaut_und_lvwg_verschieden`): Der Text nennt nur die Gleichwertigkeit; das Gericht verneinte sie
  für zwei Veranstalter ohne gesetzliche Regelung oder Aufsicht, nennt aber zugleich allein den Inhalt als Maßstab.
* **‚Alle drei Jahre‘ hat zwei Zählweisen** (`eingehalten`): Nach dem dritten Jahrestag, aber im dritten Kalenderjahr, ist das Ergebnis `offen`.

## Spannungen

### Gleichwertigkeit einer Fortbildung: Inhalt oder Stellung des Veranstalters
**Art:** Einschränkung

**Wortlaut:** § 40 Abs 4 „nach Maßgabe ihrer Gleichwertigkeit mit Fortbildungsveranstaltungen nach Abs. 1“ (`LTI40032341`)

**Rechtsprechung:** LVwG Tirol LVwG-2024/24/2763-1, 7. 7. 2025, ECLI:AT:LVWGTI:2025:LVwG.2024.24.2763.1: »Eine sachliche Gleichwertigkeit der
Fortbildungen von genannten Institutionen (USI und BSA), die nicht einer gesetzlichen Regelung oder einem staatlichen Aufsichts- bzw.
Weisungsrecht unterliegen, liegt nicht vor.« Das Gericht teilt zugleich die Auffassung der Behörde, dass es an einer rechtlichen Grundlage mangelt.

**Modell:** `Auswaertige.anzuerkennen` folgt dem Wortlaut, `Auswaertige.anzuerkennenNachLvwG` der Lesart des Gerichts (bei ungeregeltem Veranstalter höchstens `offen`);
`wortlaut_und_lvwg_verschieden` zeigt den Unterschied.

## Nicht modelliert

* Die Durchführung der Veranstaltungen nach Bedarf (Abs 1), die Teilnahmebestätigung im Ausweis als Vorgang (nur wer sie ausstellt:
  `bestaetigtVon`) und die Folgen einer versäumten Fortbildung (§ 40 ordnet keine an; § 57 Abs 1 nennt § 40 nicht).
* Die Inhalte der Fortbildung und die Gleichwertigkeit selbst (Wertung).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 40 Tiroler Schischulgesetz 1995, LVwG Tirol LVwG-2024/24/2763-1 | `wortlaut_und_lvwg_verschieden`
namespace AustrianLawLean.TSchischG.Fortbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Wer ist verpflichtet (§ 40 Abs 2 und 6) -/

/-- § 40 Abs 2 und 6: die Personengruppen. -/
inductive Gruppe where
  /-- Schischulinhaber (Abs 2 Satz 2). -/
  | inhaber
  /-- Landesschilehrer, Diplomschilehrer, Schiführer, Snowboardlehrer, Diplomsnowboardlehrer, Snowboardführer, Langlauflehrer und
      Diplomlanglauflehrer (Abs 2 Satz 3). -/
  | gepruefteLehrkraft
  /-- Schilehrer-, Snowboardlehrer- und Langlauflehreranwärter (Abs 6). -/
  | anwaerter
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 6: die Art der Veranstaltung, an der teilzunehmen ist. -/
inductive Veranstaltung where
  /-- Die Fortbildungsveranstaltung des Tiroler Schilehrerverbandes für Schischulinhaber (Abs 2 Satz 2). -/
  | verbandFuerInhaber
  /-- Eine Fortbildungsveranstaltung des Tiroler Schilehrerverbandes (Abs 2 Satz 3). -/
  | verband
  /-- Eine schischulinterne Fortbildung (Abs 6). -/
  | schischulintern
  deriving DecidableEq, Repr

/-- Die geschuldete Fortbildung: die Art und der Abstand in Jahren. -/
structure Pflicht where
  /-- Die Art der Veranstaltung. -/
  art : Veranstaltung
  /-- „alle drei Jahre“ bzw. „alle fünf Jahre“. -/
  jahre : Nat
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 6: die Pflicht einer Person. `none`, wenn § 40 keine Pflicht anordnet: die geprüften Lehrkräfte und Anwärter sind nur
    verpflichtet, wenn sie eine Tätigkeit als Lehrkraft ausüben; beim Schischulinhaber ist das Feld unerheblich. -/
def pflicht (g : Gruppe) (lehrkraftTaetig : Bool) : Option Pflicht :=
  match g with
  | .inhaber => some ⟨.verbandFuerInhaber, 3⟩
  | .gepruefteLehrkraft => if lehrkraftTaetig then some ⟨.verband, 5⟩ else none
  | .anwaerter => if lehrkraftTaetig then some ⟨.schischulintern, 5⟩ else none

/-- Der Schischulinhaber ist verpflichtet, auch ohne selbst als Lehrkraft tätig zu sein. -/
theorem inhaber_stets (t : Bool) : pflicht .inhaber t = some ⟨.verbandFuerInhaber, 3⟩ := rfl

/-- Ausgewiesen (entfaltet die Definition): Ohne Tätigkeit als Lehrkraft besteht außer beim Inhaber keine Pflicht. -/
theorem ohne_taetigkeit_keine_pflicht (g : Gruppe) (h : g ≠ .inhaber) : pflicht g false = none := by
  cases g <;> first | rfl | exact absurd rfl h

/-- § 40 Abs 2 Satz 1: zur Teilnahme an der Fortbildungsveranstaltung des Verbandes sind die Inhaber und die geprüften Lehrkräfte berechtigt,
    auch ohne Tätigkeit; die Anwärter nennt der Satz nicht (`none` = der Satz regelt es nicht). -/
def berechtigt : Gruppe → Option Bool
  | .inhaber | .gepruefteLehrkraft => some true
  | .anwaerter => none

example : pflicht .gepruefteLehrkraft true = some ⟨.verband, 5⟩ := by decide
example : pflicht .anwaerter false = none := ohne_taetigkeit_keine_pflicht _ (by decide)
example : pflicht .inhaber false = some ⟨.verbandFuerInhaber, 3⟩ := inhaber_stets false
example : berechtigt .anwaerter = none := by decide

/-! ## Der Abstand (§ 40 Abs 2 und 6) -/

/-- ‚Alle `n` Jahre‘: ist die Pflicht am Tag `stichtag` erfüllt, wenn zuletzt am Tag `letzte` teilgenommen wurde? Bis zum `n`-ten Jahrestag ja.
    Später im `n`-ten Kalenderjahr ist offen, ob ‚alle `n` Jahre‘ rollierend ab der letzten Teilnahme oder nach Kalenderjahren zu zählen ist
    (**Lesart**: beide werden gerechnet). Nach dem `n`-ten Kalenderjahr nein. Eine Verhinderung nach Abs 3 ist nicht berücksichtigt
    (`naechsteVeranstaltungGeschuldet`). -/
def eingehalten (n : Nat) (letzte stichtag : Datum) : Wertung :=
  if Datum.le stichtag (letzte.plusJahre n) then .ja
  else if stichtag.jahr ≤ letzte.jahr + n then .offen
  else .nein

/- Schischulinhaber, letzte Teilnahme am 20. November 2023: bis 20. November 2026 sicher, bis Ende 2026 offen, ab 2027 nein. -/
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 11, 20⟩ = .ja := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 11, 21⟩ = .offen := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2026, 12, 31⟩ = .offen := by decide +kernel
example : eingehalten 3 ⟨2023, 11, 20⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
/- Geprüfte Lehrkraft: fünf Jahre. -/
example : eingehalten 5 ⟨2021, 12, 1⟩ ⟨2026, 12, 24⟩ = .offen := by decide +kernel
example : eingehalten 5 ⟨2022, 1, 10⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
/- Teilnahme am 29. Februar: der Jahrestag wird auf den 28. Februar geklemmt. -/
example : eingehalten 3 ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = .ja := by decide +kernel
example : eingehalten 3 ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel

/-- Das Ergebnis ist `ja` genau bis zum `n`-ten Jahrestag der letzten Teilnahme. -/
theorem eingehalten_ja_gdw (n : Nat) (letzte stichtag : Datum) :
    eingehalten n letzte stichtag = .ja ↔ Datum.le stichtag (letzte.plusJahre n) = true := by
  unfold eingehalten
  split
  · simp [*]
  · split <;> simp [*]

example : eingehalten 5 ⟨2025, 3, 3⟩ ⟨2030, 3, 3⟩ = .ja := (eingehalten_ja_gdw _ _ _).2 (by decide +kernel)

/-! ## Verhinderung (§ 40 Abs 3) -/

/-- § 40 Abs 3: ist eine verpflichtete Person aus gesundheitlichen, beruflichen oder sonstigen triftigen Gründen an der betreffenden
    Fortbildungsveranstaltung verhindert, hat sie an der nächsten teilzunehmen. Ist ein solcher Grund nicht gegeben, ordnet Abs 3 nichts an
    (`none`); ob die Pflicht dann verletzt ist, sagt Abs 2 (**kein Umkehrschluss**). Abs 3 nennt die Anwärter (Abs 6) nicht: für sie `none`. -/
def naechsteVeranstaltungGeschuldet (g : Gruppe) (verpflichtet : Bool) (triftigVerhindert : Wertung) : Option Wertung :=
  if verpflichtet && g != .anwaerter then
    match triftigVerhindert with
    | .ja => some .ja
    | .offen => some .offen
    | .nein => none
  else none

example : naechsteVeranstaltungGeschuldet .inhaber true .ja = some .ja := by decide
example : naechsteVeranstaltungGeschuldet .gepruefteLehrkraft true .offen = some .offen := by decide
example : naechsteVeranstaltungGeschuldet .inhaber true .nein = none := by decide
example : naechsteVeranstaltungGeschuldet .gepruefteLehrkraft false .ja = none := by decide
example : naechsteVeranstaltungGeschuldet .anwaerter true .ja = none := by decide

/-! ## Anerkennung (§ 40 Abs 4) und Bestätigung (§ 40 Abs 5) -/

/-- § 40 Abs 4: eine im Gebiet eines anderen Landes oder Staates durchgeführte Veranstaltung. -/
structure Auswaertige where
  /-- Die Person hat an ihr teilgenommen. -/
  teilgenommen : Bool
  /-- Ein Antrag liegt vor. -/
  antrag : Bool
  /-- Die Person gehört zu den in Abs 3 genannten (Inhaber oder geprüfte Lehrkraft, die als Lehrkraft tätig ist). -/
  imKreisDesAbs3 : Bool
  /-- Die Gleichwertigkeit mit den Veranstaltungen nach Abs 1 (ganz oder teilweise). -/
  gleichwertig : Wertung := .offen
  deriving Repr

/-- § 40 Abs 4: ob die Bezirksverwaltungsbehörde die Veranstaltung anzuerkennen hat (mit schriftlichem Bescheid, ganz oder teilweise nach
    Maßgabe der Gleichwertigkeit). -/
def Auswaertige.anzuerkennen (a : Auswaertige) : Wertung :=
  Wertung.und (Wertung.ofBool (a.teilgenommen && a.antrag && a.imKreisDesAbs3)) a.gleichwertig

/-- Ohne Antrag wird nicht anerkannt. -/
theorem ohne_antrag_keine_anerkennung (a : Auswaertige) (h : a.antrag = false) : a.anzuerkennen = .nein := by
  unfold Auswaertige.anzuerkennen
  rw [h]; simp only [Bool.and_false, Bool.false_and]
  cases a.gleichwertig <;> rfl

example : ({ teilgenommen := true, antrag := true, imKreisDesAbs3 := true, gleichwertig := .ja } : Auswaertige).anzuerkennen = .ja := by decide
example : ({ teilgenommen := true, antrag := true, imKreisDesAbs3 := true } : Auswaertige).anzuerkennen = .offen := by decide
example : ({ teilgenommen := true, antrag := false, imKreisDesAbs3 := true, gleichwertig := .ja } : Auswaertige).anzuerkennen = .nein :=
  ohne_antrag_keine_anerkennung _ rfl

/-- § 40 Abs 5 und 6: wer die Teilnahme im Ausweis bestätigt. -/
inductive Bestaetiger where
  /-- Der Tiroler Schilehrerverband (Abs 5). -/
  | verband
  /-- Der Schischulinhaber (Abs 6, schischulinterne Fortbildung). -/
  | schischulinhaber
  deriving DecidableEq, Repr

/-- § 40 Abs 5 und 6 letzter Satz. -/
def bestaetigtVon : Veranstaltung → Bestaetiger
  | .verbandFuerInhaber | .verband => .verband
  | .schischulintern => .schischulinhaber

example : bestaetigtVon .schischulintern = .schischulinhaber := by decide
example : bestaetigtVon .verband = .verband := by decide

/-! ## Stand der Fassung -/

/-- § 40 gilt in der modellierten Fassung seit dem 2. Dezember 2011. -/
def fassungAb : Datum := ⟨2011, 12, 2⟩

/-- `eingehalten`, beurteilt am Tag `stichtag`: für Tage vor `fassungAb` offen (ältere Fassung, nicht modelliert). -/
def eingehaltenAm (n : Nat) (letzte stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen else eingehalten n letzte stichtag

example : eingehaltenAm 3 ⟨2023, 11, 20⟩ ⟨2027, 1, 1⟩ = .nein := by decide +kernel
example : eingehaltenAm 3 ⟨2005, 1, 1⟩ ⟨2011, 12, 1⟩ = .offen := by decide +kernel
example : eingehaltenAm 3 ⟨2005, 1, 1⟩ ⟨2011, 12, 2⟩ = .nein := by decide +kernel

/-! ## Die Lesart des Landesverwaltungsgerichts zu § 40 Abs 4 -/

/-- LVwG Tirol LVwG-2024/24/2763-1 (7. 7. 2025): Das Gericht verneinte die Gleichwertigkeit von Veranstaltungen zweier Einrichtungen ohne
    gesetzliche Regelung oder staatliche Aufsicht, stützte sich daneben auf inhaltliche Mängel und nennt am Anfang seiner Erwägungen selbst allein
    die fachlich-inhaltliche Gleichwertigkeit als Maßstab. Ob die fehlende Regelung für sich genügt, bleibt damit unklar: Die Funktion gibt für
    ungeregelte Veranstalter nie `ja`, sondern höchstens `offen`. Die ordentliche Revision wurde zugelassen. -/
def Auswaertige.anzuerkennenNachLvwG (a : Auswaertige) (geregeltOderBeaufsichtigt : Bool) : Wertung :=
  if geregeltOderBeaufsichtigt then a.anzuerkennen else Wertung.und .offen a.anzuerkennen

/-- Ohne gesetzliche Regelung und Aufsicht über den Veranstalter ist die Anerkennung nach dieser Lesart nie festgestellt. -/
theorem lvwg_ohne_regelung (a : Auswaertige) : a.anzuerkennenNachLvwG false ≠ .ja := by
  unfold Auswaertige.anzuerkennenNachLvwG
  cases a.anzuerkennen <;> decide

/-- Die beiden Antworten können auseinandergehen: inhaltlich gleichwertig, der Veranstalter aber ungeregelt. -/
theorem wortlaut_und_lvwg_verschieden :
    ∃ a : Auswaertige, a.anzuerkennen = .ja ∧ a.anzuerkennenNachLvwG false = .offen :=
  ⟨{ teilgenommen := true, antrag := true, imKreisDesAbs3 := true, gleichwertig := .ja }, by decide, by decide⟩

example : ({ teilgenommen := true, antrag := true, imKreisDesAbs3 := true, gleichwertig := .ja } : Auswaertige).anzuerkennenNachLvwG true = .ja := by
  decide

end AustrianLawLean.TSchischG.Fortbildung
