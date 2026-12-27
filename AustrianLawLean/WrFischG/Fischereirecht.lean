import AustrianLawLean.ABGB.GesbRAufloesung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Fischereigesetz: Wem das Fischereirecht zusteht

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 27. Dezember 2026, § 1 (`LWI40008631`), § 3 (`LWI40008633`), § 4 (`LWI40008634`),
§ 5 (`LWI40008635`), § 6 (`LWI40008636`), § 7 (`LWI40008637`); Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen
im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘, LGBl Nr 1/1948.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 1 Abs 3:** „Krusten- und Muscheltiere sowie für die Fischnahrung geeignete Wassertiere und Pflanzen dürfen den Fischwässern nur
  vom Fischereiausübungsberechtigten (§ 27) selbst oder mit dessen Erlaubnis entnommen werden.“
* **§ 3 Abs 1:** „Das Fischereirecht steht mit Ausnahme der in den §§ 4 und 7, Abs. 2, behandelten Fischereirechte grundsätzlich dem
  Eigentümer des Bettes des Gewässers zu.“
* **§ 3 Abs 2:** „Das Eigentum an Ufergrundstücken und Wasserbenutzungsrechte bilden keinen Rechtstitel für das Fischereirecht.“
* **§ 4 Abs 1:** „so spricht die Vermutung für das Bestehen eines solchen Fischereirechtes.“
* **§ 5 Abs 2:** die Genehmigung darf „nur erteilt werden“, „wenn ein Nachteil für die Ertragsfähigkeit und für die ordnungsmäßige
  Ausübung der Fischerei nicht zu besorgen ist.“
* **§ 7 Abs 4:** „Durch diese Zuweisung des neuen Fischwassers geht das Fischereirecht in dem etwa nicht zur Verlandung bestimmten
  Altarme, sofern er mit dem Wasserlaufe wenigstens zeitweise noch in Verbindung steht, nicht verloren.“

## Geltungsbeginn

Die gelesenen Fassungen stehen im RIS ab 1. Jänner 2014 (ältere sind dort nicht geführt). Die Funktionen mit einem Tag antworten für
frühere Tage mit `none`; die anderen (§§ 3 Abs 2, 4, 6, 7 Abs 3) kennen keinen Tag und geben nur den gelesenen Wortlaut wieder. Die Anmeldefrist des § 4 lief am 31. Dezember 1948 ab; ob § 4 damals gleich lautete, ist nicht geprüft.

## Lesarten

* **§ 1 Abs 5:** Die Ausnahmen nehmen den ganzen Sachverhalt aus dem Gesetz; dann gibt `darfEntnehmen` ‚nicht anwendbar‘ und
  sagt nichts darüber, ob die Entnahme nach anderem Recht erlaubt ist.
* **§ 4 Abs 1, 30 Jahre:** Bei Anmeldung am 31. Dezember 1948 genügt ein Beginn am 31. Dezember 1918. Bei einem Beginn am
  1. Jänner 1919 hängt es von der Zählweise ab, ob 30 volle Jahre erreicht sind: offen. Die Vermutung ist widerlegbar; fehlt sie, ist über das
  Recht nichts gesagt.
* **§ 7 Abs 4 und 5:** Für den zur Verlandung bestimmten Altarm sagt der Text nichts: nicht geregelt.

## Rechtsprechung

Abfragen am 27. Dezember 2026 (VwGH, Justiz, VfGH, LVwG, Norm ‚FischereiG Wr‘ und ‚Wiener Fischereigesetz‘, Rechtssätze und
Entscheidungstexte): Einziger Treffer: LVwG Niederösterreich LVwG-AV-555/001-2015 vom 16. Februar 2016
(ECLI:AT:LVWGNI:2016:LVwG.AV.555.001.2015), Entscheidung und Rechtssatz in einer Gebührensache; der Rechtssatz betrifft § 78 AVG,
die Entscheidung gibt §§ 9 und 10 wieder, ohne sie auszulegen. Zu den Bestimmungen dieses Moduls kein Treffer.

