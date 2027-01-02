import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Innsbruck: Kranken- und Unfallfürsorge der Beamten, Gesetz über die Beendigung (Tirol, Gesetzesnummer 20000309)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Gesetz über die Beendigung (Gesetzesnummer `20000309`), Abruf für den 2. Jänner 2027:
§ 1 (`LTI40014599`), § 5 (`LTI40014603`), § 7 (`LTI40014605`). Das Gesetz ist ein Landesgesetz, das das
Gemeindebeamten-Kranken- und Unfallfürsorgegesetz 1998 (GKUFG 1998, LGBl. Nr. 98) ablöst und auf dieses verweist. Das GKUFG 1998 ist nicht gelesen.

Zitate (Wortlaut unverändert):
* § 1 Abs 1: „nur mehr in jenen Fällen anzuwenden, in denen das anspruchsbegründende Ereignis vor dem In-Kraft-Treten dieses Gesetzes eingetreten ist.“
* § 5 Abs 1: „Zur Entscheidung über Berufungen gegen Bescheide des Stadtmagistrates Innsbruck ist der Stadtsenat der Stadtgemeinde Innsbruck zuständig.“
* § 5 Abs 2: „Gegen Bescheide des Stadtsenates der Stadtgemeinde Innsbruck ist kein ordentliches Rechtsmittel zulässig.“
* § 7 Abs 1: „Dieses Gesetz tritt mit 1. Oktober 2004 in Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Oktober 2004 (§ 7 Abs 1). Die Funktionen unten kennen dieses Datum als Konstante `inkrafttreten`. Die Übergangsregel des § 3
(Maßgaben ab 1. April 2005) und das Verfahren, das am 1. April 2005 anhängig war (§ 7 Abs 2), sind nicht gerechnet.

## Rechtsprechung

Abfrage unter dem Gesetzestitel (VwGH, LVwG, VfGH): kein Rechtssatz gefunden (Stand 2. Jänner 2027); Entscheidungstexte nicht abgefragt.

## Befunde

* Am Tag des In-Kraft-Tretens selbst gilt das alte Gesetz nicht mehr: ein Ereignis am 1. Oktober 2004 ist nicht „vor dem In-Kraft-Treten“ eingetreten (Modell:
  `nein`). Beiträge für einen Zeitraum, der über den Tag hinausreicht (Beginn vor dem 1. Oktober 2004, Ende danach), sind `offen` (der Anteil bis zum Tag ist nicht gerechnet); ein Zeitraum, der am 1. Oktober 2004 endet, ist ebenfalls `offen`, weil „bis zum In-Kraft-Treten“ den Tag selbst nicht eindeutig einschließt.
* Die Zuständigkeit des Stadtsenats für Berufungen (§ 5 Abs 1) und der Ausschluss eines weiteren ordentlichen Rechtsmittels (§ 5 Abs 2) sind als Gegenpaar modelliert.

## Annahmen

* Ein Ereignis ist ein Datum (Tag). Eine Uhrzeit spielt keine Rolle, weil das Gesetz mit „1. Oktober 2004“ (Beginn des Tages) in Kraft tritt (Lesart).
* Die Behörde ist Eingabe: Stadtmagistrat oder Stadtsenat.

## Nicht modelliert

* @nicht-modelliert p1/abs3: § 7 GKUFG 1998 ist nicht mehr anzuwenden; der Inhalt dieser Vorschrift ist nicht gelesen.
* @nicht-modelliert p7/abs2: Verfahren, die am 1. April 2005 bei der Verwaltungskommission anhängig waren, gehen an den Stadtmagistrat oder den Stadtsenat; Stichtag und Zuständigkeitswechsel sind nicht gerechnet.
* Die Zuständigkeitsregeln der §§ 2, 3 lit d und 4 (Verwaltungskommission durch den Stadtmagistrat ersetzt) und das Sondervermögen (§ 2, Verfall am 1. April 2005) sind nicht gerechnet.
* § 6 (Aufgaben des eigenen Wirkungsbereiches der Stadtgemeinde) ist nur genannt.
-/

-- Modultabelle: §§ 1, 5, 7 Innsbruck-Gesetz über die Beendigung (Tirol, 20000309): Übergang nach Ereignis und Zeitraum, Rechtsmittel | `gkufg_grenze`, `innsbruck_beitrag_grenze`, `gkufg_ja_iff_vor_inkrafttreten`

