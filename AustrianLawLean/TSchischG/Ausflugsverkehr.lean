import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.TSchischG.Vorbehalt

/-!
# Tiroler Schischulgesetz 1995: Ausflugsverkehr aus anderen Ländern und Staaten (§§ 4a, 4b, 51a)

KOPF-PLATZHALTER

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TSchischG.Ausflugsverkehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zulässigkeit (§ 4a Abs 1 bis 3) -/

/-- § 4a Abs 1 lit c: wo die Gäste aufgenommen wurden. -/
inductive Aufnahme where
  /-- Z 1: im Land oder Staat, aus dem der Ausflugsverkehr kommt. -/
  | imHerkunftsland
  /-- Z 2: in dem in der Meldung angegebenen Schischulgebiet. -/
  | imGemeldetenGebiet
  /-- Weder Z 1 noch Z 2. -/
  | anderswo
  deriving DecidableEq, Repr

/-- § 4a Abs 1 lit c. -/
def Aufnahme.zulaessig : Aufnahme → Bool
  | .imHerkunftsland | .imGemeldetenGebiet => true
  | .anderswo => false

/-- § 4a Abs 1 letzter Satz: die Berufsausübung in einem Land oder Staat, das die Tätigkeit ohne fachliche Befähigung erlaubt, gemessen in
    Monaten innerhalb der letzten zehn Jahre. -/
structure Vorpraxis where
  /-- Die Monate der Ausübung insgesamt. -/
  monateInZehnJahren : Nat
  /-- Die längste ununterbrochene Zeit der Ausübung in Monaten. -/
  laengsteStreckeMonate : Nat
  deriving DecidableEq, Repr

/-- § 4a Abs 1 letzter Satz: „zumindest ein Jahr lang“. Ein ununterbrochenes Jahr genügt, weniger als zwölf Monate insgesamt genügen nicht. Ob
    zusammengestückelte Monate „ein Jahr lang“ sind, sagt der Text nicht (**Lesart**: offen). -/
def Vorpraxis.einJahrLang (v : Vorpraxis) : Wertung :=
  if 12 ≤ v.laengsteStreckeMonate then .ja
  else if v.monateInZehnJahren < 12 then .nein
  else .offen

/-- Ein Ausflugsverkehr. Alle Tatsachen sind Pflichtfelder, die Wertungen haben die Voreinstellung `offen`. -/
structure Einsatz where
  /-- § 4a Abs 1 lit a: vorübergehend und gelegentlich (nach Dauer, Häufigkeit, Regelmäßigkeit und Kontinuität der Aufenthalte). -/
  voruebergehendUndGelegentlich : Wertung := .offen
  /-- § 4a Abs 1 lit b: eine ausreichende Haftpflichtversicherung, deren räumlicher Geltungsbereich Tirol einschließt. -/
  haftpflichtMitTirol : Bool
  /-- Ob eine Schischule (statt eines Schilehrers für sich) den Ausflugsverkehr ausübt. -/
  alsSchischule : Bool
  /-- § 4a Abs 1 lit b: die Versicherung der Schischule umfasst auch die eingesetzten Lehrkräfte. -/
  haftpflichtMitLehrkraeften : Bool
  /-- § 4a Abs 1 lit c. -/
  aufnahme : Aufnahme
  /-- § 4a Abs 1 letzter Satz: das Recht des Herkunftslandes erlaubt die Tätigkeit auch ohne eine bestimmte fachliche Befähigung. -/
  herkunftOhneBefaehigung : Bool
  /-- § 4a Abs 1 letzter Satz: die Vorpraxis; nur dort bedeutsam. -/
  vorpraxis : Vorpraxis
  /-- § 4a Abs 3: die Ausbildung vermittelt die für die Sicherheit unbedingt erforderlichen Kenntnisse und Fertigkeiten. -/
  fachlichBefaehigt : Wertung := .offen
  /-- § 4a Abs 2 lit b: die unbedingt erforderlichen Kenntnisse der deutschen Sprache. -/
  deutschAusreichend : Wertung := .offen
  deriving Repr

