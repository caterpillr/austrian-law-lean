import AustrianLawLean.ASVG.Berufskrankheitenliste
import AustrianLawLean.BKUVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# B-KUVG Unfallversicherung: Aufgaben, Leistungen, Versicherungsfall, gleichgestellte Unfälle, Berufskrankheiten, Sonderregeln (§§ 87 bis 89, 91, 92, 117 bis 117b)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 87 (`NOR40211561`), § 88 (`NOR12095568`), § 89 (`NOR12095569`), § 91 (`NOR12116108`), § 92 (`NOR12116109`), § 117 (`NOR40211637`),
§ 117a (`NOR40211638`), § 117b (`NOR40211639`).

Ergänzend gelesen: Anlage 1 ASVG in der Fassung bis 29. Februar 2024 (`NOR40146969`, historisch) zu den in § 92 Abs 2 genannten laufenden Nummern.

Zitate:
* **§ 89:** „bei Berufskrankheiten mit dem Beginn der Krankheit (§ 53 Abs. 1 Z. 1) oder, wenn dies für den Versicherten günstiger ist, mit dem Beginn der Minderung der Erwerbsfähigkeit (§ 101).“
* **§ 91 Abs 1 Z 4:** „beim Besuch beruflicher Schulungs(Fortbildungs)kurse, soweit dieser Besuch geeignet ist, das berufliche Fortkommen des Versicherten zu fördern.“
* **§ 91 Abs 3:** „Die Bestimmungen des § 90 Abs. 2 Z. 1 und Abs. 3 sind entsprechend anzuwenden.“
* **§ 92 Abs 1 Satz 2:** „Hautkrankheiten gelten nur dann als Berufskrankheiten, wenn und solange sie zur Aufgabe schädigender Tätigkeiten zwingen.“
* **§ 92 Abs 2:** „mit Ausnahme der unter den laufenden Nummern 25, 29, 30 und 34 bis 36 genannten Krankheiten“
* **§ 117:** „Für die nach § 1 Abs. 1 Z 25 bis 37 Versicherten sind abweichend von den §§ 87 bis 116 die Bestimmungen des Dritten Teiles des Allgemeinen Sozialversicherungsgesetzes sowie § 108g ASVG anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz, Rechtssätze) abgefragt zu §§ 91 (3 Treffer) und 92 (8 Treffer); §§ 87 bis 89, 117 bis 117b nicht mit der richtigen Normbezeichnung abgefragt; VwGH nicht abgefragt.
Gelesen sind die Rechtssatztexte, nicht die Entscheidungen.
* OGH RS0103498 (ECLI:AT:OGH0002:1996:RS0103498), zu § 91 Abs 1 Z 1: »§ 91 Abs 1 Z 1 B-KUVG dehnt den Versicherungsschutz für Personen, die als Dienstnehmer unfallversichert sind, auf Tätigkeiten aus, die sie außerberuflich, aber doch in mittelbarem Zusammenhang mit ihrer versicherungspflichtigen Beschäftigung als Mitglied einer gesetzlichen Vertretung des Personals oder sonst in Angelegenheiten der Personalvertretung ausüben.«
* OGH RS0103499 (ECLI:AT:OGH0002:1996:RS0103499): »Die Heimfahrt von einer Veranstaltung, in deren Vordergrund eindeutig private Geselligkeit und nicht die Ausübung von Aufgaben der Personalvertretung stand, steht nicht unter Versicherungsschutz.« Deshalb ist bei `gleichgestellt91` die private Geselligkeit eine eigene Eingabe.
* OGH RS0084390 (ECLI:AT:OGH0002:1988:RS0084390), zu § 92 Abs 3: »Die Anerkennung auch anderer Krankheiten als der bereits in Anlage 1 zum ASVG erfaßten ist nur durch den Träger der Unfallversicherung möglich.«
* OGH RS0054077 (ECLI:AT:OGH0002:1988:RS0054077): verfassungsrechtlich unbedenklich, dass eine Krankheit nur bei manchen Berufsgruppen Berufskrankheit ist (zur Unternehmensspalte).
* OGH RS0107509, RS0084381, RS0086031 (ECLI:AT:OGH0002:1988:RS0086031), RS0120384, RS0132324, RW0000567 (zweite Instanz): Einzelfälle und Verfahrensfragen zu Anlage 1 und zum Einzelfall; nicht eigens gerechnet.

