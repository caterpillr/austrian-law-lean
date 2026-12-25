import AustrianLawLean.StmkSG.Sammlung

/-!
# Steiermärkisches Sammlungsgesetz: Ausnahmen, Zuständigkeit, Unterlagen, Widerruf, Strafen und Altbewilligungen (§§ 3, 5, 8 bis 11 StmkSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Fassung vom 25. Dezember 2026, CC BY 4.0. Steiermärkisches Sammlungsgesetz (Gesetzesnummer
`20000307`): § 3 (`LST40004920`), § 5 (`LST40004922`, seit 10. 10. 1969), § 8 (`LST40004925`), § 9 (`LST40004926`, seit
10. 10. 1969), § 10 (`LST40004928`, seit 1. 1. 2002), § 11 (`LST40004930`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 3** (`LST40004920`): „Die Bestimmungen dieses Gesetzes finden keine Anwendung auf: 1. Sammlungen, deren Durchführung von der
  Bundesregierung oder von der Landesregierung angeordnet oder von einem Gemeinderat bei Elementarereignissen und Unglücksfällen
  außergewöhnlichen Umfanges beschlossen worden ist; 2. Sammlungen, die von den im Steiermärkischen Landtag vertretenen politischen
  Parteien oder den ihnen statutarisch angeschlossenen Organisationen veranstaltet werden; 3. Sammlungen gesetzlich anerkannter
  Kirchen und Religionsgesellschaften für ihre Zwecke oder zur Erfüllung karitativer Aufgaben in ihren Versammlungsräumen, außerhalb
  derselben im zeitlichen und räumlichen Zusammenhang mit ihren Veranstaltungen oder bei ihren Religionsangehörigen; 4. von der
  zuständigen Schulbehörde zugelassene Sammlungen der Schüler untereinander und bei deren Angehörigen; 5. herkömmliche Sammlungen in
  Betrieben, Anstalten und öffentlichen Dienststellen bei den dort Beschäftigten durch Betriebsangehörige oder Bedienstete; 6. die von
  den Teilnehmern einer geschlossenen Veranstaltung oder von Personen, die sich zur Verfolgung gemeinsamer Interessen lose oder
  vereinsmäßig zusammengefunden haben, untereinander durchgeführten Sammlungen; 7. die Versendung von schriftlichen Aufforderungen zur
  Leistung von Spenden sowie Spendenaufrufe auf Plakaten, in der Presse, über den Film, das Fernsehen und den Rundfunk.“
* **§ 5 Abs 5** (`LST40004922`): „Die Sammellisten haben die Daten der behördlichen Bewilligung, den Sichtvermerk des
  Sammlungsveranstalters, den Zweck der Sammlung sowie den Namen des Sammlers zu enthalten und sind fortlaufend mit Nummern zu
  versehen. Sammelbüchsen sind gegen unbefugte Öffnung durch Plombieren, Versiegeln o. a. zu sichern.“
* **§ 8 Abs 2 und 3** (`LST40004925`): „Der Sammlungsveranstalter hat der Behörde auf deren Verlangen innerhalb der von ihr
  festzusetzenden Frist über das Sammlungsergebnis und dessen Verwendung Rechnung zu legen. (3) Die erteilte Sammelbewilligung ist von
  der Behörde zu widerrufen, wenn während der Durchführung der Sammlung gegen die Bestimmungen dieses Gesetzes oder gegen behördliche
  Anordnungen verstoßen wird oder wenn angenommen werden muß, daß das Sammlungsergebnis bestimmungswidrig verwendet werden dürfte.“
* **§ 9 Abs 1** (`LST40004926`): „Die Erteilung der Bewilligung und die Besorgung der Aufgaben nach § 8 obliegt: a) der
  Landesregierung für Sammlungen, die sich über das Gebiet von zwei oder mehreren politischen Bezirken oder auf das ganze Land
  erstrecken, b) der Bezirksverwaltungsbehörde, soweit die Sammlung in zwei oder mehreren Gemeinden des politischen Bezirkes oder im
  ganzen Bezirk veranstaltet wird, c) sonst dem Bürgermeister.“
