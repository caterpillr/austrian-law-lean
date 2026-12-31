import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verträge der Kassen mit Ärzten, Zahnärzten und Gruppenpraxen (§§ 338 bis 343f ASVG ohne den Einzelvertrag)

Der Gesamtvertrag: wer ihn schließt, was er regeln muss (Altersgrenze, Gruppenpraxen), wann er gekündigt wird
(Primärversorgung), die Sonderverträge (Vorsorgeuntersuchungen, Arbeitsmedizin, Kieferregulierung). Den
Einzelvertrag (§ 343, § 342c) rechnet `ASVG.Einzelvertrag343`, die Streitverfahren `ASVG.Schiedskommissionen344`.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 338 (`NOR40259069`), § 340 (`NOR40211093`), § 340a (`NOR40211094`), § 341 (`NOR40259070`), § 342 (`NOR40259071`), § 342a (`NOR40259072`), § 342b (`NOR40211098`), § 342d (`NOR40211100`), § 342e (`NOR40264360`), § 343a (`NOR40211102`), § 343b (`NOR40211103`), § 343c (`NOR40211104`), § 343d (`NOR40276448`), § 343e (`NOR40211106`), § 343f (`NOR40211107`), § 349 (`NOR40265289`), § 349a (`NOR40211120`). Vorfassungen wurden nicht gelesen.

Zitate:
* **§ 338 Abs 1 Satz 2 ASVG:** „Diese Verträge bedürfen zu ihrer Rechtsgültigkeit der schriftlichen Form.“
* **§ 338 Abs 2a Satz 3 ASVG:** „Verträge die dem widersprechen, sind ungültig.“
* **§ 341 Abs 2 Satz 1 ASVG:** „Der Inhalt des Gesamtvertrages ist auch Inhalt des zwischen dem Träger der Krankenversicherung und
  dem Arzt oder der Gruppenpraxis abzuschließenden Einzelvertrages.“
* **§ 341 Abs 3 Satz 1 ASVG:** „Wird eine Planstelle des Stellenplans nach § 342 Abs. 1 Z 1 mindestens zwei Mal erfolglos
  ausgeschrieben, so können die Träger der Krankenversicherung Verträge mit zur freiberuflichen Berufsausübung berechtigten
  Ärzten und Ärztinnen zur vorübergehenden Versorgung bis zum Abschluss eines Einzelvertrages nach § 343 Abs. 1 abschließen.“
* **§ 342 Abs 1 Z 10 ASVG:** „die Festlegung einer Altersgrenze (längstens bis zur Vollendung des 70. Lebensjahres) für die
  Beendigung der Einzelverträge von Vertragsärztinnen und Vertragsärzten (persönlich haftenden
  Gesellschafterinnen/Gesellschaftern einer Vertrags-Gruppenpraxis) sowie möglicher Ausnahmen davon bei drohender ärztlicher
  Unterversorgung. Kommt keine Einigung über eine Altersgrenze zustande, so gilt das vollendete 70. Lebensjahr als
  Altersgrenze.“
* **§ 342b Abs 1 Satz 3 ASVG:** „Er kann vom Dachverband und der Österreichischen Ärztekammer zum Ende eines jeden
  Kalenderhalbjahres unter Einhaltung einer dreimonatigen Kündigungsfrist schriftlich gekündigt werden.“
* **§ 343e Abs 4 Satz 2 ASVG:** „Dies ist dann anzunehmen, wenn die Sachleistungsversorgung durch Einzelverträge auf Grund des
  Gesamtvertrages weniger als zwei Drittel des Leistungsbedarfes der Kinder und Jugendlichen abdeckt.“

## Rechtsprechung

