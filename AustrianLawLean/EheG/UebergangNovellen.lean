import AustrianLawLean.EheG.Geltung

/-!
# Übergangsbestimmungen der Novellen zum EheG (BGBl 412/1975, 403/1977, 280/1978, 25/1995, 125/1999, 112/2003, 75/2009, 135/2009)

Das RIS führt zum EheG die Übergangsartikel der Novellen unter eigenen Dokumenten. Hier stehen die Regeln, die noch nicht in
anderen Modulen gerechnet sind. Schon dort gerechnet sind: Art XXIII § 3 Abs 5 BGBl 280/1978 (`Geltung.neuesRecht`, für die §§ 66
und 67 und die Aufteilung), Abs 4
(`Verschuldensausspruch.ausspruch61Abs3`, `UnterhaltAndereGruende`), Art VII Z 4 und Z 5 BGBl I 125/1999 (`Geltung.unterhalt1999`), Art 18 § 3 und § 4 BGBl I
75/2009 (`AussStrG.Uebergangsrecht`), Art 32 § 9 BGBl I 112/2003 (`Nichtigkeitsklage.nichtig45`), Art II BGBl 412/1975
(`Namensfolge`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): Art. 5 § 1 (`NOR40140930`),
Art. 7 (`NOR12160312`) aus BGBl 25/1995, Art. 7 (`NOR12160385`) aus BGBl I 125/1999, Art. 18 § 1 (`NOR40109555`), Art. 18 § 2
(`NOR12160195`), Art. 18 § 3 (`NOR40108874`), Art. 18 § 4 (`NOR40109556`), Art. 23 § 3 (`NOR12160196`), Art. 31 (`NOR40046954`),
Art. 32 § 9 (`NOR40047189`), Art. 79 (`NOR40112853`).

Zitate:
* **Art V § 1 BGBl 412/1975** (`NOR40140930`): „(1) Dieses Bundesgesetz tritt, soweit nicht der Abs. 2 etwas anderes bestimmt, mit dem 1. Jänner 1976 in Kraft. (2) Der Abs. 1 des § 93 des allgemeinen bürgerlichen Gesetzbuchs in der Fassung des Art. I und der Abs. 3 des § 93, soweit er sich auf den Abs. 1 bezieht, sowie der Art. II treten mit dem 1. Jänner 1977 in Kraft. (3) Bei den Ehen, die zwischen dem 1. Jänner und dem 31. Dezember 1976 geschlossen werden, erwirbt die Frau wie bisher den Familiennamen des Mannes.“
* **Art VII Z 1 bis 3 BGBl 25/1995** (`NOR12160312`): „Dieses Bundesgesetz tritt, sofern nichts anderes angeordnet ist, mit 1. Mai 1995 in Kraft.“ „Verordnungen zur Durchführung dieses Bundesgesetzes können vom Tag seiner Kundmachung an erlassen werden. Sie dürfen frühestens mit Inkrafttreten dieses Bundesgesetzes wirksam werden.“ „Der § 65 Ehegesetz und Tarifpost 12 lit. c Z 3 Gerichtsgebührengesetz sind in Verfahren weiter anzuwenden, die vor dem 7. November 1994 anhängig gemacht worden sind.“
* **Art VII Z 2, 3, 6 BGBl I 125/1999** (`NOR12160385`): „Der ungarische Gesetz-Artikel XXXI vom Jahre 1894 über das Eherecht wird aufgehoben.“ „Auf die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch nicht rechtskräftig abgeschlossenen Verfahren über Scheidungsklagen, die auf §§ 47 oder 48 Ehegesetz gestützt wurden, sind die bisher in Geltung gestandenen Bestimmungen anzuwenden.“ „§ 382e Abs. 1, 2 und 4 EO ist in einem zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes anhängigen Verfahren über einen Antrag auf Erlassung einer einstweiligen Verfügung zur Sicherung des dringenden Wohnbedürfnisses eines Ehegatten anzuwenden, wenn die Entscheidung erster Instanz zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch nicht ergangen ist. § 382e Abs. 3 EO ist auf vor dem Inkrafttreten dieses Bundesgesetzes eingeleitete Verfahren dieser Art nicht anzuwenden.“
* **Art 18 § 1 BGBl I 75/2009** (`NOR40109555`): „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **Art 18 § 3 und § 4 BGBl I 75/2009** (`NOR40108874`, `NOR40109556`, gerechnet in `AussStrG.Uebergangsrecht`): „§ 181 ABGB, § 95 AußStrG, die §§ 82, 87, 97 und 98 EheG sowie § 460 ZPO sind in der Fassung dieses Bundesgesetzes anzuwenden, wenn der verfahrenseinleitende Antrag oder die Klage nach dem 31. Dezember 2009 bei Gericht eingebracht wird.“ „Auf vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden.“
* **Art 32 § 9 BGBl I 112/2003** (`NOR40047189`, gerechnet in `Nichtigkeitsklage.nichtig45`): „§ 45 Ehegesetz ist in ab 1. Jänner 2005 bei Gericht anhängig gemachten Verfahren auch auf vor dem In-Kraft-Treten dieses Bundesgesetzes geschlossene Ehen anzuwenden.“
* Art XVIII § 1 Abs 1 BGBl 403/1977 (Kundmachung im Bundesgesetzblatt, PDF am 23. Dezember 2026 gelesen): Inkrafttreten am
  1. Jänner 1978; daher der Stichtag zu § 2.
