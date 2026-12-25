import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.GmbHG.Aufsichtsrat30a
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen aus BGBl. Nr. 10/1991 (Art. 23 GmbHG)

Art. 23 des Firmenbuchgesetzes (BGBl. Nr. 10/1991) regelt die Umstellung des Firmenbuchs auf automationsunterstützte Datenverarbeitung (ADV). Das Modul rechnet: das Edikt über Beginn und Umfang der Umstellung und seine Verlautbarung vor dem Beginn (Abs 1 und 3), wo Neu- und Folgeeintragungen ab dem Beginn vorzunehmen sind (Abs 2), den Abschluss der alten Blätter und die Einsicht in die alten Register (Abs 5), ab wann die in Abs 11 genannten Bestimmungen auf einen Rechtsträger anzuwenden sind (ab seiner vollständigen Übertragung) und die letzte Vorlage der Liste nach § 26 Abs 3 GmbHG im Jänner 1991 (Abs 13). Es vergleicht die Einsicht mit § 9 UGB (`UGB.FirmenbuchFuehrung`), Abs 11 mit § 30f GmbHG (`GmbHG.Aufsichtsrat30a`) und Abs 13 mit der Anmeldepflicht des § 26 Abs 1 (`GmbHG.Haftung25`). Die übrigen Absätze führt das RIS nur als Anmerkung.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 23 (`NOR12160177`).

Zitate:
* **Art. 23 GmbHG (BGBl. Nr. 10/1991):**
  * Art 23 Abs 1: „Das Gericht hat den Beginn der Umstellung des Firmenbuchs auf ADV und den nach § 28 FBG angeordneten Umfang der Umstellung mit Edikt kundzumachen.“
  * Art 23 Abs 2: „Ab diesem Zeitpunkt werden Neueintragungen nach §§ 3 ff. FBG ausschließlich in der Datenbank des Firmenbuchs (§ 29 FBG) vorgenommen, Folgeeintragungen nur dann, wenn der Rechtsträger nach § 2 FBG bereits zur Gänze in der Datenbank des Firmenbuchs eingetragen ist.“
  * Art 23 Abs 3: „Das Edikt ist vor Beginn der Umstellung im … Amtsblatt zur Wiener Zeitung … zu verlautbaren.“
  * Art 23 Abs 5 Satz 1: „Sind die aufrechten Eintragungen eines Rechtsträgers nach § 2 FBG zur Gänze in die Datenbank des Firmenbuchs übertragen, so sind die Blätter im noch nicht auf ADV umgestellten Firmenbuch bzw. in den bisher bei den Gerichten geführten Handels- und Genossenschaftsregistern durch einen entsprechenden Vermerk abzuschließen.“
  * Art 23 Abs 5 Satz 2: „Die Einsicht in diese Register ist weiterhin jedermann gestattet.“
  * Art 23 Abs 11: „Die §§ 3 bis 11, 13 Abs. 2 und 29 bis 37 FBG, die §§ 9, 13, 13a des HGB in der Fassung des Art. II dieses Bundesgesetzes, die §§ 29 Abs. 2 Z 3, 33 Abs. 1 Z 3, 91, 233 Abs. 7, 240 Abs. 1 zweiter Satz, 249 des AktG in der Fassung des Art. II dieses Bundesgesetzes, die §§ 9 Abs. 2 Z 2, 3 und 4, 12 und 30f GmbHG in der Fassung des Art. IV dieses Bundesgesetzes, die §§ 5b, 6, 24b des Gesetzes über Erwerbs- und Wirtschaftsgenossenschaften in der Fassung des Art. V dieses Bundesgesetzes, Art. 6 Nr. 7 der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich in der Fassung des Art. VII dieses Bundesgesetzes, § 38 des VAG in der Fassung des Art. X dieses Bundesgesetzes, § 55 des Gerichtsorganisationsgesetzes in der Fassung des Art. XIII dieses Bundesgesetzes sowie Art. XXII Abs. 3 dritter Satz sind auf einen Rechtsträger ab dem Zeitpunkt seiner vollständigen Übertragung (Abs. 5) anzuwenden.“
  * Art 23 Abs 13: „Die Liste nach § 26 Abs. 3 GmbHG … ist letztmalig im Jänner 1991 vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Art. 23: nicht abgefragt (Übergangsbestimmung aus BGBl. Nr. 10/1991. Das RIS führt Rechtsprechung dazu nicht unter „GmbHG Art. 23“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; eine Suche nach dem Änderungsgesetz ist nicht gemacht). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vor der vollständigen Übertragung (Abs 11):** ‚sind auf einen Rechtsträger ab dem Zeitpunkt seiner vollständigen Übertragung … anzuwenden‘ sagt ohne ‚nur‘ oder ‚erst‘ nicht, dass die Bestimmungen davor nicht gelten. Wörtlich ‚nicht geregelt‘; die Gegenlesart (erst ab der Übertragung, davor ausgeschlossen) ist eine eigene Sicht: `Lesart23_91`, beide rechnen (`anwendung23_91`); `lesarten23_91` zeigt die Abweichung.
