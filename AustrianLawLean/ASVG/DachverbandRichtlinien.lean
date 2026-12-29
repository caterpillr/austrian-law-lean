import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ASVG.RezeptgebuehrAufwertung

/-!
# Dachverband: Richtlinien, ihre Verbindlichkeit und Kundmachung (§§ 30, 30a, 30b, 30c, 30d und 31 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 30 (`NOR40211028`), § 30a
(`NOR40269462`), § 30b (`NOR40259062`), § 30c (`NOR40250349`), § 30d (`NOR40264334`), § 31 (`NOR40210885`).
Die Schlussbestimmung § 809 Abs 4 (Obergrenze der Rezeptgebühren) ist in `ASVG.RezeptgebuehrAufwertung` gerechnet.

Künftig, ab 1. Jänner 2030: § 30a (`NOR40275025`), ohne Abs 1 Z 39.

Geltung: die am 29. Dezember 2026 geltende Fassung; frühere Tage (§ 31 alt, Hauptverband) sind nicht gerechnet.

Zitate:
* **§ 30 Abs 3 ASVG:** „Die vom Dachverband beschlossenen Richtlinien und im Rahmen seines gesetzlichen Wirkungskreises gefassten
  Beschlüsse sind für die dem Dachverband angehörenden Versicherungsträger verbindlich.“
* **§ 30a Abs 1 Z 9 Satz 3 ASVG** (Auszug): „In diesen Richtlinien, die für die Vertragspartner (§§ 338 ff) verbindlich sind,“
* **§ 30a Abs 1 Z 33 ASVG** (Auszug): „diese Richtlinien sind mindestens ein Mal jährlich neu zu beschließen;“
* **§ 30a Abs 5 Satz 1 ASVG:** „Soweit der Verlautbarung nach Abs. 4 ihrem Inhalt nach rechtsverbindliche Kraft zukommt, beginnt
  diese, wenn nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages ihrer Kundmachung.“
* **§ 31 Satz 4 ASVG:** „Diese Verordnung bedarf zu ihrer Wirksamkeit der Genehmigung der Bundesministerin für Arbeit, Soziales,
  Gesundheit und Konsumentenschutz.“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026: Justiz (‚ASVG §30‘: 1 Treffer, zum IESG; §30a bis §30c: 0; §31: 13 Treffer, die ersten 10
gelesen), VfGH (‚ASVG §30‘: 3, §30a: 1, §30b: 2; G 78/2019 und G 105/2025 gelesen), VwGH (‚ASVG §30b‘: 0).
* **OGH RS0106385** (10ObS2349/96f ua), **RS0106387** und **RS0106388:** Die Richtlinien zum einheitlichen Vollzug des
  Pflegegeldgesetzes (damals § 31 Abs 5 Z 23, heute § 30a Abs 1 Z 24) binden die Sozialversicherungsträger, nicht die Gerichte,
  und schaffen oder begrenzen Ansprüche Versicherter nicht. Zur alten Fassung; hier als **Lehre** nur für diese Richtlinie
  angewandt. RS0106386: Richtlinien haben Verordnungsqualität, wenn gesetzlich ermächtigt beschlossen und kundgemacht.
* **OGH RS0113499** (10ObS50/00a): Aus der ausdrücklichen Verbindlichkeit für Vertragspartner folgt nicht, »dass allen anderen
  Richtlinien keine Außenwirkung zukommen könne.« Für andere Richtlinien bleibt die Außenwirkung darum offen.
* **VfGH G 78/2019 ua** (13. 12. 2019, `ECLI:AT:VFGH:2019:G78.2019`) hebt § 30a Abs 2 zweiter und dritter Satz und die
  Parallelbestimmungen in § 30b Abs 3 und § 30c Abs 3 (Ersatzbefugnis der Aufsicht) auf; die Übertragung der Vorbereitung
  durch die Konferenz hält er für zulässig.
* **VfGH G 105/2025** (18. 12. 2025, `ECLI:AT:VFGH:2025:G105.2025`) betrifft das Lagermonitoring von Arzneimitteln und nur
  nebenbei den Kodex: er gilt nicht für die Versorgung der Krankenanstalten.

## Spannungen

### § 30a Abs 1 Z 15 und § 809 Abs 4: Obergrenze der Rezeptgebühren

