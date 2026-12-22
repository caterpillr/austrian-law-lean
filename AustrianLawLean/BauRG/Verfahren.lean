import AustrianLawLean.BauRG.Bestellung

/-!
# Baurechtsgesetz: Antragsunterlagen, Verfahrensfassung und Zustellung (§§ 13, 20, 21, Art. 39)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (Gesetzesnummer `10001732`): § 13 (`NOR40138422`), § 20 (`NOR40138423`), § 21 (`NOR40138424`), Art. 39 (`NOR40125019`); frühere Fassungen des § 13: (`NOR12023184`, 15. Juni 1912 bis 30. Juni 1990), (`NOR12035387`, bis 30. April 2011) und (`NOR40125018`, bis 30. April 2012).

Zitate:
* **§ 13 BauRG:** „Dem Ansuchen um Eintragung des Baurechtes sind Bescheinigungen der zur Vorschreibung und Eintreibung der von der Liegenschaft zu entrichtenden Steuern und sonstigen öffentlichen Abgaben berufenen Stellen darüber anzuschließen, dass keine Ansprüche bestehen, die ein Vorzugsrecht vor den im Grundbuch eingetragenen Pfandrechten genießen.“
* **§ 13 BauRG in der Stammfassung und in der Fassung BGBl. Nr. 258/1990** (`NOR12023184`, `NOR12035387`): „Der Beschluß ist den Aufgeforderten zu eigenen Handen zuzustellen.“ (in beiden gleich)
* **§ 13 BauRG in der Fassung BGBl. I Nr. 111/2010** (`NOR40125018`): „Der Beschluss ist den Aufgeforderten mit Zustellnachweis zuzustellen. Die Zustellung an einen Ersatzempfänger ist zulässig.“
* **§ 20 BauRG:** „Mit dem Vollzuge dieses Gesetzes sind Mein Minister für öffentliche Arbeiten und Meine Minister der Justiz und der Finanzen betraut.“
* **§ 21 BauRG:** „§ 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2012 tritt mit 1. Mai 2012 in Kraft und ist auf Verfahren anzuwenden, bei denen der verfahrenseinleitende Antrag nach dem 30. April 2012 gestellt wurde.“ „Die Überschrift vor § 20 tritt mit 1. Mai 2012 in Kraft.“ „§ 14 tritt mit Ablauf des 30. April 2012 außer Kraft.“
* **Art. 39 Abs 5 (BGBl. I Nr. 111/2010):** „Art. 16 (Baurechtsgesetz), Art. 27 Z 1 (§ 85 NO) und Art. 37 (WEG 2002) in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn das zuzustellende Schriftstück nach dem 30. April 2011 abgefertigt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Art. 16 ist die Änderung des § 13; die beiden anderen dort genannten Artikel betreffen andere Gesetze.

## Rechtsprechung

Abfragen „BauRG §13“, „BauRG §20“ und „BauRG §21“ (Justiz, 22. 12. 2026): je 0 Treffer; in der VwGH-Abfrage „BauRG“ (33 Treffer,
22. 12. 2026) keine Entscheidung zu §§ 13, 20 oder 21; Art. 39 nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 13 Satz 1 sagt ‚sind anzuschließen‘, ohne eine Folge für das Fehlen zu nennen; das Modell sagt nur, ob die Unterlagen dem Satz entsprechen, nicht, ob der Antrag abzuweisen ist.
* § 21 Satz 1 ordnet die neue Fassung nur für Anträge nach dem 30. April 2012 an; was für frühere gilt, sagt er nicht ausdrücklich, und § 14 tritt ohne Übergangsregel außer Kraft. Das Modell führt solche Verfahren als ‚bisherig‘ und rechnet sie nicht.

## Befunde

* **Die Bescheinigungen müssen zu keinem Anspruch und zu keinem Alter versagen (`unterlagen_beispiele`):** Eine fehlende, eine zu alte oder eine Bescheinigung mit Vorzugsansprüchen genügt, und die Unterlagen entsprechen nicht.
* **Die Zustellung wechselt mit dem Abfertigungstag (`zustellart_grenze`):** Ab 1. Mai 2011 mit Zustellnachweis, auch an Ersatzempfänger. Einen Aufforderungsbeschluss gibt es nur im bisherigen Verfahren (Antrag bis 30. April 2012).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026. Die geänderte Definition (`zustellart13`): 18 Mutanten, 16 gültig, 16 getötet, 2 ungültig. Die übrigen (Stand des Pakets): zwei Überlebende, `unterlagenEntsprechen` mit vertauschten Argumenten von `Wertung.und` (gleichwertig).