* **Art XVIII § 2 BGBl 403/1977** (`NOR12160195`): „Ist ein Kind vor dem Inkrafttreten dieses Bundesgesetzes geboren und die Ehe, aus der es stammt, nach den §§ 23 und 29 des Ehegesetzes für nichtig erklärt oder die Unehelichkeit des Kindes festgestellt worden, so ist seine Unehelichkeit nach den bisherigen Gesetzen zu beurteilen.“
* **Art XXIII § 3 BGBl 280/1978** (`NOR12160196`): „(1) Die Bestimmungen dieses Bundesgesetzes über die Abgeltung der Mitwirkung eines Ehegatten im Erwerb des anderen gelten rückwirkend auch für die Mitwirkung eines Ehegatten, die vor dem Inkrafttreten dieses Bundesgesetzes geleistet worden ist; für den Beginn der Verjährung ist das Ende des Monats maßgebend, in dem die Leistung erbracht worden ist.“ „(3) Der § 55 Ehegesetz und der Abs. 2 des § 45a ZPO in der Fassung dieses Bundesgesetzes sind in einem bei Inkrafttreten dieser Bestimmungen anhängigen Verfahren nicht anzuwenden, es sei denn, die mündliche Verhandlung, auf die das Urteil ergeht, ist noch nicht geschlossen (§ 76 Abs. 1 der Durchführungsverordnung zum Ehegesetz). (4) Die §§ 61 und 69 Ehegesetz in der Fassung dieses Bundesgesetzes sind nicht anzuwenden, wenn das Urteil, mit dem die Ehe geschieden wird oder worden ist, auf der bisher geltenden Fassung des § 55 Ehegesetz beruht. (5) Die Bestimmungen dieses Bundesgesetzes über die Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse sowie die §§ 66 und 67 Ehegesetz in der Fassung dieses Bundesgesetzes sind nicht anzuwenden, wenn die Rechtskraft des auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe lautenden Urteils vor dem Inkrafttreten dieser Bestimmungen eingetreten ist oder, sofern das Verfahren über die Scheidung, Aufhebung oder Nichtigerklärung der Ehe im Zeitpunkt des Inkrafttretens noch anhängig ist, die mündliche Verhandlung, auf die das Urteil ergeht, schon geschlossen ist (§ 76 Abs. 1 der Durchführungsverordnung zum Ehegesetz). (6) Soweit die in den Abs. 2 bis 5 bezeichneten Bestimmungen dieses Bundesgesetzes nicht anzuwenden sind, ist das bisher geltende Recht maßgeblich.“
* **Art XXXI BGBl I 112/2003** (`NOR40046954`): „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden. Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“
* **Art 79 BGBl I 135/2009** (`NOR40112853`), Abs 2: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist. Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den Artikeln führt das RIS keine Rechtsprechung unter einer eigenen Norm. Am 23. Dezember 2026 wurde in Rechtssätzen und
Entscheidungstexten (Justiz) nach ‚Art XXIII § 3‘ (Abs 1, 3, 4, 5), ‚Art VII Z 3‘ und ‚Art VII Z 5‘ BGBl I 125/1999 gesucht; die
anderen Artikel wurden nicht abgefragt. VwGH und VfGH nicht abgefragt.
* OGH 6 Ob 533/85 (21. Februar 1985): Bei Scheidung vor dem 1. Juli 1978 bleibt es für den Streit um die frühere Ehewohnung nach
  Art XXIII § 3 Abs 5 und 6 beim früheren Recht (6. DVEheG). Einordnung: in `Geltung.neuesRecht` und `Aufteilung.aufteilbarNach81`.