* **‚zur Gänze in der Datenbank eingetragen‘ (Abs 2) und ‚vollständige Übertragung (Abs. 5)‘ (Abs 11):** Das Modell nimmt beides als denselben Umstand (Annahme). Folgeeintragungen in der Datenbank sind nach Abs 2 ‚nur dann‘ vorzunehmen (notwendige Bedingung); dass sie bei vollständiger Übertragung dort vorzunehmen sind, folgt aus Abs 11 (§§ 29 bis 37 FBG ab der Übertragung anzuwenden), nicht aus Abs 2 allein.
* **Edikt (Abs 1 und 3):** Beide Absätze sind Pflichten des Gerichts ohne genannte Rechtsfolge eines Verstoßes. Abs 2 knüpft an den Beginn der Umstellung, nicht an die Verlautbarung; das Modell rechnet Abs 2 ohne die Verlautbarung (`ediktGenuegt23_91` ist eine eigene Prüfung).
* **Liste vor dem Jänner 1991 (Abs 13):** ‚im Jänner 1991 vorzulegen‘ sagt nicht, ob eine frühere Vorlage genügt: `listeRechtzeitig23_91` gibt dafür `offen`.
* **Bezeichnung des Gesetzblatts:** Die Überschrift im RIS nennt ‚BGBl. I Nr. 10/1991‘, die Anmerkungen derselben Bestimmung (Abs 4) nennen ‚BGBl. Nr. 10/1991‘. Das Modul schreibt BGBl. Nr. 10/1991.

## Befunde

* **Eintragungen (`datenbank23_91_beispiele`):** Ab dem Beginn der Umstellung sind Neueintragungen in der Datenbank vorzunehmen und außerhalb ausgeschlossen; Folgeeintragungen in der Datenbank nur für einen zur Gänze eingetragenen Rechtsträger. Am Tag vor dem Beginn sagt Abs 2 nichts.
* **Edikt (`edikt23_91_beispiele`):** Das Edikt genügt, wenn es Beginn und Umfang nennt und vor dem Beginn verlautbart ist; eine Verlautbarung am Tag des Beginns ist nicht ‚vor Beginn‘.
* **Abs 11 (`anwendung23_91_beispiele`, `lesarten23_91`):** Ab dem Tag der Übertragung sind die genannten Bestimmungen anzuwenden; davor sagt Abs 11 wörtlich nichts, nach der Gegenlesart schließt er sie aus.
* **Liste (`liste23_91_beispiele`):** Die Liste für den Termin Jänner 1991 ist vorzulegen, für spätere Termine nicht mehr. Eine Vorlage am 31. Jänner 1991 ist rechtzeitig, am 1. Februar 1991 nicht.
* **Abgleich mit `UGB.FirmenbuchFuehrung` (`einsicht23_91_und_9`):** Art. 23 Abs 5 gestattet jedermann die Einsicht in die alten Register, § 9 Abs 1 UGB (`UGB.FirmenbuchFuehrung.einsichtJedermann`) in das Hauptbuch und die Urkundensammlung. Für die Datenbank sagt Art. 23 nichts; § 9 UGB deckt das Hauptbuch.
* **Abgleich mit `GmbHG.Aufsichtsrat30a` (`anmeldepflicht30f_und_23_91`):** `Aufsichtsrat30a.anmeldepflicht30f` rechnet die Pflicht zur Anmeldung einer Neubestellung ohne Rücksicht auf die Übertragung. Für einen Rechtsträger, dessen Eintragungen am 1. Juni 1992 übertragen wurden, ist § 30f in der Fassung des Art. IV am 1. Jänner 1992 nach Abs 11 wörtlich ‚nicht geregelt‘, in der Gegenlesart ausgeschlossen; ab dem 1. Juni 1992 anzuwenden.
* **Abgleich mit `GmbHG.Haftung25` (`liste23_91_und_26`):** Nach dem Jänner 1991 ist keine Liste mehr vorzulegen; die geltende Pflicht, den Übergang eines Geschäftsanteils anzumelden (`Haftung25.anmeldepflicht26`), besteht. Die beiden Module widersprechen sich nicht; ob die Anmeldepflicht 1991 an die Stelle der Liste trat, sagt Art. 23 nicht.

