import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Mit einer Waffe zur Polizei oder zum Bundesamt für Asyl? (§ 15a SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 15a (`NOR40185375`) in Kraft ab 1. August 2016.

* **Verbot:** In Gebäude des Innenministeriums und seiner Dienststellen darf niemand eine Waffe mitnehmen. Wer eine dabeihat, muss sie abgeben.
* **Kontrolle:** Auf Aufforderung muss man sich kontrollieren lassen, auch Tasche und Kleidung.
* **Weigerung:** Durchsucht wird dann nicht mit Gewalt, aber man muss das Gebäude verlassen. Das darf die Polizei nach einer Androhung auch erzwingen.
* **Pflichttermin:** Wer deshalb einen Pflichttermin versäumt, etwa eine Ladung, gilt grundsätzlich als unentschuldigt.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach § 15a SPG.

* **VwGH Ro 2018/01/0012** (`ECLI:AT:VWGH:2019:RO2018010012.J08`): Wer die Kontrolle ablehnt, bei dem ist »eine Durchsuchung von mitgeführten Behältnissen oder der Kleidung durch Ausübung von Zwangsgewalt nicht zulässig«. Die Folge ist die Wegweisung.
* **VwGH Ro 2018/01/0012** (`ECLI:AT:VWGH:2019:RO2018010012.J07`): Eine Ausnahme »für Angehörige rechtsvertretender Berufe« lässt sich aus § 29 SPG nicht ableiten.
* **VwGH Ro 2018/01/0012** (`ECLI:AT:VWGH:2019:RO2018010012.J01`): Zu den Dienststellen »gehört auch das BFA«.

## Befunde

* **Anwälte werden kontrolliert** (`spg_kontrolle_verweigert`): Im Gericht sind sie in der Regel von der Kontrolle befreit (§ 4 Abs 1 GOG, `NOR40214131`), beim Bundesamt für Fremdenwesen und Asyl nicht.
* **Nicht nur Schusswaffen** (`spg_waffe_im_amt`): Als Waffe gilt nach § 1 Abs 1 GOG (`NOR12016068`) „jeder besonders gefährliche, zur Bedrohung von Leib oder Leben geeignete Gegenstand“, also auch etwa ein großes Messer.
* **Erst androhen** (`spg_kontrolle_verweigert`): Ohne Androhung darf die Wegweisung nicht mit Gewalt durchgesetzt werden, die Durchsuchung überhaupt nicht.

## Auslegung

* **Grundsätzlich säumig:** Abs 4 lässt mit dem Wort „grundsätzlich“ Ausnahmen offen. Das Modell antwortet `ja`, wenn keine besonderen Umstände bekannt sind, sonst `offen`.
* **Ausweisen genügt nicht:** Wer eine Dienstwaffe tragen darf, ist nur für diese Waffe vom Verbot befreit, nicht für eine private.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p15a/abs2/satz2: Die Kontrolle darf technische Geräte benützen, etwa einen Metalldetektor.
* Die Ausfolgung der abgegebenen Waffe (§ 6 GOG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15a SPG, VwGH Ro 2018/01/0012 | `spg_waffe_im_amt`, `spg_kontrolle_verweigert`, `spg_termin_versaeumt`

namespace AustrianLawLean.SPG.Amtsgebaeude

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Wer das Gebäude betreten will. -/
inductive Person where
  | besucher
  /-- Auch wer beruflich andere vertritt, etwa ein Rechtsanwalt. -/
  | rechtsvertreter
  /-- Im öffentlichen Dienst mit Dienstwaffe. `istDienstwaffe`: Es geht um die von der österreichischen Dienststelle zugeteilte Waffe. -/
  | dienstwaffentraeger (istDienstwaffe : Bool)
  deriving DecidableEq, Repr

/-- § 15a Abs 1: Darf diese Person die Waffe mit hineinnehmen? `sicherheitVerlangtVerbot`: Bestimmte Umstände machen das Verbot auch für Dienstwaffen erforderlich.
    * @key p15a/abs1/satz1
    * @key p15a/abs1/satz3 -/
def darfWaffeMitnehmen (p : Person) (sicherheitVerlangtVerbot : Wertung) : Wertung := match p with
  | .dienstwaffentraeger true => nicht sicherheitVerlangtVerbot
  | _ => nein

/-- § 15a Abs 1 Satz 2: Muss sie die Waffe beim Betreten abgeben? Dabei muss sie nachweislich erfahren, wie sie die Waffe zurückbekommt.
    * @key p15a/abs1/satz2 -/
def mussAbgeben (p : Person) (sicherheitVerlangtVerbot : Wertung) : Wertung := nicht (darfWaffeMitnehmen p sicherheitVerlangtVerbot)

/-- Was die Bediensteten mit der Person machen wollen. -/
inductive Massnahme where
  /-- Tasche und Kleidung unter möglichster Schonung durchsuchen, Kleidung nach Möglichkeit durch jemanden desselben Geschlechts. -/
  | durchsuchen
  | wegweisen
  /-- Die Wegweisung mit Gewalt durchsetzen. -/
  | wegweisungErzwingen
  deriving DecidableEq, Repr

/-- Die Lage bei der Kontrolle. Wer die Person ist, spielt keine Rolle; auch Anwälte müssen sich kontrollieren lassen (VwGH Ro 2018/01/0012). -/
structure Lage where
  /-- Sie wurde aufgefordert, sich kontrollieren zu lassen oder die Waffe abzugeben. -/
  aufgefordert : Bool
  /-- Die Person lehnt die Kontrolle oder die Abgabe der Waffe zu Unrecht ab. -/
  verweigert : Bool
  /-- Sie befolgt die Wegweisung nicht. -/
  bleibt : Bool
  zwangAngedroht : Bool
  /-- Die Gewalt ist angemessen und möglichst schonend. -/
  angemessen : Wertung
  deriving DecidableEq, Repr

/-- § 15a Abs 2 Satz 1 und 3, Abs 3: Ist die Maßnahme erlaubt?
    * @key p15a/abs2/satz1
    * @key p15a/abs2/satz3
    * @key p15a/abs3/satz1
    * @key p15a/abs3/satz2 -/
def Lage.erlaubt (l : Lage) : Massnahme → Wertung
  | .durchsuchen => ofBool (l.aufgefordert && !l.verweigert)
  | .wegweisen => ofBool (l.aufgefordert && l.verweigert)
  | .wegweisungErzwingen => und (ofBool (l.aufgefordert && l.verweigert && l.bleibt && l.zwangAngedroht)) l.angemessen

/-- § 15a Abs 4: Gilt die Person als unentschuldigt säumig, wenn sie wegen der Wegweisung einer öffentlich-rechtlichen Pflicht nicht nachkommt, etwa einer Ladung? `besondereUmstaende`: Etwas spricht für eine Ausnahme.
    * @key p15a/abs4 -/
def unentschuldigtSaeumig (weggewiesenNachWeigerung pflichtVersaeumt : Bool) (besondereUmstaende : Bool) : Wertung :=
  und (ofBool (weggewiesenNachWeigerung && pflichtVersaeumt)) (if besondereUmstaende then offen else ja)

/-- Befund: Nur die zugeteilte Dienstwaffe darf hinein, und auch sie nicht, wenn die Sicherheit es verlangt. Besucher und Anwälte müssen ihre Waffe abgeben. -/
theorem spg_waffe_im_amt :
    darfWaffeMitnehmen .besucher nein = nein ∧ mussAbgeben .besucher nein = ja ∧ darfWaffeMitnehmen .rechtsvertreter nein = nein ∧
    mussAbgeben .rechtsvertreter nein = ja ∧ darfWaffeMitnehmen (.dienstwaffentraeger true) nein = ja ∧
    darfWaffeMitnehmen (.dienstwaffentraeger false) nein = nein ∧ darfWaffeMitnehmen (.dienstwaffentraeger true) ja = nein ∧ mussAbgeben (.dienstwaffentraeger true) ja = ja := by
  decide

/-- Befund: Wer sich weigert, wird weggewiesen, aber nicht durchsucht. Gewalt gegen den, der bleibt, nur nach Androhung und angemessen. -/
theorem spg_kontrolle_verweigert :
    let l : Lage := ⟨true, true, true, true, ja⟩
    l.erlaubt .durchsuchen = nein ∧ l.erlaubt .wegweisen = ja ∧ l.erlaubt .wegweisungErzwingen = ja ∧ { l with zwangAngedroht := false }.erlaubt .wegweisungErzwingen = nein ∧
    { l with bleibt := false }.erlaubt .wegweisungErzwingen = nein ∧ { l with angemessen := nein }.erlaubt .wegweisungErzwingen = nein ∧
    { l with verweigert := false }.erlaubt .durchsuchen = ja ∧ { l with verweigert := false }.erlaubt .wegweisen = nein ∧
    { l with verweigert := false }.erlaubt .wegweisungErzwingen = nein ∧ { l with aufgefordert := false }.erlaubt .wegweisen = nein ∧
    { l with aufgefordert := false }.erlaubt .wegweisungErzwingen = nein ∧ { l with aufgefordert := false, verweigert := false }.erlaubt .durchsuchen = nein := by
  decide

/-- Wer nach einer Weigerung weggewiesen wird und deshalb einen Pflichttermin versäumt, ist grundsätzlich säumig. -/
theorem spg_termin_versaeumt :
    unentschuldigtSaeumig true true false = ja ∧ unentschuldigtSaeumig true true true = offen ∧ unentschuldigtSaeumig false true false = nein ∧
    unentschuldigtSaeumig true false false = nein := by
  decide

end AustrianLawLean.SPG.Amtsgebaeude