RIS Justiz abgefragt am 29. Dezember 2026 (‚ASVG §338‘: 6 Treffer, § 341: 10 gezeigt, § 342: 9; §§ 340, 340a, 342a, 342b,
342d, 342e, 343a bis 343f: 0 Treffer). VfGH zu § 343 mit dem Suchwort Altersgrenze: 2 Treffer.
* **OGH RS0124647** (`ECLI:AT:OGH0002:2009:RS0124647`): »Ein Gesamtvertrag gemäß § 341 ASVG ist in seinem schuldrechtlichen Teil wie ein Vertrag, also nach den §§ 914f ABGB auszulegen, während sein normativer Teil nach den Grundsätzen der §§ 6 f ABGB ausgelegt werden muss.« Auslegung des Gesamtvertrags ist nicht Teil des Modells.
* **OGH RS0085447** (`ECLI:AT:OGH0002:1988:RS0085447`): Werbeverbote können Inhalt eines Gesamtvertrags sein. Nicht modelliert (Vertragsinhalt).
* **VfGH G48/10** (`ECLI:AT:VFGH:2010:G48.2010`): Zurückweisung eines Antrags gegen die Altersgrenze, weil der Antragsteller nicht
  unmittelbar betroffen war. Über die Verfassungsmäßigkeit ist damit nicht entschieden.

## Befunde

* **Ohne Einigung gilt 70** (`asvg_altersgrenze_ohne_einigung`): Die Altersgrenze im Gesamtvertrag kann früher liegen, nie
  später als das vollendete 70. Lebensjahr. Ausnahmen bei drohender Unterversorgung stehen im Gesamtvertrag, nicht im Gesetz.
* **Eine neue Planstelle erst nach zwei Ausschreibungen** (`asvg_uebergangsvertrag_ab_zwei_ausschreibungen`): Den
  vorübergehenden Vertrag ohne Auswahlverfahren kann die Kasse erst schließen, wenn die Stelle zweimal erfolglos ausgeschrieben war.

## Annahmen

* Die Altersgrenze wird in ganzen Jahren angegeben. Eine vereinbarte Grenze über 70 ist unzulässig; was dann gilt, sagt der Text
  nicht (`none`).
* Die Frist der Kündigung nach § 342b Abs 1 wird vom Zugang an gerechnet; der Kündigungstermin ist der 30. Juni oder der
  31. Dezember (Lesart des Wortes Kalenderhalbjahr).

## Nicht modelliert