## Spannungen

### § 92 Abs 2 verweist auf laufende Nummern, die es in der Anlage 1 ASVG nicht mehr gibt

**Art:** Novelle
**Wortlaut:** „mit Ausnahme der unter den laufenden Nummern 25, 29, 30 und 34 bis 36 genannten Krankheiten“
**Rechtsprechung:** Keine Entscheidung gefunden (Rechtssätze zu § 92, OGH).
**Modell:** Die Anlage 1 ASVG ist seit 1. März 2024 in Kapitel gegliedert (Nummern wie 2.1). Ob die Ausnahme für die früher so gezählten Krankheiten weiter gilt, ist offen: `berufskrankheitAbs2` gibt für sie weder ja noch nein. Siehe die Fehlerseite zu § 92 Abs 2.

### § 92 Abs 3 nennt ein Ministerium, das es nicht mehr gibt

**Art:** Novelle
**Wortlaut:** „diese Feststellung bedarf zu ihrer Wirksamkeit der Zustimmung des Bundesministeriums für soziale Verwaltung.“
**Rechtsprechung:** nicht abgefragt.
**Modell:** Das Ministerium heißt heute anders; `berufskrankheitEinzelfall` fragt nach der Zustimmung des zuständigen Bundesministeriums.

## Befunde

* **Für ÖBB- und ähnliche Bedienstete (§ 1 Abs 1 Z 25 bis 37) gilt in der Unfallversicherung das ASVG (`bkuvg_117_asvg`).**
* **Unfälle bei der Personalvertretung, bei Dienstprüfungskursen und förderlichen Schulungen sind Dienstunfällen gleichgestellt (`bkuvg_91_kurse`).**
* **Für eine Berufskrankheit ist die Krankheit aus der Anlage 1 zum ASVG nötig, die Verursachung durch den Dienst und die Voraussetzungen der Liste (`bkuvg_92_liste`).**

## Annahmen

* Der Wortlaut des § 92 Abs 1 nennt nur das Dienstverhältnis, nicht die Funktion (anders § 90 Abs 1). Für Funktionsträger bleibt die Verursachung durch die Funktion eine Eingabe des Aufrufers, ohne eigene Aussage.
* Der Personenkreis der Funktionen sind die nach diesem Gesetz Unfallversicherten; für § 1 Abs 1 Z 25 bis 37 antworten sie `offen` oder `none` (§ 117).
* Ob jemand unfallversichert ist (§§ 1 und 3), ist nicht Teil dieser Funktionen (`BKUVG.Pflichtversicherung.unfallversichert`).
* Örtlicher, zeitlicher und ursächlicher Zusammenhang, Förderlichkeit eines Kurses und Verursachung sind Wertungen des Aufrufers.
* § 91 Abs 3: Ob der Weg zum gleichgestellten Anlass nach § 90 Abs 2 Z 1 geschützt ist, ist eine Wertung des Aufrufers.
* Bei Anlage 1 wird die heutige Nummerierung verwendet (`ASVG.Berufskrankheitenliste`).

## Nicht modelliert