**Art:** Novelle
**Wortlaut:** „diese ist ohne Berücksichtigung der Sonderzahlungen mit 1,5% am jährlichen Nettoeinkommen der versicherten Person“
**Rechtsprechung:** keine zur Obergrenze gelesen.
**Modell:** Der Text von Z 15 nennt 1,5 %; § 809 Abs 4 setzt für 2026 bis 2029 abweichend höhere Sätze. Gerechnet wird das in
`ASVG.RezeptgebuehrAufwertung` (`ASVG.RezeptgebuehrAufwertung.obergrenzeHunderttausendstel`); hier nicht wiederholt.

## Befunde

* **Richtlinien binden die Träger immer, Vertragspartner nur manche** (`asvg_richtlinien_traeger_gebunden`,
  `asvg_vertragspartner_bei_z9_z12`): Die Träger des Dachverbands sind an alle Richtlinien gebunden.
* **Kundmachung wirkt ab dem nächsten Tag** (`asvg_verlautbarung_ab_folgetag`): Ist nichts anderes bestimmt, gilt eine
  verbindliche Verlautbarung nicht schon am Tag der Kundmachung.

## Annahmen

* Z 33: ob ‚ein Mal jährlich‘ das Kalenderjahr oder zwölf Monate meint, ist nicht entschieden (dazwischen offen).
* `verbindlichFuer` fragt nach der Richtlinie nach § 30a Abs 1 Z ziffer; die Z 1 bis 39 sind gemeint, andere Zahlen ergeben
  für die Träger nichts Eigenes.

## Nicht modelliert

* @nicht-modelliert 10008147/p30/abs2: Aufgabenkatalog des Dachverbands (Organisation).
* @nicht-modelliert 10008147/p30a/abs1/satz1: Einleitungssatz zur Beschlusspflicht.
* @nicht-modelliert 10008147/p30a/abs1/z1: Dienstpostenpläne (innere Organisation).
* @nicht-modelliert 10008147/p30a/abs1/z3-8: Katalog der Regelungsgegenstände ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p30a/abs1/z9/satz1: Gegenstand der Richtlinie (ökonomische Grundsätze), ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p30a/abs1/z10-11: Verrechnung und Kontrollrichtlinien (innere Organisation).
* @nicht-modelliert 10008147/p30a/abs1/z13-14: Heilmittelabrechnung und Vertragspartnerwesen (innere Organisation).
* @nicht-modelliert 10008147/p30a/abs1/z15: Befreiung von Rezeptgebühr und Service-Entgelt, Obergrenze; Rechnung in `ASVG.RezeptgebuehrAufwertung` und `ASVG.Rezeptgebuehr`.
* @nicht-modelliert 10008147/p30a/abs1/z16-23: Katalog der Regelungsgegenstände (Befreiungen, Prävention, Koordination), Inhalt erst in der Richtlinie.
* @nicht-modelliert 10008147/p30a/abs1/z25-32: Katalog der Regelungsgegenstände ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p30a/abs1/z34-38: Katalog der Regelungsgegenstände ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p30a/abs4/s1: Kostentragung zwischen den verlautbarenden Stellen (innere Organisation).
* @nicht-modelliert 10008147/p30a/abs5/satz3: Aufgabenzuweisung der technischen Einrichtung an den Dachverband.
* @nicht-modelliert 10008147/p30a/abs6: Führung eines Registers (Organisation).
* @nicht-modelliert 10008147/p30b/abs1/satz1: Einleitungssatz.
* @nicht-modelliert 10008147/p30b/abs1/z1/satz1-2: Dienstrecht der Bediensteten und Zusatzbeitrag zum Sicherungsbeitrag (inneres Dienstrecht).
* @nicht-modelliert 10008147/p30b/abs1/z1/lita: Bezugnahme auf § 13a PG 1965 bei der Bemessung des Zusatzbeitrags.
* @nicht-modelliert 10008147/p30b/abs1/z1/litb: Bedachtnahme auf frühere Beitragssätze bei der Bemessung des Zusatzbeitrags.
* @nicht-modelliert 10008147/p30b/abs1/z1/s1/satz1-2: Frauenförderung und Berichtspflicht (inneres Dienstrecht).
* @nicht-modelliert 10008147/p30b/abs1/z2-3: Vorschriften für Fachprüfungen und Information der Versicherungsvertreter.
* @nicht-modelliert 10008147/p30b/abs1/z5-11: Statistik, Vertretung, Rehabilitationsplan, Fonds, Gesamtverträge, Versorgungsplan (Organisation).
* @nicht-modelliert 10008147/p30b/abs2/satz1: Verlautbarung im Internet; Anforderungen wie § 30a Abs 4.
* @nicht-modelliert 10008147/p30b/abs2/satz3: Verweis auf § 30a Abs 4 und 5 (`kundmachungErfuellt`, `verbindlichAb`).
* @nicht-modelliert 10008147/p30c/abs1: Katalog trägerübergreifender Verwaltungsaufgaben (Organisation und Technik).
* @nicht-modelliert 10008147/p30c/abs1a: Zuweisung der Forschung an den jeweiligen Träger (Organisation).
* @nicht-modelliert 10008147/p30c/abs2: Dokumentation des Sozialversicherungsrechts: Aufbau, Zugang, Kostenverteilung zwischen Dachverband und Ministerium (Organisation).
* @nicht-modelliert 10008147/p30d/abs1/satz1-2: Ermächtigung zu Auftragsverarbeitung ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p30d/abs2: Pflicht zur Datenschutzverordnung ohne Frist, Inhalt in der Verordnung.
* @nicht-modelliert 10008147/p31/t1/satz1-3: Jährliche Verordnung über den Kostenbeitrag, seine Höhe und die Bemessungsgrundlage stehen erst in der Verordnung; nur die Genehmigung ist gerechnet.

