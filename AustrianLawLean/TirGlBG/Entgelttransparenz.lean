import AustrianLawLean.TirGlBG.Verfahren

/-!
# Tiroler Gleichbehandlungsgesetz: Entgelttransparenz nach LGBl. Nr. 89/2026 (§§ 3, 5, 7, 11a, 11b, 11d, 11e, 56 lit b, 88 Abs 5)

Keine Rechtsauskunft. Siehe README.

Gesetz: Gleichbehandlungs- und Antidiskriminierungsgesetz (Tirol), LGBl. Nr. 39/2026, Gesetzesnummer 20001057, in der Fassung
des LGBl. Nr. 89/2026 (kundgemacht am 11. 11. 2026). Quellen (RIS, Landesnormen, CC BY 4.0), alle in Kraft seit 12. 11. 2026:
§ 3 (LTI40056120), § 5 (LTI40056122), § 7 (LTI40056123), § 11a (LTI40056158), § 11b (LTI40056159), § 11d (LTI40056161),
§ 11e (LTI40056162), § 56 (LTI40056147), § 88 (LTI40056157). Zur Umsetzung der Richtlinie (EU) 2023/970.

LGBl. Nr. 89/2026 ändert daneben das Landarbeitsrecht-Organisationsgesetz (Art. 2) und das Tiroler Lehrer-Diensthoheitsgesetz
2014 (Art. 3, § 21 Abs 5 zweiter Satz); beides enthält keine hier rechenbare Regel und ist nicht modelliert.

## Geltungsbeginn

Art. 4 des LGBl. Nr. 89/2026: in Kraft mit dem Ablauf des Tages der Kundmachung, also seit 12. 11. 2026
(`pflichtverletzungBeginn`). Die Funktionen zu §§ 5 Abs 2, 7, 11a und 11d geben für Vorgänge davor `none`.

## Anwendungsbereich

Landesdienst (§ 1; Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen sind
ausgenommen) und, sinngemäß mit den Abweichungen des § 56, Gemeindedienst (§ 55).

## Lesarten und Annahmen

* **Entgeltgefälle** (§ 3 Abs 6 und 8): Differenz „männlich minus weiblich“ als Prozentsatz des Entgelts der Männer; positiv
  heißt, die Männer verdienen mehr. Durchschnitt und Median sind derselbe Rechenschritt mit anderen Eingaben.
* **Schwelle des § 11d Abs 1.** „ein geschlechtsspezifisches Entgeltgefälle von 5 v.H. oder mehr“ nennt keine Richtung. Verdienen
  die Frauen um 5 v.H. oder mehr weniger, ist die Schwelle erreicht; verdienen die Männer um so viel weniger, ist das Ergebnis
  `offen`.
* **Der Ausgleich bis zum Zeitpunkt des § 11c Abs 5** (sechs Monate) wird ohne und mit Verschiebung des Fristendes gerechnet;
  dazwischen `offen`.
* **Rechtfertigung** durch objektive, geschlechtsneutrale Kriterien ist eine Wertung (Eingabe).
* **Statistik** (§§ 11e, 88 Abs 5): erstmals bis 31. 3. 2028, danach „alle zwei Jahre“; das Modell zählt die Jahre 2028, 2030,
  2032 und so weiter (Lesart) und nennt für die späteren Jahre keinen Tag.

## Befunde

* **Abhilfe ohne Schwelle, Entgeltbewertung erst ab 5 v.H.** § 11c Abs 5 verlangt Abhilfe bei jedem nicht
  gerechtfertigten Unterschied, § 11d Abs 1 die Entgeltbewertung erst ab 5 v.H. und erst, wenn der Unterschied nach sechs Monaten
  noch besteht (`abhilfeAusBerichtTir`, `abhilfe_ohne_schwelle_tir`).