/-- § 4a Abs 1 lit b: die Versicherung schließt Tirol ein und umfasst bei einer Schischule auch die Lehrkräfte. -/
def Einsatz.versichert (e : Einsatz) : Bool :=
  e.haftpflichtMitTirol && (!e.alsSchischule || e.haftpflichtMitLehrkraeften)

/-- § 4a Abs 1 letzter Satz als Wertung: nur bei einer Herkunft ohne Befähigungserfordernis ist die Vorpraxis verlangt. -/
def Einsatz.vorpraxisErfuellt (e : Einsatz) : Wertung :=
  if e.herkunftOhneBefaehigung then e.vorpraxis.einJahrLang else .ja

/-- § 4a Abs 1 und 2: ob der Ausflugsverkehr zulässig ist. Alle Voraussetzungen treten zusammen; eine feststehende Verneinung geht einer
    offenen Wertung vor. Die Meldung (§ 4a Abs 4) ist eine eigene Pflicht und steht in `meldungRechtzeitig`; der Text macht die Zulässigkeit
    nicht ausdrücklich von ihr abhängig (**Lesart**); ohne sie ist die Tätigkeit nach § 57 Abs 1 lit i strafbar (`Pflichten.tatbestandLitI`). -/
def Einsatz.zulaessig (e : Einsatz) : Wertung :=
  Wertung.und (Wertung.ofBool (e.versichert && e.aufnahme.zulaessig))
    (Wertung.und e.voruebergehendUndGelegentlich
      (Wertung.und e.vorpraxisErfuellt (Wertung.und e.fachlichBefaehigt e.deutschAusreichend)))

/-- Ohne Haftpflichtversicherung mit Deckung in Tirol ist der Ausflugsverkehr nicht zulässig, gleich wie die Wertungen ausgehen. -/
theorem ohne_versicherung_unzulaessig (e : Einsatz) (h : e.haftpflichtMitTirol = false) : e.zulaessig = .nein := by
  unfold Einsatz.zulaessig Einsatz.versichert
  rw [h]
  cases e.voruebergehendUndGelegentlich <;> cases e.vorpraxisErfuellt <;> cases e.fachlichBefaehigt <;> cases e.deutschAusreichend <;> rfl

/-- Gäste, die weder im Herkunftsland noch im gemeldeten Gebiet aufgenommen wurden, machen den Ausflugsverkehr unzulässig. -/
theorem anderswo_aufgenommen_unzulaessig (e : Einsatz) (h : e.aufnahme = .anderswo) : e.zulaessig = .nein := by
  unfold Einsatz.zulaessig
  rw [h]
  simp only [Aufnahme.zulaessig, Bool.and_false]
  cases e.voruebergehendUndGelegentlich <;> cases e.vorpraxisErfuellt <;> cases e.fachlichBefaehigt <;> cases e.deutschAusreichend <;> rfl

/-- Bei einer Schischule genügt die Versicherung des Betriebes ohne die Lehrkräfte nicht; bei einem Schilehrer für sich ist das Feld unerheblich. -/
theorem lehrkraefte_nur_bei_schischule (e : Einsatz) (hv : e.haftpflichtMitTirol = true) (hl : e.haftpflichtMitLehrkraeften = false) :
    e.versichert = !e.alsSchischule := by
  simp [Einsatz.versichert, hv, hl]

/-- Ein Muster: eine versicherte Schischule aus einem Land mit Befähigungserfordernis, Gäste im Herkunftsland aufgenommen, alle Wertungen bejaht. -/
def musterEinsatz : Einsatz :=
  { voruebergehendUndGelegentlich := .ja, haftpflichtMitTirol := true, alsSchischule := true, haftpflichtMitLehrkraeften := true,
    aufnahme := .imHerkunftsland, herkunftOhneBefaehigung := false, vorpraxis := { monateInZehnJahren := 0, laengsteStreckeMonate := 0 },
    fachlichBefaehigt := .ja, deutschAusreichend := .ja }

