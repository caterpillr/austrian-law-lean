import AustrianLawLean.ASVG.Einzelvertrag343

/-!
# Streit zwischen Kasse, Ärzten und Apotheken: Schiedskommissionen und vertragsloser Zustand (§§ 344 bis 348g, 351 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 344 (`NOR40153357`), § 345
(`NOR40259075`), § 346 (`NOR40211109`), § 347 (`NOR40259076`), § 347a (`NOR40153371`), § 347b (`NOR40211111`), § 348
(`NOR40259077`), § 348a (`NOR40211113`), § 348b (`NOR40211114`), § 348c (`NOR40211115`), § 348d (`NOR40211116`), § 348e
(`NOR40211117`), § 348f (`NOR40153366`), § 348g (`NOR40211118`), § 351 (`NOR40153367`). Vorfassungen wurden nicht gelesen.

Zitate:
* **§ 344 Abs 1 Satz 1 ASVG:** „Zur Schlichtung und Entscheidung von Streitigkeiten, die in rechtlichem oder tatsächlichem
  Zusammenhang mit dem Einzelvertrag stehen, ist im Einzelfall in jedem Land eine paritätische Schiedskommission zu errichten.“
* **§ 348 Abs 1 Satz 1 und 2 ASVG** (Auszug): „Auf Antrag der Österreichischen Ärztekammer, des Dachverbandes oder des
  zuständigen Trägers der Krankenversicherung setzt die Bundesschiedskommission den Inhalt eines aufgekündigten
  Gesamtvertrags oder einer gesamtvertraglichen Honorarvereinbarung nach § 342b Abs. 4 für höchstens drei Monate – gerechnet
  vom Tage der Entscheidung – fest. Dieser Antrag kann gestellt werden, wenn sechs Wochen vor Ablauf der Geltungsdauer des
  Gesamtvertrags oder der gesamtvertraglichen Honorarvereinbarung ein neuer Gesamtvertrag oder eine neue gesamtvertragliche
  Honorarvereinbarung nicht geschlossen wurde und wenn die Geltungsdauer des aufgekündigten Gesamtvertrags oder der
  gesamtvertraglichen Honorarvereinbarung noch nicht abgelaufen ist.“
* **§ 348 Abs 3 ASVG:** „Mit Ablauf der Geltungsdauer des nach Abs. 1 festgesetzten oder nach Abs. 2 verlängerten
  Gesamtvertrags oder der gesamtvertraglichen Honorarvereinbarung erlöschen die von seinem Geltungsbereich erfassten
  Einzelverträge.“
* **§ 348c Abs 1 Satz 1 ASVG** (Auszug): „Der Gesamtvertrag kann durch den Dachverband namens der Krankenversicherungsträger
  gegenüber einem Apotheker zum Ende jedes Kalendervierteljahres unter Einhaltung einer einmonatigen Kündigungsfrist
  teilgekündigt werden, wenn eine so beharrliche oder eine so schwerwiegende Verletzung des Gesamtvertrages vorliegt, daß die
  Aufrechterhaltung vertraglicher Beziehungen für die hauptsächlich betroffenen Krankenversicherungsträger nicht mehr
  zumutbar ist.“
* **§ 348d Abs 4 Satz 3 ASVG:** „Diese Frist darf fünf Jahre oder eine allenfalls längere Dauer einer Disziplinarstrafe nach
  § 23 Abs. 1 lit. e des Bundesgesetzes über die Österreichische Apothekerkammer (Apothekerkammergesetz 2001), BGBl. I
  Nr. 111/2001, nicht übersteigen.“
* **§ 351 Satz 1 ASVG:** „Die Bestimmungen der §§ 344 bis 348 gelten sinngemäß für das Vertragsverhältnis zwischen den
  Krankenversicherungsträgern einerseits und den Hebammen und deren gesetzlicher Interessenvertretung andererseits.“

## Rechtsprechung

