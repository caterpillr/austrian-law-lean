import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Jagdgesetz 2004: Anordnungen gegen Wildschäden und Entnahme von Wölfen (§§ 52, 52b, 52c, 52d)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Tiroler Jagdgesetz 2004 (Gesetzesnummer 10000088): § 52
(`LTI40053954`, ab 1. April 2026), § 52b (`LTI40053962`, ab 1. April 2026), § 52c (`LTI40053963`, ab 1. April 2026), § 52d
(`LTI40053956`, ab 1. April 2026). Frühere Fassungen: § 52 `LTI40051043` (bis 31. März 2026: Vorbehalt nur für § 52a), § 52b
`LTI40037587` (bis 31. März 2026: Rabenkrähen, Meldung beim Bezirk; die Wolfsentnahme ohne Verordnung gab es dort nicht).

Zitate:
* **§ 52 Abs 2 Satz 1 (Auszug):** „Bei Auftreten waldgefährdender Wildschäden kann die Bezirksverwaltungsbehörde dem
  Jagdausübungsberechtigten anstelle der Erteilung eines Auftrages nach Abs. 1 oder zusätzlich zu einem solchen Auftrag“
* **§ 52 Abs 4 Satz 3:** „Maßnahmen nach Abs. 2 lit. c dürfen nur vorgeschrieben werden, wenn sich die nach Abs. 1 oder Abs. 2
  lit. a oder b vorgeschriebenen Maßnahmen innerhalb eines Zeitraumes von vier Jahren als unzureichend erwiesen haben.“
* **§ 52 Abs 4 Satz 2:** „Maßnahmen nach Abs. 2 lit. b sind in jenen Fällen vorzuschreiben, in denen die aufgetretenen
  Wildschäden auf die ungünstige Lage einer Fütterungsanlage oder auf das Fehlen einer Fütterung zurückzuführen sind.“
* **§ 52 Abs 5 Satz 1:** „Die Entfernung von Fütterungsanlagen im Sinn des Abs. 2 lit. b ist vom Grundeigentümer zu dulden.“
* **§ 52b Abs 1 (Auszug):** „ist zulässig, sofern durch den Wolf das Leben oder die Gesundheit der in einem nach § 4a des Tiroler
  Almschutzgesetzes ausgewiesenen Alpschutzgebiet oder auf einer landwirtschaftlichen Weidefläche gehaltenen landwirtschaftlichen
  Nutztiere gegenwärtig gefährdet oder unmittelbar bedroht ist.“
* **§ 52b Abs 5 letzter Satz:** „Eine Verständigung nach Abs. 3 gilt im Zeitpunkt des Aktenvermerks als bewirkt, ungeachtet
  dessen, ob sie alle Jagdausübungsberechtigten und Jagdschutzorgane erhalten haben.“
* **§ 52b Abs 9 Satz 1:** „Entnahmen nach Abs. 1 und 2 sind zu dokumentieren und der Landesregierung unverzüglich, längstens
  binnen 24 Stunden zu melden.“
* **§ 52c Abs 4 Satz 1:** „Der Jagdausübungsberechtigte hat der Landesregierung die aufgrund von Verordnungen nach Abs. 1
  getätigten Abschüsse binnen zehn Tagen über die Jagd- und Fischereianwendung Tirol (JAFAT) zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 52, 52b, 52c und 52d gelten in der modellierten Fassung ab 1. April 2026 (LGBl Nr 17/2026). § 69 Abs 9 lässt ältere
Verordnungen der Bezirksverwaltungsbehörden nach § 52b Abs 1 außer Kraft treten. Vor dem 1. April 2026: `none`. Die Hilfsprädikate `antragsberechtigt` und
`befugt` und die Datumsrechnung `beiratFristende` haben keinen Stichtag; sie gehören zur selben Fassung. Die Unterbrechungen
der Fristen im Frühjahr 2020 (COVID-19-VwBG) spielen daher keine Rolle.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Tir §52"`, Vwgh: 17 Treffer, `"§52b"` Vfgh: 0 Treffer), 28. Dezember 2026.
Alle gelesenen Rechtssätze ergingen zu früheren Fassungen.
* VwGH 2011/03/0177 vom 18. September 2013 (`ECLI:AT:VWGH:2013:2011030177.X05`): Maßnahmen nach § 52 dürfen nur erlassen
  werden, wenn die Voraussetzungen vorliegen und von der Behörde geprüft wurden.
