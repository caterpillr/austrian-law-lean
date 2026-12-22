import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WGG.AnerkennungVerfahren
import AustrianLawLean.VStG.Strafverfahren

/-!
# Bezeichnungsschutz, Mitteilungen, Strafbestimmungen und Aufhebung (§§ 37, 38, 40 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 37 (`NOR40216895`), § 38 (`NOR40023656`), § 40 (`NOR12154553`). Das RIS führt die Bestimmungen als Art. 1 § N.

Zitate:
* **§ 37 WGG:**
  * § 37 Abs 1 Satz 1: „Eine Bauvereinigung, die nicht auf Grund der Bestimmungen dieses Bundesgesetzes als gemeinnützig anerkannt ist, darf sich öffentlich oder im Geschäftsverkehr nicht als gemeinnützige Bauvereinigung bezeichnen.“
  * § 37 Abs 1 Satz 2: „Ihre Firma darf nicht die Bezeichnung … gemeinnützig … enthalten.“
  * § 37 Abs 2: „Die Gerichte haben den Landesregierungen und dem Revisionsverband die Eintragungen in das Firmenbuch mitzuteilen, die eine Änderung des Vorstandes (der Geschäftsführung), des Genossenschaftsvertrages, des Gesellschaftsvertrages oder der Satzung, die Auflösung oder die Löschung einer als gemeinnützig anerkannten Bauvereinigung betreffen.“
  * § 37 Abs 3: „Die Landesregierung hat den Gerichten, die das Firmenbuch führen, sowie der Finanzbehörde und dem Revisionsverband die auf Grund dieses Bundesgesetzes ergangenen Entscheidungen betreffend die Anerkennung, der Finanzbehörde und dem Revisionsverband überdies die Änderungen gemäß Abs. 2 mitzuteilen.“
* **§ 38 WGG:**
  * § 38 Abs 1: „Wer den im § 37 Abs. 1 ausgesprochenen Verboten zuwiderhandelt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7 260 € zu bestrafen.“
  * § 38 Abs 2 Satz 1: „Neben der Strafe kann angeordnet werden, daß das Straferkenntnis innerhalb bestimmter Frist auf Kosten des Verpflichteten zu veröffentlichen ist.“
  * § 38 Abs 2 Satz 2: „Die Veröffentlichung umfaßt den Spruch des Straferkenntnisses.“
  * § 38 Abs 2 Satz 3: „Wenn besondere Umstände dafür sprechen, kann auch die Veröffentlichung der Begründung des Straferkenntnisses, allenfalls auch des Tatbestandes angeordnet werden.“
  * § 38 Abs 2 Satz 4: „Die Art der Veröffentlichung ist in dem Straferkenntnis zu bestimmen.“