* **Gemeinden unter 50 Bediensteten** müssen über die Kriterien für Entgelt und Entgelthöhe informieren, nicht über die
  Entgeltentwicklung (§ 56 lit b); unter 100 gibt es keine Entgeltbewertung (§ 56 lit d).
* **Die Auskunft über den Gruppendurchschnitt** geht nicht an die Bediensteten selbst, wenn sie das Entgelt einer bestimmbaren
  Person offenlegen würde; dann ist sie über die Beauftragte oder die Vertretung einzuholen (§ 11b Abs 1).

## Rechtsprechung

Die Abfrage vom 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Tirol‘, Justiz und
Landesverwaltungsgericht, siehe `TirGlBG.Entschaedigung`) ergab keine Treffer. Für die Bestimmungen dieses Moduls wurde nicht
eigens gesucht; sie gelten erst seit 12. 11. 2026. Zu den Lesarten steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die übrigen Begriffe des § 3, der Inhalt der Entgeltbewertung (§ 11d Abs 2 bis 4) und des Entgeltberichts.
* Ob ein Kriterium objektiv und geschlechtsneutral ist (§ 11a zweiter Satz).
* Die Fristen der Auskunft (§ 11b Abs 2) und des Berichts stehen in `TirGlBG.Verfahren`, die Beweisfolge (§ 24 Abs 2) in
  `TirGlBG.Entschaedigung`.
-/

-- Modultabelle: §§ 3 Abs 6 und 8, 5 Abs 2, 7 Abs 2, 11a, 11b Abs 1, 11d Abs 1, 11e, 56 lit b, 88 Abs 5 Tir. GlBG (LGBl. Nr. 89/2026) | `entgeltbewertungTir`, `abhilfe_ohne_schwelle_tir`, `fehltInAusschreibungTir`, `informationspflichtTir`

namespace AustrianLawLean.TirGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001057/p3@LTI40056120: Begriffsbestimmungen; gerechnet ist nur das Entgeltgefälle (Abs 6 und 8).
@nicht-modelliert 20001057/p5@LTI40056122/abs1: Auswahlkriterien, Wertungen.
@nicht-modelliert 20001057/p5@LTI40056122/abs2/satz1: Nichtdiskriminierendes Verfahren, Wertung.
@nicht-modelliert 20001057/p7@LTI40056123/abs1: Geschlechtsneutrale Formulierung der Ausschreibung, Wertungen.
@nicht-modelliert 20001057/p11a@LTI40056158/t1/satz2: Ob die Kriterien objektiv und geschlechtsneutral sind, Wertung.
@nicht-modelliert 20001057/p11e@LTI40056162/lita: Gegenstand der Erhebung (Beschwerden).
@nicht-modelliert 20001057/p11e@LTI40056162/litb: Gegenstand der Erhebung (Ansprüche).
@nicht-modelliert 20001057/p11d@LTI40056161/abs2: Inhalt der Entgeltbewertung.
@nicht-modelliert 20001057/p11d@LTI40056161/abs3: Weitergabe der Entgeltbewertung, ohne Frist.
@nicht-modelliert 20001057/p11d@LTI40056161/abs4: Umsetzung der Maßnahmen, ohne Frist oder Zahl.
-/

/-! ## Entgeltgefälle (§ 3 Abs 6 und 8) -/

/-- Entgeltgefälle in Prozent des Entgelts der Männer; `none`, wenn dieses nicht positiv ist. Abs 6 nimmt die Durchschnitte,
Abs 8 die Mediane.
@key 20001057/p3@LTI40056120/abs6
@key 20001057/p3@LTI40056120/abs8 -/
def entgeltgefaelleTir (maenner frauen : Rat) : Option Rat :=
  if maenner ≤ 0 then none else some ((maenner - frauen) * 100 / maenner)

example : entgeltgefaelleTir 4000 3800 = some 5 := by decide +kernel
example : entgeltgefaelleTir 3800 4000 = some (-100 / 19) := by decide +kernel
example : entgeltgefaelleTir 0 4000 = none := by decide +kernel

