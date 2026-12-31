import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Jagdgesetz 1986: Jagdgesellschaft, Jagdverwalter und Haftung aus der Pacht (§§ 15 Abs 6 bis 8, 23)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Steiermärkisches Jagdgesetz 1986 (Gesetzesnummer 20000850):
§ 15 (`LST40018184`, ab 6. Februar 2015), § 23 (`LST40032038`, ab 6. Februar 2024). Frühere Fassung von § 23:
`LST40018188` (bis 5. Februar 2024: ohne Abs 2, also ohne Aufwandersatz bei Bestellung von Amts wegen).

Zitate:
* **§ 15 Abs 6 Satz 2:** „Treten Änderungen in der Person des Jagdverwalters ein, ist dies der Behörde unverzüglich anzuzeigen und
  der neue Jagdverwalter von der Behörde zu bestellen, wenn dieser die Voraussetzungen des § 23 erfüllt; andernfalls erlischt die
  Verpachtung.“
* **§ 15 Abs 7 letzter Satz:** „Bei der Pachtung einer Gemeindejagd haften alle Jagdgesellschafter solidarisch für die Erfüllung
  der mit der Pachtung übernommenen Verpflichtungen.“
* **§ 15 Abs 8 Satz 2:** „Die Auswechslung einzelner Mitglieder einer Jagdgesellschaft während der Pachtzeit bedarf zu ihrer
  Gültigkeit der Zustimmung des Gemeinderates und der Genehmigung der Bezirksverwaltungsbehörde, widrigenfalls das Pachtverhältnis
  erlischt.“
* **§ 15 Abs 8 Satz 3:** „Bis zur Erteilung dieser Genehmigung bzw. Bestätigung des neuen Jagdpächters bleibt jedenfalls die
  solidarische Haftung aller im Gesellschaftsvertrag angeführten Mitglieder noch weiter aufrecht.“
* **§ 23 Abs 2 Satz 1:** „Kommt die/der Jagdberechtigte ihrer/seiner Verpflichtung zur Namhaftmachung einer
  Jagdverwalterin/eines Jagdverwalters trotz Aufforderung binnen einer Frist von einem Monat nicht nach und wird von Amts wegen
  eine Jagdverwalterin/ein Jagdverwalter bestellt, ist von der/vom Jagdberechtigten an die Jagdverwalterin/den Jagdverwalter ein
  angemessener Aufwandersatz (Zeitaufwandpauschale und Spesenersatz) zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 15 gilt ab 6. Februar 2015, § 23 Abs 2 ab 6. Februar 2024. § 82g Z 1 lässt die bei Inkrafttreten der Novelle LGBl Nr 21/2024
bestehenden genehmigten Pachtverträge für die restliche Vertragsdauer in Geltung; ob das auch den Aufwandersatz bei Altverträgen
berührt, sagt er nicht (**Lesart**: § 23 Abs 2 gilt für die Bestellung ab 6. Februar 2024; liegt nur die Aufforderung davor,
ist offen, ob sie die Pflicht auslösen kann). Vor dem jeweiligen Beginn: `none`.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Stmk §15"`: Justiz 0, Vwgh 10 Treffer; `"§23"`: Vwgh 5 Treffer),
28. Dezember 2026.
* VwGH 0179/78 vom 29. Mai 1978 (`ECLI:AT:VWGH:1978:1978000179.X01`), zum Jagdgesetz 1954: »Der Tatbestand des Ausscheiders
  bzw der Auswechslung im Sinne des § 15 Abs 8 d. Stmk. Jagdgesetzes 1954 bezieht sich auf die Mitgliedschaft zur
  Jagdgesellschaft.«
* VwGH 0179/78 (`ECLI:AT:VWGH:1978:1978000179.X02`), zum Jagdgesetz 1954: Ob die Tatbestände erfüllt sind, richtet sich nach
  den zivilrechtlichen Beziehungen im Gesellschaftsverhältnis. Das Modell nimmt Ausscheiden und Auswechslung als Tatsache.