* **§ 40 WGG:**
  * § 40 Abs 1 Satz 1: „Mit dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes verlieren nachstehende Vorschriften, soweit sie heute noch in Kraft stehen, ihre Wirksamkeit:“
  * § 40 Abs 1 Z 1: „das Gesetz über die Gemeinnützigkeit im Wohnungswesen – Wohnungsgemeinnützigkeitsgesetz – (WGG) vom 29. Feber 1940, deutsches RGBl. I S. 438, mit Ausnahme des § 7 Abs. 2;“
  * § 40 Abs 1 Z 2: „die Verordnung zur Durchführung des Gesetzes über die Gemeinnützigkeit im Wohnungswesen vom 23. Juli 1940 (WGGDV), deutsches RGBl. I S. 1012, mit Ausnahme des § 11 Abs. 3 erster bis dritter Satz;“
  * § 40 Abs 1 Z 3: „die Verordnung zur Einführung von Vorschriften über die Gemeinnützigkeit im Wohnungswesen in der Ostmark und im Reichsgau Sudetenland vom 15. April 1940, deutsches RGBl. I S. 658, in der Fassung der Verordnung zur Änderung der Verordnung zur Einführung von Vorschriften über die Gemeinnützigkeit im Wohnungswesen in der Ostmark und im Reichsgau Sudetenland vom 22. Oktober 1941, deutsches RGBl. I S. 678;“
  * § 40 Abs 1 Z 4: „die Verordnung über die Gebührenbefreiung beim Kleinwohnungsbau vom 27. August 1936, deutsches RGBl. I S. 702, in der Fassung der Verordnung vom 18. März 1940, deutsches RGBl. I S. 543;“
  * § 40 Abs 1 Z 5: „§ 9 Abs. 1 des Bundesgesetzes vom 3. August 1934, BGBl. II Nr. 195, womit Vorschriften für Erwerbs- und Wirtschaftsgenossenschaften erlassen werden (Genossenschaftsnovelle 1934);“
  * § 40 Abs 1 Z 6: „§ 15 Abs. 2 des Bundesgesetzes vom 15. April 1921, BGBl. Nr. 252, betreffend die Ausgestaltung des Staatlichen Wohnungsfürsorgefonds zu einem Bundes-Wohn- und Siedlungsfonds, hinsichtlich der Ausnahme von den Kündigungsbeschränkungen nach den Bestimmungen der §§ 19 bis 23 des Mietengesetzes.“
  * § 40 Abs 2: „Wenn in Bundesgesetzen auf Vorschriften verwiesen wird, die gemäß Abs. 1 ihre Gültigkeit verlieren, so treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes; dies gilt nicht für den Bereich des Grunderwerbsteuergesetzes 1955, BGBl. Nr. 140.“
* **§ 39 WGG** (`NOR40268886`, Übergangsrecht; nicht als Paragraph des Moduls erfasst, nur die zitierten Stellen):
  * § 39 Abs 8 Satz 1: „Auf Verträge im Sinne des § 13 Abs. 1, welche Baulichkeiten betreffen, die vor dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes erstmalig bezogen wurden oder für die die baubehördliche Benützungsbewilligung vor diesem Zeitpunkt erteilt wurde, gelten die Bestimmungen dieses Bundesgesetzes, soweit in den folgenden Ziffern und Absätzen nicht anderes bestimmt wird; insoweit in den folgenden Ziffern und in den Abs. 9 bis 12 bestimmt wird, daß die Bestimmungen dieses Bundesgesetzes nicht gelten, sind § 7 Abs. 2 des Gesetzes über die Gemeinnützigkeit im Wohnungswesen und § 11 Abs. 3 erster bis dritter Satz der Verordnung zur Durchführung dieses Gesetzes weiter anzuwenden:“
  * § 39 Abs 10: „Erfolgte der Erwerb des Grundstückes vor dem 1. Juli 1979, ist § 13 Abs. 2 hinsichtlich der Bestimmung für die Berechnung der Grundkosten nicht anzuwenden; diesfalls gelten weiterhin § 7 Abs. 2 des Gesetzes über die Gemeinnützigkeit im Wohnungswesen und § 11 Abs. 2 erster bis dritter Satz der Verordnung zur Durchführung dieses Gesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Strafrahmen wird mit `VStG.Strafverfahren.imStrafrahmen` geprüft.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §37“, „WGG §38“, „WGG §40“ (je 0 Treffer). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt.
VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 37 Abs 1 richtet sich an eine „Bauvereinigung“, die nicht anerkannt ist; wer keine Bauvereinigung ist, ist in diesem Absatz nicht genannt.
* § 40 Abs 1 Z 2 und § 39 Abs 8 Satz 1 nennen § 11 Abs 3 erster bis dritter Satz WGGDV; § 39 Abs 10 nennt für vor dem 1. Juli 1979 erworbene
  Grundstücke § 11 Abs 2 erster bis dritter Satz. Das Modell liest beide Anordnungen nebeneinander: die Ausnahme des § 40 gilt stets, die
  Weitergeltung nach Abs 10 zusätzlich bei diesem Erwerbstag.