RIS Justiz abgefragt am 29. Dezember 2026 (‚ASVG §344‘: 9 Treffer, § 345: 2, § 348a: 1, §§ 346, 347, 347a, 347b, 348, 348b bis
348g, 351: 0).
* **OGH RS0085454** (`ECLI:AT:OGH0002:1990:RS0085454`): »Zum Kompetenzbereich der Schiedskommission gehört jedenfalls ein Streit
  darüber, ob ein gültig abgeschlossener Vertrag weiter besteht.«
* **OGH RS0053230** (`ECLI:AT:OGH0002:1995:RS0053230`): Auch Schadenersatzstreitigkeiten zwischen den Vertragspartnern gehören
  vor die Paritätische Schiedskommission.
* **OGH RS0085461** (`ECLI:AT:OGH0002:1990:RS0085461`): Die Zuständigkeit wird nicht ausdehnend ausgelegt.
* **OGH RS0116985** (`ECLI:AT:OGH0002:2002:RS0116985`): Streit um die Hausapotheke eines Arztes (ohne Gesamtvertrag) gehört nicht
  dorthin. Modell `Streit.hausapotheke`.
* **OGH RS0115620** (`ECLI:AT:OGH0002:2001:RS0115620`): Streitigkeiten um die Kassenarztauswahl und -zulassung gehören vor die
  ordentlichen Gerichte. Modell `Streit.auswahl`.
* **OGH RS0121391** (`ECLI:AT:AUSL000:2005:RS0121391`, EGMR Thaler gegen Österreich): zur früheren Landesberufungskommission;
  nicht auf die heutige Landesschiedskommission übertragen.

## Befunde

* **Nach einer Festsetzung erlöschen die Einzelverträge** (`asvg_nach_festsetzung_erloschen`): Mit fristgerechtem Antrag bleibt
  der Gesamtvertrag bis zur Entscheidung in Kraft, dann höchstens drei Monate; mit dem Ablauf enden die Einzelverträge.
* **Die Bundesschiedskommission verlängert höchstens um drei Monate** (`asvg_festsetzung_hoechstens_drei_monate`).

## Spannungen

* § 348 Abs 3 nennt nur den nach Abs 1 festgesetzten oder nach Abs 2 verlängerten Gesamtvertrag. Ob die Einzelverträge auch
  erlöschen, wenn niemand die Bundesschiedskommission anruft, sagt die Stelle nicht, und § 343 Abs 2 (nach VfGH B390/2012
  abschließend) nennt den Fall ebenfalls nicht. RIS abgefragt am 29. Dezember 2026 (Justiz und VfGH), keine einschlägige
  Entscheidung gefunden; das Modell lässt den Fall offen.

## Annahmen

* „sechs Wochen vor Ablauf“ sind 42 Tage; der Antrag ist ab diesem Tag bis zum letzten Geltungstag möglich. Der Ablauftag
  selbst zählt noch zur Geltungsdauer.
* Eine Entscheidung der Bundesschiedskommission setzt den Inhalt für `monate` (höchstens drei) vom Tag der Entscheidung an fest;
  eine längere Angabe ist unzulässig und wird auf drei gekappt.