* OGH 4 Ob 509/82 (16. März 1982, SZ 55/34): »Wie das Rekursgericht zutreffend erkannte, ist als "mündliche Verhandlung, auf die das Urteil ergeht", wegen des Fehlens eines Neuerungsverbotes im Eheverfahren nicht die letzte mündliche Streitverhandlung in erster Instanz, sondern die Berufungsverhandlung anzusehen« (zu Abs 5). Einordnung: Sinn von `schlussDerVerhandlung` in `Geltung.neuesRecht`; für die gleichen Worte in Abs 3 (`paragraf55Neu`) ist das eine Übertragung.
* OGH 8 Ob 572/83 (19. Jänner 1984, SZ 57/14): wendet Abs 5 auf eine vor dem 1. Juli 1978 eingebrachte, auf Aufteilungsgegenstände gerichtete Klage an (Scheidung im Oktober 1978: Überweisung ins Außerstreitverfahren). Einordnung: bestätigt, dass Abs 5 auf Rechtskraft und Verhandlungsschluss abstellt, nicht auf die Klage.
* OGH 9 Ob 43/02t (20. Februar 2002) und 9 Ob 207/00g (6. September 2000): Die Klage nach § 47 (Ehebruch) war am 1. Jänner 2000
  anhängig; die alten Bestimmungen gelten (Art VII Z 3 BGBl I 125/1999). Einordnung: `scheidung47Und48Alt`.
* 2 Ob 185/04a nennt die Artikel im Vorbringen oder in den Vorinstanzen; nicht eingeordnet.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Entscheidungen gefunden.

**Wortlautfragen:**
* Art 5 § 1 Abs 2: Art II (die sinngemäße Geltung für den Mann) tritt erst am 1. Jänner 1977 in Kraft. `Namensfolge` rechnet die
  geltende Lage und hat keinen Tag als Eingabe.

## Annahmen

* ‚Zeitpunkt des Inkrafttretens‘ ist der Beginn des Tages; eine Klage muss davor eingebracht sein. Eine Rechtskraft am
  1. Jänner 2000 liegt nicht vor dem Inkrafttreten: Das Verfahren war dann noch nicht abgeschlossen.
* Bei Art VII Z 6 heißt ‚anhängig‘ eingebracht vor dem 1. Jänner 2000.

## Nicht modelliert

Siehe die Stellen an den Definitionen. Der Wortlaut des § 65, der §§ 47 und 48 vor 2000, des § 382e EO und des § 55 vor 1978 ist
nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 5 § 1 BGBl 412/1975, Art 7 BGBl 25/1995 und 125/1999, Art 18 § 2 BGBl 403/1977, Art 23 § 3 Abs 3 BGBl 280/1978, OGH 6 Ob 533/85 | `ehegInkraft1975`, `ehegParagraf65Weiter`, `ehegScheidungsklagenAltesRecht`, `ehegWohnbeduerfnisUebergang`, `ehegUnehelichAltfall`, `ehegNeuer55`

