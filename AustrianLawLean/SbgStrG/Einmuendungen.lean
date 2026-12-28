import AustrianLawLean.SbgStrG.Anrainer
import AustrianLawLean.SbgStrG.Enteignung

/-!
# Salzburger Landesstraßengesetz 1972: Einmündungen, andere Straßen, Vorarbeiten und Gericht (§§ 16, 26, 42)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg (CC BY 4.0), Gesetzesnummer 10000206, abgerufen am 28. Dezember 2026. § 16 `LSB12002278`
(Stammfassung der Wiederverlautbarung), § 26 `LSB40002897` und § 42 `LSB40002913` (seit 1. 10. 2001).

Zitate (RIS):
* **§ 16 Abs 2 Satz 5:** „Wenn die gerichtliche Entscheidung angerufen wird, tritt der Bescheid der Bezirksverwaltungsbehörde hinsichtlich der Höhe der Entschädigung mit dem Zeitpunkt der Anrufung des Gerichtes außer Kraft.“
* **§ 16 Abs 3:** „Die Vornahme von Vorarbeiten auf Grundstücken, die Zwecken dienen, für die nach einem anderen Gesetz ein Enteignungsrecht besteht, darf nur im Einvernehmen mit den für diese Zwecke sachlich zuständigen Behörden bewilligt werden.“
* **§ 26 Abs 1:** „Einmündungen von Straßen und Zufahrten jeder Art in Landesstraßen dürfen nur mit Zustimmung der Landesstraßenverwaltung angelegt oder abgeändert werden. Das Gleiche gilt von einer Änderung der Art der Benutzung solcher Straßen und Zufahrten.“
* **§ 26 Abs 2 Satz 3:** „Verweigert die Landesstraßenverwaltung die Zustimmung, entscheidet auf Antrag die Straßenrechtsbehörde.“
* **§ 42 Abs 2:** „Auf welche Straßen die Voraussetzungen des Abs. 1 zutreffen, stellt die Landesregierung jeweils durch Verordnung fest.“

## Rechtsprechung

Siehe den Kopf von `SbgStrG.Anrainer`: VwGH 19. 8. 1993, 93/06/0150, zu § 26 Abs 2 in der Fassung vor 2001 (VwGH-Normsuche vom 28. 12. 2026:
ein Treffer zu § 26). Zu § 16 und § 42 ergab die VwGH-Normsuche 0 Treffer; OGH und VfGH nicht abgefragt.

## Geltungsbeginn

§§ 26 und 42: vor dem 1. 10. 2001 `none`. § 16: Stammfassung von 1972; die Fristen des Abs 2 (Sätze 2 und 4) stehen in `SbgStrG.Anrainer`
und `SbgStrG.Enteignung`, die vor 2000 `none` geben. `bescheidHoeheAusserKraft` gibt für Tage vor dem 12. 12. 1972 `none`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Sicherstellung vor Beginn (§ 16 Abs 1 Satz 3):** Sie ist auf Verlangen vor dem Beginn zu leisten; ob der Beginn ohne sie
  unzulässig ist, sagt der Satz nicht. Das Modell gibt dann `offen`.

## Befunde

* **Eine Zufahrt in eine Landesstraße braucht die Zustimmung auch dann, wenn nur die Art ihrer Benutzung geändert wird
  (`benutzungsaenderung_zustimmung`).**

## Nicht modelliert

* § 16 Abs 1 Satz 1 und 2: Ermessen der Bezirksverwaltungsbehörde (‚kann‘) und Umfang der Vorarbeiten.
* § 16 Abs 2 Satz 1 und 3 (Zuständigkeit, Glaubhaftmachung), Satz 6 (Zurücknahme der Klage nur mit Zustimmung des Beklagten);
  Sätze 2 und 4 (Fristen) stehen in `SbgStrG.Anrainer` und `SbgStrG.Enteignung`.
* @nicht-modelliert 10000206/p26/abs2/satz1: die Pflicht zur Zustimmung, steht in `SbgStrG.Anrainer`
* @nicht-modelliert 10000206/p26/abs2/satz2: Bedingungen und Auflagen
* @nicht-modelliert 10000206/p42/abs2: die Verordnung selbst; ob sie die Straße erfasst, ist Eingabe
* § 42 Abs 1 Satz 1: Merkmale der Verordnung (überörtliche Bedeutung, Verkehrsdichte); maßgeblich ist die Verordnung.
-/