* Die Fristenunterbrechung durch die COVID-19-Gesetze 2020 ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008147/p344/abs1/satz2: Antragsberechtigt sind die Parteien des Einzelvertrags (vgl. RS0108653 zu Nachfolgern).
* @nicht-modelliert 10008147/p344/abs2: Zusammensetzung, Bestellung und Beisitzer, Organisation.
* @nicht-modelliert 10008147/p345/abs1: Errichtung und Zusammensetzung, Organisation.
* @nicht-modelliert 10008147/p346/abs2-6: Zusammensetzung, Bestellung und Enthebung der Mitglieder, Organisation und Unabhängigkeit.
* @nicht-modelliert 10008147/p347/abs1-2: Stellvertreter und Entschädigung.
* @nicht-modelliert 10008147/p347/abs3a: Pflicht der Kommissionen, G-ZG-Verordnungen zu beachten, Maßstab der Entscheidung.
* @nicht-modelliert 10008147/p347/abs4/satz1-2: Beschlussfassung und Geschäftsordnung, Organisation.
* @nicht-modelliert 10008147/p347/abs4/satz3: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert 10008147/p347/abs6: Verhandlungsort und Kanzleigeschäfte, Organisation.
* @nicht-modelliert 10008147/p347b: Senat mit fachkundigen Laienrichtern beim Bundesverwaltungsgericht, Gerichtsorganisation und Befangenheit.
* @nicht-modelliert 10008147/p348/abs1/satz3: Veröffentlichung des festgesetzten Inhalts.
* @nicht-modelliert 10008147/p348/abs4: Parteien und Revision im Verfahren vor dem Bundesverwaltungsgericht.
* @nicht-modelliert 10008147/p348a: Gesamtvertrag mit der Apothekerkammer, Parteien, Begriff des Apothekers und Vertragsinhalt.
* @nicht-modelliert 10008147/p348b/abs2: Gesonderte Kündigung der Regeln zur Gehaltskasse, Sonderfall des Abs 1.
* @nicht-modelliert 10008147/p348c/abs2: Teilkündigung auch nach einem Verfahren nach § 348d Abs 2.
* @nicht-modelliert 10008147/p348d/abs2/satz1-2: Hemmung der Beendigung während eines Verfahrens nach dem Apothekengesetz.
* @nicht-modelliert 10008147/p348d/abs3/s1/satz2: Form und Begründung des Einspruchs.
* @nicht-modelliert 10008147/p348d/abs3/s1/satz4: Fortsetzung des Verfahrens nach Ausscheiden.
* @nicht-modelliert 10008147/p348d/abs4/satz1: Zumutbarkeitsprüfung durch den Schlichtungsausschuss, Ermessen.
* @nicht-modelliert 10008147/p348d/abs5: Datenübermittlung der Behörden.
* @nicht-modelliert 10008147/p348e/abs3/satz1-2: Organisation des Schlichtungsausschusses und Vorsitz.
* @nicht-modelliert 10008147/p348f: Sinngemäße Geltung der §§ 346 und 347 und Beisitzer der Apothekerkammer, Organisation.
* @nicht-modelliert 10008147/p348g: Elektronische Abrechnung, Frist 2004 abgelaufen.
* @nicht-modelliert 10008147/p351/t1/satz2: Hebammenvertretung statt Ärztekammer bei Beisitzern und Vorschlagsrecht, Organisation.

Mutationsprüfung (`tools/mutiere.py`): 118 von 123 gültigen Mutanten getötet. Gleichwertig: Tag 0 statt 1 in `ubernaechsterMonatsletzter` (wird geklemmt), `<` statt `≤`
in `geltungsende` (bei Gleichheit derselbe Tag), andere Tage im Beispielwert `teilBeispiel`, `getD 1` in `sperreZulaessig`
(höchstens 5 bleibt 5). `einzelvertraegeErloschen` hat keinen gültigen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 344 bis 348g, 351 ASVG, OGH RS0085454, RS0116985 | `asvg_nach_festsetzung_erloschen`, `asvg_festsetzung_hoechstens_drei_monate`

namespace AustrianLawLean.ASVG.Schiedskommissionen344

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ## Wer entscheidet? (§§ 344, 345, 346, 347a) -/

/-- Art eines Streits. -/
inductive Streit where
  /-- Streit aus oder um den Einzelvertrag (Honorar, Bestand, Schadenersatz). -/
  | ausEinzelvertrag
  /-- Wirksamkeit einer Kündigung nach § 343 Abs 4 oder § 342c Abs 8 und 11. -/
  | kuendigungswirksamkeit
  /-- Auslegung oder Anwendung eines bestehenden Gesamtvertrags zwischen dessen Parteien. -/
  | gesamtvertragAuslegung
  /-- Inhalt eines aufgekündigten Gesamtvertrags oder einer Honorarvereinbarung. -/
  | festsetzungGesamtvertrag
  /-- Streit um die Hausapotheke eines Arztes, für die es keinen Gesamtvertrag gibt. -/
  | hausapotheke
  /-- Auswahl oder Zulassung eines Bewerbers um eine Kassenstelle. -/
  | auswahl
  deriving DecidableEq, Repr

