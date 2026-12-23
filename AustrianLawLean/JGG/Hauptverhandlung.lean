import AustrianLawLean.JGG.Geltung

/-!
# Bewährungshelfer, Abwesenheit und Öffentlichkeit in Jugendstrafsachen (§§ 40 bis 42 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 40 (`NOR40093035`), § 41 (`NOR12034465`), § 42 (`NOR40177406`).

Als frühere Fassungen gelesen (historisch): § 40 `NOR12034464`; § 42 `NOR40016961`.

Zitate:
* **§ 40 JGG 1988** (`NOR40093035`):
  * § 40: „Ist dem Beschuldigten bereits ein Bewährungshelfer bestellt, so hat dieser das Recht, an den in § 49 Z 10 StPO genannten Beweisaufnahmen und Verhandlungen teilzunehmen und dort gehört zu werden.“
* **§ 41 JGG 1988** (`NOR12034465`):
  * § 41 Abs 1: „Das Gericht kann anordnen, daß ein jugendlicher Beschuldigter während einzelner Erörterungen in der Hauptverhandlung, von denen ein nachteiliger Einfluß auf ihn zu befürchten ist, den Verhandlungssaal zu verlassen hat.“
  * § 41 Abs 2 Satz 1: „Haben sich während der Abwesenheit des Beschuldigten neue Verdachtsgründe gegen ihn ergeben, so ist er darüber nach seiner Rückkehr, jedenfalls aber vor Schluß des Beweisverfahrens, bei sonstiger Nichtigkeit zu vernehmen.“
  * § 41 Abs 2 Satz 2: „Die übrigen in seiner Abwesenheit gepflogenen Erörterungen sind ihm nur mitzuteilen, soweit es zur Wahrung seiner Interessen im Strafverfahren erforderlich ist.“
* **§ 42 JGG 1988** (`NOR40177406`):
  * § 42 Abs 1: „Die Öffentlichkeit der Hauptverhandlung ist von Amts wegen oder auf Antrag auch auszuschließen, wenn das im Interesse des Jugendlichen geboten ist.“
  * § 42 Abs 2: „Neben den im § 230 StPO genannten Personen können im Falle eines Ausschlusses der Öffentlichkeit auch der gesetzliche Vertreter des Jugendlichen, die Erziehungsberechtigten, ein dem Jugendlichen bestellter Bewährungshelfer sowie Vertreter des Kinder- und Jugendhilfeträgers, der Jugendgerichtshilfe und der Bewährungshilfe der Hauptverhandlung beiwohnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 23. Dezember 2026 in den Entscheidungstexten (Justiz, VfGH, VwGH) nach ‚§ N JGG‘ gesucht: § 41 ohne Treffer, § 42 drei Treffer in der Justiz (zwei davon zur Rechtslage vor 1989). Unter der Norm (Justiz): § 40 und § 41 ohne Treffer, § 42 zwei Rechtssätze.

* **OGH RS0087061** (13Os95/89): Wer den Ausschluss der Öffentlichkeit nach § 42 beantragt, muss darlegen, warum er im Interesse des Jugendlichen geboten ist, sofern das nicht offenkundig ist. Das betrifft die Begründung des Antrags; das Modell nimmt die Beurteilung ‚geboten‘ als Eingabe.
* **OGH RS0087062** (14Os158/94): Unterbleibt der Ausschluss und hat sich die angeklagte Person im Wesentlichen leugnend verantwortet, ist ein nachteiliger Einfluss auf die Entscheidung (§ 281 Abs 3 StPO) nicht erkennbar. Das betrifft die Nichtigkeit, die hier nicht gerechnet wird.
* **OGH 13Os94/12s**: Für § 42 Abs 1 ist der Zeitpunkt der Hauptverhandlung maßgebend; bei einer damals 23 Jahre alten Person war die Sondernorm nicht anzuwenden.


## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 40 verweist auf § 49 Z 10 StPO; die Ziffer steht heute in § 49 Abs 1 Z 10 StPO, seit § 49 Absätze hat. Inhaltlich sind die genannten Beweisaufnahmen und Verhandlungen eindeutig: Hauptverhandlung, kontradiktorische Vernehmung und Tatrekonstruktion.
* § 41 Abs 2 Satz 1 droht Nichtigkeit nur für die unterbliebene Vernehmung an, nicht für die Mitteilung der übrigen Erörterungen (Satz 2).

