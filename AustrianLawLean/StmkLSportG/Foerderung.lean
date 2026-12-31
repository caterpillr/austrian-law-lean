import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landessportgesetz 2015: Grundsätze der Sportförderung (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Landessportgesetz 2015, Gesetzesnummer 20001257, Gesamtfassung am
31. Dezember 2026.
Fassung: § 3 (`LST40018960`).

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026. Das Gesetz gilt seit 9. Juli 2015 (§ 14; RIS: Dokumentnummer `LST40018960` seit
9. Juli 2015). Für früher bewilligte Förderungen gilt das Landessportgesetz 1988 (§ 15), das nicht modelliert ist; `zulaessigAm`
gibt davor `offen` aus.

## Rechtsprechung

Keine Entscheidung zu § 3 im Modell.

## Befunde

* Auf Sportförderung besteht nach § 3 Abs 1 kein Rechtsanspruch. Das Modell liefert deshalb nur die Antwort „zulässig oder nicht“
  und nie einen Anspruch.
* Ein Verstoß gegen das Anti-Doping-Bundesgesetz 2007 schließt die Förderung aus (§ 3 Abs 5).
* Mittel dürfen nicht in eine Anlage fließen, die primär dem Tourismus dient, selbst wenn dort Sport möglich ist (§ 3 Abs 2).

## Annahmen

* § 3 Abs 3 sagt, Sportförderung dürfe „grundsätzlich nur“ für nicht erwerbsmäßig betriebenen Sport gewährt werden. Das Wort
  „grundsätzlich“ lässt Ausnahmen zu, die der Text nicht nennt. Erwerbsmäßiger Sport ist deshalb im Modell nicht `nein`, sondern
  `offen` (Lesart; die Ausnahme ist eine Frage an den Gesetzgeber oder an die Verwaltungspraxis).
* § 3 Abs 4: Förderung nur für Veranstaltungen in der Steiermark oder im Interesse des Landes. Ausschluss, wenn beides fehlt.
* Die Eingaben sind Tatsachen oder Wertungen, die der Antragsteller oder die Behörde festgestellt hat; das Modell prüft sie nicht.

## Nicht modelliert

* § 2 (Gegenstände der Förderung, Breiten- und Spitzensport): Aufzählung von Förderzielen, keine Voraussetzung.
* § 4 (Sportehrenzeichen) und § 5 bis § 11 (Landessportorganisation, Gremien, Finanzierung): Organisationsrecht.
* § 13 (Übergangsbestimmungen zu Organen der Landessportorganisation): erledigt mit Inkrafttreten 2015.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Steiermärkisches Landessportgesetz 2015 (Sportförderung) | `zulaessig`, `ausschluss`, `erwerbAusschluss`

namespace AustrianLawLean.StmkLSportG.Foerderung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Angaben über ein Förderungsvorhaben. Alle Felder sind Eingaben; eine Voreinstellung gibt es nicht. -/
structure Vorhaben where
  /-- § 3 Abs 2: die Mittel dienen der Finanzierung einer Anlage, die primär dem Tourismus dient. -/
  tourismusAnlage : Wertung
  /-- § 3 Abs 3: der Sport wird erwerbsmäßig betrieben. -/
  erwerbsmaessig : Wertung
  /-- § 3 Abs 4: die Veranstaltung findet in der Steiermark statt. -/
  inSteiermark : Wertung
  /-- § 3 Abs 4: die Veranstaltung liegt im Interesse des Landes Steiermark. -/
  landesinteresse : Wertung
  /-- § 3 Abs 5: der Förderungswerber begeht einen Verstoß gegen das Anti-Doping-Bundesgesetz 2007. -/
  antiDoping : Wertung

/-- § 3 Abs 3 „grundsätzlich“: erwerbsmäßiger Sport schließt die Förderung nicht sicher aus. `ja` wird `offen` (Lesart, siehe Kopf). -/
def erwerbAusschluss : Wertung → Wertung
  | ja => offen
  | nein => nein
  | offen => offen

/-- Ein Ausschlussgrund aus § 3 Abs 2 bis 5. `ja`: ein Verbot greift; `nein`: keines greift; `offen` sonst. -/
def ausschluss (v : Vorhaben) : Wertung :=
  oder (oder v.tourismusAnlage (erwerbAusschluss v.erwerbsmaessig))
    (oder (und (nicht v.inSteiermark) (nicht v.landesinteresse)) v.antiDoping)

/-- Die Förderung ist zulässig, wenn kein Ausschlussgrund greift. Das ist kein Anspruch (§ 3 Abs 1). -/
def zulaessig (v : Vorhaben) : Wertung := nicht (ausschluss v)

/-- Die modellierte Fassung gilt am Stichtag (seit 9. Juli 2015, § 14); davor `offen`. -/
def fassungGiltAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2015, 7, 9⟩ stichtag then ja else offen

/-- Zulässigkeit am Stichtag: die Fassung muss gelten, sonst bleibt es `offen`. -/
def zulaessigAm (stichtag : AustrianLawLean.Grundlagen.Datum) (v : Vorhaben) : Wertung :=
  und (fassungGiltAm stichtag) (zulaessig v)

/-- Vor dem Inkrafttreten (9. Juli 2015) bleibt die Frage `offen`, auch wenn das Modell `ja` ergäbe. -/
example : zulaessigAm ⟨2015, 7, 8⟩ ⟨nein, nein, ja, nein, nein⟩ = offen := by decide

/-- Ein festgestellter Tourismus-Ausschluss entscheidet, auch wenn alles andere offen ist (feststehend schlägt offen). -/
theorem tourismus_schlaegt_offen (e s l a : Wertung) :
    zulaessig ⟨ja, e, s, l, a⟩ = nein := by
  unfold zulaessig ausschluss
  cases e <;> cases s <;> cases l <;> cases a <;> rfl

/-- Ein festgestellter Anti-Doping-Verstoß schließt aus (§ 3 Abs 5). -/
theorem antidoping_schliesst_aus (t e s l : Wertung) :
    zulaessig ⟨t, e, s, l, ja⟩ = nein := by
  unfold zulaessig ausschluss
  cases t <;> cases e <;> cases s <;> cases l <;> rfl

/-- Beispiel (Ja): eine Veranstaltung in der Steiermark, nicht touristisch, nicht erwerbsmäßig, kein Verstoß. -/
example : zulaessig ⟨nein, nein, ja, nein, nein⟩ = ja := by decide

/-- Beispiel (Offen): erwerbsmäßiger Sport ist nach der Lesart nur offen, nicht ausgeschlossen. -/
example : zulaessig ⟨nein, ja, ja, nein, nein⟩ = offen := by decide

/-- Beispiel (Nein): eine Veranstaltung weder in der Steiermark noch im Landesinteresse. -/
example : zulaessig ⟨nein, nein, nein, nein, nein⟩ = nein := by decide

end AustrianLawLean.StmkLSportG.Foerderung