* @nicht-modelliert 10008215/p87/abs1: Aufgabenbeschreibung der Unfallversicherung; die einzelnen Leistungen und Pflichten regeln die folgenden Paragraphen, eine eigene Rechtsfolge folgt nicht.
* @nicht-modelliert 10008215/p87/abs2: Begriffsbestimmung und Ziel der Rehabilitation ohne eigenen Anspruch; die Maßnahmen regeln §§ 96 bis 100.
* @nicht-modelliert 10008215/p117a/t1: Organisationsvorschrift (Präventionsbeirat) ohne Rechtsfolge für Versicherte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87 bis 89, 91, 92, 117 bis 117b B-KUVG (Leistungen, Versicherungsfall, gleichgestellte Unfälle, Berufskrankheit) | `bkuvg_117_asvg`, `bkuvg_91_kurse`, `bkuvg_92_liste`, `bkuvg_92_abs2`, `bkuvg_117b_erhoehung`

namespace AustrianLawLean.BKUVG.UvAllgemein

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)

/-! ## Welches Recht gilt (§ 117) -/

/-- Welches Leistungsrecht der Unfallversicherung gilt. -/
inductive Regime where
  /-- §§ 87 bis 116 dieses Gesetzes. -/
  | dieses
  /-- § 117: der Dritte Teil des ASVG und § 108g ASVG. -/
  | asvgDritterTeil
  deriving DecidableEq, Repr

/-- § 117: Für die nach § 1 Abs 1 Z 25 bis 37 Versicherten gilt das ASVG.
    @key p117/t1 -/
def regime : Nr → Regime
  | .z n => if 25 ≤ n ∧ n ≤ 37 then .asvgDritterTeil else .dieses
  | .z34ab | .z34c => .asvgDritterTeil
  | _ => .dieses

/-- Befund: Z 24 und Z 38 folgen diesem Gesetz, Z 25, 37 und 34 dem ASVG (beide Enden der Spanne). -/
theorem bkuvg_117_asvg :
    regime (.z 24) = .dieses ∧ regime (.z 25) = .asvgDritterTeil ∧ regime (.z 37) = .asvgDritterTeil ∧
    regime (.z 38) = .dieses ∧ regime .z34ab = .asvgDritterTeil ∧ regime .z34c = .asvgDritterTeil ∧
    regime (.z 1) = .dieses ∧ regime .abs6 = .dieses := by decide

/-- Beantwortet eine Frage nur für die Personen, für die dieses Gesetz gilt; sonst `offen`. -/
def fuerDiesesGesetz (nr : Nr) (w : Wertung) : Wertung := if regime nr = .dieses then w else offen

/-! ## Leistungen (§ 88) -/

/-- Die Leistungen der Unfallversicherung nach § 88, mit den Paragraphen. -/
inductive Leistung where
  | unfallheilbehandlung
  | rehabilitation
  | hilfsmittel
  | versehrtenrente
  | versehrtengeld
  | witwenbeihilfe
  | bestattungskostenTeilersatz
  | hinterbliebenenrenten
  deriving DecidableEq, Repr

/-- § 88: Bei körperlicher Schädigung (`tod := false`) und bei Tod (`tod := true`) durch Dienstunfall oder Berufskrankheit. Die Leistungen sind die des
    § 88; ob ihre eigenen Voraussetzungen vorliegen, sagen die genannten Paragraphen.
    @key p88/t1/satz1 @key p88/z1/satz1 @key p88/z1/lita @key p88/z1/litb @key p88/z1/litc @key p88/z1/litd @key p88/z1/lite
    @key p88/z1/litf @key p88/z2/satz1 @key p88/z2/lita @key p88/z2/litb -/
def leistungen (nr : Nr) (tod : Bool) : Option (List Leistung) :=
  if regime nr ≠ .dieses then none
  else if tod then some [.bestattungskostenTeilersatz, .hinterbliebenenrenten]
  else some [.unfallheilbehandlung, .rehabilitation, .hilfsmittel, .versehrtenrente, .versehrtengeld, .witwenbeihilfe]

/-- Befund (ausgewiesen: entfaltet die Definition): Bei Tod gibt es Teilersatz und Hinterbliebenenrenten, sonst die sechs Leistungen der Z 1; für ÖBB-Bedienstete gibt
    das Modell nichts aus. -/
