import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Mietrecht

/-!
# Weitere Kündigungsgründe, Beitritt und Grundbuchsanmerkung (§ 20 Abs 2, 4, 6 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 20 (`NOR40244831`).

Zitate:
* **§ 20 WGG:**
  * § 20 Abs 2 Satz 1 WGG: „Als weitere, die Bauvereinigung zur Kündigung berechtigende wichtige Gründe im Sinne des § 30 des Mietrechtsgesetzes sind anzusehen:“
  * § 20 Abs 2 Z 1 WGG: „ab 1. Jänner 1989, wenn für das Miet- oder sonstige Nutzungsverhältnis gemäß § 1 Abs. 2 Z 2 des Mietrechtsgesetzes auch seit dem 1. Jänner 1986 nicht dessen §§ 30 bis 36, wohl aber die §§ 19 bis 23 des Mietengesetzes anzuwenden waren, und sich der Mieter oder sonstige Nutzungsberechtigte weigert, der Erhöhung des Entgelts für die Überlassung des Gebrauches seines Miet- oder Nutzungsgegenstandes auf den Betrag zuzustimmen, der nach den Vorschriften dieses Bundesgesetzes zu entrichten wäre;“
  * § 20 Abs 2 Z 2 WGG: „ab 1. Juli 1991, wenn gemäß Schillingeröffnungsbilanzgesetz, BGBl. Nr. 190/1954, eine Baulichkeit neu zu bewerten war sowie bis zum 31. Dezember 1981 den gemäß § 58 Abs. 3 Z 2 des Mietrechtsgesetzes außer Kraft getretenen Bindungen des Zinsstoppgesetzes, BGBl. Nr. 132/1954, unterlag, und sich der Mieter oder sonstige Nutzungsberechtigte weigert, der Erhöhung des Entgeltes für die Überlassung des Gebrauches seines Miet- oder Nutzungsgegenstandes auf den Betrag zuzustimmen, der unter Anwendung des Schillingeröffnungsbilanzgesetzes und nach den Vorschriften dieses Bundesgesetzes zu entrichten wäre.“
  * § 20 Abs 4 WGG: „Eine Bauvereinigung in der Rechtsform einer Genossenschaft kann im Fall des § 12 oder § 14 des Mietrechtsgesetzes verlangen, dass die in den Nutzungsvertrag eintretende(n) Person(en) der Genossenschaft als Mitglied beitritt/beitreten.“
  * § 20 Abs 6 Satz 1 WGG: „Ist im Fall der Überlassung des Gebrauchs einer Wohnung oder einer Geschäftsräumlichkeit aus dem Titel eines Miet- oder sonstigen Nutzungsvertrages Abs. 1, mit Ausnahme dessen Z 2a, anwendbar, hat der Eigentümer (Miteigentümer, Wohnungseigentümer, Baurechtseigentümer) aus Anlass einer Eigentumsübertragung, gemäß § 20 lit. b GBG 1955, BGBl. Nr. 39, Folgendes im Grundbuch anmerken zu lassen: Bei Vermietung gelten die mietrechtlichen Bestimmungen des WGG.“
  * § 20 Abs 6 Satz 2 WGG: „Die Anmerkung darf, außer in den Fällen der §§ 131 bis 136 GBG 1955, nicht gelöscht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §20‘ (RIS Justiz, 38 Treffer, erste 10 gelesen). Zu den Absätzen 2, 4 und 6 ist keine dieser Entscheidungen einschlägig; die übrigen stehen in `WGG.Mietrecht`. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 2 Z 1 und 2 nennen Stichtage als Beginn (‚ab 1. Jänner 1989‘, ‚ab 1. Juli 1991‘); der Text sagt nicht, ob der Tag der Kündigung oder der Zustellung zählt. Das Modell nimmt den Tag der Aufkündigung.
* Abs 6 spricht von der Überlassung des Gebrauchs ‚einer Wohnung oder einer Geschäftsräumlichkeit‘, wenn ‚Abs. 1, mit Ausnahme dessen Z 2a, anwendbar‘ ist; für Z 2a sagt der Satz nichts.

## Befunde

* **Zwei weitere Kündigungsgründe (`gruende_stichtage`):** Weigerung, der Erhöhung auf das nach dem WGG geschuldete Entgelt zuzustimmen, ab den Stichtagen und nur für die beschriebenen Alt-Bestände.
* **Anmerkung bei Eigentumsübertragung (`anmerkung_faelle`):** Außer in Z 2a ist anzumerken; gelöscht werden darf nur in den Fällen der §§ 131 bis 136 GBG 1955.

**Annahmen:** Die Tatsachen zum Alt-Bestand (Mietengesetz statt MRG, Zinsstoppgesetz) sind je eine Eingabe. Der Kündigungsschutz des MRG (§§ 30 ff) und die Verfahrensfolgen stehen in `MRG.Kuendigung`.

## Nicht modelliert