## Befunde

* **Das Ufer gibt kein Fischereirecht (`ufer_kein_titel`):** Wer nur das Ufergrundstück oder ein Wasserbenutzungsrecht hat, hat damit
  kein Fischereirecht.
* **Die Anmeldefrist von 1948 ist entscheidend (`versaeumt_ohne_entschaedigung`):** Ein altes Fischereirecht in fremdem Gewässer, das
  bis Ende 1948 nicht angemeldet war, steht ohne Entschädigung dem Bett-Eigentümer oder der Stadt Wien zu, gleich was der Magistrat
  dazu entschieden hätte.

## Nicht modelliert

* @nicht-modelliert 20000446/p1/abs1: Begriff Fischwasser (Eignung für Fischzucht und -haltung).
* @nicht-modelliert 20000446/p1/abs2: Umschreibung des Fischereirechts (hegen, fangen, aneignen).
* @nicht-modelliert 20000446/p1/abs4: sinngemäße Anwendung auf die anderen Wassertiere; Ausnahmen durch Verordnung.
* @nicht-modelliert 20000446/p4/abs2/satz3: Regelung der Ausübung in der Zwischenzeit durch den Magistrat (Rücksicht auf die bisherige Art).
* @nicht-modelliert 20000446/p4/abs3: Zuständigkeit des Magistrats unter Ausschluss des Zivilrechtsweges.
* §§ 2 (Hegepflicht) und 8 (Fischereikataster).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 bis 7 Wiener Fischereigesetz: Ausnahmen vom Gesetz, Fischereirecht am Gewässerbett, alte Rechte, neue Gewässer | `ufer_kein_titel`, `versaeumt_ohne_entschaedigung`, `altarm_getrennt`

namespace AustrianLawLean.WrFischG.Fischereirecht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.GesbRAufloesung (minusMonate)

/-- Erster Tag, für den die gelesenen Fassungen im RIS geführt sind. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-! ## Ausnahmen und Entnahme anderer Wassertiere (§ 1) -/

/-- Die Tatbestände des § 1 Abs 5. -/
inductive Ausnahmefall where
  /-- Teichwirtschaft oder Fischzuchtanstalt: dient sie im Wesentlichen der Fischproduktion, ist sie vom Magistrat anerkannt? -/
  | teichwirtschaft (imWesentlichenProduktion : Wertung) (anerkannt : Bool)
  /-- Entnahme im Rahmen einer von der Naturschutzbehörde veranlassten wissenschaftlichen Untersuchung. -/
  | untersuchung (vonNaturschutzbehoerde : Bool) (unbedingtErforderlich : Wertung) (berechtigterInKenntnis : Bool)
  /-- Entnahme bei Pflegemaßnahmen oder beim Bau und bei der Instandhaltung von Wasseranlagen. -/
  | pflegeOderWasseranlage (nurPflanzen : Bool)
  /-- Keiner der Fälle. -/
  | keiner
  deriving DecidableEq

/-- § 1 Abs 5: Findet das Gesetz keine Anwendung (`ja`)?

@key p1/abs5 -/
def ausgenommen (tag : Datum) (fall : Ausnahmefall) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (match fall with
      | .teichwirtschaft produktion anerkannt => und produktion (ofBool anerkannt)
      | .untersuchung veranlasst erforderlich kenntnis => und (ofBool (veranlasst && kenntnis)) erforderlich
      | .pflegeOderWasseranlage nurPflanzen => ofBool nurPflanzen
      | .keiner => nein)

/-- Ausgang der Frage nach der Entnahme. -/
inductive Entnahme where
  /-- § 1 Abs 3 steht nicht entgegen; er nennt nur eine notwendige Bedingung (Abs 4 erstreckt die übrigen Regeln des Gesetzes sinngemäß auf diese Tiere,
  Ausnahmen durch Verordnung). -/
  | nichtEntgegen
  | verboten
  /-- Das Gesetz ist nicht anwendbar (Abs 5); es sagt dazu nichts. -/
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 3 (Krusten- und Muscheltiere, Fischnahrung, Pflanzen): Darf jemand sie entnehmen? Berechtigt ist der
Fischereiausübungsberechtigte selbst oder wer seine Erlaubnis hat.