**Annahmen:**

* Kodierung: Pflicht oder Geltung = `besteht`; ausdrücklich ausgeschlossen (‚ausschließlich‘, ‚nur dann‘, ‚letztmalig‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘. ‚Ab diesem Zeitpunkt‘ und ‚ab dem Zeitpunkt‘ gelten ab Beginn des Tages.
* Tage als `KalenderTag`. ‚im Jänner 1991‘ ist ein Kalendermonat, keine berechnete Frist; das Modell vergleicht über `Datum.lt`. Den Fristkalender (`Grundlagen.Fristende`) benutzt es nicht: `Datum.toTag` zählt Jahre vor 2000 nicht (abgeschnitten auf 0), Wochentage und Feiertage von 1991 wären dort falsch. Der 31. Jänner 1991 war ein Donnerstag (außerhalb des Projekts nachgerechnet), eine Verschiebung stellt sich nicht.
* Den Inhalt der in Abs 11 genannten Bestimmungen und der alten Fassung des § 26 Abs 3 rechnet das Modell nicht.

## Mutationstest

Erster Lauf am 20. Dezember 2026 (`tools/mutiere.py`, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1991`): 70 Mutanten, 68 gültig, 66 getötet, 2 überlebt, 2 ungültig. Die zwei Überlebenden verschoben das Jahr des Fristendes (1990 oder 1992 statt 1991) und zeigten, dass `Datum.toTag` Jahre vor 2000 nicht zählt: Die damalige Rechnung über den Fristkalender war für 1991 falsch. Sie ist ersetzt durch den Vergleich über `Datum.lt` (`listeRechtzeitig23_91`, siehe Annahmen). Endstand (Verzeichnis `…/Uebergang1991d`): 74 Mutanten, 72 gültig, 72 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition). Definition ohne gültigen Werkzeug-Mutanten: `einsicht23_91`; deshalb bricht auch `einsicht23_91_und_9` keinen Werkzeug-Mutanten. Handmutant (Datenbank `besteht` statt ‚nicht geregelt‘): getötet von `abs5_23_91_beispiele` und `einsicht23_91_und_9`; Handmutant unter `~/scratch/gmbhg/tmp-Uebergang1991/`, ohne Protokoll im Repository.

## Nicht modelliert

* @nicht-modelliert art23/abs4: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs6: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs7: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs8: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs9: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs10: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs12: Anmerkung des RIS (Übergangsrecht zum HGB) ohne Normtext.
* @nicht-modelliert art23/abs14: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs15: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.
* @nicht-modelliert art23/abs16: Anmerkung des RIS (Übergangsrecht zur Umstellung des Handelsregisters auf das Firmenbuch) ohne Normtext.

Nicht abgebildet sind der Inhalt der in Abs 11 genannten Bestimmungen (FBG, HGB, AktG, GmbHG, Genossenschaftsgesetz, Vierte Einführungsverordnung, VAG, GOG; das FBG ist im Projekt nicht als Modul erfasst) und die frühere Fassung des § 26 Abs 3 GmbHG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 23 GmbHG (BGBl. Nr. 10/1991) | `datenbank23_91_beispiele`, `lesarten23_91`, `einsicht23_91_und_9`, `anmeldepflicht30f_und_23_91`, `liste23_91_beispiele`

namespace AustrianLawLean.GmbHG.Uebergang1991

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Edikt (Abs 1 und 3) -/

/-- **Art. 23 Abs 1 und 3:** Genügt das Edikt? Es muss den Beginn der Umstellung und ihren Umfang (§ 28 FBG) nennen (Abs 1) und vor dem Beginn verlautbart sein (`verlautbarung`, Abs 3; `none`: nicht verlautbart). Eine Verlautbarung am Tag des Beginns ist nicht ‚vor Beginn‘. Beides sind Pflichten des Gerichts ohne genannte Rechtsfolge; Abs 2 hängt nicht davon ab.
    * @key art23/abs1
    * @key art23/abs3 -/
def ediktGenuegt23_91 (beginnGenannt umfangGenannt : Bool) (verlautbarung : Option KalenderTag) (beginn : KalenderTag) : Bool :=
  beginnGenannt && umfangGenannt &&
    match verlautbarung with
    | some v => Datum.lt v.val beginn.val
    | none => false

/-! ## Eintragungen (Abs 2) -/

/-- Die Art einer Eintragung. -/
inductive Eintragung23_91 where
  /-- Neueintragung nach §§ 3 ff. FBG. -/
  | neu
  /-- Folgeeintragung. -/
  | folge
  deriving DecidableEq, Repr

/-- Wo die Eintragung vorgenommen wird. -/
inductive Ort23_91 where
  /-- In der Datenbank des Firmenbuchs (§ 29 FBG). -/
  | datenbank
  /-- Im noch nicht umgestellten Firmenbuch oder in den bisherigen Registern. -/
  | bisherigesBuch
  deriving DecidableEq, Repr

/-- **Art. 23 Abs 2 (mit Abs 11):** Ist die Eintragung der Art `e` am Tag `tag` am Ort `o` vorzunehmen, wenn die Umstellung am Tag `beginn` begann? Vor dem Beginn sagt Abs 2 nichts. Ab dem Beginn:
    * Neueintragungen ‚ausschließlich in der Datenbank‘: dort `besteht`, sonst `ausgeschlossen`.
    * Folgeeintragungen in der Datenbank ‚nur dann, wenn‘ der Rechtsträger zur Gänze eingetragen ist: sonst `ausgeschlossen`. Ist er es, `besteht` die Pflicht aus Abs 11 (§§ 29 bis 37 FBG ab der vollständigen Übertragung), nicht aus Abs 2 allein.
    * Folgeeintragungen im bisherigen Buch regelt Abs 2 nicht.
    * @key art23/abs2 -/
def datenbank23_91 (e : Eintragung23_91) (o : Ort23_91) (zurGaenzeEingetragen : Bool) (beginn tag : KalenderTag) : Ausgang :=
  if Datum.lt tag.val beginn.val then .nichtGeregelt
  else match e, o with
    | .neu, .datenbank => .besteht
    | .neu, .bisherigesBuch => .ausgeschlossen
    | .folge, .datenbank => if zurGaenzeEingetragen then .besteht else .ausgeschlossen
    | .folge, .bisherigesBuch => .nichtGeregelt

/-! ## Abschluss der alten Blätter und Einsicht (Abs 5) -/

/-- **Art. 23 Abs 5 Satz 1:** Sind die Blätter des Rechtsträgers im noch nicht umgestellten Firmenbuch bzw. in den bisherigen Handels- und Genossenschaftsregistern durch einen Vermerk abzuschließen? Wenn seine aufrechten Eintragungen zur Gänze übertragen sind: `besteht`; sonst sagt Satz 1 nichts.
    * @key art23/abs5/satz1 -/
def abschlussvermerk23_91 (zurGaenzeUebertragen : Bool) : Ausgang :=
  if zurGaenzeUebertragen then .besteht else .nichtGeregelt

/-- Ein Register, in das Einsicht verlangt wird. -/
inductive Register23_91 where
  /-- Das noch nicht auf ADV umgestellte Firmenbuch. -/
  | altesFirmenbuch
  /-- Ein bisher bei den Gerichten geführtes Handelsregister. -/
  | handelsregister
  /-- Ein bisher bei den Gerichten geführtes Genossenschaftsregister. -/
  | genossenschaftsregister
  /-- Die Datenbank des Firmenbuchs. -/
  | datenbank
  deriving DecidableEq, Repr

/-- **Art. 23 Abs 5 Satz 2:** Ist die Einsicht jedermann gestattet? In ‚diese Register‘ (die alten Register des Satzes 1) `besteht` sie ‚weiterhin‘; über die Datenbank sagt Satz 2 nichts.
    * @key art23/abs5/satz2 -/
def einsicht23_91 : Register23_91 → Ausgang
  | .datenbank => .nichtGeregelt
  | _ => .besteht

/-! ## Anwendung ab der vollständigen Übertragung (Abs 11) -/

/-- Eine Bestimmung, die Abs 11 nennen könnte. -/
inductive Vorschrift23_91 where
  /-- Ein Paragraph des FBG (Nummer, ohne Buchstaben). -/
  | fbg (p : Nat)
  /-- § 13 Abs 2 FBG. -/
  | fbg13Abs2
  /-- § 9, § 13 oder § 13a HGB in der Fassung des Art. II. -/
  | hgb9_13_13a
  /-- §§ 29 Abs 2 Z 3, 33 Abs 1 Z 3, 91, 233 Abs 7, 240 Abs 1 zweiter Satz und 249 AktG in der Fassung des Art. III (so BGBl. Nr. 10/1991 und der Art. 23 AktG; der RIS-Text des Art. 23 GmbHG schreibt ‚Art. II‘). -/
  | aktgGenannt
  /-- § 9 Abs 2 GmbHG, Ziffer `z`, in der Fassung des Art. IV. -/
  | gmbhg9Abs2 (z : Nat)
  /-- § 12 GmbHG in der Fassung des Art. IV. -/
  | gmbhg12
  /-- § 30f GmbHG in der Fassung des Art. IV. -/
  | gmbhg30f
  /-- §§ 5b, 6 und 24b des Genossenschaftsgesetzes, Art. 6 Nr. 7 der Vierten Einführungsverordnung, § 38 VAG, § 55 GOG, Art. XXII Abs 3 dritter Satz. -/
  | sonstigeGenannte
  /-- Eine andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- **Art. 23 Abs 11:** Nennt Abs 11 die Bestimmung? §§ 3 bis 11, 13 Abs 2 und 29 bis 37 FBG, die genannten Bestimmungen des HGB und AktG, § 9 Abs 2 Z 2, 3 und 4, §§ 12 und 30f GmbHG und die übrigen genannten.
    * @key art23/abs11 -/
def abs11_23_91 : Vorschrift23_91 → Bool
  | .fbg p => (3 ≤ p && p ≤ 11) || (29 ≤ p && p ≤ 37)
  | .gmbhg9Abs2 z => 2 ≤ z && z ≤ 4
  | .andere => false
  | _ => true

/-- Wie ‚ab dem Zeitpunkt seiner vollständigen Übertragung … anzuwenden‘ für die Zeit davor zu lesen ist (keine Voreinstellung). -/
inductive Lesart23_91 where
  /-- Wörtlich: Über die Zeit vor der Übertragung sagt Abs 11 nichts (‚nicht geregelt‘). -/
  | wortlaut
  /-- Gegenlesart: erst ab der Übertragung; davor sind die Bestimmungen nicht anzuwenden. -/
  | erstAbUebertragung
  deriving DecidableEq, Repr

/-- **Art. 23 Abs 11:** Ist die Bestimmung am Tag `tag` auf einen Rechtsträger anzuwenden, dessen Eintragungen am Tag `uebertragung` vollständig übertragen wurden (`none`: noch nicht)? Für die Bestimmungen des Abs 11 ab dem Tag der Übertragung `besteht`; davor nach dem Wortlaut ‚nicht geregelt‘, nach der Gegenlesart `ausgeschlossen`. Andere Bestimmungen regelt Abs 11 nicht.
    * @key art23/abs11 -/
def anwendung23_91 (l : Lesart23_91) (v : Vorschrift23_91) (uebertragung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  let davor : Ausgang := match l with
    | .wortlaut => .nichtGeregelt
    | .erstAbUebertragung => .ausgeschlossen
  if !abs11_23_91 v then .nichtGeregelt
  else match uebertragung with
    | some u => if Datum.lt tag.val u.val then davor else .besteht
    | none => davor

/-! ## Liste nach § 26 Abs 3 (Abs 13) -/

/-- **Art. 23 Abs 13:** Ist die Liste nach § 26 Abs 3 GmbHG (in der Fassung BGBl. Nr. 320/1980) zum Termin im Monat `monat` des Jahres `jahr` vorzulegen? ‚letztmalig im Jänner 1991‘: für diesen Termin `besteht` die Pflicht, für spätere ist sie `ausgeschlossen`; für frühere sagt Abs 13 nichts (sie folgt aus § 26 Abs 3 in der früheren Fassung, nicht modelliert). Ein Monat außerhalb von 1 bis 12 ist unmöglich (`none`).
    * @key art23/abs13 -/
def liste23_91 (jahr monat : Nat) : Option Ausgang :=
  if monat < 1 ∨ 12 < monat then none
  else if jahr < 1991 then some .nichtGeregelt
  else if jahr = 1991 ∧ monat = 1 then some .besteht
  else some .ausgeschlossen

/-- **Art. 23 Abs 13:** Ist die letzte Liste am Tag `vorlage` rechtzeitig ‚im Jänner 1991‘ vorgelegt? Vom 1. bis zum 31. Jänner 1991 `ja`, danach `nein`. Ob eine Vorlage vor dem Jänner 1991 genügt, sagt der Text nicht: `offen`. Der Vergleich geht über `Datum.lt`, nicht über den Fristkalender (siehe Annahmen).
    * @key art23/abs13 -/
def listeRechtzeitig23_91 (vorlage : KalenderTag) : Wertung :=
  if Datum.lt vorlage.val ⟨1991, 1, 1⟩ then .offen
  else if Datum.lt ⟨1991, 1, 31⟩ vorlage.val then .nein
  else .ja

/-! ## Sätze -/

/-- **Abs 1 und 3:** Edikt mit Beginn und Umfang, verlautbart am Tag vor dem Beginn: genügt; am Tag des Beginns, ohne Verlautbarung oder ohne Umfang oder Beginn: nicht. -/
theorem edikt23_91_beispiele :
    ediktGenuegt23_91 true true (some (kt 1991 12 31)) (kt 1992 1 1) = true ∧
    ediktGenuegt23_91 true true (some (kt 1992 1 1)) (kt 1992 1 1) = false ∧
    ediktGenuegt23_91 true true none (kt 1992 1 1) = false ∧
    ediktGenuegt23_91 true false (some (kt 1991 12 1)) (kt 1992 1 1) = false ∧
    ediktGenuegt23_91 false true (some (kt 1991 12 1)) (kt 1992 1 1) = false := by
  decide

/-- **Abs 2, beidseitig:** Beginn am 1. Juli 1991. Am 30. Juni sagt Abs 2 nichts; ab dem 1. Juli Neueintragungen nur in der Datenbank; Folgeeintragungen dort nur für einen zur Gänze eingetragenen Rechtsträger; im bisherigen Buch sagt Abs 2 nichts über Folgeeintragungen. -/
theorem datenbank23_91_beispiele :
    datenbank23_91 .neu .datenbank false (kt 1991 7 1) (kt 1991 6 30) = .nichtGeregelt ∧
    datenbank23_91 .neu .bisherigesBuch false (kt 1991 7 1) (kt 1991 6 30) = .nichtGeregelt ∧
    datenbank23_91 .neu .datenbank false (kt 1991 7 1) (kt 1991 7 1) = .besteht ∧
    datenbank23_91 .neu .bisherigesBuch false (kt 1991 7 1) (kt 1991 7 1) = .ausgeschlossen ∧
    datenbank23_91 .folge .datenbank false (kt 1991 7 1) (kt 1991 7 1) = .ausgeschlossen ∧
    datenbank23_91 .folge .datenbank true (kt 1991 7 1) (kt 1991 7 1) = .besteht ∧
    datenbank23_91 .folge .bisherigesBuch false (kt 1991 7 1) (kt 1991 7 1) = .nichtGeregelt ∧
    datenbank23_91 .folge .datenbank false (kt 1991 7 1) (kt 1991 6 30) = .nichtGeregelt := by
  decide

/-- **Abs 5:** Vermerk nach vollständiger Übertragung; Einsicht in die alten Register jedermann; über die Datenbank sagt Satz 2 nichts. -/
theorem abs5_23_91_beispiele :
    abschlussvermerk23_91 true = .besteht ∧ abschlussvermerk23_91 false = .nichtGeregelt ∧
    einsicht23_91 .altesFirmenbuch = .besteht ∧ einsicht23_91 .handelsregister = .besteht ∧
    einsicht23_91 .genossenschaftsregister = .besteht ∧ einsicht23_91 .datenbank = .nichtGeregelt := by
  decide

/-- **Abs 11, beidseitig:** Übertragung am 1. Juni 1992: am 31. Mai 1992 wörtlich ‚nicht geregelt‘, ab dem 1. Juni anzuwenden. Die Grenzen der Aufzählung: §§ 3, 11, 29 und 37 FBG genannt, §§ 2, 12, 28 und 38 nicht; § 9 Abs 2 Z 2 und 4 GmbHG genannt, Z 1 und 5 nicht. Ohne Übertragung: wörtlich ‚nicht geregelt‘. -/
theorem anwendung23_91_beispiele :
    anwendung23_91 .wortlaut .gmbhg30f (some (kt 1992 6 1)) (kt 1992 5 31) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut .gmbhg30f (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut .gmbhg30f none (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.fbg 3) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.fbg 11) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.fbg 29) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.fbg 37) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.fbg 2) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.fbg 12) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.fbg 28) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.fbg 38) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.gmbhg9Abs2 2) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.gmbhg9Abs2 4) (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut (.gmbhg9Abs2 1) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut (.gmbhg9Abs2 5) (some (kt 1992 6 1)) (kt 1992 6 1) = .nichtGeregelt ∧
    anwendung23_91 .wortlaut .fbg13Abs2 (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut .hgb9_13_13a (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut .aktgGenannt (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut .gmbhg12 (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .wortlaut .sonstigeGenannte (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    anwendung23_91 .erstAbUebertragung .andere (some (kt 1992 6 1)) (kt 1992 5 1) = .nichtGeregelt := by
  decide

/-- **Lesarten des Abs 11:** Vor der Übertragung (und ohne sie) weichen sie ab, ab ihr stimmen sie überein. -/
theorem lesarten23_91 :
    anwendung23_91 .wortlaut .gmbhg12 (some (kt 1992 6 1)) (kt 1992 5 31) = .nichtGeregelt ∧
    anwendung23_91 .erstAbUebertragung .gmbhg12 (some (kt 1992 6 1)) (kt 1992 5 31) = .ausgeschlossen ∧
    anwendung23_91 .erstAbUebertragung .gmbhg12 none (kt 1992 5 31) = .ausgeschlossen ∧
    anwendung23_91 .erstAbUebertragung .gmbhg12 (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht ∧
    (∀ (v : Vorschrift23_91) (u t : KalenderTag), Datum.lt t.val u.val = false →
      anwendung23_91 .wortlaut v (some u) t = anwendung23_91 .erstAbUebertragung v (some u) t) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro v u t h
  simp [anwendung23_91, h]

/-- **Abs 13, beidseitig:** Termin Dezember 1990: Abs 13 sagt nichts; Jänner 1991: vorzulegen; Februar 1991 und Jänner 1992: nicht mehr. Monat 0 oder 13: `none`. Vorlage am 1. und am 31. Jänner 1991 rechtzeitig, am 1. Februar 1991 und im Jänner 1992 nicht; im Dezember 1990: `offen`. -/
theorem liste23_91_beispiele :
    liste23_91 1990 12 = some .nichtGeregelt ∧ liste23_91 1991 1 = some .besteht ∧
    liste23_91 1991 2 = some .ausgeschlossen ∧ liste23_91 1992 1 = some .ausgeschlossen ∧
    liste23_91 1991 0 = none ∧ liste23_91 1991 13 = none ∧ liste23_91 1990 1 = some .nichtGeregelt ∧
    listeRechtzeitig23_91 (kt 1991 1 1) = .ja ∧
    listeRechtzeitig23_91 (kt 1991 1 31) = .ja ∧
    listeRechtzeitig23_91 (kt 1991 2 1) = .nein ∧
    listeRechtzeitig23_91 (kt 1992 1 15) = .nein ∧
    listeRechtzeitig23_91 (kt 1990 12 31) = .offen := by
  decide +kernel

/-- **Abgleich mit `UGB.FirmenbuchFuehrung` (§ 9 Abs 1 UGB):** Einsicht in die alten Register jedermann (Art. 23 Abs 5), in Hauptbuch und Urkundensammlung jedermann (§ 9 Abs 1 UGB); für die Datenbank sagt Art. 23 nichts, § 9 UGB deckt das Hauptbuch. -/
theorem einsicht23_91_und_9 :
    einsicht23_91 .handelsregister = .besteht ∧ einsicht23_91 .datenbank = .nichtGeregelt ∧
    UGB.FirmenbuchFuehrung.einsichtJedermann .hauptbuch = some true ∧
    UGB.FirmenbuchFuehrung.einsichtJedermann .urkundensammlung = some true := by
  decide

/-- **Abgleich mit `GmbHG.Aufsichtsrat30a` (§ 30f):** `anmeldepflicht30f` gibt für eine Neubestellung `besteht`, ohne Rücksicht auf die Übertragung. Nach Abs 11 ist § 30f in der Fassung des Art. IV vor der Übertragung (1. Juni 1992) wörtlich ‚nicht geregelt‘, in der Gegenlesart ausgeschlossen, ab ihr anzuwenden. -/
theorem anmeldepflicht30f_und_23_91 :
    Aufsichtsrat30a.anmeldepflicht30f .neubestellung = .besteht ∧
    anwendung23_91 .wortlaut .gmbhg30f (some (kt 1992 6 1)) (kt 1992 1 1) = .nichtGeregelt ∧
    anwendung23_91 .erstAbUebertragung .gmbhg30f (some (kt 1992 6 1)) (kt 1992 1 1) = .ausgeschlossen ∧
    anwendung23_91 .erstAbUebertragung .gmbhg30f (some (kt 1992 6 1)) (kt 1992 6 1) = .besteht := by
  decide

/-- **Abgleich mit `GmbHG.Haftung25` (§ 26 Abs 1):** Nach dem Jänner 1991 ist keine Liste nach § 26 Abs 3 in der früheren Fassung mehr vorzulegen; den Übergang eines nachgewiesenen Geschäftsanteils hat der Geschäftsführer nach der geltenden Fassung anzumelden. -/
theorem liste23_91_und_26 :
    liste23_91 1992 1 = some .ausgeschlossen ∧
    Haftung25.anmeldepflicht26 .geschaeftsfuehrer .uebergangEinesGeschaeftsanteils true = .besteht := by
  decide

end AustrianLawLean.GmbHG.Uebergang1991