* **§ 10 Abs 1** (`LST40004928`): „Übertretung des § 1, § 5 Abs. 3, 4 und 5, § 6, § 7 und § 8 Abs. 2 werden von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 218 Euro oder mit Arrest bis zu zwei Wochen oder mit Verfall des
  Sammlungsergebnisses bestraft. Bei erschwerenden Umständen sind diese Strafen nebeneinander zu verhängen. Der Verfall des
  Sammlungsergebnisses ist auch auszusprechen, wenn keine bestimmte Person verfolgt oder bestraft werden kann.“
* **§ 11 Abs 3** (`LST40004930`): „Auf Sammlungen, die am Tage des Inkrafttretens dieses Gesetzes bereits bewilligt sind, finden nur
  die Bestimmungen der §§ 7 und 8 Anwendung.“
* **§ 8 Abs 1 VStG** (`NOR12063090`): „Sofern eine Verwaltungsvorschrift den Versuch einer Verwaltungsübertretung ausdrücklich für
  strafbar erklärt, unterliegt der Strafe, wer vorsätzlich eine zur wirklichen Ausübung führende Handlung unternimmt.“

## Geltungsbeginn

Jede Funktion mit Datum antwortet vor dem Geltungsbeginn der verwendeten Fassung nicht (`none`): § 3 und § 8 seit 7. 4. 1964, § 5 und
§ 9 seit 10. 10. 1969, § 10 seit 1. 1. 2002 (RIS-Metadaten). Frühere Fassungen sind nicht modelliert. § 11 Abs 3 betrifft nur
Sammlungen, die beim Inkrafttreten (Tag der Kundmachung, § 11 Abs 1) schon bewilligt waren.

## Rechtsprechung

Zu den hier modellierten Bestimmungen ist im RIS keine Entscheidung zum steirischen Gesetz verzeichnet (Suchwort ‚Sammlungsgesetz‘,
Rechtssätze und Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten, 25. Dezember 2026).

## Befunde

* `stmk_auflagen_nicht_in_strafkatalog`: § 10 Abs 1 nennt § 5 Abs 3, 4 und 5, nicht Abs 2 (Auflagen). Ein Verstoß gegen eine Auflage
  ist im Strafkatalog nicht angeführt; während der Durchführung der Sammlung ist die Folge der Widerruf
  (§ 8 Abs 3). Ob ein Verstoß, der die Bewilligung überschreitet, als
  Sammeln ohne Bewilligung unter § 1 fällt, entscheidet das Modell nicht.
* `stmk_versuch_nicht_strafbar`: Das Gesetz erklärt den Versuch nicht für strafbar; nach § 8 Abs 1 VStG bleibt er straflos.
* Nach dem Wortlaut des § 10 Abs 1 stehen die Strafen nur bei erschwerenden Umständen nebeneinander, und der Verfall ist auch ohne
  verfolgbare Person auszusprechen.

## Nicht modelliert

* § 5 Abs 1 (Formen), Abs 2 (Inhalt der Bewilligung und Auflagen) und Abs 3 (wer die Legitimationen ausstellt).
* § 8 Abs 1 (Einsicht und Auskunft) als Befugnis ohne Voraussetzung.
* § 10 Abs 3 (Widmung der Strafgelder), § 10a (Übergang 2005), § 10b (Bezeichnungen), § 12 (Inkrafttreten der Novellen).
* Der Vorrang gerichtlich strafbarer Handlungen nach § 22 Abs 1 VStG ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5, 8 bis 11 Stmk. Sammlungsgesetz (Ausnahmen, Zuständigkeit, Unterlagen, Widerruf, Strafen, Altbewilligungen) | `stmk_ausnahme_befreit`, `stmk_verstoss_zwingt_widerruf`

namespace AustrianLawLean.StmkSG.Pflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Sammlungsrecht
open AustrianLawLean.StmkSG.Sammlung (Sammlung verbotRegel)