@key p1/abs3 -/
def darfEntnehmen (tag : Datum) (ausuebungsberechtigt mitErlaubnis : Bool) (fall : Ausnahmefall) : Option Entnahme :=
  (ausgenommen tag fall).map fun a =>
    if ausuebungsberechtigt || mitErlaubnis then (if a = ja then .nichtAnwendbar else .nichtEntgegen)
    else match a with
      | ja => .nichtAnwendbar
      | nein => .verboten
      | offen => .offen

/-- Die Entnahme ohne Erlaubnis ist verboten; bei der angekündigten Untersuchung der Naturschutzbehörde gilt das Gesetz nicht, bei
Pflegemaßnahmen nur für Pflanzen. -/
example : darfEntnehmen ⟨2026, 6, 1⟩ false false .keiner = some .verboten ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false true .keiner = some .nichtEntgegen ∧
    darfEntnehmen ⟨2026, 6, 1⟩ true false .keiner = some .nichtEntgegen ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.untersuchung true ja true) = some .nichtAnwendbar ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.untersuchung true ja false) = some .verboten ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.untersuchung false ja true) = some .verboten ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.untersuchung true offen true) = some .offen ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.pflegeOderWasseranlage true) = some .nichtAnwendbar ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.pflegeOderWasseranlage false) = some .verboten ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.teichwirtschaft ja true) = some .nichtAnwendbar ∧
    darfEntnehmen ⟨2026, 6, 1⟩ false false (.teichwirtschaft ja false) = some .verboten ∧
    darfEntnehmen ⟨2013, 12, 31⟩ false false .keiner = none := by decide +kernel

/-! ## Das Fischereirecht am Gewässerbett (§ 3) -/

/-- Wem das Fischereirecht nach § 3 Abs 1 zusteht. -/
inductive Berechtigter where
  | betteigentuemer
  | stadtWien
  deriving DecidableEq, Repr

/-- Wie das Gewässerbett im Grundbuch steht. -/
inductive Grundbuchslage where
  /-- Wegen der Eigenschaft als öffentliches Gut in kein öffentliches Buch aufgenommen. -/
  | oeffentlichNichtAufgenommen
  /-- Als öffentliches Gut ersichtlich gemacht; ist ein Eigentümer eingetragen? -/
  | oeffentlichErsichtlich (eigentuemerEingetragen : Bool)
  /-- Sonst. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Wem steht das Fischereirecht zu? `none`: vor 2014 oder ein Recht nach § 4 oder § 7 Abs 2, das diese Regel ausnimmt.
`ausnahmeRecht` umfasst auch die Rechte an neuen Gewässern nach § 7 Abs 4 bis 6 (etwa am neuen Teich der Eigentümer der Anlage).

@key p3/abs1 -/
def berechtigter (tag : Datum) (lage : Grundbuchslage) (ausnahmeRecht : Bool) : Option Berechtigter :=
  if Datum.lt tag giltAb || ausnahmeRecht then none else
    some (match lage with
      | .oeffentlichNichtAufgenommen => .stadtWien
      | .oeffentlichErsichtlich false => .stadtWien
      | .oeffentlichErsichtlich true => .betteigentuemer
      | .sonst => .betteigentuemer)

example : berechtigter ⟨2026, 1, 1⟩ .oeffentlichNichtAufgenommen false = some .stadtWien ∧
    berechtigter ⟨2026, 1, 1⟩ (.oeffentlichErsichtlich false) false = some .stadtWien ∧
    berechtigter ⟨2026, 1, 1⟩ (.oeffentlichErsichtlich true) false = some .betteigentuemer ∧
    berechtigter ⟨2026, 1, 1⟩ .sonst false = some .betteigentuemer ∧
    berechtigter ⟨2026, 1, 1⟩ .sonst true = none ∧ berechtigter ⟨2013, 12, 31⟩ .sonst false = none := by decide +kernel