/-! ## Entgeltbewertung (§ 11d Abs 1, § 11c Abs 5, § 56 lit d) -/

/-- Ist die Schwelle „5 v.H. oder mehr“ erreicht? Lesart zur Richtung: siehe Modulkopf. -/
def schwelle5Tir (gefaelle : Rat) : Wertung :=
  if 5 ≤ gefaelle then .ja else if gefaelle ≤ -5 then .offen else .nein

example : schwelle5Tir 5 = .ja ∧ schwelle5Tir (499 / 100) = .nein ∧ schwelle5Tir (-5) = .offen ∧
    schwelle5Tir (-499 / 100) = .nein := by decide +kernel

/-- Ist der Unterschied am `stichtag` nicht bis zum Zeitpunkt des § 11c Abs 5 ausgeglichen? `ausgeglichen`: der Tag des
Ausgleichs, `none`: kein Ausgleich; ein Ausgleich nach dem `stichtag` ist am `stichtag` noch nicht geschehen. Solange die sechs Monate laufen, ist die Antwort `nein`. -/
def nichtAusgeglichenTir (erstellt stichtag : Datum) (ausgeglichen : Option Datum) : Wertung :=
  Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (abhilfeEndeTir erstellt)
    (match ausgeglichen with | some d => if Datum.le d stichtag then d else stichtag | none => stichtag))

/-- Muss die Landesregierung (beziehungsweise das zuständige Organ der Gemeinde) eine Entgeltbewertung vornehmen? `jahr` ist das
Berichtsjahr, `erstellt` der Tag der Berichtserstellung, `gefaelle` das Gefälle einer Gruppe von Bediensteten in Prozent,
`gerechtfertigt` die Wertung zu den Kriterien. `none`: Bericht vor dem 12. 11. 2026 erstellt. Ohne Bericht (`berichtPflichtTir`
gibt `keiner`, etwa unter 100 Bediensteten, § 56 lit d) entsteht die Pflicht nicht.
@key 20001057/p11d@LTI40056161/abs1
@key 20001057/p56@LTI40056147/litd -/
def entgeltbewertungTir (t : Traeger) (jahr : Nat) (erstellt stichtag : Datum) (ausgeglichen : Option Datum)
    (gefaelle : Rat) (gerechtfertigt : Wertung) : Option Wertung :=
  if !Datum.le pflichtverletzungBeginn erstellt then none
  else match berichtPflichtTir t jahr with
    | .keiner => some .nein
    | .faellig _ =>
      some (Wertung.und (Wertung.und (schwelle5Tir gefaelle) (Wertung.nicht gerechtfertigt))
        (nichtAusgeglichenTir erstellt stichtag ausgeglichen))

/- Bericht am 7. 6. 2027 erstellt: die sechs Monate enden am 7. 12. 2027 (Dienstag). -/
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 7⟩ none 5 .nein = some .nein := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none 5 .nein = some .ja := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ (some ⟨2027, 12, 7⟩) 5 .nein = some .nein := by
  decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2028, 1, 10⟩ (some ⟨2027, 12, 8⟩) 5 .nein = some .ja := by
  decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none (499 / 100) .nein = some .nein := by
  decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none 12 .ja = some .nein := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none 12 .offen = some .offen := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none (-12) .nein = some .offen := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 12, 8⟩) 6 .nein = some .nein := by
  decide +kernel