* VwGH 2003/03/0184 vom 4. Mai 2006 (`ECLI:AT:VWGH:2006:2003030184.X01`), zum Jagdgesetz 1983 (dort ‚Auflassung von
  Futterplätzen‘, Abs 4 Satz 2 wie heute): Daraus folge, dass die Auflassung nur angeordnet werden darf, wenn die Wildschäden
  auf die ungünstige Lage des Futterplatzes zurückzuführen sind. Weil der Satz zur früheren Fassung erging, führt das Modell die
  Auflassung ohne festgestellte ungünstige Lage als `offen` (`massnahmeZulaessig`, `.auflassung`).
* VwGH 92/03/0266 vom 15. Juni 1994 (`ECLI:AT:VWGH:1994:1992030266.X01`), zum Jagdgesetz 1983: Es kommt auf die im
  Zeitpunkt des Bescheids aufgetretenen Wildschäden an, auch wenn sie ein früherer Pächter verursacht hat.
* VwGH Ra 2017/03/0104 vom 19. Juni 2018 (`ECLI:AT:VWGH:2018:RA2017030104.L03`): Die Voraussetzungen der Vogelschutzrichtlinie
  in § 52 Abs 1 sind eine unionsrechtliche Schadensumschreibung; der Begriff ‚Wildschäden‘ dort ist durch § 2 Abs 7 nicht
  eingeschränkt.

## Befunde

* **Akute Wolfsgefahr braucht keine Verständigung:** Die Entnahme nach Abs 1 hängt nur an der gegenwärtigen Gefahr auf
  Weide oder Alpschutzgebiet; Schadereignis, Verständigung und Verordnung spielen dort keine Rolle (`akut_ohne_verstaendigung`).
* **Wildzaun nie ohne erwiesene Unzulänglichkeit:** Haben sich die anderen Maßnahmen nicht als unzureichend erwiesen, ist der Zaunauftrag
  unzulässig, gleich wie die übrigen Voraussetzungen ausgehen (`zaun_nie_ohne_unzulaenglichkeit`).
* **Eine Verordnung nach § 52a sperrt die Entnahme nach einem Ereignis (Abs 2):** (`verordnung_sperrt_abs2`).

## Nicht modelliert

* § 52 Abs 1a (Tierkrankheiten), Abs 6 und 7 (Mitteilung an die Landwirtschaftskammer, Beschwerde), Abs 1 lit b und c,
  Abs 5 Satz 2 (sinngemäße Anwendung des § 43 Abs 2).
* § 52a (besondere Verordnungen über Bären, Wölfe, Luchse, Goldschakale): Ermächtigung der Landesregierung; ihre Meldefristen.
* § 52b Abs 3, 4, 6 und 7 (Inhalt der Verständigung und Bekanntmachung, Auftrag an Personen), Abs 10, § 52c Abs 1 bis 3 und 5,
  § 52d Abs 1 bis 3. Die zugelassenen Methoden (Abs 8) sind eine Wertung.