theorem bkuvg_88_leistungen :
    leistungen (.z 1) true = some [.bestattungskostenTeilersatz, .hinterbliebenenrenten] ∧
    leistungen (.z 1) false = some [.unfallheilbehandlung, .rehabilitation, .hilfsmittel, .versehrtenrente, .versehrtengeld, .witwenbeihilfe] ∧
    leistungen (.z 25) false = none := by decide

/-! ## Eintritt des Versicherungsfalles (§ 89) -/

/-- Art des Versicherungsfalles. -/
inductive Fallart where
  /-- Dienstunfall: mit dem Unfallereignis. -/
  | dienstunfall (unfall : Datum)
  /-- Berufskrankheit: Beginn der Krankheit; Beginn der Minderung der Erwerbsfähigkeit (§ 101); ist dieser für die versicherte Person günstiger? -/
  | berufskrankheit (krankheitsbeginn minderungsbeginn : Datum) (minderungGuenstiger : Wertung)

/-- § 89: Wann der Versicherungsfall als eingetreten gilt. `none`, wenn die Günstigkeit offen ist oder das ASVG gilt.
    @key p89/t1/satz1 @key p89/z1 @key p89/z2 -/
def eintritt (nr : Nr) : Fallart → Option Datum
  | .dienstunfall u => if regime nr = .dieses then some u else none
  | .berufskrankheit k m g =>
    if regime nr ≠ .dieses then none
    else match g with
      | .ja => some m
      | .nein => some k
      | .offen => none

/-- Befund (ausgewiesen: entfaltet die Definition): Beim Dienstunfall der Unfalltag; bei der Berufskrankheit der Krankheitsbeginn, außer der
    Beginn der Minderung ist günstiger. -/
theorem bkuvg_89_eintritt :
    eintritt (.z 1) (.dienstunfall ⟨2027, 3, 4⟩) = some ⟨2027, 3, 4⟩ ∧
    eintritt (.z 1) (.berufskrankheit ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩ nein) = some ⟨2026, 5, 1⟩ ∧
    eintritt (.z 1) (.berufskrankheit ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩ ja) = some ⟨2026, 9, 1⟩ ∧
    eintritt (.z 1) (.berufskrankheit ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩ offen) = none ∧
    eintritt (.z 25) (.dienstunfall ⟨2027, 3, 4⟩) = none ∧
    eintritt (.z 30) (.berufskrankheit ⟨2026, 5, 1⟩ ⟨2026, 9, 1⟩ ja) = none := by decide

/-! ## Gleichgestellte Unfälle (§ 91) -/

/-- Anlässe des § 91 Abs 1. -/
inductive Anlass where
  /-- Z 1: Betätigung als Mitglied einer gesetzlichen Vertretung des Personals. -/
  | vertretungsmitglied
  /-- Z 1: Mitwirkung an Aufgaben der Vertretung als in derselben Dienststätte Beschäftigter, im Auftrag oder über Ersuchen eines Mitglieds. -/
  | mitwirkung (selbeDienststaette auftragOderErsuchenEinesMitglieds : Bool)
  /-- Z 1: Teilnahme an einer von der Personalvertretung einberufenen Versammlung. -/
  | versammlung
  /-- Z 2: Ausübung des Wahlrechts zur Personalvertretung. -/
  | wahl
  /-- Z 3: Kurs zur Vorbereitung auf eine Dienstprüfung oder dienstliche Lehrveranstaltung. -/
  | dienstpruefungsKursOderLehrveranstaltung
  /-- Z 4: beruflicher Schulungs- oder Fortbildungskurs, der das Fortkommen fördern kann. -/
  | schulungskurs (foerdertFortkommen : Wertung)
  /-- Anderer Anlass, den § 91 nicht nennt (ob ein Dienstunfall nach § 90 vorliegt, ist eine eigene Frage). -/
  | andererAnlass
  deriving DecidableEq, Repr