/- Sechs Monate ab 6. 6. 2027 enden am Montag, 6. 12. 2027; ab 5. 6. 2027 am Sonntag, 5. 12. 2027: am 6. 12. offen. -/
example : entgeltbewertungTir .land 2026 ⟨2027, 6, 5⟩ ⟨2027, 12, 6⟩ none 5 .nein = some .offen := by decide +kernel
example : entgeltbewertungTir (.gemeinde 99) 2030 ⟨2031, 6, 7⟩ ⟨2032, 6, 7⟩ none 30 .nein = some .nein := by decide +kernel
example : entgeltbewertungTir (.gemeinde 100) 2030 ⟨2031, 6, 6⟩ ⟨2032, 6, 7⟩ none 30 .nein = some .ja := by decide +kernel
example : entgeltbewertungTir .land 2026 ⟨2026, 11, 11⟩ ⟨2027, 6, 7⟩ none 30 .nein = none := by decide +kernel

/-- **Satz (kleine Gemeinden):** Unter 100 Bediensteten wird nie eine Entgeltbewertung verlangt. -/
theorem keine_bewertung_unter_100_tir (n jahr : Nat) (h : n < 100) (erstellt stichtag : Datum) (a : Option Datum) (g : Rat)
    (r w : Wertung) (hw : entgeltbewertungTir (.gemeinde n) jahr erstellt stichtag a g r = some w) : w = .nein := by
  unfold entgeltbewertungTir at hw
  split at hw
  · exact absurd hw (by simp)
  · rw [kein_bericht_unter_100_tirol n jahr h] at hw
    exact (Option.some.inj hw).symm

example : Wertung.nein = .nein :=
  keine_bewertung_unter_100_tir 40 2030 (by decide) ⟨2031, 6, 7⟩ ⟨2032, 6, 7⟩ none 30 .nein .nein (by decide +kernel)

/-- **Satz (Rechtfertigung):** Ist der Unterschied durch objektive, geschlechtsneutrale Kriterien gerechtfertigt, wird keine
Entgeltbewertung verlangt. -/
theorem gerechtfertigt_keine_bewertung_tir (t : Traeger) (jahr : Nat) (erstellt stichtag : Datum) (a : Option Datum) (g : Rat)
    (w : Wertung) (hw : entgeltbewertungTir t jahr erstellt stichtag a g .ja = some w) : w = .nein := by
  unfold entgeltbewertungTir at hw
  split at hw
  · exact absurd hw (by simp)
  · split at hw
    · exact (Option.some.inj hw).symm
    · rw [← Option.some.inj hw]
      cases schwelle5Tir g <;> cases nichtAusgeglichenTir erstellt stichtag a <;> rfl

example : Wertung.nein = .nein :=
  gerechtfertigt_keine_bewertung_tir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none 12 .nein (by decide +kernel)

/-- § 11c Abs 5 mit dem Bericht: Ist aus dem Bericht für `jahr` Abhilfe zu schaffen? Jeder Unterschied zählt, gleich in welche
Richtung; ohne Bericht (etwa unter 100 Bediensteten, § 56 lit d) `nein`.
@key 20001057/p11c@LTI40056160/abs5 -/
def abhilfeAusBerichtTir (t : Traeger) (jahr : Nat) (gefaelle : Rat) (gerechtfertigt : Wertung) : Wertung :=
  match berichtPflichtTir t jahr with
  | .keiner => .nein
  | .faellig _ => abhilfePflichtTir (Wertung.ofBool (decide (gefaelle ≠ 0))) gerechtfertigt

example : abhilfeAusBerichtTir .land 2026 (1 / 10) .nein = .ja ∧ abhilfeAusBerichtTir .land 2026 (-2) .nein = .ja ∧
    abhilfeAusBerichtTir .land 2026 0 .nein = .nein ∧ abhilfeAusBerichtTir .land 2026 2 .ja = .nein ∧
    abhilfeAusBerichtTir (.gemeinde 40) 2026 2 .nein = .nein := by decide +kernel

