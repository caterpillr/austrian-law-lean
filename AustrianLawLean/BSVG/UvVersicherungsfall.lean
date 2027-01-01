import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.ASVG.Unfallleistungen173

/-!
# BSVG: Unfallversicherung, Aufgaben, Leistungen, Arbeitsunfall und Berufskrankheit (§§ 148 bis 148e)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 148 (`NOR40006199`), § 148a (`NOR40178523`), § 148b (`NOR40006201`), § 148c (`NOR40146699`),
§ 148d (`NOR40006203`), § 148e (`NOR40006204`).
Für Versicherungsfälle vor dem 1. Jänner 1999 rechnet das Modell nicht. BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen.

Personenkreis: in der Unfallversicherung nach § 3 BSVG Pflichtversicherte (Betriebsführer und mittätige Angehörige); wer das ist,
rechnet `BSVG/Pflicht.lean` nicht für die Unfallversicherung, es ist hier Annahme. Kein Geburtsjahrgang.

**Vergleich mit dem ASVG:** § 148b stimmt mit § 174 ASVG bis auf die Verweise überein (gerechnet über
`ASVG.Unfallleistungen173.eintritt`). § 148c weicht stark von § 175 ASVG ab (eigener Katalog von 16 Ziffern, keine
Telearbeit); § 148d kennt nur drei gleichgestellte Tätigkeiten (ASVG § 176 weit mehr: keine Rettung oder Hilfe aus
Lebensgefahr, diese folgt allein aus dem ASVG). § 148e übernimmt Anlage 1 ASVG, regelt Hautkrankheiten aber eigens; das
Feststellungsverfahren des Abs 2 ist wie § 177 Abs 2 ASVG.

Zitate:
* **§ 148c Abs 1 BSVG:** „Arbeitsunfälle sind Unfälle, die sich im örtlichen, zeitlichen und ursächlichen Zusammenhang mit der
  die Versicherung begründenden Tätigkeit ereignen.“
* **§ 148c Abs 2 Z 8 BSVG:** „bei Arbeiten im Rahmen der Nachbarschaftshilfe für einen anderen land(forst)wirtschaftlichen
  Betrieb;“
