/-!
# Eigentumserwerb an beweglichen Sachen (ABGB)

Stark vereinfachtes Modell. Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 366: NOR12018094,
§ 367: NOR40070091, § 380: NOR12018108, § 442: NOR12018169. Erfasst sind nur:

* § 380 ABGB: „Ohne Titel und ohne rechtliche Erwerbungsart kann kein Eigenthum erlangt werden.“
* § 442 ABGB, letzter Satz: „Ueberhaupt kann niemand einem Andern mehr Recht abtreten, als er selbst hat.“
* § 367 Abs 1 ABGB: „Die Eigentumsklage gegen den rechtmäßigen und redlichen Besitzer einer beweglichen
  Sache ist abzuweisen, wenn er beweist, dass er die Sache gegen Entgelt in einer öffentlichen
  Versteigerung, von einem Unternehmer im gewöhnlichen Betrieb seines Unternehmens oder von jemandem
  erworben hat, dem sie der vorige Eigentümer anvertraut hatte. In diesen Fällen erwirbt der rechtmäßige
  und redliche Besitzer das Eigentum. Der Anspruch des vorigen Eigentümers auf Schadenersatz gegen seinen
  Vertrauensmann oder gegen andere Personen bleibt unberührt.“
* § 366 ABGB: „Mit dem Rechte des Eigenthümers jeden Andern von dem Besitze seiner Sache auszuschließen,
  ist auch das Recht verbunden, seine ihm vorenthaltene Sache von jedem Inhaber durch die Eigenthumsklage
  gerichtlich zu fordern. Doch steht dieses Recht demjenigen nicht zu, welcher eine Sache zur Zeit, da er
  noch nicht Eigenthümer war, in seinem eigenen Nahmen veräußert, in der Folge aber das Eigenthum derselben
  erlangt hat.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Vier Rechtssätze des OGH, jeder an einer Stelle des Modells:

* RS0010872 (ECLI:AT:OGH0002:1980:RS0010872, zuletzt 5 Ob 52/24v): Gutgläubiger Erwerb „ist nur
  möglich, wenn jemand aufgrund eines gültigen Titelgeschäftes zwischen ihm und dem potentiellen Erwerber
  im eigenen Namen verfügt“. Als Satz: `gutglaeubig_braucht_titel`.
* RS0075168 (ECLI:AT:OGH0002:1994:RS0075168): „Als Vertrauensmann ist nur jener anzusehen, in dessen
  Hände die Sache mit Willen des Eigentümers gelangt ist.“ Im Modell: der Umstand `anvertraut`.
* RS0116643 (ECLI:AT:OGH0002:2002:RS0116643): „gegen Entgelt“ heißt bloße Entgeltlichkeit, sodass „ein
  bei Übergabe Gutgläubiger auch dann Eigentümer wird, wenn das Entgelt nur teilweise oder noch gar nicht
  gezahlt wurde“. Im Modell: das Feld `entgelt`.
* RS0012000 (ECLI:AT:OGH0002:1954:RS0012000, zuletzt 5 Ob 52/24v): „Daß der Nachmann des Erwerbers,
  der vom Vertrauensmann gemäß § 367 ABGB Eigentum erworben hat, vom Mangel des Eigentums des
  Vertrauensmannes wußte, schadet nicht.“ Als Satz: `nachmann_wissen_schadet_nicht`.

## Nicht modelliert

Miteigentum, Liegenschaften und Grundbuch, Ersitzung, Belastungen (§ 367 Abs 2), Nichtigkeit und
Anfechtung des Titels (außer über die Geschäftsfähigkeit, siehe `Faelle`), Eigentumsvorbehalt,
Enteignung (Art 5 StGG), Besitz und Inhaberschaft als eigene Begriffe, Schadenersatz u. v. m.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Eigentum

variable {Person Sache : Type} [DecidableEq Person] [DecidableEq Sache]

/-- Wem gehört welche Sache. Vereinfachung: jede Sache hat genau einen Alleineigentümer. -/
abbrev Zustand (Person Sache : Type) := Sache → Person

/-- Der Eigentümer der Sache `s` wird `p`, alle anderen Sachen bleiben unverändert. -/
def Zustand.setze (z : Zustand Person Sache) (s : Sache) (p : Person) : Zustand Person Sache :=
  fun t => if t = s then p else z t

/-- Die Situationen des § 367 Abs 1 ABGB, plus „sonstig“ (z. B. Kauf vom Dieb). -/
inductive Umstand
  | versteigerung  -- öffentliche Versteigerung
  | unternehmer    -- von einem Unternehmer im gewöhnlichen Betrieb seines Unternehmens
  | anvertraut     -- vom Vertrauensmann: die Sache kam mit Willen des Eigentümers zu ihm (RS0075168)
  | sonstig
  deriving DecidableEq, Repr

/-- Ein Erwerbsvorgang von `von` an `an`. -/
structure Erwerb (Person Sache : Type) where
  von     : Person
  an      : Person
  sache   : Sache
  titel   : Bool     -- § 380: gültiger Titel, z. B. Kaufvertrag
  modus   : Bool     -- § 380, § 426: rechtliche Erwerbungsart, hier die Übergabe
  redlich : Bool     -- § 367: rechtmäßiger und redlicher Besitzer
  entgelt : Bool     -- § 367: gegen Entgelt; vereinbart, nicht unbedingt schon bezahlt (RS0116643)
  umstand : Umstand

/-- § 367 Abs 1: redlich, entgeltlich und in einer der drei Situationen. -/
def gutglaeubig (e : Erwerb Person Sache) : Bool :=
  e.redlich && e.entgelt && e.umstand != .sonstig