/-- **Satz (Abhilfe ohne Schwelle):** Weist ein fälliger Bericht einen nicht gerechtfertigten Unterschied unter 5 v.H. aus,
gleich in welche Richtung, ist Abhilfe zu schaffen, eine Entgeltbewertung aber nicht vorzunehmen. -/
theorem abhilfe_ohne_schwelle_tir (t : Traeger) (jahr : Nat) (bis erstellt stichtag : Datum) (a : Option Datum) (g : Rat)
    (w : Wertung) (hb : berichtPflichtTir t jahr = .faellig bis) (h0 : g ≠ 0) (h1 : g < 5) (h2 : -5 < g)
    (hw : entgeltbewertungTir t jahr erstellt stichtag a g .nein = some w) :
    abhilfeAusBerichtTir t jahr g .nein = .ja ∧ w = .nein := by
  refine ⟨?_, ?_⟩
  · have hd : decide (g ≠ 0) = true := decide_eq_true h0
    unfold abhilfeAusBerichtTir
    rw [hb, hd]
    rfl
  · have hs : schwelle5Tir g = .nein := by
      unfold schwelle5Tir
      rw [ite_eq_right (Rat.not_le.mpr h1), ite_eq_right (Rat.not_le.mpr h2)]
    unfold entgeltbewertungTir at hw
    split at hw
    · exact absurd hw (by simp)
    · rw [hb] at hw
      rw [← Option.some.inj hw, hs]
      cases nichtAusgeglichenTir erstellt stichtag a <;> rfl

example : abhilfeAusBerichtTir .land 2026 2 .nein = .ja ∧ Wertung.nein = .nein :=
  abhilfe_ohne_schwelle_tir .land 2026 ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ ⟨2027, 12, 8⟩ none 2 .nein (by decide)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-! ## Bewerbung (§ 5 Abs 2, § 7 Abs 2) -/

/-- Was im Auswahlverfahren erhoben wird. -/
inductive Frageinhalt where
  /-- Die Entgeltentwicklung in laufenden oder früheren Arbeits- oder Dienstverhältnissen. -/
  | entgeltverlauf
  /-- Etwas anderes. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wie die Information zum Dienstgeber kommt. -/
inductive Erhebungsweg where
  /-- Frage im Auswahlverfahren. -/
  | frage
  /-- Auf andere Weise eingeholt. -/
  | andereWeise
  /-- Die Bewerberin oder der Bewerber teilt sie von sich aus mit. -/
  | unaufgefordert
  deriving DecidableEq, Repr

/-- Ist die Erhebung unzulässig? `none`: vor dem 12. 11. 2026, anderer Inhalt oder eine Mitteilung von sich aus; dazu sagt
§ 5 Abs 2 nichts.
@key 20001057/p5@LTI40056122/abs2/satz2 -/
def erhebungUnzulaessigTir (tag : Datum) (inhalt : Frageinhalt) (weg : Erhebungsweg) : Option Bool :=
  if !Datum.le pflichtverletzungBeginn tag then none
  else match inhalt, weg with
    | .entgeltverlauf, .frage => some true
    | .entgeltverlauf, .andereWeise => some true
    | _, _ => none

example : erhebungUnzulaessigTir ⟨2026, 11, 12⟩ .entgeltverlauf .frage = some true := by decide
example : erhebungUnzulaessigTir ⟨2027, 2, 1⟩ .entgeltverlauf .andereWeise = some true := by decide
example : erhebungUnzulaessigTir ⟨2027, 2, 1⟩ .entgeltverlauf .unaufgefordert = none := by decide
example : erhebungUnzulaessigTir ⟨2027, 2, 1⟩ .sonstiges .frage = none := by decide
example : erhebungUnzulaessigTir ⟨2026, 11, 11⟩ .entgeltverlauf .frage = none := by decide

/-- Was die Ausschreibung einer Planstelle oder Funktion enthält. -/
structure Ausschreibung where
  /-- Das gebührende monatliche Mindestgehalt bzw. Mindestentgelt. -/
  mindestgehalt : Bool
  /-- Die zugrundeliegenden Rechtsvorschriften. -/
  rechtsvorschriften : Bool
  /-- Der Hinweis, dass sich der Betrag durch Vordienstzeiten und Bestandteile erhöhen kann. -/
  hinweisErhoehung : Bool
  /-- Diese Informationen stehen Menschen mit Behinderungen umfassend barrierefrei zur Verfügung. -/
  barrierefrei : Bool
  deriving DecidableEq, Repr