namespace AustrianLawLean.EheG.UebergangNovellen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Teile der Novelle 1975 nach ihrem Inkrafttreten. -/
inductive Teil412 where
  /-- § 93 Abs 1 (und Abs 3, soweit er sich darauf bezieht) ABGB und Art II (Geltung der §§ 62 bis 65 und 105 für den Mann). -/
  | namensrechtUndMannesgeltung
  /-- Alles Übrige. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Art V § 1 Abs 1 und 2 BGBl 412/1975: Ist der Teil am Tag `tag` in Kraft?
    * @key 10001871/art5p1/abs1
    * @key 10001871/art5p1/abs2 -/
def inKraft412 (t : Teil412) (tag : Datum) : Bool :=
  match t with
  | .uebrige => Datum.le ⟨1976, 1, 1⟩ tag
  | .namensrechtUndMannesgeltung => Datum.le ⟨1977, 1, 1⟩ tag

/-- Art V § 1 Abs 3: Bei Eheschließung im Jahr 1976 erwirbt die Frau den Familiennamen des Mannes; über andere Ehen sagt der
    Absatz nichts.
    * @key 10001871/art5p1/abs3 -/
def frauErwirbtMannesnamen1976 (geschlossen : Datum) : Option Bool :=
  if Datum.le ⟨1976, 1, 1⟩ geschlossen && Datum.lt geschlossen ⟨1977, 1, 1⟩ then some true else none

/-- Art VII Z 3 BGBl 25/1995: § 65 (seither aufgehoben) und TP 12 lit c Z 3 GGG gelten weiter in Verfahren, die vor dem
    7. November 1994 anhängig gemacht wurden.
    * @key 10001871/art7@NOR12160312/z3
    * @nicht-modelliert 10001871/art7@NOR12160312/z1: Inkrafttreten am 1. Mai 1995; für das EheG entscheidet Z 3 (Anhängigkeit).
    * @nicht-modelliert 10001871/art7@NOR12160312/z2: Verordnungsermächtigung und frühester Wirkungstag, Verwaltung. -/
def paragraf65Weiter (anhaengigGemacht : Datum) : Bool := Datum.lt anhaengigGemacht ⟨1994, 11, 7⟩

/-- Art VII Z 3 BGBl I 125/1999: Gelten für die Scheidungsklage die früheren Bestimmungen? `gestuetzt`: die Klage ist auf § 47
    oder § 48 gestützt; `eingebracht`: Tag der Klage; `rechtskraft`: `none`, solange nicht rechtskräftig abgeschlossen. `none`:
    die Regel sagt nichts (andere Klage, am 1. Jänner 2000 nicht anhängig, auch weil schon vorher rechtskräftig abgeschlossen;
    Z 3 spricht nur von den noch nicht abgeschlossenen Verfahren).
    * @key 10001871/art7@NOR12160385/z3
    * @nicht-modelliert 10001871/art7@NOR12160385/z2: Aufhebung des ungarischen Gesetzartikels XXXI von 1894, keine Regel im EheG. -/
def scheidung47Und48Alt (gestuetzt : Bool) (eingebracht : Datum) (rechtskraft : Option Datum) : Option Bool :=
  if !gestuetzt || !Datum.lt eingebracht ⟨2000, 1, 1⟩ then none
  else match rechtskraft with
    | none => some true
    | some r => if Datum.lt r ⟨2000, 1, 1⟩ then none else some true

/-- Welche Absätze des § 382e EO. -/
inductive Absatz382e where
  /-- Abs 1, 2 und 4. -/
  | abs124
  /-- Abs 3. -/
  | abs3
  deriving DecidableEq, Repr

/-- Art VII Z 6 BGBl I 125/1999: Ist § 382e EO (einstweilige Verfügung zur Sicherung des dringenden Wohnbedürfnisses) auf ein am
    1. Jänner 2000 anhängiges Verfahren anzuwenden? `entscheidungErsterInstanz`: `none`, solange keine ergangen ist. Abs 3 ist
    auf solche Verfahren nie anzuwenden; Abs 1, 2 und 4 nur, wenn die Entscheidung erster Instanz noch nicht ergangen ist. `none`:
    das Verfahren war nicht anhängig, die Regel sagt nichts (für Abs 1, 2, 4).
    * @key 10001871/art7@NOR12160385/z6/satz1
    * @key 10001871/art7@NOR12160385/z6/satz2 -/
