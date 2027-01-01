import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Schutz der Hersteller von Presseveröffentlichungen (§ 76f UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76f (`NOR40241426`).

Ergänzend gelesen: § 116 Abs 13 und Abs 18.

* **Recht:** Wer eine Presseveröffentlichung herstellt, darf die Online-Nutzung durch Dienste erlauben oder verbieten.
* **Nicht:** private Nutzer, Links, einzelne Wörter und sehr kurze Auszüge, nicht gegen Urheber oder Lizenznehmer und nicht für gemeinfreie Inhalte.
* **Dauer:** zwei Jahre nach der Veröffentlichung.

* **Geltung:** Für nach dem 5. Juni 2019 hergestellte Veröffentlichungen und Nutzungen ab 1. Jänner 2022 (§ 116 Abs 18). Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

Zitate:
* **§ 76f Abs 1 UrhG:** „Wer als Diensteanbieter auf seine Initiative sowie unter seiner redaktionellen Verantwortung und Aufsicht eine Presseveröffentlichung in analoger oder digitaler Form herstellt,
  hat das ausschließliche Recht, die Presseveröffentlichung im Ganzen oder in Teilen im Rahmen eines Dienstes der Informationsgesellschaft (§ 1 Abs. 1 Z 2 Notifikationsgesetz 1999) für die Online-Nutzung
  zu vervielfältigen und der Öffentlichkeit zur Verfügung zu stellen.“
* **§ 76f Abs 5 Satz 1 und 2 UrhG:** „Die in Abs. 1 vorgesehenen Rechte gelten nicht für die private oder nicht-kommerzielle Nutzung von Presseveröffentlichungen durch einzelne Nutzer. Der Schutz besteht
  darüber hinaus weder für das Setzen von Hyperlinks noch für die Nutzung einzelner Wörter oder sehr kurzer Auszüge, auch wenn sie Bestandteil eines gesetzten Hyperlinks sind.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §76f"` (Justiz): kein Treffer.

## Zweifel

* **Sehr kurze Auszüge:** Wann ein Auszug sehr kurz ist, ist offen und Eingabe (`Handlung.kurzerAuszug`).

## Nicht modelliert

* @nicht-modelliert 10001848/p76f/abs3/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p76f/abs4/satz2: Die Rechte der Urheber bleiben unberührt; Vorbehalt.
* @nicht-modelliert 10001848/p76f/abs6: Angemessene Beteiligung der Urheber an einer Vergütung; die Höhe ist unbestimmt und ohne Maßstab.

Mutation: der überlebende Mutant vertauscht die Summanden in `letztesJahr` und ist gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 76f UrhG: Leistungsschutz der Presseverleger, Ausnahmen, Dauer | `presseveroeffentlichung_faelle`

namespace AustrianLawLean.UrhG.Presseveroeffentlichung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UrhG (allesErfuellt)
open AustrianLawLean.UrhG.Schutzdauer (letztesJahr)

/-- § 76f Abs 2: Ist es eine Presseveröffentlichung? Sammlung vorwiegend journalistischer Werke, als Einzelausgabe unter einheitlichem Titel periodisch oder regelmäßig aktualisiert, zur Information der
    Öffentlichkeit; keine Periodika für wissenschaftliche, künstlerische oder akademische Zwecke.
    * @key 10001848/p76f/abs2/satz1
    * @key 10001848/p76f/abs2/satz2 -/
def istPresseveroeffentlichung (vorwiegendJournalistisch periodischUnterEinemTitel zurInformationDerOeffentlichkeit wissenschaftlichKuenstlerischOderAkademisch : Wertung) : Wertung :=
  allesErfuellt [vorwiegendJournalistisch, periodischUnterEinemTitel, zurInformationDerOeffentlichkeit, wissenschaftlichKuenstlerischOderAkademisch.nicht]

/-- Die Nutzung. -/
inductive Handlung where
  | hyperlink
  | einzelneWoerter
  /-- Ein Auszug; die Wertung sagt, ob er sehr kurz ist. -/
  | kurzerAuszug (sehrKurz : Wertung)
  /-- Mehr als das. -/
  | groessererTeil
  deriving DecidableEq, Repr

/-- § 76f Abs 5 Satz 2: Ist die Handlung frei? -/
def freiAlsKleinteil : Handlung → Wertung
  | .hyperlink => ja
  | .einzelneWoerter => ja
  | .kurzerAuszug s => s
  | .groessererTeil => nein

/-- § 76f Abs 4: Kann das Recht gegen diese Nutzung geltend gemacht werden? Nicht zum Nachteil eines Urhebers oder Leistungsschutzberechtigten, nicht gegen berechtigte Nutzer mit Nutzungsbewilligung,
    nicht für Werke mit abgelaufener Schutzdauer.
    * @key 10001848/p76f/abs4/satz1
    * @key 10001848/p76f/abs4/satz3
    * @key 10001848/p76f/abs4/satz4 -/
def berufungAusgeschlossen (nachteilFuerUrheber berechtigterAndererNutzer schutzfristDesWerkesAbgelaufen : Wertung) : Wertung :=
  oder (oder nachteilFuerUrheber berechtigterAndererNutzer) schutzfristDesWerkesAbgelaufen

/-- § 76f Abs 3: letztes Jahr, zwei Jahre nach der Veröffentlichung.
    * @key 10001848/p76f/abs3/satz1 -/
def presseEnde (veroeffentlichung : Nat) : Nat := letztesJahr veroeffentlichung 2

/-- § 76f Abs 1 und 5: Braucht diese Online-Nutzung eine Erlaubnis des Herstellers der Presseveröffentlichung? `hergestellt`/`genutzt`: Tag der Herstellung und der Nutzung; die Frist rechnet `jahr`
    gegen `presseEnde`. `istPresseveroeffentlichung`: Ergebnis der gleichnamigen Funktion (Abs 2). `genutzt` vor `hergestellt` ist unmöglich (`offen`). `privatOderNichtKommerziellEinzelnerNutzer`: Abs 5 Satz 1. `andereFreieNutzung`: eine freie Werknutzung der Vervielfältigung oder Zurverfügungstellung greift (Satz 3).
    * @key 10001848/p76f/abs1
    * @key 10001848/p76f/abs5/satz1
    * @key 10001848/p76f/abs5/satz2
    * @key 10001848/p76f/abs5/satz3
    * @key 10001848/p116/abs18/satz1 -/
def erlaubnisNoetig (hergestellt genutzt : Datum) (veroeffentlichungsjahr : Nat) (istPresseveroeffentlichung diensteanbieterMitRedaktion onlineNutzungInDienst privatOderNichtKommerziellEinzelnerNutzer : Wertung) (h : Handlung)
    (ausgeschlossenNachAbs4 andereFreieNutzung : Wertung) : Wertung :=
  if genutzt.lt hergestellt then Wertung.offen
  else if !(⟨2019, 6, 5⟩ : Datum).lt hergestellt || genutzt.lt ⟨2022, 1, 1⟩ || decide (presseEnde veroeffentlichungsjahr < genutzt.jahr) then nein
  else allesErfuellt [istPresseveroeffentlichung, diensteanbieterMitRedaktion, onlineNutzungInDienst, privatOderNichtKommerziellEinzelnerNutzer.nicht, (freiAlsKleinteil h).nicht, ausgeschlossenNachAbs4.nicht, andereFreieNutzung.nicht]

/-- **Link und Zeitungsartikel:** Ein Verlag von 2026 braucht für die Übernahme durch einen Dienst eine Erlaubnis, nicht für den Link, nicht privat, nicht nach Ende 2028, nicht für Altes. -/
theorem presseveroeffentlichung_faelle :
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .groessererTeil nein nein = ja ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .hyperlink nein nein = nein ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .einzelneWoerter nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein (.kurzerAuszug Wertung.offen) nein nein = Wertung.offen ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja ja .groessererTeil nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2028, 12, 31⟩ 2026 ja ja ja nein .groessererTeil nein nein = ja ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2029, 1, 1⟩ 2026 ja ja ja nein .groessererTeil nein nein = nein ∧ erlaubnisNoetig ⟨2019, 6, 5⟩ ⟨2022, 1, 1⟩ 2021 ja ja ja nein .groessererTeil nein nein = nein ∧
    erlaubnisNoetig ⟨2019, 6, 6⟩ ⟨2022, 1, 1⟩ 2021 ja ja ja nein .groessererTeil nein nein = ja ∧ erlaubnisNoetig ⟨2019, 6, 6⟩ ⟨2021, 12, 31⟩ 2021 ja ja ja nein .groessererTeil nein nein = nein ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .groessererTeil ja nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja ja nein .groessererTeil nein ja = nein ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja nein ja nein .groessererTeil nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 ja ja nein nein .groessererTeil nein nein = nein ∧
    erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 nein ja ja nein .groessererTeil nein nein = nein ∧ erlaubnisNoetig ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ 2026 Wertung.offen ja ja nein .groessererTeil nein nein = Wertung.offen ∧
    erlaubnisNoetig ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ 2027 ja ja ja nein .groessererTeil nein nein = Wertung.offen ∧
    istPresseveroeffentlichung ja ja ja nein = ja ∧ istPresseveroeffentlichung ja ja ja ja = nein ∧ istPresseveroeffentlichung nein ja ja nein = nein ∧
    berufungAusgeschlossen ja nein nein = ja ∧ berufungAusgeschlossen nein ja nein = ja ∧ berufungAusgeschlossen nein nein ja = ja ∧ berufungAusgeschlossen nein nein nein = nein := by decide +kernel

end AustrianLawLean.UrhG.Presseveroeffentlichung