/-! ## Ausnahmen (§ 3) -/

/-- Die sieben Ausnahmen des § 3 mit den Tatsachen, an die der Text sie knüpft. -/
inductive Ausnahme where
  /-- Z 1: von Bundes- oder Landesregierung angeordnet, oder von einem Gemeinderat beschlossen; letzteres nur bei Elementarereignissen
      und Unglücksfällen außergewöhnlichen Umfangs (Wertung) -/
  | angeordnet (regierung gemeinderat : Bool) (aussergewoehnlich : Wertung)
  /-- Z 2: im Landtag vertretene Partei oder statutarisch angeschlossene Organisation -/
  | partei (imLandtag : Bool)
  /-- Z 3: anerkannte Kirche oder Religionsgesellschaft, für ihre Zwecke oder karitative Aufgaben, in Versammlungsräumen, im
      Zusammenhang mit ihren Veranstaltungen oder bei ihren Religionsangehörigen -/
  | kirche (anerkannt zweckOderKarität inRaeumen beiVeranstaltung beiAngehoerigen : Bool)
  /-- Z 4: von der Schulbehörde zugelassen, Schüler untereinander und bei deren Angehörigen -/
  | schule (zugelassen nurSchuelerUndAngehoerige : Bool)
  /-- Z 5: in Betrieben, Anstalten, Dienststellen bei den dort Beschäftigten durch Angehörige; „herkömmlich“ ist eine Wertung -/
  | betrieb (beschaeftigte durchAngehoerige : Bool) (herkoemmlich : Wertung)
  /-- Z 6: Teilnehmer einer geschlossenen Veranstaltung oder Interessengemeinschaft, untereinander -/
  | gemeinschaft (geschlossen interessen untereinander : Bool)
  /-- Z 7: schriftliche Aufforderung per Versand, oder Aufruf auf Plakat, in Presse, Film, Fernsehen, Rundfunk -/
  | medium (versandOderPlakatPresseFunk : Bool)

/-- Greift die Ausnahme? Wertung nur dort, wo der Text eine verlangt. -/
def ausnahmeRegel : Ausnahme → Wertung
  | .angeordnet r g a => Wertung.oder (Wertung.ofBool r) (Wertung.und (Wertung.ofBool g) a)
  | .partei p => Wertung.ofBool p
  | .kirche an zw rm vr ag => Wertung.ofBool (an && zw && (rm || vr || ag))
  | .schule z n => Wertung.ofBool (z && n)
  | .betrieb b a h => Wertung.und (Wertung.ofBool (b && a)) h
  | .gemeinschaft g i u => Wertung.ofBool ((g || i) && u)
  | .medium m => Wertung.ofBool m

/-- § 3 am Stichtag `stichtag` (seit 7. 4. 1964). -/
def ausnahme (stichtag : Datum) (a : Ausnahme) : Option Wertung := abGeltung ⟨1964, 4, 7⟩ stichtag (ausnahmeRegel a)

/-- Ein vom Gemeinderat beschlossener Sammeltag zählt nur bei außergewöhnlichem Umfang des Ereignisses. -/
theorem stmk_gemeinderat_nur_bei_aussergewoehnlichem_umfang (a : Wertung) :
    ausnahmeRegel (.angeordnet false true a) = a := by
  cases a <;> rfl

/-- Eine Kirche sammelt ohne Bewilligung nur in ihren Räumen, bei ihren Veranstaltungen oder bei ihren Angehörigen; außerhalb
    davon greift Z 3 nicht. -/
theorem stmk_kirche_ausserhalb_nein (an zw : Bool) : ausnahmeRegel (.kirche an zw false false false) = .nein := by
  cases an <;> cases zw <;> rfl

/-- Die Ausnahme wirkt auf die Regel des Grundmoduls (Feld `ausgenommen`): Greift sie, steht das Gesetz nicht entgegen, ohne
    Bewilligung und auch in einer Dienststelle (§ 3: „finden keine Anwendung“). -/