/-- Die entscheidende Stelle. -/
inductive Organ where
  | paritaetischeSchiedskommission
  | landesschiedskommission
  | bundesschiedskommission
  | ordentlichesGericht
  deriving DecidableEq, Repr

/-- § 344 Abs 1, § 345 Abs 2, § 346 Abs 1 und 348: Die zuständige Stelle. Für Hausapotheken ohne Gesamtvertrag sagt § 344
    nichts (`none`, OGH RS0116985); Auswahlstreitigkeiten gehören vor die ordentlichen Gerichte (RS0115620). § 351 erstreckt die
    Regeln sinngemäß auf Hebammen.
    @key p344/abs1/satz1
    @key p345/abs2/satz1
    @key p345/abs2/z1
    @key p345/abs2/z2
    @key p346/abs1
    @key p351/t1/satz1 -/
def zustaendig : Streit → Option Organ
  | .ausEinzelvertrag => some .paritaetischeSchiedskommission
  | .kuendigungswirksamkeit => some .landesschiedskommission
  | .gesamtvertragAuslegung => some .landesschiedskommission
  | .festsetzungGesamtvertrag => some .bundesschiedskommission
  | .hausapotheke => none
  | .auswahl => some .ordentlichesGericht

example : zustaendig .ausEinzelvertrag = some .paritaetischeSchiedskommission ∧
    zustaendig .kuendigungswirksamkeit = some .landesschiedskommission ∧
    zustaendig .gesamtvertragAuslegung = some .landesschiedskommission ∧
    zustaendig .festsetzungGesamtvertrag = some .bundesschiedskommission ∧ zustaendig .hausapotheke = none ∧
    zustaendig .auswahl = some .ordentlichesGericht := by decide

/-- § 347a: Gegen den Bescheid einer Schiedskommission (nicht gegen ein Gerichtsurteil) und bei Säumnis geht die Beschwerde
    ans Bundesverwaltungsgericht.
    @key p347a/t1
    @key p348f/abs2 -/
def beschwerdeAnsBvwg : Organ → Bool
  | .ordentlichesGericht => false
  | _ => true

example : beschwerdeAnsBvwg .paritaetischeSchiedskommission = true ∧ beschwerdeAnsBvwg .landesschiedskommission = true ∧
    beschwerdeAnsBvwg .bundesschiedskommission = true ∧ beschwerdeAnsBvwg .ordentlichesGericht = false := by decide

/-! ## Bindung und Kosten (§ 347) -/

/-- § 347 Abs 3: Gerichte, Verwaltungsbehörden, Versicherungsträger und Ärztekammern sind an die Entscheidungen innerhalb der
    Grenzen der Zuständigkeit gebunden. `none`: außerhalb der Zuständigkeit sagt der Satz nichts.
    @key p347/abs3 -/
def gebunden (innerhalbZustaendigkeit : Bool) : Option Bool :=
  if innerhalbZustaendigkeit then some true else none

/-- § 347 Abs 7, § 347b Abs 3: Die Kosten des Verfahrens tragen Interessenvertretung und Versicherungsträger je zur Hälfte.
    `none`: ein ungerader Cent-Betrag (die Aufteilung des letzten Cents sagt das Gesetz nicht).
    @key p347/abs7
    @key p347b/abs3 -/
def kostenHaelfte (kostenCent : Nat) : Option Nat :=
  if kostenCent % 2 == 0 then some (kostenCent / 2) else none

example : gebunden true = some true ∧ gebunden false = none ∧ kostenHaelfte 10000 = some 5000 ∧ kostenHaelfte 10001 = none := by
  decide

/-! ## Festsetzung eines aufgekündigten Gesamtvertrags, vertragsloser Zustand (§ 348) -/

/-- Zustellung einer Entscheidung des Bundesverwaltungsgerichts über die Beschwerde. -/
structure Beschwerde where
  zustellungBvwg : Option Datum
  deriving DecidableEq, Repr