namespace AustrianLawLean.TirolKrankenfuersorge.Innsbruck

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Inkrafttreten des Gesetzes: 1. Oktober 2004 (§ 7 Abs 1).

* @key p7/abs1
-/
def inkrafttreten : Datum := ⟨2004, 10, 1⟩

/-- § 1 Abs 1: das GKUFG 1998 gilt für die Anspruchsberechtigten nur, wenn das anspruchsbegründende Ereignis vor dem Inkrafttreten eingetreten ist.
`ja`: das alte Gesetz gilt, `nein`: es gilt nicht mehr (das Ereignis ist am oder nach dem Inkrafttreten eingetreten).

* @key p1/abs1
-/
def gkufgAnwendbar (ereignis : Datum) : Wertung :=
  ofBool (Datum.lt ereignis inkrafttreten)

/-- § 1 Abs 2: die Beiträge und Zuwendungen nach dem GKUFG 1998 sind nur für die Zeiträume bis zum Inkrafttreten zu leisten. Eingabe sind Beginn
und Ende des Zeitraums. Endet er vor dem Inkrafttreten, ist das `ja`; beginnt er am oder nach dem Inkrafttreten, `nein`; sonst (über den Tag hinaus
oder am Tag des Inkrafttretens endend) `offen`, weil der Anteil nicht gerechnet ist.

* @key p1/abs2
-/
def beitragsZeitraum (beginn ende : Datum) : Wertung :=
  if Datum.lt ende inkrafttreten then ja
  else if Datum.le inkrafttreten beginn then nein
  else offen

/-- Die Behörde, die entscheidet: der Stadtmagistrat oder der Stadtsenat der Stadtgemeinde Innsbruck. -/
inductive Behoerde where
  /-- Der Stadtmagistrat Innsbruck. -/
  | stadtmagistrat
  /-- Der Stadtsenat der Stadtgemeinde Innsbruck. -/
  | stadtsenat
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: gegen Bescheide des Stadtmagistrats ist die Berufung an den Stadtsenat möglich (`ja`); gegen Bescheide des Stadtsenats ist kein
ordentliches Rechtsmittel zulässig (`nein`).

* @key p5/abs1
* @key p5/abs2
-/
def rechtsmittel : Behoerde → Wertung
  | .stadtmagistrat => ja
  | .stadtsenat => nein

/-- Grenze des In-Kraft-Tretens: am 30. September 2004 gilt das alte Gesetz, am 1. Oktober 2004 nicht mehr. -/
theorem gkufg_grenze :
    gkufgAnwendbar ⟨2004, 9, 30⟩ = ja ∧ gkufgAnwendbar ⟨2004, 10, 1⟩ = nein := by
  decide

/-- Beiträge: ein Zeitraum bis 30. September 2004 ist zu leisten; einer, der am 1. Oktober 2004 beginnt, nicht; einer über den Tag hinaus ist offen. -/
theorem innsbruck_beitrag_grenze :
    beitragsZeitraum ⟨2004, 9, 1⟩ ⟨2004, 9, 30⟩ = ja ∧ beitragsZeitraum ⟨2004, 10, 1⟩ ⟨2004, 10, 2⟩ = nein ∧
      beitragsZeitraum ⟨2004, 9, 1⟩ ⟨2004, 10, 1⟩ = offen ∧ beitragsZeitraum ⟨2004, 1, 1⟩ ⟨2004, 12, 31⟩ = offen := by
  decide

/-- Die Anwendbarkeit des alten Gesetzes ist genau dann `ja`, wenn das Ereignis vor dem Inkrafttreten liegt. -/
theorem gkufg_ja_iff_vor_inkrafttreten (e : Datum) :
    gkufgAnwendbar e = ja ↔ Datum.lt e inkrafttreten = true := by
  cases h : Datum.lt e inkrafttreten <;> simp [gkufgAnwendbar, ofBool, h]

/-- Beispiel: Berufung gegen einen Bescheid des Stadtmagistrats ist möglich; gegen einen Bescheid des Stadtsenats nicht. -/
example : rechtsmittel .stadtmagistrat = ja := rfl
example : rechtsmittel .stadtsenat = nein := rfl

example : gkufgAnwendbar ⟨2004, 9, 30⟩ = .ja := (gkufg_ja_iff_vor_inkrafttreten ⟨2004, 9, 30⟩).2 (by decide)

end AustrianLawLean.TirolKrankenfuersorge.Innsbruck
