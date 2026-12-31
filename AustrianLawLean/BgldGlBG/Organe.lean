import AustrianLawLean.BgldGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz: Ämter, Ruhen und Ende, Berichte, Bestellfristen (§§ 46 bis 48, 53, 57, 67)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20001598). Quellen (RIS, Landesnormen, CC BY 4.0): § 46
(`LBG40029696`), § 47 (`LBG40029697`), § 48 (`LBG40029698`), § 53 (`LBG40029703`), § 57 (`LBG40029707`), § 67 (`LBG40029717`),
§ 68 (`LBG40029718`).

## Geltungsbeginn

Seit 1. 10. 2026 (§ 68 Abs 1). Die COVID-19-Unterbrechung im Frühjahr 2020 berührt daher keine der Fristen. Davor bestellte Kontaktfrauen bleiben nach § 67 Abs 1 bis zum Ende ihrer Periode, die bisherige
Beauftragte nach § 67 Abs 7 bis zur Bestellung der neuen; nicht modelliert.

## Anwendungsbereich (Annahme)

Für Bedienstete mit bundesrechtlich geregeltem Dienstrecht (Landeslehrpersonen) gelten die §§ 57 bis 58 nach § 2 Abs 2 nicht:
`kontaktpersonMoeglichBgld` und `gemeinsameKontaktpersonBgld` sind auf sie nicht anzuwenden.

## Lesarten

* **Fristende am freien Tag.** Die Fristen dieser Bestimmungen binden Organe. Ob sie sich nach § 33 Abs 2 AVG verschieben, sagt
  das Gesetz nicht: zwischen rechnerischem und verschobenem Ende `offen`.
* **Funktionsdauer.** Am Jahrestag der Bestellung selbst bleibt offen, ob die Periode noch läuft.
* **Urlaub „von mehr als drei Monaten“** (§ 46 Abs 1 Z 2 lit c): vom ersten bis zum letzten Urlaubstag gezählt. Fehlt der
  Anfangstag im Zielmonat (30. 11. und drei Monate), ist es um das Monatsende herum offen, sonst entschieden.

## Befunde

* **Erste Bestellungen nach dem Inkrafttreten fallen auf den Neujahrstag.** Drei Monate nach dem 1. 10. 2026 enden am 1. 1. 2027,
  einem Feiertag (§ 67 Abs 3, 7 und 8): 2. bis 4. 1. 2027 sind offen.
* **Ablauf der Periode heißt nicht Ende des Amtes.** § 46 Abs 4 lässt die Amtsinhaber bleiben, bis die Nachfolge bestellt ist.

## Rechtsprechung

Keine Entscheidung bekannt. Eine eigene Abfrage zu diesen Paragraphen gab es nicht; die Abfrage zum Gesetz steht im Kopf von
`BgldGlBG.Entschaedigung`.

## Nicht modelliert

* § 46 Abs 3 (Enthebung aus wichtigem Grund) als Wertung nur beim Endgrund; die Liste der Beispiele ist nicht gebaut.
* § 48 Abs 2 bis 5 und 7 (Zusammensetzung), Abs 9; § 53 Abs 1 und 3; § 57 Abs 3; Aufgaben (§§ 49, 55, 58).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46 bis 48, 53, 57, 67 Burgenländisches Gleichbehandlungs- und Antidiskriminierungsgesetz (Ämter, Ruhen, Ende, Berichte, Fristen) | `amt_ohne_nachfolge_bleibtBgld`, `kontaktperson_nie_bis_fuenf`

set_option autoImplicit false

namespace AustrianLawLean.BgldGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## Ruhen und Enden (§ 46) -/

/-- § 46 Abs 1: die Gründe des Ruhens. Beim Urlaub zählt die Dauer; hier ist er vom ersten bis zum letzten Tag angegeben. -/
inductive RuhensgrundBgld where
  | disziplinarverfahren
  | suspendierung
  | ausserdienststellung
  | urlaub (erster letzter : Datum)
  | karenzurlaub
  | praesenzAusbildungOderZivildienst