theorem stmk_ausnahme_befreit (a : Ausnahme) (h : ausnahmeRegel a = .ja) (bewilligt dienststelle : Bool) :
    verbotRegel ⟨true, ausnahmeRegel a == .ja, bewilligt, dienststelle⟩ = .ja := by
  rw [h]; cases bewilligt <;> cases dienststelle <;> rfl

example : verbotRegel ⟨true, ausnahmeRegel (.partei true) == .ja, false, true⟩ = .ja :=
  stmk_ausnahme_befreit (.partei true) (by decide) false true

example : ausnahmeRegel (.angeordnet true false .nein) = .ja ∧ ausnahmeRegel (.angeordnet false false .ja) = .nein ∧
    ausnahmeRegel (.angeordnet false true .offen) = .offen ∧
    ausnahmeRegel (.partei true) = .ja ∧ ausnahmeRegel (.partei false) = .nein ∧
    ausnahmeRegel (.kirche true true false true false) = .ja ∧ ausnahmeRegel (.kirche false true true true true) = .nein ∧
    ausnahmeRegel (.schule true true) = .ja ∧ ausnahmeRegel (.schule false true) = .nein ∧
    ausnahmeRegel (.betrieb true true .offen) = .offen ∧ ausnahmeRegel (.betrieb true false .ja) = .nein ∧
    ausnahmeRegel (.betrieb true true .ja) = .ja ∧ ausnahmeRegel (.gemeinschaft false true true) = .ja ∧
    ausnahmeRegel (.gemeinschaft true false false) = .nein ∧ ausnahmeRegel (.medium true) = .ja ∧
    ausnahme ⟨1964, 4, 7⟩ (.partei true) = some .ja ∧ ausnahme ⟨1964, 4, 6⟩ (.partei true) = none := by
  decide

/-! ## Zuständigkeit (§ 9) -/

/-- Räumliche Ausdehnung der Sammlung. -/
inductive Gebiet where
  | eineGemeinde
  | mehrereGemeindenEinBezirk
  | ganzerBezirk
  | mehrereBezirke
  | ganzesLand
  deriving DecidableEq, Repr

inductive Behoerde where
  | buergermeister
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- § 9 Abs 1. -/
def behoerdeRegel : Gebiet → Behoerde
  | .eineGemeinde => .buergermeister
  | .mehrereGemeindenEinBezirk => .bezirksverwaltungsbehoerde
  | .ganzerBezirk => .bezirksverwaltungsbehoerde
  | .mehrereBezirke => .landesregierung
  | .ganzesLand => .landesregierung

/-- § 9 Abs 1 am Stichtag `stichtag` (seit 10. 10. 1969). -/
def behoerde (stichtag : Datum) (g : Gebiet) : Option Behoerde := abGeltung ⟨1969, 10, 10⟩ stichtag (behoerdeRegel g)

/-- § 9 Abs 2: Die Aufgabe des Bürgermeisters fällt in den eigenen Wirkungsbereich, wenn das Ergebnis in der Gemeinde
    aufgebracht und ausschließlich oder überwiegend für Interessen der Gemeinde oder ihrer Bewohner verwendet wird. -/
def eigenerWirkungsbereich (g : Gebiet) (inGemeindeAufgebracht ueberwiegendFuerGemeinde : Bool) : Bool :=
  behoerdeRegel g == .buergermeister && inGemeindeAufgebracht && ueberwiegendFuerGemeinde

/-- Außerhalb der Zuständigkeit des Bürgermeisters gibt es den eigenen Wirkungsbereich nie. -/
theorem stmk_eigener_wirkungsbereich_nur_buergermeister (g : Gebiet) (a b : Bool)
    (h : eigenerWirkungsbereich g a b = true) : g = .eineGemeinde ∧ a = true ∧ b = true := by
  cases g <;> cases a <;> cases b <;> simp_all [eigenerWirkungsbereich, behoerdeRegel]

