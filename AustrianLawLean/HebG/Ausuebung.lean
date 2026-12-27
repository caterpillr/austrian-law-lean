import AustrianLawLean.HebG.Pflichten

/-!
# Grenzen und Formen der Berufsausübung der Hebamme (§§ 3, 4, 6, 7, 17, 19, 21 HebG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 3 (`NOR12137376`), § 4 (`NOR12137377`),
§ 6 (`NOR40217994`), § 7 (`NOR40217995`), § 17 (`NOR40150035`), § 19 (`NOR40097181`), § 21 (`NOR40243909`).

Zitate (am 26. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 3 Abs 2 HebG:** „Ist die Beiziehung einer Hebamme bei der Geburt selbst nicht möglich, so hat die Wöchnerin jedenfalls zu
  ihrer weiteren Pflege und der Pflege des Säuglings unverzüglich eine Hebamme beizuziehen.“
* **§ 4 Abs 1 HebG:** „Bei Verdacht oder Auftreten von für die Frau oder das Kind regelwidrigen und gefahrdrohenden Zuständen
  während der Schwangerschaft, der Geburt und des Wochenbetts, darf die Hebamme ihren Beruf nur nach ärztlicher Anordnung und in
  Zusammenarbeit mit einer Ärztin/einem Arzt ausüben.“
* **§ 4 Abs 3 Z 8 HebG:** „wenn zwei Stunden nach der Geburt des Kindes die Nachgeburt noch nicht abgegangen ist oder wenn Teile
  der Nachgeburt zurückgeblieben sind, auch wenn keine Blutung vorhanden ist,“
* **§ 6 Abs 2 HebG:** „Hebammen dürfen im Notfall ihre fachkundige Hilfe nicht verweigern.“
* **§ 6 Abs 6 HebG:** „Die Nottaufe eines Neugeborenen ist nur mit Einwilligung der Eltern erlaubt.“
* **§ 7 Abs 2 Z 1 HebG:** „die durch die Offenbarung des Geheimnisses bedrohte Person die Hebamme von der Geheimhaltung entbunden
  hat oder“
* **§ 17 Abs 1 HebG:** „Eine weitere Fortbildung ist jeweils frühestens nach Ablauf von fünf Jahren für die Dauer von jeweils
  höchstens einem Jahr möglich.“
* **§ 19 Abs 1 HebG:** „Für die vorübergehende freiberufliche Berufsausübung gemäß § 21 ist die Begründung eines Berufssitzes in
  Österreich nicht erforderlich.“
* **§ 21 Abs 5 HebG:** „Die Entscheidung betreffend die Nachprüfung gemäß Abs. 4 hat spätestens innerhalb von zwei Monaten nach
  vollständiger Vorlage der erforderlichen Unterlagen zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Modelliert ist die gelesene Fassung. Die Funktionen mit der Endung `Am` und die Funktionen mit Stichtag geben für frühere Tage
`none`; die Rechenbausteine ohne Datum (etwa `anordnungNoetig`, `dauerImRahmen`, `bewilligungMoeglich`) rechnen nur die gelesene
Fassung:
§§ 3 und 4 ab dem 29. April 1994, §§ 6 und 7 ab dem 30. Oktober 2019, § 17 ab dem 1. Jänner 2014, § 19 ab dem 10. April 2008,
§ 21 ab dem 25. Mai 2022 (Tage laut RIS bei den Dokumenten). Frühere Fassungen sind nicht modelliert; § 6 hatte bis 2019 einen
Abs 5, § 7 hatte bis 2019 keinen Abs 2a.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 beim OGH (Justiz), VwGH und LVwG zu ‚HebG 1994 §‘ 4, 6, 7, 19 und 21: keine Treffer.

## Befunde

* § 4 zählt die regelwidrigen und gefahrdrohenden Zustände nur beispielhaft auf (‚insbesondere‘). Ein nicht genannter Zustand ist
  daher nicht schon unbedenklich; das Modell führt dafür eine Wertung (`Geburtslage.andererZustand`).
* § 4 Abs 1 nennt keine Ausnahme für den Notfall, § 6 Abs 2 verbietet aber, im Notfall die Hilfe zu verweigern. Ob die Hebamme
  dann ohne Arzt handeln darf, beantwortet das Modell mit `offen` (`darfOhneArzt`).

## Nicht modelliert

* Die übrigen Fälle des § 4 Abs 2 bis 4 (Vorgeschichte, Lagen, Blutungen, Erkrankungen und so weiter): medizinische Beurteilung,
  Teil der Wertung.
* § 6 Abs 1, 3 und 5; § 7 Abs 3 (Erklärung der Bezirksverwaltungsbehörde zum öffentlichen Interesse); beim § 6 Abs 6 die
  Regeln der Obsorge und des Religionsrechts (etwa § 167 ABGB), `eltern` ist nur die Zahl der Elternteile.
* § 17 Abs 2 außer den Ausschlussgründen (Bewilligung ‚unter Bedachtnahme‘ auf Kenntnisse), Abs 3 ist ein Vorbehalt auf
  Krankenanstalten (Eingabe).
* § 17 Abs 4 (aufgehoben); § 19 Abs 2 bis 4 (persönliche und unmittelbare Ausübung, Begriff des Berufssitzes, Anzeige an das Gremium), § 20 (Werbeverbot:
  Wertung ohne Zahl).
* § 21 Abs 1 (Voraussetzungen der Staatsangehörigkeit), Abs 3 Satz 2, Abs 8 und 9 (Pflichten und Amtshilfe).
* @nicht-modelliert 10010804/p4/abs2/satz1: Einleitung der beispielhaften Aufzählung; sie steht in der Wertung.
* @nicht-modelliert 10010804/p4/abs2/z1: Belastende Vorgeschichte und Erkrankungen: medizinische Beurteilung, Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs2/z2: Plötzlich auftretende gefahrdrohende Erscheinungen: Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/satz1: Einleitung der beispielhaften Aufzählung.
* @nicht-modelliert 10010804/p4/abs4/z2: Medizinische Beurteilung, Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/z3: Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/z4: Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/z5: Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/z6: Teil der Wertung.
* @nicht-modelliert 10010804/p4/abs4/z7: Teil der Wertung.
* @nicht-modelliert 10010804/p6/abs1: Sorgfaltspflicht ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 10010804/p6/abs3: Pflicht, unverzüglich ärztliche Hilfe zu veranlassen; hängt an denselben Zuständen wie § 4 (`anordnungNoetig`), ohne eigene Rechtsfolge.
* @nicht-modelliert 10010804/p7/abs3: Recht, eine Erklärung der Bezirksverwaltungsbehörde zu verlangen: Verfahren.
* @nicht-modelliert 10010804/p17/abs2/satz1: Ermessen bei der Bewilligung.
* @nicht-modelliert 10010804/p19/abs2: Persönliche und unmittelbare Ausübung: ohne Zahl oder Ausnahme.
* @nicht-modelliert 10010804/p19/abs3: Begriff des Berufssitzes (regelmäßig ausgeübt): Wertung.
* @nicht-modelliert 10010804/p19/abs4: Anzeige an das Gremium ohne Frist.
* @nicht-modelliert 10010804/p21/abs3/satz2: Ergänzende Urkunden bei wesentlichen Änderungen: ohne Frist.
* @nicht-modelliert 10010804/p21/abs5/satz1: Unterrichtung innerhalb eines Monats; der Fristlauf wirkt nicht auf das Ergebnis.
* @nicht-modelliert 10010804/p21/abs8: Berufspflichten und Berufsbezeichnung bei Dienstleistungen: Verweis ohne eigene Rechtsfolge hier.
* @nicht-modelliert 10010804/p21/abs9: Bescheinigung des Gremiums zur Vorlage im Ausland: Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 6, 7, 17, 19, 21 HebG | `nachgeburt_genau_zwei_stunden`, `weitere_fortbildung_nach_fuenf_jahren`, `mangelndes_deutsch_schliesst_aus`

namespace AustrianLawLean.HebG.Ausuebung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 3: Beiziehung einer Hebamme -/

inductive Beiziehung where
  /-- § 3 Abs 1: zur Geburt und zur Versorgung des Kindes. -/
  | zurGeburt
  /-- § 3 Abs 2: unverzüglich zur weiteren Pflege von Wöchnerin und Säugling. -/
  | unverzueglichZurPflege
  deriving DecidableEq

/-- § 3: Wen die Pflicht trifft, ist die Frau; `beiGeburtMoeglich` sagt, ob eine Hebamme bei der Geburt selbst beigezogen werden
kann.
@key 10010804/p3 -/
def beiziehung (stichtag : Datum) (beiGeburtMoeglich : Bool) : Option Beiziehung :=
  abStichtag ⟨1994, 4, 29⟩ stichtag (if beiGeburtMoeglich then .zurGeburt else .unverzueglichZurPflege)

example : beiziehung ⟨2026, 12, 26⟩ false = some .unverzueglichZurPflege := by decide +kernel
example : beiziehung ⟨1994, 4, 28⟩ true = none := by decide +kernel

/-! ## § 4: Grenzen der eigenverantwortlichen Ausübung -/

/-- Die rechenbaren Fälle des § 4 Abs 3 (Geburt) und eine Wertung für alle anderen regelwidrigen und gefahrdrohenden Zustände. -/
structure Geburtslage where
  mehrlingsgeburt : Bool
  fehlOderFruehgeburt : Bool
  minutenSeitGeburtDesKindes : Nat
  nachgeburtAbgegangen : Bool
  teileDerNachgeburtZurueck : Bool
  andererZustand : Wertung := .offen

/-- § 4 Abs 3 Z 8: Nach zwei Stunden (120 Minuten) ist die Nachgeburt noch nicht abgegangen, oder Teile sind zurückgeblieben.
*Lesart*: Genau zwei Stunden nach der Geburt zählen schon.
@key 10010804/p4/abs3/z8 -/
def nachgeburtFall (l : Geburtslage) : Bool :=
  (decide (120 ≤ l.minutenSeitGeburtDesKindes) && !l.nachgeburtAbgegangen) || l.teileDerNachgeburtZurueck

/-- § 4 Abs 1 und 3: Darf die Hebamme nur nach ärztlicher Anordnung und in Zusammenarbeit mit Arzt handeln? Die genannten
Fälle entscheiden ohne Wertung.
@key 10010804/p4/abs1
@key 10010804/p4/abs3 -/
def anordnungNoetig (l : Geburtslage) : Wertung :=
  if l.mehrlingsgeburt || l.fehlOderFruehgeburt || nachgeburtFall l then .ja else l.andererZustand

def anordnungNoetigAm (stichtag : Datum) (l : Geburtslage) : Option Wertung :=
  abStichtag ⟨1994, 4, 29⟩ stichtag (anordnungNoetig l)

/-- Eine unauffällige Geburt: keine der gerechneten Fälle und sonst nichts Regelwidriges. -/
def musterGeburt : Geburtslage := ⟨false, false, 30, false, false, .nein⟩

/-- Bei genau 120 Minuten ohne Nachgeburt greift Z 8, bei 119 nicht. -/
theorem nachgeburt_genau_zwei_stunden (l : Geburtslage) (h : l.nachgeburtAbgegangen = false)
    (ht : l.teileDerNachgeburtZurueck = false) : nachgeburtFall l = true ↔ 120 ≤ l.minutenSeitGeburtDesKindes := by
  simp [nachgeburtFall, h, ht]

theorem zurueckgebliebene_teile_immer (l : Geburtslage) (h : l.teileDerNachgeburtZurueck = true) : anordnungNoetig l = .ja := by
  simp [anordnungNoetig, nachgeburtFall, h]

theorem mehrlinge_immer (l : Geburtslage) (h : l.mehrlingsgeburt = true) : anordnungNoetig l = .ja := by
  simp [anordnungNoetig, h]

example : anordnungNoetig { musterGeburt with minutenSeitGeburtDesKindes := 119 } = .nein := by decide
example : anordnungNoetig { musterGeburt with minutenSeitGeburtDesKindes := 120 } = .ja := by decide
example : anordnungNoetig { musterGeburt with minutenSeitGeburtDesKindes := 120, nachgeburtAbgegangen := true } = .nein := by decide
example : anordnungNoetig { musterGeburt with teileDerNachgeburtZurueck := true } = .ja :=
  zurueckgebliebene_teile_immer _ rfl
example : anordnungNoetig { musterGeburt with mehrlingsgeburt := true } = .ja := mehrlinge_immer _ rfl
example : anordnungNoetig { musterGeburt with fehlOderFruehgeburt := true } = .ja := by decide
example : anordnungNoetig { musterGeburt with andererZustand := .offen } = .offen := by decide
example : anordnungNoetigAm ⟨1994, 4, 28⟩ musterGeburt = none := by decide +kernel
example : (nachgeburtFall { musterGeburt with minutenSeitGeburtDesKindes := 120 } = true ↔ 120 ≤ 120) :=
  nachgeburt_genau_zwei_stunden _ rfl rfl

/-- § 4 Abs 2 Z 3: Mehrlingsschwangerschaft verlangt die ärztliche Anordnung; sonst entscheidet die Wertung über alle anderen
Zustände (die Aufzählung ist beispielhaft).
@key 10010804/p4/abs2/z3 -/
def anordnungSchwangerschaft (mehrlinge : Bool) (andererZustand : Wertung) : Wertung :=
  if mehrlinge then .ja else andererZustand

/-- § 4 Abs 4 Z 1: im Wochenbett nach einer Frühgeburt ebenso.
@key 10010804/p4/abs4/z1 -/
def anordnungWochenbett (nachFruehgeburt : Bool) (andererZustand : Wertung) : Wertung :=
  if nachFruehgeburt then .ja else andererZustand

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem mehrlingsschwangerschaft_immer (w : Wertung) : anordnungSchwangerschaft true w = .ja := rfl
/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem fruehgeburt_im_wochenbett (w : Wertung) : anordnungWochenbett true w = .ja := rfl
example : anordnungSchwangerschaft false .offen = .offen := rfl
example : anordnungWochenbett false .nein = .nein := rfl

/-- § 4 Abs 1 und § 6 Abs 2: Darf die Hebamme ohne ärztliche Anordnung weiter tätig sein? Ist eine Anordnung nötig und liegt ein
Notfall vor, stehen das Verbot und die Hilfspflicht nebeneinander (`offen`). Ein `ja` heißt nur, dass § 4 nicht
entgegensteht (§§ 2 und 5 bleiben); das Weigerungsverbot des § 6 Abs 2 selbst bildet die Funktion nicht ab.
@key 10010804/p6/abs2 -/
def darfOhneArzt (noetig : Wertung) (notfall : Bool) : Wertung :=
  match noetig with
  | .nein => .ja
  | .ja => if notfall then .offen else .nein
  | .offen => .offen

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem ohne_arzt_im_regelfall (n : Bool) : darfOhneArzt .nein n = .ja := rfl
/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem notfall_bleibt_offen : darfOhneArzt .ja true = .offen ∧ darfOhneArzt .ja false = .nein := ⟨rfl, rfl⟩
example : darfOhneArzt (anordnungNoetig musterGeburt) false = .ja := by decide

/-! ## § 6 Abs 6: Nottaufe -/

/-- § 6 Abs 6: `eltern` ist die Zahl der Elternteile, `zugestimmt` die Zahl der Zustimmenden. Stimmen alle zu, ist die Nottaufe
erlaubt, stimmt niemand zu, ist sie es nicht. Ob bei zwei Elternteilen die Zustimmung eines genügt, sagt der Satz nicht
(`offen`). `none`: kein Elternteil oder mehr Zustimmungen als Eltern.
@key 10010804/p6/abs6 -/
def nottaufe (stichtag : Datum) (eltern zugestimmt : Nat) : Option Wertung :=
  if eltern = 0 || eltern < zugestimmt then none
  else abStichtag ⟨2019, 10, 30⟩ stichtag
    (if zugestimmt = eltern then .ja else if zugestimmt = 0 then .nein else .offen)

example : nottaufe ⟨2026, 12, 26⟩ 2 2 = some .ja := by decide +kernel
example : nottaufe ⟨2026, 12, 26⟩ 2 1 = some .offen := by decide +kernel
example : nottaufe ⟨2026, 12, 26⟩ 2 0 = some .nein := by decide +kernel
example : nottaufe ⟨2026, 12, 26⟩ 0 0 = none := by decide +kernel
example : nottaufe ⟨2026, 12, 26⟩ 1 2 = none := by decide +kernel

/-! ## § 7: Verschwiegenheit -/

structure Offenbarung where
  /-- § 7 Abs 2 Z 1: Die durch die Offenbarung bedrohte Person hat entbunden. -/
  entbunden : Bool
  /-- Z 2: durch ein öffentliches Interesse nach Art und Inhalt gerechtfertigt. -/
  oeffentlichesInteresse : Wertung := .offen
  /-- Z 3: Mitteilung über die Versicherte an einen Träger der Sozialversicherung oder eine Krankenfürsorgeanstalt zur Abrechnung. -/
  anVersicherungstraegerZurAbrechnung : Bool
  /-- Z 3: für die Abrechnung erforderlich. -/
  erforderlich : Wertung := .offen
  /-- Abs 2a Z 1: Die Offenbarung erfüllt die Anzeigepflicht nach § 6a. -/
  anzeigeNach6a : Wertung := .offen
  /-- Abs 2a Z 2: Sie erfüllt die Mitteilungspflicht nach § 37 B-KJHG 2013. -/
  mitteilungKinderhilfe : Wertung := .offen
  /-- § 6 Abs 4: Auskunft über die Beobachtungen an die Ärztin oder den Arzt bei der Zusammenarbeit nach § 4. -/
  auskunftAnAerztinNach6Abs4 : Wertung := .offen

/-- § 6 Abs 4, § 7 Abs 2 und 2a: Besteht die Verschwiegenheitspflicht für diese Offenbarung nicht? Ein `nein` heißt: Keiner der hier geprüften
Gründe greift; andere gesetzliche Pflichten (etwa die Anzeige der Geburt nach § 8 Abs 1) sind nicht geprüft.
@key 10010804/p7/abs1
@key 10010804/p7/abs2
@key 10010804/p7/abs2a
@key 10010804/p6/abs4 -/
def nichtVerschwiegen (o : Offenbarung) : Wertung :=
  Wertung.oder (if o.entbunden then .ja else .nein)
    (Wertung.oder o.oeffentlichesInteresse
      (Wertung.oder (if o.anVersicherungstraegerZurAbrechnung then o.erforderlich else .nein)
        (Wertung.oder o.anzeigeNach6a (Wertung.oder o.mitteilungKinderhilfe o.auskunftAnAerztinNach6Abs4))))

def nichtVerschwiegenAm (stichtag : Datum) (o : Offenbarung) : Option Wertung :=
  abStichtag ⟨2019, 10, 30⟩ stichtag (nichtVerschwiegen o)

/-- Ein Plaudern ohne jeden Ausnahmegrund. -/
def musterOhneGrund : Offenbarung := ⟨false, .nein, false, .nein, .nein, .nein, .nein⟩

theorem hebg_entbindung_genuegt (o : Offenbarung) (h : o.entbunden = true) : nichtVerschwiegen o = .ja := by
  simp [nichtVerschwiegen, h, Wertung.oder]

/-- Z 3 gilt nur für Mitteilungen an Träger und Anstalten zur Abrechnung: Sonst zählt die Erforderlichkeit nicht. -/
theorem abrechnung_nur_an_traeger (o : Offenbarung) (w : Wertung) (h : o.anVersicherungstraegerZurAbrechnung = false) :
    nichtVerschwiegen { o with erforderlich := w } = nichtVerschwiegen o := by
  simp [nichtVerschwiegen, h]

example : nichtVerschwiegen musterOhneGrund = .nein := by decide
example : nichtVerschwiegen { musterOhneGrund with entbunden := true } = .ja := hebg_entbindung_genuegt _ rfl
example : nichtVerschwiegen { musterOhneGrund with anVersicherungstraegerZurAbrechnung := true, erforderlich := .ja } = .ja := by decide
example : nichtVerschwiegen { musterOhneGrund with erforderlich := .ja } = .nein := by decide
example : nichtVerschwiegen { musterOhneGrund with oeffentlichesInteresse := .offen } = .offen := by decide
example : nichtVerschwiegen { musterOhneGrund with anzeigeNach6a := .ja } = .ja := by decide
example : nichtVerschwiegen { musterOhneGrund with mitteilungKinderhilfe := .ja } = .ja := by decide
example : nichtVerschwiegen { musterOhneGrund with auskunftAnAerztinNach6Abs4 := .ja } = .ja := by decide
example : nichtVerschwiegenAm ⟨2019, 10, 29⟩ musterOhneGrund = none := by decide +kernel

/-! ## § 17: Fortbildung mit einer Ausbildung von außerhalb des EWR -/

/-- § 17 Abs 2 Satz 2: Fehlendes Grundwissen oder mangelnde Deutschkenntnisse schließen aus. -/
structure Fortbildungsantrag where
  gleichwertigeAusbildungAusserhalbEwr : Bool
  grundwissenFehlt : Wertung := .offen
  deutschMangelhaft : Wertung := .offen
  nurInKrankenanstalten : Bool

/-- § 17 Abs 1 bis 3: Kommt eine Bewilligung in Betracht? `ja` heißt: keiner der hier geprüften Ausschlüsse (Ausbildung,
Krankenanstalt, Grundwissen, Deutsch). Die Wartefrist für eine weitere Fortbildung (`weitereFortbildung`) und die Dauer
(`dauerImRahmen`) sind eigene Prüfungen; die Bewilligung selbst ist eine Entscheidung des Landeshauptmanns.
@key 10010804/p17/abs1
@key 10010804/p17/abs2/satz2
@key 10010804/p17/abs3 -/
def bewilligungMoeglich (a : Fortbildungsantrag) : Wertung :=
  if !a.gleichwertigeAusbildungAusserhalbEwr || !a.nurInKrankenanstalten then .nein
  else Wertung.und a.grundwissenFehlt.nicht a.deutschMangelhaft.nicht

theorem mangelndes_deutsch_schliesst_aus (a : Fortbildungsantrag) (h : a.deutschMangelhaft = .ja) :
    bewilligungMoeglich a = .nein := by
  unfold bewilligungMoeglich
  split
  · rfl
  · cases hg : a.grundwissenFehlt <;> simp [h, Wertung.und, Wertung.nicht]

def musterAntrag : Fortbildungsantrag := ⟨true, .nein, .nein, true⟩

example : bewilligungMoeglich musterAntrag = .ja := by decide
example : bewilligungMoeglich { musterAntrag with deutschMangelhaft := .ja } = .nein := mangelndes_deutsch_schliesst_aus _ rfl
example : bewilligungMoeglich { musterAntrag with grundwissenFehlt := .ja } = .nein := by decide
example : bewilligungMoeglich { musterAntrag with grundwissenFehlt := .offen } = .offen := by decide
example : bewilligungMoeglich { musterAntrag with nurInKrankenanstalten := false } = .nein := by decide
example : bewilligungMoeglich { musterAntrag with gleichwertigeAusbildungAusserhalbEwr := false } = .nein := by decide

/-- § 17 Abs 1: Die erste Bewilligung reicht bis zu einem Jahr und kann um ein Jahr verlängert werden (zusammen zwei), eine
weitere Fortbildung dauert höchstens ein Jahr. *Lesart*: Endet sie vor dem Jahrestag, ist sie im Rahmen; am Jahrestag selbst
`offen` (Zählweise), danach nein. `erstmalig` meint die Gesamtdauer der ersten Bewilligung samt Verlängerung, nicht eine
einzelne Bewilligung. `none`: Ende vor Beginn.
@key 10010804/p17/abs1/satz2 -/
def dauerImRahmen (erstmalig : Bool) (beginn ende : Datum) : Option Wertung :=
  if Datum.lt ende beginn then none
  else
    let jahrestag := beginn.plusJahre (if erstmalig then 2 else 1)
    some (if Datum.lt ende jahrestag then .ja else if ende = jahrestag then .offen else .nein)

example : dauerImRahmen false ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = some .ja := by decide +kernel
example : dauerImRahmen false ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some .offen := by decide +kernel
example : dauerImRahmen false ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel
example : dauerImRahmen true ⟨2026, 3, 1⟩ ⟨2027, 8, 31⟩ = some .ja := by decide +kernel
example : dauerImRahmen true ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = some .nein := by decide +kernel
example : dauerImRahmen true ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none := by decide +kernel

/-- § 17 Abs 1 Satz 3: Eine weitere Fortbildung ist frühestens nach Ablauf von fünf Jahren möglich. Das Gesetz sagt nicht, ab wann
die fünf Jahre laufen. *Lesarten*: ab dem Ende der letzten (streng) oder ab deren Beginn; dazwischen `offen`. Der fünfte
Jahrestag selbst gilt als noch nicht ‚nach Ablauf‘. `none`: neuer Beginn vor dem 1. Jänner 2014 oder unmögliche Reihenfolge der Tage.
@key 10010804/p17/abs1/satz3 -/
def weitereFortbildung (letzterBeginn letztesEnde neuerBeginn : Datum) : Option Wertung :=
  if Datum.lt letztesEnde letzterBeginn || Datum.lt neuerBeginn letztesEnde then none
  else abStichtag ⟨2014, 1, 1⟩ neuerBeginn
    (if Datum.lt (letztesEnde.plusJahre 5) neuerBeginn then .ja
     else if Datum.le neuerBeginn (letzterBeginn.plusJahre 5) then .nein else .offen)

theorem weitere_fortbildung_nach_fuenf_jahren (b e n : Datum) (hn : Datum.lt n ⟨2014, 1, 1⟩ = false)
    (hr : Datum.lt e b = false) (hr' : Datum.lt n e = false) (h : Datum.lt (e.plusJahre 5) n = true) :
    weitereFortbildung b e n = some .ja := by
  simp [weitereFortbildung, abStichtag, hn, hr, hr', h]

example : weitereFortbildung ⟨2019, 4, 1⟩ ⟨2020, 3, 31⟩ ⟨2025, 4, 1⟩ = some .ja := by decide +kernel
example : weitereFortbildung ⟨2019, 4, 1⟩ ⟨2020, 3, 31⟩ ⟨2025, 4, 1⟩ = some .ja :=
  weitere_fortbildung_nach_fuenf_jahren _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
example : weitereFortbildung ⟨2019, 4, 1⟩ ⟨2020, 3, 31⟩ ⟨2025, 3, 31⟩ = some .offen := by decide +kernel
example : weitereFortbildung ⟨2019, 4, 1⟩ ⟨2020, 3, 31⟩ ⟨2024, 4, 1⟩ = some .nein := by decide +kernel
example : weitereFortbildung ⟨2005, 1, 1⟩ ⟨2005, 12, 31⟩ ⟨2013, 1, 1⟩ = none := by decide +kernel

/-! ## § 19: Berufssitz -/

/-- § 19 Abs 1: Freiberuflich braucht es einen Berufssitz in Österreich, außer bei vorübergehender Ausübung nach § 21.
@key 10010804/p19/abs1 -/
def berufssitzNoetig (stichtag : Datum) (freiberuflich voruebergehend21 : Bool) : Option Bool :=
  abStichtag ⟨2008, 4, 10⟩ stichtag (freiberuflich && !voruebergehend21)

example : berufssitzNoetig ⟨2026, 12, 26⟩ true false = some true := by decide +kernel
example : berufssitzNoetig ⟨2026, 12, 26⟩ true true = some false := by decide +kernel
example : berufssitzNoetig ⟨2026, 12, 26⟩ false false = some false := by decide +kernel

/-! ## § 21: vorübergehende Dienstleistung aus dem EWR oder der Schweiz -/

/-- Was das Gremium zur Nachprüfung nach § 21 Abs 4 bis 6 bisher entschieden hat. -/
inductive Nachpruefung where
  /-- keine Entscheidung -/
  | keine
  | positiv
  /-- wesentlicher Unterschied festgestellt, Eignungsprüfung offen -/
  | wesentlicherUnterschied
  /-- nach nicht bestandener Eignungsprüfung untersagt -/
  | untersagt
  deriving DecidableEq

structure Dienstleistung where
  /-- § 21 Abs 1: Staatsangehörigkeit (EWR oder Schweiz), rechtmäßige Berufsausübung dort, nur vorübergehend. -/
  voraussetzungenAbs1 : Wertung := .offen
  /-- § 21 Abs 2: Die Leistung erfordert einen vorübergehenden Aufenthalt im Bundesgebiet; nur dann ist zu melden. -/
  aufenthaltImInland : Bool
  vollstaendigGemeldet : Bool
  /-- § 12 Abs 1 Z 4 oder 5 oder Abs 2a: Qualifikation wird vor der Aufnahme nachgeprüft (Abs 4). -/
  nachpruefungNoetig : Bool
  unterlagenVollstaendigAm : Datum
  nachpruefung : Nachpruefung

/-- § 21 Abs 5 und 7 Z 1: Die Entscheidungsfrist von zwei Monaten ist vorbei. Ein Ende an einem freien Tag lässt das Modell offen
(*Lesart*). -/
def fristAbgelaufen (d : Dienstleistung) (tag : Datum) : Wertung :=
  (Fristende.rechtzeitigMitOderOhneVerschiebung (d.unterlagenVollstaendigAm.plusMonate 2) tag).nicht

/-- § 21 Abs 1, 2, 4, 6 und 7: Darf die Dienstleistung an diesem Tag beginnen? Ohne Aufenthalt im Inland verlangt Abs 2 keine
Meldung, und die Nachprüfung knüpft an die Meldung an. Eine Untersagung oder ein festgestellter wesentlicher Unterschied
(Abs 6) gehen vor. Der Fall einer festgestellten, noch nicht geprüften
Lücke ist `offen`: Abs 7 nennt den Fristablauf, Abs 6 eine Prüfung danach.
@key 10010804/p21/abs1
@key 10010804/p21/abs2
@key 10010804/p21/abs4
@key 10010804/p21/abs5/satz2
@key 10010804/p21/abs6
@key 10010804/p21/abs7 -/
def darfBeginnen (d : Dienstleistung) (tag : Datum) : Option Wertung :=
  abStichtag ⟨2022, 5, 25⟩ tag
    (Wertung.und d.voraussetzungenAbs1
      (match d.nachpruefung with
       | .untersagt => .nein
       | .wesentlicherUnterschied => .offen
       | n =>
         if !d.aufenthaltImInland then .ja
         else if !d.vollstaendigGemeldet then .nein
         else if !d.nachpruefungNoetig then .ja
         else if n = .positiv then .ja else fristAbgelaufen d tag))

/-- Abs 7 Z 2: Ohne Nachprüfung darf sofort nach vollständiger Meldung begonnen werden (ausgewiesen: folgt aus den Zweigen). -/
theorem ohne_nachpruefung_sofort (d : Dienstleistung) (t : Datum) (ht : Datum.lt t ⟨2022, 5, 25⟩ = false)
    (h1 : d.voraussetzungenAbs1 = .ja) (hm : d.vollstaendigGemeldet = true) (hn : d.nachpruefungNoetig = false)
    (hk : d.nachpruefung = .keine) : darfBeginnen d t = some .ja := by
  cases ha : d.aufenthaltImInland <;> simp [darfBeginnen, abStichtag, ht, h1, ha, hm, hn, hk, Wertung.und]

/-- § 21 Abs 3 Satz 1: Die Meldung ist einmal jährlich zu erneuern, wenn im betreffenden Jahr wieder Dienstleistungen geplant sind.
*Lesart*: ‚Jahr‘ als Zeitraum von zwölf Monaten ab der letzten Meldung oder als Kalenderjahr; stimmen beide nicht überein oder ist der Jahrestag selbst erreicht (§ 902 ABGB), `offen`.
@key 10010804/p21/abs3/satz1 -/
def meldungGilt (letzteMeldung tag : Datum) : Option Wertung :=
  if Datum.lt tag letzteMeldung then none
  else abStichtag ⟨2022, 5, 25⟩ tag
    (let zwoelfMonate : Wertung := if Datum.lt tag (letzteMeldung.plusJahre 1) then .ja
       else if tag = letzteMeldung.plusJahre 1 then .offen else .nein
     let kalenderjahr : Wertung := if tag.jahr = letzteMeldung.jahr then .ja else .nein
     if zwoelfMonate = kalenderjahr then kalenderjahr else .offen)

def musterDienstleistung : Dienstleistung := ⟨.ja, true, true, true, ⟨2026, 3, 2⟩, .keine⟩

/-! Zwei Monate ab dem 2. März 2026 enden am Samstag, dem 2. Mai. -/
example : darfBeginnen musterDienstleistung ⟨2026, 5, 2⟩ = some .nein := by decide +kernel
example : darfBeginnen musterDienstleistung ⟨2026, 5, 4⟩ = some .offen := by decide +kernel
example : darfBeginnen musterDienstleistung ⟨2026, 5, 5⟩ = some .ja := by decide +kernel
example : darfBeginnen { musterDienstleistung with nachpruefung := .positiv } ⟨2026, 3, 3⟩ = some .ja := by decide +kernel
example : darfBeginnen { musterDienstleistung with nachpruefung := .untersagt } ⟨2026, 8, 3⟩ = some .nein := by decide +kernel
example : darfBeginnen { musterDienstleistung with nachpruefung := .wesentlicherUnterschied } ⟨2026, 8, 3⟩ = some .offen := by decide +kernel
example : darfBeginnen { musterDienstleistung with vollstaendigGemeldet := false } ⟨2026, 8, 3⟩ = some .nein := by decide +kernel
example : darfBeginnen { musterDienstleistung with nachpruefungNoetig := false } ⟨2026, 3, 3⟩ = some .ja :=
  ohne_nachpruefung_sofort _ _ (by decide +kernel) rfl rfl rfl rfl
example : darfBeginnen { musterDienstleistung with nachpruefung := .untersagt, aufenthaltImInland := false } ⟨2026, 8, 3⟩ = some .nein := by
  decide +kernel
example : darfBeginnen { musterDienstleistung with nachpruefung := .untersagt, nachpruefungNoetig := false } ⟨2026, 8, 3⟩ = some .nein := by
  decide +kernel
example : darfBeginnen { musterDienstleistung with aufenthaltImInland := false, vollstaendigGemeldet := false } ⟨2026, 3, 3⟩ = some .ja := by
  decide +kernel
example : darfBeginnen { musterDienstleistung with voraussetzungenAbs1 := .nein } ⟨2026, 8, 3⟩ = some .nein := by decide +kernel
example : darfBeginnen musterDienstleistung ⟨2022, 5, 24⟩ = none := by decide +kernel
/-- Zwei Monate ab 31. März 2026 enden am Sonntag, dem 31. Mai: am Montag offen. -/
example : darfBeginnen { musterDienstleistung with unterlagenVollstaendigAm := ⟨2026, 3, 31⟩ } ⟨2026, 6, 1⟩ = some .offen := by
  decide +kernel
example : meldungGilt ⟨2026, 3, 2⟩ ⟨2026, 12, 31⟩ = some .ja := by decide +kernel
example : meldungGilt ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ = some .offen := by decide +kernel
example : meldungGilt ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .offen := by decide +kernel
example : meldungGilt ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel
example : meldungGilt ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

end AustrianLawLean.HebG.Ausuebung