-- Modultabelle: §§ 16, 26, 42 Sbg. LStG 1972 (Zustimmung zu Zufahrten, erfasste Straßen, Außerkrafttreten des Bescheids durch Anrufung des Gerichts) | `benutzungsaenderung_zustimmung`, `gericht_nach_frist_nein`

namespace AustrianLawLean.SbgStrG.Einmuendungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)

/-! ## §§ 26 und 42: Zustimmung zu Einmündungen und Zufahrten -/

/-- Ab diesem Tag gelten die modellierten Fassungen der §§ 26 und 42. -/
def giltAb : Datum := ⟨2001, 10, 1⟩

/-- Die Straße, in die eingemündet wird. -/
inductive Strasse where
  | landesstrasse
  /-- Andere Straße; `verordnet`: Die Landesregierung hat durch Verordnung festgestellt, dass § 42 Abs 1 zutrifft. -/
  | andere (verordnet : Bool)
  deriving DecidableEq, Repr

/-- Was geschieht. -/
inductive Vorgang where
  | anlegen
  | abaendern
  /-- Änderung der Art der Benutzung. -/
  | benutzungsartAendern
  /-- Etwas anderes, etwa Erhaltung: § 26 Abs 1 nennt es nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wessen Zustimmung zählt. -/
inductive Stelle where
  | landesstrassenverwaltung
  /-- Die für die Straße zuständige Straßenverwaltung (§ 42 Abs 1 Satz 2). -/
  | zustaendigeStrassenverwaltung
  deriving DecidableEq, Repr

/-- Die Stelle, deren Zustimmung nach §§ 26 und 42 nötig wäre; `none`: § 26 erfasst die Straße nicht. -/
def stelle : Strasse → Option Stelle
  | .landesstrasse => some .landesstrassenverwaltung
  | .andere true => some .zustaendigeStrassenverwaltung
  | .andere false => none

/-- **§ 26 Abs 1 mit § 42**: Wessen Zustimmung braucht der Vorgang am `tag`? `none`: § 26 ordnet keine an (andere Vorschriften
    bleiben) oder der Tag liegt vor der Fassung.
    @key 10000206/p26/abs1
    @key 10000206/p42/abs1 -/
def brauchtZustimmung (tag : Datum) (s : Strasse) (v : Vorgang) : Option Stelle :=
  if Datum.lt tag giltAb || v == .anderes then none else stelle s

/-- **Schon die Änderung der Art der Benutzung einer Zufahrt braucht die Zustimmung.** -/
theorem benutzungsaenderung_zustimmung (tag : Datum) (h : Datum.lt tag giltAb = false) :
    brauchtZustimmung tag .landesstrasse .benutzungsartAendern = some .landesstrassenverwaltung := by
  simp [brauchtZustimmung, h, stelle]

example : brauchtZustimmung ⟨2026, 1, 1⟩ .landesstrasse .benutzungsartAendern = some .landesstrassenverwaltung :=
  benutzungsaenderung_zustimmung _ (by decide)
example : brauchtZustimmung ⟨2026, 1, 1⟩ (.andere true) .anlegen = some .zustaendigeStrassenverwaltung
    ∧ brauchtZustimmung ⟨2026, 1, 1⟩ (.andere false) .anlegen = none
    ∧ brauchtZustimmung ⟨2026, 1, 1⟩ .landesstrasse .abaendern = some .landesstrassenverwaltung
    ∧ brauchtZustimmung ⟨2026, 1, 1⟩ .landesstrasse .anderes = none
    ∧ brauchtZustimmung ⟨2001, 9, 30⟩ .landesstrasse .anlegen = none := by decide

/-- **§ 26 Abs 2 Satz 3**: Entscheidet die Straßenrechtsbehörde? Wenn die Zustimmung verweigert wurde und ein Antrag gestellt ist.
    `none`: Der Satz sagt für diesen Fall nichts.
    @key 10000206/p26/abs2/satz3 -/
def strassenrechtsbehoerdeEntscheidet (tag : Datum) (verweigert antrag : Bool) : Option Bool :=
  if Datum.lt tag giltAb || !verweigert then none else some antrag

example : strassenrechtsbehoerdeEntscheidet ⟨2026, 1, 1⟩ true true = some true
    ∧ strassenrechtsbehoerdeEntscheidet ⟨2026, 1, 1⟩ true false = some false
    ∧ strassenrechtsbehoerdeEntscheidet ⟨2026, 1, 1⟩ false true = none
    ∧ strassenrechtsbehoerdeEntscheidet ⟨2000, 1, 1⟩ true true = none := by decide