example : behoerde ⟨1969, 10, 10⟩ .eineGemeinde = some .buergermeister ∧ behoerde ⟨1969, 10, 9⟩ .eineGemeinde = none ∧
    behoerdeRegel .mehrereGemeindenEinBezirk = .bezirksverwaltungsbehoerde ∧
    behoerdeRegel .ganzerBezirk = .bezirksverwaltungsbehoerde ∧ behoerdeRegel .mehrereBezirke = .landesregierung ∧
    behoerdeRegel .ganzesLand = .landesregierung ∧ eigenerWirkungsbereich .eineGemeinde true true = true ∧
    eigenerWirkungsbereich .eineGemeinde true false = false ∧ eigenerWirkungsbereich .ganzesLand true true = false := by
  decide

/-! ## Unterlagen (§ 5 Abs 5) und Rechnungslegung (§ 8 Abs 2) -/

/-- Was eine Sammelliste tragen muss, und ob die Büchsen gesichert sind. -/
structure Unterlagen where
  /-- Sammellisten werden verwendet -/
  listen : Bool
  bewilligungsdaten : Bool
  sichtvermerk : Bool
  zweck : Bool
  sammlername : Bool
  fortlaufendeNummern : Bool
  /-- Sammelbüchsen werden verwendet -/
  buechsen : Bool
  /-- Büchsen plombiert, versiegelt oder ähnlich gesichert -/
  gesichert : Bool

/-- § 5 Abs 5: erfüllt, wenn verwendete Listen alle Angaben und Nummern tragen und verwendete Büchsen gesichert sind. -/
def unterlagenErfuellt (u : Unterlagen) : Bool :=
  (!u.listen || (u.bewilligungsdaten && u.sichtvermerk && u.zweck && u.sammlername && u.fortlaufendeNummern)) &&
    (!u.buechsen || u.gesichert)

/-- Ohne Namen des Sammlers ist die Liste nie vollständig. -/
theorem stmk_liste_ohne_namen_unvollstaendig (u : Unterlagen) (hl : u.listen = true) (h : u.sammlername = false) :
    unterlagenErfuellt u = false := by
  simp [unterlagenErfuellt, hl, h]

example : unterlagenErfuellt ⟨true, true, true, true, true, true, false, false⟩ = true ∧
    unterlagenErfuellt ⟨true, true, true, true, true, true, true, false⟩ = false ∧
    unterlagenErfuellt ⟨false, false, false, false, false, false, true, true⟩ = true ∧
    unterlagenErfuellt ⟨true, true, true, true, true, true, true, true⟩ = true := by
  decide

/-! ## Sammler (§ 5 Abs 3) -/

/-- § 5 Abs 3: Nur vertrauenswürdige Personen (Wertung) dürfen sammeln; die Legitimation ist auf Verlangen vorzuweisen. -/
def sammlerZulaessig (vertrauenswuerdig : Wertung) (verlangt vorgewiesen : Bool) : Wertung :=
  Wertung.und vertrauenswuerdig (Wertung.ofBool (!verlangt || vorgewiesen))

/-- Wird die verlangte Legitimation nicht vorgewiesen, ist § 5 Abs 3 verletzt, wie auch immer die Vertrauenswürdigkeit beurteilt
    wird. -/
theorem stmk_legitimation_verlangt (w : Wertung) : sammlerZulaessig w true false = .nein := by cases w <;> rfl

example : sammlerZulaessig .ja true true = .ja ∧ sammlerZulaessig .offen false false = .offen := by decide

/-- § 8 Abs 2: Rechnung ist nur auf Verlangen zu legen, in der von der Behörde festgesetzten Frist (Tage als Eingabe). `none`: kein
    Verlangen, keine Pflicht. -/
def rechnungsFristTage (verlangt : Bool) (fristTage : Nat) : Option Nat := if verlangt then some fristTage else none

/-- Ohne Verlangen läuft keine Frist. -/
theorem stmk_ohne_verlangen_keine_rechnung (n : Nat) : rechnungsFristTage false n = none := rfl