/-- Worauf jemand sein Fischereirecht stützt (die drei Fälle, zu denen § 3 etwas sagt). -/
inductive Stuetze where
  | bettEigentum
  | uferEigentum
  | wasserbenutzungsrecht
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Ist das ein Rechtstitel für das Fischereirecht? Beim Bett-Eigentum gilt das grundsätzlich (§§ 4 und 7 Abs 2
nehmen Rechte aus).

@key p3/abs2 -/
def rechtstitel : Stuetze → Bool
  | .bettEigentum => true
  | .uferEigentum => false
  | .wasserbenutzungsrecht => false

theorem ufer_kein_titel : rechtstitel .uferEigentum = false ∧ rechtstitel .wasserbenutzungsrecht = false ∧
    rechtstitel .bettEigentum = true := by decide +kernel

/-! ## Alte Rechte in fremdem Gewässerbett (§ 4) -/

/-- Letzter Tag der Anmeldung nach § 4 Abs 1. -/
def anmeldefristEnde : Datum := ⟨1948, 12, 31⟩

/-- Was aus einem behaupteten Recht wird. -/
inductive AltesRecht where
  /-- Es steht dem Anmelder zu. -/
  | anmelder
  /-- Es steht dem Eigentümer des Bettes oder der Stadt Wien zu, ohne Entschädigung. -/
  | bettOderStadt
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 2: `angemeldet` ist der Tag der Anmeldung (`none`: nie), `stehtZu` die Entscheidung des Magistrats. -/
def altesRecht (angemeldet : Option Datum) (stehtZu : Wertung) : AltesRecht :=
  match angemeldet with
  | none => .bettOderStadt
  | some d =>
    if Datum.lt anmeldefristEnde d then .bettOderStadt
    else match stehtZu with
      | ja => .anmelder
      | nein => .bettOderStadt
      | offen => .offen

/-- Ohne fristgemäße Anmeldung entscheidet die Meinung des Magistrats nichts.

@key p4/abs2/satz1-2 -/
theorem versaeumt_ohne_entschaedigung (e : Wertung) (d : Datum) (h : Datum.lt anmeldefristEnde d = true) :
    altesRecht none e = .bettOderStadt ∧ altesRecht (some d) e = .bettOderStadt := by
  refine ⟨rfl, ?_⟩
  simp [altesRecht, h]

example : altesRecht (some ⟨1948, 12, 31⟩) ja = .anmelder ∧ altesRecht (some ⟨1949, 1, 1⟩) ja = .bettOderStadt ∧
    altesRecht (some ⟨1948, 6, 1⟩) nein = .bettOderStadt ∧ altesRecht (some ⟨1948, 6, 1⟩) offen = .offen := by decide +kernel

/-- § 4 Abs 1 letzter Satz: Spricht die Vermutung für das Recht? `seit` ist der Beginn der ununterbrochenen Ausübung (§ 1497 ABGB),
`ununterbrochen`, `qualifiziert` (Ausübung auf die in den §§ 1463 und 1464 ABGB angeführte Art).

@key p4/abs1 -/
def vermutungSpricht (seit anmeldung : Datum) (ununterbrochen qualifiziert : Wertung) : Wertung :=
  let jahrestag := minusMonate anmeldung 360
  und (und ununterbrochen qualifiziert)
    (if Datum.le seit jahrestag then ja else if seit = Datum.plusTage jahrestag 1 then offen else nein)