* § 38 Abs 1 nennt die Bezirksverwaltungsbehörde ohne ‚ausschließlich‘; zu anderen Behörden sagt das Modell nichts.
* § 38 Abs 2 Satz 3 ermöglicht bei besonderen Umständen auch Begründung und Tatbestand; ob das ohne solche Umstände unzulässig ist, sagt der Satz
  nicht ausdrücklich (das Modell gibt dann ‚nicht geregelt‘).

## Befunde

* **Bauvereinigung (`ohneBauvereinigung37_nie_verboten`):** ohne die Eigenschaft als Bauvereinigung greift keines der Verbote.
* **Grundstückserwerb (`erwerb1979_grenzen`):** bei Erwerb vor dem 1. Juli 1979 gilt § 11 Abs 2 erster bis dritter Satz WGGDV weiter; ist der
  Erwerbstag nicht bekannt, ist das offen.
* **Strafrahmen (`strafe38_grenzen`):** höchstens 7 260 Euro, eine höhere Strafe ist ausgeschlossen.
* **Mitteilungen (`mitteilungen37_weiterleitung`):** Eintragungen, die die Gerichte mitteilen, teilt die Landesregierung der Finanzbehörde und dem
  Revisionsverband mit.

**Annahmen:** Geldbeträge in Cent. Die Strafbemessung, die Mindeststrafe und die Verjährung richten sich nach dem VStG und sind hier nicht
gerechnet. Die Veröffentlichungsfrist des Straferkenntnisses ist im Erkenntnis bestimmt (Eingabe) und läuft nach § 33 Abs 2 AVG mit dessen
Verschiebung (Annahme).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 128 Mutanten, 123 gültig, 122 getötet, 1 überlebt, 5 ungültig. Der Überlebende setzt die Untergrenze des Strafrahmens in `strafeZulaessig38` von 0 auf 1 Cent; er unterscheidet sich nur für eine Strafe von null, die keine Strafe ist.

## Nicht modelliert