* Ob ein Schad- oder Risikoereignis vorliegt und ob „keine andere zufriedenstellende Lösung“ besteht (Wertungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 52b bis 52d Tiroler Jagdgesetz 2004 | `akut_ohne_verstaendigung`, `zaun_nie_ohne_unzulaenglichkeit`

namespace AustrianLawLean.TirJagdG.Verhuetung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- §§ 52 bis 52d in der Fassung LGBl Nr 17/2026. -/
def beginn : Datum := ⟨2026, 4, 1⟩

/-! ## Abschuss (§ 52 Abs 1) -/

/-- @key 10000088/p52/abs1
    @nicht-modelliert 10000088/p52/abs1a: Maßnahmen gegen Tierkrankheiten, anderer Gegenstand als Wildschäden.
    @nicht-modelliert 10000088/p52/abs6: Mitteilung an die Landwirtschaftskammer.
    @nicht-modelliert 10000088/p52/abs7: Zustellung an die Landwirtschaftskammer und deren Beschwerde.
    Muss die Bezirksverwaltungsbehörde Abschüsse vorschreiben („hat … vorzuschreiben“)? Notwendig zur
    Verhütung ernster Schäden bei Wildschäden, keine andere zufriedenstellende Lösung, und kein Fall des § 52a oder § 52b.
    Die Frage nach der Notwendigkeit und nach anderen Lösungen ist eine Wertung. `wildschadenAufgetreten` meint Wildschäden im
    unionsrechtlich weiten Sinn (VwGH Ra 2017/03/0104), nicht nur die des § 2 Abs 7. `none` vor dem 1. April 2026. -/
def abschussVorzuschreiben (am : Datum) (wildschadenAufgetreten fallBeiBaerWolfUsw : Bool)
    (notwendig keineAndereLoesung : Wertung) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <|
    (Wertung.ofBool wildschadenAufgetreten).und (Wertung.ofBool (!fallBeiBaerWolfUsw)) |>.und notwendig |>.und keineAndereLoesung

/-- Wer den Antrag nach § 52 Abs 1 stellen kann. -/
inductive Antragsteller where
  /-- Grundeigentümer. -/
  | grundeigentuemer
  /-- Teilwald- oder Einforstungsberechtigte, sonstige Nutzungsberechtigte. -/
  | berechtigte
  /-- Bezirksobmann des Fischereiverbandes oder Obmann der Bezirkslandwirtschaftskammer. -/
  | obmann
  /-- Sonst jemand. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 52 Abs 1: Ist jemand zum Antrag berechtigt? (Von Amts wegen kann die Behörde immer handeln.) -/
def antragsberechtigt : Antragsteller → Bool
  | .sonstige => false
  | _ => true

/-! ## Schutzmaßnahmen bei Waldgefährdung (§ 52 Abs 2 und 4) -/

/-- Maßnahmen des Abs 2. -/
inductive Massnahme where
  /-- lit a: Einzelschutz gefährdeter Forstpflanzen. -/
  | einzelschutz
  /-- lit b: Errichtung, Änderung oder Verlegung von Fütterungsanlagen. -/
  | fuetterung
  /-- lit b: Auflassung von Fütterungsanlagen; `unguenstigeLage`: die Schäden gehen auf die ungünstige Lage zurück. -/
  | auflassung (unguenstigeLage : Wertung)
  /-- lit c: Wildzäune. -/
  | wildzaun
  deriving DecidableEq, Repr

/-- @key 10000088/p52/abs4/satz3 Wildzäune (lit c) nur, wenn sich die vorgeschriebenen Maßnahmen nach Abs 1 oder Abs 2 lit a oder
    b **innerhalb** von vier Jahren als unzureichend erwiesen haben. `monate`: nach wie vielen Monaten sich das ergab, `none` gar
    nicht. **Lesart:** bis 48 Monate `ja`; später `offen`, weil der Satz auch als Beobachtungszeitraum gelesen werden kann. -/
def zaunVoraussetzung (am : Datum) (monate : Option Nat) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <| match monate with
    | none => .nein
    | some m => if m ≤ 48 then .ja else .offen

/-- @key 10000088/p52/abs2 @key 10000088/p52/abs4/satz1 Darf diese Maßnahme des Abs 2 vorgeschrieben werden? Bei
    waldgefährdenden Wildschäden (in Schutzwaldsanierungsgebieten auch, wenn das Sanierungsziel durch vermehrte Schäden
    gefährdet wird), soweit erforderlich und verhältnismäßig ohne unzumutbare Erschwerung der Bewirtschaftung (Abs 4 Satz 1,
    Wertung `verhaeltnismaessig`); Wildzäune zusätzlich nur nach `zaunVoraussetzung` (`monate`). Die Auflassung einer
    Fütterungsanlage ist ohne festgestellte ungünstige Lage `offen` (VwGH 2003/03/0184 zum Jagdgesetz 1983). `ja` heißt
    „zulässig“, nicht „geboten“. `none` vor dem 1. April 2026.
    @nicht-modelliert 10000088/p52/abs5/satz2: sinngemäße Anwendung des § 43 Abs 2 (Verfahren bei anderen Anlagen), nicht gelesen und nicht gerechnet. -/
def massnahmeZulaessig (am : Datum) (waldgefaehrdend schutzwaldsanierung sanierungszielGefaehrdet : Bool)
    (erforderlich verhaeltnismaessig : Wertung) (m : Massnahme) (monate : Option Nat) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <|
    let grund := ((Wertung.ofBool (waldgefaehrdend || (schutzwaldsanierung && sanierungszielGefaehrdet))).und
      erforderlich).und verhaeltnismaessig
    match m with
    | .wildzaun => grund.und ((zaunVoraussetzung am monate).getD .offen)
    | .auflassung lage => grund.und (match lage with | .ja => .ja | _ => .offen)
    | _ => grund

/-- @key 10000088/p52/abs4/satz2 Müssen Maßnahmen nach lit b vorgeschrieben werden? Wenn die Schäden auf die ungünstige Lage
    einer Fütterungsanlage oder das Fehlen einer Fütterung zurückgehen (`wegenFuetterung`). Die Pflicht besteht nur im Rahmen
    des Abs 2 (waldgefährdende Schäden oder gefährdetes Sanierungsziel, sonst `nein`), bei Erforderlichkeit (Abs 2) und
    Verhältnismäßigkeit (Abs 4 Satz 1). Geht der Schaden nicht auf die Fütterung zurück, sagt Satz 2 nichts (`offen`; die
    Ermächtigung des Abs 2 bleibt). -/
def fuetterungPflicht (am : Datum) (waldgefaehrdend schutzwaldsanierung sanierungszielGefaehrdet wegenFuetterung : Bool)
    (erforderlich verhaeltnismaessig : Wertung) : Option Wertung :=
  if Datum.lt am beginn then none
  else some <|
    if !(waldgefaehrdend || (schutzwaldsanierung && sanierungszielGefaehrdet)) then .nein
    else if wegenFuetterung then erforderlich.und verhaeltnismaessig
    else .offen

/-- @key 10000088/p52/abs5/satz1 Die Grundeigentümerin oder der Grundeigentümer hat die Entfernung einer Fütterungsanlage nach
    lit b zu dulden (ausgewiesen: Konstante ab dem Stichtag). -/
def duldungEntfernung (am : Datum) : Option Bool := if Datum.lt am beginn then none else some true

/-- @key 10000088/p52/abs3 Die längste Frist für die Stellungnahme des Bezirksjagdbeirats (Abs 3, „binnen längstens einer Woche“): eine Woche ab der
    Aufforderung, Ende nach § 33 Abs 2 AVG verschoben. Die Behörde kann eine kürzere Frist setzen. -/
def beiratFristende (aufforderung : Datum) : Datum := fristendeAvg33 (aufforderung.plusTage 7)

/-! ## Wolf ohne Verordnung (§ 52b Abs 1 und 2) -/

/-- Wer entnehmen darf (§ 52b Abs 1 und 2). -/
inductive Befugt where
  /-- Jagdausübungsberechtigte. -/
  | jagdausuebungsberechtigt
  /-- Jagdschutzorgane. -/
  | jagdschutzorgan
  /-- Gültige Tiroler Jagdkarte und ganzjährige Jagderlaubnis. -/
  | karteUndJahreserlaubnis
  /-- Sonst jemand. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 52b Abs 1: Der Personenkreis. -/
def befugt : Befugt → Bool
  | .sonstige => false
  | _ => true

/-- @key 10000088/p52b/abs1
    @nicht-modelliert 10000088/p52b/abs3: Voraussetzungen und Inhalt der Verständigung durch die Landesregierung; ob verständigt wurde, ist Eingabe.
    @nicht-modelliert 10000088/p52b/abs4: Gründe der Bekanntmachung; ob sie erfolgt ist, ist Eingabe.
    @nicht-modelliert 10000088/p52b/abs5: Form und Bewirken der Verständigung.
    @nicht-modelliert 10000088/p52b/abs6: Information weiterer Jagdkartenbesitzer.
    @nicht-modelliert 10000088/p52b/abs7: Beauftragung einzelner Personen durch Bescheid.
    @nicht-modelliert 10000088/p52b/abs8: zugelassene Methoden; als Wertung eingegeben.
    @nicht-modelliert 10000088/p52b/abs10: Überwachung durch die Landesregierung.
    Entnahme bei gegenwärtiger Gefahr: Leben oder Gesundheit landwirtschaftlicher Nutztiere im
    Alpschutzgebiet oder auf einer landwirtschaftlichen Weidefläche gegenwärtig gefährdet oder unmittelbar bedroht. Die
    zugelassenen Methoden (Abs 8) sind eine Wertung. `none` vor dem 1. April 2026. -/
def entnahmeAkut (am : Datum) (wer : Befugt) (aufWeideOderAlpschutz gefaehrdet : Bool) (methodeZugelassen : Wertung) :
    Option Wertung :=
  if Datum.lt am beginn then none
  else some ((Wertung.ofBool (befugt wer && aufWeideOderAlpschutz && gefaehrdet)).und methodeZugelassen)

/-- Ein Schad- oder Risikoereignis und die Lage danach. -/
structure Ereignis where
  /-- Tag des Ereignisses. -/
  tag : Datum
  /-- Der Wolf hält sich im Jagdgebiet des Ereignisses oder in einem ganz oder teilweise im Radius von zehn Kilometern gelegenen
      auf (Umgebung). -/
  wolfInUmgebung : Bool
  /-- Die Landesregierung hat verständigt (Aktenvermerk). -/
  verstaendigt : Bool
  /-- Die Landesregierung hat die Entnahme für beendet bekanntgemacht. -/
  bekanntmachung : Bool
  deriving DecidableEq, Repr

/-- @key 10000088/p52b/abs2 Entnahme nach einem Ereignis: keine Verordnung nach § 52a Abs 1 zur Wolfsentnahme für die
    betreffenden Jagdgebiete, Wolf binnen acht Wochen in der Umgebung, Verständigung und keine Bekanntmachung. **Lesart:** Die acht
    Wochen enden rechnerisch mit dem Ereignistag plus 56 Tagen; weil an die Frist eine Handlung geknüpft ist, ist ein Tag
    zwischen einem freien Fristende und dem nächsten Werktag `offen` (Verschiebung wie § 33 Abs 2 AVG, Gegenlesart: bloßer
    Zeitablauf). `none` vor dem 1. April 2026. -/
def entnahmeNachEreignis (am : Datum) (wer : Befugt) (verordnung52a : Bool) (e : Ereignis) (methodeZugelassen : Wertung) :
    Option Wertung :=
  if Datum.lt am beginn || Datum.lt e.tag beginn || Datum.lt am e.tag then none
  else some <|
    ((Wertung.ofBool (befugt wer && !verordnung52a && e.wolfInUmgebung && e.verstaendigt && !e.bekanntmachung)).und
      (rechtzeitigMitOderOhneVerschiebung (e.tag.plusTage 56) am)).und methodeZugelassen

/-- @key 10000088/p52b/abs9 Ist die Entnahme rechtzeitig gemeldet (erster Wert) und das Tier rechtzeitig übergeben
    (zweiter)? Beides „unverzüglich, längstens“ binnen 24 Stunden bzw. 72 Stunden ab Meldung: Über der Höchstfrist `nein`,
    sonst `offen`, weil „unverzüglich“ keine Zahl hat. `none` vor dem 1. April 2026. -/
def meldungUndUebergabe (am : Datum) (stundenBisMeldung stundenAbMeldungBisUebergabe : Nat) : Option (Wertung × Wertung) :=
  if Datum.lt am beginn then none
  else some (if stundenBisMeldung ≤ 24 then .offen else .nein,
    if stundenAbMeldungBisUebergabe ≤ 72 then .offen else .nein)

/-- @key 10000088/p52c/abs4/satz1 @key 10000088/p52d/abs4/satz1
    @nicht-modelliert 10000088/p52c/abs1: Verordnungsermächtigung.
    @nicht-modelliert 10000088/p52c/abs2: Verhältnis der Verordnung zur naturschutzrechtlichen Bewilligung.
    @nicht-modelliert 10000088/p52c/abs3: verbotene Abschussmittel.
    @nicht-modelliert 10000088/p52c/abs5: Bestandserhebung der Behörde.
    @nicht-modelliert 10000088/p52d/abs1: Verordnungsermächtigung.
    @nicht-modelliert 10000088/p52d/abs2: Vergrämung und Verhältnis zum Naturschutzrecht.
    @nicht-modelliert 10000088/p52d/abs3: verbotene Abschussmittel.
    @nicht-modelliert 10000088/p52c/abs4/satz2: jährlicher Bericht der Landesregierung.
    @nicht-modelliert 10000088/p52d/abs4/satz2: jährlicher Bericht der Landesregierung.
    Ist ein Abschuss nach einer Verordnung zu Kormoranen, Gänsesägern,
    Reihern (§ 52c) oder Rabenkrähen (§ 52d) rechtzeitig gemeldet? Binnen zehn Tagen; ob ein Fristende an einem freien Tag auf den
    nächsten Werktag rückt, ist offen. `none` vor dem 1. April 2026. -/
def abschussMeldung (abschuss gemeldet : Datum) : Option Wertung :=
  if Datum.lt abschuss beginn || Datum.lt gemeldet abschuss then none
  else some (rechtzeitigMitOderOhneVerschiebung (abschuss.plusTage 10) gemeldet)

/-! ## Sätze -/

/-- Die akute Entnahme hängt nicht am Ereignis: Auch ohne jede Verständigung ist sie bei Gefahr auf der Weide zulässig, soweit die
    Methode zugelassen ist. -/
theorem akut_ohne_verstaendigung (am : Datum) (h : Datum.lt am beginn = false) (wer : Befugt) (hw : befugt wer = true)
    (m : Wertung) : entnahmeAkut am wer true true m = some m := by
  cases m <;> simp [entnahmeAkut, h, hw] <;> decide

/-- Eine Verordnung nach § 52a sperrt die Entnahme nach einem Ereignis (Abs 2). -/
theorem verordnung_sperrt_abs2 (am : Datum) (e : Ereignis) (wer : Befugt) (w : Wertung)
    (h : entnahmeNachEreignis am wer true e .ja = some w) : w = .nein := by
  unfold entnahmeNachEreignis at h
  split at h
  · simp at h
  · have hc : (befugt wer && !true && e.wolfInUmgebung && e.verstaendigt && !e.bekanntmachung) = false := by simp
    rw [hc] at h
    rw [← Option.some.inj h]
    cases rechtzeitigMitOderOhneVerschiebung (e.tag.plusTage 56) am <;> rfl

/-- Ohne nachgewiesene Unzulänglichkeit der anderen Maßnahmen ist ein Wildzaunauftrag nie zulässig, gleich wie die übrigen
    Voraussetzungen ausgehen. -/
theorem zaun_nie_ohne_unzulaenglichkeit (am : Datum) (h : Datum.lt am beginn = false) (w s z : Bool) (e v : Wertung) :
    massnahmeZulaessig am w s z e v .wildzaun none = some .nein := by
  simp only [massnahmeZulaessig, zaunVoraussetzung, h, Bool.false_eq_true, ↓reduceIte, Option.getD_some]
  cases (w || (s && z)) <;> cases e <;> cases v <;> rfl

/-! ## Beispiele -/

example : abschussVorzuschreiben ⟨2026, 5, 1⟩ true false .ja .ja = some .ja ∧
    abschussVorzuschreiben ⟨2026, 5, 1⟩ true true .ja .ja = some .nein ∧
    abschussVorzuschreiben ⟨2026, 5, 1⟩ false false .ja .ja = some .nein ∧
    abschussVorzuschreiben ⟨2026, 5, 1⟩ true false .offen .ja = some .offen ∧
    abschussVorzuschreiben ⟨2026, 3, 31⟩ true false .ja .ja = none ∧
    antragsberechtigt .grundeigentuemer = true ∧ antragsberechtigt .obmann = true ∧ antragsberechtigt .berechtigte = true ∧
    antragsberechtigt .sonstige = false := by decide

example : massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja .einzelschutz none = some .ja ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ false true true .ja .ja .fuetterung none = some .ja ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ false true false .ja .ja .einzelschutz none = some .nein ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ false false true .ja .ja .einzelschutz none = some .nein ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .nein .einzelschutz none = some .nein ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja .wildzaun (some 48) = some .ja ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja .wildzaun (some 49) = some .offen ∧
    massnahmeZulaessig ⟨2026, 3, 1⟩ true false false .ja .ja .einzelschutz none = none ∧
    zaunVoraussetzung ⟨2026, 5, 1⟩ (some 48) = some .ja ∧ zaunVoraussetzung ⟨2026, 5, 1⟩ (some 49) = some .offen ∧
    zaunVoraussetzung ⟨2026, 3, 1⟩ none = none ∧
    fuetterungPflicht ⟨2026, 5, 1⟩ true false false true .ja .ja = some .ja ∧
    fuetterungPflicht ⟨2026, 5, 1⟩ true false false false .ja .ja = some .offen ∧
    fuetterungPflicht ⟨2026, 5, 1⟩ false true false true .ja .ja = some .nein ∧
    fuetterungPflicht ⟨2026, 5, 1⟩ false true true true .ja .ja = some .ja ∧
    fuetterungPflicht ⟨2026, 5, 1⟩ true false false true .nein .ja = some .nein ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja (.auflassung .ja) none = some .ja ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja (.auflassung .nein) none = some .offen ∧
    massnahmeZulaessig ⟨2026, 5, 1⟩ false false false .ja .ja (.auflassung .ja) none = some .nein ∧
    duldungEntfernung ⟨2026, 5, 1⟩ = some true ∧ duldungEntfernung ⟨2026, 3, 1⟩ = none := by decide

example : massnahmeZulaessig ⟨2026, 5, 1⟩ true false false .ja .ja .wildzaun none = some .nein :=
  zaun_nie_ohne_unzulaenglichkeit _ (by decide) _ _ _ _ _

/-- Aufforderung am Freitag, 1. Mai 2026 (Staatsfeiertag): die Woche endet am Freitag, 8. Mai. Aufforderung Samstag, 2. Mai:
    rechnerisch Samstag, 9. Mai, verschoben auf Montag, 11. Mai. -/
example : beiratFristende ⟨2026, 5, 1⟩ = ⟨2026, 5, 8⟩ ∧ beiratFristende ⟨2026, 5, 2⟩ = ⟨2026, 5, 11⟩ := by decide +kernel

/-- Ein Ereignis am 1. Mai 2026: der letzte Tag der acht Wochen ist der 26. Juni. -/
def musterEreignis : Ereignis := ⟨⟨2026, 5, 1⟩, true, true, false⟩

example :
    entnahmeNachEreignis ⟨2026, 6, 26⟩ .jagdschutzorgan false musterEreignis .ja = some .ja ∧
    entnahmeNachEreignis ⟨2026, 6, 27⟩ .jagdschutzorgan false musterEreignis .ja = some .nein ∧
    entnahmeNachEreignis ⟨2026, 5, 2⟩ .jagdschutzorgan false { musterEreignis with verstaendigt := false } .ja = some .nein ∧
    entnahmeNachEreignis ⟨2026, 5, 2⟩ .jagdschutzorgan false { musterEreignis with bekanntmachung := true } .ja = some .nein ∧
    entnahmeNachEreignis ⟨2026, 5, 2⟩ .jagdschutzorgan false { musterEreignis with wolfInUmgebung := false } .ja = some .nein ∧
    entnahmeNachEreignis ⟨2026, 5, 2⟩ .sonstige false musterEreignis .ja = some .nein ∧
    entnahmeNachEreignis ⟨2026, 5, 2⟩ .karteUndJahreserlaubnis false musterEreignis .offen = some .offen ∧
    entnahmeNachEreignis ⟨2026, 4, 30⟩ .jagdschutzorgan false musterEreignis .ja = none := by decide +kernel

example : entnahmeAkut ⟨2026, 5, 2⟩ .jagdschutzorgan true true .ja = some .ja ∧
    entnahmeAkut ⟨2026, 5, 2⟩ .jagdschutzorgan false true .ja = some .nein ∧
    entnahmeAkut ⟨2026, 5, 2⟩ .jagdschutzorgan true false .ja = some .nein ∧
    entnahmeAkut ⟨2026, 5, 2⟩ .sonstige true true .ja = some .nein ∧
    entnahmeAkut ⟨2026, 3, 31⟩ .jagdschutzorgan true true .ja = none := by decide

example : entnahmeAkut ⟨2026, 5, 2⟩ .jagdausuebungsberechtigt true true .offen = some .offen :=
  akut_ohne_verstaendigung _ (by decide) _ (by decide) _
example (w : Wertung) (h : entnahmeNachEreignis ⟨2026, 5, 2⟩ .jagdschutzorgan true musterEreignis .ja = some w) : w = .nein :=
  verordnung_sperrt_abs2 _ _ _ _ h

example : meldungUndUebergabe ⟨2026, 5, 1⟩ 24 72 = some (.offen, .offen) ∧
    meldungUndUebergabe ⟨2026, 5, 1⟩ 25 73 = some (.nein, .nein) ∧ meldungUndUebergabe ⟨2026, 3, 1⟩ 1 1 = none := by decide

/-- Ereignis am Samstag, 2. Mai 2026: der 56. Tag ist Samstag, 27. Juni; am Montag, 29. Juni, ist es offen. -/
example :
    entnahmeNachEreignis ⟨2026, 6, 29⟩ .jagdschutzorgan false { musterEreignis with tag := ⟨2026, 5, 2⟩ } .ja = some .offen ∧
    entnahmeNachEreignis ⟨2026, 6, 30⟩ .jagdschutzorgan false { musterEreignis with tag := ⟨2026, 5, 2⟩ } .ja = some .nein := by
  decide +kernel

/-- Abschuss am Dienstag, 5. Mai 2026: Fristende Freitag, 15. Mai. Abschuss am Mittwoch, 6. Mai: rechnerisch Samstag, 16. Mai;
    am Montag, 18. Mai, ist es offen. -/
example : abschussMeldung ⟨2026, 5, 5⟩ ⟨2026, 5, 15⟩ = some .ja ∧ abschussMeldung ⟨2026, 5, 5⟩ ⟨2026, 5, 16⟩ = some .nein ∧
    abschussMeldung ⟨2026, 5, 6⟩ ⟨2026, 5, 18⟩ = some .offen ∧ abschussMeldung ⟨2026, 3, 30⟩ ⟨2026, 4, 2⟩ = none := by
  decide +kernel

end AustrianLawLean.TirJagdG.Verhuetung