Mutationsprüfung (`tools/mutiere.py`): alle 105 gültigen Mutanten getötet (ein Überlebender in `zuwendungenUnterDeckel` durch
die Probe mit 2 500 und 2 501 ergänzt). `verbindlichAb` hat keinen gültigen Mutanten; die Beispiele zu `verbindlichAm` prüfen sie.
Die nach dem Review geänderten Funktionen erneut geprüft, alle 46 gültigen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b, 30d, 31 ASVG (Richtlinien, Verlautbarung, Haftung), OGH RS0113499, RS0106385 | `asvg_richtlinien_traeger_gebunden`, `asvg_vertragspartner_bei_z9_z12`, `asvg_verlautbarung_ab_folgetag`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DachverbandRichtlinien

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Stand der Beispiele. -/
private def heute : Datum := ⟨2026, 12, 29⟩

/-! ## Verbindlichkeit -/

/-- Wen eine Richtlinie binden soll. -/
inductive Adressat where
  /-- Versicherungsträger im Dachverband. -/
  | versicherungstraeger
  /-- Vertragspartner nach §§ 338 ff. -/
  | vertragspartner
  /-- Apotheker und hausapothekenführende Ärzte (§ 30a Abs 1 Z 39). -/
  | apotheke
  /-- Versicherte. -/
  | versicherte
  /-- Gerichte. -/
  | gericht
  deriving DecidableEq, Repr

/-- § 30a Abs 1 Z 39 tritt mit Ablauf des 31. Dezember 2029 außer Kraft (`NOR40275025`, BGBl. I Nr. 20/2025). -/
def z39Gilt (tag : Datum) : Bool := tag.le ⟨2029, 12, 31⟩

/-- § 30 Abs 3, § 30a Abs 1 Z 9, 12 und 39: Bindet die Richtlinie nach Z ziffer den Adressaten? offen, wo weder der Text noch
    die gelesene Rechtsprechung es sagt.
    @key p30/abs3
    @key p30a/abs1/z9/satz3
    @key p30a/abs1/z12
    @key p30a/abs1/z39
    @key p30a/abs1/z24 -/
def verbindlichFuer (tag : Datum) (ziffer : Nat) : Adressat → Wertung
  | .versicherungstraeger => ja
  | .vertragspartner => if ziffer = 9 ∨ ziffer = 12 then ja else offen
  | .apotheke => if ziffer = 39 ∧ z39Gilt tag then ja else offen
  | .versicherte => if ziffer = 24 then nein else offen
  | .gericht => if ziffer = 24 then nein else offen

example : verbindlichFuer heute 9 .vertragspartner = ja ∧ verbindlichFuer heute 12 .vertragspartner = ja ∧
    verbindlichFuer heute 39 .vertragspartner = offen ∧ verbindlichFuer heute 39 .apotheke = ja ∧
    verbindlichFuer ⟨2029, 12, 31⟩ 39 .apotheke = ja ∧ verbindlichFuer ⟨2030, 1, 1⟩ 39 .apotheke = offen ∧
    verbindlichFuer heute 9 .apotheke = offen ∧ verbindlichFuer heute 24 .versicherte = nein ∧
    verbindlichFuer heute 24 .gericht = nein ∧ verbindlichFuer heute 15 .versicherte = offen ∧
    verbindlichFuer heute 15 .gericht = offen ∧ verbindlichFuer heute 24 .versicherungstraeger = ja := by decide

