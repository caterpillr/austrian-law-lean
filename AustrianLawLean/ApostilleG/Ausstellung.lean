import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Apostillegesetz: Zuständigkeit für die Apostille (§ 3) und Wirkung der Apostille (§ 5)

Keine Rechtsauskunft. Siehe README.

## Zitierte Bestimmungen

Quelle: RIS, Bundesrecht, Apostillegesetz, Gesetzesnummer 10002119, Fassung in Kraft am 29. Dezember 2026.
CC BY 4.0. Dokumentnummern der geltenden Fassung: § 3 `NOR40192243`, § 5 `NOR40192244`,
§ 6 `NOR40192245`. Die frühere Fassung von § 3 (bis 30. Juni 2017, `NOR12027810`) ist nicht modelliert.

§ 3 Z 1: „der Bundesminister für Europa, Integration und Äußeres hinsichtlich aller Urkunden, die“ […] „vom Bundespräsidenten
oder von der Präsidentschaftskanzlei“ […] „vom Obersten Gerichtshof“ […] „vom Rechnungshof“ […] „ausgestellt worden sind“.
§ 3 Z 2: „die Berufsvertretungsbehörden hinsichtlich der von ihnen erstellten Auszüge aus zentralen, von einem Bundesministerium
geführten Registern“.
§ 3 Z 3: „die Präsidenten der mit Zivilrechtssachen befaßten Gerichtshöfe erster Instanz oder ihre zur Ausstellung der
Unterzeichnungsbestätigung (Apostille) bestimmten Stellvertreter, mit Ausnahme des Handelsgerichtes Wien, hinsichtlich aller
Urkunden, die von einem anderen Gericht als den in Z 1 lit. e und f genannten“ […] „im Sprengel des betreffenden Gerichtshofes
ausgestellt worden sind“. Erfasst sind auch Urkunden von einer staatsanwaltschaftlichen Behörde, von einem Notar, von einer
Notariatskammer oder von einer Rechtsanwaltskammer; die Kammern nur „insoweit diese Kammern dabei in Vollziehung behördlicher
Aufgaben des Bundes tätig werden“.
§ 3 Z 4: „hinsichtlich aller anderen Urkunden“ a) die Landeshauptmänner, „soweit es sich um Urkunden handelt, die in ihrem
Bundesland in Vollziehung behördlicher Aufgaben des Bundes“ […] ausgestellt wurden; b) die Landesregierungen, „soweit es sich um
Urkunden handelt, die in ihrem Bundesland in Vollziehung behördlicher Aufgaben des Landes“ […] ausgestellt wurden.
§ 5: „Die mit der Unterzeichnungsbestätigung (Apostille) versehenen Urkunden bedürfen keiner weiteren Beglaubigung.“
§ 6 Abs 2: „… die §§ 3 und 4 … treten mit 1. Juli 2017 in Kraft.“ (Fassung des Deregulierungsgesetzes 2017, BGBl. I Nr. 40/2017)

## Geltungsbeginn

Die Zuständigkeitsregeln des § 3 in dieser Fassung gelten für Apostillen, die ab dem 1. Juli 2017 ausgestellt werden (§ 6 Abs 2).
Das Gesetz selbst bestimmt nicht, wann eine Urkunde ausgestellt wurde, sondern knüpft nur an den Zeitpunkt des Inkrafttretens
an. Das Modell knüpft deshalb an das Datum der **Apostille** an, nicht an das Datum der Urkunde. Dass der Stichtag die Apostille
meint, ist eine Lesart (siehe „Befunde“). Vor dem 1. Juli 2017 gibt das Modell kein Ergebnis (`none`), denn die frühere Fassung
von § 3 ist hier nicht modelliert.

## Rechtsprechung

Abfragen vom 29. Dezember 2026: Der Titel ‚Apostillegesetz‘ (Justiz) hat keinen Treffer. Zum Wort ‚Apostille‘ Justiz 24 (zehn
gelesen), Vwgh 7, Vfgh 2 (nicht gelesen), Lvwg 39 (zehn gelesen): In den gelesenen Entscheidungen keine Auslegung von § 3, § 5
oder § 6. Die Überbeglaubigung ist nicht abgefragt.