* **§ 148e Abs 1 BSVG:** „Hautkrankheiten gelten nur dann als Berufskrankheiten, wenn und solange sie zur Aufgabe schädigender
  Tätigkeiten zwingen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §148c` und `§148d` je 0 Treffer, `§148e` 1 Treffer. VwGH, VfGH und
BVwG nicht abgefragt.

* **OGH RS0143762** (`ECLI:AT:OGH0002:2026:RS0143762`): »Erforderlich sind nur Einwirkungen (durch Stoffe oder Strahlen), die typischer Teil der beruflichen Tätigkeit sind.« Zu § 148e Abs 2: Die Stoffe müssen nicht als Arbeitsmittel eingesetzt worden sein. Wirkt auf die Feststellung des Trägers (Eingabe).

Die Rechtsprechung zum Arbeitsunfall nach § 175 ASVG (private Umwege, Wegstücke) ist hier nicht angewandt; sie wäre Analogie.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 148c Abs 2 Z 15 nennt »Hand- und Zugdienste (Robot) sowie sonstige Arbeitsleistungen, wenn sie auf Grund gesetzlicher oder
  statutarischer Verpflichtung oder auf Grund alten Herkommens erbracht werden«: ob die Bedingung auch die Hand- und Zugdienste
  trifft, sagt der Satzbau nicht eindeutig. Lesart des Modells: beide.
* Die Ziffern des § 148c Abs 2 sind „auch“ Arbeitsunfälle; ein Unfall, den keine Ziffer erfasst, kann nach Abs 1 einer sein.
  Deshalb sagt eine verneinte Ziffer nur, dass sie nicht greift.

## Befunde

* **Nachbarschaftshilfe am fremden Hof (`bsvg_uv_nachbarschaft`):** Arbeiten im Rahmen der Nachbarschaftshilfe für einen anderen
  Hof sind geschützt.
* **Urlaub am Bauernhof (`bsvg_uv_urlaub`):** Nur ohne Gewerbebewilligung, in Räumen des Betriebs und mit dem Angebot eigener
  Erzeugnisse zur Verpflegung.

## Annahmen und Lesarten

* Dass der Unfall „bei“ der genannten Tätigkeit geschah, ist Teil der Eingaben jeder Ziffer.
* § 148d Abs 2 stellt Krankheiten aus diesen Tätigkeiten unter den Voraussetzungen der Anlage 1 gleich; die Voraussetzungen sind
  Eingaben.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Keine offenen Überlebenden.

## Nicht modelliert

* @nicht-modelliert p148/abs1/satz1: Aufgabenbeschreibung der Unfallversicherung; die einzelnen Leistungen regeln §§ 148a ff.
* @nicht-modelliert p148/abs1/satz2: Aufgabe des Trägers (Information, Forschung), kein Anspruch einer versicherten Person.
* @nicht-modelliert p148/abs2: Zieldefinition der Rehabilitation; Maßnahmen und Ansprüche stehen in §§ 148y bis 149c.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148a bis 148e BSVG, OGH RS0143762 | `bsvg_uv_nachbarschaft`, `bsvg_uv_urlaub`, `bsvg_uv_haut`

namespace AustrianLawLean.BSVG.UvVersicherungsfall

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 148a: Leistungen -/

/-- Die Leistungsarten des § 148a. -/
inductive Leistung where
  | heilbehandlung | ersatzarbeitskraefte | besondereUnterstuetzung | rehabilitation | hilfsmittel | versehrtengeld
  | betriebsrente | uebergangsrente | integritaetsabgeltung | todesfallhilfe | hinterbliebenenrenten
  deriving DecidableEq, Repr

/-- § 148a: Welche Leistungen es gibt, je nach Folge des Arbeitsunfalls oder der Berufskrankheit: Tod (`tod`) oder körperliche
Schädigung. Ob eine Leistung gebührt, regeln die genannten Paragraphen.
    @key p148a/t1/satz1
    @key p148a/z1/satz1
    @key p148a/z1/lita
    @key p148a/z1/litb
    @key p148a/z1/litc
    @key p148a/z1/litd
    @key p148a/z1/lite
    @key p148a/z1/litf
    @key p148a/z1/litg
    @key p148a/z1/lith
    @key p148a/z1/liti
    @key p148a/z2/satz1
    @key p148a/z2/lita
    @key p148a/z2/litb -/
def leistungen (tod : Bool) : List Leistung :=
  if tod then [.todesfallhilfe, .hinterbliebenenrenten]
  else [.heilbehandlung, .ersatzarbeitskraefte, .besondereUnterstuetzung, .rehabilitation, .hilfsmittel, .versehrtengeld,
    .betriebsrente, .uebergangsrente, .integritaetsabgeltung]

/-! ## § 148b: Eintritt des Versicherungsfalles -/

/-- § 148b: Wann der Versicherungsfall eintritt: Unfalltag, bei Berufskrankheiten Beginn der Krankheit oder, wenn für den
Versicherten günstiger, Beginn der Minderung der Erwerbsfähigkeit. Für Ereignisse vor 1999 `none`.
    @key p148b/t1/satz1
    @key p148b/z1
    @key p148b/z2 -/
def eintritt (e : ASVG.Unfallleistungen173.Ereignis) : Option Datum :=
  (ASVG.Unfallleistungen173.eintritt e).bind (fun d => if Datum.lt d ⟨1999, 1, 1⟩ then none else some d)

/-! ## § 148c: Arbeitsunfall -/

/-- § 148c Abs 1: örtlicher, zeitlicher und ursächlicher Zusammenhang mit der die Versicherung begründenden Tätigkeit.
    @key p148c/abs1 -/
def zusammenhang (oertlich zeitlich ursaechlich : Wertung) : Wertung := und oertlich (und zeitlich ursaechlich)

/-- Für welche Tätigkeit nach § 148c Abs 2 Z 10 GewO die Tätigkeit steht. -/
inductive Nebentaetigkeit where
  /-- lit a: § 2 Abs 1 Z 7 GewO 1994, mit Kenntnissen des bäuerlichen Berufs (`kenntnisse`). -/
  | z7 (kenntnisse : Wertung)
  /-- lit b: § 2 Abs 1 Z 8 und 9 GewO 1994, wie im Betrieb üblich (`ueblich`), auch für Dritte. -/
  | z8z9 (ueblich : Wertung)
  /-- lit c: Qualitätssicherung der Produktion und der Produkte. -/
  | qualitaetssicherung
  deriving DecidableEq, Repr

/-- Die sechzehn Ziffern des § 148c Abs 2 mit ihren Bedingungen. -/
inductive Fall where
  /-- Z 1: Weg zur oder von der Betriebs- oder Ausbildungsstätte, mit der Tätigkeit zusammenhängend. -/
  | weg (zurOderVonStaette zusammenhaengend : Wertung)
  /-- Z 2: Umweg zum Bringen oder Abholen eines Kindes. -/
  | kinderweg (arbeitsweg : Wertung) (zurBetreuungOderSchule : Bool) (aufsichtspflicht : Wertung)
  /-- Z 3. -/
  | hauswirtschaft (dientWesentlich : Wertung)
  /-- Z 4. -/
  | gebaeude (dientDemBetrieb : Wertung)
  /-- Z 5. -/
  | wegebau (erschliesstGrundstuecke : Wertung)
  /-- Z 6. -/
  | ausgedinge (ueblicheVerpflichtung : Wertung)
  /-- Z 7. -/
  | geraet (verwahrungBefoerderungInstandhaltungErneuerung zusammenhaengend : Wertung)
  /-- Z 8. -/
  | nachbarschaftshilfe (andererLandForstBetrieb : Bool)
  /-- Z 9. -/
  | nebengewerbe (nachP2Abs4GewO ertraegeAlsBetriebseinkommen : Wertung)
  /-- Z 10: selbst oder im ausdrücklichen Auftrag des Betriebsführers, Erträge als Betriebseinkommen, kein Dienstverhältnis. -/
  | nebentaetigkeit (art : Nebentaetigkeit) (selbstOderAuftrag : Bool) (ertraegeAlsBetriebseinkommen : Wertung)
      (dienstverhaeltnis : Bool)
  /-- Z 11: Urlaub am Bauernhof. -/
  | urlaubAmBauernhof (ohneGewerbebewilligung raeumeDesBetriebs : Bool) (eigeneErzeugnisseAngeboten : Bool)
  /-- Z 12. -/
  | agrargemeinschaft (betriebsfuehrerGemeinschafter : Bool)
  /-- Z 13. -/
  | genossenschaft (betriebsfuehrerBeteiligt verarbeitetOderVermarktet dienstverhaeltnis : Bool)
  /-- Z 14: vorübergehend, auf gesetzliche Pflicht, Auftrag oder Zustimmung der Behörde, zur Sicherung u. ä. -/
  | behoerdlich (voruebergehend : Wertung) (grundlageVorhanden : Bool) (zweck : Wertung)
  /-- Z 15: Hand- und Zugdienste oder sonstige Arbeitsleistungen auf Pflicht oder altem Herkommen. -/
  | robot (pflichtOderHerkommen : Wertung)
  /-- Z 16. -/
  | interessenvertretung (zusammenhaengend : Wertung)
  deriving DecidableEq, Repr

/-- § 148c Abs 2: Ist der Unfall nach dieser Ziffer einem Arbeitsunfall gleich? `nein` heißt nur, dass diese Ziffer nicht greift.
    @key p148c/abs2/satz1
    @key p148c/abs2/z1
    @key p148c/abs2/z2
    @key p148c/abs2/z3
    @key p148c/abs2/z4
    @key p148c/abs2/z5
    @key p148c/abs2/z6
    @key p148c/abs2/z7
    @key p148c/abs2/z8
    @key p148c/abs2/z9
    @key p148c/abs2/z10/satz1
    @key p148c/abs2/z10/lita
    @key p148c/abs2/z10/litb
    @key p148c/abs2/z10/litc
    @key p148c/abs2/z10/s1
    @key p148c/abs2/z11
    @key p148c/abs2/z12
    @key p148c/abs2/z13
    @key p148c/abs2/z14
    @key p148c/abs2/z15
    @key p148c/abs2/z16 -/
def nachZiffer : Fall → Wertung
  | .weg s z => und s z
  | .kinderweg w zweck a => und w (und (ofBool zweck) a)
  | .hauswirtschaft w => w
  | .gebaeude d => d
  | .wegebau e => e
  | .ausgedinge u => u
  | .geraet v z => und v z
  | .nachbarschaftshilfe b => ofBool b
  | .nebengewerbe g e => und g e
  | .nebentaetigkeit art s e d =>
    let t := match art with
      | .z7 k => k
      | .z8z9 u => u
      | .qualitaetssicherung => ja
    und t (und (ofBool (s && !d)) e)
  | .urlaubAmBauernhof o r e => ofBool (o && r && e)
  | .agrargemeinschaft g => ofBool g
  | .genossenschaft b v d => ofBool (b && v && !d)
  | .behoerdlich v g z => und v (und (ofBool g) z)
  | .robot p => p
  | .interessenvertretung z => z

/-! ## § 148d: gleichgestellte Unfälle -/

/-- Die Tätigkeiten des § 148d Abs 1. -/
inductive Gleichgestellt where
  /-- Z 1: Schulungs- oder Fortbildungskurs, geeignet, das berufliche Fortkommen zu fördern. -/
  | kurs (foerdertFortkommen : Wertung)
  /-- Z 1: Teilnahme an Prüfungen der Land- und Forstwirtschaft im Zusammenhang mit der Erwerbstätigkeit. -/
  | pruefung (zusammenhang : Wertung)
  /-- Z 1: Wettbewerbsveranstaltung einer Interessenvertretung der Dienstgeber (oder mit ihr). -/
  | wettbewerb (vonOderMitDienstgebervertretung : Wertung)
  /-- Z 2: Prüfer oder Beisitzer. -/
  | pruefer (zusammenhang : Wertung)
  /-- Z 3: Wahl zu einer Interessenvertretung der Dienstgeber oder einer privaten Berufsvereinigung. -/
  | wahl (zuGenannterVertretung : Wertung)
  /-- Keine dieser Tätigkeiten. -/
  | andere
  deriving DecidableEq, Repr

/-- § 148d Abs 1: Ist der Unfall bei dieser Tätigkeit einem Arbeitsunfall gleichgestellt? `nein` heißt nur: nicht nach § 148d.
    @key p148d/abs1/satz1
    @key p148d/abs1/z1
    @key p148d/abs1/z2
    @key p148d/abs1/z3 -/
def gleichgestellt : Gleichgestellt → Wertung
  | .kurs f => f
  | .pruefung z => z
  | .wettbewerb v => v
  | .pruefer z => z
  | .wahl z => z
  | .andere => nein

/-- Alle Wege zum Arbeitsunfall zusammen: Abs 1, eine Ziffer des Abs 2 oder § 148d. Ein Verbot, gegen das der Verletzte
verstoßen hat, ändert nichts (§ 148c Abs 3, siehe `bsvg_uv_verbot`). -/
structure Unfall where
  abs1 : Wertung
  ziffer : Option Fall
  gleichstellung : Gleichgestellt
  verbotswidrig : Bool

/-- § 148c Abs 1 bis 3 und § 148d Abs 1: Arbeitsunfall?
    @key p148c/abs3 -/
def arbeitsunfall (u : Unfall) : Wertung :=
  oder u.abs1 (oder (match u.ziffer with | some f => nachZiffer f | none => nein) (gleichgestellt u.gleichstellung))

/-! ## § 148e: Berufskrankheiten -/

/-- Angaben zur Krankheit. -/
structure Krankheit where
  inAnlage1 : Bool
  /-- Die in Anlage 1 zum ASVG genannten Voraussetzungen. -/
  voraussetzungenErfuellt : Wertung
  /-- Durch die versicherte Tätigkeit in einem Unternehmen der Spalte 3 verursacht. -/
  verursacht : Wertung
  hautkrankheit : Bool
  /-- Zwingt zur Aufgabe schädigender Tätigkeiten (solange). -/
  zwingtZurAufgabe : Wertung
  /-- Erscheinungsform einer Allgemeinerkrankung durch Aufnahme eines Stoffes der Anlage 1. -/
  allgemeinerkrankung : Bool
  /-- Abs 2: Feststellung des Trägers (ausschließlich oder überwiegend durch schädigende Stoffe oder Strahlen). -/
  traegerFeststellung : Bool
  ministerZustimmung : Bool

/-- § 148e Abs 1: Berufskrankheit nach Anlage 1. Eine Hautkrankheit zählt nur, wenn und solange sie zur Aufgabe zwingt, außer
sie ist Erscheinungsform einer Allgemeinerkrankung durch solche Stoffe.
    @key p148e/abs1/satz1
    @key p148e/abs1/satz2
    @key p148e/abs1/satz3 -/
def nachAnlage (k : Krankheit) : Wertung :=
  und (ofBool k.inAnlage1) (und k.voraussetzungenErfuellt (und k.verursacht
    (if k.hautkrankheit && !k.allgemeinerkrankung then k.zwingtZurAufgabe else ja)))

/-- § 148e Abs 2: Einzelfall außerhalb der Anlage 1 (Feststellung und Zustimmung des Bundesministers).
    @key p148e/abs2 -/
def einzelfall (k : Krankheit) : Bool := !k.inAnlage1 && k.traegerFeststellung && k.ministerZustimmung

/-- § 148e: Gilt die Krankheit als Berufskrankheit? -/
def berufskrankheit (k : Krankheit) : Wertung := oder (nachAnlage k) (ofBool (einzelfall k))

/-- § 148d Abs 2: Durch eine Tätigkeit des Abs 1 verursachte Krankheit der Anlage 1 ist unter deren Voraussetzungen gleichzustellen.
    @key p148d/abs2 -/
def krankheitGleichgestellt (t : Gleichgestellt) (inAnlage1 : Bool) (voraussetzungen verursachtDurchTaetigkeit : Wertung) : Wertung :=
  und (gleichgestellt t) (und (ofBool inAnlage1) (und voraussetzungen verursachtDurchTaetigkeit))

/-! ## Sätze -/

theorem bsvg_uv_leistungen :
    leistungen false = [.heilbehandlung, .ersatzarbeitskraefte, .besondereUnterstuetzung, .rehabilitation, .hilfsmittel,
      .versehrtengeld, .betriebsrente, .uebergangsrente, .integritaetsabgeltung] ∧
    leistungen true = [.todesfallhilfe, .hinterbliebenenrenten] ∧ (leistungen false).length = 9 ∧
    Leistung.betriebsrente ∈ leistungen false ∧ Leistung.betriebsrente ∉ leistungen true := by decide

theorem bsvg_uv_eintritt :
    eintritt (.arbeitsunfall ⟨2026, 3, 4⟩) = some ⟨2026, 3, 4⟩ ∧
    eintritt (.arbeitsunfall ⟨1999, 1, 1⟩) = some ⟨1999, 1, 1⟩ ∧
    eintritt (.arbeitsunfall ⟨1998, 12, 31⟩) = none ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .ja) = some ⟨2025, 6, 1⟩ ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .nein) = some ⟨2024, 1, 10⟩ := by decide

theorem bsvg_uv_zusammenhang :
    zusammenhang ja ja ja = ja ∧ zusammenhang nein ja ja = nein ∧ zusammenhang ja nein ja = nein ∧
    zusammenhang ja ja nein = nein ∧ zusammenhang ja ja offen = offen := by decide

theorem bsvg_uv_nachbarschaft :
    nachZiffer (.nachbarschaftshilfe true) = ja ∧ nachZiffer (.nachbarschaftshilfe false) = nein := by decide

theorem bsvg_uv_urlaub :
    nachZiffer (.urlaubAmBauernhof true true true) = ja ∧ nachZiffer (.urlaubAmBauernhof false true true) = nein ∧
    nachZiffer (.urlaubAmBauernhof true false true) = nein ∧ nachZiffer (.urlaubAmBauernhof true true false) = nein := by decide

theorem bsvg_uv_ziffern_weg :
    nachZiffer (.weg ja ja) = ja ∧ nachZiffer (.weg nein ja) = nein ∧ nachZiffer (.weg ja offen) = offen ∧
    nachZiffer (.kinderweg ja true ja) = ja ∧ nachZiffer (.kinderweg ja true nein) = nein ∧
    nachZiffer (.kinderweg ja false ja) = nein ∧ nachZiffer (.kinderweg nein true ja) = nein ∧
    nachZiffer (.geraet ja ja) = ja ∧ nachZiffer (.geraet ja nein) = nein ∧ nachZiffer (.geraet nein ja) = nein := by decide

theorem bsvg_uv_ziffern_einzeln :
    nachZiffer (.hauswirtschaft ja) = ja ∧ nachZiffer (.hauswirtschaft nein) = nein ∧
    nachZiffer (.gebaeude offen) = offen ∧ nachZiffer (.wegebau ja) = ja ∧ nachZiffer (.ausgedinge nein) = nein ∧
    nachZiffer (.agrargemeinschaft true) = ja ∧ nachZiffer (.agrargemeinschaft false) = nein ∧
    nachZiffer (.robot ja) = ja ∧ nachZiffer (.interessenvertretung nein) = nein ∧
    nachZiffer (.nebengewerbe ja ja) = ja ∧ nachZiffer (.nebengewerbe ja nein) = nein ∧
    nachZiffer (.nebengewerbe nein ja) = nein ∧
    nachZiffer (.behoerdlich ja true ja) = ja ∧ nachZiffer (.behoerdlich nein true ja) = nein ∧
    nachZiffer (.behoerdlich ja false ja) = nein ∧ nachZiffer (.behoerdlich ja true nein) = nein := by decide

theorem bsvg_uv_ziffer_10 :
    nachZiffer (.nebentaetigkeit (.z7 ja) true ja false) = ja ∧
    nachZiffer (.nebentaetigkeit (.z7 nein) true ja false) = nein ∧
    nachZiffer (.nebentaetigkeit (.z8z9 offen) true ja false) = offen ∧
    nachZiffer (.nebentaetigkeit .qualitaetssicherung true ja false) = ja ∧
    nachZiffer (.nebentaetigkeit .qualitaetssicherung false ja false) = nein ∧
    nachZiffer (.nebentaetigkeit .qualitaetssicherung true nein false) = nein ∧
    nachZiffer (.nebentaetigkeit .qualitaetssicherung true ja true) = nein := by decide

theorem bsvg_uv_ziffer_13 :
    nachZiffer (.genossenschaft true true false) = ja ∧ nachZiffer (.genossenschaft false true false) = nein ∧
    nachZiffer (.genossenschaft true false false) = nein ∧ nachZiffer (.genossenschaft true true true) = nein := by decide

theorem bsvg_uv_gleichgestellt :
    gleichgestellt (.kurs ja) = ja ∧ gleichgestellt (.pruefung nein) = nein ∧ gleichgestellt (.wettbewerb offen) = offen ∧
    gleichgestellt (.pruefer ja) = ja ∧ gleichgestellt (.wahl ja) = ja ∧ gleichgestellt .andere = nein ∧
    krankheitGleichgestellt (.kurs ja) true ja ja = ja ∧ krankheitGleichgestellt (.kurs ja) false ja ja = nein ∧
    krankheitGleichgestellt .andere true ja ja = nein ∧ krankheitGleichgestellt (.wahl ja) true ja nein = nein ∧
    krankheitGleichgestellt (.wahl ja) true offen ja = offen := by decide

/-- § 148c Abs 3: Das Verbot spielt keine Rolle. -/
theorem bsvg_uv_verbot (u : Unfall) (v : Bool) : arbeitsunfall { u with verbotswidrig := v } = arbeitsunfall u := rfl

theorem bsvg_uv_unfall_wege :
    arbeitsunfall ⟨ja, none, .andere, true⟩ = ja ∧ arbeitsunfall ⟨nein, some (.nachbarschaftshilfe true), .andere, false⟩ = ja ∧
    arbeitsunfall ⟨nein, none, .pruefer ja, false⟩ = ja ∧ arbeitsunfall ⟨nein, none, .andere, false⟩ = nein ∧
    arbeitsunfall ⟨offen, some (.weg nein ja), .andere, false⟩ = offen := by decide

/-- Beispiel: Ekzem, das zur Aufgabe zwingt. -/
def ekzem : Krankheit :=
  ⟨true, ja, ja, true, ja, false, false, false⟩

theorem bsvg_uv_haut :
    berufskrankheit ekzem = ja ∧ berufskrankheit { ekzem with zwingtZurAufgabe := nein } = nein ∧
    berufskrankheit { ekzem with zwingtZurAufgabe := offen } = offen ∧
    berufskrankheit { ekzem with zwingtZurAufgabe := nein, allgemeinerkrankung := true } = ja ∧
    berufskrankheit { ekzem with zwingtZurAufgabe := nein, hautkrankheit := false } = ja ∧
    berufskrankheit { ekzem with verursacht := nein } = nein ∧
    berufskrankheit { ekzem with voraussetzungenErfuellt := offen } = offen := by decide

theorem bsvg_uv_einzelfall :
    einzelfall { ekzem with inAnlage1 := false, traegerFeststellung := true, ministerZustimmung := true } = true ∧
    einzelfall { ekzem with inAnlage1 := false, traegerFeststellung := true } = false ∧
    einzelfall { ekzem with inAnlage1 := false, ministerZustimmung := true } = false ∧
    einzelfall { ekzem with traegerFeststellung := true, ministerZustimmung := true } = false ∧
    berufskrankheit { ekzem with inAnlage1 := false, traegerFeststellung := true, ministerZustimmung := true } = ja ∧
    berufskrankheit { ekzem with inAnlage1 := false } = nein := by decide

end AustrianLawLean.BSVG.UvVersicherungsfall