/-- Entscheidung der Bundesschiedskommission: Tag und festgesetzte Monate. -/
structure Festsetzung where
  entschiedenAm : Datum
  monate : Nat
  deriving DecidableEq, Repr

/-- § 348 Abs 1 Satz 2: Kann der Antrag am Tag `heute` gestellt werden? Es muss sechs Wochen vor Ablauf kein neuer Vertrag
    geschlossen sein, und die alte Geltungsdauer darf nicht abgelaufen sein.
    @key p348/abs1/satz2 -/
def antragMoeglich (neuerVertragGeschlossen : Bool) (ablauf heute : Datum) : Bool :=
  !neuerVertragGeschlossen && ((Datum.plusTage heute 42).lt ablauf == false) && heute.le ablauf

example : antragMoeglich false ⟨2027, 6, 30⟩ ⟨2027, 5, 19⟩ = true ∧ antragMoeglich false ⟨2027, 6, 30⟩ ⟨2027, 5, 18⟩ = false ∧
    antragMoeglich false ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = true ∧ antragMoeglich false ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = false ∧
    antragMoeglich true ⟨2027, 6, 30⟩ ⟨2027, 5, 19⟩ = false := by decide +kernel

/-- § 348 Abs 1 Satz 1: Die Festsetzung dauert höchstens drei Monate ab der Entscheidung.
    @key p348/abs1/satz1 -/
def festsetzungsEnde (f : Festsetzung) : Datum := Datum.plusMonate f.entschiedenAm (min f.monate 3)

/-- § 348 Abs 2 Satz 2: Ende des letzten Tages des zweiten Kalendermonats nach dem Monat der Zustellung. -/
def ubernaechsterMonatsletzter (zustellung : Datum) : Datum :=
  Datum.vortag (Datum.plusMonate ⟨zustellung.jahr, zustellung.monat, 1⟩ 3)

/-- § 348 Abs 1 bis 3: Bis wann gilt der aufgekündigte oder festgesetzte Vertrag? Ohne Antrag bis zum Ablauf; mit
    fristgerechtem Antrag bis zur Entscheidung (noch keine Entscheidung: `none`), dann die festgesetzte Zeit; bei Beschwerde
    jedenfalls bis Ende des übernächsten Monats nach Zustellung der Entscheidung des Bundesverwaltungsgerichts (vor der
    Zustellung `none`).
    @key p348/abs2/satz1
    @key p348/abs2/satz2 -/
def geltungsende (ablauf : Datum) (antragFristgerecht : Bool) (f : Option Festsetzung) (b : Option Beschwerde) :
    Option Datum :=
  if !antragFristgerecht then some ablauf
  else match f with
    | none => none
    | some f =>
      match b with
      | none => some (festsetzungsEnde f)
      | some ⟨none⟩ => none
      | some ⟨some z⟩ =>
        some (if (festsetzungsEnde f).le (ubernaechsterMonatsletzter z) then ubernaechsterMonatsletzter z
          else festsetzungsEnde f)

example : geltungsende ⟨2027, 6, 30⟩ false none none = some ⟨2027, 6, 30⟩ ∧ geltungsende ⟨2027, 6, 30⟩ true none none = none ∧
    geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 3⟩) none = some ⟨2027, 11, 10⟩ ∧
    geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 5⟩) none = some ⟨2027, 11, 10⟩ ∧
    geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 1⟩) (some ⟨some ⟨2028, 1, 15⟩⟩) = some ⟨2028, 3, 31⟩ ∧
    geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 3⟩) (some ⟨some ⟨2027, 8, 20⟩⟩) = some ⟨2027, 11, 10⟩ ∧
    geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 3⟩) (some ⟨none⟩) = none := by decide +kernel

/-- § 348 Abs 3: Mit dem Ablauf des nach Abs 1 festgesetzten oder nach Abs 2 verlängerten Gesamtvertrags erlöschen die
    erfassten Einzelverträge; beides setzt einen fristgerechten Antrag voraus. `none`: ohne Antrag (der Satz nennt diesen Fall
    nicht) oder das Ende der Geltung steht noch nicht fest.
    @key p348/abs3 -/