def anwendbar382e (a : Absatz382e) (eingebracht : Datum) (entscheidungErsterInstanz : Option Datum) : Option Bool :=
  if !Datum.lt eingebracht ⟨2000, 1, 1⟩ then none
  else match a with
    | .abs3 => some false
    | .abs124 => match entscheidungErsterInstanz with
      | none => some true
      | some d => some (!Datum.lt d ⟨2000, 1, 1⟩)

/-- Art XVIII § 2 BGBl 403/1977: Ist die Unehelichkeit nach den bisherigen Gesetzen zu beurteilen? Für vor dem Inkrafttreten
    am 1. Jänner 1978 (BGBl 403/1977, Art XVIII § 1 Abs 1) geborene Kinder, wenn die Ehe nach §§ 23 und 29 für nichtig erklärt oder die Unehelichkeit festgestellt worden ist. Sonst
    sagt die Stelle nichts.
    * @key 10001871/art18p2/t1
    * @nicht-modelliert 10001871/art18p1/t1: Sprachregel zu den Bezeichnungen, keine Rechtsfolge. -/
def unehelichNachBisherigemRecht (geboren : Datum) (nichtigNach23und29 unehelichFestgestellt : Bool) : Option Bool :=
  if Datum.lt geboren ⟨1978, 1, 1⟩ && (nichtigNach23und29 || unehelichFestgestellt) then some true else none

/-- Art XXIII § 3 Abs 3 BGBl 280/1978: Sind § 55 EheG und § 45a Abs 2 ZPO in der Fassung 1978 anzuwenden? `anhaengig`: das
    Verfahren war am 1. Juli 1978 anhängig; `schluss`: Schluss der Verhandlung, auf die das Urteil ergeht (`none`: noch offen).
    Für die gleichen Worte in Abs 5 hat OGH 4 Ob 509/82 entschieden, dass das die Berufungsverhandlung ist; hier gilt das nur
    als Übertragung. `none`: nicht anhängig, die Regel sagt nichts.
    * @key 10001871/art23p3/abs3
    * @nicht-modelliert 10001871/art23p3/abs1/satz1: Gerechnet in `ABGB.VerjaehrungKurzeFristen.verjaehrt1486a` (rückwirkende Abgeltung, Beginn der Verjährung am Monatsende).
    * @nicht-modelliert 10001871/art23p3/abs1/satz2: Vermerk, der Abs 2 sei Übergangsrecht zum ABGB.
    * @nicht-modelliert 10001871/art31/t1/satz1: Verordnungen und Verwaltungsmaßnahmen vor dem Inkrafttreten.
    * @nicht-modelliert 10001871/art31/t1/satz2: Frühester Wirkungstag der Verordnungen, Verwaltung.
    * @nicht-modelliert 10001871/art79/abs2/satz1: Intertemporale Regel für Strafbestimmungen; sie betrifft die Änderungen des StGB, nicht des EheG.
    * @nicht-modelliert 10001871/art79/abs2/satz2: Vorgehen nach Aufhebung eines Strafurteils (§§ 1, 61 StGB), Strafrecht. -/
def paragraf55Neu (anhaengig : Bool) (schluss : Option Datum) : Option Bool :=
  if !anhaengig then none
  else match schluss with
    | none => some true
    | some s => some (!Datum.lt s ⟨1978, 7, 1⟩)

/-! ## Sätze -/

/-- Art V § 1: 1976 gilt das Übrige, das Namensrecht und die Geltung für den Mann erst seit 1977; wer 1976 heiratet, erwirbt
    als Frau den Namen des Mannes. -/
