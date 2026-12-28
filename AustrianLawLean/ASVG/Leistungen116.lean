import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Leistungen der Krankenversicherung: Versicherungsfälle, Arten, Organspende, Bestattungszuschuss (§§ 116 bis 121 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 116 (`NOR40190880`), § 117
(`NOR40264343`), § 119 (`NOR12093598`), § 120 (`NOR40264344`), § 120a (`NOR40178764`), § 121 (`NOR40178765`).

Zitate:
* **§ 116 Abs 5 ASVG:** „Beim Tod des Versicherten, des sonst nach § 122 Anspruchsberechtigten oder eines Angehörigen (§ 123) kann
  durch die Satzung nach Maßgabe der finanziellen Leistungsfähigkeit des Versicherungsträgers ein Zuschuß zu den Bestattungskosten
  gewährt werden.“ „Dieser Zuschuß kann unter Bedachtnahme auf die wirtschaftlichen Verhältnisse desjenigen, der die Kosten der
  Bestattung getragen hat, bis zur Höhe von 436,04 € gezahlt werden.“
* **§ 119 ASVG:** „Die Leistungen der Krankenversicherung werden auch gewährt, wenn es sich um die Folgen eines Arbeitsunfalles
  (§§ 175 und 176) oder um eine Berufskrankheit (§ 177) handelt.“
* **§ 120 Z 1 ASVG:** „im Versicherungsfall der Krankheit mit dem Beginn der Krankheit, das ist ein regelwidriger Körper- oder
  Geisteszustand, der die Krankenbehandlung notwendig macht;“
* **§ 120 Z 2 ASVG:** „im Versicherungsfall der Arbeitsunfähigkeit infolge Krankheit mit dem Beginn der durch eine Krankheit im Sinne
  der Z. 1 herbeigeführten Arbeitsunfähigkeit;“
* **§ 120 Z 2a ASVG:** „im Versicherungsfall der Wiedereingliederung nach langem Krankenstand mit dem tatsächlichen Beginn der
  Wiedereingliederungsteilzeit nach § 13a AVRAG;“
* **§ 120a Abs 1 ASVG:** „Einer Krankheit im Sinne des § 120 Z 1 ist gleichzuhalten, wenn ein Versicherter/eine Versicherte
  (Angehöriger/Angehörige) in nicht auf Gewinn gerichteter Absicht einen Teil seines/ihres Körpers zur Übertragung in den Körper eines
  anderen Menschen spendet.“ „Der Versicherungsfall der Krankheit gilt mit dem Zeitpunkt als eingetreten, in dem die erste ärztliche
  Maßnahme gesetzt wird, die der späteren Entnahme des Körperteiles voranzugehen hat.“
* **§ 121 Abs 2 ASVG:** „Pflichtleistungen sind Leistungen, auf die ein Rechtsanspruch besteht.“ „Freiwillige Leistungen sind
  Leistungen, die auf Grund gesetzlicher oder satzungsmäßiger Vorschriften gewährt werden können, ohne daß auf sie ein Rechtsanspruch
  besteht.“
* **§ 121 Abs 3 Satz 2 ASVG:** „Durch die Satzung kann der Anspruch auf Mehrleistungen von der Erfüllung einer Wartezeit von sechs
  Monaten innerhalb der letzten zwölf Monate vor Eintritt des Versicherungsfalles abhängig gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (§ 116: 8, § 117: 12, § 120: 43 Treffer, § 121: 1; § 119 und § 120a: 0 Treffer, gesucht
als ‚ASVG §119‘ und ‚ASVG §120a‘). VwGH und VfGH nicht abgefragt.
* **OGH RS0084692** (`ECLI:AT:OGH0002:1989:RS0084692`): »Krankheit wird im sozialversicherungsrechtlichen Sinn eingeschränkt nur dann anerkannt, wenn der regelwidrige Körperzustand oder Geisteszustand auch eine Krankenbehandlung notwendig macht.«
* **OGH RS0106403** (`ECLI:AT:OGH0002:1996:RS0106403`): »Eine notwendige Krankenbehandlung und damit eine Krankheit in sozialversicherungsrechtlichem Sinn ist auch dann anzunehmen, wenn die Behandlung geeignet erscheint, eine Verschlechterung des Zustandsbildes hintanzuhalten«.
* **OGH RS0117777** (`ECLI:AT:OGH0002:2003:RS0117777`): »Die erforderliche Notwendigkeit der Krankenbehandlung ist nicht ex post durch den Erfolg einer bestimmten Methode unter Beweis zu stellen, sondern losgelöst von der tatsächlichen Krankenbehandlung ex ante.«
* **OGH RS0111539** (`ECLI:AT:OGH0002:1999:RS0111539`): »Sämtliche Leistungen daraus stehen nur zu, wenn zu diesem Zeitpunkt ein aufrechtes Versicherungsverhältnis besteht.« (Mutterschaft; zu § 122 siehe Modul `Schutzfrist122`.)
* **OGH RS0109039** (`ECLI:AT:OGH0002:1997:RS0109039`): »Zu den ersten ärztlichen Maßnahmen im Zusammenhang mit Organspenden zählen jedenfalls jene Voruntersuchungen, die klären sollen, ob ein potentieller Spender überhaupt in Betracht kommt.« (Vor § 120a; der Versicherungsfall des Spenders beginnt so früh.)
* Weitere gelesene Rechtssätze zu §§ 116 und 117 (RS0115953 Sachleistungsvorrang, RS0106769 Organisationspflicht, RS0084758
  Gesundenuntersuchung als Pflichtleistung) betreffen die Erbringung der Leistungen, nicht diese Rechenregeln.

## Annahmen

* Beträge in Cent. Der Bestattungszuschuss ist im Gesetz ein Höchstbetrag ohne Aufwertung.
* Die Angaben ‚in den letzten zwölf Monaten‘ sind volle Monate, als Zahl eingegeben.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p116/abs1: Aufgabenumschreibung ohne eigene Voraussetzung; die Leistungen stehen in §§ 117 ff.
* @nicht-modelliert 10008147/p116/abs2: Verwendung von Mitteln für Maßnahmen nach §§ 155, 156 (kann); Rahmen ohne Anspruch.
* @nicht-modelliert 10008147/p116/abs3: Mittelverwendung (Förderung von Einrichtungen und Vertragsärzten), kein Anspruch Versicherter.
* @nicht-modelliert 10008147/p116/abs4: Mittelverwendung für Forschung, kein Anspruch Versicherter.
* @nicht-modelliert 10008147/p119: Klarstellung, dass Unfallfolgen und Berufskrankheiten nicht ausgeschlossen sind; kein Modell schließt sie aus.
* @nicht-modelliert 10008147/p120/z3: Versicherungsfall der Mutterschaft, im Modul `ASVG.Wochengeld` gerechnet.
* @nicht-modelliert 10008147/p121/abs4: Anrechnung auf Wartezeiten, im Modul `ASVG.Wartezeit124` gerechnet.
-/

-- Modultabelle: §§ 116 bis 121 ASVG (Leistungen, Versicherungsfälle, Organspende, Bestattungszuschuss), OGH RS0084692, RS0106403, RS0117777 | `asvg_bestattung_nur_mit_satzung`, `asvg_freiwillig_ohne_anspruch`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Leistungen116

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 116 Abs 5: Bestattungszuschuss -/

/-- Höchstbetrag des Zuschusses in Cent (§ 116 Abs 5 Satz 2). -/
def bestattungHoechstbetrag : Nat := 43604

/-- Ergebnis: kein Zuschuss vorgesehen, oder Zuschuss nach Ermessen der Satzung bis zu einem Höchstbetrag. -/
inductive Zuschuss where
  /-- Die Satzung sieht keinen Zuschuss vor: Das Gesetz gewährt ihn nicht. -/
  | nichtVorgesehen
  /-- Unbekannt, ob die Satzung ihn vorsieht. -/
  | offen
  /-- Die Satzung sieht ihn vor: Er kann gezahlt werden, höchstens dieser Betrag in Cent. -/
  | kann (hoechstens : Nat)
  deriving DecidableEq, Repr

/-- § 116 Abs 5: Zuschuss zu den Bestattungskosten, die `getragen` Cent betragen. Er setzt voraus, dass die Satzung ihn vorsieht;
auch dann ist er ein ‚kann‘, kein Anspruch. `imKreis`: gestorben ist eine versicherte, nach § 122 anspruchsberechtigte oder
angehörige Person.
    @key 10008147/p116/abs5 -/
def bestattungszuschuss (imKreis satzung : Wertung) (getragen : Nat) : Zuschuss :=
  match und imKreis satzung with
  | ja => .kann (min getragen bestattungHoechstbetrag)
  | nein => .nichtVorgesehen
  | offen => .offen

/-- Ohne Satzung gibt es keinen Zuschuss; mit Satzung höchstens 436,04 Euro und nie mehr als die Kosten. -/
theorem asvg_bestattung_nur_mit_satzung (k : Nat) :
    bestattungszuschuss ja nein k = .nichtVorgesehen ∧ bestattungszuschuss nein ja k = .nichtVorgesehen ∧
    bestattungszuschuss ja offen k = .offen ∧ bestattungszuschuss ja ja k = .kann (min k 43604) := by
  simp [bestattungszuschuss, bestattungHoechstbetrag, und]

/-- Grenze: 436,04 Euro Kosten sind voll gedeckelt, ein Cent mehr ändert nichts. -/
example : bestattungszuschuss ja ja 43603 = .kann 43603 ∧ bestattungszuschuss ja ja 43604 = .kann 43604 ∧
    bestattungszuschuss ja ja 500000 = .kann 43604 := by decide

/-! ## § 117: die Leistungen je Versicherungsfall -/

/-- Die Versicherungsfälle und die Früherkennung (§ 117). -/
inductive Fall where
  | frueherkennung
  | krankheit
  | arbeitsunfaehigkeit
  | wiedereingliederung
  | mutterschaft
  deriving DecidableEq, Repr

/-- Die Leistungen des § 117. -/
inductive Leistung where
  | jugendlichenuntersuchung
  | vorsorgeuntersuchung
  | krankenbehandlung
  | hauskrankenpflege
  | anstaltspflege
  | krankengeld
  | rehabilitationsgeld
  | wiedereingliederungsgeld
  | beistand
  | heilmittelMutterschaft
  | pflegeMutterschaft
  | wochengeld
  deriving DecidableEq, Repr

/-- § 117: welche Leistungen aus welchem Fall gewährt werden.
    @key 10008147/p117 -/
def leistungen : Fall → List Leistung
  | .frueherkennung => [.jugendlichenuntersuchung, .vorsorgeuntersuchung]
  | .krankheit => [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege]
  | .arbeitsunfaehigkeit => [.krankengeld, .rehabilitationsgeld]
  | .wiedereingliederung => [.wiedereingliederungsgeld]
  | .mutterschaft => [.beistand, .heilmittelMutterschaft, .pflegeMutterschaft, .wochengeld]

/-- Krankengeld gibt es nur aus der Arbeitsunfähigkeit, Wochengeld nur aus der Mutterschaft. -/
theorem asvg_geldleistungen_je_fall (f : Fall) :
    ((leistungen f).contains .krankengeld = true ↔ f = .arbeitsunfaehigkeit) ∧
    ((leistungen f).contains .wochengeld = true ↔ f = .mutterschaft) := by
  cases f <;> decide

/-- Jede Leistung gehört zu genau einem Fall. -/
theorem asvg_leistung_genau_ein_fall :
    ([Fall.frueherkennung, .krankheit, .arbeitsunfaehigkeit, .wiedereingliederung, .mutterschaft].flatMap leistungen).Nodup := by
  decide

/-! ## § 120: Krankheit und Beginn der Versicherungsfälle -/

/-- § 120 Z 1 mit der Rechtsprechung: Behandlung ist notwendig, wenn sie heilen, bessern oder eine Verschlimmerung verhüten kann
(ex ante; OGH RS0117777, RS0106403). -/
def behandlungNotwendig (heilung besserung verhuetung : Wertung) : Wertung := oder heilung (oder besserung verhuetung)

/-- § 120 Z 1: Krankheit ist ein regelwidriger Zustand, der die Krankenbehandlung notwendig macht.
    @key 10008147/p120/z1
    @key 10008147/p120/t1 -/
def istKrankheit (regelwidrig notwendig : Wertung) : Wertung := und regelwidrig notwendig

/-- Ohne Regelwidrigkeit oder ohne Behandlungsbedarf keine Krankheit; die Verschlechterungsverhütung genügt. -/
theorem asvg_krankheit_beides (w : Wertung) :
    istKrankheit nein w = nein ∧ istKrankheit w nein = nein ∧
    istKrankheit ja (behandlungNotwendig nein nein ja) = ja := by
  cases w <;> decide

/-- Die Beginnzeitpunkte eines Verlaufs; `none` heißt: nicht eingetreten oder nicht bekannt. -/
structure Verlauf where
  /-- Beginn des regelwidrigen Zustands, der Behandlung notwendig macht. -/
  krankheit : Option Datum
  /-- Beginn der durch diese Krankheit herbeigeführten Arbeitsunfähigkeit. -/
  arbeitsunfaehigkeit : Option Datum
  /-- Tatsächlicher Beginn der Wiedereingliederungsteilzeit (§ 13a AVRAG). -/
  wiedereingliederung : Option Datum

/-- § 120 Z 1, 2 und 2a: Tag des Versicherungsfalls; Arbeitsunfähigkeit zählt nur mit Krankheit und nicht vor ihr.
`none` auch für Mutterschaft (§ 120 Z 3, Modul `ASVG.Wochengeld`) und für unmögliche Daten.
    @key 10008147/p120/z2
    @key 10008147/p120/z2a -/
def eintritt : Fall → Verlauf → Option Datum
  | .krankheit, v => v.krankheit
  | .arbeitsunfaehigkeit, v =>
    match v.krankheit, v.arbeitsunfaehigkeit with
    | some k, some a => if a.lt k then none else some a
    | _, _ => none
  | .wiedereingliederung, v => v.wiedereingliederung
  | _, _ => none

/-- Arbeitsunfähigkeit ohne Krankheit ist kein Versicherungsfall; eine Arbeitsunfähigkeit vor Beginn der Krankheit ist unmöglich. -/
theorem asvg_au_braucht_krankheit (a w : Option Datum) :
    eintritt .arbeitsunfaehigkeit ⟨none, a, w⟩ = none ∧
    eintritt .arbeitsunfaehigkeit ⟨some ⟨2026, 3, 2⟩, some ⟨2026, 3, 1⟩, w⟩ = none ∧
    eintritt .arbeitsunfaehigkeit ⟨some ⟨2026, 3, 2⟩, some ⟨2026, 3, 2⟩, w⟩ = some ⟨2026, 3, 2⟩ := by
  refine ⟨?_, rfl, rfl⟩
  cases a <;> rfl

/-! ## § 120a: Organspende -/

/-- § 120a Abs 1 Satz 1: Eine Spende ist einer Krankheit gleichzuhalten, wenn sie nicht auf Gewinn gerichtet ist und ein Teil des
Körpers in einen anderen Menschen übertragen wird.
    @key 10008147/p120a/abs1/satz1 -/
def spendeGleichKrankheit (teilUebertragung : Bool) (nichtAufGewinn : Wertung) : Wertung :=
  und (ofBool teilUebertragung) nichtAufGewinn

/-- Auf Gewinn gerichtete Spende und Entnahme ohne Übertragung sind nicht gleichgestellt. -/
theorem asvg_organspende_nur_unentgeltlich (w : Wertung) :
    spendeGleichKrankheit true nein = nein ∧ spendeGleichKrankheit false w = nein ∧ spendeGleichKrankheit true ja = ja := by
  cases w <;> decide

/-- Die Schritte einer Spende. -/
inductive Massnahme where
  | ersteVoruntersuchung
  | entnahme
  | nachkontrolleOTPG
  deriving DecidableEq, Repr

/-- § 120a Abs 1 Satz 2 und 3: Der Versicherungsfall beginnt mit der ersten ärztlichen Maßnahme vor der Entnahme und umfasst auch die
Nachkontrolle nach § 9 OTPG.
    @key 10008147/p120a/abs1/satz2
    @key 10008147/p120a/abs1/satz3 -/
def spendeUmfasst (ersteMassnahme tag : Datum) (m : Massnahme) : Bool :=
  match m with
  | .ersteVoruntersuchung => ersteMassnahme.le tag
  | .entnahme => ersteMassnahme.le tag
  | .nachkontrolleOTPG => ersteMassnahme.le tag

/-- Alle drei Schritte fallen in den Fall, sobald die erste Maßnahme gesetzt ist, auch die Nachkontrolle; davor noch nicht. -/
theorem asvg_organspende_nachkontrolle (m : Massnahme) :
    spendeUmfasst ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ m = true ∧ spendeUmfasst ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ m = true ∧
    spendeUmfasst ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ m = false := by
  cases m <;> decide

/-- § 120a Abs 2: In grenzüberschreitenden Fällen ohne vorgesehene Erstattung durch den ausländischen Träger erbringt der Träger der
Empfängerin oder des Empfängers die notwendigen Sachleistungen für die spendende Person wie für eigene Versicherte. `none`: diese
Regel greift nicht (Erstattung nach Unionsrecht, Abkommen oder ausländischem Recht ist vorgesehen).
    @key 10008147/p120a/abs2 -/
def traegerDesEmpfaengers (grenzueberschreitend : Bool) (unionsrecht abkommen auslaendischesRecht : Bool) : Option Bool :=
  if grenzueberschreitend && !(unionsrecht || abkommen || auslaendischesRecht) then some true else none

/-- Der Träger des Empfängers springt nur ein, wenn keine der drei Quellen eine Erstattung vorsieht. -/
theorem asvg_spende_ausland_nur_ohne_erstattung (u a r : Bool) :
    (traegerDesEmpfaengers true u a r = some true ↔ u = false ∧ a = false ∧ r = false) ∧
    traegerDesEmpfaengers false u a r = none := by
  cases u <;> cases a <;> cases r <;> decide

/-! ## § 121: Pflichtleistungen, Mehrleistungen, freiwillige Leistungen -/

/-- § 121 Abs 1: die Arten der Leistungen. -/
inductive Art where
  | mindestleistung
  | mehrleistung
  | freiwillig
  deriving DecidableEq, Repr

/-- § 121 Abs 2: Pflichtleistungen (gesetzliche Mindestleistungen und satzungsmäßige Mehrleistungen) haben einen Rechtsanspruch,
freiwillige Leistungen keinen.
    @key 10008147/p121/abs1
    @key 10008147/p121/abs2 -/
def rechtsanspruch : Art → Bool
  | .mindestleistung => true
  | .mehrleistung => true
  | .freiwillig => false

/-- Kein Rechtsanspruch auf freiwillige Leistungen. -/
theorem asvg_freiwillig_ohne_anspruch (a : Art) : rechtsanspruch a = false ↔ a = .freiwillig := by
  cases a <;> decide

/-- § 121 Abs 3: Eine Mehrleistung gibt es nur, soweit die Satzung sie vorsieht; hängt sie nach der Satzung an einer Wartezeit, sind
sechs Monate in den letzten zwölf nötig. `none`: mehr als zwölf Monate in zwölf gibt es nicht.
    @key 10008147/p121/abs3 -/
def mehrleistung (satzungSiehtVor wartezeitVerlangt : Bool) (monateIn12 : Nat) : Option Bool :=
  if 12 < monateIn12 then none
  else some (satzungSiehtVor && (!wartezeitVerlangt || decide (6 ≤ monateIn12)))

/-- Grenze: fünf Monate reichen nicht, sechs schon; ohne Satzung nie. -/
theorem asvg_mehrleistung_sechs_monate (m : Nat) :
    mehrleistung true true 5 = some false ∧ mehrleistung true true 6 = some true ∧
    mehrleistung true false 0 = some true ∧ mehrleistung false false 12 = some false ∧
    mehrleistung false true m ≠ some true ∧ mehrleistung true true 13 = none := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, by decide⟩
  unfold mehrleistung
  split <;> simp

/-! ## Weitere Grenzfälle -/

example : leistungen .frueherkennung = [.jugendlichenuntersuchung, .vorsorgeuntersuchung] ∧
    leistungen .krankheit = [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege] ∧
    leistungen .arbeitsunfaehigkeit = [.krankengeld, .rehabilitationsgeld] ∧
    leistungen .wiedereingliederung = [.wiedereingliederungsgeld] ∧
    leistungen .mutterschaft = [.beistand, .heilmittelMutterschaft, .pflegeMutterschaft, .wochengeld] := by decide

end AustrianLawLean.ASVG.Leistungen116