* VwGH Ra 2021/03/0305 vom 6. Dezember 2021 (`ECLI:AT:VWGH:2021:RA2021030305.L01`): Ein Recht auf Bestellung eines
  Jagdverwalters kommt gegebenenfalls dem Jagdberechtigten zu, dessen Jagdausübungsrecht an die Bestellung gebunden ist.
  Die Fälle (etwa Gemeinden und Agrargemeinschaften mit nicht verpachteter Eigenjagd) sind hier nicht gerechnet.

## Befunde

* **Versagung beendet die Pacht, bis dahin haftet das alte Mitglied:** Wird bei der Auswechslung von Jagdgesellschaftern die Zustimmung oder die Genehmigung versagt,
  erlischt nach Abs 8 Satz 2 das Pachtverhältnis (`versagung_beendet`); solange eine Entscheidung fehlt, ist der Ausgang offen und
  die alte solidarische Haftung bleibt (`haftung_bis_zur_genehmigung`, entfaltet die Definition).

## Nicht modelliert

* § 15 Abs 1 bis 4 und Abs 7 Satz 1 bis 3 (Zulassung und Ausschluss: `StmkJagdG.Pacht.personZulassbar`), der Gesellschaftsvertrag.
* § 23 Abs 1: die Abberufung (sinngemäß § 29) und die Haftung des Jagdverwalters gegenüber der Behörde; die Höhe des
  Aufwandersatzes (Gebührenanspruchsgesetz).
* Ob eine Anzeige „unverzüglich“ ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 23 Steiermärkisches Jagdgesetz 1986 | `versagung_beendet`, `wirksam_nur_mit_beiden`

namespace AustrianLawLean.StmkJagdG.Pachtbindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- § 15 in der Fassung LGBl Nr 9/2015. -/
def beginn15 : Datum := ⟨2015, 2, 6⟩
/-- § 23 Abs 2 in der Fassung LGBl Nr 21/2024. -/
def beginn23 : Datum := ⟨2024, 2, 6⟩

/-- Wer pachten darf, obwohl keine Jagdkarte eine natürliche Person bindet (Abs 6 Satz 1). -/
inductive Juristisch where
  /-- Gemeinde. -/
  | gemeinde
  /-- Agrargemeinschaft oder andere juristische Person. -/
  | agrargemeinschaftOderAndere
  deriving DecidableEq, Repr

/-- Art der Jagd. -/
inductive Jagdart where
  /-- Eigenjagd. -/
  | eigenjagd
  /-- Gemeindejagd. -/
  | gemeindejagd
  deriving DecidableEq, Repr

/-- @key 20000850/p15/abs6/satz1
    @nicht-modelliert 20000850/p15/abs1: in `StmkJagdG.Pacht` (`personZulassbar`).
    @nicht-modelliert 20000850/p15/abs2: in `StmkJagdG.Pacht` (`personZulassbar`, `gesellschaftZulassbar`).
    @nicht-modelliert 20000850/p15/abs3: Ausschluss durch die Behörde.
    @nicht-modelliert 20000850/p15/abs4: Ausschluss durch die Behörde.
    @nicht-modelliert 20000850/p15/abs5: Ausschluss bekannter Pachtwerber von der Versteigerung.
    @nicht-modelliert 20000850/p15/abs7/satz1: Zulassung einer Jagdgesellschaft, in `StmkJagdG.Pacht`.
    @nicht-modelliert 20000850/p15/abs7/satz2: Vertretung der Jagdgesellschaft durch Obmann oder Bevollmächtigten, keine Rechnung.
    @nicht-modelliert 20000850/p15/abs7/satz3: Bekanntgabe des Jagdverwalters bei der Bewerbung, Verfahrensschritt ohne genannte Rechtsfolge.
    @nicht-modelliert 20000850/p15/abs8/satz5: Anmerkung des RIS zur Fassung, keine Norm.
    Abs 6 Satz 1: Gemeinden können zur Pachtung von Eigenjagden zugelassen werden, Agrargemeinschaften
    und andere juristische Personen zur Pachtung von Eigen- und Gemeindejagden; beide brauchen für die ganze Pachtdauer einen
    Jagdverwalter. `some true` heißt nur „kann zugelassen werden“; eine Gemeinde bei einer Gemeindejagd nennt der Satz nicht
    (`some false`, **Umkehrschluss** innerhalb der Aufzählung). `none` vor dem 6. Februar 2015. -/