theorem ehegInkraft1975 :
    inKraft412 .uebrige ⟨1975, 12, 31⟩ = false ∧ inKraft412 .uebrige ⟨1976, 1, 1⟩ = true ∧
    inKraft412 .namensrechtUndMannesgeltung ⟨1976, 12, 31⟩ = false ∧
    inKraft412 .namensrechtUndMannesgeltung ⟨1977, 1, 1⟩ = true ∧
    frauErwirbtMannesnamen1976 ⟨1975, 12, 31⟩ = none ∧ frauErwirbtMannesnamen1976 ⟨1976, 1, 1⟩ = some true ∧
    frauErwirbtMannesnamen1976 ⟨1976, 12, 31⟩ = some true ∧ frauErwirbtMannesnamen1976 ⟨1977, 1, 1⟩ = none := by decide

/-- § 65 gilt in am 6. November 1994 anhängigen Verfahren weiter, in ab dem 7. November anhängig gemachten nicht. -/
theorem ehegParagraf65Weiter : paragraf65Weiter ⟨1994, 11, 6⟩ = true ∧ paragraf65Weiter ⟨1994, 11, 7⟩ = false := by decide

/-- Art VII Z 3: Für auf §§ 47 oder 48 gestützte, am 1. Jänner 2000 noch nicht rechtskräftig abgeschlossene Verfahren gelten die
    früheren Bestimmungen; zu abgeschlossenen sagt die Stelle nichts. -/
theorem ehegScheidungsklagenAltesRecht :
    scheidung47Und48Alt true ⟨1999, 12, 31⟩ none = some true ∧
    scheidung47Und48Alt true ⟨1999, 5, 1⟩ (some ⟨1999, 12, 31⟩) = none ∧
    scheidung47Und48Alt true ⟨1999, 5, 1⟩ (some ⟨2000, 1, 1⟩) = some true ∧
    scheidung47Und48Alt true ⟨2000, 1, 1⟩ none = none ∧ scheidung47Und48Alt false ⟨1999, 5, 1⟩ none = none := by decide

/-- Art VII Z 6: Abs 3 nie in vor 2000 eingeleiteten Verfahren; Abs 1, 2 und 4, solange die erste Instanz noch nicht
    entschieden hat. -/
theorem ehegWohnbeduerfnisUebergang :
    anwendbar382e .abs124 ⟨1999, 12, 31⟩ none = some true ∧
    anwendbar382e .abs124 ⟨1999, 5, 1⟩ (some ⟨1999, 12, 31⟩) = some false ∧
    anwendbar382e .abs124 ⟨1999, 5, 1⟩ (some ⟨2000, 1, 1⟩) = some true ∧
    anwendbar382e .abs3 ⟨1999, 12, 31⟩ none = some false ∧ anwendbar382e .abs124 ⟨2000, 1, 1⟩ none = none ∧
    anwendbar382e .abs3 ⟨2000, 1, 1⟩ none = none := by decide

/-- Art XVIII § 2: Nur für vor 1978 geborene Kinder und nur bei Nichtigerklärung oder festgestellter Unehelichkeit. -/
theorem ehegUnehelichAltfall :
    unehelichNachBisherigemRecht ⟨1977, 12, 31⟩ true false = some true ∧
    unehelichNachBisherigemRecht ⟨1977, 12, 31⟩ false true = some true ∧
    unehelichNachBisherigemRecht ⟨1978, 1, 1⟩ true true = none ∧
    unehelichNachBisherigemRecht ⟨1977, 12, 31⟩ false false = none := by decide

/-- Art XXIII § 3 Abs 3 und Abs 5 (`Geltung.neuesRecht`) nehmen denselben Tag: Eine am 30. Juni 1978 geschlossene
    Verhandlung führt zum alten, eine am 1. Juli geschlossene zum neuen Recht. -/
theorem ehegNeuer55 (s : Datum) :
    paragraf55Neu true (some ⟨1978, 6, 30⟩) = some false ∧ paragraf55Neu true (some ⟨1978, 7, 1⟩) = some true ∧
    paragraf55Neu true none = some true ∧ paragraf55Neu false (some s) = none ∧
    paragraf55Neu true (some ⟨1978, 6, 30⟩) =
      some (Geltung.neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩)) := by
  refine ⟨by decide, by decide, by decide, rfl, by decide⟩

end AustrianLawLean.EheG.UebergangNovellen