## Befunde

* § 3 Z 3 nimmt den Präsidenten des Handelsgerichts Wien von der Zuständigkeit aus, nicht die Urkunden dieses Gerichts: Es ist ein
  ‚anderes Gericht‘ als die in Z 1 genannten. Für seine Urkunden ist der Präsident jenes anderen mit Zivilrechtssachen befassten
  Gerichtshofs erster Instanz zuständig, in dessen Sprengel sie ausgestellt sind (`zustaendig_handelsgericht_anderer_praesident`).
  Welches Gericht das ist, sagt das Apostillegesetz nicht; das Modell nennt es nicht.
* § 6 Abs 2 sagt nicht, woran der 1. Juli 2017 anknüpft. Das Modell nimmt den Tag der Apostille (Lesart). Knüpfte man an den Tag der
  Urkunde an, wäre für eine ältere Urkunde mit späterer Apostille die frühere Fassung maßgeblich, während das Modell die neue anwendet.
* Das Ergebnis gilt für die Papier-Apostille nach § 3. Für die elektronische Apostille nach § 4 (und die Urkunden des Abs 2) gibt
  das Modell kein Ergebnis. Ob Ausnahmen des Artikels 1 des Übereinkommens greifen, ist nicht geprüft.
* Ob eine Urkunde „im Sprengel des betreffenden Gerichtshofes“ ausgestellt wurde, ist eine Tatfrage (Eingabe `imSprengel`). Ist sie
  verneint, sagt § 3 Z 3 nichts; das Modell gibt `offen`, weil Z 4 („alle anderen Urkunden“) dann nach dem Wortlaut auch
  greifen könnte (Lesart).
* Bei einer Urkunde eines Bundesorgans (Z 1) ist der Bundesminister zuständig, unabhängig vom Sprengel (`bundesorgan_minister`).
* Ob eine Vollziehung des Bundes oder des Landes vorliegt (§ 3 Z 4, Kammern in Z 3), ist eine Tatfrage. Fehlt beides, gibt das
  Modell `offen`: Dann passt keine der Ebenen (Lesart).
* § 5 sagt nur, dass eine Apostille-Urkunde keiner weiteren Beglaubigung bedarf. Für eine Urkunde ohne Apostille sagt das Gesetz
  nichts; das Modell gibt dort `none` (`ohne_apostille_kein_ergebnis`), nicht „nötig“.

## Nicht modelliert

* § 1 (Anwendungsbereich: nur die Urkunden des Artikels 1 des Übereinkommens von 1968, BGBl. Nr. 27/1968). Im Modell ist der
  Fall „keine öffentliche Urkunde“ als `Aussteller.privat` (Ergebnis `nichtErfasst`) enthalten, die Auslegung von Art 1 nicht.
* § 2 (Aussehen und Sprache der Apostille, Anlage): Form, keine Rechtsfolge.
* § 4 (elektronische Apostille, Abs 1 technische und organisatorische Voraussetzungen; Abs 2 Z 1 Urkunden nach Verordnung der
  Bundesregierung, Z 2 Auszüge aus zentralen Registern). Die Verordnung nach Abs 2 Z 1 ist nicht gelesen; Z 2 der Abs 2 gibt dem
  Bundesminister zusätzlich Registerauszüge, auch wenn sie nicht von einer Berufsvertretungsbehörde stammen.