/-- Eine Pflicht des § 7 Abs 2. -/
inductive Pflichtangabe where
  | mindestgehalt
  | rechtsvorschriften
  | hinweisErhoehung
  | barrierefrei
  deriving DecidableEq, Repr

/-- Was an der Ausschreibung vom Tag `tag` nach § 7 Abs 2 fehlt. `none`: Ausschreibung vor dem 12. 11. 2026.
@key 20001057/p7@LTI40056123/abs2 -/
def fehltInAusschreibungTir (tag : Datum) (a : Ausschreibung) : Option (List Pflichtangabe) :=
  if !Datum.le pflichtverletzungBeginn tag then none
  else some ((if a.mindestgehalt then [] else [.mindestgehalt])
    ++ (if a.rechtsvorschriften then [] else [.rechtsvorschriften])
    ++ (if a.hinweisErhoehung then [] else [.hinweisErhoehung])
    ++ (if a.barrierefrei then [] else [.barrierefrei]))

/-- Muster: eine Ausschreibung mit allen Angaben. -/
def musterAusschreibungTir : Ausschreibung := ⟨true, true, true, true⟩

example : fehltInAusschreibungTir ⟨2026, 11, 12⟩ musterAusschreibungTir = some [] := by decide
example : fehltInAusschreibungTir ⟨2027, 1, 4⟩ ⟨false, true, false, true⟩ = some [.mindestgehalt, .hinweisErhoehung] := by
  decide
example : fehltInAusschreibungTir ⟨2027, 1, 4⟩ ⟨true, false, true, false⟩ = some [.rechtsvorschriften, .barrierefrei] := by
  decide
example : fehltInAusschreibungTir ⟨2026, 11, 11⟩ ⟨false, false, false, false⟩ = none := by decide

/-- **Satz (Ausschreibung, ausgewiesen: entfaltet die Definition):** Ab dem 12. 11. 2026 fehlt genau dann nichts, wenn alle vier Angaben vorliegen. -/
theorem ausschreibung_vollstaendig_gdw_tir (tag : Datum) (a : Ausschreibung) (h : Datum.le pflichtverletzungBeginn tag = true) :
    fehltInAusschreibungTir tag a = some [] ↔ a = musterAusschreibungTir := by
  unfold fehltInAusschreibungTir musterAusschreibungTir
  rw [h]
  obtain ⟨m, r, hi, b⟩ := a
  cases m <;> cases r <;> cases hi <;> cases b <;> simp

example : fehltInAusschreibungTir ⟨2027, 1, 4⟩ musterAusschreibungTir = some [] :=
  (ausschreibung_vollstaendig_gdw_tir ⟨2027, 1, 4⟩ musterAusschreibungTir (by decide)).mpr rfl

/-! ## Informationen und Auskunft (§§ 11a, 11b Abs 1, 56 lit b) -/

/-- Worüber der Dienstgeber nach § 11a informiert. -/
inductive Entgeltkriterien where
  /-- Kriterien für die Festlegung des Entgelts. -/
  | festlegung
  /-- Kriterien für die Entgelthöhe. -/
  | hoehe
  /-- Kriterien für die Entgeltentwicklung. -/
  | entwicklung
  deriving DecidableEq, Repr