/-- Der Erwerb wirkt, wenn Titel und Modus vorliegen (§ 380) und der Veräußerer
    Eigentümer ist (§ 442) oder § 367 greift. -/
def wirksam (z : Zustand Person Sache) (e : Erwerb Person Sache) : Bool :=
  e.titel && e.modus && (z e.sache == e.von || gutglaeubig e)

/-- Der Zustand nach dem Erwerbsvorgang. -/
def anwenden (z : Zustand Person Sache) (e : Erwerb Person Sache) : Zustand Person Sache :=
  if wirksam z e then z.setze e.sache e.an else z

/-- § 380: Ohne Titel kein Eigentum, nichts ändert sich. -/
theorem ohne_titel (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (h : e.titel = false) : anwenden z e = z := by
  simp [anwenden, wirksam, h]

/-- § 380: Ohne Übergabe (Modus) kein Eigentum. -/
theorem ohne_modus (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (h : e.modus = false) : anwenden z e = z := by
  simp [anwenden, wirksam, h]

/-- § 442 (nemo plus iuris): Ein Nichteigentümer überträgt nichts,
    außer in den Fällen des § 367. -/
theorem nemo_plus (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (hnicht : z e.sache ≠ e.von) (hkein367 : gutglaeubig e = false) :
    anwenden z e = z := by
  simp [anwenden, wirksam, hnicht, hkein367]

/-- Vom Dieb (Umstand `sonstig`) erwirbt man auch redlich und gegen Entgelt kein Eigentum. -/
theorem vom_dieb (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (hdieb : z e.sache ≠ e.von) (h : e.umstand = .sonstig) :
    anwenden z e = z :=
  nemo_plus z e hdieb (by simp [gutglaeubig, h])

/-- Ein Erwerbsvorgang betrifft nur die eine Sache: alle anderen Sachen behalten ihren Eigentümer. -/
theorem andere_sachen_unberuehrt (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (t : Sache) (ht : t ≠ e.sache) : anwenden z e t = z t := by
  unfold anwenden Zustand.setze
  split <;> simp [ht]

/-- Die Ausnahme ist nicht leer: Es gibt einen Erwerb vom Nichteigentümer,
    der Eigentum verschafft (Kauf beim Händler, dem die Sache nicht gehört). -/
theorem ausnahme_nicht_leer :
    ∃ (z : Zustand Nat Nat) (e : Erwerb Nat Nat),
      z e.sache ≠ e.von ∧ anwenden z e e.sache = e.an := by
  refine ⟨fun _ => 0, ⟨1, 2, 0, true, true, true, true, .unternehmer⟩, ?_, ?_⟩ <;> decide

/-- Mehrere Erwerbsvorgänge der Reihe nach. -/
def kette (z : Zustand Person Sache) (es : List (Erwerb Person Sache)) : Zustand Person Sache :=
  es.foldl anwenden z

/-- § 366: Kann `klaeger` die Sache `s` von `inhaber` herausverlangen? `fruehereVeraeusserung`: Satz 2,
    der Kläger hat sie in eigenem Namen veräußert, bevor sie ihm gehörte. -/
def eigentumsklage (z : Zustand Person Sache) (klaeger inhaber : Person) (s : Sache)
    (fruehereVeraeusserung : Bool) : Bool :=
  z s == klaeger && inhaber != klaeger && !fruehereVeraeusserung

/-- RS0010872: Ohne gültigen Titel hilft auch der gute Glaube nicht. -/
theorem gutglaeubig_braucht_titel (z : Zustand Person Sache) (e : Erwerb Person Sache)
    (h : e.titel = false) (_hgut : gutglaeubig e = true) : anwenden z e = z :=
  ohne_titel z e h

/-- RS0012000: Wer vom Eigentümer erwirbt, der selbst gutgläubig erworben hat, wird Eigentümer, gleich
    ob er redlich ist und ob er etwas zahlt. Die Annahme über `e₂` nennt weder `redlich` noch `entgelt`. -/
theorem nachmann_wissen_schadet_nicht (z : Zustand Person Sache) (e₁ e₂ : Erwerb Person Sache)
    (h₁ : wirksam z e₁ = true) (hs : e₂.sache = e₁.sache) (hv : e₂.von = e₁.an)
    (ht : e₂.titel = true) (hm : e₂.modus = true) :
    anwenden (anwenden z e₁) e₂ e₂.sache = e₂.an := by
  have h : anwenden z e₁ = z.setze e₁.sache e₁.an := by simp [anwenden, h₁]
  rw [h]
  simp [anwenden, wirksam, Zustand.setze, hs, hv, ht, hm]

omit [DecidableEq Sache] in
/-- § 366 Satz 1: Wer Eigentümer bleibt, kann seine Sache von jedem anderen Inhaber fordern. -/
theorem eigentuemer_kann_fordern (z : Zustand Person Sache) (p i : Person) (s : Sache)
    (h : z s = p) (hi : i ≠ p) : eigentumsklage z p i s false = true := by
  simp [eigentumsklage, h, hi]

omit [DecidableEq Sache] in
/-- § 366 Satz 2: Wer verkauft hat, bevor die Sache ihm gehörte, kann sie auch als späterer Eigentümer
    nicht herausverlangen. -/
theorem erst_verkauft_dann_eigentuemer (z : Zustand Person Sache) (p i : Person) (s : Sache) :
    eigentumsklage z p i s true = false := by
  simp [eigentumsklage]

end AustrianLawLean.ABGB.Eigentum