## Annahmen

* §§ 40, 42 gelten nach § 46a Abs 2 auch für Taten vor dem 21. Geburtstag (`Geltung.jugendOderJunge`); bei Älteren zur Zeit der Handlung ist das Ergebnis offen. § 41 nennt nur jugendliche Beschuldigte.

## Nicht modelliert

* § 40 vor 1. Jänner 1989; § 42 vor dem 1. Juli 2001 (Stammfassung nicht gelesen); die Ausschlussgründe des § 229 StPO (siehe `StPO.OeffentlichkeitHauptverhandlung`) und die Nichtigkeit eines unterbliebenen Ausschlusses.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41, 42 JGG 1988, §§ 49, 230 StPO, OGH RS0087061 | `jggBewaehrungshelfer_faelle`, `jggAusschluss_beiwohnen`

namespace AustrianLawLean.JGG.Hauptverhandlung

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/-! ## § 40: Mitwirkung des Bewährungshelfers -/

/-- Anlass, an dem der Bewährungshelfer teilnehmen möchte. -/
inductive Termin40 where
  | hauptverhandlung
  | kontradiktorischeVernehmung
  | tatrekonstruktion
  | sonstiger
  deriving DecidableEq, Repr

/-- § 40: Hat ein bereits bestellter Bewährungshelfer das Recht, an diesem Termin teilzunehmen und dort gehört zu werden? Bis 2007 nur an der Hauptverhandlung (`NOR12034464`); seit 1. Jänner 2008 an den Beweisaufnahmen und Verhandlungen des § 49 Z 10 StPO. `false`: § 40 gibt das Recht nicht. `none`: vor dem 1. Jänner 1989.
    @key p40/t1 -/
def bewaehrungshelferRecht40 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (bereitsBestellt : Bool) (termin : Termin40) : Option (Jgg Bool) :=
  if !gilt .stammfassung tag then none
  else some (Jgg.aus (if gilt .bgbl19_2001 tag then jugendOderJunge .p40 alterBeiTat alterBeiHandlung tag else jugendBeiHandlung tag alterBeiHandlung)
    (bereitsBestellt && (match termin with
      | .hauptverhandlung => true
      | .kontradiktorischeVernehmung | .tatrekonstruktion => gilt .bgbl93_2007 tag
      | .sonstiger => false)))

/-- **Satz (§ 40):** Nur bei bereits bestelltem Bewährungshelfer; seit 2008 auch bei kontradiktorischer Vernehmung; vor 1989 keine Antwort. -/
theorem jggBewaehrungshelfer_faelle :
    bewaehrungshelferRecht40 16 (some 16) ⟨2024, 1, 1⟩ true .tatrekonstruktion = some (.geregelt true) ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨2024, 1, 1⟩ false .hauptverhandlung = some (.geregelt false) ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨2007, 12, 31⟩ true .kontradiktorischeVernehmung = some (.geregelt false) ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨2008, 1, 1⟩ true .kontradiktorischeVernehmung = some (.geregelt true) ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨2007, 12, 31⟩ true .hauptverhandlung = some (.geregelt true) ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨2024, 1, 1⟩ true .sonstiger = some (.geregelt false) ∧
    bewaehrungshelferRecht40 19 (some 19) ⟨2024, 1, 1⟩ true .hauptverhandlung = some (.geregelt true) ∧
    bewaehrungshelferRecht40 19 (some 19) ⟨2000, 1, 1⟩ true .hauptverhandlung = some .nichtGeregelt ∧
    bewaehrungshelferRecht40 16 (some 16) ⟨1988, 12, 31⟩ true .hauptverhandlung = none := by
  decide

/-! ## § 41: Verhandlung in vorübergehender Abwesenheit -/

/-- Ergebnis für jugendliche Beschuldigte am Tag der Handlung (§ 41 gilt seit der Stammfassung). -/
def jugendlicherBeschuldigter41 {α : Type} (alterBeiHandlung : Option Nat) (tag : Datum) (wert : α) : Option (Jgg α) :=
  if !gilt .stammfassung tag then none else some (Jgg.aus (jugendBeiHandlung tag alterBeiHandlung) wert)