/-- **Satz (Träger):** Jede Richtlinie bindet die Träger des Dachverbands. -/
theorem asvg_richtlinien_traeger_gebunden (tag : Datum) (ziffer : Nat) : verbindlichFuer tag ziffer .versicherungstraeger = ja := rfl

/-- **Satz (Vertragspartner):** Nur bei den Richtlinien über die Krankenbehandlung und die Verschreibweise steht die Bindung der
    Vertragspartner im Text. -/
theorem asvg_vertragspartner_bei_z9_z12 (tag : Datum) (ziffer : Nat) :
    verbindlichFuer tag ziffer .vertragspartner = ja ↔ ziffer = 9 ∨ ziffer = 12 := by
  unfold verbindlichFuer
  by_cases h : ziffer = 9 ∨ ziffer = 12 <;> simp [h]

/-! ## Weisungen, Übertragung, Zuwendungen -/

/-- § 30a Abs 1 Z 9, 12, 24, 39: Richtlinien im übertragenen Wirkungsbereich; der Dachverband ist an Weisungen gebunden.
    @key p30a/abs1/z9/satz2 -/
def uebertragenerWirkungsbereich (tag : Datum) (ziffer : Nat) : Bool :=
  decide (ziffer = 9 ∨ ziffer = 12 ∨ ziffer = 24) || (decide (ziffer = 39) && z39Gilt tag)

example : [8, 9, 12, 13, 24, 39, 40].map (uebertragenerWirkungsbereich heute) = [false, true, true, false, true, true, false] ∧
    uebertragenerWirkungsbereich ⟨2030, 1, 1⟩ 39 = false ∧ uebertragenerWirkungsbereich ⟨2030, 1, 1⟩ 9 = true := by decide

/-- § 30a Abs 1 Z 9 Satz 4 und Z 12: Die Richtlinien dürfen den Zweck der Krankenbehandlung (den Heilzweck) nicht gefährden.
    Die Beurteilung der Gefährdung ist eine Wertung.
    @key p30a/abs1/z9/satz4 -/
def inhaltlichZulaessig (gefaehrdetZweck : Wertung) : Wertung :=
  match gefaehrdetZweck with
  | .ja => nein
  | _ => offen

example : inhaltlichZulaessig ja = nein ∧ inhaltlichZulaessig nein = offen ∧ inhaltlichZulaessig offen = offen := by decide

/-- Welche Vorbereitung oder Aufgabe übertragen werden soll. -/
inductive Uebertragung where
  /-- § 30a Abs 2: Vorbereitung von Richtlinien. -/
  | richtlinie
  /-- § 30b Abs 1 Z ziffer. -/
  | aufgabe30b (ziffer : Nat)
  /-- § 30c Abs 1 Z ziffer. -/
  | aufgabe30c (ziffer : Nat)
  deriving DecidableEq, Repr

/-- § 30a Abs 2, § 30b Abs 3, § 30c Abs 3: Kann die Konferenz die Vorbereitung (bei § 30b und § 30c auch die Aufgabe) auf
    Träger übertragen? Nicht bei § 30b Abs 1 Z 4 und 6 und bei § 30c Abs 1 Z 4.
    @key p30a/abs2
    @key p30b/abs3
    @key p30c/abs3 -/
def uebertragbar (was : Uebertragung) (beschlussDerKonferenz : Bool) : Wertung :=
  if !beschlussDerKonferenz then nein
  else match was with
    | .richtlinie => ja
    | .aufgabe30b z => ofBool (decide (z ≠ 4 ∧ z ≠ 6))
    | .aufgabe30c z => ofBool (decide (z ≠ 4))

example : uebertragbar .richtlinie true = ja ∧ uebertragbar .richtlinie false = nein ∧ uebertragbar (.aufgabe30b 4) true = nein ∧
    uebertragbar (.aufgabe30b 6) true = nein ∧ uebertragbar (.aufgabe30b 5) true = ja ∧ uebertragbar (.aufgabe30c 4) true = nein ∧
    uebertragbar (.aufgabe30c 6) true = ja ∧ uebertragbar (.aufgabe30c 1) false = nein := by decide