/-- Anmeldung am 31. Dezember 1948: Beginn am 31. Dezember 1918 genügt, am 1. Jänner 1919 ist es offen, am 2. Jänner 1919 nicht. -/
example : vermutungSpricht ⟨1918, 12, 31⟩ ⟨1948, 12, 31⟩ ja ja = ja ∧
    vermutungSpricht ⟨1919, 1, 1⟩ ⟨1948, 12, 31⟩ ja ja = offen ∧
    vermutungSpricht ⟨1919, 1, 2⟩ ⟨1948, 12, 31⟩ ja ja = nein ∧
    vermutungSpricht ⟨1900, 1, 1⟩ ⟨1948, 12, 31⟩ nein ja = nein ∧
    vermutungSpricht ⟨1900, 1, 1⟩ ⟨1948, 12, 31⟩ ja nein = nein ∧
    vermutungSpricht ⟨1900, 1, 1⟩ ⟨1948, 12, 31⟩ ja offen = offen := by decide +kernel

/-! ## Verfügungen über das Fischereirecht (§ 5) -/

/-- § 5 Abs 1 Satz 1: Kann das Recht vom Eigentum der Liegenschaft abgesondert werden? Nur für das mit dem Eigentum verbundene Recht
beantwortet; sonst `none`.

@key p5/abs1/satz1 -/
def absonderungZulaessig (tag : Datum) (mitEigentumVerbunden : Bool) : Option Bool :=
  if Datum.lt tag giltAb || !mitEigentumVerbunden then none else some false

/-- § 5 Abs 1 Satz 2: Fischereirechte der Stadt Wien in Gewässern, deren Bett öffentliches Gut ist: veräußerbar oder ersitzbar?

@key p5/abs1/satz2 -/
def stadtrechtVerfuegbar (tag : Datum) (stadtRechtImOeffentlichenGut : Bool) : Option Bool :=
  if Datum.lt tag giltAb || !stadtRechtImOeffentlichenGut then none else some false

/-- § 5 Abs 2: Darf der Magistrat Veräußerung oder Zerlegung eines Rechts nach § 4 genehmigen? Die Bedingung ist notwendig („nur …
wenn“): Ist ein Nachteil zu besorgen, `nein`; sonst sagt der Text nicht, dass zu genehmigen ist: `offen`.

@key p5/abs2 -/
def genehmigungErteilbar (tag : Datum) (nachteilErtrag nachteilAusuebung : Wertung) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (match oder nachteilErtrag nachteilAusuebung with
      | ja => nein
      | nein => offen
      | offen => offen)

/-- § 5 Abs 2: Mit einem besorgten Nachteil wird nicht genehmigt, gleich welche der beiden Seiten er trifft. -/
theorem nachteil_schliesst_aus (w : Wertung) :
    genehmigungErteilbar ⟨2026, 1, 1⟩ ja w = some nein ∧ genehmigungErteilbar ⟨2026, 1, 1⟩ w ja = some nein := by
  cases w <;> decide

example : genehmigungErteilbar ⟨2026, 1, 1⟩ nein nein = some offen ∧ genehmigungErteilbar ⟨2026, 1, 1⟩ offen nein = some offen ∧
    absonderungZulaessig ⟨2026, 1, 1⟩ true = some false ∧ absonderungZulaessig ⟨2026, 1, 1⟩ false = none ∧
    stadtrechtVerfuegbar ⟨2026, 1, 1⟩ true = some false ∧ stadtrechtVerfuegbar ⟨2026, 1, 1⟩ false = none := by decide +kernel

/-! ## Künstliche Gerinne und Wasseransammlungen (§ 6) -/

/-- Anlagen am Wasser. -/
inductive Anlage where
  /-- Durch eine ständige Vorrichtung (Teilungswerk, Wehr) abgeleitetes Wasser zu besonderem Benützungszweck. -/
  | ableitung
  /-- In einem hiezu hergestellten Behälter (Teich) gesammeltes Wasser. -/
  | behaelter
  /-- Durch Schutz- und Regulierungsbauten befestigtes oder umgeleitetes natürliches Gerinne. -/
  | reguliertesGerinne
  /-- An den Ufern reguliertes natürliches Becken. -/
  | reguliertesBecken
  /-- Aufstauung des natürlichen Wasserlaufes. -/
  | aufstauung
  deriving DecidableEq, Repr