/-- Muss der Dienstgeber am Tag `tag` über diese Kriterien informieren? `none`: vor dem 12. 11. 2026. Die Form der
Information (Zugänglichkeit) ist nicht abgebildet.
@key 20001057/p11a@LTI40056158/t1/satz1
@key 20001057/p56@LTI40056147/litb -/
def informationspflichtTir (tag : Datum) (t : Traeger) (k : Entgeltkriterien) : Option Bool :=
  if !Datum.le pflichtverletzungBeginn tag then none
  else some (match t, k with
    | .gemeinde n, .entwicklung => decide (50 ≤ n)
    | _, _ => true)

example : informationspflichtTir ⟨2027, 1, 4⟩ .land .entwicklung = some true := by decide
example : informationspflichtTir ⟨2027, 1, 4⟩ (.gemeinde 49) .entwicklung = some false := by decide
example : informationspflichtTir ⟨2027, 1, 4⟩ (.gemeinde 50) .entwicklung = some true := by decide
example : informationspflichtTir ⟨2027, 1, 4⟩ (.gemeinde 3) .hoehe = some true := by decide
example : informationspflichtTir ⟨2026, 11, 11⟩ .land .hoehe = none := by decide

/-- Gegenstand des Auskunftsverlangens nach § 11b Abs 1. -/
inductive Auskunftsgegenstand where
  /-- lit a: die Höhe des eigenen Entgelts. -/
  | eigenesEntgelt
  /-- lit b: das durchschnittliche Entgelt der Vergleichsgruppe nach Geschlecht. -/
  | gruppendurchschnitt
  deriving DecidableEq, Repr

/-- Auf welchem Weg die Auskunft einzuholen ist. -/
inductive Auskunftsweg where
  /-- Selbst oder, nach Wahl, durch die Beauftragte oder die Vertretung. -/
  | wahl
  /-- Nur über die Beauftragte oder die Personal- bzw. Arbeitnehmervertretung. -/
  | ueberVertretung
  /-- Hängt an der Wertung, ob eine Person bestimmbar würde. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11b Abs 1 Schlussteil. `bestimmbar`: die Auskunft nach lit b würde das Entgelt einer bestimmbaren Person unmittelbar oder
mittelbar offenlegen.
@key 20001057/p11b@LTI40056159/abs1 -/
def auskunftswegTir (g : Auskunftsgegenstand) (bestimmbar : Wertung) : Auskunftsweg :=
  match g, bestimmbar with
  | .eigenesEntgelt, _ => .wahl
  | .gruppendurchschnitt, .ja => .ueberVertretung
  | .gruppendurchschnitt, .nein => .wahl
  | .gruppendurchschnitt, .offen => .offen

example : auskunftswegTir .eigenesEntgelt .ja = .wahl ∧ auskunftswegTir .gruppendurchschnitt .ja = .ueberVertretung ∧
    auskunftswegTir .gruppendurchschnitt .nein = .wahl ∧ auskunftswegTir .gruppendurchschnitt .offen = .offen := by decide

/-! ## Statistische Erhebungen (§ 11e, § 88 Abs 5) -/

/-- Ist im Kalenderjahr `jahr` an die Überwachungsstelle zu übermitteln? Lesart: 2028 und dann jedes zweite Jahr.
@key 20001057/p11e@LTI40056162/t1/satz1
@key 20001057/p11e@LTI40056162/s1 -/
def statistikJahrTir (jahr : Nat) : Bool := decide (2028 ≤ jahr ∧ (jahr - 2028) % 2 = 0)

example : statistikJahrTir 2028 = true ∧ statistikJahrTir 2029 = false ∧ statistikJahrTir 2030 = true ∧
    statistikJahrTir 2026 = false := by decide

/-- War die erste Übermittlung am Tag `tag` rechtzeitig (bis 31. 3. 2028)?
@key 20001057/p88@LTI40056157/abs5 -/
def ersteStatistikRechtzeitigTir (tag : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨2028, 3, 31⟩ tag

example : ersteStatistikRechtzeitigTir ⟨2028, 3, 31⟩ = .ja ∧ ersteStatistikRechtzeitigTir ⟨2028, 4, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.TirGlBG