/-- § 30a Abs 1 Z 2: Freiwillige soziale Zuwendungen: höchstens 2,5 % der laufenden Bezüge aller Sozialversicherungsbediensteten im
    abgelaufenen Geschäftsjahr. Nur die Obergrenze; der Dachverband kann einen niedrigeren Satz festsetzen.
    @key p30a/abs1/z2 -/
def zuwendungenUnterDeckel (zuwendungenCent bezuegeCent : Nat) : Bool := decide (zuwendungenCent * 1000 ≤ bezuegeCent * 25)

example : zuwendungenUnterDeckel 25 1000 = true ∧ zuwendungenUnterDeckel 26 1000 = false ∧
    zuwendungenUnterDeckel 2500 100000 = true ∧ zuwendungenUnterDeckel 2501 100000 = false := by decide

/-- § 30a Abs 1 Z 33: Die Richtlinien sind mindestens einmal jährlich neu zu beschließen. ja: versäumt nach jeder Lesart (ein
    ganzes Kalenderjahr ohne Beschluss und mehr als zwölf Monate), nein: nach jeder Lesart nicht versäumt, sonst offen.
    @key p30a/abs1/z33 -/
def neuBeschlussVersaeumt (letzterBeschluss heute : Datum) : Wertung :=
  if heute.le (letzterBeschluss.plusJahre 1) then nein
  else if letzterBeschluss.jahr + 2 ≤ heute.jahr then ja
  else offen

example : neuBeschlussVersaeumt ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = nein ∧ neuBeschlussVersaeumt ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = offen ∧
    neuBeschlussVersaeumt ⟨2026, 3, 1⟩ ⟨2027, 12, 31⟩ = offen ∧ neuBeschlussVersaeumt ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = ja ∧
    neuBeschlussVersaeumt ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = ja := by decide +kernel

/-- § 30b Abs 1 Z 1 Schlussteil Satz 3: Die Dienstrichtlinien dürfen den öffentlichen Interessen des Sozialversicherungsrechts
    nicht entgegenstehen und die wirtschaftliche Leistungsfähigkeit der Träger nicht gefährden.
    @key p30b/abs1/z1/s1/satz3 -/
def dienstrichtlinieZulaessig (entgegenOeffentlichenInteressen gefaehrdetLeistungsfaehigkeit : Wertung) : Wertung :=
  if entgegenOeffentlichenInteressen = .ja ∨ gefaehrdetLeistungsfaehigkeit = .ja then nein else offen

example : dienstrichtlinieZulaessig ja nein = nein ∧ dienstrichtlinieZulaessig nein ja = nein ∧
    dienstrichtlinieZulaessig nein nein = offen := by decide

/-- § 30b Abs 2 Satz 2: Die Richtlinien nach Abs 1 Z 1 können entsprechend den Kollektivverträgen auch rückwirkend geändert
    werden. Für andere sagt der Satz nichts.
    @key p30b/abs2/satz2 -/
def rueckwirkendAenderbar (dienstrichtlinie entsprichtKollektivvertrag : Bool) : Wertung :=
  if dienstrichtlinie && entsprichtKollektivvertrag then ja else offen

example : rueckwirkendAenderbar true true = ja ∧ rueckwirkendAenderbar true false = offen ∧
    rueckwirkendAenderbar false true = offen := by decide

/-! ## Kundmachung im Internet -/

/-- § 30a Abs 3: Die Richtlinien nach Abs 1 sind im Internet zu verlautbaren.
    @key p30a/abs3
    @key p30a/abs4/satz1
    @key p30a/abs4/z1
    @key p30a/abs4/z2 -/
def kundmachungErfuellt (imInternet ohneIdentitaetsnachweis ohneSondergebuehr dauerhaftVollstaendig : Bool) (tag : Datum) : Bool :=
  imInternet && ohneIdentitaetsnachweis && ohneSondergebuehr && ((decide (tag.jahr < 2002)) || dauerhaftVollstaendig)

example : kundmachungErfuellt true true true true ⟨2027, 1, 1⟩ = true ∧ kundmachungErfuellt false true true true ⟨2027, 1, 1⟩ = false ∧
    kundmachungErfuellt true false true true ⟨2027, 1, 1⟩ = false ∧ kundmachungErfuellt true true false true ⟨2027, 1, 1⟩ = false ∧
    kundmachungErfuellt true true true false ⟨2002, 1, 1⟩ = false ∧ kundmachungErfuellt true true true false ⟨2001, 12, 31⟩ = true := by
  decide

