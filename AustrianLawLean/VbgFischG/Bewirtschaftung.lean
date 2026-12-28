import AustrianLawLean.VbgFischG.Revier

/-!
# Vorarlberger Fischereigesetz: Reviere, Kataster, Besatz, Pflichten und Angelteiche

Keine Rechtsauskunft. Siehe README.

Fassung: Gesetzesnummer 20000571, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; RIS, geltende Fassung und, wo genannt,
Vorfassungen, abgerufen am 28. Dezember 2026. § 1 (`LVB40007497`), § 5 (`LVB40007501`), § 7 (`LVB40007523`, ab 1. Jänner 2014), § 11 (`LVB40007506`), § 15 (`LVB40038847`, ab
4. September 2019), § 16 (`LVB40038848`, ab 4. September 2019), § 17 (`LVB40038849`), § 19 (`LVB40038850`, ab 4. September 2019).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 5 Abs 1:** „Jedes Fischgewässer, ausgenommen Fischzuchtanlagen und Angelteiche, muss zu einem Fischereirevier gehören.“
* **§ 7 Abs 4:** „Änderungen im Bestand oder in der Abgrenzung verpachteter Fischereireviere dürfen ohne Zustimmung des Pächters erst
  nach Beendigung des Pachtverhältnisses wirksam werden.“ Und: „kann eine solche Änderung erst für den Zeitpunkt festgesetzt werden,
  in dem beim Letzten das Pachtverhältnis endet.“
* **§ 11 Abs 2:** „Jeder hat das Recht, in den Fischereikataster während der Amtsstunden Einsicht zu nehmen“
* **§ 16 Abs 1 Satz 3:** „Das Aussetzen mechanisch, thermisch oder gentechnisch veränderter Fischeier oder Fische ist verboten.“
* **§ 16 Abs 3 Satz 1:** „Die Regenbogenforelle darf in Fischgewässern, in denen die Bachforelle ihren natürlichen Lebensraum hat,
  nicht ausgesetzt werden.“
* **§ 17 Abs 1 Satz 2:** „Soweit nicht besondere Verhältnisse Bewirtschaftungsmaßnahmen erfordern, gilt als nachhaltige
  Bewirtschaftung auch die Sorge dafür, dass die Fischerei nicht ausgeübt wird.“
* **§ 19 Abs 2 Satz 2:** „Er hat Personen, die keine Kenntnisse über die Fischerei mit Angelgeräten haben, entsprechend zu
  unterweisen und anzuhalten.“

## Geltungsbeginn

§§ 5 und 11 gelten seit 1. Jänner 2001, § 7 in der gelesenen Fassung seit 1. Jänner 2014, § 16 im gerechneten
Teil seit 1. Jänner 2017 (seit 4. September 2019 nennt Abs 2 zusätzlich die Bedingungen der Bewilligung), §§ 15 und 19 seit
4. September 2019. § 17 ist seit 2001 im gerechneten Teil gleich. Wo ein Tag Eingabe ist und davor liegt: `none`.

## Lesarten

* **Letzter Tag der Pacht (§ 7 Abs 4):** Satz 1 verlangt „nach Beendigung“, Satz 2 nennt den Zeitpunkt der Beendigung; eine
  Änderung am letzten Tag selbst ist `offen`.
* **Nichtausübung (§ 17 Abs 1 Satz 2):** Der Satz gibt eine hinreichende Bedingung; aus ihrem Fehlen folgt nichts.
* **Passender Bestand (§ 17 Abs 1):** Entspricht der Bestand den Verhältnissen, ist die Pflicht erfüllt, auch wenn besondere
  Verhältnisse vorliegen; ob diese darüber hinaus Maßnahmen verlangen, regelt der Text nicht ausdrücklich.

## Rechtsprechung

Keine Entscheidung zu den hier gerechneten Bestimmungen in der geltenden Fassung gefunden (Abfragen am 28. Dezember 2026: VwGH und
Landesverwaltungsgerichte zur Norm ‚Vlbg FischereiG‘, Landesverwaltungsgerichte Volltext ‚Fischereigesetz‘, Justiz Volltext
‚Vorarlberg Fischereigesetz‘; VfGH nicht abgefragt).