/-- Gehört der Anlass zu Z 1 (Personalvertretung)? -/
def personalvertretungsAnlass : Anlass → Bool
  | .vertretungsmitglied | .mitwirkung _ _ | .versammlung => true
  | _ => false

/-- § 91 Abs 1 und 3: Ist der Unfall einem Dienstunfall gleichgestellt? `privateGeselligkeit`: Eindeutig private Geselligkeit stand im Vordergrund
    (nur bei den Anlässen der Z 1, OGH RS0103499). `aufDemWeg`: `none`, wenn der Unfall beim Anlass selbst geschah; sonst die Bewertung, ob der Weg
    zum oder vom Anlass nach § 90 Abs 2 Z 1 geschützt ist (§ 91 Abs 3). Verbotswidriges Handeln ändert nichts (§ 90 Abs 3) und ist keine Eingabe.
    Der Personenkreis sind die nach diesem Gesetz Unfallversicherten.
    @key p91/abs1/satz1 @key p91/abs1/z1 @key p91/abs1/z2 @key p91/abs1/z3 @key p91/abs1/z4 @key p91/abs3 -/
def gleichgestellt91 (nr : Nr) (a : Anlass) (privateGeselligkeit : Bool) (aufDemWeg : Option Wertung) : Wertung :=
  fuerDiesesGesetz nr <|
    let anlass :=
      if privateGeselligkeit && personalvertretungsAnlass a then nein
      else match a with
        | .vertretungsmitglied => ja
        | .mitwirkung s m => ofBool (s && m)
        | .versammlung => ja
        | .wahl => ja
        | .dienstpruefungsKursOderLehrveranstaltung => ja
        | .schulungskurs f => f
        | .andererAnlass => nein
    match aufDemWeg with
    | none => anlass
    | some w => und anlass w

/-- Befund: Kurse zur Dienstprüfung sind gleichgestellt; Schulungen nur, soweit sie das Fortkommen fördern können. Auf dem Weg gilt der Schutz nur, soweit der
    Weg nach § 90 Abs 2 Z 1 geschützt ist. -/
theorem bkuvg_91_kurse :
    gleichgestellt91 (.z 1) .dienstpruefungsKursOderLehrveranstaltung false none = ja ∧
    gleichgestellt91 (.z 1) (.schulungskurs ja) false none = ja ∧ gleichgestellt91 (.z 1) (.schulungskurs nein) false none = nein ∧
    gleichgestellt91 (.z 1) (.schulungskurs offen) false none = offen ∧
    gleichgestellt91 (.z 1) .wahl false none = ja ∧ gleichgestellt91 (.z 1) .versammlung false none = ja ∧
    gleichgestellt91 (.z 1) .vertretungsmitglied false none = ja ∧ gleichgestellt91 (.z 1) (.mitwirkung true true) false none = ja ∧
    gleichgestellt91 (.z 1) (.mitwirkung true false) false none = nein ∧ gleichgestellt91 (.z 1) (.mitwirkung false true) false none = nein ∧
    gleichgestellt91 (.z 1) .andererAnlass false none = nein ∧ gleichgestellt91 (.z 1) .versammlung true none = nein ∧
    gleichgestellt91 (.z 1) .vertretungsmitglied true none = nein ∧ gleichgestellt91 (.z 1) (.mitwirkung true true) true none = nein ∧
    gleichgestellt91 (.z 1) .wahl true none = ja ∧
    gleichgestellt91 (.z 1) .wahl false (some ja) = ja ∧ gleichgestellt91 (.z 1) .wahl false (some nein) = nein ∧
    gleichgestellt91 (.z 1) .wahl false (some offen) = offen ∧
    gleichgestellt91 (.z 25) .versammlung false none = offen := by decide

/-! ## Auslandseinsatz (§ 91 Abs 2) -/