example : musterEinsatz.zulaessig = .ja := by decide
example : ({ musterEinsatz with herkunftOhneBefaehigung := true }).zulaessig = .nein := by decide
example : ({ musterEinsatz with herkunftOhneBefaehigung := true, vorpraxis := ⟨12, 12⟩ }).zulaessig = .ja := by decide
example : ({ musterEinsatz with herkunftOhneBefaehigung := true, vorpraxis := ⟨11, 11⟩ }).zulaessig = .nein := by decide
example : ({ musterEinsatz with herkunftOhneBefaehigung := true, vorpraxis := ⟨12, 6⟩ }).zulaessig = .offen := by decide
example : ({ musterEinsatz with haftpflichtMitTirol := false, fachlichBefaehigt := .offen }).zulaessig = .nein :=
  ohne_versicherung_unzulaessig _ rfl
example : ({ musterEinsatz with aufnahme := .anderswo }).zulaessig = .nein := anderswo_aufgenommen_unzulaessig _ rfl
example : ({ musterEinsatz with haftpflichtMitLehrkraeften := false }).versichert = false :=
  lehrkraefte_nur_bei_schischule _ rfl rfl
example : ({ musterEinsatz with haftpflichtMitLehrkraeften := false, alsSchischule := false }).versichert = true := by decide
example : ({ musterEinsatz with fachlichBefaehigt := .offen }).zulaessig = .offen := by decide

/-- § 3 Abs 1 und § 4a zusammen: die Zulässigkeit nach § 4a wird als Wertung „Ausflugsverkehr nach dem 2. Abschnitt“ in die Prüfung des
    Schischulvorbehalts eingesetzt. -/
def inVorbehalt (e : Einsatz) (p : TSchischG.Vorbehalt.Eingabe) : TSchischG.Vorbehalt.Eingabe :=
  { p with ausflugsverkehr := e.zulaessig }

/-! ## Die Meldung (§ 4a Abs 4, § 4b Abs 1 bis 1b) -/

/-- § 4a Abs 4 Satz 1: „spätestens drei Wochen vor der erstmaligen Aufnahme der Tätigkeit“: der 21. Tag vor der Aufnahme. -/
def meldeStichtag (aufnahme : Datum) : Nat := aufnahme.toTag - 21

/-- § 4a Abs 4 Satz 1: ob die Meldung rechtzeitig ist. Bis zum 21. Tag vor der Aufnahme ja. Fällt dieser Tag auf einen Samstag, Sonntag oder
    Feiertag, ist offen, ob eine Meldung bis zum nächsten Werktag noch genügt (rückwärts berechnete Frist, **Lesart**); später nein. -/
def meldungRechtzeitig (aufnahme meldung : Datum) : Wertung :=
  (Ende.aus (meldeStichtag aufnahme)
    (fristendeAvg33 (Datum.ofTag (meldeStichtag aufnahme))).toTag).rechtzeitig meldung.toTag

/- Aufnahme am Samstag, dem 9. Jänner 2027: der 21. Tag davor ist Samstag, der 19. Dezember 2026. -/
example : meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 19⟩ = .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 21⟩ = .offen := by decide +kernel
example : meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 22⟩ = .nein := by decide +kernel
/- Aufnahme am Montag, dem 11. Jänner 2027: der 21. Tag davor ist Montag, der 21. Dezember 2026. -/
example : meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2026, 12, 21⟩ = .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 1, 11⟩ ⟨2026, 12, 22⟩ = .nein := by decide +kernel

/-- § 4b Abs 1 und 1a: wie oft die Meldung zu wiederholen ist, in Monaten: jährlich, mit einem Europäischen Berufsausweis alle 18 Monate. -/
def wiederholungMonate (europaeischerBerufsausweis : Bool) : Nat :=
  if europaeischerBerufsausweis then 18 else 12

/-- § 4b Abs 1 und 1a: der Tag, an dem die Wiederholung der Meldung fällig wird: zwölf bzw. 18 Monate nach der letzten Meldung (**Lesart**: der Text
    sagt „jährlich“ und „alle 18 Monate“ ohne Anknüpfung; ein Kalenderjahr wäre die andere Lesart). -/
def naechsteMeldung (letzte : Datum) (eba : Bool) : Datum := letzte.plusMonate (wiederholungMonate eba)