def zulassbar (am : Datum) (p : Juristisch) (j : Jagdart) (verwalterGanzeDauer : Bool) : Option Bool :=
  if Datum.lt am beginn15 then none
  else some (verwalterGanzeDauer && match p, j with
    | .gemeinde, .eigenjagd => true
    | .gemeinde, .gemeindejagd => false
    | .agrargemeinschaftOderAndere, _ => true)

/-- Folge eines Wechsels des Jagdverwalters (Abs 6 Satz 2). -/
inductive Wechselfolge where
  /-- Der neue Jagdverwalter ist zu bestellen. -/
  | bestellen
  /-- Die Verpachtung erlischt. -/
  | erlischt
  deriving DecidableEq, Repr

/-- @key 20000850/p15/abs6/satz2 Neuer Jagdverwalter: Erfüllt er die Voraussetzungen des § 23, ist er zu bestellen, sonst erlischt
    die Verpachtung. -/
def verwalterwechsel (am : Datum) (erfuelltVoraussetzungen : Bool) : Option Wechselfolge :=
  if Datum.lt am beginn15 then none else some (if erfuelltVoraussetzungen then .bestellen else .erlischt)

/-- @key 20000850/p23/abs1/satz2 § 23 Abs 1 Satz 2: Ein Jagdverwalter erfüllt die Voraussetzungen des § 15 Abs 1 und 2: gültige
    Jagdkarte und Nachweis des Besitzes durch 5 Jahre.
    @nicht-modelliert 20000850/p23/abs1/satz1: Verwaltungsaufgabe ohne Rechnung.
    @nicht-modelliert 20000850/p23/abs1/satz3: Höchstdauer der Bestellung (eine Jagdpachtperiode); ohne Beginn und Ende der Periode nicht gerechnet.
    @nicht-modelliert 20000850/p23/abs1/satz4: Haftung gegenüber der Behörde, keine Rechnung.
    @nicht-modelliert 20000850/p23/abs1/satz5: Abberufung nach § 29, nicht modelliert. -/
def verwalterGeeignet (gueltigeKarte : Bool) (kartenjahre : Nat) : Bool := gueltigeKarte && decide (5 ≤ kartenjahre)

/-! ## Haftung der Gesellschafter (Abs 7 und 8) -/

/-- @key 20000850/p15/abs7/satz4 Solidarhaftung der Jagdgesellschafter: bei der Pachtung einer Gemeindejagd haften alle. Für
    Eigenjagden sagt der Satz nichts (`offen`). `none` vor dem 6. Februar 2015. -/
def solidarhaftung (am : Datum) (j : Jagdart) : Option Wertung :=
  if Datum.lt am beginn15 then none
  else some <| match j with
    | .gemeindejagd => .ja
    | .eigenjagd => .offen

/-- Stand einer der beiden Entscheidungen (Zustimmung, Genehmigung). -/
inductive Entscheidung where
  /-- Erteilt. -/
  | erteilt
  /-- Versagt. -/
  | versagt
  /-- Noch nicht entschieden. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- Ergebnis des Wechsels von Gesellschaftern während der Pachtzeit. -/