/-- Dauert ein Urlaub vom ersten bis zum letzten Tag mehr als drei Monate? Fehlt der Anfangstag im Zielmonat, ist es um das
Monatsende herum offen. -/
def mehrAlsDreiMonate (erster letzter : Datum) : Wertung :=
  if Datum.lt letzter erster then .nein
  else
    let m := Datum.plusMonate erster 3
    if erster.tag ≤ m.tag then Wertung.ofBool (Datum.le m letzter)
    else if Datum.lt (Datum.plusTage letzter 1) m then .nein
    else if Datum.lt m letzter then .ja
    else .offen

example : mehrAlsDreiMonate ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel
example : mehrAlsDreiMonate ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = .ja := by decide +kernel
example : mehrAlsDreiMonate ⟨2027, 11, 30⟩ ⟨2028, 5, 1⟩ = .ja := by decide +kernel
example : mehrAlsDreiMonate ⟨2027, 1, 29⟩ ⟨2027, 1, 30⟩ = .nein := by decide +kernel
example : mehrAlsDreiMonate ⟨2027, 11, 30⟩ ⟨2028, 2, 27⟩ = .nein ∧ mehrAlsDreiMonate ⟨2027, 11, 30⟩ ⟨2028, 2, 29⟩ = .offen ∧
    mehrAlsDreiMonate ⟨2027, 11, 30⟩ ⟨2028, 3, 1⟩ = .ja := by decide +kernel

/-- § 46 Abs 1: Ruht die Funktion während dieses Grundes?
@key 20001598/p46/abs1 -/
def ruhtBgld : RuhensgrundBgld → Wertung
  | .disziplinarverfahren => .ja
  | .suspendierung => .ja
  | .ausserdienststellung => .ja
  | .urlaub a b => mehrAlsDreiMonate a b
  | .karenzurlaub => .ja
  | .praesenzAusbildungOderZivildienst => .ja

example : ruhtBgld .karenzurlaub = .ja ∧ ruhtBgld .disziplinarverfahren = .ja ∧ ruhtBgld (.urlaub ⟨2027, 7, 1⟩ ⟨2027, 7, 31⟩) = .nein := by
  decide +kernel

/-- § 46 Abs 2 und 3: die Gründe, mit denen eine Funktion endet. -/
inductive EndgrundBgld where
  | disziplinarstrafeRechtskraeftig
  | bestellvoraussetzungWeggefallen
  | ausgeschiedenAusDemDienststand
  | schriftlicherVerzicht
  | kontaktpersonAusVertretungsbereichAusgeschieden
  | enthebungAusWichtigemGrund

/-- § 46 Abs 2 Z 6: Das Ausscheiden aus dem Vertretungsbereich beendet nur das Amt einer Kontaktperson.
@key 20001598/p46/abs2 -/
def endetDurchBgld (kontaktperson : Bool) : EndgrundBgld → Bool
  | .kontaktpersonAusVertretungsbereichAusgeschieden => kontaktperson
  | _ => true

example : endetDurchBgld true .kontaktpersonAusVertretungsbereichAusgeschieden = true ∧
    endetDurchBgld false .kontaktpersonAusVertretungsbereichAusgeschieden = false ∧
    endetDurchBgld false .schriftlicherVerzicht = true := by decide

/-- § 46 Abs 2 Z 1 und Abs 4: Ist die Person nach Ablauf der Funktionsdauer noch im Amt? `jahre` ist die Periode, `nachfolgeBestellt`,
ob die neue Funktion schon bestellt ist, `restEnde` bei Bestellung nur für den Rest der Periode (§ 48 Abs 9, § 57 Abs 2) deren
Ende. Andere Endgründe: `endetDurchBgld`. Vor dem 1. 10. 2026 bestellt: nicht modelliert (§ 67).
@key 20001598/p46/abs4 -/
def imAmtBgld (bestellt heute : Datum) (jahre : Nat) (nachfolgeBestellt : Bool) (restEnde : Option Datum := none) :
    Option Wertung :=
  let ablauf := restEnde.getD (Datum.plusJahre bestellt jahre)
  if Datum.lt bestellt geltungsbeginn || Datum.lt heute bestellt then none
  else if !nachfolgeBestellt then some .ja
  else if Datum.lt heute ablauf then some .ja
  else if heute = ablauf then some .offen
  else some .nein