/-- § 91 Abs 2 Satz 1: Ereignis im Auslandseinsatz nach dem KSE-BVG. `zusammenhang`: örtlich, zeitlich und ursächlich mit dem Einsatz; `hvgAnspruch`: Aus
    demselben Ereignis besteht ein Versorgungsanspruch nach dem Heeresversorgungsgesetz.
    @key p91/abs2/satz1 -/
def kseGleichgestellt (entsendetNachKse koerperlicheSchaedigung : Bool) (zusammenhang : Wertung) (hvgAnspruch : Bool) : Wertung :=
  if !entsendetNachKse || !koerperlicheSchaedigung || hvgAnspruch then nein else zusammenhang

/-- § 91 Abs 2 Satz 2: Die Leistungen gibt es auch ohne Unfallversicherung nach diesem Gesetz.
    @key p91/abs2/satz2 -/
def kseLeistung (entsendetNachKse koerperlicheSchaedigung : Bool) (zusammenhang : Wertung) (hvgAnspruch _unfallversichert : Bool) : Wertung :=
  kseGleichgestellt entsendetNachKse koerperlicheSchaedigung zusammenhang hvgAnspruch

/-- Befund: Ob die Person sonst unfallversichert ist, ändert den Anspruch aus dem Einsatz nicht. -/
theorem bkuvg_91_kse_unversichert (a b h : Bool) (z : Wertung) : kseLeistung a b z h true = kseLeistung a b z h false := rfl

/-- Beispiel: Der Anspruch hängt an Entsendung, Schädigung, Zusammenhang und fehlendem Versorgungsanspruch. -/
theorem bkuvg_91_kse_beispiele :
    kseLeistung true true ja false false = ja ∧ kseLeistung true true nein false true = nein ∧ kseLeistung true true offen false true = offen ∧
    kseLeistung true true ja true true = nein ∧ kseLeistung false true ja false true = nein ∧ kseLeistung true false ja false true = nein := by decide

/-! ## Berufskrankheiten (§ 92) -/

/-- § 92 Abs 1: Berufskrankheit nach Anlage 1 ASVG. `verursachtDurchDienst`: durch Ausübung des Dienstverhältnisses verursacht; `imBezeichneten`: die
    Dienststätte entspricht dem in Spalte 3 bezeichneten Unternehmen (die Dienststätten der Unfallversicherten zählen als Unternehmen). Die Bedingungen der
    Anlage, auch die Aufgabe der schädigenden Tätigkeit bei Hautkrankheiten samt Ausnahme bei Allgemeinerkrankung, rechnet `ASVG.Berufskrankheitenliste`.
    Steht die Nummer nicht in der Liste, ist das Ergebnis `offen` (Abs 3 kann greifen).
    @key p92/abs1/satz1 @key p92/abs1/satz2 @key p92/abs1/satz3 -/
def berufskrankheit (nr : Nr) (n : ASVG.Berufskrankheitenliste.Nummer) (verursachtDurchDienst imBezeichneten : Wertung)
    (z : ASVG.Berufskrankheitenliste.Zusatz) : Wertung :=
  fuerDiesesGesetz nr <|
    match ASVG.Berufskrankheitenliste.voraussetzungen n imBezeichneten z with
    | none => offen
    | some v => und verursachtDurchDienst v

/-- Ausgangswert nur für die Beispiele, keine Voreinstellung für echte Fälle: Wertungen offen, die Ausschlüsse der Kapitel 6 und 7 als nicht gegeben, kein Meniskusmonat. -/
def musterAngaben : ASVG.Berufskrankheitenliste.Zusatz :=
  { leistungsminderung := offen, aufgabeDerTaetigkeitErzwungen := offen, taetigkeitAufgegeben := offen, erscheinungAllgemeinerkrankung := offen,
    funktionsverlustUndAntigen := offen, meniskusMonate := 0, expositionErheblich := offen, unter7Angefuehrt := nein,
    nach6BereitsBeantragt := nein, nach531 := nein, nach31 := nein }