inductive Wechsel where
  /-- Wirksam. -/
  | wirksam
  /-- Das Pachtverhältnis erlischt. -/
  | pachtErlischt
  /-- Die Entscheidungen fehlen noch: nicht gesagt, ob das Erlöschen schon eintritt. -/
  | schwebend
  /-- Unzulässig (Vergrößerung). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- @key 20000850/p15/abs8/satz2 @key 20000850/p15/abs8/satz4 Abs 8: Auswechslung eines Mitglieds einer Jagdgesellschaft während der Pachtzeit
    (**Lesart**: Gemeindejagd, denn verlangt wird die Zustimmung des Gemeinderates) braucht Zustimmung des Gemeinderates und Genehmigung der Bezirksverwaltungsbehörde, sonst erlischt
    die Pacht; eine Vergrößerung ist unzulässig. **Lesart** ‚widrigenfalls‘: Die Pacht erlischt erst, wenn eine der beiden
    versagt ist; solange eine aussteht, `schwebend`. Die Lesart, dass schon der Wechsel ohne vorherige Erteilung die Pacht beendet,
    wird nicht gewählt (Abs 8 Satz 3 setzt den Schwebezustand voraus). `none` vor dem 6. Februar 2015. -/
def auswechslung (am : Datum) (vergroessert : Bool) (gemeinderat behoerde : Entscheidung) : Option Wechsel :=
  if Datum.lt am beginn15 then none
  else some <|
    if vergroessert then .unzulaessig
    else match gemeinderat, behoerde with
      | .versagt, _ => .pachtErlischt
      | _, .versagt => .pachtErlischt
      | .erteilt, .erteilt => .wirksam
      | _, _ => .schwebend

/-- @key 20000850/p15/abs8/satz3 Haftet ein ausgeschiedenes Mitglied, das im Gesellschaftsvertrag angeführt ist, noch
    solidarisch? Bei der Gemeindejagd bis zur Erteilung der Genehmigung „jedenfalls“; nach der Genehmigung sagt der Satz nichts
    (`offen`). Für die Eigenjagd `offen` (**Lesart** wie bei `auswechslung`). `none` vor dem 6. Februar 2015. -/
def ausgeschiedenHaftet (am : Datum) (j : Jagdart) (genehmigt : Bool) : Option Wertung :=
  if Datum.lt am beginn15 then none
  else some <| match j with
    | .gemeindejagd => if genehmigt then .offen else .ja
    | .eigenjagd => .offen

/-- @key 20000850/p15/abs8/satz1 Ist das Ausscheiden angezeigt? Bei einer Gemeindejagd der Gemeinde **und** der
    Bezirksverwaltungsbehörde; für die Eigenjagd verlangt der Satz nichts (`offen`). `none` vor dem 6. Februar 2015. -/
def ausscheidenAngezeigt (am : Datum) (j : Jagdart) (gemeinde behoerde : Bool) : Option Wertung :=
  if Datum.lt am beginn15 then none
  else some <| match j with
    | .gemeindejagd => Wertung.ofBool (gemeinde && behoerde)
    | .eigenjagd => .offen

/-! ## Bestellung von Amts wegen und Aufwandersatz (§ 23 Abs 2) -/

/-- Liegt `tag` noch in der Monatsfrist des Abs 2 ab der Aufforderung? Verfahrensfrist (§ 32 Abs 2 AVG: gleichbenannter Tag des
    Folgemonats, § 33 Abs 2 AVG: freier Tag verschiebt). -/
def namhaftmachungBis (aufforderung tag : Datum) : Bool :=
  Datum.le tag (fristendeAvg33 (aufforderung.plusMonate 1))

/-- @key 20000850/p23/abs2/satz1 Ist Aufwandersatz zu leisten? Nur, wenn die Jagdberechtigte trotz Aufforderung binnen eines
    Monats nicht namhaft gemacht hat (`namhaft`: Tag der Namhaftmachung, `none` gar nicht) **und** von Amts wegen bestellt wird.
    `bestellung` ist der Tag der amtswegigen Bestellung (ohne eine solche: der Tag der Beurteilung). `none` bei einer Bestellung
    vor dem 6. Februar 2024 oder vor der Aufforderung; lag nur die Aufforderung davor, `offen` (**Lesart**).
    @nicht-modelliert 20000850/p23/abs2/satz2: Höhe nach dem Gebührenanspruchsgesetz, durch Bescheid festgesetzt.
    @nicht-modelliert 20000850/p23/abs2/satz3: Aufhebung der amtswegigen Bestellung, Verfahrensschritt.
    @nicht-modelliert 20000850/p23/abs2/satz4: Anmerkung des RIS zur Fassung, keine Norm. -/