/-- § 48 Abs 6 und § 57 Abs 2: Periode der Mitglieder der Kommission und der Kontaktpersonen in Jahren.
@key 20001598/p48/abs6/satz1
@key 20001598/p57/abs2/satz1 -/
def periodeKommissionUndKontaktBgld : Nat := 5

/-- § 53 Abs 2 und 4: Periode der oder des Gleichbehandlungsbeauftragten in Jahren.
@key 20001598/p53/abs4/satz1 -/
def periodeBeauftragteBgld : Nat := 7

example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2032, 1, 14⟩ periodeKommissionUndKontaktBgld true = some .ja := by decide +kernel
example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2032, 1, 15⟩ periodeKommissionUndKontaktBgld true = some .offen := by decide +kernel
example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2032, 1, 16⟩ periodeKommissionUndKontaktBgld true = some .nein := by decide +kernel
example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2034, 2, 1⟩ periodeBeauftragteBgld true = some .nein := by decide +kernel
example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2033, 2, 1⟩ periodeBeauftragteBgld true = some .ja := by decide +kernel
example : imAmtBgld ⟨2030, 1, 15⟩ ⟨2032, 2, 1⟩ 5 true (some ⟨2032, 1, 15⟩) = some .nein := by decide +kernel
example : imAmtBgld ⟨2026, 9, 30⟩ ⟨2027, 1, 1⟩ 5 true = none := by decide +kernel

/-- **Satz:** Solange keine Nachfolge bestellt ist, gibt `imAmtBgld` an jedem Tag ab der Bestellung `ja`, wie lang die Periode
auch war. Die anderen Endgründe des § 46 Abs 2 prüft die Funktion nicht. -/
theorem amt_ohne_nachfolge_bleibtBgld (b h : Datum) (j : Nat) (hb : Datum.lt b geltungsbeginn = false) (hh : Datum.lt h b = false) :
    imAmtBgld b h j false = some .ja := by
  unfold imAmtBgld
  rw [hb, hh]
  rfl

example : imAmtBgld ⟨2027, 1, 15⟩ ⟨2040, 1, 1⟩ 5 false = some .ja :=
  amt_ohne_nachfolge_bleibtBgld _ _ _ (by decide +kernel) (by decide +kernel)

/-! ## Kontaktpersonen (§ 57 Abs 1) -/

/-- § 57 Abs 1: In einer Dienststelle kann eine Kontaktperson bestellt werden, wenn dort mehr als fünf Dienstnehmerinnen beschäftigt
sind und eine Frauenförderung nach § 18 geboten ist. „kann“: `ja` heißt, die Bestellung ist möglich, nicht geschuldet.
@key 20001598/p57/abs1/satz1 -/
def kontaktpersonMoeglichBgld (dienstnehmerinnen : Nat) (foerderungGeboten : Wertung) : Wertung :=
  (Wertung.ofBool (decide (5 < dienstnehmerinnen))).und foerderungGeboten

example : kontaktpersonMoeglichBgld 6 .ja = .ja := by decide
example : kontaktpersonMoeglichBgld 5 .ja = .nein := by decide
example : kontaktpersonMoeglichBgld 6 .nein = .nein := by decide
example : kontaktpersonMoeglichBgld 6 .offen = .offen := by decide

/-- **Satz:** Bis zu fünf Dienstnehmerinnen kann nach § 57 Abs 1 keine Kontaktperson bestellt werden, wie auch immer die
Förderung zu beurteilen ist. Vorher bestellte Kontaktfrauen (§ 67 Abs 1) erfasst der Satz nicht. -/
theorem kontaktperson_nie_bis_fuenf (n : Nat) (w : Wertung) (h : n ≤ 5) : kontaktpersonMoeglichBgld n w = .nein := by
  unfold kontaktpersonMoeglichBgld
  rw [decide_eq_false (by omega : ¬ 5 < n)]
  cases w <;> rfl

example : kontaktpersonMoeglichBgld 3 .ja = .nein := kontaktperson_nie_bis_fuenf 3 .ja (by decide)