example : rechnungsFristTage true 30 = some 30 := by decide

/-! ## Widerruf (§ 8 Abs 3) -/

inductive Widerruf where
  /-- Die Behörde hat zu widerrufen. -/
  | zuWiderrufen
  /-- Kein Widerrufsgrund des § 8 Abs 3 -/
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Verstoß während der Durchführung, oder Befürchtung bestimmungswidriger Verwendung (Wertung). -/
def widerrufRegel (verstossWaehrendDurchfuehrung : Bool) (befuerchtung : Wertung) : Widerruf :=
  match Wertung.oder (Wertung.ofBool verstossWaehrendDurchfuehrung) befuerchtung with
  | .ja => .zuWiderrufen
  | .nein => .keinGrund
  | .offen => .offen

/-- § 8 Abs 3 am Stichtag `stichtag` (seit 7. 4. 1964). -/
def widerruf (stichtag : Datum) (v : Bool) (b : Wertung) : Option Widerruf := abGeltung ⟨1964, 4, 7⟩ stichtag (widerrufRegel v b)

/-- Ein Verstoß während der Durchführung genügt, gleich wie die Befürchtung beurteilt wird: Der Widerruf ist zwingend. -/
theorem stmk_verstoss_zwingt_widerruf (b : Wertung) : widerrufRegel true b = .zuWiderrufen := by
  cases b <;> rfl

example : widerrufRegel false .ja = .zuWiderrufen ∧ widerrufRegel false .nein = .keinGrund ∧
    widerrufRegel false .offen = .offen ∧ widerruf ⟨1964, 4, 6⟩ true .nein = none := by
  decide

/-! ## Strafen (§ 10) -/

/-- Verstöße, die § 10 Abs 1 und 2 anführen, und der Verstoß gegen eine Auflage (§ 5 Abs 2), den Abs 1 nicht anführt. -/
inductive Verstoss where
  /-- § 1: Sammlung ohne Bewilligung -/
  | ohneBewilligung
  /-- § 5 Abs 3 bis 5: Sammler, Alter, Listen und Büchsen -/
  | sammlerOderUnterlagen
  /-- § 6: Ankündigung vor Bewilligung -/
  | ankuendigung
  /-- § 7: Sammlung in Dienststelle, Anstalt, Betrieb oder Schule -/
  | dienststelle
  /-- § 8 Abs 2: Rechnung nicht gelegt -/
  | rechnung
  /-- § 10 Abs 2: wider besseres Wissen irreführende Angaben -/
  | irrefuehrung
  /-- § 5 Abs 2: Verstoß gegen eine Auflage der Bewilligung -/
  | auflage
  deriving DecidableEq, Repr

/-- Geld und Arrest; der Verfall als dritte Strafe steht in `verfallRegel`. -/
structure Ahndung where
  geldstrafeMaxCent : Nat
  arrestMaxTage : Nat
  /-- erschwerende Umstände: die Strafen stehen nebeneinander, sonst ist nur eine zu verhängen -/
  nebeneinander : Bool
  deriving DecidableEq, Repr

/-- Folge eines Verstoßes. `nichtAngefuehrt`: § 10 nennt ihn nicht. -/
inductive Folge where
  | strafbar (a : Ahndung)
  | nichtAngefuehrt
  /-- Versuch: nach § 8 Abs 1 VStG ohne ausdrückliche Anordnung straflos -/
  | versuchStraflos
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2 (Arrest bis zwei Wochen = 14 Tage). -/
def strafRegel (v : Verstoss) (versuch erschwerend : Bool) : Folge :=
  if v = .auflage then .nichtAngefuehrt
  else if versuch then .versuchStraflos
  else .strafbar ⟨21800, 14, erschwerend⟩

/-- § 10 am Stichtag `stichtag` (Fassung seit 1. 1. 2002). -/
def strafe (stichtag : Datum) (v : Verstoss) (versuch erschwerend : Bool) : Option Folge :=
  abGeltung ⟨2002, 1, 1⟩ stichtag (strafRegel v versuch erschwerend)