def aufwandersatzPflicht (aufforderung bestellung : Datum) (namhaft : Option Datum) (amtswegigBestellt : Bool) :
    Option Wertung :=
  if Datum.lt bestellung beginn23 || Datum.lt bestellung aufforderung then none
  else
    let pflicht : Wertung := Wertung.ofBool (amtswegigBestellt && (match namhaft with
      | none => true
      | some d => !namhaftmachungBis aufforderung d))
    some (if Datum.lt aufforderung beginn23 then pflicht.und .offen else pflicht)

/-! ## Sätze -/

/-- Solange die Genehmigung nicht erteilt ist, haftet das ausgeschiedene Mitglied weiter (ausgewiesen: entfaltet die
    Definition). -/
theorem haftung_bis_zur_genehmigung (am : Datum) (h : Datum.lt am beginn15 = false) :
    ausgeschiedenHaftet am .gemeindejagd false = some .ja ∧ ausgeschiedenHaftet am .gemeindejagd true = some .offen := by
  simp [ausgeschiedenHaftet, h]

/-- Ist die Zustimmung oder die Genehmigung versagt, erlischt das Pachtverhältnis, wie immer die andere Entscheidung ausfällt. -/
theorem versagung_beendet (am : Datum) (h : Datum.lt am beginn15 = false) (g b : Entscheidung) (hv : g = .versagt ∨ b = .versagt) :
    auswechslung am false g b = some .pachtErlischt := by
  rcases hv with rfl | rfl
  · cases b <;> simp [auswechslung, h]
  · cases g <;> simp [auswechslung, h]

example : auswechslung ⟨2026, 1, 1⟩ false .ausstehend .versagt = some .pachtErlischt :=
  versagung_beendet _ (by decide) _ _ (.inr rfl)

/-- Wirksam ist der Wechsel nur, wenn beide Entscheidungen erteilt sind und der Mitgliederstand nicht wächst. -/
theorem wirksam_nur_mit_beiden (am : Datum) (v : Bool) (g b : Entscheidung) (h : auswechslung am v g b = some .wirksam) :
    v = false ∧ g = .erteilt ∧ b = .erteilt := by
  unfold auswechslung at h
  split at h
  · simp at h
  · cases v <;> cases g <;> cases b <;> simp_all

/-- Bei einem Verwalterwechsel erlischt die Verpachtung genau dann, wenn die Voraussetzungen fehlen (ausgewiesen: entfaltet
    die Definition). -/
theorem neuer_verwalter_nur_mit_voraussetzungen (am : Datum) (h : Datum.lt am beginn15 = false) (g : Bool) :
    verwalterwechsel am g = some .erlischt ↔ g = false := by
  cases g <;> simp [verwalterwechsel, h]

/-! ## Beispiele -/