* § 39 Abs 8 und 10 im Übrigen (Anwendung des § 13 Abs 2 auf die Grundkosten und die Ziffern des Abs 8).
* § 39 Abs 2 Satz 2 und Abs 6a (`EntziehungAnerkennung`).
* Die Bestimmung, welche Vorschriften dieses Gesetzes den aufgehobenen „entsprechen“ (§ 40 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 38, 39 Abs 10, 40 WGG | `bezeichnung37_faelle`, `mitteilungen37_weiterleitung`, `strafe38_grenzen`, `veroeffentlichung38_faelle`, `aufgehoben40_ausnahmen`, `verweis40_faelle`, `ohneBauvereinigung37_nie_verboten`, `erwerb1979_grenzen`

namespace AustrianLawLean.WGG.BezeichnungAufhebung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.WGG.AnerkennungVerfahren (fristgerecht33)
open AustrianLawLean.VStG.Strafverfahren (imStrafrahmen)

/-! ## § 37 Abs 1: Bezeichnungsverbot -/

/-- Folge eines Verbots. -/
inductive Verbot37 where
  | verboten
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 37 Abs 1 Satz 1: Eine nicht anerkannte Bauvereinigung darf sich öffentlich oder im Geschäftsverkehr nicht als gemeinnützige Bauvereinigung
    bezeichnen.

    @key p37/abs1/satz1 -/
def bezeichnungVerboten37 (istBauvereinigung anerkannt oeffentlich imGeschaeftsverkehr nenntSichGemeinnuetzig : Bool) : Verbot37 :=
  if istBauvereinigung && !anerkannt && (oeffentlich || imGeschaeftsverkehr) && nenntSichGemeinnuetzig then .verboten else .nichtGeregelt

/-- § 37 Abs 1 Satz 2: Die Firma der nicht anerkannten Bauvereinigung darf die Bezeichnung nicht enthalten.

    @key p37/abs1/satz2 -/
def firmaVerboten37 (istBauvereinigung anerkannt firmaEnthaeltGemeinnuetzig : Bool) : Verbot37 :=
  if istBauvereinigung && !anerkannt && firmaEnthaeltGemeinnuetzig then .verboten else .nichtGeregelt

/-! ## § 37 Abs 2 und 3: Mitteilungen -/

/-- Firmenbucheintragungen, die § 37 Abs 2 nennt, und andere. -/
inductive Eintragung37 where
  | aenderungVorstandOderGeschaeftsfuehrung
  | aenderungGenossenschaftsvertrag
  | aenderungGesellschaftsvertrag
  | aenderungSatzung
  | aufloesung
  | loeschung
  | sonstige
  deriving DecidableEq, Repr

/-- Empfänger von Mitteilungen. -/
inductive Empfaenger37 where
  | landesregierung
  | revisionsverband
  | firmenbuchgericht
  | finanzbehoerde
  deriving DecidableEq, Repr

/-- § 37 Abs 2: An wen die Gerichte die Eintragung mitteilen (nur für anerkannte Bauvereinigungen; leer: der Absatz verlangt nichts).

    @key p37/abs2 -/
def gerichtsmitteilung37 (anerkannt : Bool) (e : Eintragung37) : List Empfaenger37 :=
  if anerkannt && e != .sonstige then [.landesregierung, .revisionsverband] else []

/-- Was die Landesregierung mitzuteilen hat. -/
inductive Gegenstand37 where
  | entscheidungUeberAnerkennung
  | aenderungNachAbs2 (e : Eintragung37)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 37 Abs 3: An wen die Landesregierung mitteilt: Entscheidungen über die Anerkennung an Firmenbuchgerichte, Finanzbehörde und Revisionsverband;
    die Änderungen nach Abs 2 an Finanzbehörde und Revisionsverband.

    @key p37/abs3 -/
def behoerdenmitteilung37 : Gegenstand37 → List Empfaenger37
  | .entscheidungUeberAnerkennung => [.firmenbuchgericht, .finanzbehoerde, .revisionsverband]
  | .aenderungNachAbs2 e => if e = .sonstige then [] else [.finanzbehoerde, .revisionsverband]
  | .sonstiges => []

/-! ## § 38: Strafbestimmungen -/

/-- § 38 Abs 1: Wer einem der beiden Verbote des § 37 Abs 1 zuwiderhandelt, begeht eine Verwaltungsübertretung. -/
def zuwiderhandlung38 (bezeichnung firma : Verbot37) : Bool := bezeichnung == .verboten || firma == .verboten

/-- Wer straft. -/
inductive Behoerde38 where
  | bezirksverwaltungsbehoerde
  | andere
  deriving DecidableEq, Repr

/-- Der Höchstbetrag des § 38 Abs 1 in Cent (7 260 Euro). -/
def hoechststrafeCent38 : Nat := 726000

/-- § 38 Abs 1: Ist eine Strafe in dieser Höhe nach dem Satz zulässig? Über dem Höchstbetrag und ohne Zuwiderhandlung nein; bei Zuwiderhandlung durch
    die Bezirksverwaltungsbehörde ja; durch eine andere offen.

    @key p38/abs1 -/
def strafeZulaessig38 (zuwider : Bool) (b : Behoerde38) (strafeCent : Nat) : Wertung :=
  if !zuwider || !imStrafrahmen 0 hoechststrafeCent38 strafeCent then .nein
  else match b with
    | .bezirksverwaltungsbehoerde => .ja
    | .andere => .offen

/-- Teile eines Straferkenntnisses, deren Veröffentlichung § 38 Abs 2 nennt. -/
inductive Teil38 where
  | spruch
  | begruendung
  | tatbestand
  deriving DecidableEq, Repr

/-- Die Befugnis, einen Teil zu veröffentlichen. -/
inductive Umfang38 where
  | darf
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Satz 2 und 3: Die angeordnete Veröffentlichung umfasst den Spruch; bei besonderen Umständen kann auch Begründung, allenfalls auch der
    Tatbestand angeordnet werden.

    @key p38/abs2/satz2 p38/abs2/satz3 -/
def veroeffentlichungsUmfang38 (angeordnet : Bool) (besondereUmstaende : Wertung) (t : Teil38) : Umfang38 :=
  if !angeordnet then .nichtGeregelt
  else match t with
    | .spruch => .darf
    | _ =>
      match besondereUmstaende with
      | .ja => .darf
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- Was die Anordnung der Veröffentlichung enthält (§ 38 Abs 2 Satz 1 und 4). -/
structure Anordnung38 where
  nebenDerStrafe : Bool
  fristende : Option Datum
  aufKostenDesVerpflichteten : Bool
  artBestimmt : Bool

/-- Was an einer Anordnung fehlt. -/
inductive Mangel38 where
  | nichtNebenEinerStrafe
  | keineFrist
  | kostenNichtBeimVerpflichteten
  | artNichtBestimmt
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Satz 1 und 4: „kann angeordnet werden“ (Ermessen): neben der Strafe, mit bestimmter Frist, auf Kosten des Verpflichteten, die Art im
    Straferkenntnis bestimmt.

    @key p38/abs2/satz1 p38/abs2/satz4 -/
def maengelDerAnordnung38 (a : Anordnung38) : List Mangel38 :=
  (if a.nebenDerStrafe then [] else [.nichtNebenEinerStrafe]) ++ (if a.fristende.isSome then [] else [.keineFrist]) ++
  (if a.aufKostenDesVerpflichteten then [] else [.kostenNichtBeimVerpflichteten]) ++
  (if a.artBestimmt then [] else [.artNichtBestimmt])

/-- § 38 Abs 2 Satz 1: Ist die angeordnete Veröffentlichung binnen der bestimmten Frist erfolgt (`AnerkennungVerfahren.fristgerecht33`)? Ohne
    bestimmte Frist offen. (Rahmen der Verschiebung: § 33 Abs 2 AVG, Annahme.) -/
def veroeffentlichtRechtzeitig38 (k : Fristkalender) (a : Anordnung38) (veroeffentlicht : Option Datum) (stichtag : Datum) : Wertung :=
  match a.fristende with
  | none => .offen
  | some ende => fristgerecht33 k ende veroeffentlicht stichtag

/-! ## § 40: Aufhebung und Verweise -/

/-- Die in § 40 Abs 1 genannten Vorschriften und andere. -/
inductive Vorschrift40 where
  /-- Z 1: WGG vom 29. Feber 1940, nach Paragraph und Absatz. -/
  | wgg1940 (paragraf absatz : Nat)
  /-- Z 2: die Durchführungsverordnung (WGGDV), nach Paragraph, Absatz und Satz. -/
  | wggdv1940 (paragraf absatz satz : Nat)
  /-- Z 3: die Einführungsverordnung in der Ostmark. -/
  | einfuehrungsverordnung1940
  /-- Z 4: die Gebührenbefreiung beim Kleinwohnungsbau. -/
  | gebuehrenbefreiung1936
  /-- Z 5: § 9 Abs 1 der Genossenschaftsnovelle 1934. -/
  | genossenschaftsnovelle1934Para9Abs1
  /-- Z 6: § 15 Abs 2 des Gesetzes BGBl. Nr. 252/1921, soweit er die Ausnahme von den Kündigungsbeschränkungen betrifft. -/
  | fondsgesetz1921Para15Abs2 (betrifftKuendigungsausnahme : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Verliert die Vorschrift durch den Absatz ihre Wirksamkeit („soweit sie heute noch in Kraft stehen“)? Die Ausnahmen (§ 7 Abs 2 WGG 1940,
    § 11 Abs 3 erster bis dritter Satz WGGDV) verlieren sie nicht; Ungenanntes und bereits außer Kraft Getretenes bleibt offen. Bei § 11 Abs 2
    erster bis dritter Satz WGGDV kommt es nach § 39 Abs 10 auf den Tag des Grundstückserwerbs an: vor dem 1. Juli 1979 gilt die Vorschrift
    für dieses Grundstück weiter, ohne bekannten Tag ist es offen.

    @key p40/abs1/satz1 p40/abs1/z1 p40/abs1/z2 p40/abs1/z3 p40/abs1/z4 p40/abs1/z5 p40/abs1/z6 -/
def ausserKraft40 (v : Vorschrift40) (nochInKraft : Bool) (grundstueckserwerb : Option Datum) : Wertung :=
  if !nochInKraft then .offen
  else match v with
    | .wgg1940 p a => Wertung.ofBool (!(p == 7 && a == 2))
    | .wggdv1940 p a s =>
      if p == 11 && a == 2 && decide (1 ≤ s) && decide (s ≤ 3) then
        match grundstueckserwerb with
        | none => .offen
        | some tag => Wertung.ofBool (!(Datum.lt tag ⟨1979, 7, 1⟩))
      else Wertung.ofBool (!(p == 11 && a == 3 && decide (1 ≤ s) && decide (s ≤ 3)))
    | .einfuehrungsverordnung1940 | .gebuehrenbefreiung1936 | .genossenschaftsnovelle1934Para9Abs1 => .ja
    | .fondsgesetz1921Para15Abs2 b => if b then .ja else .offen
    | .andere => .offen

/-- Wer auf eine aufgehobene Vorschrift verweist. -/
inductive Verweisquelle40 where
  | bundesgesetz
  | grunderwerbsteuergesetz1955
  | andereRechtsquelle
  deriving DecidableEq, Repr

/-- § 40 Abs 2: Verweist ein Bundesgesetz auf eine nach Abs 1 unwirksame Vorschrift, tritt die entsprechende Bestimmung dieses Gesetzes an ihre
    Stelle; nicht im Bereich des Grunderwerbsteuergesetzes 1955.

    @key p40/abs2 -/
def verweisErsetzt40 (q : Verweisquelle40) (v : Vorschrift40) (nochInKraft : Bool) (grundstueckserwerb : Option Datum) : Wertung :=
  match q with
  | .grunderwerbsteuergesetz1955 => .nein
  | .bundesgesetz => if ausserKraft40 v nochInKraft grundstueckserwerb = .ja then .ja else .offen
  | .andereRechtsquelle => .offen

/-! ## Sätze -/

/-- Verbot nur für die nicht anerkannte Bauvereinigung, öffentlich oder im Geschäftsverkehr. -/
theorem bezeichnung37_faelle :
    bezeichnungVerboten37 true false true false true = .verboten ∧ bezeichnungVerboten37 true false false true true = .verboten ∧
    bezeichnungVerboten37 true false false false true = .nichtGeregelt ∧ bezeichnungVerboten37 true true true true true = .nichtGeregelt ∧
    bezeichnungVerboten37 true false true true false = .nichtGeregelt ∧ firmaVerboten37 true false true = .verboten ∧
    firmaVerboten37 true true true = .nichtGeregelt ∧ firmaVerboten37 true false false = .nichtGeregelt := by decide

/-- Wer keine Bauvereinigung ist, dem verbietet § 37 Abs 1 nichts, und § 38 Abs 1 erfasst ihn nicht. -/
theorem ohneBauvereinigung37_nie_verboten (a o g n f : Bool) :
    bezeichnungVerboten37 false a o g n = .nichtGeregelt ∧ firmaVerboten37 false a f = .nichtGeregelt ∧
    zuwiderhandlung38 (bezeichnungVerboten37 false a o g n) (firmaVerboten37 false a f) = false := by
  simp [bezeichnungVerboten37, firmaVerboten37, zuwiderhandlung38]

/-- Gerichte: an Landesregierung und Revisionsverband; Landesregierung: an Finanzbehörde und Revisionsverband, bei Entscheidungen auch an die
    Firmenbuchgerichte. -/
theorem mitteilungen37_faelle :
    gerichtsmitteilung37 true .aenderungSatzung = [.landesregierung, .revisionsverband] ∧ gerichtsmitteilung37 false .aufloesung = [] ∧
    gerichtsmitteilung37 true .sonstige = [] ∧
    behoerdenmitteilung37 .entscheidungUeberAnerkennung = [.firmenbuchgericht, .finanzbehoerde, .revisionsverband] ∧
    behoerdenmitteilung37 .sonstiges = [] := by decide

/-- Was die Gerichte mitteilen, leitet die Landesregierung an Finanzbehörde und Revisionsverband weiter. -/
theorem mitteilungen37_weiterleitung (e : Eintragung37) (h : gerichtsmitteilung37 true e ≠ []) :
    behoerdenmitteilung37 (.aenderungNachAbs2 e) = [.finanzbehoerde, .revisionsverband] := by
  cases e <;> simp_all [gerichtsmitteilung37, behoerdenmitteilung37]

/-- Strafe: Höchstbetrag beidseitig, nur bei Zuwiderhandlung, Zuständigkeit. -/
theorem strafe38_grenzen :
    strafeZulaessig38 true .bezirksverwaltungsbehoerde 726000 = .ja ∧ strafeZulaessig38 true .bezirksverwaltungsbehoerde 726001 = .nein ∧
    strafeZulaessig38 false .bezirksverwaltungsbehoerde 100 = .nein ∧ strafeZulaessig38 true .andere 100 = .offen ∧
    zuwiderhandlung38 .verboten .nichtGeregelt = true ∧ zuwiderhandlung38 .nichtGeregelt .verboten = true ∧
    zuwiderhandlung38 .nichtGeregelt .nichtGeregelt = false := by decide

/-- Anordnung: jede Angabe einzeln; Umfang; Frist mit Verschiebung am Karsamstag 2026. -/
theorem veroeffentlichung38_faelle :
    maengelDerAnordnung38 ⟨true, some ⟨2026, 4, 4⟩, true, true⟩ = [] ∧ maengelDerAnordnung38 ⟨false, some ⟨2026, 4, 4⟩, true, true⟩ = [.nichtNebenEinerStrafe] ∧
    maengelDerAnordnung38 ⟨true, none, true, true⟩ = [.keineFrist] ∧
    maengelDerAnordnung38 ⟨true, some ⟨2026, 4, 4⟩, false, true⟩ = [.kostenNichtBeimVerpflichteten] ∧
    maengelDerAnordnung38 ⟨true, some ⟨2026, 4, 4⟩, true, false⟩ = [.artNichtBestimmt] ∧
    veroeffentlichungsUmfang38 true .nein .spruch = .darf ∧ veroeffentlichungsUmfang38 true .ja .begruendung = .darf ∧
    veroeffentlichungsUmfang38 true .ja .tatbestand = .darf ∧ veroeffentlichungsUmfang38 true .nein .begruendung = .nichtGeregelt ∧
    veroeffentlichungsUmfang38 true .offen .tatbestand = .offen ∧ veroeffentlichungsUmfang38 false .ja .spruch = .nichtGeregelt := by decide

/-- Frist der Veröffentlichung: Ende am Karsamstag wird auf den 7. April verschoben. -/
theorem frist38_grenzen :
    veroeffentlichtRechtzeitig38 (argKalender .offen) ⟨true, some ⟨2026, 4, 4⟩, true, true⟩ (some ⟨2026, 4, 7⟩) ⟨2026, 5, 1⟩ = .ja ∧
    veroeffentlichtRechtzeitig38 (argKalender .offen) ⟨true, some ⟨2026, 4, 4⟩, true, true⟩ (some ⟨2026, 4, 8⟩) ⟨2026, 5, 1⟩ = .nein ∧
    veroeffentlichtRechtzeitig38 (argKalender .offen) ⟨true, some ⟨2026, 4, 4⟩, true, true⟩ none ⟨2026, 4, 7⟩ = .offen ∧
    veroeffentlichtRechtzeitig38 (argKalender .offen) ⟨true, none, true, true⟩ (some ⟨2026, 4, 8⟩) ⟨2026, 5, 1⟩ = .offen := by decide +kernel

/-- Aufhebung mit den beiden Ausnahmen, beidseitig. -/
theorem aufgehoben40_ausnahmen :
    ausserKraft40 (.wgg1940 7 2) true none = .nein ∧ ausserKraft40 (.wgg1940 7 1) true none = .ja ∧ ausserKraft40 (.wgg1940 6 2) true none = .ja ∧
    ausserKraft40 (.wggdv1940 11 3 1) true none = .nein ∧ ausserKraft40 (.wggdv1940 11 3 3) true none = .nein ∧
    ausserKraft40 (.wggdv1940 11 3 4) true none = .ja ∧ ausserKraft40 (.wggdv1940 11 3 0) true none = .ja ∧
    ausserKraft40 (.wggdv1940 11 2 1) true (some ⟨1979, 7, 1⟩) = .ja ∧ ausserKraft40 (.wggdv1940 10 3 1) true none = .ja ∧
    ausserKraft40 .einfuehrungsverordnung1940 true none = .ja ∧ ausserKraft40 .gebuehrenbefreiung1936 true none = .ja ∧
    ausserKraft40 .genossenschaftsnovelle1934Para9Abs1 true none = .ja ∧ ausserKraft40 (.fondsgesetz1921Para15Abs2 true) true none = .ja ∧
    ausserKraft40 (.fondsgesetz1921Para15Abs2 false) true none = .offen ∧ ausserKraft40 .andere true none = .offen ∧
    ausserKraft40 (.wgg1940 1 1) false none = .offen := by decide

/-- Verweise: ersetzt nur in Bundesgesetzen, nie im Grunderwerbsteuergesetz 1955. -/
theorem verweis40_faelle :
    verweisErsetzt40 .bundesgesetz (.wgg1940 6 2) true none = .ja ∧ verweisErsetzt40 .bundesgesetz (.wgg1940 7 2) true none = .offen ∧
    verweisErsetzt40 .grunderwerbsteuergesetz1955 (.wgg1940 6 2) true none = .nein ∧
    verweisErsetzt40 .andereRechtsquelle (.wgg1940 6 2) true none = .offen := by decide

/-- § 39 Abs 10: Grundstückserwerb vor dem 1. Juli 1979, Grenztage, Sätze 1 bis 3 des § 11 Abs 2 WGGDV; § 7 Abs 2 WGG 1940 gilt unabhängig davon. -/
theorem erwerb1979_grenzen :
    ausserKraft40 (.wggdv1940 11 2 1) true (some ⟨1979, 6, 30⟩) = .nein ∧ ausserKraft40 (.wggdv1940 11 2 3) true (some ⟨1960, 1, 1⟩) = .nein ∧
    ausserKraft40 (.wggdv1940 11 2 3) true (some ⟨1979, 7, 1⟩) = .ja ∧ ausserKraft40 (.wggdv1940 11 2 1) true none = .offen ∧
    ausserKraft40 (.wggdv1940 11 2 0) true (some ⟨1979, 6, 30⟩) = .ja ∧ ausserKraft40 (.wggdv1940 11 2 4) true (some ⟨1979, 6, 30⟩) = .ja ∧
    ausserKraft40 (.wggdv1940 10 2 1) true (some ⟨1979, 6, 30⟩) = .ja ∧ ausserKraft40 (.wggdv1940 11 3 1) true (some ⟨1979, 7, 1⟩) = .nein ∧
    ausserKraft40 (.wgg1940 7 2) true none = .nein ∧ ausserKraft40 (.wggdv1940 11 2 1) false (some ⟨1960, 1, 1⟩) = .offen ∧
    verweisErsetzt40 .bundesgesetz (.wggdv1940 11 2 1) true (some ⟨1979, 6, 30⟩) = .offen ∧
    verweisErsetzt40 .bundesgesetz (.wggdv1940 11 2 1) true (some ⟨1979, 7, 1⟩) = .ja ∧
    verweisErsetzt40 .bundesgesetz (.wggdv1940 11 2 1) true none = .offen := by decide

end AustrianLawLean.WGG.BezeichnungAufhebung