/-- § 30a Abs 5 Satz 1: Ab welchem Tag wirkt eine Verlautbarung mit verbindlichem Inhalt? Ist nichts anderes bestimmt, ab dem Tag
    nach der Kundmachung.
    @key p30a/abs5/satz1 -/
def verbindlichAb (kundmachung : Datum) (anderesBestimmt : Option Datum) : Datum := anderesBestimmt.getD kundmachung.folgetag

/-- Ob die Verlautbarung am Tag tag verbindlich ist. -/
def verbindlichAm (kundmachung : Datum) (anderesBestimmt : Option Datum) (tag : Datum) : Bool :=
  (verbindlichAb kundmachung anderesBestimmt).le tag

example : verbindlichAm ⟨2027, 3, 31⟩ none ⟨2027, 3, 31⟩ = false ∧ verbindlichAm ⟨2027, 3, 31⟩ none ⟨2027, 4, 1⟩ = true ∧
    verbindlichAm ⟨2027, 3, 31⟩ (some ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ = true ∧
    verbindlichAm ⟨2027, 3, 31⟩ (some ⟨2027, 7, 1⟩) ⟨2027, 6, 30⟩ = false := by decide

/-- **Satz:** Ohne andere Bestimmung gilt eine Verlautbarung am Tag ihrer Kundmachung noch nicht, am folgenden Tag schon. -/
theorem asvg_verlautbarung_ab_folgetag :
    verbindlichAm ⟨2027, 12, 31⟩ none ⟨2027, 12, 31⟩ = false ∧ verbindlichAm ⟨2027, 12, 31⟩ none ⟨2028, 1, 1⟩ = true := by
  decide

/-- Art eines Fehlers in einer Verlautbarung. -/
inductive Fehlerart where
  | schreibfehler
  | innereEinrichtung
  | inhaltlich
  deriving DecidableEq, Repr

/-- § 30a Abs 5 Satz 2: Schreibfehler und Verstöße gegen die innere Einrichtung werden durch Kundmachung des Dachverbandes
    berichtigt. Über inhaltliche Fehler sagt der Satz nichts.
    @key p30a/abs5/satz2 -/
def berichtigungDurchKundmachung (f : Fehlerart) : Wertung :=
  match f with
  | .schreibfehler => ja
  | .innereEinrichtung => ja
  | .inhaltlich => offen

example : [Fehlerart.schreibfehler, .innereEinrichtung, .inhaltlich].map berichtigungDurchKundmachung = [ja, ja, offen] := by decide

/-! ## Datenschutz und Kostenbeitrag -/

/-- § 30d Abs 1 Satz 3: Wird der Dachverband aufgrund gesetzlicher Bestimmungen für die Träger tätig, ist er Auftragsverarbeiter.
    @key p30d/abs1/satz3 -/
def dachverbandAuftragsverarbeiter (kraftGesetzesFuerTraeger : Bool) : Wertung := if kraftGesetzesFuerTraeger then ja else offen

/-- § 30d Abs 1 Satz 4: Haften Dachverband und Träger nach dieser Bestimmung nicht? Ausgeschlossen ist die Haftung nur für
    Nachteile aus unvollständigen oder unrichtigen Daten bei der Auskunftserfüllung nach § 30c Abs 1 Z 2 lit b.
    @key p30d/abs1/satz4 -/
def haftungAusgeschlossen (beiAuskunftNachZ2litB datenFehlerhaft : Bool) : Wertung :=
  if beiAuskunftNachZ2litB && datenFehlerhaft then ja else offen

example : dachverbandAuftragsverarbeiter true = ja ∧ dachverbandAuftragsverarbeiter false = offen ∧
    haftungAusgeschlossen true true = ja ∧ haftungAusgeschlossen true false = offen ∧
    haftungAusgeschlossen false true = offen := by decide

/-- § 31 Satz 4: Die Verordnung über den Kostenbeitrag ist ohne Genehmigung der Bundesministerin nicht wirksam. Die Genehmigung
    allein genügt nicht.
    @key p31/t1/satz4 -/
def kostenbeitragVerordnungWirksam (genehmigt : Bool) : Wertung := if genehmigt then offen else nein

example : kostenbeitragVerordnungWirksam false = nein ∧ kostenbeitragVerordnungWirksam true = offen := by decide

end AustrianLawLean.ASVG.DachverbandRichtlinien