/-- Befund: Hautkrankheit (Nr 2.1) nur mit Aufgabe der Tätigkeit oder als Erscheinungsform einer Allgemeinerkrankung; ohne Verursachung durch den Dienst
    nie, Krankheit außerhalb der Liste offen. -/
theorem bkuvg_92_liste :
    berufskrankheit (.z 1) ⟨2, 1, 0⟩ ja ja { musterAngaben with aufgabeDerTaetigkeitErzwungen := ja, taetigkeitAufgegeben := ja } = ja ∧
    berufskrankheit (.z 1) ⟨2, 1, 0⟩ ja ja { musterAngaben with aufgabeDerTaetigkeitErzwungen := nein, erscheinungAllgemeinerkrankung := nein } = nein ∧
    berufskrankheit (.z 1) ⟨2, 1, 0⟩ ja ja { musterAngaben with aufgabeDerTaetigkeitErzwungen := nein, erscheinungAllgemeinerkrankung := ja } = ja ∧
    berufskrankheit (.z 1) ⟨2, 1, 0⟩ nein ja { musterAngaben with erscheinungAllgemeinerkrankung := ja } = nein ∧
    berufskrankheit (.z 1) ⟨9, 9, 9⟩ ja ja musterAngaben = offen ∧
    berufskrankheit (.z 25) ⟨2, 1, 0⟩ ja ja { musterAngaben with erscheinungAllgemeinerkrankung := ja } = offen := by decide

/-- Die Krankheiten, die § 92 Abs 2 mit laufenden Nummern der früheren Anlage 1 ASVG ausnimmt. -/
inductive FruehereNummer where
  /-- 25: Meniskusschäden. -/
  | meniskus
  /-- 29: Erkrankungen durch Thomasschlackenmehl. -/
  | thomasschlacke
  /-- 30: allergisches Asthma bronchiale. -/
  | allergischesAsthma
  /-- 34: Hornhautschädigungen durch Benzochinon. -/
  | hornhaut
  /-- 35: Grauer Star. -/
  | grauerStar
  /-- 36: Wurmkrankheit der Bergleute. -/
  | wurmkrankheit
  /-- Eine andere Krankheit der Anlage 1. -/
  | andere
  deriving DecidableEq, Repr

/-- § 92 Abs 2: Im Auslandseinsatz eingetretene Krankheit der Anlage 1. Für die in Abs 2 mit laufenden Nummern ausgenommenen ist die Antwort `offen`, weil die
    Anlage diese Nummern nicht mehr hat (siehe Spannung). `zusammenhang`: im Zusammenhang mit dem Einsatz eingetreten.
    @key p92/abs2 -/
def berufskrankheitAbs2 (krankheit : FruehereNummer) (inAnlage1 : Wertung) (entsendetNachKse : Bool) (zusammenhang : Wertung) (hvgAnspruch : Bool) : Wertung :=
  if !entsendetNachKse || hvgAnspruch then nein
  else
    let grund := und inAnlage1 zusammenhang
    if krankheit = .andere then grund else und grund offen

/-- Befund: Bei einer nicht ausgenommenen Krankheit genügen Anlage und Einsatzzusammenhang; bei den genannten ist das Ergebnis offen, ein Versorgungsanspruch
    schließt immer aus. -/
theorem bkuvg_92_abs2 :
    berufskrankheitAbs2 .andere ja true ja false = ja ∧ berufskrankheitAbs2 .andere nein true ja false = nein ∧
    berufskrankheitAbs2 .andere ja true nein false = nein ∧ berufskrankheitAbs2 .andere ja true ja true = nein ∧
    berufskrankheitAbs2 .andere ja false ja false = nein ∧ berufskrankheitAbs2 .meniskus ja true ja false = offen ∧
    berufskrankheitAbs2 .thomasschlacke ja true ja false = offen ∧ berufskrankheitAbs2 .allergischesAsthma ja true ja false = offen ∧
    berufskrankheitAbs2 .hornhaut ja true ja false = offen ∧ berufskrankheitAbs2 .grauerStar ja true ja false = offen ∧
    berufskrankheitAbs2 .wurmkrankheit ja true ja false = offen ∧ berufskrankheitAbs2 .meniskus ja true nein false = nein := by decide