/-- § 57 Abs 1 Satz 2: Für mehrere Dienststellen desselben Rechtsträgers kann eine gemeinsame Kontaktperson bestellt werden, wenn
das der Verwirklichung am besten entspricht und jede Dienststelle die Voraussetzungen des ersten Satzes erfüllt.
@key 20001598/p57/abs1/satz2 -/
def gemeinsameKontaktpersonBgld (derselbeRechtstraeger : Bool) (amBestenEntspricht : Wertung) (jede : List Wertung) : Wertung :=
  if jede.length < 2 then .nein
  else (Wertung.ofBool derselbeRechtstraeger).und (amBestenEntspricht.und (jede.foldr Wertung.und .ja))

example : gemeinsameKontaktpersonBgld true .ja [.ja, .ja] = .ja := by decide
example : gemeinsameKontaktpersonBgld true .ja [.ja, .nein] = .nein := by decide
example : gemeinsameKontaktpersonBgld false .ja [.ja, .ja] = .nein := by decide
example : gemeinsameKontaktpersonBgld true .ja [.ja] = .nein := by decide

/-! ## Berichte (§ 47 Abs 1) -/

/-- § 47 Abs 1: Der jährliche Tätigkeitsbericht über das Jahr `jahr` ist bis 31. 3. des Folgejahres vorzulegen, erstmals bis
31. 3. 2027. `none` für Jahre vor 2026.
@key 20001598/p47/abs1/satz1 -/
def jahresberichtEndeBgld (jahr : Nat) : Option Datum :=
  if jahr < 2026 then none else some ⟨jahr + 1, 3, 31⟩

/-- § 47 Abs 1: In welchem Jahr ist bis 31. März ein Bericht mit Empfehlungen fällig (mindestens alle vier Jahre, erstmals 2031)?
`none` vor 2031.
@key 20001598/p47/abs1/satz1 -/
def empfehlungsberichtJahrBgld (jahr : Nat) : Option Bool :=
  if jahr < 2031 then none else some ((jahr - 2031) % 4 == 0)

example : empfehlungsberichtJahrBgld 2031 = some true ∧ empfehlungsberichtJahrBgld 2034 = some false ∧
    empfehlungsberichtJahrBgld 2035 = some true ∧ empfehlungsberichtJahrBgld 2030 = none := by decide

/-- Wurde der Jahresbericht über `jahr` am `tag` rechtzeitig vorgelegt?
@key 20001598/p47/abs1/satz1 -/
def jahresberichtRechtzeitigBgld (jahr : Nat) (tag : Datum) : Option Wertung :=
  (jahresberichtEndeBgld jahr).map fun ende => rechtzeitigMitOderOhneVerschiebung ende tag

example : jahresberichtRechtzeitigBgld 2026 ⟨2027, 3, 31⟩ = some .ja := by decide +kernel
example : jahresberichtRechtzeitigBgld 2026 ⟨2027, 4, 1⟩ = some .nein := by decide +kernel
example : jahresberichtRechtzeitigBgld 2028 ⟨2029, 4, 3⟩ = some .offen := by decide +kernel
example : jahresberichtRechtzeitigBgld 2028 ⟨2029, 4, 4⟩ = some .nein := by decide +kernel
example : jahresberichtRechtzeitigBgld 2025 ⟨2026, 3, 1⟩ = none := by decide +kernel

/-! ## Bestellfristen (§ 48 Abs 8, § 67 Abs 3, 7 und 8) -/

/-- § 48 Abs 8 Satz 1: Üben die Institutionen ihr Bestellungsrecht nicht binnen vier Wochen nach Aufforderung aus, hat die
Landesregierung selbst zu bestellen. `ja`: Am `heute` ist der Fall der Ersatzbestellung eingetreten. `ausgeuebtAm` ist der Tag, an
dem das Recht ausgeübt wurde (`none`: nicht); ein Tag nach `heute` zählt noch nicht. `none` bei Aufforderung vor dem 1. 10. 2026.
@key 20001598/p48/abs8/satz1 -/
def ersatzbestellungGebotenBgld (aufforderung heute : Datum) (ausgeuebtAm : Option Datum) : Option Wertung :=
  if Datum.lt aufforderung geltungsbeginn then none
  else
    let stand := match ausgeuebtAm with
      | some d => if Datum.le d heute then d else heute
      | none => heute
    some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufforderung 28) stand).nicht