* § 3 in der früheren Fassung bis 30. Juni 2017 (`NOR12027810`).
* § 7 (Vollziehung durch die Bundesregierung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 3 Z 1 bis 4, § 5, § 6 Abs 2 ApostilleG | `zustaendig_handelsgericht_anderer_praesident`, `bundesorgan_minister`

namespace AustrianLawLean.ApostilleG.Ausstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-! ## Aussteller nach § 3 -/

inductive Aussteller where
  /-- § 3 Z 1: die in lit a bis g genannten Stellen des Bundes (darunter Bundespräsident und Präsidentschaftskanzlei, Oberster
  Gerichtshof, Verwaltungsgerichte nach dem Wortlaut der Z 1, Rechnungshof), hier zusammengefasst. -/
  | bundesorgan
  /-- § 3 Z 2: Berufsvertretungsbehörde, Auszug aus einem zentralen, von einem Bundesministerium geführten Register. -/
  | berufsvertretungAuszug
  /-- § 3 Z 3: anderes Gericht als die in Z 1 lit e und f genannten, staatsanwaltschaftliche Behörde oder Notar (ohne
  Handelsgericht Wien). -/
  | gericht
  /-- § 3 Z 3: das Handelsgericht Wien als ausstellendes Gericht. Seine Urkunden fallen unter Z 3, sein Präsident ist nicht zuständig. -/
  | handelsgerichtWien
  /-- § 3 Z 3: Notariatskammer oder Rechtsanwaltskammer, nur soweit sie in Vollziehung behördlicher Aufgaben des Bundes tätig
  werden (Eingabe `vollziehung`). -/
  | kammer
  /-- § 3 Z 4: alle anderen Urkunden; die Ebene (Bund, Land oder keine) ist die Eingabe `vollziehung`. -/
  | sonstige
  /-- Keine öffentliche Urkunde (§ 1, Artikel 1 des Übereinkommens): das Gesetz erfasst sie nicht. -/
  | privat
  deriving DecidableEq, Repr

/-- Ergebnis der Zuständigkeit. `offen` heißt: das Gesetz entscheidet den Fall nicht eindeutig (Lesart, siehe Befunde).
`nichtErfasst` heißt: die Urkunde fällt nicht unter das Gesetz. Keines der beiden ist „kein Zuständiger“. -/
inductive Zustaendiger where
  | bundesminister
  | berufsvertretungsbehoerde
  /-- Z 3: Präsident des Gerichtshofs erster Instanz, in dessen Sprengel die Urkunde ausgestellt ist; nie der des Handelsgerichts Wien. -/
  | praesidentDesGerichtshofs
  | landeshauptmann
  | landesregierung
  | offen
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Ebene der Vollziehung: Bund, Land oder keine von beiden (dann ist die Zuständigkeit nicht geregelt). -/
inductive Vollziehung where
  | bund
  | land
  | keine
  deriving DecidableEq, Repr

/-- Tatsachen einer Urkunde. `imSprengel` (§ 3 Z 3) und `vollziehung` (§ 3 Z 3 Kammern, § 3 Z 4) sind Pflichtangaben
ohne Voreinstellung; bei Ausstellern, für die sie nicht gelten, sind sie ohne Wirkung. -/
structure Urkundenfall where
  aussteller : Aussteller
  /-- § 3 Z 3: die Urkunde ist im Sprengel des Gerichtshofes erster Instanz ausgestellt worden. -/
  imSprengel : Bool
  /-- § 3 Z 3 (Kammern) und § 3 Z 4: in Vollziehung welcher behördlichen Aufgaben die Urkunde ausgestellt worden ist. -/
  vollziehung : Vollziehung
  /-- § 3 Z 4: die Urkunde ist „in ihrem Bundesland“ ausgestellt worden (in einem österreichischen Bundesland, nicht etwa bei einer
  Vertretungsbehörde im Ausland). Bei Ausstellern der Z 1 bis 3 ohne Wirkung, außer bei Kammern in Vollziehung des Landes. -/
  inEinemBundesland : Bool
  deriving DecidableEq, Repr

/-- Zuständigkeit für die Apostille nach § 3 Z 1 bis 4, in der Fassung ab 1. Juli 2017. Die Reihenfolge folgt dem Gesetz:
zuerst Z 1, dann Z 2, dann Z 3, dann Z 4. Das Modell fragt nicht, ob ein Gericht oder eine Kammer
zu Recht gehandelt hat. -/
def zustaendig (f : Urkundenfall) : Zustaendiger :=
  match f.aussteller with
  | .bundesorgan => .bundesminister
  | .berufsvertretungAuszug => .berufsvertretungsbehoerde
  | .gericht | .handelsgerichtWien => if f.imSprengel then .praesidentDesGerichtshofs else .offen
  | .kammer => match f.vollziehung with
    | .bund => if f.imSprengel then .praesidentDesGerichtshofs else .offen
    | .land => if f.inEinemBundesland then .landesregierung else .offen
    | .keine => .offen
  | .sonstige => match f.vollziehung with
    | .bund => if f.inEinemBundesland then .landeshauptmann else .offen
    | .land => if f.inEinemBundesland then .landesregierung else .offen
    | .keine => .offen
  | .privat => .nichtErfasst

/-- § 6 Abs 2: Die Fassung von § 3 gilt für Apostillen, die ab dem Stichtag ausgestellt werden. Vor dem Stichtag gibt das
Modell kein Ergebnis (`none`); die frühere Fassung ist nicht modelliert. -/
def zustaendigAbStichtag (stichtag ausgestellt : Datum) (f : Urkundenfall) : Option Zustaendiger :=
  abStichtag stichtag ausgestellt (zustaendig f)

/-- Der Stichtag des § 6 Abs 2: 1. Juli 2017. -/
def stichtag2017 : Datum := ⟨2017, 7, 1⟩

/-! ## Beispiele -/

/-- Beispiel: Urkunde des Bundespräsidenten (Z 1 lit a). -/
def beispielBundespraesident : Urkundenfall :=
  { aussteller := .bundesorgan, imSprengel := false, vollziehung := .bund, inEinemBundesland := true }

/-- Beispiel: Urkunde eines Landesgerichts im Sprengel seines Gerichtshofs. -/
def beispielLandesgericht : Urkundenfall :=
  { aussteller := .gericht, imSprengel := true, vollziehung := .bund, inEinemBundesland := true }

/-- Beispiel: Urkunde des Handelsgerichts Wien. -/
def beispielHandelsgericht : Urkundenfall :=
  { aussteller := .handelsgerichtWien, imSprengel := true, vollziehung := .bund, inEinemBundesland := true }

/-- Beispiel: Urkunde einer Landesbehörde in Vollziehung des Landes (Z 4 lit b). -/
def beispielLandesbehoerde : Urkundenfall :=
  { aussteller := .sonstige, imSprengel := false, vollziehung := .land, inEinemBundesland := true }

/-! ## Sätze -/

/-- Ein Bundesorgan (Z 1) bekommt immer den Bundesminister, unabhängig vom Sprengel und der Vollziehung (entfaltet die Definition). -/
theorem bundesorgan_minister (f : Urkundenfall) (ha : f.aussteller = .bundesorgan) :
    zustaendig f = .bundesminister := by
  unfold zustaendig
  simp [ha]

/-- Nicht-Leerheit: das Beispiel des Bundespräsidenten bekommt den Bundesminister. -/
example : zustaendig beispielBundespraesident = .bundesminister := rfl

/-- Ist eine Urkunde eines Gerichts im Sprengel ausgestellt, ist der Präsident des Gerichtshofs zuständig (Z 3; entfaltet die
Definition). Außerhalb des Sprengels gibt das Modell `offen` (Beispiel unten). -/
theorem gericht_im_sprengel (f : Urkundenfall) (ha : f.aussteller = .gericht) (hs : f.imSprengel = true) :
    zustaendig f = .praesidentDesGerichtshofs := by
  unfold zustaendig
  simp [ha, hs]

/-- Nicht-Leerheit: ein Landesgericht im Sprengel bekommt den Präsidenten des Gerichtshofs. -/
example : zustaendig beispielLandesgericht = .praesidentDesGerichtshofs := rfl

/-- Auch für eine Urkunde des Handelsgerichts Wien ist ein Präsident nach Z 3 zuständig, wenn sie in dessen Sprengel ausgestellt ist; die
Ausnahme in Z 3 trifft nur den Präsidenten des Handelsgerichts selbst (entfaltet die Definition). -/
theorem zustaendig_handelsgericht_anderer_praesident (f : Urkundenfall) (ha : f.aussteller = .handelsgerichtWien)
    (hs : f.imSprengel = true) : zustaendig f = .praesidentDesGerichtshofs := by
  unfold zustaendig
  simp [ha, hs]

/-- Nicht-Leerheit: das Beispiel des Handelsgerichts Wien bekommt den Präsidenten eines anderen Gerichtshofs. -/
example : zustaendig beispielHandelsgericht = .praesidentDesGerichtshofs := rfl

/-- Eine Urkunde des Landes (Z 4 lit b) bekommt die Landesregierung, eine des Bundes (Z 4 lit a) den Landeshauptmann. -/
example : zustaendig beispielLandesbehoerde = .landesregierung := rfl
example : zustaendig { beispielLandesbehoerde with vollziehung := .bund } = .landeshauptmann := rfl
example : zustaendig { beispielLandesbehoerde with vollziehung := .keine } = .offen := rfl

/-- Eine Urkunde, die kein öffentliches Dokument ist, fällt nicht unter das Gesetz. -/
example : zustaendig { aussteller := .privat, imSprengel := false, vollziehung := .keine, inEinemBundesland := true } =
    .nichtErfasst := rfl

/-- Nicht in einem Bundesland ausgestellt (etwa bei einer Vertretungsbehörde im Ausland): `offen`, nicht Landeshauptmann. -/
example : zustaendig { beispielLandesbehoerde with vollziehung := .bund, inEinemBundesland := false } = .offen := rfl

/-- Weitere Zweige: außerhalb des Sprengels, Registerauszug, Kammern. -/
example : zustaendig { beispielLandesgericht with imSprengel := false } = .offen := rfl
example : zustaendig { beispielLandesgericht with aussteller := .berufsvertretungAuszug } = .berufsvertretungsbehoerde := rfl
example : zustaendig { beispielLandesgericht with aussteller := .kammer } = .praesidentDesGerichtshofs := rfl
example : zustaendig { beispielLandesgericht with aussteller := .kammer, vollziehung := .land } = .landesregierung := rfl
example : zustaendig { beispielLandesgericht with aussteller := .kammer, vollziehung := .keine } = .offen := rfl

/-- § 6 Abs 2: Vor dem 1. Juli 2017 gibt das Modell kein Ergebnis, am Stichtag und danach schon. -/
theorem vor_2017_kein_ergebnis (d : Datum) (f : Urkundenfall) (h : Datum.lt d stichtag2017 = true) :
    zustaendigAbStichtag stichtag2017 d f = none := by
  simp [zustaendigAbStichtag, abStichtag, h]

example : zustaendigAbStichtag stichtag2017 ⟨2017, 6, 30⟩ beispielLandesgericht = none := by decide

example : zustaendigAbStichtag stichtag2017 ⟨2017, 7, 1⟩ beispielLandesgericht =
    some .praesidentDesGerichtshofs := by
  decide

/-! ## Wirkung der Apostille (§ 5) -/

/-- § 5: Eine Urkunde mit Apostille bedarf keiner weiteren Beglaubigung. Ohne Apostille sagt das Gesetz nichts: `none`. -/
def weitereBeglaubigungNoetig (apostilliert : Bool) : Option Bool :=
  if apostilliert then some false else none

/-- Mit Apostille ist keine weitere Beglaubigung nötig. -/
theorem mit_apostille_keine_beglaubigung : weitereBeglaubigungNoetig true = some false := rfl

/-- Ohne Apostille gibt das Gesetz kein Ergebnis (nicht „nötig“). -/
theorem ohne_apostille_kein_ergebnis : weitereBeglaubigungNoetig false = none := rfl

end AustrianLawLean.ApostilleG.Ausstellung