## Befunde

* **Regenbogenforelle (`regenbogen_nie_im_bachforellenraum`):** Im Lebensraum der Bachforelle hilft auch eine Bewilligung nicht.
* **Verpachtete Reviere (`laufende_pacht_hindert`):** Ohne Zustimmung der Pächter kann eine Änderung nicht vor dem Ende der letzten
  betroffenen Pacht wirken.

## Nicht modelliert

* § 4 (Fischereirecht: Privatrecht, Grundbuch, Erwerb): kein hier gerechnetes Ergebnis.
* § 1 Abs 1 (Geltung der Fischerei nach diesem Gesetz), § 7 Abs 1 und 2 (Festlegung und Änderung durch Bescheid), Abs 3 Satz 2
  (kein Anspruch auf eine Zuweisung), § 11 (Führung des Katasters, Einsichtsrecht für jedermann während der Amtsstunden).
* § 15 Abs 3 bis 5 (Verordnung: Geräte, Schonzeiten, Mindestfangmaße, Ausnahmen) und § 2 (Ziele).
* Die Verordnung nach § 16 Abs 2 selbst: Ob sie eine Art erfasst, ist Eingabe.
* Auflagen, Bedingungen und Befristungen in den Bescheiden (§ 17 Abs 2, § 19 Abs 3).
-/

-- Modultabelle: Fischereigesetz §§ 1, 5, 7, 11, 15, 16, 17, 19 (Reviere, Besatz, Bewirtschaftung, Angelteiche) | `aenderungWirksamAm`, `darfAussetzen`, `nachhaltig`

namespace AustrianLawLean.VbgFischG.Bewirtschaftung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der gelesenen Fassung von § 7. -/
def standFestlegung : Datum := ⟨2014, 1, 1⟩
/-- Ab diesem Tag ist § 16 abgebildet (Fassung LGBl Nr 80/2016; die Fassung seit 4. September 2019 ergänzt nur die Verordnungsermächtigung
und die Bedingungen der Bewilligung). -/
def standBesatz : Datum := ⟨2017, 1, 1⟩
/-- Beginn der gelesenen Fassungen der §§ 15 und 19 (LGBl Nr 67/2019). -/
def standAnlagen : Datum := ⟨2019, 9, 4⟩

/-! ## Fischereireviere (§§ 5 und 7) -/

/-- § 1 Abs 2 und § 5 Abs 1: Muss das Gewässer zu einem Fischereirevier gehören? Nur Fischgewässer, nicht Fischzuchtanlagen und
Angelteiche. `none`: Das Gewässer fällt unter das Bodenseefischereigesetz, dieses Gesetz gilt nicht.

@key 20000571/p1/abs2
@key 20000571/p5/abs1 -/
def revierPflicht (bodensee fischgewaesser fischzuchtanlage angelteich : Bool) : Option Bool :=
  if bodensee then none else some (fischgewaesser && !fischzuchtanlage && !angelteich)

example : revierPflicht false true false false = some true ∧ revierPflicht false true true false = some false ∧
    revierPflicht false true false true = some false ∧ revierPflicht false false false false = some false ∧
    revierPflicht true true false false = none := by decide

/-- § 5 Abs 2: Erfüllt eine Wasserstrecke oder -fläche die Voraussetzungen eines Reviers? Beide literae müssen vorliegen:
zusammenhängend (lit a) und sachgerechte, nachhaltige Bewirtschaftung möglich (lit b).

@key 20000571/p5/abs2 -/
def erfuelltRevier (zusammenhaengend bewirtschaftbar : Wertung) : Wertung := und zusammenhaengend bewirtschaftbar

example : erfuelltRevier ja ja = ja ∧ erfuelltRevier ja nein = nein ∧ erfuelltRevier nein ja = nein ∧
    erfuelltRevier offen ja = offen := by decide