example : naechsteMeldung ⟨2026, 12, 1⟩ false = ⟨2027, 12, 1⟩ := by decide +kernel
example : naechsteMeldung ⟨2026, 12, 1⟩ true = ⟨2028, 6, 1⟩ := by decide +kernel

/-- § 4b Abs 1b: eine beabsichtigte Änderung des Schischulgebiets ist „mindestens zwei Wochen im Vorhinein“ mitzuteilen (14 Tage). -/
def gebietswechselRechtzeitig (wechsel mitteilung : Datum) : Bool :=
  decide (mitteilung.toTag + 14 ≤ wechsel.toTag)

example : gebietswechselRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = true := by decide +kernel
example : gebietswechselRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 2⟩ = false := by decide +kernel

/-! ## Nachweise zur Meldung (§ 4a Abs 4) -/

/-- § 4a Abs 4: die Beilagen der Meldung. -/
inductive Beilage where
  /-- lit a: Bescheinigung der rechtmäßigen Niederlassung und dass die Berufsausübung nicht untersagt ist. -/
  | niederlassung
  /-- lit b: Nachweis über die Dauer der Berufsausübung (nur im Fall des Abs 1 letzter Satz). -/
  | dauerDerAusuebung
  /-- lit c: Bescheinigungen über die Ausbildung der eingesetzten Schilehrer. -/
  | ausbildung
  /-- § 4a Abs 4 vorletzter Absatz: der Europäische Berufsausweis. -/
  | europaeischerBerufsausweis
  deriving DecidableEq, Repr

/-- § 4a Abs 4 Satz 6 und 7: die anzuschließenden Beilagen. Mit Europäischem Berufsausweis bedarf es der Nachweise lit a bis c nicht; vorzulegen
    ist der Ausweis. -/
def beilagen (eba herkunftOhneBefaehigung : Bool) : List Beilage :=
  if eba then [.europaeischerBerufsausweis]
  else .niederlassung :: (if herkunftOhneBefaehigung then [.dauerDerAusuebung] else []) ++ [.ausbildung]

/-- Der Nachweis über die Dauer der Berufsausübung wird genau dann verlangt, wenn die Herkunft keine Befähigung fordert und kein Berufsausweis
    vorliegt. -/
theorem dauerNachweis_gdw (eba h : Bool) : Beilage.dauerDerAusuebung ∈ beilagen eba h ↔ eba = false ∧ h = true := by
  cases eba <;> cases h <;> decide

example : beilagen false true = [.niederlassung, .dauerDerAusuebung, .ausbildung] := by decide
example : beilagen false false = [.niederlassung, .ausbildung] := by decide
example : beilagen true true = [.europaeischerBerufsausweis] := by decide
example : Beilage.dauerDerAusuebung ∈ beilagen false true := (dauerNachweis_gdw _ _).2 ⟨rfl, rfl⟩

/-! ## Jahresbericht (§ 4b Abs 2) -/

/-- § 4b Abs 2: die Meldung „bis zum 31. Mai jeden Jahres“ betrifft den Zeitraum vom 1. Mai des Vorjahres bis zum 30. April. Eine Tätigkeit ab
    Mai gehört also in den Bericht des Folgejahres. -/
def berichtsjahr (taetigkeit : Datum) : Nat :=
  if 5 ≤ taetigkeit.monat then taetigkeit.jahr + 1 else taetigkeit.jahr

/-- § 4b Abs 2: der letzte Tag für den Bericht über eine Tätigkeit: der 31. Mai des Berichtsjahres, verschoben, wenn er auf einen Samstag,
    Sonntag oder Feiertag fällt (§ 33 Abs 2 AVG; **Lesart**, die Meldung geht an eine Körperschaft öffentlichen Rechts). -/
def berichtsFrist (taetigkeit : Datum) : Datum := fristendeAvg33 ⟨berichtsjahr taetigkeit, 5, 31⟩

/-- Die Tätigkeit liegt vor dem Berichtstermin: der 31. Mai des Berichtsjahres ist nach dem Tag der Tätigkeit. -/
theorem taetigkeit_vor_bericht (d : Datum) (hm : d.monat ≤ 12) :
    Datum.lt d ⟨berichtsjahr d, 5, 31⟩ = true := by
  unfold berichtsjahr
  split <;> simp [Datum.lt] <;> omega