/-- § 6: Welche Art von Anlage ist „künstlich“? `gerinne` oder `ansammlung`. -/
inductive Kuenstlich where
  | gerinne
  | ansammlung
  | nicht
  deriving DecidableEq, Repr

/-- @key p6/abs1
@key p6/abs2 -/
def kuenstlich : Anlage → Kuenstlich
  | .ableitung => .gerinne
  | .behaelter => .ansammlung
  | .reguliertesGerinne => .nicht
  | .reguliertesBecken => .nicht
  | .aufstauung => .nicht

example : kuenstlich .ableitung = .gerinne ∧ kuenstlich .behaelter = .ansammlung ∧ kuenstlich .reguliertesGerinne = .nicht ∧
    kuenstlich .reguliertesBecken = .nicht ∧ kuenstlich .aufstauung = .nicht := by decide +kernel

/-! ## Neue Gewässer (§ 7) -/

/-- Neu entstandene Gewässer. -/
inductive NeuesGewaesser where
  /-- Neue natürliche Wasseransammlung, auch eine Erweiterung; Grund öffentliches Gut ohne anderen eingetragenen Eigentümer? -/
  | natuerlicheAnsammlung (oeffentlichOhneEigentuemer : Bool)
  /-- Neuer Wasserlauf in natürlichem Gerinne durch Durchstich oder Durchbruch. -/
  | durchstich
  /-- Neues künstliches Gerinne (Abs 5: in gleicher Weise). -/
  | kuenstlichesGerinne
  /-- Neue künstliche Wasseransammlung (Teich). -/
  | teich
  deriving DecidableEq, Repr

/-- Wem das Fischereirecht darin zusteht. -/
inductive NeuerBerechtigter where
  | grundeigentuemer
  | stadtWien
  /-- Denjenigen, denen es im Altarm zusteht (Verteilung durch den Magistrat). -/
  | berechtigteImAltarm
  | eigentuemerDerAnlage
  deriving DecidableEq, Repr

/-- @key p7/abs1
@key p7/abs2
@key p7/abs5
@key p7/abs6 -/
def neuerBerechtigter (tag : Datum) (g : NeuesGewaesser) : Option NeuerBerechtigter :=
  if Datum.lt tag giltAb then none else
    some (match g with
      | .natuerlicheAnsammlung true => .stadtWien
      | .natuerlicheAnsammlung false => .grundeigentuemer
      | .durchstich => .berechtigteImAltarm
      | .kuenstlichesGerinne => .berechtigteImAltarm
      | .teich => .eigentuemerDerAnlage)

example : neuerBerechtigter ⟨2026, 1, 1⟩ (.natuerlicheAnsammlung true) = some .stadtWien ∧
    neuerBerechtigter ⟨2026, 1, 1⟩ (.natuerlicheAnsammlung false) = some .grundeigentuemer ∧
    neuerBerechtigter ⟨2026, 1, 1⟩ .durchstich = some .berechtigteImAltarm ∧
    neuerBerechtigter ⟨2026, 1, 1⟩ .kuenstlichesGerinne = some .berechtigteImAltarm ∧
    neuerBerechtigter ⟨2026, 1, 1⟩ .teich = some .eigentuemerDerAnlage ∧
    neuerBerechtigter ⟨2013, 12, 31⟩ .teich = none := by decide +kernel

/-- § 7 Abs 3: Entspricht der Anteil `neu` an der neuen Wasserfläche `neuGesamt` dem Anteil `alt` am Altwasser `altGesamt`?
Flächen in ganzen Einheiten; die Reihenfolge („tunlichst“) ist nicht geprüft. `none` bei einem Teil, der größer als das
Ganze ist, oder einem Ganzen von null.