/-- § 10 Abs 1 nennt § 5 Abs 3 bis 5, nicht Abs 2: Der Verstoß gegen eine Auflage ist nicht angeführt, mit oder ohne
    erschwerende Umstände. Folgt unmittelbar aus der Definition. -/
theorem stmk_auflagen_nicht_in_strafkatalog (e v : Bool) : strafRegel .auflage v e = .nichtAngefuehrt := by
  simp [strafRegel]

/-- Kein angeführter Verstoß ist im Versuchsstadium strafbar (§ 8 Abs 1 VStG). Folgt unmittelbar aus der Definition. -/
theorem stmk_versuch_nicht_strafbar (v : Verstoss) (hv : v ≠ .auflage) (e : Bool) :
    strafRegel v true e = .versuchStraflos := by
  simp [strafRegel, hv]

/-- Ausgewiesen (entfaltet `strafRegel`): Höchststrafe 218 Euro oder zwei Wochen Arrest; bei erschwerenden Umständen nebeneinander. -/
theorem stmk_arrest_oder_geld_erschwert_nebeneinander (v : Verstoss) (hv : v ≠ .auflage) (e : Bool) :
    strafRegel v false e = .strafbar ⟨21800, 14, e⟩ := by
  simp [strafRegel, hv]

/-- Wie der Verfall des Sammlungsergebnisses steht (§ 10 Abs 1). -/
inductive VerfallArt where
  /-- ohne erschwerende Umstände eine der drei Strafen (Geld, Arrest oder Verfall) -/
  | wahlweise
  /-- erschwerende Umstände: nebeneinander zu verhängen -/
  | nebeneinander
  /-- keine bestimmte Person verfolgbar oder strafbar: auszusprechen -/
  | auszusprechen
  deriving DecidableEq, Repr

def verfallRegel (keineVerfolgbarePerson erschwerend : Bool) : VerfallArt :=
  if keineVerfolgbarePerson then .auszusprechen else if erschwerend then .nebeneinander else .wahlweise

/-- Befund `stmk_verfall_ohne_taeter` (ausgewiesen): Ohne verfolgbare Person ist der Verfall auszusprechen, unabhängig von
    erschwerenden Umständen. -/
theorem stmk_verfall_ohne_taeter (e : Bool) : verfallRegel true e = .auszusprechen := rfl

example : verfallRegel false true = .nebeneinander ∧ verfallRegel false false = .wahlweise := by decide

example : strafe ⟨2002, 1, 1⟩ .ohneBewilligung false false = some (.strafbar ⟨21800, 14, false⟩) ∧
    strafe ⟨2001, 12, 31⟩ .ohneBewilligung false false = none ∧
    strafe ⟨2027, 5, 3⟩ .irrefuehrung false true = some (.strafbar ⟨21800, 14, true⟩) ∧
    strafe ⟨2027, 5, 3⟩ .rechnung true false = some .versuchStraflos := by
  decide

/-! ## Altbewilligungen (§ 11 Abs 3) -/

/-- § 11 Abs 3: Auf beim Inkrafttreten schon bewilligte Sammlungen sind nur §§ 7 und 8 anzuwenden. -/
def paragraphAnwendbar (beimInkrafttretenBewilligt : Bool) (paragraph : Nat) : Bool :=
  !beimInkrafttretenBewilligt || paragraph == 7 || paragraph == 8

/-- Für eine Altbewilligung gelten weder die Sammlerregeln (§ 5) noch die Strafen (§ 10), wohl aber Verbot (§ 7) und Aufsicht
    (§ 8). -/
theorem stmk_altbewilligung_nur_7_und_8 :
    paragraphAnwendbar true 5 = false ∧ paragraphAnwendbar true 10 = false ∧ paragraphAnwendbar true 7 = true ∧
    paragraphAnwendbar true 8 = true ∧ paragraphAnwendbar false 10 = true := by
  decide

end AustrianLawLean.StmkSG.Pflichten