example : berichtsjahr ⟨2027, 4, 30⟩ = 2027 := by decide
example : berichtsjahr ⟨2027, 5, 1⟩ = 2028 := by decide
example : berichtsFrist ⟨2027, 4, 30⟩ = ⟨2027, 5, 31⟩ := by decide +kernel
/- Der 31. Mai 2026 war ein Sonntag: die Frist endet am 1. Juni 2026. -/
example : berichtsFrist ⟨2026, 3, 1⟩ = ⟨2026, 6, 1⟩ := by decide +kernel
example : Datum.lt ⟨2027, 12, 31⟩ ⟨2028, 5, 31⟩ = true := taetigkeit_vor_bericht ⟨2027, 12, 31⟩ (by decide)

/-! ## Ausübung (§ 4b Abs 4) -/

/-- Die Lage einer Lehrkraft im Ausflugsverkehr. -/
structure Lehrkraft where
  /-- § 4b Abs 4 Satz 2: sie verfügt über die sicherheitsrelevanten Kenntnisse und Fertigkeiten einer Ausbildung auf Diplomniveau. -/
  diplomniveau : Wertung := .offen
  /-- § 4b Abs 4 lit a: ein solcherart qualifizierter Schilehrer befindet sich vor Ort. -/
  qualifizierterVorOrt : Bool
  /-- § 4b Abs 4 lit b: dieser nimmt die Aufsicht über die Pflichten nach § 8 Abs 4 und § 9 Abs 5 wahr. -/
  aufsichtWahrgenommen : Bool
  deriving Repr

/-- § 4b Abs 4: ob die Lehrkraft (fachlich befähigt nach § 4a Abs 2) die Tätigkeit ausüben darf. Ohne Diplomniveau nur mit Aufsicht vor Ort. -/
def Lehrkraft.darfAusueben (l : Lehrkraft) : Wertung :=
  Wertung.oder l.diplomniveau (Wertung.ofBool (l.qualifizierterVorOrt && l.aufsichtWahrgenommen))

/-- Mit wahrgenommener Aufsicht vor Ort kommt es auf das Diplomniveau nicht an. -/
theorem aufsicht_genuegt (l : Lehrkraft) (hv : l.qualifizierterVorOrt = true) (ha : l.aufsichtWahrgenommen = true) :
    l.darfAusueben = .ja := by
  unfold Lehrkraft.darfAusueben
  rw [hv, ha]; cases l.diplomniveau <;> rfl

example : ({ diplomniveau := .nein, qualifizierterVorOrt := true, aufsichtWahrgenommen := true } : Lehrkraft).darfAusueben = .ja :=
  aufsicht_genuegt _ rfl rfl
example : ({ diplomniveau := .nein, qualifizierterVorOrt := true, aufsichtWahrgenommen := false } : Lehrkraft).darfAusueben = .nein := by decide
example : ({ qualifizierterVorOrt := false, aufsichtWahrgenommen := false } : Lehrkraft).darfAusueben = .offen := by decide

/-! ## Unbefugte Erteilung (§ 51a) -/

/-- § 51a: was die Bezirksverwaltungsbehörde zu tun hat. -/
inductive Massnahme where
  /-- Wer ohne Berechtigung handelt, ist aufzufordern, den Betrieb bzw. Unterricht unverzüglich einzustellen. -/
  | aufforderung
  /-- Wird der Aufforderung nicht entsprochen, ist der Unterricht mit schriftlichem Bescheid zu untersagen. -/
  | untersagungsbescheid
  /-- § 51a ordnet nichts an (berechtigt, oder die Aufforderung wurde befolgt). -/
  | keine
  deriving DecidableEq, Repr

/-- § 51a: `berechtigt` nach § 3 oder §§ 4a und 4b; `befolgt` ist `none`, solange keine Aufforderung ergangen ist. -/
def massnahme51a (berechtigt : Bool) (befolgt : Option Bool) : Massnahme :=
  if berechtigt then .keine
  else match befolgt with
    | none => .aufforderung
    | some false => .untersagungsbescheid
    | some true => .keine