## Nicht modelliert

* @nicht-modelliert p20/t1: Vollziehungsklausel ohne Rechtsfolge für Private.
* @nicht-modelliert p21/t1/satz2: Inkrafttreten einer Überschrift, ohne Rechtsfolge.
* @nicht-modelliert art39/t1/satz1: bloße Anmerkung des RIS zu Abs. 1 bis 4a, die andere Vorschriften betreffen.
* @nicht-modelliert art39/abs5/satz2: bloße Anmerkung des RIS zu Abs. 6 bis 13.
* Das frühere Verfahren (Anmerkung im Grundbuch, Aufforderung der Abgabenorgane, § 14) für Anträge bis 30. April 2012; das Verfahren nach dem GBG.

**Annahmen:** Die Tage sind gültige Kalendertage. ‚Zeitpunkt der Antragstellung‘ (§ 13 Satz 2) und ‚verfahrenseinleitender Antrag
gestellt‘ (§ 21 Satz 1) sind der Tag des Einlangens beim Grundbuchsgericht (*Lesart* nach §§ 29 Abs 1, 93 GBG 1955); ein Postlauf
zählt nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 Satz 1, 21 BauRG, Art. 39 BGBl. I Nr. 111/2010 | `unterlagen_beispiele`, `verfahren_grenze`, `zustellart_grenze`

namespace AustrianLawLean.BauRG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauRG.Bestellung (bescheinigungAktuell)

/-- Eine Bescheinigung einer Abgabenstelle: ihr Datum und ob sie bestätigt, dass keine vorzugsberechtigten Ansprüche bestehen. -/
structure Bescheinigung where
  datum : Datum
  keineAnsprueche : Bool
  deriving DecidableEq, Repr

/-- § 13 Satz 1 und 2 je zuständiger Stelle (`none`: keine Bescheinigung dieser Stelle). Die Stellen sind vollständig aufzuzählen;
    ist keine genannt, ist es `offen`.
    @key 10001732/p13/t1/satz1 -/
def unterlagenEntsprechen (antrag : Datum) : List (Option Bescheinigung) → Wertung
  | [] => .offen
  | [none] => .nein
  | [some b] => Wertung.und (Wertung.ofBool b.keineAnsprueche) (bescheinigungAktuell b.datum antrag)
  | x :: y :: t =>
    Wertung.und (match x with
      | none => .nein
      | some b => Wertung.und (Wertung.ofBool b.keineAnsprueche) (bescheinigungAktuell b.datum antrag))
      (unterlagenEntsprechen antrag (y :: t))

/-- Welche Fassung des Verfahrens auf den Antrag angewandt wird. -/
inductive Verfahrensfassung where
  | neu
  /-- Die neue Fassung des § 13 ist nicht anzuwenden (bisheriges Verfahren, hier nicht gerechnet). -/
  | bisherig
  deriving DecidableEq, Repr

/-- § 21 Satz 1: § 13 in der Fassung BGBl. I Nr. 30/2012 gilt, wenn der Antrag nach dem 30. April 2012 gestellt wurde.
    @key 10001732/p21/t1/satz1 -/
def verfahrensfassung13 (antrag : Datum) : Verfahrensfassung :=
  if Datum.lt ⟨2012, 4, 30⟩ antrag then .neu else .bisherig

/-- § 21 Satz 3: § 14 ist bis einschließlich 30. April 2012 in Kraft. Ob er für damals anhängige Verfahren weiter gilt, sagt der
    Satz nicht.
    @key 10001732/p21/t1/satz3 -/
def p14InKraft (tag : Datum) : Bool := Datum.le tag ⟨2012, 4, 30⟩

/-- § 13 mit § 21: die Prüfung der Unterlagen nur für das neue Verfahren; sonst `none`. -/
def antragsunterlagen (antrag : Datum) (stellen : List (Option Bescheinigung)) : Option Wertung :=
  match verfahrensfassung13 antrag with
  | .neu => some (unterlagenEntsprechen antrag stellen)
  | .bisherig => none

/-- Art der Zustellung des Aufforderungsbeschlusses im bisherigen Verfahren. -/
inductive Zustellart where
  | zuEigenenHanden
  /-- Mit Zustellnachweis; Ersatzempfänger zulässig. -/
  | mitZustellnachweis
  deriving DecidableEq, Repr