/-- § 6 Abs 1 bis 3 mit § 5 Abs 2: Ein Fischgewässer, dessen Zusammenhang oder Bewirtschaftbarkeit fehlt, bildet weder ein Eigen-
noch ein Gemeinschaftsrevier; es ist einem benachbarten Revier zuzuweisen. -/
theorem unbewirtschaftbar_wird_zugewiesen (ungeteilt : Bool) (z b : Wertung) (h : z = nein ∨ b = nein) :
    Revier.revierart ungeteilt (erfuelltRevier z b) = some .zuweisung := by
  rcases h with rfl | rfl
  · cases b <;> rfl
  · cases z <;> rfl

example : Revier.revierart true (erfuelltRevier ja nein) = some .zuweisung := unbewirtschaftbar_wird_zugewiesen _ _ _ (Or.inr rfl)
example : Revier.revierart false (erfuelltRevier nein ja) = some .zuweisung := unbewirtschaftbar_wird_zugewiesen _ _ _ (Or.inl rfl)

/-- § 7 Abs 4: Darf eine Änderung im Bestand oder in der Abgrenzung am Tag `wirksam` wirksam werden? `pachtEnden` sind die Enden der
Pachtverhältnisse der betroffenen verpachteten Reviere, deren Pächter nicht zugestimmt haben. Nach dem letzten Ende ja, vor ihm nein.
`ja` heißt nur: § 7 Abs 4 steht nicht entgegen; die übrigen Voraussetzungen der Änderung sind nicht geprüft. Am letzten Tag selbst ist offen: Satz 1 verlangt „nach Beendigung“, Satz 2 den „Zeitpunkt“, in dem das letzte Pachtverhältnis
endet. -/
def nachPachtende (wirksam : Datum) : List Datum → Wertung
  | [] => ja
  | e :: es =>
    und (if Datum.lt e wirksam then ja else if Datum.lt wirksam e then nein else offen) (nachPachtende wirksam es)

/-- § 7 Abs 4 für eine Änderung, die am Tag `wirksam` wirken soll; `none` vor dem 1. Jänner 2014 (Vorfassung nicht gelesen).

@key 20000571/p7/abs4 -/
def aenderungWirksamAm (wirksam : Datum) (pachtEnden : List Datum) : Option Wertung :=
  if Datum.lt wirksam standFestlegung then none else some (nachPachtende wirksam pachtEnden)

example : aenderungWirksamAm ⟨2027, 1, 1⟩ [] = some ja ∧
    aenderungWirksamAm ⟨2027, 1, 1⟩ [⟨2026, 12, 31⟩] = some ja ∧
    aenderungWirksamAm ⟨2026, 12, 31⟩ [⟨2026, 12, 31⟩] = some offen ∧
    aenderungWirksamAm ⟨2026, 12, 30⟩ [⟨2026, 12, 31⟩] = some nein ∧
    aenderungWirksamAm ⟨2027, 1, 1⟩ [⟨2026, 12, 31⟩, ⟨2030, 3, 31⟩] = some nein ∧
    aenderungWirksamAm ⟨2030, 4, 1⟩ [⟨2026, 12, 31⟩, ⟨2030, 3, 31⟩] = some ja ∧
    aenderungWirksamAm ⟨2013, 12, 31⟩ [] = none := by decide