example : massnahme51a false none = .aufforderung := by decide
example : massnahme51a false (some false) = .untersagungsbescheid := by decide
example : massnahme51a false (some true) = .keine := by decide
example : massnahme51a true (some false) = .keine := by decide

/-! ## Strafbestimmung (§ 57 Abs 1 lit i, Abs 2) -/

/-- § 57 Abs 1 lit i: die Merkmale, an die die Strafdrohung für den Ausflugsverkehr anknüpft. -/
structure Pflichten where
  /-- Die Voraussetzungen nach § 4a Abs 1 oder 2 liegen vor (etwa `Einsatz.zulaessig`). -/
  voraussetzungen : Wertung := .offen
  /-- Eine fristgerechte vollständige Meldung nach § 4a Abs 4. -/
  meldungFristgerechtVollstaendig : Wertung := .offen
  /-- § 4a Abs 4 vierter Satz: Gäste werden in Tirol nur im angegebenen Schischulgebiet aufgenommen. -/
  nurImGemeldetenGebiet : Bool
  /-- Die Meldungen nach § 4b Abs 1, 1b und 2 sind erstattet, soweit sie fällig waren. -/
  folgemeldungen : Bool
  /-- Die Berufsbezeichnung ist nach § 4b Abs 3 zulässig. -/
  bezeichnungZulaessig : Wertung := .offen
  /-- Die nach § 4b Abs 4 erforderliche Aufsicht besteht (ist keine erforderlich, `ja`). -/
  aufsicht : Wertung := .offen
  /-- Die Gruppen sind nicht größer als nach § 8 Abs 4 zulässig. -/
  gruppenZulaessig : Wertung := .offen
  deriving Repr

/-- § 57 Abs 1 lit i: der Tatbestand ist erfüllt, wenn eines der Merkmale fehlt; `nein` nur, wenn alle vorliegen. -/
def Pflichten.tatbestandLitI (p : Pflichten) : Wertung :=
  Wertung.nicht (Wertung.und p.voraussetzungen (Wertung.und p.meldungFristgerechtVollstaendig
    (Wertung.und (Wertung.ofBool (p.nurImGemeldetenGebiet && p.folgemeldungen))
      (Wertung.und p.bezeichnungZulaessig (Wertung.und p.aufsicht p.gruppenZulaessig)))))

/-- Eine verspätete Meldung genügt für den Tatbestand, auch wenn die übrigen Merkmale offen sind. -/
theorem verspaetete_meldung_erfuellt (p : Pflichten) (h : p.meldungFristgerechtVollstaendig = .nein) : p.tatbestandLitI = .ja := by
  unfold Pflichten.tatbestandLitI
  rw [h]
  cases p.voraussetzungen <;> rfl

/-- § 57 Abs 1: die Geldstrafe beträgt bis zu 3 000 Euro (in Cent). -/
def strafrahmenZulaessig (cent : Nat) : Bool := decide (cent ≤ 300000)

/-- Muster: alle Pflichten erfüllt. -/
def musterPflichten : Pflichten :=
  { voraussetzungen := .ja, meldungFristgerechtVollstaendig := .ja, nurImGemeldetenGebiet := true, folgemeldungen := true,
    bezeichnungZulaessig := .ja, aufsicht := .ja, gruppenZulaessig := .ja }

example : musterPflichten.tatbestandLitI = .nein := by decide
example : ({ musterPflichten with meldungFristgerechtVollstaendig := .nein, voraussetzungen := .offen }).tatbestandLitI = .ja :=
  verspaetete_meldung_erfuellt _ rfl
example : ({ musterPflichten with folgemeldungen := false }).tatbestandLitI = .ja := by decide
example : ({ musterPflichten with meldungFristgerechtVollstaendig := meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2026, 12, 21⟩ }).tatbestandLitI = .offen := by
  decide +kernel
example : strafrahmenZulaessig 300000 = true := by decide
example : strafrahmenZulaessig 300001 = false := by decide

end AustrianLawLean.TSchischG.Ausflugsverkehr