@key p7/abs3 -/
def flaechenverhaeltnisGewahrt (neu neuGesamt alt altGesamt : Nat) : Option Bool :=
  if neuGesamt < neu ∨ altGesamt < alt ∨ neuGesamt = 0 ∨ altGesamt = 0 then none
  else some (decide (neu * altGesamt = alt * neuGesamt))

/-- § 7 Abs 3: Sind die Anteile zweier Berechtigter verhältnisgerecht und machen ihre alten Flächen das ganze Altwasser aus, so ist
damit die ganze neue Fläche verteilt. -/
theorem verteilung_vollstaendig (n₁ n₂ N a₁ a₂ : Nat) (h₁ : flaechenverhaeltnisGewahrt n₁ N a₁ (a₁ + a₂) = some true)
    (h₂ : flaechenverhaeltnisGewahrt n₂ N a₂ (a₁ + a₂) = some true) : n₁ + n₂ = N := by
  unfold flaechenverhaeltnisGewahrt at h₁ h₂
  split at h₁
  · cases h₁
  rename_i hn
  split at h₂
  · cases h₂
  simp only [Option.some.injEq, decide_eq_true_eq] at h₁ h₂
  have hpos : 0 < a₁ + a₂ := by omega
  have h : (n₁ + n₂) * (a₁ + a₂) = N * (a₁ + a₂) := by
    rw [Nat.add_mul, h₁, h₂, ← Nat.add_mul, Nat.mul_comm]
  exact Nat.eq_of_mul_eq_mul_right hpos h

/-- Zwei Berechtigte mit 300 und 100 m² Altwasser: 200 m² neue Fläche werden 150 zu 50 verteilt. -/
example : flaechenverhaeltnisGewahrt 150 200 300 400 = some true ∧ flaechenverhaeltnisGewahrt 50 200 100 400 = some true ∧
    flaechenverhaeltnisGewahrt 100 200 300 400 = some false ∧ flaechenverhaeltnisGewahrt 201 200 300 400 = none ∧
    flaechenverhaeltnisGewahrt 150 200 401 400 = none ∧ flaechenverhaeltnisGewahrt 0 0 300 400 = none ∧
    flaechenverhaeltnisGewahrt 150 200 0 0 = none ∧ flaechenverhaeltnisGewahrt 200 200 400 400 = some true ∧
    flaechenverhaeltnisGewahrt 0 200 0 400 = some true := by decide +kernel

/-- Was mit dem Fischereirecht im Altarm geschieht. -/
inductive Altarm where
  /-- Es bleibt den bisherigen Berechtigten. -/
  | bleibt
  | betteigentuemer
  | stadtWien
  /-- Für den zur Verlandung bestimmten Altarm sagt der Text nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 4 (und Abs 5): Der Altarm nach einem Durchstich. `zurVerlandung`: zur Verlandung bestimmt; `verbunden`: mit dem
Wasserlauf wenigstens zeitweise in Verbindung; `oeffentlichOhneEigentuemer`: Bett öffentliches Gut ohne anderen eingetragenen
Eigentümer.

@key p7/abs4 -/
def altarm (tag : Datum) (zurVerlandung verbunden oeffentlichOhneEigentuemer : Bool) : Option Altarm :=
  if Datum.lt tag giltAb then none else
    some (if zurVerlandung then .nichtGeregelt
      else if verbunden then .bleibt
      else if oeffentlichOhneEigentuemer then .stadtWien
      else .betteigentuemer)

/-- Ein getrennter Altarm, der nicht verlanden soll, geht an die Eigentümer des Bettes oder an die Stadt Wien; mit Verbindung bleibt
das Recht. -/
theorem altarm_getrennt : altarm ⟨2026, 1, 1⟩ false false false = some .betteigentuemer ∧
    altarm ⟨2026, 1, 1⟩ false false true = some .stadtWien ∧ altarm ⟨2026, 1, 1⟩ false true true = some .bleibt ∧
    altarm ⟨2026, 1, 1⟩ true false true = some .nichtGeregelt := by decide +kernel

end AustrianLawLean.WrFischG.Fischereirecht