@nicht-modelliert p20/abs3: Die ‚sinngemäße‘ Anwendung des § 33 Abs 2 MRG auf diese Kündigungen ist eine Wertung; § 33 Abs 2 MRG betrifft den Mietzinsrückstand (`MRG.Kuendigung.ausgang`), die Übertragung auf die verweigerte Zustimmung regelt der Satz nicht.
@nicht-modelliert p20/abs3a: Verweis auf die einstweilige Verfügung nach § 382f EO (Exekutionsordnung, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Abs 2, 4, 6 WGG | `gruende_stichtage`, `beitritt_genossenschaft`, `anmerkung_faelle`

namespace AustrianLawLean.WGG.Kuendigungsgruende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 20 Abs 2: weitere wichtige Gründe zur Kündigung -/

/-- § 20 Abs 2 Z 1: Kündigungsgrund ab 1. Jänner 1989, wenn für das Verhältnis (§ 1 Abs 2 Z 2 MRG) seit 1. Jänner 1986 nicht die
    §§ 30 bis 36 MRG, wohl aber die §§ 19 bis 23 Mietengesetz anzuwenden waren, und der Mieter die Zustimmung zur Erhöhung auf das
    nach dem WGG zu entrichtende Entgelt verweigert.

    @key p20/abs2/satz1 p20/abs2/z1 -/
def grundMietengesetzBestand (kuendigungAm : Datum) (mietengesetzStattMrg erhoehungVerweigert : Bool) : Bool :=
  Datum.le ⟨1989, 1, 1⟩ kuendigungAm && mietengesetzStattMrg && erhoehungVerweigert

/-- § 20 Abs 2 Z 2: Kündigungsgrund ab 1. Juli 1991, wenn die Baulichkeit nach dem Schillingeröffnungsbilanzgesetz neu zu bewerten
    war und bis 31. Dezember 1981 dem Zinsstoppgesetz unterlag, und der Mieter die Zustimmung zur Erhöhung auf das unter Anwendung
    dieses Gesetzes zu entrichtende Entgelt verweigert.

    @key p20/abs2/z2 -/
def grundZinsstoppBestand (kuendigungAm : Datum) (neuBewertetUndZinsstopp erhoehungVerweigert : Bool) : Bool :=
  Datum.le ⟨1991, 7, 1⟩ kuendigungAm && neuBewertetUndZinsstopp && erhoehungVerweigert

theorem gruende_stichtage :
    grundMietengesetzBestand ⟨1989, 1, 1⟩ true true = true ∧ grundMietengesetzBestand ⟨1988, 12, 31⟩ true true = false ∧
    grundMietengesetzBestand ⟨1990, 1, 1⟩ true false = false ∧ grundZinsstoppBestand ⟨1991, 7, 1⟩ true true = true ∧
    grundZinsstoppBestand ⟨1991, 6, 30⟩ true true = false := by decide

/-! ## § 20 Abs 4: Beitritt zur Genossenschaft -/

/-- § 20 Abs 4: Eine Genossenschaft kann im Fall des § 12 oder § 14 MRG den Beitritt der eintretenden Person verlangen; für andere
    Fälle und Rechtsformen sagt der Satz nichts.

    @key p20/abs4 -/
def beitrittVerlangbar (genossenschaft eintrittNach12oder14Mrg : Bool) : Wertung :=
  if genossenschaft && eintrittNach12oder14Mrg then .ja else .offen

theorem beitritt_genossenschaft :
    beitrittVerlangbar true true = .ja ∧ beitrittVerlangbar false true = .offen ∧ beitrittVerlangbar true false = .offen := by
  decide

/-! ## § 20 Abs 6: Anmerkung im Grundbuch -/

/-- § 20 Abs 6 Satz 1: Bei Eigentumsübertragung ist anzumerken, wenn Abs 1 (außer Z 2a) auf die Gebrauchsüberlassung aus einem
    Miet- oder Nutzungsvertrag anwendbar ist; sonst sagt der Satz nichts.

    @key p20/abs6/satz1 -/
def anmerkungPflicht (ueberlassungNachAbs1 eigentumsuebertragung : Bool) (lage : Mietrecht.Lage) : Wertung :=
  if ueberlassungNachAbs1 && eigentumsuebertragung && lage != .eigentumZugunstenMieter then .ja else .offen

/-- § 20 Abs 6 Satz 2: Die Anmerkung darf nicht gelöscht werden, außer in den Fällen der §§ 131 bis 136 GBG 1955 (dann entscheidet
    das GBG).

    @key p20/abs6/satz2 -/
def loeschungZulaessig (fallDer131bis136Gbg : Bool) : Wertung := if fallDer131bis136Gbg then .offen else .nein

theorem anmerkung_faelle :
    anmerkungPflicht true true .eigentumsuebergang = .ja ∧ anmerkungPflicht true true .eigentumZugunstenMieter = .offen ∧
    anmerkungPflicht false true .eigentumsuebergang = .offen ∧ anmerkungPflicht true false .eigentumsuebergang = .offen ∧
    loeschungZulaessig false = .nein ∧ loeschungZulaessig true = .offen := by decide

end AustrianLawLean.WGG.Kuendigungsgruende