def einzelvertraegeErloschen (antragFristgerecht : Bool) (ende : Option Datum) (heute : Datum) : Option Bool :=
  if antragFristgerecht then ende.map (fun e => e.lt heute) else none

example : einzelvertraegeErloschen true (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = some false ∧
    einzelvertraegeErloschen true (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = some true ∧
    einzelvertraegeErloschen true none ⟨2027, 7, 1⟩ = none ∧
    einzelvertraegeErloschen false (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = none := by decide +kernel

/-- Befund (Abs 1 und 3): Nach einer Festsetzung erlöschen die Einzelverträge mit ihrem Ablauf; ohne Antrag sagt Abs 3
    nichts. -/
theorem asvg_nach_festsetzung_erloschen :
    einzelvertraegeErloschen true (geltungsende ⟨2027, 6, 30⟩ true (some ⟨⟨2027, 8, 10⟩, 3⟩) none) ⟨2027, 11, 11⟩ = some true ∧
    einzelvertraegeErloschen false (geltungsende ⟨2027, 6, 30⟩ false none none) ⟨2027, 7, 1⟩ = none := by decide +kernel

/-- Befund (Abs 1): Keine Festsetzung trägt über drei Monate ab der Entscheidung hinaus. -/
theorem asvg_festsetzung_hoechstens_drei_monate (f : Festsetzung) (h : 3 ≤ f.monate) :
    festsetzungsEnde f = Datum.plusMonate f.entschiedenAm 3 := by
  simp [festsetzungsEnde, Nat.min_eq_right h]

/-! ## Apotheken (§§ 348b bis 348e) -/

/-- § 348b Abs 1: Kündigung des Apothekengesamtvertrags schriftlich zum Quartalsende mit dreimonatiger Frist. Ist der
    Dachverband der Kündigende, braucht er die Zustimmung der Krankenversicherungsträger.
    @key p348b/abs1
    @key p348b/abs3 -/
def apothekenGesamtvertragKuendigung (schriftlich : Bool) (kassenseite zustimmungKassen : Bool) (zugang ende : Datum) : Bool :=
  schriftlich && (!kassenseite || zustimmungKassen) && Einzelvertrag343.terminEingehalten zugang ende

example : apothekenGesamtvertragKuendigung true true true ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    apothekenGesamtvertragKuendigung true true false ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = false ∧
    apothekenGesamtvertragKuendigung true false false ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    apothekenGesamtvertragKuendigung true false false ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    apothekenGesamtvertragKuendigung false false false ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = false := by decide +kernel

/-- Eine Teilkündigung gegenüber einem Apotheker. -/
structure Teilkuendigung where
  zugang : Datum
  ende : Datum
  schriftlich : Bool
  begruendet : Bool
  /-- Beharrliche oder schwerwiegende Verletzung, die die Fortsetzung unzumutbar macht (Wertung). -/
  unzumutbar : Wertung
  deriving DecidableEq, Repr

/-- § 348c Abs 1: Teilkündigung zum Quartalsende mit einmonatiger Frist, schriftlich und begründet, nur bei unzumutbarer
    Verletzung. Der Schlichtungsausschuss erklärt sie bei fehlendem Grund für unwirksam (Abs 3 Satz 2).
    @key p348c/abs1/satz1
    @key p348c/abs1/satz2
    @key p348c/abs3/satz2 -/
def teilkuendigungWirksam (t : Teilkuendigung) : Wertung :=
  und (ofBool (t.schriftlich && t.begruendet && Einzelvertrag343.quartalsende t.ende == t.ende
    && (Datum.plusMonate t.zugang 1).le t.ende)) t.unzumutbar

/-- Eine wirksame Teilkündigung. -/
def teilBeispiel : Teilkuendigung := ⟨⟨2027, 2, 28⟩, ⟨2027, 3, 31⟩, true, true, ja⟩

example : teilkuendigungWirksam teilBeispiel = ja ∧
    teilkuendigungWirksam { teilBeispiel with zugang := ⟨2027, 3, 1⟩ } = nein ∧
    teilkuendigungWirksam { teilBeispiel with ende := ⟨2027, 4, 30⟩ } = nein ∧
    teilkuendigungWirksam { teilBeispiel with schriftlich := false } = nein ∧
    teilkuendigungWirksam { teilBeispiel with begruendet := false } = nein ∧
    teilkuendigungWirksam { teilBeispiel with unzumutbar := offen } = offen := by decide +kernel

/-- Ein Monat ab Zugang, am Monatsende geklemmt, gerade noch auf den Termin. -/
example : teilkuendigungWirksam { teilBeispiel with zugang := ⟨2027, 5, 30⟩, ende := ⟨2027, 6, 30⟩ } = ja := by decide +kernel

/-- § 348c Abs 3 Satz 1 und 3: Einspruch beim Schlichtungsausschuss binnen zwei Wochen, mit aufschiebender Wirkung.
    @key p348c/abs3/satz1
    @key p348c/abs3/satz3 -/
def apothekerEinspruchRechtzeitig (zugang einspruch : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusTage zugang 14) einspruch

example : apothekerEinspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = ja ∧
    apothekerEinspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = nein ∧
    apothekerEinspruchRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = ja := by decide +kernel

/-- § 348c Abs 3 Satz 4 und 5, § 348d Abs 4 Satz 4 und 5, § 348e Abs 1 Satz 2 und Abs 2: Darf die Bundesschiedskommission
    angerufen werden? Nach der Entscheidung des Schlichtungsausschusses nur durch Dachverband oder Apothekerkammer binnen sechs
    Wochen; entscheidet er sechs Monate lang nicht, auch von den Verfahrensparteien. `none`: außerhalb dieser Fälle (etwa vor
    Ablauf der sechs Monate).
    @key p348c/abs3/satz4
    @key p348c/abs3/satz5
    @key p348d/abs4/satz4
    @key p348d/abs4/satz5
    @key p348e/abs1/satz2
    @key p348e/abs2/satz2
    @key p348e/abs2/satz3 -/
def bskAnrufbar (entscheidung : Option Datum) (antragsteller : Bool) (tageSeitEntscheidung monateOhneEntscheidung : Nat) :
    Option Bool :=
  match entscheidung with
  | some _ => some (antragsteller && decide (tageSeitEntscheidung ≤ 42))
  | none => if decide (6 < monateOhneEntscheidung) then some true else none

example : bskAnrufbar (some ⟨2027, 1, 1⟩) true 42 0 = some true ∧ bskAnrufbar (some ⟨2027, 1, 1⟩) true 43 0 = some false ∧
    bskAnrufbar (some ⟨2027, 1, 1⟩) false 1 0 = some false ∧ bskAnrufbar none false 0 7 = some true ∧
    bskAnrufbar none false 0 6 = none := by decide

/-- § 348e Abs 1 Satz 1 und Abs 2 Satz 1: Der Schlichtungsausschuss entscheidet Streit über den Apothekengesamtvertrag und aus
    den Beziehungen einzelner Apotheker zur Kasse; anderes (`none`) nennt er nicht.
    @key p348e/abs1/satz1
    @key p348e/abs2/satz1 -/
def schlichtungsausschussZustaendig (gesamtvertragOderEinzelbeziehung : Bool) : Option Bool :=
  if gesamtvertragOderEinzelbeziehung then some true else none

/-- § 348e Abs 3 Satz 3: Entscheidungen des Ausschusses, gegen die die Bundesschiedskommission nicht angerufen wurde, sind
    Exekutionstitel.
    @key p348e/abs3/satz3 -/
def exekutionstitel (bskAngerufen : Bool) : Option Bool := if bskAngerufen then none else some true

example : schlichtungsausschussZustaendig true = some true ∧ schlichtungsausschussZustaendig false = none ∧
    exekutionstitel false = some true ∧ exekutionstitel true = none := by decide

/-- § 348d Abs 1: Die Vertragsbeziehungen eines Apothekers enden ohne Kündigung bei Ausscheiden aus der Leitung, bei einem
    Sachverhalt nach § 343 Abs 2 oder bei Einspruch des Dachverbands nach Abs 3.
    @key p348d/abs1/satz1
    @key p348d/abs1/z1
    @key p348d/abs1/z2
    @key p348d/abs1/z3 -/
def apothekerBeziehungEndet (ausgeschieden sachverhaltP343 einspruchDachverband : Bool) : Bool :=
  ausgeschieden || sachverhaltP343 || einspruchDachverband

example : apothekerBeziehungEndet false false false = false ∧ apothekerBeziehungEndet true false false = true ∧
    apothekerBeziehungEndet false true false = true ∧ apothekerBeziehungEndet false false true = true := by decide

/-- § 348d Abs 2 Satz 3: Führt das Verfahren nach dem Apothekengesetz nicht zum Ausscheiden, bleiben die Beziehungen bestehen.
    @key p348d/abs2/satz3 -/
def apothekerBeziehungBleibt (verfahrenOhneAusscheiden : Bool) : Option Bool :=
  if verfahrenOhneAusscheiden then some true else none

example : apothekerBeziehungBleibt true = some true ∧ apothekerBeziehungBleibt false = none := by decide

/-- Voraussetzung des Einspruchs gegen einen Apotheker nach § 348d Abs 3 Z 1 bis 6. -/
inductive Vorgeschichte where
  /-- Beziehungen nach Abs 1 Z 2 beendet (Z 1). -/
  | nachP343Beendet
  /-- Rechtskräftig teilgekündigt (Z 2). -/
  | rechtskraeftigTeilgekuendigt
  /-- Teilkündigung beeinsprucht, Verfahren offen (Z 3). -/
  | einspruchOffen
  /-- Teilkündigung ausgesprochen (Z 4). -/
  | teilkuendigungAusgesprochen
  /-- Aus der Leitung ausgeschieden, um der Teilkündigung auszuweichen (Z 5). -/
  | ausgewichen
  /-- Gerichtlich festgestellte Beteiligung, weitere Verstöße zu befürchten (Z 6). -/
  | beteiligung
  deriving DecidableEq, Repr

/-- § 348d Abs 3: Kann der Dachverband binnen sechs Monaten ab Übernahme einer Apothekenleitung Einspruch erheben? Mit
    Vorgeschichte und innerhalb der Frist ja, der Apotheker hat zwei Wochen für den Antrag beim Ausschuss.
    @key p348d/abs3/satz1
    @key p348d/abs3/z1
    @key p348d/abs3/z2
    @key p348d/abs3/z3
    @key p348d/abs3/z4
    @key p348d/abs3/z5
    @key p348d/abs3/z6
    @key p348d/abs3/s1/satz1
    @key p348d/abs3/s1/satz3 -/
def einspruchGegenUebernahme (vorgeschichte : Option Vorgeschichte) (uebernahme einspruch : Datum) : Bool :=
  vorgeschichte.isSome && einspruch.le (Datum.plusMonate uebernahme 6)

example : einspruchGegenUebernahme (some .ausgewichen) ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true ∧
    einspruchGegenUebernahme (some .beteiligung) ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = false ∧
    einspruchGegenUebernahme none ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ = false := by decide +kernel

/-- § 348d Abs 4 Satz 2 und 3: Die Sperrfrist, in der der Gesamtvertrag für den Apotheker nicht wirksam wird: höchstens fünf
    Jahre oder die längere Dauer einer Disziplinarstrafe.
    @key p348d/abs4/satz2
    @key p348d/abs4/satz3 -/
def sperreZulaessig (jahre : Nat) (disziplinarstrafeJahre : Option Nat) : Bool :=
  decide (jahre ≤ max 5 (disziplinarstrafeJahre.getD 0))

example : sperreZulaessig 5 none = true ∧ sperreZulaessig 6 none = false ∧ sperreZulaessig 7 (some 7) = true ∧
    sperreZulaessig 7 (some 4) = false := by decide

end AustrianLawLean.ASVG.Schiedskommissionen344