/-! ## § 16: Vorarbeiten -/

/-- **§ 16 Abs 1 Satz 3**: Dürfen die bewilligten Arbeiten beginnen? `bewilligt`: Es liegt eine
    Bewilligung vor, deren Frist läuft (die Frist nach Satz 1 prüft die Funktion nicht). Ohne Bewilligung nicht; hat der Betroffene eine Sicherstellung
    verlangt und ist sie nicht geleistet, `offen` (siehe `## Spannungen`). -/
def beginnZulaessig (bewilligt sicherstellungVerlangt sicherstellungGeleistet : Bool) : Wertung :=
  if !bewilligt then nein
  else if sicherstellungVerlangt && !sicherstellungGeleistet then offen
  else ja

example : beginnZulaessig false false false = nein ∧ beginnZulaessig true false false = ja
    ∧ beginnZulaessig true true true = ja ∧ beginnZulaessig true true false = offen := by decide

/-- **§ 16 Abs 3**: Darf die Behörde Vorarbeiten auf diesem Grundstück bewilligen? Besteht für dessen Zweck ein Enteignungsrecht nach
    einem anderen Gesetz, nur im Einvernehmen. `offen`: Die Bewilligung liegt im Ermessen (Abs 1 ‚kann‘). -/
def bewilligungMoeglich (anderesEnteignungsrecht einvernehmen : Bool) : Wertung :=
  if anderesEnteignungsrecht && !einvernehmen then nein else offen

example : bewilligungMoeglich true false = nein ∧ bewilligungMoeglich true true = offen ∧ bewilligungMoeglich false false = offen := by
  decide

/-- **§ 16 Abs 2 Satz 5**: Ist der Bescheid am `tag` hinsichtlich der Höhe außer Kraft? Nur durch eine Anrufung binnen der sechs Monate
    (`SbgStrG.Enteignung.vorarbeitenGerichtRechtzeitig`; dass eine verspätete nichts bewirkt, ist **Lesart**); `anrufung` ist deren Tag,
    `none`: keine. Eine Anrufung vor der Zustellung bewirkt nichts. `none` als Ergebnis: `tag` liegt vor dem 12. 12. 1972, der
    Stammfassung des § 16 (oder die Frist wird für diese Zustellung nicht gerechnet). -/
def bescheidHoeheAusserKraft (k : Fristkalender) (zustellung : Datum) (anrufung : Option Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨1972, 12, 12⟩ then none
  else match anrufung with
  | none => some nein
  | some a =>
    if Datum.lt tag a || Datum.lt a zustellung then some nein
    else AustrianLawLean.SbgStrG.Enteignung.vorarbeitenGerichtRechtzeitig k zustellung a

/-- **Eine Anrufung nach Ablauf der sechs Monate setzt den Bescheid nicht außer Kraft.** -/
theorem gericht_nach_frist_nein (k : Fristkalender) (z a t : Datum) (htag : Datum.lt t ⟨1972, 12, 12⟩ = false)
    (ht : Datum.lt t a = false) (hz : Datum.lt a z = false)
    (h : AustrianLawLean.SbgStrG.Enteignung.vorarbeitenGerichtRechtzeitig k z a = some nein) :
    bescheidHoeheAusserKraft k z (some a) t = some nein := by
  simp [bescheidHoeheAusserKraft, ht, hz, h, htag]

example : bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some ja
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 3, 2⟩) ⟨2026, 3, 1⟩ = some nein
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 7, 13⟩) ⟨2026, 8, 1⟩ = some ja
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 1, 11⟩) ⟨2026, 8, 1⟩ = some nein
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ none ⟨2027, 1, 1⟩ = some nein
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ none ⟨1970, 1, 1⟩ = none
    ∧ bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 1, 12⟩) ⟨2026, 2, 1⟩ = some ja := by decide +kernel
example : bescheidHoeheAusserKraft {} ⟨2026, 1, 12⟩ (some ⟨2026, 7, 14⟩) ⟨2026, 8, 1⟩ = some nein :=
  gericht_nach_frist_nein _ _ _ _ (by decide) (by decide) (by decide) (by decide +kernel)

end AustrianLawLean.SbgStrG.Einmuendungen