/-- § 41 Abs 1: Darf das Gericht anordnen, dass die oder der Jugendliche während einzelner Erörterungen den Saal verlässt? Ermessen (‚kann‘), Voraussetzung ist ein zu befürchtender nachteiliger Einfluss.
    @key p41/abs1 -/
def abwesenheitAnordenbar41 (alterBeiHandlung : Option Nat) (tag : Datum) (nachteiligerEinflussBefuerchtet : Wertung) : Option (Jgg Wertung) :=
  jugendlicherBeschuldigter41 alterBeiHandlung tag nachteiligerEinflussBefuerchtet

/-- § 41 Abs 2 Satz 1: Ist die oder der Jugendliche nach der Rückkehr, jedenfalls vor Schluss des Beweisverfahrens, zu vernehmen? Wenn sich während der Abwesenheit neue Verdachtsgründe ergeben haben.
    @key p41/abs2/satz1 -/
def vernehmungNachRueckkehr41 (alterBeiHandlung : Option Nat) (tag : Datum) (neueVerdachtsgruende : Bool) : Option (Jgg Bool) :=
  jugendlicherBeschuldigter41 alterBeiHandlung tag neueVerdachtsgruende

/-- § 41 Abs 2 Satz 1 (‚bei sonstiger Nichtigkeit‘): Liegt die Nichtigkeit vor? Neue Verdachtsgründe und keine Vernehmung darüber vor Schluss des Beweisverfahrens.
    @key p41/abs2/satz1 -/
def nichtigkeit41 (alterBeiHandlung : Option Nat) (tag : Datum) (neueVerdachtsgruende vorSchlussDesBeweisverfahrensVernommen : Bool) : Option (Jgg Bool) :=
  jugendlicherBeschuldigter41 alterBeiHandlung tag (neueVerdachtsgruende && !vorSchlussDesBeweisverfahrensVernommen)

/-- § 41 Abs 2 Satz 2: Sind die übrigen Erörterungen aus der Abwesenheit mitzuteilen? Nur, soweit zur Wahrung der Interessen erforderlich; der Teil, für den das zutrifft, ist mitzuteilen.
    @key p41/abs2/satz2 -/
def mitteilung41 (alterBeiHandlung : Option Nat) (tag : Datum) (erforderlichZurWahrungDerInteressen : Wertung) : Option (Jgg Wertung) :=
  jugendlicherBeschuldigter41 alterBeiHandlung tag erforderlichZurWahrungDerInteressen

/-- **Sätze (§ 41):** Nichtigkeit nur ohne Vernehmung; Erwachsene nicht erfasst; unklares Alter gilt als jugendlich (§ 1 Abs 2). -/
theorem jggAbwesenheit41_faelle :
    abwesenheitAnordenbar41 (some 16) ⟨2024, 1, 1⟩ .offen = some (.geregelt .offen) ∧
    abwesenheitAnordenbar41 (some 16) ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧
    vernehmungNachRueckkehr41 (some 16) ⟨2024, 1, 1⟩ true = some (.geregelt true) ∧
    vernehmungNachRueckkehr41 (some 16) ⟨2024, 1, 1⟩ false = some (.geregelt false) ∧
    nichtigkeit41 (some 16) ⟨2024, 1, 1⟩ true false = some (.geregelt true) ∧
    nichtigkeit41 (some 16) ⟨2024, 1, 1⟩ true true = some (.geregelt false) ∧
    nichtigkeit41 (some 16) ⟨2024, 1, 1⟩ false false = some (.geregelt false) ∧
    nichtigkeit41 (some 19) ⟨2024, 1, 1⟩ true false = some .nichtGeregelt ∧
    nichtigkeit41 none ⟨2024, 1, 1⟩ true false = some (.geregelt true) ∧
    mitteilung41 (some 16) ⟨2024, 1, 1⟩ .nein = some (.geregelt .nein) ∧
    mitteilung41 (some 16) ⟨1988, 12, 31⟩ .ja = none := by
  decide