/-- Ein einziges noch laufendes Pachtverhältnis ohne Zustimmung hält die Änderung für alle betroffenen Reviere auf. -/
theorem laufende_pacht_hindert (w e : Datum) (es : List Datum) (he : e ∈ es) (h : Datum.lt w e = true)
    (h' : Datum.lt e w = false) : nachPachtende w es = nein := by
  induction es with
  | nil => simp at he
  | cons a as ih =>
    rcases List.mem_cons.mp he with rfl | hm
    · simp [nachPachtende, h, h', und]
    · simp only [nachPachtende, ih hm]
      cases (if Datum.lt a w = true then ja else if Datum.lt w a = true then nein else offen) <;> rfl

example : nachPachtende ⟨2027, 6, 1⟩ [⟨2026, 1, 1⟩, ⟨2028, 1, 1⟩] = nein :=
  laufende_pacht_hindert _ ⟨2028, 1, 1⟩ _ (by simp) (by decide) (by decide)

/-- § 7 Abs 3 Satz 1: Parteistellung des Fischereiberechtigten im Verfahren zur Festlegung. `none`: Über andere Personen sagt der
Satz nichts.

@key 20000571/p7/abs3/satz1
@nicht-modelliert 20000571/p7/abs3/satz2: Verneinung eines Rechtsanspruchs auf Zuweisung ohne Voraussetzung.
@nicht-modelliert 20000571/p1/abs1: Verweis auf die Bestimmungen des Gesetzes im Ganzen.
@nicht-modelliert 20000571/p7/abs1: Festlegung durch Bescheid und seine Geltungsdauer.
@nicht-modelliert 20000571/p7/abs2: Pflicht zur Änderung bei Wegfall der Voraussetzungen.
@nicht-modelliert 20000571/p11/abs1: Führung und Inhalt des Fischereikatasters.
@nicht-modelliert 20000571/p11/abs2: Einsichtsrecht für jedermann während der Amtsstunden. -/
def parteistellung (fischereiberechtigt : Bool) : Option Bool := if fischereiberechtigt then some true else none

example : parteistellung true = some true ∧ parteistellung false = none := by decide

/-! ## Weidgerechtigkeit und Aussetzen von Fischen (§§ 15 und 16) -/

/-- § 15 Abs 1: Weidgerecht ist der Fang, wenn er den fischereikundlichen Erkenntnissen und dem Tierschutz entspricht (lit a) und mit
allgemein als geeignet angesehenen Geräten und Methoden ausgeübt wird (lit b).

@key 20000571/p15/abs1 -/
def weidgerecht (stichtag : Datum) (kundeUndTierschutz geraeteUndMethoden : Wertung) : Option Wertung :=
  if Datum.lt stichtag standAnlagen then none else some (und kundeUndTierschutz geraeteUndMethoden)

example : weidgerecht ⟨2026, 3, 1⟩ ja ja = some ja ∧ weidgerecht ⟨2026, 3, 1⟩ nein ja = some nein ∧
    weidgerecht ⟨2026, 3, 1⟩ ja nein = some nein ∧ weidgerecht ⟨2019, 9, 4⟩ ja offen = some offen ∧
    weidgerecht ⟨2019, 9, 3⟩ ja ja = none := by decide

/-- § 15 Abs 2: Wird die Fischerei so ausgeübt, wie Abs 2 verlangt? Die vier Anforderungen aus Satz 1 (`schutz`: Menschen und
Sachen; `bestand`: Fischbestand samt Lebensgrundlagen; `naturschutz`) und, bei einer nach Art 14 der FFH-Richtlinie geschützten
Art (`ffhArt14`), Satz 2: Beschränkung auf ein Ausmaß, das den günstigen Erhaltungszustand wahrt oder wiederherstellt. `none` vor
dem 4. September 2019.

@key 20000571/p15/abs2
@nicht-modelliert 20000571/p15/abs3: Verordnungsermächtigung; Schonzeiten, Mindestfangmaße und Geräte stehen in der Verordnung.
@nicht-modelliert 20000571/p15/abs4: Ermächtigung, in der Verordnung Ausnahmen vorzusehen.
@nicht-modelliert 20000571/p15/abs5: Nebenbestimmungen einer Ausnahmebewilligung nach der Verordnung. -/
def schonendeAusuebung (stichtag : Datum) (schutz bestand naturschutz : Wertung) (ffhArt14 : Bool) (erhaltungszustandGewahrt : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag standAnlagen then none else
    some (und schutz (und bestand (und naturschutz (if ffhArt14 then erhaltungszustandGewahrt else ja))))

example : schonendeAusuebung ⟨2026, 3, 1⟩ ja ja ja false nein = some ja ∧
    schonendeAusuebung ⟨2026, 3, 1⟩ ja ja ja true nein = some nein ∧
    schonendeAusuebung ⟨2026, 3, 1⟩ nein ja ja false ja = some nein ∧
    schonendeAusuebung ⟨2026, 3, 1⟩ ja nein ja false ja = some nein ∧
    schonendeAusuebung ⟨2026, 3, 1⟩ ja ja nein false ja = some nein ∧
    schonendeAusuebung ⟨2019, 9, 4⟩ ja ja ja true offen = some offen ∧
    schonendeAusuebung ⟨2019, 9, 3⟩ ja ja ja false ja = none := by decide

/-- Der beabsichtigte Besatz. `veraendert`: mechanisch, thermisch oder gentechnisch veränderte Eier oder Fische. `regenbogenforelle`
und `bachforellenraum`: die Art und ob die Bachforelle in dem Fischgewässer ihren natürlichen Lebensraum hat. `verordnungVerboten`
und `bewilligungNoetig`: Verordnung nach Abs 2. `unionsBeschraenkung`: Beschränkung nach der VO (EU) 1143/2014. -/
structure Besatz where
  keineBeeintraechtigungZuErwarten : Wertung
  oekologischVertretbaresMass : Wertung
  veraendert : Bool
  regenbogenforelle : Bool
  bachforellenraum : Wertung
  unionsBeschraenkung : Bool
  verordnungVerboten : Bool
  bewilligungNoetig : Bool
  bewilligt : Bool

/-- § 16 Abs 2 Satz 2: Steht diese Bestimmung der Bewilligung nach der Verordnung entgegen? Sie darf nur erteilt werden, wenn
Lebensräume und einheimische Arten im Gewässer nicht gefährdet werden (`ungefaehrdet`) und die Ziele des § 2 gewahrt bleiben. `ja`
heißt nur, dass Satz 2 nicht entgegensteht. `none` vor dem 4. September 2019 (die
Vorfassung nennt die Bedingungen nicht). In `Besatz` ist `bewilligt` die erteilte Bewilligung.

@key 20000571/p16/abs2 -/
def bewilligungErteilbar (stichtag : Datum) (ungefaehrdet zieleGewahrt : Wertung) : Option Wertung :=
  if Datum.lt stichtag standAnlagen then none else some (und ungefaehrdet zieleGewahrt)

example : bewilligungErteilbar ⟨2026, 3, 1⟩ ja ja = some ja ∧ bewilligungErteilbar ⟨2026, 3, 1⟩ nein ja = some nein ∧
    bewilligungErteilbar ⟨2019, 9, 4⟩ ja nein = some nein ∧ bewilligungErteilbar ⟨2019, 9, 3⟩ ja ja = none := by decide

/-- § 16: Dürfen die Fische ausgesetzt werden? Alle Schranken des Abs 1 bis 3 zugleich. `ja` heißt nur, dass § 16 nicht entgegensteht
(„dürfen nur“); Bewilligungen nach anderen Gesetzen sind nicht geprüft.

@key 20000571/p16/abs1
@key 20000571/p16/abs2
@key 20000571/p16/abs3 -/
def besatzZulaessig (b : Besatz) : Wertung :=
  und b.keineBeeintraechtigungZuErwarten <|
  und b.oekologischVertretbaresMass <|
  und (ofBool (!b.veraendert && !b.unionsBeschraenkung && !b.verordnungVerboten && (!b.bewilligungNoetig || b.bewilligt)))
    (nicht (und (ofBool b.regenbogenforelle) b.bachforellenraum))

/-- § 16 für einen Besatz am Tag `tag`; `none` vor dem 1. Jänner 2017. -/
def darfAussetzen (stichtag : Datum) (b : Besatz) : Option Wertung :=
  if Datum.lt stichtag standBesatz then none else some (besatzZulaessig b)

def musterBesatz : Besatz := ⟨ja, ja, false, false, nein, false, false, false, false⟩

example : besatzZulaessig musterBesatz = ja ∧
    besatzZulaessig { musterBesatz with veraendert := true } = nein ∧
    besatzZulaessig { musterBesatz with regenbogenforelle := true, bachforellenraum := ja } = nein ∧
    besatzZulaessig { musterBesatz with regenbogenforelle := true, bachforellenraum := nein } = ja ∧
    besatzZulaessig { musterBesatz with regenbogenforelle := true, bachforellenraum := offen } = offen ∧
    besatzZulaessig { musterBesatz with bachforellenraum := ja } = ja ∧
    besatzZulaessig { musterBesatz with bewilligungNoetig := true } = nein ∧
    besatzZulaessig { musterBesatz with bewilligungNoetig := true, bewilligt := true } = ja ∧
    besatzZulaessig { musterBesatz with verordnungVerboten := true, bewilligt := true } = nein ∧
    besatzZulaessig { musterBesatz with unionsBeschraenkung := true } = nein ∧
    besatzZulaessig { musterBesatz with keineBeeintraechtigungZuErwarten := nein } = nein ∧
    besatzZulaessig { musterBesatz with oekologischVertretbaresMass := offen } = offen := by decide

/-- § 16 Abs 3: Die Regenbogenforelle darf, wo die Bachforelle ihren natürlichen Lebensraum hat, auch mit Bewilligung und ohne
Beeinträchtigung des Naturhaushalts nicht ausgesetzt werden. -/
theorem regenbogen_nie_im_bachforellenraum (b : Besatz) (h : b.regenbogenforelle = true) (hr : b.bachforellenraum = ja) :
    besatzZulaessig b = nein := by
  unfold besatzZulaessig
  simp only [h, hr, ofBool, und, nicht]
  cases b.keineBeeintraechtigungZuErwarten <;> cases b.oekologischVertretbaresMass <;>
    cases (!b.veraendert && !b.unionsBeschraenkung && !b.verordnungVerboten && (!b.bewilligungNoetig || b.bewilligt)) <;> rfl

/-- Regenbogenforelle im Bachforellenraum, mit Bewilligung. -/
def mitBewilligung : Besatz :=
  ⟨ja, ja, false, true, ja, false, false, true, true⟩

example : besatzZulaessig mitBewilligung = nein := regenbogen_nie_im_bachforellenraum _ rfl rfl

example : darfAussetzen ⟨2017, 1, 1⟩ musterBesatz = some ja ∧ darfAussetzen ⟨2016, 12, 31⟩ musterBesatz = none := by decide

/-! ## Pflichten des Bewirtschafters (§ 17) -/

/-- § 17 Abs 1: Wird nachhaltig bewirtschaftet? `bestandEntspricht`: Art, Altersstufe und Größe des Bestands entsprechen den
Verhältnissen des Gewässers. Wer dafür sorgt, dass gar nicht gefischt wird, bewirtschaftet ebenfalls nachhaltig, soweit keine
besonderen Verhältnisse Maßnahmen erfordern.

@key 20000571/p17/abs1 -/
def nachhaltig (bestandEntspricht sorgtFuerFangruhe besondereVerhaeltnisse : Wertung) : Wertung :=
  oder bestandEntspricht (und sorgtFuerFangruhe (nicht besondereVerhaeltnisse))

example : nachhaltig ja nein ja = ja ∧ nachhaltig nein ja nein = ja ∧ nachhaltig nein ja ja = nein ∧
    nachhaltig nein nein nein = nein ∧ nachhaltig nein ja offen = offen := by decide

/-- § 17 Abs 2: Die Behörde hat die Maßnahmen vorzuschreiben, wenn der Bewirtschafter der Pflicht nach Abs 1 nicht nachkommt.

@key 20000571/p17/abs2 -/
def massnahmenVorzuschreiben (nachhaltigBewirtschaftet : Wertung) : Wertung := nicht nachhaltigBewirtschaftet

/-- § 17 Abs 3: Die Vorschreibungen sind aufzuheben, wenn wieder nach Abs 1 bewirtschaftet wird (lit a) oder ein Bewirtschaftungsplan
vorliegt, der eine nachhaltige Bewirtschaftung vorsieht, und zu erwarten ist, dass nach ihm bewirtschaftet wird (lit b).

@key 20000571/p17/abs3 -/
def vorschreibungAufzuheben (wiederNachhaltig planSiehtNachhaltigVor befolgungZuErwarten : Wertung) : Wertung :=
  oder wiederNachhaltig (und planSiehtNachhaltigVor befolgungZuErwarten)

example : vorschreibungAufzuheben ja nein nein = ja ∧ vorschreibungAufzuheben nein ja ja = ja ∧
    vorschreibungAufzuheben nein ja nein = nein ∧ vorschreibungAufzuheben nein nein ja = nein ∧
    massnahmenVorzuschreiben ja = nein ∧ massnahmenVorzuschreiben nein = ja ∧ massnahmenVorzuschreiben offen = offen := by decide

/-! ## Fischzuchtanlagen und Angelteiche (§ 19) -/

/-- § 19 Abs 1: Darf die Anlage betrieben werden? Einrichtungen, Betriebsmittel, ausreichende Wasserversorgung und keine zu erwartende
Beeinträchtigung von Fischgewässern. Der Satz nennt notwendige Voraussetzungen („nur betrieben werden, wenn“): `ja` heißt nur,
dass § 19 Abs 1 nicht entgegensteht; andere Bewilligungen sind nicht geprüft.

@key 20000571/p19/abs1 -/
def anlageBetreibbar (stichtag : Datum) (einrichtungen betriebsmittel wasserversorgung keineBeeintraechtigung : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag standAnlagen then none else
    some (und einrichtungen (und betriebsmittel (und wasserversorgung keineBeeintraechtigung)))

example : anlageBetreibbar ⟨2026, 3, 1⟩ ja ja ja ja = some ja ∧ anlageBetreibbar ⟨2026, 3, 1⟩ nein ja ja ja = some nein ∧
    anlageBetreibbar ⟨2026, 3, 1⟩ ja nein ja ja = some nein ∧ anlageBetreibbar ⟨2026, 3, 1⟩ ja ja nein ja = some nein ∧
    anlageBetreibbar ⟨2026, 3, 1⟩ ja ja ja nein = some nein ∧ anlageBetreibbar ⟨2019, 9, 4⟩ ja ja offen ja = some offen ∧
    anlageBetreibbar ⟨2019, 9, 3⟩ ja ja ja ja = none := by decide

/-- § 19 Abs 2 Satz 2: Muss der Betreiber des Angelteichs die Person unterweisen und anhalten? Wer keine Kenntnisse über das Angeln
hat.

@key 20000571/p19/abs2/satz2
@nicht-modelliert 20000571/p19/abs2/satz1: Sorge für den Tierschutz ohne eigene Schwelle; als Teil der Wertung `abs2Erfuellt` in `anlageMassnahmen`. -/
def unterweisungNoetig (stichtag : Datum) (angelteich kenntnisse : Bool) : Option Bool :=
  if Datum.lt stichtag standAnlagen then none else some (angelteich && !kenntnisse)

example : unterweisungNoetig ⟨2026, 3, 1⟩ true false = some true ∧ unterweisungNoetig ⟨2026, 3, 1⟩ true true = some false ∧
    unterweisungNoetig ⟨2019, 9, 4⟩ false false = some false ∧ unterweisungNoetig ⟨2019, 9, 3⟩ true false = none := by decide

/-- § 19 Abs 3: Die Behörde hat Maßnahmen vorzuschreiben, wenn der Betreiber den Pflichten nach Abs 1 oder 2 nicht nachkommt.

@key 20000571/p19/abs3 -/
def anlageMassnahmen (stichtag : Datum) (abs1Erfuellt abs2Erfuellt : Wertung) : Option Wertung :=
  if Datum.lt stichtag standAnlagen then none else some (nicht (und abs1Erfuellt abs2Erfuellt))

example : anlageMassnahmen ⟨2026, 3, 1⟩ ja ja = some nein ∧ anlageMassnahmen ⟨2026, 3, 1⟩ ja nein = some ja ∧
    anlageMassnahmen ⟨2026, 3, 1⟩ nein ja = some ja ∧ anlageMassnahmen ⟨2019, 9, 4⟩ ja offen = some offen ∧
    anlageMassnahmen ⟨2019, 9, 3⟩ ja ja = none := by decide

end AustrianLawLean.VbgFischG.Bewirtschaftung