* @nicht-modelliert 10008147/p338/abs1/satz1: Grundsatz (Beziehungen durch privatrechtliche Verträge), keine Rechtsfolge mit Tatbestand.
* @nicht-modelliert 10008147/p338/abs1/satz3: Veröffentlichung im Internet, Organisationspflicht des Dachverbands.
* @nicht-modelliert 10008147/p338/abs1/satz4: Konsolidierte Fassung, Organisationspflicht des Dachverbands.
* @nicht-modelliert 10008147/p338/abs2/satz1: Versorgungsauftrag an die Verträge, keine Rechtsfolge im Einzelfall.
* @nicht-modelliert 10008147/p338/abs2/satz2-3: Verweis auf Verordnungen nach dem G-ZG, Inhalt außerhalb des Gesetzes.
* @nicht-modelliert 10008147/p338/abs2/satz4: Ermächtigung, eigene Einrichtungen heranzuziehen (§ 23 ff, anderes Modul).
* @nicht-modelliert 10008147/p338/abs2/satz5: Zielvorgabe zur Anbietervielfalt ohne bestimmte Rechtsfolge.
* @nicht-modelliert 10008147/p338/abs2a/satz1-2: Großgeräteplan und seine Festlegung; die Folge des Verstoßes rechnet `vertragUngueltig`.
* @nicht-modelliert 10008147/p338/abs3: Sinngemäße Geltung für Krankenanstalten, Verweis ohne eigenen Tatbestand.
* @nicht-modelliert 10008147/p338/abs4: Ermächtigung zur Information der Vertragspartner, datenschutzrechtlich.
* @nicht-modelliert 10008147/p338/abs5: Kontrollinstrumente dürfen vertraglich nicht ausgeschlossen werden; welche, sagt das Gesetz nicht.
* @nicht-modelliert 10008147/p340: Ärzteausschüsse beraten und geben sich Geschäftsordnungen, keine Rechtsfolge für den Einzelnen.
* @nicht-modelliert 10008147/p340a: Elektronische Abrechnung nach Grundsätzen des Dachverbands, Frist 2003 abgelaufen.
* @nicht-modelliert 10008147/p341/abs1/satz1: Grundsatz (Regelung durch Gesamtverträge), in den Parteien gerechnet.
* @nicht-modelliert 10008147/p341/abs2/satz1: Der Inhalt des Gesamtvertrags ist auch Inhalt des Einzelvertrags, Geltungsanordnung ohne eigene Fallfrage.
* @nicht-modelliert 10008147/p341/abs2/satz2: Auflagen aus dem Zulassungsverfahren nach ÄrzteG und ZÄG, anderes Gesetz.
* @nicht-modelliert 10008147/p341/abs2/satz3: Abweichende Einzelregelungen über Öffnungszeiten und Honorar, Vertragsfreiheit mit Zustimmung.
* @nicht-modelliert 10008147/p341/abs3/satz2-4: Inhalt und Abweichungen des Übergangsvertrags, Vertragsinhalt.
* @nicht-modelliert 10008147/p342/abs1/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10008147/p342/abs1/z1: Gegenstand des Gesamtvertrags (Stellenplan), Vertragsinhalt.
* @nicht-modelliert 10008147/p342/abs1/z1a: Investitionsabgeltung nach Maßgabe des Vertrags, keine Höhe im Gesetz.
* @nicht-modelliert 10008147/p342/abs1/z2-9: Weitere Pflichtinhalte (Auswahl, Rechte und Pflichten, e-card, Wirtschaftlichkeit, Bescheinigungen, Chefarzt, Kündigung, Verlautbarung, Barrierefreiheit); der Vertrag bestimmt den Inhalt, nicht das Gesetz.
* @nicht-modelliert 10008147/p342/abs1a: Regionale Stellenpläne als Anlagen, Verfahrensregel.
* @nicht-modelliert 10008147/p342/abs1b: Anrechnung von Vollzeitäquivalenten auf den Stellenplan, Planungsrechnung.
* @nicht-modelliert 10008147/p342/abs2: Vergütungsformen und Ausgabenbegrenzung, Vertragsinhalt und Sollvorschrift.
* @nicht-modelliert 10008147/p342/abs2a: Acht Honorierungskriterien ohne Gewichtung, keine berechenbare Rechtsfolge.
* @nicht-modelliert 10008147/p342/abs3: Anrechnung der Primärversorgung auf den Stellenplan, Planungsrechnung.
* @nicht-modelliert 10008147/p342/abs4: Unzulässigkeit zusätzlicher Einvernehmenserfordernisse im Gesamtvertrag, Verfahrensregel der Vertragsparteien.
* @nicht-modelliert 10008147/p342a/abs1-2: Spezielle Regelungen für Gruppenpraxen (Versorgungsaufgaben, Honorar), Vertragsinhalt.
* @nicht-modelliert 10008147/p342a/abs4/satz3: Der Gruppenpraxis-Einzelvertrag folgt der schriftlichen Zusage, Vertragsinhalt.
* @nicht-modelliert 10008147/p342a/abs5/satz1-3: Sonder-Einzelverträge des Dachverbands mit Zustimmung der Kasse, Vertragsinhalt.
* @nicht-modelliert 10008147/p342b/abs1/satz1-2: Primärversorgungs-Gesamtvertrag, Parteien und Dauer, Vertragsabschluss.
* @nicht-modelliert 10008147/p342b/abs2: Gegenstände des Vertrags; die Altersgrenze rechnet `altersgrenzeJahre`.
* @nicht-modelliert 10008147/p342b/abs3: Honorierungssystem, Vertragsinhalt ohne Zahlen.
* @nicht-modelliert 10008147/p342b/abs4/satz1-4: Regionale Honorarvereinbarungen, Abschluss und Zustimmung.
* @nicht-modelliert 10008147/p342b/abs5: Inhalt der regionalen Honorarvereinbarungen (Bandbreiten, Mindestanteil), Vertragsinhalt.
* @nicht-modelliert 10008147/p342d: Turnusärzte, Gegenstand eines noch abzuschließenden Vertrags.
* @nicht-modelliert 10008147/p342e/abs1-2: Gesamtvertrag über angestellte Ärzte, Vertragsinhalt.
* @nicht-modelliert 10008147/p343a/abs1: Gesamtvertrag über Vorsorgeuntersuchungen, Zustimmungen.
* @nicht-modelliert 10008147/p343a/abs3: §§ 338 bis 351 sinngemäß, Verweis.
* @nicht-modelliert 10008147/p343b/abs1: Gesamtvertrag über arbeitsmedizinische Betreuung, Zustimmungen.
* @nicht-modelliert 10008147/p343b/abs3: §§ 338 bis 351 sinngemäß, Verweis.
* @nicht-modelliert 10008147/p343c: Richttarife für Zahnersatz und ihre Verbindlichkeit, die Höhe steht im Gesamtvertrag.
* @nicht-modelliert 10008147/p343d: Sinngemäße Geltung für Zahnärzte mit Zuständigkeiten der Zahnärztekammer, Organisation.
* @nicht-modelliert 10008147/p343e/abs1: Kieferregulierung nach Gesamtvertrag; Wirksamkeit hängt an einer im Vertrag festzusetzenden Zahl.
* @nicht-modelliert 10008147/p343e/abs2/satz1: Versorgung durch Sonder-Einzelverträge bei fehlendem Gesamtvertrag, Stichtage 2014 und 2015 abgelaufen.
* @nicht-modelliert 10008147/p343e/abs3: Ergänzende Versorgung bei maßgeblich mehr als zwei Dritteln, Vertragsabschluss.
* @nicht-modelliert 10008147/p343e/abs4/satz3-4: Kundmachung und Verfahren vor der Bundesschiedskommission.
* @nicht-modelliert 10008147/p343f: Preisbekanntgabe für Kieferregulierungen, Sollvorschrift und Veröffentlichung.
* @nicht-modelliert 10008147/p349: Gesamtverträge mit Dentisten, Psychologen, Psychotherapeuten, Krankenanstalten und anderen; sinngemäße Verweise, Vertragsabschluss.
* @nicht-modelliert 10008147/p349a: Elektronische Abrechnung der sonstigen Vertragspartner, Frist 2004 abgelaufen.
* @nicht-modelliert 10008147/p342e/abs3: Ohne anwendbaren Gesamtvertrag regelt der Einzelvertrag die Verrechnung angestellter Ärzte,
  Vertragsinhalt.

