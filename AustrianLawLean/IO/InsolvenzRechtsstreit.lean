import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Klagen vor dem Insolvenzgericht (§§ 262 bis 265 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 262 (`NOR40118054`), § 263 (`NOR40118055`), § 264 (`NOR40194584`), § 265 (`NOR40236999`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Klagen, die unmittelbar aus dem Insolvenzverfahren kommen (§ 63a), und der Ort des Insolvenzgerichts (§ 63) in `IO.Insolvenzgericht`, Klage gegen eine bestrittene Forderung (§§ 110 bis 112) in `IO.Pruefungsklage`, Haftung des Verwalters (§ 81) in `IO.InsolvenzverwalterPflichten`, Regeln für das Insolvenzverfahren selbst (§§ 252 bis 261) in `IO.InsolvenzVerfahrensregeln`.

* **§ 262:** Einige Klagen „können“ vor das Insolvenzgericht gebracht werden: um Sachen, die jemand anderem gehören oder verpfändet sind (Aussonderung, Absonderung), um Masseforderungen, wegen Fehlern des Verwalters und anderer Beteiligter, aus einer Haftungszusage für die Fortführung.
* **§ 262 Z 3:** Klagen wegen „pflichtwidrigem Verhalten“ gehen auch nach dem Ende des Insolvenzverfahrens noch dorthin.
* **§ 263:** Es entscheidet immer ein einzelner Richter. Es gelten die Regeln für Bezirksgerichte, außer die Klage gehörte „auch sonst“ vor ein Landesgericht. Die Sonderregeln des Insolvenzverfahrens gelten nicht.
* **§ 264:** Fragt das Gericht den Europäischen Gerichtshof, steht das Verfahren deswegen nicht still.
* **§ 265:** Insolvenzsachen und die Klagen dazu bekommt an jedem Gericht nur eine Abteilung. Mehrere gibt es nur, wenn eine „bereits ausgelastet ist“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 262 0/5, § 263 0/1, §§ 264, 265 je 0/0 (zur KO §§ 178, 179 KO, §§ 9a, 10 IEG); VwGH und VfGH je 0. Alle Rechtssätze dazu gelesen, dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO). Im Volltext gelesen: 7 Ob 152/15a, 8 Ob 42/24w.

* **OGH 8 Ob 42/24w** (2024, nebenbei gesagt): Bei einem Wahlgerichtsstand sucht sich der Kläger das Gericht aus, »und nicht dem Beklagten« steht die Wahl zu; das gilt »gleichermaßen auf den Gerichtsstand nach § 262 Z 3 IO«.
* **OGH 7 Ob 152/15a** (2015): Eine Klage wegen Fehlern eines Insolvenzverwalters könnte auch vor das Handelsgericht Wien gebracht werden.
* **OGH 5 Ob 309/86, RS0005737** (zur KO, 1986): Verfahren außer Streitsachen gehören nicht vor das Insolvenzgericht, etwa die Aufteilung nach einer Scheidung.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: §§ 261 bis 263 entsprechen den alten §§ 177 bis 179 KO, §§ 264 und 265 kommen aus dem Insolvenzrechtseinführungsgesetz.

## Befunde

* **Den Verwalter auch später noch dort klagen** (`io_klage_wahl`): Das Insolvenzgericht bleibt zuständig, wenn der Konkurs längst vorbei ist.
* **Im Prozess ist vieles anders als im Insolvenzverfahren** (`io_klage_regeln`): Wer gewinnt, bekommt seine Kosten ersetzt, und eine versäumte Frist kann man mit Wiedereinsetzung retten.

## Auslegung

* **Klagen nach Z 1, 2 und 4 nach dem Ende des Verfahrens:** Nur Z 3 sagt, dass es auf ein laufendes Verfahren nicht ankommt. Für die anderen ist das Modell dann `offen`.
* **Das andere Gericht bleibt möglich:** `klagen` sagt nur, ob der Kläger das Insolvenzgericht wählen kann. Er kann auch das sonst zuständige Gericht nehmen.

## Zeitlicher Bereich

* §§ 262 und 263 gelten auch für Verfahren, die am 30. Juni 2010 schon liefen (§ 273 Abs 8, `NOR40118062`). § 264 steht seit 1. August 2017 in dieser Fassung. § 265 nennt seit 17. Juli 2021 auch Restrukturierungsverfahren (§ 283 Abs 2, `NOR40237003`).

## Nicht modelliert

* Welches Gericht sonst zuständig wäre, Gerichtsstandsvereinbarungen, Klagen im Ausland, Anfechtungsklagen (§ 43).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 262, 263, 264, 265 IO (Klagen vor dem Insolvenzgericht, Einzelrichter, Verteilung der Geschäfte), OGH 8 Ob 42/24w, 7 Ob 152/15a, RS0005737 | `io_klage_wahl`, `io_klage_regeln`, `io_insolvenzabteilung`

namespace AustrianLawLean.IO.InsolvenzRechtsstreit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wahl des Gerichts (§ 262) -/

/-- Worum es im Verfahren geht. -/
inductive Anspruch where
  /-- Eine Sache in der Masse gehört jemand anderem oder ist ihm verpfändet. -/
  | aussonderungOderAbsonderung
  /-- Eine Masseforderung. -/
  | masseforderung
  /-- Schaden durch pflichtwidriges Verhalten des Verwalters, eines Mitglieds des Gläubigerausschusses, eines Sachverständigen oder Treuhänders. -/
  | pflichtwidrigkeit
  /-- Jemand hat zugesagt, für Nachteile der Insolvenzgläubiger zu haften, wenn das Unternehmen nicht geschlossen wird. -/
  | haftungszusage
  /-- Etwas anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 262: Kann der Kläger deshalb vor das Insolvenzgericht gehen? `klage`: Die Sache wird mit Klage geltend gemacht, nicht außer Streit. `anhaengig`: Das Insolvenzverfahren läuft noch.
    * @key p262/t1
    * @key p262/z1
    * @key p262/z2
    * @key p262/z3
    * @key p262/z4 -/
def Anspruch.klagen (a : Anspruch) (klage anhaengig : Bool) : Ausgang :=
  if !klage || a = .anderer then .nichtGeregelt else if anhaengig || a = .pflichtwidrigkeit then .besteht else .offen

/-- Den Verwalter kann man auch nach dem Ende des Konkurses beim Insolvenzgericht klagen. Die Aufteilung nach einer Scheidung ist keine Klage. -/
theorem io_klage_wahl :
    let alle : List Anspruch := [.aussonderungOderAbsonderung, .masseforderung, .pflichtwidrigkeit, .haftungszusage, .anderer]
    alle.map (·.klagen true true) = [.besteht, .besteht, .besteht, .besteht, .nichtGeregelt] ∧ alle.map (·.klagen true false) = [.offen, .offen, .besteht, .offen, .nichtGeregelt] ∧ Anspruch.aussonderungOderAbsonderung.klagen false true = .nichtGeregelt := by
  decide

/-! ## Regeln für den Prozess (§ 263) -/

/-- Was im Prozess gelten soll. -/
inductive Regel where
  /-- Ein einzelner Richter entscheidet, auch bei hohem Streitwert. -/
  | einzelrichter
  /-- Die Regeln für das Verfahren vor den Bezirksgerichten. `sonstLandesgericht`: Die Klage gehörte nach ihrem Wert oder ihrer Art auch ohne § 262 vor einen Gerichtshof. -/
  | bezirksgericht (sonstLandesgericht : Wertung)
  /-- Eine Sonderregel des Insolvenzverfahrens (§§ 252 bis 261), etwa: kein Kostenersatz, keine Wiedereinsetzung. -/
  | insolvenzverfahren
  deriving DecidableEq, Repr

/-- § 263: Gilt die Regel in erster Instanz?
    * @key p263/t1
    * @key p263/z1
    * @key p263/z2
    * @key p263/z3 -/
def Regel.gilt : Regel → Ausgang
  | .einzelrichter => .besteht
  | .bezirksgericht sonst => befugnis sonst.nicht
  | .insolvenzverfahren => .ausgeschlossen

/-- Eine kleine Klage läuft wie vor dem Bezirksgericht, eine große wie vor dem Landesgericht, aber mit einem Richter. -/
theorem io_klage_regeln :
    Regel.einzelrichter.gilt = .besteht ∧ (Regel.bezirksgericht .nein).gilt = .besteht ∧ (Regel.bezirksgericht .ja).gilt = .ausgeschlossen ∧ (Regel.bezirksgericht .offen).gilt = .offen ∧ Regel.insolvenzverfahren.gilt = .ausgeschlossen := by
  decide

/-! ## Wer im Gericht zuständig ist (§ 265) -/

/-- Wonach die Fälle auf mehrere Abteilungen verteilt werden. -/
inductive Schluessel where
  /-- Nach dem Namen des Schuldners oder nach Gebieten. -/
  | nameOderGebiet
  /-- Nach der Art des Verfahrens: Konkurs hier, Sanierung dort. -/
  | verfahrensart
  /-- Klagen zu einem Insolvenzverfahren kommen zu einer anderen Abteilung als die übrigen Klagen zu demselben Schuldner. -/
  | klagenGetrennt
  deriving DecidableEq, Repr

/-- § 265 Abs 1 und 2: Darf ein Gericht mehrere Insolvenzabteilungen mit diesem Schlüssel haben? `ausgelastet`: Eine Abteilung allein ist mit diesen Sachen voll beschäftigt.
    * @key p265/abs1
    * @key p265/abs2
    * @nicht-modelliert p264/abs1: Vorabentscheidungsersuchen ohne aufschiebende Wirkung.
    * @nicht-modelliert p265/abs3: Beibehalten der Verteilung.
    * @nicht-modelliert p265/abs4: Gerichte zweiter Instanz. -/
def mehrereAbteilungen (ausgelastet : Wertung) (s : Schluessel) : Ausgang := if s = .nameOderGebiet then befugnis ausgelastet else .ausgeschlossen

/-- Nach Buchstaben aufteilen geht, wenn eine Abteilung nicht reicht. Konkurs und Sanierung trennen geht nie. -/
theorem io_insolvenzabteilung :
    mehrereAbteilungen .ja .nameOderGebiet = .besteht ∧ mehrereAbteilungen .nein .nameOderGebiet = .ausgeschlossen ∧ mehrereAbteilungen .offen .nameOderGebiet = .offen ∧ mehrereAbteilungen .ja .verfahrensart = .ausgeschlossen ∧ mehrereAbteilungen .ja .klagenGetrennt = .ausgeschlossen := by
  decide

end AustrianLawLean.IO.InsolvenzRechtsstreit