/-- § 92 Abs 3: Krankheit außerhalb der Anlage im Einzelfall. `entstandenDurchStoffeOderStrahlen`: ausschließlich oder überwiegend durch schädigende Stoffe oder Strahlen bei
    der Beschäftigung oder beim Auslandseinsatz; `festgestellt` durch die Versicherungsanstalt, `zugestimmt` durch das Bundesministerium (Wirksamkeit).
    @key p92/abs3 -/
def berufskrankheitEinzelfall (inListe : Bool) (entstandenDurchStoffeOderStrahlen : Wertung) (festgestellt zugestimmt : Bool) : Wertung :=
  if inListe then nein
  else und entstandenDurchStoffeOderStrahlen (ofBool (festgestellt && zugestimmt))

/-- Befund: Ohne Feststellung oder Zustimmung gibt es keine Berufskrankheit im Einzelfall. -/
theorem bkuvg_92_einzelfall :
    berufskrankheitEinzelfall false ja true true = ja ∧ berufskrankheitEinzelfall false ja true false = nein ∧
    berufskrankheitEinzelfall false ja false true = nein ∧ berufskrankheitEinzelfall false nein true true = nein ∧
    berufskrankheitEinzelfall false offen true true = offen ∧ berufskrankheitEinzelfall true ja true true = nein := by decide

/-! ## Eisenbahn-Haftpflicht (§ 117b) -/

/-- § 117b: Erhöht die Satzung die Rente, weil sonst ein gesetzlicher Schadenersatzanspruch gegen ein Eisenbahnunternehmen des öffentlichen Verkehrs bestünde? Ergebnis:
    neue Rente in Cent (abgerundet, Lesart) und ob der Schadenersatzanspruch entfällt. `hinterbliebene`: Hinterbliebenenrente (um zwei Drittel), sonst Versehrtenrente (um die Hälfte). `satzung`: Die
    Satzung sieht die Erhöhung vor. Personenkreis: die Versicherten der Z 25 bis 37 (Unterabschnitt mit Sonderrecht); für andere `none`.
    @key p117b/t1 -/
def erhoehung117b (nr : Nr) (satzung : Wertung) (haftpflichtAnspruch hinterbliebene : Bool) (rente : Nat) : Option (Nat × Bool) :=
  if regime nr ≠ .asvgDritterTeil then none
  else if !haftpflichtAnspruch then some (rente, false)
  else match satzung with
    | .nein => some (rente, false)
    | .offen => none
    | .ja => some (if hinterbliebene then rente + rente * 2 / 3 else rente + rente / 2, true)

/-- Befund: Die Versehrtenrente steigt um die Hälfte, die Hinterbliebenenrente um zwei Drittel, und der Schadenersatzanspruch entfällt. -/
theorem bkuvg_117b_erhoehung :
    erhoehung117b (.z 25) ja true false 90000 = some (135000, true) ∧ erhoehung117b (.z 25) ja true true 90000 = some (150000, true) ∧
    erhoehung117b (.z 25) ja true true 10000 = some (16666, true) ∧ erhoehung117b (.z 25) nein true false 90000 = some (90000, false) ∧
    erhoehung117b (.z 25) ja false false 90000 = some (90000, false) ∧ erhoehung117b (.z 25) offen true false 90000 = none ∧
    erhoehung117b (.z 1) ja true false 90000 = none := by decide

end AustrianLawLean.BKUVG.UvAllgemein