Mutationsprüfung (`tools/mutiere.py`): 120 von 121 gültigen Mutanten getötet. Gleichwertig: in `kieferVertragGekuendigt` `bedarf ≤ gedeckt` statt `<` (bei Gleichheit liefert
auch der zweite Zweig `none`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 338, 341, 342, 342a, 342b, 343a, 343e ASVG, VfGH G48/10 | `asvg_altersgrenze_ohne_einigung`, `asvg_uebergangsvertrag_ab_zwei_ausschreibungen`

namespace AustrianLawLean.ASVG.Gesamtvertrag341

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Form und Gültigkeit (§ 338) -/

/-- Warum ein Vertrag mit einem Vertragspartner nicht gilt. -/
inductive Mangel where
  /-- Die Schriftform fehlt (§ 338 Abs 1 Satz 2). -/
  | schriftform
  /-- Der Vertrag widerspricht dem Großgeräteplan (§ 338 Abs 2a Satz 3). -/
  | grossgeraeteplan
  deriving DecidableEq, Repr

/-- Der Mangel, der den Vertrag nach § 338 ungültig macht. `none`: nach diesen beiden Sätzen kein Mangel; ob der Vertrag sonst
    gilt, ist nicht gesagt.
    @key p338/abs1/satz2
    @key p338/abs2a/satz3 -/
def vertragMangel (schriftlich widersprichtGrossgeraeteplan : Bool) : Option Mangel :=
  if !schriftlich then some .schriftform
  else if widersprichtGrossgeraeteplan then some .grossgeraeteplan
  else none

example : vertragMangel false false = some .schriftform ∧ vertragMangel true true = some .grossgeraeteplan ∧
    vertragMangel true false = none := by decide

/-! ## Vertragsparteien (§§ 341, 343a, 343b, 343d, 343e) -/

/-- Welcher Gesamtvertrag gemeint ist. -/
inductive Vertragsart where
  /-- Ärzte und Gruppenpraxen (§ 341 Abs 1); `dachverbandBeschlossen`: die Konferenz hat einen bundeseinheitlichen Vertrag durch den Dachverband beschlossen. -/
  | aerzte (dachverbandBeschlossen : Bool)
  /-- Zahnärzte (§ 343d Abs 1 Z 3). -/
  | zahnaerzte
  /-- Vorsorgeuntersuchungen (§ 343a). -/
  | vorsorge
  /-- Arbeitsmedizin (§ 343b). -/
  | arbeitsmedizin
  deriving DecidableEq, Repr

/-- Wer den Gesamtvertrag auf der Seite der Sozialversicherung schließt. -/
inductive KassenSeite where
  | krankenversicherungstraeger
  | dachverband
  deriving DecidableEq, Repr

/-- § 341 Abs 1: Die Träger der Krankenversicherung schließen bundeseinheitlich mit der Österreichischen Ärztekammer ab, nach
    Beschluss der Konferenz der Dachverband; Zahnärzte (§ 343d), Vorsorge (§ 343a) und Arbeitsmedizin (§ 343b) der Dachverband.
    @key p341/abs1/satz2
    @key p341/abs1/satz3 -/
def kassenSeite : Vertragsart → KassenSeite
  | .aerzte false => .krankenversicherungstraeger
  | .aerzte true => .dachverband
  | .zahnaerzte => .dachverband
  | .vorsorge => .dachverband
  | .arbeitsmedizin => .dachverband

example : kassenSeite (.aerzte false) = .krankenversicherungstraeger ∧ kassenSeite (.aerzte true) = .dachverband ∧
    kassenSeite .zahnaerzte = .dachverband ∧ kassenSeite .vorsorge = .dachverband ∧
    kassenSeite .arbeitsmedizin = .dachverband := by decide

/-! ## Vorübergehender Vertrag (§ 341 Abs 3, 4) -/

/-- § 341 Abs 3 Satz 1: Zur vorübergehenden Versorgung kann die Kasse nach mindestens zwei erfolglosen Ausschreibungen einen
    Vertrag mit einem freiberuflich Berechtigten schließen. „kann“ ist kein Anspruch: `ja` heißt nur, dass der Abschluss erlaubt ist.
    @key p341/abs3/satz1 -/
def uebergangsvertragMoeglich (erfolgloseAusschreibungen : Nat) (freiberuflichBerechtigt : Bool) : Bool :=
  decide (2 ≤ erfolgloseAusschreibungen) && freiberuflichBerechtigt

/-- § 341 Abs 4: Für die Verträge der Unfall- und Pensionsversicherung gelten Abs 1 und 2 entsprechend, unbeschadet § 343b.
    @key p341/abs4 -/
def gesamtvertragsregelnGelten (unfallOderPensionsversicherung arbeitsmedizin : Bool) : Option Bool :=
  if !unfallOderPensionsversicherung then none else some (!arbeitsmedizin)

example : uebergangsvertragMoeglich 2 true = true ∧ uebergangsvertragMoeglich 1 true = false ∧
    uebergangsvertragMoeglich 3 false = false ∧ gesamtvertragsregelnGelten true false = some true ∧
    gesamtvertragsregelnGelten true true = some false ∧ gesamtvertragsregelnGelten false false = none := by decide

/-- Befund: Vor der zweiten erfolglosen Ausschreibung ist der vorübergehende Vertrag nicht möglich. -/
theorem asvg_uebergangsvertrag_ab_zwei_ausschreibungen (b : Bool) :
    uebergangsvertragMoeglich 1 b = false ∧ uebergangsvertragMoeglich 2 true = true := by
  cases b <;> decide

/-! ## Altersgrenze (§§ 342 Abs 1 Z 10, 342b Abs 2 Z 9) -/

/-- Die Altersgrenze in vollendeten Lebensjahren: die vereinbarte, höchstens 70; ohne Einigung 70. `none`: vereinbart ist
    mehr als 70, das lässt § 342 Abs 1 Z 10 nicht zu; welche Grenze dann gilt, sagt der Text nicht. Für Primärversorgungseinheiten
    (§ 342b Abs 2 Z 9) sagt der Text keine Obergrenze; `obergrenzeGilt` ist dann falsch.
    @key p342/abs1/z10
    @key p342b/abs2/z9 -/
def altersgrenzeJahre (vereinbart : Option Nat) (obergrenzeGilt : Bool) : Option Nat :=
  match vereinbart with
  | none => some 70
  | some n => if obergrenzeGilt && decide (70 < n) then none else some n

example : altersgrenzeJahre none true = some 70 ∧ altersgrenzeJahre (some 65) true = some 65 ∧
    altersgrenzeJahre (some 70) true = some 70 ∧ altersgrenzeJahre (some 71) true = none ∧
    altersgrenzeJahre (some 72) false = some 72 := by decide

/-- Befund: Ohne Einigung gilt das vollendete 70. Lebensjahr; eine vereinbarte Grenze bei Vertragsärzten liegt nie darüber. -/
theorem asvg_altersgrenze_ohne_einigung (n : Nat) :
    altersgrenzeJahre none true = some 70 ∧ (∀ k, altersgrenzeJahre (some n) true = some k → k ≤ 70) := by
  refine ⟨rfl, fun k h => ?_⟩
  simp only [altersgrenzeJahre, Bool.true_and] at h
  by_cases h70 : 70 < n
  · simp [h70] at h
  · simp [h70] at h
    omega

/-! ## Stellenplan ohne Einigung (§ 342 Abs 1c) -/

/-- § 342 Abs 1c: Kommt binnen sechs Monaten nach der Verordnung zum RSG keine Einigung zustande, legt die Kasse die örtliche
    Verteilung fest. `none`: die Frist läuft noch oder es gibt eine Einigung.
    @key p342/abs1c -/
def kasseLegtVerteilungFest (einigung : Bool) (monateSeitVerordnung : Nat) : Option Bool :=
  if einigung then none else if decide (6 < monateSeitVerordnung) then some true else none

example : kasseLegtVerteilungFest false 7 = some true ∧ kasseLegtVerteilungFest false 6 = none ∧
    kasseLegtVerteilungFest true 12 = none := by decide

/-! ## Änderungen in einer Gruppenpraxis (§ 342a) -/

/-- Was sich in einer Vertrags-Gruppenpraxis nach Vertragsabschluss ändert. -/
inductive Aenderung where
  /-- Ein Gesellschafter kommt dazu (Abs 3 Z 1 lit a). -/
  | aufnahme
  /-- Ein Gesellschafter scheidet unter Mitnahme der Planstelle aus (lit b). -/
  | ausscheidenMitPlanstelle
  /-- Ein Gesellschafter scheidet ohne Planstelle aus: in Abs 3 nicht genannt. -/
  | ausscheidenOhnePlanstelle
  /-- Die vertretenen Fachgebiete ändern sich (Abs 3 Z 2). -/
  | fachgebiet
  deriving DecidableEq, Repr

/-- § 342a Abs 3: Ist die vorherige Zustimmung der Gesamtvertragsparteien nötig? `none`: nicht genannt.
    @key p342a/abs3/satz1
    @key p342a/abs3/z1
    @key p342a/abs3/z2 -/
def zustimmungErforderlich : Aenderung → Option Bool
  | .aufnahme => some true
  | .ausscheidenMitPlanstelle => some true
  | .fachgebiet => some true
  | .ausscheidenOhnePlanstelle => none

example : zustimmungErforderlich .aufnahme = some true ∧ zustimmungErforderlich .ausscheidenMitPlanstelle = some true ∧
    zustimmungErforderlich .fachgebiet = some true ∧ zustimmungErforderlich .ausscheidenOhnePlanstelle = none := by decide

/-- Was mit den Einzelverträgen beim Zusammenschluss zur Gruppenpraxis geschieht. -/
inductive EinzelvertragLage where
  /-- Die bisherigen Einzelverträge erlöschen; an ihre Stelle tritt ein Gruppenpraxis-Vertrag. -/
  | erloschen
  /-- Der erloschene Einzelvertrag lebt wieder auf. -/
  | lebtAuf
  deriving DecidableEq, Repr

/-- § 342a Abs 4: Beim Zusammenschluss erlöschen die Einzelverträge; scheidet ein Gesellschafter mit seiner Planstelle aus,
    lebt sein Vertrag wieder auf. `zusammengeschlossen`: nach § 52b Abs 1 Z 2 lit a ÄrzteG oder § 26a ZÄG.
    @key p342a/abs4/satz1
    @key p342a/abs4/satz2
    @key p342a/abs4/satz4 -/
def einzelvertragLage (zusammengeschlossen ausscheidenMitPlanstelle : Bool) : Option EinzelvertragLage :=
  if !zusammengeschlossen then none
  else some (if ausscheidenMitPlanstelle then .lebtAuf else .erloschen)

example : einzelvertragLage true false = some .erloschen ∧ einzelvertragLage true true = some .lebtAuf ∧
    einzelvertragLage false true = none := by decide

/-- § 342a Abs 5 Satz 4 und 5: Wird ein Gesamtvertrag geschlossen, erlöschen die Sonder-Einzelverträge; die Gruppenpraxis hat
    dann Anspruch auf einen Einzelvertrag ohne Reihungskriterien. `none`: kein Gesamtvertrag.
    @key p342a/abs5/satz4
    @key p342a/abs5/satz5 -/
def sonderEinzelvertragErlischt (gesamtvertragGeschlossen : Bool) : Option Bool :=
  if gesamtvertragGeschlossen then some true else none

example : sonderEinzelvertragErlischt true = some true ∧ sonderEinzelvertragErlischt false = none := by decide

/-! ## Primärversorgungs-Gesamtvertrag (§ 342b) -/

/-- Kündigungstermin am Halbjahresende: 30. Juni oder 31. Dezember. -/
def halbjahresende (d : Datum) : Bool :=
  (d.monat == 6 && d.tag == 30) || (d.monat == 12 && d.tag == 31)

/-- § 342b Abs 1 Satz 3: Die Kündigung ist wirksam, wenn sie schriftlich ist, auf ein Halbjahresende lautet und mindestens drei
    Monate davor zugeht.
    @key p342b/abs1/satz3 -/
def kuendigungPvGesamtvertrag (schriftlich : Bool) (zugang ende : Datum) : Bool :=
  schriftlich && halbjahresende ende && (Datum.plusMonate zugang 3).le ende

example : kuendigungPvGesamtvertrag true ⟨2027, 3, 30⟩ ⟨2027, 6, 30⟩ = true ∧
    kuendigungPvGesamtvertrag true ⟨2027, 3, 31⟩ ⟨2027, 6, 30⟩ = true ∧
    kuendigungPvGesamtvertrag true ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    kuendigungPvGesamtvertrag true ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = true ∧
    kuendigungPvGesamtvertrag true ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    kuendigungPvGesamtvertrag false ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = false := by decide +kernel

/-- Nur der 30. Juni und der 31. Dezember sind Halbjahresenden. -/
example : halbjahresende ⟨2027, 6, 30⟩ = true ∧ halbjahresende ⟨2027, 12, 31⟩ = true ∧ halbjahresende ⟨2027, 6, 15⟩ = false ∧
    halbjahresende ⟨2027, 4, 30⟩ = false ∧ halbjahresende ⟨2027, 12, 15⟩ = false ∧ halbjahresende ⟨2027, 10, 31⟩ = false := by
  decide

/-- Wer die regionale Honorarvereinbarung kündigt. -/
inductive Kuendiger where
  /-- Österreichische Gesundheitskasse oder die Landesärztekammer (Abs 4 Satz 5). -/
  | oegkOderLandesaerztekammer
  /-- Ein Sonderversicherungsträger oder eine Betriebskrankenkasse (Satz 8). -/
  | sondertraeger
  deriving DecidableEq, Repr

/-- Für wen die Kündigung wirkt. -/
inductive Wirkung where
  /-- Nur für das Bundesland; der bundesweite Gesamtvertrag bleibt, ist dort aber nicht anwendbar. -/
  | nurBundesland
  /-- Nur für die Vertragspartner dieses Trägers im Bundesland. -/
  | nurTraeger
  deriving DecidableEq, Repr

/-- § 342b Abs 4 Satz 5 bis 8: Die Honorarvereinbarung eines Landes kann nur ÖGK oder Landesärztekammer kündigen
    (ein Sondertraeger nur seine eigene).
    @key p342b/abs4/satz5
    @key p342b/abs4/satz6
    @key p342b/abs4/satz7
    @key p342b/abs4/satz8 -/
def kuendigungswirkung : Kuendiger → Wirkung
  | .oegkOderLandesaerztekammer => .nurBundesland
  | .sondertraeger => .nurTraeger

example : kuendigungswirkung .oegkOderLandesaerztekammer = .nurBundesland ∧
    kuendigungswirkung .sondertraeger = .nurTraeger := by decide

/-- § 342b Abs 6: Bestand und Fristen eines Gesamtvertrags können nicht rechtswirksam an einen anderen gebunden werden.
    `none`: keine solche Bindung vereinbart.
    @key p342b/abs6 -/
def bindungWirksam (bindetAnAnderenVertrag : Bool) : Option Bool :=
  if bindetAnAnderenVertrag then some false else none

example : bindungWirksam true = some false ∧ bindungWirksam false = none := by decide

/-! ## Vorsorgeuntersuchungen (§ 343a Abs 2) und Arbeitsmedizin (§ 343b Abs 2) -/

/-- Lage des Arztes gegenüber dem Vorsorge-Einzelvertrag. -/
structure Vorsorge where
  /-- Die Kasse macht den Abschluss vom Kassenvertrag nach § 343 abhängig. -/
  abhaengigGemacht : Bool
  /-- Der Arzt lehnt diesen Vertrag ab. -/
  kassenvertragAbgelehnt : Bool
  /-- Der Vorsorge- oder Kassenvertrag wurde wirksam gekündigt, ist erloschen (§ 343 Abs 2) oder aufgelöst (Abs 3). -/
  vertragBeendet : Bool
  deriving DecidableEq, Repr

/-- § 343a Abs 2: Jeder freiberufliche Arzt hat Anspruch auf einen Vorsorge-Einzelvertrag; er erlischt, wenn er den geforderten
    Kassenvertrag ablehnt oder ein Vertrag beendet wurde.
    @key p343a/abs2/satz1
    @key p343a/abs2/satz2
    @key p343a/abs2/satz3
    @key p343a/abs2/satz4 -/
def vorsorgeAnspruch (v : Vorsorge) : Bool :=
  !(v.abhaengigGemacht && v.kassenvertragAbgelehnt) && !v.vertragBeendet

example : vorsorgeAnspruch ⟨false, false, false⟩ = true ∧ vorsorgeAnspruch ⟨true, false, false⟩ = true ∧
    vorsorgeAnspruch ⟨true, true, false⟩ = false ∧ vorsorgeAnspruch ⟨false, true, false⟩ = true ∧
    vorsorgeAnspruch ⟨false, false, true⟩ = false := by decide

/-- § 343b Abs 2: Für die arbeitsmedizinische Betreuung kommen nur Ärzte mit den Voraussetzungen des § 79 Abs 2 ASchG in Betracht.
    `none`: die Voraussetzungen allein begründen keinen Anspruch.
    @key p343b/abs2 -/
def arbeitsmedizinerInBetracht (erfuelltAschG79 : Bool) : Option Bool :=
  if erfuelltAschG79 then none else some false

example : arbeitsmedizinerInBetracht false = some false ∧ arbeitsmedizinerInBetracht true = none := by decide

/-! ## Kieferregulierung (§ 343e) -/

/-- § 343e Abs 4: Der Gesamtvertrag gilt als gekündigt, wenn die Einzelverträge weniger als zwei Drittel des Bedarfs abdecken
    (`bedarf`, `gedeckt` in derselben Einheit). `none`: ab zwei Dritteln sagt Abs 4 nichts; ein gedeckter Teil über dem
    Bedarf ist unmöglich.
    @key p343e/abs4/satz1
    @key p343e/abs4/satz2 -/
def kieferVertragGekuendigt (gedeckt bedarf : Nat) : Option Bool :=
  if bedarf < gedeckt then none
  else if decide (3 * gedeckt < 2 * bedarf) then some true else none

example : kieferVertragGekuendigt 66 100 = some true ∧ kieferVertragGekuendigt 67 100 = none ∧
    kieferVertragGekuendigt 2 3 = none ∧ kieferVertragGekuendigt 101 100 = none := by decide

/-- § 343e Abs 2 Satz 2: Aus bestehenden Sonder-Einzelverträgen folgt kein Anspruch auf Kostenerstattung nach § 131.
    `none`: ohne Sonder-Einzelvertrag sagt der Satz nichts.
    @key p343e/abs2/satz2 -/
def kostenerstattungSonderEinzelvertrag (sonderEinzelvertrag : Bool) : Option Bool :=
  if sonderEinzelvertrag then some false else none

example : kostenerstattungSonderEinzelvertrag true = some false ∧ kostenerstattungSonderEinzelvertrag false = none := by decide

end AustrianLawLean.ASVG.Gesamtvertrag341