example : zulassbar ⟨2026, 1, 1⟩ .gemeinde .eigenjagd true = some true ∧
    zulassbar ⟨2026, 1, 1⟩ .gemeinde .gemeindejagd true = some false ∧
    zulassbar ⟨2026, 1, 1⟩ .agrargemeinschaftOderAndere .gemeindejagd true = some true ∧
    zulassbar ⟨2026, 1, 1⟩ .agrargemeinschaftOderAndere .eigenjagd false = some false ∧
    zulassbar ⟨2015, 2, 5⟩ .gemeinde .eigenjagd true = none ∧
    verwalterGeeignet true 5 = true ∧ verwalterGeeignet true 4 = false ∧ verwalterGeeignet false 9 = false ∧
    solidarhaftung ⟨2026, 1, 1⟩ .gemeindejagd = some .ja ∧ solidarhaftung ⟨2026, 1, 1⟩ .eigenjagd = some .offen ∧
    solidarhaftung ⟨2015, 2, 5⟩ .gemeindejagd = none ∧
    ausscheidenAngezeigt ⟨2026, 1, 1⟩ .gemeindejagd true true = some .ja ∧
    ausscheidenAngezeigt ⟨2026, 1, 1⟩ .gemeindejagd true false = some .nein ∧
    ausscheidenAngezeigt ⟨2026, 1, 1⟩ .gemeindejagd false true = some .nein ∧
    ausscheidenAngezeigt ⟨2026, 1, 1⟩ .eigenjagd false false = some .offen ∧
    ausgeschiedenHaftet ⟨2026, 1, 1⟩ .eigenjagd false = some .offen ∧
    ausscheidenAngezeigt ⟨2015, 2, 5⟩ .gemeindejagd true true = none := by decide

example : verwalterwechsel ⟨2026, 1, 1⟩ false = some .erlischt :=
  (neuer_verwalter_nur_mit_voraussetzungen _ (by decide) _).2 rfl
example : verwalterwechsel ⟨2026, 1, 1⟩ true = some .bestellen := by decide

example :
    auswechslung ⟨2026, 1, 1⟩ false .erteilt .erteilt = some .wirksam ∧
    auswechslung ⟨2026, 1, 1⟩ false .erteilt .versagt = some .pachtErlischt ∧
    auswechslung ⟨2026, 1, 1⟩ false .versagt .ausstehend = some .pachtErlischt ∧
    auswechslung ⟨2026, 1, 1⟩ false .erteilt .ausstehend = some .schwebend ∧
    auswechslung ⟨2026, 1, 1⟩ false .ausstehend .erteilt = some .schwebend ∧
    auswechslung ⟨2026, 1, 1⟩ true .erteilt .erteilt = some .unzulaessig ∧
    auswechslung ⟨2015, 2, 5⟩ false .erteilt .erteilt = none := by decide

example : (false, Entscheidung.erteilt, Entscheidung.erteilt).1 = false :=
  (wirksam_nur_mit_beiden ⟨2026, 1, 1⟩ false .erteilt .erteilt (by decide)).1

example : ausgeschiedenHaftet ⟨2026, 1, 1⟩ .gemeindejagd false = some .ja := (haftung_bis_zur_genehmigung _ (by decide)).1

/-- Aufforderung Montag, 1. Juni 2026: Ein Monat endet am Mittwoch, 1. Juli. Aufforderung 1. August 2026: Ende Dienstag,
    1. September. Aufforderung 15. Juli 2026: rechnerisch Samstag, 15. August (Feiertag), verschoben auf Montag, 17. August. -/
example :
    aufwandersatzPflicht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 7, 1⟩) true = some .nein ∧
    aufwandersatzPflicht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 7, 2⟩) true = some .ja ∧
    aufwandersatzPflicht ⟨2026, 7, 15⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 8, 17⟩) true = some .nein ∧
    aufwandersatzPflicht ⟨2026, 7, 15⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 8, 18⟩) true = some .ja ∧
    aufwandersatzPflicht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ none true = some .ja ∧
    aufwandersatzPflicht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ none false = some .nein ∧
    aufwandersatzPflicht ⟨2024, 1, 15⟩ ⟨2024, 3, 1⟩ none true = some .offen ∧
    aufwandersatzPflicht ⟨2024, 1, 15⟩ ⟨2024, 3, 1⟩ none false = some .nein ∧
    aufwandersatzPflicht ⟨2024, 1, 1⟩ ⟨2024, 2, 5⟩ none true = none ∧
    aufwandersatzPflicht ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ none true = none := by decide +kernel

end AustrianLawLean.StmkJagdG.Pachtbindung
