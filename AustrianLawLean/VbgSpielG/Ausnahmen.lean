import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg: Welche Spielapparate keine Bewilligung brauchen (§ 3 Spielapparategesetz und Verordnung LGBl. Nr. 58/2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg. Spielapparategesetz (Gesetzesnummer 20000256) und Verordnung der Landesregierung über eine
Ausnahme von Spielapparaten von der Bewilligungspflicht (Gesetzesnummer 20001504), Fassung in Kraft am 31. Dezember 2026.
Dokumentnummern: § 3 `LVB40003518` (seit 10. April 1981); § 1 der Verordnung `LVB40038643` (seit 27. August 2019).

Zitate (wörtlich):
* **§ 3** (LVB40003518): „Musikautomaten, Schießanlagen, die ausschließlich sportlichen Zwecken dienen, sowie Spielapparate, die nach ihrer Art und Beschaffenheit der Unterhaltung von Kindern dienen, sind von den Bestimmungen des § 2 ausgenommen. Die Landesregierung kann durch Verordnung weitere Spielapparate, die überwiegend sportlichen Zwecken dienen, vom Geltungsbereich des § 2 ausnehmen.“
* **§ 1 der Verordnung** (LVB40038643): „Von der Bewilligungspflicht nach § 2 des Spielapparategesetzes ausgenommen sind: a) Pfeilwurfsportgeräte, b) Tischfußballspielgeräte, c) Tischkegelbahnen, d) Tisch-Airhockeygeräte.“

## Geltungsbeginn

§ 3 gilt seit 10. April 1981 (davor `offen`), die Verordnung seit 27. August 2019 (davor `offen`: die früheren Verordnungen LGBl. Nr.
40/1991 und 11/1994 sind nicht gelesen). Dass alle anderen Apparate eine Bewilligung brauchen, rechnet das Modell erst ab 4. April
2007 (Fassung des § 2), davor `offen`.

## Annahmen

* Der Apparat ist ein Spielapparat nach § 1 Abs 2 und fällt unter das Gesetz (§ 1 Abs 5). Die Ausnahme betrifft nur die
  Bewilligung nach § 2, nicht das Verbot des § 4 (`VbgSpielG/Geldspielapparat.lean`): Wer mit einem ausgenommenen Gerät um Geld
  spielen lässt, fällt unter das Verbot.

## Verordnungen

Die Titelsuche im RIS (Landesrecht Vorarlberg, 31. Dezember 2026) nach Spielapparate, Spielautomaten, Geldspielapparaten, Bauart und
Spielgeräte ergab außer dieser Verordnung nur die Verordnung über die Plakette (Gesetzesnummer 20000257); eine Verordnung nach § 1
Abs 4 wurde so nicht gefunden. Die Volltexte sind nicht durchsucht.

## Nicht modelliert

* Ob eine Schießanlage ausschließlich sportlichen Zwecken dient und ob ein Gerät der Unterhaltung von Kindern dient, sind Eingaben.

## Stellen ohne eigene Rechnung

@nicht-modelliert 20000256/p3@LVB40003518/t1/satz2: Verordnungsermächtigung; die Verordnung selbst steht in `bewilligungNoetig`
-/
-- Modultabelle: § 3 Vlbg SpielapparateG, § 1 Verordnung LGBl. Nr. 58/2019 | `tischfussball_bewilligungsfrei`, `sonstiger_braucht_bewilligung`

namespace AustrianLawLean.VbgSpielG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art des Apparates, soweit § 3 und die Verordnung sie nennen. -/
inductive Art where
  /-- § 3: Musikautomat. -/
  | musikautomat
  /-- § 3: Schießanlage, die ausschließlich sportlichen Zwecken dient. -/
  | schiessanlageNurSport
  /-- § 3: Spielapparat, der nach Art und Beschaffenheit der Unterhaltung von Kindern dient. -/
  | kinderUnterhaltung
  /-- VO lit a: Pfeilwurfsportgerät (Dart). -/
  | pfeilwurf
  /-- VO lit b: Tischfußballspielgerät. -/
  | tischfussball
  /-- VO lit c: Tischkegelbahn. -/
  | tischkegelbahn
  /-- VO lit d: Tisch-Airhockeygerät. -/
  | airhockey
  /-- Jeder andere Spielapparat. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 3 in Kraft seit 10. April 1981. -/
def ab1981 : Datum := ⟨1981, 4, 10⟩

/-- Verordnung LGBl. Nr. 58/2019 in Kraft seit 27. August 2019. -/
def abVerordnung : Datum := ⟨2019, 8, 27⟩

/-- Fassung des § 2, ab der das Modell für alle anderen Geräte eine Bewilligung rechnet. -/
def ab2007 : Datum := ⟨2007, 4, 4⟩

/-- Braucht der Apparat am Stichtag eine Bewilligung nach § 2? `nein` bei den Ausnahmen des § 3 und der Verordnung, sonst `ja`
(§ 2 Abs 1); vor den genannten Tagen `offen`.

    @key 20000256/p3/t1/satz1 -/
def bewilligungNoetig (stichtag : Datum) : Art → Wertung
  | .musikautomat | .schiessanlageNurSport | .kinderUnterhaltung => if Datum.le ab1981 stichtag then nein else offen
  | .pfeilwurf | .tischfussball | .tischkegelbahn | .airhockey => if Datum.le abVerordnung stichtag then nein else offen
  | .sonstiger => if Datum.le ab2007 stichtag then ja else offen

/-- Dart, Tischfußball, Tischkegelbahn und Tisch-Airhockey brauchen seit 27. August 2019 keine Bewilligung (Verordnung § 1). -/
theorem tischfussball_bewilligungsfrei :
    bewilligungNoetig ⟨2019, 8, 27⟩ .tischfussball = nein ∧ bewilligungNoetig ⟨2026, 12, 31⟩ .pfeilwurf = nein ∧
      bewilligungNoetig ⟨2026, 12, 31⟩ .tischkegelbahn = nein ∧ bewilligungNoetig ⟨2026, 12, 31⟩ .airhockey = nein ∧
      bewilligungNoetig ⟨2019, 8, 26⟩ .tischfussball = offen := by decide

/-- Musikautomaten, Sport-Schießanlagen und Kindergeräte sind schon nach § 3 ausgenommen. -/
theorem paragraf3_ausnahmen :
    bewilligungNoetig ⟨2026, 1, 1⟩ .musikautomat = nein ∧ bewilligungNoetig ⟨2026, 1, 1⟩ .schiessanlageNurSport = nein ∧
      bewilligungNoetig ⟨1981, 4, 10⟩ .kinderUnterhaltung = nein ∧ bewilligungNoetig ⟨1981, 4, 9⟩ .kinderUnterhaltung = offen := by
  decide

/-- Jeder andere Spielapparat braucht eine Bewilligung (§ 2 Abs 1). -/
theorem sonstiger_braucht_bewilligung :
    bewilligungNoetig ⟨2026, 1, 1⟩ .sonstiger = ja ∧ bewilligungNoetig ⟨2007, 4, 4⟩ .sonstiger = ja ∧
      bewilligungNoetig ⟨2007, 4, 3⟩ .sonstiger = offen := by decide

end AustrianLawLean.VbgSpielG.Ausnahmen