example : ersatzbestellungGebotenBgld ⟨2027, 1, 7⟩ ⟨2027, 2, 4⟩ none = some .nein := by decide +kernel
example : ersatzbestellungGebotenBgld ⟨2027, 1, 7⟩ ⟨2027, 2, 5⟩ none = some .ja := by decide +kernel
example : ersatzbestellungGebotenBgld ⟨2027, 1, 7⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) = some .nein := by decide +kernel
example : ersatzbestellungGebotenBgld ⟨2027, 1, 7⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) = some .ja := by decide +kernel
example : ersatzbestellungGebotenBgld ⟨2027, 1, 2⟩ ⟨2027, 1, 31⟩ none = some .offen := by decide +kernel
example : ersatzbestellungGebotenBgld ⟨2026, 9, 30⟩ ⟨2027, 1, 7⟩ none = none := by decide +kernel

/-- § 67 Abs 1 Satz 2, Abs 3, 7 und 8: Kontaktpersonen (wenn die alte Periode bei Inkrafttreten schon endet), Kommissionsmitglieder,
Beauftragte und Gleichbehandlungsstelle sind binnen drei Monaten nach dem Inkrafttreten zu bestellen bzw. einzurichten. Das Ende rechnerisch: 1. 1. 2027.
@key 20001598/p67/abs1/satz3
@key 20001598/p67/abs3/satz1
@key 20001598/p67/abs7/satz1
@key 20001598/p67/abs8 -/
def ersteBestellungRechtzeitigBgld (tag : Datum) : Option Wertung :=
  if Datum.lt tag geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate geltungsbeginn 3) tag)

example : ersteBestellungRechtzeitigBgld ⟨2027, 1, 1⟩ = some .ja := by decide +kernel
example : ersteBestellungRechtzeitigBgld ⟨2027, 1, 4⟩ = some .offen := by decide +kernel
example : ersteBestellungRechtzeitigBgld ⟨2027, 1, 5⟩ = some .nein := by decide +kernel
example : ersteBestellungRechtzeitigBgld ⟨2026, 9, 30⟩ = none := by decide +kernel

/-!
@nicht-modelliert 20001598/p46/abs3: Enthebung aus wichtigem Grund; die Entscheidung ist eine Wertung der bestellenden Organe.
@nicht-modelliert 20001598/p47/abs1/satz2: Vorlage an den Landtag ohne Frist.
@nicht-modelliert 20001598/p47/abs2: Inhalt und Veröffentlichung.
@nicht-modelliert 20001598/p48/abs1: Einrichtung der Kommission.
@nicht-modelliert 20001598/p48/abs2: Zusammensetzung.
@nicht-modelliert 20001598/p48/abs3: Zusammensetzung für Gemeinden.
@nicht-modelliert 20001598/p48/abs4: Zusammensetzung für die Landesholding.
@nicht-modelliert 20001598/p48/abs5: Zusammensetzung für den Lehrerbereich.
@nicht-modelliert 20001598/p48/abs6/satz2-3: Wiederbestellung und Ersatzmitglied.
@nicht-modelliert 20001598/p48/abs7: Vorsitz.
@nicht-modelliert 20001598/p48/abs8/satz2: Erlöschen des Vorschlagsrechts; dieselben vier Wochen.
@nicht-modelliert 20001598/p48/abs9: Ergänzung für den Rest der Periode.
@nicht-modelliert 20001598/p53/abs1: Einrichtung der Stelle.
@nicht-modelliert 20001598/p53/abs2: Eignung und Ausschreibung.
@nicht-modelliert 20001598/p53/abs3: Weisungsfreiheit.
@nicht-modelliert 20001598/p53/abs4/satz2-3: Verbleib im Amt und Wiederbestellung; der Verbleib steht in `imAmtBgld`.
@nicht-modelliert 20001598/p57/abs2/satz2-4: Bestellung in Gemeinden, Wiederbestellung, Restperiode.
@nicht-modelliert 20001598/p57/abs3: Auswahl nach Möglichkeit aus gewählten Vertreterinnen.
@nicht-modelliert 20001598/p67/abs3/satz2-3: Verbleib der bisherigen Mitglieder.
@nicht-modelliert 20001598/p67/abs7/satz2-3: Verbleib der bisherigen Beauftragten.
-/

end AustrianLawLean.BgldGlBG