/-- Art. 39 Abs 5: Die Fassung BGBl. I Nr. 111/2010 gilt, wenn das zuzustellende Schriftstück nach dem 30. April 2011 abgefertigt
    wird, sonst die vorige (wortgleich seit der Stammfassung). `antrag`: verfahrenseinleitender Antrag; `none` im neuen Verfahren
    (§ 21 Satz 1: kein Aufforderungsbeschluss) und bei einer Abfertigung vor dem Inkrafttreten des Gesetzes am 15. Juni 1912.
    @key 10001732/art39/abs5/satz1 -/
def zustellart13 (antrag abgefertigt : Datum) : Option Zustellart :=
  if verfahrensfassung13 antrag = .neu || Datum.lt abgefertigt ⟨1912, 6, 15⟩ then none
  else some (if Datum.lt ⟨2011, 4, 30⟩ abgefertigt then .mitZustellnachweis else .zuEigenenHanden)

/-! ## Sätze -/

/-- **§ 13 Sätze 1 und 2:** Alle Stellen müssen eine junge Bescheinigung ohne Ansprüche liefern; leer offen. Alter Grenztag: am
    31. März 2027 noch ja, am 1. April nein. -/
theorem unterlagen_beispiele :
    unterlagenEntsprechen ⟨2027, 3, 31⟩ [some ⟨⟨2026, 12, 31⟩, true⟩, some ⟨⟨2027, 2, 1⟩, true⟩] = .ja ∧
    unterlagenEntsprechen ⟨2027, 4, 1⟩ [some ⟨⟨2026, 12, 31⟩, true⟩, some ⟨⟨2027, 2, 1⟩, true⟩] = .nein ∧
    unterlagenEntsprechen ⟨2027, 3, 31⟩ [some ⟨⟨2027, 2, 1⟩, false⟩, some ⟨⟨2027, 2, 1⟩, true⟩] = .nein ∧
    unterlagenEntsprechen ⟨2027, 3, 31⟩ [some ⟨⟨2027, 2, 1⟩, true⟩, none] = .nein ∧
    unterlagenEntsprechen ⟨2027, 3, 31⟩ [none, some ⟨⟨2027, 2, 1⟩, true⟩] = .nein ∧
    unterlagenEntsprechen ⟨2027, 3, 31⟩ [none] = .nein ∧ unterlagenEntsprechen ⟨2027, 3, 31⟩ [] = .offen ∧
    unterlagenEntsprechen ⟨2027, 3, 1⟩ [some ⟨⟨2026, 11, 30⟩, true⟩] = .offen := by decide

/-- **§ 21 Satz 1 und 3, Grenztage:** 30. April 2012 bisherig und § 14 noch in Kraft, 1. Mai neu und außer Kraft. -/
theorem verfahren_grenze :
    verfahrensfassung13 ⟨2012, 4, 30⟩ = .bisherig ∧ verfahrensfassung13 ⟨2012, 5, 1⟩ = .neu ∧
    p14InKraft ⟨2012, 4, 30⟩ = true ∧ p14InKraft ⟨2012, 5, 1⟩ = false ∧
    antragsunterlagen ⟨2012, 4, 30⟩ [none] = none ∧ antragsunterlagen ⟨2012, 5, 1⟩ [none] = some .nein := by decide

/-- **Art. 39 Abs 5, Grenztage:** im bisherigen Verfahren 30. April 2011 zu eigenen Handen, 1. Mai mit Zustellnachweis; vor dem
    15. Juni 1912 nichts; im neuen Verfahren (Antrag ab 1. Mai 2012) kein Aufforderungsbeschluss. -/
theorem zustellart_grenze :
    zustellart13 ⟨2011, 1, 1⟩ ⟨2011, 4, 30⟩ = some .zuEigenenHanden ∧
    zustellart13 ⟨2011, 1, 1⟩ ⟨2011, 5, 1⟩ = some .mitZustellnachweis ∧
    zustellart13 ⟨1912, 6, 15⟩ ⟨1912, 6, 15⟩ = some .zuEigenenHanden ∧ zustellart13 ⟨1912, 6, 15⟩ ⟨1912, 6, 14⟩ = none ∧
    zustellart13 ⟨2012, 4, 30⟩ ⟨2012, 5, 2⟩ = some .mitZustellnachweis ∧ zustellart13 ⟨2012, 5, 1⟩ ⟨2012, 5, 2⟩ = none := by
  decide

end AustrianLawLean.BauRG.Verfahren