/-! ## § 42: Öffentlichkeit der Hauptverhandlung -/

/-- Persönlicher Bereich des § 42 samt § 46a Abs 2 (seit 1. Juli 2001). -/
def bereich42 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) : Wertung :=
  jugendOderJunge .p42 alterBeiTat alterBeiHandlung tag

/-- § 42 Abs 1: Ist die Öffentlichkeit (von Amts wegen oder auf Antrag) auszuschließen? Pflicht, wenn das im Interesse der oder des Jugendlichen geboten ist; neben den Gründen des § 229 StPO (‚auch‘). `.nein`: nach § 42 nicht; andere Gründe bleiben. `none`: vor dem 1. Juli 2001.
    @key p42/abs1 -/
def oeffentlichkeitAuszuschliessen42 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (imInteresseGeboten : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl19_2001 tag then none
  else some (Jgg.aus (bereich42 alterBeiTat alterBeiHandlung tag) imInteresseGeboten)

/-- Wer beim Ausschluss der Öffentlichkeit anwesend sein möchte. -/
inductive Anwesender where
  /-- Die in § 230 StPO genannten Personen (Richterinnen und Richter, Staatsanwaltschaft, Anwärter, Praktikanten, Personen nach § 48 Abs 1 Z 5 StPO, bis zu drei Vertrauenspersonen). -/
  | personNach230
  | gesetzlicherVertreter
  | erziehungsberechtigter
  | bestellterBewaehrungshelfer
  | vertreterKinderUndJugendhilfe
  | vertreterJugendgerichtshilfe
  | vertreterBewaehrungshilfe
  | sonstige
  deriving DecidableEq, Repr

/-- § 42 Abs 2: Darf die Person der Hauptverhandlung beiwohnen, wenn die Öffentlichkeit ausgeschlossen ist? Die Personen des § 230 StPO und die in Abs 2 genannten; sonst `false`: § 42 Abs 2 gibt das Recht nicht. Seit 1. Juli 2001 (Fassung `NOR40016961` mit ‚Jugendwohlfahrtsträger‘, seit 2016 ‚Kinder- und Jugendhilfeträger‘).
    @key p42/abs2 -/
def darfBeiwohnen42 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (person : Anwesender) : Option (Jgg Bool) :=
  if !gilt .bgbl19_2001 tag then none
  else some (Jgg.aus (bereich42 alterBeiTat alterBeiHandlung tag) (decide (person ≠ .sonstige)))

/-- **Sätze (§ 42):** Ausschluss nur bei gebotenem Interesse; Vertreter der Kinder- und Jugendhilfe ja, andere nicht; vor Juli 2001 keine Antwort. -/
theorem jggAusschluss_beiwohnen :
    oeffentlichkeitAuszuschliessen42 17 (some 17) ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧
    oeffentlichkeitAuszuschliessen42 17 (some 17) ⟨2024, 1, 1⟩ .nein = some (.geregelt .nein) ∧
    oeffentlichkeitAuszuschliessen42 19 (some 19) ⟨2024, 1, 1⟩ .offen = some (.geregelt .offen) ∧
    oeffentlichkeitAuszuschliessen42 25 (some 25) ⟨2024, 1, 1⟩ .ja = some .nichtGeregelt ∧
    darfBeiwohnen42 17 (some 17) ⟨2024, 1, 1⟩ .gesetzlicherVertreter = some (.geregelt true) ∧
    darfBeiwohnen42 17 (some 17) ⟨2024, 1, 1⟩ .erziehungsberechtigter = some (.geregelt true) ∧
    darfBeiwohnen42 17 (some 17) ⟨2024, 1, 1⟩ .personNach230 = some (.geregelt true) ∧
    darfBeiwohnen42 17 (some 17) ⟨2024, 1, 1⟩ .sonstige = some (.geregelt false) ∧
    darfBeiwohnen42 17 (some 17) ⟨2001, 6, 30⟩ .erziehungsberechtigter = none ∧
    oeffentlichkeitAuszuschliessen42 17 (some 17) ⟨2001, 6, 30⟩ .ja = none := by
  decide

end AustrianLawLean.JGG.Hauptverhandlung
