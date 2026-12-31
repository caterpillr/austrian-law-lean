import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landessportgesetz 2015: Grundsätze der Sportförderung (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Landessportgesetz 2015, Gesetzesnummer 20001257, Gesamtfassung am
31. Dezember 2026.
Fassung: § 3 (`LST40018960`), Gesetzesnummer 20001257.

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026. Das Gesetz gilt seit 9. Juli 2015 (§ 14; RIS: Dokumentnummer `LST40018960` seit
9. Juli 2015). Vor diesem Tag gibt `zulaessigAm` `offen` aus, nicht die Regel; die Vorgängerregelung (Landessportgesetz 1988, § 15)
ist nicht modelliert.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Auf Sportförderung besteht nach § 3 Abs 1 kein Rechtsanspruch. Die Ergebnisse sind deshalb nur „ausgeschlossen“ oder `offen`,
  nie „zulässig“ und nie ein Anspruch.
* Ein Verstoß gegen das Anti-Doping-Bundesgesetz 2007 schließt die Förderung aus (§ 3 Abs 5).
* Mittel dürfen nicht in eine Anlage fließen, die primär dem Tourismus dient, selbst wenn dort Sport möglich ist (§ 3 Abs 2).

## Annahmen

* § 3 Abs 5 nennt das Anti-Doping-Bundesgesetz 2007. Ob damit heute auch ein Verstoß gegen das Anti-Doping-Bundesgesetz 2021
  gemeint ist, entscheidet das Modell nicht; die Eingabe `antiDoping` steht für den Verstoß, den § 3 Abs 5 meint.

* § 3 Abs 3 sagt, Sportförderung dürfe „grundsätzlich nur“ für nicht erwerbsmäßig betriebenen Sport gewährt werden. Das Wort
  „grundsätzlich“ lässt Ausnahmen zu, die der Text nicht nennt. Erwerbsmäßiger Sport ist deshalb im Modell nicht `nein`, sondern
  `offen` (Lesart; die Ausnahme ist eine Frage an den Gesetzgeber oder an die Verwaltungspraxis).
* § 3 Abs 4 gilt nur für Veranstaltungen. Die Eingabe `veranstaltung` sagt, ob das Vorhaben eine Veranstaltung ist; ohne sie greift
  der Ausschluss nicht.
* Die Eingaben sind Tatsachen oder Wertungen, die der Antragsteller oder die Behörde festgestellt hat; das Modell prüft sie nicht.

## Nicht modelliert

* § 2 (Gegenstände der Förderung, Breiten- und Spitzensport): Aufzählung von Förderzielen, keine Voraussetzung.
* § 4 (Sportehrenzeichen) und § 5 bis § 11 (Landessportorganisation, Gremien, Finanzierung): Organisationsrecht.
* § 13 (Übergangsbestimmungen zu Organen der Landessportorganisation): erledigt mit Inkrafttreten 2015.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Steiermärkisches Landessportgesetz 2015 (Sportförderung) | `zulaessig`, `ausschluss`, `erwerbAusschluss`, `zulaessigAm`

namespace AustrianLawLean.StmkLSportG.Foerderung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Angaben über ein Förderungsvorhaben, in dieser Reihenfolge. Alle Felder sind Eingaben; eine Voreinstellung gibt es nicht. -/
structure Vorhaben where
  /-- § 3 Abs 2: die Mittel dienen der Finanzierung einer Anlage, die primär dem Tourismus dient. -/
  tourismusAnlage : Wertung
  /-- § 3 Abs 3: der Sport wird erwerbsmäßig betrieben. -/
  erwerbsmaessig : Wertung
  /-- § 3 Abs 4: das Vorhaben ist eine Veranstaltung (der Absatz gilt nur dafür). -/
  veranstaltung : Wertung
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
    (oder (und v.veranstaltung (und (nicht v.inSteiermark) (nicht v.landesinteresse))) v.antiDoping)

/-- § 3 verbietet (Abs 2 bis 5); es gibt keinen Anspruch (Abs 1). Greift ein Verbot, ist die Förderung unzulässig (`nein`);
    greift keines, ist damit noch nicht entschieden, ob sie gewährt werden darf oder wird (`offen`). -/
def zulaessig (v : Vorhaben) : Wertung := if ausschluss v = ja then nein else offen

/-- Die modellierte Fassung gilt am Stichtag (seit 9. Juli 2015, § 14). -/
def fassungGiltAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2015, 7, 9⟩ stichtag then ja else offen

/-- Zulässigkeit am Stichtag: vor dem Inkrafttreten `offen` (nicht gerechnet), sonst die Regel. -/
def zulaessigAm (stichtag : AustrianLawLean.Grundlagen.Datum) (v : Vorhaben) : Wertung :=
  if fassungGiltAm stichtag = ja then zulaessig v else offen

/-- Ein festgestellter Tourismus-Ausschluss entscheidet, auch wenn alles andere offen ist (feststehend schlägt offen). -/
theorem tourismus_schlaegt_offen (e v s l a : Wertung) :
    zulaessig ⟨ja, e, v, s, l, a⟩ = nein := by
  unfold zulaessig ausschluss
  cases e <;> cases v <;> cases s <;> cases l <;> cases a <;> rfl

/-- Ein festgestellter Anti-Doping-Verstoß schließt aus (§ 3 Abs 5). -/
theorem antidoping_schliesst_aus (t e v s l : Wertung) :
    zulaessig ⟨t, e, v, s, l, ja⟩ = nein := by
  unfold zulaessig ausschluss
  cases t <;> cases e <;> cases v <;> cases s <;> cases l <;> rfl

/-- Beispiel (Ja): eine Veranstaltung in der Steiermark, nicht touristisch, nicht erwerbsmäßig, kein Verstoß. -/
example : ausschluss ⟨nein, nein, ja, ja, nein, nein⟩ = nein ∧ zulaessig ⟨nein, nein, ja, ja, nein, nein⟩ = offen := by decide

/-- Beispiel (Offen): erwerbsmäßiger Sport bei einer Veranstaltung in der Steiermark ist nach der Lesart nur offen. -/
example : zulaessig ⟨nein, ja, ja, ja, nein, nein⟩ = offen := by decide

/-- Beispiel (Nein): eine Veranstaltung weder in der Steiermark noch im Landesinteresse. -/
example : zulaessig ⟨nein, nein, ja, nein, nein, nein⟩ = nein := by decide

/-- Beispiel: Ohne Veranstaltung greift der Ausschluss des Absatzes 4 nicht, auch wenn Ort und Interesse fehlen. -/
example : ausschluss ⟨nein, nein, nein, nein, nein, nein⟩ = nein := by decide

/-- Grenztag Inkrafttreten: am 9. Juli 2015 gilt die Fassung, die Frage ist dann nach dem Modell entschieden. -/
example : zulaessigAm ⟨2015, 7, 9⟩ ⟨ja, nein, ja, ja, nein, nein⟩ = nein := by decide

/-- Vor dem Inkrafttreten (9. Juli 2015) bleibt die Frage `offen`, auch wenn ein Ausschluss feststünde. -/
example : zulaessigAm ⟨2015, 7, 8⟩ ⟨ja, nein, ja, ja, nein, nein⟩ = offen := by decide

end AustrianLawLean.StmkLSportG.Foerderung
